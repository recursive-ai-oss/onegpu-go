//go:build darwin && !ios && arm64

package metal

import (
	"bytes"
	"context"
	"encoding/binary"
	"errors"
	"math"
	"testing"
	"time"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

const rtVS = `#include <metal_stdlib>
using namespace metal;
struct VIn { float2 pos [[attribute(0)]]; float4 col [[attribute(1)]]; };
struct VOut { float4 pos [[position]]; float4 col [[user(locn0)]]; };
vertex VOut vmain(VIn in [[stage_in]]) { VOut o; o.pos = float4(in.pos, 0.0, 1.0); o.col = in.col; return o; }
fragment float4 fmain(VOut in [[stage_in]]) { return in.col; }
`

func rtCode(src string) [driver.NumCodeTargets][]byte {
	var c [driver.NumCodeTargets][]byte
	c[driver.CodeMSL] = []byte(src)
	return c
}

func rtFn(name string) [driver.NumCodeTargets]string {
	var f [driver.NumCodeTargets]string
	f[driver.CodeMSL] = name
	return f
}

func rtPipeline(t *testing.T, d driver.Device, mod func(*driver.GraphicsPipelineDesc)) driver.GraphicsPipeline {
	t.Helper()
	l, err := d.(driver.ComputeDevice).CreatePipelineLayout(driver.PipelineLayoutDesc{})
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { l.Close() })
	desc := driver.GraphicsPipelineDesc{
		Layout: l, HasPixel: true,
		Vertex: driver.ShaderCode{Entry: "vmain", Code: rtCode(rtVS), Function: rtFn("vmain")},
		Pixel:  driver.ShaderCode{Entry: "fmain", Code: rtCode(rtVS), Function: rtFn("fmain")},
		VertexBuffers: []driver.VertexBufferLayout{{Stride: 24, Attributes: []driver.VertexAttribute{
			{Location: 0, Format: "float32x2", Offset: 0}, {Location: 1, Format: "float32x4", Offset: 8}}}},
		Colors:  []driver.ColorTarget{{Format: driver.FormatRgba8Unorm, Mask: driver.ColorWriteAll}},
		Samples: 1,
	}
	if mod != nil {
		mod(&desc)
	}
	p, err := d.(driver.GraphicsDevice).CreateGraphicsPipeline(desc)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { p.Close() })
	return p
}

func rtVertices(t *testing.T, d driver.Device, v []float32) driver.Buffer {
	t.Helper()
	b, err := d.CreateBuffer(driver.BufferDesc{Size: uint64(len(v) * 4), Usage: driver.BufferVertex | driver.BufferCopyDst | driver.BufferIndirect})
	if err != nil {
		t.Fatal(err)
	}
	raw := make([]byte, len(v)*4)
	for i, f := range v {
		binary.LittleEndian.PutUint32(raw[i*4:], math.Float32bits(f))
	}
	if err := d.Write(b, 0, raw); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { b.Close() })
	return b
}

func rtTexture(t *testing.T, d driver.Device, w, h, samples uint32) driver.Texture {
	t.Helper()
	tex, err := d.(driver.TextureDevice).CreateTexture(driver.TextureDesc{Width: w, Height: h, Depth: 1, Layers: 1, Mips: 1, Samples: samples,
		Format: driver.FormatRgba8Unorm, Usage: driver.TextureRenderTarget | driver.TextureCopySrc | driver.TextureSampled})
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { tex.Close() })
	return tex
}

func rtView(t driver.Texture) driver.TextureView {
	return driver.TextureView{Texture: t, Kind: driver.View2D, MipCount: 1, LayerCount: 1}
}

func rtRead(t *testing.T, d driver.Device, tex driver.Texture, w, h uint32) []byte {
	t.Helper()
	buf := make([]byte, w*h*4)
	p, err := d.(driver.TextureDevice).ReadTexture(tex, driver.TextureRegion{Width: w, Height: h, Depth: 1}, buf)
	if err != nil {
		t.Fatal(err)
	}
	mtlWait(t, p)
	return buf
}

