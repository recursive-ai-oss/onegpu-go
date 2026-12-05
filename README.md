# onegpu-go

GPU compute and rendering for Go, in pure Go. Module `recursiveai.org/go/onegpu`. No cgo: every package builds with `CGO_ENABLED=0` on Go 1.24 or later, and the module requires only `recursiveai.org/go/oneshader`.

It creates devices and buffers, textures and samplers, compute and graphics pipelines, command encoders, readback, timestamps and window presentation, on Vulkan (Linux, Windows), Metal (macOS), Direct3D 12 (Windows) and WebGPU (browsers). Each GPU backend calls the platform's own driver through a foreign-function layer written for this library. A CPU backend sits behind the same interface for machines with no GPU, so one program runs everywhere. Shaders are HLSL compiled by [`recursiveai.org/go/oneshader`](https://recursiveai.org/go/oneshader); a pipeline is built from its output and checked against its reflection. Package `kernels` holds ready-made compute kernels (GEMM, convolution, attention, reductions and more) with a fast and a deterministic mode.

Status: 1.0.0, not yet tagged.

## Install

```
go get recursiveai.org/go/onegpu
```

## Quick start

```go
ctx := context.Background()
dev, err := onegpu.Open(ctx) // the platform's GPU, else the CPU backend; onegpu.WithBackend(onegpu.BackendCPU) forces the CPU
if err != nil {
	log.Fatal(err)
}
defer dev.Close()

in, _ := onegpu.NewTypedBufferFrom(ctx, dev, []float32{1, 2, 3, 4})
out, _ := onegpu.NewTypedBuffer[float32](dev, 4)
k, _ := dev.NewKernel(shader) // a compute entry point compiled by oneshader
g, _ := k.NewBindGroup(0, onegpu.BufferEntry(0, in.Buffer), onegpu.BufferEntry(1, out.Buffer))

err = dev.Run(ctx, func(e *onegpu.Encoder) error {
	return e.Dispatch(k, k.GroupsFor(4, 1, 1), g)
})
result, err := onegpu.ReadAs[float32](ctx, out.Buffer, 0, 4)
```

Drawing is as short: `dev.NewRenderPipeline(vertexShader, pixelShader, colorTargets)` reads the pipeline layout and the vertex layout from the shaders, and `dev.ReadTextureRGBA` returns a render target as an `*image.RGBA`. The package documentation (`go doc recursiveai.org/go/onegpu`) covers lifetime and concurrency rules, errors and the environment variables.

## Two API layers

**The happy path** is the root package: `Open` (a device on the best backend, or the CPU), `Device.NewKernel` (a compute pipeline and its layout from one compiled entry point), `NewTypedBuffer` and `NewTypedBufferFrom`, `Device.Run` with `Encoder.Dispatch` (record, submit and wait), `ReadAs` (typed readback), and `Device.NewRenderPipeline` with `Device.ReadTextureRGBA` for drawing. It is built on the low level, not beside it.

**The low level** is the same package taken step by step: `NewShaderModule`, `NewPipelineLayout`, `NewComputePipeline`, `NewGraphicsPipeline` and `NewBindGroup` with explicit layouts; encoders, compute and render passes with load and store operations, MSAA resolve, indirect dispatch and draws, push constants, timestamp sets; asynchronous readback; swapchains. Package `driver` declares the interface every backend implements and the shared value types (formats, capabilities, descriptors); it is not a plugin point.

## Backends

| Backend | Where it runs | Compute | Textures and samplers | Render | Present to a window | Timestamps |
|---|---|---|---|---|---|---|
| `vulkan` | Linux and Windows, amd64 and arm64 | yes | yes | yes | X11, Wayland, Win32 | if the device reports them |
| `metal` | macOS on Apple silicon | yes | yes | yes | `CAMetalLayer` | if the device reports them |
| `d3d12` | Windows, amd64 | yes | yes | yes | Win32 | if the device reports them |
| `webgpu` | browsers (`GOOS=js GOARCH=wasm`) | yes | yes | yes | canvas | no |
| `cpu` | everywhere | yes | yes | yes (a software rasterizer) | no | no |

`Open` tries the platform's backend first (Vulkan on Linux, Metal on macOS, Direct3D 12 then Vulkan on Windows, WebGPU in a browser) and falls back to the CPU backend when there is no adapter. Choose another with `WithBackend` or the `ONEGPU_BACKEND` variable (`cpu`, `vulkan`, `metal`, `d3d12`, `webgpu`), or leave out the GPU backends altogether with the `onegpu_nogpu` build tag (see Limits); `Adapters` lists what is there, `Selected` says what `Open` would pick and why it may not work.

## Kernels

Package `kernels` implements the operators that machine-learning inference needs, with the semantics of the ONNX operator set, on every backend. Each family is made from a device, builds its pipelines on first use, records into your encoder and allocates nothing per call once warm.

