package cpu

import (
	"encoding/binary"
	"errors"
	"math"
	"testing"

	"recursiveai.org/go/onegpu/driver"
)

// regTriangleDraw returns a pipeline that draws a triangle list with the vertex shader of the fuzz targets.
func regTriangleDraw(t *testing.T, depthOnly bool) (driver.GraphicsPipeline, *buffer) {
	d := fzDevice(t)
	sh := fzCompiled(t)
	lay, err := d.CreatePipelineLayout(driver.PipelineLayoutDesc{})
	if err != nil {
		t.Fatal(err)
	}
	desc := driver.GraphicsPipelineDesc{Layout: lay, Samples: 1,
		Vertex:        driver.ShaderCode{Entry: "main", Code: [driver.NumCodeTargets][]byte{driver.CodeIR: sh.vs}},
		VertexBuffers: []driver.VertexBufferLayout{{Stride: 36, Attributes: []driver.VertexAttribute{{Location: 0, Format: "float32x3"}, {Location: 1, Format: "float32x4", Offset: 12}, {Location: 2, Format: "float32x2", Offset: 28}}}}}
	if depthOnly {
		desc.Depth = &driver.DepthStencilState{Format: driver.FormatDepth32Float, DepthCompare: driver.CompareAlways, DepthWrite: true}
	} else {
		desc.HasPixel = true
		desc.Pixel = driver.ShaderCode{Entry: "main", Code: [driver.NumCodeTargets][]byte{driver.CodeIR: sh.ps1}}
		desc.Colors = []driver.ColorTarget{{Format: driver.FormatRgba8Unorm, Mask: driver.ColorWriteAll}}
	}
	pipe, err := d.CreateGraphicsPipeline(desc)
	if err != nil {
		t.Fatal(err)
	}
	vb := fzBuffer(t, d, 36*8, fzAllUsage, 1)
	verts := [][3]float32{{-1, -1, 0.5}, {1, -1, 0.5}, {0, 1, 0.5}}
	data := make([]byte, 36*8)
	for i, v := range verts {
		for k, f := range v {
			binary.LittleEndian.PutUint32(data[36*i+4*k:], math.Float32bits(f))
		}
	}
	if err := d.Write(vb, 0, data); err != nil {
		t.Fatal(err)
	}
	return pipe, vb
}

// A pipeline with no pixel shader only tests and writes depth; covering a pixel used to dereference the missing shader.
func TestDepthOnlyPipelineDraws(t *testing.T) {
	d := fzDevice(t)
	pipe, vb := regTriangleDraw(t, true)
	tex, err := d.CreateTexture(driver.TextureDesc{Width: 8, Height: 8, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: driver.FormatDepth32Float, Usage: driver.TextureRenderTarget | driver.TextureCopySrc})
	if err != nil {
		t.Fatal(err)
	}
	dw := driver.Draw{Pipeline: pipe, Kind: driver.DrawDirect, Count: 3, Instances: 1, VertexBuffers: []driver.VertexBufferBinding{{Buffer: vb, Size: vb.size}},
		Viewport: driver.Viewport{Width: 8, Height: 8, MaxDepth: 1}, Scissor: driver.ScissorRect{Width: 8, Height: 8}}
	pass := driver.RenderPass{Width: 8, Height: 8, Samples: 1, Depth: &driver.DepthAttachment{View: driver.TextureView{Texture: tex, Kind: driver.View2D, MipCount: 1, LayerCount: 1},
		DepthLoad: driver.LoadClear, ClearDepth: 1}, Draws: []driver.Draw{dw}}
	if err := d.Submit([]driver.Command{pass}); err != nil {
		t.Fatal(err)
	}
	// The triangle covers the middle of the target at depth 0.5.
	if got := tex.(*texture).img.Texel(0, 0, 4, 4, 0, 0).F[0]; got != 0.5 {
		t.Fatalf("depth at the centre = %v, want 0.5", got)
	}
}

// An indirect draw reads its counts from a buffer the root cannot check; a count of tens of millions of vertices must end
// the submission with a command failure rather than allocate gigabytes.
func TestIndirectDrawCountBounded(t *testing.T) {
	d := fzDevice(t)
	pipe, vb := regTriangleDraw(t, false)
	tex, err := d.CreateTexture(driver.TextureDesc{Width: 8, Height: 8, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: driver.FormatRgba8Unorm, Usage: driver.TextureRenderTarget})
	if err != nil {
		t.Fatal(err)
	}
	ib := fzBuffer(t, d, 16, fzAllUsage, 0)
	for _, count := range []uint32{maxDrawVertices + 1, 1 << 26, 0xffffffff} {
		var rec [16]byte
		binary.LittleEndian.PutUint32(rec[0:], count)
		binary.LittleEndian.PutUint32(rec[4:], 1)
		if err := d.Write(ib, 0, rec[:]); err != nil {
			t.Fatal(err)
		}
		dw := driver.Draw{Pipeline: pipe, Kind: driver.DrawIndirect, Indirect: ib, DrawCount: 1, VertexBuffers: []driver.VertexBufferBinding{{Buffer: vb, Size: vb.size}},
			Viewport: driver.Viewport{Width: 8, Height: 8, MaxDepth: 1}, Scissor: driver.ScissorRect{Width: 8, Height: 8}}
		pass := driver.RenderPass{Width: 8, Height: 8, Samples: 1, Colors: []driver.ColorAttachment{{View: driver.TextureView{Texture: tex, Kind: driver.View2D, MipCount: 1, LayerCount: 1}, Load: driver.LoadClear}}, Draws: []driver.Draw{dw}}
		if err := d.Submit([]driver.Command{pass}); !errors.Is(err, driver.ErrCommandFailed) {
			t.Fatalf("count %d: err = %v, want ErrCommandFailed", count, err)
		}
	}
}

// Counts and instance numbers of an indirect draw multiply: a draw whose product is far over the pass budget must end the
// submission with a command failure instead of shading for minutes.
func TestPassVertexBudget(t *testing.T) {
	d := fzDevice(t)
	pipe, vb := regTriangleDraw(t, false)
	tex, err := d.CreateTexture(driver.TextureDesc{Width: 8, Height: 8, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: driver.FormatRgba8Unorm, Usage: driver.TextureRenderTarget})
	if err != nil {
		t.Fatal(err)
	}
	ib := fzBuffer(t, d, 16, fzAllUsage, 0)
	var rec [16]byte
	binary.LittleEndian.PutUint32(rec[0:], 12336)
	binary.LittleEndian.PutUint32(rec[4:], 0x30300002)
	if err := d.Write(ib, 0, rec[:]); err != nil {
		t.Fatal(err)
	}
	dw := driver.Draw{Pipeline: pipe, Kind: driver.DrawIndirect, Indirect: ib, DrawCount: 1, VertexBuffers: []driver.VertexBufferBinding{{Buffer: vb, Size: vb.size}},
		Viewport: driver.Viewport{Width: 8, Height: 8, MaxDepth: 1}, Scissor: driver.ScissorRect{Width: 8, Height: 8}}
	pass := driver.RenderPass{Width: 8, Height: 8, Samples: 1, Colors: []driver.ColorAttachment{{View: driver.TextureView{Texture: tex, Kind: driver.View2D, MipCount: 1, LayerCount: 1}, Load: driver.LoadClear}}, Draws: []driver.Draw{dw}}
	if err := d.Submit([]driver.Command{pass}); !errors.Is(err, driver.ErrCommandFailed) {
		t.Fatalf("err = %v, want ErrCommandFailed", err)
	}
}
