// Package irexec runs oneshader's compute IR on the host: a compiler from an [ir.Module] entry point to a flat
// instruction program, and an interpreter that runs a dispatch's workgroups across goroutines.
//
// Values live in 64-bit slots, one per scalar. Integers are kept zero-extended to their width, floats as the bits of
// their IEEE format, booleans as 0 or 1. Float arithmetic is done in float64 and rounded to the type's format after every
// operation, so no fused multiply-add can appear (an f32 or f16 result of +, -, *, / and sqrt is the correctly rounded
// result: the float64 intermediate is wide enough that double rounding cannot change it). The package imports no unsafe.
package irexec

import (
	"math"
	"math/bits"

	"recursiveai.org/go/oneshader/ir"
)

type kind uint8

const (
	kBool kind = iota
	kI8
	kI16
	kI32
	kI64
	kU8
	kU16
	kU32
	kU64
	kF16
	kF32
	kF64
)

func kindOf(t *ir.Type) (kind, bool) {
	s := t.ScalarOf()
	switch s.Kind {
	case ir.KBool:
		return kBool, true
	case ir.KInt:
		i := map[int]kind{8: kI8, 16: kI16, 32: kI32, 64: kI64}[s.Width]
		if i == 0 {
			return 0, false
		}
		if !s.Signed {
			i += kU8 - kI8
		}
		return i, true
	case ir.KFloat:
		if s.BF16 {
			return 0, false
		}
		switch s.Width {
		case 16:
			return kF16, true
		case 32:
			return kF32, true
		case 64:
			return kF64, true
		}
	}
	return 0, false
}

func (k kind) isFloat() bool  { return k >= kF16 }
func (k kind) isSigned() bool { return k >= kI8 && k <= kI64 }

func (k kind) width() uint {
	switch k {
	case kBool:
		return 1
	case kI8, kU8:
		return 8
	case kI16, kU16, kF16:
		return 16
	case kI32, kU32, kF32:
		return 32
	}
	return 64
}

// size is the number of bytes the kind takes in a buffer.
func (k kind) size() int {
	if k == kBool {
		return 4
	}
	return int(k.width()) / 8
}

func (k kind) mask() uint64 {
	w := k.width()
	if w >= 64 {
		return ^uint64(0)
	}
	return 1<<w - 1
}

// sx returns v as a signed integer of the kind's width.
func (k kind) sx(v uint64) int64 {
	s := 64 - k.width()
	return int64(v<<s) >> s
}

func f16ToF64(h uint16) float64 {
	sign := uint64(h>>15) << 63
	exp := int(h>>10) & 0x1f
	man := uint64(h & 0x3ff)
	switch exp {
	case 0:
		if man == 0 {
			return math.Float64frombits(sign)
		}
		// Subnormal half: man * 2^-24.
		f := float64(man) * (1.0 / (1 << 24))
		if sign != 0 {
			f = -f
		}
		return f
	case 0x1f:
		if man == 0 {
			return math.Float64frombits(sign | 0x7ff<<52)
		}
		return math.Float64frombits(sign | 0x7ff<<52 | man<<42 | 1<<51)
	}
	return math.Float64frombits(sign | uint64(exp-15+1023)<<52 | man<<42)
}

// f64ToF16 rounds to the nearest half, ties to even, directly from the float64 (no intermediate float32).
func f64ToF16(f float64) uint16 {
	b := math.Float64bits(f)
	sign := uint16(b>>63) << 15
	exp := int(b>>52) & 0x7ff
	man := b & (1<<52 - 1)
	if exp == 0x7ff {
		if man != 0 {
			return sign | 0x7e00
		}
		return sign | 0x7c00
	}
	e := exp - 1023 + 15
	if e >= 0x1f {
		return sign | 0x7c00
	}
	if e <= 0 {
		// Subnormal or zero in half: value = (1.man) * 2^(exp-1023) = m * 2^-24 with m = round(value * 2^24).
		if e < -10 {
			return sign
		}
		m := man | 1<<52
		shift := uint(52 - 10 + 1 - e) // bits to drop to leave a 10-bit field at exponent 0
		half := uint64(1) << (shift - 1)
		r := m >> shift
		rem := m & (1<<shift - 1)
		if rem > half || (rem == half && r&1 == 1) {
			r++
		}
		return sign | uint16(r)
	}
	r := uint64(e)<<10 | man>>42
	rem := man & (1<<42 - 1)
	half := uint64(1) << 41
	if rem > half || (rem == half && r&1 == 1) {
		r++
	}
	return sign | uint16(r)
}

func fget(k kind, v uint64) float64 {
	switch k {
	case kF16:
		return f16ToF64(uint16(v))
	case kF32:
		return float64(math.Float32frombits(uint32(v)))
	}
	return math.Float64frombits(v)
}

