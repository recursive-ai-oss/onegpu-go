package kernels_test

import (
	"context"
	"crypto/sha256"
	"encoding/binary"
	"errors"
	"math"
	"os"
	"strings"
	"sync"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// devices opens the CPU backend and, where there are any, the Vulkan, Metal and Direct3D 12 backends (validation on when
// ONEGPU_VALIDATION=1). Direct3D 12 uses the first hardware adapter and WARP on a machine with none; ONEGPU_TEST_ADAPTER picks an
// adapter by name for it and for Vulkan.
func devices(t *testing.T) map[string]*onegpu.Device {
	t.Helper()
	out, _ := openDevices(t)
	return out
}

// openDevices opens one device per available backend. The returned function closes them and checks their
// validation messages; it is also registered with t.Cleanup, and running it twice is harmless. Callers that open
// devices many times inside one test call it as soon as they are done: a driver allows only so many live
// devices per process, and Cleanup alone would hold every one until the test ends.
func openDevices(t *testing.T) (map[string]*onegpu.Device, func()) {
	t.Helper()
	var closers []func()
	var once sync.Once
	closeAll := func() {
		once.Do(func() {
			for _, c := range closers {
				c()
			}
		})
	}
	t.Cleanup(closeAll)
	out := map[string]*onegpu.Device{}
	for _, name := range []string{"cpu", "vulkan", "metal", "d3d12"} {
		opts := []onegpu.Option{onegpu.WithBackend(onegpu.Backend(name)), onegpu.WithValidation(os.Getenv("ONEGPU_VALIDATION") == "1")}
		if a := os.Getenv("ONEGPU_TEST_ADAPTER"); a != "" && name != "cpu" {
			opts = append(opts, kAdapter(a))
		} else if name == "d3d12" {
			hw := false
			list, _ := onegpu.Adapters(context.Background(), onegpu.Backend(name))
			for _, a := range list {
				hw = hw || a.Kind != onegpu.AdapterSoftware
			}
			if len(list) > 0 && !hw {
				opts = append(opts, onegpu.WithAdapterKind(onegpu.AdapterSoftware))
			}
		}
		d, err := onegpu.Open(context.Background(), opts...)
		if err != nil {
			if name == "cpu" {
				t.Fatal(err)
			}
			t.Logf("%s backend not used: %v", name, err)
			continue
		}
		name := name
		closers = append(closers, func() {
			_ = d.Close()
			if msgs := d.TakeValidationMessages(); len(msgs) > 0 {
				t.Errorf("%s: validation messages:\n%s", name, strings.Join(msgs, "\n"))
			}
		})
		out[name] = d
	}
	return out, closeAll
}

func eachDevice(t *testing.T, f func(t *testing.T, d *onegpu.Device)) {
	t.Helper()
	devs, closeAll := openDevices(t)
	defer closeAll()
	for name, d := range devs {
		t.Run(name, func(t *testing.T) { f(t, d) })
	}
}

// rng is a fixed xorshift stream: tests need the same numbers everywhere.
type rng uint32

func (r *rng) next() uint32 {
	x := uint32(*r)
	x ^= x << 13
	x ^= x >> 17
	x ^= x << 5
	*r = rng(x)
	return x
}

func (r *rng) float(scale float32) float32 {
	return float32(float32(float32(r.next()>>8)/8388608-1) * scale)
}

func f16bits(f float32) uint16 {
	// Round to nearest even through float32 bits; the values the tests use stay in the normal range.
	u := math.Float32bits(f)
	s := uint16(u>>16) & 0x8000
	a := u & 0x7FFFFFFF
	if a < 0x38800000 { // below the smallest normal half: flush to zero, the tests never need it
		return s
	}
	e := a>>23 - 112
	m := a & 0x7FFFFF
	q := e<<10 | m>>13
	rem := m & 0x1FFF
	if rem > 0x1000 || rem == 0x1000 && q&1 != 0 {
		q++
	}
	return s | uint16(q)
}

func f16val(h uint16) float32 {
	if h&0x7FFF == 0 {
		return math.Float32frombits(uint32(h&0x8000) << 16)
	}
	e := uint32(h>>10) & 0x1F
	m := uint32(h & 0x3FF)
	return math.Float32frombits(uint32(h&0x8000)<<16 | (e+112)<<23 | m<<13)
}

func bf16bits(f float32) uint16 {
	u := math.Float32bits(f)
	return uint16((u + 0x7FFF + (u>>16)&1) >> 16)
}

func bf16val(h uint16) float32 { return math.Float32frombits(uint32(h) << 16) }

// encode stores floats as t (padded to whole words) and returns the bytes and the values the device will see.
func encode(f []float32, t kernels.Type) ([]byte, []float64) {
	seen := make([]float64, len(f))
	switch t {
	case kernels.Float16, kernels.BFloat16:
		n := len(f) + len(f)%2
		b := make([]byte, 2*n)
		for i, v := range f {
			h, back := f16bits(v), f16val
			if t == kernels.BFloat16 {
				h, back = bf16bits(v), bf16val
			}
			binary.LittleEndian.PutUint16(b[2*i:], h)
			seen[i] = float64(back(h))
		}
		return b, seen
	}
	b := make([]byte, 4*len(f))
	for i, v := range f {
		binary.LittleEndian.PutUint32(b[4*i:], math.Float32bits(v))
		seen[i] = float64(v)
	}
	return b, seen
}

func newBuf(t testing.TB, d *onegpu.Device, data []byte) *onegpu.Buffer {
	t.Helper()
	if len(data) == 0 {
		data = make([]byte, 4)
	}
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(len(data)), Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		t.Fatal(err)
	}
	if err := d.WriteBuffer(context.Background(), b, 0, data); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = b.Close() })
	return b
}

