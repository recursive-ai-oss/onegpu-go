package onegpu_test

import (
	"context"
	"math"
	"testing"

	"recursiveai.org/go/oneshader"

	"recursiveai.org/go/onegpu"
)

func mathFloat32bits(f float32) uint32 { return math.Float32bits(f) }

// rdScene is a pipeline of the color shaders and a vertex buffer, ready to draw into a w x h target.
type rdScene struct {
	d   *onegpu.Device
	pl  *onegpu.GraphicsPipeline
	vb  *onegpu.Buffer
	tex *onegpu.Texture
}

func rdNewScene(t *testing.T, w, h uint32, verts []byte, mod func(*onegpu.GraphicsPipelineDesc)) *rdScene {
	t.Helper()
	d := rdDevice(t)
	vs, ps := rdShader(t, rdColorSrc, "vs", oneshader.StageVertex), rdShader(t, rdColorSrc, "ps", oneshader.StagePixel)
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
	desc := onegpu.GraphicsPipelineDesc{Layout: lay, Vertex: vm, Pixel: pm, VertexBuffers: []onegpu.VertexBufferLayout{vl},
		Colors: []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm}}}
	if mod != nil {
		mod(&desc)
	}
	pl, err := d.NewGraphicsPipeline(desc)
	if err != nil {
		t.Fatal(err)
	}
	vb, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(len(verts)), Usage: onegpu.BufferVertex | onegpu.BufferCopyDst})
	if err != nil {
		t.Fatal(err)
	}
	if err := d.WriteBuffer(context.Background(), vb, 0, verts); err != nil {
		t.Fatal(err)
	}
	tex, err := d.NewTexture(onegpu.Texture2D(w, h, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc))
	if err != nil {
		t.Fatal(err)
	}
	return &rdScene{d, pl, vb, tex}
}

func (s *rdScene) read(t *testing.T) []byte {
	t.Helper()
	b := make([]byte, s.tex.LevelBytes(0))
	err := s.d.ReadTexture(context.Background(), s.tex, s.tex.Level(0, 0), b)
	if err != nil {
		t.Fatal(err)
	}
	return b
}

// A triangle that covers the lower-left half of a 4x4 target, in clip space with +Y up.
func TestRenderTriangle(t *testing.T) {
	// Vertices: (-1,-1) (-1,1) (1,-1) in clip space: the lower-left half of the screen (y up).
	var v []byte
	v = append(v, rdFloats(-1, -1, 0, 1, 0, 0, 1)...)
	v = append(v, rdFloats(-1, 1, 0, 1, 0, 0, 1)...)
	v = append(v, rdFloats(1, -1, 0, 1, 0, 0, 1)...)
	s := rdNewScene(t, 4, 4, v, nil)
	e, _ := s.d.NewEncoder()
	p, err := e.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{{Texture: s.tex, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}}}})
	if err != nil {
		t.Fatal(err)
	}
	if err := p.SetPipeline(s.pl); err != nil {
		t.Fatal(err)
	}
	if err := p.SetVertexBuffer(0, s.vb, 0, 0); err != nil {
		t.Fatal(err)
	}
	if err := p.Draw(3, 1, 0, 0); err != nil {
		t.Fatal(err)
	}
	if err := p.End(); err != nil {
		t.Fatal(err)
	}
	if err := s.d.Submit(context.Background(), e); err != nil {
		t.Fatal(err)
	}
	px := s.read(t)
	// The triangle's hypotenuse runs from the top-right to the bottom-left of the screen... lower-left half is covered.
	at := func(x, y int) [4]byte { o := (y*4 + x) * 4; return [4]byte{px[o], px[o+1], px[o+2], px[o+3]} }
	if got := at(0, 3); got != [4]byte{255, 0, 0, 255} {
		t.Errorf("(0,3) = %v, want red", got)
	}
	if got := at(3, 0); got != [4]byte{0, 0, 0, 255} {
		t.Errorf("(3,0) = %v, want black", got)
	}
}