- Matrix products: `Gemm` (float32, float16 and bfloat16 inputs with float32 accumulation, batched, strided; matrix hardware where the device has it, a portable tile elsewhere) and `Int8Gemm` (exact int32 accumulation).
- `Attention` (fused, with masks, causal and key lengths, several head layouts) and `Recurrent` (RNN, GRU and LSTM, all directions).
- `Conv` (convolution and transposed convolution), `ConvInteger`, `Pool` and `Resize`.
- `Elementwise`, `Integer` (integer and bool tensors), `Reduce`, `Softmax` and `Norm` (layer and RMS).
- `Transpose`, `Layout`, `Gather`, `Scatter` (with `IndexStatus` for out-of-range indices) and `Quant` (quantize and dequantize).

`Fast` is the default. `Deterministic` fixes the order of every reduction, with no float atomics and no subgroup float arithmetic, so two runs on one device give the same bits (not the same bits across devices). `NewGemm`, `NewAttention`, `NewRecurrent`, `NewReduce`, `NewSoftmax` and `NewNorm` take the mode; the other families have one variant whose bits do not depend on it. Errors are `*onegpu.ShapeError` (a bad argument, naming the operation) or `*onegpu.UnsupportedError` (the device lacks a capability).

## Speed

Benchmark numbers are added at release.

## Limits

- **GPU builds on Linux link dynamically against glibc.** The Vulkan backend reaches the system driver through the C library without cgo (`dlopen` and a few thread and environment functions), so a program that imports `onegpu` on linux/amd64 or linux/arm64 is a dynamically linked executable that needs `libc.so.6` and a dynamic loader. It runs on glibc systems whether or not `libdl` and `libpthread` are separate files (before and after glibc 2.34). It does not run on musl (Alpine) or in an empty container image such as `scratch` or a static distroless image.
- **`-tags onegpu_nogpu` gives a static CPU-only build.** The tag drops every GPU backend and the foreign-function layer; `CGO_ENABLED=0 go build -tags onegpu_nogpu` produces a statically linked executable on Linux, and `Open` then offers the CPU backend only.
- The Linux call mechanism relies on the Go runtime's own hooks for threads created by a C library. It is checked against Go 1.24, 1.25 and 1.26; a newer Go release that changes those hooks fails to build or fails its start-up tests rather than misbehaving.
- On Direct3D 12, three kinds of copy run through the host rather than on the queue, so they cost a round trip: generating mip levels, copies within one texture, and copies of `Depth32FloatStencil8` (D3D12 stores its depth and stencil planes separately). The D3D12 debug layer (the Graphics Tools feature of Windows) is used when validation is requested; `ONEGPU_D3D12_GPU_VALIDATION=1` adds GPU-based validation.
- **CPU backend rendering bounds.** The software rasterizer shades every vertex of a draw instance before it assembles primitives, so it refuses a draw instance over 1,048,576 vertices (or indices) and a render pass over 4,194,304 vertex shader invocations in total (vertices times instances, indirect draws included); the submission then fails with `ErrCommandFailed`. Counts read from an indirect buffer can't be checked earlier.
- **Kernel windows.** `Conv` (convolution and transposed convolution) and `Pool` refuse a window over 65,536 elements along an axis (dilation included) or over 4,194,304 taps, with a `*onegpu.ShapeError`.
- **CPU backend never finishing.** A CPU submission runs on the calling goroutine before `Submit` returns, so there is no pending GPU work to lose and `ReadBufferAsync` after `Submit` is already complete. A shader that never finishes is still stopped: cancelling the `Submit` context returns `ctx.Err()`, `Device.Close` and `Device.SimulateLoss` end it with the `*DeviceLostError` (reasons destroyed and simulated), and an invocation that takes more than 2^31 branches (about a minute of looping; 2^26 in a vertex or pixel shader) ends the submission with `ErrDeviceLost` reason `LostNoProgress`, the part a GPU's watchdog plays. Output the stopped shader had already written stays in its buffers.
- **Device loss.** A wait that sees no submission finish for 10 seconds on a hardware adapter declares the device lost (`ErrDeviceLost`, reason `LostNoProgress`), because a driver reset may never return an error. Software adapters (lavapipe, the CPU backend) have no limit by default, since a slow submission there is legitimate. `WithLostTimeout`, `WithoutLostTimeout` and `ONEGPU_DEVICE_LOST_TIMEOUT` (seconds, `0` or `inf` for none) change it. After a loss every call returns the same `*DeviceLostError` and `Device.Done` is closed.
- **`unsafe`.** Only the backend packages under `internal/backend` (Vulkan, Metal, Direct3D 12 and the foreign-function layer they share) import `unsafe`, to call the platform drivers. Pointers handed to a driver are pinned or driver-allocated, and every size, offset and count is checked in Go first. The root package, `kernels`, `driver`, the CPU backend and the WebGPU backend do not import it.
- Window handles passed to `NewSwapchain` are not validated beyond being nonzero; the window must outlive the swapchain.

## Licence

Licensed under either of the MIT licence (`LICENSE-MIT`) or the Apache License, Version 2.0 (`LICENSE-APACHE`), at your option. Copyright Recursive AI, LLC.
