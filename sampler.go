package onegpu

import (
	"fmt"
	"math"

	"recursiveai.org/go/onegpu/driver"
)

// FilterMode is how texels (or levels) are combined when a sample falls between them.
type FilterMode = driver.FilterMode

// The filter modes.
const (
	FilterNearest = driver.FilterNearest
	FilterLinear  = driver.FilterLinear
)

// AddressMode is how a coordinate outside [0, 1) is mapped inside the texture (Vulkan 1.3 16.6, Texel Coordinate Wrapping).
type AddressMode = driver.AddressMode

// The address modes.
const (
	AddressClamp  = driver.AddressClamp  // use the nearest edge texel
	AddressRepeat = driver.AddressRepeat // wrap around
	AddressMirror = driver.AddressMirror // wrap around, mirrored on every second period
)

// CompareFunc is the test a comparison sampler applies: the reference value OP the stored depth.
type CompareFunc = driver.CompareFunc

// The comparison functions. [CompareNone] makes a plain sampler.
const (
	CompareNone         = driver.CompareNone
	CompareNever        = driver.CompareNever
	CompareLess         = driver.CompareLess
	CompareEqual        = driver.CompareEqual
	CompareLessEqual    = driver.CompareLessEqual
	CompareGreater      = driver.CompareGreater
	CompareNotEqual     = driver.CompareNotEqual
	CompareGreaterEqual = driver.CompareGreaterEqual
	CompareAlways       = driver.CompareAlways
)

// SamplerDesc describes a sampler. The zero value is nearest filtering everywhere, clamped edges, no comparison, no
// anisotropy and every mip level.
type SamplerDesc struct {
	// Mag is the filter when the texture is magnified, Min when it is minified, Mip between mip levels.
	Mag, Min, Mip FilterMode
	// AddressU, AddressV and AddressW map coordinates outside the texture on each axis.
	AddressU, AddressV, AddressW AddressMode
	// Compare makes a comparison sampler (shadow lookups); texels are compared with the reference and the result, 1 or
	// 0, is filtered. Use it with depth textures.
	Compare CompareFunc
	// MaxAnisotropy is the largest number of samples along the long axis of a stretched footprint: 0 or 1 for none, up to
	// Capabilities().MaxAnisotropy. It has an effect when the level of detail comes from derivatives.
	MaxAnisotropy float32
	// MinLod is the smallest level of detail used, 0 by default. When LimitMaxLod is set, MaxLod is the largest (set
	// MaxLod to 0 to use only the base level); otherwise the largest level of the texture is the limit.
	MinLod, MaxLod float32
	LimitMaxLod    bool
	Label          string
}

// LinearSampler returns the description of a sampler that filters linearly between texels and levels.
func LinearSampler() SamplerDesc {
	return SamplerDesc{Mag: FilterLinear, Min: FilterLinear, Mip: FilterLinear}
}

// NearestSampler returns the description of a sampler that picks the nearest texel and level.
func NearestSampler() SamplerDesc { return SamplerDesc{} }

// Sampler holds sampling state. Its methods are safe for concurrent use.
type Sampler struct {
	dev  *Device
	be   driver.Sampler
	desc SamplerDesc
	closeOnce
}

// Desc returns the description the sampler was made with.
func (s *Sampler) Desc() SamplerDesc { return s.desc }

// Device returns the device that made the sampler.
func (s *Sampler) Device() *Device { return s.dev }

// Close releases the sampler. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (s *Sampler) Close() error {
	if s.markClosed() {
		s.dev.release(s.be)
	}
	return nil
}

// NewSampler creates a sampler.
//
// Errors: [*ShapeError] for an unknown mode, a negative or NaN level of detail, a MaxLod below MinLod or an anisotropy
// below 1; [*UnsupportedError] (a limit) for an anisotropy above Capabilities().MaxAnisotropy.
func (d *Device) NewSampler(desc SamplerDesc) (*Sampler, error) {
	const op = "Device.NewSampler"
	td, err := d.textureBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	shape := func(arg, msg string) error { return &ShapeError{Op: op, Arg: arg, Msg: msg} }
	if desc.Mag > FilterLinear || desc.Min > FilterLinear || desc.Mip > FilterLinear {
		return nil, shape("filter", "is not a filter mode")
	}
	if desc.AddressU > AddressMirror || desc.AddressV > AddressMirror || desc.AddressW > AddressMirror {
		return nil, shape("address", "is not an address mode")
	}
	if desc.Compare > CompareAlways {
		return nil, shape("compare", "is not a comparison function")
	}
	aniso := desc.MaxAnisotropy
	switch {
	case aniso == 0:
		aniso = 1
	case !(aniso >= 1) || math.IsInf(float64(aniso), 0):
		return nil, shape("maxAnisotropy", fmt.Sprintf("%v is not 0 or at least 1", desc.MaxAnisotropy))
	}
	if aniso > 1 {
		if m := d.caps.MaxAnisotropy; float64(aniso) > float64(m) {
			return nil, &UnsupportedError{Capability: CapabilityMaxAnisotropy, Need: uint64(aniso), Have: uint64(m), Limit: true}
		}
	}
	if !(desc.MinLod >= 0) || math.IsInf(float64(desc.MinLod), 0) {
		return nil, shape("minLod", fmt.Sprintf("%v is not a finite number from 0", desc.MinLod))
	}
	maxLod := float32(driver.LodUnbounded)
	if desc.LimitMaxLod {
		if !(desc.MaxLod >= desc.MinLod) || math.IsInf(float64(desc.MaxLod), 0) {
			return nil, shape("maxLod", fmt.Sprintf("%v is below minLod %v or not finite", desc.MaxLod, desc.MinLod))
		}
		maxLod = desc.MaxLod
	}
	be, err := td.CreateSampler(driver.SamplerDesc{Mag: desc.Mag, Min: desc.Min, Mip: desc.Mip, AddressU: desc.AddressU, AddressV: desc.AddressV,
		AddressW: desc.AddressW, Compare: desc.Compare, MaxAnisotropy: aniso, MinLod: desc.MinLod, MaxLod: maxLod, Label: desc.Label})
	if err != nil {
		return nil, d.wrapCompute(op, err)
	}
	return &Sampler{dev: d, be: be, desc: desc}, nil
}
