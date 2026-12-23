//go:build darwin && !ios && arm64

package metal

import (
	"fmt"
	"unicode/utf8"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

var _ driver.GraphicsDevice = (*mtlDevice)(nil)

// Selectors of the render path (MTLRenderPipeline.h, MTLRenderPass.h, MTLRenderCommandEncoder.h, MTLDepthStencil.h,
// MTLVertexDescriptor.h).
var (
	// pipeline descriptor
	sRPDNew          = objc.NewSel("new")
	sSetVertexFunc   = objc.NewSel("setVertexFunction:")
	sSetFragmentFunc = objc.NewSel("setFragmentFunction:")
	sSetVertexDesc   = objc.NewSel("setVertexDescriptor:")
	sColorAtts       = objc.NewSel("colorAttachments")
	sSetRasterSample = objc.NewSel("setRasterSampleCount:")
	sSetA2C          = objc.NewSel("setAlphaToCoverageEnabled:")
	sSetDepthFmt     = objc.NewSel("setDepthAttachmentPixelFormat:")
	sSetStencilFmt   = objc.NewSel("setStencilAttachmentPixelFormat:")
	sSetTopoClass    = objc.NewSel("setInputPrimitiveTopology:")
	sNewRenderPSO    = objc.NewSel("newRenderPipelineStateWithDescriptor:error:")
	sSetBlendOn      = objc.NewSel("setBlendingEnabled:")
	sSetSrcRGB       = objc.NewSel("setSourceRGBBlendFactor:")
	sSetDstRGB       = objc.NewSel("setDestinationRGBBlendFactor:")
	sSetOpRGB        = objc.NewSel("setRgbBlendOperation:")
	sSetSrcA         = objc.NewSel("setSourceAlphaBlendFactor:")
	sSetDstA         = objc.NewSel("setDestinationAlphaBlendFactor:")
	sSetOpA          = objc.NewSel("setAlphaBlendOperation:")
	sSetWriteMask    = objc.NewSel("setWriteMask:")

	// vertex descriptor
	sVertexDescNew  = objc.NewSel("vertexDescriptor")
	sVAttributes    = objc.NewSel("attributes")
	sVLayouts       = objc.NewSel("layouts")
	sSetVFormat     = objc.NewSel("setFormat:")
	sSetVOffset     = objc.NewSel("setOffset:")
	sSetVBufferIdx  = objc.NewSel("setBufferIndex:")
	sSetVStride     = objc.NewSel("setStride:")
	sSetVStepFunc   = objc.NewSel("setStepFunction:")
	sSetVStepRate   = objc.NewSel("setStepRate:")
	sNewDSState     = objc.NewSel("newDepthStencilStateWithDescriptor:")
	sSetDepthCmp    = objc.NewSel("setDepthCompareFunction:")
	sSetDepthWrite  = objc.NewSel("setDepthWriteEnabled:")
	sSetFrontStenc  = objc.NewSel("setFrontFaceStencil:")
	sSetBackStenc   = objc.NewSel("setBackFaceStencil:")
	sSetStencCmp    = objc.NewSel("setStencilCompareFunction:")
	sSetStencFail   = objc.NewSel("setStencilFailureOperation:")
	sSetStencDFail  = objc.NewSel("setDepthFailureOperation:")
	sSetStencPass   = objc.NewSel("setDepthStencilPassOperation:")
	sSetStencRead   = objc.NewSel("setReadMask:")
	sSetStencWrite  = objc.NewSel("setWriteMask:")
	sRenderPassDesc = objc.NewSel("renderPassDescriptor")

	// render pass descriptor and its attachments
	sDepthAtt      = objc.NewSel("depthAttachment")
	sStencilAtt    = objc.NewSel("stencilAttachment")
	sSetAttTexture = objc.NewSel("setTexture:")
	sSetAttLevel   = objc.NewSel("setLevel:")
	sSetAttSlice   = objc.NewSel("setSlice:")
	sSetLoad       = objc.NewSel("setLoadAction:")
	sSetStore      = objc.NewSel("setStoreAction:")
	sSetClearColor = objc.NewSel("setClearColor:")
	sSetClearDepth = objc.NewSel("setClearDepth:")
	sSetClearStenc = objc.NewSel("setClearStencil:")
	sSetResolveTex = objc.NewSel("setResolveTexture:")
	sSetResolveLvl = objc.NewSel("setResolveLevel:")
	sSetResolveSl  = objc.NewSel("setResolveSlice:")
	sRenderEnc     = objc.NewSel("renderCommandEncoderWithDescriptor:")

	// render encoder
	sSetRenderPSO = objc.NewSel("setRenderPipelineState:")
	sSetDSState   = objc.NewSel("setDepthStencilState:")
	sSetCull      = objc.NewSel("setCullMode:")
	sSetWinding   = objc.NewSel("setFrontFacingWinding:")
	sSetFill      = objc.NewSel("setTriangleFillMode:")
	sSetDepthClip = objc.NewSel("setDepthClipMode:")
	sSetBias      = objc.NewSel("setDepthBias:slopeScale:clamp:")
	sSetViewport  = objc.NewSel("setViewport:")
	sSetScissor   = objc.NewSel("setScissorRect:")
	sSetStencRef  = objc.NewSel("setStencilReferenceValue:")
	sSetBlendCol  = objc.NewSel("setBlendColorRed:green:blue:alpha:")
	sSetVBuffer   = objc.NewSel("setVertexBuffer:offset:atIndex:")
	sSetFBuffer   = objc.NewSel("setFragmentBuffer:offset:atIndex:")
	sSetVTexture  = objc.NewSel("setVertexTexture:atIndex:")
	sSetFTexture  = objc.NewSel("setFragmentTexture:atIndex:")
	sSetVSampler  = objc.NewSel("setVertexSamplerState:atIndex:")
	sSetFSampler  = objc.NewSel("setFragmentSamplerState:atIndex:")
	sSetVBytes    = objc.NewSel("setVertexBytes:length:atIndex:")
	sSetFBytes    = objc.NewSel("setFragmentBytes:length:atIndex:")
	sDrawPrim     = objc.NewSel("drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:")
	sDrawIdx      = objc.NewSel("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:baseVertex:baseInstance:")
	sDrawPrimIndr = objc.NewSel("drawPrimitives:indirectBuffer:indirectBufferOffset:")
	sDrawIdxIndr  = objc.NewSel("drawIndexedPrimitives:indexType:indexBuffer:indexBufferOffset:indirectBuffer:indirectBufferOffset:")
)

// mtlVertexBufferBase is the Metal buffer index of vertex buffer slot 0: the index oneshader's MSL reserves for vertex
// attributes (the last of Metal's 31 buffer slots). Slot k uses 30-k, counting down so the low indices stay free for
// the shader's own resources.
const mtlVertexBufferBase = 30

// mtlVertexFormats is the MTLVertexFormat of each WebGPU-style vertex format name (MTLVertexDescriptor.h).
var mtlVertexFormats = map[string]uintptr{
	"float32": 28, "float32x2": 29, "float32x3": 30, "float32x4": 31,
	"sint32": 32, "sint32x2": 33, "sint32x3": 34, "sint32x4": 35,
	"uint32": 36, "uint32x2": 37, "uint32x3": 38, "uint32x4": 39,
	"float16x2": 25, "float16x4": 27,
	"unorm8x4": 9, "snorm8x4": 12, "uint8x4": 3, "sint8x4": 6,
	"unorm16x2": 19, "unorm16x4": 21, "snorm16x2": 22, "snorm16x4": 24,
	"uint16x2": 13, "uint16x4": 15, "sint16x2": 16, "sint16x4": 18,
}

// MTLPrimitiveType and MTLPrimitiveTopologyClass of each driver topology.
var (
	mtlPrimitive = [...]uintptr{driver.PrimitiveTriangleList: 3, driver.PrimitiveTriangleStrip: 4, driver.PrimitiveLineList: 1, driver.PrimitiveLineStrip: 2, driver.PrimitivePointList: 0}
	mtlTopoClass = [...]uintptr{driver.PrimitiveTriangleList: 3, driver.PrimitiveTriangleStrip: 3, driver.PrimitiveLineList: 2, driver.PrimitiveLineStrip: 2, driver.PrimitivePointList: 1}
)

// MTLCompareFunction for a depth or stencil test: CompareNone means every fragment passes.
func mtlTestFunc(c driver.CompareFunc) uintptr {
	if c == driver.CompareNone {
		return 7
	}
	return mtlCompare[c]
}

// MTLColorWriteMask bits are in the opposite order of the driver's: alpha is 1, blue 2, green 4, red 8.
func mtlColorMask(m driver.ColorMask) uintptr {
	var o uintptr
	if m&driver.ColorWriteR != 0 {
		o |= 8
	}
	if m&driver.ColorWriteG != 0 {
		o |= 4
	}
	if m&driver.ColorWriteB != 0 {
		o |= 2
	}
	if m&driver.ColorWriteA != 0 {
		o |= 1
	}
	return o
}

// MTLLoadAction and MTLStoreAction values.
const (
	mtlLoadDontCare = 0
	mtlLoadLoad     = 1
	mtlLoadClear    = 2

	mtlStoreDontCare                 = 0
	mtlStoreStore                    = 1
	mtlStoreMultisampleResolve       = 2
	mtlStoreStoreAndMultisampleResol = 3
)

func mtlLoad(l driver.LoadOp) uintptr {
	switch l {
	case driver.LoadClear:
		return mtlLoadClear
	case driver.LoadDontCare:
		return mtlLoadDontCare
	}
	return mtlLoadLoad
}

// mtlStageTable is a stage's Metal argument table: (set, binding) to buffer, texture or sampler index.
type mtlStageTable struct {
	present bool
	slots   map[[2]uint32]uint32
	push    int64 // buffer index of the push-constant block, -1 for none
}

func newStageTable(m driver.MSLInterface) mtlStageTable {
	t := mtlStageTable{push: -1}
	if len(m.Bindings) > 0 || m.HasPush {
		t.present = true
		t.slots = make(map[[2]uint32]uint32, len(m.Bindings))
		for _, b := range m.Bindings {
			t.slots[[2]uint32{b.Set, b.Binding}] = b.Index
		}
		if m.HasPush {
			t.push = int64(m.PushIndex)
		}
	}
	return t
}

// mtlGraphics is a compiled render pipeline with the fixed-function state a draw sets on the encoder.
type mtlGraphics struct {
	d      *mtlDevice
	pso    objc.ID
	dss    objc.ID // 0 for no depth-stencil test
	layout *mtlLayout
	desc   driver.GraphicsPipelineDesc
	vs, ps mtlStageTable
	// bothNil is true when neither stage came with a table (a shader without Metal reflection): binding numbers are indices.
	bothNil bool
}

// Close implements driver.GraphicsPipeline.
func (p *mtlGraphics) Close() error {
	p.d.disown(p.pso)
	if p.dss != 0 {
		p.d.disown(p.dss)
	}
	return nil
}

// newFunction compiles one stage's MSL and returns the owned function; inside a pool.
func (d *mtlDevice) newFunction(sc driver.ShaderCode, stage string) (objc.ID, error) {
	code := sc.Code[driver.CodeMSL]
	if len(code) == 0 {
		return 0, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected MSL; actual " + "no MSL code for the " + stage + " stage"}
	}
	if len(code) > mtlMaxSourceBytes {
		return 0, &driver.InvalidError{Arg: "shader", Msg: fmt.Sprintf("MSL source of %d bytes is over the limit of %d", len(code), mtlMaxSourceBytes)}
	}
	if !utf8.Valid(code) {
		return 0, &driver.InvalidError{Arg: "shader", Msg: "MSL source is not valid UTF-8"}
	}
	name := sc.Function[driver.CodeMSL]
	if name == "" {
		name = sc.Entry
	}
	src := objc.NewString(code)
	if src == 0 {
		return 0, &driver.InvalidError{Arg: "shader", Msg: "MSL source cannot be read as text"}
	}
	defer objc.Release(src)
	opts := objc.Msg(objc.Class("MTLCompileOptions"), sNew)
	defer objc.Release(opts)
	objc.Msg(opts, sSetLangVer, mtlLanguage24)
	objc.Msg(opts, sSetFastMath, 0) // precise math, as for compute
	var nserr objc.ID
	lib := objc.Msg(d.dev, sNewLibrary, src, opts, uintptr(unsafe.Pointer(&nserr)))
	if lib == 0 {
		return 0, &driver.InvalidError{Arg: "shader", Msg: "the Metal compiler refused the " + stage + " MSL: " + errText(nserr)}
	}
	defer objc.Release(lib)
	fname := objc.NewString([]byte(name))
	defer objc.Release(fname)
	fn := objc.Msg(lib, sNewFunction, fname)
	if fn == 0 {
		return 0, &driver.InvalidError{Arg: "shader", Msg: "the " + stage + " MSL has no function " + name}
	}
	return fn, nil
}

// CreateGraphicsPipeline implements driver.GraphicsDevice: each stage's MSL is compiled with MSL 2.4 and precise math, the
// vertex layouts become an MTLVertexDescriptor (slot k at buffer index 30-k) and the fixed-function state is split into
// the pipeline state (formats, blending, masks, samples) and a depth-stencil state; culling, winding, fill mode,
// depth bias and clip mode are set on the encoder per draw.
func (d *mtlDevice) CreateGraphicsPipeline(desc driver.GraphicsPipelineDesc) (driver.GraphicsPipeline, error) {
	if err := d.lostError("CreateGraphicsPipeline"); err != nil {
		return nil, err
	}
	if desc.Polygon == driver.PolygonPoint {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityFillModeNonSolid, Detail: "expected point polygons; actual Metal fills or outlines triangles only"}
	}
	for i, vb := range desc.VertexBuffers {
		if mtlVertexBufferBase-i < 0 {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityMaxVertexBuffers, Detail: "expected " + fmt.Sprintf("%d vertex buffers", len(desc.VertexBuffers)) + "; actual 31 buffer slots"}
		}
		for _, a := range vb.Attributes {
			if _, ok := mtlVertexFormats[a.Format]; !ok {
				return nil, &driver.UnsupportedError{Capability: driver.CapabilityVertexFormat, Detail: "expected " + a.Format + "; actual no Metal format"}
			}
		}
	}
	p := &mtlGraphics{d: d, layout: desc.Layout.(*mtlLayout), desc: desc, vs: newStageTable(desc.Vertex.MSL), ps: newStageTable(desc.Pixel.MSL)}
	p.desc.VertexBuffers, p.desc.Colors = nil, nil // not needed after creation; the encoder reads only the scalars
	p.bothNil = !p.vs.present && !p.ps.present
	var err error
	objc.Pool(func() {
		vf, verr := d.newFunction(desc.Vertex, "vertex")
		if verr != nil {
			err = verr
			return
		}
		defer objc.Release(vf)
		var ff objc.ID
		if desc.HasPixel {
			if ff, verr = d.newFunction(desc.Pixel, "fragment"); verr != nil {
				err = verr
				return
			}
			defer objc.Release(ff)
		}
		pd := objc.Msg(objc.Class("MTLRenderPipelineDescriptor"), sRPDNew)
		defer objc.Release(pd)
		if desc.Label != "" {
			s := objc.NewString([]byte(desc.Label))
			objc.Msg(pd, sSetLabel, s)
			objc.Release(s)
		}
		objc.Msg(pd, sSetVertexFunc, vf)
		objc.Msg(pd, sSetFragmentFunc, ff)
		objc.Msg(pd, sSetVertexDesc, mtlVertexDescriptor(desc.VertexBuffers))
		objc.Msg(pd, sSetRasterSample, uintptr(max(desc.Samples, 1)))
		objc.Msg(pd, sSetA2C, objc.B(desc.AlphaToCoverage))
		objc.Msg(pd, sSetTopoClass, mtlTopoClass[desc.Topology])
		atts := objc.Msg(pd, sColorAtts)
		for i, c := range desc.Colors {
			a := objc.Msg(atts, sObjectAtIdxSub, uintptr(i))
			objc.Msg(a, sSetPixFmt, mtlPixelFormats[c.Format])
			objc.Msg(a, sSetWriteMask, mtlColorMask(c.Mask))
			if b := c.Blend; b != nil {
				objc.Msg(a, sSetBlendOn, 1)
				objc.Msg(a, sSetSrcRGB, uintptr(b.Color.Src))
				objc.Msg(a, sSetDstRGB, uintptr(b.Color.Dst))
				objc.Msg(a, sSetOpRGB, uintptr(b.Color.Op))
				objc.Msg(a, sSetSrcA, uintptr(b.Alpha.Src))
				objc.Msg(a, sSetDstA, uintptr(b.Alpha.Dst))
				objc.Msg(a, sSetOpA, uintptr(b.Alpha.Op))
			}
		}
		if z := desc.Depth; z != nil {
			pf := mtlPixelFormats[z.Format]
			objc.Msg(pd, sSetDepthFmt, pf)
			if z.Format == driver.FormatDepth32FloatStencil8 {
				objc.Msg(pd, sSetStencilFmt, pf)
			}
			p.dss = d.newDepthStencil(z)
		}
		var nserr objc.ID
		p.pso = objc.Msg(d.dev, sNewRenderPSO, pd, uintptr(unsafe.Pointer(&nserr)))
		if p.pso == 0 {
			err = &driver.InvalidError{Arg: "pipeline", Msg: "the Metal render pipeline could not be made: " + errText(nserr)}
			if p.dss != 0 {
				objc.Release(p.dss)
				p.dss = 0
			}
		}
	})
	if err != nil {
		return nil, err
	}
	d.own(p.pso, "render pipeline")
	if p.dss != 0 {
		d.own(p.dss, "depth-stencil state")
	}
	return p, nil
}

