package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// Layout is the family of ONNX Slice, Expand and Concat. Elements are copied bit for bit, so every element type
// works and both modes give the same bits. Slice and Concat refuse an output that overlaps an input range;
// Expand accepts one buffer as input and output when the element ranges are disjoint.
type Layout struct{ m movement }

// NewLayout creates the family for a device.
func NewLayout(dev *onegpu.Device, opts ...Option) (*Layout, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Layout{movement{e}}, nil
}

// Bindings returns the family's bind-group cache report.
func (k *Layout) Bindings() Bindings { return k.m.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Layout) ReleaseBindings() { k.m.e.releaseBindings() }

// Close releases the family's pipelines and bind groups.
func (k *Layout) Close() error { return k.m.e.close() }

// SliceGeometry computes the ONNX Slice (opset 13) of a tensor of the given shape: per sliced axis, negative starts and
// ends count from the end and are clamped to the axis; a negative step clamps start to [0, dim-1] and end to [-1,
// dim-1]. axes may be empty (the first len(starts) axes) and steps may be empty (all 1). It returns the output
// shape and, per dimension, the index of the first element and the step. Errors: [*onegpu.ShapeError] for lists of
// different lengths, an axis outside the rank or repeated, or a step of 0.
func SliceGeometry(shape []int, starts, ends []int64, axes []int, steps []int64) (out, first, step []int, err error) {
	const name = "Slice"
	rank := len(shape)
	if len(axes) == 0 {
		axes = make([]int, len(starts))
		for i := range axes {
			axes[i] = i
		}
	}
	if len(steps) == 0 {
		steps = make([]int64, len(axes))
		for i := range steps {
			steps[i] = 1
		}
	}
	if len(starts) != len(ends) || len(starts) != len(axes) || len(starts) != len(steps) {
		return nil, nil, nil, shapeErr(name, "starts", "starts, ends, axes and steps must have one length")
	}
	out = append([]int(nil), shape...)
	first = make([]int, rank)
	step = make([]int, rank)
	for i := range step {
		step[i] = 1
	}
	seen := make([]bool, rank)
	for i := range starts {
		ax, ok := normAxis(axes[i], rank)
		if !ok {
			return nil, nil, nil, shapeErr(name, "axes", "axis "+itoa(axes[i])+" is outside ["+itoa(-rank)+", "+itoa(rank)+")")
		}
		if seen[ax] {
			return nil, nil, nil, shapeErr(name, "axes", "axis "+itoa(ax)+" is repeated")
		}
		seen[ax] = true
		sp := steps[i]
		if sp == 0 {
			return nil, nil, nil, shapeErr(name, "steps", "a step of 0")
		}
		dim := int64(shape[ax])
		st, en := starts[i], ends[i]
		if st < 0 {
			st = addSat(st, dim)
		}
		if en < 0 {
			en = addSat(en, dim)
		}
		var n int64
		if sp > 0 {
			st, en = clamp64(st, 0, dim), clamp64(en, 0, dim)
			if en > st {
				n = (en - st) / sp
				if (en-st)%sp != 0 {
					n++
				}
			}
		} else {
			st, en = clamp64(st, 0, dim-1), clamp64(en, -1, dim-1)
			if st > en {
				asp := uint64(-sp)
				if sp == math.MinInt64 {
					asp = 1 << 63
				}
				n = int64((uint64(st-en) + asp - 1) / asp)
			}
		}
		stepClamped := sp
		if sp > math.MaxInt32 {
			stepClamped = math.MaxInt32
		} else if sp < -math.MaxInt32 {
			stepClamped = -math.MaxInt32
		}
		out[ax], first[ax], step[ax] = int(n), int(st), int(stepClamped)
	}
	return out, first, step, nil
}

func addSat(a, b int64) int64 { return a + b } // a is negative and b not, so the sum cannot overflow

func clamp64(v, lo, hi int64) int64 { return min(max(v, lo), hi) }

// SliceProblem is the ONNX Slice parameters: Starts and Ends have one entry per sliced axis; Axes names them (none means
// 0, 1, ... in order) and Steps gives the stride of each (none means 1). See [SliceGeometry] for the rules.
type SliceProblem struct {
	Starts, Ends []int64
	Axes         []int
	Steps        []int64
}

// Slice records out = x[starts:ends:steps] along axes (ONNX Slice; see [SliceGeometry] for the rules). The output is
// dense and holds the geometry's elements from out.Offset.
func (k *Layout) Slice(enc *onegpu.Encoder, x Tensor, p SliceProblem, out Span) error {
	const name = "Slice"
	defer k.m.e.lock()()
	starts, ends, axes, steps := p.Starts, p.Ends, p.Axes, p.Steps
	oshape, first, step, err := SliceGeometry(x.Shape, starts, ends, axes, steps)
	if err != nil {
		return err
	}
	if err := k.m.e.tensor(name, "input", x); err != nil {
		return err
	}
	in := rowMajorStrides(x.Shape)
	strides := make([]int, len(in))
	base := 0
	for i := range in {
		strides[i] = in[i] * step[i]
		base += first[i] * in[i]
	}
	return k.m.copyView(enc, name, x.Span(), view{shape: oshape, strides: strides, base: base}, out)
}

