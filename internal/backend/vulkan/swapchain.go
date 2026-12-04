//go:build (linux && (amd64 || arm64)) || windows

package vulkan

import (
	"context"
	"fmt"
	"runtime"
	"time"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
)

// vkSwapchain implements driver.Swapchain: the images of one window, rebuilt when the window changes size.
type vkSwapchain struct {
	d       *vkDevice
	desc    driver.SwapchainDesc
	surface vk.SurfaceKHR
	handle  vk.SwapchainKHR
	format  vk.Format
	dfmt    driver.Format
	usage   vk.ImageUsageFlags
	mode    vk.PresentModeKHR

	width, height uint32 // size of the current images
	wantW, wantH  uint32 // size asked for when the window system reports none
	dirty         bool   // rebuild at the next acquire

	images   []*vkTexture
	acquire  []vk.Semaphore // binary semaphores acquire signals, used round-robin
	acqUsed  []uint64       // timeline value of the submission that waited on each
	acqNext  int
	present  []vk.Semaphore // per image: signalled when its last commands are done, waited by the present
	acquired int            // index of the acquired image, -1 when none
	key      uint64
	closed   bool
}

// CreateSwapchain implements driver.SurfaceDevice.
func (d *vkDevice) CreateSwapchain(desc driver.SwapchainDesc) (driver.Swapchain, error) {
	if err := d.lostError("CreateSwapchain"); err != nil {
		return nil, err
	}
	if !d.swapchain {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected VK_KHR_swapchain; actual the loader or device lacks it"}
	}
	s := &vkSwapchain{d: d, desc: desc, wantW: desc.Width, wantH: desc.Height, acquired: -1, dirty: true}
	if err := s.createSurface(); err != nil {
		return nil, err
	}
	fail := func(err error) (driver.Swapchain, error) {
		d.in.fns.DestroySurfaceKHR(d.in.handle, s.surface, nil)
		d.unregisterHandle(uint64(s.surface))
		return nil, err
	}
	// Vulkan 1.3 34.4: the queue family must be able to present to the surface.
	var ok vk.Bool32
	if r := d.in.fns.GetPhysicalDeviceSurfaceSupportKHR(d.ad.pd, d.ad.qfam, s.surface, &ok); r != vk.Success {
		return fail(d.surfaceErr("vkGetPhysicalDeviceSurfaceSupportKHR", r))
	}
	if ok == 0 {
		return fail(&driver.UnsupportedError{Capability: driver.CapabilityPresent, Detail: "expected presentation to this window; actual the adapter's queue cannot present to it"})
	}
	if err := s.chooseFormat(); err != nil {
		return fail(err)
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := s.rebuild(); err != nil {
		s.destroyAll()
		return nil, err
	}
	s.key = d.track(s.destroyAll)
	return s, nil
}

func (s *vkSwapchain) createSurface() error {
	d, src := s.d, s.desc.Source
	in := d.in
	has := func(e string) bool {
		for _, x := range in.surfExts {
			if x == e {
				return true
			}
		}
		return false
	}
	var r vk.Result
	switch src.Kind {
	case driver.SurfaceX11:
		if !has("VK_KHR_xlib_surface") {
			return &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected X11; actual the Vulkan loader has no VK_KHR_xlib_surface"}
		}
		ci := vk.NewXlibSurfaceCreateInfoKHR()
		ci.Dpy, ci.Window = ffi.Ptr(src.Display), uintptr(src.Window)
		r = in.fns.CreateXlibSurfaceKHR(in.handle, &ci, nil, &s.surface)
		runtime.KeepAlive(&ci)
	case driver.SurfaceWayland:
		if !has("VK_KHR_wayland_surface") {
			return &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected Wayland; actual the Vulkan loader has no VK_KHR_wayland_surface"}
		}
		ci := vk.NewWaylandSurfaceCreateInfoKHR()
		ci.Display, ci.Surface = ffi.Ptr(src.Display), ffi.Ptr(uintptr(src.Window))
		r = in.fns.CreateWaylandSurfaceKHR(in.handle, &ci, nil, &s.surface)
		runtime.KeepAlive(&ci)
	default:
		return &driver.UnsupportedError{Capability: driver.CapabilitySurface, Detail: "expected " + src.Kind.String() + "; actual this backend presents to X11 and Wayland windows on Linux"}
	}
	if r != vk.Success {
		return d.surfaceErr("vkCreate"+src.Kind.String()+"SurfaceKHR", r)
	}
	d.registerHandle(uint64(s.surface))
	return nil
}

// surfaceErr maps a result of a surface or swapchain call.
func (d *vkDevice) surfaceErr(op string, r vk.Result) error {
	switch r {
	case vk.ErrorSurfaceLostKHR:
		return fmt.Errorf("%s: %w", op, driver.ErrSurfaceLost)
	case vk.ErrorNativeWindowInUseKHR:
		return &driver.UnsupportedError{Capability: driver.CapabilityPresent, Detail: "expected a window no other API draws to; actual the window is in use"}
	}
	return d.fail(op, r)
}

func (s *vkSwapchain) chooseFormat() error {
	d := s.d
	var n uint32
	if r := d.in.fns.GetPhysicalDeviceSurfaceFormatsKHR(d.ad.pd, s.surface, &n, nil); r != vk.Success {
		return d.surfaceErr("vkGetPhysicalDeviceSurfaceFormatsKHR", r)
	}
	fs := make([]vk.SurfaceFormatKHR, n)
	if n > 0 {
		if r := d.in.fns.GetPhysicalDeviceSurfaceFormatsKHR(d.ad.pd, s.surface, &n, &fs[0]); r != vk.Success && r != vk.Incomplete {
			return d.surfaceErr("vkGetPhysicalDeviceSurfaceFormatsKHR", r)
		}
		fs = fs[:n]
	}
	want := []driver.Format{driver.FormatBgra8Unorm, driver.FormatRgba8Unorm}
	if s.desc.SRGB {
		want = []driver.Format{driver.FormatBgra8UnormSrgb, driver.FormatRgba8UnormSrgb}
	}
	for _, w := range want {
		for _, f := range fs {
			if f.Format == vkFormats[w] && f.ColorSpace == vk.ColorSpaceSrgbNonlinearKHR {
				s.format, s.dfmt = f.Format, w
				return s.chooseMode()
			}
		}
	}
	return &driver.UnsupportedError{Capability: driver.CapabilitySwapchainFormat, Detail: "expected " + want[0].String() + " or " + want[1].String() + "; actual the surface lists neither"}
}

func (s *vkSwapchain) chooseMode() error {
	d := s.d
	var n uint32
	if r := d.in.fns.GetPhysicalDeviceSurfacePresentModesKHR(d.ad.pd, s.surface, &n, nil); r != vk.Success {
		return d.surfaceErr("vkGetPhysicalDeviceSurfacePresentModesKHR", r)
	}
	ms := make([]vk.PresentModeKHR, n)
	if n > 0 {
		if r := d.in.fns.GetPhysicalDeviceSurfacePresentModesKHR(d.ad.pd, s.surface, &n, &ms[0]); r != vk.Success && r != vk.Incomplete {
			return d.surfaceErr("vkGetPhysicalDeviceSurfacePresentModesKHR", r)
		}
	}
	have := func(m vk.PresentModeKHR) bool {
		for _, x := range ms[:n] {
			if x == m {
				return true
			}
		}
		return false
	}
	// Vulkan 1.3 34.5: FIFO is always supported; the others are taken when listed.
	s.mode = vk.PresentModeFifoKHR
	switch s.desc.PresentMode {
	case driver.PresentLowLatency:
		if have(vk.PresentModeMailboxKHR) {
			s.mode = vk.PresentModeMailboxKHR
		}
	case driver.PresentImmediate:
		if have(vk.PresentModeImmediateKHR) {
			s.mode = vk.PresentModeImmediateKHR
		}
	}
	return nil
}

func (s *vkSwapchain) imageUsage(caps *vk.SurfaceCapabilitiesKHR) error {
	u := vk.ImageUsageColorAttachmentBit
	e := s.desc.Extra
	if e&driver.TextureCopySrc != 0 {
		u |= vk.ImageUsageTransferSrcBit
	}
	if e&driver.TextureCopyDst != 0 {
		u |= vk.ImageUsageTransferDstBit
	}
	if e&driver.TextureSampled != 0 {
		u |= vk.ImageUsageSampledBit
	}
	if e&driver.TextureStorage != 0 {
		u |= vk.ImageUsageStorageBit
	}
	if u&^caps.SupportedUsageFlags != 0 {
		return &driver.UnsupportedError{Capability: driver.CapabilitySwapchainUsage, Detail: "expected " + vkUsageNames(driver.TextureRenderTarget|e) + "; actual the surface's images do not support it"}
	}
	s.usage = u
	return nil
}

// rebuild (re)creates the swapchain for the window's current size; d.mu is held. With a window that has no drawable
// area (minimized) the swapchain is left without images and acquire skips the frame.
func (s *vkSwapchain) rebuild() error {
	d := s.d
	var caps vk.SurfaceCapabilitiesKHR
	if r := d.in.fns.GetPhysicalDeviceSurfaceCapabilitiesKHR(d.ad.pd, s.surface, &caps); r != vk.Success {
		return d.surfaceErr("vkGetPhysicalDeviceSurfaceCapabilitiesKHR", r)
	}
	if err := s.imageUsage(&caps); err != nil {
		return err
	}
	w, h := caps.CurrentExtent.Width, caps.CurrentExtent.Height
	if w == 0xFFFFFFFF {
		// The window system leaves the size to the swapchain (Vulkan 1.3 VkSurfaceCapabilitiesKHR.currentExtent).
		w = min(max(s.wantW, caps.MinImageExtent.Width), caps.MaxImageExtent.Width)
		h = min(max(s.wantH, caps.MinImageExtent.Height), caps.MaxImageExtent.Height)
	}
	if w == 0 || h == 0 {
		s.dropImages()
		s.width, s.height = 0, 0
		s.dirty = true
		return nil
	}
	count := caps.MinImageCount + 1
	if caps.MaxImageCount != 0 {
		count = min(count, caps.MaxImageCount)
	}
	alpha := vk.CompositeAlphaOpaqueBitKHR
	if caps.SupportedCompositeAlpha&vk.CompositeAlphaFlagsKHR(alpha) == 0 {
		for b := vk.CompositeAlphaFlagsKHR(1); b != 0 && b < 1<<4; b <<= 1 {
			if caps.SupportedCompositeAlpha&b != 0 {
				alpha = vk.CompositeAlphaFlagBitsKHR(b)
				break
			}
		}
	}
	// Everything the old swapchain's images were used for must be done before it is replaced.
	if err := d.flushPending(); err != nil {
		return err
	}
	old := s.handle
	if old != 0 {
		d.fns.QueueWaitIdle(d.queue)
	}
	ci := vk.NewSwapchainCreateInfoKHR()
	ci.Surface = s.surface
	ci.MinImageCount = count
	ci.ImageFormat = s.format
	ci.ImageColorSpace = vk.ColorSpaceSrgbNonlinearKHR
	ci.ImageExtent = vk.Extent2D{Width: w, Height: h}
	ci.ImageArrayLayers = 1
	ci.ImageUsage = s.usage
	ci.ImageSharingMode = vk.SharingModeExclusive
	ci.PreTransform = caps.CurrentTransform
	ci.CompositeAlpha = alpha
	ci.PresentMode = s.mode
	ci.Clipped = 1
	ci.OldSwapchain = old
	var nsc vk.SwapchainKHR
	r := d.fns.CreateSwapchainKHR(d.handle, &ci, nil, &nsc)
	if r != vk.Success {
		return d.surfaceErr("vkCreateSwapchainKHR", r)
	}
	d.registerHandle(uint64(nsc))
	s.dropImages()
	if old != 0 {
		d.fns.DestroySwapchainKHR(d.handle, old, nil)
		d.unregisterHandle(uint64(old))
	}
	s.handle = nsc
	s.width, s.height = w, h
	var n uint32
	if r := d.fns.GetSwapchainImagesKHR(d.handle, nsc, &n, nil); r != vk.Success || n == 0 {
		return d.fail("vkGetSwapchainImagesKHR", r)
	}
	imgs := make([]vk.Image, n)
	if r := d.fns.GetSwapchainImagesKHR(d.handle, nsc, &n, &imgs[0]); r != vk.Success && r != vk.Incomplete {
		return d.fail("vkGetSwapchainImagesKHR", r)
	}
	var fp vk.FormatProperties
	d.in.fns.GetPhysicalDeviceFormatProperties(d.ad.pd, s.format, &fp)
	usage := driver.TextureRenderTarget | s.desc.Extra
	for _, im := range imgs[:n] {
		d.registerHandle(uint64(im))
		t := &vkTexture{d: d, img: im, format: s.format, features: fp.OptimalTilingFeatures, external: true,
			aspects: vk.ImageAspectColorBit, sampled: vk.ImageAspectColorBit,
			desc: driver.TextureDesc{Width: w, Height: h, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: s.dfmt, Usage: usage}}
		s.images = append(s.images, t)
	}
	sci := vk.NewSemaphoreCreateInfo()
	for range int(n) + 1 {
		var sem vk.Semaphore
		if r := d.fns.CreateSemaphore(d.handle, &sci, nil, &sem); r != vk.Success {
			return d.fail("vkCreateSemaphore", r)
		}
		d.registerHandle(uint64(sem))
		s.acquire = append(s.acquire, sem)
		s.acqUsed = append(s.acqUsed, 0)
	}
	for range int(n) {
		var sem vk.Semaphore
		if r := d.fns.CreateSemaphore(d.handle, &sci, nil, &sem); r != vk.Success {
			return d.fail("vkCreateSemaphore", r)
		}
		d.registerHandle(uint64(sem))
		s.present = append(s.present, sem)
	}
	s.dirty = false
	s.acquired = -1
	return nil
}

// checkWindow asks the surface for its current state at every acquire: a window that was destroyed answers
// VK_ERROR_SURFACE_LOST_KHR here even where the driver keeps accepting acquire and present calls (NVIDIA on X11 does), and
// a window whose size changed marks the swapchain for a rebuild even where the driver reports no out-of-date result. d.mu is held.
func (s *vkSwapchain) checkWindow() error {
	d := s.d
	var caps vk.SurfaceCapabilitiesKHR
	if r := d.in.fns.GetPhysicalDeviceSurfaceCapabilitiesKHR(d.ad.pd, s.surface, &caps); r != vk.Success {
		if r == vk.ErrorInitializationFailed {
			// The surface worked when the swapchain was made; NVIDIA's driver answers this way once the window it
			// was talking to is gone (its request for the window's geometry fails), so the window is lost.
			return fmt.Errorf("vkGetPhysicalDeviceSurfaceCapabilitiesKHR: %s: %w", vkResultName(r), driver.ErrSurfaceLost)
		}
		return d.surfaceErr("vkGetPhysicalDeviceSurfaceCapabilitiesKHR", r)
	}
	if w := caps.CurrentExtent; w.Width != 0xFFFFFFFF && (w.Width != s.width || w.Height != s.height) {
		s.dirty = true
	}
	return nil
}

// dropImages forgets the images and destroys the semaphores of the current swapchain; the queue is idle or the
// swapchain is being replaced after a wait. d.mu is held.
func (s *vkSwapchain) dropImages() {
	d := s.d
	for _, t := range s.images {
		d.unregisterHandle(uint64(t.img))
		t.closed = true
	}
	s.images = nil
	for _, sem := range append(s.acquire, s.present...) {
		d.fns.DestroySemaphore(d.handle, sem, nil)
		d.unregisterHandle(uint64(sem))
	}
	s.acquire, s.acqUsed, s.present, s.acqNext = nil, nil, nil, 0
}

// destroyAll destroys everything; d.mu is held and the device is idle.
func (s *vkSwapchain) destroyAll() {
	d := s.d
	d.fns.QueueWaitIdle(d.queue)
	s.dropImages()
	if s.handle != 0 {
		d.fns.DestroySwapchainKHR(d.handle, s.handle, nil)
		d.unregisterHandle(uint64(s.handle))
		s.handle = 0
	}
	if s.surface != 0 {
		d.in.fns.DestroySurfaceKHR(d.in.handle, s.surface, nil)
		d.unregisterHandle(uint64(s.surface))
		s.surface = 0
	}
}

func (s *vkSwapchain) Format() driver.Format { return s.dfmt }

func (s *vkSwapchain) Size() (uint32, uint32) {
	s.d.mu.Lock()
	defer s.d.mu.Unlock()
	if s.width == 0 {
		return s.wantW, s.wantH
	}
	return s.width, s.height
}

func (s *vkSwapchain) ImageCount() int {
	s.d.mu.Lock()
	defer s.d.mu.Unlock()
	return len(s.images)
}

func (s *vkSwapchain) Resize(w, h uint32) {
	s.d.mu.Lock()
	defer s.d.mu.Unlock()
	s.wantW, s.wantH, s.dirty = w, h, true
}

// Acquire implements driver.Swapchain.
func (s *vkSwapchain) Acquire(timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	return s.AcquireContext(context.Background(), timeout)
}

// AcquireContext implements driver.ContextSwapchain: the waits for the semaphore's earlier use and for a free image run
// in slices of at most vkWaitSlice, and ctx ends them. An image that was not acquired leaves its semaphore unsignalled
// and the swapchain as it was.
func (s *vkSwapchain) AcquireContext(ctx context.Context, timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	d := s.d
	deadline := time.Now().Add(timeout)
	for attempt := 0; attempt < 4; attempt++ {
		d.mu.Lock()
		if err := d.lostError("Swapchain.Acquire"); err != nil {
			d.mu.Unlock()
			return nil, 0, err
		}
		if !s.dirty {
			if err := s.checkWindow(); err != nil {
				d.mu.Unlock()
				return nil, 0, err
			}
		}
		if s.dirty {
			if err := s.rebuild(); err != nil {
				d.mu.Unlock()
				return nil, 0, err
			}
		}
		if len(s.images) == 0 {
			d.mu.Unlock()
			return nil, driver.AcquireSkipped, nil
		}
		sem := s.acquire[s.acqNext]
		used := s.acqUsed[s.acqNext]
		slot := s.acqNext
		s.acqNext = (s.acqNext + 1) % len(s.acquire)
		sc := s.handle
		d.mu.Unlock()

		// The semaphore may be signalled again only once the submission that waited on it has run.
		if used > 0 {
			if err := d.waitValue(ctx, used, "Swapchain.Acquire", d.opts.LostTimeout); err != nil {
				return nil, 0, err
			}
		}
		var idx uint32
		var r vk.Result
		for {
			left := max(time.Until(deadline), 0)
			slice := min(left, vkWaitSlice)
			r = d.fns.AcquireNextImageKHR(d.handle, sc, uint64(slice.Nanoseconds()), sem, 0, &idx)
			if (r == vk.Timeout || r == vk.NotReady) && left > slice {
				if err := ctx.Err(); err != nil {
					return nil, 0, err
				}
				continue
			}
			break
		}
		switch r {
		case vk.Success, vk.SuboptimalKHR:
		case vk.Timeout, vk.NotReady:
			return nil, driver.AcquireSkipped, nil
		case vk.ErrorOutOfDateKHR:
			d.mu.Lock()
			s.dirty = true
			d.mu.Unlock()
			continue
		default:
			return nil, 0, d.surfaceErr("vkAcquireNextImageKHR", r)
		}
		d.mu.Lock()
		if r == vk.SuboptimalKHR {
			// The image is usable; the swapchain is rebuilt before the next frame.
			s.dirty = true
		}
		t := s.images[idx]
		// Move the image from whatever the presentation engine left to the general layout, behind the acquire.
		if err := d.flushPending(); err != nil {
			d.mu.Unlock()
			return nil, 0, err
		}
		if err := d.ensureRec(); err != nil {
			d.mu.Unlock()
			return nil, 0, err
		}
		s.barrier(t, vk.ImageLayoutUndefined, vk.ImageLayoutGeneral)
		d.waitSem = sem
		v, err := d.flush()
		if err != nil {
			d.mu.Unlock()
			return nil, 0, err
		}
		s.acqUsed[slot] = v
		s.acquired = int(idx)
		d.reap()
		d.mu.Unlock()
		return t, driver.AcquireReady, nil
	}
	return nil, driver.AcquireSkipped, nil
}

// flushPending submits what is recorded so far; d.mu is held.
func (d *vkDevice) flushPending() error {
	if d.rec == 0 {
		return nil
	}
	_, err := d.flush()
	return err
}

func (s *vkSwapchain) barrier(t *vkTexture, from, to vk.ImageLayout) {
	d := s.d
	b := vk.NewImageMemoryBarrier()
	b.OldLayout, b.NewLayout = from, to
	b.SrcQueueFamilyIndex, b.DstQueueFamilyIndex = vk.QueueFamilyIgnored, vk.QueueFamilyIgnored
	b.Image = t.img
	b.SubresourceRange = vk.ImageSubresourceRange{AspectMask: vk.ImageAspectColorBit, LevelCount: 1, LayerCount: 1}
	b.SrcAccessMask = vk.AccessMemoryWriteBit
	b.DstAccessMask = vk.AccessMemoryReadBit | vk.AccessMemoryWriteBit
	d.fns.CmdPipelineBarrier(d.rec, vk.PipelineStageAllCommandsBit, vk.PipelineStageAllCommandsBit, 0, 0, nil, 0, nil, 1, &b)
	runtime.KeepAlive(&b)
}

// Present implements driver.Swapchain.
func (s *vkSwapchain) Present() error {
	d := s.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("Swapchain.Present"); err != nil {
		return err
	}
	if s.acquired < 0 {
		return &driver.InvalidError{Arg: "swapchain", Msg: "no image is acquired"}
	}
	idx := uint32(s.acquired)
	s.acquired = -1
	t := s.images[idx]
	if err := d.ensureRec(); err != nil {
		return err
	}
	// Vulkan 1.3 34.? : an image is presented in VK_IMAGE_LAYOUT_PRESENT_SRC_KHR, after the rendering finished (the
	// semaphore).
	s.barrier(t, vk.ImageLayoutGeneral, vk.ImageLayoutPresentSrcKHR)
	sem := s.present[idx]
	d.sigSem = sem
	if _, err := d.flush(); err != nil {
		return err
	}
	d.reap()
	pi := vk.NewPresentInfoKHR()
	pi.WaitSemaphoreCount = 1
	pi.PWaitSemaphores = &sem
	pi.SwapchainCount = 1
	pi.PSwapchains = &s.handle
	pi.PImageIndices = &idx
	r := d.fns.QueuePresentKHR(d.queue, &pi)
	runtime.KeepAlive(&sem)
	runtime.KeepAlive(&idx)
	runtime.KeepAlive(&pi)
	switch r {
	case vk.Success:
		return nil
	case vk.SuboptimalKHR, vk.ErrorOutOfDateKHR:
		// The window changed under the frame; the next acquire rebuilds.
		s.dirty = true
		return nil
	}
	return d.surfaceErr("vkQueuePresentKHR", r)
}

// Close implements driver.Swapchain.
func (s *vkSwapchain) Close() error {
	d := s.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if s.closed {
		return nil
	}
	s.closed = true
	if d.closed {
		return nil
	}
	_ = d.flushPending()
	if fn := d.objs[s.key]; fn != nil {
		delete(d.objs, s.key)
		fn()
	}
	return nil
}
