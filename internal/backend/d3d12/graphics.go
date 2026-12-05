//go:build windows && amd64

package d3d12

import (
	"encoding/binary"
	"fmt"
	"math"
	"sort"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
)

// Enumerations of the pipeline state description, with the values of d3d12.h.
const (
	fillWireframe = 2
	fillSolid     = 3
	cullNone      = 1
	cullFront     = 2
	cullBack      = 3

	blendZero          = 1
	blendOne           = 2
	blendSrcColor      = 3
	blendInvSrcColor   = 4
	blendSrcAlpha      = 5
	blendInvSrcAlpha   = 6
	blendDestAlpha     = 7
	blendInvDestAlpha  = 8
	blendDestColor     = 9
	blendInvDestColor  = 10
	blendSrcAlphaSat   = 11
	blendFactor        = 14
	blendInvFactor     = 15
	blendAlphaFactor   = 20
	blendInvAlphaFactr = 21

	topologyTypePoint    = 1
	topologyTypeLine     = 2
	topologyTypeTriangle = 3

	// D3D_PRIMITIVE_TOPOLOGY
	topoPointList     = 1
	topoLineList      = 2
	topoLineStrip     = 3
	topoTriangleList  = 4
	topoTriangleStrip = 5

	stripCutDisabled = 0
	stripCut16       = 1
	stripCut32       = 2

	rootSigAllowInputLayout = 0x1

	dxgiFormatR16Uint = 57
	dxgiFormatR32Uint = 42
)

// vertexFormats maps a vertex format name to its DXGI format (dxgiformat.h).
var vertexFormats = map[string]dxgiFormat{
	"float32": 41, "float32x2": 16, "float32x3": 6, "float32x4": 2,
	"sint32": 43, "sint32x2": 18, "sint32x3": 8, "sint32x4": 4,
	"uint32": 42, "uint32x2": 17, "uint32x3": 7, "uint32x4": 3,
	"float16x2": 34, "float16x4": 10,
	"unorm8x4": 28, "snorm8x4": 31, "uint8x4": 30, "sint8x4": 32,
	"unorm16x2": 35, "unorm16x4": 11, "snorm16x2": 37, "snorm16x4": 13,
	"uint16x2": 36, "uint16x4": 12, "sint16x2": 38, "sint16x4": 14,
}

// gfxPipeline is a graphics pipeline: its root signature and the pipeline states. A pipeline that restarts strips on the
// all-ones index needs a state for each index width, because the strip-cut value is part of the state.
type gfxPipeline struct {
	d *device
	rootState
	pso      [3]com // by strip-cut value: disabled, 0xFFFF, 0xFFFFFFFF
	topology uint32 // D3D_PRIMITIVE_TOPOLOGY
	strides  []uint32
	restart  bool
	samples  uint32
	closed   bool
}

// Close implements driver.GraphicsPipeline. The queue may still run draws with the pipeline, so the release waits for
// everything submitted so far.
func (p *gfxPipeline) Close() error {
	d := p.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if p.closed {
		return nil
	}
	p.closed = true
	psos, rs := p.pso, p.rootSig
	d.deferRelease(func() {
		for _, s := range psos {
			s.release()
		}
		rs.release()
	})
	d.reclaim()
	return nil
}

// sigRow is one register row of a DXIL container's input signature.
type sigRow struct {
	name  string
	index uint32
	sys   uint32 // D3D_NAME: 0 for a user-defined semantic
}

