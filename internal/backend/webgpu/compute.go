//go:build js && wasm

package webgpu

import (
	"fmt"
	"sort"
	"strings"
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

type pipelineLayout struct {
	desc driver.PipelineLayoutDesc
}

func (*pipelineLayout) Close() error { return nil }

func (d *device) CreatePipelineLayout(desc driver.PipelineLayoutDesc) (driver.PipelineLayout, error) {
	for _, b := range desc.Bindings {
		if b.Count > 1 {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityBindingArrays, Detail: "expected one resource per binding; actual " + fmt.Sprintf("set %d binding %d has %d (WebGPU has no binding arrays)", b.Set, b.Binding, b.Count)}
		}
	}
	desc.Bindings = append([]driver.Binding(nil), desc.Bindings...)
	return &pipelineLayout{desc: desc}, nil
}

// pipeLayout is the GPUPipelineLayout of one pipeline and what the backend needs to bind to it.
type pipeLayout struct {
	js       js.Value
	groups   []*bgl
	src      *pipelineLayout
	pushSet  int // -1 for none
	pushBind uint32
	pushSize uint64 // bytes the push binding covers
}

type stageSrc struct {
	code string
	vis  int
}

// adjust changes the layout types that depend on what is bound, which the shader's text cannot say: a depth or 32-bit
// float texture read as texture_2d<f32> is "unfilterable-float" (WebGPU 6.1), and a sampler used with such a texture must
// be "non-filtering".
type adjust struct {
	unfilterable map[[2]uint32]bool
	nonFiltering bool
	key          string
}

// variant is a pipeline made for one adjust.
type variant struct {
	js js.Value
	pl *pipeLayout
}

// pipeVariants makes and caches the variants of one pipeline. The first one (no adjustments) is made when the pipeline is
// created, so shader errors are reported there.
type pipeVariants struct {
	mk    func(adj *adjust, strip string) (js.Value, *pipeLayout, error)
	cache map[string]*variant
	base  *variant
}

func newVariants(mk func(adj *adjust, strip string) (js.Value, *pipeLayout, error)) (*pipeVariants, error) {
	v := &pipeVariants{mk: mk, cache: map[string]*variant{}}
	j, pl, err := mk(nil, "")
	if err != nil {
		return nil, err
	}
	v.base = &variant{js: j, pl: pl}
	v.cache[""] = v.base
	return v, nil
}

// pick returns the variant for what the bind groups hold; strip is the index format of an indexed strip draw ("" otherwise).
func (v *pipeVariants) pick(d *device, groups []driver.BoundGroup, strip string) (*variant, error) {
	var adj *adjust
	for set, b := range v.base.pl.groups {
		for _, e := range b.entries {
			if e.kind != driver.BindingSampledTexture || e.tex.sampleType != "float" {
				continue
			}
			for i := range groups {
				if groups[i].Set != uint32(set) {
					continue
				}
				u := groups[i].Group.(*bindGroup).entry(e.binding)
				if u == nil || len(u.Textures) == 0 {
					continue
				}
				f := u.Textures[0].Texture.(*texture).desc.Format
				if f.IsDepth() || ((f == driver.FormatR32Float || f == driver.FormatRg32Float || f == driver.FormatRgba32Float) && !d.feats["float32-filterable"]) {
					if adj == nil {
						adj = &adjust{unfilterable: map[[2]uint32]bool{}, nonFiltering: true}
					}
					adj.unfilterable[[2]uint32{uint32(set), e.binding}] = true
				}
			}
		}
	}
	key := ""
	if adj != nil {
		var ks []string
		for k := range adj.unfilterable {
			ks = append(ks, fmt.Sprint(k))
		}
		sort.Strings(ks)
		key = strings.Join(ks, ",")
		adj.key = key
	}
	key += "|" + strip
	if c, ok := v.cache[key]; ok {
		return c, nil
	}
	j, pl, err := v.mk(adj, strip)
	if err != nil {
		return nil, err
	}
	c := &variant{js: j, pl: pl}
	v.cache[key] = c
	return c, nil
}

