//go:build windows && amd64

package d3d12

import (
	"fmt"
	"runtime"
	"unsafe"

	"recursiveai.org/go/onegpu/internal/ffi"
)

// guid is a GUID as the Microsoft headers lay it out (16 bytes).
type guid struct {
	d1 uint32
	d2 uint16
	d3 uint16
	d4 [8]byte
}

// com is a COM interface pointer. Its first word points at the vtable; methods are called by their slot index, which is the
// declaration order in the interface's header (IUnknown's three methods first).
type com uintptr

// Vtable slots of IUnknown.
const (
	slotQueryInterface = 0
	slotAddRef         = 1
	slotRelease        = 2
)

// call invokes the method in slot idx with this as the first argument (Microsoft x64: rcx, rdx, r8, r9, then the stack).
// Arguments are plain integers and addresses of pinned or driver-owned memory; the directive keeps any Go object whose
// address is written as uintptr(unsafe.Pointer(&x)) in the argument list on the heap for the length of the call.
//
//go:uintptrescapes
func (o com) call(idx int, args ...uintptr) uintptr {
	if o == 0 {
		panic("d3d12: call on a nil interface")
	}
	vt := *(*uintptr)(ffi.Ptr(uintptr(o)))
	fn := *(*uintptr)(ffi.Ptr(vt + uintptr(idx)*8))
	var a [24]uintptr
	a[0] = uintptr(o)
	n := copy(a[1:], args)
	return ffi.Call(fn, a[:n+1]...)
}

// hres is an HRESULT.
type hres int32

func (h hres) failed() bool { return h < 0 }

// Error describes the code; the common ones by name.
func (h hres) Error() string {
	switch uint32(h) {
	case 0x887A0005:
		return "DXGI_ERROR_DEVICE_REMOVED (0x887A0005)"
	case 0x887A0006:
		return "DXGI_ERROR_DEVICE_HUNG (0x887A0006)"
	case 0x887A0007:
		return "DXGI_ERROR_DEVICE_RESET (0x887A0007)"
	case 0x887A0020:
		return "DXGI_ERROR_DRIVER_INTERNAL_ERROR (0x887A0020)"
	case 0x887A0001:
		return "DXGI_ERROR_INVALID_CALL (0x887A0001)"
	case 0x8007000E:
		return "E_OUTOFMEMORY (0x8007000E)"
	case 0x80070057:
		return "E_INVALIDARG (0x80070057)"
	case 0x80004005:
		return "E_FAIL (0x80004005)"
	}
	return fmt.Sprintf("HRESULT 0x%08X", uint32(h))
}

// check returns the HRESULT of a call as an error, nil for success.
func check(r uintptr) error {
	if h := hres(int32(r)); h.failed() {
		return h
	}
	return nil
}

func (o com) release() uintptr {
	if o == 0 {
		return 0
	}
	return o.call(slotRelease)
}

func (o com) addRef() { o.call(slotAddRef) }

// queryInterface asks for another interface of the same object; 0 when it has none.
func (o com) queryInterface(iid *guid) com {
	var out uintptr
	r := o.call(slotQueryInterface, uintptr(unsafe.Pointer(iid)), uintptr(unsafe.Pointer(&out)))
	if hres(int32(r)).failed() {
		return 0
	}
	return com(out)
}

// mem is zeroed, 8-byte-aligned memory for the descriptions a call reads or fills. It is pinned for as long as it lives, and
// the driver never keeps a pointer into it after the call returns (D3D12 copies descriptions at creation).
type mem struct {
	w   []uint64
	n   int
	pin runtime.Pinner
}

func newMem(n int) *mem {
	m := &mem{w: make([]uint64, (n+7)/8+1), n: n}
	m.pin.Pin(&m.w[0])
	return m
}

// free unpins the memory; the value must not be used afterwards.
func (m *mem) free() { m.pin.Unpin() }

func (m *mem) base() uintptr { return uintptr(unsafe.Pointer(&m.w[0])) }

// addr is the address of the byte at off.
func (m *mem) addr(off int) uintptr {
	if off < 0 || off > m.n {
		panic("d3d12: offset outside a description")
	}
	return m.base() + uintptr(off)
}

func (m *mem) bytes() []byte { return unsafe.Slice((*byte)(unsafe.Pointer(&m.w[0])), m.n) }

func (m *mem) u32(off int, v uint32) {
	b := m.bytes()[off : off+4]
	b[0], b[1], b[2], b[3] = byte(v), byte(v>>8), byte(v>>16), byte(v>>24)
}

func (m *mem) u64(off int, v uint64) {
	m.u32(off, uint32(v))
	m.u32(off+4, uint32(v>>32))
}

func (m *mem) u16(off int, v uint16) {
	b := m.bytes()[off : off+2]
	b[0], b[1] = byte(v), byte(v>>8)
}

func (m *mem) f32(off int, v float32) { m.u32(off, f32bits(v)) }

// ptr stores an address.
func (m *mem) ptr(off int, p uintptr) { m.u64(off, uint64(p)) }

func (m *mem) rd32(off int) uint32 {
	b := m.bytes()[off : off+4]
	return uint32(b[0]) | uint32(b[1])<<8 | uint32(b[2])<<16 | uint32(b[3])<<24
}

func (m *mem) rd64(off int) uint64 { return uint64(m.rd32(off)) | uint64(m.rd32(off+4))<<32 }

// pin keeps a Go slice's backing array where it is for a call that reads it (shader code, copied data) and returns its
// address and the function that releases the pin.
func pinBytes(b []byte) (uintptr, func()) {
	if len(b) == 0 {
		return 0, func() {}
	}
	var p runtime.Pinner
	p.Pin(&b[0])
	return uintptr(unsafe.Pointer(&b[0])), p.Unpin
}
