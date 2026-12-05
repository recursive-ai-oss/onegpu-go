package kernels_test

import (
	"context"
	"encoding/binary"
	"os"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// benchDevice opens the GPU backend ONEGPU_TEST_BACKEND names (default "vulkan"; "metal" on a Mac) on the adapter
// ONEGPU_TEST_ADAPTER names, else the platform's choice; the CPU backend interprets shaders and its numbers say nothing
// about a kernel, so benchmarks skip without a GPU device.
func benchDevice(b *testing.B) *onegpu.Device {
	b.Helper()
	backend := os.Getenv("ONEGPU_TEST_BACKEND")
	if backend == "" {
		backend = "vulkan"
	}
	opts := []onegpu.Option{onegpu.WithBackend(onegpu.Backend(backend))}
	if a := os.Getenv("ONEGPU_TEST_ADAPTER"); a != "" {
		opts = append(opts, kAdapter(a))
	}
	d, err := onegpu.Open(context.Background(), opts...)
	if err != nil {
		b.Skipf("no %s device: %v", backend, err)
	}
	b.Cleanup(func() { _ = d.Close() })
	return d
}

// timeRuns records the same encoder-built work reps times per submission and reports time per call. reps is chosen from a
// first single run so a submission lasts a few milliseconds: short kernels are then timed by the device, not by the cost of
// submitting and waiting (the published reference numbers are GPU time or batches of calls the same way).
func timeRuns(b *testing.B, d *onegpu.Device, flops float64, record func(enc *onegpu.Encoder) error) {
	b.Helper()
	ctx := context.Background()
	once := func(reps int) time.Duration {
		start := time.Now()
		enc, err := d.NewEncoder()
		if err != nil {
			b.Fatal(err)
		}
		for range reps {
			if err := record(enc); err != nil {
				b.Fatal(err)
			}
		}
		if err := d.Submit(context.Background(), enc); err != nil {
			b.Fatal(err)
		}
		if err := d.WaitIdle(ctx); err != nil {
			b.Fatal(err)
		}
		return time.Since(start)
	}
	once(1) // pipelines and bind groups are built outside the timing
	t1 := once(1)
	reps := 1
	if t1 < 3*time.Millisecond {
		reps = min(200, int(3*time.Millisecond/max(t1, time.Microsecond))+1)
	}
	once(reps)
	b.ReportAllocs()
	var total time.Duration
	calls := 0
	for b.Loop() {
		total += once(reps)
		calls += reps
	}
	if calls > 0 {
		per := total.Seconds() / float64(calls)
		b.ReportMetric(per*1e6, "us/call")
		if flops > 0 {
			b.ReportMetric(flops/per/1e9, "GFLOP/s")
		}
	}
}

// noiseBuf returns a buffer of n elements of type elem with pseudo-random finite values of magnitude near a quarter, so
// timing sees realistic operand bit patterns (matrix units draw less power on zeros).
func noiseBuf(b testing.TB, d *onegpu.Device, elem kernels.Type, n int, seed uint32) *onegpu.Buffer {
	b.Helper()
	data := make([]byte, elem.Size()*n)
	x := seed*2654435761 + 1
	next := func() uint32 {
		x ^= x << 13
		x ^= x >> 17
		x ^= x << 5
		return x
	}
	for i := 0; i < n; i++ {
		r := next()
		switch elem {
		case kernels.Float16:
			binary.LittleEndian.PutUint16(data[2*i:], uint16(r&0x83FF|0x3400))
		case kernels.BFloat16:
			binary.LittleEndian.PutUint16(data[2*i:], uint16(r&0x807F|0x3E80))
		default:
			binary.LittleEndian.PutUint32(data[4*i:], r&0x807FFFFF|0x3E800000)
		}
	}
	return newBuf(b, d, data)
}

func benchGemm(b *testing.B, elem kernels.Type, size int, mode kernels.Mode, opts ...kernels.GemmOption) {
	d := benchDevice(b)
	// Correctness first: a small product against the float64 reference with the family the benchmark times.
	small := gemmCase{m: 70, n: 66, k: 130, batch: 1, alpha: 1}
	got, want, variant := runGemm(b, d, elem, mode, small, opts...)
	tol := map[kernels.Type]float64{kernels.Float32: 1e-5, kernels.Float16: 2e-3, kernels.BFloat16: 8e-3}[elem]
	if e := scaledErr(got, want); e > tol {
		b.Fatalf("%s: scaled error %.3g before timing", variant, e)
	}
	g, err := kernels.NewGemm(d, mode, elem, opts...)
	if err != nil {
		b.Fatal(err)
	}
	defer g.Close()
	a, bb, c := noiseBuf(b, d, elem, size*size, 1), noiseBuf(b, d, elem, size*size, 2), zeroBuf(b, d, 4*size*size)
	p := kernels.NewGemmProblem(size, size, size)
	b.Logf("variant %s on %s", g.Variant(), d.Adapter().Name)
	timeRuns(b, d, p.Flops(), func(enc *onegpu.Encoder) error {
		return g.Encode(enc, p, sp(a, elem, 0), sp(bb, elem, 0), sp(c, kernels.Float32, 0), kernels.GemmEpilogue{})
	})
}

func BenchmarkGemmF32_1024(b *testing.B)  { benchGemm(b, kernels.Float32, 1024, kernels.Fast) }
func BenchmarkGemmF32_4096(b *testing.B)  { benchGemm(b, kernels.Float32, 4096, kernels.Fast) }
func BenchmarkGemmF16_1024(b *testing.B)  { benchGemm(b, kernels.Float16, 1024, kernels.Fast) }
func BenchmarkGemmF16_2048(b *testing.B)  { benchGemm(b, kernels.Float16, 2048, kernels.Fast) }
func BenchmarkGemmF16_4096(b *testing.B)  { benchGemm(b, kernels.Float16, 4096, kernels.Fast) }
func BenchmarkGemmBF16_1024(b *testing.B) { benchGemm(b, kernels.BFloat16, 1024, kernels.Fast) }
func BenchmarkGemmBF16_2048(b *testing.B) { benchGemm(b, kernels.BFloat16, 2048, kernels.Fast) }
func BenchmarkGemmBF16_4096(b *testing.B) { benchGemm(b, kernels.BFloat16, 4096, kernels.Fast) }
func BenchmarkGemmF16Portable_1024(b *testing.B) {
	benchGemm(b, kernels.Float16, 1024, kernels.Fast, kernels.WithoutMatrixHardware())
}
func BenchmarkGemmF16Portable_4096(b *testing.B) {
	benchGemm(b, kernels.Float16, 4096, kernels.Fast, kernels.WithoutMatrixHardware())
}

func BenchmarkInt8Gemm_1024(b *testing.B) {
	d := benchDevice(b)
	const n = 1024
	g, err := kernels.NewInt8Gemm(d)
	if err != nil {
		b.Fatal(err)
	}
	defer g.Close()
	a, bb, c := zeroBuf(b, d, n*n), zeroBuf(b, d, n*n), zeroBuf(b, d, 4*n*n)
	p := kernels.NewInt8Problem(n, n, n)
	timeRuns(b, d, 2*float64(n)*n*n, func(enc *onegpu.Encoder) error {
		return g.EncodeInt32(enc, p, kernels.Int8Int32Operands{A: kernels.Span{Buffer: a, Type: kernels.Int8}, B: kernels.Span{Buffer: bb, Type: kernels.Int8}, C: kernels.Span{Buffer: c, Type: kernels.Int32}})
	})
}

func BenchmarkSoftmaxRows(b *testing.B) {
	d := benchDevice(b)
	const rows, cols = 8192, 1024
	s, err := kernels.NewSoftmax(d, kernels.Fast)
	if err != nil {
		b.Fatal(err)
	}
	defer s.Close()
	x, y := zeroBuf(b, d, 4*rows*cols), zeroBuf(b, d, 4*rows*cols)
	timeRuns(b, d, 0, func(enc *onegpu.Encoder) error {
		return s.Encode(enc, kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: []int{rows, cols}}, 1, kernels.Span{Buffer: y, Type: kernels.Float32})
	})
	b.ReportMetric(float64(8*rows*cols)/(float64(b.Elapsed().Nanoseconds())/float64(b.N)), "GB/s")
}

