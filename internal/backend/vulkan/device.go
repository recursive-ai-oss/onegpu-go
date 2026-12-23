//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"context"
	"fmt"
	"runtime"
	"sync"
	"sync/atomic"
	"time"
	"unsafe"

	"recursiveai.org/go/internal/ffi"
	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/debugring"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

const (
	vkStageChunkSize  = 8 << 20  // one staging buffer
	vkStageBudget     = 64 << 20 // staging memory a device holds at most
	vkWaitSlice       = 100 * time.Millisecond
	vkLostCloseLimit  = 10 * time.Second // how long Close waits on a lost device when there is no limit set
	vkStageAlign      = 16
	vkMaxInflightSubs = 4096
)

// vkDevice is a logical device with one queue, a timeline semaphore that numbers every submission, its own memory
// allocator and a staging area for uploads.
type vkDevice struct {
	in     *vkInstance
	ad     vkAdapter
	props  vk.PhysicalDeviceProperties
	mem    vk.PhysicalDeviceMemoryProperties
	handle vk.Device
	fns    vk.DeviceFns
	queue  vk.Queue
	caps   driver.Capabilities
	opts   driver.OpenOptions
	alloc  *vkAllocator

	timeline  vk.Semaphore
	completed atomic.Uint64 // last timeline value seen reached
	lostInfo  atomic.Pointer[driver.LostInfo]
	onLost    sync.Once

	// mu guards the recording state, the submission counter, the lists below and the queue.
	mu       sync.Mutex
	last     uint64 // last value submitted
	pool     vk.CommandPool
	idleCBs  []vk.CommandBuffer
	inflight []vkInflight
	rec      vk.CommandBuffer // open recording, 0 when none
	recDst   map[*vkBuffer]bool
	recImg   map[*vkTexture]bool // images written by a transfer since the last full barrier
	recChunk []*vkStageChunk
	chunks   []*vkStageChunk
	buffers  map[*vkBuffer]struct{}
	objs     map[uint64]func() // live compute objects and how to destroy them
	objSeq   uint64
	tsBits   uint32 // valid bits of a timestamp
	deferred []vkDeferred
	readers  []*vkRead
	readerOn bool
	readerWG sync.WaitGroup
	closed   bool
	// swapchain is true when VK_KHR_swapchain was enabled on the device.
	swapchain bool
	// dynRender is true when dynamic rendering (Vulkan 1.3) is enabled.
	dynRender bool
	// waitSem and sigSem are binary semaphores the next flush waits on and signals (set by swapchain acquire and present, d.mu held).
	waitSem, sigSem vk.Semaphore

	usedBytes   uint64 // live and not yet released buffer bytes (guarded by mu)
	liveBuffers uint64

	msgMu sync.Mutex
	msgs  []string
	id    uint64
}

type vkInflight struct {
	cb    vk.CommandBuffer
	value uint64
}

type vkDeferred struct {
	value uint64
	free  func()
}

// vkStageChunk is a persistently mapped upload buffer. It is reusable once the submission that copies out of it has finished.
type vkStageChunk struct {
	buf       vk.Buffer
	al        *vkAllocation
	ptr       uintptr
	size      uint64
	off       uint64
	busyUntil uint64
	inRec     bool
}

// ---- handle ownership, for routing validation messages ----

var (
	vkOwnMu   sync.Mutex
	vkOwners  = map[uint64]*vkDevice{}
	vkLive    = map[*vkDevice]struct{}{}
	vkOrphans []string
	vkNextID  atomic.Uint64
)

func (d *vkDevice) registerHandle(h uint64) {
	vkOwnMu.Lock()
	vkOwners[h] = d
	vkOwnMu.Unlock()
}

func (d *vkDevice) unregisterHandle(h uint64) {
	vkOwnMu.Lock()
	delete(vkOwners, h)
	vkOwnMu.Unlock()
}

