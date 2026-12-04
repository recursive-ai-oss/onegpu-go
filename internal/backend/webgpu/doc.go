// Package webgpu is the browser backend of onegpu: it drives navigator.gpu through syscall/js and runs the WGSL that
// oneshader produces. It registers itself with the driver package under the name "webgpu" when imported on js/wasm;
// on every other platform the package is empty.
//
// # Model
//
// A Go program built for js/wasm runs on the browser's one thread. The backend turns each promise it needs
// (requestAdapter, mapAsync, onSubmittedWorkDone, error scopes) into a wait on a Go channel, so the calls of the driver
// interface block the calling goroutine and not the page: the browser keeps running while the goroutine waits. Device
// creation therefore works through the same synchronous onegpu.Open as on every other backend.
//
// # What WebGPU lacks and how the backend fills it
//
//   - Push constants are a uniform buffer in the shader's highest bind group (the slot oneshader's WGSL backend declares),
//     written into a ring buffer and bound with a dynamic offset. The ring is reused from the start for each submission,
//     which is safe because queue writes are ordered with queue submissions.
//   - Bind group layouts are made per pipeline from the WGSL declarations (WebGPU checks a layout against the shader's
//     own types), and the bind groups a caller makes are instantiated for those layouts the first time a pipeline uses them.
//   - Copies, writes and reads work in multiples of four bytes (WebGPU 3.6.4); unaligned writes are refused with an
//     UnsupportedError whose Capability is "ByteGranularity".
//   - There are no timestamps (Capabilities.Timestamps is false), no point or line polygon modes, no binding arrays and
//     only sample counts 1 and 4.
//
// The package imports no unsafe.
package webgpu
