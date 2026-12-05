package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
	"recursiveai.org/go/oneshader/shader"
)

// ConvProblem describes a 2-D convolution over NCHW tensors with OIHW weights [OutChannels, InChannels/Groups,
// KernelHeight, KernelWidth]. Stride, Dilation and Groups must be at least 1 ([NewConvProblem] sets them); a zero is
// refused. With an AutoPad rule other than [PadExplicit] the Pad fields are ignored and derived. A 1-D convolution is
// the problem of height 1 that [Conv1D] builds.
type ConvProblem struct {
	Batch, InChannels, Height, Width, OutChannels int
	KernelHeight, KernelWidth                     int
	StrideH, StrideW                              int
	DilationH, DilationW                          int
	PadTop, PadLeft, PadBottom, PadRight          int
	AutoPad                                       AutoPad
	Groups                                        int
	// Activation is fused after the sum, bias and residual; the zero value is the identity.
	Activation Activation
}

// NewConvProblem returns a problem with unit stride, dilation and groups, no padding and no activation.
func NewConvProblem(batch, inChannels, height, width, outChannels, kernelHeight, kernelWidth int) ConvProblem {
	return ConvProblem{Batch: batch, InChannels: inChannels, Height: height, Width: width, OutChannels: outChannels, KernelHeight: kernelHeight, KernelWidth: kernelWidth,
		StrideH: 1, StrideW: 1, DilationH: 1, DilationW: 1, Groups: 1}
}

// Conv1D returns the problem of a 1-D convolution over [batch, inChannels, length] tensors with kernel taps, stride,
// dilation and padding along the length.
func Conv1D(batch, inChannels, length, outChannels, kernel, stride, dilation, padBegin, padEnd, groups int) ConvProblem {
	return ConvProblem{Batch: batch, InChannels: inChannels, Height: 1, Width: length, OutChannels: outChannels, KernelHeight: 1, KernelWidth: kernel,
		StrideH: 1, StrideW: stride, DilationH: 1, DilationW: dilation, PadLeft: padBegin, PadRight: padEnd, Groups: groups}
}

// ConvGeometry is what a problem derives to: the padding in force and the output extent.
type ConvGeometry struct {
	PadTop, PadLeft, PadBottom, PadRight int
	OutHeight, OutWidth                  int
	// Flops is the number of floating-point operations of the convolution proper: 2 x outputs x taps (bias, residual and
	// activation excluded).
	Flops float64
}

// Geometry validates the problem and derives its padding and output extent. A problem that is not positive anywhere it
// must be, whose channels do not divide by Groups, or whose kernel does not fit the padded input is a
// [*onegpu.ShapeError].
func (p ConvProblem) Geometry() (ConvGeometry, error) { return p.geometry("ConvProblem.Geometry") }

func (p ConvProblem) geometry(name string) (ConvGeometry, error) {
	var g ConvGeometry
	if p.Batch < 1 || p.InChannels < 1 || p.OutChannels < 1 || p.Height < 1 || p.Width < 1 || p.KernelHeight < 1 || p.KernelWidth < 1 || p.StrideH < 1 || p.StrideW < 1 || p.DilationH < 1 || p.DilationW < 1 || p.Groups < 1 {
		return g, shapeErr(name, "problem", "batch, channels, sizes, kernel, stride, dilation and groups must be positive")
	}
	if windowTooLarge(p.KernelHeight, p.KernelWidth, p.DilationH, p.DilationW) {
		return g, shapeErr(name, "problem", windowTooLargeMsg)
	}
	if p.InChannels%p.Groups != 0 || p.OutChannels%p.Groups != 0 {
		return g, shapeErr(name, "problem", "groups "+itoa(p.Groups)+" must divide the input channels "+itoa(p.InChannels)+" and the output channels "+itoa(p.OutChannels))
	}
	if p.PadTop < 0 || p.PadLeft < 0 || p.PadBottom < 0 || p.PadRight < 0 {
		return g, shapeErr(name, "problem", "padding must not be negative")
	}
	g.PadTop, g.PadBottom = autoPads(p.AutoPad, p.Height, p.KernelHeight, p.StrideH, p.DilationH, p.PadTop, p.PadBottom)
	g.PadLeft, g.PadRight = autoPads(p.AutoPad, p.Width, p.KernelWidth, p.StrideW, p.DilationW, p.PadLeft, p.PadRight)
	g.OutHeight = windowExtent(p.Height, p.KernelHeight, p.StrideH, p.DilationH, g.PadTop, g.PadBottom, false)
	g.OutWidth = windowExtent(p.Width, p.KernelWidth, p.StrideW, p.DilationW, g.PadLeft, g.PadRight, false)
	if g.OutHeight < 1 || g.OutWidth < 1 {
		return g, shapeErr(name, "problem", "the "+itoa(p.KernelHeight)+"x"+itoa(p.KernelWidth)+" kernel does not fit the padded input")
	}
	g.Flops = 2 * float64(p.Batch) * float64(p.OutChannels) * float64(g.OutHeight) * float64(g.OutWidth) * float64(p.InChannels/p.Groups) * float64(p.KernelHeight) * float64(p.KernelWidth)
	return g, nil
}