func zeroBuf(t testing.TB, d *onegpu.Device, n int) *onegpu.Buffer {
	return newBuf(t, d, make([]byte, n))
}

func run(t testing.TB, d *onegpu.Device, record func(enc *onegpu.Encoder) error) {
	t.Helper()
	enc, err := d.NewEncoder()
	if err != nil {
		t.Fatal(err)
	}
	if err := record(enc); err != nil {
		t.Fatal(err)
	}
	if err := d.Submit(context.Background(), enc); err != nil {
		t.Fatal(err)
	}
	if err := d.WaitIdle(context.Background()); err != nil {
		t.Fatal(err)
	}
}

func readBytes(t testing.TB, d *onegpu.Device, b *onegpu.Buffer) []byte {
	t.Helper()
	out := make([]byte, b.Size())
	if err := d.ReadBuffer(context.Background(), b, 0, out); err != nil {
		t.Fatal(err)
	}
	return out
}

func readF32(t testing.TB, d *onegpu.Device, b *onegpu.Buffer, n int) []float32 {
	raw := readBytes(t, d, b)
	out := make([]float32, n)
	for i := range out {
		out[i] = math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i:]))
	}
	return out
}

func readI32(t testing.TB, d *onegpu.Device, b *onegpu.Buffer, n int) []int32 {
	raw := readBytes(t, d, b)
	out := make([]int32, n)
	for i := range out {
		out[i] = int32(binary.LittleEndian.Uint32(raw[4*i:]))
	}
	return out
}

// scaledErr is max |got - want| / max |want| (at least 1e-30), the metric the kernel tolerances are stated in.
func scaledErr(got []float32, want []float64) float64 {
	var num, den float64
	for i := range want {
		num = math.Max(num, math.Abs(float64(got[i])-want[i]))
		den = math.Max(den, math.Abs(want[i]))
	}
	return num / math.Max(den, 1e-30)
}

// ---- Gemm ----

type gemmCase struct {
	m, n, k, batch int
	ta, tb         bool
	alpha, beta    float32
	bias           bool
	act            kernels.GemmActivation
	// padA and padB widen the stored rows beyond the matrix, offA and offB start the first matrix late (both in
	// elements); an odd value takes the kernels' element-by-element staging.
	padA, padB, offA, offB int
}

func (c gemmCase) reference(a, b, c0, bias []float64) []float64 {
	out := make([]float64, c.batch*c.m*c.n)
	for bt := 0; bt < c.batch; bt++ {
		for i := 0; i < c.m; i++ {
			for j := 0; j < c.n; j++ {
				var s float64
				for p := 0; p < c.k; p++ {
					var av, bv float64
					if c.ta {
						av = a[bt*c.m*c.k+p*c.m+i]
					} else {
						av = a[bt*c.m*c.k+i*c.k+p]
					}
					if c.tb {
						bv = b[bt*c.k*c.n+j*c.k+p]
					} else {
						bv = b[bt*c.k*c.n+p*c.n+j]
					}
					s += av * bv
				}
				idx := bt*c.m*c.n + i*c.n + j
				v := float64(c.alpha) * s
				if c.beta != 0 {
					v += float64(c.beta) * c0[idx]
				}
				if c.bias {
					v += bias[j]
				}
				switch c.act {
				case kernels.GemmRelu:
					v = math.Max(v, 0)
				case kernels.GemmGeluErf:
					v = v * 0.5 * (1 + math.Erf(v/math.Sqrt2))
				case kernels.GemmGeluTanh:
					v = 0.5 * v * (1 + math.Tanh(0.7978845608028654*(v+0.044715*v*v*v)))
				}
				out[idx] = v
			}
		}
	}
	return out
}

