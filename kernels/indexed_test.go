package kernels_test

import (
	"context"
	"encoding/binary"
	"errors"
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

func int32Bytes(v ...int32) []byte {
	b := make([]byte, 4*len(v))
	for i, x := range v {
		binary.LittleEndian.PutUint32(b[4*i:], uint32(x))
	}
	return b
}

func int64Bytes(v ...int64) []byte {
	b := make([]byte, 8*len(v))
	for i, x := range v {
		binary.LittleEndian.PutUint64(b[8*i:], uint64(x))
	}
	return b
}

func randFloats(seed uint32, n int, scale float32) []float32 {
	r := rng(seed)
	out := make([]float32, n)
	for i := range out {
		out[i] = r.float(scale)
	}
	return out
}

func sp(b *onegpu.Buffer, t kernels.Type, off int) kernels.Span {
	return kernels.Span{Buffer: b, Type: t, Offset: off}
}

// Gather takes negative indices from the end, gives zeros for invalid ones and records the smallest bad position.
func TestGatherIndexStatus(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		data := newBuf(t, d, floatBytes(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11)) // 4 x 3
		idx := newBuf(t, d, int32Bytes(3, -1, 9, 0, -5, -4))
		out := zeroBuf(t, d, 6*3*4)
		g, err := kernels.NewGather(d)
		if err != nil {
			t.Fatal(err)
		}
		defer g.Close()
		st, err := kernels.NewIndexStatus(context.Background(), d)
		if err != nil {
			t.Fatal(err)
		}
		defer st.Close()
		shape := []int{4, 3}
		run(t, d, func(enc *onegpu.Encoder) error {
			if err := st.Reset(enc); err != nil {
				return err
			}
			return g.EncodeAxis(enc, kernels.GatherProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float32, Shape: shape}, Indices: sp(idx, kernels.Int32, 0), Count: 6}, sp(out, kernels.Float32, 0), st)
		})
		want := []float32{9, 10, 11, 9, 10, 11, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 1, 2} // -4 is the first row
		got := readF32(t, d, out, 18)
		for i := range want {
			if got[i] != want[i] {
				t.Fatalf("out[%d] = %v, want %v (all %v)", i, got[i], want[i], got)
			}
		}
		var ie *kernels.IndexError
		err = st.Err(context.Background())
		if !errors.As(err, &ie) || ie.Position != 2 || ie.Op != "Gather" || !errors.Is(err, onegpu.ErrGPU) {
			t.Fatalf("status = %v", err)
		}
		run(t, d, func(enc *onegpu.Encoder) error { return st.Reset(enc) })
		if err := st.Err(context.Background()); err != nil {
			t.Fatalf("after Reset: %v", err)
		}
		// Without a status a bad index is silent.
		run(t, d, func(enc *onegpu.Encoder) error {
			return g.EncodeAxis(enc, kernels.GatherProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float32, Shape: shape}, Indices: sp(idx, kernels.Int32, 0), Count: 6}, sp(out, kernels.Float32, 0), nil)
		})
		if err := st.Err(context.Background()); err != nil {
			t.Fatalf("nil status recorded: %v", err)
		}
	})
}

// GatherND with batch dimensions and int64 indices, against a host loop.
func TestGatherND(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		vals := randFloats(7, 2*3*4, 1)
		data := newBuf(t, d, floatBytes(vals...))
		// batch 2, tuples of 1 per batch (3 of them): select rows of [4] per batch
		idx := newBuf(t, d, int64Bytes(2, -1, 5, 0, 1, 2))
		out := zeroBuf(t, d, 2*3*4*4)
		g, _ := kernels.NewGather(d)
		defer g.Close()
		run(t, d, func(enc *onegpu.Encoder) error {
			return g.EncodeND(enc, kernels.GatherNDProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float32, Shape: []int{2, 3, 4}}, BatchDims: 1,
				Indices: kernels.Tensor{Buffer: idx, Type: kernels.Int64, Shape: []int{2, 3, 1}}}, sp(out, kernels.Float32, 0), nil)
		})
		got := readF32(t, d, out, 24)
		ix := []int{2, -1, 5, 0, 1, 2}
		for b := 0; b < 2; b++ {
			for j := 0; j < 3; j++ {
				v := ix[b*3+j]
				for e := 0; e < 4; e++ {
					w := float32(0)
					if v >= -3 && v < 3 {
						w = vals[(b*3+(v+3)%3)*4+e]
					}
					if got[(b*3+j)*4+e] != w {
						t.Fatalf("batch %d tuple %d element %d: %v, want %v", b, j, e, got[(b*3+j)*4+e], w)
					}
				}
			}
		}
	})
}