// ConvTransposeProblem describes a transposed convolution over NCHW tensors with weights [InChannels, OutChannels/Groups,
// KernelHeight, KernelWidth]: the output is the full scattered result with the pads removed from its edges. Stride,
// Dilation and Groups must be at least 1 ([NewConvTransposeProblem] sets them). OutputPadding (below the stride or
// dilation) extends the output at the end.
type ConvTransposeProblem struct {
	Batch, InChannels, Height, Width, OutChannels int
	KernelHeight, KernelWidth                     int
	StrideH, StrideW                              int
	DilationH, DilationW                          int
	PadTop, PadLeft, PadBottom, PadRight          int
	OutputPaddingH, OutputPaddingW                int
	Groups                                        int
	Activation                                    Activation
}

// NewConvTransposeProblem returns a problem with unit stride, dilation and groups, no padding and no activation.
func NewConvTransposeProblem(batch, inChannels, height, width, outChannels, kernelHeight, kernelWidth int) ConvTransposeProblem {
	return ConvTransposeProblem{Batch: batch, InChannels: inChannels, Height: height, Width: width, OutChannels: outChannels, KernelHeight: kernelHeight, KernelWidth: kernelWidth,
		StrideH: 1, StrideW: 1, DilationH: 1, DilationW: 1, Groups: 1}
}

// Geometry validates the problem and derives its output extent; the padding fields are returned as given.
func (p ConvTransposeProblem) Geometry() (ConvGeometry, error) {
	return p.geometry("ConvTransposeProblem.Geometry")
}

func (p ConvTransposeProblem) geometry(name string) (ConvGeometry, error) {
	var g ConvGeometry
	if p.Batch < 1 || p.InChannels < 1 || p.OutChannels < 1 || p.Height < 1 || p.Width < 1 || p.KernelHeight < 1 || p.KernelWidth < 1 || p.StrideH < 1 || p.StrideW < 1 || p.DilationH < 1 || p.DilationW < 1 || p.Groups < 1 {
		return g, shapeErr(name, "problem", "batch, channels, sizes, kernel, stride, dilation and groups must be positive")
	}
	if windowTooLarge(p.KernelHeight, p.KernelWidth, p.DilationH, p.DilationW) {
		return g, shapeErr(name, "problem", windowTooLargeMsg)
	}
	if p.InChannels%p.Groups != 0 || p.OutChannels%p.Groups != 0 {
		return g, shapeErr(name, "problem", "groups "+itoa(p.Groups)+" must divide the input channels "+itoa(p.InChannels)+" and the output channels "+itoa(p.OutChannels))
	}
	if p.PadTop < 0 || p.PadLeft < 0 || p.PadBottom < 0 || p.PadRight < 0 || p.OutputPaddingH < 0 || p.OutputPaddingW < 0 {
		return g, shapeErr(name, "problem", "padding must not be negative")
	}
	if p.OutputPaddingH >= max(p.StrideH, p.DilationH) || p.OutputPaddingW >= max(p.StrideW, p.DilationW) {
		return g, shapeErr(name, "problem", "output padding must be smaller than the stride or the dilation")
	}
	g.PadTop, g.PadLeft, g.PadBottom, g.PadRight = p.PadTop, p.PadLeft, p.PadBottom, p.PadRight
	g.OutHeight = TransposeOutputExtent(p.Height, p.KernelHeight, p.StrideH, p.DilationH, p.PadTop, p.PadBottom, p.OutputPaddingH)
	g.OutWidth = TransposeOutputExtent(p.Width, p.KernelWidth, p.StrideW, p.DilationW, p.PadLeft, p.PadRight, p.OutputPaddingW)
	if g.OutHeight < 1 || g.OutWidth < 1 {
		return g, shapeErr(name, "problem", "the padding removes the whole output")
	}
	g.Flops = 2 * float64(p.Batch) * float64(p.InChannels) * float64(p.OutChannels/p.Groups) * float64(p.KernelHeight) * float64(p.KernelWidth) * float64(p.Height) * float64(p.Width)
	return g, nil
}

