//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"fmt"
	"math"
	"runtime"
	"unsafe"

	"recursiveai.org/go/oneshader/pipeline"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
	"recursiveai.org/go/onegpu/internal/spirv"
)

// vkAllStages are the stages a descriptor or push-constant range is visible to. Compute and graphics pipelines share
// layouts, and Vulkan 1.3 14.6.1 requires every push-constant call to name the same stages as the range it writes.
const vkAllStages = vk.ShaderStageComputeBit | vk.ShaderStageVertexBit | vk.ShaderStageFragmentBit

// vkGraphicsPipeline implements driver.GraphicsPipeline.
type vkGraphicsPipeline struct {
	d      *vkDevice
	handle vk.Pipeline
	l      *vkPipelineLayout
	key    uint64
	done   bool
}

func (p *vkGraphicsPipeline) destroy() {
	p.d.fns.DestroyPipeline(p.d.handle, p.handle, nil)
	p.d.unregisterHandle(uint64(p.handle))
	p.l.unref()
}

// Close implements driver.GraphicsPipeline. Submissions already made that use the pipeline still finish.
func (p *vkGraphicsPipeline) Close() error {
	d := p.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !p.done {
		p.done = true
		d.retire(p.key)
	}
	return nil
}

// Vulkan 1.3 28.1.1 blend factors, indexed by driver.BlendFactor.
var vkBlendFactors = [...]vk.BlendFactor{
	driver.BlendFactorZero:                  vk.BlendFactorZero,
	driver.BlendFactorOne:                   vk.BlendFactorOne,
	driver.BlendFactorSrc:                   2,  // SRC_COLOR
	driver.BlendFactorOneMinusSrc:           3,  // ONE_MINUS_SRC_COLOR
	driver.BlendFactorSrcAlpha:              6,  // SRC_ALPHA
	driver.BlendFactorOneMinusSrcAlpha:      7,  // ONE_MINUS_SRC_ALPHA
	driver.BlendFactorDst:                   4,  // DST_COLOR
	driver.BlendFactorOneMinusDst:           5,  // ONE_MINUS_DST_COLOR
	driver.BlendFactorDstAlpha:              8,  // DST_ALPHA
	driver.BlendFactorOneMinusDstAlpha:      9,  // ONE_MINUS_DST_ALPHA
	driver.BlendFactorSrcAlphaSaturated:     14, // SRC_ALPHA_SATURATE
	driver.BlendFactorConstant:              10, // CONSTANT_COLOR
	driver.BlendFactorOneMinusConstant:      11,
	driver.BlendFactorConstantAlpha:         12,
	driver.BlendFactorOneMinusConstantAlpha: 13,
}

var vkTopologies = [...]vk.PrimitiveTopology{
	driver.PrimitiveTriangleList:  vk.PrimitiveTopologyTriangleList,
	driver.PrimitiveTriangleStrip: vk.PrimitiveTopologyTriangleStrip,
	driver.PrimitiveLineList:      vk.PrimitiveTopologyLineList,
	driver.PrimitiveLineStrip:     vk.PrimitiveTopologyLineStrip,
	driver.PrimitivePointList:     vk.PrimitiveTopologyPointList,
}

// vkCompare turns a driver comparison into Vulkan's (VK_COMPARE_OP_NEVER is 0, the driver's CompareNever 1).
func vkCompare(c driver.CompareFunc) vk.CompareOp {
	if c == driver.CompareNone {
		return vk.CompareOpAlways
	}
	return vk.CompareOp(c - 1)
}

func vkStencilFace(f driver.StencilFace, ds *driver.DepthStencilState) vk.StencilOpState {
	return vk.StencilOpState{
		FailOp: vk.StencilOp(f.FailOp), PassOp: vk.StencilOp(f.PassOp), DepthFailOp: vk.StencilOp(f.DepthFailOp),
		CompareOp: vkCompare(f.Compare), CompareMask: uint32(ds.StencilReadMask), WriteMask: uint32(ds.StencilWriteMask),
	}
}

func vkB(b bool) vk.Bool32 {
	if b {
		return 1
	}
	return 0
}

