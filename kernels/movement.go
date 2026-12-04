package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// A view reads a source by strides: out[coord] = source[base + sum(coord_d * stride_d)] over the dimensions of
// shape. Transposes, slices and expands are views; they share one kernel.
type view struct {
	shape   []int
	strides []int
	base    int
}

// extent returns the lowest and highest source element index the view reads (an empty view has none).
func (v view) extent() (lo, hi int, ok bool) {
	lo, hi = v.base, v.base
	for i, d := range v.shape {
		if d == 0 {
			return 0, 0, false
		}
		span := (d - 1) * v.strides[i]
		if span < 0 {
			lo += span
		} else {
			hi += span
		}
	}
	return lo, hi, true
}

// movement copies views for the Transpose and Layout families.
type movement struct{ e *engine }

// copyView records out = view of x. x gives the source buffer and type, out the destination (same type), and the view
// the geometry; the source range the view reaches is checked against its buffer, the output range against its own.
func (m movement) copyView(enc *onegpu.Encoder, name string, x Span, v view, out Span) error {
	n := numel(v.shape)
	if n < 0 {
		return shapeErr(name, "output", "the output shape has more than 2^31-1 elements")
	}
	if x.Type != out.Type {
		return shapeErr(name, "type", "input and output must hold one element type")
	}
	lo, hi, nonEmpty := v.extent()
	lo, hi = lo+x.Offset, hi+x.Offset
	inLen, err := m.e.buf(name, "input", x.Buffer, x.Type)
	if err != nil {
		return err
	}
	if nonEmpty && (lo < 0 || hi >= inLen) {
		return shapeErr(name, "input", "the view reaches elements "+itoa(lo)+".."+itoa(hi)+" of a buffer of "+itoa(inLen)+" elements")
	}
	if err := m.e.span(name, "output", out, n); err != nil {
		return err
	}
	if nonEmpty {
		if err := outOverlap(name, out, n, Span{x.Buffer, x.Type, lo}, hi-lo+1, false); err != nil {
			return err
		}
	}
	if n == 0 {
		return nil
	}
	dims, strides := mergeView(v.shape, v.strides)
	if len(dims) > maxMerged {
		return shapeErr(name, "shape", "needs "+itoa(len(dims))+" dimensions after merging; the limit is "+itoa(maxMerged))
	}
	threads := n
	if out.Type.Size() < 8 {
		threads = wordThreads(out, n)
	}
	gx, gy, err := m.e.grid(name, threads)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(n), uint32(x.Offset+v.base), uint32(out.Offset), uint32(out.Type.Size()), gx, 0, 0, 0)
	w.ints(dims, 6)
	for i := 0; i < 6; i++ {
		if i < len(strides) {
			w.u32(uint32(int32(strides[i])))
		} else {
			w.u32(0)
		}
	}
	return m.e.record(enc, step{entry: shaders.MvCopyMvCopy, bufs: [8]*onegpu.Buffer{x.Buffer, nil, out.Buffer}, push: w.b, gx: gx, gy: gy})
}

// mergeView drops size-1 dimensions and merges neighbours that walk the source contiguously.
func mergeView(shape, strides []int) (dims, st []int) {
	for i, d := range shape {
		if d == 1 {
			continue
		}
		if n := len(dims); n > 0 && st[n-1] == strides[i]*d {
			dims[n-1] *= d
			st[n-1] = strides[i]
			continue
		}
		dims = append(dims, d)
		st = append(st, strides[i])
	}
	return dims, st
}

// rowMajorStrides returns the element strides of a dense shape.
func rowMajorStrides(shape []int) []int {
	s := make([]int, len(shape))
	stride := 1
	for i := len(shape) - 1; i >= 0; i-- {
		s[i] = stride
		stride *= shape[i]
	}
	return s
}

// normAxis maps an axis in [-rank, rank) to [0, rank); ok is false outside.
func normAxis(axis, rank int) (int, bool) {
	if axis < -rank || axis >= rank {
		return 0, false
	}
	if axis < 0 {
		axis += rank
	}
	return axis, true
}