// ConvVariant classifies a convolution by the way a matrix-product based implementation would run it. It decides the
// scratch a problem is documented to need (see [ScratchStatic]); this package runs every class with its direct kernel.
type ConvVariant uint8

// The classes.
const (
	// VariantUnfolded unfolds the input windows into a column matrix, then multiplies.
	VariantUnfolded ConvVariant = iota
	// VariantMatrixProduct is a 1x1 convolution with unit stride and no padding: a plain matrix product.
	VariantMatrixProduct
	// VariantDepthwise has one input channel per group; it needs no scratch.
	VariantDepthwise
)

// String returns the class's name.
func (v ConvVariant) String() string {
	switch v {
	case VariantUnfolded:
		return "unfolded"
	case VariantMatrixProduct:
		return "matrix-product"
	case VariantDepthwise:
		return "depthwise"
	}
	return "ConvVariant(invalid)"
}

// ConvArgs are the operands of a convolution call. X, W and Y are float32 or float16 ranges of one type; Bias (one
// value per output channel) and Residual (the output's shape) are optional (a Span with no Buffer means absent) and of
// the same type. Columns and
// Accumulators are optional caller scratch: this package's kernels need none (see [Conv.Scratch]), so they are only
// checked to be usable and left untouched.
type ConvArgs struct {
	X, W, Y               Span
	Bias, Residual        Span
	Columns, Accumulators Span
}

// ScratchNeed is the scratch a device needs to run a problem, in elements.
type ScratchNeed struct {
	Columns, Accumulators                 int // for the whole batch
	ColumnsPerImage, AccumulatorsPerImage int // for one image, the least a batch can be cut to
}

// Conv is the convolution family: [Conv.Encode] and [Conv.EncodeTranspose] over float32 and float16 NCHW tensors, with
// fused bias, residual and activation. Half operands are widened exactly, sums run in float32 and the result is rounded
// once. Both modes give the same bits on one device. On Vulkan, convolutions with more than one input channel per group
// run as an implicit matrix product, each output a chain in increasing k (cut into at most 16 ranges, added in range
// order, where that is what fills the device); elsewhere sums run in blocks of 32 terms added in order.
type Conv struct {
	e      *engine
	coopOK map[*shader.Entry]bool // the simdgroup-matrix kernels' probes

	scratch     *onegpu.Buffer // partial sums of split-k convolutions on Vulkan
	scratchSize int
	scratchEnc  *onegpu.Encoder
	old         []retiredBuffer
}

