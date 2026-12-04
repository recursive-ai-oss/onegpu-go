// Package ffi calls C-ABI functions in system shared libraries without cgo.
//
// On Linux (amd64, arm64) the package links the program dynamically against
// the C library, tells the Go runtime that threads are made by the C library
// (so that thread-local storage of C code on every Go thread is valid), loads
// libraries with dlopen and calls through a small assembly trampoline that
// runs on the thread's system stack. On Windows it uses the standard library's
// system-call support. On darwin/arm64 it needs no runtime hooks (the runtime already starts its threads with libSystem's
// pthread_create) and enters the C ABI through the runtime's own libc call path. Elsewhere every function reports
// [ErrUnsupported].
//
// The runtime facts the Linux and darwin mechanisms rely on, with the Go source that states
// each one and the releases checked, are in RUNTIME.md.
//
// The package never makes C code call Go. Driver callbacks that need a Go
// consumer (the Vulkan debug messenger) go through a C-ABI function written in
// assembly that appends to a fixed ring, which Go drains with [DrainDebug].
//
// Pointers handed to [Call] are uintptr(unsafe.Pointer(p)) conversions written
// in the call's argument list, which keeps their targets on the heap (the heap
// does not move) for the length of the call. Memory a callee keeps after the
// call returns must be driver-allocated or pinned with [runtime.Pinner] by the
// caller.
package ffi

import "errors"

// ErrUnsupported is returned where the platform has no call mechanism.
var ErrUnsupported = errors.New("ffi: unsupported platform")