// quad covers the whole target with one color: two triangles of clip-space corners.
func rtQuad(r, g, b, a float32) []float32 {
	v := func(x, y float32) []float32 { return []float32{x, y, r, g, b, a} }
	var out []float32
	for _, c := range [][2]float32{{-1, -1}, {1, -1}, {-1, 1}, {-1, 1}, {1, -1}, {1, 1}} {
		out = append(out, v(c[0], c[1])...)
	}
	return out
}

func rtDraw(p driver.GraphicsPipeline, vb driver.Buffer, n uint32, w, h uint32) driver.Draw {
	return driver.Draw{Pipeline: p, VertexBuffers: []driver.VertexBufferBinding{{Buffer: vb, Size: 0}}, Viewport: driver.Viewport{Width: float32(w), Height: float32(h), MaxDepth: 1},
		Scissor: driver.ScissorRect{Width: w, Height: h}, Kind: driver.DrawDirect, Count: n, Instances: 1}
}

func TestRenderClearAndDraw(t *testing.T) {
	d := mtlTestDevice(t)
	tex := rtTexture(t, d, 16, 8, 1)
	vb := rtVertices(t, d, rtQuad(0, 1, 0, 1))
	p := rtPipeline(t, d, nil)
	pass := driver.RenderPass{Width: 16, Height: 8, Samples: 1,
		Colors: []driver.ColorAttachment{{View: rtView(tex), Load: driver.LoadClear, Clear: [4]float64{1, 0, 0, 1}}},
		Draws:  []driver.Draw{rtDraw(p, vb, 6, 16, 8)}}
	// A scissored second draw leaves the rest alone.
	half := rtDraw(p, rtVertices(t, d, rtQuad(0, 0, 1, 1)), 6, 16, 8)
	half.Scissor = driver.ScissorRect{Width: 8, Height: 8}
	pass.Draws = append(pass.Draws, half)
	if err := d.Submit([]driver.Command{pass}); err != nil {
		t.Fatal(err)
	}
	got := rtRead(t, d, tex, 16, 8)
	for y := 0; y < 8; y++ {
		for x := 0; x < 16; x++ {
			want := []byte{0, 255, 0, 255}
			if x < 8 {
				want = []byte{0, 0, 255, 255}
			}
			if !bytes.Equal(got[(y*16+x)*4:][:4], want) {
				t.Fatalf("pixel %d,%d = %v, want %v", x, y, got[(y*16+x)*4:][:4], want)
			}
		}
	}
	// Clear alone: a pass with no draws stores its clear color.
	if err := d.Submit([]driver.Command{driver.RenderPass{Width: 16, Height: 8, Samples: 1,
		Colors: []driver.ColorAttachment{{View: rtView(tex), Load: driver.LoadClear, Clear: [4]float64{0.5, 0, 1, 0}}}}}); err != nil {
		t.Fatal(err)
	}
	got = rtRead(t, d, tex, 16, 8)
	if !bytes.Equal(got[:4], []byte{128, 0, 255, 0}) {
		t.Fatalf("clear = %v", got[:4])
	}
}

func TestRenderMSAAResolveAndOrientation(t *testing.T) {
	d := mtlTestDevice(t)
	ms := rtTexture(t, d, 8, 8, 4)
	res := rtTexture(t, d, 8, 8, 1)
	// One triangle in the top-left corner of the screen: clip y up means framebuffer row 0 is at y = +1.
	tri := []float32{-1, 1, 1, 1, 1, 1, -1, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1}
	vb := rtVertices(t, d, tri)
	p := rtPipeline(t, d, func(c *driver.GraphicsPipelineDesc) { c.Samples = 4 })
	r := rtView(res)
	if err := d.Submit([]driver.Command{driver.RenderPass{Width: 8, Height: 8, Samples: 4,
		Colors: []driver.ColorAttachment{{View: rtView(ms), Resolve: &r, Load: driver.LoadClear, Store: driver.StoreDiscard}},
		Draws:  []driver.Draw{rtDraw(p, vb, 3, 8, 8)}}}); err != nil {
		t.Fatal(err)
	}
	got := rtRead(t, d, res, 8, 8)
	px := func(x, y int) byte { return got[(y*8+x)*4] }
	if px(0, 0) != 255 || px(7, 7) != 0 || px(7, 0) != 0 || px(0, 7) != 0 {
		t.Fatalf("triangle landed in the wrong corner: %d %d %d %d", px(0, 0), px(7, 7), px(7, 0), px(0, 7))
	}
	// The hypotenuse pixels are partly covered: resolved to an in-between value.
	partial := false
	for i := 0; i < 8; i++ {
		if v := px(i, 3-i/2); v > 0 && v < 255 {
			partial = true
		}
	}
	for y := 0; y < 8 && !partial; y++ {
		for x := 0; x < 8; x++ {
			if v := px(x, y); v > 0 && v < 255 {
				partial = true
			}
		}
	}
	if !partial {
		t.Fatal("no resolved edge pixel")
	}
}

