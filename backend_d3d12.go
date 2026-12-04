//go:build windows && amd64 && !onegpu_nogpu

package onegpu

// The Direct3D 12 backend; building with the onegpu_nogpu tag leaves it and the FFI out.
import _ "recursiveai.org/go/onegpu/internal/backend/d3d12"
