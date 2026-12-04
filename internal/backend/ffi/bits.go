//go:build (linux && (amd64 || arm64)) || windows || (darwin && arm64)

package ffi

import "math"

func float32bits(f float32) uint32 { return math.Float32bits(f) }
