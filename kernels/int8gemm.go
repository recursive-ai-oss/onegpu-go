package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// Int8Problem describes MatMulInteger: C[batch][m][n] = sum over k of (A - zeroA) * (B - zeroB), for uint8 and int8
// operands in any mix. A is M x K; B is K x N (N x K stored when TransposeB). The result is dense: Batch matrices of M x N
// from the output span's offset. The operands' offsets are the offsets of their spans.
type Int8Problem struct {
	M, N, K int
	// Batch is the number of products, at least 1.
	Batch      int
	TransposeB bool
	// Lda and Ldb are row lengths; 0 means dense.
	Lda, Ldb int
	// StrideA and StrideB are element distances between the matrices of a batch; 0 shares one matrix.
	StrideA, StrideB int
}

// NewInt8Problem returns a problem with Batch 1.
func NewInt8Problem(m, n, k int) Int8Problem { return Int8Problem{M: m, N: n, K: k, Batch: 1} }

// Operand is a zero point, scale or multiplier given as a buffer range: one value (broadcast), or with Vector
// one value per output row (zero point of A), per column (zero point of B, scale, multiplier). A zero Operand, whose
// Span has no Buffer, means the operand is absent (where it is optional).
type Operand struct {
	Span   Span
	Vector bool
}

// Int8Gemm is the integer matrix-multiplication family: the int32 result, a float32 form (float(sum) * scale + bias) and
// the requantized form of QLinearMatMul (clamp(round_half_even(float(sum) * multiplier) + zeroY)). Sums wrap in int32. All
// results are exact; there is one variant for both modes. The requantized form runs the product into int32 scratch
// first; see [Int8Gemm.ScratchElements].
type Int8Gemm struct {
	e       *engine
	scratch []*onegpu.Buffer
	cur     int // elements of the newest scratch buffer
}

// Int8Int32Operands are the operands of [Int8Gemm.EncodeInt32]: A and B hold uint8 or int8 elements, C int32 elements
// (Batch * M * N of them). ZeroA (uint8 or int8 as A, one per row or one value) and ZeroB (as B, per column or one) and
// the int32 Bias (one value per column) are optional.
type Int8Int32Operands struct {
	A, B, C      Span
	ZeroA, ZeroB Operand
	Bias         Span
}

// Int8FloatOperands are the operands of [Int8Gemm.EncodeFloat]: A and B as in [Int8Int32Operands], C float32. Scale is
// float32 (one value or one per column) and required. IntBias (int32) and FloatBias (float32), one value per column
// each, are optional.
type Int8FloatOperands struct {
	A, B, C            Span
	Scale              Operand
	ZeroA, ZeroB       Operand
	FloatBias, IntBias Span
}

// Int8RequantOperands are the operands of [Int8Gemm.EncodeRequantized]: A and B as in [Int8Int32Operands], Y uint8 or
// int8. Multiplier is float32 (one value or one per column) and required. Scratch is optional int32 space of
// [Int8Gemm.ScratchElements] elements for the sums; without it the family uses its own.
type Int8RequantOperands struct {
	A, B, Y      Span
	Multiplier   Operand
	ZeroY        int
	ZeroA, ZeroB Operand
	IntBias      Span
	Scratch      Span
}

func (o Operand) ptr() *Operand {
	if o.Span.Buffer == nil {
		return nil
	}
	return &o
}

func (s Span) ptr() *Span {
	if s.Buffer == nil {
		return nil
	}
	return &s
}

// NewInt8Gemm creates the family for a device.
func NewInt8Gemm(dev *onegpu.Device, opts ...Option) (*Int8Gemm, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Int8Gemm{e: e}, nil
}

// Variant names the kernel variant in use: "portable-tile64x64x16".
//
// The text is a diagnostic, not an API: its wording may change.
func (g *Int8Gemm) Variant() string { return "portable-tile64x64x16" }