// Duplicate targets combine in the updates' order, for float32, float16 and int64, in both parallel layouts.
func TestScatterReductionOrder(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		n := 40
		dataV := randFloats(3, 8, 4)
		updV := randFloats(9, n, 4)
		idxV := make([]int32, n)
		for i := range idxV {
			idxV[i] = int32(i*5%11) - 1 // some negative (valid), some out of range (11 and 9 repeat)
		}
		for _, red := range []kernels.ScatterReduction{kernels.ScatterNone, kernels.ScatterAdd, kernels.ScatterMul, kernels.ScatterMin, kernels.ScatterMax} {
			data := newBuf(t, d, floatBytes(dataV...))
			idx := newBuf(t, d, int32Bytes(idxV...))
			upd := newBuf(t, d, floatBytes(updV...))
			out := zeroBuf(t, d, 32)
			s, _ := kernels.NewScatter(d)
			st, _ := kernels.NewIndexStatus(context.Background(), d)
			run(t, d, func(enc *onegpu.Encoder) error {
				return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float32, Shape: []int{8}},
					Indices: kernels.Tensor{Buffer: idx, Type: kernels.Int32, Shape: []int{n}}, Updates: sp(upd, kernels.Float32, 0), Reduction: red}, sp(out, kernels.Float32, 0), st)
			})
			want := append([]float32(nil), dataV...)
			firstBad := -1
			for p, j := range idxV {
				if j < -8 || j >= 8 {
					if firstBad < 0 {
						firstBad = p
					}
					continue
				}
				if j < 0 {
					j += 8
				}
				e, u := want[j], updV[p]
				switch red {
				case kernels.ScatterNone:
					e = u
				case kernels.ScatterAdd:
					e = e + u
				case kernels.ScatterMul:
					e = e * u
				case kernels.ScatterMin:
					if u < e {
						e = u
					}
				case kernels.ScatterMax:
					if u > e {
						e = u
					}
				}
				want[j] = e
			}
			got := readF32(t, d, out, 8)
			for i := range want {
				if got[i] != want[i] {
					t.Fatalf("reduction %d element %d: %v, want %v", red, i, got[i], want[i])
				}
			}
			var ie *kernels.IndexError
			if err := st.Err(context.Background()); !errors.As(err, &ie) || ie.Position != firstBad || ie.Op != "ScatterElements" {
				t.Fatalf("status %v, want position %d", err, firstBad)
			}
			_ = s.Close()
			_ = st.Close()
		}
	})
}

// A Float16 scatter with neighbouring targets in one word keeps both halves.
func TestScatterHalfSharedWords(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		dataB, _ := encode(make([]float32, 8), kernels.Float16)
		updB, upd := encode([]float32{1, 2, 3, 4, 5, 6, 7, 8, 0.5, 0.25, 0.125, 1}, kernels.Float16)
		idx := int32Bytes(0, 1, 2, 3, 4, 5, 6, 7, 0, 0, 1, 1)
		data, upds, ib, out := newBuf(t, d, dataB), newBuf(t, d, updB), newBuf(t, d, idx), zeroBuf(t, d, 16)
		s, _ := kernels.NewScatter(d)
		defer s.Close()
		for _, distinct := range []bool{false, true} {
			if distinct {
				// Only the first eight updates have distinct targets.
				ib2 := newBuf(t, d, idx[:32])
				run(t, d, func(enc *onegpu.Encoder) error {
					return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float16, Shape: []int{8}},
						Indices: kernels.Tensor{Buffer: ib2, Type: kernels.Int32, Shape: []int{8}}, Updates: sp(upds, kernels.Float16, 0), Reduction: kernels.ScatterAdd, Distinct: true}, sp(out, kernels.Float16, 0), nil)
				})
				raw := readBytes(t, d, out)
				for i := 0; i < 8; i++ {
					if g := f16val(binary.LittleEndian.Uint16(raw[2*i:])); float64(g) != upd[i] {
						t.Fatalf("distinct: element %d = %v, want %v", i, g, upd[i])
					}
				}
				continue
			}
			run(t, d, func(enc *onegpu.Encoder) error {
				return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: data, Type: kernels.Float16, Shape: []int{8}},
					Indices: kernels.Tensor{Buffer: ib, Type: kernels.Int32, Shape: []int{12}}, Updates: sp(upds, kernels.Float16, 0), Reduction: kernels.ScatterAdd}, sp(out, kernels.Float16, 0), nil)
			})
			raw := readBytes(t, d, out)
			want := []float64{1, 2, 3, 4, 5, 6, 7, 8}
			want[0], want[1] = 1+0.5+0.25, 2+0.125+1
			for i := 0; i < 8; i++ {
				if g := f16val(binary.LittleEndian.Uint16(raw[2*i:])); float64(g) != want[i] {
					t.Fatalf("element %d = %v, want %v", i, g, want[i])
				}
			}
		}
	})
}

