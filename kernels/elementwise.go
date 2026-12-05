package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// BinaryOp is an arithmetic operation of [Elementwise.Binary].
type BinaryOp uint8

// The binary operations. BinaryMin and BinaryMax return NaN when either operand is NaN.
const (
	BinaryAdd BinaryOp = iota
	BinarySub
	BinaryMul
	BinaryDiv
	BinaryPow
	BinaryMin
	BinaryMax
)

// CompareOp is a comparison of [Elementwise.Compare] and [Integer.Compare]. Every comparison with a NaN is false.
type CompareOp uint8

// The comparisons.
const (
	CompareEqual CompareOp = iota
	CompareLess
	CompareGreater
	CompareLessOrEqual
	CompareGreaterOrEqual
)

// UnaryOp is a unary function of [Elementwise.Unary] and of a fused [Activation].
type UnaryOp uint8

// The unary functions. UnaryNeg and UnaryAbs act on the sign bit and UnaryRelu keeps NaN, so they are exact. UnaryGeluErf is
// x/2 (1 + erf(x/sqrt 2)), UnaryGeluTanh its tanh approximation, UnarySilu is x sigmoid(x), UnaryHardSigmoid is
// clamp(P0 x + P1, 0, 1), UnaryHardSwish is x clamp(x/6 + 1/2, 0, 1), UnaryClip is clamp(x, P0, P1) and UnaryLeakyRelu is x for x >= 0
// and P0 x otherwise.
const (
	UnaryIdentity UnaryOp = iota
	UnaryNeg
	UnaryAbs
	UnarySqrt
	UnaryReciprocal
	UnaryExp
	UnaryLog
	UnaryTanh
	UnaryErf
	UnarySigmoid
	UnaryRelu
	UnaryGeluErf
	UnaryGeluTanh
	UnarySilu
	UnaryHardSigmoid
	UnaryHardSwish
	UnaryClip
	UnaryLeakyRelu
	numUnary
)

// Activation is a unary function fused after a binary operation: the result is rounded to the element type, then the
// function is applied. P0 and P1 are the function's parameters (see [UnaryOp]). The zero value is [UnaryIdentity], no
// activation.
type Activation struct {
	Op     UnaryOp
	P0, P1 float32
}

const activationNone = 255

// Elementwise is the element-wise family: binary operations with ONNX broadcasting, unary functions, comparisons,
// Where and Cast. Half and bfloat16 operands are computed in float32 and rounded once to nearest even. Both modes
// give the same bits.
type Elementwise struct{ e *engine }

