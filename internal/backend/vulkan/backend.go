//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"context"
	"errors"
	"fmt"
	"runtime"
	"sort"
	"sync"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

func init() { driver.Register(backend{}) }

type backend struct{}

// Name implements driver.Backend.
func (backend) Name() string { return "vulkan" }

// Available implements driver.Backend: it loads the system loader and makes the shared instance.
func (backend) Available() error {
	_, err := vkGetInstance(false)
	return err
}

// Adapters implements driver.Backend.
func (backend) Adapters() ([]driver.AdapterInfo, error) {
	in, err := vkGetInstance(false)
	if err != nil {
		return nil, err
	}
	out := make([]driver.AdapterInfo, len(in.adapters))
	for i, a := range in.adapters {
		out[i] = a.info
	}
	return out, nil
}

// Open implements driver.Backend.
func (backend) Open(ctx context.Context, opts driver.OpenOptions) (driver.Device, error) {
	if err := ctx.Err(); err != nil {
		return nil, err
	}
	in, err := vkGetInstance(opts.Validation)
	if err != nil {
		if opts.Validation && !opts.RequireValidation && errors.Is(err, driver.ErrValidationUnavailable) {
			// Without the layer, carry on without it: asking for validation without requiring it is a request, not a need.
			return backend{}.open(false, opts)
		}
		return nil, err
	}
	_ = in
	return backend{}.open(opts.Validation, opts)
}

func (backend) open(validation bool, opts driver.OpenOptions) (driver.Device, error) {
	in, err := vkGetInstance(validation)
	if err != nil {
		return nil, err
	}
	if opts.Adapter < 0 || opts.Adapter >= len(in.adapters) {
		return nil, fmt.Errorf("vulkan: no adapter %d (%d listed): %w", opts.Adapter, len(in.adapters), driver.ErrCommandFailed)
	}
	return in.openDevice(in.adapters[opts.Adapter], opts)
}

