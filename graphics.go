package onegpu

import (
	"fmt"
	"sort"

	"recursiveai.org/go/oneshader/pipeline"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu/driver"
)

// Coordinates. Clip space has +Y up and depth 0 (near) to 1 (far); the framebuffer origin is its top-left texel and y
// grows downward, whichever backend draws. A viewport maps normalized device y = +1 to its top edge. A triangle whose
// vertices appear counter-clockwise on the screen is front-facing under [FrontCCW].

// Limits of graphics pipelines and passes, the same on every backend.
const (
	// MaxColorAttachments is the most color attachments of a pass and color targets of a pipeline.
	MaxColorAttachments = 8
	// MaxVertexBuffers is the most vertex buffer slots a pipeline uses.
	MaxVertexBuffers = 16
	// MaxVertexAttributes is the most vertex attributes of a pipeline.
	MaxVertexAttributes = 32
	// MaxVertexStride is the largest stride of a vertex buffer.
	MaxVertexStride = 2048
)

// Topology is the primitive topology of a pipeline.
type Topology = driver.Topology

// The topologies; the zero value is a list of triangles.
const (
	PrimitiveTriangleList  = driver.PrimitiveTriangleList
	PrimitiveTriangleStrip = driver.PrimitiveTriangleStrip
	PrimitiveLineList      = driver.PrimitiveLineList
	PrimitiveLineStrip     = driver.PrimitiveLineStrip
	PrimitivePointList     = driver.PrimitivePointList
)

// CullMode says which faces a pipeline discards; the zero value culls nothing.
type CullMode = driver.CullMode

// The cull modes.
const (
	CullNone  = driver.CullNone
	CullFront = driver.CullFront
	CullBack  = driver.CullBack
)

// FrontFace says which winding, as seen on the screen, is a front face; the zero value is counter-clockwise.
type FrontFace = driver.FrontFace

// The windings.
const (
	FrontCCW = driver.FrontCCW
	FrontCW  = driver.FrontCW
)

// PolygonMode says how triangles are rasterized; the zero value fills them. [PolygonLine] and [PolygonPoint] need
// Capabilities.FillModeNonSolid.
type PolygonMode = driver.PolygonMode

// The polygon modes.
const (
	PolygonFill  = driver.PolygonFill
	PolygonLine  = driver.PolygonLine
	PolygonPoint = driver.PolygonPoint
)

// StepMode says whether a vertex buffer advances per vertex or per instance.
type StepMode = driver.StepMode

// The step modes.
const (
	StepModeVertex   = driver.StepModeVertex
	StepModeInstance = driver.StepModeInstance
)

// StencilOp is what a stencil test does with the stored value.
type StencilOp = driver.StencilOp

// The stencil operations; the zero value keeps the value.
const (
	StencilKeep           = driver.StencilKeep
	StencilZero           = driver.StencilZero
	StencilReplace        = driver.StencilReplace
	StencilIncrementClamp = driver.StencilIncrementClamp
	StencilDecrementClamp = driver.StencilDecrementClamp
	StencilInvert         = driver.StencilInvert
	StencilIncrementWrap  = driver.StencilIncrementWrap
	StencilDecrementWrap  = driver.StencilDecrementWrap
)

// StencilFace is the stencil state of front- or back-facing primitives.
type StencilFace = driver.StencilFace

// DepthStencilState is the depth and stencil state of a pipeline.
//
// The depth test passes when the fragment's depth satisfies DepthCompare against the stored depth; [CompareNone] turns
// the test off, and then depth is not written either. Depth is written when the test passes and DepthWrite is set.
//
// The stencil test needs a format with a stencil aspect and StencilTest set; it passes when (reference & StencilReadMask)
// satisfies the face's Compare against (stored & StencilReadMask), and the face's operations change only the bits in
// StencilWriteMask (a zero mask therefore means no bits: set 0xff for the usual test). Lines and points use Front. The reference is set with [RenderPass.SetStencilReference].
type DepthStencilState struct {
	Format       Format
	DepthCompare CompareFunc
	DepthWrite   bool

	StencilTest      bool
	Front, Back      StencilFace
	StencilReadMask  uint8
	StencilWriteMask uint8
}

// DepthBias offsets the depth of triangles by Constant*r + Slope*m, where r is the smallest difference of two depth
// values the format can store and m the largest depth slope of the triangle; Clamp, when not 0, limits the offset. The
// zero value adds nothing. A non-zero Clamp needs Capabilities.DepthBiasClamp.
type DepthBias = driver.DepthBias