func vkSeverityName(s uint32) string {
	switch {
	case s&uint32(vk.DebugUtilsMessageSeverityErrorBitEXT) != 0:
		return "ERROR"
	case s&uint32(vk.DebugUtilsMessageSeverityWarningBitEXT) != 0:
		return "WARNING"
	case s&uint32(vk.DebugUtilsMessageSeverityInfoBitEXT) != 0:
		return "INFO"
	}
	return "VERBOSE"
}

// vkDrainMessages moves what the validation layer said to the device that owns the first object a message names;
// a message that names no known object goes to every live device, since dropping it would hide a problem.
func vkDrainMessages() {
	vkOwnMu.Lock()
	defer vkOwnMu.Unlock()
	debugring.Drain(func(sev uint32, obj uint64, msg string) {
		line := vkSeverityName(sev) + ": " + msg
		if d := vkOwners[obj]; d != nil && obj != 0 {
			d.addMessage(line)
			return
		}
		if len(vkLive) == 0 {
			vkOrphans = append(vkOrphans, line)
			return
		}
		for d := range vkLive {
			d.addMessage(line)
		}
	})
}

func (d *vkDevice) addMessage(s string) {
	d.msgMu.Lock()
	d.msgs = append(d.msgs, s)
	d.msgMu.Unlock()
}

// TakeValidationMessages implements driver.Device.
func (d *vkDevice) TakeValidationMessages() []string {
	vkDrainMessages()
	d.msgMu.Lock()
	defer d.msgMu.Unlock()
	out := d.msgs
	d.msgs = nil
	return out
}

// ---- loss ----

func (d *vkDevice) lostError(op string) error {
	if li := d.lostInfo.Load(); li != nil {
		info := *li
		if op != "" {
			info.Op = op
		}
		return &driver.LostError{Info: info}
	}
	return nil
}

// setLost records the first loss and returns the error for it.
func (d *vkDevice) setLost(info driver.LostInfo) error {
	d.lostInfo.CompareAndSwap(nil, &info)
	return d.lostError(info.Op)
}

// fail turns a Vulkan result into a driver error, recording a loss when the result says so.
func (d *vkDevice) fail(op string, r vk.Result) error {
	if r == vk.Success {
		return nil
	}
	if r == vk.ErrorDeviceLost {
		return d.setLost(driver.LostInfo{Reason: driver.LostReported, Op: op, Msg: "the driver reported VK_ERROR_DEVICE_LOST"})
	}
	return vkResultError(op, r)
}

// readCounter reads the timeline's counter; ok is false when the call fails (the device is lost or gone).
func (d *vkDevice) readCounter() (uint64, vk.Result) {
	var v uint64
	r := d.fns.GetSemaphoreCounterValue(d.handle, d.timeline, &v)
	if r == vk.Success {
		for {
			old := d.completed.Load()
			if v <= old || d.completed.CompareAndSwap(old, v) {
				break
			}
		}
	}
	return v, r
}

// waitValue waits until the timeline reaches value. It polls in slices of at most 100 ms so that another goroutine's
// loss ends the wait, re-reading the counter between slices; the device counts as lost when the counter does not
// advance for the lost timeout. It never holds d.mu.
func (d *vkDevice) waitValue(ctx context.Context, value uint64, op string, timeout time.Duration) error {
	if d.completed.Load() >= value {
		return nil
	}
	lastSeen := d.completed.Load()
	progress := time.Now()
	for {
		if err := d.lostError(op); err != nil {
			return err
		}
		if err := ctx.Err(); err != nil {
			return err
		}
		sem, val := d.timeline, value
		wi := vk.NewSemaphoreWaitInfo()
		wi.SemaphoreCount = 1
		wi.PSemaphores = &sem
		wi.PValues = &val
		r := d.fns.WaitSemaphores(d.handle, &wi, uint64(vkWaitSlice))
		runtime.KeepAlive(&sem)
		runtime.KeepAlive(&val)
		switch r {
		case vk.Success:
			for {
				old := d.completed.Load()
				if value <= old || d.completed.CompareAndSwap(old, value) {
					break
				}
			}
			return nil
		case vk.Timeout:
			cur, rr := d.readCounter()
			if rr != vk.Success {
				return d.fail(op, rr)
			}
			if cur >= value {
				return nil
			}
			if cur != lastSeen {
				lastSeen, progress = cur, time.Now()
				continue
			}
			if timeout != driver.InfiniteTimeout && time.Since(progress) >= timeout {
				return d.setLost(driver.LostInfo{
					Reason: driver.LostNoProgress,
					Op:     op,
					Msg: fmt.Sprintf("no submission finished for %v while waiting for value %d (last completed %d)",
						timeout, value, cur),
				})
			}
		default:
			return d.fail(op, r)
		}
	}
}

