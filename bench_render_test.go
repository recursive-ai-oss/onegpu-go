package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/oneshader"

	"recursiveai.org/go/onegpu"
)

const benchQuadSrc = `
Texture2D<float4> T : register(t0);
SamplerState S : register(s1);
struct VSOut { float4 pos : SV_Position; [[vk::location(0)]] float4 color : COLOR0; [[vk::location(1)]] float2 uv : TEXCOORD0; };
VSOut vs([[vk::location(0)]] float2 p : POSITION, [[vk::location(1)]] float4 c : COLOR0, [[vk::location(2)]] float2 uv : TEXCOORD0)
{ VSOut o; o.pos = float4(p, 0.0, 1.0); o.color = c; o.uv = uv; return o; }
float4 ps([[vk::location(0)]] float4 c : COLOR0, [[vk::location(1)]] float2 uv : TEXCOORD0) : SV_Target { return T.Sample(S, uv) * c; }`

// benchFrame is a render target, a pipeline of the textured-quad shaders and a vertex buffer.
type benchFrame struct {
	d      *onegpu.Device
	tex    *onegpu.Texture
	msaa   *onegpu.Texture
	pl     *onegpu.GraphicsPipeline
	group  *onegpu.BindGroup
	vb     *onegpu.Buffer
	vcount uint32
}

// quadsFrame builds w x h targets and n quads of side px pixels laid out on a grid that wraps, with samples per pixel.
func quadsFrame(b *testing.B, w, h uint32, n int, side float32, samples uint32) *benchFrame {
	b.Helper()
	return quadsFrameOn(b, openCPU(b), w, h, n, side, samples)
}

// quadsFrameOn is quadsFrame on the device d.
func quadsFrameOn(b *testing.B, d *onegpu.Device, w, h uint32, n int, side float32, samples uint32) *benchFrame {
	b.Helper()
	vs, ps := rdShader(b, benchQuadSrc, "vs", oneshader.StageVertex), rdShader(b, benchQuadSrc, "ps", oneshader.StagePixel)
	ld, err := onegpu.LayoutOf([]onegpu.Shader{vs, ps}, onegpu.LayoutOptions{})
	if err != nil {
		b.Fatal(err)
	}
	lay, err := d.NewPipelineLayout(ld)
	if err != nil {
		b.Fatal(err)
	}
	vm, err := d.NewShaderModule(vs)
	if err != nil {
		b.Fatal(err)
	}
	pm, err := d.NewShaderModule(ps)
	if err != nil {
		b.Fatal(err)
	}
	vl, err := onegpu.VertexLayoutOf(vs)
	if err != nil {
		b.Fatal(err)
	}
	pl, err := d.NewGraphicsPipeline(onegpu.GraphicsPipelineDesc{Layout: lay, Vertex: vm, Pixel: pm, VertexBuffers: []onegpu.VertexBufferLayout{vl},
		Colors: []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm, Blend: onegpu.BlendAlpha()}}, SampleCount: samples})
	if err != nil {
		b.Fatal(err)
	}
	f := &benchFrame{d: d, pl: pl}
	f.tex, err = d.NewTexture(onegpu.Texture2D(w, h, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc))
	if err != nil {
		b.Fatal(err)
	}
	if samples > 1 {
		td := onegpu.Texture2D(w, h, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget)
		td.SampleCount = samples
		if f.msaa, err = d.NewTexture(td); err != nil {
			b.Fatal(err)
		}
	}
	src, err := d.NewTexture(onegpu.Texture2D(64, 64, onegpu.FormatRgba8Unorm, onegpu.TextureSampled|onegpu.TextureCopyDst))
	if err != nil {
		b.Fatal(err)
	}
	pix := make([]byte, 64*64*4)
	for i := range pix {
		pix[i] = byte(i*7) | 0x40
	}
	if err := d.WriteTexture(context.Background(), src, src.Level(0, 0), pix); err != nil {
		b.Fatal(err)
	}
	smp, err := d.NewSampler(onegpu.LinearSampler())
	if err != nil {
		b.Fatal(err)
	}
	if f.group, err = d.NewBindGroup(lay, 0, onegpu.TextureEntry(0, src), onegpu.SamplerEntry(1, smp)); err != nil {
		b.Fatal(err)
	}
	var v []byte
	cols := max(1, int(float32(w)/side))
	rows := max(1, int(float32(h)/side))
	for i := 0; i < n; i++ {
		x0 := float32(i%cols) * side
		y0 := float32((i/cols)%rows) * side
		cx0, cx1 := x0/float32(w)*2-1, (x0+side)/float32(w)*2-1
		cy0, cy1 := 1-y0/float32(h)*2, 1-(y0+side)/float32(h)*2
		for _, c := range [][4]float32{{cx0, cy0, 0, 0}, {cx0, cy1, 0, 1}, {cx1, cy1, 1, 1}, {cx0, cy0, 0, 0}, {cx1, cy1, 1, 1}, {cx1, cy0, 1, 0}} {
			v = append(v, rdFloats(c[0], c[1], 1, 1, 1, 0.75, c[2], c[3])...)
		}
	}
	if f.vb, err = d.NewBuffer(onegpu.BufferDesc{Size: uint64(len(v)), Usage: onegpu.BufferVertex | onegpu.BufferCopyDst}); err != nil {
		b.Fatal(err)
	}
	if err := d.WriteBuffer(context.Background(), f.vb, 0, v); err != nil {
		b.Fatal(err)
	}
	f.vcount = uint32(6 * n)
	return f
}

