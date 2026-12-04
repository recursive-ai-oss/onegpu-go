package driver

// This file is the graphics half of the backend interface. A backend implements [GraphicsDevice] on its Device value next
// to [Device] (and [ComputeDevice] and [TextureDevice], whose layouts, bind groups and textures it shares); the root asks
// with a type assertion.
//
// Coordinates. Clip space has +Y up and depth 0 (near) to 1 (far); the framebuffer origin is its top-left texel, y grows
// downward. A viewport maps normalized device y = +1 to its top edge, so a backend on an API whose clip space points down
// (Vulkan) applies a negative-height viewport. A triangle whose vertices appear counter-clockwise on the screen has
// FrontFace [FrontCCW] winding.
//
// What the root guarantees before it calls: every handle belongs to the device and is open; attachments share one size and
// sample count, have render-target usage and a single mip level and layer view; pipelines match the attachment formats and
// sample count of the pass they are drawn in; vertex, index and indirect ranges lie inside their buffers; bind groups of the
// pipeline's layout are all set; viewports and scissors lie inside the attachment size; push constants are in range;
// indirect records are read when the draw runs and not checked by the root.

// Topology is the primitive topology of a draw.
type Topology uint8

// The topologies. The zero value is a list of triangles.
const (
	PrimitiveTriangleList Topology = iota
	PrimitiveTriangleStrip
	PrimitiveLineList
	PrimitiveLineStrip
	PrimitivePointList
)

var topologyNames = [...]string{"triangle-list", "triangle-strip", "line-list", "line-strip", "point-list"}

// String returns the topology's name.
func (t Topology) String() string {
	if int(t) < len(topologyNames) {
		return topologyNames[t]
	}
	return "topology?"
}

// CullMode says which faces are discarded.
type CullMode uint8

// The cull modes. The zero value culls nothing.
const (
	CullNone CullMode = iota
	CullFront
	CullBack
)

// FrontFace says which winding is a front face.
type FrontFace uint8

// The windings, as seen on the screen. The zero value is counter-clockwise.
const (
	FrontCCW FrontFace = iota
	FrontCW
)

// PolygonMode says how triangles are rasterized.
type PolygonMode uint8

// The polygon modes. The zero value fills triangles.
const (
	PolygonFill PolygonMode = iota
	PolygonLine
	PolygonPoint
)

// StepMode says whether a vertex buffer advances per vertex or per instance.
type StepMode uint8

// The step modes.
const (
	StepModeVertex StepMode = iota
	StepModeInstance
)

// VertexAttribute reads Format at Offset bytes into a vertex and feeds the vertex shader input at Location.
type VertexAttribute struct {
	Location uint32
	// Format is a vertex format name in WebGPU's spelling ("float32x3", "unorm8x4"), as oneshader's reflection writes them.
	Format string
	Offset uint32
}

// VertexBufferLayout describes the vertices of one vertex buffer slot.
type VertexBufferLayout struct {
	Stride     uint32
	Step       StepMode
	Attributes []VertexAttribute
}

// StencilOp is what a stencil test does with the stored value.
type StencilOp uint8

// The stencil operations (Vulkan 1.3 27.9). The zero value keeps the value.
const (
	StencilKeep StencilOp = iota
	StencilZero
	StencilReplace
	StencilIncrementClamp
	StencilDecrementClamp
	StencilInvert
	StencilIncrementWrap
	StencilDecrementWrap
)

// StencilFace is the stencil state of front or back faces.
type StencilFace struct {
	// Compare is the test of (reference & ReadMask) against (stored & ReadMask); [CompareNone] means always.
	Compare                     CompareFunc
	FailOp, DepthFailOp, PassOp StencilOp
}

// DepthStencilState is the depth and stencil test and the format of the depth-stencil attachment it applies to.
type DepthStencilState struct {
	Format Format
	// DepthCompare is the depth test; [CompareNone] disables it (every fragment passes).
	DepthCompare CompareFunc
	DepthWrite   bool
	// StencilTest enables the stencil test of the faces' states; it needs a format with a stencil aspect.
	StencilTest bool
	// Front and Back are the stencil states of front- and back-facing primitives (lines and points use Front).
	Front, Back StencilFace
	// StencilReadMask masks the reference and the stored value before the comparison; StencilWriteMask selects the
	// stored bits an operation may change.
	StencilReadMask, StencilWriteMask uint8
}

