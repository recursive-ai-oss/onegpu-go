package kernels

import "math"

// float32ToHalf rounds to nearest even; overflow gives infinity.
func float32ToHalf(f float32) uint16 {
	u := math.Float32bits(f)
	s := uint16((u >> 16) & 0x8000)
	a := u & 0x7FFFFFFF
	switch {
	case a > 0x7F800000:
		return s | 0x7E00
	case a >= 0x477FF000:
		return s | 0x7C00
	case a < 0x33000001:
		return s
	}
	e := a >> 23
	if e < 113 {
		m := a&0x7FFFFF | 0x800000
		sh := 126 - e
		q := m >> sh
		rem := m & (1<<sh - 1)
		half := uint32(1) << (sh - 1)
		if rem > half || rem == half && q&1 != 0 {
			q++
		}
		return s | uint16(q)
	}
	m := a & 0x7FFFFF
	q := (e-112)<<10 | m>>13
	rem := m & 0x1FFF
	if rem > 0x1000 || rem == 0x1000 && q&1 != 0 {
		q++
	}
	return s | uint16(q)
}

// float32ToBFloat16 rounds to nearest even; NaN stays NaN.
func float32ToBFloat16(f float32) uint16 {
	u := math.Float32bits(f)
	if u&0x7F800000 == 0x7F800000 && u&0x7FFFFF != 0 {
		return uint16(u>>16) | 0x40
	}
	return uint16((u + 0x7FFF + (u>>16)&1) >> 16)
}

// elementBits returns the raw bits of a float value stored as t (float types only).
func floatBits(t Type, v float32) uint32 {
	switch t {
	case Float16:
		return uint32(float32ToHalf(v))
	case BFloat16:
		return uint32(float32ToBFloat16(v))
	}
	return math.Float32bits(v)
}
