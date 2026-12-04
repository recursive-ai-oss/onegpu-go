package kernels_test

import (
	"context"
	"os"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// benchDevice opens the Vulkan backend (the adapter ONEGPU_TEST_ADAPTER names, else the platform's choice); the CPU
// backend interprets shaders and its numbers say nothing about a kernel, so benchmarks skip without a Vulkan device.
func benchDevice(b *testing.B) *onegpu.Device {
	b.Helper()
	opts := []onegpu.Option{onegpu.WithBackend("vulkan")}
	if a := os.Getenv("ONEGPU_TEST_ADAPTER"); a != "" {
		opts = append(opts, onegpu.WithAdapter(a))
	}
	d, err := onegpu.Open(context.Background(), opts...)
	if err != nil {
		b.Skipf("no Vulkan device: %v", err)
	}
	b.Cleanup(func() { _ = d.Close() })
	return d
}

// timeRuns records the same encoder-built work reps times per submission and reports time per submission.
func timeRuns(b *testing.B, d *onegpu.Device, flops float64, record func(enc *onegpu.Encoder) error) {
	b.Helper()
	ctx := context.Background()
	once := func() {
		enc, err := d.NewEncoder()
		if err != nil {
			b.Fatal(err)
		}
		if err := record(enc); err != nil {
			b.Fatal(err)
		}
		if err := d.Submit(enc); err != nil {
			b.Fatal(err)
		}
		if err := d.WaitIdle(ctx); err != nil {
			b.Fatal(err)
		}
	}
	once() // pipelines and bind groups are built outside the timing
	b.ReportAllocs()
	start := time.Now()
	for b.Loop() {
		once()
	}
	if flops > 0 && b.N > 0 {
		b.ReportMetric(flops*float64(b.N)/time.Since(start).Seconds()/1e9, "GFLOP/s")
	}
}

func benchGemm(b *testing.B, elem kernels.Type, size int, mode kernels.Mode, opts ...kernels.Option) {
	d := benchDevice(b)
	// Correctness first: a small product against the float64 reference with the family the benchmark times.
	small := gemmCase{m: 70, n: 66, k: 130, batch: 1, alpha: 1}
	got, want, variant := runGemm(b, d, elem, mode, small, opts...)
	tol := map[kernels.Type]float64{kernels.Float32: 1e-5, kernels.Float16: 2e-3, kernels.BFloat16: 8e-3}[elem]
	if e := scaledErr(got, want); e > tol {
		b.Fatalf("%s: scaled error %.3g before timing", variant, e)
	}
	g, err := kernels.NewGemm(d, elem, mode, opts...)
	if err != nil {
		b.Fatal(err)
	}
	defer g.Close()
	sz := elem.Size()
	a, bb, c := zeroBuf(b, d, sz*size*size), zeroBuf(b, d, sz*size*size), zeroBuf(b, d, 4*size*size)
	p := kernels.NewGemmProblem(size, size, size)
	b.Logf("variant %s on %s", g.Variant(), d.Adapter().Name)
	timeRuns(b, d, p.Flops(), func(enc *onegpu.Encoder) error { return g.Encode(enc, p, a, bb, c, kernels.GemmEpilogue{}) })
}

func BenchmarkGemmF32_1024(b *testing.B) { benchGemm(b, kernels.Float32, 1024, kernels.Fast) }
func BenchmarkGemmF32_4096(b *testing.B) { benchGemm(b, kernels.Float32, 4096, kernels.Fast) }
func BenchmarkGemmF16_1024(b *testing.B) { benchGemm(b, kernels.Float16, 1024, kernels.Fast) }
func BenchmarkGemmF16_4096(b *testing.B) { benchGemm(b, kernels.Float16, 4096, kernels.Fast) }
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
		return g.EncodeInt32(enc, p, kernels.Span{Buffer: a, Type: kernels.Int8}, kernels.Span{Buffer: bb, Type: kernels.Int8}, kernels.Span{Buffer: c, Type: kernels.Int32}, nil, nil, nil)
	})
}

func BenchmarkSoftmaxRows(b *testing.B) {
	d := benchDevice(b)
	const rows, cols = 8192, 1024
	s, err := kernels.NewSoftmax(d)
	if err != nil {
		b.Fatal(err)
	}
	defer s.Close()
	x, y := zeroBuf(b, d, 4*rows*cols), zeroBuf(b, d, 4*rows*cols)
	timeRuns(b, d, 0, func(enc *onegpu.Encoder) error {
		return s.Encode(enc, kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: []int{rows, cols}}, 1, kernels.Span{Buffer: y, Type: kernels.Float32}, false, kernels.Fast)
	})
	b.ReportMetric(float64(8*rows*cols)/(float64(b.Elapsed().Nanoseconds())/float64(b.N)), "GB/s")
}

func BenchmarkReduce16M(b *testing.B) {
	d := benchDevice(b)
	const n = 16 << 20
	r, err := kernels.NewReduce(d)
	if err != nil {
		b.Fatal(err)
	}
	defer r.Close()
	x, y := zeroBuf(b, d, 4*n), zeroBuf(b, d, 4)
	timeRuns(b, d, 0, func(enc *onegpu.Encoder) error {
		return r.Reduce(enc, kernels.ReduceSum, kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: []int{n}}, []int{0}, kernels.Span{Buffer: y, Type: kernels.Float32}, nil, kernels.Fast)
	})
	b.ReportMetric(float64(4*n)/(float64(b.Elapsed().Nanoseconds())/float64(b.N)), "GB/s")
}
