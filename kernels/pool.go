package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// PoolKind selects what a pooling window computes.
type PoolKind uint8

// The pooling kinds. Max is exact: NaN taps are skipped unless every tap is NaN, and a window with no tap inside the
// input gives the lowest finite value of the type. Average divides the sum of the taps inside the input by their count
// (an empty window gives NaN); AverageIncludePad divides by the taps inside the padded input.
const (
	PoolMax PoolKind = iota
	PoolAverage
	PoolAverageIncludePad
)

// PoolProblem describes max or average pooling over NCHW tensors. Stride and Dilation must be at least 1 ([NewPoolProblem] sets them). With an AutoPad rule
// other than [PadExplicit] the Pad fields are ignored and derived. CeilMode rounds the output extent up.
type PoolProblem struct {
	Batch, Channels, Height, Width       int
	KernelHeight, KernelWidth            int
	StrideH, StrideW                     int
	DilationH, DilationW                 int
	PadTop, PadLeft, PadBottom, PadRight int
	AutoPad                              AutoPad
	CeilMode                             bool
}

// NewPoolProblem returns a problem with unit stride and dilation and no padding.
func NewPoolProblem(batch, channels, height, width, kernelHeight, kernelWidth int) PoolProblem {
	return PoolProblem{Batch: batch, Channels: channels, Height: height, Width: width, KernelHeight: kernelHeight, KernelWidth: kernelWidth, StrideH: 1, StrideW: 1, DilationH: 1, DilationW: 1}
}

// PoolGeometry is what a pooling problem derives to.
type PoolGeometry struct {
	PadTop, PadLeft, PadBottom, PadRight int
	OutHeight, OutWidth                  int
}

// Geometry validates the problem and derives its padding and output extent; a window that does not fit is a
// [*onegpu.ShapeError].
func (p PoolProblem) Geometry() (PoolGeometry, error) { return p.geometry("PoolProblem.Geometry") }

func (p PoolProblem) geometry(name string) (PoolGeometry, error) {
	var g PoolGeometry
	if p.Batch < 1 || p.Channels < 1 || p.Height < 1 || p.Width < 1 || p.KernelHeight < 1 || p.KernelWidth < 1 || p.StrideH < 1 || p.StrideW < 1 || p.DilationH < 1 || p.DilationW < 1 {
		return g, shapeErr(name, "problem", "batch, channels, sizes, kernel, stride and dilation must be positive")
	}
	if windowTooLarge(p.KernelHeight, p.KernelWidth, p.DilationH, p.DilationW) {
		return g, shapeErr(name, "problem", windowTooLargeMsg)
	}
	if p.PadTop < 0 || p.PadLeft < 0 || p.PadBottom < 0 || p.PadRight < 0 {
		return g, shapeErr(name, "problem", "padding must not be negative")
	}
	g.PadTop, g.PadBottom = autoPads(p.AutoPad, p.Height, p.KernelHeight, p.StrideH, p.DilationH, p.PadTop, p.PadBottom)
	g.PadLeft, g.PadRight = autoPads(p.AutoPad, p.Width, p.KernelWidth, p.StrideW, p.DilationW, p.PadLeft, p.PadRight)
	g.OutHeight = windowExtent(p.Height, p.KernelHeight, p.StrideH, p.DilationH, g.PadTop, g.PadBottom, p.CeilMode)
	g.OutWidth = windowExtent(p.Width, p.KernelWidth, p.StrideW, p.DilationW, g.PadLeft, g.PadRight, p.CeilMode)
	if g.OutHeight < 1 || g.OutWidth < 1 {
		return g, shapeErr(name, "problem", "the "+itoa(p.KernelHeight)+"x"+itoa(p.KernelWidth)+" window does not fit the padded input")
	}
	return g, nil
}

// Pool is the pooling family over float32 and float16 NCHW tensors: [Pool.Encode] and [Pool.Global]. Both modes give
// the same bits (sums run in a fixed order).
type Pool struct{ e *engine }

