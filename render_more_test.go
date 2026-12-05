package onegpu_test

import (
	"context"
	"errors"
	"testing"

	"recursiveai.org/go/onegpu"
)

// quad is two triangles over the clip-space rectangle [x0,x1] x [y0,y1] at depth z, one color.
func quad(x0, y0, x1, y1, z float32, c [4]float32) []byte {
	var v []byte
	for _, p := range [][2]float32{{x0, y1}, {x0, y0}, {x1, y0}, {x0, y1}, {x1, y0}, {x1, y1}} {
		v = append(v, rdFloats(p[0], p[1], z, c[0], c[1], c[2], c[3])...)
	}
	return v
}

// frame draws each vertex list in order with pipeline pl into tex (cleared to clear), one pass, and returns its pixels.
type frameDraw struct {
	verts []byte
	// setup runs after the vertex buffer is set; with custom, it records the draw itself.
	setup  func(p *onegpu.RenderPass)
	custom bool
}

func rdFrame(t *testing.T, s *rdScene, pass onegpu.RenderPassDesc, draws []frameDraw) []byte {
	t.Helper()
	e, err := s.d.NewEncoder()
	if err != nil {
		t.Fatal(err)
	}
	p, err := e.BeginRenderPass(pass)
	if err != nil {
		t.Fatal(err)
	}
	if err := p.SetPipeline(s.pl); err != nil {
		t.Fatal(err)
	}
	for _, d := range draws {
		vb, err := s.d.NewBuffer(onegpu.BufferDesc{Size: uint64(len(d.verts)), Usage: onegpu.BufferVertex | onegpu.BufferCopyDst})
		if err != nil {
			t.Fatal(err)
		}
		if err := s.d.WriteBuffer(context.Background(), vb, 0, d.verts); err != nil {
			t.Fatal(err)
		}
		if err := p.SetVertexBuffer(0, vb, 0, 0); err != nil {
			t.Fatal(err)
		}
		if d.setup != nil {
			d.setup(p)
		}
		if d.custom {
			continue
		}
		if err := p.Draw(uint32(len(d.verts)/28), 1, 0, 0); err != nil {
			t.Fatal(err)
		}
	}
	if err := p.End(); err != nil {
		t.Fatal(err)
	}
	if err := s.d.Submit(context.Background(), e); err != nil {
		t.Fatal(err)
	}
	return s.read(t)
}

func rgba(px []byte, w, x, y int) [4]byte {
	o := (y*w + x) * 4
	return [4]byte{px[o], px[o+1], px[o+2], px[o+3]}
}

func clearTo(tex *onegpu.Texture, c [4]float64) onegpu.RenderPassDesc {
	return onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{{Texture: tex, Load: onegpu.LoadClear, Clear: c}}}
}

func scene(t *testing.T, w, h uint32, mod func(*onegpu.GraphicsPipelineDesc)) *rdScene {
	return rdNewScene(t, w, h, rdFloats(0), mod)
}

func TestRenderQuadKeepsShaderAlpha(t *testing.T) {
	s := scene(t, 8, 8, nil)
	px := rdFrame(t, s, clearTo(s.tex, [4]float64{0, 0, 0, 0}), []frameDraw{{verts: quad(-1, -1, 1, 1, 0, [4]float32{1, 0, 0, 1})}})
	for y := 0; y < 8; y++ {
		for x := 0; x < 8; x++ {
			if got := rgba(px, 8, x, y); got != [4]byte{255, 0, 0, 255} {
				t.Fatalf("(%d,%d) = %v, want opaque red", x, y, got)
			}
		}
	}
}

func TestRenderLineList(t *testing.T) {
	// A horizontal line at clip y 0.4375 is window y 2.25 on an 8-pixel target: its one-pixel width covers row 2 only.
	s := scene(t, 8, 8, func(d *onegpu.GraphicsPipelineDesc) { d.Topology = onegpu.PrimitiveLineList })
	var v []byte
	v = append(v, rdFloats(-1, 0.4375, 0, 1, 0, 1, 1)...)
	v = append(v, rdFloats(1, 0.4375, 0, 1, 0, 1, 1)...)
	px := rdFrame(t, s, clearTo(s.tex, [4]float64{0, 0, 0, 1}), []frameDraw{{verts: v}})
	for _, y := range []int{1, 2, 3} {
		for x := 1; x < 7; x++ {
			want := [4]byte{0, 0, 0, 255}
			if y == 2 {
				want = [4]byte{255, 0, 255, 255}
			}
			if got := rgba(px, 8, x, y); got != want {
				t.Errorf("(%d,%d) = %v, want %v", x, y, got, want)
			}
		}
	}
}

func depthTex(t *testing.T, s *rdScene, f onegpu.Format) *onegpu.Texture {
	t.Helper()
	tex, err := s.d.NewTexture(onegpu.Texture2D(8, 8, f, onegpu.TextureRenderTarget))
	if err != nil {
		t.Fatal(err)
	}
	return tex
}

