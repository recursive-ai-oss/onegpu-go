# Changelog

All notable changes to `recursiveai.org/go/onegpu`. Versions follow [Semantic Versioning](https://semver.org/).

## [1.0.2] - 2026-12-24

- Fixed: the CPU backend gave a shader the variables and resources of every entry point compiled with it. With a vertex and a pixel entry point from one `oneshader.Compile` call, a draw could crash the program with "index out of range" (when the vertex shader passed values at location 1 or higher to the pixel shader) or write the vertex shader's value where the pixel shader's color belongs, without an error. A pipeline or kernel could also be refused with "has no matching binding" because of a resource that only another entry point uses, and a compute entry point beside a vertex or pixel shader was refused with "stage outputs in a compute shader". 1.0.0 and 1.0.1 are affected; other backends are not.
- Fixed: on the CPU backend, a pixel shader that writes more color outputs than the pipeline has targets crashed the program. The outputs without a target are now discarded, as on a GPU. 1.0.0 and 1.0.1 are affected.

## [1.0.1] - 2026-12-24

- Security: on Windows, `vulkan-1.dll`, `d3d12.dll` and `dxgi.dll` now load from System32 only. 1.0.0 loaded them by bare name in the default search order, so a DLL with one of these names in the program's folder was loaded in place of the system's, and on a PC without Vulkan a `vulkan-1.dll` in the current directory or on `PATH` was loaded too when a program asked for Vulkan.
- Changed: Android and iOS builds now have only the CPU backend. An Android program built with 1.0.0 asked for the file names of the Linux C library, which Android does not have, and could not start.
- Changed: the code that calls into the platform's libraries without cgo is now the module `recursiveai.org/go/internal/ffi`, which other `recursiveai.org/go` modules use too, so that one program can use several of them. No API change.
- Changed: on Windows, a bare file name in `ONEGPU_VULKAN_LIBRARY` now loads from System32 only, no longer from the program's folder or `PATH`, and a relative path is refused: give a full path. The DLLs such a loader needs are looked for in its own folder and System32 only.
- Fixed: Linux programs built without cgo (amd64 and arm64) that change their user or group crashed as soon as they imported this package: `syscall.Setuid`, `Setgid`, `Setgroups`, the `Setre*` and `Setres*` calls, the other `set*id` calls and `syscall.AllThreadsSyscall` panicked with "doAllThreadsSyscall not supported with cgo enabled", whether or not the program used a GPU. 1.0.0 is affected. The identity calls now work as in a cgo program, and `AllThreadsSyscall` returns `ENOTSUP`, as it does there.
- Fixed: Linux programs on arm64 built without cgo could crash with a segmentation fault if their user or group was changed (by `syscall.Setuid` and the calls like it, or by a C library in the process) while a thread was starting or ending.
- Fixed: `Swapchain.Acquire` returns `context.DeadlineExceeded`, not `ErrFrameSkipped`, when the deadline has passed but the context has not yet been canceled.

## [1.0.0] - 2026-12-06

First release.

- Devices: `Open` with adapter and backend selection (`WithBackend`, `WithAdapterName`, `WithAdapterKind`, `WithAdapterFunc`, `ONEGPU_BACKEND`, `ONEGPU_ADAPTER`), `Adapters` and `Selected`, capabilities and limits, optional validation layers, memory statistics, and device loss as an error (`ErrDeviceLost`, `Device.Done`, a no-progress timeout that is configurable).
- Backends: Vulkan (Linux, Windows; amd64, arm64), Metal (macOS, Apple silicon), Direct3D 12 (Windows), WebGPU (browsers, `GOOS=js GOARCH=wasm`) and a CPU backend with a software rasterizer, all behind one interface and judged by the same cases. The foreign-function layer is written for this library; no cgo. The `onegpu_nogpu` build tag gives a static CPU-only executable.
- Resources: buffers with staging, typed buffers, synchronous and asynchronous readback, textures with views and mip levels, samplers, buffer and texture copies.
- Compute: pipelines from `recursiveai.org/go/oneshader` output checked against its reflection, bind groups, push constants, dispatch and indirect dispatch, subgroup information, timestamp sets.
- Rendering: graphics pipelines (blending, depth and stencil, MSAA with resolve, vertex layouts read from reflection), render passes with direct, indexed and indirect draws, `ReadTextureRGBA`.
- Presentation: swapchains from X11, Wayland, Win32 and Metal-layer handles, and a browser canvas.
- Two API layers: the happy path (`Open`, `NewKernel`, `Encoder.Dispatch`, `Device.Run`, `ReadAs`, `NewRenderPipeline`) built on explicit layouts, passes and encoders.
- Errors as values: `ErrGPU`, `ErrUnsupported`, `ErrLimit`, `ErrMisuse`, `ErrInvalid`, `ErrDeviceLost`, `ErrOutOfMemory`, `ErrCommandFailed`, `ErrSurfaceLost` and typed errors for `errors.As`. Every argument is checked in Go before a backend sees it.
- Package `kernels`: GEMM (float32, float16, bfloat16), int8 GEMM, attention, recurrent cells, convolution, transposed convolution, integer convolution, pooling, resize, elementwise, integer and bool tensors, reductions, softmax, layer and RMS norm, transpose and layout, gather, scatter, quantize and dequantize, each with a `Fast` mode and, for GEMM, attention, recurrent, reduce, softmax and norm, a `Deterministic` mode that gives the same bits on every run of one device.
- Pure Go, `go 1.24`; `unsafe` only in the backend packages under `internal/backend`.
