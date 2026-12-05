package cpu

import (
	"context"
	"encoding/binary"
	"math"
	"strings"
	"sync"
	"testing"
	"time"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
)

// These targets drive the backend through the driver interface the way the root package does: every handle is the
// backend's own, every range lies inside its buffer, and the descriptions meet the rules the driver package documents
// for them. The fuzz bytes choose everything the root leaves free (sizes, formats, state, counts, buffer contents).

func init() {
	// A mutated shader may loop for ever; a short bound keeps one input fast. The production bound is a minute of looping.
	maxBranches = 20000
}

type fzReader struct {
	b []byte
	i int
}

func (r *fzReader) u8() byte {
	if r.i >= len(r.b) {
		return 0
	}
	v := r.b[r.i]
	r.i++
	return v
}

func (r *fzReader) n(m int) int { return int(r.u8()) % m }
func (r *fzReader) u32() uint32 {
	return uint32(r.u8()) | uint32(r.u8())<<8 | uint32(r.u8())<<16 | uint32(r.u8())<<24
}
func (r *fzReader) flag() bool { return r.u8()&1 == 1 }

// f32 returns a float32 that is sometimes special and mostly small.
func (r *fzReader) f32() float32 {
	switch r.u8() % 10 {
	case 0:
		return float32(math.NaN())
	case 1:
		return float32(math.Inf(1))
	case 2:
		return float32(math.Inf(-1))
	case 3:
		return math.MaxFloat32
	case 4:
		return math.Float32frombits(r.u32())
	}
	return float32(int8(r.u8())) / 16
}

// fzFill fills p from a small xorshift state so a few input bytes give a whole buffer of varied bit patterns.
func fzFill(p []byte, seed uint32) {
	x := seed*2654435761 + 1
	for i := 0; i < len(p); i += 4 {
		x ^= x << 13
		x ^= x >> 17
		x ^= x << 5
		var w [4]byte
		binary.LittleEndian.PutUint32(w[:], x)
		copy(p[i:], w[:])
	}
}

var (
	fzOnce sync.Once
	fzDev  *device
)

func fzDevice(t testing.TB) *device {
	fzOnce.Do(func() {
		d, err := backend{}.Open(context.Background(), driver.OpenOptions{})
		if err != nil {
			t.Fatal(err)
		}
		fzDev = d.(*device)
	})
	return fzDev
}

// fzRun runs one input and fails it when it takes long: a draw or dispatch is bounded by the sizes the input chose, so
// a slow one follows a count or a coordinate it should not trust. The input runs on its own goroutine so that a hang
// is reported (and its input saved) instead of stalling the fuzzer.
func fzRun(t *testing.T, fn func()) {
	done := make(chan struct{})
	go func() {
		defer close(done)
		fn()
	}()
	select {
	case <-done:
	case <-time.After(10 * time.Second):
		t.Fatal("one input ran for more than 10 s")
	}
}

func fzBuffer(t testing.TB, d *device, size uint64, usage driver.BufferUsage, seed uint32) *buffer {
	b, err := d.CreateBuffer(driver.BufferDesc{Size: size, Usage: usage})
	if err != nil {
		t.Fatal(err)
	}
	data := make([]byte, size)
	fzFill(data, seed)
	if err := d.Write(b, 0, data); err != nil {
		t.Fatal(err)
	}
	return b.(*buffer)
}

const fzAllUsage = driver.BufferVertex | driver.BufferIndex | driver.BufferUniform | driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst | driver.BufferIndirect

