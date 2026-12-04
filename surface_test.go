package onegpu_test

import (
	"errors"
	"testing"

	"recursiveai.org/go/onegpu"
)

func TestSurfaceSources(t *testing.T) {
	x := onegpu.SurfaceFromX11(onegpu.X11Window{Display: 0x1234, Window: 86})
	if x.Kind() != onegpu.SurfaceX11 || x.Display() != 0x1234 || x.Window() != 86 {
		t.Fatalf("x11 source: %v", x)
	}
	w := onegpu.SurfaceFromWayland(onegpu.WaylandWindow{Display: 9029, Surface: 103})
	if w.Kind() != onegpu.SurfaceWayland || w.Display() != 9029 || w.Window() != 103 {
		t.Fatalf("wayland source: %v", w)
	}
	c := onegpu.SurfaceFromCanvas("game")
	if c.Kind() != onegpu.SurfaceCanvas || c.CanvasID() != "game" {
		t.Fatalf("canvas source: %v", c)
	}
	if x != onegpu.SurfaceFromX11(onegpu.X11Window{Display: 0x1234, Window: 86}) || x == w {
		t.Fatal("sources are not comparable values")
	}
}

func TestSurfaceLostError(t *testing.T) {
	var err error = &onegpu.SurfaceLostError{Op: "Swapchain.Present"}
	if !errors.Is(err, onegpu.ErrSurfaceLost) {
		t.Fatal("does not match ErrSurfaceLost")
	}
	var sl *onegpu.SurfaceLostError
	if !errors.As(err, &sl) || sl.Op != "Swapchain.Present" {
		t.Fatal("errors.As lost the value")
	}
}

// The CPU backend has no window system: a swapchain is an unsupported-capability error, not a panic.
func TestSwapchainUnsupportedOnCPU(t *testing.T) {
	d := rdDevice(t)
	_, err := d.CreateSwapchain(onegpu.SurfaceFromX11(onegpu.X11Window{Display: 1, Window: 2}), onegpu.SwapchainDesc{Width: 8, Height: 8})
	var ue *onegpu.UnsupportedError
	if !errors.As(err, &ue) || ue.Capability != "Surface" {
		t.Fatalf("got %v, want unsupported Surface", err)
	}
}