// ---- recording ----

func (d *vkDevice) memBarrier(cb vk.CommandBuffer, srcStage, dstStage vk.PipelineStageFlags, src, dst vk.AccessFlags) {
	mb := vk.NewMemoryBarrier()
	mb.SrcAccessMask = src
	mb.DstAccessMask = dst
	d.fns.CmdPipelineBarrier(cb, srcStage, dstStage, 0, 1, &mb, 0, nil, 0, nil)
}

// fullBarrier orders everything recorded or submitted before it ahead of everything after it.
func (d *vkDevice) fullBarrier(cb vk.CommandBuffer) {
	clear(d.recDst)
	clear(d.recImg)
	d.memBarrier(cb, vk.PipelineStageAllCommandsBit, vk.PipelineStageAllCommandsBit,
		vk.AccessMemoryWriteBit, vk.AccessMemoryReadBit|vk.AccessMemoryWriteBit)
}

// ensureRec opens the recording command buffer if there is none; d.mu is held. The first command is a barrier
// against everything already submitted: a barrier's first scope includes earlier submissions on the queue.
func (d *vkDevice) ensureRec() error {
	if d.rec != 0 {
		return nil
	}
	var cb vk.CommandBuffer
	if n := len(d.idleCBs); n > 0 {
		cb = d.idleCBs[n-1]
		d.idleCBs = d.idleCBs[:n-1]
		if r := d.fns.ResetCommandBuffer(cb, 0); r != vk.Success {
			d.idleCBs = append(d.idleCBs, cb)
			return d.fail("vkResetCommandBuffer", r)
		}
	} else {
		ai := vk.NewCommandBufferAllocateInfo()
		ai.CommandPool = d.pool
		ai.Level = vk.CommandBufferLevelPrimary
		ai.CommandBufferCount = 1
		if r := d.fns.AllocateCommandBuffers(d.handle, &ai, &cb); r != vk.Success {
			return d.fail("vkAllocateCommandBuffers", r)
		}
		d.registerHandle(uint64(cb))
	}
	bi := vk.NewCommandBufferBeginInfo()
	bi.Flags = vk.CommandBufferUsageOneTimeSubmitBit
	if r := d.fns.BeginCommandBuffer(cb, &bi); r != vk.Success {
		d.idleCBs = append(d.idleCBs, cb)
		return d.fail("vkBeginCommandBuffer", r)
	}
	d.fullBarrier(cb)
	d.rec = cb
	d.recDst = map[*vkBuffer]bool{}
	d.recImg = map[*vkTexture]bool{}
	return nil
}