// BlendFactor weighs the source or destination color in a blend equation.
type BlendFactor = driver.BlendFactor

// The blend factors; the zero value is zero.
const (
	BlendFactorZero                  = driver.BlendFactorZero
	BlendFactorOne                   = driver.BlendFactorOne
	BlendFactorSrc                   = driver.BlendFactorSrc
	BlendFactorOneMinusSrc           = driver.BlendFactorOneMinusSrc
	BlendFactorSrcAlpha              = driver.BlendFactorSrcAlpha
	BlendFactorOneMinusSrcAlpha      = driver.BlendFactorOneMinusSrcAlpha
	BlendFactorDst                   = driver.BlendFactorDst
	BlendFactorOneMinusDst           = driver.BlendFactorOneMinusDst
	BlendFactorDstAlpha              = driver.BlendFactorDstAlpha
	BlendFactorOneMinusDstAlpha      = driver.BlendFactorOneMinusDstAlpha
	BlendFactorSrcAlphaSaturated     = driver.BlendFactorSrcAlphaSaturated
	BlendFactorConstant              = driver.BlendFactorConstant
	BlendFactorOneMinusConstant      = driver.BlendFactorOneMinusConstant
	BlendFactorConstantAlpha         = driver.BlendFactorConstantAlpha
	BlendFactorOneMinusConstantAlpha = driver.BlendFactorOneMinusConstantAlpha
)

// BlendOp combines the weighted source and destination; the zero value adds. Min and max ignore the factors.
type BlendOp = driver.BlendOp

// The blend operations.
const (
	BlendOpAdd             = driver.BlendOpAdd
	BlendOpSubtract        = driver.BlendOpSubtract
	BlendOpReverseSubtract = driver.BlendOpReverseSubtract
	BlendOpMin             = driver.BlendOpMin
	BlendOpMax             = driver.BlendOpMax
)

// BlendComponent is the equation of the color or the alpha channel: result = Src*source (op) Dst*destination.
type BlendComponent = driver.BlendComponent

// BlendState blends a fragment's color with the attachment's value in the attachment's format: float arithmetic with one
// rounding to the format, in linear values for sRGB formats. Source colors are clamped to [0, 1] for normalized formats first.
type BlendState = driver.BlendState

// BlendAlpha is the usual non-premultiplied alpha blend: source*alpha + destination*(1-alpha), alpha accumulating the same way.
func BlendAlpha() *BlendState {
	c := BlendComponent{Src: BlendFactorSrcAlpha, Dst: BlendFactorOneMinusSrcAlpha}
	return &BlendState{Color: c, Alpha: BlendComponent{Src: BlendFactorOne, Dst: BlendFactorOneMinusSrcAlpha}}
}

// BlendPremultiplied blends a premultiplied source: source + destination*(1-alpha).
func BlendPremultiplied() *BlendState {
	c := BlendComponent{Src: BlendFactorOne, Dst: BlendFactorOneMinusSrcAlpha}
	return &BlendState{Color: c, Alpha: c}
}

// BlendAdditive adds the source (scaled by its alpha) to the destination.
func BlendAdditive() *BlendState {
	return &BlendState{Color: BlendComponent{Src: BlendFactorSrcAlpha, Dst: BlendFactorOne}, Alpha: BlendComponent{Src: BlendFactorOne, Dst: BlendFactorOne}}
}

// ColorMask is the set of channels a color target writes. The zero value writes every channel; use [ColorWriteNone] to write none.
type ColorMask uint8

// The channel bits.
const (
	ColorWriteR ColorMask = 1 << iota
	ColorWriteG
	ColorWriteB
	ColorWriteA
	// ColorWriteNone masks every channel out.
	ColorWriteNone ColorMask = 1 << 7
	// ColorWriteAll writes every channel (the zero value does the same).
	ColorWriteAll = ColorWriteR | ColorWriteG | ColorWriteB | ColorWriteA
)

func (m ColorMask) driver() driver.ColorMask {
	if m == 0 {
		return driver.ColorWriteAll
	}
	return driver.ColorMask(m & ColorWriteAll)
}

// ColorTarget is the format, blending and write mask of one color attachment of a pipeline.
type ColorTarget struct {
	Format Format
	// Blend is nil for no blending.
	Blend     *BlendState
	WriteMask ColorMask
}

// VertexFormat names how a vertex attribute is stored, in WebGPU's spelling as oneshader's reflection writes it:
// "float32x3", "unorm8x4", "uint16x2", "sint32" and so on; see the constants.
type VertexFormat = shader.VertexFormat

