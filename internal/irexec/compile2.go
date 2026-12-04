package irexec

import (
	"recursiveai.org/go/oneshader/ir"
)

func isByteSpace(s ir.Space) bool {
	return s == ir.SpaceStorage || s == ir.SpaceUniform || s == ir.SpacePushConstant
}

// memFor describes loads and stores through a pointer of type pt.
func (c *compiler) memFor(pt *ir.Type) (*memAcc, error) {
	elem := pt.Elem
	n, err := c.slots(elem.Plain())
	if err != nil {
		return nil, err
	}
	m := &memAcc{space: pt.Space, n: int32(n), byteSpace: isByteSpace(pt.Space)}
	if m.byteSpace {
		if err := c.leaves(elem, 0, 0, false, 0, &m.leaves); err != nil {
			return nil, err
		}
	}
	return m, nil
}

// leaves lists the scalars of type t in slot order with their byte offsets from byteBase. rowMajor and mstride come
// from the struct member that holds a matrix (and carry through arrays of matrices).
func (c *compiler) leaves(t *ir.Type, byteBase, slotBase int, rowMajor bool, mstride int, out *[]leaf) error {
	if len(*out) > c.lim.MaxSlots {
		return unsup("a type of more than %d scalars", c.lim.MaxSlots)
	}
	switch t.Kind {
	case ir.KBool, ir.KInt, ir.KFloat:
		k, ok := kindOf(t)
		if !ok {
			return unsup("scalar type %s", t)
		}
		*out = append(*out, leaf{slot: int32(slotBase), off: int32(byteBase), k: k})
	case ir.KVector:
		k, ok := kindOf(t)
		if !ok {
			return unsup("vector type %s", t)
		}
		for i := 0; i < t.N; i++ {
			*out = append(*out, leaf{slot: int32(slotBase + i), off: int32(byteBase + i*k.size()), k: k})
		}
	case ir.KMatrix:
		k, ok := kindOf(t)
		if !ok {
			return unsup("matrix type %s", t)
		}
		es := k.size()
		if mstride == 0 {
			mstride = 16
		}
		for r := 0; r < t.Rows; r++ {
			for cc := 0; cc < t.Cols; cc++ {
				off := cc*mstride + r*es
				if rowMajor {
					off = r*mstride + cc*es
				}
				*out = append(*out, leaf{slot: int32(slotBase + r*t.Cols + cc), off: int32(byteBase + off), k: k})
			}
		}
	case ir.KArray:
		if t.N == 0 {
			return unsup("loading a runtime-sized array")
		}
		es, err := c.slots(t.Elem)
		if err != nil {
			return err
		}
		stride := t.Stride
		if stride == 0 {
			stride = c.bytesOf(t.Elem)
		}
		for i := 0; i < t.N; i++ {
			if err := c.leaves(t.Elem, byteBase+i*stride, slotBase+i*es, rowMajor, mstride, out); err != nil {
				return err
			}
		}
	case ir.KStruct:
		so := slotBase
		bo := byteBase
		for _, f := range t.Fields {
			off := bo
			if t.Layout {
				off = byteBase + f.Offset
			}
			if err := c.leaves(f.Type, off, so, f.RowMajor, f.MatrixStride, out); err != nil {
				return err
			}
			n, err := c.slots(f.Type)
			if err != nil {
				return err
			}
			so += n
			bo = off + c.bytesOf(f.Type)
		}
	default:
		return unsup("loading %s", t)
	}
	return nil
}

func constIdx(v ir.Value) (int64, bool) {
	k, ok := v.(*ir.Const)
	if !ok || k.Kind != ir.ConstScalar || k.Ty.Kind != ir.KInt {
		return 0, false
	}
	if k.Ty.Signed {
		s := uint(64 - k.Ty.Width)
		return int64(k.Bits<<s) >> s, true
	}
	return int64(k.Bits), true
}

