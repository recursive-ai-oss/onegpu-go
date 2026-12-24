package onegpu_test

import (
	"context"
	"strings"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// These tests compile several entry points of one source in one call, so that each entry point's code arrives in a
// module that also declares the variables and resources of the others.

func ssVertex(name string) oneshader.EntryRequest {
	return oneshader.EntryRequest{Name: name, Stage: oneshader.StageVertex}
}

func ssPixel(name string) oneshader.EntryRequest {
	return oneshader.EntryRequest{Name: name, Stage: oneshader.StagePixel}
}

func ssCompute(name string) oneshader.EntryRequest {
	return oneshader.EntryRequest{Name: name, Stage: oneshader.StageCompute}
}

// ssDraw draws three vertices without vertex buffers into the given number of 4x4 rgba8 targets, cleared to zero, and
// returns the pixels of each. The bind group of set 0 holds entries, when there are any.
func ssDraw(t *testing.T, d *onegpu.Device, vs, ps *shader.Entry, targets int, entries ...onegpu.BindEntry) [][]byte {
	t.Helper()
	ld, err := onegpu.LayoutOf([]onegpu.Shader{vs, ps}, onegpu.LayoutOptions{})
	must(t, err)
	lay, err := d.NewPipelineLayout(ld)
	must(t, err)
	t.Cleanup(func() { _ = lay.Close() })
	vm, err := d.NewShaderModule(vs)
	must(t, err)
	t.Cleanup(func() { _ = vm.Close() })
	pm, err := d.NewShaderModule(ps)
	must(t, err)
	t.Cleanup(func() { _ = pm.Close() })
	desc := onegpu.GraphicsPipelineDesc{Layout: lay, Vertex: vm, Pixel: pm}
	var texs []*onegpu.Texture
	var pass onegpu.RenderPassDesc
	for range targets {
		tex, err := d.NewTexture(onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc))
		must(t, err)
		t.Cleanup(func() { _ = tex.Close() })
		texs = append(texs, tex)
		desc.Colors = append(desc.Colors, onegpu.ColorTarget{Format: onegpu.FormatRgba8Unorm})
		pass.Colors = append(pass.Colors, onegpu.ColorAttachment{Texture: tex, Load: onegpu.LoadClear})
	}
	pl, err := d.NewGraphicsPipeline(desc)
	must(t, err)
	t.Cleanup(func() { _ = pl.Close() })
	enc, err := d.NewEncoder()
	must(t, err)
	p, err := enc.BeginRenderPass(pass)
	must(t, err)
	must(t, p.SetPipeline(pl))
	if len(entries) > 0 {
		g, err := d.NewBindGroup(lay, 0, entries...)
		must(t, err)
		t.Cleanup(func() { _ = g.Close() })
		must(t, p.SetBindGroup(0, g))
	}
	must(t, p.Draw(3, 1, 0, 0))
	must(t, p.End())
	must(t, d.Submit(context.Background(), enc))
	var out [][]byte
	for _, tex := range texs {
		b := make([]byte, tex.LevelBytes(0))
		must(t, d.ReadTexture(context.Background(), tex, tex.Level(0, 0), b))
		out = append(out, b)
	}
	return out
}

// ssCheck compares every pixel of a 4x4 rgba8 image with want, allowing one step of rounding.
func ssCheck(t *testing.T, what string, px []byte, want func(x, y int) [4]int) {
	t.Helper()
	for y := range 4 {
		for x := range 4 {
			got, w := rgba(px, 4, x, y), want(x, y)
			for c := range 4 {
				if diff := int(got[c]) - w[c]; diff < -1 || diff > 1 {
					t.Fatalf("%s: pixel (%d,%d) = %v, want %v", what, x, y, got, w)
				}
			}
		}
	}
}