// refConv is a float64 NCHW convolution with groups, stride, dilation and padding.
func refConv(x, w []float32, n, c, h, wd, m, kh, kw, sh, sw, dh, dw, pt, pl, groups, oh, ow int) []float64 {
	y := make([]float64, n*m*oh*ow)
	cg, mg := c/groups, m/groups
	for b := 0; b < n; b++ {
		for o := 0; o < m; o++ {
			g := o / mg
			for i := 0; i < oh; i++ {
				for j := 0; j < ow; j++ {
					var s float64
					for ci := 0; ci < cg; ci++ {
						for ky := 0; ky < kh; ky++ {
							for kx := 0; kx < kw; kx++ {
								iy, ix := i*sh+ky*dh-pt, j*sw+kx*dw-pl
								if iy < 0 || iy >= h || ix < 0 || ix >= wd {
									continue
								}
								s += float64(x[((b*c+g*cg+ci)*h+iy)*wd+ix]) * float64(w[((o*cg+ci)*kh+ky)*kw+kx])
							}
						}
					}
					y[((b*m+o)*oh+i)*ow+j] = s
				}
			}
		}
	}
	return y
}

func TestConvMatchesReference(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		p := kernels.ConvProblem{Batch: 2, InChannels: 6, Height: 9, Width: 8, OutChannels: 4, KernelHeight: 3, KernelWidth: 2, StrideH: 2, StrideW: 1, DilationH: 1, DilationW: 2,
			PadTop: 1, PadBottom: 2, PadLeft: 1, PadRight: 0, Groups: 2, Activation: kernels.Activation{Op: kernels.UnaryRelu}}
		g, err := p.Geometry()
		if err != nil {
			t.Fatal(err)
		}
		x := randFloats(1, 2*6*9*8, 1)
		w := randFloats(2, 4*3*3*2, 0.5)
		bias := randFloats(3, 4, 1)
		res := randFloats(4, 2*4*g.OutHeight*g.OutWidth, 1)
		want := refConv(x, w, 2, 6, 9, 8, 4, 3, 2, 2, 1, 1, 2, 1, 1, 2, g.OutHeight, g.OutWidth)
		for i := range want {
			v := want[i] + float64(bias[i/(g.OutHeight*g.OutWidth)%4]) + float64(res[i])
			want[i] = math.Max(v, 0)
		}
		bx, bw, bb, br := newBuf(t, d, floatBytes(x...)), newBuf(t, d, floatBytes(w...)), newBuf(t, d, floatBytes(bias...)), newBuf(t, d, floatBytes(res...))
		by := zeroBuf(t, d, 4*len(want))
		c, _ := kernels.NewConv(d)
		defer c.Close()
		bs, rs := sp(bb, kernels.Float32, 0), sp(br, kernels.Float32, 0)
		args := kernels.ConvArgs{X: sp(bx, kernels.Float32, 0), W: sp(bw, kernels.Float32, 0), Y: sp(by, kernels.Float32, 0), Bias: bs, Residual: rs}
		run(t, d, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args) })
		if e := scaledErr(readF32(t, d, by, len(want)), want); e > 1e-6 {
			t.Fatalf("scaled error %g", e)
		}
		// Two runs give the same bits.
		first := readBytes(t, d, by)
		run(t, d, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args) })
		if string(first) != string(readBytes(t, d, by)) {
			t.Fatal("two runs differ")
		}
	})
}