// vkStageModule makes a shader module from SPIR-V after reading its header, instructions and entry point, so bytes
// that are not a module never reach the driver. The entry point name is returned.
func (d *vkDevice) vkStageModule(sc driver.ShaderCode, what string, model uint32) (vk.ShaderModule, string, error) {
	code := sc.Code[driver.CodeSPIRV]
	if len(code) == 0 {
		return 0, "", &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected SPIR-V; actual " + "no SPIR-V code for the " + what + " shader"}
	}
	m, err := spirv.Parse(code)
	if err != nil {
		return 0, "", &driver.InvalidError{Arg: "shader", Msg: err.Error()}
	}
	entry := sc.Function[driver.CodeSPIRV]
	if entry == "" {
		entry = sc.Entry
	}
	if _, ok := m.EntryFor(entry, model); !ok {
		return 0, "", &driver.InvalidError{Arg: "shader", Msg: fmt.Sprintf("SPIR-V: no %s entry point called %q", what, entry)}
	}
	// Vulkan 1.3 9.1: pCode is an array of 32-bit words; a Go byte slice has no such alignment promise.
	words := make([]uint32, len(code)/4)
	for i := range words {
		words[i] = uint32(code[4*i]) | uint32(code[4*i+1])<<8 | uint32(code[4*i+2])<<16 | uint32(code[4*i+3])<<24
	}
	smi := vk.NewShaderModuleCreateInfo()
	smi.CodeSize = uintptr(len(code))
	smi.PCode = &words[0]
	var mod vk.ShaderModule
	r := d.fns.CreateShaderModule(d.handle, &smi, nil, &mod)
	runtime.KeepAlive(words)
	if r != vk.Success {
		return 0, "", d.fail("vkCreateShaderModule", r)
	}
	d.registerHandle(uint64(mod))
	return mod, entry, nil
}

