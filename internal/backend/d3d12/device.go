//go:build windows && amd64

package d3d12

import (
	"context"
	"errors"
	"fmt"
	"math"
	"sort"
	"sync"
	"sync/atomic"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/ffi"
)

// device is an open Direct3D 12 device: one direct command queue (it runs compute, copies and, later, rendering in
// submission order) and one fence on it that counts submissions.
type device struct {
	s    *system
	ad   dxgiAdapter
	opts driver.OpenOptions
	caps driver.Capabilities

	dev            com // ID3D12Device
	queue          com
	fence          com
	infoQ          com // ID3D12InfoQueue, 0 without the debug layer
	incSV          uint32
	incSm          uint32
	incRTV, incDSV uint32
	tsHz           uint64

	lostInfo atomic.Pointer[driver.LostInfo]
	lostOnce sync.Once

	// mu guards everything below and serialises recording and execution, so the state tracked while recording is the
	// state the queue sees when it runs the lists.
	mu       sync.Mutex
	closed   bool
	next     uint64   // the last fence value signalled
	frames   []*frame // submissions the queue may still be running, oldest first
	idle     []*frame // finished frames ready for reuse
	deferred []deferredRelease
	heapPool [4][]*visibleHeap // idle descriptor heaps by type
	sig      com               // the dispatch command signature
	sigs     map[uint32]com    // the draw command signatures by argument type
	swaps    map[*swapchain]struct{}
	live     map[*buffer]struct{}
	used     uint64
	allocs   uint64
	staging  uint64

	readers sync.WaitGroup
	msgMu   sync.Mutex
	msgs    []string
}

type deferredRelease struct {
	value uint64
	fn    func()
}

func openDevice(s *system, a dxgiAdapter, opts driver.OpenOptions, notes []string) (driver.Device, error) {
	d := &device{s: s, ad: a, opts: opts, live: map[*buffer]struct{}{}}
	d.msgs = append(d.msgs, notes...)
	var p uintptr
	r := ffi.Call(s.createDevice, uintptr(a.ptr), featureLevel11_0, uintptr(unsafe.Pointer(&iidID3D12Device)), uintptr(unsafe.Pointer(&p)))
	if err := check(r); err != nil || p == 0 {
		return nil, fmt.Errorf("d3d12: cannot create a device on %s: %w", a.info.Name, errors.Join(driver.ErrCommandFailed, err))
	}
	d.dev = com(p)
	if debugOn {
		d.infoQ = d.dev.queryInterface(&iidID3D12InfoQueue)
		if d.infoQ != 0 {
			d.infoQ.call(3, math.MaxUint64) // SetMessageCountLimit: keep everything
			d.denyClearHints()
		}
	}
	// The queue: direct type, normal priority, no flags, node 0.
	qd := newMem(16)
	var q uintptr
	r = d.dev.call(8, qd.addr(0), uintptr(unsafe.Pointer(&iidID3D12CommandQueue)), uintptr(unsafe.Pointer(&q))) // CreateCommandQueue
	qd.free()
	if err := check(r); err != nil {
		d.destroyEarly()
		return nil, fmt.Errorf("d3d12: cannot create the command queue: %w", errors.Join(driver.ErrCommandFailed, err))
	}
	d.queue = com(q)
	var f uintptr
	r = d.dev.call(36, 0, 0, uintptr(unsafe.Pointer(&iidID3D12Fence)), uintptr(unsafe.Pointer(&f))) // CreateFence(initial, flags, iid, out)
	if err := check(r); err != nil {
		d.destroyEarly()
		return nil, fmt.Errorf("d3d12: cannot create the fence: %w", errors.Join(driver.ErrCommandFailed, err))
	}
	d.fence = com(f)
	d.incSV = uint32(d.dev.call(15, heapCbvSrvUav))
	d.incSm = uint32(d.dev.call(15, heapSampler))
	d.incRTV = uint32(d.dev.call(15, heapRTV))
	d.incDSV = uint32(d.dev.call(15, heapDSV))
	var hz uint64
	if !hres(int32(d.queue.call(16, uintptr(unsafe.Pointer(&hz))))).failed() { // GetTimestampFrequency
		d.tsHz = hz
	}
	d.caps = d.capabilities()
	d.drainInfoQueue()
	return d, nil
}