// fzTexture creates a texture of the kind a shader image type reads.
func fzTexture(t testing.TB, d *device, kind driver.ViewKind, ms bool, format driver.Format) (driver.Texture, driver.TextureView) {
	desc := driver.TextureDesc{Width: 8, Height: 8, Depth: 1, Layers: 1, Mips: 3, Samples: 1, Format: format,
		Usage: driver.TextureSampled | driver.TextureCopySrc | driver.TextureCopyDst}
	if format.CanStore() {
		desc.Usage |= driver.TextureStorage
	}
	v := driver.TextureView{Kind: kind, MipCount: 1, LayerCount: 1}
	switch kind {
	case driver.View1D:
		desc.Dimension, desc.Height = driver.Dimension1D, 1
	case driver.View2DArray:
		desc.Layers, v.LayerCount = 3, 3
	case driver.ViewCube:
		desc.Dimension, desc.Width, desc.Height, desc.Layers, v.LayerCount = driver.DimensionCube, 4, 4, 6, 6
	case driver.ViewCubeArray:
		desc.Dimension, desc.Width, desc.Height, desc.Layers, v.LayerCount = driver.DimensionCube, 4, 4, 12, 12
	case driver.View3D:
		desc.Dimension, desc.Depth = driver.Dimension3D, 4
	}
	if ms {
		desc.Mips, desc.Samples, desc.Usage = 1, 4, driver.TextureRenderTarget|driver.TextureSampled
	}
	v.MipCount = desc.Mips
	tx, err := d.CreateTexture(desc)
	if err != nil {
		t.Fatal(err)
	}
	v.Texture = tx
	return tx, v
}

var fzStorageFormats = []driver.Format{driver.FormatR32Float, driver.FormatRgba8Unorm, driver.FormatR32Uint, driver.FormatRgba16Float, driver.FormatRgba32Float, driver.FormatR32Sint}

func fzSamplerDesc(r *fzReader) driver.SamplerDesc {
	s := driver.SamplerDesc{Mag: driver.FilterMode(r.n(2)), Min: driver.FilterMode(r.n(2)), Mip: driver.FilterMode(r.n(2)),
		AddressU: driver.AddressMode(r.n(3)), AddressV: driver.AddressMode(r.n(3)), AddressW: driver.AddressMode(r.n(3)),
		Compare: driver.CompareFunc(r.n(9)), MaxAnisotropy: float32(1 + r.n(16)), MaxLod: driver.LodUnbounded}
	s.MinLod = float32(r.n(3))
	return s
}

