//go:build js && wasm

package webgpu

import (
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

// Mip generation draws each level from the one above with a linear filter: a full-screen triangle samples the previous
// level at the texel centres of the next (Vulkan 1.3 16.6 linear filtering with clamped edges), and the format rounds
// the result when it is stored.

const mipWGSL = `
@group(0) @binding(0) var src: texture_2d<f32>;
@group(0) @binding(1) var smp: sampler;
struct VO { @builtin(position) pos: vec4<f32>, @location(0) uv: vec2<f32> };
@vertex fn vs(@builtin(vertex_index) i: u32) -> VO {
  var p = array<vec2<f32>, 3>(vec2<f32>(-1.0, -1.0), vec2<f32>(3.0, -1.0), vec2<f32>(-1.0, 3.0));
  var o: VO;
  o.pos = vec4<f32>(p[i], 0.0, 1.0);
  o.uv = vec2<f32>((p[i].x + 1.0) * 0.5, (1.0 - p[i].y) * 0.5);
  return o;
}
@fragment fn fs(i: VO) -> @location(0) vec4<f32> { return textureSampleLevel(src, smp, i.uv, 0.0); }
`

type mipGen struct {
	bgl, layout, module, sampler js.Value
	pipes                        map[driver.Format]js.Value
}

func (d *device) mipGen() *mipGen {
	if d.mips != nil {
		return d.mips
	}
	bgl := d.dev.Call("createBindGroupLayout", obj("entries", arr(
		obj("binding", 0, "visibility", visFragment, "texture", obj("sampleType", "float", "viewDimension", "2d")),
		obj("binding", 1, "visibility", visFragment, "sampler", obj("type", "filtering")),
	)))
	d.mips = &mipGen{
		bgl: bgl, layout: d.dev.Call("createPipelineLayout", obj("bindGroupLayouts", arr(bgl))),
		module:  d.dev.Call("createShaderModule", obj("code", mipWGSL)),
		sampler: d.dev.Call("createSampler", obj("magFilter", "linear", "minFilter", "linear")),
		pipes:   map[driver.Format]js.Value{},
	}
	return d.mips
}

func (d *device) generateMips(enc js.Value, t *texture, temps *[]js.Value) error {
	if t.desc.Dimension == driver.Dimension1D {
		return &driver.UnsupportedError{Capability: driver.CapabilityGenerateMips, Detail: "expected a 2-D, cube or 3-D texture; actual " + t.desc.Dimension.String()}
	}
	f := t.desc.Format
	if (f == driver.FormatR32Float || f == driver.FormatRg32Float || f == driver.FormatRgba32Float) && !d.feats["float32-filterable"] {
		return &driver.UnsupportedError{Capability: driver.CapabilityGenerateMips, Detail: "expected " + "linear filtering of " + f.String() + "; actual the adapter lacks float32-filterable"}
	}
	if t.desc.Dimension == driver.Dimension3D {
		d.generateMips3D(enc, t)
		return nil
	}
	m := d.mipGen()
	pipe, ok := m.pipes[f]
	if !ok {
		pipe = d.dev.Call("createRenderPipeline", obj("layout", m.layout,
			"vertex", obj("module", m.module, "entryPoint", "vs"),
			"fragment", obj("module", m.module, "entryPoint", "fs", "targets", arr(obj("format", formatNames[f])))))
		m.pipes[f] = pipe
	}
	for layer := uint32(0); layer < t.desc.Layers; layer++ {
		for mip := uint32(1); mip < t.desc.Mips; mip++ {
			src := t.view(driver.TextureView{BaseMip: mip - 1, MipCount: 1, BaseLayer: layer, LayerCount: 1}, "2d", "all")
			dst := t.view(driver.TextureView{BaseMip: mip, MipCount: 1, BaseLayer: layer, LayerCount: 1}, "2d", "all")
			bg := d.dev.Call("createBindGroup", obj("layout", m.bgl, "entries", arr(
				obj("binding", 0, "resource", src), obj("binding", 1, "resource", m.sampler))))
			pass := enc.Call("beginRenderPass", obj("colorAttachments", arr(obj("view", dst, "loadOp", "clear", "storeOp", "store", "clearValue", arr(0, 0, 0, 0)))))
			pass.Call("setPipeline", pipe)
			pass.Call("setBindGroup", 0, bg)
			pass.Call("draw", 3)
			pass.Call("end")
		}
	}
	return nil
}

// The 3-D form draws one slice at a time (the slice is the instance index) and samples at the centre of the slice.
const mip3DWGSL = `
@group(0) @binding(0) var src: texture_3d<f32>;
@group(0) @binding(1) var smp: sampler;
struct VO { @builtin(position) pos: vec4<f32>, @location(0) uv: vec2<f32>, @location(1) @interpolate(flat) slice: u32 };
@vertex fn vs(@builtin(vertex_index) i: u32, @builtin(instance_index) s: u32) -> VO {
  var p = array<vec2<f32>, 3>(vec2<f32>(-1.0, -1.0), vec2<f32>(3.0, -1.0), vec2<f32>(-1.0, 3.0));
  var o: VO;
  o.pos = vec4<f32>(p[i], 0.0, 1.0);
  o.uv = vec2<f32>((p[i].x + 1.0) * 0.5, (1.0 - p[i].y) * 0.5);
  o.slice = s;
  return o;
}
@fragment fn fs(i: VO) -> @location(0) vec4<f32> {
  let dd = max(textureDimensions(src).z / 2u, 1u);
  return textureSampleLevel(src, smp, vec3<f32>(i.uv, (f32(i.slice) + 0.5) / f32(dd)), 0.0);
}
`

func (d *device) generateMips3D(enc js.Value, t *texture) {
	if d.mips3 == nil {
		bgl := d.dev.Call("createBindGroupLayout", obj("entries", arr(
			obj("binding", 0, "visibility", visFragment, "texture", obj("sampleType", "float", "viewDimension", "3d")),
			obj("binding", 1, "visibility", visFragment, "sampler", obj("type", "filtering")),
		)))
		d.mips3 = &mipGen{
			bgl: bgl, layout: d.dev.Call("createPipelineLayout", obj("bindGroupLayouts", arr(bgl))),
			module:  d.dev.Call("createShaderModule", obj("code", mip3DWGSL)),
			sampler: d.dev.Call("createSampler", obj("magFilter", "linear", "minFilter", "linear")),
			pipes:   map[driver.Format]js.Value{},
		}
	}
	m := d.mips3
	f := t.desc.Format
	pipe, ok := m.pipes[f]
	if !ok {
		pipe = d.dev.Call("createRenderPipeline", obj("layout", m.layout,
			"vertex", obj("module", m.module, "entryPoint", "vs"),
			"fragment", obj("module", m.module, "entryPoint", "fs", "targets", arr(obj("format", formatNames[f])))))
		m.pipes[f] = pipe
	}
	depth := t.desc.Depth
	for mip := uint32(1); mip < t.desc.Mips; mip++ {
		depth = max(depth/2, 1)
		src := t.view(driver.TextureView{BaseMip: mip - 1, MipCount: 1, LayerCount: 1}, "3d", "all")
		dst := t.view(driver.TextureView{BaseMip: mip, MipCount: 1, LayerCount: 1}, "3d", "all")
		bg := d.dev.Call("createBindGroup", obj("layout", m.bgl, "entries", arr(obj("binding", 0, "resource", src), obj("binding", 1, "resource", m.sampler))))
		for z := uint32(0); z < depth; z++ {
			pass := enc.Call("beginRenderPass", obj("colorAttachments", arr(obj("view", dst, "depthSlice", z, "loadOp", "clear", "storeOp", "store", "clearValue", arr(0, 0, 0, 0)))))
			pass.Call("setPipeline", pipe)
			pass.Call("setBindGroup", 0, bg)
			pass.Call("draw", 3, 1, 0, z)
			pass.Call("end")
		}
	}
}
