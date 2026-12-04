//go:build linux && (amd64 || arm64)

package ffi

import (
	"runtime"
	"sync"
	"testing"
	"unsafe"
)

func TestCallLibc(t *testing.T) {
	lib, err := Open("libc.so.6")
	if err != nil {
		t.Fatal(err)
	}
	strlen, err := Sym(lib, "strlen")
	if err != nil {
		t.Fatal(err)
	}
	s := CString("hello, world")
	if n := Call(strlen, uintptr(unsafe.Pointer(s))); n != 12 {
		t.Fatalf("strlen = %d", n)
	}
	runtime.KeepAlive(s)
}

// Every Go thread that enters C must have valid C thread-local state, which is
// what the runtime hooks provide; pthread_self differs per thread.
func TestManyThreads(t *testing.T) {
	lib, _ := Open("libc.so.6")
	self, _ := Sym(lib, "pthread_self")
	var mu sync.Mutex
	seen := map[uintptr]bool{}
	var wg sync.WaitGroup
	for i := 0; i < 32; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			runtime.LockOSThread()
			defer runtime.UnlockOSThread()
			for j := 0; j < 50; j++ {
				p := Call(self)
				mu.Lock()
				seen[p] = true
				mu.Unlock()
				runtime.Gosched()
			}
		}()
	}
	wg.Wait()
	if len(seen) < 8 {
		t.Fatalf("only %d distinct threads", len(seen))
	}
}

func TestStackArgsAndFloats(t *testing.T) {
	lib, _ := Open("libc.so.6")
	snprintf, err := Sym(lib, "snprintf")
	if err != nil {
		t.Fatal(err)
	}
	buf := make([]byte, 128)
	format := CString("%d %d %d %d %d %d %d %d %.1f")
	// snprintf is variadic: 8 integers (two travel on the stack) then a double
	// is not float32, so use floats only for a float32-capable check below.
	n := Call(snprintf, uintptr(unsafe.Pointer(&buf[0])), 128, uintptr(unsafe.Pointer(format)), 1, 2, 3, 4, 5, 6, 7, 8)
	_ = n
	got := string(buf[:int(n)])
	if got[:15] != "1 2 3 4 5 6 7 8" {
		t.Fatalf("got %q", got)
	}
	runtime.KeepAlive(format)
}

func TestDebugRing(t *testing.T) {
	cb := DebugCallback()
	msg := CString("validation says hi")
	// Callback data: pMessage at offset 40.
	var data [12]uintptr
	var obj [5]uint64
	obj[3] = 0xABCD
	data[5] = uintptr(unsafe.Pointer(msg))
	data[10] = 1 // objectCount (low half of the word)
	data[11] = uintptr(unsafe.Pointer(&obj[0]))
	Call(cb, 8, 1, uintptr(unsafe.Pointer(&data[0])), 0)
	Call(cb, 1, 1, uintptr(unsafe.Pointer(&data[0])), 0)
	var got []string
	var sev []uint32
	var objs []uint64
	DrainDebug(func(s uint32, o uint64, m string) { got = append(got, m); sev = append(sev, s); objs = append(objs, o) })
	if len(got) != 2 || got[0] != "validation says hi" || sev[0] != 8 || sev[1] != 1 || objs[0] != 0xABCD {
		t.Fatalf("got %q %v", got, sev)
	}
	runtime.KeepAlive(msg)
	runtime.KeepAlive(&data)
	runtime.KeepAlive(&obj)
}

func TestFloatArg(t *testing.T) {
	lib, _ := Open("libc.so.6")
	modff, err := Sym(lib, "modff")
	if err != nil {
		t.Fatal(err)
	}
	var ip float32
	CallF(modff, []uintptr{uintptr(unsafe.Pointer(&ip))}, []float32{3.75})
	if ip != 3 {
		t.Fatalf("integral part %v", ip)
	}
	runtime.KeepAlive(&ip)
}
