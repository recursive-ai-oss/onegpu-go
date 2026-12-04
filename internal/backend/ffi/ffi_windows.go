//go:build windows

package ffi

import (
	"errors"
	"sync"
	"syscall"
)

// Available reports whether this platform can call C functions.
const Available = true

func callRaw(fn uintptr, args []uintptr, floats []float32) uintptr {
	// Registers are assigned by position on Windows x64 and the standard
	// library loads each of the first four slots into both the integer and the
	// floating-point register, so a float32 at position i is its bits in slot i.
	var a [MaxArgs + 8]uintptr
	n := copy(a[:], args)
	for _, v := range floats {
		a[n] = uintptr(float32bits(v))
		n++
	}
	r, _, _ := syscall.SyscallN(fn, a[:n]...)
	return r
}

// Open loads the first of names that LoadLibrary accepts.
func Open(names ...string) (uintptr, error) {
	var last error = errors.New("ffi: no library names given")
	for _, n := range names {
		h, err := syscall.LoadLibrary(n)
		if err == nil {
			return uintptr(h), nil
		}
		last = err
	}
	return 0, last
}

// Sym returns the address of an exported symbol of a library from Open.
func Sym(lib uintptr, name string) (uintptr, error) {
	p, err := syscall.GetProcAddress(syscall.Handle(lib), name)
	if err != nil {
		return 0, err
	}
	return p, nil
}

var (
	winMu   sync.Mutex
	winMsgs []winMsg
	winCB   uintptr
	winOnce sync.Once
)

type winMsg struct {
	sev uint32
	obj uint64
	msg string
}

// DebugCallback is the address of a C-ABI function with the signature of the
// Vulkan debug-utils messenger callback; it queues (severity, message) for
// DrainDebug.
func DebugCallback() uintptr {
	winOnce.Do(func() {
		winCB = syscall.NewCallback(func(sev, types uint32, data, user uintptr) uintptr {
			// pMessage is at offset 40 of the callback data.
			p := *(*uintptr)(Ptr(data + 40))
			m := GoString(p, 1000)
			var obj uint64
			if n := *(*uint32)(Ptr(data + 80)); n > 0 {
				if po := *(*uintptr)(Ptr(data + 88)); po != 0 {
					obj = *(*uint64)(Ptr(po + 24))
				}
			}
			winMu.Lock()
			winMsgs = append(winMsgs, winMsg{sev, obj, m})
			winMu.Unlock()
			return 0
		})
	})
	return winCB
}

// DrainDebug passes every queued message to f in arrival order.
func DrainDebug(f func(severity uint32, object uint64, msg string)) {
	winMu.Lock()
	m := winMsgs
	winMsgs = nil
	winMu.Unlock()
	for _, x := range m {
		f(x.sev, x.obj, x.msg)
	}
}