// CreateGraphicsPipeline implements driver.GraphicsDevice. Rendering is dynamic (Vulkan 1.3 core, no render pass
// objects); viewport, scissor, stencil reference and blend constants are dynamic state because every draw sets them.
func (d *vkDevice) CreateGraphicsPipeline(desc driver.GraphicsPipelineDesc) (driver.GraphicsPipeline, error) {
	if err := d.lostError("CreateGraphicsPipeline"); err != nil {
		return nil, err
	}
	if !d.dynRender {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityGraphics, Detail: "expected dynamic rendering (Vulkan 1.3); actual the device lacks it"}
	}
	l := desc.Layout.(*vkPipelineLayout)

	vmod, ventry, err := d.vkStageModule(desc.Vertex, "vertex", spirv.ModelVertex)
	if err != nil {
		return nil, err
	}
	defer func() {
		d.fns.DestroyShaderModule(d.handle, vmod, nil)
		d.unregisterHandle(uint64(vmod))
	}()
	vname := vkCStrings1(ventry)
	stages := make([]vk.PipelineShaderStageCreateInfo, 1, 2)
	stages[0] = vk.NewPipelineShaderStageCreateInfo()
	stages[0].Stage = vk.ShaderStageVertexBit
	stages[0].Module = vmod
	stages[0].PName = vname
	var pname *byte
	if desc.HasPixel {
		pmod, pentry, err := d.vkStageModule(desc.Pixel, "pixel", spirv.ModelFragment)
		if err != nil {
			return nil, err
		}
		defer func() {
			d.fns.DestroyShaderModule(d.handle, pmod, nil)
			d.unregisterHandle(uint64(pmod))
		}()
		pname = vkCStrings1(pentry)
		st := vk.NewPipelineShaderStageCreateInfo()
		st.Stage = vk.ShaderStageFragmentBit
		st.Module = pmod
		st.PName = pname
		stages = append(stages, st)
	}

	// Vertex input.
	var binds []vk.VertexInputBindingDescription
	var attrs []vk.VertexInputAttributeDescription
	for i, vb := range desc.VertexBuffers {
		rate := vk.VertexInputRateVertex
		if vb.Step == driver.StepModeInstance {
			rate = vk.VertexInputRateInstance
		}
		binds = append(binds, vk.VertexInputBindingDescription{Binding: uint32(i), Stride: vb.Stride, InputRate: rate})
		for _, a := range vb.Attributes {
			f := vk.Format(pipeline.VulkanFormat(shader.VertexFormat(a.Format)))
			if f == 0 {
				return nil, &driver.InvalidError{Arg: "vertex format", Msg: fmt.Sprintf("%q is not a vertex format", a.Format)}
			}
			attrs = append(attrs, vk.VertexInputAttributeDescription{Location: a.Location, Binding: uint32(i), Format: f, Offset: a.Offset})
		}
	}
	vi := vk.NewPipelineVertexInputStateCreateInfo()
	vi.VertexBindingDescriptionCount = uint32(len(binds))
	if len(binds) > 0 {
		vi.PVertexBindingDescriptions = &binds[0]
	}
	vi.VertexAttributeDescriptionCount = uint32(len(attrs))
	if len(attrs) > 0 {
		vi.PVertexAttributeDescriptions = &attrs[0]
	}
	ia := vk.NewPipelineInputAssemblyStateCreateInfo()
	ia.Topology = vkTopologies[desc.Topology]
	// Vulkan 1.3 VUID-VkGraphicsPipelineCreateInfo-topology-06264: restart is valid for strips only (list topologies
	// need an extension), and the other topologies have no strips to restart.
	ia.PrimitiveRestartEnable = vkB(desc.PrimitiveRestart && (desc.Topology == driver.PrimitiveTriangleStrip || desc.Topology == driver.PrimitiveLineStrip))
	vp := vk.NewPipelineViewportStateCreateInfo()
	vp.ViewportCount, vp.ScissorCount = 1, 1

	rs := vk.NewPipelineRasterizationStateCreateInfo()
	rs.DepthClampEnable = vkB(desc.DepthClamp)
	rs.PolygonMode = vk.PolygonMode(desc.Polygon)
	rs.CullMode = vk.CullModeFlags(desc.Cull)
	rs.FrontFace = vk.FrontFace(desc.Front)
	rs.LineWidth = 1
	if b := desc.Bias; b.Constant != 0 || b.Slope != 0 {
		rs.DepthBiasEnable = 1
		rs.DepthBiasConstantFactor, rs.DepthBiasSlopeFactor, rs.DepthBiasClamp = b.Constant, b.Slope, b.Clamp
	}
	ms := vk.NewPipelineMultisampleStateCreateInfo()
	ms.RasterizationSamples = vkSamples(max(desc.Samples, 1))
	ms.AlphaToCoverageEnable = vkB(desc.AlphaToCoverage)

	var ds vk.PipelineDepthStencilStateCreateInfo
	var pds *vk.PipelineDepthStencilStateCreateInfo
	ri := vk.NewPipelineRenderingCreateInfo()
	if z := desc.Depth; z != nil {
		ds = vk.NewPipelineDepthStencilStateCreateInfo()
		// Vulkan 1.3 27.? depth write: writes are off whenever the depth test is off, so a pipeline that writes depth
		// but never tests turns the test on with "always".
		ds.DepthTestEnable = vkB(z.DepthCompare != driver.CompareNone || z.DepthWrite)
		ds.DepthWriteEnable = vkB(z.DepthWrite)
		ds.DepthCompareOp = vkCompare(z.DepthCompare)
		if z.StencilTest {
			ds.StencilTestEnable = 1
			ds.Front = vkStencilFace(z.Front, z)
			ds.Back = vkStencilFace(z.Back, z)
		}
		pds = &ds
		f := vkFormats[z.Format]
		ri.DepthAttachmentFormat = f
		if z.Format.HasStencil() {
			ri.StencilAttachmentFormat = f
		}
	}
	blends := make([]vk.PipelineColorBlendAttachmentState, len(desc.Colors))
	cformats := make([]vk.Format, len(desc.Colors))
	for i, c := range desc.Colors {
		cformats[i] = vkFormats[c.Format]
		a := &blends[i]
		a.ColorWriteMask = vk.ColorComponentFlags(c.Mask)
		if b := c.Blend; b != nil {
			a.BlendEnable = 1
			a.SrcColorBlendFactor, a.DstColorBlendFactor, a.ColorBlendOp = vkBlendFactors[b.Color.Src], vkBlendFactors[b.Color.Dst], vk.BlendOp(b.Color.Op)
			a.SrcAlphaBlendFactor, a.DstAlphaBlendFactor, a.AlphaBlendOp = vkBlendFactors[b.Alpha.Src], vkBlendFactors[b.Alpha.Dst], vk.BlendOp(b.Alpha.Op)
		}
	}
	cb := vk.NewPipelineColorBlendStateCreateInfo()
	cb.AttachmentCount = uint32(len(blends))
	if len(blends) > 0 {
		cb.PAttachments = &blends[0]
		ri.ColorAttachmentCount = uint32(len(cformats))
		ri.PColorAttachmentFormats = &cformats[0]
	}
	dyn := []vk.DynamicState{vk.DynamicStateViewport, vk.DynamicStateScissor, vk.DynamicStateStencilReference, vk.DynamicStateBlendConstants}
	dsi := vk.NewPipelineDynamicStateCreateInfo()
	dsi.DynamicStateCount = uint32(len(dyn))
	dsi.PDynamicStates = &dyn[0]

	ci := vk.NewGraphicsPipelineCreateInfo()
	ci.PNext = unsafe.Pointer(&ri)
	ci.StageCount = uint32(len(stages))
	ci.PStages = &stages[0]
	ci.PVertexInputState = &vi
	ci.PInputAssemblyState = &ia
	ci.PViewportState = &vp
	ci.PRasterizationState = &rs
	ci.PMultisampleState = &ms
	ci.PDepthStencilState = pds
	ci.PColorBlendState = &cb
	ci.PDynamicState = &dsi
	ci.Layout = l.handle
	p := &vkGraphicsPipeline{}
	r := d.fns.CreateGraphicsPipelines(d.handle, 0, 1, &ci, nil, &p.handle)
	runtime.KeepAlive(&ri)
	runtime.KeepAlive(stages)
	runtime.KeepAlive(binds)
	runtime.KeepAlive(attrs)
	runtime.KeepAlive(blends)
	runtime.KeepAlive(cformats)
	runtime.KeepAlive(dyn)
	runtime.KeepAlive(vname)
	runtime.KeepAlive(pname)
	if r != vk.Success {
		return nil, d.fail("vkCreateGraphicsPipelines", r)
	}
	d.registerHandle(uint64(p.handle))
	d.mu.Lock()
	defer d.mu.Unlock()
	p.d, p.l = d, l
	l.refs++
	p.key = d.track(p.destroy)
	return p, nil
}

