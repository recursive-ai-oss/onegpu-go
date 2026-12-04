package onegpu_test

import (
	"context"
	"errors"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/driver"
)

func TestErrorContract(t *testing.T) {
	cause := errors.New("platform")
	for name, err := range map[string]error{
		"shape":          &onegpu.ShapeError{Op: "x", Arg: "y", Msg: "z"},
		"misuse":         &onegpu.MisuseError{Op: "x", Msg: "z"},
		"unsupported":    &onegpu.UnsupportedError{Capability: onegpu.CapabilityTimestamps},
		"device lost":    &onegpu.DeviceLostError{Op: "x", Msg: "z"},
		"out of memory":  &onegpu.OutOfMemoryError{},
		"command failed": &onegpu.CommandFailedError{Msg: "z"},
		"surface lost":   &onegpu.SurfaceLostError{Op: "x", Msg: "z"},
	} {
		if !errors.Is(err, onegpu.ErrGPU) {
			t.Errorf("%s does not match ErrGPU", name)
		}
	}
	if !errors.Is(&onegpu.SurfaceLostError{}, onegpu.ErrSurfaceLost) {
		t.Error("SurfaceLostError does not match ErrSurfaceLost")
	}
	if !errors.Is(&onegpu.ShapeError{}, onegpu.ErrInvalid) || errors.Is(&onegpu.MisuseError{}, onegpu.ErrInvalid) {
		t.Error("ErrInvalid belongs to ShapeError only")
	}
	if !errors.Is(&onegpu.CommandFailedError{Err: cause}, cause) || !errors.Is(&onegpu.DeviceLostError{Err: cause}, cause) {
		t.Error("the typed errors do not unwrap to their platform cause")
	}
	if errors.Is(onegpu.ErrFrameSkipped, onegpu.ErrGPU) {
		t.Error("a skipped frame is not a GPU error")
	}

	d := openCPU(t)
	_, err := d.NewBuffer(onegpu.BufferDesc{Size: 0, Usage: onegpu.BufferStorage})
	if !errors.Is(err, onegpu.ErrInvalid) {
		t.Errorf("a zero-size buffer: %v", err)
	}
	var ue *onegpu.UnsupportedError
	_, err = d.NewBuffer(onegpu.BufferDesc{Size: 1 << 50, Usage: onegpu.BufferStorage})
	if !errors.As(err, &ue) || !ue.Limit || ue.Capability != onegpu.CapabilityMaxBufferBytes || ue.Need != 1<<50 || ue.Have == 0 || ue.Have >= ue.Need || !errors.Is(err, onegpu.ErrLimit) {
		t.Errorf("an oversize buffer: %+v %v", ue, err)
	}
}

func TestAdapterOptions(t *testing.T) {
	ctx := context.Background()
	open := func(opts ...onegpu.Option) error {
		d, err := onegpu.Open(ctx, append([]onegpu.Option{onegpu.WithBackend(onegpu.BackendCPU)}, opts...)...)
		if err == nil {
			_ = d.Close()
		}
		return err
	}
	if err := open(onegpu.WithAdapterKind(onegpu.AdapterSoftware)); err != nil {
		t.Errorf("software kind: %v", err)
	}
	var ue *onegpu.UnsupportedError
	if err := open(onegpu.WithAdapterKind(onegpu.AdapterDiscrete)); !errors.As(err, &ue) || ue.Capability != onegpu.CapabilityAdapter {
		t.Errorf("discrete kind on the CPU backend: %v", err)
	}
	if err := open(onegpu.WithAdapterName("no such adapter")); !errors.As(err, &ue) || ue.Capability != onegpu.CapabilityAdapter {
		t.Errorf("unmatched name: %v", err)
	}
	var seen []onegpu.AdapterInfo
	if err := open(onegpu.WithAdapterFunc(func(a onegpu.AdapterInfo) bool { seen = append(seen, a); return true })); err != nil || len(seen) == 0 {
		t.Errorf("function: %v, saw %d adapters", err, len(seen))
	}
	// Options combine: all must hold.
	if err := open(onegpu.WithAdapterKind(onegpu.AdapterSoftware), onegpu.WithAdapterFunc(func(onegpu.AdapterInfo) bool { return false })); !errors.As(err, &ue) {
		t.Errorf("a rejecting function with a matching kind: %v", err)
	}

	list, err := onegpu.Adapters(ctx, onegpu.BackendCPU)
	if err != nil || len(list) != 1 {
		t.Fatalf("%v %v", list, err)
	}
	if _, err := onegpu.Adapters(ctx, "nosuchbackend"); !errors.As(err, &ue) || ue.Capability != onegpu.CapabilityBackend {
		t.Errorf("unknown backend: %v", err)
	}
	done, cancel := context.WithCancel(ctx)
	cancel()
	if _, err := onegpu.Adapters(done, onegpu.BackendCPU); !errors.Is(err, context.Canceled) {
		t.Errorf("a done context: %v", err)
	}
	if _, err := onegpu.Adapters(ctx); err != nil {
		t.Errorf("no backend named: %v", err)
	}
}

func TestSwapchainAcquireTimeoutField(t *testing.T) {
	cpu, ok := driver.Lookup("cpu")
	if !ok {
		t.Fatal("no cpu backend")
	}
	driver.Register(surfaceBackend{cpu})
	d, err := onegpu.Open(context.Background(), onegpu.WithBackend("surfacefake"))
	if err != nil {
		t.Fatal(err)
	}
	defer d.Close()
	src := onegpu.SurfaceFromX11(onegpu.X11Window{Display: 1, Window: 1})
	for _, bad := range []time.Duration{-time.Second, onegpu.MaxAcquireTimeout + time.Second} {
		var se *onegpu.ShapeError
		if _, err := d.NewSwapchain(src, onegpu.SwapchainDesc{Width: 4, Height: 4, AcquireTimeout: bad}); !errors.As(err, &se) {
			t.Errorf("%v: %v", bad, err)
		}
	}
	for want, set := range map[time.Duration]time.Duration{onegpu.DefaultAcquireTimeout: 0, 750 * time.Millisecond: 750 * time.Millisecond} {
		sc, err := d.NewSwapchain(src, onegpu.SwapchainDesc{Width: 4, Height: 4, AcquireTimeout: set})
		if err != nil {
			t.Fatal(err)
		}
		if got := sc.AcquireTimeout(); got != want {
			t.Errorf("set %v: AcquireTimeout %v, want %v", set, got, want)
		}
		if _, err := sc.Acquire(context.Background()); !errors.Is(err, onegpu.ErrFrameSkipped) {
			t.Errorf("a skipped frame: %v", err)
		}
		sc.Close()
	}
}