func fset(k kind, f float64) uint64 {
	switch k {
	case kF16:
		return uint64(f64ToF16(f))
	case kF32:
		return uint64(math.Float32bits(float32(f)))
	}
	return math.Float64bits(f)
}

func b2u(b bool) uint64 {
	if b {
		return 1
	}
	return 0
}

// fbin returns the float operation, or nil.
func fbin(op ir.Op, k kind) func(a, b uint64) uint64 {
	switch op {
	case ir.OpAdd:
		return func(a, b uint64) uint64 { return fset(k, fget(k, a)+fget(k, b)) }
	case ir.OpSub:
		return func(a, b uint64) uint64 { return fset(k, fget(k, a)-fget(k, b)) }
	case ir.OpMul:
		return func(a, b uint64) uint64 { return fset(k, fget(k, a)*fget(k, b)) }
	case ir.OpDiv:
		return func(a, b uint64) uint64 { return fset(k, fget(k, a)/fget(k, b)) }
	case ir.OpRem:
		return func(a, b uint64) uint64 { return fset(k, math.Mod(fget(k, a), fget(k, b))) }
	case ir.OpEq:
		return func(a, b uint64) uint64 { return b2u(fget(k, a) == fget(k, b)) }
	case ir.OpNe:
		return func(a, b uint64) uint64 { return b2u(fget(k, a) != fget(k, b)) }
	case ir.OpLt:
		return func(a, b uint64) uint64 { return b2u(fget(k, a) < fget(k, b)) }
	case ir.OpLe:
		return func(a, b uint64) uint64 { return b2u(fget(k, a) <= fget(k, b)) }
	case ir.OpGt:
		return func(a, b uint64) uint64 { return b2u(fget(k, a) > fget(k, b)) }
	case ir.OpGe:
		return func(a, b uint64) uint64 { return b2u(fget(k, a) >= fget(k, b)) }
	}
	return nil
}

// ibin returns the integer or bool operation, or nil.
func ibin(op ir.Op, k kind) func(a, b uint64) uint64 {
	m := k.mask()
	sg := k.isSigned()
	w := k.width()
	switch op {
	case ir.OpAdd:
		return func(a, b uint64) uint64 { return (a + b) & m }
	case ir.OpSub:
		return func(a, b uint64) uint64 { return (a - b) & m }
	case ir.OpMul:
		return func(a, b uint64) uint64 { return (a * b) & m }
	case ir.OpDiv:
		if sg {
			return func(a, b uint64) uint64 {
				x, y := k.sx(a), k.sx(b)
				if y == 0 {
					return 0
				}
				if y == -1 {
					return uint64(-x) & m
				}
				return uint64(x/y) & m
			}
		}
		return func(a, b uint64) uint64 {
			if b == 0 {
				return 0
			}
			return a / b
		}
	case ir.OpRem:
		if sg {
			return func(a, b uint64) uint64 {
				x, y := k.sx(a), k.sx(b)
				if y == 0 || y == -1 {
					return 0
				}
				return uint64(x%y) & m
			}
		}
		return func(a, b uint64) uint64 {
			if b == 0 {
				return 0
			}
			return a % b
		}
	case ir.OpAnd:
		return func(a, b uint64) uint64 { return a & b }
	case ir.OpOr:
		return func(a, b uint64) uint64 { return a | b }
	case ir.OpXor:
		return func(a, b uint64) uint64 { return a ^ b }
	case ir.OpShl:
		return func(a, b uint64) uint64 { return (a << (b & uint64(w-1))) & m }
	case ir.OpShr:
		if sg {
			return func(a, b uint64) uint64 { return uint64(k.sx(a)>>(b&uint64(w-1))) & m }
		}
		return func(a, b uint64) uint64 { return a >> (b & uint64(w-1)) }
	case ir.OpEq:
		return func(a, b uint64) uint64 { return b2u(a == b) }
	case ir.OpNe:
		return func(a, b uint64) uint64 { return b2u(a != b) }
	}
	if k == kBool {
		return nil
	}
	if sg {
		switch op {
		case ir.OpLt:
			return func(a, b uint64) uint64 { return b2u(k.sx(a) < k.sx(b)) }
		case ir.OpLe:
			return func(a, b uint64) uint64 { return b2u(k.sx(a) <= k.sx(b)) }
		case ir.OpGt:
			return func(a, b uint64) uint64 { return b2u(k.sx(a) > k.sx(b)) }
		case ir.OpGe:
			return func(a, b uint64) uint64 { return b2u(k.sx(a) >= k.sx(b)) }
		}
		return nil
	}
	switch op {
	case ir.OpLt:
		return func(a, b uint64) uint64 { return b2u(a < b) }
	case ir.OpLe:
		return func(a, b uint64) uint64 { return b2u(a <= b) }
	case ir.OpGt:
		return func(a, b uint64) uint64 { return b2u(a > b) }
	case ir.OpGe:
		return func(a, b uint64) uint64 { return b2u(a >= b) }
	}
	return nil
}

