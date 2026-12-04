//go:build js && wasm

package webgpu

import (
	"math"
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

type graphicsPipeline struct {
	vars  *pipeVariants
	strip bool
}

func (*graphicsPipeline) Close() error { return nil }

var (
	topologyNames = [...]string{"triangle-list", "triangle-strip", "line-list", "line-strip", "point-list"}
	stencilOps    = [...]string{"keep", "zero", "replace", "increment-clamp", "decrement-clamp", "invert", "increment-wrap", "decrement-wrap"}
	blendOps      = [...]string{"add", "subtract", "reverse-subtract", "min", "max"}
	factorNames   = [...]string{"zero", "one", "src", "one-minus-src", "src-alpha", "one-minus-src-alpha", "dst", "one-minus-dst", "dst-alpha",
		"one-minus-dst-alpha", "src-alpha-saturated", "constant", "one-minus-constant", "constant", "one-minus-constant"}
)

func compareName(c driver.CompareFunc) string {
	if c == driver.CompareNone {
		return "always"
	}
	return compareNames[c]
}

func blendComponent(c driver.BlendComponent, color bool) (js.Value, error) {
	for _, f := range []driver.BlendFactor{c.Src, c.Dst} {
		if color && (f == driver.BlendFactorConstantAlpha || f == driver.BlendFactorOneMinusConstantAlpha) {
			return js.Value{}, &driver.UnsupportedError{Capability: driver.CapabilityBlendFactor, Detail: "expected a blend factor WebGPU has; actual the constant alpha as a color factor (WebGPU 10.3.5)"}
		}
	}
	return obj("srcFactor", factorNames[c.Src], "dstFactor", factorNames[c.Dst], "operation", blendOps[c.Op]), nil
}

func stencilFace(f driver.StencilFace, on bool) js.Value {
	if !on {
		return obj("compare", "always", "failOp", "keep", "depthFailOp", "keep", "passOp", "keep")
	}
	return obj("compare", compareName(f.Compare), "failOp", stencilOps[f.FailOp], "depthFailOp", stencilOps[f.DepthFailOp], "passOp", stencilOps[f.PassOp])
}

func (d *device) CreateGraphicsPipeline(desc driver.GraphicsPipelineDesc) (gp driver.GraphicsPipeline, err error) {
	defer catch(&err)
	if e := d.lostErr("CreateGraphicsPipeline"); e != nil {
		return nil, e
	}
	vcode, ventry, err := d.wgslEntry(desc.Vertex.Code, desc.Vertex.Function, desc.Vertex.Entry)
	if err != nil {
		return nil, err
	}
	stages := []stageSrc{{vcode, visVertex}}
	var pcode, pentry string
	if desc.HasPixel {
		pcode, pentry, err = d.wgslEntry(desc.Pixel.Code, desc.Pixel.Function, desc.Pixel.Entry)
		if err != nil {
			return nil, err
		}
		stages = append(stages, stageSrc{pcode, visFragment})
	}
	if desc.Polygon != driver.PolygonFill {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityFillModeNonSolid, Detail: "expected line or point polygon mode; actual WebGPU rasterizes triangles filled only"}
	}
	if desc.DepthClamp && !d.feats["depth-clip-control"] {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityDepthClamp, Detail: "expected depth clamp; actual the adapter lacks depth-clip-control"}
	}
	layout := desc.Layout.(*pipelineLayout)
	var targets []any
	for _, c := range desc.Colors {
		t := map[string]any{"format": formatNames[c.Format], "writeMask": int(c.Mask)}
		if c.Blend != nil {
			col, err := blendComponent(c.Blend.Color, true)
			if err != nil {
				return nil, err
			}
			al, err := blendComponent(c.Blend.Alpha, false)
			if err != nil {
				return nil, err
			}
			t["blend"] = obj("color", col, "alpha", al)
		}
		targets = append(targets, t)
	}
	var vbufs []any
	for _, vb := range desc.VertexBuffers {
		var attrs []any
		for _, a := range vb.Attributes {
			attrs = append(attrs, obj("format", a.Format, "offset", a.Offset, "shaderLocation", a.Location))
		}
		step := "vertex"
		if vb.Step == driver.StepModeInstance {
			step = "instance"
		}
		vbufs = append(vbufs, obj("arrayStride", vb.Stride, "stepMode", step, "attributes", js.ValueOf(attrs)))
	}
	strip := desc.Topology == driver.PrimitiveTriangleStrip || desc.Topology == driver.PrimitiveLineStrip
	vmod := d.dev.Call("createShaderModule", obj("code", vcode, "label", desc.Label+" vertex"))
	var pmod js.Value
	if desc.HasPixel {
		pmod = d.dev.Call("createShaderModule", obj("code", pcode, "label", desc.Label+" pixel"))
	}
	build := func(pl *pipeLayout, stripIndex string) js.Value {
		prim := map[string]any{"topology": topologyNames[desc.Topology], "frontFace": [...]string{"ccw", "cw"}[desc.Front], "cullMode": [...]string{"none", "front", "back"}[desc.Cull]}
		if desc.DepthClamp {
			prim["unclippedDepth"] = true
		}
		if stripIndex != "" {
			prim["stripIndexFormat"] = stripIndex
		}
		pd := map[string]any{
			"label": desc.Label, "layout": pl.js, "primitive": js.ValueOf(prim),
			"vertex":      obj("module", vmod, "entryPoint", ventry, "buffers", js.ValueOf(vbufs)),
			"multisample": obj("count", desc.Samples, "alphaToCoverageEnabled", desc.AlphaToCoverage),
		}
		if desc.HasPixel {
			pd["fragment"] = obj("module", pmod, "entryPoint", pentry, "targets", js.ValueOf(targets))
		}
		if ds := desc.Depth; ds != nil {
			m := map[string]any{"format": formatNames[ds.Format], "depthWriteEnabled": ds.DepthWrite, "depthCompare": compareName(ds.DepthCompare),
				"depthBias": int(math.Round(float64(desc.Bias.Constant))), "depthBiasSlopeScale": desc.Bias.Slope, "depthBiasClamp": desc.Bias.Clamp}
			if ds.Format.HasStencil() {
				m["stencilFront"], m["stencilBack"] = stencilFace(ds.Front, ds.StencilTest), stencilFace(ds.Back, ds.StencilTest)
				m["stencilReadMask"] = int(ds.StencilReadMask)
				if ds.StencilTest {
					m["stencilWriteMask"] = int(ds.StencilWriteMask)
				} else {
					m["stencilWriteMask"] = 0
				}
			}
			pd["depthStencil"] = js.ValueOf(m)
		}
		return d.dev.Call("createRenderPipeline", js.ValueOf(pd))
	}
	vars, err := newVariants(func(adj *adjust, stripIndex string) (js.Value, *pipeLayout, error) {
		pl, err := d.buildLayout(layout, stages, adj)
		if err != nil {
			return js.Value{}, nil, err
		}
		var pipe js.Value
		msg, err := d.scope("validation", func() { pipe = build(pl, stripIndex) })
		if err != nil {
			return js.Value{}, nil, err
		}
		if msg != "" {
			return js.Value{}, nil, &driver.InvalidError{Arg: "shader", Msg: msg}
		}
		return pipe, pl, nil
	})
	if err != nil {
		return nil, err
	}
	return &graphicsPipeline{vars: vars, strip: strip}, nil
}

