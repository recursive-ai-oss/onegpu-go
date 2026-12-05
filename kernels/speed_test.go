package kernels_test

import (
	"fmt"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// The Speed benchmarks measure the shapes the published reference numbers use (GEMM peak and small shapes, fused
// attention on model shapes, convolution layers summed over a model's layer list), all through the public kernels API.
// Each reports us/call and, where there is a defined operation count, GFLOP/s. They need a GPU device and are indicative.

// BenchmarkSpeedGemm times square products at each element type and the small and skinny products of transformer
// layers in float32.
func BenchmarkSpeedGemm(b *testing.B) {
	for _, s := range []struct {
		name string
		elem kernels.Type
		mode kernels.Mode
		size int
	}{
		{"f16-1024", kernels.Float16, kernels.Fast, 1024},
		{"f16-2048", kernels.Float16, kernels.Fast, 2048},
		{"f16-4096", kernels.Float16, kernels.Fast, 4096},
		{"bf16-1024", kernels.BFloat16, kernels.Fast, 1024},
		{"bf16-2048", kernels.BFloat16, kernels.Fast, 2048},
		{"bf16-4096", kernels.BFloat16, kernels.Fast, 4096},
		{"f32-fast-1024", kernels.Float32, kernels.Fast, 1024},
		{"f32-fast-2048", kernels.Float32, kernels.Fast, 2048},
		{"f32-fast-4096", kernels.Float32, kernels.Fast, 4096},
		{"f32-det-2048", kernels.Float32, kernels.Deterministic, 2048},
		{"f32-det-4096", kernels.Float32, kernels.Deterministic, 4096},
	} {
		b.Run("square-"+s.name, func(b *testing.B) { benchGemm(b, s.elem, s.size, s.mode) })
	}
	for _, s := range []struct {
		name    string
		m, n, k int
		tb      bool
	}{
		{"128x768x768", 128, 768, 768, false},
		{"128x2304x768", 128, 2304, 768, false},
		{"128x3072x768", 128, 3072, 768, false},
		{"128x768x3072", 128, 768, 3072, false},
		{"1024x768x3072", 1024, 768, 3072, false},
		{"1x768x768", 1, 768, 768, false},
		{"1x3072x768", 1, 3072, 768, false},
		{"1x768x3072", 1, 768, 3072, false},
		{"1x51865x768-NxK", 1, 51865, 768, true},
		{"1x51865x768-KxN", 1, 51865, 768, false},
		{"4x3072x768", 4, 3072, 768, false},
		// One workgroup: what a single dispatch costs in this harness, the floor under every row above.
		{"1x1x1-floor", 1, 1, 1, false},
	} {
		b.Run("f32-"+s.name, func(b *testing.B) {
			d := benchDevice(b)
			g, err := kernels.NewGemm(d, kernels.Fast, kernels.Float32)
			if err != nil {
				b.Fatal(err)
			}
			defer g.Close()
			a, w, c := noiseBuf(b, d, kernels.Float32, s.m*s.k, 1), noiseBuf(b, d, kernels.Float32, s.k*s.n, 2), zeroBuf(b, d, 4*s.m*s.n)
			p := kernels.NewGemmProblem(s.m, s.n, s.k)
			p.TransposeB = s.tb
			timeRuns(b, d, p.Flops(), func(enc *onegpu.Encoder) error {
				return g.Encode(enc, p, sp(a, kernels.Float32, 0), sp(w, kernels.Float32, 0), sp(c, kernels.Float32, 0), kernels.GemmEpilogue{})
			})
		})
	}
}

// BenchmarkSpeedAttention times the fused attention kernel on 12-head model shapes, float32 and float16.
func BenchmarkSpeedAttention(b *testing.B) {
	for _, s := range []struct {
		name        string
		bt, q, k, d int
		causal      bool
	}{
		{"MiniLM-B8-S128", 8, 128, 128, 32, false},
		{"BERT-B1-S512", 1, 512, 512, 64, false},
		{"BERT-B8-S512", 8, 512, 512, 64, false},
		{"Whisper-enc-1500", 1, 1500, 1500, 64, false},
		{"decoder-448-cached", 1, 1, 448, 64, false},
		{"cross-1-query", 1, 1, 1500, 64, false},
	} {
		for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16} {
			for _, forced := range []kernels.AttentionVariant{kernels.AttentionAuto, kernels.AttentionRows} {
				b.Run(fmt.Sprintf("%s-%v-v%d", s.name, elem, forced), func(b *testing.B) {
					d := benchDevice(b)
					const h = 12
					q, k := s.bt*h*s.q*s.d, s.bt*h*s.k*s.d
					qb, kb, vb, ob := noiseBuf(b, d, elem, q, 1), noiseBuf(b, d, elem, k, 2), noiseBuf(b, d, elem, k, 3), zeroBuf(b, d, elem.Size()*q)
					fam, err := kernels.NewAttention(d, kernels.Fast, kernels.WithAttentionVariant(forced))
					if err != nil {
						b.Fatal(err)
					}
					defer fam.Close()
					p := kernels.AttentionProblem{Batch: s.bt, Heads: h, QLen: s.q, KLen: s.k, HeadDim: s.d, Causal: s.causal}
					b.Logf("variant %s / %s", fam.Variant(), fam.FloatVariant())
					flops := 4 * float64(s.bt*h) * float64(s.q) * float64(s.k) * float64(s.d)
					timeRuns(b, d, flops, func(enc *onegpu.Encoder) error {
						return fam.Encode(enc, p, kernels.AttentionOperands{Type: elem, Q: qb, K: kb, V: vb, O: ob})
					})
				})
			}
		}
	}
}

