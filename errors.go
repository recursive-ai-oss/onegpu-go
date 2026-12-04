package onegpu

import (
	"errors"
	"fmt"
	"strings"

	"recursiveai.org/go/onegpu/driver"
)

// Sentinel errors. The typed errors below match them with errors.Is.
var (
	// ErrGPU matches every error this library returns for a GPU problem: each typed error below and [*Error] answer
	// errors.Is(err, ErrGPU) with true, so a caller can tell the library's errors from any other with one test, then
	// look for the specific sentinel or typed error.
	ErrGPU = errors.New("onegpu: gpu error")
	// ErrUnsupported: a capability is missing or a limit is exceeded. Typed form: [*UnsupportedError].
	ErrUnsupported = errors.New("onegpu: unsupported")
	// ErrLimit: a device limit was exceeded (matched together with ErrUnsupported by an [*UnsupportedError] whose Limit is true).
	ErrLimit = errors.New("onegpu: limit exceeded")
	// ErrMisuse: the call is wrong for the object's state or usage: a closed device or buffer, an object of another
	// device, a buffer without the needed usage. The same arguments could succeed at another time or on another object.
	// An argument that is wrong whatever the state (a range past the end of a buffer, a zero size) is [ErrInvalid].
	ErrMisuse = errors.New("onegpu: misuse")
	// ErrInvalid: an argument has the wrong shape or value whatever the state of the objects: a range outside its
	// buffer, a wrong length, a bad option value. Typed form: [*ShapeError]; the standard library's [io/fs.ErrInvalid]
	// is the same idea.
	ErrInvalid = errors.New("onegpu: invalid argument")
	// ErrDeviceLost: the device is lost. Typed form: [*DeviceLostError].
	ErrDeviceLost = errors.New("onegpu: device lost")
	// ErrOutOfMemory: the platform or host has no memory left. Typed form: [*OutOfMemoryError].
	ErrOutOfMemory = errors.New("onegpu: out of memory")
	// ErrCommandFailed: the platform ended a submission with an error that does not lose the device. Typed form: [*CommandFailedError].
	ErrCommandFailed = errors.New("onegpu: command failed")
	// ErrSurfaceLost: the window's drawing surface is gone. Typed form: [*SurfaceLostError].
	ErrSurfaceLost = errors.New("onegpu: surface lost")
	// ErrFrameSkipped is what [Swapchain.Acquire] returns when there is no frame to draw: the surface has no drawable
	// area right now (a minimized window) or no backbuffer became free within the acquire timeout. Skip the frame and
	// try again. It is a normal outcome, not a failure, and does not match [ErrGPU].
	ErrFrameSkipped = errors.New("onegpu: frame skipped")
)

// UnsupportedError says a capability is missing or a limit is exceeded.
type UnsupportedError struct {
	// Capability names what is missing or exceeded; never empty. The values are the Capability constants.
	Capability Capability
	// Limit is true when a numeric device limit was exceeded; Need and Have are then the requested and the supported
	// value, and the error also matches [ErrLimit]. Without Limit they are zero.
	Limit      bool
	Need, Have uint64
	// Detail says the rest in words, as "expected <what the call needed>; actual <what the device has>". It may be empty.
	Detail string
}

// Error implements error.
func (e *UnsupportedError) Error() string {
	s := "onegpu: unsupported: " + string(e.Capability)
	if e.Limit {
		s += fmt.Sprintf(" (need %d, have %d)", e.Need, e.Have)
	}
	if e.Detail != "" {
		s += ": " + e.Detail
	}
	return s
}

// Is matches [ErrUnsupported] and, for a limit, [ErrLimit].
func (e *UnsupportedError) Is(target error) bool {
	return target == ErrGPU || target == ErrUnsupported || (e.Limit && target == ErrLimit)
}

// ShapeError says an argument has the wrong shape: a range outside its buffer, a wrong length, a bad option value.
type ShapeError struct {
	Op  string // the call, "Device.WriteBuffer"
	Arg string // the argument, "offset"
	Msg string // what is wrong
}

// Error implements error.
func (e *ShapeError) Error() string {
	return "onegpu: " + e.Op + ": " + e.Arg + ": " + e.Msg
}

// Is matches [ErrGPU] and [ErrInvalid].
func (e *ShapeError) Is(target error) bool { return target == ErrGPU || target == ErrInvalid }

