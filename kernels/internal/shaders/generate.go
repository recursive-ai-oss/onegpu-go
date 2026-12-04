// Package shaders holds the compiled kernel shaders: HLSL sources compiled by oneshader at generate time, with Go
// bindings and embedded blobs for SPIR-V, MSL, WGSL, the CPU backend's IR and DXIL. The coop_ shaders need cooperative-matrix hardware, so they are built for SPIR-V and MSL only. Regenerating leaves the files unchanged.
package shaders

//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv,msl,wgsl,ir,dxil -I . [^c]*.hlsl
//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv,msl -16bit -I . coop_*.hlsl
