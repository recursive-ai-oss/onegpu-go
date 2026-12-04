//go:build windows && amd64

package d3d12

import (
	"fmt"
	"sort"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
)

// layout is a pipeline layout: the bindings every pipeline and bind group of it shares.
type layout struct {
	d     *device
	desc  driver.PipelineLayoutDesc
	index map[[2]uint32]int // (set, binding) -> position in desc.Bindings
	// dynamic[i] is the ordinal of binding i among the dynamic bindings of its set, -1 when it is not dynamic.
	dynamic []int
}

// CreatePipelineLayout implements driver.ComputeDevice.
func (d *device) CreatePipelineLayout(desc driver.PipelineLayoutDesc) (driver.PipelineLayout, error) {
	if err := d.lostError("CreatePipelineLayout"); err != nil {
		return nil, err
	}
	l := &layout{d: d, desc: desc, index: map[[2]uint32]int{}, dynamic: make([]int, len(desc.Bindings))}
	l.desc.Bindings = append([]driver.Binding(nil), desc.Bindings...)
	perSet := map[uint32]int{}
	for i, b := range l.desc.Bindings {
		l.index[[2]uint32{b.Set, b.Binding}] = i
		l.dynamic[i] = -1
		if b.Dynamic {
			l.dynamic[i] = perSet[b.Set]
			perSet[b.Set]++
		}
	}
	return l, nil
}

// Close implements driver.PipelineLayout.
func (l *layout) Close() error { return nil }

// pipeline is a compute pipeline: its root signature and pipeline state.
type pipeline struct {
	d *device
	rootState
	pso    com
	closed bool
}

// CreateComputePipeline implements driver.ComputeDevice. The root signature is made from the layout and the module's
// register table (buildRoot).
func (d *device) CreateComputePipeline(desc driver.ComputePipelineDesc) (driver.ComputePipeline, error) {
	if err := d.lostError("CreateComputePipeline"); err != nil {
		return nil, err
	}
	code := desc.Code[driver.CodeDXIL]
	if len(code) == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected DXIL; actual no DXIL code"}
	}
	l := desc.Layout.(*layout)
	rs, err := d.buildRoot(l, 0, []stageRegs{{vis: visAll, dx: desc.DXIL}})
	if err != nil {
		return nil, err
	}
	p := &pipeline{d: d, rootState: rs}

	cp, unpin := pinBytes(code)
	pd := newMem(56)
	pd.ptr(0, uintptr(p.rootSig))
	pd.ptr(8, cp)
	pd.u64(16, uint64(len(code)))
	var pso uintptr
	r := d.dev.call(11, pd.addr(0), uintptr(unsafe.Pointer(&iidID3D12PipelineState)), uintptr(unsafe.Pointer(&pso)))
	pd.free()
	unpin()
	if err := check(r); err != nil {
		p.rootSig.release()
		return nil, &driver.InvalidError{Arg: "shader", Msg: "the runtime refused the DXIL module: " + err.Error()}
	}
	p.pso = com(pso)
	if desc.Label != "" {
		setName(p.pso, desc.Label)
	}
	return p, nil
}

func blobText(b com) string {
	p, n := b.call(3), b.call(4)
	return ffi.GoString(p, int(min(n, 2000)))
}

// ReportedWorkgroupMemoryBytes implements driver.ComputePipeline; D3D12 reports none.
func (p *pipeline) ReportedWorkgroupMemoryBytes() uint32 { return 0 }

// Close implements driver.ComputePipeline. The queue may still be running dispatches of the pipeline, so the release
// waits for everything submitted so far.
func (p *pipeline) Close() error {
	d := p.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if p.closed {
		return nil
	}
	p.closed = true
	pso, rs := p.pso, p.rootSig
	d.deferRelease(func() { pso.release(); rs.release() })
	d.reclaim()
	return nil
}

// bindGroup holds the resources of one set. Descriptors are written into a shader-visible heap when a dispatch uses the
// group (a dynamic offset moves a buffer's view), so a group keeps resources, not descriptors.
type bindGroup struct {
	d       *device
	layout  *layout
	set     uint32
	entries map[uint32]*groupEntry // by binding
}