func (fc *fcomp) chain(in *ir.Inst) (*memAcc, error) {
	c := fc.c
	base := in.Args[0]
	pt := base.Type()
	m := &memAcc{space: pt.Space, byteSpace: isByteSpace(pt.Space)}
	cur := pt.Elem
	idxs := in.Args[1:]
	rowMajor, mstride := false, 0
	step := func(ix ir.Value, slotMul, byteMul, resMul int64) error {
		if v, ok := constIdx(ix); ok {
			m.slot0 += v * slotMul
			m.byte0 += v * byteMul
			m.res0 += v * resMul
			return nil
		}
		k, err := laneKind(ix.Type())
		if err != nil {
			return err
		}
		m.steps = append(m.steps, chainStep{dyn: fc.slot(ix), k: k, slotMul: slotMul, byteMul: byteMul, resMul: resMul})
		return nil
	}
	if g, ok := base.(*ir.Global); ok && (g.Space == ir.SpaceStorage || g.Space == ir.SpaceUniform || g.Space == ir.SpaceUniformConstant) && cur.Kind == ir.KArray {
		if err := step(idxs[0], 0, 0, 1); err != nil {
			return nil, err
		}
		cur = cur.Elem
		idxs = idxs[1:]
	}
	for _, ix := range idxs {
		switch cur.Kind {
		case ir.KStruct:
			j, _ := constIdx(ix)
			so := 0
			for i := 0; i < int(j); i++ {
				so += c.mustSlots(cur.Fields[i].Type)
			}
			f := cur.Fields[j]
			m.slot0 += int64(so)
			if cur.Layout {
				m.byte0 += int64(f.Offset)
			} else {
				for i := 0; i < int(j); i++ {
					m.byte0 += int64(c.bytesOf(cur.Fields[i].Type))
				}
			}
			rowMajor, mstride = f.RowMajor, f.MatrixStride
			cur = f.Type
		case ir.KArray:
			stride := cur.Stride
			if stride == 0 {
				stride = c.bytesOf(cur.Elem)
			}
			if err := step(ix, int64(c.mustSlots(cur.Elem)), int64(stride), 0); err != nil {
				return nil, err
			}
			cur = cur.Elem
		case ir.KVector:
			k, ok := kindOf(cur)
			if !ok {
				return nil, unsup("vector type %s", cur)
			}
			if err := step(ix, 1, int64(k.size()), 0); err != nil {
				return nil, err
			}
			cur = cur.Elem
		case ir.KMatrix:
			if m.byteSpace && !rowMajor {
				return nil, unsup("indexing a column-major matrix by row in a buffer")
			}
			if mstride == 0 {
				mstride = 16
			}
			if err := step(ix, int64(cur.Cols), int64(mstride), 0); err != nil {
				return nil, err
			}
			cur = c.mod.Types.RowType(cur)
		default:
			return nil, unsup("access chain into %s", cur)
		}
	}
	return m, nil
}

