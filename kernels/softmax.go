package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// Softmax is the family of softmax and log-softmax along any axis. One variant serves both modes: two fixed trees
// per row fix the order of every sum. A row with a NaN, a +infinity or only -infinity gives NaN for every element;
// -infinity beside finite values gives 0 (log: -infinity), so additive masks work. Half and bfloat16 tensors need the
// axis last, an even row length and an even output offset, because rows are written as 32-bit words.
type Softmax struct {
	e    *engine
	mode Mode
}

// NewSoftmax creates the family for a device. Both modes give the same bits.
func NewSoftmax(dev *onegpu.Device, mode Mode, opts ...Option) (*Softmax, error) {
	if mode > Deterministic {
		return nil, shapeErr("NewSoftmax", "mode", "unknown mode")
	}
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Softmax{e: e, mode: mode}, nil
}

// Mode returns the family's mode.
func (k *Softmax) Mode() Mode { return k.mode }

// Variant names the kernel variant in use: "shared", the workgroup-memory tree.
//
// The text is a diagnostic, not an API: its wording may change.
func (k *Softmax) Variant() string { return "shared" }

// Bindings returns the family's bind-group cache report.
func (k *Softmax) Bindings() Bindings { return k.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Softmax) ReleaseBindings() { k.e.releaseBindings() }

// Close releases the family's pipelines and bind groups.
func (k *Softmax) Close() error { return k.e.close() }

// Encode records out = softmax(x) along axis. out has x's type and the same shape, dense from out.Offset; it may be the
// same range as x.
func (k *Softmax) Encode(enc *onegpu.Encoder, x Tensor, axis int, out Span) error {
	return k.encode("Softmax", enc, x, axis, out, false)
}

// EncodeLog records out = log(softmax(x)) along axis, computed as x - max - log(sum(exp(x - max))); the operands are as
// for [Softmax.Encode].
func (k *Softmax) EncodeLog(enc *onegpu.Encoder, x Tensor, axis int, out Span) error {
	return k.encode("Softmax", enc, x, axis, out, true)
}

func (k *Softmax) encode(name string, enc *onegpu.Encoder, x Tensor, axis int, out Span, log bool) error {
	defer k.e.lock()()
	if !x.Type.isFloat() || out.Type != x.Type {
		return shapeErr(name, "type", "x and the output must be float32, float16 or bfloat16 of one type")
	}
	ax, ok := normAxis(axis, len(x.Shape))
	if !ok {
		return shapeErr(name, "axis", "axis "+itoa(axis)+" is outside ["+itoa(-len(x.Shape))+", "+itoa(len(x.Shape))+")")
	}
	if err := k.e.tensor(name, "x", x); err != nil {
		return err
	}
	outer, inner := 1, 1
	for i, d := range x.Shape {
		if i < ax {
			outer *= d
		} else if i > ax {
			inner *= d
		}
	}
	n := x.Shape[ax]
	rows := outer * inner
	if x.Type.Size() == 2 && rows > 0 && n > 0 {
		if inner != 1 || n%2 != 0 || out.Offset%2 != 0 {
			return shapeErr(name, "x", "a half tensor needs the axis last, an even row length and an even output offset")
		}
	}
	if err := k.e.span(name, "output", out, x.Len()); err != nil {
		return err
	}
	if err := outOverlapIdentity(name, out, x.Len(), x.Span()); err != nil {
		return err
	}
	if rows == 0 || n == 0 {
		return nil
	}
	gx, gy, err := k.e.gridGroups(name, rows)
	if err != nil {
		return err
	}
	var w pushWriter
	isLog := uint32(0)
	if log {
		isLog = 1
	}
	w.u32(uint32(x.Type), uint32(x.Offset), uint32(out.Offset), uint32(rows), uint32(n), uint32(inner), isLog, gx)
	return k.e.record(enc, step{entry: shaders.SmSoftmaxSmSoftmax, bufs: [8]*onegpu.Buffer{x.Buffer, nil, out.Buffer}, push: w.b, gx: gx, gy: gy})
}
