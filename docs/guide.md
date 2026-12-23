# onegpu: guide

GPU compute and rendering for Go, in pure Go. Module `recursiveai.org/go/onegpu`. No cgo: every package builds with `CGO_ENABLED=0` on Go 1.24 or later, and the module requires only `recursiveai.org/go/oneshader` and `recursiveai.org/go/internal/ffi`.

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
