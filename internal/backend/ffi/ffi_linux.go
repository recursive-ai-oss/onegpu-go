//go:build linux && (amd64 || arm64)

package ffi

import (
	"errors"
	"runtime"
	"sync/atomic"
	"unsafe"
)

// The C library is linked dynamically so that dlopen exists. Symbols are
// imported by the linker's dynamic-import directive; assembly reaches them by
// name through thunks (the linker cannot put an imported address in data).
// libdl and libpthread are separate files before glibc 2.34 and empty stubs
// afterwards, so naming them keeps older systems working.
//
//go:cgo_import_dynamic libc_dlopen dlopen "libdl.so.2"
//go:cgo_import_dynamic libc_dlsym dlsym "libdl.so.2"
//go:cgo_import_dynamic libc_dlerror dlerror "libdl.so.2"
//go:cgo_import_dynamic libc_pthread_create pthread_create "libpthread.so.0"
//go:cgo_import_dynamic libc_pthread_attr_init pthread_attr_init "libpthread.so.0"
//go:cgo_import_dynamic libc_pthread_attr_getstacksize pthread_attr_getstacksize "libpthread.so.0"
//go:cgo_import_dynamic libc_pthread_attr_setdetachstate pthread_attr_setdetachstate "libpthread.so.0"
//go:cgo_import_dynamic libc_pthread_sigmask pthread_sigmask "libpthread.so.0"
//go:cgo_import_dynamic libc_write write "libc.so.6"
//go:cgo_import_dynamic libc_abort abort "libc.so.6"
//go:cgo_import_dynamic libc_nanosleep nanosleep "libc.so.6"
//go:cgo_import_dynamic libc_clearenv clearenv "libc.so.6"
//go:cgo_import_dynamic libc_malloc malloc "libc.so.6"
//go:cgo_import_dynamic libc_free free "libc.so.6"
//go:cgo_import_dynamic libc_setenv setenv "libc.so.6"
//go:cgo_import_dynamic libc_unsetenv unsetenv "libc.so.6"
//go:cgo_import_dynamic _ _ "libdl.so.2"
//go:cgo_import_dynamic _ _ "libpthread.so.0"
//go:cgo_import_dynamic _ _ "libc.so.6"

// Available reports whether this platform can call C functions.
const Available = true

// runtime.cgocall runs fn(arg) on the thread's system stack as a C-ABI call
// while the goroutine counts as being in a system call (runtime/cgocall.go:
// cgocall, marked as a linkname target for external users; it throws unless the
// runtime believes cgo is present, see hooks_linux.go). The pointer
// arguments are uintptr: the frame is a local that cannot move meanwhile (see
// RUNTIME.md F15 and F16).
//
//go:linkname ffiCgocall runtime.cgocall
func ffiCgocall(fn, arg uintptr) int32

func ffiTrampAddr() uintptr
func ffiDlopenAddr() uintptr
func ffiDlsymAddr() uintptr
func ffiDlerrorAddr() uintptr
func ffiDebugAddr() uintptr

// ffiFrame is the argument block of the assembly trampoline; offsets are
// fixed in the assembly files.
type ffiFrame struct {
	fn     uintptr
	nstack uintptr
	ret    uintptr
	fret   uint64
	ints   [8]uintptr
	flts   [8]uint64
	stack  [MaxArgs]uintptr
}

// callRaw fills the frame and enters the trampoline through runtime.cgocall (F15). The frame is a local: after this
// function's prologue nothing can move it, because cgocall and the code between are nosplit and a goroutine in a cgo
// call is never shrunk (F16); pointers inside args were kept on the heap by Call's directive.
func callRaw(fn uintptr, args []uintptr, floats []float32) uintptr {
	var f ffiFrame
	f.fn = fn
	n := copy(f.ints[:ffiNReg], args)
	if len(args) > n {
		f.nstack = uintptr(copy(f.stack[:], args[n:]))
	}
	for i, v := range floats {
		f.flts[i] = uint64(float32bits(v))
	}
	tramp := ffiTrampAddr() // before &f is taken: no call may sit between that and the cgocall
	ffiCgocall(tramp, uintptr(unsafe.Pointer(&f)))
	r := f.ret
	runtime.KeepAlive(&f)
	return r
}

// Open loads the first of names that dlopen accepts (RTLD_NOW, local).
func Open(names ...string) (uintptr, error) {
	var last string
	for _, n := range names {
		const rtldNow = 2
		h := Call(ffiDlopenAddr(), uintptr(unsafe.Pointer(CString(n))), rtldNow)
		if h != 0 {
			return h, nil
		}
		last = GoString(Call(ffiDlerrorAddr()), 512)
	}
	if last == "" {
		last = "no library names given"
	}
	return 0, errors.New("ffi: " + last)
}

// Sym returns the address of a symbol of a library from Open.
func Sym(lib uintptr, name string) (uintptr, error) {
	p := Call(ffiDlsymAddr(), lib, uintptr(unsafe.Pointer(CString(name))))
	if p == 0 {
		return 0, errors.New("ffi: symbol not found: " + name)
	}
	return p, nil
}

// Debug ring: the assembly callback claims a slot with an atomic add on
// ffiDbgHead and publishes it by storing slot sequence number+1 in the slot's
// first word last.
const (
	ffiSlotSize  = 1024
	ffiSlotCount = 1024
)

var (
	ffiDbgRing [ffiSlotSize * ffiSlotCount]byte
	ffiDbgHead uint64
	ffiDbgTail uint64
)

// DebugCallback is the address of a C-ABI function with the signature of the
// Vulkan debug-utils messenger callback; it queues (severity, first object handle, message) for
// DrainDebug.
func DebugCallback() uintptr { return ffiDebugAddr() }

// DrainDebug passes every queued message to f in arrival order. Messages
// longer than 1000 bytes are cut; if more than 1024 arrive between drains the
// oldest are lost. Call from one goroutine at a time.
func DrainDebug(f func(severity uint32, object uint64, msg string)) {
	head := atomic.LoadUint64(&ffiDbgHead)
	tail := ffiDbgTail
	if head-tail > ffiSlotCount {
		tail = head - ffiSlotCount
	}
	for ; tail < head; tail++ {
		slot := ffiDbgRing[(tail%ffiSlotCount)*ffiSlotSize:][:ffiSlotSize]
		seq := (*uint64)(unsafe.Pointer(&slot[0]))
		for i := 0; atomic.LoadUint64(seq) != tail+1; i++ {
			if i > 1000 { // claimed but never published (callback still running or lost)
				runtime.Gosched()
			}
			if i > 100000 {
				break
			}
		}
		sev := *(*uint32)(unsafe.Pointer(&slot[8]))
		n := int(*(*uint32)(unsafe.Pointer(&slot[12])))
		obj := *(*uint64)(unsafe.Pointer(&slot[16]))
		if n > ffiSlotSize-24 {
			n = ffiSlotSize - 24
		}
		f(sev, obj, string(slot[24:24+n]))
	}
	ffiDbgTail = tail
}
