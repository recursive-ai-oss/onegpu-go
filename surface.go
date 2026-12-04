package onegpu

import (
	"context"
	"errors"
	"fmt"
	"sync"
	"time"

	"recursiveai.org/go/onegpu/driver"
)

// SurfaceKind is the window system a [SurfaceSource] belongs to.
type SurfaceKind = driver.SurfaceKind

// The window systems.
const (
	SurfaceX11     = driver.SurfaceX11
	SurfaceWayland = driver.SurfaceWayland
	SurfaceWin32   = driver.SurfaceWin32
	SurfaceCanvas  = driver.SurfaceCanvas
	SurfaceAndroid = driver.SurfaceAndroid
	SurfaceMetal   = driver.SurfaceMetal
)

// SurfaceSource says where a swapchain draws: a native window the platform layer created. Build one with the
// SurfaceFrom functions of the window's system. It is a comparable value; the zero value names no window.
type SurfaceSource struct {
	kind    SurfaceKind
	display uintptr
	window  uint64
	canvas  string
}

// Kind returns the window system.
func (s SurfaceSource) Kind() SurfaceKind { return s.kind }

// Display returns the first handle: the Display*, the wl_display*, the HINSTANCE, or for Android and Metal sources the
// native pointer itself.
func (s SurfaceSource) Display() uintptr { return s.display }

// Window returns the second handle: the X11 window id, the wl_surface* or the HWND.
func (s SurfaceSource) Window() uint64 { return s.window }

// CanvasID returns the id of the canvas element of a [SurfaceCanvas] source.
func (s SurfaceSource) CanvasID() string { return s.canvas }

// String describes the source for messages.
func (s SurfaceSource) String() string {
	if s.kind == SurfaceCanvas {
		return fmt.Sprintf("%s canvas %q", s.kind, s.canvas)
	}
	return fmt.Sprintf("%s window %#x/%#x", s.kind, s.display, s.window)
}

// PresentMode is how a swapchain paces presentation.
type PresentMode = driver.PresentMode

// The present modes. A mode the surface does not support falls back to [PresentVsync], which every surface supports.
const (
	// PresentVsync waits for the vertical blank and always works. It is the zero value.
	PresentVsync = driver.PresentVsync
	// PresentLowLatency waits for the vertical blank but replaces the queued image with the newest, where supported.
	PresentLowLatency = driver.PresentLowLatency
	// PresentImmediate presents at once and may tear, where supported.
	PresentImmediate = driver.PresentImmediate
)

// AcquireStatus is the result of [Swapchain.Acquire].
type AcquireStatus = driver.AcquireStatus

// The acquire results.
const (
	// AcquireReady: a backbuffer was acquired.
	AcquireReady = driver.AcquireReady
	// AcquireSkipped: the surface has no drawable area right now (a minimized window) or no image became free within
	// the acquire timeout. Skip the frame; no texture is returned.
	AcquireSkipped = driver.AcquireSkipped
)

// SwapchainDesc describes a swapchain for [Device.CreateSwapchain].
type SwapchainDesc struct {
	// Width and Height are the initial size in pixels, used when the window system reports none. Both must be at least 1.
	Width, Height uint32
	// Srgb asks for an sRGB-encoded 8-bit format (BGRA, else RGBA) instead of the linear one. The format is in [Swapchain.Format].
	Srgb bool
	// Extra is usage of the backbuffers besides [TextureRenderTarget], which they always have: [TextureCopySrc] to read
	// them back, [TextureCopyDst], [TextureSampled], [TextureStorage]. A surface that cannot give a usage is [*UnsupportedError].
	Extra TextureUsage
	// PresentMode paces presentation; the zero value is [PresentVsync].
	PresentMode PresentMode
}

// Acquire timeouts: the default and the longest a caller may set.
const (
	DefaultAcquireTimeout = 2 * time.Second
	MaxAcquireTimeout     = 60 * time.Second
)

// ErrSurfaceLost is matched by [SurfaceLostError]: the window's drawing surface is gone.
var ErrSurfaceLost = errors.New("onegpu: surface lost")

// SurfaceLostError says the window's drawing surface is gone, as when its window was destroyed or an app was sent to
// the background. Close the swapchain and make a new one once the window has a surface again. It matches
// [ErrSurfaceLost] under errors.Is.
type SurfaceLostError struct {
	Op      string // the call that saw it
	Message string
}

// Error implements error.
func (e *SurfaceLostError) Error() string {
	s := "onegpu: surface lost"
	if e.Op != "" {
		s += " in " + e.Op
	}
	if e.Message != "" {
		s += ": " + e.Message
	}
	return s
}

// Is reports whether target is [ErrSurfaceLost].
func (e *SurfaceLostError) Is(target error) bool { return target == ErrSurfaceLost }