// NewPool creates the family for a device.
func NewPool(dev *onegpu.Device, opts ...Option) (*Pool, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Pool{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (k *Pool) Bindings() Bindings { return k.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Pool) ReleaseBindings() { k.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (k *Pool) Close() error { return k.e.close() }

// Encode records y = pool(x) for the problem into enc. x and y are float32 or float16 ranges of one type and must not
// overlap.
func (k *Pool) Encode(enc *onegpu.Encoder, kind PoolKind, p PoolProblem, x, y Span) error {
	defer k.e.lock()()
	const name = "Pool.Encode"
	e := k.e
	g, err := p.geometry(name)
	if err != nil {
		return err
	}
	if kind > PoolAverageIncludePad {
		return shapeErr(name, "kind", "unknown pooling kind")
	}
	if (x.Type != Float32 && x.Type != Float16) || y.Type != x.Type {
		return shapeErr(name, "type", "x and y must hold float32 or float16 elements of one type")
	}
	xCount := int64(p.Batch) * int64(p.Channels) * int64(p.Height) * int64(p.Width)
	yCount := int64(p.Batch) * int64(p.Channels) * int64(g.OutHeight) * int64(g.OutWidth)
	if xCount > 1<<31-1 || yCount > 1<<31-1 {
		return shapeErr(name, "problem", "a tensor holds more than 2^31-1 elements")
	}
	if err := e.span(name, "x", x, int(xCount)); err != nil {
		return err
	}
	if err := e.span(name, "y", y, int(yCount)); err != nil {
		return err
	}
	if err := outOverlap(name, y, int(yCount), x, int(xCount), false); err != nil {
		return err
	}
	threads := int(yCount)
	if y.Type == Float16 {
		threads = wordThreads(y, threads)
	}
	gx, gy, err := e.grid(name, threads)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(yCount), uint32(x.Type), uint32(kind), gx)
	w.u32(uint32(p.Batch*p.Channels), uint32(p.Height), uint32(p.Width), uint32(p.KernelHeight))
	w.u32(uint32(p.KernelWidth), uint32(p.StrideH), uint32(p.StrideW), uint32(p.DilationH))
	w.u32(uint32(p.DilationW), uint32(g.PadTop), uint32(g.PadLeft), uint32(g.PadBottom))
	w.u32(uint32(g.PadRight), uint32(g.OutHeight), uint32(g.OutWidth), uint32(x.Offset), uint32(y.Offset))
	return e.record(enc, step{entry: shaders.PlPoolPlPool, bufs: [8]*onegpu.Buffer{x.Buffer, y.Buffer}, push: w.b, gx: gx, gy: gy})
}

// GlobalPoolProblem describes [Pool.Global]: Planes planes of PlaneSize elements each, reduced by Kind ([PoolMax] or
// [PoolAverage]).
type GlobalPoolProblem struct {
	Kind              PoolKind
	Planes, PlaneSize int
}

// Global records y[plane] = max or mean of the planeSize elements of each of planes planes of x (kind [PoolMax] or
// [PoolAverage]). Max ignores NaN and never goes below the lowest finite value of the type. x holds planes x planeSize
// elements and y planes elements, both float32 or float16 of one type, not overlapping.
func (k *Pool) Global(enc *onegpu.Encoder, p GlobalPoolProblem, x, y Span) error {
	const name = "Pool.Global"
	e := k.e
	defer e.lock()()
	kind, planes, planeSize := p.Kind, p.Planes, p.PlaneSize
	if kind > PoolAverage {
		return shapeErr(name, "kind", "global pooling is max or average")
	}
	if planes < 1 || planeSize < 1 {
		return shapeErr(name, "planes", "planes and plane size must be positive")
	}
	if (x.Type != Float32 && x.Type != Float16) || y.Type != x.Type {
		return shapeErr(name, "type", "x and y must hold float32 or float16 elements of one type")
	}
	xCount := numel([]int{planes, planeSize})
	if xCount < 0 {
		return shapeErr(name, "planes", "x would hold more than 2^31-1 elements")
	}
	if err := e.span(name, "x", x, xCount); err != nil {
		return err
	}
	if err := e.span(name, "y", y, planes); err != nil {
		return err
	}
	if err := outOverlap(name, y, planes, x, xCount, false); err != nil {
		return err
	}
	groups := planes
	if y.Type == Float16 {
		groups = wordThreads(y, planes)
	}
	gx, gy, err := e.gridGroups(name, groups)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(planes), uint32(planeSize), uint32(x.Type), uint32(kind), uint32(x.Offset), uint32(y.Offset), gx, 0)
	return e.record(enc, step{entry: shaders.PlGlobalPlGlobal, bufs: [8]*onegpu.Buffer{x.Buffer, y.Buffer}, push: w.b, gx: gx, gy: gy})
}
