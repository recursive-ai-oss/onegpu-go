// Package shaders holds the compiled kernel shaders: HLSL sources compiled by oneshader at generate time, with Go
// bindings and embedded blobs for SPIR-V, MSL, WGSL, the CPU backend's IR and DXIL. The coop_ shaders need cooperative-matrix hardware, so they are built for SPIR-V and MSL only; the coopm_ ones are the Metal forms of the same kernels, with fewer subgroups and smaller tiles so the declared workgroup memory fits under Metal's limit with shader validation on, and are built for SPIR-V (only for its binding numbers) and MSL. Regenerating leaves the files unchanged.
package shaders

//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv,msl,wgsl,ir,dxil -I . [^c]*.hlsl
//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv,msl -16bit -I . coop_*.hlsl
//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv,msl -16bit -I . coopm_*.hlsl
//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv -16bit -I . cvk_*.hlsl
//go:generate go run recursiveai.org/go/oneshader/cmd/oneshader gen -layout-checks test -pkg shaders -targets spirv,msl -I . cvs_*.hlsl