type speedLayer struct {
	p kernels.ConvProblem
	n int // how many times the model runs this shape
}

func speedConv(batch, cin, hw, cout, k, stride, groups int) kernels.ConvProblem {
	p := kernels.NewConvProblem(batch, cin, hw, hw, cout, k, k)
	p.StrideH, p.StrideW = stride, stride
	p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = k/2, k/2, k/2, k/2
	p.Groups = groups
	return p
}

// resnet50Layers lists the convolutions of ResNet-50 v1.5 (stride on the 3x3) for 224 x 224 inputs.
func resnet50Layers(batch int) []speedLayer {
	ls := []speedLayer{{speedConv(batch, 3, 224, 64, 7, 2, 1), 1}}
	p := kernels.NewConvProblem(batch, 3, 224, 224, 64, 7, 7)
	p.StrideH, p.StrideW, p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 2, 2, 3, 3, 3, 3
	ls[0].p = p
	in, hw := 64, 56
	for stage, blocks := range []int{3, 4, 6, 3} {
		mid := 64 << stage
		out := mid * 4
		for i := range blocks {
			stride := 1
			if i == 0 && stage > 0 {
				stride = 2
			}
			ls = append(ls, speedLayer{speedConv(batch, in, hw, mid, 1, 1, 1), 1})
			ls = append(ls, speedLayer{speedConv(batch, mid, hw, mid, 3, stride, 1), 1})
			ohw := (hw + stride - 1) / stride
			ls = append(ls, speedLayer{speedConv(batch, mid, ohw, out, 1, 1, 1), 1})
			if i == 0 {
				ls = append(ls, speedLayer{speedConv(batch, in, hw, out, 1, stride, 1), 1})
			}
			in, hw = out, ohw
		}
	}
	return ls
}

// mobilenetV3Layers lists the convolutions of MobileNetV3-large (the squeeze-excite 1 x 1 convolutions included) for
// 224 x 224 inputs; this layer list is the published architecture's, not necessarily the reference model file's.
func mobilenetV3Layers(batch int) []speedLayer {
	p := kernels.NewConvProblem(batch, 3, 224, 224, 16, 3, 3)
	p.StrideH, p.StrideW, p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 2, 2, 1, 1, 1, 1
	ls := []speedLayer{{p, 1}}
	type blk struct {
		k, exp, out, s int
		se             bool
	}
	in, hw := 16, 112
	for _, bk := range []blk{
		{3, 16, 16, 1, false}, {3, 64, 24, 2, false}, {3, 72, 24, 1, false}, {5, 72, 40, 2, true}, {5, 120, 40, 1, true},
		{5, 120, 40, 1, true}, {3, 240, 80, 2, false}, {3, 200, 80, 1, false}, {3, 184, 80, 1, false}, {3, 184, 80, 1, false},
		{3, 480, 112, 1, true}, {3, 672, 112, 1, true}, {5, 672, 160, 2, true}, {5, 960, 160, 1, true}, {5, 960, 160, 1, true},
	} {
		if bk.exp != in {
			ls = append(ls, speedLayer{speedConv(batch, in, hw, bk.exp, 1, 1, 1), 1})
		}
		ls = append(ls, speedLayer{speedConv(batch, bk.exp, hw, bk.exp, bk.k, bk.s, bk.exp), 1})
		hw = (hw + bk.s - 1) / bk.s
		if bk.se {
			sq := (bk.exp/4 + 4) / 8 * 8
			ls = append(ls, speedLayer{speedConv(batch, bk.exp, 1, sq, 1, 1, 1), 1}, speedLayer{speedConv(batch, sq, 1, bk.exp, 1, 1, 1), 1})
		}
		ls = append(ls, speedLayer{speedConv(batch, bk.exp, hw, bk.out, 1, 1, 1), 1})
		in = bk.out
	}
	ls = append(ls, speedLayer{speedConv(batch, 160, hw, 960, 1, 1, 1), 1}, speedLayer{speedConv(batch, 960, 1, 1280, 1, 1, 1), 1})
	return ls
}

