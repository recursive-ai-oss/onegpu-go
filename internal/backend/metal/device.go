//go:build darwin && arm64

package metal

import (
	"context"
	"fmt"
	"sort"
	"strings"
	"sync"
	"sync/atomic"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/ffi"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

// MTLCommandBufferStatus (MTLCommandBuffer.h).
const (
	cbCompleted = 4
	cbError     = 5
)

// MTLCommandBufferError codes (MTLCommandBuffer.h).
const (
	cbErrTimeout       = 2
	cbErrPageFault     = 3
	cbErrAccessRevoked = 4
	cbErrOutOfMemory   = 8
	cbErrDeviceRemoved = 11
)

// MTLResourceOptions: storage mode in bits 4..7 (MTLResource.h).
const (
	mtlStorageShared  = 0 << 4
	mtlStoragePrivate = 2 << 4
)

// mtlDevice is an open device: one command queue, ordered like the library's own submissions.
type mtlDevice struct {
	ad      mtlAdapter
	opts    driver.OpenOptions
	caps    driver.Capabilities
	dev     objc.ID
	queue   objc.ID
	unified bool

	tsSet   objc.ID // the timestamp counter set (retained), 0 when none
	tsMu    sync.Mutex
	tsRatio float64 // nanoseconds per GPU timestamp tick, 0 until calibrated
	tsGPU0  uint64
	tsAt    time.Time
	live    map[objc.ID]string // owned objects not yet closed (what each is), released when the device closes

	lostInfo atomic.Pointer[driver.LostInfo]
	lostOnce sync.Once

	// mu guards inflight, cmdErr, closed and the stats.
	mu       sync.Mutex
	inflight []objc.ID // retained command buffers committed and not yet seen complete, in commit order
	cmdErr   error     // a failure seen on a finished command buffer that did not lose the device
	closed   bool
	used     uint64
	allocs   uint64
	staging  uint64

	readers sync.WaitGroup

	msgMu sync.Mutex
	msgs  []string
}

func mtlOpen(a mtlAdapter, opts driver.OpenOptions) (driver.Device, error) {
	d := &mtlDevice{ad: a, opts: opts, dev: a.id, unified: a.unified, live: map[objc.ID]string{}}
	objc.Pool(func() {
		// The queue's default limit of 64 uncommitted-or-running command buffers would make Submit block under load.
		d.queue = objc.Msg(a.id, sNewQueue, 1024)
		d.caps = mtlCapabilities(a.id)
		d.setupTimestamps()
	})
	if d.queue == 0 {
		return nil, fmt.Errorf("metal: cannot create a command queue on %s: %w", a.info.Name, driver.ErrCommandFailed)
	}
	return d, nil
}

// Adapter implements driver.Device.
func (d *mtlDevice) Adapter() driver.AdapterInfo { return d.ad.info }

// Capabilities implements driver.Device.
func (d *mtlDevice) Capabilities() driver.Capabilities { return d.caps }

func (d *mtlDevice) addMessage(m string) {
	d.msgMu.Lock()
	d.msgs = append(d.msgs, m)
	d.msgMu.Unlock()
}

// TakeValidationMessages implements driver.Device. Metal's API and shader validation abort the process when they are
// switched on and find an error, so what is collected here are the errors Metal reports on finished command buffers.
func (d *mtlDevice) TakeValidationMessages() []string {
	d.msgMu.Lock()
	defer d.msgMu.Unlock()
	out := d.msgs
	d.msgs = nil
	return out
}

// MemoryStats implements driver.Device.
func (d *mtlDevice) MemoryStats() driver.MemoryStats {
	d.mu.Lock()
	defer d.mu.Unlock()
	return driver.MemoryStats{ReservedBytes: d.used + d.staging, UsedBytes: d.used, Allocations: d.allocs, StagingBytes: d.staging}
}

// ---- loss and failures ----

func (d *mtlDevice) lostError(op string) error {
	if li := d.lostInfo.Load(); li != nil {
		l := *li
		l.Operation = op
		return &driver.LostError{Info: l}
	}
	return nil
}

func (d *mtlDevice) declareLost(info driver.LostInfo) {
	d.lostOnce.Do(func() {
		d.lostInfo.Store(&info)
		if d.opts.OnLost != nil {
			go d.opts.OnLost(info)
		}
	})
}

// failure turns the error of a finished command buffer into the error a call returns, declaring the device lost when
// the error is one that ends a device's life.
func (d *mtlDevice) failure(op string, e *objc.Error) error {
	d.addMessage("command buffer failed: " + e.Text)
	switch e.Code {
	case cbErrDeviceRemoved, cbErrAccessRevoked, cbErrPageFault, cbErrTimeout:
		info := driver.LostInfo{Reason: driver.LostReported, Operation: op, Message: e.Text}
		d.declareLost(info)
		return &driver.LostError{Info: info}
	case cbErrOutOfMemory:
		return fmt.Errorf("metal: %s: %s: %w", op, e.Text, driver.ErrOutOfMemory)
	}
	return fmt.Errorf("metal: %s: %s: %w", op, e.Text, driver.ErrCommandFailed)
}

// cbFailure reads the error of a command buffer that finished with status error; inside a pool.
func (d *mtlDevice) cbFailure(op string, cb objc.ID) error {
	e := objc.NewError(objc.Msg(cb, sError))
	if e == nil {
		e = &objc.Error{Text: "unknown error", Code: 1}
	}
	return d.failure(op, e)
}

// prune releases the command buffers that have finished and records the first failure among them; d.mu is held, inside a pool.
func (d *mtlDevice) prune() {
	keep := d.inflight[:0]
	for _, cb := range d.inflight {
		st := objc.Msg(cb, sStatus)
		if st < cbCompleted {
			keep = append(keep, cb)
			continue
		}
		if st == cbError {
			if err := d.cbFailure("Submit", cb); d.cmdErr == nil {
				d.cmdErr = err
			}
		}
		objc.Release(cb)
	}
	for i := len(keep); i < len(d.inflight); i++ {
		d.inflight[i] = 0
	}
	d.inflight = keep
}

// takeErr returns and clears the failure recorded by prune; d.mu is held.
func (d *mtlDevice) takeErr() error {
	if lost := d.lostError("Submit"); lost != nil {
		return lost
	}
	e := d.cmdErr
	d.cmdErr = nil
	return e
}

// commit commits cb and keeps it (retained) until it is seen complete; d.mu is held, inside a pool.
func (d *mtlDevice) commit(cb objc.ID) {
	objc.Msg(cb, sCommit)
	d.inflight = append(d.inflight, objc.Retain(cb))
}

// newCommandBuffer returns an autoreleased command buffer, or 0 when the queue gives none.
func (d *mtlDevice) newCommandBuffer() objc.ID { return objc.Msg(d.queue, sCommandBuffer) }

// own registers an owned object so that closing the device releases what its users left open.
func (d *mtlDevice) own(id objc.ID, what string) {
	d.mu.Lock()
	d.live[id] = what
	d.mu.Unlock()
}

// disown releases an object registered with own, once.
func (d *mtlDevice) disown(id objc.ID) {
	d.mu.Lock()
	_, ok := d.live[id]
	delete(d.live, id)
	d.mu.Unlock()
	if ok {
		objc.Release(id)
	}
}

// ---- buffers ----

type mtlBuffer struct {
	d        *mtlDevice
	id       objc.ID
	size     uint64
	contents uintptr // shared storage only
	closed   bool
}

// CreateBuffer implements driver.Device. Apple silicon shares memory with the CPU, so buffers use shared storage and
// the host can map them; a discrete GPU gets private storage and every transfer goes through a blit.
func (d *mtlDevice) CreateBuffer(desc driver.BufferDesc) (driver.Buffer, error) {
	if err := d.lostError("CreateBuffer"); err != nil {
		return nil, err
	}
	b := &mtlBuffer{d: d, size: desc.Size}
	opts := uintptr(mtlStorageShared)
	if !d.unified {
		opts = mtlStoragePrivate
	}
	objc.Pool(func() {
		b.id = objc.Msg(d.dev, sNewBuffer, uintptr(desc.Size), opts)
		if b.id == 0 {
			return
		}
		if d.unified {
			b.contents = objc.Msg(b.id, sContents)
		}
		if desc.Label != "" {
			s := objc.NewString([]byte(desc.Label))
			objc.Msg(b.id, sSetLabel, s)
			objc.Release(s)
		}
	})
	if b.id == 0 {
		return nil, fmt.Errorf("metal: cannot allocate a buffer of %d bytes: %w", desc.Size, driver.ErrOutOfMemory)
	}
	d.mu.Lock()
	d.used += desc.Size
	d.allocs++
	d.live[b.id] = fmt.Sprintf("buffer of %d bytes", desc.Size)
	d.mu.Unlock()
	return b, nil
}

// Close implements driver.Buffer. Command buffers hold their own references to what they use, so work already
// committed still completes.
func (b *mtlBuffer) Close() error {
	d := b.d
	d.mu.Lock()
	if b.closed {
		d.mu.Unlock()
		return nil
	}
	b.closed = true
	d.used -= b.size
	d.allocs--
	_, owned := d.live[b.id]
	delete(d.live, b.id)
	d.mu.Unlock()
	if owned { // not already released by Close of the device
		objc.Release(b.id)
	}
	return nil
}

// stagingBuffer makes a shared buffer for one transfer; inside a pool. The result is owned.
func (d *mtlDevice) stagingBuffer(n uint64) objc.ID {
	return objc.Msg(d.dev, sNewBuffer, uintptr(n), mtlStorageShared)
}

// Write implements driver.Device. When nothing is in flight and the buffer is host-visible the bytes are copied
// directly; otherwise they go through a staging buffer and a blit on the queue, which orders them after every earlier
// submission and before every later one.
func (d *mtlDevice) Write(dst driver.Buffer, offset uint64, data []byte) error {
	if err := d.lostError("Write"); err != nil {
		return err
	}
	b := dst.(*mtlBuffer)
	if len(data) == 0 {
		return nil
	}
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		if b.contents != 0 && len(d.inflight) == 0 {
			copy(ffi.Bytes(b.contents+uintptr(offset), len(data)), data)
			return
		}
		st := objc.Msg(d.dev, sNewBufferBytes, uintptr(unsafe.Pointer(&data[0])), uintptr(len(data)), mtlStorageShared)
		if st == 0 {
			err = fmt.Errorf("metal: cannot allocate %d bytes of staging: %w", len(data), driver.ErrOutOfMemory)
			return
		}
		defer objc.Release(st)
		cb := d.newCommandBuffer()
		enc := objc.Msg(cb, sBlitEncoder)
		objc.Msg(enc, sCopyBuf, st, 0, b.id, uintptr(offset), uintptr(len(data)))
		objc.Msg(enc, sEndEncoding)
		d.commit(cb)
	})
	return err
}