func binFunc(op ir.Op, k kind) func(a, b uint64) uint64 {
	if k.isFloat() {
		return fbin(op, k)
	}
	return ibin(op, k)
}

func unFunc(op ir.Op, k kind) func(a uint64) uint64 {
	m := k.mask()
	switch op {
	case ir.OpNeg:
		if k.isFloat() {
			return func(a uint64) uint64 { return fset(k, -fget(k, a)) }
		}
		return func(a uint64) uint64 { return (-a) & m }
	case ir.OpNot:
		if k == kBool {
			return func(a uint64) uint64 { return a ^ 1 }
		}
		return func(a uint64) uint64 { return ^a & m }
	}
	return nil
}

// convFunc converts one scalar of kind s to kind d: integers keep their value modulo the destination width, floats convert
// to integers by truncation with saturation (NaN gives 0), and anything converts to bool by comparing with zero.
func convFunc(s, d kind) func(a uint64) uint64 {
	dm := d.mask()
	switch {
	case s == d:
		return func(a uint64) uint64 { return a }
	case d == kBool:
		if s.isFloat() {
			return func(a uint64) uint64 { return b2u(fget(s, a) != 0) }
		}
		return func(a uint64) uint64 { return b2u(a != 0) }
	case s == kBool && d.isFloat():
		return func(a uint64) uint64 { return fset(d, float64(a)) }
	case s == kBool:
		return func(a uint64) uint64 { return a }
	case s.isFloat() && d.isFloat():
		return func(a uint64) uint64 { return fset(d, fget(s, a)) }
	case s.isFloat():
		if d.isSigned() {
			lo, hi := -math.Ldexp(1, int(d.width())-1), math.Ldexp(1, int(d.width())-1)
			return func(a uint64) uint64 {
				f := fget(s, a)
				switch {
				case f != f:
					return 0
				case f <= lo:
					return uint64(int64(lo)) & dm
				case f >= hi:
					return uint64(int64(hi-1)) & dm
				}
				return uint64(int64(f)) & dm
			}
		}
		hi := math.Ldexp(1, int(d.width()))
		return func(a uint64) uint64 {
			f := fget(s, a)
			switch {
			case f != f || f <= 0:
				return 0
			case f >= hi:
				return dm
			}
			return uint64(f) & dm
		}
	case d.isFloat():
		if s.isSigned() {
			return func(a uint64) uint64 { return fset(d, float64(s.sx(a))) }
		}
		return func(a uint64) uint64 { return fset(d, float64(a)) }
	case s.isSigned():
		return func(a uint64) uint64 { return uint64(s.sx(a)) & dm }
	}
	return func(a uint64) uint64 { return a & dm }
}

// Float intrinsics of one argument.
func f1Func(in ir.Intrinsic, k kind) func(a uint64) uint64 {
	var f func(float64) float64
	switch in {
	case ir.IntrFloor:
		f = math.Floor
	case ir.IntrCeil:
		f = math.Ceil
	case ir.IntrRound:
		f = math.RoundToEven
	case ir.IntrTrunc:
		f = math.Trunc
	case ir.IntrFract:
		f = func(x float64) float64 { return x - math.Floor(x) }
	case ir.IntrSqrt:
		f = math.Sqrt
	case ir.IntrRsqrt:
		f = func(x float64) float64 { return 1 / math.Sqrt(x) }
	case ir.IntrExp:
		f = math.Exp
	case ir.IntrExp2:
		f = math.Exp2
	case ir.IntrLog:
		f = math.Log
	case ir.IntrLog2:
		f = math.Log2
	case ir.IntrSin:
		f = math.Sin
	case ir.IntrCos:
		f = math.Cos
	case ir.IntrTan:
		f = math.Tan
	case ir.IntrAsin:
		f = math.Asin
	case ir.IntrAcos:
		f = math.Acos
	case ir.IntrAtan:
		f = math.Atan
	case ir.IntrSinh:
		f = math.Sinh
	case ir.IntrCosh:
		f = math.Cosh
	case ir.IntrTanh:
		f = math.Tanh
	case ir.IntrRadians:
		f = func(x float64) float64 { return float64(x * (math.Pi / 180)) }
	case ir.IntrDegrees:
		f = func(x float64) float64 { return float64(x * (180 / math.Pi)) }
	case ir.IntrAbs:
		f = math.Abs
	case ir.IntrSign:
		f = func(x float64) float64 {
			switch {
			case x > 0:
				return 1
			case x < 0:
				return -1
			}
			return 0
		}
	default:
		return nil
	}
	return func(a uint64) uint64 { return fset(k, f(fget(k, a))) }
}