func runGemm(t testing.TB, d *onegpu.Device, elem kernels.Type, mode kernels.Mode, c gemmCase, opts ...kernels.GemmOption) ([]float32, []float64, string) {
	t.Helper()
	r := rng(7)
	mk := func(n int, scale float32) []float32 {
		f := make([]float32, n)
		for i := range f {
			f[i] = r.float(scale)
		}
		return f
	}
	fa, fb, fc, fbias := mk(c.batch*c.m*c.k, 0.5), mk(c.batch*c.k*c.n, 0.5), mk(c.batch*c.m*c.n, 1), mk(c.n, 1)
	// Rounded to the element type first, then laid out with the padding and offset of the case.
	_, av := encode(fa, elem)
	_, bv := encode(fb, elem)
	aRows, aCols, bRows, bCols := c.m, c.k, c.k, c.n
	if c.ta {
		aRows, aCols = c.k, c.m
	}
	if c.tb {
		bRows, bCols = c.n, c.k
	}
	lda, ldb := aCols+c.padA, bCols+c.padB
	strideA, strideB := aRows*lda, bRows*ldb
	lay := func(vals []float64, rows, cols, ld, off, stride int) []float32 {
		st := make([]float32, off+c.batch*stride)
		for bt := 0; bt < c.batch; bt++ {
			for i := 0; i < rows; i++ {
				for j := 0; j < cols; j++ {
					st[off+bt*stride+i*ld+j] = float32(vals[bt*rows*cols+i*cols+j])
				}
			}
		}
		return st
	}
	ab, _ := encode(lay(av, aRows, aCols, lda, c.offA, strideA), elem)
	bb, _ := encode(lay(bv, bRows, bCols, ldb, c.offB, strideB), elem)
	cb, cv := encode(fc, kernels.Float32)
	if c.beta == 0 {
		cb = make([]byte, len(cb))
	}
	biasB, biasV := encode(fbias, kernels.Float32)
	g, err := kernels.NewGemm(d, mode, elem, opts...)
	if err != nil {
		t.Fatal(err)
	}
	defer g.Close()
	a, b, cbuf, biasBuf := newBuf(t, d, ab), newBuf(t, d, bb), newBuf(t, d, cb), newBuf(t, d, biasB)
	p := kernels.NewGemmProblem(c.m, c.n, c.k)
	p.Batch, p.TransposeA, p.TransposeB, p.Alpha, p.Beta = c.batch, c.ta, c.tb, c.alpha, c.beta
	p.Lda, p.Ldb = lda, ldb
	p.StrideA, p.StrideB, p.StrideC = strideA, strideB, c.m*c.n
	var epi kernels.GemmEpilogue
	if c.bias {
		epi.Bias = kernels.Span{Buffer: biasBuf, Type: kernels.Float32}
	}
	epi.Activation = c.act
	run(t, d, func(enc *onegpu.Encoder) error {
		return g.Encode(enc, p, kernels.Span{Buffer: a, Type: elem, Offset: c.offA}, kernels.Span{Buffer: b, Type: elem, Offset: c.offB}, kernels.Span{Buffer: cbuf, Type: kernels.Float32}, epi)
	})
	return readF32(t, d, cbuf, c.batch*c.m*c.n), c.reference(av, bv, cv, biasV), g.Variant()
}