// The vertex formats.
const (
	VertexFloat32   VertexFormat = "float32"
	VertexFloat32x2 VertexFormat = "float32x2"
	VertexFloat32x3 VertexFormat = "float32x3"
	VertexFloat32x4 VertexFormat = "float32x4"
	VertexSint32    VertexFormat = "sint32"
	VertexSint32x2  VertexFormat = "sint32x2"
	VertexSint32x3  VertexFormat = "sint32x3"
	VertexSint32x4  VertexFormat = "sint32x4"
	VertexUint32    VertexFormat = "uint32"
	VertexUint32x2  VertexFormat = "uint32x2"
	VertexUint32x3  VertexFormat = "uint32x3"
	VertexUint32x4  VertexFormat = "uint32x4"
	VertexFloat16x2 VertexFormat = "float16x2"
	VertexFloat16x4 VertexFormat = "float16x4"
	VertexUnorm8x4  VertexFormat = "unorm8x4"
	VertexSnorm8x4  VertexFormat = "snorm8x4"
	VertexUint8x4   VertexFormat = "uint8x4"
	VertexSint8x4   VertexFormat = "sint8x4"
	VertexUnorm16x2 VertexFormat = "unorm16x2"
	VertexUnorm16x4 VertexFormat = "unorm16x4"
	VertexSnorm16x2 VertexFormat = "snorm16x2"
	VertexSnorm16x4 VertexFormat = "snorm16x4"
	VertexUint16x2  VertexFormat = "uint16x2"
	VertexUint16x4  VertexFormat = "uint16x4"
	VertexSint16x2  VertexFormat = "sint16x2"
	VertexSint16x4  VertexFormat = "sint16x4"
)

// VertexAttribute reads Format at Offset bytes into each vertex and feeds the vertex shader input at Location.
// Components the format lacks read as 0, and a missing fourth component as 1.
type VertexAttribute struct {
	Location uint32
	Format   VertexFormat
	Offset   uint32
}

// VertexBufferLayout describes the vertices of one vertex buffer slot: Stride bytes apart, advancing per vertex or per instance.
type VertexBufferLayout struct {
	Stride     uint32
	Step       StepMode
	Attributes []VertexAttribute
}

// VertexLayoutOption tunes [VertexLayoutOf].
type VertexLayoutOption func(*vertexLayoutConfig)

type vertexLayoutConfig struct {
	step      StepMode
	over      pipeline.VertexOverrides
	overrides bool
}

// WithStepMode makes the layout advance per instance instead of per vertex.
func WithStepMode(m StepMode) VertexLayoutOption { return func(c *vertexLayoutConfig) { c.step = m } }

// WithVertexStride replaces the stride the shader's inputs imply (their tightly packed size).
func WithVertexStride(stride uint32) VertexLayoutOption {
	return func(c *vertexLayoutConfig) { c.over.Stride, c.overrides = stride, true }
}

// WithAttribute adapts the attribute at location to a buffer the application already has: format (empty keeps the
// shader's) and offset (negative keeps the packed one). The format must be of the class the shader input has: float,
// unorm, snorm and half formats for float inputs, uint formats for uint, sint for sint.
func WithAttribute(location uint32, format VertexFormat, offset int64) VertexLayoutOption {
	return func(c *vertexLayoutConfig) {
		if c.over.Attributes == nil {
			c.over.Attributes = map[uint32]pipeline.AttributeOverride{}
		}
		ov := pipeline.AttributeOverride{Format: format}
		if offset >= 0 {
			o := uint32(offset)
			ov.Offset = &o
		}
		c.over.Attributes[location] = ov
		c.overrides = true
	}
}

// VertexLayoutOf derives one vertex buffer layout from a vertex shader's reflection: its inputs tightly packed in location
// order, in the formats the shader's types imply, advancing per vertex unless [WithStepMode] says otherwise. Overrides
// that put an attribute outside the stride, off its alignment (the smaller of 4 and the format size), in another
// class or at a location the shader does not read are a [*ShapeError].
func VertexLayoutOf(sh Shader, opts ...VertexLayoutOption) (VertexBufferLayout, error) {
	const op = "VertexLayoutOf"
	if sh == nil || sh.ShaderStage() != shader.Vertex {
		return VertexBufferLayout{}, &ShapeError{Op: op, Arg: "shader", Msg: "must be a vertex entry point"}
	}
	var cfg vertexLayoutConfig
	for _, o := range opts {
		o(&cfg)
	}
	stride, attrs := sh.VertexLayout()
	vl := &pipeline.VertexLayout{Stride: stride}
	for _, a := range attrs {
		vl.Attributes = append(vl.Attributes, pipeline.VertexAttribute{Location: a.Location, Format: a.Format, Offset: a.Offset})
	}
	if cfg.overrides {
		var err error
		if vl, err = vl.WithOverrides(cfg.over); err != nil {
			return VertexBufferLayout{}, &ShapeError{Op: op, Arg: "overrides", Msg: err.Error()}
		}
	}
	out := VertexBufferLayout{Stride: vl.Stride, Step: cfg.step}
	for _, a := range vl.Attributes {
		out.Attributes = append(out.Attributes, VertexAttribute{Location: a.Location, Format: a.Format, Offset: a.Offset})
	}
	return out, nil
}