// mtlRead is a read in flight.
type mtlRead struct {
	done chan struct{}
	err  error
}

func (r *mtlRead) Done() <-chan struct{} { return r.done }
func (r *mtlRead) Err() error            { return r.err }

// finishedRead is a Pending that is already done.
func finishedRead(err error) driver.Pending {
	r := &mtlRead{done: make(chan struct{}), err: err}
	close(r.done)
	return r
}

// Read implements driver.Device.
func (d *mtlDevice) Read(src driver.Buffer, offset uint64, into []byte) (driver.Pending, error) {
	if err := d.lostError("Read"); err != nil {
		return nil, err
	}
	b := src.(*mtlBuffer)
	if len(into) == 0 {
		return finishedRead(nil), nil
	}
	var st, cb objc.ID
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		st = d.stagingBuffer(uint64(len(into)))
		if st == 0 {
			err = fmt.Errorf("metal: cannot allocate %d bytes of staging: %w", len(into), driver.ErrOutOfMemory)
			return
		}
		cb = d.newCommandBuffer()
		enc := objc.Msg(cb, sBlitEncoder)
		objc.Msg(enc, sCopyBuf, b.id, uintptr(offset), st, 0, uintptr(len(into)))
		objc.Msg(enc, sEndEncoding)
		d.commit(cb)
		objc.Retain(cb) // the waiter's own reference
		d.staging += uint64(len(into))
	})
	if err != nil {
		return nil, err
	}
	r := &mtlRead{done: make(chan struct{})}
	n := uint64(len(into))
	d.readers.Add(1)
	go func() {
		defer d.readers.Done()
		defer close(r.done)
		r.err = d.waitRead(cb, st, into, n)
	}()
	return r, nil
}

