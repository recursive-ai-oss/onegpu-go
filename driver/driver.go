// Package driver is the low-level interface every onegpu backend implements.
//
// The root package onegpu is the happy path built on it: it chooses a backend, checks every argument, keeps the
// device-lost state and turns a backend's failures into the errors callers test with errors.Is and errors.As. A backend
// therefore receives only calls whose sizes, offsets, usages and objects were already validated, and reports what the
// platform itself refuses.
//
// A backend is registered once, from an init function of its package, and the root imports it under a build tag. Merely
// importing a backend package must not touch the platform (no library loading, no device query): that happens in
// [Backend.Available], [Backend.Adapters] and [Backend.Open].
//
// Every method of [Backend], [Device] and [Pending] is safe for concurrent use. The package imports no unsafe.
//
// # Stability
//
// The types the root package re-exports as aliases or constants (formats, usages, descriptions, capabilities, the
// enumerations, [UnsupportedError] and the values they hold) are part of onegpu's compatibility promise and change
// only in a new major version. The backend interfaces ([Backend], [Device] and the optional device interfaces, [Register],
// [Lookup], the [Command] family and the rest) are not: they change with the library's needs, and a backend written
// outside this module is unsupported.
package driver

import (
	"context"
	"errors"
	"fmt"
	"sort"
	"sync"
	"time"
)

// AdapterKind classifies an adapter. The numeric order is the order [Backend.Adapters] lists kinds in.
type AdapterKind int

// The adapter kinds, in enumeration order.
const (
	AdapterDiscrete AdapterKind = iota
	AdapterIntegrated
	AdapterVirtual
	AdapterSoftware
	AdapterOther
)

// String returns the lower-case name of the kind: "discrete", "integrated", "virtual", "software" or "other".
func (k AdapterKind) String() string {
	switch k {
	case AdapterDiscrete:
		return "discrete"
	case AdapterIntegrated:
		return "integrated"
	case AdapterVirtual:
		return "virtual"
	case AdapterSoftware:
		return "software"
	}
	return "other"
}

// AdapterInfo describes one adapter of a backend.
type AdapterInfo struct {
	Name       string      // human-readable name as the platform reports it; never empty
	Kind       AdapterKind // what sort of device it is
	VendorID   uint32      // PCI vendor id, 0 when the platform has none
	DeviceID   uint32      // PCI device id, 0 when the platform has none
	APIVersion string      // "major.minor.patch" of the graphics API the adapter supports
	// Index is the adapter's position in the backend's own list; it is the handle [OpenOptions.Adapter] takes. The root
	// package sorts the public list (kind, vendor id, device id, name, API version newest first), so Index is not a
	// position in what the caller sees.
	Index int
}

// InfiniteTimeout as [OpenOptions.LostTimeout] means a wait for the GPU is never given up on.
const InfiniteTimeout = time.Duration(1<<63 - 1)

// OpenOptions are the validated options a backend opens a device with.
type OpenOptions struct {
	// Adapter is the [AdapterInfo.Index] of the adapter to open.
	Adapter int
	// ApplicationName is passed to the platform where it takes one (may be empty).
	ApplicationName string
	// Validation asks for the platform's validation layer. RequireValidation makes a missing layer an error; without it a
	// backend that cannot provide the layer carries on and says so in the messages it returns.
	Validation, RequireValidation bool
	// LostTimeout is how long a wait may see no submission finish before the device counts as lost with
	// [LostNoProgress]; always positive ([InfiniteTimeout] for no limit). Backends without a progress timer ignore it.
	LostTimeout time.Duration
	// OnLost is called at most once, on any goroutine, when the backend finds out asynchronously that the device is
	// lost (a readback that was pending, a platform device-removed callback). Errors a call returns are reported
	// through [LostError] instead; the root treats both the same.
	OnLost func(LostInfo)
}

// Backend is one way of reaching devices: Vulkan, Metal, D3D12, WebGPU or the CPU.
type Backend interface {
	// Name is the backend's lower-case name, as ONEGPU_BACKEND and WithBackend spell it: "cpu", "vulkan", "metal", "d3d12", "webgpu".
	Name() string
	// Available returns nil when the backend can create devices here, else an error that says why not (a missing loader library).
	Available() error
	// Adapters lists the backend's adapters; each carries its [AdapterInfo.Index]. An available backend with no adapter returns an empty list.
	Adapters() ([]AdapterInfo, error)
	// Open creates a device on the adapter named by opts.
	Open(ctx context.Context, opts OpenOptions) (Device, error)
}