// mtlVertexDescriptor returns the autoreleased MTLVertexDescriptor of the layouts; inside a pool.
func mtlVertexDescriptor(vbs []driver.VertexBufferLayout) objc.ID {
	vd := objc.Msg(objc.Class("MTLVertexDescriptor"), sVertexDescNew)
	attrs, lays := objc.Msg(vd, sVAttributes), objc.Msg(vd, sVLayouts)
	for i, vb := range vbs {
		bi := uintptr(mtlVertexBufferBase - i)
		l := objc.Msg(lays, sObjectAtIdxSub, bi)
		switch {
		case vb.Stride == 0:
			objc.Msg(l, sSetVStepFunc, 0) // MTLVertexStepFunctionConstant: one value for every vertex
		case vb.Step == driver.StepModeInstance:
			objc.Msg(l, sSetVStepFunc, 2)
			objc.Msg(l, sSetVStepRate, 1)
			objc.Msg(l, sSetVStride, uintptr(vb.Stride))
		default:
			objc.Msg(l, sSetVStepFunc, 1)
			objc.Msg(l, sSetVStepRate, 1)
			objc.Msg(l, sSetVStride, uintptr(vb.Stride))
		}
		for _, a := range vb.Attributes {
			at := objc.Msg(attrs, sObjectAtIdxSub, uintptr(a.Location))
			objc.Msg(at, sSetVFormat, mtlVertexFormats[a.Format])
			objc.Msg(at, sSetVOffset, uintptr(a.Offset))
			objc.Msg(at, sSetVBufferIdx, bi)
		}
	}
	return vd
}