// Expand records out = x broadcast to outShape (ONNX Expand: shapes align on the right, a dimension of x is equal or
// 1). x may be in the output's buffer when the element ranges are disjoint; overlapping ranges are a
// [*onegpu.ShapeError] (operation Expand, argument output).
func (k *Layout) Expand(enc *onegpu.Encoder, x Tensor, outShape []int, out Span) error {
	const name = "Expand"
	defer k.m.e.lock()()
	if len(x.Shape) > len(outShape) {
		return shapeErr(name, "outShape", "has fewer dimensions than the input")
	}
	for _, d := range outShape {
		if d < 0 {
			return shapeErr(name, "outShape", "negative dimension")
		}
	}
	if err := k.m.e.tensor(name, "input", x); err != nil {
		return err
	}
	in := rowMajorStrides(x.Shape)
	strides := make([]int, len(outShape))
	off := len(outShape) - len(x.Shape)
	for j, d := range x.Shape {
		o := outShape[off+j]
		switch {
		case d == o:
			strides[off+j] = in[j]
		case d == 1:
		default:
			return shapeErr(name, "input", "shape "+shapeText(x.Shape)+" cannot expand to "+shapeText(outShape))
		}
	}
	return k.m.copyView(enc, name, x.Span(), view{shape: outShape, strides: strides}, out)
}

// ConcatInput is one input of [Layout.Concat]: a buffer range holding a dense tensor whose extent along the axis is
// AxisLen and whose other dimensions are the output's.
type ConcatInput struct {
	Buffer  *onegpu.Buffer
	Offset  int
	AxisLen int
}

// ConcatProblem describes [Layout.Concat]: Inputs joined along Axis (negative counts from the end) into a tensor of
// OutShape; the inputs and the output hold Type elements.
type ConcatProblem struct {
	Type     Type
	Inputs   []ConcatInput
	OutShape []int
	Axis     int
}

// Concat records out = the inputs joined along axis (negative counts from the end). outShape is the shape of the
// result; every input has the same type as out. Up to four inputs are read per pass and longer lists are chained, all
// in one compute pass. Inputs may share the output's buffer when their element ranges are disjoint from the output's.
func (k *Layout) Concat(enc *onegpu.Encoder, p ConcatProblem, out Span) error {
	const name = "Concat"
	defer k.m.e.lock()()
	typ, inputs, outShape, axis := p.Type, p.Inputs, p.OutShape, p.Axis
	if len(inputs) == 0 {
		return shapeErr(name, "inputs", "is empty")
	}
	if out.Type != typ {
		return shapeErr(name, "type", "the output must hold "+typ.String()+" elements")
	}
	ax, ok := normAxis(axis, len(outShape))
	if !ok {
		return shapeErr(name, "axis", "axis "+itoa(axis)+" is outside ["+itoa(-len(outShape))+", "+itoa(len(outShape))+")")
	}
	for _, d := range outShape {
		if d < 0 {
			return shapeErr(name, "outShape", "negative dimension")
		}
	}
	total := 0
	for i, in := range inputs {
		if in.AxisLen < 0 {
			return shapeErr(name, "inputs", "input "+itoa(i)+" has a negative axis length")
		}
		total += in.AxisLen
	}
	if total != outShape[ax] {
		return shapeErr(name, "inputs", "the axis lengths sum to "+itoa(total)+", the output has "+itoa(outShape[ax]))
	}
	outer, inner := 1, 1
	for i, d := range outShape {
		if i < ax {
			outer *= d
		} else if i > ax {
			inner *= d
		}
	}
	n := numel(outShape)
	if n < 0 {
		return shapeErr(name, "outShape", "more than 2^31-1 elements")
	}
	if err := k.m.e.span(name, "output", out, n); err != nil {
		return err
	}
	for i, in := range inputs {
		cnt := outer * in.AxisLen * inner
		sp := Span{in.Buffer, typ, in.Offset}
		if err := k.m.e.span(name, "inputs", sp, cnt); err != nil {
			return err
		}
		if err := outOverlap(name, out, n, sp, cnt, false); err != nil {
			return err
		}
		_ = i
	}
	if n == 0 {
		return nil
	}
	threads := n
	if typ.Size() < 8 {
		threads = wordThreads(out, n)
	}
	gx, gy, err := k.m.e.grid(name, threads)
	if err != nil {
		return err
	}
	var steps []step
	a0 := 0
	for c := 0; c < len(inputs); c += 4 {
		chunk := inputs[c:min(c+4, len(inputs))]
		var w pushWriter
		w.u32(uint32(n), uint32(out.Offset), uint32(typ.Size()), gx, uint32(inner), uint32(outShape[ax]), uint32(len(chunk)), 0)
		var starts, lens, offs [4]uint32
		bufs := [8]*onegpu.Buffer{out.Buffer, out.Buffer, out.Buffer, out.Buffer, out.Buffer}
		for j, in := range chunk {
			starts[j], lens[j], offs[j] = uint32(a0), uint32(in.AxisLen), uint32(in.Offset)
			bufs[j] = in.Buffer
			a0 += in.AxisLen
		}
		w.u32(starts[:]...)
		w.u32(lens[:]...)
		w.u32(offs[:]...)
		steps = append(steps, step{entry: shaders.MvConcatMvConcat, bufs: bufs, push: w.b, gx: gx, gy: gy})
	}
	return k.m.e.record(enc, steps...)
}
