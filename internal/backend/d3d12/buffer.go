//go:build windows && amd64

package d3d12

import (
	"context"
	"errors"
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// buffer is a buffer in a default heap. Its resource is allocated in whole 256-byte units (the size a constant buffer
// view needs); size is what the caller asked for.
type buffer struct {
	d      *device
	res    com
	size   uint64
	asize  uint64
	gpu    uint64 // GPU virtual address
	usage  driver.BufferUsage
	state  uint32 // the state the queue will find it in once every recorded command has run; guarded by d.mu
	closed bool
}

// CreateBuffer implements driver.Device.
func (d *device) CreateBuffer(desc driver.BufferDesc) (driver.Buffer, error) {
	if err := d.lostError("CreateBuffer"); err != nil {
		return nil, err
	}
	b := &buffer{d: d, size: desc.Size, usage: desc.Usage, asize: alignUp(desc.Size, 256)}
	flags := uint32(0)
	if desc.Usage&driver.BufferStorage != 0 {
		flags |= resFlagUAV
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	res, err := d.newBuffer(heapDefault, b.asize, flags, stateCommon)
	if err != nil {
		var h hres
		if errors.As(err, &h) && uint32(h) == 0x8007000E {
			return nil, fmt.Errorf("d3d12: cannot allocate a buffer of %d bytes: %w", desc.Size, driver.ErrOutOfMemory)
		}
		return nil, d.failure("CreateCommittedResource", err)
	}
	b.res = res
	b.gpu = b.gpuAddress()
	if desc.Label != "" {
		setName(res, desc.Label)
	}
	d.used += b.asize
	d.allocs++
	d.live[b] = struct{}{}
	return b, nil
}

func setName(o com, label string) {
	m := utf16z(label)
	o.call(6, m.addr(0)) // SetName
	m.free()
}

// Close implements driver.Buffer. D3D12 does not keep a resource alive for work that uses it, so the release waits for
// the queue to pass everything submitted so far.
func (b *buffer) Close() error {
	d := b.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if b.closed {
		return nil
	}
	b.closed = true
	if _, ok := d.live[b]; !ok { // the device closed first and took it
		return nil
	}
	delete(d.live, b)
	d.used -= b.asize
	d.allocs--
	res := b.res
	d.deferRelease(func() { res.release() })
	d.reclaim()
	return nil
}

// Write implements driver.Device: the bytes go through an upload buffer and a copy on the queue, which orders them after
// every earlier submission and before every later one.
func (d *device) Write(dst driver.Buffer, offset uint64, data []byte) error {
	if err := d.lostError("Write"); err != nil {
		return err
	}
	if len(data) == 0 {
		return nil
	}
	b := dst.(*buffer)
	_, err := d.submit("Write", func(f *frame) error {
		up, err := d.stagingBuffer(f, heapUpload, uint64(len(data)))
		if err != nil {
			return err
		}
		if err := mapWrite(up, data); err != nil {
			return d.failure("Map", err)
		}
		f.transition(b.res, &b.state, stateCopyDest)
		f.flushBarriers(d)
		f.list.call(15, uintptr(b.res), uintptr(offset), uintptr(up), 0, uintptr(len(data))) // CopyBufferRegion
		return nil
	})
	return err
}

// pendingRead is a read in flight.
type pendingRead struct {
	done chan struct{}
	err  error
}

func (r *pendingRead) Done() <-chan struct{} { return r.done }
func (r *pendingRead) Err() error            { return r.err }

func finishedRead(err error) driver.Pending {
	r := &pendingRead{done: make(chan struct{}), err: err}
	close(r.done)
	return r
}

// Read implements driver.Device: a copy into a readback buffer behind all work submitted so far, then a goroutine that
// waits for the fence and copies the bytes into the caller's slice.
func (d *device) Read(src driver.Buffer, offset uint64, into []byte) (driver.Pending, error) {
	if err := d.lostError("Read"); err != nil {
		return nil, err
	}
	if len(into) == 0 {
		return finishedRead(nil), nil
	}
	b := src.(*buffer)
	var rb com
	size := alignUp(uint64(len(into)), 256)
	v, err := d.submit("Read", func(f *frame) error {
		var err error
		rb, err = d.newBuffer(heapReadback, size, 0, stateCopyDest)
		if err != nil {
			return d.failure("CreateCommittedResource", err)
		}
		d.staging += size
		f.transition(b.res, &b.state, stateCopySource)
		f.flushBarriers(d)
		f.list.call(15, uintptr(rb), 0, uintptr(b.res), uintptr(offset), uintptr(len(into)))
		return nil
	})
	if err != nil {
		if rb != 0 {
			rb.release()
			d.mu.Lock()
			d.staging -= size
			d.mu.Unlock()
		}
		return nil, err
	}
	p := &pendingRead{done: make(chan struct{})}
	d.readers.Add(1)
	go func() {
		defer d.readers.Done()
		defer close(p.done)
		err := d.waitValue(context.Background(), "Read", v)
		if err == nil {
			if e := mapRead(rb, 0, into); e != nil {
				err = d.failure("Map", e)
			}
		}
		p.err = err
		d.mu.Lock()
		d.staging -= size
		d.mu.Unlock()
		rb.release()
	}()
	return p, nil
}

// copyBuffer records a buffer-to-buffer copy. D3D12 cannot hold one resource in both the copy-source and copy-destination
// states, so a copy within one buffer goes through a scratch buffer.
func (d *device) copyBuffer(f *frame, c driver.CopyBuffer) error {
	src, dst := c.Src.(*buffer), c.Dst.(*buffer)
	if src != dst {
		f.transition(src.res, &src.state, stateCopySource)
		f.transition(dst.res, &dst.state, stateCopyDest)
		f.flushBarriers(d)
		f.list.call(15, uintptr(dst.res), uintptr(c.DstOffset), uintptr(src.res), uintptr(c.SrcOffset), uintptr(c.Size))
		return nil
	}
	size := alignUp(c.Size, 256)
	scratch, err := d.newBuffer(heapDefault, size, 0, stateCommon)
	if err != nil {
		return d.failure("CreateCommittedResource", err)
	}
	d.staging += size
	f.transient = append(f.transient, transient{scratch, size})
	st := uint32(stateCommon)
	f.transition(scratch, &st, stateCopyDest)
	f.transition(src.res, &src.state, stateCopySource)
	f.flushBarriers(d)
	f.list.call(15, uintptr(scratch), 0, uintptr(src.res), uintptr(c.SrcOffset), uintptr(c.Size))
	f.transition(scratch, &st, stateCopySource)
	f.transition(src.res, &src.state, stateCopyDest)
	f.flushBarriers(d)
	f.list.call(15, uintptr(src.res), uintptr(c.DstOffset), uintptr(scratch), 0, uintptr(c.Size))
	return nil
}

// Submit implements driver.Device. Commands that run through the host (host.go) split the submission: what comes before
// one is submitted first, and what follows is submitted behind it.
func (d *device) Submit(cmds []driver.Command) error {
	if len(cmds) == 0 {
		return d.lostError("Submit")
	}
	run := func(part []driver.Command) error {
		if len(part) == 0 {
			return nil
		}
		_, err := d.submit("Submit", func(f *frame) error {
			for _, c := range part {
				if err := d.encode(f, c); err != nil {
					return err
				}
			}
			return nil
		})
		return err
	}
	start := 0
	for i, c := range cmds {
		if !needsHost(c) {
			continue
		}
		if err := run(cmds[start:i]); err != nil {
			return err
		}
		if err := d.hostCommand(c); err != nil {
			return err
		}
		start = i + 1
	}
	return run(cmds[start:])
}

// encode records one command; d.mu is held.
func (d *device) encode(f *frame, c driver.Command) error {
	switch c := c.(type) {
	case driver.CopyBuffer:
		return d.copyBuffer(f, c)
	case driver.ComputePass:
		return d.encodeCompute(f, c)
	case driver.RenderPass:
		return d.encodeRender(f, c)
	}
	return d.encodeTexture(f, c)
}
