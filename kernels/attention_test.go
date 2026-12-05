package kernels_test

import (
	"context"
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// attCase is one attention problem with its inputs; tensors are dense heads-first unless positions is set.
type attCase struct {
	name               string
	b, h, kvh, q, k, d int
	causal             bool
	causalOff          *int
	lens               []int32
	mask               bool
	scale              *float32
	zeroRows           bool
	positions          bool
	elem               kernels.Type
	variant            kernels.AttentionVariant
	special            string // "", "neginf-mask", "nan-score"
}

func (c attCase) layouts() (lq, lk, lv, lo kernels.AttentionLayout) {
	if c.positions {
		return kernels.PositionsFirstLayout(c.h, c.q, c.d), kernels.PositionsFirstLayout(c.kvh, c.k, c.d),
			kernels.PositionsFirstLayout(c.kvh, c.k, c.d), kernels.PositionsFirstLayout(c.h, c.q, c.d)
	}
	return kernels.HeadsFirstLayout(c.h, c.q, c.d), kernels.HeadsFirstLayout(c.kvh, c.k, c.d),
		kernels.HeadsFirstLayout(c.kvh, c.k, c.d), kernels.HeadsFirstLayout(c.h, c.q, c.d)
}

func at4(l kernels.AttentionLayout, b, h, r, d int) int {
	return l.Offset + b*l.BatchStride + h*l.HeadStride + r*l.RowStride + d
}

// attReference is the textbook formula in float64 over the values the device sees.
func attReference(c attCase, q, k, v, mask []float64) []float64 {
	lq, lk, lv, lo := c.layouts()
	_ = lo
	scale := 1 / math.Sqrt(float64(c.d))
	if c.scale != nil {
		scale = float64(*c.scale)
	}
	off := c.k - c.q
	if c.causalOff != nil {
		off = *c.causalOff
	}
	out := make([]float64, c.b*c.h*c.q*c.d)
	group := c.h / c.kvh
	for b := 0; b < c.b; b++ {
		for h := 0; h < c.h; h++ {
			for i := 0; i < c.q; i++ {
				s := make([]float64, c.k)
				vis := make([]bool, c.k)
				any := false
				bad := false
				best := math.Inf(-1)
				for j := 0; j < c.k; j++ {
					var dot float64
					for e := 0; e < c.d; e++ {
						dot += q[at4(lq, b, h, i, e)] * k[at4(lk, b, h/group, j, e)]
					}
					s[j] = scale * dot
					if mask != nil {
						s[j] += mask[((b*c.h+h)*c.q+i)*c.k+j]
					}
					vis[j] = !(c.lens != nil && j >= int(max(0, min(int32(c.k), c.lens[b])))) && !(c.causal && j > i+off) && !math.IsInf(s[j], -1)
					if vis[j] {
						any = true
						if math.IsNaN(s[j]) || math.IsInf(s[j], 1) {
							bad = true
						} else {
							best = math.Max(best, s[j])
						}
					}
				}
				base := ((b*c.h+h)*c.q + i) * c.d
				for e := 0; e < c.d; e++ {
					switch {
					case bad:
						out[base+e] = math.NaN()
					case !any && c.zeroRows:
						out[base+e] = 0
					case !any:
						out[base+e] = math.NaN()
					default:
						var num, den float64
						for j := 0; j < c.k; j++ {
							if vis[j] {
								w := math.Exp(s[j] - best)
								den += w
								num += w * v[at4(lv, b, h/group, j, e)]
							}
						}
						out[base+e] = num / den
					}
				}
			}
		}
	}
	return out
}

func runAttention(t *testing.T, d *onegpu.Device, c attCase, mode kernels.Mode) (got []float32, want []float64) {
	t.Helper()
	if c.kvh == 0 {
		c.kvh = c.h
	}
	r := rng(0x1234 + uint32(c.q*7+c.k*13+c.d))
	gen := func(n int) ([]byte, []float64) {
		f := make([]float32, n)
		for i := range f {
			f[i] = r.float(1)
		}
		return encode(f, c.elem)
	}
	qb, qv := gen(c.b * c.h * c.q * c.d)
	kb, kv := gen(c.b * c.kvh * c.k * c.d)
	vb, vv := gen(c.b * c.kvh * c.k * c.d)
	var maskVals []float64
	var maskBuf, lenBuf *onegpu.Buffer
	if c.mask {
		m := make([]float32, c.b*c.h*c.q*c.k)
		for i := range m {
			m[i] = r.float(2)
			if c.special == "neginf-mask" && i%3 == 0 {
				m[i] = float32(math.Inf(-1))
			}
		}
		raw, vals := encode(m, kernels.Float32)
		maskVals, maskBuf = vals, newBuf(t, d, raw)
	}
	if c.lens != nil {
		lenBuf = newBuf(t, d, int32Bytes(c.lens...))
	}
	if c.special == "nan-score" {
		qv[0] = math.NaN()
		binaryPutNaN(qb, c.elem)
	}
	lq, lk, lv, lo := c.layouts()
	if c.positions { // reorder the dense heads-first data into positions-first order
		qb, qv = permute(qb, qv, c, c.h, c.q, lq, c.elem)
		kb, kv = permute(kb, kv, c, c.kvh, c.k, lk, c.elem)
		vb, vv = permute(vb, vv, c, c.kvh, c.k, lv, c.elem)
	}
	n := c.b * c.h * c.q * c.d
	ob := make([]byte, 4*(n+2))
	qBuf, kBuf, vBuf, oBuf := newBuf(t, d, qb), newBuf(t, d, kb), newBuf(t, d, vb), newBuf(t, d, ob)
	if c.elem != kernels.Float32 {
		oBuf = newBuf(t, d, make([]byte, 2*(n+n%2+2)))
	}
	fam, err := kernels.NewAttention(d, mode, kernels.WithAttentionVariant(c.variant))
	if err != nil {
		t.Skipf("variant unavailable: %v", err)
	}
	defer fam.Close()
	p := kernels.AttentionProblem{Batch: c.b, Heads: c.h, KVHeads: c.kvh, QLen: c.q, KLen: c.k, HeadDim: c.d, Causal: c.causal, Q: lq, K: lk, V: lv, O: lo}
	if c.causalOff != nil {
		p.CausalOffset, p.HasCausalOffset = *c.causalOff, true
	}
	if c.scale != nil {
		p.Scale, p.HasScale = *c.scale, true
	}
	if c.zeroRows {
		p.MaskedRows = kernels.MaskedZero
	}
	if c.mask {
		p.Mask, _ = kernels.MaskLayout([]int{c.b, c.h, c.q, c.k}, c.b, c.h, c.q, c.k)
	}
	if c.elem == kernels.BFloat16 && !fam.BFloat16Available() {
		t.Skip("no bfloat16 matrix hardware")
	}
	run(t, d, func(enc *onegpu.Encoder) error {
		return fam.Encode(enc, p, kernels.AttentionOperands{Type: c.elem, Q: qBuf, K: kBuf, V: vBuf, O: oBuf, Mask: maskBuf, KeyLengths: lenBuf})
	})
	raw := readBytes(t, d, oBuf)
	got = make([]float32, n)
	for i := range got {
		switch c.elem {
		case kernels.Float16:
			got[i] = f16val(uint16(raw[2*i]) | uint16(raw[2*i+1])<<8)
		case kernels.BFloat16:
			got[i] = bf16val(uint16(raw[2*i]) | uint16(raw[2*i+1])<<8)
		default:
			got[i] = math.Float32frombits(uint32(raw[4*i]) | uint32(raw[4*i+1])<<8 | uint32(raw[4*i+2])<<16 | uint32(raw[4*i+3])<<24)
		}
	}
	// compare in heads-first order: gather the output through its layout
	if c.positions {
		g2 := make([]float32, n)
		for b := 0; b < c.b; b++ {
			for h := 0; h < c.h; h++ {
				for i := 0; i < c.q; i++ {
					for e := 0; e < c.d; e++ {
						g2[((b*c.h+h)*c.q+i)*c.d+e] = got[at4(lo, b, h, i, e)]
					}
				}
			}
		}
		got = g2
	}
	// the reference reads the dense heads-first values, so rebuild them for the problem layouts
	want = attReference(c, qv, kv, vv, maskVals)
	return got, want
}

func binaryPutNaN(b []byte, t kernels.Type) {
	switch t {
	case kernels.Float16:
		b[0], b[1] = 0x00, 0x7E
	case kernels.BFloat16:
		b[0], b[1] = 0xC0, 0x7F
	default:
		b[0], b[1], b[2], b[3] = 0, 0, 0xC0, 0x7F
	}
}

// permute moves dense heads-first element data into layout l (positions-first) and returns the values as seen by index.
func permute(raw []byte, vals []float64, c attCase, heads, rows int, l kernels.AttentionLayout, t kernels.Type) ([]byte, []float64) {
	sz := 4
	if t != kernels.Float32 {
		sz = 2
	}
	n := c.b * heads * rows * c.d
	out := make([]byte, (len(raw)))
	ov := make([]float64, n)
	for b := 0; b < c.b; b++ {
		for h := 0; h < heads; h++ {
			for r := 0; r < rows; r++ {
				for e := 0; e < c.d; e++ {
					src := ((b*heads+h)*rows+r)*c.d + e
					dst := at4(l, b, h, r, e)
					copy(out[dst*sz:dst*sz+sz], raw[src*sz:src*sz+sz])
					ov[dst] = vals[src]
				}
			}
		}
	}
	return out, ov
}

func TestAttentionMatchesReference(t *testing.T) {
	off2 := 2
	scale := float32(0.3)
	cases := []attCase{
		{name: "small", b: 1, h: 2, q: 5, k: 7, d: 8},
		{name: "tiles", b: 2, h: 2, q: 70, k: 90, d: 32, causal: true},
		{name: "head64", b: 1, h: 1, q: 65, k: 130, d: 64},
		{name: "head128", b: 1, h: 2, q: 9, k: 33, d: 128, causal: true},
		{name: "head256", b: 1, h: 1, q: 3, k: 20, d: 256},
		{name: "odd-head", b: 1, h: 2, q: 6, k: 11, d: 7},
		{name: "grouped", b: 2, h: 6, kvh: 2, q: 4, k: 9, d: 16, causal: true},
		{name: "mask-lens", b: 3, h: 2, q: 6, k: 20, d: 16, mask: true, lens: []int32{20, 7, 0}, scale: &scale},
		{name: "causal-offset", b: 1, h: 1, q: 8, k: 8, d: 8, causal: true, causalOff: &off2},
		{name: "positions", b: 2, h: 3, q: 5, k: 6, d: 8, positions: true},
		{name: "masked-zero", b: 1, h: 1, q: 4, k: 6, d: 8, lens: []int32{0}, zeroRows: true},
		{name: "masked-nan", b: 1, h: 1, q: 4, k: 6, d: 8, lens: []int32{0}},
		{name: "neginf", b: 1, h: 2, q: 6, k: 12, d: 16, mask: true, special: "neginf-mask"},
		{name: "nan-score", b: 1, h: 1, q: 3, k: 5, d: 8, special: "nan-score"},
		{name: "split", b: 1, h: 1, q: 2, k: 2048, d: 32},
		{name: "split-causal-lens", b: 2, h: 1, q: 3, k: 700, d: 64, causal: true, lens: []int32{650, 300}},
		{name: "f16", b: 1, h: 2, q: 33, k: 70, d: 32, elem: kernels.Float16, causal: true},
		{name: "f16-split", b: 1, h: 1, q: 2, k: 1100, d: 16, elem: kernels.Float16},
		{name: "f16-head64-mask", b: 2, h: 2, q: 70, k: 90, d: 64, elem: kernels.Float16, mask: true, lens: []int32{90, 41}},
		{name: "f16-head128-causal", b: 1, h: 2, q: 20, k: 50, d: 128, elem: kernels.Float16, causal: true},
		{name: "f16-grouped", b: 1, h: 4, kvh: 2, q: 9, k: 33, d: 16, elem: kernels.Float16, positions: true},
		{name: "f16-masked", b: 1, h: 1, q: 5, k: 40, d: 32, elem: kernels.Float16, lens: []int32{0}, zeroRows: true},
		{name: "few-queries-mask-lens", b: 2, h: 3, q: 1, k: 300, d: 80, mask: true, lens: []int32{300, 77}},
		{name: "few-queries-split", b: 1, h: 12, q: 1, k: 1500, d: 64},
		{name: "few-queries-split-f16", b: 1, h: 12, q: 1, k: 1500, d: 64, elem: kernels.Float16, mask: true},
		{name: "few-queries-split-causal-lens", b: 2, h: 2, q: 4, k: 700, d: 128, causal: true, lens: []int32{650, 300}},
		{name: "few-queries-split-head80", b: 1, h: 4, kvh: 2, q: 2, k: 600, d: 80, positions: true},
		{name: "few-queries-causal", b: 1, h: 2, q: 4, k: 200, d: 128, causal: true},
		{name: "few-queries-grouped", b: 1, h: 4, kvh: 2, q: 2, k: 150, d: 32, positions: true},
		{name: "few-queries-neginf", b: 1, h: 2, q: 2, k: 100, d: 16, mask: true, special: "neginf-mask"},
		{name: "few-queries-nan-score", b: 1, h: 1, q: 1, k: 100, d: 8, special: "nan-score"},
		{name: "few-queries-masked-zero", b: 1, h: 1, q: 1, k: 100, d: 8, lens: []int32{0}, zeroRows: true},
		{name: "few-queries-masked-nan", b: 1, h: 1, q: 2, k: 100, d: 8, lens: []int32{0}},
		{name: "few-queries-f16", b: 2, h: 3, q: 1, k: 448, d: 64, elem: kernels.Float16, causal: true, lens: []int32{448, 100}},
		{name: "few-queries-f16-head32", b: 1, h: 2, q: 3, k: 90, d: 32, elem: kernels.Float16, mask: true},
		{name: "few-queries-bf16", b: 1, h: 2, q: 1, k: 130, d: 64, elem: kernels.BFloat16},
		{name: "bf16", b: 1, h: 2, q: 33, k: 70, d: 32, elem: kernels.BFloat16, causal: true},
		{name: "bf16-split", b: 1, h: 1, q: 2, k: 1100, d: 64, elem: kernels.BFloat16},
	}
	for _, c := range cases {
		variants := []kernels.AttentionVariant{kernels.AttentionRows, kernels.AttentionPairs, kernels.AttentionAuto}
		if c.elem != kernels.Float32 {
			variants = append(variants, kernels.AttentionCooperative)
		}
		for _, variant := range variants {
			c.variant = variant
			tol := 1e-5
			switch c.elem {
			case kernels.Float16:
				tol = 2e-3
			case kernels.BFloat16:
				tol = 8e-3
			}
			eachDevice(t, func(t *testing.T, d *onegpu.Device) {
				// The CPU backend interprets the kernels: a short run keeps its cheap cases only.
				if testing.Short() && d.Backend() == "cpu" && int64(c.b)*int64(c.h)*int64(c.q)*int64(c.k)*int64(c.d) > 100000 {
					return
				}
				t.Run(c.name+"/"+map[kernels.AttentionVariant]string{kernels.AttentionRows: "rows", kernels.AttentionPairs: "pairs", kernels.AttentionCooperative: "coop", kernels.AttentionAuto: "auto"}[variant], func(t *testing.T) {
					for _, mode := range []kernels.Mode{kernels.Fast, kernels.Deterministic} {
						got, want := runAttention(t, d, c, mode)
						if c.special == "" && !c.zeroRows && c.lens == nil && peakAbs(want) < 1e-3 {
							t.Fatal("the reference output is all but zero: the case judges nothing")
						}
						if e := scaledErrNaN(got, want); e > tol {
							t.Fatalf("mode %v: scaled error %g over %g", mode, e, tol)
						}
					}
				})
			})
		}
	}
}

// scaledErrNaN is scaledErr that also requires NaN where the reference has NaN and no NaN elsewhere.
func scaledErrNaN(got []float32, want []float64) float64 {
	var finiteG []float32
	var finiteW []float64
	for i := range want {
		gn, wn := math.IsNaN(float64(got[i])), math.IsNaN(want[i])
		if gn != wn {
			return math.Inf(1)
		}
		if !wn {
			finiteG, finiteW = append(finiteG, got[i]), append(finiteW, want[i])
		}
	}
	if len(finiteW) == 0 {
		return 0
	}
	return scaledErr(finiteG, finiteW)
}

func TestAttentionDeterministicTwoRuns(t *testing.T) {
	c := attCase{b: 1, h: 2, q: 40, k: 1500, d: 64, causal: true}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		a, _ := runAttention(t, d, c, kernels.Deterministic)
		b, _ := runAttention(t, d, c, kernels.Deterministic)
		f, _ := runAttention(t, d, c, kernels.Fast)
		if !equalF32(a, b) || !equalF32(a, f) {
			t.Fatal("two runs, or the two modes, gave different bits")
		}
	})
}

