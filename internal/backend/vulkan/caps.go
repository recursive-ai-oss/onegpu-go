//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// vkProbe is everything queried from a physical device before its logical device is made. The feature structures
// double as the enabled-feature set: a device enables what it reports, so a shader checked against the capabilities
// can use it.
type vkProbe struct {
	in      *vkInstance
	a       vkAdapter
	exts    map[string]bool
	f2      vk.PhysicalDeviceFeatures2
	f11     vk.PhysicalDeviceVulkan11Features
	f12     vk.PhysicalDeviceVulkan12Features
	f13     vk.PhysicalDeviceVulkan13Features
	coopF   vk.PhysicalDeviceCooperativeMatrixFeaturesKHR
	bf16F   vk.PhysicalDeviceShaderBfloat16FeaturesKHR
	p2      vk.PhysicalDeviceProperties2
	p11     vk.PhysicalDeviceVulkan11Properties
	p13     vk.PhysicalDeviceVulkan13Properties
	mem     vk.PhysicalDeviceMemoryProperties
	tsBits  uint32
	shapes  []driver.CooperativeMatrixShape
	hasCoop bool
	hasBF16 bool
	hasV13  bool
}

func (in *vkInstance) deviceExtensions(pd vk.PhysicalDevice) map[string]bool {
	var n uint32
	if r := in.fns.EnumerateDeviceExtensionProperties(pd, nil, &n, nil); r != vk.Success || n == 0 {
		return map[string]bool{}
	}
	props := make([]vk.ExtensionProperties, n)
	if r := in.fns.EnumerateDeviceExtensionProperties(pd, nil, &n, &props[0]); r != vk.Success && r != vk.Incomplete {
		return map[string]bool{}
	}
	set := make(map[string]bool, n)
	for _, p := range props[:n] {
		set[vkFixedString(p.ExtensionName[:])] = true
	}
	return set
}

func (in *vkInstance) probe(a vkAdapter) *vkProbe {
	p := &vkProbe{in: in, a: a}
	p.exts = in.deviceExtensions(a.pd)
	p.hasV13 = a.props.ApiVersion >= vkMakeVersion(1, 3, 0)
	p.hasCoop = p.exts["VK_KHR_cooperative_matrix"]
	p.hasBF16 = p.exts["VK_KHR_shader_bfloat16"]

	p.f2 = vk.NewPhysicalDeviceFeatures2()
	p.f11 = vk.NewPhysicalDeviceVulkan11Features()
	p.f12 = vk.NewPhysicalDeviceVulkan12Features()
	p.f13 = vk.NewPhysicalDeviceVulkan13Features()
	p.coopF = vk.NewPhysicalDeviceCooperativeMatrixFeaturesKHR()
	p.bf16F = vk.NewPhysicalDeviceShaderBfloat16FeaturesKHR()
	tail := &p.f2.PNext
	chain := func(next unsafe.Pointer, pn *unsafe.Pointer) *unsafe.Pointer {
		*tail = next
		return pn
	}
	tail = chain(unsafe.Pointer(&p.f11), &p.f11.PNext)
	tail = chain(unsafe.Pointer(&p.f12), &p.f12.PNext)
	if p.hasV13 {
		tail = chain(unsafe.Pointer(&p.f13), &p.f13.PNext)
	}
	if p.hasCoop {
		tail = chain(unsafe.Pointer(&p.coopF), &p.coopF.PNext)
	}
	if p.hasBF16 {
		tail = chain(unsafe.Pointer(&p.bf16F), &p.bf16F.PNext)
	}
	in.fns.GetPhysicalDeviceFeatures2(a.pd, &p.f2)

	p.p2 = vk.NewPhysicalDeviceProperties2()
	p.p11 = vk.NewPhysicalDeviceVulkan11Properties()
	p.p13 = vk.NewPhysicalDeviceVulkan13Properties()
	p.p2.PNext = unsafe.Pointer(&p.p11)
	if p.hasV13 {
		p.p11.PNext = unsafe.Pointer(&p.p13)
	}
	in.fns.GetPhysicalDeviceProperties2(a.pd, &p.p2)
	in.fns.GetPhysicalDeviceMemoryProperties(a.pd, &p.mem)

	var n uint32
	in.fns.GetPhysicalDeviceQueueFamilyProperties(a.pd, &n, nil)
	fam := make([]vk.QueueFamilyProperties, n)
	if n > 0 {
		in.fns.GetPhysicalDeviceQueueFamilyProperties(a.pd, &n, &fam[0])
		p.tsBits = fam[a.qfam].TimestampValidBits
	}
	if p.hasCoop && p.coopF.CooperativeMatrix != 0 && in.fns.Has("GetPhysicalDeviceCooperativeMatrixPropertiesKHR") {
		p.shapes = p.cooperativeShapes()
	}
	return p
}

