# onegpu-go

GPU compute and rendering for Go, in pure Go with no cgo. Module `recursiveai.org/go/onegpu`.

It runs on Vulkan, Metal and Direct3D 12 through the platform's own driver, on WebGPU in the browser, and on a CPU backend when no GPU device is present. Shaders are HLSL compiled by `recursiveai.org/go/oneshader`.

Status: in development.

## Limits

- **GPU builds on Linux link dynamically against glibc.** The Vulkan backend reaches the system driver through the C library without cgo (`dlopen` and a few thread and environment functions), so a program that imports `onegpu` on linux/amd64 or linux/arm64 is a dynamically linked executable that needs `libc.so.6` and a dynamic loader. It runs on glibc systems whether or not `libdl` and `libpthread` are separate files (before and after glibc 2.34). It does not run on musl (Alpine) or in an empty container image such as `scratch` or a static distroless image.
- **`-tags onegpu_nogpu` gives a static CPU-only build.** The tag drops every GPU backend and the foreign-function layer; `CGO_ENABLED=0 go build -tags onegpu_nogpu` produces a statically linked executable on Linux, and `Open` then offers the CPU backend only.
- The Linux call mechanism relies on the Go runtime's own hooks for threads created by a C library. It is checked against Go 1.24, 1.25 and 1.26; a newer Go release that changes those hooks fails to build or fails its start-up tests rather than misbehaving.
- **Direct3D 12 is windows/amd64 only so far**, and covers devices, buffers, textures, samplers and compute; render, surfaces and present are not there yet. Shaders are DXIL compiled by oneshader. Three kinds of copy run through the host rather than on the queue, so they cost a round trip: generating mip levels, copies within one texture, and copies of `Depth32FloatStencil8` (D3D12 stores its depth and stencil planes separately). The D3D12 debug layer (the Graphics Tools feature of Windows) is used when validation is requested; `ONEGPU_D3D12_GPU_VALIDATION=1` adds GPU-based validation.
- Only Vulkan (Linux, Windows), Direct3D 12 (Windows) and the CPU backend are described here; see the status above.

## Licence

Licensed under either of the MIT licence (`LICENSE-MIT`) or the Apache License, Version 2.0 (`LICENSE-APACHE`), at your option. Copyright Recursive AI, LLC.
