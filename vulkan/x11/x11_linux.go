//go:build linux && (amd64 || arm64)

package x11

import (
	"errors"
	"fmt"
	"runtime"
	"sync"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/internal/ffi"
)

// ErrUnsupported is returned on platforms without libX11 support.
var ErrUnsupported = errors.New("x11: not supported on this platform")

// noopHandler is an Xlib error handler that ignores the error (handler_*.s); handlerAddr returns its address.
func noopHandler()

var _ = noopHandler // referenced from handler_*.s through handlerAddr
func handlerAddr() uintptr

type api struct {
	open, setErrorHandler, defaultScreen, rootWindow, blackPixel, createSimple, mapWindow, resize, destroy, sync, closeDisplay, getGeometry uintptr
}

var (
	once   sync.Once
	fns    api
	fnsErr error
)

func load() (*api, error) {
	once.Do(func() {
		lib, err := ffi.Open("libX11.so.6", "libX11.so")
		if err != nil {
			fnsErr = fmt.Errorf("x11: libX11 not found: %w", err)
			return
		}
		for _, e := range []struct {
			name string
			to   *uintptr
		}{{"XOpenDisplay", &fns.open}, {"XSetErrorHandler", &fns.setErrorHandler}, {"XDefaultScreen", &fns.defaultScreen}, {"XRootWindow", &fns.rootWindow}, {"XBlackPixel", &fns.blackPixel},
			{"XCreateSimpleWindow", &fns.createSimple}, {"XMapWindow", &fns.mapWindow}, {"XResizeWindow", &fns.resize},
			{"XGetGeometry", &fns.getGeometry}, {"XDestroyWindow", &fns.destroy}, {"XSync", &fns.sync}, {"XCloseDisplay", &fns.closeDisplay}} {
			if *e.to, err = ffi.Sym(lib, e.name); err != nil {
				fnsErr = fmt.Errorf("x11: %w", err)
				return
			}
		}
		// Xlib's default error handler ends the process. A Vulkan driver talks to the X server over its own connection
		// in this process, and some (NVIDIA) provoke an error when a window they present to is destroyed; the error must
		// reach the driver as a result code, not end the program.
		ffi.Call(fns.setErrorHandler, handlerAddr())
	})
	return &fns, fnsErr
}

// Display is an X11 connection. Methods are safe for concurrent use.
type Display struct {
	mu     sync.Mutex
	ptr    uintptr
	screen uintptr
}

// Open connects to the X server called name; an empty name is the DISPLAY environment variable's
// (library users choose; the tests never pass an empty name).
func Open(name string) (*Display, error) {
	f, err := load()
	if err != nil {
		return nil, err
	}
	var p uintptr
	if name != "" {
		c := ffi.CString(name)
		p = ffi.Call(f.open, uintptr(unsafe.Pointer(c)))
		runtime.KeepAlive(c)
	} else {
		p = ffi.Call(f.open, 0)
	}
	if p == 0 {
		return nil, fmt.Errorf("x11: cannot open display %q", name)
	}
	return &Display{ptr: p, screen: ffi.Call(f.defaultScreen, p) & 0xffffffff}, nil
}

// Handle returns the Display* for [onegpu.SurfaceSource] values. It is valid until Close.
func (d *Display) Handle() uintptr { return d.ptr }

// CreateWindow creates and maps a window of the size on the default screen and waits for the server to have it. It
// returns the window id.
func (d *Display) CreateWindow(width, height uint32) (uint64, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.ptr == 0 {
		return 0, errors.New("x11: display closed")
	}
	f := &fns
	root := ffi.Call(f.rootWindow, d.ptr, d.screen)
	black := ffi.Call(f.blackPixel, d.ptr, d.screen)
	w := ffi.Call(f.createSimple, d.ptr, root, 0, 0, uintptr(width), uintptr(height), 0, black, black)
	if w == 0 {
		return 0, errors.New("x11: XCreateSimpleWindow failed")
	}
	ffi.Call(f.mapWindow, d.ptr, w)
	ffi.Call(f.sync, d.ptr, 0)
	_ = d.waitSize(uint64(w), width, height)
	return uint64(w), nil
}

// Resize changes a window's size and waits for the server to have done it.
func (d *Display) Resize(window uint64, width, height uint32) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.ptr == 0 {
		return errors.New("x11: display closed")
	}
	ffi.Call(fns.resize, d.ptr, uintptr(window), uintptr(width), uintptr(height))
	ffi.Call(fns.sync, d.ptr, 0)
	return d.waitSize(window, width, height)
}

// geometry reads a window's size from the server. ok is false when the request failed (the window is gone).
func (d *Display) geometry(window uint64) (w, h uint32, ok bool) {
	// XGetGeometry stores a Window, two ints, two unsigned ints and two more values; each gets its own 8-byte slot.
	var out [8]uint64
	var pin runtime.Pinner
	pin.Pin(&out)
	defer pin.Unpin()
	p := func(i int) uintptr { return uintptr(unsafe.Pointer(&out[i])) }
	r := ffi.Call(fns.getGeometry, d.ptr, uintptr(window), p(0), p(1), p(2), p(3), p(4), p(5), p(6)) & 0xffffffff
	return uint32(out[3]), uint32(out[4]), r != 0
}

// waitSize waits, for at most two seconds, until the server reports the window at the size. A window manager that
// redirects the resize answers asynchronously, so XSync alone does not mean the size has applied (and a Vulkan driver
// reads the window's size from the server when asked for the surface's currentExtent). A window the server refuses to
// resize (a manager may clamp it) is not an error: the caller reads the size back through the surface.
func (d *Display) waitSize(window uint64, width, height uint32) error {
	deadline := time.Now().Add(2 * time.Second)
	for {
		w, h, ok := d.geometry(window)
		if !ok || (w == width && h == height) || time.Now().After(deadline) {
			return nil
		}
		time.Sleep(time.Millisecond)
	}
}

// Destroy destroys a window and waits for the server to have done it.
func (d *Display) Destroy(window uint64) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.ptr == 0 {
		return errors.New("x11: display closed")
	}
	ffi.Call(fns.destroy, d.ptr, uintptr(window))
	ffi.Call(fns.sync, d.ptr, 0)
	return nil
}

// Close ends the connection; its windows are destroyed by the server. Closing twice does nothing.
func (d *Display) Close() error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.ptr != 0 {
		ffi.Call(fns.closeDisplay, d.ptr)
		d.ptr = 0
	}
	return nil
}
