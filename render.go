package onegpu

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// LoadOp says what a pass does with an attachment's contents when it starts.
type LoadOp = driver.LoadOp

// The load operations. The zero value keeps what the attachment holds.
const (
	LoadKeep     = driver.LoadKeep
	LoadClear    = driver.LoadClear
	LoadDontCare = driver.LoadDontCare
)

// StoreOp says what a pass does with an attachment's contents when it ends.
type StoreOp = driver.StoreOp

// The store operations. The zero value stores. After [StoreDiscard] the contents are undefined; the CPU backend leaves them as they were.
const (
	StoreKeep    = driver.StoreKeep
	StoreDiscard = driver.StoreDiscard
)

// IndexFormat is the width of the indices of an index buffer.
type IndexFormat = driver.IndexFormat

// The index formats.
const (
	IndexUint16 = driver.IndexUint16
	IndexUint32 = driver.IndexUint32
)

// Viewport maps clip space to framebuffer pixels: X and Y are its top-left corner, depth 0..1 maps to MinDepth..MaxDepth.
// Normalized device y = +1 is the top edge.
type Viewport = driver.Viewport

// ScissorRect is a pixel rectangle outside which nothing is drawn.
type ScissorRect = driver.ScissorRect

// ColorAttachment is one color attachment of a render pass: one level and layer of a texture with the render-target usage.
//
// Clear is the color [LoadClear] fills with: channel values for float and normalized formats, integer values for
// integer formats. Resolve, when not nil, receives the average of the samples at the end of the pass; Texture is then
// multisampled and Resolve a single-sampled texture of the same format and size (its level ResolveMip, layer ResolveLayer).
type ColorAttachment struct {
	Texture    *Texture
	Mip, Layer uint32

	Load  LoadOp
	Store StoreOp
	Clear [4]float64

	Resolve                  *Texture
	ResolveMip, ResolveLayer uint32
}

// DepthStencilAttachment is the depth-stencil attachment of a render pass. The stencil operations apply to formats with a
// stencil aspect.
type DepthStencilAttachment struct {
	Texture    *Texture
	Mip, Layer uint32

	DepthLoad  LoadOp
	DepthStore StoreOp
	ClearDepth float32

	StencilLoad  LoadOp
	StencilStore StoreOp
	ClearStencil uint32
}

// RenderPassDesc describes a render pass: at most [MaxColorAttachments] color attachments and an optional depth-stencil
// attachment, all of one size and sample count.
type RenderPassDesc struct {
	Label  string
	Colors []ColorAttachment
	Depth  *DepthStencilAttachment
}

type vbBind struct {
	buf          *Buffer
	offset, size uint64
}

type ibBind struct {
	buf          *Buffer
	offset, size uint64
	format       IndexFormat
}

type drawRec struct {
	pipeline      *GraphicsPipeline
	groups        []boundRec
	push          []byte
	vbs           []vbBind
	ib            *ibBind
	viewport      Viewport
	scissor       ScissorRect
	stencilRef    uint32
	blendConst    [4]float32
	kind          driver.DrawKind
	count         uint32
	instances     uint32
	first         uint32
	firstInstance uint32
	baseVertex    int32
	indirect      *Buffer
	indirectOff   uint64
	drawCount     uint32
	stride        uint32
}

// RenderPass records draws into the attachments of an [Encoder]. Draws of one pass, and passes of one encoder, run in the
// order they were recorded: each sees every write of the ones before it. Recording is not safe for concurrent use.
//
// State persists between draws: the pipeline, bind groups, push constants, vertex and index buffers, viewport, scissor,
// stencil reference and blend constant. A new pass starts with the viewport and scissor covering the attachments (depth
// range 0 to 1), reference 0 and blend constant (0, 0, 0, 0).
type RenderPass struct {
	enc   *Encoder
	label string
	w, h  uint32

	samples      uint32
	colorFormats []Format
	depthFormat  Format
	colors       []driver.ColorAttachment
	depth        *driver.DepthAttachment
	textures     []*Texture

	pipeline   *GraphicsPipeline
	groups     map[uint32]boundGroup
	push       [MaxPushConstantBytes]byte
	vbs        [MaxVertexBuffers]vbBind
	ib         *ibBind
	viewport   Viewport
	scissor    ScissorRect
	stencilRef uint32
	blendConst [4]float32
	draws      []drawRec
	ended      bool
}

