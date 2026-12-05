package irexec_test

import (
	"math"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
	"recursiveai.org/go/onegpu/internal/texel"
)

// irTexRun runs the program once over one workgroup with the images, samplers and output buffer given.
func irTexRun(t testing.TB, p *irexec.Program, groups [3]uint32, views map[uint32][]*texel.View, smps map[uint32][]*texel.Sampler, out *irBuf) {
	t.Helper()
	err := p.Run(&irexec.Job{Groups: groups, SubgroupSize: 32, Workers: 1,
		Image: func(set, binding, i uint32) *texel.View {
			if v := views[binding]; int(i) < len(v) {
				return v[i]
			}
			return nil
		},
		Sampler: func(set, binding, i uint32) *texel.Sampler {
			if s := smps[binding]; int(i) < len(s) {
				return s[i]
			}
			return nil
		},
		Resource: func(set, binding, i uint32) (irexec.Resource, bool) {
			if binding == 9 {
				return out.res(), true
			}
			return irexec.Resource{}, false
		}})
	if err != nil {
		t.Fatal(err)
	}
}

func irImage(t testing.TB, f driver.Format, dim driver.TextureDimension, w, h, d, layers, mips int) *texel.Image {
	t.Helper()
	im, err := texel.NewImage(driver.TextureDesc{Width: uint32(w), Height: uint32(h), Depth: uint32(d), Layers: uint32(layers), Mips: uint32(mips), Samples: 1, Format: f, Dimension: dim})
	if err != nil {
		t.Fatal(err)
	}
	return im
}

func irView(im *texel.Image, k driver.ViewKind) *texel.View {
	return &texel.View{Img: im, Kind: k, MipCount: im.Mips, LayerCount: im.Layers}
}

func f32s(b *irBuf, n int) []float32 {
	out := make([]float32, n)
	for i := range out {
		out[i] = math.Float32frombits(b.w[i])
	}
	return out
}