// dxilInputSignature reads the rows of the ISG1 part of a DXIL container (the signature part layout the DXIL and DXBC
// container formats fix: an element count, the offset of the table, 32-byte elements, names as NUL-terminated strings
// addressed from the start of the part).
func dxilInputSignature(code []byte) ([]sigRow, error) {
	if len(code) < 32 || string(code[:4]) != "DXBC" {
		return nil, fmt.Errorf("not a DXIL container")
	}
	le := binary.LittleEndian
	n := int(le.Uint32(code[28:]))
	if n < 0 || n > 64 || 32+4*n > len(code) {
		return nil, fmt.Errorf("bad part count")
	}
	for i := 0; i < n; i++ {
		off := int(le.Uint32(code[32+4*i:]))
		if off < 0 || off+8 > len(code) {
			return nil, fmt.Errorf("bad part offset")
		}
		if string(code[off:off+4]) != "ISG1" {
			continue
		}
		size := int(le.Uint32(code[off+4:]))
		if size < 8 || off+8+size > len(code) {
			return nil, fmt.Errorf("bad signature part")
		}
		part := code[off+8 : off+8+size]
		cnt := int(le.Uint32(part))
		tab := int(le.Uint32(part[4:]))
		if cnt < 0 || cnt > 4096 || tab < 8 || tab+32*cnt > len(part) {
			return nil, fmt.Errorf("bad signature table")
		}
		rows := make([]sigRow, 0, cnt)
		for r := 0; r < cnt; r++ {
			e := part[tab+32*r:]
			no := int(le.Uint32(e[4:]))
			if no < 0 || no >= len(part) {
				return nil, fmt.Errorf("bad semantic name")
			}
			end := no
			for end < len(part) && part[end] != 0 {
				end++
			}
			rows = append(rows, sigRow{name: string(part[no:end]), index: le.Uint32(e[8:]), sys: le.Uint32(e[12:])})
		}
		return rows, nil
	}
	return nil, fmt.Errorf("no input signature")
}

// inputElements builds the input layout of a vertex shader: one element per user-defined row of its input signature,
// fed by the attribute at the row's location. The rows of the signature are in location order, so the k-th row belongs to
// the k-th smallest location the shader reads (locs); a module that gives fewer rows than locations is matched by the
// default semantic name TEXCOORD, whose index is the location.
func inputElements(code []byte, locs []uint32, bufs []driver.VertexBufferLayout) (*mem, int, error) {
	rows, err := dxilInputSignature(code)
	if err != nil {
		return nil, 0, &driver.InvalidError{Arg: "shader", Msg: "the vertex shader's input signature cannot be read: " + err.Error()}
	}
	var user []sigRow
	for _, r := range rows {
		if r.sys == 0 {
			user = append(user, r)
		}
	}
	sorted := append([]uint32(nil), locs...)
	sort.Slice(sorted, func(i, j int) bool { return sorted[i] < sorted[j] })
	if len(user) != len(sorted) {
		sorted = sorted[:0]
		for _, r := range user {
			if r.name != "TEXCOORD" {
				return nil, 0, &driver.InvalidError{Arg: "shader", Msg: fmt.Sprintf("the vertex shader's input %s%d cannot be matched to a location", r.name, r.index)}
			}
			sorted = append(sorted, r.index)
		}
	}
	type src struct {
		slot   int
		attr   driver.VertexAttribute
		stride uint32
		step   driver.StepMode
	}
	feeds := map[uint32]src{}
	for s, vb := range bufs {
		for _, a := range vb.Attributes {
			feeds[a.Location] = src{s, a, vb.Stride, vb.Step}
		}
	}
	nameBytes := 0
	for _, r := range user {
		nameBytes += len(r.name) + 1
	}
	m := newMem(32*max(len(user), 1) + nameBytes)
	nameAt := 32 * max(len(user), 1)
	b := m.bytes()
	for k, r := range user {
		loc := sorted[k]
		f, ok := feeds[loc]
		if !ok {
			m.free()
			return nil, 0, &driver.InvalidError{Arg: "vertexBuffers", Msg: fmt.Sprintf("the vertex shader reads location %d, which no vertex buffer attribute feeds", loc)}
		}
		format, ok := vertexFormats[f.attr.Format]
		if !ok {
			m.free()
			return nil, 0, &driver.InvalidError{Arg: "vertexBuffers", Msg: fmt.Sprintf("unknown vertex format %q", f.attr.Format)}
		}
		copy(b[nameAt:], r.name)
		o := 32 * k
		m.ptr(o, m.addr(nameAt))
		nameAt += len(r.name) + 1
		m.u32(o+8, r.index)
		m.u32(o+12, format)
		m.u32(o+16, uint32(f.slot))
		m.u32(o+20, f.attr.Offset)
		if f.step == driver.StepModeInstance {
			m.u32(o+24, 1)
			m.u32(o+28, 1)
		}
	}
	return m, len(user), nil
}

