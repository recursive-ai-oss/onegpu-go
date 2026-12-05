package onegpu

import (
	"context"
	"sync"

	"recursiveai.org/go/onegpu/driver"
)

// BufferUsage is a set of the ways a buffer may be used.
type BufferUsage = driver.BufferUsage

// Buffer usage bits.
const (
	BufferVertex   = driver.BufferVertex
	BufferIndex    = driver.BufferIndex
	BufferUniform  = driver.BufferUniform
	BufferStorage  = driver.BufferStorage
	BufferCopySrc  = driver.BufferCopySrc
	BufferCopyDst  = driver.BufferCopyDst
	BufferIndirect = driver.BufferIndirect

	// DefaultComputeUsage is what helpers that take no usage use: storage, copy source and copy destination.
	DefaultComputeUsage = BufferStorage | BufferCopySrc | BufferCopyDst

	allUsage = BufferVertex | BufferIndex | BufferUniform | BufferStorage | BufferCopySrc | BufferCopyDst | BufferIndirect
)

// BufferDesc describes a buffer for [Device.NewBuffer].
type BufferDesc struct {
	// Size in bytes; must be positive and at most Capabilities().Compute.MaxBufferBytes.
	Size uint64
	// Usage must name at least one usage; there is no default here (see [DefaultComputeUsage]).
	Usage BufferUsage
	// Label is kept and readable through [Buffer.Label]; it is for people and tools.
	Label string
}

// Buffer is a block of device memory. Its methods are safe for concurrent use.
type Buffer struct {
	dev   *Device
	be    driver.Buffer
	size  uint64
	usage BufferUsage
	label string

	mu     sync.Mutex
	closed bool
}

// Size returns the size in bytes.
func (b *Buffer) Size() uint64 { return b.size }

// Usage returns the usage the buffer was created with.
func (b *Buffer) Usage() BufferUsage { return b.usage }

// Label returns the label the buffer was created with.
func (b *Buffer) Label() string { return b.label }

// Device returns the device that made the buffer.
func (b *Buffer) Device() *Device { return b.dev }

// Close releases the buffer. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (b *Buffer) Close() error {
	b.mu.Lock()
	if b.closed {
		b.mu.Unlock()
		return nil
	}
	b.closed = true
	b.mu.Unlock()
	b.dev.release(b.be)
	return nil
}

func (b *Buffer) isClosed() bool {
	b.mu.Lock()
	defer b.mu.Unlock()
	return b.closed
}

// NewBuffer allocates a buffer. Its contents are zero on the CPU backend and unspecified on others until written.
//
// Errors: [*ShapeError] for a zero Size, an empty or unknown Usage; [*UnsupportedError] (a limit, matching ErrLimit)
// when Size exceeds MaxBufferBytes; [*OutOfMemoryError] when the platform has no memory, with nothing left allocated.
func (d *Device) NewBuffer(desc BufferDesc) (*Buffer, error) {
	const op = "Device.NewBuffer"
	if err := d.enter(op); err != nil {
		return nil, err
	}
	defer d.leave()
	if desc.Size == 0 {
		return nil, &ShapeError{Op: op, Arg: "size", Msg: "must be positive"}
	}
	if desc.Usage == 0 || desc.Usage&^allUsage != 0 {
		return nil, &ShapeError{Op: op, Arg: "usage", Msg: "must be a non-empty set of the Usage constants"}
	}
	if max := d.caps.Compute.MaxBufferBytes; max != 0 && desc.Size > max {
		return nil, &UnsupportedError{Capability: CapabilityMaxBufferBytes, Need: desc.Size, Have: max, Limit: true}
	}
	be, err := d.be.CreateBuffer(driver.BufferDesc{Size: desc.Size, Usage: desc.Usage, Label: desc.Label})
	if err != nil {
		return nil, d.wrap(op, err, desc.Size)
	}
	return &Buffer{dev: d, be: be, size: desc.Size, usage: desc.Usage, label: desc.Label}, nil
}