// Error is the library's plain error: a message and an optional cause. It is the type for a failure that has no more
// specific typed error. It matches [ErrGPU]; Unwrap returns the cause, which Error does not repeat.
type Error struct {
	Msg string
	Err error
}

// Error returns the message.
func (e *Error) Error() string { return e.Msg }

// Unwrap returns the cause, nil when there is none.
func (e *Error) Unwrap() error { return e.Err }

// Is matches [ErrGPU].
func (e *Error) Is(target error) bool { return target == ErrGPU }

// MisuseError is the concrete type behind [ErrMisuse].
type MisuseError struct {
	Op  string
	Msg string
}

// Error implements error.
func (e *MisuseError) Error() string { return "onegpu: " + e.Op + ": " + e.Msg }

// Is matches [ErrMisuse].
func (e *MisuseError) Is(target error) bool { return target == ErrGPU || target == ErrMisuse }

// LostReason says why a device was lost; see the constants.
type LostReason = driver.LostReason

// The loss reasons.
const (
	LostUnknown    = driver.LostUnknown
	LostReported   = driver.LostReported
	LostNoProgress = driver.LostNoProgress
	LostDestroyed  = driver.LostDestroyed
	LostSimulated  = driver.LostSimulated
)

// DeviceLostError describes a lost device. Every call on a lost device returns the same *DeviceLostError.
type DeviceLostError struct {
	Reason LostReason
	Op     string // the call that saw the loss; may be empty
	Msg    string
	// Err is the platform's own error when a failing call reported the loss, else nil.
	Err error
}

// Error implements error.
func (e *DeviceLostError) Error() string {
	var b strings.Builder
	b.WriteString("onegpu: device lost (")
	b.WriteString(e.Reason.String())
	b.WriteByte(')')
	if e.Op != "" {
		b.WriteString(" in " + e.Op)
	}
	if e.Msg != "" {
		b.WriteString(": " + e.Msg)
	}
	return b.String()
}

// Unwrap returns the platform error behind the loss, nil when there is none.
func (e *DeviceLostError) Unwrap() error { return e.Err }

// Is matches [ErrDeviceLost].
func (e *DeviceLostError) Is(target error) bool { return target == ErrGPU || target == ErrDeviceLost }

// OutOfMemoryError says an allocation was refused.
type OutOfMemoryError struct {
	// RequestedBytes is the size of the refused request, 0 when unknown.
	RequestedBytes uint64
}

// Error implements error.
func (e *OutOfMemoryError) Error() string {
	if e.RequestedBytes == 0 {
		return "onegpu: out of memory"
	}
	return fmt.Sprintf("onegpu: out of memory allocating %d bytes", e.RequestedBytes)
}

// Is matches [ErrOutOfMemory].
func (e *OutOfMemoryError) Is(target error) bool { return target == ErrGPU || target == ErrOutOfMemory }

// CommandFailure says why a submission failed without losing the device.
type CommandFailure int

// The command failure reasons.
const (
	CommandFailureUnknown CommandFailure = iota
	CommandFailureInvalidResource
	CommandFailureOutOfMemory
	CommandFailureWatchdog
)

// String returns "unknown", "invalidresource", "outofmemory" or "watchdog".
func (c CommandFailure) String() string {
	switch c {
	case CommandFailureInvalidResource:
		return "invalidresource"
	case CommandFailureOutOfMemory:
		return "outofmemory"
	case CommandFailureWatchdog:
		return "watchdog"
	}
	return "unknown"
}

// CommandFailedError says the platform ended a submission with an error and the device carries on.
type CommandFailedError struct {
	Reason       CommandFailure
	PlatformCode int64 // the platform's own error code, 0 when it has none
	Msg          string
	// Err is the backend's error, nil when there is none.
	Err error
}

// Error implements error.
func (e *CommandFailedError) Error() string {
	return fmt.Sprintf("onegpu: command failed (%s, platform code %d): %s", e.Reason, e.PlatformCode, e.Msg)
}

// Unwrap returns the backend's error, nil when there is none.
func (e *CommandFailedError) Unwrap() error { return e.Err }

// Is matches [ErrCommandFailed].
func (e *CommandFailedError) Is(target error) bool {
	return target == ErrGPU || target == ErrCommandFailed
}