func blendFactorOf(f driver.BlendFactor) uint32 {
	switch f {
	case driver.BlendFactorZero:
		return blendZero
	case driver.BlendFactorOne:
		return blendOne
	case driver.BlendFactorSrc:
		return blendSrcColor
	case driver.BlendFactorOneMinusSrc:
		return blendInvSrcColor
	case driver.BlendFactorSrcAlpha:
		return blendSrcAlpha
	case driver.BlendFactorOneMinusSrcAlpha:
		return blendInvSrcAlpha
	case driver.BlendFactorDst:
		return blendDestColor
	case driver.BlendFactorOneMinusDst:
		return blendInvDestColor
	case driver.BlendFactorDstAlpha:
		return blendDestAlpha
	case driver.BlendFactorOneMinusDstAlpha:
		return blendInvDestAlpha
	case driver.BlendFactorSrcAlphaSaturated:
		return blendSrcAlphaSat
	case driver.BlendFactorConstant:
		return blendFactor
	case driver.BlendFactorOneMinusConstant:
		return blendInvFactor
	case driver.BlendFactorConstantAlpha:
		return blendAlphaFactor
	case driver.BlendFactorOneMinusConstantAlpha:
		return blendInvAlphaFactr
	}
	return blendZero
}

// blendOpOf maps the operation; the minimum and maximum ignore their factors in Vulkan 1.3 28.1.1, so those are set to
// one, the only value Direct3D defines for them.
func blendOpOf(c driver.BlendComponent) (op, src, dst uint32) { return blendOpFor(c, false) }

// blendAlphaFactor maps a colour factor used in the alpha equation to the alpha factor with the same value: Vulkan 1.3 28.1.1
// evaluates a colour factor's alpha component there, while Direct3D 12 refuses colour factors for the alpha blend state.
func blendAlphaOf(f uint32) uint32 {
	switch f {
	case blendSrcColor:
		return blendSrcAlpha
	case blendInvSrcColor:
		return blendInvSrcAlpha
	case blendDestColor:
		return blendDestAlpha
	case blendInvDestColor:
		return blendInvDestAlpha
	}
	return f
}

func blendOpFor(c driver.BlendComponent, alpha bool) (op, src, dst uint32) {
	defer func() {
		if alpha {
			src, dst = blendAlphaOf(src), blendAlphaOf(dst)
		}
	}()
	switch c.Op {
	case driver.BlendOpSubtract:
		return 2, blendFactorOf(c.Src), blendFactorOf(c.Dst)
	case driver.BlendOpReverseSubtract:
		return 3, blendFactorOf(c.Src), blendFactorOf(c.Dst)
	case driver.BlendOpMin:
		return 4, blendOne, blendOne
	case driver.BlendOpMax:
		return 5, blendOne, blendOne
	}
	return 1, blendFactorOf(c.Src), blendFactorOf(c.Dst)
}

// stencilOpOf: D3D12_STENCIL_OP follows the driver's order starting at one.
func stencilOpOf(o driver.StencilOp) uint32 { return uint32(o) + 1 }

// compareOf maps a comparison; [driver.CompareNone] means always.
func compareOf(c driver.CompareFunc) uint32 {
	if c == driver.CompareNone {
		return 8 // D3D12_COMPARISON_FUNC_ALWAYS
	}
	return uint32(c) // CompareNever..CompareAlways are D3D12_COMPARISON_FUNC_NEVER..ALWAYS
}

func topologyOf(t driver.Topology) (typ, topo uint32) {
	switch t {
	case driver.PrimitiveTriangleStrip:
		return topologyTypeTriangle, topoTriangleStrip
	case driver.PrimitiveLineList:
		return topologyTypeLine, topoLineList
	case driver.PrimitiveLineStrip:
		return topologyTypeLine, topoLineStrip
	case driver.PrimitivePointList:
		return topologyTypePoint, topoPointList
	}
	return topologyTypeTriangle, topoTriangleList
}