func TestGemmMatchesReference(t *testing.T) {
	cases := []gemmCase{
		{m: 1, n: 1, k: 1, batch: 1, alpha: 1},
		{m: 33, n: 47, k: 29, batch: 1, alpha: 1},
		{m: 70, n: 65, k: 130, batch: 2, ta: true, tb: true, alpha: 0.5, beta: 0.25},
		{m: 64, n: 64, k: 64, batch: 1, alpha: 1, bias: true, act: kernels.GemmGeluTanh},
		{m: 17, n: 130, k: 70, batch: 1, tb: true, alpha: 1, bias: true, act: kernels.GemmRelu},
		// Odd leading dimensions and offsets, with and without transposes.
		{m: 45, n: 51, k: 37, batch: 2, alpha: 1, padA: 1, padB: 3, offA: 1, offB: 5},
		{m: 45, n: 51, k: 37, batch: 1, ta: true, tb: true, alpha: 1, padA: 1, padB: 1, offA: 3, offB: 1},
		{m: 40, n: 52, k: 38, batch: 1, ta: true, alpha: 1, padA: 2, padB: 4, offA: 2, offB: 2},
		{m: 40, n: 52, k: 38, batch: 1, tb: true, alpha: 1, padA: 2, padB: 4, offA: 2, offB: 2},
	}
	tol := map[kernels.Type]float64{kernels.Float32: 1e-5, kernels.Float16: 2e-3, kernels.BFloat16: 8e-3}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16, kernels.BFloat16} {
			for i, c := range cases {
				for _, mode := range []kernels.Mode{kernels.Fast, kernels.Deterministic} {
					got, want, variant := runGemm(t, d, elem, mode, c)
					if e := scaledErr(got, want); e > tol[elem] {
						t.Errorf("%v case %d mode %d (%s): scaled error %.3g > %g", elem, i, mode, variant, e, tol[elem])
					}
				}
			}
		}
	})
}

// The portable kernel is the one Deterministic mode and WithoutMatrixHardware name, whatever the device has.
func TestGemmVariants(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		for _, mode := range []kernels.Mode{kernels.Fast, kernels.Deterministic} {
			g, err := kernels.NewGemm(d, mode, kernels.Float16, kernels.WithoutMatrixHardware())
			if err != nil {
				t.Fatal(err)
			}
			if g.Variant() != "tiled-64x64x16" {
				t.Errorf("mode %d without matrix hardware: %q", mode, g.Variant())
			}
			g.Close()
		}
		g, err := kernels.NewGemm(d, kernels.Deterministic, kernels.Float16)
		if err != nil {
			t.Fatal(err)
		}
		defer g.Close()
		if g.Variant() != "tiled-64x64x16" {
			t.Errorf("deterministic: %q", g.Variant())
		}
		f, err := kernels.NewGemm(d, kernels.Fast, kernels.Float16)
		if err != nil {
			t.Fatal(err)
		}
		defer f.Close()
		hw := len(d.Capabilities().Compute.CooperativeMatrices) > 0
		if !hw && f.Variant() != "tiled-64x64x16" {
			t.Errorf("a device without matrix shapes runs %q", f.Variant())
		}
		t.Logf("fast float16 variant on %s: %s", d.Backend(), f.Variant())
	})
}

func TestGemmDeterministicTwoRunsEqual(t *testing.T) {
	c := gemmCase{m: 100, n: 90, k: 700, batch: 1, alpha: 1, bias: true}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16} {
			var first [sha256.Size]byte
			for run := 0; run < 2; run++ {
				got, _, _ := runGemm(t, d, elem, kernels.Deterministic, c)
				raw := make([]byte, 4*len(got))
				for i, v := range got {
					binary.LittleEndian.PutUint32(raw[4*i:], math.Float32bits(v))
				}
				h := sha256.Sum256(raw)
				if run == 1 && h != first {
					t.Errorf("%v: two deterministic runs differ", elem)
				}
				first = h
			}
		}
	})
}

// ---- Int8Gemm ----

