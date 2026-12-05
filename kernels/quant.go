package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
	"recursiveai.org/go/oneshader/shader"
)

// QuantParams are the scale and zero point of [Quant.Dequantize] and [Quant.Quantize]. Scale is a float32 range: one
// value, or with PerAxis one per element of Axis (negative counts from the end). Zero is optional (default 0; a Span with no Buffer means absent) and has
// as many elements as Scale; its type is the quantized type.
type QuantParams struct {
	Scale   Span
	Zero    Span
	PerAxis bool
	Axis    int
}

// Quant is the quantization family: [Quant.Dequantize], [Quant.Quantize] and [Quant.Dynamic]. Every result is bit-exact
// (float32 output of Dequantize; Half output rounds that value to nearest even). Both modes give the same bits.
type Quant struct{ e *engine }

// NewQuant creates the family for a device.
func NewQuant(dev *onegpu.Device, opts ...Option) (*Quant, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Quant{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (q *Quant) Bindings() Bindings { return q.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (q *Quant) ReleaseBindings() { q.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (q *Quant) Close() error { return q.e.close() }

// quantCommon checks the scale and zero point against the shape and returns the geometry of the parameter lookup.
func (q *Quant) quantCommon(name string, x Tensor, p QuantParams, quantType Type, out Span) (inner, axisLen int, err error) {
	e := q.e
	n := x.Len()
	if n < 0 {
		return 0, 0, shapeErr(name, "x", "the shape has a negative dimension or more than 2^31-1 elements")
	}
	inner, axisLen = 1, 1
	count := 1
	if p.PerAxis {
		ax, ok := normAxis(p.Axis, len(x.Shape))
		if !ok {
			return 0, 0, shapeErr(name, "axis", "axis "+itoa(p.Axis)+" is outside ["+itoa(-len(x.Shape))+", "+itoa(len(x.Shape))+")")
		}
		axisLen, inner = x.Shape[ax], numel(x.Shape[ax+1:])
		count = axisLen
	}
	if p.Scale.Type != Float32 {
		return 0, 0, shapeErr(name, "scale", "must hold float32 elements")
	}
	if err := e.span(name, "scale", p.Scale, count); err != nil {
		return 0, 0, err
	}
	if p.Zero.Buffer != nil {
		if p.Zero.Type != quantType {
			return 0, 0, shapeErr(name, "zero", "must hold "+quantType.String()+" elements like the quantized tensor")
		}
		if err := e.span(name, "zero", p.Zero, count); err != nil {
			return 0, 0, err
		}
	}
	if err := e.tensor(name, "x", x); err != nil {
		return 0, 0, err
	}
	if err := e.span(name, "output", out, n); err != nil {
		return 0, 0, err
	}
	if err := outOverlap(name, out, n, x.Span(), n, false); err != nil {
		return 0, 0, err
	}
	return inner, axisLen, nil
}

func (q *Quant) quantRecord(name string, enc *onegpu.Encoder, entry stepEntry, x Tensor, p QuantParams, inner, axisLen int, out Span) error {
	n := x.Len()
	if n == 0 {
		return nil
	}
	gx, gy, err := q.e.grid(name, wordThreads(out, n))
	if err != nil {
		return err
	}
	zero, has := p.Scale, uint32(0)
	if p.Zero.Buffer != nil {
		zero, has = p.Zero, 1
	}
	per := uint32(0)
	if p.PerAxis {
		per = 1
	}
	var w pushWriter
	w.u32(uint32(n), uint32(x.Type), uint32(out.Type), gx, uint32(inner), uint32(axisLen), per, has)
	w.u32(uint32(x.Offset), uint32(out.Offset), uint32(p.Scale.Offset), uint32(zero.Offset))
	return q.e.record(enc, step{entry: entry, bufs: [8]*onegpu.Buffer{x.Buffer, p.Scale.Buffer, zero.Buffer, out.Buffer}, push: w.b, gx: gx, gy: gy})
}

// Dequantize records out = float(x - zero) * scale for the quantized tensor x ([Uint8], [Int8] or [Int32]) into a
// [Float32] or [Float16] range, with the subtraction wrapping in 32 bits.
func (q *Quant) Dequantize(enc *onegpu.Encoder, x Tensor, p QuantParams, out Span) error {
	defer q.e.lock()()
	const name = "Quant.Dequantize"
	if x.Type != Uint8 && x.Type != Int8 && x.Type != Int32 {
		return shapeErr(name, "type", "x must hold uint8, int8 or int32 elements")
	}
	if out.Type != Float32 && out.Type != Float16 {
		return shapeErr(name, "type", "the output must hold float32 or float16 elements")
	}
	inner, axisLen, err := q.quantCommon(name, x, p, x.Type, out)
	if err != nil {
		return err
	}
	return q.quantRecord(name, enc, shaders.QtDequantQtDequant, x, p, inner, axisLen, out)
}

// Quantize records out = saturate(round_half_even(x / scale) + zero) for a [Float32] or [Float16] tensor x into a
// [Uint8] or [Int8] range. The division is a correctly rounded float32 division, the zero point is added in float32,
// NaN goes to the lowest value of the output type and an infinity or a zero scale saturates.
func (q *Quant) Quantize(enc *onegpu.Encoder, x Tensor, p QuantParams, out Span) error {
	defer q.e.lock()()
	const name = "Quant.Quantize"
	if x.Type != Float32 && x.Type != Float16 {
		return shapeErr(name, "type", "x must hold float32 or float16 elements")
	}
	if out.Type != Uint8 && out.Type != Int8 {
		return shapeErr(name, "type", "the output must hold uint8 or int8 elements")
	}
	inner, axisLen, err := q.quantCommon(name, x, p, out.Type, out)
	if err != nil {
		return err
	}
	return q.quantRecord(name, enc, shaders.QtQuantQtQuant, x, p, inner, axisLen, out)
}

// DynamicQuantOutputs are the outputs of [Quant.Dynamic]: Y a [Uint8] range of count elements, Scale one [Float32]
// element and Zero one [Uint8] element.
type DynamicQuantOutputs struct{ Y, Scale, Zero Span }

// Dynamic records ONNX DynamicQuantizeLinear for count float32 elements of x: lo = min(0, min x), hi = max(0, max x),
// scale = (hi - lo) / 255, zero = clamp(round_half_even(-(lo / scale)), 0, 255) and y = clamp(round_half_even(x / scale) +
// zero, 0, 255), NaN elements being ignored for the range and quantized to 0. An all-zero input gives scale 1 and
// zero point 0. y is a [Uint8] range of count elements, scale a [Float32] element and zero a [Uint8] element; none of
// the ranges may overlap.
func (q *Quant) Dynamic(enc *onegpu.Encoder, x Span, count int, o DynamicQuantOutputs) error {
	const name = "Quant.Dynamic"
	e := q.e
	defer e.lock()()
	y, scale, zero := o.Y, o.Scale, o.Zero
	if x.Type != Float32 || y.Type != Uint8 || scale.Type != Float32 || zero.Type != Uint8 {
		return shapeErr(name, "type", "x and scale must hold float32 elements, y and zero uint8")
	}
	if count < 0 {
		return shapeErr(name, "count", "is negative")
	}
	for _, a := range []struct {
		arg string
		sp  Span
		n   int
	}{{"x", x, count}, {"y", y, count}, {"scale", scale, 1}, {"zero", zero, 1}} {
		if err := e.span(name, a.arg, a.sp, a.n); err != nil {
			return err
		}
	}
	for _, o := range []struct {
		sp Span
		n  int
	}{{y, count}, {scale, 1}, {zero, 1}} {
		if err := outOverlap(name, o.sp, o.n, x, count, false); err != nil {
			return err
		}
	}
	if err := outOverlap(name, y, count, scale, 1, false); err != nil {
		return err
	}
	if err := outOverlap(name, y, count, zero, 1, false); err != nil {
		return err
	}
	if err := outOverlap(name, scale, 1, zero, 1, false); err != nil {
		return err
	}
	var sw pushWriter
	sw.u32(uint32(count), uint32(x.Offset), uint32(scale.Offset), uint32(zero.Offset))
	steps := []step{{entry: shaders.QtDynstatsQtDynStats, bufs: [8]*onegpu.Buffer{x.Buffer, nil, scale.Buffer, zero.Buffer}, push: sw.b, gx: 1, gy: 1}}
	if count > 0 {
		gx, gy, err := e.grid(name, wordThreads(y, count))
		if err != nil {
			return err
		}
		var aw pushWriter
		aw.u32(uint32(count), gx, uint32(x.Offset), uint32(y.Offset), uint32(scale.Offset), uint32(zero.Offset))
		steps = append(steps, step{entry: shaders.QtDynapplyQtDynApply, bufs: [8]*onegpu.Buffer{x.Buffer, y.Buffer, scale.Buffer, zero.Buffer}, push: aw.b, gx: gx, gy: gy})
	}
	return e.record(enc, steps...)
}

type stepEntry = *shader.Entry