// BenchmarkSpeedConv times the convolution layers of a model summed over its layer list, one submission per model run.
func BenchmarkSpeedConv(b *testing.B) {
	for _, m := range []struct {
		name   string
		layers func(int) []speedLayer
	}{{"ResNet-50", resnet50Layers}, {"MobileNetV3-large", mobilenetV3Layers}} {
		for _, batch := range []int{1, 8} {
			for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16} {
				b.Run(fmt.Sprintf("%s-b%d-%v", m.name, batch, elem), func(b *testing.B) {
					d := benchDevice(b)
					layers := m.layers(batch)
					var nx, nw, ny int
					var flops float64
					for _, l := range layers {
						g, err := l.p.Geometry()
						if err != nil {
							b.Fatal(err)
						}
						nx = max(nx, l.p.Batch*l.p.InChannels*l.p.Height*l.p.Width)
						nw = max(nw, l.p.OutChannels*l.p.InChannels/l.p.Groups*l.p.KernelHeight*l.p.KernelWidth)
						ny = max(ny, l.p.Batch*l.p.OutChannels*g.OutHeight*g.OutWidth)
						flops += g.Flops
					}
					x, w, y := noiseBuf(b, d, elem, nx, 1), noiseBuf(b, d, elem, nw, 2), zeroBuf(b, d, elem.Size()*ny)
					c, err := kernels.NewConv(d)
					if err != nil {
						b.Fatal(err)
					}
					defer c.Close()
					timeRuns(b, d, flops, func(enc *onegpu.Encoder) error {
						for _, l := range layers {
							args := kernels.ConvArgs{X: sp(x, elem, 0), W: sp(w, elem, 0), Y: sp(y, elem, 0)}
							if err := c.Encode(enc, l.p, args); err != nil {
								return err
							}
						}
						return nil
					})
				})
			}
		}
	}
}

// BenchmarkSpeedConvLayer times every layer of a model alone, to see where a model's time goes. Each layer is its own
// sub-benchmark named by its index and shape; compare against BenchmarkSpeedConv for the sum.
func BenchmarkSpeedConvLayer(b *testing.B) {
	for _, m := range []struct {
		name   string
		layers func(int) []speedLayer
	}{{"ResNet-50", resnet50Layers}, {"MobileNetV3-large", mobilenetV3Layers}} {
		for _, batch := range []int{1, 8} {
			for _, elem := range []kernels.Type{kernels.Float32, kernels.Float16} {
				for i, l := range m.layers(batch) {
					p := l.p
					g, err := p.Geometry()
					if err != nil {
						b.Fatal(err)
					}
					name := fmt.Sprintf("%s-b%d-%v/L%02d-c%dx%d-k%d-o%d-s%d-g%d", m.name, batch, elem, i, p.InChannels, p.Height, p.KernelHeight, p.OutChannels, p.StrideH, p.Groups)
					b.Run(name, func(b *testing.B) {
						d := benchDevice(b)
						nx := p.Batch * p.InChannels * p.Height * p.Width
						nw := p.OutChannels * p.InChannels / p.Groups * p.KernelHeight * p.KernelWidth
						ny := p.Batch * p.OutChannels * g.OutHeight * g.OutWidth
						x, w, y := noiseBuf(b, d, elem, nx, 1), noiseBuf(b, d, elem, nw, 2), zeroBuf(b, d, elem.Size()*(ny+ny%2))
						c, err := kernels.NewConv(d)
						if err != nil {
							b.Fatal(err)
						}
						defer c.Close()
						timeRuns(b, d, g.Flops, func(enc *onegpu.Encoder) error {
							return c.Encode(enc, p, kernels.ConvArgs{X: sp(x, elem, 0), W: sp(w, elem, 0), Y: sp(y, elem, 0)})
						})
					})
				}
			}
		}
	}
}
