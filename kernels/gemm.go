package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
	"recursiveai.org/go/oneshader/shader"
)

// GemmActivation is the activation a [GemmEpilogue] applies after the bias. The functions are those of the
// element-wise family, so the fused result equals the product followed by those kernels, bit for bit.
type GemmActivation uint8

// The epilogue activations.
const (
	GemmNone GemmActivation = iota
	GemmRelu
	GemmGeluErf
	GemmGeluTanh
)

// GemmBiasAxis says which axis of C a bias runs along.
type GemmBiasAxis uint8

// The bias axes.
const (
	// BiasColumn adds bias[n] to column n: the bias has N elements. It is the default.
	BiasColumn GemmBiasAxis = iota
	// BiasRow adds bias[m] to row m: the bias has M elements.
	BiasRow
)

// GemmEpilogue is what happens to C after alpha, beta and the product: an optional float32 bias, then an optional
// activation, each step rounded to float32. The zero value is empty.
type GemmEpilogue struct {
	Bias       Span // float32 elements; a Span with no Buffer means none
	BiasAxis   GemmBiasAxis
	Activation GemmActivation
}

// IsEmpty reports whether the epilogue changes nothing.
func (e GemmEpilogue) IsEmpty() bool { return e.Bias.Buffer == nil && e.Activation == GemmNone }

// GemmProblem describes C = Alpha * op(A) * op(B) + Beta * C for Batch products. op(X) is X or its transpose. A is
// M x K (K x M stored when TransposeA), B is K x N (N x K stored when TransposeB), C is M x N; all are dense row-major
// with a leading dimension. Sizes, strides and offsets count elements.
type GemmProblem struct {
	M, N, K int
	// Batch is the number of products, at least 1.
	Batch int
	// TransposeA and TransposeB store A as K x M and B as N x K.
	TransposeA, TransposeB bool
	// Alpha and Beta scale the product and C. With Beta 0, C is not read.
	Alpha, Beta float32
	// Lda, Ldb and Ldc are the row lengths of the stored matrices; 0 means dense (M or K for A, K or N for B, N for C).
	Lda, Ldb, Ldc int
	// StrideA, StrideB and StrideC are the element distances between the matrices of a batch; 0 shares one matrix
	// (A and B only: C needs a stride of at least its matrix size when Batch is above 1).
	StrideA, StrideB, StrideC int

	// offA, offB and offC are the element offsets of the first matrix of each operand: the offsets of the spans given
	// to Encode.
	offA, offB, offC int
	rowBase          int // first row of a piece cut for the submission budget
}

// NewGemmProblem returns a problem with Batch 1 and Alpha 1, and the other fields zero.
func NewGemmProblem(m, n, k int) GemmProblem {
	return GemmProblem{M: m, N: n, K: k, Batch: 1, Alpha: 1}
}

// Flops returns the number of floating-point operations of the problem: 2 * Batch * M * N * K.
func (p GemmProblem) Flops() float64 {
	return 2 * float64(p.Batch) * float64(p.M) * float64(p.N) * float64(p.K)
}

// Gemm is the matrix-multiplication family for one element type (float32, float16 or bfloat16 inputs; products,
// sums and C are float32) and one [Mode]. The portable kernel sums each element of C in one invocation in increasing k in
// float32, with no atomics and no subgroup arithmetic, so two runs on one device and driver give the same bits; it is the
// kernel of Deterministic mode and of Float32 off Metal. In Fast mode Float16 and BFloat16 products (and Float32 on Metal) run on the device's matrix
// hardware where it lists a 16 x 16 x 16 shape (see [Gemm.Variant]); the hardware's summation order differs from the
// portable kernel's, and two runs on one device still agree. On Vulkan the matrix kernel works on 128 x 128 tiles of C when the
// product has at least 96 of them and on 64 x 64 tiles otherwise; both sum k in the same order, so the choice never
// changes what a product means, only how fast it runs.
//
// On Vulkan the portable kernel has two shapes for small products, chosen from the shape alone and used in both modes:
// a grid of fewer than 384 workgroups over at least 128 terms of k is cut into up to 16 ranges of k whose range sums are
// added in range order by a second pass (a 16 MiB scratch buffer, allocated on first use), and a float32 product of at
// most four rows of A, A not transposed, runs a kernel that streams B once, each element summed in slices of k that are
// added in slice order. Each fixes the order in which an element's terms are added, so two runs on one device agree.
// The matrix-hardware kernels and other backends are unchanged.
type Gemm struct {
	e    *engine
	elem Type
	mode Mode
	coop *shader.Entry // the matrix-hardware kernel when this family uses it, else nil
	// coopWide is the 128 x 128 tile form of coop (Vulkan only), used when the product has enough tiles to fill the
	// device; nil where the device cannot run it.
	coopWide *shader.Entry
	// scratch holds the range sums of a product whose k is split (Vulkan); allocated on first use.
	scratch *onegpu.Buffer
}