func f2Func(in ir.Intrinsic, k kind) func(a, b uint64) uint64 {
	switch in {
	case ir.IntrPow:
		return func(a, b uint64) uint64 { return fset(k, math.Pow(fget(k, a), fget(k, b))) }
	case ir.IntrAtan2:
		return func(a, b uint64) uint64 { return fset(k, math.Atan2(fget(k, a), fget(k, b))) }
	case ir.IntrStep:
		return func(a, b uint64) uint64 { return fset(k, float64(b2u(fget(k, b) >= fget(k, a)))) }
	case ir.IntrMin:
		return func(a, b uint64) uint64 {
			x, y := fget(k, a), fget(k, b)
			if x != x {
				return b
			}
			if y != y || x < y {
				return a
			}
			return b
		}
	case ir.IntrMax:
		return func(a, b uint64) uint64 {
			x, y := fget(k, a), fget(k, b)
			if x != x {
				return b
			}
			if y != y || x > y {
				return a
			}
			return b
		}
	}
	return nil
}

func i1Func(in ir.Intrinsic, k kind) func(a uint64) uint64 {
	m := k.mask()
	switch in {
	case ir.IntrAbs:
		if k.isSigned() {
			return func(a uint64) uint64 {
				x := k.sx(a)
				if x < 0 {
					x = -x
				}
				return uint64(x) & m
			}
		}
		return func(a uint64) uint64 { return a }
	case ir.IntrSign:
		return func(a uint64) uint64 {
			if k.isSigned() {
				x := k.sx(a)
				switch {
				case x > 0:
					return 1
				case x < 0:
					return m
				}
				return 0
			}
			return b2u(a != 0)
		}
	case ir.IntrCountBits:
		return func(a uint64) uint64 { return uint64(bits.OnesCount32(uint32(a))) }
	case ir.IntrReverseBits:
		return func(a uint64) uint64 { return uint64(bits.Reverse32(uint32(a))) }
	case ir.IntrFirstBitLow:
		return func(a uint64) uint64 {
			if uint32(a) == 0 {
				return m
			}
			return uint64(bits.TrailingZeros32(uint32(a)))
		}
	case ir.IntrFirstBitHigh:
		return func(a uint64) uint64 {
			v := uint32(a)
			if k.isSigned() && int32(v) < 0 {
				v = ^v
			}
			if v == 0 {
				return m
			}
			return uint64(31 - bits.LeadingZeros32(v))
		}
	}
	return nil
}

func i2Func(in ir.Intrinsic, k kind) func(a, b uint64) uint64 {
	switch in {
	case ir.IntrMin:
		if k.isSigned() {
			return func(a, b uint64) uint64 {
				if k.sx(a) < k.sx(b) {
					return a
				}
				return b
			}
		}
		return func(a, b uint64) uint64 {
			if a < b {
				return a
			}
			return b
		}
	case ir.IntrMax:
		if k.isSigned() {
			return func(a, b uint64) uint64 {
				if k.sx(a) > k.sx(b) {
					return a
				}
				return b
			}
		}
		return func(a, b uint64) uint64 {
			if a > b {
				return a
			}
			return b
		}
	}
	return nil
}

// Three-argument intrinsics.
func f3Func(in ir.Intrinsic, k kind) func(a, b, c uint64) uint64 {
	switch in {
	case ir.IntrFma:
		return func(a, b, c uint64) uint64 { return fset(k, math.FMA(fget(k, a), fget(k, b), fget(k, c))) }
	case ir.IntrLerp:
		// x + s*(y-x), each operation rounded to the type.
		return func(x, y, s uint64) uint64 {
			d := fget(k, fset(k, fget(k, y)-fget(k, x)))
			p := fget(k, fset(k, float64(fget(k, s)*d)))
			return fset(k, fget(k, x)+p)
		}
	case ir.IntrClamp:
		mn, mx := f2Func(ir.IntrMin, k), f2Func(ir.IntrMax, k)
		return func(x, lo, hi uint64) uint64 { return mn(mx(x, lo), hi) }
	case ir.IntrSmoothstep:
		return func(lo, hi, x uint64) uint64 {
			l, h, v := fget(k, lo), fget(k, hi), fget(k, x)
			t := math.Min(math.Max((v-l)/(h-l), 0), 1)
			t = fget(k, fset(k, t))
			return fset(k, float64(t*t)*(3-float64(2*t)))
		}
	}
	return nil
}

func i3Func(in ir.Intrinsic, k kind) func(a, b, c uint64) uint64 {
	if in != ir.IntrClamp {
		return nil
	}
	mn, mx := i2Func(ir.IntrMin, k), i2Func(ir.IntrMax, k)
	return func(x, lo, hi uint64) uint64 { return mn(mx(x, lo), hi) }
}
