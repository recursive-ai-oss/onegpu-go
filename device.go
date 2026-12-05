package onegpu

import (
	"context"
	"errors"
	"sync"
	"time"

	"recursiveai.org/go/onegpu/driver"
)

// Capabilities are everything a device reports about itself, as plain data. Zero means the platform did not report the value.
type Capabilities = driver.Capabilities

// ComputeCapabilities are the compute limits and features of a device.
type ComputeCapabilities = driver.ComputeCapabilities

// MemoryStats are a device's memory counters; see [Device.MemoryStats].
type MemoryStats = driver.MemoryStats

// Device is an open device on one adapter of one backend. Its methods are safe for concurrent use, [Device.Close]
// included: Close waits for the calls running on the device and its objects, and calls that start after it began fail
// with [ErrMisuse].
type Device struct {
	backend     string
	adapter     AdapterInfo
	be          driver.Device
	caps        Capabilities
	lostTimeout time.Duration

	mu       sync.Mutex
	idle     sync.Cond // signalled when inflight reaches zero
	closing  bool      // Close has begun: new calls fail
	closed   bool      // Close has drained the running calls: the backend is gone
	inflight int       // calls between enter and leave
	lost     *DeviceLostError
	done     chan struct{}
	handlers []func(error)
	deferred []func(error) // handlers waiting for the running calls to finish
}

// Backend returns the name of the backend the device runs on: "cpu", "vulkan", "metal", "d3d12" or "webgpu".
func (d *Device) Backend() Backend { return Backend(d.backend) }

// Adapter returns the adapter the device was opened on. It works after a loss and after Close.
func (d *Device) Adapter() AdapterInfo { return d.adapter }

// Capabilities returns what the device reports. It works after a loss and after Close.
func (d *Device) Capabilities() Capabilities { return d.caps }

// LostTimeout returns the no-progress limit in effect: [InfiniteTimeout] when waits are never given up on.
func (d *Device) LostTimeout() time.Duration { return d.lostTimeout }

// Err returns the [*DeviceLostError] once the device is lost, else nil. It stays set.
func (d *Device) Err() error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.lost == nil {
		return nil
	}
	return d.lost
}

// Done returns a channel that is closed when the device is lost.
func (d *Device) Done() <-chan struct{} { return d.done }

// OnLost registers fn to be called once with the [*DeviceLostError] when the device is lost. Err already reports the
// loss when fn runs. fn runs on a goroutine that found the loss or that was inside a call on the device at the time,
// after the calls running then have returned, so fn may call [Device.Close]. A handler added after the loss is called
// at once, on the caller's goroutine. A panic in fn is recovered and
// dropped, so a handler cannot replace the error of the call that found the loss; fn may call [Device.Close].
func (d *Device) OnLost(fn func(error)) {
	d.mu.Lock()
	if d.lost == nil {
		d.handlers = append(d.handlers, fn)
		d.mu.Unlock()
		return
	}
	err := d.lost
	d.mu.Unlock()
	callHandler(fn, err)
}

func callHandler(fn func(error), err error) {
	defer func() { _ = recover() }() // documented: a handler's panic never replaces the failing call's error
	fn(err)
}

// SimulateLoss makes the device lost with [LostSimulated], for testing a consumer's handling. It does nothing when
// the device is already lost.
func (d *Device) SimulateLoss() {
	d.markLost(driver.LostInfo{Reason: driver.LostSimulated, Op: "Device.SimulateLoss", Msg: "the loss was simulated"}, nil)
}

// markLost records the first loss, closes Done and runs the handlers; later calls return the first loss.
func (d *Device) markLost(i driver.LostInfo, cause error) *DeviceLostError {
	d.mu.Lock()
	if d.lost != nil {
		e := d.lost
		d.mu.Unlock()
		return e
	}
	e := &DeviceLostError{Reason: i.Reason, Op: i.Op, Msg: i.Msg, Err: cause}
	d.lost = e
	hs := d.handlers
	d.handlers = nil
	close(d.done)
	if it, ok := d.be.(driver.Interrupter); ok {
		// Work the backend runs on a caller's goroutine (the CPU backend) must end, or the call that holds it never returns.
		it.Interrupt(i)
	}
	if d.inflight > 0 {
		// A handler may close the device, which waits for running calls, one of which may be this one.
		d.deferred = append(d.deferred, hs...)
		d.mu.Unlock()
		return e
	}
	d.mu.Unlock()
	for _, h := range hs {
		callHandler(h, e)
	}
	return e
}

// enter checks the device can take a call: not closed, not lost.
func (d *Device) enter(op string) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closing {
		return &MisuseError{Op: op, Msg: "the device is closed"}
	}
	if d.lost != nil {
		return d.lost
	}
	d.inflight++
	return nil
}