var (
	regMu    sync.Mutex
	registry = map[string]Backend{}
)

// Register makes b available to the root package and to [Lookup]. It is called from backend package init functions;
// a second backend with the same name replaces the first (so a test can substitute one).
func Register(b Backend) {
	regMu.Lock()
	defer regMu.Unlock()
	registry[b.Name()] = b
}

// Lookup returns the registered backend called name.
func Lookup(name string) (Backend, bool) {
	regMu.Lock()
	defer regMu.Unlock()
	b, ok := registry[name]
	return b, ok
}

// Backends returns every registered backend, sorted by name.
func Backends() []Backend {
	regMu.Lock()
	defer regMu.Unlock()
	out := make([]Backend, 0, len(registry))
	for _, b := range registry {
		out = append(out, b)
	}
	sort.Slice(out, func(i, j int) bool { return out[i].Name() < out[j].Name() })
	return out
}

// BufferUsage is a set of the ways a buffer may be used.
type BufferUsage uint32

// Buffer usage bits.
const (
	BufferVertex BufferUsage = 1 << iota
	BufferIndex
	BufferUniform
	BufferStorage
	BufferCopySrc
	BufferCopyDst
	BufferIndirect
)

// BufferDesc describes a buffer to create. The root has checked Size > 0, Size <= Capabilities.Compute.MaxBufferBytes
// and Usage != 0.
type BufferDesc struct {
	Size  uint64
	Usage BufferUsage
	Label string
}

// Buffer is a backend's buffer. The root keeps its size, usage and label.
type Buffer interface {
	// Close releases the buffer. Work already submitted that uses it still completes. Close is called once.
	Close() error
}

// Command is one recorded command of a submission. The kinds are the types in this package.
type Command interface{ driverCommand() }

// CopyBuffer copies Size bytes from Src at SrcOffset to Dst at DstOffset. The root has checked both ranges and that
// Size > 0. Source and destination may be the same buffer when the ranges are disjoint.
type CopyBuffer struct {
	Src, Dst             Buffer
	SrcOffset, DstOffset uint64
	Size                 uint64
}

func (CopyBuffer) driverCommand() {}

// Pending is a read that has been started.
type Pending interface {
	// Done is closed when the read has finished, successfully or not.
	Done() <-chan struct{}
	// Err is valid once Done is closed: nil when every requested byte is in the destination.
	Err() error
}

// MemoryStats are a device's memory counters.
type MemoryStats struct {
	ReservedBytes uint64 // memory taken from the platform
	UsedBytes     uint64 // bytes of live resources; at most ReservedBytes
	Allocations   uint64 // live allocations
	StagingBytes  uint64 // host-visible staging memory, included in ReservedBytes
}

// Device is an open device. Methods may be called from several goroutines.
type Device interface {
	// Adapter returns the adapter the device was opened on.
	Adapter() AdapterInfo
	// Capabilities returns what the device reports; the same value on every call.
	Capabilities() Capabilities
	// CreateBuffer allocates a buffer with undefined contents (a backend may zero them). It fails with
	// [ErrOutOfMemory] when the platform has no memory, leaving nothing allocated.
	CreateBuffer(desc BufferDesc) (Buffer, error)
	// Write copies data into dst at offset. It is ordered after every earlier Write and Submit and before every later
	// one, and may return before the device has executed it. data is not retained after the call returns.
	Write(dst Buffer, offset uint64, data []byte) error
	// Read starts copying len(into) bytes of src at offset into the slice, behind all work submitted so far. The
	// slice must stay untouched until the Pending is done.
	Read(src Buffer, offset uint64, into []byte) (Pending, error)
	// Submit hands the commands to the device in order. It returns once the work is queued.
	Submit(cmds []Command) error
	// WaitIdle returns when everything submitted so far has finished, or when ctx ends (with ctx.Err()).
	WaitIdle(ctx context.Context) error
	// MemoryStats returns the counters now.
	MemoryStats() MemoryStats
	// TakeValidationMessages returns and clears the validation messages collected for this device, in order.
	TakeValidationMessages() []string
	// Close destroys the device. Pending reads finish first (or fail with their error). When lost is true the root has
	// already declared the device lost: Close must not wait for the GPU longer than the no-progress limit.
	Close(lost bool) error
}