func TestRenderDepthTest(t *testing.T) {
	s := scene(t, 8, 8, func(d *onegpu.GraphicsPipelineDesc) {
		d.DepthStencil = &onegpu.DepthStencilState{Format: onegpu.FormatDepth32Float, DepthCompare: onegpu.CompareLess, DepthWrite: true}
	})
	pass := clearTo(s.tex, [4]float64{0, 0, 0, 1})
	pass.Depth = &onegpu.DepthStencilAttachment{Texture: depthTex(t, s, onegpu.FormatDepth32Float), DepthLoad: onegpu.LoadClear, ClearDepth: 1}
	red, green, blue := [4]float32{1, 0, 0, 1}, [4]float32{0, 1, 0, 1}, [4]float32{0, 0, 1, 1}
	px := rdFrame(t, s, pass, []frameDraw{
		{verts: quad(-1, -1, 1, 1, 0.5, red)},
		{verts: quad(-1, -1, 0, 1, 0.75, green)}, // behind red: rejected
		{verts: quad(0, -1, 1, 1, 0.25, blue)},   // in front of red: wins
		{verts: quad(-1, -1, 1, 1, 0.25, green)}, // equal to blue, not less: rejected there; in front of red on the left
	})
	if got := rgba(px, 8, 1, 4); got != [4]byte{0, 255, 0, 255} {
		t.Errorf("left = %v, want green (in front of red only at the last draw)", got)
	}
	if got := rgba(px, 8, 6, 4); got != [4]byte{0, 0, 255, 255} {
		t.Errorf("right = %v, want blue (an equal depth fails CompareLess)", got)
	}
}

func TestRenderBlend(t *testing.T) {
	s := scene(t, 4, 4, func(d *onegpu.GraphicsPipelineDesc) {
		d.Colors = []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm, Blend: onegpu.BlendAlpha()}}
	})
	px := rdFrame(t, s, clearTo(s.tex, [4]float64{0, 0, 1, 1}), []frameDraw{{verts: quad(-1, -1, 1, 1, 0, [4]float32{1, 0, 0, 0.5})}})
	// src*a + dst*(1-a) = (0.5, 0, 0.5) -> 128 after rounding to unorm8; alpha = 0.5 + 1*0.5 = 1.
	if got := rgba(px, 4, 2, 2); got != [4]byte{128, 0, 128, 255} {
		t.Errorf("blended = %v, want (128, 0, 128, 255)", got)
	}
}

func TestRenderWriteMask(t *testing.T) {
	s := scene(t, 4, 4, func(d *onegpu.GraphicsPipelineDesc) {
		d.Colors = []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm, WriteMask: onegpu.ColorWriteG | onegpu.ColorWriteA}}
	})
	px := rdFrame(t, s, clearTo(s.tex, [4]float64{0, 0, 1, 0}), []frameDraw{{verts: quad(-1, -1, 1, 1, 0, [4]float32{1, 1, 0, 1})}})
	if got := rgba(px, 4, 1, 1); got != [4]byte{0, 255, 255, 255} {
		t.Errorf("masked write = %v, want (0, 255, 255, 255)", got)
	}
}

func TestRenderStencil(t *testing.T) {
	// The test passes where the stored value equals the reference (0) and increments it, so a second draw over the
	// same pixels is rejected.
	s := scene(t, 8, 8, func(d *onegpu.GraphicsPipelineDesc) {
		d.DepthStencil = &onegpu.DepthStencilState{Format: onegpu.FormatDepth32FloatStencil8, StencilTest: true, StencilReadMask: 0xff, StencilWriteMask: 0xff,
			Front: onegpu.StencilFace{Compare: onegpu.CompareEqual, PassOp: onegpu.StencilIncrementClamp}}
	})
	pass := clearTo(s.tex, [4]float64{0, 0, 0, 1})
	pass.Depth = &onegpu.DepthStencilAttachment{Texture: depthTex(t, s, onegpu.FormatDepth32FloatStencil8), DepthLoad: onegpu.LoadClear, StencilLoad: onegpu.LoadClear, ClearDepth: 1}
	px := rdFrame(t, s, pass, []frameDraw{
		{verts: quad(-1, -1, 0, 1, 0.5, [4]float32{1, 0, 0, 1})},
		{verts: quad(-1, -1, 1, 1, 0.5, [4]float32{0, 1, 0, 1})},
	})
	if got := rgba(px, 8, 1, 4); got != [4]byte{255, 0, 0, 255} {
		t.Errorf("left = %v, want red (stencil 1 rejects the second draw)", got)
	}
	if got := rgba(px, 8, 6, 4); got != [4]byte{0, 255, 0, 255} {
		t.Errorf("right = %v, want green", got)
	}
}