// coopConv returns the simdgroup-matrix kernel a convolution runs as an implicit GEMM, or nil for the direct kernel: Metal
// only, matrix hardware not ruled out, enough work per group that a 64 x 64 tile pays (depthwise and tiny groups stay on
// the direct kernel). Groups of eight or more input channels take the kernel that walks the window's taps in chunks of 16
// channels, float32 and float16 alike; narrower float32 groups (the stem) the kernel that numbers k by element. The sums
// run in the hardware's order and depend on the shapes and the device only, so Fast and Deterministic calls agree bit for
// bit.
func (c *Conv) coopConv(t Type, o convOperands) *shader.Entry {
	e := c.e
	if o.mode != 0 || e.cfg.noMatrixHW || e.dev.Backend() != "metal" {
		return nil
	}
	cg := o.cin / o.groups
	if o.cout/o.groups < 16 {
		return nil
	}
	// Groups of eight or more channels take the tap kernel, whatever k is (a 1x1 layer of 16 channels is one step); narrower
	// groups need enough terms that the element-numbered tile is not mostly padding.
	if cg < 8 && cg*o.kh*o.kw < 16 {
		return nil
	}
	var entry *shader.Entry
	switch {
	case cg >= 8 && t == Float32:
		entry = shaders.CoopmConvtapF32ConvTap
	case cg >= 8 && t == Float16:
		entry = shaders.CoopmConvtapF16ConvTap
	case t == Float32:
		entry = shaders.CoopmConvF32ConvCoopF32
	case t == Float16 && cg > 1:
		entry = shaders.CoopmConvF16ConvCoopF16
	default:
		return nil
	}
	if c.coopOK == nil {
		c.coopOK = map[*shader.Entry]bool{}
	}
	if ok, probed := c.coopOK[entry]; probed {
		if ok {
			return entry
		}
		return nil
	}
	c.coopOK[entry] = false
	cc := &e.caps.Compute
	if cc.CooperativeMatrix && cc.FullSubgroups && cc.SubgroupMinSize <= 32 && cc.SubgroupMaxSize >= 32 {
		for _, s := range cc.CooperativeMatrices {
			if coopShape(e.dev.Backend(), s, scalarOf(t)) {
				e.pinned[entry] = 32
				_, err := e.kernel(entry)
				c.coopOK[entry] = err == nil
				break
			}
		}
	}
	if c.coopOK[entry] {
		return entry
	}
	return nil
}

// NewConv creates the family for a device.
func NewConv(dev *onegpu.Device, opts ...Option) (*Conv, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Conv{e: e}, nil
}

