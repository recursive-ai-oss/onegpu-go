//go:build darwin && arm64

package ffi

import (
	"runtime"
	"sync"
	"testing"
	"unsafe"
)

const libSystem = "/usr/lib/libSystem.B.dylib"

func mustSym(t *testing.T, lib uintptr, name string) uintptr {
	t.Helper()
	p, err := Sym(lib, name)
	if err != nil {
		t.Fatal(err)
	}
	return p
}

func TestCallLibSystem(t *testing.T) {
	lib, err := Open(libSystem)
	if err != nil {
		t.Fatal(err)
	}
	strlen := mustSym(t, lib, "strlen")
	s := CString("hello, world")
	if n := Call(strlen, uintptr(unsafe.Pointer(s))); n != 12 {
		t.Fatalf("strlen = %d", n)
	}
	if _, err := Sym(lib, "no_such_symbol_here"); err == nil {
		t.Fatal("missing symbol found")
	}
	if _, err := Open("/no/such/library.dylib"); err == nil {
		t.Fatal("missing library opened")
	}
}

// Threads: the runtime makes its own with pthread_create, and C code must find valid thread state on every one.
func TestManyThreads(t *testing.T) {
	lib, _ := Open(libSystem)
	self := mustSym(t, lib, "pthread_self")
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

// A float argument travels in s0 after the integer ones (AAPCS64 6.4.2: the two sets of registers count separately).
func TestFloatArg(t *testing.T) {
	lib, _ := Open(libSystem)
	modff := mustSym(t, lib, "modff")
	var ip float32
	CallF(modff, []uintptr{uintptr(unsafe.Pointer(&ip))}, []float32{3.75})
	if ip != 3 {
		t.Fatalf("integral part %v", ip)
	}
	runtime.KeepAlive(&ip)
}

// A double argument travels in d0 and a double result comes back in d0 (AAPCS64 6.4.2, 6.9): ldexp(1.5, 3) is 12.
func TestDoubleArgAndResult(t *testing.T) {
	lib, _ := Open(libSystem)
	ldexp := mustSym(t, lib, "ldexp")
	if _, d0, _ := CallD(ldexp, []uintptr{3}, []float64{1.5}); d0 != 12 {
		t.Fatalf("ldexp(1.5, 3) = %v", d0)
	}
}

// A structure larger than 16 bytes comes back through the address in x8 (AAPCS64 6.9 rule B.4); the Metal backend's own
// tests read one back from a message send. Here the trampoline passes x8 to a callee that ignores it: the call must not
// disturb the memory or crash.
func TestCallSKeepsResultMemory(t *testing.T) {
	lib, _ := Open(libSystem)
	getpid := mustSym(t, lib, "getpid")
	var res [3]uintptr
	res[0], res[1], res[2] = 1, 2, 3
	pid := CallS(getpid, uintptr(unsafe.Pointer(&res[0])))
	if int(pid) != int(Call(getpid)) || res != [3]uintptr{1, 2, 3} {
		t.Fatalf("pid %d, result memory %v", pid, res)
	}
}

// A pointer argument must stay valid if the goroutine stack moves between taking the address and the call.
func TestPointerArgumentSurvivesStackGrowth(t *testing.T) {
	lib, _ := Open(libSystem)
	timeFn := mustSym(t, lib, "time") // time(time_t *p) stores through p
	var wg sync.WaitGroup
	bad := make(chan int, 1024)
	for depth := 0; depth < 600; depth++ {
		wg.Add(1)
		go func(depth int) {
			defer wg.Done()
			if !callAtDepth(depth, timeFn) {
				bad <- depth
			}
		}(depth)
	}
	wg.Wait()
	close(bad)
	for depth := range bad {
		t.Errorf("result lost at recursion depth %d", depth)
	}
}

//go:noinline
func callAtDepth(n int, timeFn uintptr) bool {
	var pad [48]byte
	pad[n%48] = byte(n)
	if n > 0 {
		return callAtDepth(n-1, timeFn) && pad[n%48] == byte(n)
	}
	var stamp int64
	Call(timeFn, uintptr(unsafe.Pointer(&stamp)))
	return stamp != 0
}
