//go:build windows && amd64 && !onegpu_nogpu

package onegpu_test

import (
	"context"
	"math"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// dxGfxShader compiles one vertex or pixel entry point to DXIL.
func dxGfxShader(t testing.TB, src, entry string, stage oneshader.Stage) *shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithDXILPixelPosition(true), oneshader.WithTargets(oneshader.TargetSPIRV, oneshader.TargetDXIL),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: entry, Stage: stage}))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	var ep *oneshader.EntryPoint
	for i := range res.Reflection.EntryPoints {
		if res.Reflection.EntryPoints[i].Name == entry {
			ep = &res.Reflection.EntryPoints[i]
		}
	}
	if ep == nil {
		t.Fatal("no entry point")
	}
	st := shader.Pixel
	if stage == oneshader.StageVertex {
		st = shader.Vertex
	}
	e := &shader.Entry{Name: entry, Stage: st}
	for _, tg := range []struct {
		from oneshader.Target
		to   shader.Target
	}{{oneshader.TargetSPIRV, shader.SPIRV}, {oneshader.TargetDXIL, shader.DXIL}} {
		if b, ok := res.Find(entry, tg.from); ok {
			e.Blobs[tg.to] = b.Data
		}
	}
	if stage == oneshader.StageVertex {
		e.VertexStride = ep.VertexStride
		for _, v := range ep.Inputs {
			if v.BuiltIn == oneshader.BuiltInNone && v.Location >= 0 {
				e.Attributes = append(e.Attributes, shader.VertexAttribute{Location: uint32(v.Location), Format: shader.VertexFormat(v.Format), Offset: v.Offset})
			}
		}
	}
	return e
}

const dxColorSrc = `
struct VSIn { [[vk::location(0)]] float3 pos : POSITION; [[vk::location(1)]] float4 color : COLOR0; };
struct VSOut { float4 pos : SV_Position; [[vk::location(0)]] float4 color : COLOR0; };
VSOut vs(VSIn i) { VSOut o; o.pos = float4(i.pos, 1.0); o.color = i.color; return o; }
float4 ps([[vk::location(0)]] float4 color : COLOR0) : SV_Target { return color; }
`

func dxFloats(v ...float32) []byte {
	var b []byte
	for _, f := range v {
		u := math.Float32bits(f)
		b = append(b, byte(u), byte(u>>8), byte(u>>16), byte(u>>24))
	}
	return b
}

// A full-screen triangle of one color with alpha blending over a cleared target: every pixel follows from the blend
// equation, so the result is exact on any rasterizer. It also checks that the debug layer stays quiet for a draw.
func TestD3D12DrawBlendFullscreen(t *testing.T) {
	d := dxOpen(t)
	vs, ps := dxGfxShader(t, dxColorSrc, "vs", oneshader.StageVertex), dxGfxShader(t, dxColorSrc, "ps", oneshader.StagePixel)
	ld, err := onegpu.LayoutOf([]onegpu.Shader{vs, ps}, onegpu.LayoutOptions{})
	if err != nil {
		t.Fatal(err)
	}
	lay, err := d.NewPipelineLayout(ld)
	if err != nil {
		t.Fatal(err)
	}
	defer lay.Close()
	vm, err := d.NewShaderModule(vs)
	if err != nil {
		t.Fatal(err)
	}
	defer vm.Close()
	pm, err := d.NewShaderModule(ps)
	if err != nil {
		t.Fatal(err)
	}
	defer pm.Close()
	vl, err := onegpu.VertexLayoutOf(vs)
	if err != nil {
		t.Fatal(err)
	}
	pl, err := d.NewGraphicsPipeline(onegpu.GraphicsPipelineDesc{Layout: lay, Vertex: vm, Pixel: pm, VertexBuffers: []onegpu.VertexBufferLayout{vl},
		Colors: []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm, Blend: onegpu.BlendAlpha()}}})
	if err != nil {
		t.Fatal(err)
	}
	defer pl.Close()
	// Colour (1, 0, 0) at alpha 0.5 over (0, 0, 1, 1): (0.5, 0, 0.5).
	var v []byte
	for _, p := range [][2]float32{{-1, 1}, {-1, -3}, {3, 1}} {
		v = append(v, dxFloats(p[0], p[1], 0, 1, 0, 0, 0.5)...)
	}
	vb, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(len(v)), Usage: onegpu.BufferVertex | onegpu.BufferCopyDst})
	if err != nil {
		t.Fatal(err)
	}
	defer vb.Close()
	if err := d.WriteBuffer(context.Background(), vb, 0, v); err != nil {
		t.Fatal(err)
	}
	tex, err := d.NewTexture(onegpu.Texture2D(40, 30, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc))
	if err != nil {
		t.Fatal(err)
	}
	defer tex.Close()
	enc, err := d.NewEncoder()
	if err != nil {
		t.Fatal(err)
	}
	p, err := enc.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{{Texture: tex, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 1, 1}}}})
	if err != nil {
		t.Fatal(err)
	}
	for _, f := range []func() error{func() error { return p.SetPipeline(pl) }, func() error { return p.SetVertexBuffer(0, vb, 0, 0) },
		func() error { return p.Draw(3, 1, 0, 0) }, p.End} {
		if err := f(); err != nil {
			t.Fatal(err)
		}
	}
	if err := d.Submit(context.Background(), enc); err != nil {
		t.Fatal(err)
	}
	got := make([]byte, tex.LevelBytes(0))
	if err := d.ReadTexture(context.Background(), tex, tex.Level(0, 0), got); err != nil {
		t.Fatal(err)
	}
	for i := 0; i < len(got); i += 4 {
		r, g, b, a := got[i], got[i+1], got[i+2], got[i+3]
		if r < 127 || r > 128 || g != 0 || b < 127 || b > 128 || a != 255 {
			t.Fatalf("pixel %d is %v, want about [128 0 128 255]", i/4, got[i:i+4])
		}
	}
}