// NewGemm creates the family for one element type of A and B: Float32, Float16 or BFloat16. Options: any [Option],
// [WithoutSplitting].
func NewGemm(dev *onegpu.Device, mode Mode, elem Type, opts ...GemmOption) (*Gemm, error) {
	if !elem.isFloat() {
		return nil, shapeErr("NewGemm", "elem", "must be Float32, Float16 or BFloat16")
	}
	if mode > Deterministic {
		return nil, shapeErr("NewGemm", "mode", "unknown mode")
	}
	fs := make([]func(*config), len(opts))
	for i, o := range opts {
		fs[i] = o.applyGemm
	}
	e, err := newEngineFuncs(dev, fs)
	if err != nil {
		return nil, err
	}
	g := &Gemm{e: e, elem: elem, mode: mode}
	if mode == Fast && !e.cfg.noMatrixHW {
		g.coop = e.probeCoop(elem)
		if g.coop != nil && e.dev.Backend() == "vulkan" {
			g.coopWide = e.probeWide(elem)
		}
	}
	return g, nil
}

// probeCoop returns the cooperative-matrix GEMM entry for a 16-bit element type when the device lists a 16 x 16 x 16
// product of that type with a float32 accumulator, can give full 32-wide subgroups, and builds the pipeline; nil otherwise,
// and the portable tile runs. Deterministic mode never uses it: the matrix unit's summation order is the hardware's.
func (e *engine) probeCoop(elem Type) *shader.Entry {
	c := &e.caps.Compute
	var entry *shader.Entry
	var scalar driver.ScalarType
	switch elem {
	case Float16:
		entry, scalar = shaders.CoopGemmF16GemmCoopF16, driver.ScalarF16
		if e.dev.Backend() == "vulkan" {
			entry = shaders.CvkGemmF16GemmVk64
		}
	case BFloat16:
		entry, scalar = shaders.CoopGemmBf16GemmCoopBF16, driver.ScalarBF
		if e.dev.Backend() == "vulkan" {
			entry = shaders.CvkGemmBf16GemmVk64
		}
		if e.dev.Backend() == "metal" {
			// A bfloat16 is the top half of a float32, so the kernel widens operands while staging them and multiplies
			// float32 simdgroup matrices: the products are the same and the matrix unit does not emulate bfloat.
			entry, scalar = shaders.CoopmGemmBf16GemmCoopBF16, driver.ScalarF32
		}
	case Float32:
		// Float32 products run on simdgroup matrices on Metal only; Vulkan's matrix units take 16-bit inputs here.
		if e.dev.Backend() != "metal" {
			return nil
		}
		entry, scalar = shaders.CoopmGemmF32GemmCoopF32, driver.ScalarF32
	default:
		return nil
	}
	if !c.CooperativeMatrix || !c.FullSubgroups || c.SubgroupMinSize > 32 || c.SubgroupMaxSize < 32 ||
		(c.SubgroupMinSize != c.SubgroupMaxSize && !c.SubgroupSizeControl) {
		return nil
	}
	listed := false
	for _, s := range c.CooperativeMatrices {
		if coopShape(e.dev.Backend(), s, scalar) {
			listed = true
		}
	}
	if !listed {
		return nil
	}
	e.pinned[entry] = 32
	if _, err := e.kernel(entry); err != nil {
		return nil
	}
	return entry
}

