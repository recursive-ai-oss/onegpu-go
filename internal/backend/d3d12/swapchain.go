//go:build windows && amd64

package d3d12

import (
	"context"
	"errors"
	"fmt"
	"sync"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
)

// DXGI values (dxgi.h, dxgi1_2.h).
const (
	dxgiFormatB8G8R8A8   = 87
	dxgiUsageShaderInput = 0x10
	dxgiUsageRenderOut   = 0x20
	dxgiUsageUAV         = 0x400
	dxgiSwapFlipDiscard  = 4
	dxgiFlagAllowTearing = 0x800
	dxgiPresentTearing   = 0x200
	dxgiMWANoAltEnter    = 0x2
	swapBuffers          = 3
)

// swapchain is a flip-model DXGI swap chain on a Win32 window. Its backbuffers are textures that live as long as the chain.
// Backbuffers are created in the 8-bit BGRA unorm format; an sRGB chain views the same memory through the sRGB format (flip
// model chains cannot be created sRGB, and DXGI documents that view as the way to get one).
type swapchain struct {
	d       *device
	hwnd    uintptr
	sc      com // IDXGISwapChain3
	format  driver.Format
	extra   driver.TextureUsage
	mode    driver.PresentMode
	tearing bool

	mu           sync.Mutex
	w, h         uint32
	pendW, pendH uint32 // a size asked for with Resize, used when the window reports none
	tex          []*texture
	acquired     int // index of the acquired backbuffer, -1 when none
	closed       bool
}

// CreateSwapchain implements driver.SurfaceDevice.
func (d *device) CreateSwapchain(desc driver.SwapchainDesc) (driver.Swapchain, error) {
	if desc.Source.Kind != driver.SurfaceWin32 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected a Win32 window; actual " + desc.Source.Kind.String() + " (Direct3D 12 presents to Win32 windows)"}
	}
	if err := d.lostError("CreateSwapchain"); err != nil {
		return nil, err
	}
	hwnd := uintptr(desc.Source.Window)
	if !isWindow(hwnd) {
		return nil, &driver.InvalidError{Arg: "src", Msg: fmt.Sprintf("%#x is not a window", hwnd)}
	}
	s := &swapchain{d: d, hwnd: hwnd, extra: desc.Extra, mode: desc.PresentMode, acquired: -1, format: driver.FormatBgra8Unorm}
	if desc.SRGB {
		s.format = driver.FormatBgra8UnormSrgb
	}
	w, h := desc.Width, desc.Height
	if cw, ch, ok := clientSize(hwnd); ok && cw > 0 && ch > 0 {
		w, h = cw, ch
	}
	fac, err := d.s.factory()
	if err != nil {
		return nil, d.failure("CreateDXGIFactory", err)
	}
	defer fac.release()
	if f5 := fac.queryInterface(&iidIDXGIFactory5); f5 != 0 {
		v := newMem(4)
		if !hres(int32(f5.call(28, 0, v.addr(0), 4))).failed() && v.rd32(0) != 0 { // CheckFeatureSupport(PRESENT_ALLOW_TEARING)
			s.tearing = true
		}
		v.free()
		f5.release()
	}
	usage := uint32(dxgiUsageRenderOut)
	if desc.Extra&driver.TextureSampled != 0 {
		usage |= dxgiUsageShaderInput
	}
	if desc.Extra&driver.TextureStorage != 0 {
		usage |= dxgiUsageUAV
	}
	sd := newMem(48)
	sd.u32(0, w)
	sd.u32(4, h)
	sd.u32(8, dxgiFormatB8G8R8A8)
	sd.u32(16, 1) // sample count
	sd.u32(24, usage)
	sd.u32(28, swapBuffers)
	sd.u32(36, dxgiSwapFlipDiscard)
	if s.tearing {
		sd.u32(44, dxgiFlagAllowTearing)
	}
	d.mu.Lock()
	var sc1 uintptr
	r := fac.call(15, uintptr(d.queue), hwnd, sd.addr(0), 0, 0, uintptr(unsafe.Pointer(&sc1))) // IDXGIFactory2::CreateSwapChainForHwnd
	d.mu.Unlock()
	sd.free()
	if err := check(r); err != nil {
		if desc.Extra&(driver.TextureSampled|driver.TextureStorage) != 0 {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilitySwapchainUsage, Detail: "expected the requested backbuffer usage; actual " + err.Error()}
		}
		if !isWindow(hwnd) {
			return nil, driver.ErrSurfaceLost
		}
		return nil, d.failure("CreateSwapChainForHwnd", err)
	}
	s.sc = com(sc1).queryInterface(&iidIDXGISwapChain3)
	com(sc1).release()
	if s.sc == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityPresent, Detail: "expected IDXGISwapChain3; actual the swap chain lacks it"}
	}
	fac.call(8, hwnd, dxgiMWANoAltEnter) // MakeWindowAssociation: the window never goes exclusive fullscreen on Alt+Enter
	s.w, s.h = w, h
	if err := s.fetch(); err != nil {
		s.sc.release()
		return nil, err
	}
	d.mu.Lock()
	if d.swaps == nil {
		d.swaps = map[*swapchain]struct{}{}
	}
	d.swaps[s] = struct{}{}
	d.mu.Unlock()
	return s, nil
}

