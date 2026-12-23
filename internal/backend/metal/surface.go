//go:build darwin && !ios && arm64

package metal

import (
	"context"
	"fmt"
	"sync"
	"time"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

var _ driver.SurfaceDevice = (*mtlDevice)(nil)

// Selectors of CAMetalLayer and CAMetalDrawable (QuartzCore/CAMetalLayer.h, Metal/MTLDrawable.h).
var (
	sIsKindOf       = objc.NewSel("isKindOfClass:")
	sLayerDevice    = objc.NewSel("device")
	sSetLayerDevice = objc.NewSel("setDevice:")
	sSetLayerFormat = objc.NewSel("setPixelFormat:")
	sSetFBOnly      = objc.NewSel("setFramebufferOnly:")
	sSetDisplaySync = objc.NewSel("setDisplaySyncEnabled:")
	sSetMaxDrawable = objc.NewSel("setMaximumDrawableCount:")
	sSetDrawableSz  = objc.NewSel("setDrawableSize:")
	sDrawableSize   = objc.NewSel("drawableSize")
	sNextDrawable   = objc.NewSel("nextDrawable")
	sDrawableTex    = objc.NewSel("texture")
	sPresentDrawble = objc.NewSel("presentDrawable:")
)

type mtlSwapchain struct {
	d      *mtlDevice
	layer  objc.ID // retained
	format driver.Format
	usage  driver.TextureUsage
	count  int

	mu       sync.Mutex
	w, h     uint32
	dirty    bool    // the size changed since the layer was told
	drawable objc.ID // acquired and not yet presented (retained), 0 for none
	tex      *mtlTexture
	closed   bool
}

// CreateSwapchain implements driver.SurfaceDevice for a CAMetalLayer: the source's Display is the layer's address
// (SurfaceMetal). The layer is retained, bound to this device and configured for BGRA8, with presentation paced by the
// layer's display sync (PresentVsync) or not (the other modes). Metal has no mailbox mode; PresentLowLatency uses three
// drawables without waiting for the display, PresentImmediate two.
func (d *mtlDevice) CreateSwapchain(desc driver.SwapchainDesc) (driver.Swapchain, error) {
	if err := d.lostError("CreateSwapchain"); err != nil {
		return nil, err
	}
	if desc.Source.Kind != driver.SurfaceMetal {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected " + "a " + desc.Source.Kind.String() + " window" + "; actual this backend presents to CAMetalLayer only"}
	}
	if desc.Source.Display == 0 {
		return nil, &driver.InvalidError{Arg: "source", Msg: "the CAMetalLayer pointer is nil"}
	}
	if !objc.QuartzAvailable() {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected QuartzCore; actual the framework could not be loaded"}
	}
	s := &mtlSwapchain{d: d, format: driver.FormatBgra8Unorm, usage: driver.TextureRenderTarget | desc.Extra, w: desc.Width, h: desc.Height}
	if desc.SRGB {
		s.format = driver.FormatBgra8UnormSrgb
	}
	var err error
	objc.Pool(func() {
		layer := objc.ID(desc.Source.Display)
		cls := objc.Class("CAMetalLayer")
		if cls == 0 || !objc.Bool(objc.Msg(layer, sIsKindOf, cls)) {
			err = &driver.UnsupportedError{Capability: driver.CapabilityPresent, Detail: "expected a CAMetalLayer; actual another kind of object"}
			return
		}
		s.layer = objc.Retain(layer)
		objc.Msg(s.layer, sSetLayerDevice, d.dev)
		objc.Msg(s.layer, sSetLayerFormat, mtlPixelFormats[s.format])
		// A drawable's texture can be sampled or copied only when the layer is not framebuffer-only.
		objc.Msg(s.layer, sSetFBOnly, objc.B(desc.Extra == 0))
		switch desc.PresentMode {
		case driver.PresentImmediate:
			objc.Msg(s.layer, sSetDisplaySync, 0)
			s.count = 2
		case driver.PresentLowLatency:
			objc.Msg(s.layer, sSetDisplaySync, 0)
			s.count = 3
		default:
			objc.Msg(s.layer, sSetDisplaySync, 1)
			s.count = 3
		}
		objc.Msg(s.layer, sSetMaxDrawable, uintptr(s.count))
		// The window system sizes a layer that belongs to a view; a layer with no size yet takes the one asked for.
		_, cw, ch := objc.MsgD(s.layer, sDrawableSize, nil)
		if cw >= 1 && ch >= 1 {
			s.w, s.h = uint32(cw), uint32(ch)
		} else {
			objc.MsgD(s.layer, sSetDrawableSz, nil, float64(s.w), float64(s.h))
		}
	})
	if err != nil {
		return nil, err
	}
	return s, nil
}

// Format implements driver.Swapchain.
func (s *mtlSwapchain) Format() driver.Format { return s.format }

// Size implements driver.Swapchain.
func (s *mtlSwapchain) Size() (uint32, uint32) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.w, s.h
}

