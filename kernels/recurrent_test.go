package kernels_test

import (
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

type rnnCase struct {
	name       string
	cell       kernels.RecurrentCell
	seq, b     int
	in, hid    int
	dir        kernels.RecurrentDirection
	batchFirst bool
	lens       []int32
	bias, init bool
	peep       bool
	clip       float32
	inputForg  bool
	lbr        bool
	acts       []kernels.RecurrentActivation
	rev        []kernels.RecurrentActivation
	elem       kernels.Type
	mode       kernels.Mode
	arena      bool
}

func rnnAct(a kernels.RecurrentActivation, x float64) float64 {
	al, be := float64(a.Alpha), float64(a.Beta)
	switch a.Kind {
	case kernels.ActSigmoid:
		return 1 / (1 + math.Exp(-x))
	case kernels.ActTanh:
		return math.Tanh(x)
	case kernels.ActRelu:
		return math.Max(x, 0)
	case kernels.ActAffine:
		return al*x + be
	case kernels.ActLeakyRelu:
		if x < 0 {
			return al * x
		}
		return x
	case kernels.ActThresholdedRelu:
		if x > al {
			return x
		}
		return 0
	case kernels.ActScaledTanh:
		return al * math.Tanh(be*x)
	case kernels.ActHardSigmoid:
		return math.Min(1, math.Max(0, al*x+be))
	case kernels.ActElu:
		if x >= 0 {
			return x
		}
		return al * (math.Exp(x) - 1)
	case kernels.ActSoftsign:
		return x / (1 + math.Abs(x))
	}
	return math.Log1p(math.Exp(x))
}

// rnnReference evaluates the operator definitions in float64. x is [seq, batch, input] whatever the layout.
func rnnReference(c rnnCase, x, w, r, bias, p, h0, c0 []float64) (y, yh, yc []float64) {
	dirs := c.dir.Directions()
	g := c.cell.Gates()
	hid := c.hid
	fwd, rev := c.acts, c.rev
	if fwd == nil {
		fwd = kernels.DefaultActivations(c.cell)
	}
	if rev == nil {
		rev = fwd
	}
	y = make([]float64, c.seq*dirs*c.b*hid)
	yh = make([]float64, dirs*c.b*hid)
	yc = make([]float64, dirs*c.b*hid)
	clip := func(v float64) float64 {
		if c.clip > 0 {
			return math.Min(math.Max(v, -float64(c.clip)), float64(c.clip))
		}
		return v
	}
	for d := 0; d < dirs; d++ {
		acts := fwd
		if d == 1 {
			acts = rev
		}
		reverse := c.dir == kernels.DirectionReverse || d == 1
		for b := 0; b < c.b; b++ {
			n := c.seq
			if c.lens != nil {
				n = int(max(0, min(int32(c.seq), c.lens[b])))
			}
			h := make([]float64, hid)
			cs := make([]float64, hid)
			if h0 != nil {
				copy(h, h0[(d*c.b+b)*hid:])
			}
			if c0 != nil {
				copy(cs, c0[(d*c.b+b)*hid:])
			}
			for s := 0; s < n; s++ {
				tm := s
				if reverse {
					tm = n - 1 - s
				}
				xt := x[(tm*c.b+b)*c.in : (tm*c.b+b+1)*c.in]
				pre := make([]float64, g*hid) // xw + Wb
				rec := make([]float64, g*hid)
				for row := 0; row < g*hid; row++ {
					for k := 0; k < c.in; k++ {
						pre[row] += w[(d*g*hid+row)*c.in+k] * xt[k]
					}
					for k := 0; k < hid; k++ {
						rec[row] += r[(d*g*hid+row)*hid+k] * h[k]
					}
				}
				wb := func(row int) float64 {
					if bias == nil {
						return 0
					}
					return bias[d*2*g*hid+row]
				}
				rb := func(row int) float64 {
					if bias == nil {
						return 0
					}
					return bias[d*2*g*hid+g*hid+row]
				}
				hn := make([]float64, hid)
				cn := append([]float64(nil), cs...)
				for u := 0; u < hid; u++ {
					f, gg, hh := acts[0], acts[1], acts[2]
					switch c.cell {
					case kernels.CellRNN:
						hn[u] = rnnAct(f, clip(pre[u]+rec[u]+wb(u)+rb(u)))
					case kernels.CellLSTM:
						var pi, po, pf float64
						if p != nil {
							pi, po, pf = p[d*3*hid+u], p[d*3*hid+hid+u], p[d*3*hid+2*hid+u]
						}
						pr := func(gi int) float64 { return pre[gi*hid+u] + rec[gi*hid+u] + wb(gi*hid+u) + rb(gi*hid+u) }
						ig := rnnAct(f, clip(pr(0)+pi*cs[u]))
						fg := 1 - ig
						if !c.inputForg {
							fg = rnnAct(f, clip(pr(2)+pf*cs[u]))
						}
						ct := rnnAct(gg, clip(pr(3)))
						cn[u] = fg*cs[u] + ig*ct
						og := rnnAct(f, clip(pr(1)+po*cn[u]))
						hn[u] = og * rnnAct(hh, cn[u])
					case kernels.CellGRU:
						z := rnnAct(f, clip(pre[u]+rec[u]+wb(u)+rb(u)))
						rg := rnnAct(f, clip(pre[hid+u]+rec[hid+u]+wb(hid+u)+rb(hid+u)))
						var cand float64
						if c.lbr {
							cand = pre[2*hid+u] + rg*(rec[2*hid+u]+rb(2*hid+u)) + wb(2*hid+u)
						} else {
							var s float64
							for k := 0; k < hid; k++ {
								rgk := rnnAct(f, clip(pre[hid+k]+rec[hid+k]+wb(hid+k)+rb(hid+k)))
								s += r[(d*g*hid+2*hid+u)*hid+k] * (rgk * h[k])
							}
							cand = pre[2*hid+u] + wb(2*hid+u) + s + rb(2*hid+u)
						}
						hc := rnnAct(gg, clip(cand))
						hn[u] = (1-z)*hc + z*h[u]
					}
				}
				copy(h, hn)
				copy(cs, cn)
				copy(y[((tm*dirs+d)*c.b+b)*hid:], hn)
			}
			if n > 0 || c.seq == 0 {
				copy(yh[(d*c.b+b)*hid:], h)
				copy(yc[(d*c.b+b)*hid:], cs)
			}
		}
	}
	if c.cell != kernels.CellLSTM {
		for i := range yc {
			yc[i] = 0
		}
	}
	return
}

func runRecurrent(t *testing.T, d *onegpu.Device, c rnnCase) (got, want []float64, gotH, wantH, gotC, wantC []float64) {
	t.Helper()
	dirs, g, hid := c.dir.Directions(), c.cell.Gates(), c.hid
	r := rng(0x777 + uint32(c.seq*31+c.hid))
	gen := func(n int, scale float32, off float32) ([]byte, []float64) {
		f := make([]float32, n)
		for i := range f {
			f[i] = r.float(scale) + off
		}
		return encode(f, c.elem)
	}
	ws := float32(1 / math.Sqrt(float64(c.in)))
	rs := float32(1 / math.Sqrt(float64(c.hid)))
	xb, xv := gen(c.seq*c.b*c.in, 1, 0)
	wbuf, wv := gen(dirs*g*hid*c.in, ws, 0)
	rbuf, rv := gen(dirs*g*hid*hid, rs, 0)
	var bv, pv, h0v, c0v []float64
	var bb, pb, h0b, c0b []byte
	if c.bias {
		bb, bv = gen(dirs*2*g*hid, 0.3, 0)
	}
	if c.peep {
		pb, pv = gen(dirs*3*hid, 0.5, 0)
	}
	if c.init {
		h0b, h0v = gen(dirs*c.b*hid, 0.5, 0)
		if c.cell == kernels.CellLSTM {
			c0b, c0v = gen(dirs*c.b*hid, 0.5, 0)
		}
	}
	xin := xb
	if c.batchFirst { // the layout-1 buffer holds [batch, seq, input]; the reference wants [seq, batch, input]
		sz := 4
		if c.elem == kernels.Float16 {
			sz = 2
		}
		xin = make([]byte, len(xb))
		for tt := 0; tt < c.seq; tt++ {
			for b := 0; b < c.b; b++ {
				copy(xin[((b*c.seq+tt)*c.in)*sz:((b*c.seq+tt+1)*c.in)*sz], xb[((tt*c.b+b)*c.in)*sz:((tt*c.b+b+1)*c.in)*sz])
			}
		}
	}
	span := func(buf []byte) kernels.Span {
		if buf == nil {
			return kernels.Span{}
		}
		return kernels.Span{Buffer: newBuf(t, d, buf), Type: c.elem}
	}
	initIn := func(raw []byte) []byte { return raw }
	if c.batchFirst && c.init { // [dirs, batch, hidden] -> [batch, dirs, hidden]
		sz := 4
		if c.elem == kernels.Float16 {
			sz = 2
		}
		conv := func(raw []byte) []byte {
			out := make([]byte, len(raw))
			for dd := 0; dd < dirs; dd++ {
				for b := 0; b < c.b; b++ {
					copy(out[((b*dirs+dd)*hid)*sz:((b*dirs+dd+1)*hid)*sz], raw[((dd*c.b+b)*hid)*sz:((dd*c.b+b+1)*hid)*sz])
				}
			}
			return out
		}
		initIn = conv
	}
	yLen := c.seq * dirs * c.b * hid
	ops := kernels.RecurrentOperands{X: span(xin), W: span(wbuf), R: span(rbuf), B: span(bb), P: span(pb)}
	if c.init {
		ops.InitialH = span(initIn(h0b))
		if c0b != nil {
			ops.InitialC = span(initIn(c0b))
		}
	}
	if c.lens != nil {
		ops.SequenceLens = kernels.Span{Buffer: newBuf(t, d, int32Bytes(c.lens...)), Type: kernels.Int32}
	}
	if c.arena {
		p0 := kernels.RecurrentProblem{Cell: c.cell, Seq: c.seq, Batch: c.b, Input: c.in, Hid: c.hid, Direction: c.dir}
		f0, _ := kernels.NewRecurrent(d, c.mode)
		xwN, stN := f0.XwLength(p0), f0.StateLength(p0)
		_ = f0.Close()
		arena := newBuf(t, d, make([]byte, 4*(3+xwN+5+stN)))
		ops.XwScratch = kernels.Span{Buffer: arena, Type: kernels.Float32, Offset: 3}
		ops.StateScratch = kernels.Span{Buffer: arena, Type: kernels.Float32, Offset: 3 + xwN + 5}
	}
	zeros := func(n int) kernels.Span {
		sz := 4
		if c.elem == kernels.Float16 {
			sz = 2
		}
		return kernels.Span{Buffer: newBuf(t, d, make([]byte, (n*sz+3)/4*4+8)), Type: c.elem, Offset: 1}
	}
	ops.Y, ops.YH = zeros(yLen), zeros(dirs*c.b*hid)
	if c.cell == kernels.CellLSTM {
		ops.YC = zeros(dirs * c.b * hid)
	}
	fam, err := kernels.NewRecurrent(d, c.mode)
	if err != nil {
		t.Fatal(err)
	}
	defer fam.Close()
	p := kernels.RecurrentProblem{Cell: c.cell, Seq: c.seq, Batch: c.b, Input: c.in, Hid: c.hid, Direction: c.dir, BatchFirst: c.batchFirst,
		Clip: c.clip, InputForget: c.inputForg, LinearBeforeReset: c.lbr, Activations: c.acts, ReverseActivations: c.rev}
	run(t, d, func(enc *onegpu.Encoder) error { return fam.Encode(enc, p, ops) })
	read := func(s kernels.Span, n int) []float64 {
		raw := readBytes(t, d, s.Buffer)
		out := make([]float64, n)
		for i := range out {
			j := i + s.Offset
			if c.elem == kernels.Float16 {
				out[i] = float64(f16val(uint16(raw[2*j]) | uint16(raw[2*j+1])<<8))
			} else {
				out[i] = float64(math.Float32frombits(uint32(raw[4*j]) | uint32(raw[4*j+1])<<8 | uint32(raw[4*j+2])<<16 | uint32(raw[4*j+3])<<24))
			}
		}
		return out
	}
	got, gotH = read(ops.Y, yLen), read(ops.YH, dirs*c.b*hid)
	if c.cell == kernels.CellLSTM {
		gotC = read(ops.YC, dirs*c.b*hid)
	}
	// into the reference's order
	if c.batchFirst {
		perm := func(a []float64, rows int) []float64 { // [batch, rows..] -> operator-independent layout 0
			return a
		}
		_ = perm
		yy := make([]float64, len(got))
		for tt := 0; tt < c.seq; tt++ {
			for dd := 0; dd < dirs; dd++ {
				for b := 0; b < c.b; b++ {
					copy(yy[((tt*dirs+dd)*c.b+b)*hid:((tt*dirs+dd)*c.b+b+1)*hid], got[((b*c.seq+tt)*dirs+dd)*hid:((b*c.seq+tt)*dirs+dd+1)*hid])
				}
			}
		}
		got = yy
		un := func(a []float64) []float64 {
			if a == nil {
				return nil
			}
			out := make([]float64, len(a))
			for dd := 0; dd < dirs; dd++ {
				for b := 0; b < c.b; b++ {
					copy(out[((dd*c.b+b)*hid):((dd*c.b+b+1)*hid)], a[((b*dirs+dd)*hid):((b*dirs+dd+1)*hid)])
				}
			}
			return out
		}
		gotH, gotC = un(gotH), un(gotC)
	}
	want, wantH, wantC = rnnReference(c, xv, wv, rv, bv, pv, h0v, c0v)
	return
}

func f64Err(got, want []float64) float64 {
	g := make([]float32, len(got))
	for i := range got {
		g[i] = float32(got[i])
	}
	if len(want) == 0 {
		return 0
	}
	return scaledErr(g, want)
}

func TestRecurrentMatchesReference(t *testing.T) {
	var cases []rnnCase
	for _, cell := range []kernels.RecurrentCell{kernels.CellRNN, kernels.CellGRU, kernels.CellLSTM} {
		for _, dir := range []kernels.RecurrentDirection{kernels.DirectionForward, kernels.DirectionReverse, kernels.DirectionBidirectional} {
			cases = append(cases,
				rnnCase{name: "plain", cell: cell, dir: dir, seq: 5, b: 3, in: 7, hid: 6},
				rnnCase{name: "full", cell: cell, dir: dir, seq: 6, b: 10, in: 5, hid: 13, bias: true, init: true, peep: cell == kernels.CellLSTM, lens: []int32{6, 3, 0, 1, 6, 2, 5, 4, 6, 6}, batchFirst: dir != Forward0},
				rnnCase{name: "clip-lbr", cell: cell, dir: dir, seq: 4, b: 2, in: 4, hid: 9, bias: true, clip: 0.4, lbr: cell == kernels.CellGRU, inputForg: cell == kernels.CellLSTM, elem: kernels.Float16},
			)
		}
	}
	cases = append(cases,
		rnnCase{name: "arena", cell: kernels.CellLSTM, seq: 6, b: 3, in: 8, hid: 10, dir: kernels.DirectionBidirectional, bias: true, arena: true},
		rnnCase{name: "empty-seq", cell: kernels.CellLSTM, seq: 0, b: 3, in: 4, hid: 5, init: true},
		rnnCase{name: "acts", cell: kernels.CellLSTM, seq: 4, b: 2, in: 4, hid: 5, bias: true, dir: kernels.DirectionBidirectional,
			acts: []kernels.RecurrentActivation{{Kind: kernels.ActHardSigmoid, Alpha: 0.3, Beta: 0.5}, {Kind: kernels.ActElu, Alpha: 0.7}, {Kind: kernels.ActSoftsign}},
			rev:  []kernels.RecurrentActivation{{Kind: kernels.ActLeakyRelu, Alpha: 0.1}, {Kind: kernels.ActScaledTanh, Alpha: 1.2, Beta: 0.8}, {Kind: kernels.ActSoftplus}}},
		rnnCase{name: "recognizer", cell: kernels.CellLSTM, seq: 80, b: 1, in: 64, hid: 48, dir: kernels.DirectionBidirectional, bias: true},
	)
	for _, c := range cases {
		if c.cell == kernels.CellGRU && c.name == "acts" {
			continue
		}
		tol := 1e-5
		if c.elem == kernels.Float16 {
			tol = 2e-3
		}
		c := c
		eachDevice(t, func(t *testing.T, d *onegpu.Device) {
			name := c.cell.String() + "/" + c.name + "/" + []string{"fwd", "rev", "bi"}[c.dir]
			t.Run(name, func(t *testing.T) {
				for _, mode := range []kernels.Mode{kernels.Fast, kernels.Deterministic} {
					c.mode = mode
					y, wy, h, wh, cc, wc := runRecurrent(t, d, c)
					if peak := peakAbs(wy); len(wy) > 0 && c.lens == nil && peak < 1e-3 {
						t.Fatalf("the reference output is all but zero (peak %g): the case judges nothing", peak)
					}
					for what, pair := range map[string][2][]float64{"Y": {y, wy}, "Yh": {h, wh}, "Yc": {cc, wc}} {
						if len(pair[1]) == 0 || (what == "Yc" && c.cell != kernels.CellLSTM) {
							continue
						}
						if e := f64Err(pair[0], pair[1]); e > tol {
							t.Fatalf("%s: scaled error %g over %g", what, e, tol)
						}
					}
				}
			})
		})
	}
}

// Forward0 is the zero direction, named so the table above reads as intended.
const Forward0 = kernels.DirectionForward

func peakAbs(a []float64) float64 {
	m := 0.0
	for _, v := range a {
		m = math.Max(m, math.Abs(v))
	}
	return m
}