func u64s(v uint64) string {
	var b [20]byte
	i := len(b)
	for {
		i--
		b[i] = byte('0' + v%10)
		v /= 10
		if v == 0 {
			break
		}
	}
	return string(b[i:])
}

// check validates a buffer argument of a call: not nil, this device's, open, with the usage, and the range inside it.
func (d *Device) checkRange(op string, b *Buffer, offset, n uint64, need BufferUsage, name string) error {
	if b == nil {
		return &ShapeError{Op: op, Arg: name, Msg: "is nil"}
	}
	if b.dev != d {
		return &ShapeError{Op: op, Arg: name, Msg: "belongs to another device"}
	}
	if b.isClosed() {
		return &MisuseError{Op: op, Msg: name + " is closed"}
	}
	if need != 0 && b.usage&need == 0 {
		return &MisuseError{Op: op, Msg: name + " was not created with the needed usage"}
	}
	if offset > b.size || n > b.size-offset {
		return &ShapeError{Op: op, Arg: name, Msg: "range " + u64s(offset) + "+" + u64s(n) + " is outside the buffer of " + u64s(b.size) + " bytes"}
	}
	return nil
}

// WriteBuffer copies data into b at offset. The write is ordered after every earlier write and submission and before
// every later one; it may return before the device has executed it. data may be reused when the call returns.
// b needs [BufferCopyDst]. An empty data does nothing.
//
// A write can wait for staging memory (the Vulkan backend does when its budget is full): ctx ends that wait, the call
// returns ctx.Err(), part of the range may have been written, the device stays usable and nothing the GPU may still use
// is released. A ctx that is already done is returned before anything happens, on every backend.
func (d *Device) WriteBuffer(ctx context.Context, b *Buffer, offset uint64, data []byte) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.writeBuffer(ctx, "Device.WriteBuffer", b, offset, data)
}

func (d *Device) writeBuffer(ctx context.Context, op string, b *Buffer, offset uint64, data []byte) error {
	if err := d.enter(op); err != nil {
		return err
	}
	defer d.leave()
	if err := d.checkRange(op, b, offset, uint64(len(data)), BufferCopyDst, "buffer"); err != nil {
		return err
	}
	if len(data) == 0 {
		return nil
	}
	if cd, ok := d.be.(driver.ContextDevice); ok && ctx.Done() != nil {
		return d.wrapCtx(op, cd.WriteContext(ctx, b.be, offset, data), 0)
	}
	return d.wrap(op, d.be.Write(b.be, offset, data), 0)
}

// Pending is a read that has been started with [Device.ReadBufferAsync].
type Pending struct {
	dev    *Device
	be     driver.Pending // nil: already complete
	finish func()         // decodes into a typed destination
	once   sync.Once
	err    error

	doneOnce sync.Once
	done     chan struct{}
}

func (p *Pending) complete() error {
	p.once.Do(func() {
		if p.be != nil {
			p.err = p.dev.wrap("Pending", p.be.Err(), 0)
		}
		if p.err == nil && p.finish != nil {
			p.finish()
		}
	})
	return p.err
}

// Done returns a channel that is closed when the read has finished or the device is lost, so a read can be one case of
// a select next to a context's Done or [Device.Done]. It says nothing of success: call [Pending.Poll] or [Pending.Wait]
// afterwards for the error. The channel of an empty read is closed already.
func (p *Pending) Done() <-chan struct{} {
	p.doneOnce.Do(func() {
		p.done = make(chan struct{})
		if p.be == nil {
			close(p.done)
			return
		}
		go func() {
			select {
			case <-p.be.Done():
			case <-p.dev.done:
			}
			close(p.done)
		}()
	})
	return p.done
}

// Poll reports whether the read has finished and, when it has, its error.
func (p *Pending) Poll() (done bool, err error) {
	if p.be != nil {
		select {
		case <-p.be.Done():
		default:
			// A loss the library itself declared (SimulateLoss) ends the read; the backend may not know of it.
			select {
			case <-p.dev.done:
				return true, p.dev.Err()
			default:
			}
			return false, nil
		}
	}
	return true, p.complete()
}