func TestTextureLoadStoreAndSize(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] Texture2D<float4> T;
[[vk::binding(1, 0)]] RWTexture2D<float4> W;
[[vk::binding(9, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint w, h, levels;
    T.GetDimensions(0, w, h, levels);
    float4 v = T.Load(int3(id.x, 1, 0));
    W[uint2(id.x, 0)] = v * 2;
    Out[id.x] = float4(v.x, w, h, levels);
}`, "main")
	src := irImage(t, driver.FormatRgba32Float, driver.Dimension2D, 4, 2, 1, 1, 2)
	dst := irImage(t, driver.FormatRgba32Float, driver.Dimension2D, 4, 2, 1, 1, 1)
	for x := 0; x < 4; x++ {
		src.Put(0, 0, x, 1, 0, 0, texel.Texel{F: [4]float64{float64(x + 1), 0, 0, 1}})
	}
	out := newBuf(16)
	irTexRun(t, p, [3]uint32{1, 1, 1}, map[uint32][]*texel.View{0: {irView(src, driver.View2D)}, 1: {irView(dst, driver.View2D)}}, nil, out)
	want := []float32{1, 4, 2, 2, 2, 4, 2, 2, 3, 4, 2, 2, 4, 4, 2, 2}
	for i, g := range f32s(out, 16) {
		if g != want[i] {
			t.Fatalf("out[%d] = %v, want %v (all %v)", i, g, want[i], f32s(out, 16))
		}
	}
	for x := 0; x < 4; x++ {
		if g := dst.Texel(0, 0, x, 0, 0, 0); g.F != [4]float64{float64(2 * (x + 1)), 0, 0, 2} {
			t.Fatalf("stored texel %d = %v", x, g.F)
		}
	}
	// An unbound texture reads zeros and an unbound storage texture drops writes: nothing panics or fails.
	out2 := newBuf(16)
	irTexRun(t, p, [3]uint32{1, 1, 1}, nil, nil, out2)
	for _, g := range f32s(out2, 16) {
		if g != 0 {
			t.Fatalf("unbound texture read %v", f32s(out2, 16))
		}
	}
}

func TestTextureSampling(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] Texture2D<float4> T;
[[vk::binding(1, 0)]] SamplerState S;
[[vk::binding(2, 0)]] SamplerComparisonState C;
[[vk::binding(3, 0)]] Texture2D<float> D;
[[vk::binding(9, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    Out[0] = T.SampleLevel(S, float2(0.375, 0.25), 0);
    Out[1] = T.SampleLevel(S, float2(0.375, 0.25), 1);
    Out[2] = T.SampleGrad(S, float2(0.375, 0.25), float2(0.5, 0), float2(0, 0.5));
    Out[3] = T.GatherRed(S, float2(0.5, 0.5));
    Out[4] = float4(D.SampleCmpLevelZero(C, float2(0.25, 0.25), 0.5), 0, 0, 0);
    Out[5] = T.SampleLevel(S, float2(0.375, 0.25), 0, int2(1, 0));
}`, "main")
	img := irImage(t, driver.FormatR32Float, driver.Dimension2D, 4, 2, 1, 1, 2)
	for y := 0; y < 2; y++ {
		for x := 0; x < 4; x++ {
			img.Put(0, 0, x, y, 0, 0, texel.Texel{F: [4]float64{float64(10*y + x)}})
		}
	}
	img.Put(1, 0, 0, 0, 0, 0, texel.Texel{F: [4]float64{100}})
	img.Put(1, 0, 1, 0, 0, 0, texel.Texel{F: [4]float64{200}})
	depth := irImage(t, driver.FormatDepth32Float, driver.Dimension2D, 2, 2, 1, 1, 1)
	for i, d := range []float64{0.1, 0.9, 0.9, 0.9} {
		depth.Put(0, 0, i%2, i/2, 0, 0, texel.Texel{F: [4]float64{d}})
	}
	lin := &texel.Sampler{Mag: driver.FilterLinear, Min: driver.FilterLinear, MaxLod: driver.LodUnbounded}
	cmp := &texel.Sampler{Compare: driver.CompareLess, MaxLod: driver.LodUnbounded}
	out := newBuf(24)
	irTexRun(t, p, [3]uint32{1, 1, 1}, map[uint32][]*texel.View{0: {irView(img, driver.View2D)}, 3: {irView(depth, driver.View2D)}},
		map[uint32][]*texel.Sampler{1: {lin}, 2: {cmp}}, out)
	got := f32s(out, 24)
	// (0.375, 0.25) on the 4x2 level: x = 1.5 - 0.5 = 1, y = 0.5 - 0.5 = 0, so the texel (1, 0) = 1. Level 1 is 2x1:
	// x = 0.75 - 0.5 = 0.25 gives 0.75*100 + 0.25*200 = 125. The gradients (0.5, 0) and (0, 0.5) cover two texels of the
	// 4-wide level: lambda 1. The gather around (0.5, 0.5) reads (1, 1) (2, 1) (2, 0) (1, 0).
	want := map[int]float32{0: 1, 4: 125, 8: 125, 12: 11, 13: 12, 14: 2, 15: 1, 16: 0, 20: 2}
	for i, w := range want {
		if got[i] != w {
			t.Errorf("out[%d] = %v, want %v (all %v)", i, got[i], w, got)
		}
	}
}