// Bindings returns the family's bind-group cache report.
func (g *Int8Gemm) Bindings() Bindings { return g.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (g *Int8Gemm) ReleaseBindings() { g.e.releaseBindings() }

// Close releases the family's pipelines, bind groups and scratch.
func (g *Int8Gemm) Close() error {
	defer g.e.lock()()
	for _, b := range g.scratch {
		_ = b.Close()
	}
	g.scratch = nil
	return g.e.closeLocked()
}

// ScratchElements returns how many int32 elements of scratch the requantized form needs for p: Batch * M * N, 0 for an
// empty product.
func (g *Int8Gemm) ScratchElements(p Int8Problem) int { return Int8ScratchElements(p) }

// Int8ScratchElements is [Int8Gemm.ScratchElements] without a family.
func Int8ScratchElements(p Int8Problem) int {
	if p.M <= 0 || p.N <= 0 || p.Batch <= 0 {
		return 0
	}
	n := int64(p.Batch) * int64(p.M) * int64(p.N)
	if n > math.MaxInt32 {
		return math.MaxInt32
	}
	return int(n)
}

// ReserveScratch makes the family's own scratch hold at least n int32 elements, so later requantized calls without caller
// scratch allocate nothing. Errors: [*onegpu.ShapeError] for a negative or over-large n.
func (g *Int8Gemm) ReserveScratch(n int) error {
	if n < 0 || n > math.MaxInt32/4 {
		return shapeErr("Int8Gemm.ReserveScratch", "n", "out of range")
	}
	defer g.e.lock()()
	_, err := g.ownScratch(n)
	return err
}

func (g *Int8Gemm) ownScratch(n int) (*onegpu.Buffer, error) {
	if n > g.cur || len(g.scratch) == 0 {
		size := max(n, 1)
		b, err := g.e.dev.NewBuffer(onegpu.BufferDesc{Size: uint64(size) * 4, Usage: onegpu.BufferStorage, Label: "kernels.int8gemm.scratch"})
		if err != nil {
			return nil, err
		}
		g.scratch = append(g.scratch, b)
		g.cur = size
	}
	return g.scratch[len(g.scratch)-1], nil
}

func isInt8(t Type) bool { return t == Uint8 || t == Int8 }

func (g *Int8Gemm) check(name string, p Int8Problem, a, b Span) (lda, ldb int, err error) {
	if p.M < 0 || p.N < 0 || p.K < 0 {
		return 0, 0, shapeErr(name, "problem", "M, N and K must not be negative")
	}
	if p.Batch < 1 {
		return 0, 0, shapeErr(name, "problem", "Batch must be at least 1")
	}
	if p.Lda < 0 || p.Ldb < 0 || a.Offset < 0 || b.Offset < 0 || p.StrideA < 0 || p.StrideB < 0 {
		return 0, 0, shapeErr(name, "problem", "leading dimensions, strides and offsets must not be negative")
	}
	if !isInt8(a.Type) || !isInt8(b.Type) {
		return 0, 0, shapeErr(name, "type", "A and B must hold uint8 or int8 elements")
	}
	lda, ldb = p.Lda, p.Ldb
	bRows, bCols := p.K, p.N
	if p.TransposeB {
		bRows, bCols = p.N, p.K
	}
	if lda == 0 {
		lda = p.K
	}
	if ldb == 0 {
		ldb = bCols
	}
	if lda < p.K {
		return 0, 0, shapeErr(name, "lda", itoa(lda)+" is smaller than the row length "+itoa(p.K))
	}
	if ldb < bCols {
		return 0, 0, shapeErr(name, "ldb", itoa(ldb)+" is smaller than the row length "+itoa(bCols))
	}
	reach := func(off, stride, r int) int64 {
		if r == 0 {
			return int64(off)
		}
		return int64(off) + int64(p.Batch-1)*int64(stride) + int64(r)
	}
	la, lb := reach(a.Offset, p.StrideA, matrixReach(p.M, p.K, lda)), reach(b.Offset, p.StrideB, matrixReach(bRows, bCols, ldb))
	if la > math.MaxInt32 || lb > math.MaxInt32 {
		return 0, 0, shapeErr(name, "problem", "an operand reaches past 2^31-1 elements")
	}
	if err := g.e.span(name, "a", Span{a.Buffer, a.Type, 0}, int(la)); err != nil {
		return 0, 0, err
	}
	if err := g.e.span(name, "b", Span{b.Buffer, b.Type, 0}, int(lb)); err != nil {
		return 0, 0, err
	}
	return lda, ldb, nil
}

func (g *Int8Gemm) operand(name, arg string, o *Operand, t Type, count int) error {
	if o == nil {
		return nil
	}
	if o.Span.Type != t {
		return shapeErr(name, arg, "must hold "+t.String()+" elements")
	}
	n := 1
	if o.Vector {
		n = count
	}
	return g.e.span(name, arg, o.Span, n)
}

// mode: 0 none, 1 scalar, 2 vector
func opMode(o *Operand) uint32 {
	switch {
	case o == nil:
		return 0
	case o.Vector:
		return 2
	}
	return 1
}

func opOff(o *Operand) uint32 {
	if o == nil {
		return 0
	}
	return uint32(o.Span.Offset)
}

type i8out struct {
	kind     uint32
	c        *onegpu.Buffer
	cOff     int
	scale    *Operand
	fbias    *Span
	ibias    *Span
	zpa, zpb *Operand
}

func (g *Int8Gemm) tile(name string, p Int8Problem, lda, ldb int, a, b Span, o i8out) (step, error) {
	tilesM, tilesN := (p.M+63)/64, (p.N+63)/64
	groups := tilesM * tilesN * p.Batch
	gx, gy, err := g.e.gridGroups(name, groups)
	if err != nil {
		return step{}, err
	}
	sgn := func(t Type) uint32 {
		if t == Int8 {
			return 1
		}
		return 0
	}
	dummy := o.c
	pick := func(s *Span) *onegpu.Buffer {
		if s != nil {
			return s.Buffer
		}
		return dummy
	}
	opBuf := func(x *Operand) *onegpu.Buffer {
		if x != nil {
			return x.Span.Buffer
		}
		return dummy
	}
	var sc *Operand = o.scale
	var w pushWriter
	tb := uint32(0)
	if p.TransposeB {
		tb = 1
	}
	b2u := func(v bool) uint32 {
		if v {
			return 1
		}
		return 0
	}
	var scaleOff, fbOff, biOff uint32
	if sc != nil {
		scaleOff = uint32(sc.Span.Offset)
	}
	if o.fbias != nil {
		fbOff = uint32(o.fbias.Offset)
	}
	if o.ibias != nil {
		biOff = uint32(o.ibias.Offset)
	}
	w.u32(sgn(a.Type), sgn(b.Type), uint32(p.M), uint32(p.N), uint32(p.K), uint32(p.Batch), tb, uint32(lda),
		uint32(ldb), uint32(a.Offset), uint32(b.Offset), uint32(o.cOff), uint32(p.StrideA), uint32(p.StrideB), opMode(o.zpa), opOff(o.zpa),
		opMode(o.zpb), opOff(o.zpb), b2u(o.ibias != nil), biOff,
		o.kind, b2u(sc != nil && sc.Vector), scaleOff, b2u(o.fbias != nil),
		fbOff, gx, uint32(tilesM), uint32(tilesN))
	return step{entry: shaders.I8TileI8Tile, bufs: [8]*onegpu.Buffer{a.Buffer, b.Buffer, o.c, opBuf(o.zpa), opBuf(o.zpb), pick(o.ibias), opBuf(sc), pick(o.fbias)}, push: w.b, gx: gx, gy: gy}, nil
}

func (g *Int8Gemm) common(name string, p Int8Problem, a, b Span, zpa, zpb *Operand, ibias *Span) (lda, ldb int, err error) {
	if lda, ldb, err = g.check(name, p, a, b); err != nil {
		return
	}
	if err = g.operand(name, "zpa", zpa, a.Type, p.M); err != nil {
		return
	}
	if err = g.operand(name, "zpb", zpb, b.Type, p.N); err != nil {
		return
	}
	if ibias != nil {
		if ibias.Type != Int32 {
			return 0, 0, shapeErr(name, "bias", "must hold int32 elements")
		}
		err = g.e.span(name, "bias", *ibias, p.N)
	}
	return
}

// EncodeInt32 records C = the int32 sums (plus the optional int32 bias, one value per column). C holds Batch * M * N
// int32 elements from C.Offset.
func (g *Int8Gemm) EncodeInt32(enc *onegpu.Encoder, p Int8Problem, o Int8Int32Operands) error {
	const name = "Int8Gemm"
	defer g.e.lock()()
	a, b, c, zpa, zpb, bias := o.A, o.B, o.C, o.ZeroA.ptr(), o.ZeroB.ptr(), o.Bias.ptr()
	lda, ldb, err := g.common(name, p, a, b, zpa, zpb, bias)
	if err != nil {
		return err
	}
	if c.Type != Int32 {
		return shapeErr(name, "c", "must hold int32 elements")
	}
	n := Int8ScratchElements(Int8Problem{M: p.M, N: p.N, K: 1, Batch: p.Batch})
	if err := g.e.span(name, "c", c, n); err != nil {
		return err
	}
	if p.M == 0 || p.N == 0 {
		return nil
	}
	s, err := g.tile(name, p, lda, ldb, a, b, i8out{kind: 0, c: c.Buffer, cOff: c.Offset, zpa: zpa, zpb: zpb, ibias: bias})
	if err != nil {
		return err
	}
	return g.e.record(enc, s)
}

// EncodeFloat records C = float(sum + IntBias) * Scale + FloatBias in float32, each step rounded. C holds float32
// elements.
func (g *Int8Gemm) EncodeFloat(enc *onegpu.Encoder, p Int8Problem, o Int8FloatOperands) error {
	const name = "Int8Gemm"
	defer g.e.lock()()
	a, b, c, scale, zpa, zpb, floatBias, intBias := o.A, o.B, o.C, o.Scale, o.ZeroA.ptr(), o.ZeroB.ptr(), o.FloatBias.ptr(), o.IntBias.ptr()
	lda, ldb, err := g.common(name, p, a, b, zpa, zpb, intBias)
	if err != nil {
		return err
	}
	if c.Type != Float32 {
		return shapeErr(name, "c", "must hold float32 elements")
	}
	if err := g.operand(name, "scale", &scale, Float32, p.N); err != nil {
		return err
	}
	if floatBias != nil {
		if floatBias.Type != Float32 {
			return shapeErr(name, "floatBias", "must hold float32 elements")
		}
		if err := g.e.span(name, "floatBias", *floatBias, p.N); err != nil {
			return err
		}
	}
	n := Int8ScratchElements(Int8Problem{M: p.M, N: p.N, K: 1, Batch: p.Batch})
	if err := g.e.span(name, "c", c, n); err != nil {
		return err
	}
	if p.M == 0 || p.N == 0 {
		return nil
	}
	s, err := g.tile(name, p, lda, ldb, a, b, i8out{kind: 1, c: c.Buffer, cOff: c.Offset, scale: &scale, fbias: floatBias, ibias: intBias, zpa: zpa, zpb: zpb})
	if err != nil {
		return err
	}
	return g.e.record(enc, s)
}

// EncodeRequantized records Y = clamp(round_half_even(float(sum + IntBias) * Multiplier) + ZeroY) as uint8 or int8
// elements, NaN going to the smallest value.
func (g *Int8Gemm) EncodeRequantized(enc *onegpu.Encoder, p Int8Problem, o Int8RequantOperands) error {
	const name = "Int8Gemm"
	defer g.e.lock()()
	a, b, y, multiplier, zeroY, zpa, zpb, intBias, scratch := o.A, o.B, o.Y, o.Multiplier, o.ZeroY, o.ZeroA.ptr(), o.ZeroB.ptr(), o.IntBias.ptr(), o.Scratch.ptr()
	lda, ldb, err := g.common(name, p, a, b, zpa, zpb, intBias)
	if err != nil {
		return err
	}
	if !isInt8(y.Type) {
		return shapeErr(name, "y", "must hold uint8 or int8 elements")
	}
	if err := g.operand(name, "multiplier", &multiplier, Float32, p.N); err != nil {
		return err
	}
	total := Int8ScratchElements(Int8Problem{M: p.M, N: p.N, K: 1, Batch: p.Batch})
	if err := g.e.span(name, "y", y, total); err != nil {
		return err
	}
	var sbuf *onegpu.Buffer
	soff := 0
	if p.M > 0 && p.N > 0 {
		if scratch != nil {
			if scratch.Type != Int32 {
				return shapeErr(name, "scratch", "must hold int32 elements")
			}
			if err := g.e.span(name, "scratch", *scratch, total); err != nil {
				return err
			}
			sbuf, soff = scratch.Buffer, scratch.Offset
		} else {
			b, err := g.ownScratch(total)
			if err != nil {
				return err
			}
			sbuf = b
		}
	}
	if p.M == 0 || p.N == 0 {
		return nil
	}
	s1, err := g.tile(name, p, lda, ldb, a, b, i8out{kind: 0, c: sbuf, cOff: soff, zpa: zpa, zpb: zpb, ibias: intBias})
	if err != nil {
		return err
	}
	gx, gy, err := g.e.grid(name, wordThreads(y, total))
	if err != nil {
		return err
	}
	var w pushWriter
	vec := uint32(0)
	if multiplier.Vector {
		vec = 1
	}
	sgn := uint32(0)
	if y.Type == Int8 {
		sgn = 1
	}
	w.u32(uint32(p.N), uint32(total), uint32(y.Offset), uint32(soff), vec, uint32(multiplier.Span.Offset), uint32(int32(zeroY)), sgn, gx, 0, 0, 0)
	s2 := step{entry: shaders.I8RequantI8Requant, bufs: [8]*onegpu.Buffer{sbuf, multiplier.Span.Buffer, y.Buffer}, push: w.b, gx: gx, gy: gy}
	return g.e.record(enc, s1, s2)
}
