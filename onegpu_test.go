package onegpu_test

import (
	"bytes"
	"context"
	"errors"
	"math"
	"runtime"
	"strings"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
)

func openCPU(t testing.TB, opts ...onegpu.Option) *onegpu.Device {
	t.Helper()
	d, err := onegpu.Open(context.Background(), append([]onegpu.Option{onegpu.WithBackend("cpu")}, opts...)...)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = d.Close() })
	return d
}

func TestOpenSelection(t *testing.T) {
	d := openCPU(t)
	if d.Backend() != "cpu" || d.Adapter().Kind != onegpu.AdapterSoftware {
		t.Fatalf("backend %q adapter %+v", d.Backend(), d.Adapter())
	}
	if d.LostTimeout() != onegpu.InfiniteTimeout {
		t.Fatalf("software default timeout %v", d.LostTimeout())
	}
	t.Setenv("ONEGPU_BACKEND", "CPU")
	if d2, err := onegpu.Open(context.Background()); err != nil || d2.Backend() != "cpu" {
		t.Fatalf("env backend: %v", err)
	}
	t.Setenv("ONEGPU_BACKEND", "nonsense")
	var ue *onegpu.UnsupportedError
	if _, err := onegpu.Open(context.Background()); !errors.As(err, &ue) || ue.Capability != onegpu.CapabilityBackend || !strings.Contains(err.Error(), "nonsense") {
		t.Fatalf("an unknown ONEGPU_BACKEND must be an error naming it: %v", err)
	}
	if _, err := onegpu.Adapters(context.Background()); !errors.Is(err, onegpu.ErrUnsupported) {
		t.Fatalf("Adapters with an unknown ONEGPU_BACKEND: %v", err)
	}
	// An explicit WithBackend wins over the variable.
	if d3, err := onegpu.Open(context.Background(), onegpu.WithBackend(onegpu.BackendCPU)); err != nil {
		t.Fatalf("WithBackend over a bad variable: %v", err)
	} else {
		_ = d3.Close()
	}
	t.Setenv("ONEGPU_BACKEND", "")
	if _, err := onegpu.Open(context.Background(), onegpu.WithBackend("cpu"), onegpu.WithAdapterName("no such adapter")); !errors.As(err, &ue) || ue.Capability != "Adapter" {
		t.Fatalf("no match: %v", err)
	}
	// A backend this build does not have is refused (which one is absent depends on the platform: Metal is built in on
	// Apple silicon, Vulkan on Linux and Windows).
	have := map[onegpu.Backend]bool{}
	for _, n := range onegpu.Backends() {
		have[n] = true
	}
	for _, absent := range []onegpu.Backend{"metal", "vulkan", "d3d12", "webgpu"} {
		if have[absent] {
			continue
		}
		if _, err := onegpu.Open(context.Background(), onegpu.WithBackend(absent)); !errors.Is(err, onegpu.ErrUnsupported) {
			t.Fatalf("absent backend %s: %v", absent, err)
		}
		break
	}
	// ONEGPU_ADAPTER wins over the option.
	t.Setenv("ONEGPU_ADAPTER", "software")
	if _, err := onegpu.Open(context.Background(), onegpu.WithBackend("cpu"), onegpu.WithAdapterName("zzz")); err != nil {
		t.Fatalf("env adapter should win: %v", err)
	}
}

