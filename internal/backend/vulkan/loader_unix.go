//go:build linux && !android && (amd64 || arm64)

package vulkan

import "recursiveai.org/go/internal/ffi"

// vkOpenLoader loads the first of names that loads, or returns the error of the last.
func vkOpenLoader(names ...string) (uintptr, error) { return ffi.Open(names...) }
