package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
	"recursiveai.org/go/oneshader/shader"
)

// IntegerOp is an arithmetic operation of [Integer.Binary].
type IntegerOp uint8

// The integer operations. Arithmetic wraps (two's complement). Div truncates toward zero, gives 0 for a zero divisor,
// and the smallest value divided by -1 is itself. Mod takes the divisor's sign and Fmod the dividend's; both give 0 for a
// divisor of 0 or -1.
const (
	IntAdd IntegerOp = iota
	IntSub
	IntMul
	IntDiv
	IntMod
	IntFmod
	IntMin
	IntMax
)

// IntegerUnaryOp is a unary integer function; both wrap, so the smallest value is its own negation and absolute value.
type IntegerUnaryOp uint8

// The unary integer functions.
const (
	IntNeg IntegerUnaryOp = iota
	IntAbs
)

// LogicOp is a bool operation of [Integer.Logic].
type LogicOp uint8

// The logic operations; any nonzero byte reads as true and outputs are 0 or 1.
const (
	LogicAnd LogicOp = iota
	LogicOr
	LogicXor
)

// Integer is the family for int32, int64 and bool tensors. One variant serves both modes: integer arithmetic has no
// order to fix and no atomics are used. int64 is two 32-bit words, so the device needs no 64-bit integer support.
type Integer struct{ e *engine }