type groupEntry struct {
	bufs     []driver.BufferRange
	textures []driver.TextureView
	samplers []driver.Sampler
}

// CreateBindGroup implements driver.ComputeDevice.
func (d *device) CreateBindGroup(desc driver.BindGroupDesc) (driver.BindGroup, error) {
	if err := d.lostError("CreateBindGroup"); err != nil {
		return nil, err
	}
	g := &bindGroup{d: d, layout: desc.Layout.(*layout), set: desc.Set, entries: map[uint32]*groupEntry{}}
	for _, e := range desc.Entries {
		g.entries[e.Binding] = &groupEntry{bufs: append([]driver.BufferRange(nil), e.Buffers...),
			textures: append([]driver.TextureView(nil), e.Textures...), samplers: append([]driver.Sampler(nil), e.Samplers...)}
	}
	return g, nil
}

// Close implements driver.BindGroup.
func (g *bindGroup) Close() error { return nil }

// encodeCompute records a compute pass; d.mu is held.
func (d *device) encodeCompute(f *frame, cp driver.ComputePass) error {
	var sv, sm uint32
	for _, dp := range cp.Dispatches {
		p := dp.Pipeline.(*pipeline)
		sv += p.nSV
		sm += p.nSm
	}
	h, err := d.passHeaps(f, sv, sm)
	if err != nil {
		return err
	}
	if len(cp.Dispatches) > 0 {
		d.setHeaps(f, h)
	}
	timed := cp.Timing != nil
	if timed {
		q := cp.Timing.Set.(*querySet)
		d.timestamp(f, q, cp.Timing.Slot)
	}
	var lastPipe *pipeline
	for _, dp := range cp.Dispatches {
		p := dp.Pipeline.(*pipeline)
		// Transitions first: they are queued with the pipeline's resources merged by role, then flushed once.
		var u useList
		collectUses(&u, &p.rootState, dp.Groups, false)
		if dp.Indirect != nil {
			u.buffer(dp.Indirect.(*buffer), stateIndirect)
		}
		u.apply(f)
		f.flushBarriers(d)
		if p != lastPipe {
			f.list.call(29, uintptr(p.rootSig)) // SetComputeRootSignature
			f.list.call(25, uintptr(p.pso))     // SetPipelineState
			lastPipe = p
		}
		d.bindResources(f, &p.rootState, computeSlots, dp.Groups, dp.Push, h)
		if dp.Indirect != nil {
			ib := dp.Indirect.(*buffer)
			sig, err := d.dispatchSignature()
			if err != nil {
				return err
			}
			f.list.call(59, uintptr(sig), 1, uintptr(ib.res), uintptr(dp.IndirectOffset), 0, 0) // ExecuteIndirect
		} else if dp.Count[0] > 0 && dp.Count[1] > 0 && dp.Count[2] > 0 { // an empty grid runs nothing, and the runtime warns about one
			f.list.call(14, uintptr(dp.Count[0]), uintptr(dp.Count[1]), uintptr(dp.Count[2])) // Dispatch
		}
		// A dispatch sees every write of the ones before it.
		f.uavBarrier()
	}
	if timed {
		q := cp.Timing.Set.(*querySet)
		d.timestamp(f, q, cp.Timing.Slot+1)
	}
	return nil
}

// dispatchSignature returns the command signature for indirect dispatch (one D3D12_INDIRECT_ARGUMENT_TYPE_DISPATCH of
// 12 bytes); d.mu is held.
func (d *device) dispatchSignature() (com, error) {
	if d.sig != 0 {
		return d.sig, nil
	}
	arg := newMem(16)
	arg.u32(0, indirectDispatch)
	desc := newMem(24)
	desc.u32(0, 12)
	desc.u32(4, 1)
	desc.ptr(8, arg.addr(0))
	var out uintptr
	r := d.dev.call(41, desc.addr(0), 0, uintptr(unsafe.Pointer(&iidID3D12CommandSignature)), uintptr(unsafe.Pointer(&out)))
	arg.free()
	desc.free()
	if err := check(r); err != nil {
		return 0, d.failure("CreateCommandSignature", err)
	}
	d.sig = com(out)
	return d.sig, nil
}