func vkScalar(t vk.ComponentTypeKHR) driver.ScalarType {
	switch t {
	case vk.ComponentTypeFLOAT16KHR:
		return driver.ScalarF16
	case vk.ComponentTypeFLOAT32KHR:
		return driver.ScalarF32
	case vk.ComponentTypeFLOAT64KHR:
		return driver.ScalarF64
	case vk.ComponentTypeSINT8KHR:
		return driver.ScalarI8
	case vk.ComponentTypeSINT16KHR:
		return "sint16"
	case vk.ComponentTypeSINT32KHR:
		return driver.ScalarI32
	case vk.ComponentTypeSINT64KHR:
		return "sint64"
	case vk.ComponentTypeUINT8KHR:
		return driver.ScalarU8
	case vk.ComponentTypeUINT16KHR:
		return "uint16"
	case vk.ComponentTypeUINT32KHR:
		return driver.ScalarU32
	case vk.ComponentTypeUINT64KHR:
		return "uint64"
	case vk.ComponentTypeBFLOAT16KHR:
		return driver.ScalarBF
	case 1000491000:
		return "sint8packed"
	case 1000491001:
		return "uint8packed"
	case 1000491002:
		return "float8e4m3"
	case 1000491003:
		return "float8e5m2"
	}
	return "unknown"
}

func (p *vkProbe) cooperativeShapes() []driver.CooperativeMatrixShape {
	var n uint32
	if r := p.in.fns.GetPhysicalDeviceCooperativeMatrixPropertiesKHR(p.a.pd, &n, nil); r != vk.Success || n == 0 {
		return nil
	}
	props := make([]vk.CooperativeMatrixPropertiesKHR, n)
	for i := range props {
		props[i] = vk.NewCooperativeMatrixPropertiesKHR()
	}
	if r := p.in.fns.GetPhysicalDeviceCooperativeMatrixPropertiesKHR(p.a.pd, &n, &props[0]); r != vk.Success && r != vk.Incomplete {
		return nil
	}
	var out []driver.CooperativeMatrixShape
	for _, s := range props[:n] {
		if s.Scope != vk.ScopeSubgroupKHR {
			continue
		}
		out = append(out, driver.CooperativeMatrixShape{
			M: s.MSize, N: s.NSize, K: s.KSize,
			A: vkScalar(s.AType), B: vkScalar(s.BType), C: vkScalar(s.CType), Result: vkScalar(s.ResultType),
			Saturating: s.SaturatingAccumulation != 0,
		})
	}
	return out
}

func vkBool(b vk.Bool32) bool { return b != 0 }

// maxDeviceLocalHeap is the size of the largest device-local memory heap.
func (p *vkProbe) maxDeviceLocalHeap() uint64 {
	var best uint64
	for i := uint32(0); i < p.mem.MemoryHeapCount && i < 16; i++ {
		h := p.mem.MemoryHeaps[i]
		if h.Flags&vk.MemoryHeapDeviceLocalBit != 0 && uint64(h.Size) > best {
			best = uint64(h.Size)
		}
	}
	if best == 0 { // no heap flagged: use the largest
		for i := uint32(0); i < p.mem.MemoryHeapCount && i < 16; i++ {
			if s := uint64(p.mem.MemoryHeaps[i].Size); s > best {
				best = s
			}
		}
	}
	return best
}

