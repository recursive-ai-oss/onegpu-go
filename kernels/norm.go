package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// Norm is the family of layer and RMS normalisation over the last axis. y = (x - mean) / sqrt(variance + eps) * scale +
// bias for layer norm (biased variance) and y = x / sqrt(mean(x^2) + eps) * scale for RMS norm, which ignores the bias.
// One variant serves both modes: fixed trees fix the order of the sums. Half and bfloat16 tensors need an even row length
// and an even output offset, because rows are written as 32-bit words.
type Norm struct {
	e    *engine
	mode Mode
}

// NormKind selects the normalisation of a [Norm] call.
type NormKind uint8

// The normalisations.
const (
	// NormLayer subtracts the mean, divides by the standard deviation and applies scale and bias.
	NormLayer NormKind = iota
	// NormRMS divides by the root mean square and applies scale; it has no mean and ignores the bias.
	NormRMS
)

// NormProblem describes one call: Rows rows of Length elements each, normalised along the row.
type NormProblem struct {
	Kind         NormKind
	Rows, Length int
	// Eps is added to the variance (layer) or the mean square (RMS) under the square root.
	Eps float32
}

// NormOperands are the operands of a [Norm] call. X and Out are float32, float16 or bfloat16 of one type, Rows * Length
// elements; Scale and Bias hold Length elements of that type each and are optional (a Span with no Buffer means
// absent; a bias is ignored for [NormRMS]).
type NormOperands struct {
	X, Scale, Bias, Out Span
}

// NewNorm creates the family for a device. Both modes give the same bits.
func NewNorm(dev *onegpu.Device, mode Mode, opts ...Option) (*Norm, error) {
	if mode > Deterministic {
		return nil, shapeErr("NewNorm", "mode", "unknown mode")
	}
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Norm{e: e, mode: mode}, nil
}

// Mode returns the family's mode.
func (k *Norm) Mode() Mode { return k.mode }

// Variant names the kernel variant in use: "shared", the workgroup-memory tree.
//
// The text is a diagnostic, not an API: its wording may change.
func (k *Norm) Variant() string { return "shared" }

// Bindings returns the family's bind-group cache report.
func (k *Norm) Bindings() Bindings { return k.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Norm) ReleaseBindings() { k.e.releaseBindings() }

// Close releases the family's pipelines and bind groups.
func (k *Norm) Close() error { return k.e.close() }

// Encode records the normalisation of p over the operands.
func (k *Norm) Encode(enc *onegpu.Encoder, p NormProblem, ops NormOperands) error {
	const name = "Norm"
	defer k.e.lock()()
	if p.Kind > NormRMS {
		return shapeErr(name, "kind", "unknown kind")
	}
	rms, rows, length, eps := p.Kind == NormRMS, p.Rows, p.Length, p.Eps
	x, out, scale, bias := ops.X, ops.Out, ops.Scale.ptr(), ops.Bias.ptr()
	if !x.Type.isFloat() || out.Type != x.Type {
		return shapeErr(name, "type", "x and the output must be float32, float16 or bfloat16 of one type")
	}
	if rows < 0 || length < 0 {
		return shapeErr(name, "rows", "rows and length must not be negative")
	}
	if rows > 0 && length > math.MaxInt32/rows {
		return shapeErr(name, "rows", "more than 2^31-1 elements")
	}
	if x.Type.Size() == 2 && rows > 0 && length > 0 && (length%2 != 0 || out.Offset%2 != 0) {
		return shapeErr(name, "length", "a half tensor needs an even row length and an even output offset")
	}
	cnt := rows * length
	if err := k.e.span(name, "x", x, cnt); err != nil {
		return err
	}
	if err := k.e.span(name, "output", out, cnt); err != nil {
		return err
	}
	if err := outOverlapIdentity(name, out, cnt, x); err != nil {
		return err
	}
	sbuf, bbuf := x.Buffer, x.Buffer
	var soff, boff uint32
	for _, p := range []struct {
		name string
		s    *Span
	}{{"scale", scale}, {"bias", bias}} {
		if p.s == nil {
			continue
		}
		if p.s.Type != x.Type {
			return shapeErr(name, p.name, "must hold elements of x's type")
		}
		if err := k.e.span(name, p.name, *p.s, length); err != nil {
			return err
		}
	}
	if scale != nil {
		sbuf, soff = scale.Buffer, uint32(scale.Offset)
	}
	if bias != nil && !rms {
		bbuf, boff = bias.Buffer, uint32(bias.Offset)
	}
	if rows == 0 || length == 0 {
		return nil
	}
	gx, gy, err := k.e.gridGroups(name, rows)
	if err != nil {
		return err
	}
	var w pushWriter
	b := func(v bool) uint32 {
		if v {
			return 1
		}
		return 0
	}
	w.u32(uint32(x.Type), uint32(x.Offset), uint32(out.Offset), uint32(rows), uint32(length), b(rms), b(scale != nil), b(bias != nil && !rms), soff, boff)
	w.f32(eps)
	w.u32(gx)
	return k.e.record(enc, step{entry: shaders.NmNormNmNorm, bufs: [8]*onegpu.Buffer{x.Buffer, sbuf, out.Buffer, bbuf}, push: w.b, gx: gx, gy: gy})
}