// fzComputeScenario builds a pipeline layout from what the shader declares (with a chance of one wrong kind), binds
// buffers, textures and samplers inside their limits, and submits dispatches and copies.
func fzComputeScenario(t *testing.T, m *ir.Module, ops []byte) {
	d := fzDevice(t)
	r := &fzReader{b: ops}
	var entry string
	for _, e := range m.Entries {
		if e.Stage == ir.StageCompute {
			entry = e.Name
			break
		}
	}
	if entry == "" {
		return
	}
	blob, err := ir.Encode(m)
	if err != nil {
		return
	}
	prog, err := irexec.Compile(m, entry, irexec.Limits{})
	if err != nil {
		return
	}
	res := prog.Resources()
	if len(res) > 12 {
		return
	}
	var bindings []driver.Binding
	maxSet := uint32(0)
	seen := map[[2]uint32]bool{}
	for _, ri := range res {
		key := [2]uint32{ri.Set, ri.Binding}
		if seen[key] || ri.Set >= 8 || ri.Count > 6 || ri.Count == 0 {
			return
		}
		seen[key] = true
		b := driver.Binding{Set: ri.Set, Binding: ri.Binding, Count: ri.Count}
		switch {
		case ri.Kind == irexec.ResSampler:
			b.Kind = driver.BindingSampler
		case ri.Kind == irexec.ResImage && ri.Image.Storage:
			b.Kind = driver.BindingStorageTexture
		case ri.Kind == irexec.ResImage:
			b.Kind = driver.BindingSampledTexture
		case ri.Uniform:
			b.Kind = driver.BindingConstantBuffer
		default:
			b.Kind = driver.BindingStorageBuffer
		}
		if b.Kind == driver.BindingStorageBuffer || b.Kind == driver.BindingConstantBuffer {
			b.Dynamic = r.n(4) == 0
		}
		if r.n(24) == 0 { // a layout that does not fit the shader must be refused, never crash
			b.Kind = driver.BindingKind(r.n(6))
			if b.Kind != driver.BindingStorageBuffer && b.Kind != driver.BindingConstantBuffer && b.Kind != driver.BindingReadOnlyStorageBuffer {
				b.Dynamic = false
			}
		}
		maxSet = max(maxSet, ri.Set+1)
		bindings = append(bindings, b)
	}
	// Sorted by (set, binding).
	for i := range bindings {
		for j := i + 1; j < len(bindings); j++ {
			a, b := bindings[i], bindings[j]
			if b.Set < a.Set || (b.Set == a.Set && b.Binding < a.Binding) {
				bindings[i], bindings[j] = b, a
			}
		}
	}
	push := uint32(r.n(9)) * 4
	lay, err := d.CreatePipelineLayout(driver.PipelineLayoutDesc{Bindings: bindings, PushSize: push, SetCount: maxSet})
	if err != nil {
		t.Fatal(err)
	}
	pipe, err := d.CreateComputePipeline(driver.ComputePipelineDesc{Layout: lay, Entry: entry, Code: [driver.NumCodeTargets][]byte{driver.CodeIR: blob}})
	if err != nil {
		return
	}

	bufs := []*buffer{fzBuffer(t, d, 256, fzAllUsage, r.u32()), fzBuffer(t, d, 1024, fzAllUsage, r.u32()), fzBuffer(t, d, 64, fzAllUsage, r.u32())}
	bset := map[uint32][]driver.BindGroupEntry{}
	offs := map[uint32][]uint32{}
	for _, b := range bindings {
		e := driver.BindGroupEntry{Binding: b.Binding}
		for i := uint32(0); i < b.Count; i++ {
			switch b.Kind {
			case driver.BindingSampler:
				s, err := d.CreateSampler(fzSamplerDesc(r))
				if err != nil {
					t.Fatal(err)
				}
				e.Samplers = append(e.Samplers, s)
			case driver.BindingSampledTexture, driver.BindingStorageTexture:
				kind, ms := driver.View2D, false
				var f driver.Format = driver.FormatRgba8Unorm
				for _, ri := range res {
					if ri.Set == b.Set && ri.Binding == b.Binding && ri.Kind == irexec.ResImage {
						kind, ms = ri.Image.ViewKind(), ri.Image.MS
					}
				}
				if b.Kind == driver.BindingStorageTexture {
					f = fzStorageFormats[r.n(len(fzStorageFormats))]
				}
				_, v := fzTexture(t, d, kind, ms, f)
				e.Textures = append(e.Textures, v)
			default:
				buf := bufs[r.n(len(bufs))]
				dyn := uint64(0)
				if b.Dynamic {
					dyn = 16 * uint64(r.n(4))
					offs[b.Set] = append(offs[b.Set], uint32(dyn))
				}
				off := 16 * uint64(r.n(4))
				size := min(4*uint64(1+r.n(40)), buf.size-off-dyn)
				e.Buffers = append(e.Buffers, driver.BufferRange{Buffer: buf, Offset: off, Size: size})
			}
		}
		bset[b.Set] = append(bset[b.Set], e)
	}
	var groups []driver.BoundGroup
	for set := uint32(0); set < maxSet; set++ {
		if len(bset[set]) == 0 {
			continue
		}
		bg, err := d.CreateBindGroup(driver.BindGroupDesc{Layout: lay, Set: set, Entries: bset[set]})
		if err != nil {
			t.Fatal(err)
		}
		groups = append(groups, driver.BoundGroup{Set: set, Group: bg, Offsets: offs[set]})
	}
	pushData := make([]byte, push)
	fzFill(pushData, r.u32())
	var cmds []driver.Command
	var pass driver.ComputePass
	for k := 0; k < 1+r.n(3); k++ {
		dp := driver.Dispatch{Pipeline: pipe, Groups: groups, Push: pushData, Count: [3]uint32{uint32(1 + r.n(3)), uint32(1 + r.n(2)), 1}}
		if r.n(4) == 0 {
			ib := fzBuffer(t, d, 64, fzAllUsage, 0)
			// Three small counts, or whatever the fuzzer wrote (the device limit applies to indirect counts).
			words := []uint32{uint32(r.n(4)), uint32(r.n(3)), uint32(r.n(2))}
			if r.n(4) == 0 {
				words[0] = r.u32()
				words[1], words[2] = 1, 1
				if words[0] > 4 && words[0] <= 65535 {
					words[0] = 4
				}
			}
			var raw [12]byte
			for i, w := range words {
				binary.LittleEndian.PutUint32(raw[4*i:], w)
			}
			if err := d.Write(ib, 0, raw[:]); err != nil {
				t.Fatal(err)
			}
			dp.Indirect, dp.IndirectOffset = ib, 4*uint64(r.n(5))
		}
		pass.Dispatches = append(pass.Dispatches, dp)
	}
	cmds = append(cmds, pass)
	for k := 0; k < r.n(3); k++ {
		src, dst := bufs[0], bufs[1]
		n := 4 * uint64(1+r.n(16))
		cmds = append(cmds, driver.CopyBuffer{Src: src, Dst: dst, SrcOffset: 4 * uint64(r.n(8)), DstOffset: 4*uint64(r.n(8)) + 128, Size: n})
	}
	if err := d.Submit(cmds); err != nil && strings.Contains(err.Error(), "internal error") {
		t.Fatal(err)
	}
	for _, b := range bufs {
		into := make([]byte, b.size)
		if _, err := d.Read(b, 0, into); err != nil {
			t.Fatal(err)
		}
	}
}

