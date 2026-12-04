package driver

import (
	"context"
	"errors"
	"time"
)

// This file is the presentation half of the backend interface. A backend that can show images in a window implements
// [SurfaceDevice] on its Device value; the root asks with a type assertion and reports [UnsupportedError] with the
// capability "Surface" otherwise.

// SurfaceKind is the window system a [SurfaceSource] belongs to.
type SurfaceKind uint8

// The window systems.
const (
	SurfaceX11 SurfaceKind = iota
	SurfaceWayland
	SurfaceWin32
	SurfaceCanvas
	SurfaceAndroid
	SurfaceMetal
)

var surfaceKindNames = [...]string{"x11", "wayland", "win32", "canvas", "android", "metal"}

// String returns the lower-case name of the kind.
func (k SurfaceKind) String() string {
	if int(k) < len(surfaceKindNames) {
		return surfaceKindNames[k]
	}
	return "surface?"
}

// SurfaceSource names a native window. Which fields are used depends on Kind: X11 takes Display (a Display*) and
// Window (the window id); Wayland takes Display (a wl_display*) and Window (a wl_surface*); Win32 takes Display (the
// HINSTANCE) and Window (the HWND); Canvas takes CanvasID; Android and Metal take the native pointer in Display.
type SurfaceSource struct {
	Kind     SurfaceKind
	Display  uintptr
	Window   uint64
	CanvasID string
}

// PresentMode is how a swapchain paces presentation.
type PresentMode uint8

// The present modes. A backend falls back to [PresentVsync], which every surface supports, when the surface lacks the
// mode asked for.
const (
	PresentVsync PresentMode = iota
	PresentLowLatency
	PresentImmediate
)

// SwapchainDesc describes a swapchain. The root has checked that the size is not zero.
type SwapchainDesc struct {
	Source SurfaceSource
	// Width and Height are the initial size, used when the window system reports none.
	Width, Height uint32
	// SRGB asks for an 8-bit BGRA (or RGBA) sRGB format instead of the linear one.
	SRGB bool
	// Extra is usage of the backbuffers besides [TextureRenderTarget].
	Extra       TextureUsage
	PresentMode PresentMode
}

// AcquireStatus is the result of [Swapchain.Acquire].
type AcquireStatus uint8

// The acquire results.
const (
	// AcquireReady: an image was acquired.
	AcquireReady AcquireStatus = iota
	// AcquireSkipped: the surface has no drawable area right now or no image became free within the timeout.
	AcquireSkipped
)

// Swapchain is the images of a window. Its methods are called by one goroutine at a time.
type Swapchain interface {
	// Format is the format of the backbuffers.
	Format() Format
	// Size is the current size in pixels.
	Size() (width, height uint32)
	// ImageCount is the number of backbuffers.
	ImageCount() int
	// Resize records the window's new size; the swapchain is rebuilt at the next Acquire.
	Resize(width, height uint32)
	// Acquire returns the next backbuffer, rebuilding the swapchain first when the window changed. The texture lives as
	// long as the swapchain; closing it does nothing. Commands submitted before Present render into it in the general
	// layout. A swapchain whose window is gone returns [ErrSurfaceLost].
	Acquire(timeout time.Duration) (Texture, AcquireStatus, error)
	// Present queues the acquired backbuffer for display, behind every submission made so far.
	Present() error
	// Close destroys the swapchain once the work that uses its images has finished.
	Close() error
}

// SurfaceDevice is implemented by a [Device] that presents.
type SurfaceDevice interface {
	// CreateSwapchain returns *UnsupportedError for a window system the backend cannot present to (Capability
	// "Surface") and for a device that cannot present to this window ("Present").
	CreateSwapchain(desc SwapchainDesc) (Swapchain, error)
}

// ErrSurfaceLost: the window's drawing surface is gone (VK_ERROR_SURFACE_LOST_KHR). The root package turns it into
// its own ErrSurfaceLost error (a SurfaceLostError); callers of the root never see this value. The swapchain must be closed and
// a new one made once the window has a surface again.
var ErrSurfaceLost = errors.New("onegpu/driver: surface lost")

// ContextSwapchain is implemented by a [Swapchain] whose Acquire waits for a free image and can stop that wait early.
// The root package uses it for Swapchain.Acquire; a swapchain without it is asked with Acquire, whose wait is
// bounded by the timeout alone.
type ContextSwapchain interface {
	// AcquireContext is [Swapchain.Acquire] that returns ctx.Err() when ctx ends during the wait, leaving the
	// swapchain as it was before the call.
	AcquireContext(ctx context.Context, timeout time.Duration) (Texture, AcquireStatus, error)
}
