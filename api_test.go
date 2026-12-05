package onegpu_test

import (
	"context"
	"errors"
	"os"
	"strings"
	"sync"
	"testing"
	"time"

	"recursiveai.org/go/oneshader"

	"recursiveai.org/go/onegpu"
)

// Dispatch records a pass per call; a failed call records nothing and leaves the encoder usable.
func TestEncoderDispatchAndStats(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	data, err := onegpu.NewTypedBufferFrom(ctx, d, []uint32{1, 2, 3, 4})
	must(t, err)
	k, err := d.NewKernel(exampleCompute(doubleSrc))
	must(t, err)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, data.Buffer))
	must(t, err)

	enc, _ := d.NewEncoder()
	var se *onegpu.ShapeError
	if err := enc.Dispatch(nil, [3]uint32{1, 1, 1}, g); !errors.As(err, &se) {
		t.Fatalf("nil kernel: %v", err)
	}
	if err := enc.Dispatch(k, [3]uint32{1, 1, 1}, nil); !errors.As(err, &se) {
		t.Fatalf("nil bind group: %v", err)
	}
	if err := enc.Dispatch(k, [3]uint32{1, 1, 1}); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("a dispatch with no bind group for set 0: %v", err)
	}
	if s := enc.Stats(); s != (onegpu.EncoderStats{}) {
		t.Fatalf("failed calls recorded %+v", s)
	}
	must(t, enc.Dispatch(k, [3]uint32{1, 1, 1}, g))
	indirect, err := onegpu.NewTypedBufferFrom(ctx, d, []uint32{1, 1, 1}, onegpu.WithBufferUsage(onegpu.BufferIndirect|onegpu.BufferCopyDst))
	must(t, err)
	must(t, enc.DispatchIndirect(k, indirect.Buffer, 0, g))
	if s := enc.Stats(); s.ComputePasses != 2 || s.Dispatches != 2 || s.Draws != 0 || s.RenderPasses != 0 {
		t.Fatalf("stats %+v", s)
	}
	must(t, d.Submit(ctx, enc))
	got, err := onegpu.ReadAs[uint32](ctx, data.Buffer, 0, 4)
	must(t, err)
	if got[0] != 4 || got[3] != 16 {
		t.Fatalf("two doublings: %v", got)
	}
	if enc.Stats().Dispatches != 2 {
		t.Fatal("Stats must work after Submit")
	}
}

