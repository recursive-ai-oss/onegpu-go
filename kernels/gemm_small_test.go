package kernels_test

import (
	"crypto/sha256"
	"encoding/binary"
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// Small products: a grid too small for the device gets its k split into ranges, and a float32 product of at most four
// rows has a kernel of its own. The cases cover both, every layout option, and the edges of the shapes that choose them.
var gemmSmallCases = []gemmCase{
	// split k: small grids over a long k, ragged k, batches, transposes, offsets, epilogues
	{m: 128, n: 768, k: 768, batch: 1, alpha: 1},
	{m: 128, n: 96, k: 777, batch: 1, alpha: 1, beta: 0.5, bias: true, act: kernels.GemmGeluErf},
	{m: 70, n: 65, k: 3000, batch: 3, alpha: 0.5, ta: true, tb: true},
	{m: 33, n: 200, k: 129, batch: 2, alpha: 1, padA: 3, padB: 1, offA: 1, offB: 3, bias: true, act: kernels.GemmRelu},
	{m: 5, n: 7, k: 512, batch: 1, alpha: 1}, // five rows: the tile, split
	// few rows: B stored K x N and N x K, every row count, ragged n and k, epilogues, batches, odd layouts
	{m: 1, n: 768, k: 768, batch: 1, alpha: 1},
	{m: 1, n: 9000, k: 100, batch: 1, alpha: 1}, // wide kernel (32 columns)
	{m: 2, n: 51, k: 37, batch: 1, alpha: 1, bias: true},
	{m: 3, n: 51, k: 1000, batch: 2, alpha: 2, beta: 0.5, act: kernels.GemmRelu},
	{m: 4, n: 130, k: 33, batch: 1, alpha: 1, tb: true, bias: true, act: kernels.GemmGeluTanh},
	{m: 1, n: 1000, k: 3000, batch: 1, alpha: 1, tb: true},
	{m: 3, n: 45, k: 31, batch: 3, alpha: 1, tb: true, padA: 5, padB: 3, offA: 1, offB: 7, beta: 0.25},
	{m: 4, n: 9100, k: 64, batch: 1, alpha: 1, padA: 1, padB: 1, offA: 1, offB: 1},
	{m: 2, n: 3, k: 1, batch: 1, alpha: 1},
	{m: 2, n: 2000, k: 300, batch: 2, alpha: 1, bias: true}, // 16-column groups
}

// skipOnCPU reports whether a short run leaves the case out on the CPU backend, which interprets every kernel: the
// shapes that choose the Vulkan variants cost far more there than the code they exercise is worth. The CPU backend runs
// one tile kernel whatever the shape, so the cheap cases keep covering its ragged, batched, transposed and epilogue edges.
func skipOnCPU(d *onegpu.Device, c gemmCase) bool {
	return testing.Short() && d.Backend() == "cpu" && int64(c.m)*int64(c.n)*int64(c.k)*int64(c.batch) > 1<<19
}

func TestGemmSmallProducts(t *testing.T) {
	tol := map[kernels.Type]float64{kernels.Float32: 1e-5, kernels.Float16: 2e-3, kernels.BFloat16: 8e-3}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16, kernels.BFloat16} {
			for i, c := range gemmSmallCases {
				if skipOnCPU(d, c) {
					continue
				}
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

// Both small-product paths fix their summation order from the shape: two runs agree bit for bit, and Fast and
// Deterministic mode give the same bits on Vulkan, where the float32 kernels are the same.
func TestGemmSmallProductsRepeat(t *testing.T) {
	hash := func(v []float32) [sha256.Size]byte {
		raw := make([]byte, 4*len(v))
		for i, x := range v {
			binary.LittleEndian.PutUint32(raw[4*i:], math.Float32bits(x))
		}
		return sha256.Sum256(raw)
	}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		for i, c := range gemmSmallCases {
			if skipOnCPU(d, c) {
				continue
			}
			a, _, _ := runGemm(t, d, kernels.Float32, kernels.Deterministic, c)
			b, _, _ := runGemm(t, d, kernels.Float32, kernels.Deterministic, c)
			f, _, _ := runGemm(t, d, kernels.Float32, kernels.Fast, c)
			if hash(a) != hash(b) {
				t.Errorf("case %d: two deterministic runs differ", i)
			}
			if d.Backend() == "vulkan" && hash(a) != hash(f) {
				t.Errorf("case %d: fast and deterministic differ", i)
			}
		}
	})
}