func TestTextureArraysAndAtomics(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] Texture2D<float4> Ts[2];
[[vk::binding(1, 0)]] SamplerState Ss[2];
[[vk::binding(4, 0)]] RWTexture2D<uint> A;
[[vk::binding(9, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    InterlockedAdd(A[uint2(1, 0)], 1);
    if (id.x < 2) { Out[id.x] = Ts[id.x].SampleLevel(Ss[id.x], float2(0.5, 0.5), 0); }
}`, "main")
	a := irImage(t, driver.FormatR8Unorm, driver.Dimension2D, 1, 1, 1, 1, 1)
	b := irImage(t, driver.FormatR8Unorm, driver.Dimension2D, 1, 1, 1, 1, 1)
	a.Put(0, 0, 0, 0, 0, 0, texel.Texel{F: [4]float64{1}})
	b.Put(0, 0, 0, 0, 0, 0, texel.Texel{F: [4]float64{0.5}})
	counter := irImage(t, driver.FormatR32Uint, driver.Dimension2D, 2, 1, 1, 1, 1)
	s := &texel.Sampler{MaxLod: driver.LodUnbounded}
	out := newBuf(8)
	irTexRun(t, p, [3]uint32{4, 1, 1}, map[uint32][]*texel.View{0: {irView(a, driver.View2D), irView(b, driver.View2D)}, 4: {irView(counter, driver.View2D)}},
		map[uint32][]*texel.Sampler{1: {s, s}}, out)
	got := f32s(out, 8)
	if got[0] != 1 || got[4] != float32(128)/255 {
		t.Fatalf("descriptor array reads %v", got)
	}
	if n := counter.Texel(0, 0, 1, 0, 0, 0).I[0]; n != 256 {
		t.Fatalf("256 invocations added %d", n)
	}
}

func TestImplicitDerivativesUnsupported(t *testing.T) {
	for _, call := range []string{"T.Sample(S, float2(0.5, 0.5))", "T.SampleBias(S, float2(0.5, 0.5), 1)"} {
		res := compileHLSL(t, `Texture2D<float4> T; SamplerState S; [[vk::binding(0, 0)]] RWStructuredBuffer<float4> O;
[numthreads(4, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { O[id.x] = `+call+`; }`)
		_, err := irexec.Compile(res, "main", irexec.Limits{})
		if err == nil || irexec.Unsupported(err) == "" {
			t.Errorf("%s: err = %v, want an unsupported construct", call, err)
		}
	}
}

func compileHLSL(t testing.TB, src string) *ir.Module {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("t.hlsl"), oneshader.WithTargets(oneshader.TargetIR),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "main", Stage: oneshader.StageCompute}))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	b, _ := res.Find("main", oneshader.TargetIR)
	m, err := ir.Decode(b.Data)
	if err != nil {
		t.Fatal(err)
	}
	return m
}

// fuzzViews binds every image descriptor of p to a small texture of the kind the shader's image type reads, and every
// sampler to a linear one, so a fuzzed module runs its texture instructions on real data.
func fuzzJob(p *irexec.Program) (func(set, binding, i uint32) *texel.View, func(set, binding, i uint32) *texel.Sampler) {
	return fuzzViews(p.Resources())
}

// fuzzViews is fuzzJob for any list of bindings, so stage entry points use it too.
func fuzzViews(res []irexec.ResourceInfo) (func(set, binding, i uint32) *texel.View, func(set, binding, i uint32) *texel.Sampler) {
	views := map[[3]uint32]*texel.View{}
	for _, ri := range res {
		if ri.Kind != irexec.ResImage {
			continue
		}
		d := driver.TextureDesc{Width: 8, Height: 8, Depth: 1, Layers: 1, Mips: 3, Samples: 1, Format: driver.FormatR32Float}
		kind := ri.Image.ViewKind()
		switch kind {
		case driver.View1D:
			d.Height = 1
		case driver.View2DArray:
			d.Layers = 3
		case driver.ViewCube:
			d.Dimension, d.Width, d.Height, d.Layers = driver.DimensionCube, 4, 4, 6
		case driver.ViewCubeArray:
			d.Dimension, d.Width, d.Height, d.Layers = driver.DimensionCube, 4, 4, 12
		case driver.View3D:
			d.Dimension, d.Depth = driver.Dimension3D, 4
		}
		if ri.Image.MS {
			d.Mips, d.Samples = 1, 4
		}
		im, err := texel.NewImage(d)
		if err != nil {
			continue
		}
		for i := uint32(0); i < ri.Count; i++ {
			views[[3]uint32{ri.Set, ri.Binding, i}] = &texel.View{Img: im, Kind: kind, MipCount: im.Mips, LayerCount: im.Layers}
		}
	}
	smp := &texel.Sampler{Mag: driver.FilterLinear, Min: driver.FilterLinear, Mip: driver.FilterLinear, MaxAniso: 4, MaxLod: driver.LodUnbounded, Compare: driver.CompareLess}
	return func(set, binding, i uint32) *texel.View { return views[[3]uint32{set, binding, i}] },
		func(set, binding, i uint32) *texel.Sampler { return smp }
}