// NewElementwise creates the family for a device.
func NewElementwise(dev *onegpu.Device, opts ...Option) (*Elementwise, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Elementwise{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (k *Elementwise) Bindings() Bindings { return k.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Elementwise) ReleaseBindings() { k.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (k *Elementwise) Close() error { return k.e.close() }

// outOverlap refuses an output range that partly overlaps an input range in one buffer. An output may overlap an input
// only with the same offset and extent when the input is read at the same index it writes (no broadcast); ranges that
// are disjoint must not share a 32-bit word either, since the output keeps its neighbours by rewriting whole words.
func outOverlap(op string, out Span, outCount int, in Span, inCount int, identity bool) error {
	if out.Buffer != in.Buffer || outCount == 0 || inCount == 0 {
		return nil
	}
	os, is := uint64(out.Type.Size()), uint64(in.Type.Size())
	oa, ob := uint64(out.Offset)*os, uint64(out.Offset+outCount)*os
	ia, ib := uint64(in.Offset)*is, uint64(in.Offset+inCount)*is
	if oa == ia && ob == ib && identity && os == is {
		return nil
	}
	if oa < ib && ia < ob {
		return shapeErr(op, "output", "overlaps an input; they may share a buffer only with the same offset and extent")
	}
	if os < 4 || is < 4 {
		if oa/4 <= (ib-1)/4 && ia/4 <= (ob-1)/4 {
			return shapeErr(op, "output", "shares a 32-bit word with an input in the same buffer")
		}
	}
	return nil
}

func sameShape(a, b []int) bool {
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

func (k *Elementwise) checkOut(op string, out Span, n int, ins ...Tensor) error {
	if err := k.e.span(op, "output", out, n); err != nil {
		return err
	}
	return nil
}

// BinaryProblem describes one [Elementwise.Binary] call: Out = Activation(A Op B) with ONNX broadcasting. A and B are
// float32, float16 or bfloat16 tensors of one type, which Out has too. Out holds the broadcast shape's elements from
// its offset. Inputs have rank up to 8 and must merge to at most 6 dimensions.
type BinaryProblem struct {
	Op         BinaryOp
	A, B       Tensor
	Out        Span
	Activation Activation
}

// UnaryProblem describes one [Elementwise.Unary] call: Y[i] = Op(X[i]) for Count elements. X and Y are float32, float16
// or bfloat16 of one type; they may be the same range. P0 and P1 are the function's parameters (see [UnaryOp]).
type UnaryProblem struct {
	Op     UnaryOp
	X, Y   Span
	Count  int
	P0, P1 float32
}

// Binary records the call described by p.
func (k *Elementwise) Binary(enc *onegpu.Encoder, p BinaryProblem) error {
	const name = "Elementwise.Binary"
	defer k.e.lock()()
	op, a, b, out := p.Op, p.A, p.B, p.Out
	var act *Activation
	if p.Activation.Op != UnaryIdentity {
		act = &p.Activation
	}
	if op > BinaryMax {
		return shapeErr(name, "op", "unknown operation")
	}
	if !a.Type.isFloat() || a.Type != b.Type || a.Type != out.Type {
		return shapeErr(name, "type", "a, b and output must be float32, float16 or bfloat16 of one type")
	}
	if act != nil && act.Op >= numUnary {
		return shapeErr(name, "activation", "unknown function")
	}
	plan, outShape, err := planBroadcast(name, [][]int{a.Shape, b.Shape}, []string{"a", "b"}, maxMerged)
	if err != nil {
		return err
	}
	if err := k.e.tensor(name, "a", a); err != nil {
		return err
	}
	if err := k.e.tensor(name, "b", b); err != nil {
		return err
	}
	if err := k.checkOut(name, out, plan.n); err != nil {
		return err
	}
	for _, in := range []Tensor{a, b} {
		if err := outOverlap(name, out, plan.n, in.Span(), in.Len(), sameShape(in.Shape, outShape)); err != nil {
			return err
		}
	}
	if plan.n == 0 {
		return nil
	}
	gx, gy, err := k.e.grid(name, wordThreads(out, plan.n))
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(plan.n), uint32(a.Offset), uint32(b.Offset), uint32(out.Offset), uint32(op))
	if act != nil {
		w.u32(uint32(act.Op), math.Float32bits(act.P0), math.Float32bits(act.P1))
	} else {
		w.u32(activationNone, 0, 0)
	}
	w.u32(uint32(a.Type), gx, 0, 0)
	plan.push(&w, 6)
	return k.e.record(enc, step{entry: shaders.EwBinaryEWBinary, bufs: [8]*onegpu.Buffer{a.Buffer, b.Buffer, out.Buffer}, push: w.b, gx: gx, gy: gy})
}

// wordThreads is how many invocations cover n output elements: one per 32-bit word the range touches.
func wordThreads(out Span, n int) int {
	lanes := 4 / out.Type.Size()
	if lanes < 1 {
		lanes = 1
	}
	return (out.Offset+n-1)/lanes - out.Offset/lanes + 1
}

// Unary records the call described by p.
func (k *Elementwise) Unary(enc *onegpu.Encoder, p UnaryProblem) error {
	const name = "Elementwise.Unary"
	defer k.e.lock()()
	op, x, y, count, p0, p1 := p.Op, p.X, p.Y, p.Count, p.P0, p.P1
	if op >= numUnary {
		return shapeErr(name, "op", "unknown function")
	}
	if !x.Type.isFloat() || x.Type != y.Type {
		return shapeErr(name, "type", "x and y must be float32, float16 or bfloat16 of one type")
	}
	if err := k.e.span(name, "x", x, count); err != nil {
		return err
	}
	if err := k.e.span(name, "y", y, count); err != nil {
		return err
	}
	if err := outOverlapIdentity(name, y, count, x); err != nil {
		return err
	}
	if count == 0 {
		return nil
	}
	gx, gy, err := k.e.grid(name, wordThreads(y, count))
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(count), uint32(x.Offset), uint32(y.Offset), uint32(op))
	w.f32(p0)
	w.f32(p1)
	w.u32(uint32(x.Type), gx)
	return k.e.record(enc, step{entry: shaders.EwUnaryEWUnary, bufs: [8]*onegpu.Buffer{x.Buffer, y.Buffer}, push: w.b, gx: gx, gy: gy})
}

func outOverlapIdentity(op string, out Span, n int, in Span) error {
	return outOverlap(op, out, n, in, n, true)
}

// Compare records out = a op b as a bool tensor (one byte, 0 or 1) with broadcasting. a and b are float32, float16 or
// bfloat16 of one type; out is [Bool] and holds the broadcast shape's elements.
func (k *Elementwise) Compare(enc *onegpu.Encoder, op CompareOp, a, b Tensor, out Span) error {
	const name = "Elementwise.Compare"
	defer k.e.lock()()
	if op > CompareGreaterOrEqual {
		return shapeErr(name, "op", "unknown comparison")
	}
	if !a.Type.isFloat() || a.Type != b.Type || out.Type != Bool {
		return shapeErr(name, "type", "a and b must be float32, float16 or bfloat16 of one type and the output a bool tensor")
	}
	plan, _, err := planBroadcast(name, [][]int{a.Shape, b.Shape}, []string{"a", "b"}, maxMerged)
	if err != nil {
		return err
	}
	if err := k.e.tensor(name, "a", a); err != nil {
		return err
	}
	if err := k.e.tensor(name, "b", b); err != nil {
		return err
	}
	if err := k.e.span(name, "output", out, plan.n); err != nil {
		return err
	}
	for _, in := range []Tensor{a, b} {
		if err := outOverlap(name, out, plan.n, in.Span(), in.Len(), false); err != nil {
			return err
		}
	}
	if plan.n == 0 {
		return nil
	}
	gx, gy, err := k.e.grid(name, wordThreads(out, plan.n))
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(plan.n), uint32(a.Offset), uint32(b.Offset), uint32(out.Offset), uint32(op), uint32(a.Type), gx, 0)
	plan.push(&w, 6)
	return k.e.record(enc, step{entry: shaders.EwCompareEWCompare, bufs: [8]*onegpu.Buffer{a.Buffer, b.Buffer, out.Buffer}, push: w.b, gx: gx, gy: gy})
}

// Where records out = cond ? a : b with broadcasting over the three shapes. cond is a bool tensor; a, b and out hold
// elements of one two-, four- or eight-byte type. The shapes merge to at most 5 dimensions.
func (k *Elementwise) Where(enc *onegpu.Encoder, cond, a, b Tensor, out Span) error {
	defer k.e.lock()()
	const name = "Elementwise.Where"
	if cond.Type != Bool {
		return shapeErr(name, "cond", "must be a bool tensor")
	}
	if a.Type != b.Type || a.Type != out.Type || a.Type.Size() == 1 || !a.Type.valid() {
		return shapeErr(name, "type", "a, b and output must be one two-, four- or eight-byte type")
	}
	plan, _, err := planBroadcast(name, [][]int{cond.Shape, a.Shape, b.Shape}, []string{"cond", "a", "b"}, 5)
	if err != nil {
		return err
	}
	for i, t := range []Tensor{cond, a, b} {
		if err := k.e.tensor(name, []string{"cond", "a", "b"}[i], t); err != nil {
			return err
		}
	}
	if err := k.e.span(name, "output", out, plan.n); err != nil {
		return err
	}
	for _, in := range []Tensor{cond, a, b} {
		if err := outOverlap(name, out, plan.n, in.Span(), in.Len(), false); err != nil {
			return err
		}
	}
	if plan.n == 0 {
		return nil
	}
	threads := plan.n
	if out.Type.Size() < 8 {
		threads = wordThreads(out, plan.n)
	}
	gx, gy, err := k.e.grid(name, threads)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(plan.n), uint32(cond.Offset), uint32(a.Offset), uint32(b.Offset), uint32(out.Offset), uint32(out.Type), gx, 0)
	plan.push(&w, 5)
	return k.e.record(enc, step{entry: shaders.EwWhereEWWhere, bufs: [8]*onegpu.Buffer{cond.Buffer, a.Buffer, b.Buffer, out.Buffer}, push: w.b, gx: gx, gy: gy})
}