// Wait blocks until the read has finished or ctx ends (returning ctx.Err(); the read continues and the destination
// must stay untouched until a later Wait or Poll reports it done). After a loss it returns the [*DeviceLostError].
func (p *Pending) Wait(ctx context.Context) error {
	if p.be != nil {
		select {
		case <-p.be.Done():
		case <-p.dev.done:
			// The device was lost (a backend loss also ends the read through be.Done; a simulated one only closes done).
			select {
			case <-p.be.Done():
			default:
				return p.dev.Err()
			}
		case <-ctx.Done():
			return ctx.Err()
		}
	}
	return p.complete()
}

// ReadBufferAsync starts copying len(dst) bytes of b at offset into dst, behind all work submitted so far, and returns
// at once. dst must stay untouched until the returned [*Pending] is done. Reads finish in submission order. Closing
// the device finishes pending reads first. b needs [BufferCopySrc]. An empty dst completes at once.
func (d *Device) ReadBufferAsync(b *Buffer, offset uint64, dst []byte) (*Pending, error) {
	return d.readAsync("Device.ReadBufferAsync", b, offset, dst, nil)
}

func (d *Device) readAsync(op string, b *Buffer, offset uint64, dst []byte, finish func()) (*Pending, error) {
	if err := d.enter(op); err != nil {
		return nil, err
	}
	defer d.leave()
	if err := d.checkRange(op, b, offset, uint64(len(dst)), BufferCopySrc, "buffer"); err != nil {
		return nil, err
	}
	if len(dst) == 0 {
		return &Pending{dev: d, finish: finish}, nil
	}
	be, err := d.be.Read(b.be, offset, dst)
	if err != nil {
		return nil, d.wrap(op, err, 0)
	}
	return &Pending{dev: d, be: be, finish: finish}, nil
}

// ReadBuffer copies len(dst) bytes of b at offset into dst after all submitted work has finished. It blocks until
// they are there or ctx ends.
//
// A read that ends early because ctx did leaves dst untouched, now and later: the device keeps the read going into
// memory of its own, which is dropped when it finishes.
func (d *Device) ReadBuffer(ctx context.Context, b *Buffer, offset uint64, dst []byte) error {
	return readInto(ctx, dst, func(into []byte) (*Pending, error) { return d.ReadBufferAsync(b, offset, into) })
}

// readInto runs start for a read of len(dst) bytes and waits for it. When ctx can end, the read goes into a private
// slice that is copied to dst only after the read finished, so an abandoned read never writes into memory the caller
// has gone back to using. A context that never ends reads straight into dst.
func readInto(ctx context.Context, dst []byte, start func(into []byte) (*Pending, error)) error {
	if ctx.Done() == nil || len(dst) == 0 {
		p, err := start(dst)
		if err != nil {
			return err
		}
		return p.Wait(ctx)
	}
	if err := ctx.Err(); err != nil {
		return err
	}
	tmp := make([]byte, len(dst))
	p, err := start(tmp)
	if err != nil {
		return err
	}
	if err := p.Wait(ctx); err != nil {
		return err
	}
	copy(dst, tmp)
	return nil
}

// Encoder records commands for [Device.Submit]. Recording is not safe for concurrent use; use one encoder per goroutine.
type Encoder struct {
	dev       *Device
	cmds      []encCmd
	submitted bool
	// pass is the open compute pass, nil between passes; passes and dispatches count what was recorded.
	pass       *ComputePass
	rpass      *RenderPass
	passes     int
	rpasses    int
	drawCalls  int
	dispatches int
}

// encCmd is one recorded command; lower turns it into the backend's command at submission.
type encCmd interface {
	lower(op string) (driver.Command, error)
}

type encCopy struct {
	src, dst             *Buffer
	srcOffset, dstOffset uint64
	size                 uint64
}