func (in *vkInstance) openDevice(a vkAdapter, opts driver.OpenOptions) (*vkDevice, error) {
	d := &vkDevice{in: in, ad: a, props: a.props, opts: opts, buffers: map[*vkBuffer]struct{}{}}
	d.id = vkNextID.Add(1)
	d.alloc = newVkAllocator(d)
	vkOwnMu.Lock()
	vkLive[d] = struct{}{}
	d.msgs = append(d.msgs, vkOrphans...)
	vkOrphans = nil
	vkOwnMu.Unlock()
	ok := false
	defer func() {
		if !ok {
			vkOwnMu.Lock()
			delete(vkLive, d)
			vkOwnMu.Unlock()
		}
	}()

	p := in.probe(a)
	d.mem = p.mem
	d.alloc = newVkAllocator(d)
	if !vkBool(p.f12.TimelineSemaphore) {
		return nil, fmt.Errorf("vulkan: %s lacks timeline semaphores: %w", a.info.Name, driver.ErrCommandFailed)
	}
	d.caps = p.capabilities()
	d.caps.CodeTargets = 1 << driver.CodeSPIRV
	d.tsBits = p.tsBits
	d.dynRender = vkBool(p.f13.DynamicRendering)

	// Enable what the device reports, except the robustness features that cost speed and hide bugs.
	p.f2.Features.RobustBufferAccess = 0
	p.f13.RobustImageAccess = 0
	var exts []string
	if p.hasCoop {
		exts = append(exts, "VK_KHR_cooperative_matrix")
	}
	if p.hasBF16 {
		exts = append(exts, "VK_KHR_shader_bfloat16")
	}
	if p.exts["VK_KHR_swapchain"] && len(in.surfExts) > 0 {
		exts = append(exts, "VK_KHR_swapchain")
		d.swapchain = true
	}
	if p.exts["VK_KHR_portability_subset"] {
		exts = append(exts, "VK_KHR_portability_subset")
	}
	extPtrs, extBufs := vkCStrings(exts)
	prio := float32(1)
	qci := vk.NewDeviceQueueCreateInfo()
	qci.QueueFamilyIndex = a.qfam
	qci.QueueCount = 1
	qci.PQueuePriorities = &prio
	ci := vk.NewDeviceCreateInfo()
	ci.PNext = unsafe.Pointer(&p.f2)
	ci.QueueCreateInfoCount = 1
	ci.PQueueCreateInfos = &qci
	ci.EnabledExtensionCount = uint32(len(extPtrs))
	if len(extPtrs) > 0 {
		ci.PpEnabledExtensionNames = &extPtrs[0]
	}
	r := in.fns.CreateDevice(a.pd, &ci, nil, &d.handle)
	runtime.KeepAlive(&prio)
	runtime.KeepAlive(&qci)
	runtime.KeepAlive(p)
	runtime.KeepAlive(extBufs)
	if r != vk.Success {
		return nil, fmt.Errorf("vkCreateDevice: %s: %w", vkResultName(r), vkCause(r))
	}
	d.registerHandle(uint64(d.handle))
	d.fns.Load(func(name string) uintptr {
		n := vkCStrings1(name)
		v := in.fns.GetDeviceProcAddr(d.handle, n)
		runtime.KeepAlive(n)
		return v
	})
	d.fns.GetDeviceQueue(d.handle, a.qfam, 0, &d.queue)
	d.registerHandle(uint64(d.queue))

	fail := func(err error) (*vkDevice, error) {
		d.destroyObjects()
		return nil, err
	}
	// The timeline semaphore numbers every submission.
	tci := vk.NewSemaphoreTypeCreateInfo()
	tci.SemaphoreType = vk.SemaphoreTypeTimeline
	sci := vk.NewSemaphoreCreateInfo()
	sci.PNext = unsafe.Pointer(&tci)
	if r := d.fns.CreateSemaphore(d.handle, &sci, nil, &d.timeline); r != vk.Success {
		return fail(vkResultError("vkCreateSemaphore", r))
	}
	runtime.KeepAlive(&tci)
	d.registerHandle(uint64(d.timeline))
	pci := vk.NewCommandPoolCreateInfo()
	pci.Flags = vk.CommandPoolCreateResetCommandBufferBit
	pci.QueueFamilyIndex = a.qfam
	if r := d.fns.CreateCommandPool(d.handle, &pci, nil, &d.pool); r != vk.Success {
		return fail(vkResultError("vkCreateCommandPool", r))
	}
	d.registerHandle(uint64(d.pool))
	ok = true
	return d, nil
}

func vkCStrings1(s string) *byte {
	b := make([]byte, len(s)+1)
	copy(b, s)
	return &b[0]
}

// destroyObjects destroys every Vulkan object the device owns; the GPU must be done with all of them.
func (d *vkDevice) destroyObjects() {
	d.mu.Lock()
	defer d.mu.Unlock()
	for len(d.deferred) > 0 {
		list := d.deferred
		d.deferred = nil
		for _, f := range list {
			f.free()
		}
	}
	// With the validation layer on, buffers the program never closed are left for vkDestroyDevice so that the
	// layer reports each one (Vulkan 1.3 "Destroying a device": every object created from the device must be
	// destroyed first); they stay registered until the report has been routed to this device. Without the layer
	// they are destroyed here, so a forgotten buffer does not leak driver memory.
	var leaked []*vkBuffer
	for b := range d.buffers {
		if d.in.validation {
			leaked = append(leaked, b)
			continue
		}
		d.destroyBuffer(b)
	}
	d.buffers = nil
	// Compute objects the program never closed are destroyed with the device, newest first since later objects
	// depend on earlier ones; only buffers are reported as leaks.
	{
		keys := make([]uint64, 0, len(d.objs))
		for k := range d.objs {
			keys = append(keys, k)
		}
		sort.Slice(keys, func(i, j int) bool { return keys[i] > keys[j] })
		for _, k := range keys {
			if fn := d.objs[k]; fn != nil {
				delete(d.objs, k)
				fn()
			}
		}
	}
	d.objs = nil
	for _, c := range d.chunks {
		d.fns.DestroyBuffer(d.handle, c.buf, nil)
		d.unregisterHandle(uint64(c.buf))
		d.alloc.release(c.al)
	}
	d.chunks = nil
	if d.pool != 0 {
		d.fns.DestroyCommandPool(d.handle, d.pool, nil)
		d.unregisterHandle(uint64(d.pool))
	}
	if d.timeline != 0 {
		d.fns.DestroySemaphore(d.handle, d.timeline, nil)
		d.unregisterHandle(uint64(d.timeline))
	}
	d.alloc.freeAll()
	if d.handle != 0 {
		d.fns.DestroyDevice(d.handle, nil)
	}
	// What destroying the device said names the device, so its handles stay registered until it is routed.
	vkDrainMessages()
	if d.handle != 0 {
		d.unregisterHandle(uint64(d.handle))
		d.unregisterHandle(uint64(d.queue))
	}
	for _, b := range leaked {
		d.unregisterHandle(uint64(b.buf))
	}
	vkOwnMu.Lock()
	delete(vkLive, d)
	vkOwnMu.Unlock()
}

