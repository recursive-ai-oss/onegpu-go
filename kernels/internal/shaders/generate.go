// Package shaders holds the compiled kernel shaders: HLSL sources compiled by oneshader at generate time, with Go
// bindings and embedded blobs for SPIR-V, MSL, WGSL, the CPU backend's IR and DXIL. Regenerating leaves the files unchanged.
package shaders

//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -pkg shaders -targets spirv,msl,wgsl,ir,dxil -I . *.hlsl
