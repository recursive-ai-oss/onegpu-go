package onegpu

import "recursiveai.org/go/onegpu/driver"

// Capability names the device capability, limit or API feature an [*UnsupportedError] is about. The values are the
// constants below; match on them, not on text.
type Capability = driver.Capability

// The capabilities an [*UnsupportedError] can name. The value of each constant is its name without the Capability prefix.
const (
	CapabilityAdapter                            = driver.CapabilityAdapter
	CapabilityBackend                            = driver.CapabilityBackend
	CapabilityBindingArrays                      = driver.CapabilityBindingArrays
	CapabilityBindingKind                        = driver.CapabilityBindingKind
	CapabilityBlendFactor                        = driver.CapabilityBlendFactor
	CapabilityByteGranularity                    = driver.CapabilityByteGranularity
	CapabilityColorTargets                       = driver.CapabilityColorTargets
	CapabilityCommand                            = driver.CapabilityCommand
	CapabilityCompute                            = driver.CapabilityCompute
	CapabilityCooperativeMatrix                  = driver.CapabilityCooperativeMatrix
	CapabilityCooperativeMatrixShape             = driver.CapabilityCooperativeMatrixShape
	CapabilityCopyWithinTexture                  = driver.CapabilityCopyWithinTexture
	CapabilityDepth32FloatStencil8               = driver.CapabilityDepth32FloatStencil8
	CapabilityDepthBiasClamp                     = driver.CapabilityDepthBiasClamp
	CapabilityDepthClamp                         = driver.CapabilityDepthClamp
	CapabilityDepthCopy                          = driver.CapabilityDepthCopy
	CapabilityDepthStencilBufferCopy             = driver.CapabilityDepthStencilBufferCopy
	CapabilityDepthTextureCopyRegion             = driver.CapabilityDepthTextureCopyRegion
	CapabilityDescriptorHeap                     = driver.CapabilityDescriptorHeap
	CapabilityFillModeNonSolid                   = driver.CapabilityFillModeNonSolid
	CapabilityFormat                             = driver.CapabilityFormat
	CapabilityFullSubgroups                      = driver.CapabilityFullSubgroups
	CapabilityGenerateMips                       = driver.CapabilityGenerateMips
	CapabilityGenerateMipsFormat                 = driver.CapabilityGenerateMipsFormat
	CapabilityGraphics                           = driver.CapabilityGraphics
	CapabilityHeadDim                            = driver.CapabilityHeadDim
	CapabilityMaxAnisotropy                      = driver.CapabilityMaxAnisotropy
	CapabilityMaxArrayLayers                     = driver.CapabilityMaxArrayLayers
	CapabilityMaxBindGroups                      = driver.CapabilityMaxBindGroups
	CapabilityMaxBufferBytes                     = driver.CapabilityMaxBufferBytes
	CapabilityMaxPushConstantBytes               = driver.CapabilityMaxPushConstantBytes
	CapabilityMaxSampleCount                     = driver.CapabilityMaxSampleCount
	CapabilityMaxStorageBufferBindingBytes       = driver.CapabilityMaxStorageBufferBindingBytes
	CapabilityMaxTextureSize                     = driver.CapabilityMaxTextureSize
	CapabilityMaxTextureSize3D                   = driver.CapabilityMaxTextureSize3D
	CapabilityMaxVertexBuffers                   = driver.CapabilityMaxVertexBuffers
	CapabilityMaxWorkgroupCount                  = driver.CapabilityMaxWorkgroupCount
	CapabilityMaxWorkgroupInvocations            = driver.CapabilityMaxWorkgroupInvocations
	CapabilityMaxWorkgroupSize                   = driver.CapabilityMaxWorkgroupSize
	CapabilityMultisampledTextureAccess          = driver.CapabilityMultisampledTextureAccess
	CapabilityPresent                            = driver.CapabilityPresent
	CapabilityRequiredSubgroupSize               = driver.CapabilityRequiredSubgroupSize
	CapabilitySampleCount                        = driver.CapabilitySampleCount
	CapabilityShaderCode                         = driver.CapabilityShaderCode
	CapabilityShaderOperation                    = driver.CapabilityShaderOperation
	CapabilitySubgroupOperations                 = driver.CapabilitySubgroupOperations
	CapabilitySubgroupShuffle                    = driver.CapabilitySubgroupShuffle
	CapabilitySurface                            = driver.CapabilitySurface
	CapabilitySwapchainFormat                    = driver.CapabilitySwapchainFormat
	CapabilitySwapchainUsage                     = driver.CapabilitySwapchainUsage
	CapabilityTextureBytes                       = driver.CapabilityTextureBytes
	CapabilityTextureCopyFormat                  = driver.CapabilityTextureCopyFormat
	CapabilityTextureFormat                      = driver.CapabilityTextureFormat
	CapabilityTextureMips                        = driver.CapabilityTextureMips
	CapabilityTextureSize                        = driver.CapabilityTextureSize
	CapabilityTextureStorageFormat               = driver.CapabilityTextureStorageFormat
	CapabilityTextures                           = driver.CapabilityTextures
	CapabilityTimestamps                         = driver.CapabilityTimestamps
	CapabilityValidation                         = driver.CapabilityValidation
	CapabilityVertexFormat                       = driver.CapabilityVertexFormat
	CapabilityFloat16                            = driver.CapabilityFloat16
	CapabilityFloat64                            = driver.CapabilityFloat64
	CapabilityInt8                               = driver.CapabilityInt8
	CapabilityInt16                              = driver.CapabilityInt16
	CapabilityInt64                              = driver.CapabilityInt64
	CapabilityInt64Atomics                       = driver.CapabilityInt64Atomics
	CapabilityStorageBuffer16BitAccess           = driver.CapabilityStorageBuffer16BitAccess
	CapabilityUniformAndStorageBuffer16BitAccess = driver.CapabilityUniformAndStorageBuffer16BitAccess
	CapabilityStoragePushConstant16              = driver.CapabilityStoragePushConstant16
	CapabilityStorageInputOutput16               = driver.CapabilityStorageInputOutput16
	CapabilityStorageBuffer8BitAccess            = driver.CapabilityStorageBuffer8BitAccess
	CapabilityUniformAndStorageBuffer8BitAccess  = driver.CapabilityUniformAndStorageBuffer8BitAccess
	CapabilityStoragePushConstant8               = driver.CapabilityStoragePushConstant8
	CapabilityBFloat16                           = driver.CapabilityBFloat16
	CapabilityBFloat16CooperativeMatrix          = driver.CapabilityBFloat16CooperativeMatrix
	CapabilityIntegerDotProduct                  = driver.CapabilityIntegerDotProduct
	CapabilityVulkanMemoryModel                  = driver.CapabilityVulkanMemoryModel
	CapabilityRuntimeDescriptorArray             = driver.CapabilityRuntimeDescriptorArray
	CapabilityShaderNonUniform                   = driver.CapabilityShaderNonUniform
	CapabilityMutableDescriptorType              = driver.CapabilityMutableDescriptorType
	CapabilityGroupNonUniform                    = driver.CapabilityGroupNonUniform
	CapabilityGroupNonUniformVote                = driver.CapabilityGroupNonUniformVote
	CapabilityGroupNonUniformArithmetic          = driver.CapabilityGroupNonUniformArithmetic
	CapabilityGroupNonUniformBallot              = driver.CapabilityGroupNonUniformBallot
	CapabilityGroupNonUniformShuffle             = driver.CapabilityGroupNonUniformShuffle
	CapabilityGroupNonUniformShuffleRelative     = driver.CapabilityGroupNonUniformShuffleRelative
	CapabilityGroupNonUniformClustered           = driver.CapabilityGroupNonUniformClustered
	CapabilityGroupNonUniformQuad                = driver.CapabilityGroupNonUniformQuad
	CapabilityDotProductInputAll                 = driver.CapabilityDotProductInputAll
	CapabilityDotProductInput4x8Bit              = driver.CapabilityDotProductInput4x8Bit
	CapabilityDotProductInput4x8BitPacked        = driver.CapabilityDotProductInput4x8BitPacked
	CapabilityDotProduct                         = driver.CapabilityDotProduct
	CapabilityLostTimeoutEnv                     = driver.CapabilityLostTimeoutEnv
)