// One triangle covering the target, with uv running from (0,0) at the top left to (1,1) at the bottom right.
const ssVS = `
VSOut vs(uint id : SV_VertexID) {
    VSOut o;
    float2 uv = float2((id << 1) & 2, id & 2);
    o.pos = float4(uv * float2(2, -2) + float2(-1, 1), 0, 1);
    o.color = float4(0.2, 0, 0, 1);
    o.uv = uv;
    o.blue = 0.6;
    return o;
}
`

const ssPS = `
float4 ps(VSOut i) : SV_Target { return float4(i.color.r, i.uv.x, i.blue, i.uv.y); }
`

const ssVaryings = `
struct VSOut {
    float4 pos : SV_Position;
    [[vk::location(0)]] float4 color : COLOR0;
    [[vk::location(1)]] float2 uv : TEXCOORD0;
    [[vk::location(2)]] nointerpolation float blue : TEXCOORD1;
};
`

func TestRenderStagesFromOneCompile(t *testing.T) {
	pixel := [4]int{32, 96, 159, 223} // (i + 0.5) / 4
	want := func(x, y int) [4]int { return [4]int{51, pixel[x], 153, pixel[y]} }
	lcEach(t, func(t *testing.T, d *onegpu.Device) {
		for name, src := range map[string]string{"vertex first": ssVaryings + ssVS + ssPS, "pixel first": ssVaryings + ssPS + ssVS} {
			t.Run(name, func(t *testing.T) {
				e := rdEntries(t, src, ssVertex("vs"), ssPixel("ps"))
				ssCheck(t, "vertex asked first", ssDraw(t, d, e[0], e[1], 1)[0], want)
				e = rdEntries(t, src, ssPixel("ps"), ssVertex("vs"))
				ssCheck(t, "pixel asked first", ssDraw(t, d, e[1], e[0], 1)[0], want)
			})
		}
	})
}

// The vertex shader passes a value at location 0, where the pixel shader writes its color: the color must be the
// pixel shader's, wherever the two entry points stand in the source and in the request.
func TestRenderVaryingAtTheColorLocation(t *testing.T) {
	const decl = `struct VSOut { float4 pos : SV_Position; [[vk::location(0)]] float4 color : COLOR0; };
`
	const vs = `VSOut vs(uint id : SV_VertexID) { VSOut o; o.pos = float4(float2((id << 1) & 2, id & 2) * 2 - 1, 0, 1); o.color = float4(0.2, 0, 0, 1); return o; }
`
	const ps = `float4 ps(VSOut i) : SV_Target { return float4(0, i.color.r * 2, 0, 1); }
`
	want := func(int, int) [4]int { return [4]int{0, 102, 0, 255} }
	lcEach(t, func(t *testing.T, d *onegpu.Device) {
		for name, src := range map[string]string{"vertex first": decl + vs + ps, "pixel first": decl + ps + vs} {
			e := rdEntries(t, src, ssVertex("vs"), ssPixel("ps"))
			ssCheck(t, name+", vertex asked first", ssDraw(t, d, e[0], e[1], 1)[0], want)
			e = rdEntries(t, src, ssPixel("ps"), ssVertex("vs"))
			ssCheck(t, name+", pixel asked first", ssDraw(t, d, e[1], e[0], 1)[0], want)
		}
	})
}

