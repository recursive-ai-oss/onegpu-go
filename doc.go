// Package onegpu runs compute and rendering work on the GPU from pure Go, with a CPU backend when no GPU exists.
//
// [Open] picks a backend and an adapter and returns a [*Device]. Buffers are created with [Device.NewBuffer] (bytes) or
// [NewTypedBuffer] and [NewTypedBufferFrom] (fixed-size element types), filled with [Device.WriteBuffer], moved with an
// [Encoder] handed to [Device.Submit], and read back with [Device.ReadBuffer] or, without blocking, [Device.ReadBufferAsync].
//
// Rendering records on an [Encoder] too: [Encoder.BeginRenderPass] takes color and depth-stencil attachments with load and
// store operations and MSAA resolve, a [*RenderPass] binds a [*GraphicsPipeline] (built by [Device.NewGraphicsPipeline] from a
// vertex and a pixel shader, with [VertexLayoutOf] reading the vertex layout from reflection), vertex and index buffers,
// bind groups and push constants, and draws directly, indexed or indirectly. Clip-space +Y is up and the framebuffer origin
// is the top left on every backend. [Encoder.ClearTexture] clears one level of a render target without a pass.
//
// To show frames in a window, build a [SurfaceSource] from the window's native handles ([SurfaceFromX11], [SurfaceFromWayland]
// and the other SurfaceFrom functions; no windowing library is imported), make a [*Swapchain] with [Device.NewSwapchain], and
// per frame call [Swapchain.Acquire], render into the returned backbuffer and call [Swapchain.Present]. A window that is gone is
// a [*SurfaceLostError]. The Vulkan backend presents to X11 and Wayland windows on Linux.
//
// Calls that can wait (writes that wait for staging memory, [Device.Submit], [Swapchain.Acquire], reads, [Device.WaitIdle])
// take a context.Context first. Calls that never block take none.
//
// Errors are values. Test them with errors.Is against [ErrGPU] (every error the library returns for a GPU problem),
// [ErrUnsupported], [ErrLimit], [ErrMisuse], [ErrInvalid], [ErrDeviceLost], [ErrOutOfMemory], [ErrCommandFailed] and
// [ErrSurfaceLost], and with errors.As for [*UnsupportedError], [*ShapeError], [*DeviceLostError], [*OutOfMemoryError],
// [*CommandFailedError] and [*SurfaceLostError]. A lost device never hangs a call: every call after the loss returns
// the same [*DeviceLostError], and [Device.Done] is closed. [ErrFrameSkipped] is not an error of that kind: it says
// [Swapchain.Acquire] has no frame to give.
//
// # Types declared in the driver package
//
// Many types of this package ([Format], [Capabilities], [BlendState], [TextureRegion] and the enumerations) are aliases
// of types declared in package recursiveai.org/go/onegpu/driver, so that backends and this package share them. Their
// methods and field documentation are on the driver package's page; the constants are re-exported here under the same
// names.
//
// Every argument is checked in Go before a backend sees it, with unsigned arithmetic that cannot wrap.
//
// # Environment
//
//	ONEGPU_BACKEND              cpu, vulkan, metal, d3d12 or webgpu (any case); anything else or unset: the platform's choice
//	ONEGPU_ADAPTER              adapter whose name contains the text (any case), or whose kind is software, discrete or integrated; wins over [WithAdapterName], [WithAdapterKind] and [WithAdapterFunc]
//	ONEGPU_VALIDATION           1 or true turns the platform's validation layer on, as [WithValidation] does
//	ONEGPU_VALIDATION_OPTIONAL  1 or true lets [WithRequireValidation] fall back to no layer when it is not installed
//	ONEGPU_DEVICE_LOST_TIMEOUT  seconds without progress before a device counts as lost; 0 or inf: never; used when [WithLostTimeout] is not given
//	ONEGPU_VULKAN_LIBRARY       a path or name of a Vulkan loader to try before the system's (libvulkan.so.1, vulkan-1.dll, libvulkan.1.dylib)
//
// The backends themselves are internal to this module; [WithBackend] and the ONEGPU_BACKEND variable choose among the
// ones built into the program. The low-level backend interface is package recursiveai.org/go/onegpu/driver, which is
// not a plugin point: see its documentation.
package onegpu
