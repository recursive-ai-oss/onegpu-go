//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"fmt"
	"runtime"
	"sync"
	"unsafe"

	"recursiveai.org/go/internal/ffi"
	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/debugring"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

const vkValidationLayer = "VK_LAYER_KHRONOS_validation"

// vkInstance is a process-wide VkInstance. One plain instance and one with the validation layer are created on first
// use and kept for the life of the process: some drivers refuse new instances after a few dozen create and destroy
// pairs.
type vkInstance struct {
	loader     *vkLoader
	handle     vk.Instance
	fns        vk.InstanceFns
	apiVersion uint32
	validation bool
	messenger  vk.DebugUtilsMessengerEXT
	physical   []vk.PhysicalDevice
	adapters   []vkAdapter
	// surfExts are the surface extensions enabled on the instance (empty when the loader has none).
	surfExts []string
}

// vkAdapter is a physical device that can run compute work.
type vkAdapter struct {
	pd    vk.PhysicalDevice
	props vk.PhysicalDeviceProperties
	info  driver.AdapterInfo
	qfam  uint32 // queue family used for all work
}

var (
	vkInstMu    sync.Mutex
	vkInstPlain *vkInstance
	vkInstValid *vkInstance
)

// vkGetInstance returns the shared instance, creating it on first use. A missing validation layer is reported as
// driver.ErrValidationUnavailable.
func vkGetInstance(validation bool) (*vkInstance, error) {
	vkInstMu.Lock()
	defer vkInstMu.Unlock()
	slot := &vkInstPlain
	if validation {
		slot = &vkInstValid
	}
	if *slot != nil {
		return *slot, nil
	}
	l, err := vkLoad()
	if err != nil {
		return nil, err
	}
	in, err := l.createInstance(validation)
	if err != nil {
		return nil, err
	}
	*slot = in
	return in, nil
}

func (l *vkLoader) enumerateExtensions(layer string) map[string]bool {
	var layerName *byte
	if layer != "" {
		layerName = ffi.CString(layer)
	}
	var n uint32
	if r := l.global.EnumerateInstanceExtensionProperties(layerName, &n, nil); r != vk.Success || n == 0 {
		return nil
	}
	props := make([]vk.ExtensionProperties, n)
	if r := l.global.EnumerateInstanceExtensionProperties(layerName, &n, &props[0]); r != vk.Success && r != vk.Incomplete {
		return nil
	}
	set := make(map[string]bool, n)
	for _, p := range props[:n] {
		set[vkFixedString(p.ExtensionName[:])] = true
	}
	runtime.KeepAlive(layerName)
	return set
}

func (l *vkLoader) hasLayer(name string) bool {
	var n uint32
	if r := l.global.EnumerateInstanceLayerProperties(&n, nil); r != vk.Success || n == 0 {
		return false
	}
	props := make([]vk.LayerProperties, n)
	if r := l.global.EnumerateInstanceLayerProperties(&n, &props[0]); r != vk.Success && r != vk.Incomplete {
		return false
	}
	for _, p := range props[:n] {
		if vkFixedString(p.LayerName[:]) == name {
			return true
		}
	}
	return false
}