func (d *device) destroyEarly() {
	d.fence.release()
	d.queue.release()
	d.infoQ.release()
	d.dev.release()
}

// Adapter implements driver.Device.
func (d *device) Adapter() driver.AdapterInfo { return d.ad.info }

// Capabilities implements driver.Device.
func (d *device) Capabilities() driver.Capabilities { return d.caps }

// ---- messages ----

func (d *device) addMessage(m string) {
	d.msgMu.Lock()
	d.msgs = append(d.msgs, m)
	d.msgMu.Unlock()
}

// drainInfoQueue moves the debug layer's messages of warning severity and above into the device's list. Information
// messages are dropped: they describe normal operation.
func (d *device) drainInfoQueue() {
	if d.infoQ == 0 {
		return
	}
	if m := takeDXGIMessages(); len(m) > 0 {
		d.msgMu.Lock()
		d.msgs = append(d.msgs, m...)
		d.msgMu.Unlock()
	}
	n := d.infoQ.call(8) // GetNumStoredMessages
	if n == 0 {
		return
	}
	var out []string
	for i := uintptr(0); i < n && i < 100000; i++ {
		sz := newMem(8)
		if hres(int32(d.infoQ.call(5, i, 0, sz.addr(0)))).failed() { // GetMessage: size first
			sz.free()
			continue
		}
		size := int(sz.rd64(0))
		sz.free()
		if size < 32 || size > 1<<20 {
			continue
		}
		buf := newMem(size)
		sz = newMem(8)
		sz.u64(0, uint64(size))
		if !hres(int32(d.infoQ.call(5, i, buf.addr(0), sz.addr(0)))).failed() {
			sev := buf.rd32(4)
			if sev <= msgWarning {
				id := buf.rd32(8)
				dp := uintptr(buf.rd64(16))
				dl := int(buf.rd64(24))
				text := ""
				if dp != 0 && dl > 0 {
					text = ffi.GoString(dp, min(dl, 4000))
				}
				name := [...]string{"CORRUPTION", "ERROR", "WARNING"}[sev]
				out = append(out, fmt.Sprintf("%s %d: %s", name, id, text))
			}
		}
		sz.free()
		buf.free()
	}
	d.infoQ.call(4) // ClearStoredMessages
	d.msgMu.Lock()
	d.msgs = append(d.msgs, out...)
	d.msgMu.Unlock()
}

// TakeValidationMessages implements driver.Device.
func (d *device) TakeValidationMessages() []string {
	d.drainInfoQueue()
	d.msgMu.Lock()
	defer d.msgMu.Unlock()
	out := d.msgs
	d.msgs = nil
	return out
}

// MemoryStats implements driver.Device.
func (d *device) MemoryStats() driver.MemoryStats {
	d.mu.Lock()
	defer d.mu.Unlock()
	return driver.MemoryStats{ReservedBytes: d.used + d.staging, UsedBytes: d.used, Allocations: d.allocs, StagingBytes: d.staging}
}

// ---- loss ----

func (d *device) lostError(op string) error {
	if li := d.lostInfo.Load(); li != nil {
		l := *li
		l.Operation = op
		return &driver.LostError{Info: l}
	}
	return nil
}

func (d *device) declareLost(info driver.LostInfo) {
	d.lostOnce.Do(func() {
		d.lostInfo.Store(&info)
		if d.opts.OnLost != nil {
			go d.opts.OnLost(info)
		}
	})
}