// VertexStream describes one vertex buffer of a shader whose inputs come from several: it takes the inputs from
// FirstLocation up to the next stream's first location.
type VertexStream struct {
	FirstLocation uint32
	Stride        uint32
	Step          StepMode
}

// VertexStreamsOf splits a vertex shader's inputs over several vertex buffers. Streams may be given in any order; the
// result is ordered by first location, each stream with its inputs tightly packed from offset 0 in location order. A stride
// smaller than the packed size is a [*ShapeError].
func VertexStreamsOf(sh Shader, streams ...VertexStream) ([]VertexBufferLayout, error) {
	const op = "VertexStreamsOf"
	if sh == nil || sh.ShaderStage() != shader.Vertex {
		return nil, &ShapeError{Op: op, Arg: "shader", Msg: "must be a vertex entry point"}
	}
	ss := append([]VertexStream(nil), streams...)
	sort.SliceStable(ss, func(i, j int) bool { return ss[i].FirstLocation < ss[j].FirstLocation })
	_, attrs := sh.VertexLayout()
	attrs = append([]shader.VertexAttribute(nil), attrs...)
	sort.Slice(attrs, func(i, j int) bool { return attrs[i].Location < attrs[j].Location })
	out := make([]VertexBufferLayout, len(ss))
	for i := range ss {
		out[i] = VertexBufferLayout{Stride: ss[i].Stride, Step: ss[i].Step}
		if i > 0 && ss[i].FirstLocation == ss[i-1].FirstLocation {
			return nil, &ShapeError{Op: op, Arg: "streams", Msg: fmt.Sprintf("two streams start at location %d", ss[i].FirstLocation)}
		}
		var off uint32
		for _, a := range attrs {
			if a.Location < ss[i].FirstLocation || (i+1 < len(ss) && a.Location >= ss[i+1].FirstLocation) {
				continue
			}
			size, _ := shader.FormatSize(a.Format)
			out[i].Attributes = append(out[i].Attributes, VertexAttribute{Location: a.Location, Format: a.Format, Offset: off})
			off += size
		}
		if off > ss[i].Stride {
			return nil, &ShapeError{Op: op, Arg: "streams", Msg: fmt.Sprintf("the stream at location %d needs %d bytes per vertex; its stride is %d", ss[i].FirstLocation, off, ss[i].Stride)}
		}
	}
	if len(ss) > 0 {
		first := ss[0].FirstLocation
		for _, a := range attrs {
			if a.Location < first {
				return nil, &ShapeError{Op: op, Arg: "streams", Msg: fmt.Sprintf("the shader reads location %d, below the first stream", a.Location)}
			}
		}
	}
	return out, nil
}

// GraphicsPipelineDesc describes a graphics pipeline.
//
// A nil Layout is derived from the two shaders with [LayoutOf] (no dynamic bindings, no widened stages); the pipeline owns
// that layout and closes it with itself, and [GraphicsPipeline.Layout] returns it for making bind groups. A given Layout must
// declare every resource of both shaders and stays the caller's. A nil VertexBuffers is one buffer derived from the vertex
// shader's inputs with [VertexLayoutOf] (none when the shader reads no vertex inputs); a shader that takes its inputs from
// several buffers needs [VertexStreamsOf]. Pixel may be nil for a pipeline that only writes depth. Colors lists the color targets of the passes the pipeline draws in (none for
// a depth-only pass); DepthStencil is nil when those passes have no depth-stencil attachment. SampleCount is 1, or 2, 4, 8
// up to the device's MaxSampleCount, and equals the attachments' ([0 means 1]).
type GraphicsPipelineDesc struct {
	Label  string
	Layout *PipelineLayout
	Vertex *ShaderModule
	Pixel  *ShaderModule

	VertexBuffers []VertexBufferLayout

	Topology Topology
	// PrimitiveRestart makes the all-ones index start a new strip in indexed draws of strip topologies.
	PrimitiveRestart bool
	Cull             CullMode
	FrontFace        FrontFace
	PolygonMode      PolygonMode
	// DepthClamp clamps fragment depth to the viewport's range instead of clipping at the near and far planes; it needs
	// Capabilities.DepthClamp.
	DepthClamp bool
	DepthBias  DepthBias

	DepthStencil *DepthStencilState
	Colors       []ColorTarget

	SampleCount uint32
	// AlphaToCoverage replaces the coverage of a fragment by a mask whose size follows the first color output's alpha.
	AlphaToCoverage bool
}