func TestInt8GemmExact(t *testing.T) {
	const m, n, k = 19, 23, 301
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		r := rng(3)
		a, b := make([]byte, m*k), make([]byte, k*n)
		for i := range a {
			a[i] = byte(r.next())
		}
		for i := range b {
			b[i] = byte(r.next())
		}
		for _, mix := range []struct{ at, bt kernels.Type }{{kernels.Int8, kernels.Int8}, {kernels.Uint8, kernels.Int8}, {kernels.Int8, kernels.Uint8}, {kernels.Uint8, kernels.Uint8}} {
			val := func(v byte, t kernels.Type) int64 {
				if t == kernels.Int8 {
					return int64(int8(v))
				}
				return int64(v)
			}
			want := make([]int32, m*n)
			for i := 0; i < m; i++ {
				for j := 0; j < n; j++ {
					var s int64
					for p := 0; p < k; p++ {
						s += val(a[i*k+p], mix.at) * val(b[p*n+j], mix.bt)
					}
					want[i*n+j] = int32(s)
				}
			}
			g, err := kernels.NewInt8Gemm(d)
			if err != nil {
				t.Fatal(err)
			}
			pad := func(x []byte) []byte { return append(append([]byte{}, x...), make([]byte, (4-len(x)%4)%4)...) }
			ab, bb, cb := newBuf(t, d, pad(a)), newBuf(t, d, pad(b)), zeroBuf(t, d, 4*m*n)
			run(t, d, func(enc *onegpu.Encoder) error {
				return g.EncodeInt32(enc, kernels.NewInt8Problem(m, n, k), kernels.Int8Int32Operands{A: kernels.Span{Buffer: ab, Type: mix.at}, B: kernels.Span{Buffer: bb, Type: mix.bt},
					C: kernels.Span{Buffer: cb, Type: kernels.Int32}})
			})
			got := readI32(t, d, cb, m*n)
			for i := range want {
				if got[i] != want[i] {
					t.Fatalf("%v x %v: element %d = %d, want %d", mix.at, mix.bt, i, got[i], want[i])
				}
			}
			g.Close()
		}
	})
}

// ---- Reduce, Softmax, Norm ----

func TestReduceSoftmaxNorm(t *testing.T) {
	const rows, cols = 13, 300
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		r := rng(11)
		f := make([]float32, rows*cols)
		for i := range f {
			f[i] = r.float(4)
		}
		xb, xv := encode(f, kernels.Float32)
		x := newBuf(t, d, xb)
		shape := []int{rows, cols}

		rd, err := kernels.NewReduce(d, kernels.Fast)
		if err != nil {
			t.Fatal(err)
		}
		defer rd.Close()
		for _, c := range []struct {
			op   kernels.ReduceOp
			f    func(acc, v float64) float64
			init float64
			fin  func(acc float64) float64
		}{
			{kernels.ReduceSum, func(a, v float64) float64 { return a + v }, 0, func(a float64) float64 { return a }},
			{kernels.ReduceMean, func(a, v float64) float64 { return a + v }, 0, func(a float64) float64 { return a / cols }},
			{kernels.ReduceMax, math.Max, math.Inf(-1), func(a float64) float64 { return a }},
			{kernels.ReduceSumSquare, func(a, v float64) float64 { return a + v*v }, 0, func(a float64) float64 { return a }},
		} {
			out := zeroBuf(t, d, 4*rows)
			run(t, d, func(enc *onegpu.Encoder) error {
				return rd.Encode(enc, kernels.ReduceProblem{Op: c.op, X: kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: shape}, Axes: []int{1}, Out: kernels.Span{Buffer: out, Type: kernels.Float32}})
			})
			want := make([]float64, rows)
			for i := range want {
				acc := c.init
				for j := 0; j < cols; j++ {
					acc = c.f(acc, xv[i*cols+j])
				}
				want[i] = c.fin(acc)
			}
			if e := scaledErr(readF32(t, d, out, rows), want); e > 1e-5 {
				t.Errorf("reduce op %d: scaled error %.3g", c.op, e)
			}
		}

		sm, err := kernels.NewSoftmax(d, kernels.Fast)
		if err != nil {
			t.Fatal(err)
		}
		defer sm.Close()
		out := zeroBuf(t, d, 4*rows*cols)
		run(t, d, func(enc *onegpu.Encoder) error {
			return sm.Encode(enc, kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: shape}, 1, kernels.Span{Buffer: out, Type: kernels.Float32})
		})
		want := make([]float64, rows*cols)
		for i := 0; i < rows; i++ {
			mx, sum := math.Inf(-1), 0.0
			for j := 0; j < cols; j++ {
				mx = math.Max(mx, xv[i*cols+j])
			}
			for j := 0; j < cols; j++ {
				sum += math.Exp(xv[i*cols+j] - mx)
			}
			for j := 0; j < cols; j++ {
				want[i*cols+j] = math.Exp(xv[i*cols+j]-mx) / sum
			}
		}
		if e := scaledErr(readF32(t, d, out, rows*cols), want); e > 1e-5 {
			t.Errorf("softmax: scaled error %.3g", e)
		}

		nm, err := kernels.NewNorm(d, kernels.Fast)
		if err != nil {
			t.Fatal(err)
		}
		defer nm.Close()
		sc := make([]float32, cols)
		for i := range sc {
			sc[i] = r.float(1)
		}
		scb, scv := encode(sc, kernels.Float32)
		scale := newBuf(t, d, scb)
		for _, rms := range []bool{false, true} {
			out := zeroBuf(t, d, 4*rows*cols)
			run(t, d, func(enc *onegpu.Encoder) error {
				kind := kernels.NormLayer
				if rms {
					kind = kernels.NormRMS
				}
				return nm.Encode(enc, kernels.NormProblem{Kind: kind, Rows: rows, Length: cols, Eps: 1e-5},
					kernels.NormOperands{X: kernels.Span{Buffer: x, Type: kernels.Float32}, Scale: kernels.Span{Buffer: scale, Type: kernels.Float32}, Out: kernels.Span{Buffer: out, Type: kernels.Float32}})
			})
			want := make([]float64, rows*cols)
			for i := 0; i < rows; i++ {
				var mean, ss float64
				if !rms {
					for j := 0; j < cols; j++ {
						mean += xv[i*cols+j]
					}
					mean /= cols
				}
				for j := 0; j < cols; j++ {
					v := xv[i*cols+j] - mean
					ss += v * v
				}
				inv := 1 / math.Sqrt(ss/cols+float64(float32(1e-5)))
				for j := 0; j < cols; j++ {
					want[i*cols+j] = (xv[i*cols+j] - mean) * inv * scv[j]
				}
			}
			if e := scaledErr(readF32(t, d, out, rows*cols), want); e > 1e-5 {
				t.Errorf("norm rms=%v: scaled error %.3g", rms, e)
			}
		}
	})
}