// checkRemoved asks the runtime whether the device was removed and, when it was, declares the loss with the reason code
// (ID3D12Device::GetDeviceRemovedReason).
func (d *device) checkRemoved(op string) error {
	if err := d.lostError(op); err != nil {
		return err
	}
	if r := hres(int32(d.dev.call(37))); r != 0 {
		info := driver.LostInfo{Reason: driver.LostReported, Operation: op, Message: "the device was removed: " + r.Error()}
		d.declareLost(info)
		return &driver.LostError{Info: info}
	}
	return nil
}

// ---- fences ----

// completed is the last fence value the queue has finished; the runtime reports UINT64_MAX once the device is removed.
func (d *device) completed() uint64 { return uint64(d.fence.call(8)) }

// waitValue blocks until the fence reaches value, ctx ends, the device is removed or the queue makes no progress for
// the lost timeout. d.mu must not be held.
func (d *device) waitValue(ctx context.Context, op string, value uint64) error {
	if c := d.completed(); c >= value && c != math.MaxUint64 {
		return nil
	}
	ev, err := newEvent()
	if err != nil {
		return fmt.Errorf("d3d12: cannot create an event: %w", driver.ErrCommandFailed)
	}
	defer closeHandle(ev)
	if err := check(d.fence.call(9, uintptr(value), ev)); err != nil { // SetEventOnCompletion
		return fmt.Errorf("d3d12: SetEventOnCompletion: %w", errors.Join(driver.ErrCommandFailed, err))
	}
	last := d.completed()
	lastAt := time.Now()
	for {
		if waitEvent(ev, 20) {
			break
		}
		if err := ctx.Err(); err != nil {
			return err
		}
		c := d.completed()
		if c == math.MaxUint64 {
			break
		}
		if c != last {
			last, lastAt = c, time.Now()
		}
		if l := d.lostError(op); l != nil {
			return l
		}
		if d.opts.LostTimeout != driver.Infinite && time.Since(lastAt) > d.opts.LostTimeout {
			info := driver.LostInfo{Reason: driver.LostNoProgress, Operation: op, Message: fmt.Sprintf("no submission finished within %s", d.opts.LostTimeout)}
			d.declareLost(info)
			return &driver.LostError{Info: info}
		}
	}
	return d.checkRemoved(op)
}

// WaitIdle implements driver.Device.
func (d *device) WaitIdle(ctx context.Context) error {
	if err := d.lostError("WaitIdle"); err != nil {
		return err
	}
	d.mu.Lock()
	v := d.next
	d.mu.Unlock()
	if err := d.waitValue(ctx, "WaitIdle", v); err != nil {
		return err
	}
	d.mu.Lock()
	d.reclaim()
	d.mu.Unlock()
	d.drainInfoQueue()
	return nil
}

// ---- frames ----

// frame is the resources of one submission: a command allocator and list, the shader-visible heaps it uses and the
// transient resources (staging memory) it keeps alive until the queue has finished it.
type frame struct {
	alloc, list com
	value       uint64
	transient   []transient
	heaps       []*visibleHeap
	bars        []barrier
	recording   bool
}

type transient struct {
	res  com
	size uint64
}

type barrier struct {
	res           com
	before, after uint32
	uav           bool
}

// reclaim retires the frames the queue has finished and releases what was deferred behind them; d.mu is held.
func (d *device) reclaim() {
	c := d.completed()
	if c == math.MaxUint64 { // removed: nothing will ever finish, but resources can still be dropped
		c = d.next
	}
	keep := d.frames[:0]
	for _, f := range d.frames {
		if f.value > c {
			keep = append(keep, f)
			continue
		}
		d.retireFrame(f)
		d.idle = append(d.idle, f)
	}
	for i := len(keep); i < len(d.frames); i++ {
		d.frames[i] = nil
	}
	d.frames = keep
	rest := d.deferred[:0]
	for _, x := range d.deferred {
		if x.value <= c {
			x.fn()
		} else {
			rest = append(rest, x)
		}
	}
	d.deferred = rest
}