var vkBackgroundWG sync.WaitGroup

// Close implements driver.Device.
func (d *vkDevice) Close(lost bool) error {
	d.mu.Lock()
	if d.closed {
		d.mu.Unlock()
		return nil
	}
	d.closed = true
	if d.rec != 0 {
		// Recorded but never submitted: drop it.
		d.fns.EndCommandBuffer(d.rec)
		d.rec = 0
	}
	last := d.last
	d.mu.Unlock()

	if li := d.lostInfo.Load(); li != nil {
		lost = true
	}
	if lost {
		// Reads still waiting must end now rather than at the no-progress limit.
		d.setLost(driver.LostInfo{Reason: driver.LostUnknown, Op: "Close", Msg: "the device was declared lost"})
	}
	wait := d.opts.LostTimeout
	var werr error
	if lost {
		// Nothing new is declared: either the work is over, or the driver says it is gone, or we wait a bounded time.
		if v, r := d.readCounter(); r != vk.Success || v >= last {
			werr = nil
		} else {
			limit := wait
			if limit == driver.InfiniteTimeout {
				limit = vkLostCloseLimit
			}
			werr = d.waitPlain(last, limit)
		}
	} else {
		werr = d.waitValue(context.Background(), last, "Close", wait)
	}
	d.readerWG.Wait()
	if werr != nil {
		// The submission may still be running: leak rather than free in use. A background goroutine waits for it
		// and destroys everything when (if) it ends.
		vkBackgroundWG.Add(1)
		go func() {
			defer vkBackgroundWG.Done()
			for {
				v, r := d.readCounter()
				if r != vk.Success || v >= last {
					break
				}
				sem, val := d.timeline, last
				wi := vk.NewSemaphoreWaitInfo()
				wi.SemaphoreCount = 1
				wi.PSemaphores = &sem
				wi.PValues = &val
				rr := d.fns.WaitSemaphores(d.handle, &wi, uint64(time.Second))
				runtime.KeepAlive(&sem)
				runtime.KeepAlive(&val)
				if rr != vk.Success && rr != vk.Timeout {
					break
				}
				if rr == vk.Success {
					break
				}
			}
			d.destroyObjects()
		}()
		return nil
	}
	d.destroyObjects()
	return nil
}

// waitPlain waits for the timeline value for at most limit without declaring anything lost; a nil result means the
// work finished (or the driver reported the device gone, which also means nothing runs).
func (d *vkDevice) waitPlain(value uint64, limit time.Duration) error {
	deadline := time.Now().Add(limit)
	for time.Now().Before(deadline) {
		sem, val := d.timeline, value
		wi := vk.NewSemaphoreWaitInfo()
		wi.SemaphoreCount = 1
		wi.PSemaphores = &sem
		wi.PValues = &val
		r := d.fns.WaitSemaphores(d.handle, &wi, uint64(vkWaitSlice))
		runtime.KeepAlive(&sem)
		runtime.KeepAlive(&val)
		if r == vk.Success || r == vk.ErrorDeviceLost {
			return nil
		}
		if r != vk.Timeout {
			return nil
		}
	}
	return errors.New("still running")
}
