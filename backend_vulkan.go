//go:build ((linux && !android) || windows) && !onegpu_nogpu

package onegpu

// The Vulkan backend pulls in the cgo-free FFI, which on Linux makes the
// program a dynamically linked glibc executable. Building with the
// onegpu_nogpu tag leaves both out, so a CPU-only program stays static.
import _ "recursiveai.org/go/onegpu/internal/backend/vulkan"