// CreateGraphicsPipeline implements driver.GraphicsDevice.
func (d *device) CreateGraphicsPipeline(desc driver.GraphicsPipelineDesc) (driver.GraphicsPipeline, error) {
	if err := d.lostError("CreateGraphicsPipeline"); err != nil {
		return nil, err
	}
	vsCode := desc.Vertex.Code[driver.CodeDXIL]
	if len(vsCode) == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected DXIL; actual no DXIL code for the vertex shader"}
	}
	var psCode []byte
	if desc.HasPixel {
		if psCode = desc.Pixel.Code[driver.CodeDXIL]; len(psCode) == 0 {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected DXIL; actual no DXIL code for the pixel shader"}
		}
	}
	if desc.Polygon == driver.PolygonPoint {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityFillModeNonSolid, Detail: "expected point polygons; actual Direct3D 12 fills or outlines triangles only"}
	}
	l := desc.Layout.(*layout)
	stages := []stageRegs{{vis: visVertex, dx: desc.Vertex.DXIL}}
	if desc.HasPixel {
		stages = append(stages, stageRegs{vis: visPixel, dx: desc.Pixel.DXIL})
	}
	rs, err := d.buildRoot(l, rootSigAllowInputLayout, stages)
	if err != nil {
		return nil, err
	}
	p := &gfxPipeline{d: d, rootState: rs, samples: max(desc.Samples, 1)}
	_, p.topology = topologyOf(desc.Topology)
	for _, vb := range desc.VertexBuffers {
		p.strides = append(p.strides, vb.Stride)
	}
	strip := desc.Topology == driver.PrimitiveTriangleStrip || desc.Topology == driver.PrimitiveLineStrip
	p.restart = desc.PrimitiveRestart && strip
	cuts := []uint32{stripCutDisabled}
	if p.restart {
		cuts = []uint32{stripCut16, stripCut32}
	}
	in, nIn, err := inputElements(vsCode, desc.Vertex.VertexLocations, desc.VertexBuffers)
	if err != nil {
		rs.rootSig.release()
		return nil, err
	}
	defer in.free()
	for _, cut := range cuts {
		pso, err := d.graphicsState(&desc, rs.rootSig, vsCode, psCode, in, nIn, cut)
		if err != nil {
			for _, s := range p.pso {
				s.release()
			}
			rs.rootSig.release()
			return nil, err
		}
		p.pso[cut] = pso
		if desc.Label != "" {
			setName(pso, desc.Label)
		}
	}
	return p, nil
}

