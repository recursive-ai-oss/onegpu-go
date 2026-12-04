//go:build js && wasm

package webgpu

import (
	"fmt"
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

// GPUTextureUsage flags (WebGPU 6.1).
const (
	texCopySrc = 1
	texCopyDst = 2
	texSampled = 4
	texStorage = 8
	texRender  = 16
)

var formatNames = [driver.FormatCount]string{
	driver.FormatR8Unorm: "r8unorm", driver.FormatRg8Unorm: "rg8unorm", driver.FormatRgba8Unorm: "rgba8unorm", driver.FormatRgba8UnormSrgb: "rgba8unorm-srgb",
	driver.FormatBgra8Unorm: "bgra8unorm", driver.FormatBgra8UnormSrgb: "bgra8unorm-srgb", driver.FormatR16Float: "r16float", driver.FormatRg16Float: "rg16float",
	driver.FormatRgba16Float: "rgba16float", driver.FormatR32Float: "r32float", driver.FormatRg32Float: "rg32float", driver.FormatRgba32Float: "rgba32float",
	driver.FormatR32Uint: "r32uint", driver.FormatRg11B10Float: "rg11b10ufloat", driver.FormatRgb10A2Unorm: "rgb10a2unorm", driver.FormatDepth16Unorm: "depth16unorm",
	driver.FormatDepth32Float: "depth32float", driver.FormatDepth32FloatStencil8: "depth32float-stencil8", driver.FormatR8Uint: "r8uint", driver.FormatR16Uint: "r16uint",
	driver.FormatRgba8Uint: "rgba8uint", driver.FormatRg32Uint: "rg32uint", driver.FormatRgba32Uint: "rgba32uint", driver.FormatR32Sint: "r32sint",
}

type texture struct {
	dev        *device
	js         js.Value
	desc       driver.TextureDesc
	views      map[string]js.Value
	owned      bool // false for a swapchain image
	viewFormat string
}

func (t *texture) Close() error {
	if t.owned {
		t.owned = false
		t.js.Call("destroy")
	}
	return nil
}

func (d *device) CreateTexture(desc driver.TextureDesc) (tx driver.Texture, err error) {
	defer catch(&err)
	if e := d.lostErr("CreateTexture"); e != nil {
		return nil, e
	}
	if desc.Format == driver.FormatDepth32FloatStencil8 && !d.feats["depth32float-stencil8"] {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityFormat, Detail: "expected Depth32FloatStencil8; actual the adapter lacks the depth32float-stencil8 feature"}
	}
	usage := texCopySrc | texCopyDst
	for _, m := range [...]struct {
		u driver.TextureUsage
		f int
	}{{driver.TextureSampled, texSampled}, {driver.TextureStorage, texStorage}, {driver.TextureRenderTarget, texRender}} {
		if desc.Usage&m.u != 0 {
			usage |= m.f
		}
	}
	dim, layers := "2d", desc.Layers
	switch desc.Dimension {
	case driver.Dimension1D:
		dim = "1d"
	case driver.Dimension3D:
		dim, layers = "3d", desc.Depth
	}
	if desc.Dimension == driver.Dimension1D {
		layers = 1
	}
	if desc.Mips > 1 && desc.Samples == 1 && !desc.Format.IsDepth() && !desc.Format.IsInteger() && desc.Format != driver.FormatRg11B10Float {
		usage |= texSampled | texRender // mip generation draws each level from the one above
	}
	jd := obj("size", obj("width", desc.Width, "height", desc.Height, "depthOrArrayLayers", layers), "mipLevelCount", desc.Mips,
		"sampleCount", desc.Samples, "dimension", dim, "format", formatNames[desc.Format], "usage", usage, "label", desc.Label)
	var jt js.Value
	msg, err := d.scope("validation", func() { jt = d.dev.Call("createTexture", jd) })
	if err != nil {
		return nil, err
	}
	if msg != "" {
		return nil, &driver.InvalidError{Arg: "texture", Msg: msg}
	}
	return &texture{dev: d, js: jt, desc: desc, views: map[string]js.Value{}, owned: true}, nil
}

type sampler struct{ js js.Value }

func (*sampler) Close() error { return nil }

var compareNames = [...]string{driver.CompareNever: "never", driver.CompareLess: "less", driver.CompareEqual: "equal", driver.CompareLessEqual: "less-equal",
	driver.CompareGreater: "greater", driver.CompareNotEqual: "not-equal", driver.CompareGreaterEqual: "greater-equal", driver.CompareAlways: "always"}