// ---- timestamps ----

// querySet is a timestamp query heap and the readback buffer its slots are resolved into.
type querySet struct {
	d       *device
	heap    com
	rb      com
	count   uint32
	written []uint64 // fence value of the submission that wrote each slot, 0 when never written; guarded by d.mu
	closed  bool
}

// CreateQuerySet implements driver.ComputeDevice.
func (d *device) CreateQuerySet(count uint32) (driver.QuerySet, error) {
	if !d.caps.Timestamps {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp queries; actual the device reports none"}
	}
	if err := d.lostError("CreateQuerySet"); err != nil {
		return nil, err
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	q := &querySet{d: d, count: count, written: make([]uint64, count)}
	m := newMem(12)
	m.u32(0, queryHeapTimestamp)
	m.u32(4, count)
	var out uintptr
	r := d.dev.call(39, m.addr(0), uintptr(unsafe.Pointer(&iidID3D12QueryHeap)), uintptr(unsafe.Pointer(&out)))
	m.free()
	if err := check(r); err != nil {
		return nil, d.failure("CreateQueryHeap", err)
	}
	q.heap = com(out)
	rb, err := d.newBuffer(heapReadback, alignUp(uint64(count)*8, 256), 0, stateCopyDest)
	if err != nil {
		q.heap.release()
		return nil, d.failure("CreateCommittedResource", err)
	}
	q.rb = rb
	return q, nil
}

// Close implements driver.QuerySet.
func (q *querySet) Close() error {
	d := q.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if q.closed {
		return nil
	}
	q.closed = true
	h, rb := q.heap, q.rb
	d.deferRelease(func() { h.release(); rb.release() })
	d.reclaim()
	return nil
}

// timestamp writes the GPU clock into slot and resolves it into the set's readback buffer.
func (d *device) timestamp(f *frame, q *querySet, slot uint32) {
	f.flushBarriers(d)
	f.list.call(53, uintptr(q.heap), queryTimestamp, uintptr(slot))                                    // EndQuery
	f.list.call(54, uintptr(q.heap), queryTimestamp, uintptr(slot), 1, uintptr(q.rb), uintptr(slot)*8) // ResolveQueryData
	q.written[slot] = d.next + 1                                                                       // the value this frame's fence will reach
}

// ReadQueries implements driver.ComputeDevice. Ticks become nanoseconds with the queue's timestamp frequency
// (ID3D12CommandQueue::GetTimestampFrequency).
func (d *device) ReadQueries(set driver.QuerySet, first uint32, into []uint64) (bool, error) {
	q := set.(*querySet)
	if len(into) == 0 {
		return true, nil
	}
	if err := d.lostError("ReadTimestamps"); err != nil {
		return false, err
	}
	d.mu.Lock()
	var need uint64
	for i := range into {
		v := q.written[int(first)+i]
		if v == 0 {
			d.mu.Unlock()
			return false, nil
		}
		need = max(need, v)
	}
	d.mu.Unlock()
	if c := d.completed(); c < need {
		return false, nil
	}
	raw := make([]byte, 8*len(into))
	if err := mapRead(q.rb, uint64(first)*8, raw); err != nil {
		return false, d.failure("Map", err)
	}
	for i := range into {
		t := uint64(raw[8*i]) | uint64(raw[8*i+1])<<8 | uint64(raw[8*i+2])<<16 | uint64(raw[8*i+3])<<24 |
			uint64(raw[8*i+4])<<32 | uint64(raw[8*i+5])<<40 | uint64(raw[8*i+6])<<48 | uint64(raw[8*i+7])<<56
		into[i] = ticksToNanos(t, d.tsHz)
	}
	return true, nil
}

func ticksToNanos(t, hz uint64) uint64 {
	if hz == 0 {
		return t
	}
	whole, rem := t/hz, t%hz
	return whole*1_000_000_000 + rem*1_000_000_000/hz
}

var _ = sort.Ints
var _ = fmt.Sprint