// graphicsState creates one pipeline state object (D3D12_GRAPHICS_PIPELINE_STATE_DESC).
func (d *device) graphicsState(desc *driver.GraphicsPipelineDesc, rootSig com, vs, ps []byte, in *mem, nIn int, cut uint32) (com, error) {
	m := newMem(664)
	defer m.free()
	vp, unVS := pinBytes(vs)
	defer unVS()
	m.ptr(0, uintptr(rootSig))
	m.ptr(8, vp)
	m.u64(16, uint64(len(vs)))
	if len(ps) > 0 {
		pp, unPS := pinBytes(ps)
		defer unPS()
		m.ptr(24, pp)
		m.u64(32, uint64(len(ps)))
	}
	// Blend state at 120: alpha to coverage, independent blend, then eight targets of 40 bytes.
	if desc.AlphaToCoverage {
		m.u32(120, 1)
	}
	m.u32(124, 1)
	for i := 0; i < 8; i++ {
		o := 128 + 40*i
		// Unused targets keep the defaults: no blending, all channels written.
		m.u32(o+8, blendOne)
		m.u32(o+12, blendZero)
		m.u32(o+16, 1)
		m.u32(o+20, blendOne)
		m.u32(o+24, blendZero)
		m.u32(o+28, 1)
		m.u32(o+32, 4) // D3D12_LOGIC_OP_NOOP
		m.u32(o+36, uint32(driver.ColorWriteAll))
	}
	for i, c := range desc.Colors {
		o := 128 + 40*i
		m.u32(o+36, uint32(c.Mask))
		if c.Blend == nil {
			continue
		}
		m.u32(o, 1)
		op, s, dd := blendOpOf(c.Blend.Color)
		m.u32(o+8, s)
		m.u32(o+12, dd)
		m.u32(o+16, op)
		op, s, dd = blendOpFor(c.Blend.Alpha, true)
		m.u32(o+20, s)
		m.u32(o+24, dd)
		m.u32(o+28, op)
	}
	m.u32(448, 0xFFFFFFFF) // sample mask
	// Rasterizer state at 452.
	fill := uint32(fillSolid)
	if desc.Polygon == driver.PolygonLine {
		fill = fillWireframe
	}
	m.u32(452, fill)
	cull := uint32(cullNone)
	switch desc.Cull {
	case driver.CullFront:
		cull = cullFront
	case driver.CullBack:
		cull = cullBack
	}
	m.u32(456, cull)
	if desc.Front == driver.FrontCCW {
		m.u32(460, 1)
	}
	// Vulkan 1.3 27.? depth bias: the constant factor scales the smallest resolvable difference of the format, as does
	// Direct3D's integer bias; fractions round to the nearest unit.
	m.u32(464, uint32(int32(math.Floor(float64(desc.Bias.Constant)+0.5))))
	m.f32(468, desc.Bias.Clamp)
	m.f32(472, desc.Bias.Slope)
	if !desc.DepthClamp {
		m.u32(476, 1) // DepthClipEnable
	}
	// Depth-stencil state at 496.
	nRT := uint32(len(desc.Colors))
	var dsv uint32
	if ds := desc.Depth; ds != nil {
		dsv = formatTable[ds.Format].dsv
		if ds.DepthCompare != driver.CompareNone {
			m.u32(496, 1)
			if ds.DepthWrite {
				m.u32(500, 1)
			}
		}
		m.u32(504, compareOf(ds.DepthCompare))
		if ds.StencilTest {
			m.u32(508, 1)
		}
		b := m.bytes()
		b[512], b[513] = ds.StencilReadMask, ds.StencilWriteMask
		for i, face := range [2]driver.StencilFace{ds.Front, ds.Back} {
			o := 516 + 16*i
			m.u32(o, stencilOpOf(face.FailOp))
			m.u32(o+4, stencilOpOf(face.DepthFailOp))
			m.u32(o+8, stencilOpOf(face.PassOp))
			m.u32(o+12, compareOf(face.Compare))
		}
	} else {
		m.u32(504, 8)
		for i := 0; i < 2; i++ {
			o := 516 + 16*i
			m.u32(o, 1)
			m.u32(o+4, 1)
			m.u32(o+8, 1)
			m.u32(o+12, 8)
		}
	}
	// Input layout at 552, strip cut at 568, topology type 572, targets 576.., depth format 612, samples 616.
	m.ptr(552, in.addr(0))
	m.u32(560, uint32(nIn))
	m.u32(568, cut)
	typ, _ := topologyOf(desc.Topology)
	m.u32(572, typ)
	m.u32(576, nRT)
	for i, c := range desc.Colors {
		m.u32(580+4*i, formatTable[c.Format].srv)
	}
	m.u32(612, dsv)
	m.u32(616, max(desc.Samples, 1))
	var out uintptr
	r := d.dev.call(10, m.addr(0), uintptr(unsafe.Pointer(&iidID3D12PipelineState)), uintptr(unsafe.Pointer(&out)))
	if err := check(r); err != nil {
		if h, ok := err.(hres); ok && uint32(h) == 0x8007000E {
			return 0, d.failure("CreateGraphicsPipelineState", err)
		}
		return 0, &driver.InvalidError{Arg: "shader", Msg: "the runtime refused the graphics pipeline: " + err.Error()}
	}
	return com(out), nil
}
