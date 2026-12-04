package onegpu_test

import (
	"context"
	"errors"
	"sync/atomic"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/driver"
)

func TestContextTwinsRefuseDoneContext(t *testing.T) {
	d := openCPU(t)
	b, err := d.CreateBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.UsageStorage | onegpu.UsageCopyDst | onegpu.UsageCopySrc})
	if err != nil {
		t.Fatal(err)
	}
	tex, err := d.NewTexture(onegpu.Texture2D(2, 2, onegpu.FormatRgba8Unorm, onegpu.TextureCopyDst|onegpu.TextureCopySrc))
	if err != nil {
		t.Fatal(err)
	}
	live := context.Background()
	done, cancel := context.WithCancel(live)
	cancel()

	if err := d.WriteBufferContext(done, b, 0, []byte{1, 2, 3, 4}); !errors.Is(err, context.Canceled) {
		t.Fatalf("WriteBufferContext with a done context: %v", err)
	}
	if err := d.WriteTextureContext(done, tex, onegpu.Rect(0, 0, 0, 0, 2, 2), make([]byte, 16)); !errors.Is(err, context.Canceled) {
		t.Fatalf("WriteTextureContext with a done context: %v", err)
	}
	enc, _ := d.NewEncoder()
	if err := d.SubmitContext(done, enc); !errors.Is(err, context.Canceled) {
		t.Fatalf("SubmitContext with a done context: %v", err)
	}
	// The refused write left the buffer untouched and the refused submission left the encoder reusable.
	got := make([]byte, 4)
	if err := d.ReadBuffer(live, b, 0, got); err != nil || got[0] != 0 {
		t.Fatalf("buffer after a refused write: %v %v", got, err)
	}
	if enc.Submitted() {
		t.Fatal("a refused SubmitContext marked the encoder submitted")
	}

	if err := d.WriteBufferContext(live, b, 0, []byte{1, 2, 3, 4}); err != nil {
		t.Fatal(err)
	}
	if err := d.WriteTextureContext(live, tex, onegpu.Rect(0, 0, 0, 0, 2, 2), make([]byte, 16)); err != nil {
		t.Fatal(err)
	}
	if err := d.SubmitContext(live, enc); err != nil {
		t.Fatal(err)
	}
	if err := d.ReadBuffer(live, b, 0, got); err != nil || got[3] != 4 {
		t.Fatalf("buffer after WriteBufferContext: %v %v", got, err)
	}
}

// surfaceBackend wraps the CPU backend with a swapchain whose Acquire records the timeout it was given and reports a
// skipped frame, which is all AcquireContext needs.
type surfaceBackend struct{ driver.Backend }

func (surfaceBackend) Name() string { return "surfacefake" }

func (b surfaceBackend) Open(ctx context.Context, o driver.OpenOptions) (driver.Device, error) {
	d, err := b.Backend.Open(ctx, o)
	if err != nil {
		return nil, err
	}
	return &surfaceDevice{Device: d}, nil
}

type surfaceDevice struct {
	driver.Device
	sc *fakeSwapchain
}

func (d *surfaceDevice) CreateSwapchain(driver.SwapchainDesc) (driver.Swapchain, error) {
	d.sc = &fakeSwapchain{}
	return d.sc, nil
}

var lastAcquireTimeout atomic.Int64

type fakeSwapchain struct{}

func (*fakeSwapchain) Format() driver.Format  { return driver.Bgra8Unorm }
func (*fakeSwapchain) Size() (uint32, uint32) { return 4, 4 }
func (*fakeSwapchain) ImageCount() int        { return 2 }
func (*fakeSwapchain) Resize(uint32, uint32)  {}
func (*fakeSwapchain) Present() error         { return nil }
func (*fakeSwapchain) Close() error           { return nil }
func (s *fakeSwapchain) Acquire(timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	lastAcquireTimeout.Store(int64(timeout))
	return nil, driver.AcquireSkipped, nil
}

func TestAcquireContext(t *testing.T) {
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
	sc, err := d.CreateSwapchain(onegpu.SurfaceFromX11(onegpu.X11Window{Display: 1, Window: 1}), onegpu.SwapchainDesc{Width: 4, Height: 4})
	if err != nil {
		t.Fatal(err)
	}
	defer sc.Close()

	// No deadline: the swapchain's own timeout applies and a skipped frame stays a skipped frame.
	tex, st, err := sc.AcquireContext(context.Background())
	if tex != nil || st != onegpu.AcquireSkipped || err != nil {
		t.Fatalf("AcquireContext without deadline: %v %v %v", tex, st, err)
	}
	// A done context is refused before the platform is asked.
	done, cancel := context.WithCancel(context.Background())
	cancel()
	if _, _, err := sc.AcquireContext(done); !errors.Is(err, context.Canceled) {
		t.Fatalf("AcquireContext with a done context: %v", err)
	}
	// A deadline shortens the wait, and a frame skipped after the deadline is the context's error.
	short, stop := context.WithTimeout(context.Background(), 20*time.Millisecond)
	defer stop()
	time.Sleep(30 * time.Millisecond)
	if _, _, err := sc.AcquireContext(short); !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("AcquireContext past the deadline: %v", err)
	}
	long, stop2 := context.WithTimeout(context.Background(), 500*time.Millisecond)
	defer stop2()
	if _, _, err := sc.AcquireContext(long); err != nil {
		t.Fatal(err)
	}
	if got := lastAcquireTimeout.Load(); got <= 0 || time.Duration(got) > 500*time.Millisecond {
		t.Fatalf("the platform was given a wait of %v; want at most the 500ms deadline", time.Duration(got))
	}
}
