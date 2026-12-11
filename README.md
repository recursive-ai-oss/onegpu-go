# onegpu

**GPU compute and graphics for Go, with no cgo.** One API runs on Vulkan, Metal, Direct3D 12 and WebGPU and falls back to a
CPU backend when there is no GPU, so the same program also runs on machines without one. It builds with `CGO_ENABLED=0` and
needs no C toolchain. Shaders are written once in HLSL; ready-made kernels (matrix products, convolution, attention, reductions) cover
machine-learning inference.

```go
ctx := context.Background()
dev, err := onegpu.Open(ctx) // the platform's GPU, else the CPU backend
if err != nil {
	log.Fatal(err)
}
defer dev.Close()

in, _ := onegpu.NewTypedBufferFrom(ctx, dev, []float32{1, 2, 3, 4})
out, _ := onegpu.NewTypedBuffer[float32](dev, 4)
k, _ := dev.NewKernel(shader) // shader: a compute entry point from oneshader.Compile, see below
g, _ := k.NewBindGroup(0, onegpu.BufferEntry(0, in.Buffer), onegpu.BufferEntry(1, out.Buffer))

err = dev.Run(ctx, func(e *onegpu.Encoder) error {
	return e.Dispatch(k, k.GroupsFor(4, 1, 1), g)
})
result, err := onegpu.ReadAs[float32](ctx, out.Buffer, 0, 4)
```

`shader` comes from [oneshader](https://pkg.go.dev/recursiveai.org/go/oneshader), the HLSL compiler for Go: compile the
source with `oneshader.Compile` (or generate it at build time with `go:generate`) and pass the result to `NewKernel`.

```
go get recursiveai.org/go/onegpu
```

Go 1.24 or newer.

## Why onegpu

- **Pure Go.** No cgo, no bindings to a C library: each GPU backend calls the platform's own driver through a
  foreign-function layer written for this library. The module requires only `oneshader`.
- **One program, every backend.** The same code runs on Vulkan (Linux, Windows), Metal (macOS), Direct3D 12 (Windows), WebGPU
  (in the browser, built with `GOOS=js GOARCH=wasm`) and a CPU backend, so tests and machines without a GPU need no special
  path. GPU builds on Linux are dynamically linked against glibc (no musl or `scratch` images); `-tags onegpu_nogpu` gives a
  static CPU-only build ([limits](docs/limits.md)).
- **Compute and drawing.** Buffers, textures, compute and render pipelines, readback, timestamps and window presentation,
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