func TestRunRecordError(t *testing.T) {
	d := openCPU(t)
	boom := errors.New("boom")
	if err := d.Run(context.Background(), func(*onegpu.Encoder) error { return boom }); !errors.Is(err, boom) {
		t.Fatalf("Run: %v", err)
	}
	if err := d.Run(context.Background(), func(*onegpu.Encoder) error { return nil }); err != nil {
		t.Fatalf("an empty recording: %v", err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	cancel()
	if err := d.Run(ctx, func(*onegpu.Encoder) error { return nil }); !errors.Is(err, context.Canceled) {
		t.Fatalf("a done context: %v", err)
	}
}

func TestReadAs(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	b, err := onegpu.NewTypedBufferFrom(ctx, d, []float32{1.5, 2.5, 3.5, 4.5})
	must(t, err)
	got, err := onegpu.ReadAs[float32](ctx, b.Buffer, 4, 2)
	if err != nil || len(got) != 2 || got[0] != 2.5 || got[1] != 3.5 {
		t.Fatalf("%v %v", got, err)
	}
	if got, err := onegpu.ReadAs[float32](ctx, b.Buffer, 0, 0); err != nil || len(got) != 0 {
		t.Fatalf("zero elements: %v %v", got, err)
	}
	var se *onegpu.ShapeError
	for name, call := range map[string]func() error{
		"too many":      func() error { _, err := onegpu.ReadAs[float32](ctx, b.Buffer, 0, 5); return err },
		"past the end":  func() error { _, err := onegpu.ReadAs[float32](ctx, b.Buffer, 8, 3); return err },
		"negative":      func() error { _, err := onegpu.ReadAs[float32](ctx, b.Buffer, 0, -1); return err },
		"nil buffer":    func() error { _, err := onegpu.ReadAs[float32](ctx, nil, 0, 1); return err },
		"huge count":    func() error { _, err := onegpu.ReadAs[uint64](ctx, b.Buffer, 0, 1<<60); return err },
		"wrong element": func() error { _, err := onegpu.ReadAs[float64](ctx, b.Buffer, 0, 3); return err },
	} {
		if err := call(); !errors.As(err, &se) {
			t.Errorf("%s: %v", name, err)
		}
	}
}

func TestNewTypedBufferFromContext(t *testing.T) {
	d := openCPU(t)
	ctx, cancel := context.WithCancel(context.Background())
	cancel()
	if _, err := onegpu.NewTypedBufferFrom(ctx, d, []uint32{1}); !errors.Is(err, context.Canceled) {
		t.Fatalf("a done context: %v", err)
	}
}

func TestPendingDone(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	b, err := onegpu.NewTypedBufferFrom(ctx, d, []uint32{7, 8})
	must(t, err)
	dst := make([]byte, 8)
	p, err := d.ReadBufferAsync(b.Buffer, 0, dst)
	must(t, err)
	select {
	case <-p.Done():
	case <-time.After(5 * time.Second):
		t.Fatal("Done never closed")
	}
	if ok, err := p.Poll(); !ok || err != nil {
		t.Fatalf("Poll after Done: %v %v", ok, err)
	}
	empty, err := d.ReadBufferAsync(b.Buffer, 0, nil)
	must(t, err)
	select {
	case <-empty.Done():
	default:
		t.Fatal("an empty read's Done is closed already")
	}
}

// Many goroutines work on a device while another closes it: every call either succeeds or fails with a typed error,
// Close returns, and nothing is left running (the race detector watches the rest).
func TestDeviceCloseConcurrent(t *testing.T) {
	for _, b := range []onegpu.Backend{onegpu.BackendCPU, onegpu.BackendVulkan, onegpu.BackendMetal, onegpu.BackendD3D12} {
		t.Run(string(b), func(t *testing.T) { deviceCloseConcurrent(t, b) })
	}
}

func deviceCloseConcurrent(t *testing.T, backend onegpu.Backend) {
	for round := 0; round < 20; round++ {
		ctx := context.Background()
		d, err := onegpu.Open(ctx, onegpu.WithBackend(backend), onegpu.WithValidation(os.Getenv("ONEGPU_VALIDATION") == "1"))
		if err != nil {
			t.Skipf("no %s device: %v", backend, err)
		}
		b, err := d.NewBuffer(onegpu.BufferDesc{Size: 64, Usage: onegpu.DefaultComputeUsage})
		must(t, err)
		var wg sync.WaitGroup
		start := make(chan struct{})
		bad := make(chan error, 64)
		for g := 0; g < 6; g++ {
			wg.Add(1)
			go func() {
				defer wg.Done()
				<-start
				for i := 0; i < 200; i++ {
					buf := make([]byte, 64)
					for _, err := range []error{
						d.WriteBuffer(ctx, b, 0, buf),
						d.ReadBuffer(ctx, b, 0, buf),
						func() error {
							x, err := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
							if x != nil {
								_ = x.Close()
							}
							return err
						}(),
						d.WaitIdle(ctx),
					} {
						if err != nil && !errors.Is(err, onegpu.ErrMisuse) {
							bad <- err
							return
						}
					}
					if errors.Is(d.WaitIdle(ctx), onegpu.ErrMisuse) {
						return
					}
				}
			}()
		}
		wg.Add(2)
		for c := 0; c < 2; c++ {
			go func() {
				defer wg.Done()
				<-start
				time.Sleep(time.Duration(round) * 50 * time.Microsecond)
				if err := d.Close(); err != nil {
					bad <- err
				}
			}()
		}
		close(start)
		wg.Wait()
		close(bad)
		for err := range bad {
			t.Fatalf("round %d: %v", round, err)
		}
		if err := d.WaitIdle(ctx); !errors.Is(err, onegpu.ErrMisuse) {
			t.Fatalf("a call after Close: %v", err)
		}
		// Objects still open when the device closes are reported as leaks, each backend in its own words ("leaked
		// objects" from Vulkan's layers, "leaked at device close" from the Metal and D3D12 backends); this test leaves
		// some open on purpose.
		for _, m := range d.TakeValidationMessages() {
			if !strings.Contains(m, "leaked objects") && !strings.HasPrefix(m, "WARNING: leaked at device close: buffer") && !strings.HasPrefix(m, "Vk") && !strings.Contains(m, "VUID-vkDestroyDevice-device-05137") {
				t.Fatalf("validation message: %s", m)
			}
		}
	}
}

// A loss handler may close the device, also when the loss was found inside a call.
func TestOnLostMayClose(t *testing.T) {
	d, err := onegpu.Open(context.Background(), onegpu.WithBackend(onegpu.BackendCPU))
	must(t, err)
	closed := make(chan error, 1)
	d.OnLost(func(error) { closed <- d.Close() })
	d.SimulateLoss()
	select {
	case err := <-closed:
		if err != nil {
			t.Fatalf("Close from the handler: %v", err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the handler never ran or Close deadlocked")
	}
}

// A pipeline made without a layout or vertex buffers derives them from the shaders, owns them and closes them with itself.
func TestRenderPipelineDerivesLayout(t *testing.T) {
	d := rdDevice(t)
	vs, ps := rdShader(t, rdColorSrc, "vs", oneshader.StageVertex), rdShader(t, rdColorSrc, "ps", oneshader.StagePixel)
	pl, err := d.NewRenderPipeline(vs, ps, []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm}}, onegpu.WithPipelineLabel("tri"))
	must(t, err)
	if pl.Label() != "tri" || pl.Layout() == nil {
		t.Fatalf("label %q layout %v", pl.Label(), pl.Layout())
	}
	lay := pl.Layout()
	must(t, pl.Close())
	if _, err := d.NewBindGroup(lay, 0); !errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("the layout the pipeline made is closed with it: %v", err)
	}
	if _, err := d.NewRenderPipeline(nil, ps, nil); !errors.Is(err, onegpu.ErrInvalid) {
		t.Fatalf("nil vertex shader: %v", err)
	}
	// The same through the description: nil Layout and VertexBuffers.
	vm, _ := d.NewShaderModule(vs)
	defer vm.Close()
	pm, _ := d.NewShaderModule(ps)
	defer pm.Close()
	p2, err := d.NewGraphicsPipeline(onegpu.GraphicsPipelineDesc{Vertex: vm, Pixel: pm, Colors: []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm}}})
	must(t, err)
	must(t, p2.Close())
	// A layout the caller gives stays theirs.
	ld, _ := onegpu.LayoutOf([]onegpu.Shader{vs, ps}, onegpu.LayoutOptions{})
	own, _ := d.NewPipelineLayout(ld)
	defer own.Close()
	p3, err := d.NewRenderPipeline(vs, ps, []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm}}, onegpu.WithPipelineLayout(own))
	must(t, err)
	must(t, p3.Close())
	if _, err := d.NewBindGroup(own, 0); errors.Is(err, onegpu.ErrMisuse) {
		t.Fatalf("closing the pipeline closed the caller's layout: %v", err)
	}
}