// newDepthStencil returns an owned MTLDepthStencilState; inside a pool.
func (d *mtlDevice) newDepthStencil(z *driver.DepthStencilState) objc.ID {
	dd := objc.Msg(objc.Class("MTLDepthStencilDescriptor"), sNew)
	defer objc.Release(dd)
	objc.Msg(dd, sSetDepthCmp, mtlTestFunc(z.DepthCompare))
	objc.Msg(dd, sSetDepthWrite, objc.B(z.DepthWrite))
	if z.StencilTest {
		face := func(f driver.StencilFace) objc.ID {
			s := objc.Msg(objc.Class("MTLStencilDescriptor"), sNew)
			objc.Msg(s, sSetStencCmp, mtlTestFunc(f.Compare))
			objc.Msg(s, sSetStencFail, uintptr(f.FailOp))
			objc.Msg(s, sSetStencDFail, uintptr(f.DepthFailOp))
			objc.Msg(s, sSetStencPass, uintptr(f.PassOp))
			objc.Msg(s, sSetStencRead, uintptr(z.StencilReadMask))
			objc.Msg(s, sSetStencWrite, uintptr(z.StencilWriteMask))
			return s
		}
		fs, bs := face(z.Front), face(z.Back)
		objc.Msg(dd, sSetFrontStenc, fs)
		objc.Msg(dd, sSetBackStenc, bs)
		objc.Release(fs)
		objc.Release(bs)
	}
	return objc.Msg(d.dev, sNewDSState, dd)
}