// ---- Elementwise, Transpose, Layout ----

func TestElementwiseTransposeLayout(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		r := rng(5)
		af, bf := make([]float32, 4*33), make([]float32, 33)
		for i := range af {
			af[i] = r.float(2)
		}
		for i := range bf {
			bf[i] = r.float(2)
		}
		ab, av := encode(af, kernels.Float32)
		bb, bv := encode(bf, kernels.Float32)
		a, b := newBuf(t, d, ab), newBuf(t, d, bb)

		ew, err := kernels.NewElementwise(d)
		if err != nil {
			t.Fatal(err)
		}
		defer ew.Close()
		out := zeroBuf(t, d, 4*4*33)
		run(t, d, func(enc *onegpu.Encoder) error {
			return ew.Binary(enc, kernels.BinaryProblem{Op: kernels.BinaryAdd, A: kernels.Tensor{Buffer: a, Type: kernels.Float32, Shape: []int{4, 33}},
				B: kernels.Tensor{Buffer: b, Type: kernels.Float32, Shape: []int{33}}, Out: kernels.Span{Buffer: out, Type: kernels.Float32}})
		})
		got := readF32(t, d, out, 4*33)
		for i := range got {
			// A float32 sum is correctly rounded; the float64 sum of two float32 values rounds once more to the same result.
			if want := float32(av[i] + bv[i%33]); got[i] != want {
				t.Fatalf("broadcast add element %d = %v, want %v", i, got[i], want)
			}
		}

		tr, err := kernels.NewTranspose(d)
		if err != nil {
			t.Fatal(err)
		}
		defer tr.Close()
		tout := zeroBuf(t, d, 4*4*33)
		run(t, d, func(enc *onegpu.Encoder) error {
			return tr.Permute(enc, kernels.Tensor{Buffer: a, Type: kernels.Float32, Shape: []int{4, 33}}, []int{1, 0}, kernels.Span{Buffer: tout, Type: kernels.Float32})
		})
		tg := readF32(t, d, tout, 4*33)
		for i := 0; i < 4; i++ {
			for j := 0; j < 33; j++ {
				if tg[j*4+i] != float32(av[i*33+j]) {
					t.Fatalf("transpose (%d,%d) = %v", i, j, tg[j*4+i])
				}
			}
		}

		ly, err := kernels.NewLayout(d)
		if err != nil {
			t.Fatal(err)
		}
		defer ly.Close()
		sout := zeroBuf(t, d, 4*2*10)
		run(t, d, func(enc *onegpu.Encoder) error {
			return ly.Slice(enc, kernels.Tensor{Buffer: a, Type: kernels.Float32, Shape: []int{4, 33}}, kernels.SliceProblem{Starts: []int64{1, 3}, Ends: []int64{3, 13}, Axes: []int{0, 1}}, kernels.Span{Buffer: sout, Type: kernels.Float32})
		})
		sg := readF32(t, d, sout, 20)
		for i := 0; i < 2; i++ {
			for j := 0; j < 10; j++ {
				if sg[i*10+j] != float32(av[(i+1)*33+j+3]) {
					t.Fatalf("slice (%d,%d) = %v", i, j, sg[i*10+j])
				}
			}
		}
		eout := zeroBuf(t, d, 4*3*33)
		run(t, d, func(enc *onegpu.Encoder) error {
			return ly.Expand(enc, kernels.Tensor{Buffer: b, Type: kernels.Float32, Shape: []int{33}}, []int{3, 33}, kernels.Span{Buffer: eout, Type: kernels.Float32})
		})
		eg := readF32(t, d, eout, 3*33)
		for i := range eg {
			if eg[i] != float32(bv[i%33]) {
				t.Fatalf("expand element %d", i)
			}
		}
	})
}