// ---- render passes ----

func vkLoadOp(o driver.LoadOp) vk.AttachmentLoadOp {
	switch o {
	case driver.LoadClear:
		return vk.AttachmentLoadOpClear
	case driver.LoadDontCare:
		return vk.AttachmentLoadOpDontCare
	}
	return vk.AttachmentLoadOpLoad
}

func vkStoreOp(o driver.StoreOp) vk.AttachmentStoreOp {
	if o == driver.StoreDiscard {
		return vk.AttachmentStoreOpDontCare
	}
	return vk.AttachmentStoreOpStore
}

// vkClearColor encodes a clear color the way the attachment's format class reads it (Vulkan 1.3 VkClearColorValue).
func vkClearColor(f driver.Format, c [4]float64) vk.ClearValue {
	var v vk.ClearValue
	for i := range c {
		switch f.Class() {
		case driver.ClassUint:
			v[i] = uint32(c[i])
		case driver.ClassSint:
			v[i] = uint32(int32(c[i]))
		default:
			v[i] = math.Float32bits(float32(c[i]))
		}
	}
	return v
}

// attachmentView makes the single-subresource view a render pass attaches; d.mu is held. The view covers every aspect
// of the format (Vulkan 1.3 VUID-VkRenderingAttachmentInfo-imageView: depth-stencil attachments name both).
func (d *vkDevice) attachmentView(v driver.TextureView) (vk.ImageView, error) {
	t := v.Texture.(*vkTexture)
	ci := vk.NewImageViewCreateInfo()
	ci.Image = t.img
	ci.ViewType = vk.ImageViewType2D
	ci.Format = t.format
	ci.SubresourceRange = vk.ImageSubresourceRange{AspectMask: t.aspects, BaseMipLevel: v.BaseMip, LevelCount: 1, BaseArrayLayer: v.BaseLayer, LayerCount: 1}
	var iv vk.ImageView
	if r := d.fns.CreateImageView(d.handle, &ci, nil, &iv); r != vk.Success {
		return 0, d.fail("vkCreateImageView", r)
	}
	d.registerHandle(uint64(iv))
	return iv, nil
}