// A pixel shader may write more color outputs than the pipeline has targets; the rest are discarded.
func TestRenderOutputsWithoutTarget(t *testing.T) {
	const src = `
float4 vs(uint id : SV_VertexID) : SV_Position { return float4(float2((id << 1) & 2, id & 2) * 2 - 1, 0, 1); }
struct Out { float4 a : SV_Target0; float4 b : SV_Target1; float4 c : SV_Target2; };
Out ps() { Out o; o.a = float4(0, 1, 0, 1); o.b = float4(1, 0, 0, 1); o.c = float4(0, 0, 1, 1); return o; }
`
	color := func(c [4]int) func(int, int) [4]int { return func(int, int) [4]int { return c } }
	lcEach(t, func(t *testing.T, d *onegpu.Device) {
		vs, ps := rdShader(t, src, "vs", oneshader.StageVertex), rdShader(t, src, "ps", oneshader.StagePixel)
		for targets := 1; targets <= 2; targets++ {
			px := ssDraw(t, d, vs, ps, targets)
			ssCheck(t, "target 0", px[0], color([4]int{0, 255, 0, 255}))
			if targets == 2 {
				ssCheck(t, "target 1", px[1], color([4]int{255, 0, 0, 255}))
			}
		}
		// The validation layers of Vulkan and Direct3D 12 warn about exactly what this test does; anything else they say
		// is a failure.
		for _, m := range d.TakeValidationMessages() {
			if !strings.Contains(m, "this write is unused") && !strings.Contains(m, "OutputNotConsumed") &&
				!strings.Contains(m, "writes of an unbound Render Target View are discarded") {
				t.Errorf("validation message: %s", m)
			}
		}
	})
}

// Entry points of one source that use different buffers: a pipeline or kernel needs only those of its own entry
// points, including the ones they reach through a function.
const ssResourcesSrc = `
[[vk::binding(0, 0)]] StructuredBuffer<float4> A;
[[vk::binding(1, 0)]] StructuredBuffer<float4> B;
[[vk::binding(2, 0)]] RWStructuredBuffer<uint> OutA;
[[vk::binding(3, 0)]] RWStructuredBuffer<uint> OutB;

float4 vs(uint id : SV_VertexID) : SV_Position { return float4(float2((id << 1) & 2, id & 2) * 2 - 1, 0, 1); }

[noinline] float4 readA() { return A[0]; }
float4 psA() : SV_Target { return readA(); }
float4 psB() : SV_Target { return B[0]; }

[numthreads(4, 1, 1)] void csA(uint3 i : SV_DispatchThreadID) { OutA[i.x] = 10 + i.x; }
[numthreads(4, 1, 1)] void csB(uint3 i : SV_DispatchThreadID) { OutB[i.x] = 20 + i.x; }
`

func TestEntryPointsUseTheirOwnResources(t *testing.T) {
	lcEach(t, func(t *testing.T, d *onegpu.Device) {
		e := rdEntries(t, ssResourcesSrc, ssVertex("vs"), ssPixel("psA"), ssPixel("psB"), ssCompute("csA"), ssCompute("csB"))
		for i, c := range []struct {
			fill []float32
			want [4]int
		}{{[]float32{1, 0, 0, 1}, [4]int{255, 0, 0, 255}}, {[]float32{0, 0, 1, 1}, [4]int{0, 0, 255, 255}}} {
			buf, err := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
			must(t, err)
			t.Cleanup(func() { _ = buf.Close() })
			must(t, d.WriteBuffer(context.Background(), buf, 0, rdFloats(c.fill...)))
			ps := e[1+i]
			px := ssDraw(t, d, e[0], ps, 1, onegpu.BufferEntry(uint32(i), buf))
			ssCheck(t, ps.Name, px[0], func(int, int) [4]int { return c.want })
		}
		for i, cs := range e[3:] {
			k, err := d.NewKernel(cs)
			must(t, err)
			t.Cleanup(func() { _ = k.Close() })
			out := cmpWords(t, d, 0, 0, 0, 0)
			t.Cleanup(func() { _ = out.Close() })
			g, err := k.NewBindGroup(0, onegpu.BufferEntry(uint32(2+i), out))
			must(t, err)
			t.Cleanup(func() { _ = g.Close() })
			enc, err := d.NewEncoder()
			must(t, err)
			must(t, enc.Dispatch(k, [3]uint32{1, 1, 1}, g))
			must(t, d.Submit(context.Background(), enc))
			for j, v := range cmpRead(t, d, out) {
				if want := uint32(10*(i+1) + j); v != want {
					t.Errorf("%s: out[%d] = %d, want %d", cs.Name, j, v, want)
				}
			}
		}
	})
}