func TestRenderIndexedAndIndirect(t *testing.T) {
	d := mtlTestDevice(t)
	tex := rtTexture(t, d, 4, 4, 1)
	// Four corners, an index list for two triangles, offset into the buffer by a base vertex.
	corner := func(x, y float32) []float32 { return []float32{x, y, 1, 0, 0, 1} }
	var v []float32
	v = append(v, corner(0, 0)...) // junk vertex that base vertex skips
	for _, c := range [][2]float32{{-1, -1}, {1, -1}, {-1, 1}, {1, 1}} {
		v = append(v, corner(c[0], c[1])...)
	}
	vbuf := rtVertices(t, d, v)
	ib, err := d.CreateBuffer(driver.BufferDesc{Size: 64, Usage: driver.BufferIndex | driver.BufferCopyDst | driver.BufferIndirect})
	if err != nil {
		t.Fatal(err)
	}
	defer ib.Close()
	raw := make([]byte, 64)
	for i, ix := range []uint16{0, 1, 2, 2, 1, 3} {
		binary.LittleEndian.PutUint16(raw[i*2:], ix)
	}
	// An indexed indirect record at byte 32: 6 indices, 1 instance, first index 0, base vertex 1, first instance 0.
	for i, w := range []uint32{6, 1, 0, 1, 0} {
		binary.LittleEndian.PutUint32(raw[32+i*4:], w)
	}
	if err := d.Write(ib, 0, raw); err != nil {
		t.Fatal(err)
	}
	p := rtPipeline(t, d, nil)
	check := func(name string, dr driver.Draw) {
		t.Helper()
		pass := driver.RenderPass{Width: 4, Height: 4, Samples: 1,
			Colors: []driver.ColorAttachment{{View: rtView(tex), Load: driver.LoadClear}}, Draws: []driver.Draw{dr}}
		if err := d.Submit([]driver.Command{pass}); err != nil {
			t.Fatal(name, err)
		}
		got := rtRead(t, d, tex, 4, 4)
		for i := 0; i < 16; i++ {
			if !bytes.Equal(got[i*4:][:4], []byte{255, 0, 0, 255}) {
				t.Fatalf("%s: pixel %d = %v", name, i, got[i*4:][:4])
			}
		}
	}
	idx := rtDraw(p, vbuf, 6, 4, 4)
	idx.Kind, idx.Index, idx.BaseVertex = driver.DrawIndexed, &driver.IndexBinding{Buffer: ib, Size: 12, Format: driver.IndexUint16}, 1
	check("indexed", idx)
	ind := idx
	ind.Kind, ind.Indirect, ind.IndirectOffset, ind.DrawCount = driver.DrawIndexedIndirect, ib, 32, 1
	check("indexed indirect", ind)
}