// DepthBias offsets the depth of a primitive by Constant*r + Slope*m, clamped to Clamp when Clamp is not 0 (Vulkan 1.3
// 27.? Depth Bias); r is the smallest difference of two depth values of the format and m the largest depth slope of the
// primitive. The zero value adds nothing.
type DepthBias struct {
	Constant, Slope, Clamp float32
}

// BlendFactor is a source or destination factor of the blend equation.
type BlendFactor uint8

// The blend factors (Vulkan 1.3 28.1.1). The zero value is zero.
const (
	BlendFactorZero BlendFactor = iota
	BlendFactorOne
	BlendFactorSrc
	BlendFactorOneMinusSrc
	BlendFactorSrcAlpha
	BlendFactorOneMinusSrcAlpha
	BlendFactorDst
	BlendFactorOneMinusDst
	BlendFactorDstAlpha
	BlendFactorOneMinusDstAlpha
	BlendFactorSrcAlphaSaturated
	BlendFactorConstant
	BlendFactorOneMinusConstant
	BlendFactorConstantAlpha
	BlendFactorOneMinusConstantAlpha
)

// BlendOp combines the weighted source and destination. The zero value adds.
type BlendOp uint8

// The blend operations.
const (
	BlendOpAdd BlendOp = iota
	BlendOpSubtract
	BlendOpReverseSubtract
	BlendOpMin
	BlendOpMax
)

// BlendComponent is the blend equation of the color or the alpha channel.
type BlendComponent struct {
	Src, Dst BlendFactor
	Op       BlendOp
}

// BlendState blends a fragment with the attachment's value.
type BlendState struct {
	Color, Alpha BlendComponent
}

// ColorMask is the set of channels a color target writes.
type ColorMask uint8

// The channel bits.
const (
	ColorWriteR ColorMask = 1 << iota
	ColorWriteG
	ColorWriteB
	ColorWriteA
	ColorWriteAll = ColorWriteR | ColorWriteG | ColorWriteB | ColorWriteA
)

// ColorTarget is the format, blending and write mask of one color attachment.
type ColorTarget struct {
	Format Format
	// Blend is nil for no blending.
	Blend *BlendState
	// Mask is the channels written; it is explicit (0 writes nothing).
	Mask ColorMask
}

// ShaderCode is one entry point's code for every target, as for [ComputePipelineDesc].
type ShaderCode struct {
	Entry    string
	Code     [NumCodeTargets][]byte
	Function [NumCodeTargets]string
	// MSL is the Metal argument table of this stage's function (resource indices differ from stage to stage, since each
	// stage is compiled on its own); backends that do not run MSL ignore it.
	MSL MSLInterface
	// DXIL is the Direct3D 12 register table of this stage's module (compute pipelines carry theirs in the description);
	// backends that do not run DXIL ignore it.
	DXIL DXILInterface
	// VertexLocations lists the input locations a vertex shader reads, in ascending order: Direct3D 12 matches the module's
	// input signature to the vertex buffers by position in this list. It is empty for other stages.
	VertexLocations []uint32
}

// GraphicsPipelineDesc describes a graphics pipeline. Pixel may be empty (a depth-only pipeline).
type GraphicsPipelineDesc struct {
	Label         string
	Layout        PipelineLayout
	Vertex, Pixel ShaderCode
	HasPixel      bool
	VertexBuffers []VertexBufferLayout
	Topology      Topology
	// PrimitiveRestart makes an index of all ones start a new strip (strip topologies, indexed draws).
	PrimitiveRestart bool
	Cull             CullMode
	Front            FrontFace
	Polygon          PolygonMode
	// DepthClamp clamps fragment depth to the viewport range instead of clipping primitives at the near and far planes.
	DepthClamp bool
	Bias       DepthBias
	// Depth is nil for a pipeline without a depth-stencil attachment.
	Depth   *DepthStencilState
	Colors  []ColorTarget
	Samples uint32
	// AlphaToCoverage turns the first color output's alpha into a coverage mask (Vulkan 1.3 27.? Multisample Coverage).
	AlphaToCoverage bool
}

// GraphicsPipeline is a compiled graphics pipeline.
type GraphicsPipeline interface {
	Close() error
}