func (l *vkLoader) createInstance(validation bool) (*vkInstance, error) {
	version := vkMakeVersion(1, 0, 0)
	if l.global.Has("EnumerateInstanceVersion") {
		var v uint32
		if r := l.global.EnumerateInstanceVersion(&v); r == vk.Success {
			version = v
		}
	}
	if version < vkMakeVersion(1, 1, 0) {
		return nil, fmt.Errorf("the Vulkan loader is version %s; 1.1 or newer is required", vkVersionString(version))
	}
	api := version &^ 0xfff
	if api > vkMakeVersion(1, 3, 0) {
		api = vkMakeVersion(1, 3, 0)
	}
	var layers, exts []string
	have := l.enumerateExtensions("")
	var pnext unsafe.Pointer
	var vfeat vk.ValidationFeaturesEXT
	var enables [1]vk.ValidationFeatureEnableEXT
	if validation {
		if !l.hasLayer(vkValidationLayer) {
			return nil, driver.ErrValidationUnavailable
		}
		layers = append(layers, vkValidationLayer)
		if !have["VK_EXT_debug_utils"] {
			return nil, driver.ErrValidationUnavailable
		}
		exts = append(exts, "VK_EXT_debug_utils")
		if lex := l.enumerateExtensions(vkValidationLayer); lex["VK_EXT_validation_features"] {
			exts = append(exts, "VK_EXT_validation_features")
			enables[0] = vk.ValidationFeatureEnableSynchronizationValidationEXT
			vfeat = vk.NewValidationFeaturesEXT()
			vfeat.EnabledValidationFeatureCount = 1
			vfeat.PEnabledValidationFeatures = &enables[0]
			pnext = unsafe.Pointer(&vfeat)
		}
	}
	// Surface extensions, where the loader has them: a swapchain needs them at instance creation (Vulkan 1.3 34.2).
	var surfExts []string
	if have["VK_KHR_surface"] {
		for _, e := range []string{"VK_KHR_surface", "VK_KHR_xlib_surface", "VK_KHR_wayland_surface"} {
			if have[e] {
				surfExts = append(surfExts, e)
			}
		}
		if len(surfExts) > 1 {
			exts = append(exts, surfExts...)
		} else {
			surfExts = nil
		}
	}
	var flags vk.InstanceCreateFlags
	if have["VK_KHR_portability_enumeration"] {
		exts = append(exts, "VK_KHR_portability_enumeration")
		flags |= vk.InstanceCreateEnumeratePortabilityBitKHR
	}
	appName := ffi.CString("onegpu")
	app := vk.NewApplicationInfo()
	app.PApplicationName = appName
	app.PEngineName = appName
	app.ApiVersion = api
	ci := vk.NewInstanceCreateInfo()
	ci.PNext = pnext
	ci.Flags = flags
	ci.PApplicationInfo = &app
	layerPtrs, layerBufs := vkCStrings(layers)
	extPtrs, extBufs := vkCStrings(exts)
	ci.EnabledLayerCount = uint32(len(layerPtrs))
	ci.EnabledExtensionCount = uint32(len(extPtrs))
	if len(layerPtrs) > 0 {
		ci.PpEnabledLayerNames = &layerPtrs[0]
	}
	if len(extPtrs) > 0 {
		ci.PpEnabledExtensionNames = &extPtrs[0]
	}
	var inst vk.Instance
	r := l.global.CreateInstance(&ci, nil, &inst)
	runtime.KeepAlive(&app)
	runtime.KeepAlive(&vfeat)
	runtime.KeepAlive(layerBufs)
	runtime.KeepAlive(extBufs)
	runtime.KeepAlive(&enables)
	if r != vk.Success {
		return nil, fmt.Errorf("vkCreateInstance: %s: %w", vkResultName(r), vkCause(r))
	}
	in := &vkInstance{loader: l, handle: inst, apiVersion: api, validation: validation, surfExts: surfExts}
	in.fns.Load(func(name string) uintptr { return l.procAddr(inst, name) })
	if validation {
		d := vkMessengerInfo()
		r := in.fns.CreateDebugUtilsMessengerEXT(inst, &d, nil, &in.messenger)
		if r != vk.Success {
			return nil, fmt.Errorf("vkCreateDebugUtilsMessengerEXT: %s: %w", vkResultName(r), driver.ErrCommandFailed)
		}
	}
	if err := in.enumerate(); err != nil {
		return nil, err
	}
	return in, nil
}

func vkCause(r vk.Result) error {
	switch r {
	case vk.ErrorOutOfHostMemory, vk.ErrorOutOfDeviceMemory:
		return driver.ErrOutOfMemory
	}
	return driver.ErrCommandFailed
}