var fzComputeSeeds = []string{
	`[[vk::binding(0, 0)]] RWStructuredBuffer<uint> O; [numthreads(8, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { O[id.x] = id.x * 3 + 1; }`,
	`struct P { uint a; uint b; }; [[vk::push_constant]] P pc; [[vk::binding(0, 0)]] RWStructuredBuffer<float> O; [[vk::binding(1, 1)]] StructuredBuffer<float> I; groupshared float t[16]; [numthreads(16, 1, 1)] void main(uint3 id : SV_DispatchThreadID, uint3 g : SV_GroupThreadID) { t[g.x] = I[id.x] + pc.a; GroupMemoryBarrierWithGroupSync(); O[id.x] = t[15 - g.x] + WaveActiveSum(1.0) + pc.b; }`,
	`[[vk::binding(0, 0)]] Texture2DArray<float4> T; [[vk::binding(1, 0)]] SamplerState S; [[vk::binding(2, 0)]] RWTexture2D<uint> A; [[vk::binding(4, 0)]] RWStructuredBuffer<float4> O; [numthreads(4, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { InterlockedAdd(A[id.xy], 1); O[id.x] = T.SampleLevel(S, float3(id.x * 0.3, 0.5, 1), id.x) + T.GatherRed(S, float3(0.5, 0.5, 2)); }`,
	`cbuffer C : register(b0) { float4 k[4]; }; [[vk::binding(1, 0)]] RWByteAddressBuffer B; [numthreads(4, 2, 1)] void main(uint3 id : SV_DispatchThreadID) { uint s; B.InterlockedAdd(id.x * 4, 3, s); B.Store4(16 + id.y * 16, asuint(k[id.x])); }`,
}

func fzModuleOf(f testing.TB, src, entry string, stage oneshader.Stage) *ir.Module {
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("s.hlsl"), oneshader.WithTargets(oneshader.TargetIR), oneshader.WithEntryPoints(oneshader.EntryRequest{Name: entry, Stage: stage}))
	if err != nil {
		f.Fatal(err)
	}
	b, _ := res.Find(entry, oneshader.TargetIR)
	m, err := ir.Decode(b.Data)
	if err != nil {
		f.Fatal(err)
	}
	return m
}