// GraphicsPipeline is a compiled graphics pipeline. It is safe for concurrent use; see the package documentation for its lifetime.
type GraphicsPipeline struct {
	dev    *Device
	be     driver.GraphicsPipeline
	layout *PipelineLayout
	desc   GraphicsPipelineDesc
	// vertexSlots is the number of vertex buffer slots the pipeline reads.
	vertexSlots int
	samples     uint32
	owned       []interface{ Close() error } // objects made for the pipeline, closed after it
	closeOnce
}

// Layout returns the pipeline layout.
func (p *GraphicsPipeline) Layout() *PipelineLayout { return p.layout }

// Label returns the label the pipeline was made with.
func (p *GraphicsPipeline) Label() string { return p.desc.Label }

// Close releases the pipeline, and the layout and shader modules it made for itself. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (p *GraphicsPipeline) Close() error {
	if p.markClosed() {
		p.dev.release(p.be)
		for _, o := range p.owned {
			_ = o.Close()
		}
	}
	return nil
}

func (d *Device) graphicsBackend(op string) (driver.GraphicsDevice, error) {
	if err := d.enter(op); err != nil {
		return nil, err
	}
	gd, ok := d.be.(driver.GraphicsDevice)
	if !ok {
		d.leave()
		return nil, &UnsupportedError{Capability: CapabilityGraphics, Detail: "expected graphics pipelines; actual " + "backend " + d.backend + " has none"}
	}
	return gd, nil
}

func vertexFormatSize(f VertexFormat) (uint32, bool) { return shader.FormatSize(f) }

// vertexClass is 0 for float-like formats, 1 for unsigned and 2 for signed integers.
func vertexClass(f VertexFormat) int {
	switch {
	case len(f) >= 4 && f[:4] == "uint":
		return 1
	case len(f) >= 4 && f[:4] == "sint":
		return 2
	}
	return 0
}

