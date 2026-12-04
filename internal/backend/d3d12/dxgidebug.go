//go:build windows && amd64

package d3d12

import (
	"fmt"
	"sync"
	"unsafe"

	"recursiveai.org/go/onegpu/internal/backend/ffi"
)

// DXGI has a message queue of its own (IDXGIInfoQueue from dxgidebug.dll), separate from the one of the D3D12 device: swap chain
// misuse is reported there. With the debug layer on, DXGI breaks into the debugger on an error by default, which ends the
// process under a test; breaking is turned off so the call returns its error and the message joins the device's messages.

var (
	iidIDXGIInfoQueue = guid{0xD67441C7, 0x672A, 0x476f, [8]byte{0x9E, 0x82, 0xCD, 0x55, 0xB4, 0x49, 0x49, 0xCE}}
	dxgiDebugAll      = guid{0xe48ae283, 0xda80, 0x490b, [8]byte{0x87, 0xe8, 0x43, 0xe9, 0x9b, 0x5b, 0x3e, 0x57}}
	dxgiDebugDXGI     = guid{0x25cddaa4, 0xb1c6, 0x47e1, [8]byte{0xac, 0x3e, 0x98, 0x87, 0x5b, 0x5a, 0x2e, 0x2a}}

	dxgiQOnce sync.Once
	dxgiQ     com
	dxgiQMu   sync.Mutex
)

// dxgiInfoQueue returns the process's DXGI message queue, or 0 when dxgidebug.dll is not installed (it belongs to the
// Graphics Tools feature, like the D3D12 debug layer).
func dxgiInfoQueue() com {
	dxgiQOnce.Do(func() {
		lib, err := ffi.Open("dxgi.dll")
		if err != nil {
			return
		}
		fn, err := ffi.Sym(lib, "DXGIGetDebugInterface1")
		if err != nil {
			return
		}
		var q uintptr
		if hres(int32(ffi.Call(fn, 0, uintptr(unsafe.Pointer(&iidIDXGIInfoQueue)), uintptr(unsafe.Pointer(&q))))).failed() || q == 0 {
			return
		}
		dxgiQ = com(q)
		// The break flags are kept per producer, and DXGI's own messages come from its producer, not from "all".
		for _, p := range []*guid{&dxgiDebugAll, &dxgiDebugDXGI} {
			for _, sev := range []uintptr{0, 1} { // corruption, error
				dxgiQ.call(33, uintptr(unsafe.Pointer(p)), sev, 0) // SetBreakOnSeverity(producer, severity, false)
			}
		}
	})
	return dxgiQ
}

// takeDXGIMessages returns the DXGI messages of warning severity and above and clears the queue.
func takeDXGIMessages() []string {
	q := dxgiInfoQueue()
	if q == 0 {
		return nil
	}
	dxgiQMu.Lock()
	defer dxgiQMu.Unlock()
	n := q.call(7, uintptr(unsafe.Pointer(&dxgiDebugDXGI))) // GetNumStoredMessages
	var out []string
	for i := uintptr(0); i < n && i < 10000; i++ {
		sz := newMem(8)
		if hres(int32(q.call(5, uintptr(unsafe.Pointer(&dxgiDebugDXGI)), i, 0, sz.addr(0)))).failed() { // GetMessage: size first
			sz.free()
			continue
		}
		size := int(sz.rd64(0))
		sz.free()
		if size < 48 || size > 1<<20 {
			continue
		}
		buf := newMem(size)
		sz = newMem(8)
		sz.u64(0, uint64(size))
		if !hres(int32(q.call(5, uintptr(unsafe.Pointer(&dxgiDebugDXGI)), i, buf.addr(0), sz.addr(0)))).failed() {
			if sev := buf.rd32(20); sev <= 2 {
				text := ffi.GoString(uintptr(buf.rd64(32)), min(int(buf.rd64(40)), 4000))
				out = append(out, fmt.Sprintf("DXGI %s %d: %s", [...]string{"CORRUPTION", "ERROR", "WARNING"}[sev], buf.rd32(24), text))
			}
		}
		sz.free()
		buf.free()
	}
	q.call(4, uintptr(unsafe.Pointer(&dxgiDebugDXGI))) // ClearStoredMessages
	return out
}