// Cast records dst[i] = src[i] converted to dst's type, for count elements. Types: float32, float16, bfloat16, int32,
// int64 and bool. Floats round to nearest even; float to integer truncates toward zero, saturates and sends NaN to 0;
// anything to bool is "not equal to zero" (NaN counts, negative zero does not); bool to a number is 0 or 1.
func (k *Elementwise) Cast(enc *onegpu.Encoder, src, dst Span, count int) error {
	defer k.e.lock()()
	const name = "Elementwise.Cast"
	ok := func(t Type) bool { return t.isFloat() || t == Int32 || t == Int64 || t == Bool }
	if !ok(src.Type) || !ok(dst.Type) {
		return shapeErr(name, "type", "casts are between float32, float16, bfloat16, int32, int64 and bool")
	}
	if err := k.e.span(name, "source", src, count); err != nil {
		return err
	}
	if err := k.e.span(name, "destination", dst, count); err != nil {
		return err
	}
	if src.Type == dst.Type {
		if err := outOverlapIdentity(name, dst, count, src); err != nil {
			return err
		}
	} else if err := outOverlap(name, dst, count, src, count, false); err != nil {
		return err
	}
	if count == 0 {
		return nil
	}
	threads := count
	if dst.Type.Size() < 8 {
		threads = wordThreads(dst, count)
	}
	gx, gy, err := k.e.grid(name, threads)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(count), uint32(src.Offset), uint32(dst.Offset), uint32(src.Type), uint32(dst.Type), gx, 0, 0)
	return k.e.record(enc, step{entry: shaders.EwCastEWCast, bufs: [8]*onegpu.Buffer{src.Buffer, dst.Buffer}, push: w.b, gx: gx, gy: gy})
}
