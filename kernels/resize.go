package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// ResizeMode selects how a resized value is taken from the input.
type ResizeMode uint8

// The resize modes.
const (
	ResizeNearest ResizeMode = iota // copy the nearest input element, bit for bit, for any element type up to 32 bits
	ResizeLinear                    // weigh the two nearest taps per axis; float32 or float16 only
)

// CoordinateMode is the ONNX coordinate_transformation_mode: how an output index maps to an input coordinate.
type CoordinateMode uint8

// The coordinate modes.
const (
	CoordHalfPixel CoordinateMode = iota
	CoordPytorchHalfPixel
	CoordAlignCorners
	CoordAsymmetric
	CoordHalfPixelSymmetric
)

// NearestMode is the ONNX nearest_mode: how a fractional source coordinate rounds in [ResizeNearest].
type NearestMode uint8

// The rounding rules.
const (
	NearestRoundPreferFloor NearestMode = iota
	NearestRoundPreferCeil
	NearestFloor
	NearestCeil
)

// ResizeProblem describes resizing the two trailing axes of Planes images (batch x channels collapsed) from
// Height x Width to OutHeight x OutWidth. ScaleHeight and ScaleWidth are the scales the model gave (output over input);
// zero means OutHeight/Height (a float32 division), which matters because the source coordinates of the half-pixel
// symmetric and the other scale-based modes are computed in float32 from the scale.
type ResizeProblem struct {
	Planes, Height, Width, OutHeight, OutWidth int
	Mode                                       ResizeMode
	Coordinate                                 CoordinateMode
	Nearest                                    NearestMode // used by ResizeNearest
	ScaleHeight, ScaleWidth                    float32
}

// Resize is the resize family. Source coordinates are computed in float32 with the operations of the ONNX definitions,
// which decides ties in nearest mode; nearest copies bits, linear clamps to the edge and skips a tap of weight zero, so
// an infinity next to an exact hit stays out of the result. Both modes give the same bits.
type Resize struct{ e *engine }

// NewResize creates the family for a device.
func NewResize(dev *onegpu.Device, opts ...Option) (*Resize, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Resize{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (r *Resize) Bindings() Bindings { return r.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (r *Resize) ReleaseBindings() { r.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (r *Resize) Close() error { return r.e.close() }

// Encode records y = resize(x) into enc. x holds Planes x Height x Width elements and y Planes x OutHeight x OutWidth,
// of one type, not overlapping.
func (r *Resize) Encode(enc *onegpu.Encoder, p ResizeProblem, x, y Span) error {
	defer r.e.lock()()
	const name = "Resize.Encode"
	e := r.e
	if p.Planes < 1 || p.Height < 1 || p.Width < 1 || p.OutHeight < 1 || p.OutWidth < 1 {
		return shapeErr(name, "problem", "planes, input and output sizes must be positive")
	}
	if p.Mode > ResizeLinear || p.Coordinate > CoordHalfPixelSymmetric || p.Nearest > NearestCeil {
		return shapeErr(name, "problem", "unknown mode")
	}
	if p.ScaleHeight < 0 || p.ScaleWidth < 0 || p.ScaleHeight != p.ScaleHeight || p.ScaleWidth != p.ScaleWidth {
		return shapeErr(name, "problem", "scales must not be negative or NaN")
	}
	if y.Type != x.Type {
		return shapeErr(name, "type", "x and y must hold one element type")
	}
	if p.Mode == ResizeLinear && x.Type != Float32 && x.Type != Float16 {
		return shapeErr(name, "type", "linear resize takes float32 or float16")
	}
	if x.Type.Size() > 4 {
		return shapeErr(name, "type", "resize takes elements of up to 32 bits")
	}
	xCount := numel([]int{p.Planes, p.Height, p.Width})
	yCount := numel([]int{p.Planes, p.OutHeight, p.OutWidth})
	if xCount < 0 || yCount < 0 {
		return shapeErr(name, "problem", "a tensor holds more than 2^31-1 elements")
	}
	if err := e.span(name, "x", x, xCount); err != nil {
		return err
	}
	if err := e.span(name, "y", y, yCount); err != nil {
		return err
	}
	if err := outOverlap(name, y, yCount, x, xCount, false); err != nil {
		return err
	}
	sh, sw := p.ScaleHeight, p.ScaleWidth
	if sh == 0 {
		sh = float32(p.OutHeight) / float32(p.Height)
	}
	if sw == 0 {
		sw = float32(p.OutWidth) / float32(p.Width)
	}
	gx, gy, err := e.grid(name, wordThreads(y, yCount))
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(yCount), uint32(x.Type), uint32(p.Mode), gx)
	w.u32(uint32(p.Height), uint32(p.Width), uint32(p.OutHeight), uint32(p.OutWidth))
	w.u32(uint32(p.Coordinate), uint32(p.Nearest))
	w.f32(sh)
	w.f32(sw)
	w.u32(uint32(x.Offset), uint32(y.Offset))
	return e.record(enc, step{entry: shaders.RsResizeRsResize, bufs: [8]*onegpu.Buffer{x.Buffer, y.Buffer}, push: w.b, gx: gx, gy: gy})
}