func (d *Device) surfaceBackend(op string) (driver.SurfaceDevice, error) {
	if err := d.enter(op); err != nil {
		return nil, err
	}
	sd, ok := d.be.(driver.SurfaceDevice)
	if !ok {
		return nil, &UnsupportedError{Capability: "Surface", Expected: "presentation to a window", Actual: "backend " + d.backend + " has none"}
	}
	return sd, nil
}

// wrapSurface turns a presentation error into the library's values.
func (d *Device) wrapSurface(op string, err error) error {
	if errors.Is(err, driver.ErrSurfaceLost) {
		return &SurfaceLostError{Op: op, Message: err.Error()}
	}
	return d.wrapCompute(op, err)
}

// Swapchain presents rendered images to a window. Per frame: [Swapchain.Acquire] a backbuffer, record and submit
// commands that render into it, then [Swapchain.Present]. A swapchain is used by one goroutine at a time.
type Swapchain struct {
	dev *Device
	be  driver.Swapchain
	src SurfaceSource
	closeOnce

	mu       sync.Mutex
	timeout  time.Duration
	acquired bool
	usage    TextureUsage
}

// CreateSwapchain makes a swapchain that presents to the window src names.
//
// Errors: [*ShapeError] for a size of zero, a handle of zero, an unknown present mode or a usage that is not one of
// copy-source, copy-destination, sampled and storage; [*UnsupportedError] for a window system the backend cannot present
// to (the Capability is "Surface"), a window the adapter cannot present to ("Present"), a usage the surface lacks
// ("SwapchainUsage") and a surface without an 8-bit format ("SwapchainFormat"); [*SurfaceLostError] when the window is
// already gone.
func (d *Device) CreateSwapchain(src SurfaceSource, desc SwapchainDesc) (*Swapchain, error) {
	const op = "Device.CreateSwapchain"
	sd, err := d.surfaceBackend(op)
	if err != nil {
		return nil, err
	}
	shape := func(arg, msg string) error { return &ShapeError{Op: op, Arg: arg, Msg: msg} }
	if desc.Width == 0 || desc.Height == 0 {
		return nil, shape("desc", "the size must be at least 1x1")
	}
	if desc.Extra&^(TextureCopySrc|TextureCopyDst|TextureSampled|TextureStorage) != 0 {
		return nil, shape("desc.Extra", "must be a set of the copy-source, copy-destination, sampled and storage usages")
	}
	if desc.PresentMode > PresentImmediate {
		return nil, shape("desc.PresentMode", "is not a present mode")
	}
	switch src.kind {
	case SurfaceX11, SurfaceWayland, SurfaceWin32:
		if src.display == 0 || src.window == 0 {
			return nil, shape("src", "a window handle is zero")
		}
	case SurfaceCanvas:
		if src.canvas == "" {
			return nil, shape("src", "the canvas id is empty")
		}
	case SurfaceAndroid, SurfaceMetal:
		if src.display == 0 {
			return nil, shape("src", "the native handle is zero")
		}
	default:
		return nil, shape("src", "the source names no window system")
	}
	be, err := sd.CreateSwapchain(driver.SwapchainDesc{
		Source: driver.SurfaceSource{Kind: src.kind, Display: src.display, Window: src.window, CanvasID: src.canvas},
		Width:  desc.Width, Height: desc.Height, Srgb: desc.Srgb, Extra: desc.Extra, PresentMode: desc.PresentMode,
	})
	if err != nil {
		return nil, d.wrapSurface(op, err)
	}
	return &Swapchain{dev: d, be: be, src: src, timeout: DefaultAcquireTimeout, usage: TextureRenderTarget | desc.Extra}, nil
}

// Source returns the window the swapchain presents to.
func (s *Swapchain) Source() SurfaceSource { return s.src }

// Format returns the format of the backbuffers: BGRA or RGBA, 8 bits, sRGB-encoded when the description asked for it.
func (s *Swapchain) Format() Format { return s.be.Format() }

// Size returns the size of the backbuffers in pixels: the window's, once the swapchain has been built for it.
func (s *Swapchain) Size() (width, height uint32) { return s.be.Size() }

// ImageCount returns the number of backbuffers.
func (s *Swapchain) ImageCount() int { return s.be.ImageCount() }

// AcquireTimeout returns how long [Swapchain.Acquire] waits for a free backbuffer; the default is [DefaultAcquireTimeout].
func (s *Swapchain) AcquireTimeout() time.Duration {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.timeout
}

// SetAcquireTimeout sets how long Acquire waits for a free backbuffer before it reports [AcquireSkipped]. A window the
// system never shows would otherwise block the frame loop. The value must be positive and at most [MaxAcquireTimeout]
// ([*ShapeError] otherwise).
func (s *Swapchain) SetAcquireTimeout(t time.Duration) error {
	if t <= 0 || t > MaxAcquireTimeout {
		return &ShapeError{Op: "Swapchain.SetAcquireTimeout", Arg: "t", Msg: fmt.Sprintf("%v is outside (0, %v]", t, MaxAcquireTimeout)}
	}
	s.mu.Lock()
	s.timeout = t
	s.mu.Unlock()
	return nil
}

