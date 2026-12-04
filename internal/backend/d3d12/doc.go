// Package d3d12 is the Direct3D 12 backend of onegpu for Windows on amd64: DXGI adapters, devices, buffers, textures,
// samplers, copies and compute pipelines that run DXIL from oneshader, called through the cgo-free FFI of the module.
//
// Importing the package registers the backend under the name "d3d12"; on other platforms it is empty. The root package
// imports it under a build tag, so programs normally reach it through onegpu.Open.
package d3d12
