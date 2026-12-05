package onegpu_test

import (
	"context"
	"errors"
	"fmt"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
)

// exampleCompute compiles the HLSL of the examples to a compute entry point. A program gets the same value from the
// code the oneshader command generates, or from oneshader.Compile.
func exampleCompute(src string) onegpu.Shader { return cmpShader(&testing.T{}, src, "main") }

const doubleSrc = `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Data;
[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { Data[id.x] = Data[id.x] * 2; }
`

// A compute dispatch is a kernel, a bind group and one call on an encoder; Run submits and waits, and ReadAs brings
// the elements back.
func ExampleDevice_Run() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend(onegpu.BackendCPU))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer dev.Close()

	data, _ := onegpu.NewTypedBufferFrom(ctx, dev, []uint32{1, 2, 3, 4})
	k, err := dev.NewKernel(exampleCompute(doubleSrc))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer k.Close()
	group, _ := k.NewBindGroup(0, onegpu.BufferEntry(0, data.Buffer))

	err = dev.Run(ctx, func(e *onegpu.Encoder) error {
		return e.Dispatch(k, k.GroupsFor(4, 1, 1), group)
	})
	if err != nil {
		fmt.Println(err)
		return
	}
	got, err := onegpu.ReadAs[uint32](ctx, data.Buffer, 0, 4)
	fmt.Println(got, err)
	// Output: [2 4 6 8] <nil>
}

// A kernel knows its workgroup size; GroupsFor rounds a thread count up to whole workgroups.
func ExampleKernel() {
	dev, _ := onegpu.Open(context.Background(), onegpu.WithBackend(onegpu.BackendCPU))
	defer dev.Close()
	k, err := dev.NewKernel(exampleCompute(doubleSrc))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer k.Close()
	fmt.Println(k.Workgroup(), k.GroupsFor(10, 1, 1))
	// Output: [4 1 1] [3 1 1]
}

// Submit does not wait; the encoder is cheap and one per goroutine. Objects it recorded may be closed right after Submit.
func ExampleEncoder_Dispatch() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend(onegpu.BackendCPU))
	defer dev.Close()
	data, _ := onegpu.NewTypedBufferFrom(ctx, dev, []uint32{5, 6, 7, 8})
	k, _ := dev.NewKernel(exampleCompute(doubleSrc))
	group, _ := k.NewBindGroup(0, onegpu.BufferEntry(0, data.Buffer))

	enc, _ := dev.NewEncoder()
	_ = enc.Dispatch(k, [3]uint32{1, 1, 1}, group)
	_ = enc.Dispatch(k, [3]uint32{1, 1, 1}, group) // the second sees the first's writes
	_ = dev.Submit(ctx, enc)
	_ = group.Close()
	_ = k.Close()

	got, _ := onegpu.ReadAs[uint32](ctx, data.Buffer, 0, 4)
	fmt.Println(got, enc.Stats().Dispatches)
	// Output: [20 24 28 32] 2
}

const sampleSrc = `
[[vk::binding(0, 0)]] Texture2D<float4> Tex;
[[vk::binding(1, 0)]] SamplerState Smp;
[[vk::binding(2, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(1, 1, 1)]
void main() {
	Out[0] = Tex.SampleLevel(Smp, float2(0.25, 0.5), 0);
	Out[1] = Tex.SampleLevel(Smp, float2(0.75, 0.5), 0);
}
`

// A texture, a sampler and a buffer in one bind group: the shader samples the two texels of a 2x1 image.
func ExampleDevice_NewSampler() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend(onegpu.BackendCPU))
	defer dev.Close()

	tex, err := dev.NewTexture(onegpu.Texture2D(2, 1, onegpu.FormatRgba8Unorm, onegpu.TextureSampled|onegpu.TextureCopyDst))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer tex.Close()
	red, blue := []byte{255, 0, 0, 255}, []byte{0, 0, 255, 255}
	_ = dev.WriteTexture(ctx, tex, tex.Level(0, 0), append(red, blue...))
	smp, _ := dev.NewSampler(onegpu.SamplerDesc{}) // nearest filtering, clamped edges
	defer smp.Close()
	out, _ := onegpu.NewTypedBuffer[float32](dev, 8)

	k, _ := dev.NewKernel(exampleCompute(sampleSrc))
	defer k.Close()
	group, _ := k.NewBindGroup(0, onegpu.TextureEntry(0, tex), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out.Buffer))
	_ = dev.Run(ctx, func(e *onegpu.Encoder) error { return e.Dispatch(k, [3]uint32{1, 1, 1}, group) })

	got, _ := onegpu.ReadAs[float32](ctx, out.Buffer, 0, 8)
	fmt.Println(got[:4], got[4:])
	// Output: [1 0 0 1] [0 0 1 1]
}

// A compute pass is timed by naming two slots of a timestamp set. The CPU backend has no GPU clock and says so; on a
// GPU the nanoseconds are there once the submission has finished.
func ExampleComputePassDesc() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend(onegpu.BackendCPU))
	defer dev.Close()

	set, err := dev.NewTimestampSet(2)
	if err != nil {
		var u *onegpu.UnsupportedError
		fmt.Println(errors.Is(err, onegpu.ErrUnsupported), errors.As(err, &u) && u.Capability == onegpu.CapabilityTimestamps)
		return
	}
	defer set.Close()

	enc, _ := dev.NewEncoder()
	pass, _ := enc.BeginComputePass(onegpu.ComputePassDesc{Timestamps: &onegpu.PassTimestamps{Set: set, Begin: 0, End: 1}})
	// ... SetPipeline, SetBindGroup, Dispatch ...
	_ = pass.End()
	_ = dev.Submit(ctx, enc)
	_ = dev.WaitIdle(ctx)

	var ns [2]uint64
	for {
		ready, err := dev.ReadTimestamps(set, 0, ns[:]) // like Pending.Poll: not ready is (false, nil)
		if err != nil || ready {
			break
		}
		time.Sleep(time.Millisecond)
	}
	fmt.Println("pass took", ns[1]-ns[0], "ns")
	// Output: true true
}

// A window's frame loop: Acquire, render, Present. The handles come from the windowing library; this example does not
// run because it needs a window.
func ExampleSwapchain() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx)
	if err != nil {
		return
	}
	defer dev.Close()

	var display uintptr // the X11 Display* of the window system connection
	var window uint64   // the window id
	sc, err := dev.NewSwapchain(onegpu.SurfaceFromX11(onegpu.X11Window{Display: display, Window: window}),
		onegpu.SwapchainDesc{Width: 800, Height: 600})
	if err != nil {
		return
	}
	defer sc.Close()

	for frame := 0; frame < 3; frame++ {
		back, err := sc.Acquire(ctx)
		if errors.Is(err, onegpu.ErrFrameSkipped) {
			continue // the window is not showing; try again next frame
		}
		if err != nil {
			return
		}
		enc, _ := dev.NewEncoder()
		pass, _ := enc.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{
			{Texture: back, Load: onegpu.LoadClear, Clear: [4]float64{0.1, 0.2, 0.3, 1}},
		}})
		_ = pass.End()
		_ = dev.Submit(ctx, enc)
		_ = sc.Present()
	}
}