// ---- passes ----

// mtlFloat4 and friends are the by-value structures the encoder takes through a pointer.
type mtlViewport struct{ x, y, w, h, near, far float64 }
type mtlScissor struct{ x, y, w, h uintptr }

// rpState is what the encoder holds between draws, so a draw sets only what changed.
type rpState struct {
	pipe    *mtlGraphics
	vp      mtlViewport
	sc      mtlScissor
	stRef   uint32
	blend   [4]float32
	haveVP  bool
	haveSC  bool
	haveRef bool
	haveBl  bool
}

// attachment fills one color, depth or stencil attachment descriptor from a view; inside a pool.
func mtlAttach(att objc.ID, v driver.TextureView) {
	t := v.Texture.(*mtlTexture)
	objc.Msg(att, sSetAttTexture, t.id)
	objc.Msg(att, sSetAttLevel, uintptr(v.BaseMip))
	objc.Msg(att, sSetAttSlice, uintptr(v.BaseLayer))
}

// encodeRender records one render pass; inside a pool.
func (d *mtlDevice) encodeRender(cb objc.ID, pass driver.RenderPass) error {
	rpd := objc.Msg(objc.Class("MTLRenderPassDescriptor"), sRenderPassDesc)
	colors := objc.Msg(rpd, sColorAtts)
	for i, c := range pass.Colors {
		a := objc.Msg(colors, sObjectAtIdxSub, uintptr(i))
		mtlAttach(a, c.View)
		objc.Msg(a, sSetLoad, mtlLoad(c.Load))
		store := uintptr(mtlStoreStore)
		if c.Store == driver.StoreDiscard {
			store = mtlStoreDontCare
		}
		if r := c.Resolve; r != nil {
			objc.Msg(a, sSetResolveTex, r.Texture.(*mtlTexture).id)
			objc.Msg(a, sSetResolveLvl, uintptr(r.BaseMip))
			objc.Msg(a, sSetResolveSl, uintptr(r.BaseLayer))
			if store == mtlStoreStore {
				store = mtlStoreStoreAndMultisampleResol
			} else {
				store = mtlStoreMultisampleResolve
			}
		}
		objc.Msg(a, sSetStore, store)
		if c.Load == driver.LoadClear {
			objc.MsgD(a, sSetClearColor, nil, c.Clear[0], c.Clear[1], c.Clear[2], c.Clear[3])
		}
	}
	if z := pass.Depth; z != nil {
		t := z.View.Texture.(*mtlTexture)
		da := objc.Msg(rpd, sDepthAtt)
		mtlAttach(da, z.View)
		objc.Msg(da, sSetLoad, mtlLoad(z.DepthLoad))
		if z.DepthStore == driver.StoreDiscard {
			objc.Msg(da, sSetStore, mtlStoreDontCare)
		} else {
			objc.Msg(da, sSetStore, mtlStoreStore)
		}
		if z.DepthLoad == driver.LoadClear {
			objc.MsgD(da, sSetClearDepth, nil, float64(z.ClearDepth))
		}
		if t.desc.Format == driver.FormatDepth32FloatStencil8 {
			sa := objc.Msg(rpd, sStencilAtt)
			mtlAttach(sa, z.View)
			objc.Msg(sa, sSetLoad, mtlLoad(z.StencilLoad))
			if z.StencilStore == driver.StoreDiscard {
				objc.Msg(sa, sSetStore, mtlStoreDontCare)
			} else {
				objc.Msg(sa, sSetStore, mtlStoreStore)
			}
			if z.StencilLoad == driver.LoadClear {
				objc.Msg(sa, sSetClearStenc, uintptr(z.ClearStencil))
			}
		}
	}
	enc := objc.Msg(cb, sRenderEnc, rpd)
	if enc == 0 {
		return fmt.Errorf("metal: no render encoder: %w", driver.ErrCommandFailed)
	}
	var st rpState
	for i := range pass.Draws {
		d.encodeDraw(enc, &pass.Draws[i], &st)
	}
	objc.Msg(enc, sEndEncoding)
	return nil
}

