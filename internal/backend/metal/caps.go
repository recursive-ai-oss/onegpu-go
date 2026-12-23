//go:build darwin && !ios && arm64

package metal

import (
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

// mtlCapabilities reads what the device reports. Values that Apple's feature set tables fix for every Apple-silicon GPU
// (the Apple7 family and later: M1 and newer) are constants here; everything the platform can be asked is asked.
func mtlCapabilities(id objc.ID) driver.Capabilities {
	var c driver.Capabilities
	c.CodeTargets = 1 << driver.CodeMSL
	c.PushConstants = true
	c.MaxSampleCount = 1
	for _, n := range []uintptr{2, 4, 8} {
		if objc.Bool(objc.Msg(id, sSupportsSampleCount, n)) {
			c.MaxSampleCount = uint32(n)
		}
	}
	// Apple feature set tables: Apple7 and later textures are up to 16384 texels, 3-D up to 2048, 2048 array layers.
	c.MaxTextureSize = 16384
	c.MaxTextureSize3D = 2048
	c.MaxArrayLayers = 2048
	c.MaxResourceArrayCount = 128
	c.MaxAnisotropy = 16
	// Indirect draws are issued one record at a time, so several per call work; Apple GPUs take a base instance in the record.
	c.MultiDrawIndirect = true
	c.IndirectFirstInstance = true
	// Metal outlines triangles (MTLTriangleFillModeLines) but cannot fill them as points.
	c.FillModeNonSolid = true
	c.DepthClamp = true
	c.DepthBiasClamp = true

	k := &c.Compute
	// Metal threadgroups are scheduled in SIMD-groups of 32 threads on Apple silicon (Metal Feature Set Tables: SIMD
	// group size). Every Apple7 GPU lists these SIMD-group operations; Metal has no clustered reductions.
	k.SubgroupSize, k.SubgroupMinSize, k.SubgroupMaxSize = 32, 32, 32
	k.FullSubgroups = true
	k.SubgroupSizeControl = false
	k.SubgroupOps = driver.SubgroupBasic | driver.SubgroupVote | driver.SubgroupArithmetic | driver.SubgroupBallot |
		driver.SubgroupShuffle | driver.SubgroupShuffleRelative | driver.SubgroupQuad
	k.ShaderFeatures = driver.FeatureFloat16 | driver.FeatureInt16 | driver.FeatureInt64 | driver.FeatureStorageBuffer16 |
		driver.FeatureUniformBuffer16 | driver.FeaturePushConstant16 | driver.FeatureInputOutput16 | driver.FeatureCooperativeMatrix |
		driver.FeatureVulkanMemoryModel // the declaration is SPIR-V's; MSL has no separate model and its barriers carry the ordering the kernels need
	k.Integer8 = true
	k.CooperativeMatrix = true
	// SIMD-group matrices are 8x8 (Metal Shading Language spec, simdgroup_matrix): half and float elements, accumulating
	// in the element type of the matrix.
	k.CooperativeMatrices = []driver.CooperativeMatrixShape{
		{M: 8, N: 8, K: 8, A: driver.ScalarF16, B: driver.ScalarF16, C: driver.ScalarF16, Result: driver.ScalarF16},
		{M: 8, N: 8, K: 8, A: driver.ScalarF32, B: driver.ScalarF32, C: driver.ScalarF32, Result: driver.ScalarF32},
		// simdgroup_multiply_accumulate takes half operands with a float accumulator.
		{M: 8, N: 8, K: 8, A: driver.ScalarF16, B: driver.ScalarF16, C: driver.ScalarF32, Result: driver.ScalarF32},
	}
	// bfloat is Metal Shading Language 3.1: a device counts when a kernel that uses it, and its matrices, compiles.
	if mtlCompiles(id, mtlBFloatProbe, mtlLanguage31) {
		k.BFloat16 = true
		k.ShaderFeatures |= driver.FeatureBFloat16
		k.CooperativeMatrices = append(k.CooperativeMatrices,
			driver.CooperativeMatrixShape{M: 8, N: 8, K: 8, A: driver.ScalarBF, B: driver.ScalarBF, C: driver.ScalarF32, Result: driver.ScalarF32})
	}
	var sz mtlSize
	objc.MsgS(uintptr(unsafe.Pointer(&sz)), id, sMaxThreadsPerTG)
	k.MaxWorkgroupSize = [3]uint32{uint32(sz.w), uint32(sz.h), uint32(sz.d)}
	k.MaxWorkgroupInvocations = 1024
	// Metal's thread grid is at most 2^32-1 threads per axis; the library's own limit keeps a grid of workgroups of one
	// thread inside it.
	k.MaxWorkgroupCount = 4194303
	k.MaxWorkgroupMemoryBytes = uint32(objc.Msg(id, sMaxTGMemory))
	maxBuf := uint64(objc.Msg(id, sMaxBufferLength))
	k.MaxBufferBytes = maxBuf
	k.MaxStorageBufferBindingBytes = maxBuf
	// A compute function has 31 buffer argument slots; one of them carries the push constants.
	k.MaxStorageBuffersPerStage = 30
	k.MaxBindGroups = 8
	k.StorageBufferOffsetAlignment = 32
	k.SubmissionWorkBudget = 1 << 33
	return c
}

// mtlBFloatProbe uses bfloat storage and a bfloat simdgroup matrix product accumulated in float.
const mtlBFloatProbe = `#include <metal_stdlib>
using namespace metal;
kernel void probe(device bfloat* a [[buffer(0)]], device float* o [[buffer(1)]]) {
    simdgroup_matrix<bfloat, 8, 8> x = make_filled_simdgroup_matrix<bfloat, 8, 8>(bfloat(1.0f));
    simdgroup_matrix<float, 8, 8> c = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    simdgroup_multiply_accumulate(c, x, x, c);
    simdgroup_store(c, o, 8);
    a[0] = bfloat(2.0f);
}
`
