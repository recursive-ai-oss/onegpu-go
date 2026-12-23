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
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.BufferStorage | onegpu.BufferCopyDst | onegpu.BufferCopySrc})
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

	if err := d.WriteBuffer(done, b, 0, []byte{1, 2, 3, 4}); !errors.Is(err, context.Canceled) {
		t.Fatalf("WriteBuffer with a done context: %v", err)
	}
	if err := d.WriteTexture(done, tex, rect(0, 0, 0, 0, 2, 2), make([]byte, 16)); !errors.Is(err, context.Canceled) {
		t.Fatalf("WriteTexture with a done context: %v", err)
	}
	enc, _ := d.NewEncoder()
	if err := d.Submit(done, enc); !errors.Is(err, context.Canceled) {
		t.Fatalf("Submit with a done context: %v", err)
	}
	// The refused write left the buffer untouched and the refused submission left the encoder reusable.
	got := make([]byte, 4)
	if err := d.ReadBuffer(live, b, 0, got); err != nil || got[0] != 0 {
		t.Fatalf("buffer after a refused write: %v %v", got, err)
	}
	if enc.Submitted() {
		t.Fatal("a refused Submit marked the encoder submitted")
	}

	if err := d.WriteBuffer(live, b, 0, []byte{1, 2, 3, 4}); err != nil {
		t.Fatal(err)
	}
	if err := d.WriteTexture(live, tex, rect(0, 0, 0, 0, 2, 2), make([]byte, 16)); err != nil {
		t.Fatal(err)
	}
	if err := d.Submit(live, enc); err != nil {
		t.Fatal(err)
	}
	if err := d.ReadBuffer(live, b, 0, got); err != nil || got[3] != 4 {
		t.Fatalf("buffer after WriteBuffer: %v %v", got, err)
	}
}

// surfaceBackend wraps the CPU backend with a swapchain whose Acquire records the timeout it was given and reports a
// skipped frame, which is all Acquire needs.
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

func (*fakeSwapchain) Format() driver.Format  { return driver.FormatBgra8Unorm }
func (*fakeSwapchain) Size() (uint32, uint32) { return 4, 4 }
func (*fakeSwapchain) ImageCount() int        { return 2 }
func (*fakeSwapchain) Resize(uint32, uint32)  {}
func (*fakeSwapchain) Present() error         { return nil }
func (*fakeSwapchain) Close() error           { return nil }
func (s *fakeSwapchain) Acquire(timeout time.Duration) (driver.Texture, driver.AcquireStatus, error) {
	lastAcquireTimeout.Store(int64(timeout))
	return nil, driver.AcquireSkipped, nil
}

func TestAcquireWithContext(t *testing.T) {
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
	sc, err := d.NewSwapchain(onegpu.SurfaceFromX11(onegpu.X11Window{Display: 1, Window: 1}), onegpu.SwapchainDesc{Width: 4, Height: 4})
	if err != nil {
		t.Fatal(err)
	}
	defer sc.Close()

	// No deadline: the swapchain's own timeout applies and a skipped frame stays a skipped frame.
	tex, err := sc.Acquire(context.Background())
	if tex != nil || !errors.Is(err, onegpu.ErrFrameSkipped) {
		t.Fatalf("Acquire without deadline: %v %v", tex, err)
	}
	// A done context is refused before the platform is asked.
	done, cancel := context.WithCancel(context.Background())
	cancel()
	if _, err := sc.Acquire(done); !errors.Is(err, context.Canceled) {
		t.Fatalf("Acquire with a done context: %v", err)
	}
	// A deadline shortens the wait, and a frame skipped after the deadline is the context's error.
	short, stop := context.WithTimeout(context.Background(), 20*time.Millisecond)
	defer stop()
	time.Sleep(30 * time.Millisecond)
	if _, err := sc.Acquire(short); !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("Acquire past the deadline: %v", err)
	}
	// The deadline counts even before the context's own timer has canceled it.
	if _, err := sc.Acquire(overdue{context.Background()}); !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("Acquire past a deadline not yet canceled: %v", err)
	}
	long, stop2 := context.WithTimeout(context.Background(), 500*time.Millisecond)
	defer stop2()
	if _, err := sc.Acquire(long); err != nil && !errors.Is(err, onegpu.ErrFrameSkipped) {
		t.Fatal(err)
	}
	if got := lastAcquireTimeout.Load(); got <= 0 || time.Duration(got) > 500*time.Millisecond {
		t.Fatalf("the platform was given a wait of %v; want at most the 500ms deadline", time.Duration(got))
	}
}

// overdue is a context whose deadline has passed and whose Err is still nil.
type overdue struct{ context.Context }

func (overdue) Deadline() (time.Time, bool) { return time.Now().Add(-time.Millisecond), true }

// slowBackend wraps the CPU backend. Its Write waits until the context ends (as the Vulkan backend's does when staging
// memory is full) and its reads finish only when the test lets them.
type slowBackend struct{ driver.Backend }

func (slowBackend) Name() string { return "slowfake" }

func (b slowBackend) Open(ctx context.Context, o driver.OpenOptions) (driver.Device, error) {
	d, err := b.Backend.Open(ctx, o)
	if err != nil {
		return nil, err
	}
	sd := &slowDevice{Device: d, release: make(chan struct{})}
	lastSlow.Store(sd)
	return sd, nil
}

