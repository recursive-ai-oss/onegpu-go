// Package texel holds the CPU backend's texture model: image storage, the byte codec of every texel format, region
// copies, mip generation and the sampling equations of Vulkan 1.3 chapter 16 (filtering, addressing, level of detail,
// depth comparison, gather). Arithmetic is float64 with a fixed evaluation order and every product wrapped in an explicit
// conversion, so no fused multiply-add can change a result on any architecture. The package imports no unsafe.
package texel

import (
	"math"

	"recursiveai.org/go/onegpu/driver"
)

// Texel is one decoded texel: F for formats a shader reads as float, I (raw bits; sint as two's complement) for integer
// formats. Channels the format lacks read 0, and alpha reads 1 (Vulkan 1.3 16.? Texel Input Operations).
type Texel struct {
	F [4]float64
	I [4]uint32
}

var (
	srgbDecode [256]float64
)

func init() {
	for i := range srgbDecode {
		srgbDecode[i] = srgbToLinear(float64(i) / 255)
	}
}

// srgbToLinear is the sRGB electro-optical transfer function (Khronos Data Format Specification 13.3).
func srgbToLinear(c float64) float64 {
	if c <= 0.04045 {
		return c / 12.92
	}
	return math.Pow(float64((c+0.055)/1.055), 2.4)
}

// linearToSRGB is its inverse, with the input clamped to [0, 1].
func linearToSRGB(c float64) float64 {
	if !(c > 0) {
		return 0
	}
	if c >= 1 {
		return 1
	}
	if c <= 0.0031308 {
		return float64(c * 12.92)
	}
	return float64(1.055*math.Pow(c, 1/2.4)) - 0.055
}

func f16ToF64(h uint16) float64 {
	e := int(h>>10) & 0x1f
	m := float64(h & 0x3ff)
	var v float64
	switch e {
	case 0:
		v = m * (1.0 / (1 << 24))
	case 0x1f:
		if h&0x3ff != 0 {
			return math.NaN()
		}
		v = math.Inf(1)
	default:
		v = float64((1 + m/1024) * math.Ldexp(1, e-15))
	}
	if h&0x8000 != 0 {
		return -v
	}
	return v
}

// f32ToF16 rounds to nearest even (Vulkan 1.3 3.9.2).
func f32ToF16(f float32) uint16 {
	b := math.Float32bits(f)
	sign := uint16(b>>16) & 0x8000
	e := int(b>>23) & 0xff
	m := b & 0x7fffff
	if e == 0xff {
		if m == 0 {
			return sign | 0x7c00
		}
		return sign | 0x7e00 | uint16(m>>13)
	}
	ne := e - 127 + 15
	if ne >= 0x1f {
		return sign | 0x7c00
	}
	if ne <= 0 {
		if ne < -10 {
			return sign
		}
		mant := m | 0x800000
		shift := uint(14 - ne)
		q := mant >> shift
		rem := mant & (1<<shift - 1)
		half := uint32(1) << (shift - 1)
		if rem > half || (rem == half && q&1 == 1) {
			q++
		}
		return sign | uint16(q)
	}
	h := uint32(ne)<<10 | m>>13
	rem := m & 0x1fff
	if rem > 0x1000 || (rem == 0x1000 && h&1 == 1) {
		h++
	}
	return sign | uint16(h)
}

// smallFloat decodes an unsigned float with 5 exponent bits and mb mantissa bits (Vulkan 1.3 3.9.4, 3.9.5).
func smallFloat(bits uint32, mb uint) float64 {
	e := int(bits >> mb)
	m := float64(bits & (1<<mb - 1))
	switch e {
	case 0:
		return float64(m/float64(uint32(1)<<mb)) * (1.0 / (1 << 14))
	case 31:
		if bits&(1<<mb-1) != 0 {
			return math.NaN()
		}
		return math.Inf(1)
	}
	return float64((1 + m/float64(uint32(1)<<mb)) * math.Ldexp(1, e-15))
}

