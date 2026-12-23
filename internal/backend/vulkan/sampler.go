//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// vkSampler is a VkSampler. Bind groups that use it keep nothing alive: a descriptor that names a destroyed sampler
// is only invalid to use, and the retire rule keeps the sampler until every submission that may use it has finished.
type vkSampler struct {
	d      *vkDevice
	handle vk.Sampler
	key    uint64
	closed bool
}

func vkFilter(f driver.FilterMode) vk.Filter {
	if f == driver.FilterLinear {
		return vk.FilterLinear
	}
	return vk.FilterNearest
}

func vkAddress(a driver.AddressMode) vk.SamplerAddressMode {
	switch a {
	case driver.AddressRepeat:
		return vk.SamplerAddressModeRepeat
	case driver.AddressMirror:
		return vk.SamplerAddressModeMirroredRepeat
	}
	return vk.SamplerAddressModeClampToEdge
}

// vkCompareOps follows driver.CompareFunc: the reference is the left operand, as in Vulkan 1.3 16.8 (Depth Compare
// Operation), where the result is "D_ref op D".
var vkCompareOps = [...]vk.CompareOp{
	driver.CompareNever:        vk.CompareOpNever,
	driver.CompareLess:         vk.CompareOpLess,
	driver.CompareEqual:        vk.CompareOpEqual,
	driver.CompareLessEqual:    vk.CompareOpLessOrEqual,
	driver.CompareGreater:      vk.CompareOpGreater,
	driver.CompareNotEqual:     vk.CompareOpNotEqual,
	driver.CompareGreaterEqual: vk.CompareOpGreaterOrEqual,
	driver.CompareAlways:       vk.CompareOpAlways,
}

// CreateSampler implements driver.TextureDevice.
func (d *vkDevice) CreateSampler(desc driver.SamplerDesc) (driver.Sampler, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("CreateSampler"); err != nil {
		return nil, err
	}
	if d.closed {
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	d.reap()
	ci := vk.NewSamplerCreateInfo()
	ci.MagFilter = vkFilter(desc.Mag)
	ci.MinFilter = vkFilter(desc.Min)
	ci.MipmapMode = vk.SamplerMipmapModeNearest
	if desc.Mip == driver.FilterLinear {
		ci.MipmapMode = vk.SamplerMipmapModeLinear
	}
	ci.AddressModeU, ci.AddressModeV, ci.AddressModeW = vkAddress(desc.AddressU), vkAddress(desc.AddressV), vkAddress(desc.AddressW)
	if desc.MaxAnisotropy > 1 {
		// The root has refused a value above Capabilities.MaxAnisotropy, which is 1 without the samplerAnisotropy feature.
		ci.AnisotropyEnable = 1
		ci.MaxAnisotropy = desc.MaxAnisotropy
	} else {
		ci.MaxAnisotropy = 1
	}
	if desc.Compare != driver.CompareNone && int(desc.Compare) < len(vkCompareOps) {
		ci.CompareEnable = 1
		ci.CompareOp = vkCompareOps[desc.Compare]
	}
	ci.MinLod = desc.MinLod
	ci.MaxLod = min(desc.MaxLod, vk.LodClampNone)
	ci.BorderColor = vk.BorderColorFloatOpaqueBlack
	s := &vkSampler{d: d}
	if r := d.fns.CreateSampler(d.handle, &ci, nil, &s.handle); r != vk.Success {
		return nil, d.fail("vkCreateSampler", r)
	}
	d.registerHandle(uint64(s.handle))
	s.key = d.track(s.destroy)
	return s, nil
}

func (s *vkSampler) destroy() {
	d := s.d
	d.fns.DestroySampler(d.handle, s.handle, nil)
	d.unregisterHandle(uint64(s.handle))
}

// Close implements driver.Sampler.
func (s *vkSampler) Close() error {
	d := s.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !s.closed {
		s.closed = true
		d.retire(s.key)
	}
	return nil
}