// flush ends the open recording and submits it; the returned value is what the timeline reaches when it has run.
func (d *vkDevice) flush() (uint64, error) {
	if d.rec == 0 {
		return d.last, nil
	}
	cb := d.rec
	d.fullBarrier(cb)
	if r := d.fns.EndCommandBuffer(cb); r != vk.Success {
		return 0, d.fail("vkEndCommandBuffer", r)
	}
	d.rec = 0
	d.recDst = nil
	d.recImg = nil
	value := d.last + 1
	si := vk.NewSubmitInfo()
	si.CommandBufferCount = 1
	si.PCommandBuffers = &cb
	// Signal the timeline, and a binary semaphore too when a swapchain asked for one (see vkSwapchain.Present).
	sems := [2]vk.Semaphore{d.timeline, d.sigSem}
	vals := [2]uint64{value, 0}
	si.SignalSemaphoreCount = 1
	if d.sigSem != 0 {
		si.SignalSemaphoreCount = 2
	}
	si.PSignalSemaphores = &sems[0]
	ti := vk.NewTimelineSemaphoreSubmitInfo()
	ti.SignalSemaphoreValueCount = si.SignalSemaphoreCount
	ti.PSignalSemaphoreValues = &vals[0]
	waitSem, waitVal := d.waitSem, uint64(0)
	stage := vk.PipelineStageAllCommandsBit
	if waitSem != 0 {
		si.WaitSemaphoreCount = 1
		si.PWaitSemaphores = &waitSem
		si.PWaitDstStageMask = &stage
		ti.WaitSemaphoreValueCount = 1
		ti.PWaitSemaphoreValues = &waitVal
	}
	d.waitSem, d.sigSem = 0, 0
	si.PNext = unsafe.Pointer(&ti)
	r := d.fns.QueueSubmit(d.queue, 1, &si, 0)
	runtime.KeepAlive(&cb)
	runtime.KeepAlive(&sems)
	runtime.KeepAlive(&vals)
	runtime.KeepAlive(&ti)
	runtime.KeepAlive(&waitSem)
	runtime.KeepAlive(&waitVal)
	runtime.KeepAlive(&stage)
	if r != vk.Success {
		return 0, d.fail("vkQueueSubmit", r)
	}
	d.last = value
	d.inflight = append(d.inflight, vkInflight{cb, value})
	for _, c := range d.recChunk {
		c.busyUntil = value
		c.inRec = false
	}
	d.recChunk = d.recChunk[:0]
	return value, nil
}

// reap recycles finished command buffers and runs the deferred releases whose submissions have finished; d.mu is held.
func (d *vkDevice) reap() {
	if d.last == 0 && len(d.deferred) == 0 {
		return
	}
	done := d.completed.Load()
	if done < d.last {
		if v, r := d.readCounter(); r == vk.Success {
			done = v
		}
	}
	n := 0
	for _, f := range d.inflight {
		if f.value <= done {
			d.idleCBs = append(d.idleCBs, f.cb)
		} else {
			d.inflight[n] = f
			n++
		}
	}
	d.inflight = d.inflight[:n]
	// A release may schedule another (a bind group drops its layout), so run them off a detached list.
	list := d.deferred
	d.deferred = nil
	var keep []vkDeferred
	for _, f := range list {
		if f.value <= done {
			f.free()
		} else {
			keep = append(keep, f)
		}
	}
	d.deferred = append(keep, d.deferred...)
}

// ---- staging ----

func (d *vkDevice) newChunk() (*vkStageChunk, error) {
	bi := vk.NewBufferCreateInfo()
	bi.Size = vkStageChunkSize
	bi.Usage = vk.BufferUsageTransferSrcBit
	var buf vk.Buffer
	if r := d.fns.CreateBuffer(d.handle, &bi, nil, &buf); r != vk.Success {
		return nil, d.fail("vkCreateBuffer", r)
	}
	d.registerHandle(uint64(buf))
	var req vk.MemoryRequirements
	d.fns.GetBufferMemoryRequirements(d.handle, buf, &req)
	al, err := d.alloc.alloc(req, vkMemWant{required: vk.MemoryPropertyHostVisibleBit, preferred: vk.MemoryPropertyHostCoherentBit}, false, true)
	if err != nil {
		d.fns.DestroyBuffer(d.handle, buf, nil)
		d.unregisterHandle(uint64(buf))
		return nil, fmt.Errorf("staging memory: %w", err)
	}
	mem, off := al.memory()
	if r := d.fns.BindBufferMemory(d.handle, buf, mem, vk.DeviceSize(off)); r != vk.Success {
		d.alloc.release(al)
		d.fns.DestroyBuffer(d.handle, buf, nil)
		d.unregisterHandle(uint64(buf))
		return nil, d.fail("vkBindBufferMemory", r)
	}
	return &vkStageChunk{buf: buf, al: al, ptr: al.ptr(), size: vkStageChunkSize}, nil
}