func TestAttentionScratchAndErrors(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		fam, err := kernels.NewAttention(d, kernels.Fast)
		if err != nil {
			t.Fatal(err)
		}
		defer fam.Close()
		p := kernels.AttentionProblem{Batch: 1, Heads: 1, QLen: 1, KLen: 1024, HeadDim: 64}
		n := fam.ScratchLength(p)
		if n == 0 || n%(66) != 0 {
			t.Fatalf("scratch length %d: want whole 66-float records", n)
		}
		if fam.ScratchLength(kernels.AttentionProblem{Batch: 2, Heads: 2, QLen: 70, KLen: 40, HeadDim: 16}) != 0 {
			t.Fatal("a problem with enough query blocks must not split")
		}
		q := newBuf(t, d, make([]byte, 4*64))
		kv := newBuf(t, d, make([]byte, 4*1024*64))
		o := newBuf(t, d, make([]byte, 4*64))
		small := newBuf(t, d, make([]byte, 16))
		enc, err := d.NewEncoder()
		if err != nil {
			t.Fatal(err)
		}
		ops := kernels.AttentionOperands{Type: kernels.Float32, Q: q, K: kv, V: kv, O: o, Scratch: small}
		var se *onegpu.ShapeError
		if err := fam.Encode(enc, p, ops); !asShape(err, &se) {
			t.Fatalf("too small a scratch buffer: %v", err)
		}
		bad := p
		bad.HeadDim = 258
		ops.Scratch = nil
		if err := fam.Encode(enc, bad, ops); !asShape(err, &se) {
			t.Fatalf("head dimension 258: %v", err)
		}
		if enc.Stats().ComputePasses != 0 {
			t.Fatalf("a refused call recorded %d passes", enc.Stats().ComputePasses)
		}
		if err := fam.Encode(enc, kernels.AttentionProblem{Batch: 1, Heads: 1, QLen: 1, KLen: 1, HeadDim: 64, Q: kernels.AttentionLayout{Offset: 1 << 20, RowStride: 64}}, ops); !asShape(err, &se) {
			t.Fatalf("offset past the buffer: %v", err)
		}
		_ = d.Submit(context.Background(), enc)
	})
}

func asShape(err error, target **onegpu.ShapeError) bool {
	for err != nil {
		if s, ok := err.(*onegpu.ShapeError); ok {
			*target = s
			return true
		}
		u, ok := err.(interface{ Unwrap() error })
		if !ok {
			return false
		}
		err = u.Unwrap()
	}
	return false
}