func (d *device) retireFrame(f *frame) {
	for _, t := range f.transient {
		t.res.release()
		d.staging -= t.size
	}
	f.transient = f.transient[:0]
	for _, h := range f.heaps {
		t := h.typ
		if len(d.heapPool[t]) < 4 {
			d.heapPool[t] = append(d.heapPool[t], h)
		} else {
			h.heap.release()
		}
	}
	f.heaps = f.heaps[:0]
}

// deferRelease runs fn when the queue has finished everything submitted so far.
func (d *device) deferRelease(fn func()) {
	d.deferred = append(d.deferred, deferredRelease{value: d.next, fn: fn})
}

// newFrame returns a frame with a reset allocator and an open command list; d.mu is held.
func (d *device) newFrame() (*frame, error) {
	d.reclaim()
	if n := len(d.idle); n > 0 {
		f := d.idle[n-1]
		d.idle = d.idle[:n-1]
		if err := check(f.alloc.call(8)); err != nil { // ID3D12CommandAllocator::Reset
			return nil, fmt.Errorf("d3d12: command allocator reset: %w", errors.Join(driver.ErrCommandFailed, err))
		}
		if err := check(f.list.call(10, uintptr(f.alloc), 0)); err != nil { // ID3D12GraphicsCommandList::Reset
			return nil, fmt.Errorf("d3d12: command list reset: %w", errors.Join(driver.ErrCommandFailed, err))
		}
		f.recording = true
		return f, nil
	}
	var a, l uintptr
	if err := check(d.dev.call(9, 0, uintptr(unsafe.Pointer(&iidID3D12CommandAllocator)), uintptr(unsafe.Pointer(&a)))); err != nil { // type DIRECT = 0
		return nil, d.failure("CreateCommandAllocator", err)
	}
	if err := check(d.dev.call(12, 0, 0, a, 0, uintptr(unsafe.Pointer(&iidID3D12GraphicsCommandList)), uintptr(unsafe.Pointer(&l)))); err != nil {
		com(a).release()
		return nil, d.failure("CreateCommandList", err)
	}
	return &frame{alloc: com(a), list: com(l), recording: true}, nil
}

// failure turns a failed platform call into the error a driver call returns.
func (d *device) failure(op string, err error) error {
	var h hres
	if errors.As(err, &h) {
		switch uint32(h) {
		case dxgiErrorDeviceRemoved, 0x887A0006, 0x887A0007, 0x887A0020:
			info := driver.LostInfo{Reason: driver.LostReported, Operation: op, Message: h.Error()}
			d.declareLost(info)
			return &driver.LostError{Info: info}
		case 0x8007000E:
			return fmt.Errorf("d3d12: %s: %w", op, errors.Join(driver.ErrOutOfMemory, err))
		}
	}
	if l := d.checkRemoved(op); l != nil {
		return l
	}
	return fmt.Errorf("d3d12: %s: %w", op, errors.Join(driver.ErrCommandFailed, err))
}

// execute closes the frame's list, runs it on the queue and signals the fence; d.mu is held. It returns the value the
// fence reaches when the list has finished.
func (d *device) execute(f *frame) (uint64, error) {
	f.flushBarriers(d)
	f.recording = false
	if err := check(f.list.call(9)); err != nil { // Close
		d.retireFrame(f)
		d.idle = append(d.idle, f)
		return 0, d.failure("Close", err)
	}
	lp := newMem(8)
	lp.ptr(0, uintptr(f.list))
	d.queue.call(10, 1, lp.addr(0)) // ExecuteCommandLists
	lp.free()
	d.next++
	f.value = d.next
	if err := check(d.queue.call(14, uintptr(d.fence), uintptr(d.next))); err != nil { // Signal
		return d.next, d.failure("Signal", err)
	}
	d.frames = append(d.frames, f)
	return d.next, nil
}

