//go:build !android && (amd64 || arm64)

package debugring

import (
	"runtime"
	"testing"
	"unsafe"

	"recursiveai.org/go/internal/ffi"
)

func TestCallbackAndDrain(t *testing.T) {
	cb := Callback()
	msg := ffi.CString("validation says hi")
	// Callback data: pMessage at offset 40.
	var data [12]uintptr
	var obj [5]uint64
	obj[3] = 0xABCD
	data[5] = uintptr(unsafe.Pointer(msg))
	data[10] = 1 // objectCount (low half of the word)
	data[11] = uintptr(unsafe.Pointer(&obj[0]))
	ffi.Call(cb, 8, 1, uintptr(unsafe.Pointer(&data[0])), 0)
	ffi.Call(cb, 1, 1, uintptr(unsafe.Pointer(&data[0])), 0)
	var got []string
	var sev []uint32
	var objs []uint64
	Drain(func(s uint32, o uint64, m string) { got = append(got, m); sev = append(sev, s); objs = append(objs, o) })
	if len(got) != 2 || got[0] != "validation says hi" || sev[0] != 8 || sev[1] != 1 || objs[0] != 0xABCD {
		t.Fatalf("got %q %v", got, sev)
	}
	runtime.KeepAlive(msg)
	runtime.KeepAlive(&data)
	runtime.KeepAlive(&obj)
}