// FuzzCPUCompute mutates the text form of compute shaders and the whole binding and dispatch setup around them.
func FuzzCPUCompute(f *testing.F) {
	for _, src := range fzComputeSeeds {
		f.Add([]byte(ir.Print(fzModuleOf(f, src, "main", oneshader.StageCompute))), []byte{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16})
	}
	f.Fuzz(func(t *testing.T, text, ops []byte) {
		m, err := ir.Parse(text)
		if err != nil || ir.Verify(m) != nil {
			return
		}
		fzRun(t, func() { fzComputeScenario(t, m, ops) })
	})
}

const fzVS = `
struct V { float4 p : SV_Position; float4 c : COLOR0; float2 uv : TEXCOORD0; };
V main([[vk::location(0)]] float3 pos : POSITION, [[vk::location(1)]] float4 col : COLOR0, [[vk::location(2)]] float2 uv : TEXCOORD0, uint vid : SV_VertexID, uint iid : SV_InstanceID)
{
    V v; v.p = float4(pos, 1); v.p.x += iid * 0.1; v.p.w = max(v.p.w, 0.001) + (vid & 1) * 0.0; v.c = col; v.uv = uv; return v;
}`

const fzPS1 = `float4 main(float4 p : SV_Position, float4 c : COLOR0, float2 uv : TEXCOORD0) : SV_Target { return c; }`
const fzPS2 = `struct O { float4 a : SV_Target0; float4 b : SV_Target1; };
O main(float4 p : SV_Position, float4 c : COLOR0, float2 uv : TEXCOORD0, uint s : SV_SampleIndex) { if (uv.x > 7.0) discard; O o; o.a = c; o.b = float4(uv, s, 1); return o; }`
const fzPS3 = `[[vk::binding(0, 0)]] Texture2D<float4> T; [[vk::binding(1, 0)]] SamplerState S;
struct O { float4 c : SV_Target; float d : SV_Depth; };
O main(float4 p : SV_Position, float4 c : COLOR0, float2 uv : TEXCOORD0, bool ff : SV_IsFrontFace, uint pid : SV_PrimitiveID) { O o; o.c = T.Sample(S, uv) * c * (ff ? 1 : 0.5) + pid * 0.0; o.d = p.z; return o; }`

type fzShaders struct{ vs, ps1, ps2, ps3 []byte }

var (
	fzShOnce sync.Once
	fzSh     fzShaders
)

func fzCompiled(t testing.TB) *fzShaders {
	fzShOnce.Do(func() {
		blob := func(src string, stage oneshader.Stage) []byte {
			res, err := oneshader.Compile([]byte(src), oneshader.WithName("s.hlsl"), oneshader.WithTargets(oneshader.TargetIR), oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "main", Stage: stage}))
			if err != nil {
				t.Fatal(err)
			}
			b, _ := res.Find("main", oneshader.TargetIR)
			return b.Data
		}
		fzSh = fzShaders{blob(fzVS, oneshader.StageVertex), blob(fzPS1, oneshader.StagePixel), blob(fzPS2, oneshader.StagePixel), blob(fzPS3, oneshader.StagePixel)}
	})
	return &fzSh
}

var (
	fzColorFormats = []driver.Format{driver.FormatRgba8Unorm, driver.FormatBgra8UnormSrgb, driver.FormatRgba16Float, driver.FormatR8Unorm, driver.FormatRgb10A2Unorm, driver.FormatRg11B10Float, driver.FormatR32Float}
	fzDepthFormats = []driver.Format{driver.FormatDepth16Unorm, driver.FormatDepth32Float, driver.FormatDepth32FloatStencil8}
	// Vertex attribute formats by location: float class, with the byte size each takes.
	fzAttrFormats = []struct {
		name string
		size uint32
	}{{"float32x3", 12}, {"float32x4", 16}, {"float32x2", 8}, {"float32", 4}, {"float16x4", 8}, {"unorm8x4", 4}, {"snorm16x2", 4}, {"float16x2", 4}}
)

func fzBlendComponent(r *fzReader) driver.BlendComponent {
	return driver.BlendComponent{Src: driver.BlendFactor(r.n(15)), Dst: driver.BlendFactor(r.n(15)), Op: driver.BlendOp(r.n(5))}
}