// waitRead blocks until the copy into the staging buffer finishes, then copies the bytes out and releases both objects.
func (d *mtlDevice) waitRead(cb, st objc.ID, into []byte, n uint64) error {
	var err error
	objc.Pool(func() {
		objc.Msg(cb, sWait)
		if objc.Msg(cb, sStatus) == cbError {
			err = d.cbFailure("Read", cb)
		} else {
			copy(into, ffi.Bytes(objc.Msg(st, sContents), len(into)))
		}
		objc.Release(cb)
		objc.Release(st)
	})
	d.mu.Lock()
	d.staging -= n
	d.mu.Unlock()
	return err
}

// ---- submit, wait, close ----

// Submit implements driver.Device.
func (d *mtlDevice) Submit(cmds []driver.Command) error {
	if err := d.lostError("Submit"); err != nil {
		return err
	}
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		cb := d.newCommandBuffer()
		if cb == 0 {
			err = fmt.Errorf("metal: the command queue returned no command buffer: %w", driver.ErrCommandFailed)
			return
		}
		for _, c := range cmds {
			if err = d.encode(cb, c); err != nil {
				return
			}
		}
		d.commit(cb)
	})
	return err
}

// encode records one command into cb; inside a pool.
func (d *mtlDevice) encode(cb objc.ID, c driver.Command) error {
	switch c := c.(type) {
	case driver.CopyBuffer:
		enc := objc.Msg(cb, sBlitEncoder)
		objc.Msg(enc, sCopyBuf, c.Src.(*mtlBuffer).id, uintptr(c.SrcOffset), c.Dst.(*mtlBuffer).id, uintptr(c.DstOffset), uintptr(c.Size))
		objc.Msg(enc, sEndEncoding)
		return nil
	case driver.ComputePass:
		return d.encodeCompute(cb, c)
	case driver.RenderPass:
		return d.encodeRender(cb, c)
	}
	return d.encodeTexture(cb, c)
}