func TestLostTimeout(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t, onegpu.WithLostTimeout(3*time.Second))
	if d.LostTimeout() != 3*time.Second {
		t.Fatal(d.LostTimeout())
	}
	if z := openCPU(t, onegpu.WithoutLostTimeout()); z.LostTimeout() != onegpu.InfiniteTimeout {
		t.Fatalf("WithoutLostTimeout, got %v", z.LostTimeout())
	}
	var se *onegpu.ShapeError
	for _, bad := range []time.Duration{0, -time.Second} {
		if _, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"), onegpu.WithLostTimeout(bad)); !errors.As(err, &se) {
			t.Fatalf("WithLostTimeout(%v): %v", bad, err)
		}
	}
	t.Setenv("ONEGPU_DEVICE_LOST_TIMEOUT", "2")
	if e := openCPU(t, onegpu.WithoutLostTimeout()); e.LostTimeout() != onegpu.InfiniteTimeout {
		t.Fatalf("the option overrides the variable: %v", e.LostTimeout())
	}
	t.Setenv("ONEGPU_DEVICE_LOST_TIMEOUT", "")
	for env, want := range map[string]time.Duration{"2.5": 2500 * time.Millisecond, "0": onegpu.InfiniteTimeout, "INF": onegpu.InfiniteTimeout} {
		t.Setenv("ONEGPU_DEVICE_LOST_TIMEOUT", env)
		if e := openCPU(t); e.LostTimeout() != want {
			t.Fatalf("env %q: %v", env, e.LostTimeout())
		}
	}
	t.Setenv("ONEGPU_DEVICE_LOST_TIMEOUT", "soon")
	if _, err := onegpu.Open(ctx, onegpu.WithBackend("cpu")); !errors.Is(err, onegpu.ErrUnsupported) {
		t.Fatalf("garbage: %v", err)
	}
}

func TestBufferRoundTripAndRanges(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: 64, Usage: onegpu.DefaultComputeUsage, Label: "x"})
	if err != nil {
		t.Fatal(err)
	}
	if b.Size() != 64 || b.Label() != "x" || b.Usage() != onegpu.DefaultComputeUsage {
		t.Fatal("buffer properties")
	}
	data := make([]byte, 64)
	for i := range data {
		data[i] = byte(i * 3)
	}
	if err := d.WriteBuffer(context.Background(), b, 0, data); err != nil {
		t.Fatal(err)
	}
	got := make([]byte, 10)
	if err := d.ReadBuffer(ctx, b, 20, got); err != nil || !bytes.Equal(got, data[20:30]) {
		t.Fatalf("read %v %v", got, err)
	}
	var se *onegpu.ShapeError
	// An offset near 2^64 must be refused, not wrapped into range.
	for _, off := range []uint64{65, math.MaxUint64, math.MaxUint64 - 3} {
		if err := d.WriteBuffer(context.Background(), b, off, []byte{1, 2, 3, 4}); !errors.As(err, &se) {
			t.Fatalf("offset %d: %v", off, err)
		}
	}
	if err := d.ReadBuffer(ctx, b, 60, make([]byte, 5)); !errors.As(err, &se) {
		t.Fatalf("read past end: %v", err)
	}
	if err := d.WriteBuffer(context.Background(), b, 64, nil); err != nil {
		t.Fatalf("empty write at end: %v", err)
	}
	ro, _ := d.NewBuffer(onegpu.BufferDesc{Size: 8, Usage: onegpu.BufferStorage})
	if err := d.WriteBuffer(context.Background(), ro, 0, []byte{1}); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("write without copy-dst: %v", err)
	}
	if err := d.ReadBuffer(ctx, ro, 0, make([]byte, 1)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("read without copy-src: %v", err)
	}
	if _, err := d.NewBuffer(onegpu.BufferDesc{Size: 0, Usage: onegpu.BufferStorage}); !errors.As(err, &se) {
		t.Fatal("zero size")
	}
	if _, err := d.NewBuffer(onegpu.BufferDesc{Size: 4}); !errors.As(err, &se) {
		t.Fatal("no usage")
	}
	_, err = d.NewBuffer(onegpu.BufferDesc{Size: 1 << 50, Usage: onegpu.BufferStorage})
	var ue *onegpu.UnsupportedError
	if !errors.As(err, &ue) || !errors.Is(err, onegpu.ErrLimit) || !errors.Is(err, onegpu.ErrUnsupported) {
		t.Fatalf("oversize: %v", err)
	}
}