func BenchmarkReduce16M(b *testing.B) {
	d := benchDevice(b)
	const n = 16 << 20
	r, err := kernels.NewReduce(d, kernels.Fast)
	if err != nil {
		b.Fatal(err)
	}
	defer r.Close()
	x, y := zeroBuf(b, d, 4*n), zeroBuf(b, d, 4)
	timeRuns(b, d, 0, func(enc *onegpu.Encoder) error {
		return r.Encode(enc, kernels.ReduceProblem{Op: kernels.ReduceSum, X: kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: []int{n}}, Axes: []int{0}, Out: kernels.Span{Buffer: y, Type: kernels.Float32}})
	})
	b.ReportMetric(float64(4*n)/(float64(b.Elapsed().Nanoseconds())/float64(b.N)), "GB/s")
}

// A ResNet-50 3x3 layer (256 channels, 14 x 14, batch 1), float32.
func BenchmarkConv3x3_256x14x14(b *testing.B) {
	d := benchDevice(b)
	p := kernels.NewConvProblem(1, 256, 14, 14, 256, 3, 3)
	p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 1, 1, 1, 1
	x, w, y := zeroBuf(b, d, 4*256*14*14), zeroBuf(b, d, 4*256*256*9), zeroBuf(b, d, 4*256*14*14)
	c, err := kernels.NewConv(d)
	if err != nil {
		b.Fatal(err)
	}
	defer c.Close()
	g, _ := p.Geometry()
	args := kernels.ConvArgs{X: sp(x, kernels.Float32, 0), W: sp(w, kernels.Float32, 0), Y: sp(y, kernels.Float32, 0)}
	timeRuns(b, d, g.Flops, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args) })
}

