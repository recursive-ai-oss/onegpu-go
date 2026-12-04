//go:build linux && (amd64 || arm64)

package ffi

import (
	"fmt"
	"os"
	"runtime"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/internal/backend/ffi/ffiprobe"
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

// The runtime's thread-start contract (runtime/cgo gcc_linux_*.c): the new
// thread is created detached and with every signal blocked, so that it cannot
// take a signal before the runtime has given it a g. The hook is called with a
// thread-start record {g, tls, fn} exactly as the runtime does; fn is a probe.
func TestThreadStartHook(t *testing.T) {
	if !ffiprobe.Available {
		t.Skip("probe exists for linux/amd64 and linux/arm64 only")
	}
	lib, err := Open("libc.so.6")
	if err != nil {
		t.Fatal(err)
	}
	getattr := mustSym(t, lib, "pthread_getattr_np")
	getdetach := mustSym(t, lib, "pthread_attr_getdetachstate")
	destroy := mustSym(t, lib, "pthread_attr_destroy")
	g := new([4]uintptr) // stands in for the runtime's g: the hook stores the stack size at +8
	ts := [3]uintptr{uintptr(unsafe.Pointer(g)), 0, ffiprobe.EntryAddr()}
	Call(ffiprobe.HookAddr(), uintptr(unsafe.Pointer(&ts)))
	for i := 0; atomic.LoadUint32(&ffiprobe.Started) == 0; i++ {
		if i > 5000 {
			t.Fatal("thread did not start")
		}
		time.Sleep(time.Millisecond)
	}
	defer atomic.StoreUint32(&ffiprobe.Release, 1)
	if g[1] < 64<<10 {
		t.Errorf("stack size left in g.stack.hi = %d, want the pthread default", g[1])
	}
	// SIGUSR1 (10), SIGURG (23) and SIGPROF (27) are the signals a Go program
	// receives; kernel bit n-1 for signal n.
	for _, sig := range []uint{10, 23, 27} {
		if ffiprobe.Mask&(1<<(sig-1)) == 0 {
			t.Errorf("signal %d not blocked in the new thread (mask %#x)", sig, ffiprobe.Mask)
		}
	}
	// PTHREAD_CREATE_DETACHED is 1; a joinable thread would leak its stack.
	var attr [128]byte
	if r := Call(getattr, ffiprobe.Tid, uintptr(unsafe.Pointer(&attr[0]))); r != 0 {
		t.Fatalf("pthread_getattr_np = %d", r)
	}
	var state int32 = -1
	Call(getdetach, uintptr(unsafe.Pointer(&attr[0])), uintptr(unsafe.Pointer(&state)))
	Call(destroy, uintptr(unsafe.Pointer(&attr[0])))
	if state != 1 {
		t.Errorf("detach state = %d, want detached (1)", state)
	}
}

func mustSym(t *testing.T, lib uintptr, name string) uintptr {
	t.Helper()
	p, err := Sym(lib, name)
	if err != nil {
		t.Fatal(err)
	}
	return p
}

// runtime/env_posix.go and runtime_clearenv.go: with the cgo flag set the
// runtime forwards os.Setenv, os.Unsetenv and (Go 1.26+) os.Clearenv to the C
// library, so drivers read the environment the Go program set.
func TestEnvironmentReachesC(t *testing.T) {
	lib, err := Open("libc.so.6")
	if err != nil {
		t.Fatal(err)
	}
	getenv := mustSym(t, lib, "getenv")
	read := func(name string) string {
		n := CString(name)
		defer runtime.KeepAlive(n)
		return GoString(Call(getenv, uintptr(unsafe.Pointer(n))), 256)
	}
	t.Setenv("ONEGPU_FFI_TEST", "hello")
	if got := read("ONEGPU_FFI_TEST"); got != "hello" {
		t.Errorf("getenv after Setenv = %q", got)
	}
	os.Unsetenv("ONEGPU_FFI_TEST")
	if got := read("ONEGPU_FFI_TEST"); got != "" {
		t.Errorf("getenv after Unsetenv = %q", got)
	}
	if !runtimeClearsCEnv() {
		t.Skip("this Go release does not forward os.Clearenv to C")
	}
	saved := os.Environ()
	defer func() {
		for _, kv := range saved {
			k, v, _ := strings.Cut(kv, "=")
			os.Setenv(k, v)
		}
	}()
	os.Setenv("ONEGPU_FFI_TEST", "again")
	os.Clearenv()
	if got := read("ONEGPU_FFI_TEST"); got != "" {
		t.Errorf("getenv after Clearenv = %q", got)
	}
}

// runtimeClearsCEnv: os.Clearenv reaches C from Go 1.26.
func runtimeClearsCEnv() bool {
	v := runtime.Version()
	var minor int
	if _, err := fmt.Sscanf(v, "go1.%d", &minor); err != nil {
		return true
	}
	return minor >= 26
}

// A pointer argument must stay valid even when the callee's prologue grows the
// goroutine stack: the address is taken before the call, and Call's directive
// keeps the target on the heap. Each fresh goroutine recurses to a different
// depth first, so across the depths the stack limit falls inside the
// prologues of Call and its callees.
func TestPointerArgumentSurvivesStackGrowth(t *testing.T) {
	lib, err := Open("libc.so.6")
	if err != nil {
		t.Fatal(err)
	}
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
