//go:build windows && amd64

package d3d12

import (
	"fmt"
	"sort"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/ffi"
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

// rootEntry is one root parameter of a pipeline's root signature.
type rootEntry struct {
	push    bool
	binding int // index into the layout's bindings
	class   uint32
	count   uint32
}

// pipeline is a compute pipeline: its root signature and pipeline state.
type pipeline struct {
	d        *device
	layout   *layout
	rootSig  com
	pso      com
	root     []rootEntry // in root-parameter order
	pushN32  uint32
	nSV, nSm uint32 // shader-visible descriptors one dispatch needs
	closed   bool
}

func rangeClass(k driver.BindingKind) uint32 {
	switch k {
	case driver.BindConstantBuffer:
		return rangeCBV
	case driver.BindReadOnlyStorageBuffer, driver.BindSampledTexture:
		return rangeSRV
	case driver.BindSampler:
		return rangeSampler
	}
	return rangeUAV
}

// CreateComputePipeline implements driver.ComputeDevice. The root signature is made from the layout and the module's
// register table: a descriptor table per binding the module declares (one range of the binding's class at its register
// space and register) and the push block as root constants.
func (d *device) CreateComputePipeline(desc driver.ComputePipelineDesc) (driver.ComputePipeline, error) {
	if err := d.lostError("CreateComputePipeline"); err != nil {
		return nil, err
	}
	code := desc.Code[driver.CodeDXIL]
	if len(code) == 0 {
		return nil, &driver.UnsupportedError{Capability: "ShaderCode", Expected: "DXIL", Actual: "no DXIL code"}
	}
	l := desc.Layout.(*layout)
	p := &pipeline{d: d, layout: l}
	regs := map[[2]uint32][2]uint32{}
	for _, b := range desc.DXIL.Bindings {
		regs[[2]uint32{b.Set, b.Binding}] = [2]uint32{b.Space, b.Register}
	}
	if desc.DXIL.HasPush && l.desc.PushSize > 0 {
		p.root = append(p.root, rootEntry{push: true})
		p.pushN32 = l.desc.PushSize / 4
	}
	for i, b := range l.desc.Bindings {
		if _, ok := regs[[2]uint32{b.Set, b.Binding}]; !ok {
			continue // the module does not use it
		}
		c := rangeClass(b.Kind)
		p.root = append(p.root, rootEntry{binding: i, class: c, count: b.Count})
		if c == rangeSampler {
			p.nSm += b.Count
		} else {
			p.nSV += b.Count
		}
	}
	// D3D12_ROOT_SIGNATURE_DESC: parameters of 32 bytes, ranges of 20.
	n := len(p.root)
	params := newMem(32*max(n, 1) + 20*max(n, 1))
	rangesOff := 32 * max(n, 1)
	for i, e := range p.root {
		o := 32 * i
		if e.push {
			params.u32(o, rootConstants)
			params.u32(o+8, desc.DXIL.PushRegister)
			params.u32(o+12, desc.DXIL.PushSpace)
			params.u32(o+16, p.pushN32)
			continue
		}
		b := l.desc.Bindings[e.binding]
		reg := regs[[2]uint32{b.Set, b.Binding}]
		ro := rangesOff + 20*i
		params.u32(ro, e.class)
		params.u32(ro+4, e.count)
		params.u32(ro+8, reg[1])
		params.u32(ro+12, reg[0])
		params.u32(ro+16, 0)
		params.u32(o, rootTable)
		params.u32(o+8, 1)
		params.ptr(o+16, params.addr(ro))
	}
	rs := newMem(40)
	rs.u32(0, uint32(n))
	rs.ptr(8, params.addr(0))
	var blob, errBlob uintptr
	r := ffi.Call(d.s.serializeRoot, rs.addr(0), rootSignatureVersion1, uintptr(unsafe.Pointer(&blob)), uintptr(unsafe.Pointer(&errBlob)))
	params.free()
	rs.free()
	if err := check(r); err != nil {
		msg := ""
		if errBlob != 0 {
			msg = ": " + blobText(com(errBlob))
			com(errBlob).release()
		}
		return nil, &driver.InvalidError{Arg: "layout", Msg: "the root signature could not be built" + msg + " (" + err.Error() + ")"}
	}
	bp, bs := com(blob).call(3), com(blob).call(4) // GetBufferPointer, GetBufferSize
	var sig uintptr
	r = d.dev.call(16, 0, bp, bs, uintptr(unsafe.Pointer(&iidID3D12RootSignature)), uintptr(unsafe.Pointer(&sig)))
	com(blob).release()
	if err := check(r); err != nil {
		return nil, &driver.InvalidError{Arg: "layout", Msg: "the runtime refused the root signature: " + err.Error()}
	}
	p.rootSig = com(sig)

	cp, unpin := pinBytes(code)
	pd := newMem(56)
	pd.ptr(0, uintptr(p.rootSig))
	pd.ptr(8, cp)
	pd.u64(16, uint64(len(code)))
	var pso uintptr
	r = d.dev.call(11, pd.addr(0), uintptr(unsafe.Pointer(&iidID3D12PipelineState)), uintptr(unsafe.Pointer(&pso)))
	pd.free()
	unpin()
	if err := check(r); err != nil {
		p.rootSig.release()
		var h hres
		_ = h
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

// bufferState is the resource state a binding of the kind needs.
func bufferState(k driver.BindingKind) uint32 {
	switch k {
	case driver.BindConstantBuffer:
		return stateConstant
	case driver.BindReadOnlyStorageBuffer:
		return stateNonPixelSRV
	}
	return stateUAV
}

// encodeCompute records a compute pass; d.mu is held.
func (d *device) encodeCompute(f *frame, cp driver.ComputePass) error {
	var sv, sm uint32
	for _, dp := range cp.Dispatches {
		p := dp.Pipeline.(*pipeline)
		sv += p.nSV
		sm += p.nSm
	}
	var hSV, hSm *visibleHeap
	var err error
	if sv > 0 {
		if hSV, err = d.acquireHeap(f, heapCbvSrvUav, sv); err != nil {
			return err
		}
	}
	if sm > 0 {
		if hSm, err = d.acquireHeap(f, heapSampler, sm); err != nil {
			return err
		}
	}
	if len(cp.Dispatches) > 0 {
		hs := newMem(16)
		n := 0
		if hSV != nil {
			hs.ptr(8*n, uintptr(hSV.heap))
			n++
		}
		if hSm != nil {
			hs.ptr(8*n, uintptr(hSm.heap))
			n++
		}
		if n > 0 {
			f.flushBarriers(d)
			f.list.call(28, uintptr(n), hs.addr(0)) // SetDescriptorHeaps
		}
		hs.free()
	}
	var usedSV, usedSm uint32
	timed := cp.Timing != nil
	if timed {
		q := cp.Timing.Set.(*querySet)
		d.timestamp(f, q, cp.Timing.Slot)
	}
	var lastPipe *pipeline
	for _, dp := range cp.Dispatches {
		p := dp.Pipeline.(*pipeline)
		if p != lastPipe {
			f.flushBarriers(d)
			f.list.call(29, uintptr(p.rootSig)) // SetComputeRootSignature
			f.list.call(25, uintptr(p.pso))     // SetPipelineState
			lastPipe = p
		}
		if err := d.bindDispatch(f, p, dp, hSV, hSm, &usedSV, &usedSm); err != nil {
			return err
		}
		if dp.Indirect != nil {
			ib := dp.Indirect.(*buffer)
			f.transition(ib.res, &ib.state, stateIndirect)
			f.flushBarriers(d)
			sig, err := d.dispatchSignature()
			if err != nil {
				return err
			}
			f.list.call(59, uintptr(sig), 1, uintptr(ib.res), uintptr(dp.IndirectOffset), 0, 0) // ExecuteIndirect
		} else if dp.Count[0] > 0 && dp.Count[1] > 0 && dp.Count[2] > 0 { // an empty grid runs nothing, and the runtime warns about one
			f.flushBarriers(d)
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

// bindDispatch writes the descriptors of one dispatch into the pass's heaps and sets the root parameters.
func (d *device) bindDispatch(f *frame, p *pipeline, dp driver.Dispatch, hSV, hSm *visibleHeap, usedSV, usedSm *uint32) error {
	groups := map[uint32]driver.BoundGroup{}
	for _, g := range dp.Groups {
		groups[g.Set] = g
	}
	// Transitions first: they are queued, then flushed once before the dispatch.
	for i, e := range p.root {
		if e.push {
			continue
		}
		b := p.layout.desc.Bindings[e.binding]
		g := groups[b.Set]
		ent := g.Group.(*bindGroup).entries[b.Binding]
		switch b.Kind {
		case driver.BindSampler:
		case driver.BindSampledTexture, driver.BindStorageTexture:
			for _, tv := range ent.textures {
				d.transitionView(f, tv, b.Kind)
			}
		default:
			for _, r := range ent.bufs {
				bf := r.Buffer.(*buffer)
				f.transition(bf.res, &bf.state, bufferState(b.Kind))
			}
		}
		_ = i
	}
	f.flushBarriers(d)
	for i, e := range p.root {
		if e.push {
			if p.pushN32 > 0 {
				pm := newMem(max(len(dp.Push), 4))
				copy(pm.bytes(), dp.Push)
				f.list.call(35, uintptr(i), uintptr(p.pushN32), pm.addr(0), 0) // SetComputeRoot32BitConstants
				pm.free()
			}
			continue
		}
		b := p.layout.desc.Bindings[e.binding]
		g := groups[b.Set]
		ent := g.Group.(*bindGroup).entries[b.Binding]
		var dyn uint64
		if o := p.layout.dynamic[e.binding]; o >= 0 && o < len(g.Offsets) {
			dyn = uint64(g.Offsets[o])
		}
		if e.class == rangeSampler {
			start := *usedSm
			for j, s := range ent.samplers {
				d.writeSampler(s.(*sampler), hSm.cpu+uint64(start+uint32(j))*uint64(d.incSm))
			}
			*usedSm += e.count
			f.list.call(31, uintptr(i), uintptr(hSm.gpu+uint64(start)*uint64(d.incSm))) // SetComputeRootDescriptorTable
			continue
		}
		start := *usedSV
		switch b.Kind {
		case driver.BindSampledTexture, driver.BindStorageTexture:
			for j, tv := range ent.textures {
				d.writeTextureView(tv, b.Kind, hSV.cpu+uint64(start+uint32(j))*uint64(d.incSV))
			}
		default:
			for j, r := range ent.bufs {
				v := bufferView{b: r.Buffer.(*buffer), offset: r.Offset + dyn, size: r.Size}
				dst := hSV.cpu + uint64(start+uint32(j))*uint64(d.incSV)
				switch b.Kind {
				case driver.BindConstantBuffer:
					d.writeCBV(v, dst)
				case driver.BindReadOnlyStorageBuffer:
					d.writeBufferSRV(v, dst)
				default:
					d.writeBufferUAV(v, dst)
				}
			}
		}
		*usedSV += e.count
		f.list.call(31, uintptr(i), uintptr(hSV.gpu+uint64(start)*uint64(d.incSV)))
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
		return nil, &driver.UnsupportedError{Capability: "Timestamps", Expected: "timestamp queries", Actual: "the device reports none"}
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