// index returns the Metal argument index of (set, binding) in a stage's table, false when the stage does not use it.
func (p *mtlGraphics) index(t *mtlStageTable, set, binding uint32) (uint32, bool) {
	if !t.present {
		if p.bothNil {
			return binding, true
		}
		return 0, false
	}
	i, ok := t.slots[[2]uint32{set, binding}]
	return i, ok
}

// bindGroup sets every resource of a bound group on both stages of the encoder.
func (p *mtlGraphics) bindGroup(enc objc.ID, g driver.BoundGroup) {
	bg := g.Group.(*mtlBindGroup)
	next := 0
	for i := range bg.entries {
		e := &bg.entries[i]
		var dyn uint64
		if e.dynamic {
			dyn = uint64(g.Offsets[next])
			next++
		}
		for stage := 0; stage < 2; stage++ {
			tbl := &p.vs
			if stage == 1 {
				tbl = &p.ps
				if !p.desc.HasPixel {
					continue
				}
			}
			idx, ok := p.index(tbl, g.Set, e.binding)
			if !ok {
				continue
			}
			switch e.kind {
			case driver.BindingSampledTexture, driver.BindingStorageTexture:
				for j, t := range e.textures {
					if stage == 0 {
						objc.Msg(enc, sSetVTexture, t, uintptr(idx)+uintptr(j))
					} else {
						objc.Msg(enc, sSetFTexture, t, uintptr(idx)+uintptr(j))
					}
				}
			case driver.BindingSampler:
				for j, s := range e.samplers {
					if stage == 0 {
						objc.Msg(enc, sSetVSampler, s, uintptr(idx)+uintptr(j))
					} else {
						objc.Msg(enc, sSetFSampler, s, uintptr(idx)+uintptr(j))
					}
				}
			default:
				for j, r := range e.buffers {
					b := r.Buffer.(*mtlBuffer).id
					if stage == 0 {
						objc.Msg(enc, sSetVBuffer, b, uintptr(r.Offset+dyn), uintptr(idx)+uintptr(j))
					} else {
						objc.Msg(enc, sSetFBuffer, b, uintptr(r.Offset+dyn), uintptr(idx)+uintptr(j))
					}
				}
			}
		}
	}
}