func TestSwapchainOnHeadlessLayer(t *testing.T) {
	d := mtlTestDevice(t)
	sd, ok := d.(driver.SurfaceDevice)
	if !ok {
		t.Fatal("the Metal device must implement driver.SurfaceDevice")
	}
	if !objc.QuartzAvailable() {
		t.Skip("QuartzCore is not available")
	}
	var layer objc.ID
	objc.Pool(func() { layer = objc.Retain(objc.Msg(objc.Class("CAMetalLayer"), objc.NewSel("layer"))) })
	defer objc.Release(layer)
	if layer == 0 {
		t.Skip("cannot make a CAMetalLayer here")
	}
	if _, err := sd.CreateSwapchain(driver.SwapchainDesc{Source: driver.SurfaceSource{Kind: driver.SurfaceX11}, Width: 4, Height: 4}); err == nil {
		t.Fatal("an X11 source must be refused")
	}
	sc, err := sd.CreateSwapchain(driver.SwapchainDesc{Source: driver.SurfaceSource{Kind: driver.SurfaceMetal, Display: layer}, Width: 32, Height: 16, Extra: driver.TextureCopySrc})
	if err != nil {
		t.Fatal(err)
	}
	defer sc.Close()
	if w, h := sc.Size(); w != 32 || h != 16 || sc.Format() != driver.FormatBgra8Unorm {
		t.Fatalf("size %dx%d format %v", w, h, sc.Format())
	}
	vb := rtVertices(t, d, rtQuad(0, 1, 0, 1))
	p := rtPipeline(t, d, func(c *driver.GraphicsPipelineDesc) { c.Colors[0].Format = driver.FormatBgra8Unorm })
	frame := func(w, h uint32) []byte {
		t.Helper()
		tex, st, err := sc.Acquire(time.Second)
		if err != nil || st != driver.AcquireReady {
			t.Fatalf("acquire: %v %v", st, err)
		}
		pass := driver.RenderPass{Width: w, Height: h, Samples: 1,
			Colors: []driver.ColorAttachment{{View: rtView(tex), Load: driver.LoadClear, Clear: [4]float64{1, 0, 0, 1}}},
			Draws:  []driver.Draw{rtDraw(p, vb, 6, w, h)}}
		buf, err := d.CreateBuffer(driver.BufferDesc{Size: uint64(w * h * 4), Usage: driver.BufferCopyDst | driver.BufferCopySrc})
		if err != nil {
			t.Fatal(err)
		}
		defer buf.Close()
		cp := driver.CopyTextureToBuffer{Src: tex, Dst: buf, Region: driver.TextureRegion{Width: w, Height: h, Depth: 1}, Layout: driver.BufferTextureCopy{BytesPerRow: uint64(w * 4), RowsPerImage: uint64(h)}}
		if err := d.Submit([]driver.Command{pass, cp}); err != nil {
			t.Fatal(err)
		}
		out := make([]byte, w*h*4)
		pd, err := d.Read(buf, 0, out)
		if err != nil {
			t.Fatal(err)
		}
		mtlWait(t, pd)
		if err := sc.Present(); err != nil {
			t.Fatal(err)
		}
		return out
	}
	got := frame(32, 16)
	if !bytes.Equal(got[:4], []byte{0, 255, 0, 255}) { // BGRA: green is the second byte
		t.Fatalf("first frame pixel %v", got[:4])
	}
	sc.Resize(8, 8)
	if got = frame(8, 8); len(got) != 8*8*4 {
		t.Fatal("resize")
	}
	if w, h := sc.Size(); w != 8 || h != 8 {
		t.Fatalf("size after resize %dx%d", w, h)
	}
	// AcquireContext: a done context is refused; a context that ends while the acquire runs either loses the race (a
	// texture) or returns its error, and either way the next Acquire works and no drawable is left held.
	cs, ok := sc.(driver.ContextSwapchain)
	if !ok {
		t.Fatal("the Metal swapchain must implement driver.ContextSwapchain")
	}
	done, cancelDone := context.WithCancel(context.Background())
	cancelDone()
	if _, _, err := cs.AcquireContext(done, time.Second); !errors.Is(err, context.Canceled) {
		t.Fatalf("AcquireContext with a done context: %v", err)
	}
	for range 20 {
		ctx, cancel := context.WithCancel(context.Background())
		go cancel()
		if tex, st, err := cs.AcquireContext(ctx, time.Second); err != nil && !errors.Is(err, context.Canceled) {
			t.Fatalf("AcquireContext racing a cancel: %v", err)
		} else if err == nil && (tex == nil || st != driver.AcquireReady) {
			t.Fatalf("AcquireContext returned %v %v", tex, st)
		}
		if tex, st, err := sc.Acquire(time.Second); err != nil || st != driver.AcquireReady || tex == nil {
			t.Fatalf("Acquire after a cancelled one: %v %v", st, err)
		}
		if err := sc.Present(); err != nil {
			t.Fatal(err)
		}
	}
	if err := d.WaitIdle(context.Background()); err != nil {
		t.Fatal(err)
	}
}