// wideTileMinGroups is the number of 128 x 128 tiles from which the wide kernel is used: below it the grid cannot keep
// every compute unit of a large GPU busy with two resident workgroups each, and the 64 x 64 kernel's four times as
// many workgroups win.
const wideTileMinGroups = 96

// probeWide builds the 128 x 128 tile kernel for elem (eight 32-wide subgroups, about 46 KB of workgroup memory) and
// returns nil when the device's limits or features refuse it.
func (e *engine) probeWide(elem Type) *shader.Entry {
	entry := shaders.CvkGemm128F16GemmVk128
	if elem == BFloat16 {
		entry = shaders.CvkGemm128Bf16GemmVk128
	}
	e.pinned[entry] = 32
	if _, err := e.kernel(entry); err != nil {
		delete(e.pinned, entry)
		return nil
	}
	return entry
}

// ElementType returns the element type of A and B.
func (g *Gemm) ElementType() Type { return g.elem }

// Mode returns the family's mode.
func (g *Gemm) Mode() Mode { return g.mode }

// Variant names the kernel variant in use: "tiled-64x64x16", the portable 64 x 64 tile with a 16-wide k step, or
// "cooperative-matrix" for the matrix-hardware kernel that Fast mode uses for Float16 and BFloat16 where the device has it.
//
// The text is a diagnostic, not an API: its wording may change.
func (g *Gemm) Variant() string {
	if g.coop != nil {
		return "cooperative-matrix"
	}
	return "tiled-64x64x16"
}