// toSmallFloat encodes v as an unsigned float with mb mantissa bits: negative values and zero give 0, values beyond the
// largest finite number saturate to it, NaN stays NaN.
func toSmallFloat(v float64, mb uint) uint32 {
	if math.IsNaN(v) {
		return 31<<mb | 1
	}
	if !(v > 0) {
		return 0
	}
	maxFinite := uint32(30)<<mb | (1<<mb - 1)
	if math.IsInf(v, 1) {
		return 31 << mb
	}
	f := float32(v)
	b := math.Float32bits(f)
	e := int(b>>23) & 0xff
	m := b & 0x7fffff
	ne := e - 127 + 15
	if ne >= 31 {
		return maxFinite
	}
	if ne <= 0 {
		// Subnormal range: units of 2^-14 / 2^mb.
		x := float64(f) * math.Ldexp(1, int(14+mb))
		q := math.RoundToEven(x)
		return uint32(q)
	}
	h := uint32(ne)<<mb | m>>(23-mb)
	rem := m & (1<<(23-mb) - 1)
	half := uint32(1) << (22 - mb)
	if rem > half || (rem == half && h&1 == 1) {
		h++
	}
	if h > maxFinite {
		return maxFinite
	}
	return h
}

func unorm(x float64, bits uint) uint32 {
	if !(x > 0) {
		return 0
	}
	if x >= 1 {
		return 1<<bits - 1
	}
	return uint32(math.Floor(float64(x*float64(uint32(1)<<bits-1)) + 0.5))
}

func le16(b []byte) uint16 { return uint16(b[0]) | uint16(b[1])<<8 }
func le32(b []byte) uint32 {
	return uint32(b[0]) | uint32(b[1])<<8 | uint32(b[2])<<16 | uint32(b[3])<<24
}
func put16(b []byte, v uint16) { b[0], b[1] = byte(v), byte(v>>8) }
func put32(b []byte, v uint32) {
	b[0], b[1], b[2], b[3] = byte(v), byte(v>>8), byte(v>>16), byte(v>>24)
}

// Decode reads one texel of format f from b (at least f.BytesPerTexel() bytes).
func Decode(f driver.Format, b []byte) Texel {
	t := Texel{F: [4]float64{0, 0, 0, 1}, I: [4]uint32{0, 0, 0, 1}}
	switch f {
	case driver.FormatR8Unorm:
		t.F[0] = float64(b[0]) / 255
	case driver.FormatRg8Unorm:
		t.F[0], t.F[1] = float64(b[0])/255, float64(b[1])/255
	case driver.FormatRgba8Unorm:
		for i := 0; i < 4; i++ {
			t.F[i] = float64(b[i]) / 255
		}
	case driver.FormatRgba8UnormSrgb:
		t.F = [4]float64{srgbDecode[b[0]], srgbDecode[b[1]], srgbDecode[b[2]], float64(b[3]) / 255}
	case driver.FormatBgra8Unorm:
		t.F = [4]float64{float64(b[2]) / 255, float64(b[1]) / 255, float64(b[0]) / 255, float64(b[3]) / 255}
	case driver.FormatBgra8UnormSrgb:
		t.F = [4]float64{srgbDecode[b[2]], srgbDecode[b[1]], srgbDecode[b[0]], float64(b[3]) / 255}
	case driver.FormatR16Float:
		t.F[0] = f16ToF64(le16(b))
	case driver.FormatRg16Float:
		t.F[0], t.F[1] = f16ToF64(le16(b)), f16ToF64(le16(b[2:]))
	case driver.FormatRgba16Float:
		for i := 0; i < 4; i++ {
			t.F[i] = f16ToF64(le16(b[2*i:]))
		}
	case driver.FormatR32Float, driver.FormatDepth32Float, driver.FormatDepth32FloatStencil8:
		t.F[0] = float64(math.Float32frombits(le32(b)))
	case driver.FormatRg32Float:
		t.F[0], t.F[1] = float64(math.Float32frombits(le32(b))), float64(math.Float32frombits(le32(b[4:])))
	case driver.FormatRgba32Float:
		for i := 0; i < 4; i++ {
			t.F[i] = float64(math.Float32frombits(le32(b[4*i:])))
		}
	case driver.FormatRg11B10Float:
		x := le32(b)
		t.F = [4]float64{smallFloat(x&2047, 6), smallFloat(x>>11&2047, 6), smallFloat(x>>22, 5), 1}
	case driver.FormatRgb10A2Unorm:
		x := le32(b)
		t.F = [4]float64{float64(x&1023) / 1023, float64(x>>10&1023) / 1023, float64(x>>20&1023) / 1023, float64(x>>30) / 3}
	case driver.FormatDepth16Unorm:
		t.F[0] = float64(le16(b)) / 65535
	case driver.FormatR8Uint:
		t.I[0] = uint32(b[0])
	case driver.FormatR16Uint:
		t.I[0] = uint32(le16(b))
	case driver.FormatRgba8Uint:
		t.I = [4]uint32{uint32(b[0]), uint32(b[1]), uint32(b[2]), uint32(b[3])}
	case driver.FormatR32Uint, driver.FormatR32Sint:
		t.I[0] = le32(b)
	case driver.FormatRg32Uint:
		t.I[0], t.I[1] = le32(b), le32(b[4:])
	case driver.FormatRgba32Uint:
		for i := 0; i < 4; i++ {
			t.I[i] = le32(b[4*i:])
		}
	}
	return t
}

