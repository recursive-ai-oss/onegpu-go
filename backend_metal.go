//go:build darwin && !ios && arm64 && !onegpu_nogpu

package onegpu

// The Metal backend on Apple silicon; building with the onegpu_nogpu tag leaves it and the FFI out.
import _ "recursiveai.org/go/onegpu/internal/backend/metal"