// Bindings returns the family's bind-group cache report.
func (g *Gemm) Bindings() Bindings { return g.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (g *Gemm) ReleaseBindings() { g.e.releaseBindings() }

// Close releases the family's pipelines, bind groups and scratch buffer.
func (g *Gemm) Close() error {
	defer g.e.lock()()
	err := g.e.closeLocked()
	if g.scratch != nil {
		_ = g.scratch.Close()
		g.scratch = nil
	}
	return err
}

// matrixSpan returns the last element index plus one that a rows x cols matrix with leading dimension ld reaches.
func matrixReach(rows, cols, ld int) int {
	if rows == 0 || cols == 0 {
		return 0
	}
	return (rows-1)*ld + cols
}

// Encode records C = alpha op(A) op(B) + beta C (+ epilogue). a and b hold the family's element type, c float32; the
// bias of the epilogue, if any, is float32. Every size, leading dimension, stride and offset is checked before anything is
// recorded; a bad one is a [*onegpu.ShapeError] with operation "Gemm".
func (g *Gemm) Encode(enc *onegpu.Encoder, p GemmProblem, a, b, c Span, epi GemmEpilogue) error {
	const name = "Gemm"
	defer g.e.lock()()
	if a.Offset < 0 || b.Offset < 0 || c.Offset < 0 {
		return shapeErr(name, "problem", "operand offsets must not be negative")
	}
	p.offA, p.offB, p.offC = a.Offset, b.Offset, c.Offset
	if a.Type != g.elem || b.Type != g.elem {
		return shapeErr(name, "type", "a and b must hold "+g.elem.String()+" elements")
	}
	if c.Type != Float32 {
		return shapeErr(name, "type", "c must hold float32 elements")
	}
	if p.M < 0 || p.N < 0 || p.K < 0 {
		return shapeErr(name, "problem", "M, N and K must not be negative")
	}
	if p.Batch < 1 {
		return shapeErr(name, "problem", "Batch must be at least 1")
	}
	if p.Lda < 0 || p.Ldb < 0 || p.Ldc < 0 || p.StrideA < 0 || p.StrideB < 0 || p.StrideC < 0 {
		return shapeErr(name, "problem", "leading dimensions and strides must not be negative")
	}
	lda, ldb, ldc := p.Lda, p.Ldb, p.Ldc
	aRows, aCols := p.M, p.K
	if p.TransposeA {
		aRows, aCols = p.K, p.M
	}
	bRows, bCols := p.K, p.N
	if p.TransposeB {
		bRows, bCols = p.N, p.K
	}
	if lda == 0 {
		lda = aCols
	}
	if ldb == 0 {
		ldb = bCols
	}
	if ldc == 0 {
		ldc = p.N
	}
	if lda < aCols {
		return shapeErr(name, "lda", itoa(lda)+" is smaller than the row length "+itoa(aCols))
	}
	if ldb < bCols {
		return shapeErr(name, "ldb", itoa(ldb)+" is smaller than the row length "+itoa(bCols))
	}
	if ldc < p.N {
		return shapeErr(name, "ldc", itoa(ldc)+" is smaller than the row length "+itoa(p.N))
	}
	if epi.Activation > GemmGeluTanh {
		return shapeErr(name, "epilogue", "unknown activation")
	}
	if epi.BiasAxis > BiasRow {
		return shapeErr(name, "epilogue", "unknown bias axis")
	}
	check := func(arg string, buf *onegpu.Buffer, t Type, off, stride, reach int) (Span, int, error) {
		last := int64(off) + int64(p.Batch-1)*int64(stride) + int64(reach)
		if reach == 0 {
			last = int64(off)
		}
		if last > math.MaxInt32 {
			return Span{}, 0, shapeErr(name, arg, "the operand reaches past 2^31-1 elements")
		}
		if err := g.e.span(name, arg, Span{buf, t, 0}, int(last)); err != nil {
			return Span{}, 0, err
		}
		return Span{buf, t, off}, int(last) - off, nil
	}
	aSpan, aCount, err := check("a", a.Buffer, g.elem, p.offA, p.StrideA, matrixReach(aRows, aCols, lda))
	if err != nil {
		return err
	}
	bSpan, bCount, err := check("b", b.Buffer, g.elem, p.offB, p.StrideB, matrixReach(bRows, bCols, ldb))
	if err != nil {
		return err
	}
	if p.Batch > 1 && p.StrideC < matrixReach(p.M, p.N, ldc) && p.M > 0 && p.N > 0 {
		return shapeErr(name, "strideC", "the matrices of a batch of C overlap")
	}
	cSpan, cCount, err := check("c", c.Buffer, Float32, p.offC, p.StrideC, matrixReach(p.M, p.N, ldc))
	if err != nil {
		return err
	}
	for _, in := range []struct {
		s Span
		n int
	}{{aSpan, aCount}, {bSpan, bCount}} {
		if err := outOverlap(name, cSpan, cCount, in.s, in.n, false); err != nil {
			return err
		}
	}
	var biasBuf *onegpu.Buffer
	biasOff := 0
	if epi.Bias.Buffer != nil {
		if epi.Bias.Type != Float32 {
			return shapeErr(name, "epilogue", "the bias must hold float32 elements")
		}
		n := p.N
		if epi.BiasAxis == BiasRow {
			n = p.M
		}
		if err := g.e.span(name, "bias", epi.Bias, n); err != nil {
			return err
		}
		biasBuf, biasOff = epi.Bias.Buffer, epi.Bias.Offset
	} else {
		biasBuf = c.Buffer
	}
	if p.M == 0 || p.N == 0 {
		return nil
	}
	budget := g.e.cfg.budget
	if budget == 0 {
		budget = g.e.caps.Compute.SubmissionWorkBudget
	}
	pieces := []GemmProblem{p}
	if !g.e.cfg.noSplitting && budget > 0 && p.Flops() > float64(budget) {
		pieces = splitGemm(p, lda, ldc, budget)
	}
	var steps []step
	for _, q := range pieces {
		ss, err := g.step(name, q, len(pieces) == 1, lda, ldb, ldc, a.Buffer, b.Buffer, c.Buffer, biasBuf, biasOff, epi)
		if err != nil {
			return err
		}
		steps = append(steps, ss...)
	}
	return g.e.record(enc, steps...)
}

// splitGemm cuts p into pieces of at most about budget operations: whole matrices of the batch when it has several,
// else bands of rows that are a multiple of 64 (the tile height), so every element keeps its summation order.
func splitGemm(p GemmProblem, lda, ldc int, budget uint64) []GemmProblem {
	var out []GemmProblem
	perMatrix := 2 * float64(p.M) * float64(p.N) * float64(p.K)
	if p.Batch > 1 {
		per := max(1, int(float64(budget)/perMatrix))
		for b0 := 0; b0 < p.Batch; b0 += per {
			q := p
			q.Batch = min(per, p.Batch-b0)
			q.offA += b0 * p.StrideA
			q.offB += b0 * p.StrideB
			q.offC += b0 * p.StrideC
			out = append(out, q)
		}
		if perMatrix <= float64(budget) || p.M <= 64 {
			return out
		}
	}
	if p.Batch > 1 {
		return out
	}
	perRow := 2 * float64(p.N) * float64(p.K)
	rows := max(64, int(float64(budget)/perRow)/64*64)
	for r0 := 0; r0 < p.M; r0 += rows {
		q := p
		q.M = min(rows, p.M-r0)
		if p.TransposeA {
			q.offA += r0
		} else {
			q.offA += r0 * lda
		}
		q.offC += r0 * ldc
		q.rowBase = r0
		out = append(out, q)
	}
	return out
}

func (g *Gemm) step(name string, q GemmProblem, whole bool, lda, ldb, ldc int, a, b, c, bias *onegpu.Buffer, biasOff int, epi GemmEpilogue) ([]step, error) {
	tile := 64
	if g.coopWide != nil && ((q.M+127)/128)*((q.N+127)/128)*q.Batch >= wideTileMinGroups {
		tile = 128
	}
	tilesM, tilesN := (q.M+tile-1)/tile, (q.N+tile-1)/tile
	groups := tilesM * tilesN * q.Batch
	if tilesM > 0 && tilesN > 0 && groups/tilesM/tilesN != q.Batch {
		return nil, shapeErr(name, "problem", "too many tiles")
	}
	gx, gy, err := g.e.gridGroups(name, groups)
	if err != nil {
		return nil, err
	}
	var flags uint32
	if q.TransposeA {
		flags |= 1
	}
	if q.TransposeB {
		flags |= 2
	}
	hasBias, biasRow := uint32(0), uint32(0)
	bo := biasOff
	if epi.Bias.Buffer != nil {
		hasBias = 1
		if epi.BiasAxis == BiasRow {
			biasRow = 1
			bo += q.rowBase
		}
	}
	act := uint32(activationNone)
	switch epi.Activation {
	case GemmRelu:
		act = uint32(UnaryRelu)
	case GemmGeluErf:
		act = uint32(UnaryGeluErf)
	case GemmGeluTanh:
		act = uint32(UnaryGeluTanh)
	}
	var w pushWriter
	w.u32(uint32(g.elem), uint32(q.M), uint32(q.N), uint32(q.K), uint32(q.Batch), flags)
	w.f32(q.Alpha)
	w.f32(q.Beta)
	w.u32(uint32(lda), uint32(ldb), uint32(ldc), uint32(q.offA), uint32(q.offB), uint32(q.offC), uint32(q.StrideA), uint32(q.StrideB), uint32(q.StrideC), hasBias, uint32(bo), biasRow, act)
	w.f32(0)
	w.f32(0)
	w.u32(gx, uint32(tilesM), uint32(tilesN), 0, 0)
	if ss, ok, err := g.smallSteps(name, q, whole, w.b, lda, ldb, ldc, a, b, c, bias); ok || err != nil {
		return ss, err
	}
	entry := shaders.GmTileGemmTile
	if g.coop != nil {
		entry = g.coop
		if tile == 128 {
			entry = g.coopWide
		}
	}
	return []step{{entry: entry, bufs: [8]*onegpu.Buffer{a, b, c, bias}, push: w.b, gx: gx, gy: gy}}, nil
}