// capabilities turns the probe into data. Every value comes from the platform's own query, never from the vendor name.
func (p *vkProbe) capabilities() driver.Capabilities {
	lim := &p.a.props.Limits
	f := &p.f2.Features
	var c driver.Capabilities
	c.Timestamps = vkBool(lim.TimestampComputeAndGraphics) && p.tsBits > 0
	c.MultiDrawIndirect = vkBool(f.MultiDrawIndirect)
	c.IndirectFirstInstance = vkBool(f.DrawIndirectFirstInstance)
	c.DepthClamp = vkBool(f.DepthClamp)
	c.DepthBiasClamp = vkBool(f.DepthBiasClamp)
	c.NonUniformArrayIndexing = vkBool(p.f12.ShaderSampledImageArrayNonUniformIndexing)
	c.PushConstants = lim.MaxPushConstantsSize >= 128
	// The highest sample count both colour and depth attachments support, capped at 8.
	samples := lim.FramebufferColorSampleCounts & lim.FramebufferDepthSampleCounts
	c.MaxSampleCount = 1
	for _, s := range []struct {
		bit vk.SampleCountFlags
		n   uint32
	}{{vk.SampleCount2Bit, 2}, {vk.SampleCount4Bit, 4}, {vk.SampleCount8Bit, 8}} {
		if samples&s.bit != 0 {
			c.MaxSampleCount = s.n
		}
	}
	c.MaxAnisotropy = 1
	if vkBool(f.SamplerAnisotropy) {
		c.MaxAnisotropy = uint32(lim.MaxSamplerAnisotropy)
	}
	c.MaxTextureSize = lim.MaxImageDimension2D
	c.MaxTextureSize3D = lim.MaxImageDimension3D
	c.MaxArrayLayers = lim.MaxImageArrayLayers
	c.MaxResourceArrayCount = min(lim.MaxPerStageDescriptorSampledImages, lim.MaxPerStageDescriptorSamplers)

	k := &c.Compute
	k.SubgroupSize = p.p11.SubgroupSize
	if p.p11.SubgroupSupportedStages&vk.ShaderStageComputeBit != 0 {
		k.SubgroupOps = driver.SubgroupOps(p.p11.SubgroupSupportedOperations & 0xff)
	}
	if p.hasV13 {
		k.SubgroupMinSize = p.p13.MinSubgroupSize
		k.SubgroupMaxSize = p.p13.MaxSubgroupSize
		k.FullSubgroups = vkBool(p.f13.ComputeFullSubgroups)
		k.SubgroupSizeControl = vkBool(p.f13.SubgroupSizeControl) && p.p13.RequiredSubgroupSizeStages&vk.ShaderStageComputeBit != 0
	}
	var sf driver.ShaderFeatures
	set := func(on bool, f driver.ShaderFeatures) {
		if on {
			sf |= f
		}
	}
	set(vkBool(p.f12.ShaderFloat16), driver.FeatureFloat16)
	set(vkBool(f.ShaderInt16), driver.FeatureInt16)
	set(vkBool(f.ShaderFloat64), driver.FeatureFloat64)
	set(vkBool(f.ShaderInt64), driver.FeatureInt64)
	set(vkBool(p.f11.StorageBuffer16BitAccess), driver.FeatureStorageBuffer16)
	set(vkBool(p.f11.UniformAndStorageBuffer16BitAccess), driver.FeatureUniformBuffer16)
	set(vkBool(p.f11.StoragePushConstant16), driver.FeaturePushConstant16)
	set(vkBool(p.f11.StorageInputOutput16), driver.FeatureInputOutput16)
	set(vkBool(p.f12.ShaderBufferInt64Atomics) && vkBool(p.f12.ShaderSharedInt64Atomics), driver.FeatureInt64Atomics)
	bf := p.hasBF16 && vkBool(p.bf16F.ShaderBFloat16Type)
	set(bf, driver.FeatureBFloat16)
	dot := p.hasV13 && vkBool(p.f13.ShaderIntegerDotProduct)
	set(dot, driver.FeatureIntegerDotProduct)
	set(vkBool(p.f12.VulkanMemoryModel), driver.FeatureVulkanMemoryModel)
	coop := len(p.shapes) > 0
	set(coop, driver.FeatureCooperativeMatrix)
	k.ShaderFeatures = sf
	k.Integer8 = vkBool(p.f12.ShaderInt8) && vkBool(p.f12.StorageBuffer8BitAccess)
	k.Int8DotProduct = dot
	k.BFloat16 = bf
	k.CooperativeMatrix = coop
	k.CooperativeMatrices = p.shapes

	k.MaxWorkgroupSize = lim.MaxComputeWorkGroupSize
	k.MaxWorkgroupInvocations = lim.MaxComputeWorkGroupInvocations
	k.MaxWorkgroupCount = min(lim.MaxComputeWorkGroupCount[0], lim.MaxComputeWorkGroupCount[1], lim.MaxComputeWorkGroupCount[2])
	k.MaxWorkgroupMemoryBytes = lim.MaxComputeSharedMemorySize
	k.MaxStorageBufferBindingBytes = uint64(lim.MaxStorageBufferRange)
	// The largest buffer: what the driver can allocate, capped by the biggest device-local heap.
	maxBuf := uint64(p.p11.MaxMemoryAllocationSize)
	if p.hasV13 {
		maxBuf = min(maxBuf, uint64(p.p13.MaxBufferSize))
	}
	if h := p.maxDeviceLocalHeap(); h > 0 {
		maxBuf = min(maxBuf, h)
	}
	k.MaxBufferBytes = maxBuf
	k.MaxStorageBuffersPerStage = lim.MaxPerStageDescriptorStorageBuffers
	k.MaxBindGroups = lim.MaxBoundDescriptorSets
	k.StorageBufferOffsetAlignment = uint32(lim.MinStorageBufferOffsetAlignment)
	return c
}