func TestCopyAndSubmit(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	a, _ := onegpu.NewTypedBufferFrom(context.Background(), d, []uint32{1, 2, 3, 4, 5, 6, 7, 8})
	c, _ := onegpu.NewTypedBuffer[uint32](d, 8)
	enc, err := d.NewEncoder()
	if err != nil {
		t.Fatal(err)
	}
	if err := enc.CopyBuffer(a.Buffer, 8, c.Buffer, 16, 12); err != nil {
		t.Fatal(err)
	}
	if err := enc.CopyBuffer(a.Buffer, 0, a.Buffer, 8, 16); err == nil {
		t.Fatal("overlapping copy in one buffer must be refused")
	}
	if err := enc.CopyBuffer(a.Buffer, 0, a.Buffer, 16, 16); err != nil {
		t.Fatalf("disjoint copy in one buffer: %v", err)
	}
	if err := enc.CopyBuffer(a.Buffer, 28, c.Buffer, 0, 8); err == nil {
		t.Fatal("source past end")
	}
	if err := d.Submit(context.Background(), enc); err != nil {
		t.Fatal(err)
	}
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("second submit: %v", err)
	}
	got := make([]uint32, 8)
	if err := c.Read(ctx, 0, got); err != nil {
		t.Fatal(err)
	}
	if want := []uint32{0, 0, 0, 0, 3, 4, 5, 0}; !equalU32(got, want) {
		t.Fatalf("got %v want %v", got, want)
	}
	if err := a.Read(ctx, 0, got); err != nil || !equalU32(got, []uint32{1, 2, 3, 4, 1, 2, 3, 4}) {
		t.Fatalf("within-buffer copy: %v %v", got, err)
	}
	other := openCPU(t)
	x, _ := other.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
	enc2, _ := d.NewEncoder()
	var se *onegpu.ShapeError
	if err := enc2.CopyBuffer(x, 0, c.Buffer, 0, 4); !errors.As(err, &se) {
		t.Fatalf("foreign buffer: %v", err)
	}
	if err := other.Submit(context.Background(), enc2); !errors.As(err, &se) {
		t.Fatalf("foreign encoder: %v", err)
	}
}

func equalU32(a, b []uint32) bool {
	if len(a) != len(b) {
		return false
	}
	for i := range a {
		if a[i] != b[i] {
			return false
		}
	}
	return true
}

func typedRoundTrip[T onegpu.Element](t *testing.T, d *onegpu.Device, in []T) {
	t.Helper()
	b, err := onegpu.NewTypedBufferFrom(context.Background(), d, in)
	if err != nil {
		t.Fatal(err)
	}
	if b.Size()%4 != 0 || b.Length() != len(in) {
		t.Fatalf("size %d length %d", b.Size(), b.Length())
	}
	out := make([]T, len(in))
	if err := b.Read(context.Background(), 0, out); err != nil {
		t.Fatal(err)
	}
	for i := range in {
		if out[i] != in[i] {
			t.Fatalf("%T element %d: %v != %v", in[0], i, out[i], in[i])
		}
	}
}