func (d *vkDevice) stagingBytes() uint64 {
	return uint64(len(d.chunks)) * vkStageChunkSize
}

// stageAlloc reserves n (<= chunk size) bytes of staging memory for the open recording; d.mu is held.
func (d *vkDevice) stageAlloc(ctx context.Context, n uint64) (*vkStageChunk, uint64, error) {
	n = (n + vkStageAlign - 1) &^ (vkStageAlign - 1)
	if k := len(d.recChunk); k > 0 {
		if c := d.recChunk[k-1]; c.off+n <= c.size {
			off := c.off
			c.off += n
			return c, off, nil
		}
	}
	for {
		d.reap()
		done := d.completed.Load()
		for _, c := range d.chunks {
			if !c.inRec && c.busyUntil <= done {
				c.off = n
				c.inRec = true
				d.recChunk = append(d.recChunk, c)
				return c, 0, nil
			}
		}
		if d.stagingBytes()+vkStageChunkSize <= vkStageBudget {
			c, err := d.newChunk()
			if err != nil {
				return nil, 0, err
			}
			d.chunks = append(d.chunks, c)
			c.off = n
			c.inRec = true
			d.recChunk = append(d.recChunk, c)
			return c, 0, nil
		}
		// Budget full: submit what is recorded, then wait for the oldest chunk to come free. A caller whose context has
		// ended does not start that wait.
		if err := ctx.Err(); err != nil {
			return nil, 0, err
		}
		if _, err := d.flush(); err != nil {
			return nil, 0, err
		}
		oldest := ^uint64(0)
		for _, c := range d.chunks {
			oldest = min(oldest, c.busyUntil)
		}
		if err := d.waitValue(ctx, oldest, "staging", d.opts.LostTimeout); err != nil {
			return nil, 0, err
		}
		if err := d.ensureRec(); err != nil {
			return nil, 0, err
		}
	}
}

// ---- driver.Device ----

// Adapter implements driver.Device.
func (d *vkDevice) Adapter() driver.AdapterInfo { return d.ad.info }

// Capabilities implements driver.Device.
func (d *vkDevice) Capabilities() driver.Capabilities { return d.caps }

// MemoryStats implements driver.Device.
func (d *vkDevice) MemoryStats() driver.MemoryStats {
	d.mu.Lock()
	if !d.closed {
		d.reap()
	}
	used, live, staging := d.usedBytes, d.liveBuffers, d.stagingBytes()
	d.mu.Unlock()
	reserved, _, _ := d.alloc.stats()
	return driver.MemoryStats{ReservedBytes: reserved, UsedBytes: used, Allocations: live, StagingBytes: staging}
}

// Write implements driver.Device.
func (d *vkDevice) Write(dst driver.Buffer, offset uint64, data []byte) error {
	return d.WriteContext(context.Background(), dst, offset, data)
}

// WriteContext implements driver.ContextDevice. The only wait a write can have is for staging memory (the budget is full
// and the oldest chunk is still in use by the GPU); ctx ends that wait. The chunks recorded before it stay recorded, so a
// write that ends with ctx's error has written an unspecified part of its range.
func (d *vkDevice) WriteContext(ctx context.Context, dst driver.Buffer, offset uint64, data []byte) error {
	b := dst.(*vkBuffer)
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("Write"); err != nil {
		return err
	}
	for len(data) > 0 {
		n := min(uint64(len(data)), vkStageChunkSize)
		if err := d.ensureRec(); err != nil {
			return err
		}
		c, off, err := d.stageAlloc(ctx, n)
		if err != nil {
			return err
		}
		copy(ffi.Bytes(c.ptr+uintptr(off), int(n)), data[:n])
		d.alloc.flushRange(c.al, off, n)
		// Two writes to one buffer in a recording must land in order, so a barrier separates them.
		if d.recDst[b] {
			d.memBarrier(d.rec, vk.PipelineStageTransferBit, vk.PipelineStageTransferBit, vk.AccessTransferWriteBit, vk.AccessTransferWriteBit)
			clear(d.recDst)
		}
		d.recDst[b] = true
		region := vk.BufferCopy{SrcOffset: vk.DeviceSize(off), DstOffset: vk.DeviceSize(offset), Size: vk.DeviceSize(n)}
		d.fns.CmdCopyBuffer(d.rec, c.buf, b.buf, 1, &region)
		data = data[n:]
		offset += n
	}
	return nil
}

