//go:build js && wasm

package webgpu

import (
	"sync"
	"syscall/js"
	"time"

	"recursiveai.org/go/onegpu/driver"
)

// swapchain presents to a canvas element: its WebGPU context hands out the current texture, and the browser shows it
// when the page next draws a frame, so Present has nothing left to do.
type swapchain struct {
	dev    *device
	canvas js.Value
	ctx    js.Value
	format driver.Format
	extra  driver.TextureUsage

	mu     sync.Mutex
	w, h   uint32
	closed bool
	cur    *texture
}

func (d *device) CreateSwapchain(desc driver.SwapchainDesc) (sc driver.Swapchain, err error) {
	defer catch(&err)
	if desc.Source.Kind != driver.SurfaceCanvas {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected a canvas; actual " + desc.Source.Kind.String() + " (a browser presents to canvas elements only)"}
	}
	if e := d.lostErr("CreateSwapchain"); e != nil {
		return nil, e
	}
	canvas := js.Global().Get("document").Call("getElementById", desc.Source.CanvasID)
	if canvas.IsNull() || canvas.IsUndefined() {
		return nil, &driver.InvalidError{Arg: "canvas", Msg: "the page has no element with id " + desc.Source.CanvasID}
	}
	ctx := canvas.Call("getContext", "webgpu")
	if ctx.IsNull() || ctx.IsUndefined() {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected a WebGPU canvas context; actual " + "the element " + desc.Source.CanvasID + " gives none"}
	}
	pref := navigatorGPU().Call("getPreferredCanvasFormat").String()
	f, linear := driver.FormatBgra8Unorm, "bgra8unorm"
	if pref == "rgba8unorm" {
		f, linear = driver.FormatRgba8Unorm, "rgba8unorm"
	}
	var views []any
	if desc.SRGB {
		f = map[driver.Format]driver.Format{driver.FormatBgra8Unorm: driver.FormatBgra8UnormSrgb, driver.FormatRgba8Unorm: driver.FormatRgba8UnormSrgb}[f]
		views = append(views, formatNames[f])
	}
	usage := texRender | texCopySrc | texCopyDst
	if desc.Extra&driver.TextureSampled != 0 {
		usage |= texSampled
	}
	if desc.Extra&driver.TextureStorage != 0 {
		usage |= texStorage
	}
	if canvas.Get("width").Int() != int(desc.Width) || canvas.Get("height").Int() != int(desc.Height) {
		canvas.Set("width", desc.Width)
		canvas.Set("height", desc.Height)
	}
	ctx.Call("configure", obj("device", d.dev, "format", linear, "usage", usage, "alphaMode", "opaque", "viewFormats", js.ValueOf(views)))
	s := &swapchain{dev: d, canvas: canvas, ctx: ctx, format: f, extra: desc.Extra, w: uint32(canvas.Get("width").Int()), h: uint32(canvas.Get("height").Int())}
	return s, nil
}

func (s *swapchain) Format() driver.Format { return s.format }
func (s *swapchain) ImageCount() int       { return 2 }

func (s *swapchain) Size() (uint32, uint32) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.w, s.h
}

func (s *swapchain) Resize(w, h uint32) {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.w, s.h = w, h
}

func (s *swapchain) Acquire(time.Duration) (tx driver.Texture, st driver.AcquireStatus, err error) {
	defer catch(&err)
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.closed {
		return nil, driver.AcquireSkipped, driver.ErrSurfaceLost
	}
	if s.w == 0 || s.h == 0 {
		return nil, driver.AcquireSkipped, nil
	}
	if uint32(s.canvas.Get("width").Int()) != s.w || uint32(s.canvas.Get("height").Int()) != s.h {
		s.canvas.Set("width", s.w)
		s.canvas.Set("height", s.h)
	}
	jt := s.ctx.Call("getCurrentTexture")
	usage := driver.TextureRenderTarget | driver.TextureCopySrc | driver.TextureCopyDst | s.extra
	desc := driver.TextureDesc{Width: s.w, Height: s.h, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: s.format, Usage: usage}
	s.cur = &texture{dev: s.dev, js: jt, desc: desc, views: map[string]js.Value{}}
	if s.format.IsSRGB() {
		s.cur.viewFormat = formatNames[s.format]
	}
	return s.cur, driver.AcquireReady, nil
}

func (s *swapchain) Present() error { return nil }

func (s *swapchain) Close() (err error) {
	defer catch(&err)
	s.mu.Lock()
	defer s.mu.Unlock()
	if !s.closed {
		s.closed = true
		s.ctx.Call("unconfigure")
	}
	return nil
}