func TestTypedBuffers(t *testing.T) {
	d := openCPU(t)
	typedRoundTrip(t, d, []uint8{1, 2, 3})
	typedRoundTrip(t, d, []int8{-1, 2, -3, 4, 5})
	typedRoundTrip(t, d, []uint16{1, 65535, 3})
	typedRoundTrip(t, d, []int16{-1, 32767, -3})
	typedRoundTrip(t, d, []uint32{1, 4000000000})
	typedRoundTrip(t, d, []int32{-5, 2147483647})
	typedRoundTrip(t, d, []float32{1.5, float32(math.Inf(-1)), -0})
	typedRoundTrip(t, d, []uint64{1, math.MaxUint64})
	typedRoundTrip(t, d, []int64{math.MinInt64, 7})
	typedRoundTrip(t, d, []float64{math.Pi, -1e300})
	b, _ := onegpu.NewTypedBufferFrom(context.Background(), d, []uint32{0x04030201})
	raw := make([]byte, 4)
	_ = d.ReadBuffer(context.Background(), b.Buffer, 0, raw)
	if !bytes.Equal(raw, []byte{1, 2, 3, 4}) {
		t.Fatalf("not little-endian: %v", raw)
	}
	var se *onegpu.ShapeError
	if err := b.Write(context.Background(), 1, []uint32{1}); !errors.As(err, &se) {
		t.Fatalf("typed write past end: %v", err)
	}
	if err := b.Write(context.Background(), -1, []uint32{1}); !errors.As(err, &se) {
		t.Fatalf("negative offset: %v", err)
	}
	if _, err := onegpu.NewTypedBuffer[uint8](d, 0); !errors.As(err, &se) {
		t.Fatal("zero length")
	}
	// Async typed read decodes on completion.
	big, _ := onegpu.NewTypedBufferFrom(context.Background(), d, []int16{9, 8, 7})
	out := make([]int16, 3)
	p, err := big.ReadAsync(0, out)
	if err != nil {
		t.Fatal(err)
	}
	if err := p.Wait(context.Background()); err != nil || out[0] != 9 || out[2] != 7 {
		t.Fatalf("%v %v", out, err)
	}
	if done, err := p.Poll(); !done || err != nil {
		t.Fatal("poll after wait")
	}
}

func TestLoss(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	b, _ := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
	var seen []error
	var errInHandler error
	d.OnLost(func(err error) { seen = append(seen, err); errInHandler = d.Err() })
	d.OnLost(func(error) { panic("a handler's panic must not escape") })
	select {
	case <-d.Done():
		t.Fatal("done before loss")
	default:
	}
	d.SimulateLoss()
	d.SimulateLoss()
	if len(seen) != 1 || errInHandler == nil {
		t.Fatalf("handler calls %d, Err in handler %v", len(seen), errInHandler)
	}
	var le *onegpu.DeviceLostError
	if !errors.As(d.Err(), &le) || le.Reason != onegpu.LostSimulated || !errors.Is(d.Err(), onegpu.ErrDeviceLost) {
		t.Fatalf("Err %v", d.Err())
	}
	<-d.Done()
	calls := map[string]error{
		"write": d.WriteBuffer(context.Background(), b, 0, []byte{1}),
		"read":  d.ReadBuffer(ctx, b, 0, make([]byte, 1)),
		"idle":  d.WaitIdle(ctx),
		"create": func() error {
			_, e := d.NewBuffer(onegpu.BufferDesc{Size: 4, Usage: onegpu.BufferStorage})
			return e
		}(),
		"encoder": func() error { _, e := d.NewEncoder(); return e }(),
	}
	for name, err := range calls {
		if err != d.Err() {
			t.Errorf("%s: %v, want the same error as Err", name, err)
		}
	}
	// A handler added after the loss runs at once.
	late := 0
	d.OnLost(func(error) { late++ })
	if late != 1 {
		t.Fatal("late handler")
	}
	_ = d.Adapter()
	_ = d.Capabilities()
	_ = d.MemoryStats()
	_ = d.TakeValidationMessages()
	if err := b.Close(); err != nil {
		t.Fatal(err)
	}
	if err := d.Close(); err != nil {
		t.Fatal(err)
	}
}

func TestClosedDevice(t *testing.T) {
	d := openCPU(t)
	b, _ := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
	if err := b.Close(); err != nil || b.Close() != nil {
		t.Fatal("buffer close twice")
	}
	if err := d.WriteBuffer(context.Background(), b, 0, []byte{1}); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("write after buffer close: %v", err)
	}
	enc, _ := d.NewEncoder()
	if err := d.Close(); err != nil || d.Close() != nil {
		t.Fatal("device close twice")
	}
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("submit after close: %v", err)
	}
	if _, err := d.NewBuffer(onegpu.BufferDesc{Size: 4, Usage: onegpu.BufferStorage}); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("create after close: %v", err)
	}
}