func (d *device) getBGL(entries []bglEntry) (*bgl, error) {
	var kb strings.Builder
	for _, e := range entries {
		fmt.Fprintf(&kb, "%d/%d/%t/%+v/%t/%d;", e.binding, e.kind, e.dynamic, e.tex, e.push, e.vis)
	}
	key := kb.String()
	if b, ok := d.bgls[key]; ok {
		return b, nil
	}
	list := make([]any, 0, len(entries))
	push := -1
	for i, e := range entries {
		ent := map[string]any{"binding": e.binding, "visibility": e.vis}
		switch e.kind {
		case driver.BindingConstantBuffer:
			ent["buffer"] = obj("type", "uniform", "hasDynamicOffset", e.dynamic)
		case driver.BindingReadOnlyStorageBuffer:
			ent["buffer"] = obj("type", "read-only-storage", "hasDynamicOffset", e.dynamic)
		case driver.BindingStorageBuffer:
			ent["buffer"] = obj("type", "storage", "hasDynamicOffset", e.dynamic)
		case driver.BindingSampler:
			t := "filtering"
			if e.tex.comparison {
				t = "comparison"
			} else if e.tex.nonFiltering {
				t = "non-filtering"
			}
			ent["sampler"] = obj("type", t)
		case driver.BindingSampledTexture:
			ent["texture"] = obj("sampleType", e.tex.sampleType, "viewDimension", e.tex.dim, "multisampled", e.tex.multi)
		case driver.BindingStorageTexture:
			ent["storageTexture"] = obj("access", e.tex.access, "format", e.tex.format, "viewDimension", e.tex.dim)
		}
		if e.push {
			push = i
		}
		list = append(list, ent)
	}
	var out js.Value
	var err error
	func() {
		defer catch(&err)
		out = d.dev.Call("createBindGroupLayout", obj("entries", js.ValueOf(list)))
	}()
	if err != nil {
		return nil, err
	}
	b := &bgl{js: out, key: key, entries: entries, push: push}
	d.bgls[key] = b
	return b, nil
}

// buildLayout makes the pipeline layout for shaders (one per stage) against a driver layout.
func (d *device) buildLayout(l *pipelineLayout, stages []stageSrc, adj *adjust) (*pipeLayout, error) {
	type slot struct{ g, b uint32 }
	decls := map[slot]wgDecl{}
	srcOf := map[slot]string{}
	var order []slot
	maxG := -1
	for _, st := range stages {
		for _, dc := range scanWGSL(st.code, st.vis) {
			s := slot{dc.group, dc.binding}
			if old, ok := decls[s]; ok {
				old.vis |= dc.vis
				if dc.access == "read_write" {
					old.access = dc.access
				}
				decls[s] = old
				continue
			}
			decls[s] = dc
			srcOf[s] = st.code
			order = append(order, s)
			if int(dc.group) > maxG {
				maxG = int(dc.group)
			}
		}
	}
	sort.Slice(order, func(i, j int) bool {
		if order[i].g != order[j].g {
			return order[i].g < order[j].g
		}
		return order[i].b < order[j].b
	})
	pl := &pipeLayout{src: l, pushSet: -1, pushSize: roundUp(uint64(l.desc.PushSize), 16)}
	perGroup := make([][]bglEntry, maxG+1)
	for _, s := range order {
		dc := decls[s]
		var lb *driver.Binding
		for i := range l.desc.Bindings {
			if l.desc.Bindings[i].Set == s.g && l.desc.Bindings[i].Binding == s.b {
				lb = &l.desc.Bindings[i]
			}
		}
		e := bglEntry{binding: s.b, vis: dc.vis}
		if lb == nil {
			// A uniform the layout does not know is the push-constant block (oneshader's WGSL backend declares it at the
			// highest group, one binding past the highest one there).
			if dc.space != "uniform" || l.desc.PushSize == 0 {
				return nil, &driver.InvalidError{Arg: "layout", Msg: fmt.Sprintf("has no binding at set %d binding %d, which the shader declares (%s)", s.g, s.b, dc.name)}
			}
			e.kind, e.push, e.dynamic = driver.BindingConstantBuffer, true, true
			pl.pushSet, pl.pushBind = int(s.g), s.b
			perGroup[s.g] = append(perGroup[s.g], e)
			continue
		}
		e.dynamic = lb.Dynamic
		switch {
		case strings.HasPrefix(dc.typ, "binding_array"):
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityBindingArrays, Detail: "expected no binding arrays; actual " + dc.name + " is " + dc.typ}
		case dc.space == "uniform":
			e.kind = driver.BindingConstantBuffer
		case dc.space == "storage":
			e.kind = driver.BindingStorageBuffer
			if dc.access == "read" {
				e.kind = driver.BindingReadOnlyStorageBuffer
			}
		default:
			ti, ok := parseTexType(dc.typ)
			if !ok {
				return nil, &driver.InvalidError{Arg: "shader", Msg: "declares " + dc.name + " with a type the backend cannot lay out: " + dc.typ}
			}
			switch ti.kind {
			case "sampler":
				e.kind = driver.BindingSampler
			case "storage":
				e.kind = driver.BindingStorageTexture
			default:
				e.kind = driver.BindingSampledTexture
				if ti.sampleType == "float" && (!samplesTexture(srcOf[s], dc.name) || (adj != nil && adj.unfilterable[[2]uint32{s.g, s.b}])) {
					ti.sampleType = "unfilterable-float"
				}
			}
			if ti.kind == "sampler" && !ti.comparison && adj != nil && adj.nonFiltering {
				ti.nonFiltering = true
			}
			e.tex = ti
		}
		perGroup[s.g] = append(perGroup[s.g], e)
	}
	var jl []any
	for g := range perGroup {
		b, err := d.getBGL(perGroup[g])
		if err != nil {
			return nil, err
		}
		pl.groups = append(pl.groups, b)
		jl = append(jl, b.js)
	}
	var err error
	func() {
		defer catch(&err)
		pl.js = d.dev.Call("createPipelineLayout", obj("bindGroupLayouts", js.ValueOf(jl)))
	}()
	return pl, err
}