var lastSlow atomic.Pointer[slowDevice]

type slowDevice struct {
	driver.Device
	release   chan struct{}
	waitedCtx atomic.Bool
}

// The texture half of the interface, delegated to the CPU device the fake wraps.
func (d *slowDevice) CreateTexture(desc driver.TextureDesc) (driver.Texture, error) {
	return d.Device.(driver.TextureDevice).CreateTexture(desc)
}
func (d *slowDevice) CreateSampler(desc driver.SamplerDesc) (driver.Sampler, error) {
	return d.Device.(driver.TextureDevice).CreateSampler(desc)
}
func (d *slowDevice) WriteTexture(dst driver.Texture, r driver.TextureRegion, data []byte) error {
	<-d.release
	return nil
}
func (d *slowDevice) ReadTexture(src driver.Texture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	return d.Read(nil, 0, into)
}

func (d *slowDevice) Write(driver.Buffer, uint64, []byte) error {
	<-d.release // the plain call has no context: it waits for the test
	return nil
}

func (d *slowDevice) WriteContext(ctx context.Context, dst driver.Buffer, off uint64, data []byte) error {
	d.waitedCtx.Store(true)
	select {
	case <-ctx.Done():
		return ctx.Err()
	case <-d.release:
		return d.Device.Write(dst, off, data)
	}
}

func (d *slowDevice) WriteTextureContext(ctx context.Context, dst driver.Texture, r driver.TextureRegion, data []byte) error {
	<-ctx.Done()
	return ctx.Err()
}

type slowRead struct {
	done chan struct{}
	err  error
}

func (r *slowRead) Done() <-chan struct{} { return r.done }
func (r *slowRead) Err() error            { return r.err }

// Read finishes when the test releases it, and then writes into the slice it was given, as a GPU readback does.
func (d *slowDevice) Read(src driver.Buffer, off uint64, into []byte) (driver.Pending, error) {
	r := &slowRead{done: make(chan struct{})}
	go func() {
		<-d.release
		for i := range into {
			into[i] = 0xEE
		}
		close(r.done)
	}()
	return r, nil
}

func openSlow(t *testing.T) (*onegpu.Device, *slowDevice) {
	t.Helper()
	cpu, ok := driver.Lookup("cpu")
	if !ok {
		t.Fatal("no cpu backend")
	}
	driver.Register(slowBackend{cpu})
	d, err := onegpu.Open(context.Background(), onegpu.WithBackend("slowfake"))
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = d.Close() })
	return d, lastSlow.Load()
}

func TestWriteContextEndsBackendWait(t *testing.T) {
	d, sd := openSlow(t)
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	res := make(chan error, 1)
	go func() { res <- d.WriteBuffer(ctx, b, 0, []byte{1, 2, 3, 4}) }()
	for !sd.waitedCtx.Load() {
		time.Sleep(time.Millisecond)
	}
	cancel()
	select {
	case err := <-res:
		if !errors.Is(err, context.Canceled) {
			t.Fatalf("got %v, want context.Canceled", err)
		}
		if errors.Is(err, onegpu.ErrGPU) {
			t.Fatalf("a context error was turned into a library error: %v", err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the cancelled write did not return")
	}
	if d.Err() != nil {
		t.Fatalf("the device was lost by a cancelled write: %v", d.Err())
	}
	// Still usable: a write whose context stays alive goes through once the backend lets it.
	close(sd.release)
	if err := d.WriteBuffer(context.Background(), b, 0, []byte{9}); err != nil {
		t.Fatal(err)
	}
	tex, err := d.NewTexture(onegpu.Texture2D(1, 1, onegpu.FormatRgba8Unorm, onegpu.TextureCopyDst))
	if err != nil {
		t.Fatal(err)
	}
	ctx2, cancel2 := context.WithTimeout(context.Background(), 20*time.Millisecond)
	defer cancel2()
	if err := d.WriteTexture(ctx2, tex, rect(0, 0, 0, 0, 1, 1), make([]byte, 4)); !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("WriteTexture: %v", err)
	}
}

// A blocking read that ctx ended must not write into the caller's slice later: the caller may have reused it.
func TestReadBufferCancelledNeverTouchesDestination(t *testing.T) {
	d, sd := openSlow(t)
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Millisecond)
	defer cancel()
	dst := make([]byte, 16)
	if err := d.ReadBuffer(ctx, b, 0, dst); !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("ReadBuffer: %v", err)
	}
	for i := range dst {
		dst[i] = 0x11 // the caller goes back to using its slice
	}
	close(sd.release) // now the read finishes
	time.Sleep(50 * time.Millisecond)
	for i, v := range dst {
		if v != 0x11 {
			t.Fatalf("dst[%d] = %#x: the abandoned read wrote into the caller's slice", i, v)
		}
	}
	// A read that completes in time still delivers its bytes.
	got := make([]byte, 16)
	ctx2, cancel2 := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel2()
	if err := d.ReadBuffer(ctx2, b, 0, got); err != nil || got[0] != 0xEE {
		t.Fatalf("ReadBuffer after release: %v %x", err, got[:1])
	}
}