func vkMessengerInfo() vk.DebugUtilsMessengerCreateInfoEXT {
	d := vk.NewDebugUtilsMessengerCreateInfoEXT()
	d.MessageSeverity = vk.DebugUtilsMessageSeverityWarningBitEXT | vk.DebugUtilsMessageSeverityErrorBitEXT
	d.MessageType = vk.DebugUtilsMessageTypeGeneralBitEXT | vk.DebugUtilsMessageTypeValidationBitEXT | vk.DebugUtilsMessageTypePerformanceBitEXT
	d.PfnUserCallback = debugring.Callback()
	return d
}

func vkAdapterKind(t vk.PhysicalDeviceType) driver.AdapterKind {
	switch t {
	case vk.PhysicalDeviceTypeDiscreteGpu:
		return driver.AdapterDiscrete
	case vk.PhysicalDeviceTypeIntegratedGpu:
		return driver.AdapterIntegrated
	case vk.PhysicalDeviceTypeVirtualGpu:
		return driver.AdapterVirtual
	case vk.PhysicalDeviceTypeCpu:
		return driver.AdapterSoftware
	}
	return driver.AdapterOther
}

// enumerate lists the physical devices that offer Vulkan 1.2 and a compute queue. The order is the loader's; the root
// package sorts the public list.
func (in *vkInstance) enumerate() error {
	var n uint32
	if r := in.fns.EnumeratePhysicalDevices(in.handle, &n, nil); r != vk.Success {
		return fmt.Errorf("vkEnumeratePhysicalDevices: %s: %w", vkResultName(r), vkCause(r))
	}
	if n == 0 {
		return nil
	}
	pds := make([]vk.PhysicalDevice, n)
	if r := in.fns.EnumeratePhysicalDevices(in.handle, &n, &pds[0]); r != vk.Success && r != vk.Incomplete {
		return fmt.Errorf("vkEnumeratePhysicalDevices: %s: %w", vkResultName(r), vkCause(r))
	}
	in.physical = pds[:n]
	for _, pd := range in.physical {
		var props vk.PhysicalDeviceProperties
		in.fns.GetPhysicalDeviceProperties(pd, &props)
		if props.ApiVersion < vkMakeVersion(1, 2, 0) {
			continue
		}
		qf, ok := in.pickQueueFamily(pd)
		if !ok {
			continue
		}
		a := vkAdapter{pd: pd, props: props, qfam: qf}
		a.info = driver.AdapterInfo{
			Name:       vkFixedString(props.DeviceName[:]),
			Kind:       vkAdapterKind(props.DeviceType),
			VendorID:   props.VendorID,
			DeviceID:   props.DeviceID,
			APIVersion: vkVersionString(props.ApiVersion),
			Index:      len(in.adapters),
		}
		if a.info.Name == "" {
			a.info.Name = "Vulkan device"
		}
		in.adapters = append(in.adapters, a)
	}
	return nil
}

// pickQueueFamily prefers a family that does graphics and compute (so later work can render on the same queue), else compute.
func (in *vkInstance) pickQueueFamily(pd vk.PhysicalDevice) (uint32, bool) {
	var n uint32
	in.fns.GetPhysicalDeviceQueueFamilyProperties(pd, &n, nil)
	if n == 0 {
		return 0, false
	}
	fam := make([]vk.QueueFamilyProperties, n)
	in.fns.GetPhysicalDeviceQueueFamilyProperties(pd, &n, &fam[0])
	best, bestScore := uint32(0), 0
	for i, f := range fam[:n] {
		if f.QueueFlags&vk.QueueComputeBit == 0 || f.QueueCount == 0 {
			continue
		}
		score := 1
		if f.QueueFlags&vk.QueueGraphicsBit != 0 {
			score = 2
		}
		if score > bestScore {
			best, bestScore = uint32(i), score
		}
	}
	return best, bestScore > 0
}