// NewGraphicsPipeline creates a graphics pipeline.
//
// Errors: [*ShapeError] for a layout that lacks a shader's resource, modules of the wrong stage, vertex buffers or
// attributes that are malformed (an unknown format, an attribute past its stride or off its alignment, two attributes at one
// location, a format of another class than the shader input's, a stride or count over MaxVertexStride, MaxVertexBuffers or
// MaxVertexAttributes), formats that are not color or depth formats, or more than [MaxColorAttachments] targets;
// [*UnsupportedError] for a sample count above MaxSampleCount, or a pipeline that asks for something the device lacks;
// the Capability names it ("MaxSampleCount", "DepthClamp", "DepthBiasClamp", "FillModeNonSolid").
func (d *Device) NewGraphicsPipeline(desc GraphicsPipelineDesc) (*GraphicsPipeline, error) {
	const op = "Device.NewGraphicsPipeline"
	gd, err := d.graphicsBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	if _, err := d.computeBackend(op); err != nil {
		return nil, err
	}
	defer d.leave()
	l, vm, pm := desc.Layout, desc.Vertex, desc.Pixel
	if vm == nil {
		return nil, &ShapeError{Op: op, Arg: "desc", Msg: "needs a vertex shader module"}
	}
	if (l != nil && l.dev != d) || vm.dev != d || (pm != nil && pm.dev != d) {
		return nil, &ShapeError{Op: op, Arg: "desc", Msg: "holds an object of another device"}
	}
	if (l != nil && l.isClosed()) || vm.isClosed() || (pm != nil && pm.isClosed()) {
		return nil, &MisuseError{Op: op, Msg: "the layout or a shader module is closed"}
	}
	var owned []interface{ Close() error }
	built := false
	defer func() {
		if !built {
			for _, o := range owned {
				_ = o.Close()
			}
		}
	}()
	if l == nil {
		shaders := []Shader{vm.sh}
		if pm != nil {
			shaders = append(shaders, pm.sh)
		}
		ld, err := LayoutOf(shaders, LayoutOptions{})
		if err != nil {
			return nil, err
		}
		ld.Label = desc.Label
		if l, err = d.NewPipelineLayout(ld); err != nil {
			return nil, err
		}
		owned = append(owned, l)
	}
	if desc.VertexBuffers == nil {
		if _, attrs := vm.sh.VertexLayout(); len(attrs) > 0 {
			vl, err := VertexLayoutOf(vm.sh)
			if err != nil {
				return nil, err
			}
			desc.VertexBuffers = []VertexBufferLayout{vl}
		}
	}
	if vm.sh.ShaderStage() != shader.Vertex {
		return nil, &ShapeError{Op: op, Arg: "vertex", Msg: "is a " + vm.sh.ShaderStage().String() + " entry point; it must be a vertex one"}
	}
	if pm != nil && pm.sh.ShaderStage() != shader.Pixel {
		return nil, &ShapeError{Op: op, Arg: "pixel", Msg: "is a " + pm.sh.ShaderStage().String() + " entry point; it must be a pixel one"}
	}
	if err := checkLayoutFits(op, l, vm.sh); err != nil {
		return nil, err
	}
	if pm != nil {
		if err := checkLayoutFits(op, l, pm.sh); err != nil {
			return nil, err
		}
	}
	if err := d.checkVertexBuffers(op, desc.VertexBuffers, vm.sh); err != nil {
		return nil, err
	}
	if len(desc.Colors) > MaxColorAttachments {
		return nil, &ShapeError{Op: op, Arg: "colors", Msg: fmt.Sprintf("%d targets; the most is %d", len(desc.Colors), MaxColorAttachments)}
	}
	if len(desc.Colors) == 0 && desc.DepthStencil == nil {
		return nil, &ShapeError{Op: op, Arg: "colors", Msg: "the pipeline has neither a color target nor a depth-stencil state"}
	}
	dc := make([]driver.ColorTarget, len(desc.Colors))
	for i, c := range desc.Colors {
		if !c.Format.Valid() || c.Format.IsDepth() {
			return nil, &ShapeError{Op: op, Arg: "colors", Msg: fmt.Sprintf("target %d has format %s, which is not a color format", i, c.Format)}
		}
		if c.Blend != nil && c.Format.IsInteger() {
			return nil, &ShapeError{Op: op, Arg: "colors", Msg: fmt.Sprintf("target %d is an integer format; integer formats cannot blend", i)}
		}
		dc[i] = driver.ColorTarget{Format: c.Format, Blend: c.Blend, Mask: c.WriteMask.driver()}
		if c.WriteMask&ColorWriteNone != 0 && c.WriteMask&ColorWriteAll == 0 {
			dc[i].Mask = 0
		}
	}
	var ds *driver.DepthStencilState
	if s := desc.DepthStencil; s != nil {
		if !s.Format.IsDepth() {
			return nil, &ShapeError{Op: op, Arg: "depthStencil", Msg: fmt.Sprintf("format %s is not a depth format", s.Format)}
		}
		if s.StencilTest && !s.Format.HasStencil() {
			return nil, &ShapeError{Op: op, Arg: "depthStencil", Msg: fmt.Sprintf("the stencil test needs a format with a stencil aspect; %s has none", s.Format)}
		}
		if s.DepthCompare > CompareAlways {
			return nil, &ShapeError{Op: op, Arg: "depthStencil", Msg: "unknown depth comparison"}
		}
		st := driver.DepthStencilState{Format: s.Format, DepthCompare: s.DepthCompare, DepthWrite: s.DepthWrite, StencilTest: s.StencilTest,
			Front: s.Front, Back: s.Back, StencilReadMask: s.StencilReadMask, StencilWriteMask: s.StencilWriteMask}
		ds = &st
	}
	samples := desc.SampleCount
	if samples == 0 {
		samples = 1
	}
	if samples != 1 && samples != 2 && samples != 4 && samples != 8 {
		return nil, &ShapeError{Op: op, Arg: "sampleCount", Msg: fmt.Sprintf("%d is not 1, 2, 4 or 8", samples)}
	}
	if m := d.caps.MaxSampleCount; m != 0 && samples > m {
		return nil, &UnsupportedError{Capability: CapabilityMaxSampleCount, Need: uint64(samples), Have: uint64(m), Limit: true}
	}
	if desc.DepthClamp && !d.caps.DepthClamp {
		return nil, &UnsupportedError{Capability: CapabilityDepthClamp, Detail: "expected depth clamping; actual the device lacks it"}
	}
	if desc.DepthBias.Clamp != 0 && !d.caps.DepthBiasClamp {
		return nil, &UnsupportedError{Capability: CapabilityDepthBiasClamp, Detail: "expected a depth bias clamp; actual the device lacks it"}
	}
	if desc.PolygonMode != PolygonFill && !d.caps.FillModeNonSolid {
		return nil, &UnsupportedError{Capability: CapabilityFillModeNonSolid, Detail: "expected line or point polygons; actual the device lacks them"}
	}
	if desc.Topology > PrimitivePointList || desc.Cull > CullBack || desc.PolygonMode > PolygonPoint {
		return nil, &ShapeError{Op: op, Arg: "desc", Msg: "an unknown topology, cull mode or polygon mode"}
	}
	dd := driver.GraphicsPipelineDesc{
		Label: desc.Label, Layout: l.be, HasPixel: pm != nil, Topology: desc.Topology, PrimitiveRestart: desc.PrimitiveRestart,
		Cull: desc.Cull, Front: desc.FrontFace, Polygon: desc.PolygonMode, DepthClamp: desc.DepthClamp, Bias: desc.DepthBias,
		Depth: ds, Colors: dc, Samples: samples, AlphaToCoverage: desc.AlphaToCoverage,
	}
	fill := func(sc *driver.ShaderCode, m *ShaderModule) {
		sc.Entry = m.sh.EntryName()
		sc.MSL = mslInterface(m.sh)
		sc.DXIL = dxilInterface(m.sh)
		if m.sh.ShaderStage() == shader.Vertex {
			_, attrs := m.sh.VertexLayout()
			for _, a := range attrs {
				sc.VertexLocations = append(sc.VertexLocations, a.Location)
			}
			sort.Slice(sc.VertexLocations, func(i, j int) bool { return sc.VertexLocations[i] < sc.VertexLocations[j] })
		}
		for t := shader.Target(0); t < shader.NumTargets && int(t) < driver.NumCodeTargets; t++ {
			sc.Code[t] = m.sh.Code(t)
			sc.Function[t] = m.sh.FunctionName(t)
		}
	}
	fill(&dd.Vertex, vm)
	if pm != nil {
		fill(&dd.Pixel, pm)
	}
	for _, vb := range desc.VertexBuffers {
		b := driver.VertexBufferLayout{Stride: vb.Stride, Step: vb.Step}
		for _, a := range vb.Attributes {
			b.Attributes = append(b.Attributes, driver.VertexAttribute{Location: a.Location, Format: string(a.Format), Offset: a.Offset})
		}
		dd.VertexBuffers = append(dd.VertexBuffers, b)
	}
	be, err := gd.CreateGraphicsPipeline(dd)
	if err != nil {
		return nil, d.wrapCompute(op, err)
	}
	built = true
	return &GraphicsPipeline{dev: d, be: be, layout: l, desc: desc, vertexSlots: len(desc.VertexBuffers), samples: samples, owned: owned}, nil
}