func TestMemoryStats(t *testing.T) {
	d := openCPU(t)
	base := d.MemoryStats()
	b1, _ := d.NewBuffer(onegpu.BufferDesc{Size: 1000, Usage: onegpu.DefaultComputeUsage})
	b2, _ := d.NewBuffer(onegpu.BufferDesc{Size: 24, Usage: onegpu.DefaultComputeUsage})
	s := d.MemoryStats()
	if s.UsedBytes-base.UsedBytes != 1024 || s.Allocations-base.Allocations != 2 || s.ReservedBytes < s.UsedBytes {
		t.Fatalf("%+v", s)
	}
	_ = b1.Close()
	_ = b2.Close()
	if s := d.MemoryStats(); s != base {
		t.Fatalf("after close %+v want %+v", s, base)
	}
}

func TestAdaptersOrder(t *testing.T) {
	list, err := onegpu.Adapters(context.Background(), onegpu.BackendCPU)
	if err != nil || len(list) != 1 || list[0].Name == "" || list[0].Kind != onegpu.AdapterSoftware {
		t.Fatalf("%+v %v", list, err)
	}
	found := false
	for _, n := range onegpu.Backends() {
		found = found || n == "cpu"
	}
	if !found {
		t.Fatal("cpu backend missing from Backends")
	}
}

func TestConcurrentUse(t *testing.T) {
	d := openCPU(t)
	b, _ := onegpu.NewTypedBuffer[uint32](d, 1024)
	done := make(chan struct{})
	for g := 0; g < 8; g++ {
		go func() {
			defer func() { done <- struct{}{} }()
			in := make([]uint32, 128)
			out := make([]uint32, 128)
			for i := range in {
				in[i] = uint32(g)
			}
			for i := 0; i < 200; i++ {
				if b.Write(context.Background(), g*128, in) != nil || b.Read(context.Background(), g*128, out) != nil || out[0] != uint32(g) {
					t.Error("concurrent use")
					return
				}
			}
		}()
	}
	for g := 0; g < 8; g++ {
		<-done
	}
}

func TestSelected(t *testing.T) {
	t.Setenv("ONEGPU_BACKEND", "CPU")
	if name, err := onegpu.Selected(); name != "cpu" || err != nil {
		t.Fatalf("ONEGPU_BACKEND=CPU: %q %v", name, err)
	}
	// A recognised name is reported even when the backend is not built in (Direct3D 12 off Windows), with the reason.
	t.Setenv("ONEGPU_BACKEND", "d3d12")
	if name, err := onegpu.Selected(); name != "d3d12" || (err == nil) != (runtime.GOOS == "windows" && runtime.GOARCH == "amd64") {
		t.Fatalf("ONEGPU_BACKEND=d3d12: %q %v", name, err)
	}
	// An unrecognised value is an error that names it.
	t.Setenv("ONEGPU_BACKEND", "opengl")
	if name, err := onegpu.Selected(); name != "" || err == nil || !strings.Contains(err.Error(), "opengl") {
		t.Fatalf("ONEGPU_BACKEND=opengl: %q %v", name, err)
	}
	t.Setenv("ONEGPU_BACKEND", "")
	if name, _ := onegpu.Selected(); name == "opengl" || name == "" {
		t.Fatalf("unset: %q", name)
	}
}

// tAdapter selects the adapter a test environment names: a name fragment or one of the words software, discrete and integrated.
func tAdapter(text string) onegpu.Option {
	kinds := map[string]onegpu.AdapterKind{"software": onegpu.AdapterSoftware, "discrete": onegpu.AdapterDiscrete, "integrated": onegpu.AdapterIntegrated}
	return onegpu.WithAdapterFunc(func(a onegpu.AdapterInfo) bool {
		k, isKind := kinds[strings.ToLower(text)]
		return strings.Contains(strings.ToLower(a.Name), strings.ToLower(text)) || isKind && a.Kind == k
	})
}