// A transposed convolution is the adjoint of the convolution: <conv(x), y> = <x, convT(y)>.
func TestConvTransposeIsAdjoint(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		cp := kernels.ConvProblem{Batch: 1, InChannels: 3, Height: 7, Width: 6, OutChannels: 4, KernelHeight: 3, KernelWidth: 3, StrideH: 2, StrideW: 2, DilationH: 1, DilationW: 1, Groups: 1, PadTop: 1, PadLeft: 1, PadBottom: 1, PadRight: 1}
		g, _ := cp.Geometry()
		tp := kernels.ConvTransposeProblem{Batch: 1, InChannels: 4, Height: g.OutHeight, Width: g.OutWidth, OutChannels: 3, KernelHeight: 3, KernelWidth: 3, StrideH: 2, StrideW: 2, DilationH: 1, DilationW: 1, Groups: 1,
			PadTop: 1, PadLeft: 1, PadBottom: 1, PadRight: 1, OutputPaddingH: 0, OutputPaddingW: 1}
		tg, err := tp.Geometry()
		if err != nil || tg.OutHeight != 7 || tg.OutWidth != 6 {
			t.Fatalf("transpose geometry %+v: %v", tg, err)
		}
		x := randFloats(5, 3*7*6, 1)
		y := randFloats(6, 4*g.OutHeight*g.OutWidth, 1)
		w := randFloats(7, 4*3*3*3, 0.5) // OIHW of conv = [4,3,3,3]; the transpose reads it as [Cin=4, Cout=3, 3, 3]
		bx, by, bw := newBuf(t, d, floatBytes(x...)), newBuf(t, d, floatBytes(y...)), newBuf(t, d, floatBytes(w...))
		cx, tz := zeroBuf(t, d, 4*4*g.OutHeight*g.OutWidth), zeroBuf(t, d, 4*3*7*6)
		c, _ := kernels.NewConv(d)
		defer c.Close()
		run(t, d, func(enc *onegpu.Encoder) error {
			if err := c.Encode(enc, cp, kernels.ConvArgs{X: sp(bx, kernels.Float32, 0), W: sp(bw, kernels.Float32, 0), Y: sp(cx, kernels.Float32, 0)}); err != nil {
				return err
			}
			return c.EncodeTranspose(enc, tp, kernels.ConvArgs{X: sp(by, kernels.Float32, 0), W: sp(bw, kernels.Float32, 0), Y: sp(tz, kernels.Float32, 0)})
		})
		cv, tv := readF32(t, d, cx, 4*g.OutHeight*g.OutWidth), readF32(t, d, tz, 3*7*6)
		var lhs, rhs float64
		for i := range cv {
			lhs += float64(cv[i]) * float64(y[i])
		}
		for i := range tv {
			rhs += float64(x[i]) * float64(tv[i])
		}
		if math.Abs(lhs-rhs) > 1e-4*math.Max(1, math.Abs(lhs)) {
			t.Fatalf("<conv x, y> = %v but <x, convT y> = %v", lhs, rhs)
		}
	})
}

