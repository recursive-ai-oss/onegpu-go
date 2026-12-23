package vulkan

import (
	"path/filepath"
	"syscall"
	"unsafe"

	"recursiveai.org/go/internal/ffi"
)

// kernel32 is one of the system's known DLLs, which never load from elsewhere.
var vkLoadLibraryExW = syscall.NewLazyDLL("kernel32.dll").NewProc("LoadLibraryExW")

// vkOpenLoader loads the first of names that loads, or returns the error of the last. A full path, which only
// ONEGPU_VULKAN_LIBRARY gives, is loaded here; a bare name and a relative path, which is refused, go to ffi.Open.
func vkOpenLoader(names ...string) (lib uintptr, err error) {
	for _, name := range names {
		if filepath.IsAbs(name) {
			lib, err = vkOpenPath(name)
		} else {
			lib, err = ffi.Open(name)
		}
		if err == nil {
			return lib, nil
		}
	}
	return 0, err
}

// vkOpenPath loads the DLL at a full path. The DLLs it needs are looked for in its own folder and in System32 only,
// not in the program's folder, where ffi.Open would also look. As everywhere in Windows, a DLL the process has already
// loaded, and one of the known DLLs, is used as it is.
func vkOpenPath(path string) (uintptr, error) {
	// LOAD_LIBRARY_SEARCH_* flags of LoadLibraryExW.
	const (
		searchDLLLoadDir = 0x00000100
		searchSystem32   = 0x00000800
	)
	// LoadLibraryExW asks for backslashes.
	p, err := syscall.UTF16PtrFromString(filepath.FromSlash(path))
	if err != nil {
		return 0, err
	}
	h, _, err := vkLoadLibraryExW.Call(uintptr(unsafe.Pointer(p)), 0, searchDLLLoadDir|searchSystem32)
	if h == 0 {
		return 0, err
	}
	return h, nil
}