func (d *device) CreateSampler(desc driver.SamplerDesc) (s driver.Sampler, err error) {
	defer catch(&err)
	addr := func(a driver.AddressMode) string { return [...]string{"clamp-to-edge", "repeat", "mirror-repeat"}[a] }
	filt := func(f driver.FilterMode) string { return [...]string{"nearest", "linear"}[f] }
	m := map[string]any{
		"addressModeU": addr(desc.AddressU), "addressModeV": addr(desc.AddressV), "addressModeW": addr(desc.AddressW),
		"magFilter": filt(desc.Mag), "minFilter": filt(desc.Min), "mipmapFilter": filt(desc.Mip),
		"lodMinClamp": desc.MinLod, "lodMaxClamp": desc.MaxLod, "label": desc.Label,
	}
	if desc.Compare != driver.CompareNone {
		m["compare"] = compareNames[desc.Compare]
	}
	// maxAnisotropy above 1 needs linear filters everywhere (WebGPU 6.3).
	if desc.MaxAnisotropy > 1 && desc.Mag == driver.FilterLinear && desc.Min == driver.FilterLinear && desc.Mip == driver.FilterLinear {
		m["maxAnisotropy"] = int(desc.MaxAnisotropy)
	}
	return &sampler{js: d.dev.Call("createSampler", js.ValueOf(m))}, nil
}

var viewDims = [...]string{driver.ViewAuto: "2d", driver.View1D: "1d", driver.View2D: "2d", driver.View2DArray: "2d-array", driver.ViewCube: "cube", driver.ViewCubeArray: "cube-array", driver.View3D: "3d"}

// viewFor returns the GPUTextureView a layout entry needs: the layout's dimension, and the depth or stencil aspect of a
// combined format.
func (d *device) viewFor(v driver.TextureView, ti texInfo) js.Value {
	t := v.Texture.(*texture)
	dim := ti.dim
	if dim == "" {
		dim = viewDims[v.Kind]
	}
	aspect := "all"
	if t.desc.Format.HasStencil() {
		aspect = "depth-only"
		if ti.sampleType == "uint" {
			aspect = "stencil-only"
		}
	}
	return t.view(v, dim, aspect)
}

func (t *texture) view(v driver.TextureView, dim, aspect string) js.Value {
	key := fmt.Sprint(dim, aspect, v.BaseMip, v.MipCount, v.BaseLayer, v.LayerCount)
	if jv, ok := t.views[key]; ok {
		return jv
	}
	m := map[string]any{"dimension": dim, "baseMipLevel": v.BaseMip, "mipLevelCount": v.MipCount, "aspect": aspect}
	if t.viewFormat != "" {
		m["format"] = t.viewFormat // a swapchain image seen in its sRGB form
	}
	switch dim {
	case "2d", "1d":
		m["baseArrayLayer"], m["arrayLayerCount"] = v.BaseLayer, 1
	case "3d":
	default:
		m["baseArrayLayer"], m["arrayLayerCount"] = v.BaseLayer, v.LayerCount
	}
	jv := t.js.Call("createView", js.ValueOf(m))
	t.views[key] = jv
	return jv
}

// attachmentView is the view a render pass draws into: one level of one layer.
func (d *device) attachmentView(v driver.TextureView) js.Value {
	t := v.Texture.(*texture)
	return t.view(driver.TextureView{BaseMip: v.BaseMip, MipCount: 1, BaseLayer: v.BaseLayer, LayerCount: 1}, "2d", "all")
}

// copy geometry of a region: the origin and size WebGPU wants.
func regionGeom(t *texture, r driver.TextureRegion) (origin, size js.Value) {
	if t.desc.Dimension == driver.Dimension3D {
		return obj("x", r.X, "y", r.Y, "z", r.Z), obj("width", r.Width, "height", r.Height, "depthOrArrayLayers", r.Depth)
	}
	return obj("x", r.X, "y", r.Y, "z", r.Layer), obj("width", r.Width, "height", r.Height, "depthOrArrayLayers", 1)
}

func (d *device) WriteTexture(dst driver.Texture, r driver.TextureRegion, data []byte) (err error) {
	defer catch(&err)
	if e := d.lostErr("WriteTexture"); e != nil {
		return e
	}
	t := dst.(*texture)
	if t.desc.Format == driver.FormatDepth32Float || t.desc.Format == driver.FormatDepth32FloatStencil8 {
		return &driver.UnsupportedError{Capability: driver.CapabilityDepthCopy, Detail: "expected a copy into the depth aspect; actual WebGPU copies into depth32float only from textures of the same format (26.1.2.2)"}
	}
	bpt := uint64(t.desc.Format.BytesPerTexel())
	origin, size := regionGeom(t, r)
	rows := uint64(r.Height)
	d.queue.Call("writeTexture", obj("texture", t.js, "mipLevel", r.Mip, "origin", origin), toJSBytes(data),
		obj("offset", 0, "bytesPerRow", float64(uint64(r.Width)*bpt), "rowsPerImage", float64(rows)), size)
	return nil
}