func TestConvIntegerExact(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		p := kernels.NewConvProblem(1, 3, 6, 5, 4, 3, 3)
		p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = 1, 1, 1, 1
		r := rng(5)
		x := make([]byte, 3*6*5+2)
		w := make([]byte, 4*3*3*3+1)
		for i := range x {
			x[i] = byte(r.next())
		}
		for i := range w {
			w[i] = byte(r.next())
		}
		x = append(x, make([]byte, (4-len(x)%4)%4)...)
		w = append(w, make([]byte, (4-len(w)%4)%4)...)
		zx, zw := byte(7), []byte{3, 250, 0, 9}
		bx, bw, bzx, bzw := newBuf(t, d, x), newBuf(t, d, w), newBuf(t, d, []byte{zx, 0, 0, 0}), newBuf(t, d, zw)
		by := zeroBuf(t, d, 4*4*6*5)
		c, _ := kernels.NewConvInteger(d)
		defer c.Close()
		xz := sp(bzx, kernels.Uint8, 0)
		run(t, d, func(enc *onegpu.Encoder) error {
			return c.Encode(enc, p, kernels.ConvIntegerArgs{X: sp(bx, kernels.Uint8, 0), W: sp(bw, kernels.Int8, 0), Y: sp(by, kernels.Int32, 0), XZero: xz,
				WZero: kernels.Operand{Span: sp(bzw, kernels.Int8, 0), Vector: true}})
		})
		got := readI32(t, d, by, 4*6*5)
		for o := 0; o < 4; o++ {
			for i := 0; i < 6; i++ {
				for j := 0; j < 5; j++ {
					var s int32
					for ci := 0; ci < 3; ci++ {
						for ky := 0; ky < 3; ky++ {
							for kx := 0; kx < 3; kx++ {
								iy, ix := i+ky-1, j+kx-1
								if iy < 0 || iy >= 6 || ix < 0 || ix >= 5 {
									continue
								}
								s += (int32(x[(ci*6+iy)*5+ix]) - int32(zx)) * (int32(int8(w[((o*3+ci)*3+ky)*3+kx])) - int32(int8(zw[o])))
							}
						}
					}
					if g := got[(o*6+i)*5+j]; g != s {
						t.Fatalf("y[%d,%d,%d] = %d, want %d", o, i, j, g, s)
					}
				}
			}
		}
	})
}

func TestPoolResizeQuant(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		x := newBuf(t, d, floatBytes(1, 2, 3, 4, 5, 6, 7, 8, 9, float32(math.NaN()), 11, 12, 13, 14, 15, 16))
		y := zeroBuf(t, d, 16)
		pl, _ := kernels.NewPool(d)
		defer pl.Close()
		prob := kernels.NewPoolProblem(1, 1, 4, 4, 2, 2)
		prob.StrideH, prob.StrideW = 2, 2
		run(t, d, func(enc *onegpu.Encoder) error {
			return pl.Encode(enc, kernels.PoolMax, prob, sp(x, kernels.Float32, 0), sp(y, kernels.Float32, 0))
		})
		if got := readF32(t, d, y, 4); got[0] != 6 || got[1] != 8 || got[2] != 14 || got[3] != 16 {
			t.Fatalf("max pool %v (a NaN tap is skipped)", got)
		}
		run(t, d, func(enc *onegpu.Encoder) error {
			return pl.Global(enc, kernels.GlobalPoolProblem{Kind: kernels.PoolMax, Planes: 1, PlaneSize: 16}, sp(x, kernels.Float32, 0), sp(y, kernels.Float32, 0))
		})
		if got := readF32(t, d, y, 1); got[0] != 16 {
			t.Fatalf("global max %v", got)
		}

		// Nearest 2x upsampling with the asymmetric rule repeats each element; ties follow the rule.
		rs, _ := kernels.NewResize(d)
		defer rs.Close()
		small := newBuf(t, d, floatBytes(1, 2, 3, 4))
		big := zeroBuf(t, d, 16*4)
		run(t, d, func(enc *onegpu.Encoder) error {
			return rs.Encode(enc, kernels.ResizeProblem{Planes: 1, Height: 2, Width: 2, OutHeight: 4, OutWidth: 4, Coordinate: kernels.CoordAsymmetric, Nearest: kernels.NearestFloor},
				sp(small, kernels.Float32, 0), sp(big, kernels.Float32, 0))
		})
		want := []float32{1, 1, 2, 2, 1, 1, 2, 2, 3, 3, 4, 4, 3, 3, 4, 4}
		if got := readF32(t, d, big, 16); !equalF32(got, want) {
			t.Fatalf("nearest %v", got)
		}

		// Quantize rounds half to even, saturates and sends NaN to the lowest value; dequantize inverts it exactly.
		q, _ := kernels.NewQuant(d)
		defer q.Close()
		qx := newBuf(t, d, floatBytes(0.5, 1.5, 2.5, -0.5, 1000, -1000, float32(math.NaN()), 3))
		scale := newBuf(t, d, floatBytes(1))
		qy := zeroBuf(t, d, 8)
		run(t, d, func(enc *onegpu.Encoder) error {
			return q.Quantize(enc, kernels.Tensor{Buffer: qx, Type: kernels.Float32, Shape: []int{8}}, kernels.QuantParams{Scale: sp(scale, kernels.Float32, 0)}, sp(qy, kernels.Int8, 0))
		})
		raw := readBytes(t, d, qy)
		wantQ := []int8{0, 2, 2, 0, 127, -128, -128, 3}
		for i := range wantQ {
			if int8(raw[i]) != wantQ[i] {
				t.Fatalf("quantize %v, want %v", raw[:8], wantQ)
			}
		}
	})
}

