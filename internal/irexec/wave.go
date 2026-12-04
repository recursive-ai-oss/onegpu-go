package irexec

import "recursiveai.org/go/oneshader/ir"

// resolveWave computes the wave operation in for the invocations g.ps (the active lanes, in lane order, all waiting at
// in) and writes each one's result. s is the linear index of the subgroup's first invocation.
//
// Arithmetic reduces over the active lanes in lane order, so float results do not depend on scheduling.
func (g *group) resolveWave(in *inst, s int) {
	ps := g.ps
	n := int(in.n)
	lane := func(t *thread) int { return t.lid - s }
	at := func(l int) *thread {
		for _, t := range ps {
			if lane(t) == l {
				return t
			}
		}
		return nil
	}
	setAll := func(off int, v uint64) {
		for _, t := range ps {
			t.regs[int(in.dst)+off] = v
		}
	}
	switch ir.WaveKind(in.sub) {
	case ir.WaveIsFirstLane:
		for i, t := range ps {
			t.regs[in.dst] = b2u(i == 0)
		}
	case ir.WaveAnyTrue:
		var r uint64
		for _, t := range ps {
			r |= t.regs[in.a] & 1
		}
		setAll(0, r)
	case ir.WaveAllTrue:
		r := uint64(1)
		for _, t := range ps {
			r &= t.regs[in.a] & 1
		}
		setAll(0, r)
	case ir.WaveAllEqual:
		r := uint64(1)
		for _, t := range ps[1:] {
			for j := 0; j < n; j++ {
				if t.regs[int(in.a)+j] != ps[0].regs[int(in.a)+j] {
					r = 0
				}
			}
		}
		setAll(0, r)
	case ir.WaveBallot:
		var w [4]uint64
		for _, t := range ps {
			if t.regs[in.a]&1 != 0 {
				if l := lane(t); l < 128 {
					w[l/32] |= 1 << (l % 32)
				}
			}
		}
		for j := 0; j < 4; j++ {
			setAll(j, w[j])
		}
	case ir.WaveCountBits:
		var c uint64
		for _, t := range ps {
			c += t.regs[in.a] & 1
		}
		setAll(0, c)
	case ir.WavePrefixCountBits:
		var c uint64
		for _, t := range ps {
			t.regs[in.dst] = c
			c += t.regs[in.a] & 1
		}
	case ir.WaveReadFirst:
		for j := 0; j < n; j++ {
			setAll(j, ps[0].regs[int(in.a)+j])
		}
	case ir.WaveReadLaneAt:
		for _, t := range ps {
			src := at(int(t.regs[in.b] & 0xffffffff))
			for j := 0; j < n; j++ {
				if src != nil {
					t.regs[int(in.dst)+j] = src.regs[int(in.a)+j]
				} else {
					t.regs[int(in.dst)+j] = 0
				}
			}
		}
	case ir.WaveSum, ir.WaveProduct, ir.WaveMin, ir.WaveMax, ir.WaveBitAnd, ir.WaveBitOr, ir.WaveBitXor:
		for j := 0; j < n; j++ {
			acc := ps[0].regs[int(in.a)+j]
			for _, t := range ps[1:] {
				acc = in.f2(acc, t.regs[int(in.a)+j])
			}
			setAll(j, acc)
		}
	case ir.WavePrefixSum, ir.WavePrefixProduct:
		ident := uint64(0)
		if ir.WaveKind(in.sub) == ir.WavePrefixProduct {
			ident = 1
			if in.k.isFloat() {
				ident = fset(in.k, 1)
			}
		}
		for j := 0; j < n; j++ {
			acc := ident
			for _, t := range ps {
				v := t.regs[int(in.a)+j]
				t.regs[int(in.dst)+j] = acc
				acc = in.f2(acc, v)
			}
		}
	case ir.QuadSwapX, ir.QuadSwapY, ir.QuadSwapDiagonal:
		x := map[ir.WaveKind]int{ir.QuadSwapX: 1, ir.QuadSwapY: 2, ir.QuadSwapDiagonal: 3}[ir.WaveKind(in.sub)]
		// Read every partner's value before any result is written (a result slot never aliases an argument slot, but keep it obviously safe).
		for _, t := range ps {
			src := at(lane(t) ^ x)
			if src == nil {
				src = t
			}
			for j := 0; j < n; j++ {
				t.regs[int(in.dst)+j] = src.regs[int(in.a)+j]
			}
		}
	case ir.QuadReadLaneAt:
		for _, t := range ps {
			src := at(lane(t)&^3 | int(t.regs[in.b]&3))
			if src == nil {
				src = t
			}
			for j := 0; j < n; j++ {
				t.regs[int(in.dst)+j] = src.regs[int(in.a)+j]
			}
		}
	}
}