// PipelineOption tunes a pipeline made by [Device.NewRenderPipeline].
type PipelineOption func(*GraphicsPipelineDesc)

// WithPipelineLabel sets the pipeline's label.
func WithPipelineLabel(label string) PipelineOption {
	return func(d *GraphicsPipelineDesc) { d.Label = label }
}

// WithTopology sets how vertices form primitives; the default is [PrimitiveTriangleList].
func WithTopology(t Topology) PipelineOption { return func(d *GraphicsPipelineDesc) { d.Topology = t } }

// WithCullMode sets which faces are culled and which winding is front; the defaults are no culling and [FrontCCW].
func WithCullMode(c CullMode, front FrontFace) PipelineOption {
	return func(d *GraphicsPipelineDesc) { d.Cull, d.FrontFace = c, front }
}

// WithDepthStencil turns the depth-stencil state on for passes that have a depth-stencil attachment.
func WithDepthStencil(s DepthStencilState) PipelineOption {
	return func(d *GraphicsPipelineDesc) { d.DepthStencil = &s }
}

// WithSampleCount sets the sample count of the passes the pipeline draws in; the default is 1.
func WithSampleCount(n uint32) PipelineOption {
	return func(d *GraphicsPipelineDesc) { d.SampleCount = n }
}

// WithVertexBuffers replaces the vertex layout derived from the vertex shader (see [VertexLayoutOf], [VertexStreamsOf]).
func WithVertexBuffers(vbs ...VertexBufferLayout) PipelineOption {
	return func(d *GraphicsPipelineDesc) { d.VertexBuffers = append([]VertexBufferLayout{}, vbs...) }
}