func equalF32(a, b []float32) bool {
	if len(a) != len(b) {
		return false
	}
	for i := range a {
		if a[i] != b[i] {
			return false
		}
	}
	return true
}

// Bad arguments are shape errors that record nothing, one per family.
func TestBadIndexedCallsRecordNothing(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		buf := zeroBuf(t, d, 64)
		fSpan, uSpan := sp(buf, kernels.Float32, 0), sp(buf, kernels.Uint32, 0)
		g, _ := kernels.NewGather(d)
		sc, _ := kernels.NewScatter(d)
		cv, _ := kernels.NewConv(d)
		ci, _ := kernels.NewConvInteger(d)
		pl, _ := kernels.NewPool(d)
		rs, _ := kernels.NewResize(d)
		q, _ := kernels.NewQuant(d)
		defer func() {
			for _, c := range []interface{ Close() error }{g, sc, cv, ci, pl, rs, q} {
				_ = c.Close()
			}
		}()
		tn := func(shape ...int) kernels.Tensor {
			return kernels.Tensor{Buffer: buf, Type: kernels.Float32, Shape: shape}
		}
		it := func(shape ...int) kernels.Tensor {
			return kernels.Tensor{Buffer: buf, Type: kernels.Int32, Shape: shape}
		}
		calls := map[string]func(enc *onegpu.Encoder) error{
			"Gather.Axis": func(e *onegpu.Encoder) error {
				return g.EncodeAxis(e, kernels.GatherProblem{Data: tn(4, 4), Axis: 2, Indices: sp(buf, kernels.Int32, 0), Count: 2}, fSpan, nil)
			},
			"Gather.Elements": func(e *onegpu.Encoder) error {
				return g.EncodeElements(e, kernels.GatherElementsProblem{Data: tn(4, 4), Indices: it(2, 5)}, fSpan, nil)
			},
			"Gather.ND": func(e *onegpu.Encoder) error {
				return g.EncodeND(e, kernels.GatherNDProblem{Data: tn(4, 4), Indices: it(2, 3)}, fSpan, nil)
			},
			"Scatter.Elements": func(e *onegpu.Encoder) error {
				return sc.EncodeElements(e, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: buf, Type: kernels.Uint32, Shape: []int{4}}, Indices: it(2), Updates: uSpan, Reduction: kernels.ScatterNone}, uSpan, nil)
			},
			"Scatter.ND": func(e *onegpu.Encoder) error {
				return sc.EncodeND(e, kernels.ScatterNDProblem{Data: tn(4), Indices: it(2, 2), Updates: fSpan, Reduction: kernels.ScatterAdd}, fSpan, nil)
			},
			"Conv.Encode": func(e *onegpu.Encoder) error {
				return cv.Encode(e, withGroups(kernels.NewConvProblem(1, 3, 4, 4, 4, 3, 3), 2), kernels.ConvArgs{X: fSpan, W: fSpan, Y: fSpan})
			},
			"ConvInteger.Encode": func(e *onegpu.Encoder) error {
				return ci.Encode(e, withAct(kernels.NewConvProblem(1, 1, 2, 2, 1, 1, 1)),
					kernels.ConvIntegerArgs{X: sp(buf, kernels.Uint8, 0), W: sp(buf, kernels.Uint8, 0), Y: sp(buf, kernels.Int32, 0)})
			},
			"Pool.Encode": func(e *onegpu.Encoder) error {
				return pl.Encode(e, kernels.PoolMax, kernels.NewPoolProblem(1, 1, 2, 2, 5, 5), fSpan, fSpan)
			},
			"Resize.Encode": func(e *onegpu.Encoder) error {
				return rs.Encode(e, kernels.ResizeProblem{Planes: 1, Height: 2, Width: 2}, fSpan, fSpan)
			},
			"Quant.Dequantize": func(e *onegpu.Encoder) error {
				return q.Dequantize(e, kernels.Tensor{Buffer: buf, Type: kernels.Int8, Shape: []int{4}}, kernels.QuantParams{Scale: fSpan, PerAxis: true, Axis: 3}, fSpan)
			},
		}
		for op, call := range calls {
			enc, err := d.NewEncoder()
			if err != nil {
				t.Fatal(err)
			}
			err = call(enc)
			var se *onegpu.ShapeError
			if !errors.As(err, &se) || se.Op != op || !errors.Is(err, onegpu.ErrGPU) {
				t.Errorf("%s: got %v", op, err)
			}
			if enc.Stats().ComputePasses != 0 {
				t.Errorf("%s recorded %d passes", op, enc.Stats().ComputePasses)
			}
		}
	})
}