func (c encCopy) lower(op string) (driver.Command, error) {
	if c.src.isClosed() || c.dst.isClosed() {
		return nil, &MisuseError{Op: op, Msg: "a buffer the encoder copies was closed before the submission"}
	}
	return driver.CopyBuffer{Src: c.src.be, Dst: c.dst.be, SrcOffset: c.srcOffset, DstOffset: c.dstOffset, Size: c.size}, nil
}

// Submitted reports whether the encoder was handed to [Device.Submit]. Code that owns objects the encoder refers to
// (a cache of bind groups, say) uses it to know when it may release them.
func (e *Encoder) Submitted() bool { return e.submitted }

// NewEncoder starts a recording. An encoder that is never submitted costs nothing.
func (d *Device) NewEncoder() (*Encoder, error) {
	if err := d.enter("Device.NewEncoder"); err != nil {
		return nil, err
	}
	defer d.leave()
	return &Encoder{dev: d}, nil
}

// CopyBuffer records a copy of size bytes from src at srcOffset to dst at dstOffset. Both ranges are checked now.
// src needs [BufferCopySrc] and dst [BufferCopyDst]; they may be the same buffer when the ranges do not overlap.
// A zero size records nothing.
func (e *Encoder) CopyBuffer(src *Buffer, srcOffset uint64, dst *Buffer, dstOffset, size uint64) error {
	const op = "Encoder.CopyBuffer"
	d := e.dev
	if e.submitted {
		return &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	if e.passOpen() {
		return &MisuseError{Op: op, Msg: "a pass is open; end it first"}
	}
	if err := d.checkRange(op, src, srcOffset, size, BufferCopySrc, "source"); err != nil {
		return err
	}
	if err := d.checkRange(op, dst, dstOffset, size, BufferCopyDst, "destination"); err != nil {
		return err
	}
	if size == 0 {
		return nil
	}
	if src == dst && srcOffset < dstOffset+size && dstOffset < srcOffset+size {
		return &ShapeError{Op: op, Arg: "destination", Msg: "overlaps the source range in the same buffer"}
	}
	e.cmds = append(e.cmds, encCopy{src, dst, srcOffset, dstOffset, size})
	return nil
}

// Submit hands the recorded commands to the device. An encoder can be submitted once; an empty one is a valid
// submission that does nothing. Buffers closed since recording make the submission fail with [ErrMisuse]. A ctx that
// is already done is returned without submitting, and the encoder stays unsubmitted. Submit itself does not wait on
// the GPU; ctx is not looked at again once the commands are handed over. The exception is the CPU backend, which has no
// GPU to hand work to: its Submit runs the commands before it returns, and when ctx ends meanwhile the run stops at
// its next check and Submit returns ctx.Err(); the commands that had not finished may have written part of their
// output. On every backend a [Device.Close] or loss (including [Device.SimulateLoss]) during such a run ends it with
// the [*DeviceLostError].
func (d *Device) Submit(ctx context.Context, e *Encoder) error {
	const op = "Device.Submit"
	if err := ctx.Err(); err != nil {
		return err
	}
	if e == nil {
		return &ShapeError{Op: op, Arg: "encoder", Msg: "is nil"}
	}
	if e.dev != d {
		return &ShapeError{Op: op, Arg: "encoder", Msg: "belongs to another device"}
	}
	if err := d.enter(op); err != nil {
		return err
	}
	defer d.leave()
	if e.submitted {
		return &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	if e.passOpen() {
		return &MisuseError{Op: op, Msg: "a pass is still open; end it before submitting"}
	}
	cmds := make([]driver.Command, 0, len(e.cmds))
	for _, c := range e.cmds {
		dc, err := c.lower(op)
		if err != nil {
			return err
		}
		cmds = append(cmds, dc)
	}
	e.submitted = true
	if cs, ok := d.be.(driver.ContextSubmitter); ok {
		return d.wrapCtx(op, cs.SubmitContext(ctx, cmds), 0)
	}
	return d.wrap(op, d.be.Submit(cmds), 0)
}
