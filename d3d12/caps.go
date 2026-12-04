//go:build windows && amd64

package d3d12

import (
	"recursiveai.org/go/onegpu/driver"
)

// checkFeature calls ID3D12Device::CheckFeatureSupport into a zeroed block of size bytes; it returns nil when the
// runtime does not know the feature.
func (d *device) checkFeature(feature uint32, size int) *mem {
	m := newMem(size)
	if hres(int32(d.dev.call(13, uintptr(feature), m.addr(0), uintptr(size)))).failed() {
		m.free()
		return nil
	}
	return m
}

// highestShaderModel returns the highest shader model the device supports as the D3D_SHADER_MODEL value (0x60 for 6.0),
// 0 when it supports none.
func (d *device) highestShaderModel() uint32 {
	for _, v := range []uint32{0x6A, 0x69, 0x68, 0x67, 0x66, 0x65, 0x64, 0x63, 0x62, 0x61, 0x60} {
		m := newMem(4)
		m.u32(0, v)
		r := hres(int32(d.dev.call(13, featShaderModel, m.addr(0), 4)))
		got := m.rd32(0)
		m.free()
		if !r.failed() {
			return got
		}
	}
	return 0
}

// capabilities reads what the runtime reports about the device (CheckFeatureSupport) and the limits the D3D12 and HLSL
// specifications fix for every device.
func (d *device) capabilities() driver.Capabilities {
	var c driver.Capabilities
	c.CodeTargets = 1 << driver.CodeDXIL
	c.PushConstants = true
	c.NonUniformArrayIndexing = true
	// Drawing: indirect draws take any count and first instance, depth clipping and the bias clamp are rasterizer state, and
	// triangles can be outlined. Point polygons have no Direct3D 12 equivalent; a pipeline asking for them is refused.
	c.MultiDrawIndirect = true
	c.IndirectFirstInstance = true
	c.DepthClamp = true
	c.DepthBiasClamp = true
	c.FillModeNonSolid = true
	c.MaxSampleCount = d.maxSampleCount()
	c.MaxTextureSize = 16384
	c.MaxTextureSize3D = 2048
	c.MaxArrayLayers = 2048
	c.MaxAnisotropy = 16
	if d.tsHz != 0 {
		c.Timestamps = true
	}
	cc := &c.Compute
	cc.MaxWorkgroupSize = [3]uint32{1024, 1024, 64} // D3D12 compute shader limits (HLSL numthreads)
	cc.MaxWorkgroupInvocations = 1024
	cc.MaxWorkgroupCount = 65535 // D3D12_CS_DISPATCH_MAX_THREAD_GROUPS_PER_DIMENSION
	cc.MaxWorkgroupMemoryBytes = 32768
	cc.StorageBufferOffsetAlignment = 16
	cc.MaxBindGroups = 8

	budget := max(d.ad.desc.dedicated, d.ad.desc.sharedS)
	if b := d.memoryBudget(); b != 0 {
		budget = b / 4 // a quarter of the budget: a buffer of the largest size plus its staging copy must both fit
	}
	// Buffers are capped at 4 GiB less one alignment unit so every size fits the 32-bit element counts of buffer views.
	maxBuf := min(max(budget, 128<<20), 4<<30-256)
	maxBuf &^= 255
	cc.MaxBufferBytes = maxBuf
	cc.MaxStorageBufferBindingBytes = maxBuf

	tier := uint32(1)
	if o := d.checkFeature(featD3D12Options, 60); o != nil {
		if o.rd32(0) != 0 {
			cc.ShaderFeatures |= driver.FeatureFloat64
		}
		tier = o.rd32(16)
		o.free()
	}
	switch {
	case tier >= 3:
		cc.MaxStorageBuffersPerStage = 1 << 20
		c.MaxResourceArrayCount = 1 << 20
	case tier == 2:
		cc.MaxStorageBuffersPerStage = 64
		c.MaxResourceArrayCount = 1 << 16
	default:
		cc.MaxStorageBuffersPerStage = 8
		c.MaxResourceArrayCount = 128
	}
	sm := d.highestShaderModel()
	if o := d.checkFeature(featD3D12Options1, 24); o != nil {
		if o.rd32(0) != 0 { // WaveOps
			cc.SubgroupMinSize = o.rd32(4)
			cc.SubgroupMaxSize = o.rd32(8)
			cc.SubgroupSize = cc.SubgroupMinSize
			cc.SubgroupOps = driver.SubgroupBasic | driver.SubgroupVote | driver.SubgroupArithmetic | driver.SubgroupBallot |
				driver.SubgroupShuffle | driver.SubgroupQuad
		}
		if o.rd32(20) != 0 { // Int64ShaderOps
			cc.ShaderFeatures |= driver.FeatureInt64
			if sm >= 0x66 {
				cc.ShaderFeatures |= driver.FeatureInt64Atomics
			}
		}
		o.free()
	}
	if o := d.checkFeature(featD3D12Options4, 12); o != nil {
		if o.rd32(8) != 0 { // Native16BitShaderOpsSupported
			cc.ShaderFeatures |= driver.FeatureFloat16 | driver.FeatureInt16 | driver.FeatureStorageBuffer16 |
				driver.FeatureUniformBuffer16 | driver.FeaturePushConstant16 | driver.FeatureInputOutput16
		}
		o.free()
	}
	if sm >= 0x64 { // dot4add_u8packed and dot4add_i8packed are shader model 6.4
		cc.ShaderFeatures |= driver.FeatureIntegerDotProduct
		cc.Int8DotProduct = true
	}
	return c
}

// maxSampleCount is the highest sample count (up to 8) the device supports for an RGBA8 render target
// (D3D12_FEATURE_MULTISAMPLE_QUALITY_LEVELS); 1 when it supports no multisampling.
func (d *device) maxSampleCount() uint32 {
	best := uint32(1)
	for _, n := range []uint32{2, 4, 8} {
		m := newMem(16)
		m.u32(0, 28) // DXGI_FORMAT_R8G8B8A8_UNORM
		m.u32(4, n)
		if !hres(int32(d.dev.call(13, featMultisampleQuality, m.addr(0), 16))).failed() && m.rd32(12) > 0 {
			best = n
		}
		m.free()
	}
	return best
}

// memoryBudget is the larger of the local and non-local memory budgets the system offers the process
// (IDXGIAdapter3::QueryVideoMemoryInfo); 0 when the adapter does not answer.
func (d *device) memoryBudget() uint64 {
	a3 := d.ad.ptr.queryInterface(&iidIDXGIAdapter3)
	if a3 == 0 {
		return 0
	}
	defer a3.release()
	var best uint64
	for seg := uintptr(0); seg < 2; seg++ {
		m := newMem(32)
		if !hres(int32(a3.call(14, 0, seg, m.addr(0)))).failed() { // QueryVideoMemoryInfo
			best = max(best, m.rd64(0))
		}
		m.free()
	}
	return best
}