// NewInteger creates the family for a device.
func NewInteger(dev *onegpu.Device, opts ...Option) (*Integer, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Integer{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (k *Integer) Bindings() Bindings { return k.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Integer) ReleaseBindings() { k.e.releaseBindings() }

// Close releases the family's pipelines and bind groups.
func (k *Integer) Close() error { return k.e.close() }

func (k *Integer) bcast(name string, a, b Tensor, out Span, outType Type, limit int) (bplan, error) {
	plan, _, err := planBroadcast(name, [][]int{a.Shape, b.Shape}, []string{"a", "b"}, limit)
	if err != nil {
		return plan, err
	}
	if err := k.e.tensor(name, "a", a); err != nil {
		return plan, err
	}
	if err := k.e.tensor(name, "b", b); err != nil {
		return plan, err
	}
	if out.Type != outType {
		return plan, shapeErr(name, "output", "must hold "+outType.String()+" elements")
	}
	if err := k.e.span(name, "output", out, plan.n); err != nil {
		return plan, err
	}
	for _, in := range []Tensor{a, b} {
		if err := outOverlap(name, out, plan.n, in.Span(), in.Len(), false); err != nil {
			return plan, err
		}
	}
	return plan, nil
}

func (k *Integer) run(enc *onegpu.Encoder, name string, entry *shader.Entry, a, b, out *onegpu.Buffer, p pushArgs, plan *bplan, threads int) error {
	gx, gy, err := k.e.grid(name, threads)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(p.n), uint32(p.aoff), uint32(p.boff), uint32(p.ooff), p.op, p.ty, gx, 0, p.v0, p.v1, p.v2, p.v3)
	if plan != nil {
		plan.push(&w, 6)
	} else {
		w.zeros(18)
	}
	return k.e.record(enc, step{entry: entry, bufs: [8]*onegpu.Buffer{a, b, out}, push: w.b, gx: gx, gy: gy})
}

type pushArgs struct {
	n, aoff, boff, ooff int
	op, ty              uint32
	v0, v1, v2, v3      uint32
}

// Binary records out = a op b with broadcasting for int32 or int64 tensors of one type (the output has it too). The
// shapes merge to at most 6 dimensions.
func (k *Integer) Binary(enc *onegpu.Encoder, op IntegerOp, a, b Tensor, out Span) error {
	defer k.e.lock()()
	const name = "Integer.Binary"
	if op > IntMax {
		return shapeErr(name, "op", "unknown operation")
	}
	if (a.Type != Int32 && a.Type != Int64) || a.Type != b.Type {
		return shapeErr(name, "type", "a and b must be int32 or int64 tensors of one type")
	}
	plan, err := k.bcast(name, a, b, out, a.Type, maxMerged)
	if err != nil || plan.n == 0 {
		return err
	}
	return k.run(enc, name, shaders.IntBinaryIntBinary, a.Buffer, b.Buffer, out.Buffer,
		pushArgs{plan.n, a.Offset, b.Offset, out.Offset, uint32(op), uint32(a.Type), 0, 0, 0, 0}, &plan, plan.n)
}

// Compare records out = a op b as a bool tensor, for int32, int64 or bool tensors of one type.
func (k *Integer) Compare(enc *onegpu.Encoder, op CompareOp, a, b Tensor, out Span) error {
	defer k.e.lock()()
	const name = "Integer.Compare"
	if op > CompareGreaterOrEqual {
		return shapeErr(name, "op", "unknown comparison")
	}
	if (a.Type != Int32 && a.Type != Int64 && a.Type != Bool) || a.Type != b.Type {
		return shapeErr(name, "type", "a and b must be int32, int64 or bool tensors of one type")
	}
	plan, err := k.bcast(name, a, b, out, Bool, maxMerged)
	if err != nil || plan.n == 0 {
		return err
	}
	return k.run(enc, name, shaders.IntCompareIntCompare, a.Buffer, b.Buffer, out.Buffer,
		pushArgs{plan.n, a.Offset, b.Offset, out.Offset, uint32(op), uint32(a.Type), 0, 0, 0, 0}, &plan, wordThreads(out, plan.n))
}

// Logic records out = a op b over bool tensors with broadcasting.
func (k *Integer) Logic(enc *onegpu.Encoder, op LogicOp, a, b Tensor, out Span) error {
	defer k.e.lock()()
	const name = "Integer.Logic"
	if op > LogicXor {
		return shapeErr(name, "op", "unknown operation")
	}
	if a.Type != Bool || b.Type != Bool {
		return shapeErr(name, "type", "a and b must be bool tensors")
	}
	plan, err := k.bcast(name, a, b, out, Bool, maxMerged)
	if err != nil || plan.n == 0 {
		return err
	}
	return k.run(enc, name, shaders.IntLogicIntLogic, a.Buffer, b.Buffer, out.Buffer,
		pushArgs{plan.n, a.Offset, b.Offset, out.Offset, uint32(op), uint32(Bool), 0, 0, 0, 0}, &plan, wordThreads(out, plan.n))
}

// Unary records y[i] = op(x[i]) for count int32 or int64 elements.
func (k *Integer) Unary(enc *onegpu.Encoder, op IntegerUnaryOp, x, y Span, count int) error {
	defer k.e.lock()()
	const name = "Integer.Unary"
	if op > IntAbs {
		return shapeErr(name, "op", "unknown operation")
	}
	if (x.Type != Int32 && x.Type != Int64) || x.Type != y.Type {
		return shapeErr(name, "type", "x and y must be int32 or int64 of one type")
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
	return k.run(enc, name, shaders.IntUnaryIntUnary, x.Buffer, nil, y.Buffer,
		pushArgs{count, x.Offset, 0, y.Offset, uint32(op), uint32(x.Type), 0, 0, 0, 0}, nil, count)
}

// Not records y[i] = !x[i] for count bool elements.
func (k *Integer) Not(enc *onegpu.Encoder, x, y Span, count int) error {
	defer k.e.lock()()
	const name = "Integer.Not"
	if x.Type != Bool || y.Type != Bool {
		return shapeErr(name, "type", "x and y must be bool tensors")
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
	return k.run(enc, name, shaders.IntNotIntNot, x.Buffer, nil, y.Buffer,
		pushArgs{count, x.Offset, 0, y.Offset, 0, uint32(Bool), 0, 0, 0, 0}, nil, wordThreads(y, count))
}

func (k *Integer) fill(enc *onegpu.Encoder, name string, out Span, count int, lo, hi uint32) error {
	if err := k.e.span(name, "output", out, count); err != nil {
		return err
	}
	if count == 0 {
		return nil
	}
	threads := count
	if out.Type.Size() < 8 {
		threads = wordThreads(out, count)
	}
	return k.run(enc, name, shaders.IntFillIntFill, nil, nil, out.Buffer,
		pushArgs{count, 0, 0, out.Offset, 0, uint32(out.Type), lo, hi, 0, 0}, nil, threads)
}

// FillInt records out[i] = value for count elements of an int32, uint32 or int64 range (value wraps to the type).
func (k *Integer) FillInt(enc *onegpu.Encoder, out Span, count int, value int64) error {
	defer k.e.lock()()
	const name = "Integer.FillInt"
	if out.Type != Int32 && out.Type != Uint32 && out.Type != Int64 {
		return shapeErr(name, "output", "must hold int32, uint32 or int64 elements")
	}
	return k.fill(enc, name, out, count, uint32(value), uint32(uint64(value)>>32))
}

// FillFloat records out[i] = value for count float32, float16 or bfloat16 elements, the value rounded to nearest even.
func (k *Integer) FillFloat(enc *onegpu.Encoder, out Span, count int, value float32) error {
	defer k.e.lock()()
	const name = "Integer.FillFloat"
	if !out.Type.isFloat() {
		return shapeErr(name, "output", "must hold float32, float16 or bfloat16 elements")
	}
	return k.fill(enc, name, out, count, floatBits(out.Type, value), 0)
}

// FillBool records out[i] = value for count bool elements.
func (k *Integer) FillBool(enc *onegpu.Encoder, out Span, count int, value bool) error {
	defer k.e.lock()()
	const name = "Integer.FillBool"
	if out.Type != Bool {
		return shapeErr(name, "output", "must be a bool tensor")
	}
	var v uint32
	if value {
		v = 1
	}
	return k.fill(enc, name, out, count, v, 0)
}

// RangeInt records out[i] = start + i*delta for count int32, uint32 or int64 elements, wrapping.
func (k *Integer) RangeInt(enc *onegpu.Encoder, out Span, count int, start, delta int64) error {
	defer k.e.lock()()
	const name = "Integer.RangeInt"
	if out.Type != Int32 && out.Type != Uint32 && out.Type != Int64 {
		return shapeErr(name, "output", "must hold int32, uint32 or int64 elements")
	}
	return k.rng(enc, name, out, count, uint64(start), uint64(delta))
}

// RangeFloat records out[i] = start + i*delta for count float32 elements, as two separately rounded float32 operations.
func (k *Integer) RangeFloat(enc *onegpu.Encoder, out Span, count int, start, delta float32) error {
	defer k.e.lock()()
	const name = "Integer.RangeFloat"
	if out.Type != Float32 {
		return shapeErr(name, "output", "must hold float32 elements")
	}
	return k.rng(enc, name, out, count, uint64(math.Float32bits(start)), uint64(math.Float32bits(delta)))
}

func (k *Integer) rng(enc *onegpu.Encoder, name string, out Span, count int, start, delta uint64) error {
	if err := k.e.span(name, "output", out, count); err != nil {
		return err
	}
	if count == 0 {
		return nil
	}
	return k.run(enc, name, shaders.IntRangeIntRange, nil, nil, out.Buffer,
		pushArgs{count, 0, 0, out.Offset, 0, uint32(out.Type), uint32(start), uint32(start >> 32), uint32(delta), uint32(delta >> 32)}, nil, count)
}

// RangeLengthInt returns the number of elements of the ONNX Range from start up to limit by delta,
// max(ceil((limit-start)/delta), 0), in exact integer arithmetic. A zero delta, and a length above 2^31-1, which no
// buffer holds, are a [*onegpu.ShapeError].
func RangeLengthInt(start, limit, delta int64) (int, error) {
	const op = "RangeLengthInt"
	if delta == 0 {
		return 0, shapeErr(op, "delta", "must not be zero")
	}
	positive := limit > start
	if limit == start || positive != (delta > 0) {
		return 0, nil
	}
	// the span and the step as magnitudes: |limit-start| needs 64 bits
	var span, step uint64
	if positive {
		span = uint64(limit) - uint64(start)
	} else {
		span = uint64(start) - uint64(limit)
	}
	if delta > 0 {
		step = uint64(delta)
	} else {
		step = -uint64(delta)
	}
	q := span / step
	if span%step != 0 {
		q++
	}
	if q > math.MaxInt32 {
		return 0, shapeErr(op, "limit", "the range has more than 2^31-1 elements")
	}
	return int(q), nil
}

// RangeLengthFloat returns the number of elements of the ONNX Range over float32 values,
// max(ceil((limit-start)/delta), 0) evaluated in float64 on the float32 values. A zero delta, a NaN, and a length
// above 2^31-1 are a [*onegpu.ShapeError].
func RangeLengthFloat(start, limit, delta float32) (int, error) {
	const op = "RangeLengthFloat"
	if delta == 0 {
		return 0, shapeErr(op, "delta", "must not be zero")
	}
	n := math.Ceil((float64(limit) - float64(start)) / float64(delta))
	if math.IsNaN(n) {
		return 0, shapeErr(op, "limit", "the range length is not a number")
	}
	if n <= 0 {
		return 0, nil
	}
	if n > math.MaxInt32 {
		return 0, shapeErr(op, "limit", "the range has more than 2^31-1 elements")
	}
	return int(n), nil
}