// Encode writes t into b as format f: float formats from t.F, integer formats from t.I (values beyond the format's
// range keep their low bits). Float to unorm conversion rounds to nearest and clamps (Vulkan 1.3 3.9.1); NaN gives 0.
func Encode(f driver.Format, b []byte, t Texel) {
	switch f {
	case driver.FormatR8Unorm:
		b[0] = byte(unorm(t.F[0], 8))
	case driver.FormatRg8Unorm:
		b[0], b[1] = byte(unorm(t.F[0], 8)), byte(unorm(t.F[1], 8))
	case driver.FormatRgba8Unorm:
		for i := 0; i < 4; i++ {
			b[i] = byte(unorm(t.F[i], 8))
		}
	case driver.FormatRgba8UnormSrgb:
		b[0], b[1], b[2] = byte(unorm(linearToSRGB(t.F[0]), 8)), byte(unorm(linearToSRGB(t.F[1]), 8)), byte(unorm(linearToSRGB(t.F[2]), 8))
		b[3] = byte(unorm(t.F[3], 8))
	case driver.FormatBgra8Unorm:
		b[0], b[1], b[2], b[3] = byte(unorm(t.F[2], 8)), byte(unorm(t.F[1], 8)), byte(unorm(t.F[0], 8)), byte(unorm(t.F[3], 8))
	case driver.FormatBgra8UnormSrgb:
		b[0], b[1], b[2] = byte(unorm(linearToSRGB(t.F[2]), 8)), byte(unorm(linearToSRGB(t.F[1]), 8)), byte(unorm(linearToSRGB(t.F[0]), 8))
		b[3] = byte(unorm(t.F[3], 8))
	case driver.FormatR16Float:
		put16(b, f32ToF16(float32(t.F[0])))
	case driver.FormatRg16Float:
		put16(b, f32ToF16(float32(t.F[0])))
		put16(b[2:], f32ToF16(float32(t.F[1])))
	case driver.FormatRgba16Float:
		for i := 0; i < 4; i++ {
			put16(b[2*i:], f32ToF16(float32(t.F[i])))
		}
	case driver.FormatR32Float, driver.FormatDepth32Float:
		put32(b, math.Float32bits(float32(t.F[0])))
	case driver.FormatDepth32FloatStencil8:
		put32(b, math.Float32bits(float32(t.F[0])))
	case driver.FormatRg32Float:
		put32(b, math.Float32bits(float32(t.F[0])))
		put32(b[4:], math.Float32bits(float32(t.F[1])))
	case driver.FormatRgba32Float:
		for i := 0; i < 4; i++ {
			put32(b[4*i:], math.Float32bits(float32(t.F[i])))
		}
	case driver.FormatRg11B10Float:
		put32(b, toSmallFloat(t.F[0], 6)|toSmallFloat(t.F[1], 6)<<11|toSmallFloat(t.F[2], 5)<<22)
	case driver.FormatRgb10A2Unorm:
		put32(b, unorm(t.F[0], 10)|unorm(t.F[1], 10)<<10|unorm(t.F[2], 10)<<20|unorm(t.F[3], 2)<<30)
	case driver.FormatDepth16Unorm:
		put16(b, uint16(unorm(t.F[0], 16)))
	case driver.FormatR8Uint:
		b[0] = byte(t.I[0])
	case driver.FormatR16Uint:
		put16(b, uint16(t.I[0]))
	case driver.FormatRgba8Uint:
		b[0], b[1], b[2], b[3] = byte(t.I[0]), byte(t.I[1]), byte(t.I[2]), byte(t.I[3])
	case driver.FormatR32Uint, driver.FormatR32Sint:
		put32(b, t.I[0])
	case driver.FormatRg32Uint:
		put32(b, t.I[0])
		put32(b[4:], t.I[1])
	case driver.FormatRgba32Uint:
		for i := 0; i < 4; i++ {
			put32(b[4*i:], t.I[i])
		}
	}
}