// Submit implements driver.Device.
func (d *vkDevice) Submit(cmds []driver.Command) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("Submit"); err != nil {
		return err
	}
	if err := d.ensureRec(); err != nil {
		return err
	}
	for _, c := range cmds {
		switch c := c.(type) {
		case driver.CopyBuffer:
			s, t := c.Src.(*vkBuffer), c.Dst.(*vkBuffer)
			d.fullBarrier(d.rec)
			clear(d.recDst)
			region := vk.BufferCopy{SrcOffset: vk.DeviceSize(c.SrcOffset), DstOffset: vk.DeviceSize(c.DstOffset), Size: vk.DeviceSize(c.Size)}
			d.fns.CmdCopyBuffer(d.rec, s.buf, t.buf, 1, &region)
		case driver.ComputePass:
			d.recordPass(c)
		case driver.RenderPass:
			if err := d.recordRender(c); err != nil {
				return err
			}
		case driver.CopyBufferToTexture:
			if err := d.recordCopyBufferToTexture(c); err != nil {
				return err
			}
		case driver.CopyTextureToBuffer:
			if err := d.recordCopyTextureToBuffer(c); err != nil {
				return err
			}
		case driver.CopyTexture:
			d.recordCopyTexture(c)
		case driver.GenerateMips:
			if err := d.recordGenerateMips(c); err != nil {
				return err
			}
		default:
			return fmt.Errorf("vulkan: unsupported command %T: %w", c, driver.ErrCommandFailed)
		}
	}
	_, err := d.flush()
	if err == nil {
		d.reap()
	}
	return err
}

// WaitIdle implements driver.Device.
func (d *vkDevice) WaitIdle(ctx context.Context) error {
	d.mu.Lock()
	if err := d.lostError("WaitIdle"); err != nil {
		d.mu.Unlock()
		return err
	}
	v, err := d.flush()
	d.mu.Unlock()
	if err != nil {
		return err
	}
	if err := d.waitValue(ctx, v, "WaitIdle", d.opts.LostTimeout); err != nil {
		return err
	}
	d.mu.Lock()
	d.reap()
	d.mu.Unlock()
	return nil
}

// vkRead is a started read: the submission value that fills a host-visible buffer and the destination.
type vkRead struct {
	value uint64
	buf   vk.Buffer
	al    *vkAllocation
	size  uint64
	into  []byte
	// unpack, when set, converts the bytes read back (the buffer's layout) into into.
	unpack func(dst, src []byte)
	done   chan struct{}
	err    error
}

// Done implements driver.Pending.
func (r *vkRead) Done() <-chan struct{} { return r.done }

// Err implements driver.Pending.
func (r *vkRead) Err() error { return r.err }

// Read implements driver.Device.
func (d *vkDevice) Read(src driver.Buffer, offset uint64, into []byte) (driver.Pending, error) {
	s := src.(*vkBuffer)
	d.mu.Lock()
	defer d.mu.Unlock()
	return d.startRead("Read", uint64(len(into)), into, nil, func(buf vk.Buffer) {
		region := vk.BufferCopy{SrcOffset: vk.DeviceSize(offset), DstOffset: 0, Size: vk.DeviceSize(len(into))}
		d.fns.CmdCopyBuffer(d.rec, s.buf, buf, 1, &region)
	})
}