// fetch wraps the chain's buffers as textures.
func (s *swapchain) fetch() error {
	s.tex = s.tex[:0]
	for i := 0; i < swapBuffers; i++ {
		var res uintptr
		if err := check(s.sc.call(9, uintptr(i), uintptr(unsafe.Pointer(&iidID3D12Resource)), uintptr(unsafe.Pointer(&res)))); err != nil { // GetBuffer
			s.dropBuffers()
			return s.d.failure("GetBuffer", err)
		}
		t := &texture{d: s.d, res: com(res), fi: formatTable[s.format], layers: 1, state: stateCommon, swap: true,
			desc: driver.TextureDesc{Width: s.w, Height: s.h, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: s.format,
				Usage: driver.TextureRenderTarget | s.extra, Dimension: driver.Dimension2D}}
		s.tex = append(s.tex, t)
	}
	return nil
}

func (s *swapchain) dropBuffers() {
	for _, t := range s.tex {
		t.res.release()
	}
	s.tex = nil
}

// Format implements driver.Swapchain.
func (s *swapchain) Format() driver.Format { return s.format }

// Size implements driver.Swapchain.
func (s *swapchain) Size() (uint32, uint32) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.w, s.h
}

// ImageCount implements driver.Swapchain.
func (s *swapchain) ImageCount() int { return swapBuffers }

// Resize implements driver.Swapchain. The window's own client size decides at the next Acquire; a size given here is used
// when the window reports none.
func (s *swapchain) Resize(w, h uint32) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if _, _, ok := clientSize(s.hwnd); !ok {
		s.pendW, s.pendH = w, h
	}
}

// Acquire implements driver.Swapchain.
func (s *swapchain) Acquire(timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	return s.AcquireContext(context.Background(), timeout)
}

// AcquireContext implements driver.ContextSwapchain. The only wait an acquire has is the one for the queue to go idle
// before the buffers are resized after the window changed size; ctx ends it, and the chain is then rebuilt by the next
// Acquire. A frame-latency wait does not exist here: the chain is not created waitable.
func (s *swapchain) AcquireContext(ctx context.Context, timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.closed {
		return nil, 0, driver.ErrSurfaceLost
	}
	if err := s.d.lostError("Acquire"); err != nil {
		return nil, 0, err
	}
	if !isWindow(s.hwnd) {
		return nil, 0, driver.ErrSurfaceLost
	}
	if isIconic(s.hwnd) {
		return nil, driver.AcquireSkipped, nil
	}
	w, h := s.w, s.h
	if cw, ch, ok := clientSize(s.hwnd); ok {
		if cw == 0 || ch == 0 {
			return nil, driver.AcquireSkipped, nil
		}
		w, h = cw, ch
	} else if s.pendW != 0 {
		w, h = s.pendW, s.pendH
	}
	if w != s.w || h != s.h {
		if err := s.rebuild(ctx, w, h); err != nil {
			return nil, 0, err
		}
	}
	idx := int(uint32(s.sc.call(36))) // GetCurrentBackBufferIndex
	if idx < 0 || idx >= len(s.tex) {
		return nil, 0, fmt.Errorf("d3d12: the swap chain reports back buffer %d of %d: %w", idx, len(s.tex), driver.ErrCommandFailed)
	}
	s.acquired = idx
	return s.tex[idx], driver.AcquireReady, nil
}