func (fc *fcomp) intrinsic(in *ir.Inst, dst int32) error {
	k := ir.Intrinsic(in.Kind)
	a0 := in.Args[0].Type()
	arg := func(i int) int32 { return fc.slot(in.Args[i]) }
	n := int32(in.Ty.Components())
	switch k {
	case ir.IntrDeterminant, ir.IntrInverse:
		return unsup("matrix %s", k)
	case ir.IntrPackHalf2x16:
		fc.add(inst{op: xPack, dst: dst, a: arg(0)})
		return nil
	case ir.IntrUnpackHalf2x16:
		fc.add(inst{op: xUnpack, dst: dst, a: arg(0)})
		return nil
	case ir.IntrDot4AddI8Packed, ir.IntrDot4AddU8Packed:
		fc.add(inst{op: xDot4, dst: dst, a: arg(0), b: arg(1), c: arg(2), sub: uint8(k)})
		return nil
	}
	kd, err := laneKind(a0)
	if err != nil {
		return err
	}
	switch k {
	case ir.IntrLength, ir.IntrDistance, ir.IntrNormalize, ir.IntrCross, ir.IntrReflect, ir.IntrRefract, ir.IntrFaceForward:
		v := inst{op: xVec, k: kd, n: int32(a0.Components()), dst: dst, a: arg(0), sub: uint8(k)}
		if len(in.Args) > 1 {
			v.b = arg(1)
		}
		if len(in.Args) > 2 {
			v.c = arg(2)
		}
		fc.add(v)
		return nil
	case ir.IntrIsNan, ir.IntrIsInf:
		isNan := k == ir.IntrIsNan
		f := func(a uint64) uint64 {
			x := fget(kd, a)
			if isNan {
				return b2u(x != x)
			}
			return b2u(x > maxF64 || x < -maxF64)
		}
		fc.add(inst{op: xUn, n: n, dst: dst, a: arg(0), sa: 1, f1: f})
		return nil
	}
	if f := f1Func(k, kd); kd.isFloat() && f != nil {
		fc.add(inst{op: xUn, n: n, dst: dst, a: arg(0), sa: 1, f1: f})
		return nil
	}
	if f := i1Func(k, kd); !kd.isFloat() && f != nil {
		fc.add(inst{op: xUn, n: n, dst: dst, a: arg(0), sa: 1, f1: f})
		return nil
	}
	if len(in.Args) == 2 {
		var f func(a, b uint64) uint64
		if kd.isFloat() {
			f = f2Func(k, kd)
		} else {
			f = i2Func(k, kd)
		}
		if f != nil {
			fc.add(inst{op: xBin, k: kd, n: n, dst: dst, a: arg(0), b: arg(1), sa: 1, sb: 1, f2: f})
			return nil
		}
	}
	if len(in.Args) == 3 {
		var f func(a, b, c uint64) uint64
		if kd.isFloat() {
			f = f3Func(k, kd)
		} else {
			f = i3Func(k, kd)
		}
		if f != nil {
			fc.add(inst{op: xTern, k: kd, n: n, dst: dst, a: arg(0), b: arg(1), c: arg(2), sa: 1, sb: 1, sc: 1, f3: f})
			return nil
		}
	}
	return unsup("intrinsic %s on %s", k, a0)
}

const maxF64 = 1.7976931348623157e308

func (fc *fcomp) wave(in *ir.Inst, dst int32) error {
	k := ir.WaveKind(in.Kind)
	w := inst{op: xWave, sub: in.Kind, dst: dst}
	if len(in.Args) > 0 {
		w.a = fc.slot(in.Args[0])
		kd, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		w.k = kd
		w.n = int32(in.Args[0].Type().Components())
	}
	if len(in.Args) > 1 {
		w.b = fc.slot(in.Args[1])
	}
	switch k {
	case ir.WaveSum, ir.WavePrefixSum:
		w.f2 = binFunc(ir.OpAdd, w.k)
	case ir.WaveProduct, ir.WavePrefixProduct:
		w.f2 = binFunc(ir.OpMul, w.k)
	case ir.WaveMin:
		w.f2 = minmax(ir.IntrMin, w.k)
	case ir.WaveMax:
		w.f2 = minmax(ir.IntrMax, w.k)
	case ir.WaveBitAnd:
		w.f2 = ibin(ir.OpAnd, w.k)
	case ir.WaveBitOr:
		w.f2 = ibin(ir.OpOr, w.k)
	case ir.WaveBitXor:
		w.f2 = ibin(ir.OpXor, w.k)
	case ir.WaveAllEqual:
		w.f2 = binFunc(ir.OpEq, w.k)
	}
	fc.c.p.usesWave = true
	fc.add(w)
	return nil
}

func minmax(in ir.Intrinsic, k kind) func(a, b uint64) uint64 {
	if k.isFloat() {
		return f2Func(in, k)
	}
	return i2Func(in, k)
}