// Errors a backend returns. The root maps them onto its own error values.
var (
	// ErrOutOfMemory: the platform or host has no memory left. Wrap it with fmt.Errorf("...: %w") to add detail. The
	// root package turns it into its own ErrOutOfMemory error; callers of the root never see this value.
	ErrOutOfMemory = errors.New("onegpu/driver: out of memory")
	// ErrCommandFailed: the platform ended a submission with an error that does not lose the device. The root package
	// turns it into its own ErrCommandFailed error; callers of the root never see this value.
	ErrCommandFailed = errors.New("onegpu/driver: command failed")
)

// LostReason says why a device was lost.
type LostReason int

// The loss reasons.
const (
	LostUnknown    LostReason = iota // the cause is not known
	LostReported                     // the platform said so (VK_ERROR_DEVICE_LOST, a device-removed error)
	LostNoProgress                   // no submission finished within the lost timeout
	LostDestroyed                    // the device was destroyed under the library (WebGPU device.lost "destroyed")
	LostSimulated                    // the caller asked for it
)

// String returns the lower-case reason: "unknown", "reported", "noprogress", "destroyed" or "simulated".
func (r LostReason) String() string {
	switch r {
	case LostReported:
		return "reported"
	case LostNoProgress:
		return "noprogress"
	case LostDestroyed:
		return "destroyed"
	case LostSimulated:
		return "simulated"
	}
	return "unknown"
}

// LostInfo describes a loss.
type LostInfo struct {
	Reason LostReason
	Op     string // the call that saw it, may be empty
	Msg    string
}

// LostError is what a backend call returns when the device is lost; the root declares the device lost.
type LostError struct{ Info LostInfo }

// Error implements error.
func (e *LostError) Error() string {
	return fmt.Sprintf("onegpu/driver: device lost (%s) in %s: %s", e.Info.Reason, e.Info.Op, e.Info.Msg)
}

// ErrValidationUnavailable is returned by [Backend.Open] when [OpenOptions.RequireValidation] is set and the platform's
// validation layer is not installed. The root turns it into an UnsupportedError; callers of the root never see this value.
var ErrValidationUnavailable = errors.New("onegpu/driver: validation layer unavailable")

// ContextDevice is implemented by a [Device] whose Write or WriteTexture can wait on the GPU (the Vulkan backend waits
// for staging memory when its budget is full). The root package uses it for Device.WriteBuffer and
// Device.WriteTexture; a backend without it never waits in those calls, so the plain methods already return promptly.
type ContextDevice interface {
	// WriteContext is [Device.Write] that returns ctx.Err() when ctx ends during a wait. Part of the range may have been
	// written then, and the device stays usable. Nothing the GPU may still use is released.
	WriteContext(ctx context.Context, dst Buffer, offset uint64, data []byte) error
	// WriteTextureContext is [TextureDevice.WriteTexture] with the same rule.
	WriteTextureContext(ctx context.Context, dst Texture, r TextureRegion, data []byte) error
}

// Interrupter is implemented by a [Device] that runs submitted work on the calling goroutine (the CPU backend), so a
// call can be inside a shader that never finishes. The root package calls Interrupt, once, when the device is lost or
// is being closed, from the goroutine that found out; the backend ends the work it is running at its next check and
// that call returns a [*LostError] carrying info. A backend whose work runs on a GPU does not need it.
type Interrupter interface {
	// Interrupt ends running work and makes later calls that would run work fail with a [*LostError] carrying info.
	// It never blocks on the work it ends.
	Interrupt(info LostInfo)
}

// ContextSubmitter is implemented by a [Device] whose Submit runs the work before it returns (the CPU backend). The
// root package uses it for Device.Submit.
type ContextSubmitter interface {
	// SubmitContext is [Device.Submit] that ends the work early when ctx ends and returns ctx.Err(). Part of the
	// commands may have run; the device stays usable.
	SubmitContext(ctx context.Context, cmds []Command) error
}
