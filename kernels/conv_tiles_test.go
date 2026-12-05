package kernels_test

import (
	"encoding/binary"
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// Convolutions big enough for every tile shape of the Vulkan implicit GEMM (the tile follows the workgroup count), with
// padding, stride, groups, dilation, bias, residual and an activation, in float32 and float16, against a float64
// reference. The float16 run reads back the stored halves, so odd element offsets and neighbouring workgroups sharing a
// word are covered.
func TestConvTileShapes(t *testing.T) {
	cases := []struct {
		name string
		p    kernels.ConvProblem
	}{
		{"1x1-wide", kernels.NewConvProblem(4, 64, 24, 24, 80, 1, 1)},
		{"3x3-big", func() kernels.ConvProblem {
			p := kernels.NewConvProblem(2, 40, 33, 31, 70, 3, 3)
			p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 1, 1, 1, 1
			return p
		}()},
		{"3x3-stride2-odd", func() kernels.ConvProblem {
			p := kernels.NewConvProblem(1, 30, 15, 15, 33, 3, 3)
			p.StrideH, p.StrideW, p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 2, 2, 1, 1, 1, 1
			return p
		}()},
		{"grouped-dilated", func() kernels.ConvProblem {
			p := kernels.NewConvProblem(2, 24, 17, 13, 36, 3, 2)
			p.Groups, p.DilationH, p.DilationW, p.PadTop, p.PadLeft = 3, 2, 3, 2, 1
			return p
		}()},
		{"split-k", func() kernels.ConvProblem {
			p := kernels.NewConvProblem(1, 200, 7, 7, 40, 3, 3)
			p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 1, 1, 1, 1
			return p
		}()},
		{"split-k-1x1-odd-plane", kernels.NewConvProblem(2, 600, 3, 5, 48, 1, 1)},
		{"small-pixels", kernels.NewConvProblem(1, 70, 7, 7, 300, 1, 1)},
	}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		if testing.Short() && d.Backend() == "cpu" {
			t.Skip("the CPU backend runs these shapes slowly")
		}
		for _, tc := range cases {
			for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16} {
				p := tc.p
				p.Activation = kernels.Activation{Op: kernels.UnaryRelu}
				g, err := p.Geometry()
				if err != nil {
					t.Fatal(err)
				}
				cg := p.InChannels / p.Groups
				nx, nw := p.Batch*p.InChannels*p.Height*p.Width, p.OutChannels*cg*p.KernelHeight*p.KernelWidth
				ny := p.Batch * p.OutChannels * g.OutHeight * g.OutWidth
				x, w := randFloats(21, nx, 1), randFloats(22, nw, 0.3)
				bias, res := randFloats(23, p.OutChannels, 1), randFloats(24, ny, 1)
				if elem == kernels.Float16 {
					for _, s := range [][]float32{x, w, bias, res} {
						for i := range s {
							s[i] = f16val(f16bits(s[i]))
						}
					}
				}
				want := refConv(x, w, p.Batch, p.InChannels, p.Height, p.Width, p.OutChannels, p.KernelHeight, p.KernelWidth, p.StrideH, p.StrideW, p.DilationH, p.DilationW, g.PadTop, g.PadLeft, p.Groups, g.OutHeight, g.OutWidth)
				plane := g.OutHeight * g.OutWidth
				for i := range want {
					want[i] = math.Max(want[i]+float64(bias[i/plane%p.OutChannels])+float64(res[i]), 0)
				}
				enc := func(v []float32) []byte {
					if elem == kernels.Float32 {
						return floatBytes(v...)
					}
					b := make([]byte, 2*(len(v)+len(v)%2))
					for i, f := range v {
						binary.LittleEndian.PutUint16(b[2*i:], f16bits(f))
					}
					return b
				}
				bx, bw, bb, br := newBuf(t, d, enc(x)), newBuf(t, d, enc(w)), newBuf(t, d, enc(bias)), newBuf(t, d, enc(res))
				by := zeroBuf(t, d, elem.Size()*(ny+ny%2))
				c, err := kernels.NewConv(d)
				if err != nil {
					t.Fatal(err)
				}
				args := kernels.ConvArgs{X: sp(bx, elem, 0), W: sp(bw, elem, 0), Y: sp(by, elem, 0), Bias: sp(bb, elem, 0), Residual: sp(br, elem, 0)}
				run(t, d, func(e *onegpu.Encoder) error { return c.Encode(e, p, args) })
				raw := readBytes(t, d, by)
				got := make([]float32, ny)
				for i := range got {
					if elem == kernels.Float32 {
						got[i] = math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i:]))
					} else {
						got[i] = f16val(binary.LittleEndian.Uint16(raw[2*i:]))
					}
				}
				tol := 2e-6
				if elem == kernels.Float16 {
					tol = 1e-3
				}
				if e := scaledErr(got, want); e > tol {
					t.Errorf("%s %v: scaled error %g", tc.name, elem, e)
				}
				first := string(raw)
				run(t, d, func(e *onegpu.Encoder) error { return c.Encode(e, p, args) })
				if first != string(readBytes(t, d, by)) {
					t.Errorf("%s %v: two runs differ", tc.name, elem)
				}
				c.Close()
			}
		}
	})
}