// startRead makes a host-visible buffer of size bytes, records record(buf) behind a full barrier into the open
// recording (the callback fills the buffer by a transfer), submits, and returns the read that copies the result into
// the slice when the submission has finished; d.mu is held.
func (d *vkDevice) startRead(op string, size uint64, into []byte, unpack func(dst, src []byte), record func(buf vk.Buffer)) (driver.Pending, error) {
	if err := d.lostError(op); err != nil {
		return nil, err
	}
	bi := vk.NewBufferCreateInfo()
	bi.Size = vk.DeviceSize(size)
	bi.Usage = vk.BufferUsageTransferDstBit
	var buf vk.Buffer
	if r := d.fns.CreateBuffer(d.handle, &bi, nil, &buf); r != vk.Success {
		return nil, d.fail("vkCreateBuffer", r)
	}
	d.registerHandle(uint64(buf))
	cleanup := func() {
		d.fns.DestroyBuffer(d.handle, buf, nil)
		d.unregisterHandle(uint64(buf))
	}
	var req vk.MemoryRequirements
	d.fns.GetBufferMemoryRequirements(d.handle, buf, &req)
	al, err := d.alloc.alloc(req, vkMemWant{required: vk.MemoryPropertyHostVisibleBit, preferred: vk.MemoryPropertyHostCachedBit | vk.MemoryPropertyHostCoherentBit}, false, false)
	if err != nil {
		cleanup()
		return nil, fmt.Errorf("readback memory: %w", err)
	}
	mem, moff := al.memory()
	if r := d.fns.BindBufferMemory(d.handle, buf, mem, vk.DeviceSize(moff)); r != vk.Success {
		d.alloc.release(al)
		cleanup()
		return nil, d.fail("vkBindBufferMemory", r)
	}
	if err := d.ensureRec(); err != nil {
		d.alloc.release(al)
		cleanup()
		return nil, err
	}
	d.fullBarrier(d.rec)
	clear(d.recDst)
	record(buf)
	d.memBarrier(d.rec, vk.PipelineStageTransferBit, vk.PipelineStageHostBit, vk.AccessTransferWriteBit, vk.AccessHostReadBit)
	v, err := d.flush()
	if err != nil {
		// The recording was not submitted; the buffer is unused and can go at once.
		d.alloc.release(al)
		cleanup()
		return nil, err
	}
	r := &vkRead{value: v, buf: buf, al: al, size: size, into: into, unpack: unpack, done: make(chan struct{})}
	d.readers = append(d.readers, r)
	if !d.readerOn {
		d.readerOn = true
		d.readerWG.Add(1)
		go d.readLoop()
	}
	d.reap()
	return r, nil
}

// readLoop finishes started reads in submission order, one at a time, waiting on the timeline for each.
func (d *vkDevice) readLoop() {
	defer d.readerWG.Done()
	for {
		d.mu.Lock()
		if len(d.readers) == 0 {
			d.readerOn = false
			d.mu.Unlock()
			return
		}
		r := d.readers[0]
		d.mu.Unlock()

		err := d.waitValue(context.Background(), r.value, "ReadBuffer", d.opts.LostTimeout)
		if err == nil {
			d.alloc.invalidateRange(r.al, 0, r.size)
			if r.unpack != nil {
				r.unpack(r.into, ffi.Bytes(r.al.ptr(), int(r.size)))
			} else {
				copy(r.into, ffi.Bytes(r.al.ptr(), int(r.size)))
			}
		}
		d.mu.Lock()
		d.readers = d.readers[1:]
		if err == nil {
			d.releaseRead(r)
		} else {
			// The submission may still be running on a lost device: keep its buffer until teardown has waited for it.
			d.deferred = append(d.deferred, vkDeferred{value: r.value, free: func() { d.releaseRead(r) }})
		}
		d.mu.Unlock()
		r.err = err
		close(r.done)
		if le, ok := err.(*driver.LostError); ok {
			d.notifyLost(le.Info)
		}
	}
}

func (d *vkDevice) releaseRead(r *vkRead) {
	d.fns.DestroyBuffer(d.handle, r.buf, nil)
	d.unregisterHandle(uint64(r.buf))
	d.alloc.release(r.al)
}

// notifyLost tells the root about a loss found off the call path, once.
func (d *vkDevice) notifyLost(info driver.LostInfo) {
	d.onLost.Do(func() {
		if d.opts.OnLost != nil {
			d.opts.OnLost(info)
		}
	})
}