// ImageCount implements driver.Swapchain: the layer's maximum drawable count.
func (s *mtlSwapchain) ImageCount() int { return s.count }

// Resize implements driver.Swapchain: the layer's drawable size changes at the next Acquire.
func (s *mtlSwapchain) Resize(w, h uint32) {
	s.mu.Lock()
	if w != s.w || h != s.h {
		s.w, s.h, s.dirty = w, h, true
	}
	s.mu.Unlock()
}

// dropDrawable releases the drawable acquired and not presented; s.mu is held, inside a pool.
func (s *mtlSwapchain) dropDrawable() {
	if s.drawable != 0 {
		objc.Release(s.drawable)
		s.drawable = 0
	}
	if s.tex != nil {
		objc.Release(s.tex.id)
		s.tex = nil
	}
}

// Acquire implements driver.Swapchain. Metal's nextDrawable waits at most about a second for a free drawable on its
// own, so timeout only decides whether a wait that ends with none counts as skipped (it always does): a zero-sized
// layer and a layer with no free drawable both give [driver.AcquireSkipped]. A layer that now belongs to another
// device, or is no longer a CAMetalLayer, is [driver.ErrSurfaceLost].
func (s *mtlSwapchain) Acquire(timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	_ = timeout
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.closed {
		return nil, 0, driver.ErrSurfaceLost
	}
	if err := s.d.lostError("Acquire"); err != nil {
		return nil, 0, err
	}
	var tex driver.Texture
	status := driver.AcquireSkipped
	var err error
	objc.Pool(func() {
		s.dropDrawable()
		if objc.Msg(s.layer, sLayerDevice) != s.d.dev {
			err = driver.ErrSurfaceLost
			return
		}
		if s.dirty {
			objc.MsgD(s.layer, sSetDrawableSz, nil, float64(s.w), float64(s.h))
			s.dirty = false
		} else if _, cw, ch := objc.MsgD(s.layer, sDrawableSize, nil); cw >= 1 && ch >= 1 && (uint32(cw) != s.w || uint32(ch) != s.h) {
			s.w, s.h = uint32(cw), uint32(ch) // the window system resized the layer
		}
		if s.w == 0 || s.h == 0 {
			return
		}
		dr := objc.Msg(s.layer, sNextDrawable)
		if dr == 0 {
			return
		}
		s.drawable = objc.Retain(dr)
		id := objc.Retain(objc.Msg(dr, sDrawableTex))
		s.tex = &mtlTexture{d: s.d, id: id, typ: mtlTex2D, desc: driver.TextureDesc{Width: s.w, Height: s.h, Depth: 1, Layers: 1, Mips: 1, Samples: 1,
			Format: s.format, Usage: s.usage, Dimension: driver.Dimension2D}}
		tex, status = s.tex, driver.AcquireReady
	})
	return tex, status, err
}

// AcquireContext implements driver.ContextSwapchain. nextDrawable blocks inside Core Animation until a drawable is free
// (it gives up after about a second) and cannot be interrupted, so the acquire runs on its own goroutine and the call
// returns when ctx ends. The goroutine finishes by itself; a drawable it got after the call returned is dropped by the
// next Acquire, Present never sees it, and the next call waits for the goroutine through the swapchain's lock.
func (s *mtlSwapchain) AcquireContext(ctx context.Context, timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	if ctx.Done() == nil {
		return s.Acquire(timeout)
	}
	if err := ctx.Err(); err != nil {
		return nil, 0, err
	}
	type result struct {
		tex driver.Texture
		st  driver.AcquireStatus
		err error
	}
	ch := make(chan result, 1)
	go func() {
		t, st, err := s.Acquire(timeout)
		ch <- result{t, st, err}
	}()
	select {
	case r := <-ch:
		return r.tex, r.st, r.err
	case <-ctx.Done():
		return nil, 0, ctx.Err()
	}
}

// Present implements driver.Swapchain: a command buffer on the device's queue shows the drawable after every earlier
// submission.
func (s *mtlSwapchain) Present() error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.drawable == 0 {
		return fmt.Errorf("metal: present with no acquired image: %w", driver.ErrCommandFailed)
	}
	d := s.d
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		cb := d.newCommandBuffer()
		if cb == 0 {
			err = fmt.Errorf("metal: the command queue returned no command buffer: %w", driver.ErrCommandFailed)
			return
		}
		objc.Msg(cb, sPresentDrawble, s.drawable)
		d.commit(cb)
	})
	objc.Pool(s.dropDrawable)
	return err
}

// Close implements driver.Swapchain.
func (s *mtlSwapchain) Close() error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.closed {
		return nil
	}
	s.closed = true
	objc.Pool(func() {
		s.dropDrawable()
		objc.Release(s.layer)
		s.layer = 0
	})
	return nil
}
