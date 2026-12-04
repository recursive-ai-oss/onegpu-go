# onegpu-go

GPU compute and rendering for Go, in pure Go with no cgo. Module `recursiveai.org/go/onegpu`.

It runs on Vulkan, Metal and Direct3D 12 through the platform's own driver, on WebGPU in the browser, and on a CPU backend when no GPU device is present. Shaders are HLSL compiled by `recursiveai.org/go/oneshader`.

Status: in development.

## Limits

- **GPU builds on Linux link dynamically against glibc.** The Vulkan backend reaches the system driver through the C library without cgo (`dlopen` and a few thread and environment functions), so a program that imports `onegpu` on linux/amd64 or linux/arm64 is a dynamically linked executable that needs `libc.so.6` and a dynamic loader. It runs on glibc systems whether or not `libdl` and `libpthread` are separate files (before and after glibc 2.34). It does not run on musl (Alpine) or in an empty container image such as `scratch` or a static distroless image.
- **`-tags onegpu_nogpu` gives a static CPU-only build.** The tag drops every GPU backend and the foreign-function layer; `CGO_ENABLED=0 go build -tags onegpu_nogpu` produces a statically linked executable on Linux, and `Open` then offers the CPU backend only.
- The Linux call mechanism relies on the Go runtime's own hooks for threads created by a C library. It is checked against Go 1.24, 1.25 and 1.26; a newer Go release that changes those hooks fails to build or fails its start-up tests rather than misbehaving.
- Only Vulkan (Linux, Windows) and the CPU backend exist so far; see the status above.

## Licence

Licensed under either of the MIT licence (`LICENSE-MIT`) or the Apache License, Version 2.0 (`LICENSE-APACHE`), at your option. Copyright Recursive AI, LLC.
