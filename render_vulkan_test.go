//go:build (linux && !android && (amd64 || arm64)) || windows

package onegpu_test

import (
	"bytes"
	"context"
	"errors"
	"testing"
	"time"

	"recursiveai.org/go/oneshader"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/internal/backend/x11"
)

// rvColorSrc is a pass-through color shader pair without a point size (the CPU helper's one declares a point size at the
// color's location, which Vulkan's SPIR-V rules reject).
const rvColorSrc = `
struct VSIn { [[vk::location(0)]] float3 pos : POSITION; [[vk::location(1)]] float4 color : COLOR0; };
struct VSOut { float4 pos : SV_Position; [[vk::location(0)]] float4 color : COLOR0; };
VSOut vs(VSIn i) { VSOut o; o.pos = float4(i.pos, 1.0); o.color = i.color; return o; }
float4 ps([[vk::location(0)]] float4 color : COLOR0) : SV_Target { return color; }
`

// A full-screen triangle pair of one color, with alpha blending over a cleared target: every pixel has a value that
// follows from the blend equation, so the result is exact on any rasterizer.
func TestVulkanDrawBlendFullscreen(t *testing.T) {
	d := cvOpen(t)
	vs, ps := rdShader(t, rvColorSrc, "vs", oneshader.StageVertex), rdShader(t, rvColorSrc, "ps", oneshader.StagePixel)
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
		v = append(v, rdFloats(p[0], p[1], 0, 1, 0, 0, 0.5)...)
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
	// 0.5 encodes to 127 or 128 depending on the rounding of the blend; both are the same value to the spec's tolerance.
	for i := 0; i < len(got); i += 4 {
		r, g, b, a := got[i], got[i+1], got[i+2], got[i+3]
		if r < 127 || r > 128 || g != 0 || b < 127 || b > 128 || a != 255 {
			t.Fatalf("pixel %d is %v, want about [128 0 128 255]", i/4, got[i:i+4])
		}
	}
}

// A swapchain on an X window: frames present, a resize rebuilds, and a destroyed window is a surface-lost error.
func TestVulkanSwapchainX11(t *testing.T) {
	name := cvOnXServer(t)
	if name == "" {
		return // the child ran the test
	}
	dpy, err := x11.Open(name)
	if err != nil {
		t.Skipf("no X connection: %v", err)
	}
	defer dpy.Close()
	d := cvOpen(t)
	win, err := dpy.CreateWindow(64, 48)
	if err != nil {
		t.Fatal(err)
	}
	sc, err := d.NewSwapchain(onegpu.SurfaceFromX11(onegpu.X11Window{Display: dpy.Handle(), Window: win}), onegpu.SwapchainDesc{Width: 64, Height: 48, Extra: onegpu.TextureCopySrc})
	if err != nil {
		if errors.Is(err, onegpu.ErrUnsupported) {
			t.Skipf("cannot present here: %v", err)
		}
		t.Fatal(err)
	}
	defer sc.Close()
	frame := func(color [4]float64, w, h uint32) {
		t.Helper()
		tex, err := sc.Acquire(context.Background())
		if err != nil {
			t.Fatalf("acquire: %v", err)
		}
		if tex.Width() != w || tex.Height() != h {
			t.Fatalf("backbuffer is %dx%d, want %dx%d", tex.Width(), tex.Height(), w, h)
		}
		enc, err := d.NewEncoder()
		if err != nil {
			t.Fatal(err)
		}
		if err := enc.ClearTexture(tex, 0, 0, color); err != nil {
			t.Fatal(err)
		}
		if err := d.Submit(context.Background(), enc); err != nil {
			t.Fatal(err)
		}
		got := make([]byte, tex.LevelBytes(0))
		if err := d.ReadTexture(context.Background(), tex, tex.Level(0, 0), got); err != nil {
			t.Fatal(err)
		}
		px := got[:4]
		if tex.Format() == onegpu.FormatBgra8Unorm {
			px = []byte{got[2], got[1], got[0], got[3]}
		}
		if !bytes.Equal(px, []byte{byte(color[0] * 255), byte(color[1] * 255), byte(color[2] * 255), 255}) {
			t.Fatalf("first pixel is %v for clear %v", px, color)
		}
		if err := sc.Present(); err != nil {
			t.Fatal(err)
		}
	}
	frame([4]float64{1, 0, 0, 1}, 64, 48)
	frame([4]float64{0, 1, 0, 1}, 64, 48)
	if err := dpy.Resize(win, 100, 80); err != nil {
		t.Fatal(err)
	}
	if err := sc.Resize(100, 80); err != nil {
		t.Fatal(err)
	}
	frame([4]float64{0, 0, 1, 1}, 100, 80)
	// Acquire with a context: a done context is refused and leaves the swapchain as it was; a live one acquires like Acquire.
	done, cancelDone := context.WithCancel(context.Background())
	cancelDone()
	if _, err := sc.Acquire(done); !errors.Is(err, context.Canceled) {
		t.Fatalf("Acquire with a done context: %v", err)
	}
	live, cancelLive := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancelLive()
	if _, err := sc.Acquire(live); err != nil {
		t.Fatalf("Acquire after a refused one: %v", err)
	}
	if err := sc.Present(); err != nil {
		t.Fatal(err)
	}
	if err := dpy.Destroy(win); err != nil {
		t.Fatal(err)
	}
	var lost error
	for range 3 {
		if _, lost = sc.Acquire(context.Background()); lost != nil {
			break
		}
		_ = sc.Present()
		time.Sleep(10 * time.Millisecond)
	}
	if !errors.Is(lost, onegpu.ErrSurfaceLost) {
		t.Fatalf("acquire on a destroyed window: %v, want a surface-lost error", lost)
	}
}

// Indicative frame costs on a Vulkan device: 10k textured quads at 1080p and a full-screen fill.
func BenchmarkVulkanRender1080pQuads10k(b *testing.B) {
	f := quadsFrameOn(b, cvOpen(b), 1920, 1080, 10000, 16, 1)
	f.draw(b)
	f.check(b, 8, 8)
	b.ReportAllocs()
	for b.Loop() {
		f.draw(b)
		f.waitIdle(b) // a frame is done when the GPU is
	}
}

func BenchmarkVulkanRenderFillRate1080p(b *testing.B) {
	f := quadsFrameOn(b, cvOpen(b), 1920, 1080, 1, 1920, 1)
	f.draw(b)
	f.check(b, 960, 1)
	b.ReportAllocs()
	for b.Loop() {
		f.draw(b)
		f.waitIdle(b) // a frame is done when the GPU is
	}
}

func (f *benchFrame) waitIdle(b *testing.B) {
	b.Helper()
	if err := f.d.WaitIdle(context.Background()); err != nil {
		b.Fatal(err)
	}
}
