//go:build !((linux && (amd64 || arm64)) || windows || (darwin && arm64))

package ffi

// Available reports whether this platform can call C functions.
const Available = false

// Open always fails on this platform.
func Open(names ...string) (uintptr, error) { return 0, ErrUnsupported }

// Sym always fails on this platform.
func Sym(lib uintptr, name string) (uintptr, error) { return 0, ErrUnsupported }

// DrainDebug does nothing on this platform.
func DrainDebug(f func(severity uint32, object uint64, msg string)) {}

// DebugCallback returns 0 on this platform.
func DebugCallback() uintptr { return 0 }
