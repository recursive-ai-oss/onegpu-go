// Package onegpu is GPU compute and rendering for Go, with no cgo. One API runs on Vulkan, Metal, Direct3D 12 and WebGPU
// and falls back to a CPU backend when there is no GPU, so the same program also runs on machines without one. Each GPU
// backend reaches the platform driver through the library's own foreign-function layer, so CGO_ENABLED=0 builds work and
// no C toolchain is needed. Shaders are written once in HLSL (compiled by recursiveai.org/go/oneshader), and package
// kernels has ready-made matrix, convolution, attention and reduction kernels for machine-learning inference.
//
// # Quick start
//
// [Open] picks a backend and an adapter and returns a [*Device]. A compute dispatch is a kernel, a bind group and one
// call on an [Encoder]; [Device.Run] submits it and waits:
//
//	dev, err := onegpu.Open(ctx)
//	if err != nil { ... }
//	defer dev.Close()
//
//	in, _ := onegpu.NewTypedBufferFrom(ctx, dev, []float32{1, 2, 3, 4})
//	out, _ := onegpu.NewTypedBuffer[float32](dev, 4)
//	k, _ := dev.NewKernel(shader)                      // a compiled shader from recursiveai.org/go/oneshader
//	g, _ := k.NewBindGroup(0, onegpu.BufferEntry(0, in.Buffer), onegpu.BufferEntry(1, out.Buffer))
//	err = dev.Run(ctx, func(e *onegpu.Encoder) error {
//		return e.Dispatch(k, k.GroupsFor(4, 1, 1), g)
//	})
//	result, err := onegpu.ReadAs[float32](ctx, out.Buffer, 0, 4)
//
// Force a backend with [WithBackend] (for example [BackendCPU] in tests) or the ONEGPU_BACKEND variable.
//
// # Buffers and compute
//
// Buffers are created with [Device.NewBuffer] (bytes) or [NewTypedBuffer] and [NewTypedBufferFrom] (fixed-size element
// types), filled with [Device.WriteBuffer], moved with an [Encoder] handed to [Device.Submit], and read back with
// [Device.ReadBuffer], [ReadAs] or, without blocking, [Device.ReadBufferAsync]. [Device.NewKernel] builds the pipeline
// of one compute entry point with the layout its reflection gives; [Encoder.Dispatch], [Encoder.DispatchPush] and
// [Encoder.DispatchIndirect] record one dispatch each. Everything they do is also available step by step:
// [Device.NewShaderModule], [Device.NewPipelineLayout], [Device.NewComputePipeline], [Device.NewBindGroup] and
// [Encoder.BeginComputePass], whose [ComputePassDesc] can time the pass with a [TimestampSet].
//
// # Rendering
//
// Rendering records on an [Encoder] too: [Encoder.BeginRenderPass] takes color and depth-stencil attachments with load and
// store operations and MSAA resolve, a [*RenderPass] binds a [*GraphicsPipeline], vertex and index buffers, bind groups and
// push constants, and draws directly, indexed or indirectly. [Device.NewRenderPipeline] makes a pipeline from a vertex and a
// pixel shader and derives the pipeline layout and the vertex layout from their reflection; [Device.NewGraphicsPipeline]
// takes every part as a value. Clip-space +Y is up and the framebuffer origin is the top left on every backend.
// [Encoder.ClearTexture] clears one level of a render target without a pass, and [Device.ReadTextureRGBA] reads a render
// target back as an [image.RGBA].
//
// To show frames in a window, build a [SurfaceSource] from the window's native handles ([SurfaceFromX11], [SurfaceFromWayland]
// and the other SurfaceFrom functions; no windowing library is imported), make a [*Swapchain] with [Device.NewSwapchain], and
// per frame call [Swapchain.Acquire], render into the returned backbuffer and call [Swapchain.Present]. A window that is gone is
// a [*SurfaceLostError]. The handles are plain integers taken from the windowing library and passed to the driver as given:
// a nonzero handle that names no live window is the caller's bug and may crash the process, which the library cannot
// check. The library never owns, resizes or destroys the window, which must outlive every swapchain made from it. X11
// window ids are 32 bits wide but [X11Window].Window is a uint64, the width the platform layer above this package uses for
// every window system's second handle.
//
// # Lifetime and concurrency
//
// Objects made from a device live until they are closed or the device closes. Close an object only after every encoder that
// records it has been submitted: submitted work keeps running on closed objects, so Close right after [Device.Submit] is
// fine, and closing an object an unsubmitted encoder records makes Submit fail with [ErrMisuse]. There are no finalizers:
// an object that is never closed lives until [Device.Close], which destroys everything still open (and makes closing
// those objects later a no-op that returns nil). Closing an object twice, or after the device was lost, does nothing.
//
// Concurrency, per type:
//
//   - [Device]: all methods are safe for concurrent use, [Device.Close] included, which waits for the calls running on the
//     device; calls that begin after it did fail with [ErrMisuse].
//   - [Buffer], [TypedBuffer], [Texture], [Sampler], [ShaderModule], [PipelineLayout], [BindGroup], [ComputePipeline],
//     [GraphicsPipeline], [Kernel], [TimestampSet] and [Pending]: safe for concurrent use; they are immutable apart from
//     being closed. Recording the same object into several encoders is fine.
//   - [Encoder], [ComputePass] and [RenderPass]: one goroutine at a time; use one encoder per goroutine and submit them in
//     the order the work must run.
//   - [Swapchain]: one goroutine at a time.
//
// # Errors
//
// Errors are values. Test them with errors.Is against [ErrGPU] (every error the library returns for a GPU problem),
// [ErrUnsupported], [ErrLimit], [ErrMisuse], [ErrInvalid], [ErrDeviceLost], [ErrOutOfMemory], [ErrCommandFailed] and
// [ErrSurfaceLost], and with errors.As for [*UnsupportedError], [*ShapeError], [*DeviceLostError], [*OutOfMemoryError],
// [*CommandFailedError] and [*SurfaceLostError]. [ErrInvalid] says an argument is wrong whatever the state of the objects
// ([*ShapeError]); [ErrMisuse] says the call is wrong for the state of an object (closed, already submitted, a pass
// still open). A lost device never hangs a call: every call after the loss returns the same [*DeviceLostError], and
// [Device.Done] is closed. [ErrFrameSkipped] is not an error of that kind: it says [Swapchain.Acquire] has no frame
// to give.
//
// Calls that can wait (writes that wait for staging memory, [Device.Submit], [Swapchain.Acquire], reads, [Device.WaitIdle])
// take a context.Context first. Calls that never block take none.
//
// # Types declared in the driver package
//
// Many types of this package ([Format], [Capabilities], [BlendState], [TextureRegion] and the enumerations) are aliases
// of types declared in package recursiveai.org/go/onegpu/driver, so that backends and this package share them. Their
// methods and field documentation are on the driver package's page; the constants are re-exported here under the same
// names, and the compatibility promise covers them.
//
// Every argument is checked in Go before a backend sees it, with unsigned arithmetic that cannot wrap.
//
// # Build tags
//
// Android and iOS have no GPU backend: a program built for either has the CPU backend only.
//
// A program that imports this package on Linux links dynamically against glibc, because the Vulkan backend reaches the
// system driver through the C library without cgo; it does not run on musl or in an empty container image. The build
// tag onegpu_nogpu drops every GPU backend and the foreign-function layer, leaving the CPU backend in a static executable.
//
// # Environment
//
//	ONEGPU_BACKEND                cpu, vulkan, metal, d3d12 or webgpu (any case); unset or anything else: the platform's choice
//	ONEGPU_ADAPTER                adapter whose name contains the text (any case), or whose kind is software, discrete or integrated; wins over [WithAdapterName], [WithAdapterKind] and [WithAdapterFunc]
//	ONEGPU_VALIDATION             1 or true turns the platform's validation layer on, as [WithValidation] does
//	ONEGPU_VALIDATION_OPTIONAL    1 or true lets [WithRequireValidation] fall back to no layer when it is not installed
//	ONEGPU_DEVICE_LOST_TIMEOUT    seconds without progress before a device counts as lost; 0 or inf: never; used when neither [WithLostTimeout] nor [WithoutLostTimeout] is given
//	ONEGPU_VULKAN_LIBRARY         a path or name of a Vulkan loader to try before the system's (libvulkan.so.1, vulkan-1.dll, libvulkan.1.dylib).
//	                              On Windows a name is looked for in System32 only, and a path must be absolute.
//	                              The DLLs a loader given by path needs are looked for in its folder and System32 only.
//	ONEGPU_D3D12_GPU_VALIDATION   1 adds GPU-based validation to the Direct3D 12 debug layer when validation is on
//
// The backends themselves are internal to this module; [WithBackend] and the ONEGPU_BACKEND variable choose among the
// ones built into the program. The low-level backend interface is package recursiveai.org/go/onegpu/driver, which is
// not a plugin point: see its documentation.
package onegpu