func fzStencilFace(r *fzReader) driver.StencilFace {
	return driver.StencilFace{Compare: driver.CompareFunc(r.n(9)), FailOp: driver.StencilOp(r.n(8)), DepthFailOp: driver.StencilOp(r.n(8)), PassOp: driver.StencilOp(r.n(8))}
}

// fzRenderPass builds a pipeline, attachments and draws from the bytes and runs the pass twice from the same cleared state,
// which must give the same pixels.
func fzRenderPass(t *testing.T, data []byte) {
	d := fzDevice(t)
	sh := fzCompiled(t)
	r := &fzReader{b: data}
	w, h := uint32(4+r.n(29)), uint32(4+r.n(29))
	samples := uint32(1)
	if r.n(4) == 0 {
		samples = 4
	}
	nColors := r.n(3) // 0 = depth only
	variant := r.n(3) // 0: one output, 1: two outputs, 2: textured with depth output
	hasDepth := r.n(2) == 0 || nColors == 0
	if variant == 2 {
		nColors, hasDepth = 1, true
	} else if variant == 1 && nColors > 0 {
		nColors = 2
	} else if nColors > 1 {
		nColors = 1
	}
	if nColors == 0 {
		variant = -1
	}

	// Layout: the textured shader reads a texture and a sampler.
	var lbind []driver.Binding
	if variant == 2 {
		lbind = []driver.Binding{{Set: 0, Binding: 0, Count: 1, Kind: driver.BindingSampledTexture}, {Set: 0, Binding: 1, Count: 1, Kind: driver.BindingSampler}}
	}
	lay, err := d.CreatePipelineLayout(driver.PipelineLayoutDesc{Bindings: lbind, SetCount: uint32(len(lbind) / 2)})
	if err != nil {
		t.Fatal(err)
	}

	desc := driver.GraphicsPipelineDesc{Layout: lay, Samples: samples, Topology: driver.Topology(r.n(5)), PrimitiveRestart: r.flag(),
		Cull: driver.CullMode(r.n(3)), Front: driver.FrontFace(r.n(2)), Polygon: driver.PolygonMode(r.n(3)), DepthClamp: r.flag(),
		Bias: driver.DepthBias{Constant: r.f32(), Slope: r.f32(), Clamp: r.f32()}, AlphaToCoverage: samples > 1 && r.flag()}
	desc.Vertex = driver.ShaderCode{Entry: "main", Code: [driver.NumCodeTargets][]byte{driver.CodeIR: sh.vs}}
	switch variant {
	case 0:
		desc.Pixel, desc.HasPixel = driver.ShaderCode{Entry: "main", Code: [driver.NumCodeTargets][]byte{driver.CodeIR: sh.ps1}}, true
	case 1:
		desc.Pixel, desc.HasPixel = driver.ShaderCode{Entry: "main", Code: [driver.NumCodeTargets][]byte{driver.CodeIR: sh.ps2}}, true
	case 2:
		desc.Pixel, desc.HasPixel = driver.ShaderCode{Entry: "main", Code: [driver.NumCodeTargets][]byte{driver.CodeIR: sh.ps3}}, true
	}

	// Vertex layout: three attributes in one slot, stride at least their extent (the root checks that).
	var attrs []driver.VertexAttribute
	off := uint32(0)
	for loc := uint32(0); loc < 3; loc++ {
		fm := fzAttrFormats[r.n(len(fzAttrFormats))]
		if loc == 0 && fm.size < 4 {
			fm = fzAttrFormats[0]
		}
		attrs = append(attrs, driver.VertexAttribute{Location: loc, Format: fm.name, Offset: off})
		off += fm.size
	}
	stride := off + 4*uint32(r.n(4))
	step := driver.StepMode(r.n(4) / 3)
	desc.VertexBuffers = []driver.VertexBufferLayout{{Stride: stride, Step: step, Attributes: attrs}}

	var colors []driver.ColorAttachment
	var colorTex []driver.Texture
	for i := 0; i < nColors; i++ {
		f := fzColorFormats[r.n(len(fzColorFormats))]
		ct := driver.ColorTarget{Format: f, Mask: driver.ColorMask(r.n(16))}
		if r.flag() {
			ct.Blend = &driver.BlendState{Color: fzBlendComponent(r), Alpha: fzBlendComponent(r)}
		}
		desc.Colors = append(desc.Colors, ct)
		tex, err := d.CreateTexture(driver.TextureDesc{Width: w, Height: h, Depth: 1, Layers: 1, Mips: 1, Samples: samples, Format: f,
			Usage: driver.TextureRenderTarget | driver.TextureSampled | driver.TextureCopySrc})
		if err != nil {
			t.Fatal(err)
		}
		colorTex = append(colorTex, tex)
		ca := driver.ColorAttachment{View: driver.TextureView{Texture: tex, Kind: driver.View2D, MipCount: 1, LayerCount: 1}, Load: driver.LoadClear,
			Clear: [4]float64{float64(r.f32()), float64(r.f32()), float64(r.f32()), float64(r.f32())}}
		if samples > 1 && r.flag() {
			rt, err := d.CreateTexture(driver.TextureDesc{Width: w, Height: h, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: f, Usage: driver.TextureRenderTarget | driver.TextureCopySrc})
			if err != nil {
				t.Fatal(err)
			}
			ca.Resolve = &driver.TextureView{Texture: rt, Kind: driver.View2D, MipCount: 1, LayerCount: 1}
			colorTex = append(colorTex, rt)
		}
		colors = append(colors, ca)
	}
	var depth *driver.DepthAttachment
	if hasDepth {
		f := fzDepthFormats[r.n(len(fzDepthFormats))]
		ds := &driver.DepthStencilState{Format: f, DepthCompare: driver.CompareFunc(r.n(9)), DepthWrite: r.flag(), StencilReadMask: r.u8(), StencilWriteMask: r.u8()}
		if f.HasStencil() && r.flag() {
			ds.StencilTest, ds.Front, ds.Back = true, fzStencilFace(r), fzStencilFace(r)
		}
		desc.Depth = ds
		tex, err := d.CreateTexture(driver.TextureDesc{Width: w, Height: h, Depth: 1, Layers: 1, Mips: 1, Samples: samples, Format: f, Usage: driver.TextureRenderTarget | driver.TextureCopySrc})
		if err != nil {
			t.Fatal(err)
		}
		depth = &driver.DepthAttachment{View: driver.TextureView{Texture: tex, Kind: driver.View2D, MipCount: 1, LayerCount: 1},
			DepthLoad: driver.LoadClear, ClearDepth: r.f32(), StencilLoad: driver.LoadClear, ClearStencil: r.u32()}
	}
	pipe, err := d.CreateGraphicsPipeline(desc)
	if err != nil {
		return
	}

	// Resources of the textured shader.
	var groups []driver.BoundGroup
	if variant == 2 {
		_, tv := fzTexture(t, d, driver.View2D, false, driver.FormatRgba8Unorm)
		smp, err := d.CreateSampler(fzSamplerDesc(r))
		if err != nil {
			t.Fatal(err)
		}
		bg, err := d.CreateBindGroup(driver.BindGroupDesc{Layout: lay, Set: 0, Entries: []driver.BindGroupEntry{
			{Binding: 0, Textures: []driver.TextureView{tv}}, {Binding: 1, Samplers: []driver.Sampler{smp}}}})
		if err != nil {
			t.Fatal(err)
		}
		groups = []driver.BoundGroup{{Set: 0, Group: bg}}
	}

	vbuf := fzBuffer(t, d, uint64(stride)*80, fzAllUsage, r.u32())
	ibuf := fzBuffer(t, d, 4*80, fzAllUsage, r.u32())
	var draws []driver.Draw
	for k := 0; k < 1+r.n(3); k++ {
		dw := driver.Draw{Pipeline: pipe, Groups: groups, StencilRef: r.u32(), BlendConstant: [4]float32{r.f32(), r.f32(), r.f32(), r.f32()}}
		vx, vy := r.n(int(w)), r.n(int(h))
		dw.Viewport = driver.Viewport{X: float32(vx), Y: float32(vy), Width: float32(1 + r.n(int(w)-vx)), Height: float32(1 + r.n(int(h)-vy)),
			MinDepth: float32(r.n(5)) / 4, MaxDepth: float32(r.n(5)) / 4}
		sx, sy := r.n(int(w)), r.n(int(h))
		dw.Scissor = driver.ScissorRect{X: uint32(sx), Y: uint32(sy), Width: uint32(r.n(int(w) - sx + 1)), Height: uint32(r.n(int(h) - sy + 1))}
		first, count, inst, firstInst := uint32(r.n(8)), uint32(r.n(24)), uint32(r.n(4)), uint32(r.n(4))
		dw.VertexBuffers = []driver.VertexBufferBinding{{Buffer: vbuf, Offset: 0, Size: vbuf.size}}
		dw.Kind = driver.DrawKind(r.n(4))
		switch dw.Kind {
		case driver.DrawDirect:
			dw.Count, dw.Instances, dw.First, dw.FirstInstance = count, inst, first, firstInst
		case driver.DrawIndexed:
			dw.Count, dw.Instances, dw.First, dw.FirstInstance, dw.BaseVertex = count, inst, first, firstInst, int32(int8(r.u8()))
			dw.Index = &driver.IndexBinding{Buffer: ibuf, Size: ibuf.size, Format: driver.IndexFormat(r.n(2))}
		default:
			args := make([]byte, 5*4*3)
			for i := range args {
				args[i] = r.u8()
			}
			// Indirect records are read when the draw runs and the root cannot check them; most are small, some are not.
			if r.n(3) != 0 {
				for i := 0; i < len(args); i += 4 {
					binary.LittleEndian.PutUint32(args[i:], uint32(args[i])%24)
				}
			}
			ib := fzBuffer(t, d, uint64(len(args)), fzAllUsage, 0)
			if err := d.Write(ib, 0, args); err != nil {
				t.Fatal(err)
			}
			dw.Indirect, dw.DrawCount = ib, uint32(1+r.n(3))
			if dw.Kind == driver.DrawIndexedIndirect {
				dw.Index = &driver.IndexBinding{Buffer: ibuf, Size: ibuf.size, Format: driver.IndexFormat(r.n(2))}
			}
		}
		draws = append(draws, dw)
	}
	pass := driver.RenderPass{Width: w, Height: h, Samples: samples, Colors: colors, Depth: depth, Draws: draws}
	readAll := func() []byte {
		var out []byte
		for _, tx := range colorTex {
			img := tx.(*texture).img
			for y := 0; y < img.H; y++ {
				for x := 0; x < img.W; x++ {
					out = append(out, img.Raw(0, 0, x, y, 0, 0)...)
				}
			}
		}
		return out
	}
	err1 := d.Submit([]driver.Command{pass})
	first := readAll()
	err2 := d.Submit([]driver.Command{pass})
	second := readAll()
	if (err1 == nil) != (err2 == nil) {
		t.Fatalf("the same pass gave %v then %v", err1, err2)
	}
	if err1 == nil && string(first) != string(second) {
		t.Fatal("the same pass drew different pixels twice")
	}
}

func FuzzCPURender(f *testing.F) {
	f.Add([]byte{8, 8, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20})
	f.Add([]byte{20, 20, 1, 2, 1, 1, 1, 1, 0, 0, 2, 2, 0, 1, 0, 0, 0, 3, 3, 7, 9, 1, 1, 2, 3, 3, 3, 0, 0, 0, 4, 5, 6, 7, 8})
	f.Add([]byte{12, 12, 0, 1, 2, 2, 0, 1, 0, 0, 0, 0, 1, 0, 1, 2, 0, 0, 0, 0, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5})
	f.Fuzz(func(t *testing.T, data []byte) {
		fzRun(t, func() { fzRenderPass(t, data) })
	})
}