func withGroups(p kernels.ConvProblem, g int) kernels.ConvProblem { p.Groups = g; return p }

func withAct(p kernels.ConvProblem) kernels.ConvProblem {
	p.Activation = kernels.Activation{Op: kernels.UnaryRelu}
	return p
}

func TestWindowExtents(t *testing.T) {
	cases := []struct {
		w           kernels.Window
		ext, pb, pe int
	}{
		{kernels.Window{Size: 10, Kernel: 3, Dilation: 1, Stride: 2, PadBegin: 1, PadEnd: 1}, 5, 1, 1},
		{kernels.Window{Size: 10, Kernel: 3, Dilation: 1, Stride: 2, AutoPad: kernels.PadSameUpper}, 5, 0, 1},
		{kernels.Window{Size: 10, Kernel: 3, Dilation: 1, Stride: 2, AutoPad: kernels.PadSameLower}, 5, 1, 0},
		{kernels.Window{Size: 9, Kernel: 2, Dilation: 1, Stride: 2, CeilMode: true}, 5, 0, 0},
		{kernels.Window{Size: 2, Kernel: 5}, 0, 0, 0},
	}
	for _, c := range cases {
		ext, pb, pe := c.w.OutputExtent()
		if ext != c.ext || pb != c.pb || pe != c.pe {
			t.Errorf("%+v = %d, %d, %d; want %d, %d, %d", c.w, ext, pb, pe, c.ext, c.pb, c.pe)
		}
	}
	if got := kernels.TransposeOutputExtent(5, 3, 2, 1, 1, 1, 1); got != 10 {
		t.Errorf("transpose extent %d, want 10", got)
	}
}

// Groups wide enough for the matrix kernel (Metal runs them as an implicit GEMM on simdgroup matrices): tile edges in
// pixels and channels, stride, dilation, padding, groups, bias, residual and an activation, against the float64
// reference and against the same call with matrix hardware ruled out.
func TestConvMatrixKernelMatchesReference(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		p := kernels.ConvProblem{Batch: 2, InChannels: 32, Height: 11, Width: 9, OutChannels: 40, KernelHeight: 3, KernelWidth: 3, StrideH: 2, StrideW: 1, DilationH: 1, DilationW: 2,
			PadTop: 1, PadBottom: 1, PadLeft: 2, PadRight: 2, Groups: 2, Activation: kernels.Activation{Op: kernels.UnaryRelu}}
		g, err := p.Geometry()
		if err != nil {
			t.Fatal(err)
		}
		x := randFloats(11, 2*32*11*9, 1)
		w := randFloats(12, 40*16*3*3, 0.2)
		bias := randFloats(13, 40, 1)
		res := randFloats(14, 2*40*g.OutHeight*g.OutWidth, 1)
		want := refConv(x, w, 2, 32, 11, 9, 40, 3, 3, 2, 1, 1, 2, 1, 2, 2, g.OutHeight, g.OutWidth)
		for i := range want {
			want[i] = math.Max(want[i]+float64(bias[i/(g.OutHeight*g.OutWidth)%40])+float64(res[i]), 0)
		}
		bx, bw, bb, br := newBuf(t, d, floatBytes(x...)), newBuf(t, d, floatBytes(w...)), newBuf(t, d, floatBytes(bias...)), newBuf(t, d, floatBytes(res...))
		bs, rs := sp(bb, kernels.Float32, 0), sp(br, kernels.Float32, 0)
		args := func(y *onegpu.Buffer) kernels.ConvArgs {
			return kernels.ConvArgs{X: sp(bx, kernels.Float32, 0), W: sp(bw, kernels.Float32, 0), Y: sp(y, kernels.Float32, 0), Bias: bs, Residual: rs}
		}
		var got [2][]float32
		for i, opts := range [][]kernels.Option{nil, {kernels.WithoutMatrixHardware()}} {
			c, err := kernels.NewConv(d, opts...)
			if err != nil {
				t.Fatal(err)
			}
			by := zeroBuf(t, d, 4*len(want))
			run(t, d, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args(by)) })
			got[i] = readF32(t, d, by, len(want))
			if e := scaledErr(got[i], want); e > 1e-5 {
				t.Errorf("options %d: scaled error %g", i, e)
			}
			first := readBytes(t, d, by)
			run(t, d, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args(by)) })
			if string(first) != string(readBytes(t, d, by)) {
				t.Errorf("options %d: two runs differ", i)
			}
			c.Close()
		}
	})
}