// encodeDraw sets the state a draw needs and issues it; inside a pool.
func (d *mtlDevice) encodeDraw(enc objc.ID, dr *driver.Draw, st *rpState) {
	p := dr.Pipeline.(*mtlGraphics)
	vp := mtlViewport{float64(dr.Viewport.X), float64(dr.Viewport.Y), float64(dr.Viewport.Width), float64(dr.Viewport.Height),
		float64(dr.Viewport.MinDepth), float64(dr.Viewport.MaxDepth)}
	if vp.w <= 0 || vp.h <= 0 || dr.Scissor.Width == 0 || dr.Scissor.Height == 0 {
		return // nothing can be drawn in an empty viewport or scissor; Metal refuses to set one
	}
	if dr.Kind == driver.DrawDirect || dr.Kind == driver.DrawIndexed {
		if dr.Count == 0 || dr.Instances == 0 {
			return
		}
	}
	if st.pipe != p {
		objc.Msg(enc, sSetRenderPSO, p.pso)
		if p.dss != 0 {
			objc.Msg(enc, sSetDSState, p.dss)
		}
		cull := uintptr(driver.CullNone)
		switch p.desc.Cull {
		case driver.CullFront:
			cull = 1
		case driver.CullBack:
			cull = 2
		}
		objc.Msg(enc, sSetCull, cull)
		// Metal's winding is the winding on the screen as the viewer sees it, with clip-space y up: the library's convention.
		if p.desc.Front == driver.FrontCW {
			objc.Msg(enc, sSetWinding, 0)
		} else {
			objc.Msg(enc, sSetWinding, 1)
		}
		objc.Msg(enc, sSetFill, objc.B(p.desc.Polygon == driver.PolygonLine))
		objc.Msg(enc, sSetDepthClip, objc.B(p.desc.DepthClamp))
		objc.MsgF(enc, sSetBias, nil, p.desc.Bias.Constant, p.desc.Bias.Slope, p.desc.Bias.Clamp)
		st.pipe = p
	}
	if !st.haveVP || st.vp != vp {
		objc.Msg(enc, sSetViewport, uintptr(unsafe.Pointer(&vp)))
		st.vp, st.haveVP = vp, true
	}
	sc := mtlScissor{uintptr(dr.Scissor.X), uintptr(dr.Scissor.Y), uintptr(dr.Scissor.Width), uintptr(dr.Scissor.Height)}
	if !st.haveSC || st.sc != sc {
		objc.Msg(enc, sSetScissor, uintptr(unsafe.Pointer(&sc)))
		st.sc, st.haveSC = sc, true
	}
	if p.dss != 0 && (!st.haveRef || st.stRef != dr.StencilRef) {
		objc.Msg(enc, sSetStencRef, uintptr(dr.StencilRef))
		st.stRef, st.haveRef = dr.StencilRef, true
	}
	if !st.haveBl || st.blend != dr.BlendConstant {
		objc.MsgF(enc, sSetBlendCol, nil, dr.BlendConstant[0], dr.BlendConstant[1], dr.BlendConstant[2], dr.BlendConstant[3])
		st.blend, st.haveBl = dr.BlendConstant, true
	}
	for _, g := range dr.Groups {
		p.bindGroup(enc, g)
	}
	if len(dr.Push) > 0 {
		if p.vs.push >= 0 {
			objc.Msg(enc, sSetVBytes, uintptr(unsafe.Pointer(&dr.Push[0])), uintptr(len(dr.Push)), uintptr(p.vs.push))
		}
		if p.ps.push >= 0 && p.desc.HasPixel {
			objc.Msg(enc, sSetFBytes, uintptr(unsafe.Pointer(&dr.Push[0])), uintptr(len(dr.Push)), uintptr(p.ps.push))
		}
	}
	for i, vb := range dr.VertexBuffers {
		if vb.Buffer == nil || mtlVertexBufferBase-i < 0 {
			continue
		}
		objc.Msg(enc, sSetVBuffer, vb.Buffer.(*mtlBuffer).id, uintptr(vb.Offset), uintptr(mtlVertexBufferBase-i))
	}
	prim := mtlPrimitive[p.desc.Topology]
	switch dr.Kind {
	case driver.DrawDirect:
		objc.Msg(enc, sDrawPrim, prim, uintptr(dr.First), uintptr(dr.Count), uintptr(dr.Instances), uintptr(dr.FirstInstance))
	case driver.DrawIndexed:
		ib := dr.Index
		size, it := uint64(2), uintptr(0)
		if ib.Format == driver.IndexUint32 {
			size, it = 4, 1
		}
		objc.Msg(enc, sDrawIdx, prim, uintptr(dr.Count), it, ib.Buffer.(*mtlBuffer).id, uintptr(ib.Offset+uint64(dr.First)*size),
			uintptr(dr.Instances), uintptr(int64(dr.BaseVertex)), uintptr(dr.FirstInstance))
	case driver.DrawIndirect:
		step := uint64(dr.Stride)
		if step == 0 {
			step = driver.DrawIndirectArgsSize
		}
		buf := dr.Indirect.(*mtlBuffer).id
		for i := uint32(0); i < dr.DrawCount; i++ {
			objc.Msg(enc, sDrawPrimIndr, prim, buf, uintptr(dr.IndirectOffset+uint64(i)*step))
		}
	case driver.DrawIndexedIndirect:
		step := uint64(dr.Stride)
		if step == 0 {
			step = driver.DrawIndexedIndirectArgsSize
		}
		ib := dr.Index
		it := uintptr(0)
		if ib.Format == driver.IndexUint32 {
			it = 1
		}
		buf := dr.Indirect.(*mtlBuffer).id
		for i := uint32(0); i < dr.DrawCount; i++ {
			objc.Msg(enc, sDrawIdxIndr, prim, it, ib.Buffer.(*mtlBuffer).id, uintptr(ib.Offset), buf, uintptr(dr.IndirectOffset+uint64(i)*step))
		}
	}
}