func (e *Encoder) passOpen() bool { return e.pass != nil || e.rpass != nil }

// RenderPassCount returns how many render passes were begun on the encoder; DrawCount how many draws were recorded
// (direct, indexed and indirect calls each count once, whatever their counts).
func (e *Encoder) RenderPassCount() int { return e.rpasses }

// DrawCount returns how many draw calls were recorded; see [Encoder.RenderPassCount].
func (e *Encoder) DrawCount() int { return e.drawCalls }

// BeginRenderPass opens a render pass. Only one pass is open at a time; end it with [RenderPass.End] before copies,
// another pass or [Device.Submit].
//
// Load and store operations run at the start and the end of the pass (a pass with a clear and no draws clears). Errors:
// [*ShapeError] for no attachment at all, more than [MaxColorAttachments], a texture of another device, attachments of
// different sizes or sample counts, a level or layer that does not exist, a depth attachment whose format is not a depth
// format, or a resolve target that does not fit; [*MisuseError] for a texture without [TextureRenderTarget] usage or a
// closed one.
func (e *Encoder) BeginRenderPass(desc RenderPassDesc) (*RenderPass, error) {
	const op = "Encoder.BeginRenderPass"
	if e.submitted {
		return nil, &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	if e.passOpen() {
		return nil, &MisuseError{Op: op, Msg: "a pass is already open"}
	}
	d := e.dev
	gd, err := d.graphicsBackend(op)
	if err != nil {
		return nil, err
	}
	_ = gd
	if len(desc.Colors) == 0 && desc.Depth == nil {
		return nil, &ShapeError{Op: op, Arg: "desc", Msg: "needs a color or a depth-stencil attachment"}
	}
	if len(desc.Colors) > MaxColorAttachments {
		return nil, &ShapeError{Op: op, Arg: "colors", Msg: fmt.Sprintf("%d attachments; the most is %d", len(desc.Colors), MaxColorAttachments)}
	}
	p := &RenderPass{enc: e, label: desc.Label, groups: map[uint32]boundGroup{}}
	first := true
	check := func(arg string, t *Texture, mip, layer uint32) (driver.TextureView, error) {
		if t == nil {
			return driver.TextureView{}, &ShapeError{Op: op, Arg: arg, Msg: "has no texture"}
		}
		if t.dev != d {
			return driver.TextureView{}, &ShapeError{Op: op, Arg: arg, Msg: "belongs to another device"}
		}
		if t.isClosed() {
			return driver.TextureView{}, &MisuseError{Op: op, Msg: arg + " is closed"}
		}
		if t.desc.Usage&TextureRenderTarget == 0 {
			return driver.TextureView{}, &MisuseError{Op: op, Msg: arg + " was not created with the render-target usage"}
		}
		if t.desc.Dimension == Dimension3D || t.desc.Dimension == Dimension1D {
			return driver.TextureView{}, &ShapeError{Op: op, Arg: arg, Msg: "is a " + t.desc.Dimension.String() + " texture; render targets are 2-D"}
		}
		v, err := t.resolveView(op, ViewDesc{Kind: View2D, BaseMip: mip, MipCount: 1, BaseLayer: layer, LayerCount: 1})
		if err != nil {
			return v, err
		}
		return v, nil
	}
	size := func(t *Texture, mip uint32) (uint32, uint32) {
		return max(1, t.desc.Width>>mip), max(1, t.desc.Height>>mip)
	}
	note := func(arg string, t *Texture, mip uint32) error {
		w, h := size(t, mip)
		if first {
			p.w, p.h, p.samples, first = w, h, t.desc.SampleCount, false
			return nil
		}
		if w != p.w || h != p.h {
			return &ShapeError{Op: op, Arg: arg, Msg: fmt.Sprintf("is %dx%d; the other attachments are %dx%d", w, h, p.w, p.h)}
		}
		if t.desc.SampleCount != p.samples {
			return &ShapeError{Op: op, Arg: arg, Msg: fmt.Sprintf("has %d samples; the other attachments have %d", t.desc.SampleCount, p.samples)}
		}
		return nil
	}
	for i, c := range desc.Colors {
		arg := fmt.Sprintf("colors[%d]", i)
		v, err := check(arg, c.Texture, c.Mip, c.Layer)
		if err != nil {
			return nil, err
		}
		if c.Texture.desc.Format.IsDepth() {
			return nil, &ShapeError{Op: op, Arg: arg, Msg: "is a depth format; use the depth-stencil attachment"}
		}
		if err := note(arg, c.Texture, c.Mip); err != nil {
			return nil, err
		}
		if c.Load > LoadDontCare || c.Store > StoreDiscard {
			return nil, &ShapeError{Op: op, Arg: arg, Msg: "has an unknown load or store operation"}
		}
		da := driver.ColorAttachment{View: v, Load: c.Load, Store: c.Store, Clear: c.Clear}
		p.textures = append(p.textures, c.Texture)
		if c.Resolve != nil {
			if c.Texture.desc.SampleCount < 2 {
				return nil, &ShapeError{Op: op, Arg: arg, Msg: "has a resolve target but is not multisampled"}
			}
			rv, err := check(arg+" resolve", c.Resolve, c.ResolveMip, c.ResolveLayer)
			if err != nil {
				return nil, err
			}
			rw, rh := size(c.Resolve, c.ResolveMip)
			w, h := size(c.Texture, c.Mip)
			switch {
			case c.Resolve.desc.SampleCount != 1:
				return nil, &ShapeError{Op: op, Arg: arg, Msg: "the resolve target must be single-sampled"}
			case c.Resolve.desc.Format != c.Texture.desc.Format:
				return nil, &ShapeError{Op: op, Arg: arg, Msg: "the resolve target has another format"}
			case rw != w || rh != h:
				return nil, &ShapeError{Op: op, Arg: arg, Msg: fmt.Sprintf("the resolve target is %dx%d; the attachment is %dx%d", rw, rh, w, h)}
			case c.Texture.desc.Format.IsInteger():
				return nil, &ShapeError{Op: op, Arg: arg, Msg: "integer formats cannot be resolved"}
			case c.Resolve == c.Texture:
				return nil, &ShapeError{Op: op, Arg: arg, Msg: "the resolve target is the attachment"}
			}
			da.Resolve = &rv
			p.textures = append(p.textures, c.Resolve)
		}
		p.colorFormats = append(p.colorFormats, c.Texture.desc.Format)
		p.colors = append(p.colors, da)
	}
	if ds := desc.Depth; ds != nil {
		v, err := check("depth", ds.Texture, ds.Mip, ds.Layer)
		if err != nil {
			return nil, err
		}
		if !ds.Texture.desc.Format.IsDepth() {
			return nil, &ShapeError{Op: op, Arg: "depth", Msg: fmt.Sprintf("format %s is not a depth format", ds.Texture.desc.Format)}
		}
		if err := note("depth", ds.Texture, ds.Mip); err != nil {
			return nil, err
		}
		if ds.DepthLoad > LoadDontCare || ds.DepthStore > StoreDiscard || ds.StencilLoad > LoadDontCare || ds.StencilStore > StoreDiscard {
			return nil, &ShapeError{Op: op, Arg: "depth", Msg: "has an unknown load or store operation"}
		}
		p.depth = &driver.DepthAttachment{View: v, DepthLoad: ds.DepthLoad, DepthStore: ds.DepthStore, ClearDepth: ds.ClearDepth,
			StencilLoad: ds.StencilLoad, StencilStore: ds.StencilStore, ClearStencil: ds.ClearStencil}
		p.depthFormat = ds.Texture.desc.Format
		p.textures = append(p.textures, ds.Texture)
	}
	p.viewport = Viewport{Width: float32(p.w), Height: float32(p.h), MaxDepth: 1}
	p.scissor = ScissorRect{Width: p.w, Height: p.h}
	e.rpass = p
	e.rpasses++
	return p, nil
}

// ClearTexture clears one level and layer of a render-target texture to color in a pass of its own, the way a pass with a
// [LoadClear] and no draws would. A depth texture is cleared to color[0] (stencil 0).
func (e *Encoder) ClearTexture(t *Texture, mip, layer uint32, color [4]float64) error {
	var desc RenderPassDesc
	if t != nil && t.desc.Format.IsDepth() {
		desc.Depth = &DepthStencilAttachment{Texture: t, Mip: mip, Layer: layer, DepthLoad: LoadClear, StencilLoad: LoadClear, ClearDepth: float32(color[0])}
	} else {
		desc.Colors = []ColorAttachment{{Texture: t, Mip: mip, Layer: layer, Load: LoadClear, Clear: color}}
	}
	p, err := e.BeginRenderPass(desc)
	if err != nil {
		return err
	}
	return p.End()
}

// Size returns the width and height of the pass's attachments.
func (p *RenderPass) Size() (width, height uint32) { return p.w, p.h }

// SampleCount returns the number of samples of the pass's attachments.
func (p *RenderPass) SampleCount() uint32 { return p.samples }

func (p *RenderPass) open(op string) error {
	if p.ended || p.enc.rpass != p {
		return &MisuseError{Op: op, Msg: "the pass has ended"}
	}
	if p.enc.submitted {
		return &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	return nil
}

// End closes the pass; its load and store operations take effect even with no draws. Ending twice is a [*MisuseError].
func (p *RenderPass) End() error {
	const op = "RenderPass.End"
	if err := p.open(op); err != nil {
		return err
	}
	p.ended = true
	p.enc.rpass = nil
	p.enc.cmds = append(p.enc.cmds, p)
	return nil
}

func (p *RenderPass) lower(op string) (driver.Command, error) {
	for _, t := range p.textures {
		if t.isClosed() {
			return nil, &MisuseError{Op: op, Msg: "a texture the pass renders to was closed before the submission"}
		}
	}
	out := driver.RenderPass{Width: p.w, Height: p.h, Samples: p.samples, Colors: p.colors, Depth: p.depth, Draws: make([]driver.Draw, 0, len(p.draws))}
	for i := range p.draws {
		r := &p.draws[i]
		if r.pipeline.isClosed() {
			return nil, &MisuseError{Op: op, Msg: "a pipeline the pass draws with was closed before the submission"}
		}
		d := driver.Draw{Pipeline: r.pipeline.be, Push: r.push, Viewport: r.viewport, Scissor: r.scissor, StencilRef: r.stencilRef,
			BlendConstant: r.blendConst, Kind: r.kind, Count: r.count, Instances: r.instances, First: r.first, FirstInstance: r.firstInstance,
			BaseVertex: r.baseVertex, IndirectOffset: r.indirectOff, DrawCount: r.drawCount, Stride: r.stride}
		for _, g := range r.groups {
			if g.group.isClosed() {
				return nil, &MisuseError{Op: op, Msg: "a bind group the pass uses was closed before the submission"}
			}
			for _, e := range g.group.entries {
				for _, t := range e.textures {
					if t.isClosed() {
						return nil, &MisuseError{Op: op, Msg: "a texture bound by a bind group was closed before the submission"}
					}
				}
				for _, s := range e.samplers {
					if s.isClosed() {
						return nil, &MisuseError{Op: op, Msg: "a sampler bound by a bind group was closed before the submission"}
					}
				}
				for _, rg := range e.ranges {
					if rg.Buffer.isClosed() {
						return nil, &MisuseError{Op: op, Msg: "a buffer bound by a bind group was closed before the submission"}
					}
				}
			}
			d.Groups = append(d.Groups, driver.BoundGroup{Set: g.set, Group: g.group.be, Offsets: g.offsets})
		}
		for _, v := range r.vbs {
			if v.buf == nil {
				d.VertexBuffers = append(d.VertexBuffers, driver.VertexBufferBinding{})
				continue
			}
			if v.buf.isClosed() {
				return nil, &MisuseError{Op: op, Msg: "a vertex buffer the pass uses was closed before the submission"}
			}
			d.VertexBuffers = append(d.VertexBuffers, driver.VertexBufferBinding{Buffer: v.buf.be, Offset: v.offset, Size: v.size})
		}
		if r.ib != nil {
			if r.ib.buf.isClosed() {
				return nil, &MisuseError{Op: op, Msg: "the index buffer the pass uses was closed before the submission"}
			}
			d.Index = &driver.IndexBinding{Buffer: r.ib.buf.be, Offset: r.ib.offset, Size: r.ib.size, Format: r.ib.format}
		}
		if r.indirect != nil {
			if r.indirect.isClosed() {
				return nil, &MisuseError{Op: op, Msg: "an indirect buffer the pass uses was closed before the submission"}
			}
			d.Indirect = r.indirect.be
		}
		out.Draws = append(out.Draws, d)
	}
	return out, nil
}