// LoadOp says what a pass does with an attachment's contents at its start.
type LoadOp uint8

// The load operations. The zero value keeps the contents.
const (
	LoadKeep LoadOp = iota
	LoadClear
	LoadDontCare
)

// StoreOp says what a pass does with an attachment's contents at its end.
type StoreOp uint8

// The store operations. The zero value stores.
const (
	StoreKeep StoreOp = iota
	StoreDiscard
)

// ColorAttachment is one color attachment of a pass: one mip level of one layer of a texture.
type ColorAttachment struct {
	View TextureView
	// Resolve, when not nil, receives the average of the samples at the end of the pass; the attachment is multisampled
	// and Resolve is a single-sampled view of the same format and size.
	Resolve *TextureView
	Load    LoadOp
	Store   StoreOp
	// Clear is the clear color for [LoadClear]: channel values for float formats, integer values for integer formats.
	Clear [4]float64
}

// DepthAttachment is the depth-stencil attachment of a pass.
type DepthAttachment struct {
	View         TextureView
	DepthLoad    LoadOp
	DepthStore   StoreOp
	ClearDepth   float32
	StencilLoad  LoadOp
	StencilStore StoreOp
	ClearStencil uint32
}

// VertexBufferBinding is a range of a buffer bound to a vertex buffer slot.
type VertexBufferBinding struct {
	Buffer Buffer
	Offset uint64
	Size   uint64
}

// IndexFormat is the width of an index.
type IndexFormat uint8

// The index formats.
const (
	IndexUint16 IndexFormat = iota
	IndexUint32
)

// IndexBinding is a range of a buffer bound as the index buffer.
type IndexBinding struct {
	Buffer Buffer
	Offset uint64
	Size   uint64
	Format IndexFormat
}

// Viewport maps clip space to framebuffer pixels: x and y are the top-left corner, depth 0..1 maps to MinDepth..MaxDepth.
type Viewport struct {
	X, Y, Width, Height, MinDepth, MaxDepth float32
}

// ScissorRect is a pixel rectangle outside which nothing is drawn.
type ScissorRect struct {
	X, Y, Width, Height uint32
}

// DrawKind selects how a [Draw]'s counts are given.
type DrawKind uint8

// The draw kinds.
const (
	DrawDirect DrawKind = iota
	DrawIndexed
	DrawIndirect
	DrawIndexedIndirect
)

// DrawIndirectArgsSize and DrawIndexedIndirectArgsSize are the sizes of the records an indirect draw reads (Vulkan's
// VkDrawIndirectCommand and VkDrawIndexedIndirectCommand: little-endian 32-bit words).
const (
	DrawIndirectArgsSize        = 16
	DrawIndexedIndirectArgsSize = 20
)

// Draw is one draw with the whole state it needs, so a backend tracks no pass state.
type Draw struct {
	Pipeline      GraphicsPipeline
	Groups        []BoundGroup
	Push          []byte
	VertexBuffers []VertexBufferBinding
	Index         *IndexBinding
	Viewport      Viewport
	Scissor       ScissorRect
	StencilRef    uint32
	BlendConstant [4]float32
	Kind          DrawKind

	// Direct and indexed draws.
	Count         uint32 // vertices or indices
	Instances     uint32
	First         uint32 // first vertex or first index
	FirstInstance uint32
	BaseVertex    int32

	// Indirect draws read DrawCount records of DrawIndirectArgsSize or DrawIndexedIndirectArgsSize bytes, Stride bytes apart
	// (0 = tightly packed), starting at IndirectOffset of Indirect.
	Indirect       Buffer
	IndirectOffset uint64
	DrawCount      uint32
	Stride         uint32
}

// RenderPass is a command that draws in order into its attachments. A draw sees every write of the draws before it and
// later commands see every write of the pass.
type RenderPass struct {
	Width, Height uint32
	Samples       uint32
	Colors        []ColorAttachment
	Depth         *DepthAttachment
	Draws         []Draw
}

func (RenderPass) driverCommand() {}

// GraphicsDevice is implemented by a [Device] that draws.
type GraphicsDevice interface {
	// CreateGraphicsPipeline returns *UnsupportedError when the backend cannot run the code it was given.
	CreateGraphicsPipeline(desc GraphicsPipelineDesc) (GraphicsPipeline, error)
}