// Resize tells the swapchain the window's new size in pixels; it is rebuilt at the next Acquire. Both must be at least 1.
func (s *Swapchain) Resize(width, height uint32) error {
	const op = "Swapchain.Resize"
	if err := s.enter(op); err != nil {
		return err
	}
	if width == 0 || height == 0 {
		return &ShapeError{Op: op, Arg: "size", Msg: "must be at least 1x1"}
	}
	s.be.Resize(width, height)
	return nil
}

func (s *Swapchain) enter(op string) error {
	if s.isClosed() {
		return &MisuseError{Op: op, Msg: "the swapchain is closed"}
	}
	return s.dev.enter(op)
}

// Acquire returns the next backbuffer to render into, rebuilding the swapchain first when the window changed. The
// texture is valid until [Swapchain.Present]; closing it does nothing; commands submitted before Present that render
// into it show up in the window. The status is [AcquireSkipped] (and the texture nil) when there is no drawable area or
// no image became free in time; skip the frame and try again.
//
// Errors: [*SurfaceLostError] when the window is gone; [*MisuseError] when a backbuffer is already acquired.
func (s *Swapchain) Acquire() (*Texture, AcquireStatus, error) {
	return s.acquire("Swapchain.Acquire", context.Background())
}

// AcquireContext is [Swapchain.Acquire] bounded by ctx. A ctx that is already done returns its error before anything
// happens. A deadline shorter than [Swapchain.AcquireTimeout] shortens the wait for a free backbuffer; if ctx ends
// before one is free the call returns ctx.Err() instead of [AcquireSkipped]. Cancellation ends the wait promptly where
// the backend can stop it (Vulkan); elsewhere it is seen before the wait begins and after it. The swapchain is as it was
// before the call when it returns ctx's error.
func (s *Swapchain) AcquireContext(ctx context.Context) (*Texture, AcquireStatus, error) {
	if err := ctx.Err(); err != nil {
		return nil, 0, err
	}
	t, st, err := s.acquire("Swapchain.AcquireContext", ctx)
	if err == nil && st != AcquireReady {
		if cerr := ctx.Err(); cerr != nil {
			return nil, 0, cerr
		}
	}
	return t, st, err
}

func (s *Swapchain) acquire(op string, ctx context.Context) (*Texture, AcquireStatus, error) {
	if err := s.enter(op); err != nil {
		return nil, 0, err
	}
	s.mu.Lock()
	if s.acquired {
		s.mu.Unlock()
		return nil, 0, &MisuseError{Op: op, Msg: "a backbuffer is already acquired; present it first"}
	}
	timeout := s.timeout
	s.mu.Unlock()
	if dl, ok := ctx.Deadline(); ok {
		timeout = max(min(timeout, time.Until(dl)), time.Millisecond)
	}
	var bt driver.Texture
	var st AcquireStatus
	var err error
	if cs, ok := s.be.(driver.ContextSwapchain); ok && ctx.Done() != nil {
		bt, st, err = cs.AcquireContext(ctx, timeout)
	} else {
		bt, st, err = s.be.Acquire(timeout)
	}
	if err != nil && (errors.Is(err, context.Canceled) || errors.Is(err, context.DeadlineExceeded)) {
		return nil, 0, err
	}
	if err != nil {
		return nil, 0, s.dev.wrapSurface(op, err)
	}
	if st != AcquireReady {
		return nil, st, nil
	}
	w, h := s.be.Size()
	s.mu.Lock()
	defer s.mu.Unlock()
	s.acquired = true
	return &Texture{dev: s.dev, be: bt, desc: Texture2D(w, h, s.be.Format(), s.usage)}, AcquireReady, nil
}

// Present queues the acquired backbuffer for display, behind every submission made so far; the commands that rendered
// into it must already be submitted. An error of [*SurfaceLostError] means the window is gone.
func (s *Swapchain) Present() error {
	const op = "Swapchain.Present"
	if err := s.enter(op); err != nil {
		return err
	}
	s.mu.Lock()
	if !s.acquired {
		s.mu.Unlock()
		return &MisuseError{Op: op, Msg: "no backbuffer is acquired"}
	}
	s.acquired = false
	s.mu.Unlock()
	if err := s.be.Present(); err != nil {
		return s.dev.wrapSurface(op, err)
	}
	return nil
}

// Close destroys the swapchain once the work that uses its backbuffers has finished. Closing twice, or after the
// device was closed, does nothing and returns nil.
func (s *Swapchain) Close() error {
	if s.markClosed() {
		s.dev.release(s.be)
	}
	return nil
}