// leave ends a call that enter began. The last call out runs the loss handlers that waited for it.
func (d *Device) leave() {
	d.mu.Lock()
	d.inflight--
	if d.inflight > 0 {
		d.mu.Unlock()
		return
	}
	hs := d.deferred
	d.deferred = nil
	d.idle.Broadcast()
	e := d.lost
	d.mu.Unlock()
	for _, h := range hs {
		callHandler(h, e)
	}
}

// hold begins a call that must also run on a lost device and while the device is closing (closing an object); it fails
// only once the device is closed and gone.
func (d *Device) hold() bool {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		return false
	}
	d.inflight++
	return true
}

// wrap turns a backend error into the library's error values; a loss marks the device lost.
func (d *Device) wrap(op string, err error, requested uint64) error {
	if err == nil {
		return nil
	}
	var le *driver.LostError
	if errors.As(err, &le) {
		if le.Info.Op == "" {
			le.Info.Op = op
		}
		return d.markLost(le.Info, le)
	}
	if errors.Is(err, driver.ErrOutOfMemory) {
		return &OutOfMemoryError{RequestedBytes: requested}
	}
	var ue *driver.UnsupportedError
	if errors.As(err, &ue) {
		return &UnsupportedError{Capability: ue.Capability, Limit: ue.Limit, Need: ue.Need, Have: ue.Have, Detail: ue.Detail}
	}
	var ie *driver.InvalidError
	if errors.As(err, &ie) {
		return &ShapeError{Op: op, Arg: ie.Arg, Msg: ie.Msg}
	}
	if errors.Is(err, driver.ErrCommandFailed) {
		return &CommandFailedError{Reason: CommandFailureUnknown, Msg: err.Error(), Err: err}
	}
	return err
}

// wrapCtx is wrap for a call that ctx can end: ctx's own error passes through unchanged.
func (d *Device) wrapCtx(op string, err error, requested uint64) error {
	if err != nil && (errors.Is(err, context.Canceled) || errors.Is(err, context.DeadlineExceeded)) {
		return err
	}
	return d.wrap(op, err, requested)
}

func (d *Device) wrapOpen(err error) error {
	var un *UnsupportedError
	if errors.As(err, &un) {
		return err
	}
	if errors.Is(err, driver.ErrValidationUnavailable) {
		return &UnsupportedError{Capability: CapabilityValidation, Detail: "expected the validation layer; actual " + err.Error()}
	}
	return d.wrap("Open", err, 0)
}

// WaitIdle returns when everything submitted so far has finished, or ctx ends.
func (d *Device) WaitIdle(ctx context.Context) error {
	if err := d.enter("Device.WaitIdle"); err != nil {
		return err
	}
	defer d.leave()
	err := d.be.WaitIdle(ctx)
	if err != nil && (errors.Is(err, context.Canceled) || errors.Is(err, context.DeadlineExceeded)) {
		return err
	}
	return d.wrap("Device.WaitIdle", err, 0)
}

// MemoryStats returns the device's memory counters. A resource that was closed counts until the GPU has finished with it.
// It works after a loss and after Close.
func (d *Device) MemoryStats() MemoryStats {
	if d.be == nil {
		return MemoryStats{}
	}
	return d.be.MemoryStats()
}

// TakeValidationMessages returns and clears the validation messages collected for this device. It works after a loss
// and after Close (messages produced while destroying it are returned then).
func (d *Device) TakeValidationMessages() []string {
	if d.be == nil {
		return nil
	}
	return d.be.TakeValidationMessages()
}

// Close waits for the calls running on the device and its objects, finishes pending readbacks, then destroys the
// device and every object made from it. Calls that start once Close has begun fail with [ErrMisuse]. Closing a lost
// device does not fail because of the loss and waits at most the no-progress limit. Closing twice, or from several
// goroutines, is fine: only the first call closes, the others return nil at once. A call that waits (for the GPU, or
// [Swapchain.Acquire] up to its timeout) delays Close until it returns, so end such waits with their context first when
// a program shuts down. On the CPU backend a call that is running a shader does not delay Close: the shader is stopped
// at its next check and the call returns a [*DeviceLostError] with reason destroyed.
func (d *Device) Close() error {
	d.mu.Lock()
	if d.closing {
		d.mu.Unlock()
		return nil
	}
	d.closing = true
	if it, ok := d.be.(driver.Interrupter); ok && d.inflight > 0 {
		// A running call may be inside a shader that never finishes; end it rather than wait for it.
		it.Interrupt(driver.LostInfo{Reason: driver.LostDestroyed, Op: "Device.Close", Msg: "the device was closed while the call was running"})
	}
	for d.inflight > 0 {
		d.idle.Wait()
	}
	d.closed = true
	lost := d.lost != nil
	d.mu.Unlock()
	err := d.be.Close(lost)
	var le *driver.LostError
	if err != nil && errors.As(err, &le) {
		return nil
	}
	return err
}