// submit records one frame with fn and executes it.
func (d *device) submit(op string, fn func(f *frame) error) (uint64, error) {
	if err := d.lostError(op); err != nil {
		return 0, err
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		return 0, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	f, err := d.newFrame()
	if err != nil {
		return 0, err
	}
	if err := fn(f); err != nil {
		// The list is open and holds a partial recording: close and drop it unexecuted.
		f.bars = f.bars[:0]
		f.list.call(9)
		d.retireFrame(f)
		d.idle = append(d.idle, f)
		return 0, err
	}
	v, err := d.execute(f)
	if err != nil {
		return 0, err
	}
	return v, nil
}

// ---- barriers ----

// transition queues a state change of a resource whose state is tracked in *st.
func (f *frame) transition(res com, st *uint32, to uint32) {
	if *st == to {
		return
	}
	f.bars = append(f.bars, barrier{res: res, before: *st, after: to})
	*st = to
}

// uavBarrier queues a UAV barrier on all resources: later dispatches see the writes of earlier ones.
func (f *frame) uavBarrier() { f.bars = append(f.bars, barrier{uav: true}) }

// flushBarriers records the queued barriers with one ResourceBarrier call.
func (f *frame) flushBarriers(d *device) {
	if len(f.bars) == 0 {
		return
	}
	for start := 0; start < len(f.bars); start += 256 {
		end := min(start+256, len(f.bars))
		n := end - start
		m := newMem(32 * n)
		for i, b := range f.bars[start:end] {
			o := 32 * i
			if b.uav {
				m.u32(o, barrierUAV)
				continue
			}
			m.u32(o, barrierTransition)
			m.ptr(o+8, uintptr(b.res))
			m.u32(o+16, allSubresources)
			m.u32(o+20, b.before)
			m.u32(o+24, b.after)
		}
		f.list.call(26, uintptr(n), m.addr(0)) // ResourceBarrier
		m.free()
	}
	f.bars = f.bars[:0]
}

// ---- resources ----

// newResource creates a committed buffer resource in a heap of the given type. Upload and readback heaps fix the
// initial state (generic read, copy destination).
func (d *device) newBuffer(heap uint32, size uint64, flags uint32, state uint32) (com, error) {
	hp := newMem(20)
	hp.u32(0, heap)
	hp.u32(12, 1)
	hp.u32(16, 1)
	rd := newMem(56)
	rd.u32(0, dimBuffer)
	rd.u64(8, 0)
	rd.u64(16, size)
	rd.u32(24, 1)
	rd.u16(28, 1)
	rd.u16(30, 1)
	rd.u32(32, 0)
	rd.u32(36, 1) // sample count
	rd.u32(44, layoutRowMajor)
	rd.u32(48, flags)
	var out uintptr
	r := d.dev.call(27, hp.addr(0), 0, rd.addr(0), uintptr(state), 0, uintptr(unsafe.Pointer(&iidID3D12Resource)), uintptr(unsafe.Pointer(&out)))
	hp.free()
	rd.free()
	if err := check(r); err != nil {
		return 0, err
	}
	return com(out), nil
}

// stagingBuffer makes a transient upload (host-written) or readback buffer owned by the frame.
func (d *device) stagingBuffer(f *frame, heap uint32, size uint64) (com, error) {
	size = alignUp(max(size, 1), 256)
	state := uint32(stateGenericRead)
	if heap == heapReadback {
		state = stateCopyDest
	}
	res, err := d.newBuffer(heap, size, 0, state)
	if err != nil {
		return 0, d.failure("CreateCommittedResource", err)
	}
	d.staging += size
	f.transient = append(f.transient, transient{res, size})
	return res, nil
}

// mapWrite copies data into the start of an upload buffer.
func mapWrite(res com, data []byte) error {
	var p uintptr
	rng := newMem(16) // an empty read range: the CPU does not read
	defer rng.free()
	if err := check(res.call(8, 0, rng.addr(0), uintptr(unsafe.Pointer(&p)))); err != nil { // Map
		return err
	}
	copy(ffi.Bytes(p, len(data)), data)
	wr := newMem(16)
	wr.u64(8, uint64(len(data)))
	res.call(9, 0, wr.addr(0)) // Unmap with the written range
	wr.free()
	return nil
}

// mapRead copies n bytes from the start of a readback buffer at offset off.
func mapRead(res com, off uint64, dst []byte) error {
	var p uintptr
	rng := newMem(16)
	rng.u64(0, off)
	rng.u64(8, off+uint64(len(dst)))
	defer rng.free()
	if err := check(res.call(8, 0, rng.addr(0), uintptr(unsafe.Pointer(&p)))); err != nil {
		return err
	}
	copy(dst, ffi.Bytes(p+uintptr(off), len(dst)))
	none := newMem(16) // nothing written
	res.call(9, 0, none.addr(0))
	none.free()
	return nil
}

// ---- close ----

const lostCloseLimit = 5 * time.Second

// Close implements driver.Device.
func (d *device) Close(lost bool) error {
	d.mu.Lock()
	if d.closed {
		d.mu.Unlock()
		return nil
	}
	d.closed = true
	v := d.next
	swaps := make([]*swapchain, 0, len(d.swaps))
	for s := range d.swaps {
		swaps = append(swaps, s)
	}
	d.swaps = nil
	d.mu.Unlock()
	for _, s := range swaps {
		_ = s.destroy()
	}

	finished := make(chan struct{})
	go func() { d.readers.Wait(); close(finished) }()
	if lost {
		select {
		case <-finished:
		case <-time.After(lostCloseLimit):
		}
	} else {
		<-finished
	}
	// Work still running must finish before the resources it uses go (D3D12 does not keep them alive).
	if lost {
		ctx, cancel := context.WithTimeout(context.Background(), lostCloseLimit)
		_ = d.waitValue(ctx, "Close", v)
		cancel()
	} else {
		_ = d.waitValue(context.Background(), "Close", v)
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	var leaks []string
	for b := range d.live {
		leaks = append(leaks, fmt.Sprintf("WARNING: leaked at device close: buffer of %d bytes", b.size))
	}
	sort.Strings(leaks)
	for _, m := range leaks {
		d.addMessage(m)
	}
	c := d.completed()
	finishedAll := c >= v || c == math.MaxUint64
	if finishedAll {
		d.next = max(d.next, v)
		d.reclaim()
	}
	for _, x := range d.deferred {
		x.fn()
	}
	d.deferred = nil
	for _, f := range d.frames {
		d.retireFrame(f)
		d.idle = append(d.idle, f)
	}
	d.frames = nil
	for _, f := range d.idle {
		f.list.release()
		f.alloc.release()
	}
	d.idle = nil
	for t := range d.heapPool {
		for _, h := range d.heapPool[t] {
			h.heap.release()
		}
		d.heapPool[t] = nil
	}
	for b := range d.live {
		b.res.release()
	}
	d.live = nil
	d.sig.release()
	for _, s := range d.sigs {
		s.release()
	}
	d.drainInfoQueue()
	d.fence.release()
	d.queue.release()
	d.infoQ.release()
	d.infoQ = 0 // a later TakeValidationMessages must not touch the released queue
	d.dev.release()
	return nil
}

// denyClearHints keeps two performance hints out of the message list: the debug layer warns when a clear value differs from
// the optimized clear value given at resource creation (CLEARRENDERTARGETVIEW_MISMATCHINGCLEARVALUE and the depth-stencil
// twin). A pass clears with any colour its caller picks, so no single optimized value exists, and the clear is correct either
// way (D3D12 documents the optimized value as a hint for faster clears).
func (d *device) denyClearHints() {
	ids := newMem(8)
	ids.u32(0, 820)
	ids.u32(4, 821)
	f := newMem(96)
	f.u32(80, 2)
	f.ptr(88, ids.addr(0))
	d.infoQ.call(12, f.addr(0)) // AddStorageFilterEntries
	f.free()
	ids.free()
}