func TestRenderMSAAResolve(t *testing.T) {
	s := scene(t, 8, 8, func(d *onegpu.GraphicsPipelineDesc) { d.SampleCount = 4 })
	ms, err := s.d.NewTexture(onegpu.TextureDesc{Width: 8, Height: 8, Depth: 1, Layers: 1, Mips: 1, SampleCount: 4, Format: onegpu.FormatRgba8Unorm, Usage: onegpu.TextureRenderTarget})
	if err != nil {
		t.Fatal(err)
	}
	pass := onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{{Texture: ms, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}, Resolve: s.tex}}}
	// The lower-left triangle: a pixel on the diagonal is covered by some, not all, of its four samples.
	v := append(rdFloats(-1, -1, 0, 1, 0, 0, 1), rdFloats(-1, 1, 0, 1, 0, 0, 1)...)
	v = append(v, rdFloats(1, -1, 0, 1, 0, 0, 1)...)
	px := rdFrame(t, s, pass, []frameDraw{{verts: v}})
	if got := rgba(px, 8, 0, 7); got != [4]byte{255, 0, 0, 255} {
		t.Errorf("inside = %v, want red", got)
	}
	if got := rgba(px, 8, 7, 0); got != [4]byte{0, 0, 0, 255} {
		t.Errorf("outside = %v, want black", got)
	}
	// The edge runs through the centers of pixels (i, i); of the standard 4x sample positions two lie below it.
	for i := 0; i < 8; i++ {
		if got := rgba(px, 8, i, i); got != [4]byte{128, 0, 0, 255} {
			t.Errorf("(%d,%d) = %v, want half covered (128, 0, 0, 255)", i, i, got)
		}
	}
}

func TestRenderIndirectDefaultStride(t *testing.T) {
	// Two draws of one triangle each from tightly packed 16-byte records (stride 0).
	s := scene(t, 8, 8, nil)
	v := append(rdFloats(-1, -1, 0, 1, 0, 0, 1), rdFloats(-1, 1, 0, 1, 0, 0, 1)...)
	v = append(v, rdFloats(1, -1, 0, 1, 0, 0, 1)...)
	args := make([]byte, 32)
	for i, w := range []uint32{3, 1, 0, 0, 0, 1, 0, 0} { // second record: zero vertices
		args[4*i], args[4*i+1], args[4*i+2], args[4*i+3] = byte(w), byte(w>>8), byte(w>>16), byte(w>>24)
	}
	ab, err := s.d.NewBuffer(onegpu.BufferDesc{Size: 32, Usage: onegpu.BufferIndirect | onegpu.BufferCopyDst})
	if err != nil {
		t.Fatal(err)
	}
	if err := s.d.WriteBuffer(context.Background(), ab, 0, args); err != nil {
		t.Fatal(err)
	}
	px := rdFrame(t, s, clearTo(s.tex, [4]float64{0, 0, 0, 1}), []frameDraw{{verts: v, custom: true, setup: func(p *onegpu.RenderPass) {
		if err := p.DrawIndirect(ab, 0, 2, 0); err != nil {
			t.Fatal(err)
		}
	}}})
	if got := rgba(px, 8, 1, 6); got != [4]byte{255, 0, 0, 255} {
		t.Errorf("first record's triangle: (1,6) = %v, want red", got)
	}
	if got := rgba(px, 8, 6, 1); got != [4]byte{0, 0, 0, 255} {
		t.Errorf("(6,1) = %v, want black", got)
	}
}

func TestRenderPassErrors(t *testing.T) {
	s := scene(t, 8, 8, nil)
	small, err := s.d.NewTexture(onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget))
	if err != nil {
		t.Fatal(err)
	}
	e, _ := s.d.NewEncoder()
	var shape *onegpu.ShapeError
	_, err = e.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{{Texture: s.tex}, {Texture: small}}})
	if !errors.As(err, &shape) {
		t.Errorf("attachments of two sizes: err = %v, want *ShapeError", err)
	}
	e, _ = s.d.NewEncoder()
	p, err := e.BeginRenderPass(clearTo(s.tex, [4]float64{}))
	if err != nil {
		t.Fatal(err)
	}
	var misuse *onegpu.MisuseError
	if err := p.Draw(3, 1, 0, 0); !errors.As(err, &misuse) {
		t.Errorf("draw without a pipeline: err = %v, want *MisuseError", err)
	}
	if err := p.End(); err != nil {
		t.Fatal(err)
	}
	if err := p.End(); !errors.As(err, &misuse) {
		t.Errorf("second End: err = %v, want *MisuseError", err)
	}
	if err := p.SetPipeline(s.pl); !errors.As(err, &misuse) {
		t.Errorf("SetPipeline after End: err = %v, want *MisuseError", err)
	}
}