func loadOp(l driver.LoadOp) string {
	switch l {
	case driver.LoadKeep:
		return "load"
	}
	return "clear"
}

func storeOp(s driver.StoreOp) string {
	if s == driver.StoreDiscard {
		return "discard"
	}
	return "store"
}

func (d *device) encodeRenderPass(enc js.Value, p driver.RenderPass) error {
	var colors []any
	for _, c := range p.Colors {
		a := map[string]any{"view": d.attachmentView(c.View), "loadOp": loadOp(c.Load), "storeOp": storeOp(c.Store),
			"clearValue": arr(c.Clear[0], c.Clear[1], c.Clear[2], c.Clear[3])}
		if c.Resolve != nil {
			a["resolveTarget"] = d.attachmentView(*c.Resolve)
		}
		colors = append(colors, a)
	}
	pd := map[string]any{"colorAttachments": js.ValueOf(colors)}
	if da := p.Depth; da != nil {
		m := map[string]any{"view": d.attachmentView(da.View), "depthLoadOp": loadOp(da.DepthLoad), "depthStoreOp": storeOp(da.DepthStore), "depthClearValue": da.ClearDepth}
		if da.View.Texture.(*texture).desc.Format.HasStencil() {
			m["stencilLoadOp"], m["stencilStoreOp"], m["stencilClearValue"] = loadOp(da.StencilLoad), storeOp(da.StencilStore), da.ClearStencil
		}
		pd["depthStencilAttachment"] = js.ValueOf(m)
	}
	pass := enc.Call("beginRenderPass", js.ValueOf(pd))
	for i := range p.Draws {
		if err := d.encodeDraw(pass, &p.Draws[i]); err != nil {
			pass.Call("end")
			return err
		}
	}
	pass.Call("end")
	return nil
}

