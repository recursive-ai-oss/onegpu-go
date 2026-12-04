//go:build (linux && (amd64 || arm64)) || windows

package vulkan

import (
	"errors"
	"fmt"
	"os"
	"runtime"
	"sync"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/ffi"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// vkLoader is the system Vulkan loader library, loaded once per process.
type vkLoader struct {
	lib    uintptr
	gipa   uintptr // vkGetInstanceProcAddr
	global vk.GlobalFns
}

var (
	vkLoaderOnce sync.Once
	vkLoaderVal  *vkLoader
	vkLoaderErr  error
)

// vkLoaderNames lists the loader library names to try, after ONEGPU_VULKAN_LIBRARY.
func vkLoaderNames() []string {
	var names []string
	if p := os.Getenv("ONEGPU_VULKAN_LIBRARY"); p != "" {
		names = append(names, p)
	}
	if runtime.GOOS == "windows" {
		return append(names, "vulkan-1.dll")
	}
	return append(names, "libvulkan.so.1", "libvulkan.so")
}

// vkLoad loads the loader library and resolves the global commands.
func vkLoad() (*vkLoader, error) {
	vkLoaderOnce.Do(func() {
		if !ffi.Available {
			vkLoaderErr = errors.New("vulkan is not supported on this platform")
			return
		}
		lib, err := ffi.Open(vkLoaderNames()...)
		if err != nil {
			vkLoaderErr = fmt.Errorf("no Vulkan loader library was found: %w", err)
			return
		}
		gipa, err := ffi.Sym(lib, "vkGetInstanceProcAddr")
		if err != nil {
			vkLoaderErr = fmt.Errorf("the Vulkan loader library has no vkGetInstanceProcAddr: %w", err)
			return
		}
		l := &vkLoader{lib: lib, gipa: gipa}
		l.global.Load(func(name string) uintptr { return l.procAddr(0, name) })
		if !l.global.Has("CreateInstance") {
			vkLoaderErr = errors.New("the Vulkan loader library has no vkCreateInstance")
			return
		}
		vkLoaderVal = l
	})
	return vkLoaderVal, vkLoaderErr
}

func (l *vkLoader) procAddr(instance vk.Instance, name string) uintptr {
	p := ffi.CString(name)
	r := ffi.Call(l.gipa, uintptr(instance), uintptr(unsafe.Pointer(p)))
	runtime.KeepAlive(p)
	return r
}

// vkResultError turns a failing result into the error a driver call returns.
func vkResultError(op string, r vk.Result) error {
	switch r {
	case vk.Success:
		return nil
	case vk.ErrorOutOfHostMemory, vk.ErrorOutOfDeviceMemory:
		return fmt.Errorf("%s: %s: %w", op, vkResultName(r), driver.ErrOutOfMemory)
	case vk.ErrorDeviceLost:
		return &driver.LostError{Info: driver.LostInfo{Reason: driver.LostReported, Operation: op, Message: vkResultName(r)}}
	}
	return fmt.Errorf("%s: %s: %w", op, vkResultName(r), driver.ErrCommandFailed)
}

func vkResultName(r vk.Result) string {
	switch r {
	case vk.Success:
		return "VK_SUCCESS"
	case vk.NotReady:
		return "VK_NOT_READY"
	case vk.Timeout:
		return "VK_TIMEOUT"
	case vk.Incomplete:
		return "VK_INCOMPLETE"
	case vk.ErrorOutOfHostMemory:
		return "VK_ERROR_OUT_OF_HOST_MEMORY"
	case vk.ErrorOutOfDeviceMemory:
		return "VK_ERROR_OUT_OF_DEVICE_MEMORY"
	case vk.ErrorInitializationFailed:
		return "VK_ERROR_INITIALIZATION_FAILED"
	case vk.ErrorDeviceLost:
		return "VK_ERROR_DEVICE_LOST"
	case vk.ErrorMemoryMapFailed:
		return "VK_ERROR_MEMORY_MAP_FAILED"
	case vk.ErrorLayerNotPresent:
		return "VK_ERROR_LAYER_NOT_PRESENT"
	case vk.ErrorExtensionNotPresent:
		return "VK_ERROR_EXTENSION_NOT_PRESENT"
	case vk.ErrorFeatureNotPresent:
		return "VK_ERROR_FEATURE_NOT_PRESENT"
	case vk.ErrorIncompatibleDriver:
		return "VK_ERROR_INCOMPATIBLE_DRIVER"
	case vk.ErrorTooManyObjects:
		return "VK_ERROR_TOO_MANY_OBJECTS"
	}
	return fmt.Sprintf("VkResult(%d)", int32(r))
}

func vkVersionString(v uint32) string {
	return fmt.Sprintf("%d.%d.%d", v>>22, (v>>12)&0x3ff, v&0xfff)
}

func vkMakeVersion(major, minor, patch uint32) uint32 { return major<<22 | minor<<12 | patch }

// vkCStrings returns NUL-terminated copies of names and a slice of pointers to them; keep both alive over the call.
func vkCStrings(names []string) ([]*byte, [][]byte) {
	ptrs := make([]*byte, len(names))
	bufs := make([][]byte, len(names))
	for i, n := range names {
		b := make([]byte, len(n)+1)
		copy(b, n)
		bufs[i] = b
		ptrs[i] = &b[0]
	}
	return ptrs, bufs
}

func vkFixedString(b []byte) string {
	for i, c := range b {
		if c == 0 {
			return string(b[:i])
		}
	}
	return string(b)
}
