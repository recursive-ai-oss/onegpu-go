package onegpu

// This file holds the window handles a program passes to present: one small value type per window system. The windowing
// library that created the window fills them in; onegpu imports no windowing library. Pointers are given as uintptr so
// the types stay free of unsafe and comparable.
//
// The handles are not checked beyond being nonzero: a handle that is nonzero but names no live window or display goes to
// the driver as it is, and what happens then is up to the driver (the process may crash). The library never owns,
// creates, resizes or destroys a window; the window and its display connection must stay alive until the swapchain made
// from them is closed.

// X11Window names an X11 window: the Display* of the connection and the window id (an XID). An XID is 32 bits wide; Window
// is a uint64 because every window system's second handle (a wl_surface*, an HWND) travels in the same field of a
// [SurfaceSource].
type X11Window struct {
	Display uintptr
	Window  uint64
}

// WaylandWindow names a Wayland surface: the wl_display* and the wl_surface*.
type WaylandWindow struct {
	Display uintptr
	Surface uintptr
}

// Win32Window names a Win32 window: the HINSTANCE and the HWND.
type Win32Window struct {
	HInstance uintptr
	HWND      uintptr
}

// CocoaLayer is a CAMetalLayer* the window system made for a view.
type CocoaLayer uintptr

// AndroidWindow is an ANativeWindow*.
type AndroidWindow uintptr

// CanvasID names a canvas element of a web page by its id.
type CanvasID string

// SurfaceFromX11 returns the source of an X11 window.
func SurfaceFromX11(w X11Window) SurfaceSource {
	return SurfaceSource{kind: SurfaceX11, display: w.Display, window: w.Window}
}

// SurfaceFromWayland returns the source of a Wayland surface.
func SurfaceFromWayland(w WaylandWindow) SurfaceSource {
	return SurfaceSource{kind: SurfaceWayland, display: w.Display, window: uint64(w.Surface)}
}

// SurfaceFromWin32 returns the source of a Win32 window.
func SurfaceFromWin32(w Win32Window) SurfaceSource {
	return SurfaceSource{kind: SurfaceWin32, display: w.HInstance, window: uint64(w.HWND)}
}

// SurfaceFromMetalLayer returns the source of a CAMetalLayer.
func SurfaceFromMetalLayer(l CocoaLayer) SurfaceSource {
	return SurfaceSource{kind: SurfaceMetal, display: uintptr(l)}
}

// SurfaceFromAndroid returns the source of an Android native window.
func SurfaceFromAndroid(w AndroidWindow) SurfaceSource {
	return SurfaceSource{kind: SurfaceAndroid, display: uintptr(w)}
}

// SurfaceFromCanvas returns the source of a browser canvas element.
func SurfaceFromCanvas(id CanvasID) SurfaceSource {
	return SurfaceSource{kind: SurfaceCanvas, canvas: string(id)}
}