// WaitIdle implements driver.Device.
func (d *mtlDevice) WaitIdle(ctx context.Context) error {
	if err := d.lostError("WaitIdle"); err != nil {
		return err
	}
	var cb objc.ID
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		// An empty command buffer on the same queue finishes after every command buffer committed before it.
		cb = d.newCommandBuffer()
		d.commit(cb)
		objc.Retain(cb)
	})
	done := make(chan struct{})
	go func() {
		objc.Pool(func() { objc.Msg(cb, sWait) })
		close(done)
	}()
	select {
	case <-done:
	case <-ctx.Done():
		// The waiter still holds its reference and releases it when the marker finishes.
		go func() { <-done; objc.Release(cb) }()
		return ctx.Err()
	}
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		err = d.takeErr()
	})
	objc.Release(cb)
	return err
}

// lostCloseLimit is how long Close waits on a lost device for work to finish.
const lostCloseLimit = 5 * time.Second

// Close implements driver.Device.
func (d *mtlDevice) Close(lost bool) error {
	d.mu.Lock()
	if d.closed {
		d.mu.Unlock()
		return nil
	}
	d.closed = true
	d.mu.Unlock()
	finished := make(chan struct{})
	go func() {
		d.readers.Wait()
		close(finished)
	}()
	if lost {
		select {
		case <-finished:
		case <-time.After(lostCloseLimit):
		}
	} else {
		<-finished
	}
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		if !lost {
			// Let work that is still running finish before the queue goes: a command buffer keeps what it uses alive, but
			// its completion on a released queue is not something to rely on.
			for _, cb := range d.inflight {
				objc.Msg(cb, sWait)
			}
		}
		d.prune()
		for _, cb := range d.inflight {
			objc.Release(cb)
		}
		d.inflight = nil
		var leaks []string
		for id, what := range d.live {
			if strings.HasPrefix(what, "buffer") {
				leaks = append(leaks, "WARNING: leaked at device close: "+what)
			}
			objc.Release(id)
		}
		// Like a validation layer at device destruction, name the buffers the caller never closed (in a fixed order); pipelines,
		// textures and the like are owned by objects the root closes with the device.
		sort.Strings(leaks)
		for _, m := range leaks {
			d.addMessage(m)
		}
		d.live = nil
		objc.Release(d.tsSet)
		objc.Release(d.queue)
	})
	return nil
}
