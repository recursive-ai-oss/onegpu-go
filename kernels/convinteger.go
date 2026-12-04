package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// ConvIntegerArgs are the operands of a [ConvInteger] call. X and W are [Uint8] or [Int8] in any mix and Y is
// [Int32]. XZero is the scalar zero point of X (a range of X's type); WZero is the zero point of W, one value or, with
// Vector, one per output channel (a range of W's type). Both are optional (a Span with no Buffer means absent) and default to 0. Scratch is optional
// caller scratch of at least [ConvInteger.ScratchBytesPerImage] bytes (a [Uint8] range) that the kernel does not
// touch; a smaller one is refused.
type ConvIntegerArgs struct {
	X, W, Y Span
	XZero   Span
	WZero   Operand
	Scratch Span
}

// ConvInteger is the integer convolution family (ONNX ConvInteger): y = sum (x - xZero) * (w - wZero[m]) in wrapping
// 32-bit integers, bit for bit. A padded position is the real value zero, the zero point of x, so it adds nothing. The
// problem's Activation must be the identity. One variant serves both modes.
type ConvInteger struct{ e *engine }

// NewConvInteger creates the family for a device.
func NewConvInteger(dev *onegpu.Device, opts ...Option) (*ConvInteger, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &ConvInteger{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (c *ConvInteger) Bindings() Bindings { return c.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (c *ConvInteger) ReleaseBindings() { c.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (c *ConvInteger) Close() error { return c.e.close() }

// Variant names the kernel the family runs: "portable".
//
// The text is a diagnostic, not an API: its wording may change.
func (c *ConvInteger) Variant() string { return "portable" }

// ScratchBytesPerImage returns the scratch of one image that the documented unfolding needs: Groups x K x
// ceil(OutHeight x OutWidth / 4) x 4 bytes, with K the input channels per group times the kernel area.
func (c *ConvInteger) ScratchBytesPerImage(p ConvProblem) (int, error) {
	g, err := p.geometry("ConvInteger.ScratchBytesPerImage")
	if err != nil {
		return 0, err
	}
	k := (p.InChannels / p.Groups) * p.KernelHeight * p.KernelWidth
	return p.Groups * k * ((g.OutHeight*g.OutWidth + 3) / 4) * 4, nil
}

func isByte(t Type) bool { return t == Uint8 || t == Int8 }

// Encode records y = the integer convolution of x and w into enc. y must not overlap x or w. Argument errors record
// nothing.
func (c *ConvInteger) Encode(enc *onegpu.Encoder, p ConvProblem, a ConvIntegerArgs) error {
	defer c.e.lock()()
	const name = "ConvInteger.Encode"
	e := c.e
	g, err := p.geometry(name)
	if err != nil {
		return err
	}
	if p.Activation.Op != UnaryIdentity {
		return shapeErr(name, "problem", "an integer convolution takes no activation")
	}
	if !isByte(a.X.Type) || !isByte(a.W.Type) || a.Y.Type != Int32 {
		return shapeErr(name, "type", "x and w must be uint8 or int8 and y int32")
	}
	xCount := p.Batch * p.InChannels * p.Height * p.Width
	wCount := p.OutChannels * (p.InChannels / p.Groups) * p.KernelHeight * p.KernelWidth
	yCount64 := int64(p.Batch) * int64(p.OutChannels) * int64(g.OutHeight) * int64(g.OutWidth)
	if yCount64 > 1<<31-1 || int64(xCount) > 1<<31-1 {
		return shapeErr(name, "problem", "a tensor holds more than 2^31-1 elements")
	}
	yCount := int(yCount64)
	if err := e.span(name, "x", a.X, xCount); err != nil {
		return err
	}
	if err := e.span(name, "w", a.W, wCount); err != nil {
		return err
	}
	if err := e.span(name, "y", a.Y, yCount); err != nil {
		return err
	}
	flags := uint32(0)
	xz, wz := a.X, a.W
	if a.XZero.Buffer != nil {
		if a.XZero.Type != a.X.Type {
			return shapeErr(name, "xZero", "must hold "+a.X.Type.String()+" elements like x")
		}
		if err := e.span(name, "xZero", a.XZero, 1); err != nil {
			return err
		}
		xz, flags = a.XZero, flags|1
	}
	if a.WZero.Span.Buffer != nil {
		if a.WZero.Span.Type != a.W.Type {
			return shapeErr(name, "wZero", "must hold "+a.W.Type.String()+" elements like w")
		}
		cnt := 1
		flags |= 2
		if a.WZero.Vector {
			cnt = p.OutChannels
			flags |= 4
		}
		if err := e.span(name, "wZero", a.WZero.Span, cnt); err != nil {
			return err
		}
		wz = a.WZero.Span
	}
	if a.Scratch.Buffer != nil {
		need, _ := c.ScratchBytesPerImage(p)
		if a.Scratch.Type.Size() != 1 {
			return shapeErr(name, "scratch", "must be a range of one-byte elements")
		}
		if err := e.span(name, "scratch", a.Scratch, need); err != nil {
			return shapeErr(name, "scratch", "holds fewer than the "+itoa(need)+" bytes one image needs")
		}
	}
	for _, in := range []struct {
		sp Span
		n  int
	}{{a.X, xCount}, {a.W, wCount}} {
		if err := outOverlap(name, a.Y, yCount, in.sp, in.n, false); err != nil {
			return err
		}
	}
	gx, gy, err := e.grid(name, yCount)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(yCount), uint32(a.X.Type), uint32(a.W.Type), gx)
	w.u32(uint32(p.InChannels), uint32(p.Height), uint32(p.Width), uint32(p.OutChannels))
	w.u32(uint32(p.KernelHeight), uint32(p.KernelWidth), uint32(p.StrideH), uint32(p.StrideW))
	w.u32(uint32(p.DilationH), uint32(p.DilationW), uint32(g.PadTop), uint32(g.PadLeft))
	w.u32(uint32(p.Groups), uint32(g.OutHeight), uint32(g.OutWidth), flags)
	w.u32(uint32(a.X.Offset), uint32(a.W.Offset), uint32(a.Y.Offset), uint32(xz.Offset), uint32(wz.Offset))
	return e.record(enc, step{entry: shaders.NnConvintCiDirect, bufs: [8]*onegpu.Buffer{a.X.Buffer, a.W.Buffer, a.Y.Buffer, xz.Buffer, wz.Buffer}, push: w.b, gx: gx, gy: gy})
}