// Gather 65536 rows of 768 floats from a 30522-row table (an embedding lookup).
func BenchmarkGatherEmbedding(b *testing.B) {
	d := benchDevice(b)
	const rows, width, count = 30522, 768, 4096
	table, out := zeroBuf(b, d, 4*rows*width), zeroBuf(b, d, 4*count*width)
	idx := make([]byte, 4*count)
	for i := 0; i < count; i++ {
		binary.LittleEndian.PutUint32(idx[4*i:], uint32(i*7%rows))
	}
	ib := newBuf(b, d, idx)
	g, err := kernels.NewGather(d)
	if err != nil {
		b.Fatal(err)
	}
	defer g.Close()
	data := kernels.Tensor{Buffer: table, Type: kernels.Float32, Shape: []int{rows, width}}
	timeRuns(b, d, 0, func(enc *onegpu.Encoder) error {
		return g.EncodeAxis(enc, kernels.GatherProblem{Data: data, Indices: sp(ib, kernels.Int32, 0), Count: count}, sp(out, kernels.Float32, 0), nil)
	})
	b.SetBytes(int64(4 * count * width))
}

func BenchmarkScatterAdd1M(b *testing.B) {
	d := benchDevice(b)
	const n, m = 1 << 20, 1 << 10
	data, out, upd := zeroBuf(b, d, 4*m), zeroBuf(b, d, 4*m), zeroBuf(b, d, 4*n)
	idx := make([]byte, 4*n)
	for i := 0; i < n; i++ {
		binary.LittleEndian.PutUint32(idx[4*i:], uint32(i%m))
	}
	ib := newBuf(b, d, idx)
	s, err := kernels.NewScatter(d)
	if err != nil {
		b.Fatal(err)
	}
	defer s.Close()
	timeRuns(b, d, 0, func(enc *onegpu.Encoder) error {
		return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float32, Shape: []int{m}}, Indices: kernels.Tensor{Buffer: ib, Type: kernels.Int32, Shape: []int{n}},
			Updates: sp(upd, kernels.Float32, 0), Reduction: kernels.ScatterAdd}, sp(out, kernels.Float32, 0), nil)
	})
}

// BenchmarkDeviceInfo logs which device the benchmarks ran on (backend, adapter, graphics API version) so a bench run
// can record it; it times nothing.
func BenchmarkDeviceInfo(b *testing.B) {
	d := benchDevice(b)
	a := d.Adapter()
	b.Logf("device: backend=%s adapter=%q kind=%v api=%s", d.Backend(), a.Name, a.Kind, a.APIVersion)
	for b.Loop() {
	}
}
