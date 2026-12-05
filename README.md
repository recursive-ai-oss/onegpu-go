# onegpu-go

GPU compute and rendering for Go, in pure Go with no cgo. Module `recursiveai.org/go/onegpu`.

Buffers, textures, samplers, compute and graphics pipelines, command encoders, readback, timestamps and presentation to a window run on Vulkan, Metal and Direct3D 12 through the platform's own driver, on WebGPU in the browser, and on a CPU backend when no GPU device is present. Shaders are HLSL compiled by `recursiveai.org/go/oneshader`. Package `kernels` holds ready-made compute kernels (GEMM, convolution, attention, reductions and more) with a fast and a deterministic mode.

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

## Backends

| Backend | Where it runs | Compute | Textures and samplers | Render | Present to a window | Timestamps |
|---|---|---|---|---|---|---|
| `vulkan` | Linux and Windows, amd64 and arm64 | yes | yes | yes | X11, Wayland, Win32 | if the device reports them |
| `metal` | macOS on Apple silicon | yes | yes | yes | `CAMetalLayer` | if the device reports them |
| `d3d12` | Windows, amd64 | yes | yes | yes | Win32 | if the device reports them |
| `webgpu` | browsers (`GOOS=js GOARCH=wasm`) | yes | yes | yes | canvas | no |
| `cpu` | everywhere | yes | yes | yes (a software rasterizer) | no | no |

`Open` tries the platform's backend first (Vulkan on Linux, Metal on macOS, Direct3D 12 then Vulkan on Windows, WebGPU in a browser) and falls back to the CPU backend when there is no adapter. Choose another with `WithBackend` or `ONEGPU_BACKEND`; `Adapters` lists what is there, `Selected` says what `Open` would pick and why it may not work.

## Limits

- **GPU builds on Linux link dynamically against glibc.** The Vulkan backend reaches the system driver through the C library without cgo (`dlopen` and a few thread and environment functions), so a program that imports `onegpu` on linux/amd64 or linux/arm64 is a dynamically linked executable that needs `libc.so.6` and a dynamic loader. It runs on glibc systems whether or not `libdl` and `libpthread` are separate files (before and after glibc 2.34). It does not run on musl (Alpine) or in an empty container image such as `scratch` or a static distroless image.
- **`-tags onegpu_nogpu` gives a static CPU-only build.** The tag drops every GPU backend and the foreign-function layer; `CGO_ENABLED=0 go build -tags onegpu_nogpu` produces a statically linked executable on Linux, and `Open` then offers the CPU backend only.
- The Linux call mechanism relies on the Go runtime's own hooks for threads created by a C library. It is checked against Go 1.24, 1.25 and 1.26; a newer Go release that changes those hooks fails to build or fails its start-up tests rather than misbehaving.
- On Direct3D 12, three kinds of copy run through the host rather than on the queue, so they cost a round trip: generating mip levels, copies within one texture, and copies of `Depth32FloatStencil8` (D3D12 stores its depth and stencil planes separately). The D3D12 debug layer (the Graphics Tools feature of Windows) is used when validation is requested; `ONEGPU_D3D12_GPU_VALIDATION=1` adds GPU-based validation.
- Window handles passed to `NewSwapchain` are not validated beyond being nonzero; the window must outlive the swapchain.

## Licence

Licensed under either of the MIT licence (`LICENSE-MIT`) or the Apache License, Version 2.0 (`LICENSE-APACHE`), at your option. Copyright Recursive AI, LLC.