// recordRender records a render pass into the open recording; d.mu is held and d.rec is open. The root has checked
// every handle, range, size and sample count (driver.GraphicsDevice), so nothing here validates caller input again.
//
// Ordering (Vulkan 1.3 7.1): a full barrier opens the pass and another follows it, so the pass sees every earlier
// write and later commands see all of its. Images stay in the general layout throughout (see vkTexture), which is
// valid for attachments (Vulkan 1.3 VUID-VkRenderingAttachmentInfo-imageLayout-00331).
func (d *vkDevice) recordRender(p driver.RenderPass) error {
	cb := d.rec
	d.fullBarrier(cb)
	clear(d.recDst)
	var views []vk.ImageView
	// The views are destroyed once the submission that records the pass has finished.
	v := d.last + 1
	defer func() {
		if len(views) > 0 {
			vs := views
			d.deferred = append(d.deferred, vkDeferred{value: v, free: func() {
				for _, iv := range vs {
					d.fns.DestroyImageView(d.handle, iv, nil)
					d.unregisterHandle(uint64(iv))
				}
			}})
		}
	}()
	mk := func(tv driver.TextureView) (vk.ImageView, error) {
		iv, err := d.attachmentView(tv)
		if err == nil {
			views = append(views, iv)
		}
		return iv, err
	}
	colors := make([]vk.RenderingAttachmentInfo, len(p.Colors))
	for i, c := range p.Colors {
		iv, err := mk(c.View)
		if err != nil {
			return err
		}
		a := vk.NewRenderingAttachmentInfo()
		a.ImageView, a.ImageLayout = iv, vk.ImageLayoutGeneral
		a.LoadOp, a.StoreOp = vkLoadOp(c.Load), vkStoreOp(c.Store)
		t := c.View.Texture.(*vkTexture)
		a.ClearValue = vkClearColor(t.desc.Format, c.Clear)
		if c.Resolve != nil {
			rv, err := mk(*c.Resolve)
			if err != nil {
				return err
			}
			a.ResolveImageView, a.ResolveImageLayout = rv, vk.ImageLayoutGeneral
			// Vulkan 1.3 VUID-VkRenderingAttachmentInfo-imageView-06129: integer formats resolve with sample zero.
			a.ResolveMode = vk.ResolveModeAverageBit
			if t.desc.Format.IsInteger() {
				a.ResolveMode = vk.ResolveModeSampleZeroBit
			}
		}
		colors[i] = a
	}
	ri := vk.NewRenderingInfo()
	ri.RenderArea = vk.Rect2D{Extent: vk.Extent2D{Width: p.Width, Height: p.Height}}
	ri.LayerCount = 1
	ri.ColorAttachmentCount = uint32(len(colors))
	if len(colors) > 0 {
		ri.PColorAttachments = &colors[0]
	}
	var da, sa vk.RenderingAttachmentInfo
	if z := p.Depth; z != nil {
		iv, err := mk(z.View)
		if err != nil {
			return err
		}
		t := z.View.Texture.(*vkTexture)
		da = vk.NewRenderingAttachmentInfo()
		da.ImageView, da.ImageLayout = iv, vk.ImageLayoutGeneral
		da.LoadOp, da.StoreOp = vkLoadOp(z.DepthLoad), vkStoreOp(z.DepthStore)
		da.ClearValue = vk.ClearValue{math.Float32bits(z.ClearDepth)}
		ri.PDepthAttachment = &da
		if t.desc.Format.HasStencil() {
			sa = vk.NewRenderingAttachmentInfo()
			sa.ImageView, sa.ImageLayout = iv, vk.ImageLayoutGeneral
			sa.LoadOp, sa.StoreOp = vkLoadOp(z.StencilLoad), vkStoreOp(z.StencilStore)
			sa.ClearValue = vk.ClearValue{z.ClearStencil}
			ri.PStencilAttachment = &sa
		}
	}
	d.fns.CmdBeginRendering(cb, &ri)
	runtime.KeepAlive(colors)
	runtime.KeepAlive(&da)
	runtime.KeepAlive(&sa)
	var cur *vkGraphicsPipeline
	var offs []uint32
	for i := range p.Draws {
		d.recordDraw(cb, &p.Draws[i], &cur, &offs)
	}
	d.fns.CmdEndRendering(cb)
	d.fullBarrier(cb)
	return nil
}

