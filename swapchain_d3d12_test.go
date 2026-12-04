//go:build windows && amd64 && !onegpu_nogpu

package onegpu_test

import (
	"context"
	"errors"
	"runtime"
	"syscall"
	"testing"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu"
)

// dxSkipNoWindow is the skip text of the swapchain tests on a machine that cannot make a hidden window (a service session
// without a window station, for instance).
const dxSkipNoWindow = "d3d12: no hidden window available"

var (
	tuUser32       = syscall.NewLazyDLL("user32.dll")
	tuKernel32     = syscall.NewLazyDLL("kernel32.dll")
	tuRegister     = tuUser32.NewProc("RegisterClassExW")
	tuCreate       = tuUser32.NewProc("CreateWindowExW")
	tuDestroy      = tuUser32.NewProc("DestroyWindow")
	tuDefProc      = tuUser32.NewProc("DefWindowProcW")
	tuAdjust       = tuUser32.NewProc("AdjustWindowRectEx")
	tuSetPos       = tuUser32.NewProc("SetWindowPos")
	tuModule       = tuKernel32.NewProc("GetModuleHandleW")
	tuClassName, _ = syscall.UTF16PtrFromString("OneGpuTestWindow")
)

type tuWndClass struct {
	Size, Style                                            uint32
	WndProc                                                uintptr
	ClsExtra, WndExtra                                     int32
	Instance, Icon, Cursor, Brush, Menu, ClassName, IconSm uintptr
}

// tuWindow is a hidden top-level window made and owned by a goroutine locked to one OS thread, because a window belongs to
// the thread that made it. Nothing is ever shown, so it needs no interactive desktop, only a window station.
type tuWindow struct {
	hwnd, hinst uintptr
	run         chan func()
	done        chan struct{}
}

func tuOuter(w, h int32) (int32, int32) {
	r := [4]int32{0, 0, w, h}
	tuAdjust.Call(uintptr(unsafe.Pointer(&r[0])), 0x80000000, 0, 0)
	return r[2] - r[0], r[3] - r[1]
}

func tuNewWindow(t *testing.T, w, h int32) *tuWindow {
	t.Helper()
	win := &tuWindow{run: make(chan func()), done: make(chan struct{})}
	ready := make(chan bool, 1)
	go func() {
		runtime.LockOSThread()
		defer close(win.done)
		win.hinst, _, _ = tuModule.Call(0)
		wc := tuWndClass{Instance: win.hinst, WndProc: tuDefProc.Addr(), ClassName: uintptr(unsafe.Pointer(tuClassName))}
		wc.Size = uint32(unsafe.Sizeof(wc))
		if r, _, err := tuRegister.Call(uintptr(unsafe.Pointer(&wc))); r == 0 && err != syscall.Errno(1410) {
			ready <- false
			return
		}
		ow, oh := tuOuter(w, h)
		title, _ := syscall.UTF16PtrFromString("onegpu test")
		win.hwnd, _, _ = tuCreate.Call(0, uintptr(unsafe.Pointer(tuClassName)), uintptr(unsafe.Pointer(title)), 0x80000000, 0, 0,
			uintptr(ow), uintptr(oh), 0, 0, win.hinst, 0)
		ready <- win.hwnd != 0
		if win.hwnd == 0 {
			return
		}
		for f := range win.run {
			f()
		}
	}()
	if !<-ready {
		t.Skip(dxSkipNoWindow)
	}
	t.Cleanup(func() { win.do(func() { tuDestroy.Call(win.hwnd) }); close(win.run); <-win.done })
	return win
}

func (w *tuWindow) do(f func()) {
	ch := make(chan struct{})
	w.run <- func() { f(); close(ch) }
	<-ch
}

func (w *tuWindow) resize(width, height int32) {
	w.do(func() {
		ow, oh := tuOuter(width, height)
		tuSetPos.Call(w.hwnd, 0, 0, 0, uintptr(ow), uintptr(oh), 0x2|0x4|0x10)
	})
}