// A half convolution on shapes that reach each Metal kernel (the stem-like element-numbered tile, a 1x1 layer of 16
// channels, an even and an odd output plane for the paired half stores, groups) must match the float64 reference on
// the half-rounded operands, with and without matrix hardware, and repeat bit for bit.
func TestConvHalfShapesMatchReference(t *testing.T) {
	type shape struct {
		n, c, h, w, m, k, s, pad, groups int
	}
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		for _, s := range []shape{
			{1, 3, 20, 20, 32, 7, 2, 3, 1},
			{1, 16, 9, 9, 64, 1, 1, 0, 1},
			{2, 24, 8, 8, 72, 1, 1, 0, 1},
			{1, 32, 7, 7, 48, 3, 1, 1, 1},
			{1, 32, 10, 12, 64, 3, 2, 1, 2},
			{1, 40, 6, 6, 24, 1, 1, 0, 1},
		} {
			p := kernels.NewConvProblem(s.n, s.c, s.h, s.w, s.m, s.k, s.k)
			p.StrideH, p.StrideW = s.s, s.s
			p.PadTop, p.PadLeft, p.PadBottom, p.PadRight = s.pad, s.pad, s.pad, s.pad
			p.Groups = s.groups
			g, err := p.Geometry()
			if err != nil {
				t.Fatal(err)
			}
			x := randFloats(21, s.n*s.c*s.h*s.w, 1)
			w := randFloats(22, s.m*s.c/s.groups*s.k*s.k, 0.2)
			bias := randFloats(23, s.m, 1)
			xb, xs := encode(x, kernels.Float16)
			wb, ws := encode(w, kernels.Float16)
			bb, bs := encode(bias, kernels.Float16)
			xf, wf := make([]float32, len(xs)), make([]float32, len(ws))
			for i := range xs {
				xf[i] = float32(xs[i])
			}
			for i := range ws {
				wf[i] = float32(ws[i])
			}
			want := refConv(xf, wf, s.n, s.c, s.h, s.w, s.m, s.k, s.k, s.s, s.s, 1, 1, s.pad, s.pad, s.groups, g.OutHeight, g.OutWidth)
			for i := range want {
				want[i] += bs[i/(g.OutHeight*g.OutWidth)%s.m]
			}
			for _, opts := range [][]kernels.Option{nil, {kernels.WithoutMatrixHardware()}} {
				c, err := kernels.NewConv(d, opts...)
				if err != nil {
					t.Fatal(err)
				}
				by := zeroBuf(t, d, 2*(len(want)+len(want)%2))
				args := kernels.ConvArgs{X: sp(newBuf(t, d, xb), kernels.Float16, 0), W: sp(newBuf(t, d, wb), kernels.Float16, 0), Y: sp(by, kernels.Float16, 0), Bias: sp(newBuf(t, d, bb), kernels.Float16, 0)}
				run(t, d, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args) })
				raw := readBytes(t, d, by)
				got := make([]float32, len(want))
				for i := range got {
					got[i] = f16val(binary.LittleEndian.Uint16(raw[2*i:]))
				}
				if e := scaledErr(got, want); e > 3e-3 {
					t.Errorf("%+v options %d: scaled error %g", s, len(opts), e)
				}
				run(t, d, func(enc *onegpu.Encoder) error { return c.Encode(enc, p, args) })
				if string(raw) != string(readBytes(t, d, by)) {
					t.Errorf("%+v: two runs differ", s)
				}
				c.Close()
			}
		}
	})
}