func (d *device) encodeDraw(pass js.Value, dr *driver.Draw) error {
	gp := dr.Pipeline.(*graphicsPipeline)
	strip := ""
	if gp.strip && dr.Index != nil {
		strip = [...]string{"uint16", "uint32"}[dr.Index.Format]
	}
	v, err := gp.vars.pick(d, dr.Groups, strip)
	if err != nil {
		return err
	}
	pass.Call("setPipeline", v.js)
	if err := d.bindState(pass, v.pl, dr.Groups, dr.Push); err != nil {
		return err
	}
	for i, vb := range dr.VertexBuffers {
		if vb.Buffer == nil {
			continue
		}
		b := vb.Buffer.(*buffer)
		size := roundUp(vb.Size, 4)
		if vb.Offset+size > b.gpu {
			size = b.gpu - vb.Offset
		}
		pass.Call("setVertexBuffer", i, b.js, float64(vb.Offset), float64(size))
	}
	if ix := dr.Index; ix != nil {
		b := ix.Buffer.(*buffer)
		size := roundUp(ix.Size, 4)
		if ix.Offset+size > b.gpu {
			size = b.gpu - ix.Offset
		}
		pass.Call("setIndexBuffer", b.js, [...]string{"uint16", "uint32"}[ix.Format], float64(ix.Offset), float64(size))
	}
	vp := dr.Viewport
	pass.Call("setViewport", vp.X, vp.Y, vp.Width, vp.Height, vp.MinDepth, vp.MaxDepth)
	s := dr.Scissor
	pass.Call("setScissorRect", s.X, s.Y, s.Width, s.Height)
	pass.Call("setStencilReference", dr.StencilRef)
	pass.Call("setBlendConstant", arr(dr.BlendConstant[0], dr.BlendConstant[1], dr.BlendConstant[2], dr.BlendConstant[3]))
	switch dr.Kind {
	case driver.DrawDirect:
		pass.Call("draw", dr.Count, dr.Instances, dr.First, dr.FirstInstance)
	case driver.DrawIndexed:
		pass.Call("drawIndexed", dr.Count, dr.Instances, dr.First, dr.BaseVertex, dr.FirstInstance)
	case driver.DrawIndirect, driver.DrawIndexedIndirect:
		size := uint64(driver.DrawIndirectArgsSize)
		method := "drawIndirect"
		if dr.Kind == driver.DrawIndexedIndirect {
			size, method = driver.DrawIndexedIndirectArgsSize, "drawIndexedIndirect"
		}
		stride := uint64(dr.Stride)
		if stride == 0 {
			stride = size
		}
		b := dr.Indirect.(*buffer)
		for i := uint32(0); i < dr.DrawCount; i++ {
			pass.Call(method, b.js, float64(dr.IndirectOffset+uint64(i)*stride))
		}
	}
	return nil
}