// Bindings returns the family's bind-group cache report.
func (c *Conv) Bindings() Bindings { return c.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (c *Conv) ReleaseBindings() { c.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (c *Conv) Close() error {
	defer c.e.lock()()
	for _, r := range c.old {
		_ = r.buf.Close()
	}
	c.old = nil
	if c.scratch != nil {
		_ = c.scratch.Close()
		c.scratch = nil
	}
	return c.e.closeLocked()
}

// ChooseVariant returns the class of a problem: depthwise when each group has one input channel, a matrix product for a
// 1x1 kernel with unit stride and no padding, otherwise unfolded.
func (c *Conv) ChooseVariant(p ConvProblem) (ConvVariant, error) {
	g, err := p.geometry("Conv.ChooseVariant")
	if err != nil {
		return 0, err
	}
	return classify(p, g), nil
}

func classify(p ConvProblem, g ConvGeometry) ConvVariant {
	if p.InChannels/p.Groups == 1 {
		return VariantDepthwise
	}
	if p.KernelHeight == 1 && p.KernelWidth == 1 && p.StrideH == 1 && p.StrideW == 1 && g.PadTop == 0 && g.PadLeft == 0 && g.PadBottom == 0 && g.PadRight == 0 {
		return VariantMatrixProduct
	}
	return VariantUnfolded
}

// DescribeVariant returns a sentence naming the algorithm that runs the problem, for logs.
//
// The text is a diagnostic, not an API: its wording may change.
func (c *Conv) DescribeVariant(p ConvProblem, elem Type) (string, error) {
	v, err := c.ChooseVariant(p)
	if err != nil {
		return "", err
	}
	typ := elem.String()
	if c.e.dev.Backend() == "vulkan" && p.InChannels/p.Groups > 1 {
		return "implicit-GEMM " + typ + " kernel with float32 sums, tiled by output channels and pixels, k split where the grid is small (" + v.String() + " problem)", nil
	}
	return "direct " + typ + " kernel with float32 block sums, one output element per thread (" + v.String() + " problem)", nil
}

// GemmVariant describes the matrix-product kernel the family's unfolded and 1x1 classes would use: the implicit-GEMM
// kernel on Vulkan, none elsewhere.
//
// The text is a diagnostic, not an API: its wording may change.
func (c *Conv) GemmVariant(elem Type) string {
	if c.e.dev.Backend() == "vulkan" {
		return "implicit-GEMM " + elem.String() + " kernel, float32 sums"
	}
	return "none: " + elem.String() + " convolutions run the direct kernel"
}

// ScratchStatic returns the scratch the problem's class is documented to need: the column matrix of an unfolded
// problem (batch x InChannels x kernel area x output area elements; none for the other classes) and, for the matrix
// classes, one accumulator per output element (none for depthwise). Kernels that run the problem directly need less:
// see [Conv.Scratch].
func (c *Conv) ScratchStatic(p ConvProblem) (columns, accumulators int, err error) {
	g, err := p.geometry("Conv.ScratchStatic")
	if err != nil {
		return 0, 0, err
	}
	v := classify(p, g)
	out := p.Batch * p.OutChannels * g.OutHeight * g.OutWidth
	if v == VariantUnfolded {
		columns = p.Batch * p.InChannels * p.KernelHeight * p.KernelWidth * g.OutHeight * g.OutWidth
	}
	if v != VariantDepthwise {
		accumulators = out
	}
	return columns, accumulators, nil
}

// ScratchStaticTranspose returns the column matrix a transposed convolution is documented to need: batch x OutChannels x
// kernel area x input area elements.
func (c *Conv) ScratchStaticTranspose(p ConvTransposeProblem) (columns int, err error) {
	if _, err := p.geometry("Conv.ScratchStaticTranspose"); err != nil {
		return 0, err
	}
	return p.Batch * p.OutChannels * p.KernelHeight * p.KernelWidth * p.Height * p.Width, nil
}

// Scratch returns what this device needs to run the problem. This package's direct kernels need none, so every field is
// zero; the relation Columns = Batch x ColumnsPerImage holds, as does Accumulators = 0 for float32.
func (c *Conv) Scratch(p ConvProblem, elem Type) (ScratchNeed, error) {
	if _, err := p.geometry("Conv.Scratch"); err != nil {
		return ScratchNeed{}, err
	}
	return ScratchNeed{}, nil
}

type convOperands struct {
	name         string
	mode         uint32
	batch        int
	cin, h, w    int
	cout         int
	kh, kw       int
	sh, sw       int
	dh, dw       int
	pt, pl       int
	groups       int
	oh, ow       int
	act          Activation
	xCount       int
	wCount       int
	allowResidue bool
}

// Encode records y = activation(conv(x, w) + bias + residual) for the problem into enc. Each step is rounded to the
// element type's float32 form before the next. y must not overlap x, w or bias; it may be the residual range itself.
// Argument errors record nothing.
func (c *Conv) Encode(enc *onegpu.Encoder, p ConvProblem, a ConvArgs) error {
	defer c.e.lock()()
	const name = "Conv.Encode"
	g, err := p.geometry(name)
	if err != nil {
		return err
	}
	return c.run(enc, convOperands{name: name, mode: 0, batch: p.Batch, cin: p.InChannels, h: p.Height, w: p.Width, cout: p.OutChannels, kh: p.KernelHeight, kw: p.KernelWidth,
		sh: p.StrideH, sw: p.StrideW, dh: p.DilationH, dw: p.DilationW, pt: g.PadTop, pl: g.PadLeft, groups: p.Groups, oh: g.OutHeight, ow: g.OutWidth, act: p.Activation,
		xCount: p.Batch * p.InChannels * p.Height * p.Width, wCount: p.OutChannels * (p.InChannels / p.Groups) * p.KernelHeight * p.KernelWidth, allowResidue: true}, a)
}

// EncodeTranspose records y = activation(convTranspose(x, w) + bias) for the problem into enc. Residual must be nil.
func (c *Conv) EncodeTranspose(enc *onegpu.Encoder, p ConvTransposeProblem, a ConvArgs) error {
	defer c.e.lock()()
	const name = "Conv.EncodeTranspose"
	g, err := p.geometry(name)
	if err != nil {
		return err
	}
	return c.run(enc, convOperands{name: name, mode: 1, batch: p.Batch, cin: p.InChannels, h: p.Height, w: p.Width, cout: p.OutChannels, kh: p.KernelHeight, kw: p.KernelWidth,
		sh: p.StrideH, sw: p.StrideW, dh: p.DilationH, dw: p.DilationW, pt: p.PadTop, pl: p.PadLeft, groups: p.Groups, oh: g.OutHeight, ow: g.OutWidth, act: p.Activation,
		xCount: p.Batch * p.InChannels * p.Height * p.Width, wCount: p.InChannels * (p.OutChannels / p.Groups) * p.KernelHeight * p.KernelWidth}, a)
}

func (c *Conv) run(enc *onegpu.Encoder, o convOperands, a ConvArgs) error {
	e, name := c.e, o.name
	t := a.X.Type
	if t != Float32 && t != Float16 {
		return shapeErr(name, "type", "convolution takes float32 or float16 tensors")
	}
	if a.W.Type != t || a.Y.Type != t {
		return shapeErr(name, "type", "x, w and y must hold one element type")
	}
	if o.act.Op >= numUnary {
		return shapeErr(name, "activation", "unknown function")
	}
	yCount := o.batch * o.cout
	yCount64 := int64(yCount) * int64(o.oh) * int64(o.ow)
	if yCount64 > 1<<31-1 || int64(o.xCount) > 1<<31-1 {
		return shapeErr(name, "problem", "a tensor holds more than 2^31-1 elements")
	}
	yCount = int(yCount64)
	if err := e.span(name, "x", a.X, o.xCount); err != nil {
		return err
	}
	if err := e.span(name, "w", a.W, o.wCount); err != nil {
		return err
	}
	if err := e.span(name, "y", a.Y, yCount); err != nil {
		return err
	}
	flags := uint32(0)
	bias, res := a.X, a.X
	if a.Bias.Buffer != nil {
		if a.Bias.Type != t {
			return shapeErr(name, "bias", "must hold "+t.String()+" elements like x")
		}
		if err := e.span(name, "bias", a.Bias, o.cout); err != nil {
			return err
		}
		bias, flags = a.Bias, flags|1
	}
	if a.Residual.Buffer != nil {
		if !o.allowResidue {
			return shapeErr(name, "residual", "a transposed convolution takes no residual")
		}
		if a.Residual.Type != t {
			return shapeErr(name, "residual", "must hold "+t.String()+" elements like x")
		}
		if err := e.span(name, "residual", a.Residual, yCount); err != nil {
			return err
		}
		res, flags = a.Residual, flags|2
	}
	for _, s := range []struct {
		arg  string
		span Span
	}{{"columns", a.Columns}, {"accumulators", a.Accumulators}} {
		if s.span.Buffer != nil {
			if err := e.span(name, s.arg, s.span, 0); err != nil {
				return err
			}
		}
	}
	for _, in := range []struct {
		sp Span
		n  int
	}{{a.X, o.xCount}, {a.W, o.wCount}, {bias, o.cout}} {
		if err := outOverlap(name, a.Y, yCount, in.sp, in.n, false); err != nil {
			return err
		}
	}
	if a.Residual.Buffer != nil {
		if err := outOverlap(name, a.Y, yCount, res, yCount, true); err != nil {
			return err
		}
	}
	threads := yCount
	if t == Float16 {
		threads = wordThreads(a.Y, yCount)
	}
	gx, gy, err := e.grid(name, threads)
	if err != nil {
		return err
	}
	act := uint32(o.act.Op)
	if o.mode == 0 && e.dev.Backend() == "vulkan" && o.cin/o.groups > 1 {
		return c.runVulkan(enc, o, a, bias, res, act, flags)
	}
	var w pushWriter
	w.u32(uint32(yCount), uint32(t), o.mode, gx)
	w.u32(uint32(o.cin), uint32(o.h), uint32(o.w), uint32(o.cout))
	w.u32(uint32(o.kh), uint32(o.kw), uint32(o.sh), uint32(o.sw))
	w.u32(uint32(o.dh), uint32(o.dw), uint32(o.pt), uint32(o.pl))
	w.u32(uint32(o.groups), uint32(o.oh), uint32(o.ow), uint32(o.batch))
	w.u32(uint32(a.X.Offset), uint32(a.W.Offset), uint32(bias.Offset), uint32(res.Offset), uint32(a.Y.Offset))
	w.u32(act)
	w.f32(o.act.P0)
	w.f32(o.act.P1)
	w.u32(flags)
	if coopEntry := c.coopConv(t, o); coopEntry != nil {
		cg, mg := o.cin/o.groups, o.cout/o.groups
		k := cg * o.kh * o.kw
		m := int64(o.batch) * int64(o.oh) * int64(o.ow)
		tilesM, tilesN := (m+63)/64, (int64(mg)+63)/64
		total := int64(o.groups) * tilesM * tilesN
		if m > 1<<31-1 || total > 1<<31-1 {
			return shapeErr(name, "problem", "too many workgroups")
		}
		cx, cy, err := e.gridGroups(name, int(total))
		if err != nil {
			return err
		}
		var cw pushWriter
		cw.u32(uint32(m), uint32(k), uint32(tilesM), uint32(tilesN))
		cw.u32(uint32(o.cin), uint32(o.h), uint32(o.w), uint32(o.cout))
		cw.u32(uint32(o.kh), uint32(o.kw), uint32(o.sh), uint32(o.sw))
		cw.u32(uint32(o.dh), uint32(o.dw), uint32(o.pt), uint32(o.pl))
		cw.u32(uint32(o.groups), uint32(o.oh), uint32(o.ow), uint32(o.batch))
		cw.u32(uint32(a.X.Offset), uint32(a.W.Offset), uint32(bias.Offset), uint32(res.Offset), uint32(a.Y.Offset))
		cw.u32(act)
		cw.f32(o.act.P0)
		cw.f32(o.act.P1)
		cw.u32(flags, cx)
		return e.record(enc, step{entry: coopEntry, bufs: [8]*onegpu.Buffer{a.X.Buffer, a.W.Buffer, bias.Buffer, res.Buffer, a.Y.Buffer}, push: cw.b, gx: cx, gy: cy})
	}
	return e.record(enc, step{entry: shaders.NnConvCvDirect, bufs: [8]*onegpu.Buffer{a.X.Buffer, a.W.Buffer, bias.Buffer, res.Buffer, a.Y.Buffer}, push: w.b, gx: gx, gy: gy})
}

// vkTile is one tile shape of the implicit-GEMM convolution: BM output channels by BN output pixels.
type vkTile struct {
	bm, bn int
	entry  *shader.Entry
}

var vkTiles = [...]vkTile{
	{64, 64, shaders.CvkConv64x64ConvVk},
	{64, 32, shaders.CvkConv64x32ConvVk},
	{32, 64, shaders.CvkConv32x64ConvVk},
	{32, 32, shaders.CvkConv32x32ConvVk},
}

// The implicit-GEMM convolution fills the device in two ways: a smaller tile, or a split of k into ranges whose float32
// partial sums a second kernel adds in range order. The choice depends on the shape only, so one problem always runs
// the same kernels; every tile shape sums each output in the same order, and the split changes the grouping of terms
// the same way on every run.
var (
	vkFillGroups = 192      // workgroups below which the device is considered idle
	vkMaxSplit   = 16       // most k ranges
	vkMinRange   = 128      // fewest taps in a k range
	vkScratchCap = 64 << 20 // bytes of partial sums
)

// vkPlan picks the tile and the number of k ranges for a problem: the first tile (largest first) that fills the device,
// splitting k where that is what fills it, else the smallest tile with the split it can use.
func vkPlan(images int64, mg, npix, k int) (tile vkTile, tilesM, tilesP, groups int64, nsplit, kper int) {
	for i, tl := range vkTiles {
		tilesM, tilesP = int64((mg+tl.bm-1)/tl.bm), int64((npix+tl.bn-1)/tl.bn)
		groups = images * tilesM * tilesP
		ns := 1
		if groups < int64(vkFillGroups) {
			ns = int(min(int64(vkMaxSplit), (int64(vkFillGroups)+groups-1)/groups, int64(k/vkMinRange)))
			ns = int(min(int64(ns), int64(vkScratchCap)/(4*images*int64(mg)*int64(npix))))
			ns = max(ns, 1)
		}
		kper = k
		if ns > 1 {
			kper = (k + ns - 1) / ns
			kper = (kper + 15) &^ 15
			ns = (k + kper - 1) / kper
		}
		tile, nsplit = tl, ns
		if groups*int64(ns) >= int64(vkFillGroups) || i == len(vkTiles)-1 {
			return
		}
	}
	return
}

// vkScratch returns a buffer of at least n bytes for partial sums, kept for the family's later calls. A buffer that is
// outgrown is closed once the encoder that last recorded it has been submitted.
func (c *Conv) vkScratch(enc *onegpu.Encoder, n int) (*onegpu.Buffer, error) {
	if c.scratch == nil || c.scratchSize < n {
		size := max(n, 2*c.scratchSize, 1<<20)
		b, err := c.e.dev.NewBuffer(onegpu.BufferDesc{Size: uint64(size), Usage: onegpu.DefaultComputeUsage, Label: "kernels.conv partial sums"})
		if err != nil {
			return nil, err
		}
		if c.scratch != nil {
			c.old = append(c.old, retiredBuffer{c.scratch, c.scratchEnc})
		}
		c.scratch, c.scratchSize = b, size
	}
	c.scratchEnc = enc
	keep := c.old[:0]
	for _, r := range c.old {
		if r.enc == nil || r.enc.Submitted() {
			_ = r.buf.Close()
		} else {
			keep = append(keep, r)
		}
	}
	c.old = keep
	return c.scratch, nil
}

type retiredBuffer struct {
	buf *onegpu.Buffer
	enc *onegpu.Encoder
}

// runVulkan records the implicit-GEMM convolution: each output element is a float32 sum in increasing k of the products
// of the window and the weights (in ranges added in order when k is split), then bias, residual and activation.
func (c *Conv) runVulkan(enc *onegpu.Encoder, o convOperands, a ConvArgs, bias, res Span, act uint32, flags uint32) error {
	e, name := c.e, o.name
	mg := o.cout / o.groups
	npix := o.oh * o.ow
	k := o.cin / o.groups * o.kh * o.kw
	images := int64(o.batch) * int64(o.groups)
	tile, tilesM, tilesP, total, nsplit, kper := vkPlan(images, mg, npix, k)
	total *= int64(nsplit)
	if total > 1<<31-1 {
		return shapeErr(name, "problem", "too many workgroups")
	}
	gx, gy, err := e.gridGroups(name, int(total))
	if err != nil {
		return err
	}
	out := a.Y.Buffer
	outOff := a.Y.Offset
	var part *onegpu.Buffer
	if nsplit > 1 {
		part, err = c.vkScratch(enc, 4*nsplit*o.batch*o.cout*npix)
		if err != nil {
			return err
		}
		out, outOff = part, 0
	}
	var w pushWriter
	w.u32(uint32(a.X.Type), uint32(mg), uint32(npix), uint32(k))
	w.u32(uint32(tilesM), uint32(tilesP), uint32(o.groups), uint32(o.batch))
	w.u32(uint32(o.cin), uint32(o.h), uint32(o.w), uint32(o.kh))
	w.u32(uint32(o.kw), uint32(o.sh), uint32(o.sw), uint32(o.dh))
	w.u32(uint32(o.dw), uint32(o.pt), uint32(o.pl), uint32(o.ow))
	w.u32(uint32(a.X.Offset), uint32(a.W.Offset), uint32(bias.Offset), uint32(res.Offset))
	w.u32(uint32(outOff), act)
	w.f32(o.act.P0)
	w.f32(o.act.P1)
	w.u32(flags, gx, uint32(kper), uint32(nsplit))
	main := step{entry: tile.entry, bufs: [8]*onegpu.Buffer{a.X.Buffer, a.W.Buffer, bias.Buffer, res.Buffer, out}, push: w.b, gx: gx, gy: gy}
	if nsplit == 1 {
		return e.record(enc, main)
	}
	n := o.batch * o.cout * npix
	threads := n
	if a.X.Type == Float16 {
		threads = wordThreads(a.Y, n)
	}
	rx, ry, err := e.grid(name, threads)
	if err != nil {
		return err
	}
	var r pushWriter
	r.u32(uint32(a.X.Type), uint32(n), uint32(nsplit), uint32(npix))
	r.u32(uint32(o.cout), flags, uint32(bias.Offset), uint32(res.Offset))
	r.u32(uint32(a.Y.Offset), act)
	r.f32(o.act.P0)
	r.f32(o.act.P1)
	r.u32(rx)
	return e.record(enc, main, step{entry: shaders.CvkConvReduceConvReduce, bufs: [8]*onegpu.Buffer{part, nil, bias.Buffer, res.Buffer, a.Y.Buffer}, push: r.b, gx: rx, gy: ry})
}