func (d *vkDevice) recordDraw(cb vk.CommandBuffer, dr *driver.Draw, cur **vkGraphicsPipeline, offs *[]uint32) {
	pl := dr.Pipeline.(*vkGraphicsPipeline)
	if pl != *cur {
		d.fns.CmdBindPipeline(cb, vk.PipelineBindPointGraphics, pl.handle)
		*cur = pl
	}
	// A negative height flips Vulkan's downward clip-space y to the library's upward one (VK_KHR_maintenance1, core in
	// Vulkan 1.1); the top edge of the viewport is Y + Height.
	vp := vk.Viewport{X: dr.Viewport.X, Y: dr.Viewport.Y + dr.Viewport.Height, Width: dr.Viewport.Width, Height: -dr.Viewport.Height,
		MinDepth: dr.Viewport.MinDepth, MaxDepth: dr.Viewport.MaxDepth}
	d.fns.CmdSetViewport(cb, 0, 1, &vp)
	sc := vk.Rect2D{Offset: vk.Offset2D{X: int32(dr.Scissor.X), Y: int32(dr.Scissor.Y)}, Extent: vk.Extent2D{Width: dr.Scissor.Width, Height: dr.Scissor.Height}}
	d.fns.CmdSetScissor(cb, 0, 1, &sc)
	d.fns.CmdSetStencilReference(cb, vk.StencilFaceFrontAndBack, dr.StencilRef)
	d.fns.CmdSetBlendConstants(cb, &dr.BlendConstant[0])
	for _, g := range dr.Groups {
		bg := g.Group.(*vkBindGroup)
		// One offset per dynamic binding in binding order; Vulkan takes one per dynamic descriptor.
		o := (*offs)[:0]
		next := 0
		for _, b := range bg.l.sets[g.Set].bindings {
			if !b.Dynamic {
				continue
			}
			for n := max(b.Count, 1); n > 0; n-- {
				o = append(o, g.Offsets[next])
			}
			next++
		}
		*offs = o
		ds := bg.ds
		var po *uint32
		if len(o) > 0 {
			po = &o[0]
		}
		d.fns.CmdBindDescriptorSets(cb, vk.PipelineBindPointGraphics, pl.l.handle, g.Set, 1, &ds, uint32(len(o)), po)
		runtime.KeepAlive(&ds)
	}
	if len(dr.Push) > 0 {
		d.fns.CmdPushConstants(cb, pl.l.handle, vkAllStages, 0, uint32(len(dr.Push)), unsafe.Pointer(&dr.Push[0]))
		runtime.KeepAlive(dr.Push)
	}
	for i, vb := range dr.VertexBuffers {
		buf := vb.Buffer.(*vkBuffer).buf
		off := vk.DeviceSize(vb.Offset)
		d.fns.CmdBindVertexBuffers(cb, uint32(i), 1, &buf, &off)
	}
	if ix := dr.Index; ix != nil && (dr.Kind == driver.DrawIndexed || dr.Kind == driver.DrawIndexedIndirect) {
		t := vk.IndexTypeUINT16
		if ix.Format == driver.IndexUint32 {
			t = vk.IndexTypeUINT32
		}
		d.fns.CmdBindIndexBuffer(cb, ix.Buffer.(*vkBuffer).buf, vk.DeviceSize(ix.Offset), t)
	}
	switch dr.Kind {
	case driver.DrawDirect:
		d.fns.CmdDraw(cb, dr.Count, dr.Instances, dr.First, dr.FirstInstance)
	case driver.DrawIndexed:
		d.fns.CmdDrawIndexed(cb, dr.Count, dr.Instances, dr.First, dr.BaseVertex, dr.FirstInstance)
	case driver.DrawIndirect, driver.DrawIndexedIndirect:
		size := uint32(driver.DrawIndirectArgsSize)
		if dr.Kind == driver.DrawIndexedIndirect {
			size = driver.DrawIndexedIndirectArgsSize
		}
		stride := dr.Stride
		if stride == 0 {
			stride = size
		}
		buf := dr.Indirect.(*vkBuffer).buf
		draw := d.fns.CmdDrawIndirect
		if dr.Kind == driver.DrawIndexedIndirect {
			draw = d.fns.CmdDrawIndexedIndirect
		}
		if d.caps.MultiDrawIndirect || dr.DrawCount <= 1 {
			draw(cb, buf, vk.DeviceSize(dr.IndirectOffset), dr.DrawCount, stride)
		} else {
			// Vulkan 1.3 VUID-vkCmdDrawIndirect-drawCount-02718: more than one draw needs multiDrawIndirect.
			for n := uint32(0); n < dr.DrawCount; n++ {
				draw(cb, buf, vk.DeviceSize(dr.IndirectOffset)+vk.DeviceSize(n)*vk.DeviceSize(stride), 1, stride)
			}
		}
	}
}
