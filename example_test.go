package onegpu_test

import (
	"context"
	"errors"
	"fmt"
	"os"

	"recursiveai.org/go/onegpu"
)

// Open picks a backend and adapter; the CPU backend works everywhere. Typed buffers move fixed-size elements.
func ExampleOpen() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer dev.Close()

	buf, err := onegpu.NewTypedBufferFrom(dev, []float32{1, 2, 3, 4})
	if err != nil {
		fmt.Println(err)
		return
	}
	got := make([]float32, 4)
	if err := buf.Read(ctx, 0, got); err != nil {
		fmt.Println(err)
		return
	}
	fmt.Println(dev.Backend(), dev.Adapter().Kind, got)
	// Output: cpu software [1 2 3 4]
}

// Copies are recorded on an Encoder and run by Submit; reads wait for earlier work.
func ExampleEncoder_CopyBuffer() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	defer dev.Close()
	src, _ := onegpu.NewTypedBufferFrom(dev, []uint32{10, 20, 30, 40})
	dst, _ := onegpu.NewTypedBuffer[uint32](dev, 4)

	enc, _ := dev.NewEncoder()
	_ = enc.CopyBuffer(src.Buffer, 4, dst.Buffer, 0, 8)
	_ = dev.Submit(context.Background(), enc)

	got := make([]uint32, 4)
	_ = dst.Read(ctx, 0, got)
	fmt.Println(got)
	// Output: [20 30 0 0]
}

// Errors are values: a range outside a buffer is a *ShapeError, a lost device matches ErrDeviceLost.
func ExampleDevice_SimulateLoss() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	defer dev.Close()
	buf, _ := onegpu.NewTypedBuffer[byte](dev, 16)

	var shape *onegpu.ShapeError
	err := dev.WriteBuffer(context.Background(), buf.Buffer, 12, make([]byte, 8))
	fmt.Println(errors.As(err, &shape))

	dev.SimulateLoss()
	err = dev.WaitIdle(ctx)
	var lost *onegpu.DeviceLostError
	fmt.Println(errors.Is(err, onegpu.ErrDeviceLost), errors.As(err, &lost) && lost.Reason == onegpu.LostSimulated)
	// Output:
	// true
	// true true
}

// Selected reports the backend Open tries first and whether it can be used.
func ExampleSelected() {
	os.Setenv("ONEGPU_BACKEND", "cpu")
	defer os.Unsetenv("ONEGPU_BACKEND")
	name, unavailable := onegpu.Selected()
	fmt.Println(name, unavailable)
	// Output: cpu <nil>
}

// A render pass clears a target, draws a triangle with a graphics pipeline built from a vertex and a pixel shader, and
// the pixels are read back. The CPU backend rasterizes by the Vulkan rules, so the result is the same on every device:
// clip-space +Y is up, the framebuffer origin is the top left, and the pixel centers decide coverage.
func ExampleRenderPass() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer dev.Close()

	// exampleShaders compiles the HLSL of the examples to the vertex and pixel entry points of a pipeline.
	vs, ps := exampleShaders()
	layoutDesc, _ := onegpu.LayoutOf([]onegpu.Shader{vs, ps}, onegpu.LayoutOptions{})
	layout, _ := dev.NewPipelineLayout(layoutDesc)
	vm, _ := dev.NewShaderModule(vs)
	pm, _ := dev.NewShaderModule(ps)
	vertexLayout, _ := onegpu.VertexLayoutOf(vs) // positions and colors, read from the shader's reflection
	pipeline, err := dev.NewGraphicsPipeline(onegpu.GraphicsPipelineDesc{
		Layout: layout, Vertex: vm, Pixel: pm,
		VertexBuffers: []onegpu.VertexBufferLayout{vertexLayout},
		Colors:        []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm}},
	})
	if err != nil {
		fmt.Println(err)
		return
	}

	// Three vertices (x, y, z, r, g, b, a): the lower-left half of the target, red.
	vertices := []float32{-1, -1, 0, 1, 0, 0, 1, -1, 1, 0, 1, 0, 0, 1, 1, -1, 0, 1, 0, 0, 1}
	vb, _ := onegpu.NewTypedBufferFrom(dev, vertices, onegpu.WithBufferUsage(onegpu.BufferVertex|onegpu.BufferCopyDst))
	target, _ := dev.NewTexture(onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc))

	enc, _ := dev.NewEncoder()
	pass, err := enc.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{
		{Texture: target, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}},
	}})
	if err != nil {
		fmt.Println(err)
		return
	}
	pass.SetPipeline(pipeline)
	pass.SetVertexBuffer(0, vb.Buffer, 0, 0)
	pass.Draw(3, 1, 0, 0)
	if err := pass.End(); err != nil {
		fmt.Println(err)
		return
	}
	if err := dev.Submit(context.Background(), enc); err != nil {
		fmt.Println(err)
		return
	}

	pixels := make([]byte, target.LevelBytes(0))
	if err := dev.ReadTexture(ctx, target, target.Level(0, 0), pixels); err != nil {
		fmt.Println(err)
		return
	}
	at := func(x, y int) []byte { o := (y*4 + x) * 4; return pixels[o : o+4] }
	fmt.Println("bottom-left:", at(0, 3), "top-right:", at(3, 0))
	// Output: bottom-left: [255 0 0 255] top-right: [0 0 0 255]
}

// Writes and submissions refuse to start once the caller's context is done, so a cancelled
// request stops before it queues more work.
func ExampleDevice_Submit() {
	dev, err := onegpu.Open(context.Background(), onegpu.WithBackend("cpu"))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer dev.Close()
	buf, err := dev.NewBuffer(onegpu.BufferDesc{Size: 8, Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		fmt.Println(err)
		return
	}
	ctx, cancel := context.WithCancel(context.Background())
	fmt.Println(dev.WriteBuffer(ctx, buf, 0, []byte{1, 2, 3, 4}))
	enc, _ := dev.NewEncoder()
	cancel()
	err = dev.Submit(ctx, enc)
	fmt.Println(errors.Is(err, context.Canceled), enc.Submitted())
	// Output:
	// <nil>
	// true false
}
