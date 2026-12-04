//go:build darwin && arm64

package metal

import "recursiveai.org/go/onegpu/metal/internal/objc"

// Selectors, registered on first use. Names are the ones in the Metal headers of the macOS SDK.
var (
	// MTLDevice
	sName                = objc.NewSel("name")
	sRegistryID          = objc.NewSel("registryID")
	sHasUnifiedMemory    = objc.NewSel("hasUnifiedMemory")
	sIsLowPower          = objc.NewSel("isLowPower")
	sIsRemovable         = objc.NewSel("isRemovable")
	sMaxBufferLength     = objc.NewSel("maxBufferLength")
	sMaxTGMemory         = objc.NewSel("maxThreadgroupMemoryLength")
	sMaxThreadsPerTG     = objc.NewSel("maxThreadsPerThreadgroup")
	sSupportsFamily      = objc.NewSel("supportsFamily:")
	sSupportsSampleCount = objc.NewSel("supportsTextureSampleCount:")
	sSupportsCounters    = objc.NewSel("supportsCounterSampling:")
	sCounterSets         = objc.NewSel("counterSets")
	sNewQueue            = objc.NewSel("newCommandQueueWithMaxCommandBufferCount:")
	sNewBuffer           = objc.NewSel("newBufferWithLength:options:")
	sNewBufferBytes      = objc.NewSel("newBufferWithBytes:length:options:")
	sNewLibrary          = objc.NewSel("newLibraryWithSource:options:error:")
	sNewPipeline         = objc.NewSel("newComputePipelineStateWithFunction:error:")
	sNewTexture          = objc.NewSel("newTextureWithDescriptor:")
	sNewSampler          = objc.NewSel("newSamplerStateWithDescriptor:")
	sNewCounterBuffer    = objc.NewSel("newCounterSampleBufferWithDescriptor:error:")
	sSampleTimestamps    = objc.NewSel("sampleTimestamps:gpuTimestamp:")
	sCurrentAllocated    = objc.NewSel("currentAllocatedSize")

	// MTLBuffer
	sContents = objc.NewSel("contents")
	sLength   = objc.NewSel("length")

	// MTLCommandQueue / MTLCommandBuffer
	sCommandBuffer = objc.NewSel("commandBuffer")
	sCommit        = objc.NewSel("commit")
	sWait          = objc.NewSel("waitUntilCompleted")
	sStatus        = objc.NewSel("status")
	sError         = objc.NewSel("error")
	sBlitEncoder   = objc.NewSel("blitCommandEncoder")
	sCompEncoder   = objc.NewSel("computeCommandEncoder")
	sCompEncDesc   = objc.NewSel("computeCommandEncoderWithDescriptor:")
	sEndEncoding   = objc.NewSel("endEncoding")

	// blit encoder
	sCopyBuf     = objc.NewSel("copyFromBuffer:sourceOffset:toBuffer:destinationOffset:size:")
	sFillBuf     = objc.NewSel("fillBuffer:range:value:")
	sCopyBufTex  = objc.NewSel("copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:")
	sCopyTexBuf  = objc.NewSel("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:")
	sCopyTexTex  = objc.NewSel("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:")
	sGenMips     = objc.NewSel("generateMipmapsForTexture:")
	sCopyBufTexO = objc.NewSel("copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:options:")
	sCopyTexBufO = objc.NewSel("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:options:")
	sResolve     = objc.NewSel("resolveCounterRange:")

	// compute encoder
	sSetPipeline  = objc.NewSel("setComputePipelineState:")
	sSetBuffer    = objc.NewSel("setBuffer:offset:atIndex:")
	sSetBytes     = objc.NewSel("setBytes:length:atIndex:")
	sSetTexture   = objc.NewSel("setTexture:atIndex:")
	sSetSampler   = objc.NewSel("setSamplerState:atIndex:")
	sDispatch     = objc.NewSel("dispatchThreadgroups:threadsPerThreadgroup:")
	sDispatchIndr = objc.NewSel("dispatchThreadgroupsWithIndirectBuffer:indirectBufferOffset:threadsPerThreadgroup:")

	// library, function, pipeline
	sNewFunction    = objc.NewSel("newFunctionWithName:")
	sMaxTotalThr    = objc.NewSel("maxTotalThreadsPerThreadgroup")
	sExecWidth      = objc.NewSel("threadExecutionWidth")
	sStaticTGMemory = objc.NewSel("staticThreadgroupMemoryLength")

	// compile options
	sNew           = objc.NewSel("new")
	sSetLangVer    = objc.NewSel("setLanguageVersion:")
	sSetFastMath   = objc.NewSel("setFastMathEnabled:")
	sSetLabel      = objc.NewSel("setLabel:")
	sSetEntryPoint = objc.NewSel("setPreserveInvariance:")

	// textures
	sTexDescNew   = objc.NewSel("new")
	sSetTexType   = objc.NewSel("setTextureType:")
	sSetPixFmt    = objc.NewSel("setPixelFormat:")
	sSetWidth     = objc.NewSel("setWidth:")
	sSetHeight    = objc.NewSel("setHeight:")
	sSetDepth     = objc.NewSel("setDepth:")
	sSetMips      = objc.NewSel("setMipmapLevelCount:")
	sSetSamples   = objc.NewSel("setSampleCount:")
	sSetArrayLen  = objc.NewSel("setArrayLength:")
	sSetUsage     = objc.NewSel("setUsage:")
	sSetStorage   = objc.NewSel("setStorageMode:")
	sNewView      = objc.NewSel("newTextureViewWithPixelFormat:textureType:levels:slices:")
	sGetBytes     = objc.NewSel("getBytes:bytesPerRow:bytesPerImage:fromRegion:mipmapLevel:slice:")
	sReplace      = objc.NewSel("replaceRegion:mipmapLevel:slice:withBytes:bytesPerRow:bytesPerImage:")
	sSetMinFilter = objc.NewSel("setMinFilter:")
	sSetMagFilter = objc.NewSel("setMagFilter:")
	sSetMipFilter = objc.NewSel("setMipFilter:")
	sSetAddrS     = objc.NewSel("setSAddressMode:")
	sSetAddrT     = objc.NewSel("setTAddressMode:")
	sSetAddrR     = objc.NewSel("setRAddressMode:")
	sSetLodMin    = objc.NewSel("setLodMinClamp:")
	sSetLodMax    = objc.NewSel("setLodMaxClamp:")
	sSetAniso     = objc.NewSel("setMaxAnisotropy:")
	sSetCompare   = objc.NewSel("setCompareFunction:")
	sSetBorder    = objc.NewSel("setBorderColor:")
	sSetNormCoord = objc.NewSel("setNormalizedCoordinates:")
	sSetSupportAB = objc.NewSel("setSupportArgumentBuffers:")

	// counter sampling
	sCSName          = objc.NewSel("name")
	sCSDescNew       = objc.NewSel("new")
	sSetCounterSet   = objc.NewSel("setCounterSet:")
	sSetSampleCount  = objc.NewSel("setSampleCount:")
	sSetStorageMode  = objc.NewSel("setStorageMode:")
	sCompPassDesc    = objc.NewSel("computePassDescriptor")
	sSampleBufAtts   = objc.NewSel("sampleBufferAttachments")
	sObjectAtIdxSub  = objc.NewSel("objectAtIndexedSubscript:")
	sSetSampleBuffer = objc.NewSel("setSampleBuffer:")
	sSetStartIdx     = objc.NewSel("setStartOfEncoderSampleIndex:")
	sSetEndIdx       = objc.NewSel("setEndOfEncoderSampleIndex:")
	sNSDataBytes     = objc.NewSel("bytes")
	sNSDataLength    = objc.NewSel("length")
)