type computePipeline struct {
	vars *pipeVariants
}

func (*computePipeline) ReportedWorkgroupMemoryBytes() uint32 { return 0 }
func (*computePipeline) Close() error                         { return nil }

func (d *device) wgslEntry(code [driver.NumCodeTargets][]byte, fn [driver.NumCodeTargets]string, entry string) (string, string, error) {
	c := code[driver.CodeWGSL]
	if len(c) == 0 {
		return "", "", &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected WGSL; actual the shader has no WGSL code"}
	}
	name := fn[driver.CodeWGSL]
	if name == "" {
		name = entry
	}
	return d.fixStorageAccess(string(c)), name, nil
}

func (d *device) CreateComputePipeline(desc driver.ComputePipelineDesc) (cp driver.ComputePipeline, err error) {
	defer catch(&err)
	if e := d.lostErr("CreateComputePipeline"); e != nil {
		return nil, e
	}
	code, entry, err := d.wgslEntry(desc.Code, desc.Function, desc.Entry)
	if err != nil {
		return nil, err
	}
	// Full subgroups and a pinned size were checked against the capabilities by the caller; a device with one subgroup
	// size accepts that size, and WebGPU needs nothing more to say it.
	layout := desc.Layout.(*pipelineLayout)
	var mod js.Value
	vars, err := newVariants(func(adj *adjust, _ string) (js.Value, *pipeLayout, error) {
		pl, err := d.buildLayout(layout, []stageSrc{{code, visCompute}}, adj)
		if err != nil {
			return js.Value{}, nil, err
		}
		var pipe js.Value
		msg, err := d.scope("validation", func() {
			if mod.IsUndefined() {
				mod = d.dev.Call("createShaderModule", obj("code", code, "label", desc.Label))
			}
			pipe = d.dev.Call("createComputePipeline", obj("label", desc.Label, "layout", pl.js, "compute", obj("module", mod, "entryPoint", entry)))
		})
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
	return &computePipeline{vars: vars}, nil
}

type bindGroup struct {
	dev     *device
	layout  *pipelineLayout
	set     uint32
	entries []driver.BindGroupEntry
	cache   map[string]js.Value
}

func (*bindGroup) Close() error { return nil }

func (d *device) CreateBindGroup(desc driver.BindGroupDesc) (driver.BindGroup, error) {
	g := &bindGroup{dev: d, layout: desc.Layout.(*pipelineLayout), set: desc.Set, cache: map[string]js.Value{}}
	for _, e := range desc.Entries {
		g.entries = append(g.entries, driver.BindGroupEntry{
			Binding: e.Binding, Buffers: append([]driver.BufferRange(nil), e.Buffers...),
			Textures: append([]driver.TextureView(nil), e.Textures...), Samplers: append([]driver.Sampler(nil), e.Samplers...),
		})
	}
	return g, nil
}

func (g *bindGroup) entry(binding uint32) *driver.BindGroupEntry {
	for i := range g.entries {
		if g.entries[i].Binding == binding {
			return &g.entries[i]
		}
	}
	return nil
}

// instance makes (once per layout) the GPUBindGroup of this group for b.
func (g *bindGroup) instance(b *bgl, pl *pipeLayout) (js.Value, error) {
	d := g.dev
	key := b.key
	if b.push >= 0 {
		key += fmt.Sprint("|ring", d.ringGen)
	}
	if v, ok := g.cache[key]; ok {
		return v, nil
	}
	var list []any
	for _, e := range b.entries {
		ent := map[string]any{"binding": e.binding}
		if e.push {
			ent["resource"] = obj("buffer", d.ring, "offset", 0, "size", float64(pl.pushSize))
			list = append(list, ent)
			continue
		}
		u := g.entry(e.binding)
		if u == nil {
			return js.Undefined(), &driver.InvalidError{Arg: "bind group", Msg: fmt.Sprintf("has no entry for binding %d, which the shader declares", e.binding)}
		}
		switch e.kind {
		case driver.BindingSampler:
			if len(u.Samplers) == 0 {
				return js.Undefined(), &driver.InvalidError{Arg: "bind group", Msg: fmt.Sprintf("binding %d needs a sampler", e.binding)}
			}
			ent["resource"] = u.Samplers[0].(*sampler).js
		case driver.BindingSampledTexture, driver.BindingStorageTexture:
			if len(u.Textures) == 0 {
				return js.Undefined(), &driver.InvalidError{Arg: "bind group", Msg: fmt.Sprintf("binding %d needs a texture", e.binding)}
			}
			ent["resource"] = d.viewFor(u.Textures[0], e.tex)
		default:
			if len(u.Buffers) == 0 {
				return js.Undefined(), &driver.InvalidError{Arg: "bind group", Msg: fmt.Sprintf("binding %d needs a buffer", e.binding)}
			}
			r := u.Buffers[0]
			buf := r.Buffer.(*buffer)
			size := roundUp(r.Size, 4)
			if r.Offset+size > buf.gpu {
				size = buf.gpu - r.Offset
			}
			ent["resource"] = obj("buffer", buf.js, "offset", float64(r.Offset), "size", float64(size))
		}
		list = append(list, ent)
	}
	var out js.Value
	var err error
	func() {
		defer catch(&err)
		out = d.dev.Call("createBindGroup", obj("layout", b.js, "entries", js.ValueOf(list)))
	}()
	if err != nil {
		return js.Undefined(), err
	}
	g.cache[key] = out
	return out, nil
}

// pushWrite copies the push block into the ring and returns its dynamic offset.
func (d *device) pushWrite(pl *pipeLayout, push []byte) uint64 {
	slot := roundUp(pl.pushSize, 256)
	if d.ringOff+slot > pushRingBytes {
		d.ring = d.newRing()
	}
	off := d.ringOff
	d.ringOff += slot
	data := make([]byte, pl.pushSize)
	copy(data, push)
	d.queue.Call("writeBuffer", d.ring, float64(off), toJSBytes(data))
	return off
}

// bindState sets every bind group of pl on a pass encoder (compute or render) for the groups the call bound.
func (d *device) bindState(pass js.Value, pl *pipeLayout, groups []driver.BoundGroup, push []byte) error {
	var pushOff uint64
	pushed := false
	if pl.pushSet >= 0 {
		pushOff, pushed = d.pushWrite(pl, push), true
	}
	for set, b := range pl.groups {
		var bound *driver.BoundGroup
		for i := range groups {
			if groups[i].Set == uint32(set) {
				bound = &groups[i]
			}
		}
		var offsets []any
		var gv js.Value
		switch {
		case len(b.entries) == 0:
			gv = d.emptyGroup(b)
		case bound == nil:
			if len(b.entries) != 1 || b.push < 0 {
				return &driver.InvalidError{Arg: "bind group", Msg: fmt.Sprintf("set %d is not bound", set)}
			}
			gv = d.pushOnlyGroup(b, pl)
		default:
			g := bound.Group.(*bindGroup)
			v, err := g.instance(b, pl)
			if err != nil {
				return err
			}
			gv = v
			// dynamic offsets: the caller's, in the layout's binding order, for the bindings this shader declares
			var dyn []driver.Binding
			for _, lb := range g.layout.desc.Bindings {
				if lb.Set == uint32(set) && lb.Dynamic {
					dyn = append(dyn, lb)
				}
			}
			sort.Slice(dyn, func(i, j int) bool { return dyn[i].Binding < dyn[j].Binding })
			for i, lb := range dyn {
				for _, e := range b.entries {
					if e.binding == lb.Binding && i < len(bound.Offsets) {
						offsets = append(offsets, bound.Offsets[i])
					}
				}
			}
		}
		if b.push >= 0 && pushed {
			offsets = append(offsets, float64(pushOff))
		}
		pass.Call("setBindGroup", set, gv, js.ValueOf(offsets))
	}
	return nil
}

func (d *device) emptyGroup(b *bgl) js.Value {
	return d.dev.Call("createBindGroup", obj("layout", b.js, "entries", js.ValueOf([]any{})))
}

func (d *device) pushOnlyGroup(b *bgl, pl *pipeLayout) js.Value {
	e := b.entries[0]
	return d.dev.Call("createBindGroup", obj("layout", b.js, "entries", arr(obj("binding", e.binding, "resource", obj("buffer", d.ring, "offset", 0, "size", float64(pl.pushSize))))))
}

func (d *device) encodeComputePass(enc js.Value, p driver.ComputePass) error {
	pass := enc.Call("beginComputePass")
	for _, dp := range p.Dispatches {
		v, err := dp.Pipeline.(*computePipeline).vars.pick(d, dp.Groups, "")
		if err != nil {
			pass.Call("end")
			return err
		}
		pass.Call("setPipeline", v.js)
		if err := d.bindState(pass, v.pl, dp.Groups, dp.Push); err != nil {
			pass.Call("end")
			return err
		}
		if dp.Indirect != nil {
			pass.Call("dispatchWorkgroupsIndirect", dp.Indirect.(*buffer).js, float64(dp.IndirectOffset))
		} else {
			pass.Call("dispatchWorkgroups", dp.Count[0], dp.Count[1], dp.Count[2])
		}
	}
	pass.Call("end")
	return nil
}

func (d *device) CreateQuerySet(uint32) (driver.QuerySet, error) {
	return nil, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp queries; actual the WebGPU backend reports no timestamps"}
}

func (d *device) ReadQueries(driver.QuerySet, uint32, []uint64) (bool, error) {
	return false, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp queries; actual the WebGPU backend reports no timestamps"}
}

// Submit encodes the commands into one command buffer and queues it.
func (d *device) Submit(cmds []driver.Command) (err error) {
	defer catch(&err)
	if e := d.lostErr("Submit"); e != nil {
		return e
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	d.ringOff = 0
	enc := d.dev.Call("createCommandEncoder")
	var temps []js.Value
	for _, c := range cmds {
		switch c := c.(type) {
		case driver.CopyBuffer:
			if err := d.encodeCopyBuffer(enc, c, &temps); err != nil {
				return err
			}
		case driver.ComputePass:
			if err := d.encodeComputePass(enc, c); err != nil {
				return err
			}
		case driver.RenderPass:
			if err := d.encodeRenderPass(enc, c); err != nil {
				return err
			}
		default:
			if err := d.encodeTextureCommand(enc, c, &temps); err != nil {
				return err
			}
		}
	}
	d.queue.Call("submit", arr(enc.Call("finish")))
	for _, t := range temps {
		t.Call("destroy")
	}
	return nil
}

func (d *device) encodeCopyBuffer(enc js.Value, c driver.CopyBuffer, temps *[]js.Value) error {
	src, dst := c.Src.(*buffer), c.Dst.(*buffer)
	if c.SrcOffset%4 != 0 || c.DstOffset%4 != 0 || (c.Size%4 != 0 && (c.SrcOffset+c.Size != src.size || c.DstOffset+c.Size != dst.size)) {
		return byteGranularity("CopyBuffer", c.SrcOffset|c.DstOffset, c.Size)
	}
	n := roundUp(c.Size, 4)
	if src == dst {
		tmp := d.dev.Call("createBuffer", obj("size", float64(n), "usage", bufCopySrc|bufCopyDst))
		*temps = append(*temps, tmp)
		enc.Call("copyBufferToBuffer", src.js, float64(c.SrcOffset), tmp, 0, float64(n))
		enc.Call("copyBufferToBuffer", tmp, 0, dst.js, float64(c.DstOffset), float64(n))
		return nil
	}
	enc.Call("copyBufferToBuffer", src.js, float64(c.SrcOffset), dst.js, float64(c.DstOffset), float64(n))
	return nil
}
