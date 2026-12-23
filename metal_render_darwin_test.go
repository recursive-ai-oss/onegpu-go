//go:build darwin && !ios && arm64

package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// mtGfxShader compiles one graphics entry point to MSL with the Metal argument indices of its resources; the SPIR-V
// form gives the (set, binding) pairs.
func mtGfxShader(t testing.TB, src, entry string, stage oneshader.Stage) *shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithTargets(oneshader.TargetMSL, oneshader.TargetSPIRV),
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
	blob, ok := res.Find(entry, oneshader.TargetMSL)
	if !ok {
		t.Fatal("no MSL")
	}
	st := shader.Pixel
	if stage == oneshader.StageVertex {
		st = shader.Vertex
	}
	e := &shader.Entry{Name: entry, Stage: st, MSLFunction: oneshader.MSLFunctionName(entry), Features: shader.Features(ep.RequiredFeatures), Subgroups: shader.SubgroupOps(ep.SubgroupOperations)}
	e.Blobs[shader.MSL] = blob.Data
	if b, ok := res.Find(entry, oneshader.TargetSPIRV); ok {
		e.Blobs[shader.SPIRV] = b.Data
	}
	if stage == oneshader.StageVertex {
		e.VertexStride = ep.VertexStride
		for _, v := range ep.Inputs {
			if v.BuiltIn == oneshader.BuiltInNone && v.Location >= 0 {
				e.Attributes = append(e.Attributes, shader.VertexAttribute{Location: uint32(v.Location), Format: shader.VertexFormat(v.Format), Offset: v.Offset})
			}
		}
	}
	for _, used := range ep.UsedResources {
		for _, r := range res.Reflection.Resources {
			if r.Name != used {
				continue
			}
			sr := shader.Resource{Name: r.Name, Kind: r.Kind, Count: r.Count, Stages: shader.StageSet(1) << st}
			for _, sl := range r.Slots {
				switch sl.Target {
				case oneshader.TargetSPIRV, oneshader.TargetMSL:
					sr.Slots[sl.Target] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
				}
			}
			e.Used = append(e.Used, sr)
		}
	}
	return e
}

// mtQuads is a render target, a pipeline of the textured-quad shaders and n quads on a grid, drawn on the device d with
// the given entry points.
type mtQuads struct {
	d      *onegpu.Device
	tex    *onegpu.Texture
	msaa   *onegpu.Texture
	pl     *onegpu.GraphicsPipeline
	group  *onegpu.BindGroup
	vb     *onegpu.Buffer
	vcount uint32
	open   []interface{ Close() error }
}

// release closes everything the frame made, so the device reports no leak.
func (f *mtQuads) release() {
	for i := len(f.open) - 1; i >= 0; i-- {
		_ = f.open[i].Close()
	}
}

func mtQuadsFrame(t testing.TB, d *onegpu.Device, vs, ps *shader.Entry, w, h uint32, n int, side float32, samples uint32) *mtQuads {
	t.Helper()
	ld, err := onegpu.LayoutOf([]onegpu.Shader{vs, ps}, onegpu.LayoutOptions{})
	if err != nil {
		t.Fatal(err)
	}
	lay, err := d.NewPipelineLayout(ld)
	if err != nil {
		t.Fatal(err)
	}
	vm, err := d.NewShaderModule(vs)
	if err != nil {
		t.Fatal(err)
	}
	pm, err := d.NewShaderModule(ps)
	if err != nil {
		t.Fatal(err)
	}
	vl, err := onegpu.VertexLayoutOf(vs)
	if err != nil {
		t.Fatal(err)
	}
	pl, err := d.NewGraphicsPipeline(onegpu.GraphicsPipelineDesc{Layout: lay, Vertex: vm, Pixel: pm, VertexBuffers: []onegpu.VertexBufferLayout{vl},
		Colors: []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm, Blend: onegpu.BlendAlpha()}}, SampleCount: samples})
	if err != nil {
		t.Fatal(err)
	}
	f := &mtQuads{d: d, pl: pl}
	f.open = append(f.open, lay, vm, pm, pl)
	if f.tex, err = d.NewTexture(onegpu.Texture2D(w, h, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc)); err != nil {
		t.Fatal(err)
	}
	f.open = append(f.open, f.tex)
	if samples > 1 {
		td := onegpu.Texture2D(w, h, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget)
		td.SampleCount = samples
		if f.msaa, err = d.NewTexture(td); err != nil {
			t.Fatal(err)
		}
		f.open = append(f.open, f.msaa)
	}
	src, err := d.NewTexture(onegpu.Texture2D(64, 64, onegpu.FormatRgba8Unorm, onegpu.TextureSampled|onegpu.TextureCopyDst))
	if err != nil {
		t.Fatal(err)
	}
	f.open = append(f.open, src)
	pix := make([]byte, 64*64*4)
	for i := range pix {
		pix[i] = byte(i*7) | 0x40
	}
	if err := d.WriteTexture(context.Background(), src, src.Level(0, 0), pix); err != nil {
		t.Fatal(err)
	}
	smp, err := d.NewSampler(onegpu.LinearSampler())
	if err != nil {
		t.Fatal(err)
	}
	f.open = append(f.open, smp)
	if f.group, err = d.NewBindGroup(lay, 0, onegpu.TextureEntry(0, src), onegpu.SamplerEntry(1, smp)); err != nil {
		t.Fatal(err)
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
		t.Fatal(err)
	}
	if err := d.WriteBuffer(context.Background(), f.vb, 0, v); err != nil {
		t.Fatal(err)
	}
	f.open = append(f.open, f.group, f.vb)
	f.vcount = uint32(6 * n)
	t.Cleanup(f.release)
	return f
}

