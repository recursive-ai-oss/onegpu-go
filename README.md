# onegpu

[Website](https://recursiveai.org/onegpu/) · [Docs](https://recursiveai.org/onegpu/go/docs/) · [Cookbook](https://recursiveai.org/onegpu/go/cookbook/)

**GPU compute and rendering for Go, with no cgo.** One API runs on Vulkan, Metal, Direct3D 12 and WebGPU and falls back to a
CPU backend when there is no GPU, so the same program also runs on machines without one. Each GPU backend reaches the
platform's driver through this library's own foreign-function layer instead of cgo, so `CGO_ENABLED=0` builds work and no C
toolchain is needed. Shaders are written once in HLSL; ready-made kernels (matrix products, convolution, attention,
reductions) cover machine-learning inference.

A shader, `shaders/double.hlsl`, and the line that compiles it into Go with [oneshader](https://pkg.go.dev/recursiveai.org/go/oneshader):

```hlsl
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Data;

[shader("compute")] [numthreads(4, 1, 1)]
void Main(uint3 id : SV_DispatchThreadID) { Data[id.x] *= 2; }
```

```go
//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -pkg shaders -targets spirv,msl,dxil,ir double.hlsl
```

`go generate` writes `shaders.DoubleMain`, the compiled entry point for every backend. Running it:

```go
ctx := context.Background()
dev, err := onegpu.Open(ctx) // the platform's GPU, else the CPU backend
if err != nil {
	log.Fatal(err)
}
defer dev.Close()

data, _ := onegpu.NewTypedBufferFrom(ctx, dev, []uint32{1, 2, 3, 4})
k, _ := dev.NewKernel(shaders.DoubleMain)
g, _ := k.NewBindGroup(0, onegpu.BufferEntry(0, data.Buffer))

err = dev.Run(ctx, func(e *onegpu.Encoder) error {
	return e.Dispatch(k, k.GroupsFor(4, 1, 1), g)
})
result, err := onegpu.ReadAs[uint32](ctx, data.Buffer, 0, 4) // [2 4 6 8]
```

```
go get recursiveai.org/go/onegpu
```

Go 1.24 or newer.

## Why onegpu

- **Pure Go.** No cgo, no bindings to a C library: each GPU backend calls the platform's own driver through a
  foreign-function layer written for this library. The module requires only two others, both ours: `oneshader`
  and `internal/ffi`.
- **One program, every backend.** The same code runs on Vulkan (Linux, Windows), Metal (macOS), Direct3D 12 (Windows), WebGPU
  (in the browser, built with `GOOS=js GOARCH=wasm`) and a CPU backend, so tests and machines without a GPU need no special
  path. GPU builds on Linux are dynamically linked against glibc (no musl or `scratch` images); `-tags onegpu_nogpu` gives a
  static CPU-only build ([limits](docs/limits.md)).
- **Compute and rendering.** Buffers, textures, compute and render pipelines, readback, timestamps and window presentation,
  with a short happy path and every step available underneath.
- **Kernels included.** `kernels` has GEMM, convolution, attention, recurrent layers, reductions and more with ONNX
  semantics, in a fast mode and a deterministic mode that gives the same bits on every run.

## More

- [Guide](docs/guide.md): the two API layers, backends, kernels
- [Limits and platform notes](docs/limits.md)
- [Performance](docs/performance.md)
- API reference: `go doc recursiveai.org/go/onegpu` and [pkg.go.dev](https://pkg.go.dev/recursiveai.org/go/onegpu)

## Licence

Licensed under either of the MIT licence (`LICENSE-MIT`) or the Apache License, Version 2.0 (`LICENSE-APACHE`), at your option. Copyright Recursive AI, LLC.
