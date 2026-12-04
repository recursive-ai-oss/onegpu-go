//go:build (linux && (amd64 || arm64)) || windows || (darwin && arm64)

package ffi

import (
	"runtime"
	"unsafe"
)

// MaxArgs is the largest number of integer-class arguments Call accepts.
const MaxArgs = 22

// Ptr converts an address held as uintptr (a driver pointer, never Go memory
// that may move) to an unsafe.Pointer.
func Ptr(p uintptr) unsafe.Pointer { return *(*unsafe.Pointer)(unsafe.Pointer(&p)) }

// CString returns NUL-terminated Go memory holding s. The result is only valid
// as an argument for the duration of the call it is passed to.
func CString(s string) *byte {
	b := make([]byte, len(s)+1)
	copy(b, s)
	return &b[0]
}

// GoString copies the NUL-terminated string at p (0 gives ""). It reads at most
// max bytes so a missing terminator in foreign memory cannot run away.
func GoString(p uintptr, max int) string {
	if p == 0 {
		return ""
	}
	n := 0
	for n < max && *(*byte)(unsafe.Add(Ptr(p), n)) != 0 {
		n++
	}
	return string(unsafe.Slice((*byte)(Ptr(p)), n))
}

// Bytes views n bytes of foreign memory at p. The view is valid until the
// memory is unmapped or freed by its owner.
func Bytes(p uintptr, n int) []byte {
	if p == 0 || n == 0 {
		return nil
	}
	return unsafe.Slice((*byte)(Ptr(p)), n)
}

// Call calls the C function at fn with integer or pointer arguments (up to
// MaxArgs; the first six travel in registers on System V, the first four on
// Windows) and returns the integer result register. It panics only on
// programmer error: a zero fn or too many arguments.
//
// A Go pointer is passed as uintptr(unsafe.Pointer(p)) written directly in the
// argument list of the call. The directive below (cmd/compile documents it for
// low-level system call code) makes the compiler keep every such pointee on
// the heap for the duration of the call: without it a pointee on the goroutine
// stack could be moved by stack growth in the callee's prologue, after the
// address was taken, leaving the C function writing to a dead stack.
//
//go:uintptrescapes
func Call(fn uintptr, args ...uintptr) uintptr {
	if fn == 0 {
		panic("ffi: call of nil function")
	}
	if len(args) > MaxArgs {
		panic("ffi: too many arguments")
	}
	r := callRaw(fn, args, nil)
	runtime.KeepAlive(args)
	return r
}

// CallF is Call for a callee whose declaration lists the integer-class
// arguments first and then float32 arguments (as vkCmdSetDepthBias does). The
// floats go to the floating-point argument registers in order; on Windows,
// where registers are assigned by argument position, float j takes position
// len(args)+j. The arguments must hold no Go pointers (the directive covers
// only conversions written in the argument list, which a slice hides).
func CallF(fn uintptr, args []uintptr, floats []float32) uintptr {
	if fn == 0 {
		panic("ffi: call of nil function")
	}
	if len(args) > MaxArgs || len(floats) > 8 {
		panic("ffi: too many arguments")
	}
	r := callRaw(fn, args, floats)
	runtime.KeepAlive(args)
	return r
}