func (f *mtQuads) draw(t testing.TB) {
	e, err := f.d.NewEncoder()
	if err != nil {
		t.Fatal(err)
	}
	att := onegpu.ColorAttachment{Texture: f.tex, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}}
	if f.msaa != nil {
		att = onegpu.ColorAttachment{Texture: f.msaa, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}, Resolve: f.tex}
	}
	p, err := e.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{att}})
	if err != nil {
		t.Fatal(err)
	}
	for _, err := range []error{p.SetPipeline(f.pl), p.SetBindGroup(0, f.group), p.SetVertexBuffer(0, f.vb, 0, 0), p.Draw(f.vcount, 1, 0, 0), p.End(), f.d.Submit(context.Background(), e)} {
		if err != nil {
			t.Fatal(err)
		}
	}
}

func (f *mtQuads) pixels(t testing.TB) []byte {
	px := make([]byte, f.tex.LevelBytes(0))
	if err := f.d.ReadTexture(context.Background(), f.tex, f.tex.Level(0, 0), px); err != nil {
		t.Fatal(err)
	}
	return px
}

// TestMetalRenderMatchesCPU draws the same blended, textured quads through the library's own compiler on Metal and on the
// CPU backend and compares every pixel: the two rasterizers agree on coverage, and sampling and blending rounding stays
// within a few levels.
func TestMetalRenderMatchesCPU(t *testing.T) {
	md := mtOpen(t)
	cd := rdDevice(t)
	for _, samples := range []uint32{1, 4} {
		m := mtQuadsFrame(t, md, mtGfxShader(t, benchQuadSrc, "vs", oneshader.StageVertex), mtGfxShader(t, benchQuadSrc, "ps", oneshader.StagePixel), 96, 64, 60, 20, samples)
		c := mtQuadsFrame(t, cd, rdShader(t, benchQuadSrc, "vs", oneshader.StageVertex), rdShader(t, benchQuadSrc, "ps", oneshader.StagePixel), 96, 64, 60, 20, samples)
		m.draw(t)
		c.draw(t)
		gm, gc := m.pixels(t), c.pixels(t)
		bad, worst := 0, 0
		for i := range gm {
			d := int(gm[i]) - int(gc[i])
			if d < 0 {
				d = -d
			}
			worst = max(worst, d)
			if d > 3 {
				bad++
			}
		}
		t.Logf("samples=%d: %d channel values differ by more than 3, worst difference %d of %d values", samples, bad, worst, len(gm))
		// Coverage on shared edges may differ by a sample of a pixel (the CPU rasterizer's rules are Vulkan's, Metal's its own).
		if bad > len(gm)/50 {
			t.Errorf("samples=%d: %d of %d values differ by more than 3 (worst %d)", samples, bad, len(gm), worst)
		}
	}
}

func benchMetalQuads(b *testing.B, n int, side float32, samples uint32) {
	d := mtOpen(b)
	f := mtQuadsFrame(b, d, mtGfxShader(b, benchQuadSrc, "vs", oneshader.StageVertex), mtGfxShader(b, benchQuadSrc, "ps", oneshader.StagePixel), 1920, 1080, n, side, samples)
	f.draw(b)
	px := f.pixels(b)
	if o := (int(side)/2*1920 + int(side)/2) * 4; px[o]|px[o+1]|px[o+2] == 0 {
		b.Fatal("nothing was drawn")
	}
	b.ReportAllocs()
	for b.Loop() {
		f.draw(b)
		if err := d.WaitIdle(context.Background()); err != nil {
			b.Fatal(err)
		}
	}
}

// 1080p, 10k textured, alpha-blended quads of 16x16 pixels, submitted and waited for.
func BenchmarkMetalRender1080pQuads10k(b *testing.B) { benchMetalQuads(b, 10000, 16, 1) }

// Fill rate: one full-screen textured quad at 1080p.
func BenchmarkMetalRenderFillRate1080p(b *testing.B) { benchMetalQuads(b, 1, 1920, 1) }

// 4x MSAA with resolve: one full-screen textured quad at 1080p.
func BenchmarkMetalRenderMSAA4Resolve1080p(b *testing.B) { benchMetalQuads(b, 1, 1920, 4) }