func TestIntegerEdgeSemantics(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		ik, err := kernels.NewInteger(d)
		if err != nil {
			t.Fatal(err)
		}
		defer ik.Close()
		a := []int32{math.MinInt32, math.MinInt32, 7, -7, 0, math.MaxInt32, 5, -5}
		b := []int32{-1, 0, 0, 3, -1, -1, -3, 2}
		raw := func(v []int32) []byte {
			o := make([]byte, 4*len(v))
			for i, x := range v {
				binary.LittleEndian.PutUint32(o[4*i:], uint32(x))
			}
			return o
		}
		ab, bb := newBuf(t, d, raw(a)), newBuf(t, d, raw(b))
		div := func(x, y int32) int32 {
			if y == 0 {
				return 0
			}
			if x == math.MinInt32 && y == -1 {
				return x
			}
			return x / y
		}
		mod := func(x, y int32) int32 { // the divisor's sign
			if y == 0 || y == -1 {
				return 0
			}
			m := x % y
			if m != 0 && (m < 0) != (y < 0) {
				m += y
			}
			return m
		}
		for _, c := range []struct {
			op   kernels.IntegerOp
			want func(x, y int32) int32
		}{
			{kernels.IntAdd, func(x, y int32) int32 { return x + y }},
			{kernels.IntMul, func(x, y int32) int32 { return x * y }},
			{kernels.IntDiv, div},
			{kernels.IntMod, mod},
		} {
			out := zeroBuf(t, d, 4*len(a))
			run(t, d, func(enc *onegpu.Encoder) error {
				return ik.Binary(enc, c.op, kernels.Tensor{Buffer: ab, Type: kernels.Int32, Shape: []int{8}}, kernels.Tensor{Buffer: bb, Type: kernels.Int32, Shape: []int{8}},
					kernels.Span{Buffer: out, Type: kernels.Int32})
			})
			got := readI32(t, d, out, len(a))
			for i := range a {
				if w := c.want(a[i], b[i]); got[i] != w {
					t.Errorf("op %d: %d, %d -> %d, want %d", c.op, a[i], b[i], got[i], w)
				}
			}
		}
	})
}

// RangeFloat is start + i*delta as two separately rounded float32 operations on every backend: a driver that contracts the pair
// into one fused multiply-add gives a different last bit (0.1 + 9*0.3 is 2.8000002 fused and 2.8 rounded twice).
func TestRangeFloatRoundsTwice(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		ik, err := kernels.NewInteger(d)
		if err != nil {
			t.Fatal(err)
		}
		defer ik.Close()
		const n = 1000
		start, delta := float32(0.1), float32(0.3)
		out := zeroBuf(t, d, 4*n)
		run(t, d, func(enc *onegpu.Encoder) error {
			return ik.RangeFloat(enc, kernels.Span{Buffer: out, Type: kernels.Float32}, n, start, delta)
		})
		got := readF32(t, d, out, n)
		for i := range got {
			p := float32(float32(i) * delta)
			if want := float32(p + start); math.Float32bits(got[i]) != math.Float32bits(want) {
				t.Fatalf("element %d: %v (%#x), want %v (%#x)", i, got[i], math.Float32bits(got[i]), want, math.Float32bits(want))
			}
		}
	})
}

// ---- errors, bind groups ----