// WithPipelineLayout uses a layout the caller made and keeps, in place of the one derived from the shaders.
func WithPipelineLayout(l *PipelineLayout) PipelineOption {
	return func(d *GraphicsPipelineDesc) { d.Layout = l }
}

// WithPipelineDesc applies fn to the description before the pipeline is made, for the settings that have no option of
// their own (depth bias, polygon mode, alpha to coverage, primitive restart).
func WithPipelineDesc(fn func(*GraphicsPipelineDesc)) PipelineOption {
	return func(d *GraphicsPipelineDesc) {
		if fn != nil {
			fn(d)
		}
	}
}

// NewRenderPipeline makes a graphics pipeline from a vertex and a pixel entry point, the short form of
// [Device.NewShaderModule] twice, [LayoutOf], [Device.NewPipelineLayout], [VertexLayoutOf] and [Device.NewGraphicsPipeline].
// ps may be nil for a pipeline that only writes depth. colors lists the color targets of the passes it draws in. The pipeline
// owns the shader modules and the layout it made and closes them with itself; [GraphicsPipeline.Layout] returns the layout
// for [Device.NewBindGroup]. Errors are those of the calls it replaces.
func (d *Device) NewRenderPipeline(vs, ps Shader, colors []ColorTarget, opts ...PipelineOption) (*GraphicsPipeline, error) {
	const op = "Device.NewRenderPipeline"
	if vs == nil {
		return nil, &ShapeError{Op: op, Arg: "vs", Msg: "is nil"}
	}
	desc := GraphicsPipelineDesc{Colors: colors}
	for _, o := range opts {
		o(&desc)
	}
	var owned []interface{ Close() error }
	fail := func(err error) (*GraphicsPipeline, error) {
		for _, o := range owned {
			_ = o.Close()
		}
		return nil, err
	}
	vm, err := d.NewShaderModule(vs)
	if err != nil {
		return fail(err)
	}
	owned = append(owned, vm)
	desc.Vertex = vm
	if ps != nil {
		pm, err := d.NewShaderModule(ps)
		if err != nil {
			return fail(err)
		}
		owned = append(owned, pm)
		desc.Pixel = pm
	}
	p, err := d.NewGraphicsPipeline(desc)
	if err != nil {
		return fail(err)
	}
	p.owned = append(p.owned, owned...)
	return p, nil
}

// checkVertexBuffers validates the vertex buffer layouts against the limits and the vertex shader's inputs.
func (d *Device) checkVertexBuffers(op string, vbs []VertexBufferLayout, sh Shader) error {
	if len(vbs) > MaxVertexBuffers {
		return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("%d buffers; the most is %d", len(vbs), MaxVertexBuffers)}
	}
	_, shaderAttrs := sh.VertexLayout()
	seen := map[uint32]bool{}
	total := 0
	for i, vb := range vbs {
		if vb.Stride > MaxVertexStride {
			return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("buffer %d has stride %d; the most is %d", i, vb.Stride, MaxVertexStride)}
		}
		if vb.Step > StepModeInstance {
			return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("buffer %d has an unknown step mode", i)}
		}
		for _, a := range vb.Attributes {
			total++
			size, ok := vertexFormatSize(a.Format)
			if !ok {
				return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("location %d has the unknown vertex format %q", a.Location, string(a.Format))}
			}
			if seen[a.Location] {
				return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("location %d is read from two attributes", a.Location)}
			}
			seen[a.Location] = true
			if al := min(4, size); a.Offset%al != 0 {
				return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("location %d: offset %d is not a multiple of %d", a.Location, a.Offset, al)}
			}
			if uint64(a.Offset)+uint64(size) > uint64(vb.Stride) {
				return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("location %d: %s at offset %d ends at byte %d, past the stride %d", a.Location, a.Format, a.Offset, a.Offset+size, vb.Stride)}
			}
			for _, sa := range shaderAttrs {
				if sa.Location == a.Location && vertexClass(sa.Format) != vertexClass(a.Format) {
					return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("location %d is a %s input; format %s is of another class", a.Location, sa.Format, a.Format)}
				}
			}
		}
	}
	if total > MaxVertexAttributes {
		return &ShapeError{Op: op, Arg: "vertexBuffers", Msg: fmt.Sprintf("%d attributes; the most is %d", total, MaxVertexAttributes)}
	}
	return nil
}
