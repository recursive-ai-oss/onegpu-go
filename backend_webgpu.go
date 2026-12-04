//go:build js && wasm && !onegpu_nogpu

package onegpu

// The WebGPU backend drives navigator.gpu through syscall/js; building with the onegpu_nogpu tag leaves it out.
import _ "recursiveai.org/go/onegpu/internal/backend/webgpu"