func (d *device) ReadTexture(src driver.Texture, r driver.TextureRegion, into []byte) (pp driver.Pending, err error) {
	defer catch(&err)
	if e := d.lostErr("ReadTexture"); e != nil {
		return nil, e
	}
	t := src.(*texture)
	slices := uint64(1)
	if t.desc.Dimension == driver.Dimension3D {
		slices = uint64(r.Depth)
	}
	h := uint64(r.Height)
	type part struct {
		aspect string
		bpt    uint64
		stage  js.Value
		pitch  uint64
	}
	var parts []part
	if t.desc.Format == driver.FormatDepth32FloatStencil8 {
		parts = []part{{aspect: "depth-only", bpt: 4}, {aspect: "stencil-only", bpt: 1}}
	} else {
		parts = []part{{aspect: "all", bpt: uint64(t.desc.Format.BytesPerTexel())}}
	}
	origin, size := regionGeom(t, r)
	enc := d.dev.Call("createCommandEncoder")
	for i := range parts {
		p := &parts[i]
		p.pitch = roundUp(uint64(r.Width)*p.bpt, 256)
		p.stage = d.dev.Call("createBuffer", obj("size", float64(p.pitch*h*slices), "usage", bufMapRead|bufCopyDst))
		enc.Call("copyTextureToBuffer", obj("texture", t.js, "mipLevel", r.Mip, "origin", origin, "aspect", p.aspect),
			obj("buffer", p.stage, "offset", 0, "bytesPerRow", float64(p.pitch), "rowsPerImage", float64(h)), size)
	}
	d.queue.Call("submit", arr(enc.Call("finish")))
	var maps []js.Value
	for _, p := range parts {
		maps = append(maps, p.stage.Call("mapAsync", 1))
	}
	pend := &readPending{done: make(chan struct{})}
	w := uint64(r.Width)
	d.reads.Add(1)
	go func() {
		defer d.reads.Done()
		defer close(pend.done)
		for _, m := range maps {
			if _, err := awaitBG(m); err != nil {
				pend.err = d.readFailed(err)
				return
			}
		}
		func() {
			defer catch(&pend.err)
			rows := h * slices
			for pi, p := range parts {
				mapped := p.stage.Call("getMappedRange")
				buf := make([]byte, p.pitch*rows)
				js.CopyBytesToGo(buf, uint8Array.New(mapped))
				for row := uint64(0); row < rows; row++ {
					src := buf[row*p.pitch : row*p.pitch+w*p.bpt]
					if len(parts) == 1 {
						copy(into[row*w*p.bpt:], src)
						continue
					}
					for x := uint64(0); x < w; x++ { // depth then stencil into the 8-byte texel
						o := (row*w + x) * 8
						if pi == 0 {
							copy(into[o:o+4], src[x*4:x*4+4])
						} else {
							into[o+4] = src[x]
						}
					}
				}
				p.stage.Call("unmap")
				p.stage.Call("destroy")
			}
		}()
	}()
	return pend, nil
}

// encodeTextureCommand records the texture copy commands.
func (d *device) encodeTextureCommand(enc js.Value, c driver.Command, temps *[]js.Value) error {
	switch c := c.(type) {
	case driver.CopyBufferToTexture:
		return d.copyBufferToTexture(enc, c, temps)
	case driver.CopyTextureToBuffer:
		return d.copyTextureToBuffer(enc, c, temps)
	case driver.CopyTexture:
		s, t := c.Src.(*texture), c.Dst.(*texture)
		for _, r := range c.Regions {
			so, ss := regionGeom(s, r.Src)
			do, _ := regionGeom(t, r.Dst)
			enc.Call("copyTextureToTexture", obj("texture", s.js, "mipLevel", r.Src.Mip, "origin", so), obj("texture", t.js, "mipLevel", r.Dst.Mip, "origin", do), ss)
		}
		return nil
	case driver.GenerateMips:
		return d.generateMips(enc, c.Texture.(*texture), temps)
	}
	return &driver.UnsupportedError{Capability: driver.CapabilityCommand, Detail: "expected a known command; actual " + fmt.Sprintf("%T", c)}
}