// rebuild resizes the chain's buffers once the queue has finished with them; s.mu is held.
func (s *swapchain) rebuild(ctx context.Context, w, h uint32) error {
	d := s.d
	// An empty submission behind everything gives the debug layer's lifetime tracking a fence to retire the buffers on.
	v, err := d.submit("Resize", func(*frame) error { return nil })
	if err != nil {
		return err
	}
	if err := d.waitValue(ctx, "Resize", v); err != nil {
		return err
	}
	// A closed command list keeps references to the resources it recorded until it is reset, and ResizeBuffers fails (with
	// a DXGI exception under the debug layer) while any reference to a buffer is outstanding. The queue is idle, so the idle
	// frames' lists are dropped and made again when needed.
	d.mu.Lock()
	d.reclaim()
	for _, f := range d.idle {
		f.list.release()
		f.alloc.release()
	}
	d.idle = nil
	for t := range d.heapPool {
		for _, h := range d.heapPool[t] {
			h.heap.release()
		}
		d.heapPool[t] = nil
	}
	d.mu.Unlock()
	s.dropBuffers()
	flags := uint32(0)
	if s.tearing {
		flags = dxgiFlagAllowTearing
	}
	if err := check(s.sc.call(13, 0, uintptr(w), uintptr(h), 0, uintptr(flags))); err != nil { // ResizeBuffers (keep count and format)
		if !isWindow(s.hwnd) {
			return driver.ErrSurfaceLost
		}
		return d.failure("ResizeBuffers", err)
	}
	s.w, s.h = w, h
	return s.fetch()
}

// Present implements driver.Swapchain. The backbuffer goes back to the present state behind every submission made so far,
// then DXGI queues it on the command queue.
func (s *swapchain) Present() error {
	s.mu.Lock()
	idx := s.acquired
	closed := s.closed
	s.acquired = -1
	s.mu.Unlock()
	if closed {
		return driver.ErrSurfaceLost
	}
	if idx < 0 {
		return &driver.InvalidError{Arg: "swapchain", Msg: "no backbuffer is acquired"}
	}
	d := s.d
	t := s.tex[idx]
	if _, err := d.submit("Present", func(f *frame) error {
		f.transition(t.res, &t.state, stateCommon)
		return nil
	}); err != nil {
		return err
	}
	if !isWindow(s.hwnd) {
		return driver.ErrSurfaceLost
	}
	sync, flags := uintptr(1), uintptr(0)
	if s.mode == driver.PresentImmediate {
		sync = 0
		if s.tearing {
			flags = dxgiPresentTearing
		}
	}
	r := hres(int32(s.sc.call(8, sync, flags))) // IDXGISwapChain::Present
	if r.failed() {
		if !isWindow(s.hwnd) {
			return driver.ErrSurfaceLost
		}
		return d.failure("Present", r)
	}
	return nil
}

// Close implements driver.Swapchain.
func (s *swapchain) Close() error {
	d := s.d
	d.mu.Lock()
	delete(d.swaps, s)
	d.mu.Unlock()
	return s.destroy()
}

// destroy releases the chain after the queue has finished with its buffers.
func (s *swapchain) destroy() error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.closed {
		return nil
	}
	s.closed = true
	d := s.d
	// Present queues the flip on the command queue after the last submission's fence, so a wait on that fence does not cover
	// it; an empty submission behind the present gives a fence that does, and the chain is released only after it.
	v, serr := d.submit("CloseSwapchain", func(*frame) error { return nil })
	if serr != nil {
		d.mu.Lock()
		v = d.next
		d.mu.Unlock()
	}
	ctx, cancel := context.WithTimeout(context.Background(), lostCloseLimit)
	err := d.waitValue(ctx, "CloseSwapchain", v)
	cancel()
	if err != nil && !errors.Is(err, context.DeadlineExceeded) {
		// A lost device frees nothing it can still be using; the references are dropped anyway.
		_ = err
	}
	d.mu.Lock()
	d.reclaim()
	d.mu.Unlock()
	s.dropBuffers()
	s.sc.release()
	return nil
}
