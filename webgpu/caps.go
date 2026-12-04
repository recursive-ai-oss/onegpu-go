//go:build js && wasm

package webgpu

import (
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

// wantedFeatures are the optional features a device asks for when the adapter has them. timestamp-query is left out:
// the library reports no timestamps on WebGPU (the browser rounds them and a pass cannot be timed between dispatches).
var wantedFeatures = []string{
	"shader-f16", "subgroups", "indirect-first-instance", "depth-clip-control", "float32-filterable", "float32-blendable",
	"rg11b10ufloat-renderable", "bgra8unorm-storage", "depth32float-stencil8", "texture-formats-tier1",
}

// limitNames are the limits a device requests at the adapter's value, so it offers all the adapter can.
var limitNames = []string{
	"maxTextureDimension1D", "maxTextureDimension2D", "maxTextureDimension3D", "maxTextureArrayLayers", "maxBindGroups",
	"maxBindGroupsPlusVertexBuffers", "maxBindingsPerBindGroup", "maxDynamicUniformBuffersPerPipelineLayout",
	"maxDynamicStorageBuffersPerPipelineLayout", "maxSampledTexturesPerShaderStage", "maxSamplersPerShaderStage",
	"maxStorageBuffersPerShaderStage", "maxStorageTexturesPerShaderStage", "maxUniformBuffersPerShaderStage",
	"maxUniformBufferBindingSize", "maxStorageBufferBindingSize", "minUniformBufferOffsetAlignment",
	"minStorageBufferOffsetAlignment", "maxVertexBuffers", "maxBufferSize", "maxVertexAttributes", "maxVertexBufferArrayStride",
	"maxInterStageShaderVariables", "maxColorAttachments", "maxColorAttachmentBytesPerSample", "maxComputeWorkgroupStorageSize",
	"maxComputeInvocationsPerWorkgroup", "maxComputeWorkgroupSizeX", "maxComputeWorkgroupSizeY", "maxComputeWorkgroupSizeZ",
	"maxComputeWorkgroupsPerDimension",
}

// requestedLimits returns the limits object for requestDevice. The two alignments are limits where a smaller value is
// better; the adapter's value is what the default already gives, so they are left out.
func requestedLimits(adapter js.Value) js.Value {
	lim := adapter.Get("limits")
	m := map[string]any{}
	for _, n := range limitNames {
		if n == "minUniformBufferOffsetAlignment" || n == "minStorageBufferOffsetAlignment" {
			continue
		}
		if v := lim.Get(n); v.Type() == js.TypeNumber {
			m[n] = v
		}
	}
	return js.ValueOf(m)
}

func limitU(lim js.Value, name string, def uint64) uint64 {
	if v := lim.Get(name); v.Type() == js.TypeNumber {
		return uint64(v.Float())
	}
	return def
}

// capabilitiesOf reads what a device offers from its limits and features.
func capabilitiesOf(dev js.Value, feats map[string]bool) driver.Capabilities {
	lim := dev.Get("limits")
	c := driver.Capabilities{
		CodeTargets:           1 << driver.CodeWGSL,
		Timestamps:            false,
		MultiDrawIndirect:     false,
		IndirectFirstInstance: feats["indirect-first-instance"],
		DepthClamp:            feats["depth-clip-control"],
		DepthBiasClamp:        true,
		PushConstants:         true,
		MaxSampleCount:        4,
		MaxTextureSize:        uint32(limitU(lim, "maxTextureDimension2D", 8192)),
		MaxTextureSize3D:      uint32(limitU(lim, "maxTextureDimension3D", 2048)),
		MaxArrayLayers:        uint32(limitU(lim, "maxTextureArrayLayers", 256)),
		MaxResourceArrayCount: 1,
		MaxAnisotropy:         16,
	}
	k := &c.Compute
	if feats["subgroups"] {
		info := dev.Get("adapterInfo")
		if !info.IsUndefined() && !info.IsNull() {
			if v := info.Get("subgroupMinSize"); v.Type() == js.TypeNumber {
				k.SubgroupMinSize = uint32(v.Float())
			}
			if v := info.Get("subgroupMaxSize"); v.Type() == js.TypeNumber {
				k.SubgroupMaxSize = uint32(v.Float())
			}
		}
		// WGSL's subgroups feature has every class but clustered operations.
		k.SubgroupOps = driver.SubgroupBasic | driver.SubgroupVote | driver.SubgroupArithmetic | driver.SubgroupBallot |
			driver.SubgroupShuffle | driver.SubgroupShuffleRelative | driver.SubgroupQuad
	}
	if feats["shader-f16"] {
		k.ShaderFeatures |= driver.FeatureFloat16
	}
	g := navigatorGPU()
	if lf := g.Get("wgslLanguageFeatures"); !lf.IsUndefined() && lf.Call("has", "packed_4x8_integer_dot_product").Bool() {
		k.Int8DotProduct = true
		k.ShaderFeatures |= driver.FeatureIntegerDotProduct
	}
	k.MaxWorkgroupSize = [3]uint32{uint32(limitU(lim, "maxComputeWorkgroupSizeX", 256)), uint32(limitU(lim, "maxComputeWorkgroupSizeY", 256)), uint32(limitU(lim, "maxComputeWorkgroupSizeZ", 64))}
	k.MaxWorkgroupInvocations = uint32(limitU(lim, "maxComputeInvocationsPerWorkgroup", 256))
	k.MaxWorkgroupCount = uint32(limitU(lim, "maxComputeWorkgroupsPerDimension", 65535))
	k.MaxWorkgroupMemoryBytes = uint32(limitU(lim, "maxComputeWorkgroupStorageSize", 16384))
	k.MaxStorageBufferBindingBytes = limitU(lim, "maxStorageBufferBindingSize", 1<<27)
	k.MaxBufferBytes = limitU(lim, "maxBufferSize", 1<<28)
	k.MaxStorageBuffersPerStage = uint32(limitU(lim, "maxStorageBuffersPerShaderStage", 8))
	k.MaxBindGroups = uint32(limitU(lim, "maxBindGroups", 4))
	k.StorageBufferOffsetAlignment = uint32(limitU(lim, "minStorageBufferOffsetAlignment", 256))
	return c
}
