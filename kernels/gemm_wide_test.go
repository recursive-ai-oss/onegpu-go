package kernels_test

import (
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// Products with enough tiles take the 128 x 128 matrix kernel on Vulkan. These shapes have ragged edges in every
// direction, transposes, odd and even leading dimensions and offsets (word-wide and element-wise staging), a batch, an
// epilogue and a k that is not a multiple of the step, each checked whole against the float64 reference.
func TestGemmWideTileMatchesReference(t *testing.T) {
	cases := []gemmCase{
		{m: 1290, n: 1310, k: 70, batch: 1, alpha: 0.5, beta: 0.25, bias: true, act: kernels.GemmGeluTanh},
		{m: 1160, n: 1200, k: 37, batch: 1, ta: true, tb: true, alpha: 1, padA: 1, padB: 1, offA: 3, offB: 1},
		{m: 1100, n: 1100, k: 33, batch: 2, ta: true, alpha: 1, padA: 2, padB: 4, offA: 2, offB: 2},
		{m: 1200, n: 1160, k: 130, batch: 1, tb: true, alpha: 1, bias: true, act: kernels.GemmRelu, padA: 2, padB: 2, offA: 2, offB: 2},
		{m: 1280, n: 1280, k: 64, batch: 1, alpha: 1},
	}
	tol := map[kernels.Type]float64{kernels.Float16: 2e-3, kernels.BFloat16: 8e-3}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		if testing.Short() && d.Backend() == "cpu" {
			t.Skip("large products are for GPU devices")
		}
		for _, elem := range []kernels.Type{kernels.Float16, kernels.BFloat16} {
			g, err := kernels.NewGemm(d, kernels.Fast, elem)
			if err != nil {
				t.Fatal(err)
			}
			variant := g.Variant()
			g.Close()
			if d.Backend() != "vulkan" || variant != "cooperative-matrix" {
				t.Skipf("%v: no matrix hardware on %s (%s)", elem, d.Backend(), variant)
			}
			for i, c := range cases {
				got, want, _ := runGemm(t, d, elem, kernels.Fast, c)
				if e := scaledErr(got, want); e > tol[elem] {
					t.Errorf("%v case %d: scaled error %.3g > %g", elem, i, e, tol[elem])
				}
			}
		}
	})
}
