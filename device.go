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

// Device is an open device on one adapter of one backend. Its methods are safe for concurrent use, except that
// [Device.Close] must not run at the same time as another call on the device or its buffers.
type Device struct {
	backend     string
	adapter     AdapterInfo
	be          driver.Device
	caps        Capabilities
	lostTimeout time.Duration

	mu       sync.Mutex
	closed   bool
	lost     *DeviceLostError
	done     chan struct{}
	handlers []func(error)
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

// OnLost registers fn to be called once with the [*DeviceLostError] when the device is lost, on the goroutine that
// found the loss (the one inside the failing call, or the backend's own). Err already reports the loss when fn runs.
// A handler added after the loss is called at once, on the caller's goroutine. A panic in fn is recovered and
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
	if d.closed {
		return &MisuseError{Op: op, Msg: "the device is closed"}
	}
	if d.lost != nil {
		return d.lost
	}
	return nil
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

// Close finishes pending readbacks, then destroys the device and every object made from it. Closing a lost device
// does not fail because of the loss and waits at most the no-progress limit. Closing twice is fine.
func (d *Device) Close() error {
	d.mu.Lock()
	if d.closed {
		d.mu.Unlock()
		return nil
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