func (f *benchFrame) draw(b *testing.B) {
	e, err := f.d.NewEncoder()
	if err != nil {
		b.Fatal(err)
	}
	att := onegpu.ColorAttachment{Texture: f.tex, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}}
	if f.msaa != nil {
		att = onegpu.ColorAttachment{Texture: f.msaa, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}, Resolve: f.tex}
	}
	p, err := e.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{att}})
	if err != nil {
		b.Fatal(err)
	}
	if err := p.SetPipeline(f.pl); err != nil {
		b.Fatal(err)
	}
	if err := p.SetBindGroup(0, f.group); err != nil {
		b.Fatal(err)
	}
	if err := p.SetVertexBuffer(0, f.vb, 0, 0); err != nil {
		b.Fatal(err)
	}
	if err := p.Draw(f.vcount, 1, 0, 0); err != nil {
		b.Fatal(err)
	}
	if err := p.End(); err != nil {
		b.Fatal(err)
	}
	if err := f.d.Submit(context.Background(), e); err != nil {
		b.Fatal(err)
	}
}

func (f *benchFrame) check(b *testing.B, x, y int) {
	b.Helper()
	px := make([]byte, f.tex.LevelBytes(0))
	if err := f.d.ReadTexture(context.Background(), f.tex, f.tex.Level(0, 0), px); err != nil {
		b.Fatal(err)
	}
	w := int(f.tex.Width())
	o := (y*w + x) * 4
	if px[o]|px[o+1]|px[o+2] == 0 {
		b.Fatalf("pixel (%d,%d) is still the clear color: nothing was drawn", x, y)
	}
}

// 1080p, 10k textured, alpha-blended quads of 16x16 pixels (2.56 M pixels shaded).
func BenchmarkRender1080pQuads10k(b *testing.B) {
	f := quadsFrame(b, 1920, 1080, 10000, 16, 1)
	f.draw(b)
	f.check(b, 8, 8)
	b.ReportAllocs()
	for b.Loop() {
		f.draw(b)
	}
}

// Fill rate: one full-screen textured quad at 1080p (2.07 M pixels shaded).
func BenchmarkRenderFillRate1080p(b *testing.B) {
	f := quadsFrame(b, 1920, 1080, 1, 1920, 1)
	f.draw(b)
	f.check(b, 960, 1)
	b.ReportAllocs()
	for b.Loop() {
		f.draw(b)
	}
}

// 4x MSAA: a full-screen textured quad into a 4-sample target and its resolve, at 1080p.
func BenchmarkRenderMSAA4Resolve1080p(b *testing.B) {
	f := quadsFrame(b, 1920, 1080, 1, 1920, 4)
	f.draw(b)
	f.check(b, 960, 540)
	b.ReportAllocs()
	for b.Loop() {
		f.draw(b)
	}
}