// A bad call is a *onegpu.ShapeError that names the operation and records no pass.
func TestBadCallsRecordNothing(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		small := zeroBuf(t, d, 16)
		sp := kernels.Span{Buffer: small, Type: kernels.Float32}
		g, err := kernels.NewGemm(d, kernels.Fast, kernels.Float32)
		if err != nil {
			t.Fatal(err)
		}
		defer g.Close()
		rd, _ := kernels.NewReduce(d, kernels.Fast)
		defer rd.Close()
		cases := []struct {
			op   string
			call func(enc *onegpu.Encoder) error
		}{
			{"Gemm", func(enc *onegpu.Encoder) error {
				return g.Encode(enc, kernels.NewGemmProblem(16, 16, 16), sp, sp, sp, kernels.GemmEpilogue{})
			}},
			{"Gemm", func(enc *onegpu.Encoder) error {
				return g.Encode(enc, kernels.NewGemmProblem(-1, 4, 4), sp, sp, sp, kernels.GemmEpilogue{})
			}},
			{"Reduce", func(enc *onegpu.Encoder) error {
				return rd.Encode(enc, kernels.ReduceProblem{Op: kernels.ReduceSum, X: kernels.Tensor{Buffer: small, Type: kernels.Float32, Shape: []int{2, 2}}, Axes: []int{2}, Out: sp})
			}},
		}
		for _, c := range cases {
			enc, err := d.NewEncoder()
			if err != nil {
				t.Fatal(err)
			}
			err = c.call(enc)
			var se *onegpu.ShapeError
			if !errors.As(err, &se) || se.Op != c.op || !errors.Is(err, onegpu.ErrGPU) {
				t.Errorf("%s: got %v", c.op, err)
			}
			if enc.Stats().ComputePasses != 0 {
				t.Errorf("%s recorded %d passes", c.op, enc.Stats().ComputePasses)
			}
		}
	})
}

// Repeating a call with the same buffers builds no new bind group.
func TestBindGroupsAreCached(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		ew, err := kernels.NewElementwise(d)
		if err != nil {
			t.Fatal(err)
		}
		defer ew.Close()
		x, y := zeroBuf(t, d, 64), zeroBuf(t, d, 64)
		for i := 0; i < 3; i++ {
			run(t, d, func(enc *onegpu.Encoder) error {
				return ew.Unary(enc, kernels.UnaryProblem{Op: kernels.UnaryNeg, X: kernels.Span{Buffer: x, Type: kernels.Float32}, Y: kernels.Span{Buffer: y, Type: kernels.Float32}, Count: 16})
			})
		}
		if n := ew.Bindings().Created(); n != 1 {
			t.Errorf("three identical calls built %d bind groups", n)
		}
		ew.ReleaseBindings()
		run(t, d, func(enc *onegpu.Encoder) error {
			return ew.Unary(enc, kernels.UnaryProblem{Op: kernels.UnaryNeg, X: kernels.Span{Buffer: x, Type: kernels.Float32}, Y: kernels.Span{Buffer: y, Type: kernels.Float32}, Count: 16})
		})
		if n := ew.Bindings().Created(); n != 2 {
			t.Errorf("after ReleaseBindings the next call built %d groups in all", n)
		}
	})
}

func TestPaddedLengthAndRangeLength(t *testing.T) {
	for _, c := range []struct {
		t    kernels.Type
		n, w int
	}{{kernels.Float16, 3, 4}, {kernels.Bool, 5, 8}, {kernels.Int8, 4, 4}, {kernels.Float32, 3, 3}} {
		if got, err := kernels.PaddedLength(c.t, c.n); err != nil || got != c.w {
			t.Errorf("PaddedLength(%v, %d) = %d, %v; want %d", c.t, c.n, got, err, c.w)
		}
	}
	if _, err := kernels.PaddedLength(kernels.Float16, -1); err == nil {
		t.Error("PaddedLength accepted a negative length")
	}
	if n, err := kernels.RangeLengthInt(0, 10, 3); err != nil || n != 4 {
		t.Errorf("RangeLengthInt(0,10,3) = %d, %v", n, err)
	}
	if _, err := kernels.RangeLengthInt(0, 10, 0); err == nil {
		t.Error("a zero delta was accepted")
	}
}

// kAdapter selects the adapter a test environment names: a name fragment or one of the words software, discrete and integrated.
func kAdapter(text string) onegpu.Option {
	kinds := map[string]onegpu.AdapterKind{"software": onegpu.AdapterSoftware, "discrete": onegpu.AdapterDiscrete, "integrated": onegpu.AdapterIntegrated}
	return onegpu.WithAdapterFunc(func(a onegpu.AdapterInfo) bool {
		k, isKind := kinds[strings.ToLower(text)]
		return strings.Contains(strings.ToLower(a.Name), strings.ToLower(text)) || isKind && a.Kind == k
	})
}
