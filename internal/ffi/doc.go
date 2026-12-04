// Package ffi calls C-ABI functions in system shared libraries without cgo.
//
// On Linux (amd64, arm64) the package links the program dynamically against
// the C library, tells the Go runtime that threads are made by the C library
// (so that thread-local storage of C code on every Go thread is valid), loads
// libraries with dlopen and calls through a small assembly trampoline that
// runs on the thread's system stack. On Windows it uses the standard library's
// system-call support. Elsewhere every function reports [ErrUnsupported].
//
// The package never makes C code call Go. Driver callbacks that need a Go
// consumer (the Vulkan debug messenger) go through a C-ABI function written in
// assembly that appends to a fixed ring, which Go drains with [DrainDebug].
//
// All pointers handed to [Call] are plain uintptr values. Memory a callee keeps
// after the call returns must be driver-allocated or pinned with
// [runtime.Pinner] by the caller; memory used only during the call may live on
// the Go stack or heap, which neither moves while the thread is inside C.
package ffi

import "errors"

// ErrUnsupported is returned where the platform has no call mechanism.
var ErrUnsupported = errors.New("ffi: unsupported platform")