func (w *tuWindow) destroy() { w.do(func() { tuDestroy.Call(w.hwnd) }) }

// A flip-model swap chain on a hidden window: frames present and read back, a resize rebuilds the buffers, a made-up handle
// is refused and a destroyed window is a surface-lost error.
func TestD3D12SwapchainHiddenWindow(t *testing.T) {
	d := dxOpen(t)
	if _, err := d.CreateSwapchain(onegpu.SurfaceFromWin32(onegpu.Win32Window{HInstance: 1, HWND: 0x78}), onegpu.SwapchainDesc{Width: 8, Height: 8}); err == nil {
		t.Fatal("a handle that names no window was accepted")
	}
	win := tuNewWindow(t, 64, 48)
	sc, err := d.CreateSwapchain(onegpu.SurfaceFromWin32(onegpu.Win32Window{HInstance: win.hinst, HWND: win.hwnd}),
		onegpu.SwapchainDesc{Width: 64, Height: 48, Extra: onegpu.TextureCopySrc})
	if err != nil {
		if errors.Is(err, onegpu.ErrUnsupported) {
			t.Skipf("d3d12: cannot present to a hidden window: %v", err)
		}
		t.Fatal(err)
	}
	defer sc.Close()
	frame := func(color [4]float64, w, h uint32) {
		t.Helper()
		tex, st, err := sc.Acquire()
		if err != nil || st != onegpu.AcquireReady {
			t.Fatalf("acquire: %v %v", st, err)
		}
		if tex.Width() != w || tex.Height() != h {
			t.Fatalf("backbuffer is %dx%d, want %dx%d", tex.Width(), tex.Height(), w, h)
		}
		enc, err := d.NewEncoder()
		if err != nil {
			t.Fatal(err)
		}
		if err := enc.ClearTexture(tex, 0, 0, color); err != nil {
			t.Fatal(err)
		}
		if err := d.Submit(enc); err != nil {
			t.Fatal(err)
		}
		got := make([]byte, tex.LevelBytes(0))
		if err := d.ReadTexture(context.Background(), tex, tex.Level(0, 0), got); err != nil {
			t.Fatal(err)
		}
		want := [4]byte{byte(color[2]*255 + 0.5), byte(color[1]*255 + 0.5), byte(color[0]*255 + 0.5), 255} // BGRA
		for i := 0; i < len(got); i += 4 {
			if [4]byte(got[i:i+4]) != want {
				t.Fatalf("pixel %d is %v, want %v", i/4, got[i:i+4], want)
			}
		}
		if err := sc.Present(); err != nil {
			t.Fatal(err)
		}
	}
	frame([4]float64{1, 0, 0, 1}, 64, 48)
	frame([4]float64{0, 1, 0, 1}, 64, 48)
	win.resize(100, 70)
	if err := sc.Resize(100, 70); err != nil {
		t.Fatal(err)
	}
	frame([4]float64{0, 0, 1, 1}, 100, 70)
	// AcquireContext: a done context is refused and a live one acquires, including the rebuild after a resize.
	done, cancelDone := context.WithCancel(context.Background())
	cancelDone()
	if _, _, err := sc.AcquireContext(done); !errors.Is(err, context.Canceled) {
		t.Fatalf("AcquireContext with a done context: %v", err)
	}
	win.resize(80, 60)
	if err := sc.Resize(80, 60); err != nil {
		t.Fatal(err)
	}
	live, cancelLive := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancelLive()
	if tex, st, err := sc.AcquireContext(live); err != nil || st != onegpu.AcquireReady || tex.Width() != 80 {
		t.Fatalf("AcquireContext after a resize: %v %v", st, err)
	}
	if err := sc.Present(); err != nil {
		t.Fatal(err)
	}
	win.destroy()
	if _, _, err := sc.Acquire(); !errors.Is(err, onegpu.ErrSurfaceLost) {
		t.Fatalf("acquire on a destroyed window: %v, want surface lost", err)
	}
}
