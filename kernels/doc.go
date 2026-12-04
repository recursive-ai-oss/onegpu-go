// Package kernels holds the compute kernels that machine-learning inference needs, as families created from a
// [onegpu.Device]: [Gemm], [Int8Gemm], [Elementwise], [Integer], [Reduce], [Softmax], [Norm], [Transpose],
// [Layout], [Gather], [Scatter] (with [IndexStatus]), [Conv], [ConvInteger], [Pool], [Resize] and [Quant]. The shaders are HLSL compiled by oneshader when the package is generated (go generate ./kernels/...);
// SPIR-V, the CPU backend's IR, MSL, WGSL and DXIL are embedded, so every backend finds its code.
//
// # Shape shared by every family
//
// A family is made with a New function from a device and options: [WithMaxCachedBindGroups] and, where a family has
// variants, its own options. It builds pipelines on first use and keeps them. Its Encode methods validate every
// argument first and record one compute pass into the caller's [onegpu.Encoder]; a call that fails records nothing,
// and the error is a [*onegpu.ShapeError] naming the operation and the argument (or a [*onegpu.UnsupportedError]
// when the device cannot do it). Families are not safe for concurrent use. Close releases pipelines and bind groups;
// the caller closes a family only after the encoders that use it were submitted.
//
// Operands are a buffer, an element [Type], an element offset and, for tensors, a shape: see [Tensor] and [Span].
// Tensors are dense and row-major. Sub-word elements (half, bfloat16, bool, 8-bit) live in 32-bit words, low element
// first; a buffer holding them must end on a word boundary (see [PaddedLength]), and an output range keeps the
// neighbouring elements of the words it shares.
//
// # Modes
//
// [Fast] is the default. [Deterministic] fixes the order of every reduction (no float atomics, no subgroup float
// arithmetic) so two runs on one device give the same bits. A family without an order to fix gives the same bits in
// both modes; a family that has no deterministic variant refuses the mode with a [*onegpu.UnsupportedError].
//
// # Bind groups
//
// Bind groups are cached by the identity of the buffers they bind, offsets and sizes travel in push constants, so a
// repeated call allocates nothing. [Bindings.Created] counts the groups built. A family that has seen more sets than its
// bound (default [DefaultMaxCachedBindGroups]) drops the cached ones and starts again; dropped groups are released
// once the encoders that refer to them were submitted. ReleaseBindings drops them at once.
//
// # Long submissions
//
// [ReportWork] and [SplitSubmission] tell the encoder how much work a recording holds. Backends with a submission
// budget (Metal) cut the command buffer there; on Vulkan and the CPU backend they record nothing. [Gemm] cuts a product
// above the budget into row or batch pieces whose summation order is unchanged, so the bits do not change.
package kernels
