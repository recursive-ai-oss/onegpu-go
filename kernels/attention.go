package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
	"recursiveai.org/go/oneshader/shader"
)

// Limits of [Attention].
const (
	// MaxAttentionHeadDim is the largest head dimension any variant takes.
	MaxAttentionHeadDim = 256
	// MaxAttentionMatrixHeadDim is the largest head dimension of bfloat16 tensors, which need matrix hardware.
	MaxAttentionMatrixHeadDim = 128
	// MaxAttentionMatrixHeadDim32 is the largest head dimension of float32 tensors on matrix hardware that takes them.
	MaxAttentionMatrixHeadDim32 = 64
)

// AttentionVariant selects the kernel a family runs.
type AttentionVariant uint8

const (
	// AttentionAuto picks the kernel for the device: float16 and bfloat16 tensors take the matrix kernel where the
	// device runs it ([Attention.Variant] says "cooperative-matrix"); float32 and everything else takes "pairs" on
	// Apple GPUs (one thread per row spills registers there) and "rows" elsewhere ([Attention.FloatVariant]).
	AttentionAuto AttentionVariant = iota
	// AttentionRows gives one thread a whole query row; it needs nothing from the device.
	AttentionRows
	// AttentionPairs gives two neighbouring lanes a row, each half of the head dimension, joined by one subgroup
	// shuffle. It needs subgroup shuffles and is refused by a family built [WithoutSubgroups].
	AttentionPairs
	// AttentionCooperative runs float16 and bfloat16 tensors with head dimension up to 128 on cooperative-matrix
	// hardware (two passes over the keys, 16 x 16 x 16 matrices; on Metal the shader compiler lowers each to 2 x 2
	// simdgroup matrices); float32 and wider heads keep "rows". A device
	// without 32-wide subgroups, full subgroups and 16-bit matrices refuses it with an [*onegpu.UnsupportedError].
	// It takes outputs whose offset and strides are even, and at least 16 keys; others run on "rows". Unlike the scalar kernels it multiplies a hidden key's V by a zero weight, so NaN or infinity there reaches
	// every row of its workgroup.
	AttentionCooperative
)

// MaskedRows says what a query row that sees no key produces.
type MaskedRows uint8

const (
	// MaskedNaN is the default: every output of the row is NaN, what 0/0 gives and what a plain softmax over an
	// all -infinity row gives.
	MaskedNaN MaskedRows = iota
	// MaskedZero gives zeros: a row that attends to nothing contributes nothing.
	MaskedZero
)

// AttentionLayout places a tensor of [batch, heads, rows, headDim] logical shape in a buffer: the element offset of
// its first element and the element strides of its batch, head and row indices. The elements of one row are
// contiguous. The zero value of a layout in an [AttentionProblem] means dense heads-first.
type AttentionLayout struct {
	Offset, BatchStride, HeadStride, RowStride int
}

// HeadsFirstLayout is the dense layout [batch, heads, rows, headDim] starting at element 0.
func HeadsFirstLayout(heads, rows, headDim int) AttentionLayout {
	return AttentionLayout{BatchStride: heads * rows * headDim, HeadStride: rows * headDim, RowStride: headDim}
}

// PositionsFirstLayout is the dense layout [batch, rows, heads, headDim] starting at element 0, the layout a
// projection leaves behind.
func PositionsFirstLayout(heads, rows, headDim int) AttentionLayout {
	return AttentionLayout{BatchStride: rows * heads * headDim, HeadStride: headDim, RowStride: heads * headDim}
}

// MaskLayout returns the layout of a dense float32 mask of the given shape, right-aligned against
// [batch, heads, qLen, kLen]: each dimension must equal the target or be 1 (stride 0, broadcast), at most four
// dimensions, and the last must be kLen. Offset is 0; set it for a mask inside a larger buffer.
func MaskLayout(shape []int, batch, heads, qLen, kLen int) (AttentionLayout, error) {
	const op = "MaskLayout"
	if len(shape) == 0 || len(shape) > 4 {
		return AttentionLayout{}, shapeErr(op, "shape", "needs one to four dimensions, not "+itoa(len(shape)))
	}
	ext := [4]int{1, 1, 1, 1}
	copy(ext[4-len(shape):], shape)
	target := [4]int{batch, heads, qLen, kLen}
	for i := range ext {
		if ext[i] < 1 || ext[i] != target[i] && ext[i] != 1 {
			return AttentionLayout{}, shapeErr(op, "shape", "dimension "+itoa(i)+" is "+itoa(ext[i])+": it must be "+itoa(target[i])+" or 1")
		}
	}
	if ext[3] != kLen {
		return AttentionLayout{}, shapeErr(op, "shape", "the last dimension must be the key length "+itoa(kLen))
	}
	dense := [4]int{1, 1, 1, 1}
	for i := 2; i >= 0; i-- {
		dense[i] = dense[i+1] * ext[i+1]
		if dense[i] > math.MaxInt32 {
			return AttentionLayout{}, shapeErr(op, "shape", "too many elements")
		}
	}
	var s [3]int
	for i := range s {
		if ext[i] != 1 {
			s[i] = dense[i]
		}
	}
	return AttentionLayout{BatchStride: s[0], HeadStride: s[1], RowStride: s[2]}, nil
}

// AttentionProblem describes O = softmax(Scale * Q K^T + Mask) V for every batch entry and head.
type AttentionProblem struct {
	Batch, Heads, QLen, KLen, HeadDim int
	// KVHeads is the number of key and value heads: 0 means Heads; a smaller number that divides Heads gives grouped
	// and multi-query attention (query head h reads key head h / (Heads/KVHeads)).
	KVHeads int
	// Scale multiplies the scores when HasScale is set (a Scale of 0 is then a real scale); without it the scores are
	// multiplied by 1/sqrt(HeadDim) and Scale is ignored.
	Scale    float32
	HasScale bool
	// Causal hides keys j > i + CausalOffset for query row i. Without HasCausalOffset the offset is KLen - QLen, the
	// cached-decoder case, and CausalOffset is ignored.
	Causal          bool
	CausalOffset    int
	HasCausalOffset bool
	// MaskedRows says what a row without a visible key produces; the zero value is [MaskedNaN].
	MaskedRows MaskedRows
	// KeyLengthsOffset is the element offset of the first int32 key length in [AttentionOperands.KeyLengths].
	KeyLengthsOffset int
	// Q, K, V and O place the tensors; a zero layout is dense heads-first. Mask places the float32 mask (a layout
	// from [MaskLayout]); it is read only when [AttentionOperands.Mask] is set.
	Q, K, V, O, Mask AttentionLayout
}

// AttentionOperands are the buffers of one call. Q, K, V and O hold Type elements (float32, float16 or bfloat16 with
// float32 accumulation); Mask is float32; KeyLengths is int32, one per batch entry (a value is clamped to [0, KLen]).
// Scratch is optional float32 space for the key-range split (see [Attention.ScratchLength]); nil makes the family
// keep its own.
type AttentionOperands struct {
	Type                      Type
	Q, K, V, O                *onegpu.Buffer
	Mask, KeyLengths, Scratch *onegpu.Buffer
}

// Attention is the fused attention family: no score matrix is written to memory. A query row folds the keys in one at
// a time in increasing order with the online normaliser (Milakov and Gimelshein, 2018; Dao et al., 2022), from key and
// value tiles held in workgroup memory, so the bits depend on the shapes and the device only. Fast and Deterministic
// run the same code: every sum has an order the code fixes, there are no float atomics and no subgroup arithmetic
// beyond one two-operand add. When a problem has too few query blocks to fill a GPU the keys are cut into up to 16
// ranges whose partial states a second pass merges in range order; the cut depends on the shape only.
type Attention struct {
	e     *engine
	mode  Mode
	pairs bool
	coop  bool
	// simd: Apple matrix kernels are allowed (not forced onto the scalar variants).
	simd  bool
	own   *onegpu.Buffer
	ownLn int
	old   []*onegpu.Buffer
	dummy *onegpu.Buffer
}

// NewAttention creates the family in a mode. Options: [WithAttentionVariant] and the shared [Option] values
// [WithoutSubgroups], [WithoutMatrixHardware] and [WithMaxCachedBindGroups]. A forced variant the device cannot run is an [*onegpu.UnsupportedError].
func NewAttention(dev *onegpu.Device, mode Mode, opts ...AttentionOption) (*Attention, error) {
	if mode > Deterministic {
		return nil, shapeErr("NewAttention", "mode", "unknown mode")
	}
	fs := make([]func(*config), len(opts))
	for i, o := range opts {
		fs[i] = o.applyAttention
	}
	e, err := newEngineFuncs(dev, fs)
	if err != nil {
		return nil, err
	}
	a := &Attention{e: e, mode: mode}
	c := e.caps.Compute
	shuffle := c.SubgroupOps&driver.SubgroupShuffle != 0 && c.SubgroupMinSize >= 2 && !e.cfg.noSubgroups
	a.simd = !e.cfg.noMatrixHW && (e.cfg.attnVariant == AttentionAuto || e.cfg.attnVariant == AttentionCooperative)
	switch e.cfg.attnVariant {
	case AttentionPairs:
		if !shuffle {
			return nil, &onegpu.UnsupportedError{Capability: onegpu.CapabilitySubgroupShuffle, Detail: "expected subgroup shuffles for the pairs variant; actual not available or ruled out"}
		}
		a.pairs = true
	case AttentionCooperative:
		if e.cfg.noMatrixHW {
			return nil, &onegpu.UnsupportedError{Capability: onegpu.CapabilityCooperativeMatrix, Detail: "expected matrix hardware for the cooperative variant; actual ruled out by WithoutMatrixHardware"}
		}
		if !attnCoopDevice(e.dev.Backend(), c, driver.ScalarF16) {
			return nil, &onegpu.UnsupportedError{Capability: onegpu.CapabilityCooperativeMatrix, Detail: "expected 16 x 16 x 16 float16 matrices, 32-wide full subgroups; actual not available"}
		}
		a.coop = true
	case AttentionAuto:
		// docs: half tensors take the matrix kernel where the device runs it; everything else takes pairs on Apple GPUs
		// (they spill past about 128 registers per thread with one thread per row) and rows elsewhere.
		a.coop = !e.cfg.noMatrixHW && attnCoopDevice(e.dev.Backend(), c, driver.ScalarF16)
		a.pairs = shuffle && e.dev.Backend() == "metal"
	case AttentionRows:
	default:
		return nil, shapeErr("NewAttention", "variant", "unknown variant")
	}
	return a, nil
}

// coopShape reports whether a listed matrix shape is one the cooperative kernels run for element type t with a float32
// accumulator. The kernels are written for 16 x 16 x 16 matrices; Metal lists 8 x 8 x 8 simdgroup matrices and the shader
// compiler lowers each 16 x 16 matrix to a 2 x 2 block of them.
func coopShape(backend onegpu.Backend, s driver.CooperativeMatrixShape, t driver.ScalarType) bool {
	n := uint32(16)
	if backend == "metal" {
		n = 8
	}
	return s.M == n && s.N == n && s.K == n && s.A == t && s.B == t && s.C == driver.ScalarF32 && s.Result == driver.ScalarF32 && !s.Saturating
}

// attnCoopDevice reports whether the device runs the cooperative kernels for 16-bit elements of scalar type t: 16 x 16 x 16
// matrices with float32 accumulation, full 32-wide subgroups (pinned where the device offers several widths).
func attnCoopDevice(backend onegpu.Backend, c driver.ComputeCapabilities, t driver.ScalarType) bool {
	// The matrix kernels declare 16-bit shader values; a device (or a profile) without them runs the scalar kernels.
	if c.ShaderFeatures&driver.FeatureFloat16 == 0 || !c.CooperativeMatrix || !c.FullSubgroups || c.SubgroupMinSize > 32 || c.SubgroupMaxSize < 32 ||
		(c.SubgroupMinSize != c.SubgroupMaxSize && !c.SubgroupSizeControl) {
		return false
	}
	for _, s := range c.CooperativeMatrices {
		if coopShape(backend, s, t) {
			return true
		}
	}
	return false
}

// Variant names the kernel float16 tensors run: "rows", "pairs" or "cooperative-matrix". [Auto] picks the matrix
// kernel for float16 and bfloat16 where the device runs it (Vulkan: 16 x 16 x 16 matrices; Metal: simdgroup matrices,
// with a direct-load form for head dimensions 32 and 64), otherwise "pairs" on Apple GPUs and "rows" elsewhere.
//
// The text is a diagnostic, not an API: its wording may change.
func (a *Attention) Variant() string {
	if a.coop {
		return "cooperative-matrix"
	}
	if a.pairs {
		return "pairs"
	}
	return "rows"
}

// FloatVariant names the kernel float32 tensors run: "rows", "pairs", or "cooperative-matrix" on Apple GPUs with
// simdgroup matrices, where head dimensions 32 and 64 with at least 16 queries and 16 keys take the matrix kernel and
// other shapes the "pairs" kernel.
//
// The text is a diagnostic, not an API: its wording may change.
func (a *Attention) FloatVariant() string {
	if a.e.dev.Backend() == "metal" && a.simd && attnCoopDevice("metal", a.e.caps.Compute, driver.ScalarF32) {
		return "cooperative-matrix"
	}
	if a.pairs {
		return "pairs"
	}
	return "rows"
}

// BFloat16Available reports whether bfloat16 tensors are accepted: they need the device's bfloat16 matrix hardware
// and a family that may use matrix hardware, and then run the scalar kernels (head dimension up to 128).
func (a *Attention) BFloat16Available() bool {
	if a.e.cfg.noMatrixHW {
		return false
	}
	c := a.e.caps.Compute
	if !c.BFloat16 {
		return false
	}
	for _, s := range c.CooperativeMatrices {
		if coopShape(a.e.dev.Backend(), s, driver.ScalarBF) {
			return true
		}
	}
	return false
}

// Mode returns the family's mode.
func (a *Attention) Mode() Mode { return a.mode }

// Bindings returns the family's bind-group cache report.
func (a *Attention) Bindings() Bindings { return a.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (a *Attention) ReleaseBindings() { a.e.releaseBindings() }

// Close releases the family's pipelines, bind groups and its own scratch buffer.
func (a *Attention) Close() error {
	defer a.e.lock()()
	err := a.e.closeLocked()
	for _, b := range a.old {
		_ = b.Close()
	}
	a.old = nil
	if a.own != nil {
		_ = a.own.Close()
		a.own = nil
	}
	if a.dummy != nil {
		_ = a.dummy.Close()
		a.dummy = nil
	}
	return err
}

// attnRanges returns the number of key ranges and the keys in each (a multiple of 32): 1 when the problem has enough
// query blocks to fill a device, else up to 16 ranges of at least 128 keys, about 256 workgroups in all.
func attnRanges(batch, heads, qlen, klen int) (ranges, rangeKeys int) {
	blocks := batch * heads * ((qlen + 63) / 64)
	if blocks == 0 || klen < 256 {
		return 1, klen
	}
	r := min(16, (256+blocks-1)/blocks, klen/128)
	if r < 2 {
		return 1, klen
	}
	rk := ((klen+r-1)/r + 31) / 32 * 32
	r = (klen + rk - 1) / rk
	if r < 2 {
		return 1, klen
	}
	return r, rk
}

// attnSmallMaxKeys is the most keys one range of the small-query kernel holds (its scores sit in workgroup memory).
const attnSmallMaxKeys = 512

// attnSmallRanges returns the key ranges of the small-query kernel: at least two, about 256 workgroups in all, no range
// longer than attnSmallMaxKeys keys, ranges a multiple of 32 keys. ok is false when the problem does not fit that shape.
func attnSmallRanges(batch, heads, qlen, klen int) (ranges, rangeKeys int, ok bool) {
	blocks := batch * heads * qlen
	if blocks == 0 || klen < 64 {
		return 0, 0, false
	}
	r := max(2, (256+blocks-1)/blocks, (klen+attnSmallMaxKeys-1)/attnSmallMaxKeys)
	r = min(r, klen/32, 255)
	if r < 2 {
		return 0, 0, false
	}
	rk := ((klen+r-1)/r + 31) / 32 * 32
	r = (klen + rk - 1) / rk
	if r < 2 || rk > attnSmallMaxKeys {
		return 0, 0, false
	}
	return r, rk, true
}

// rangesFor returns the key ranges of a problem and whether the small-query kernel runs it: Apple GPUs with matrix
// hardware allowed, at most four query rows, head dimension up to 128 and enough keys to split. That kernel puts the keys
// across threads, where the scalar kernels give a row to one or two lanes.
func (a *Attention) rangesFor(p AttentionProblem) (ranges, rangeKeys int, small bool) {
	if a.simd && p.QLen >= 1 && p.QLen <= 4 && p.HeadDim <= 128 && a.e.dev.Backend() == "metal" {
		if r, rk, ok := attnSmallRanges(p.Batch, p.Heads, p.QLen, p.KLen); ok {
			return r, rk, true
		}
	}
	ranges, rangeKeys = attnRanges(p.Batch, p.Heads, p.QLen, p.KLen)
	return ranges, rangeKeys, false
}

// ScratchLength returns the number of float32 elements the key-range split of p needs: 0 when p is not split, else
// whole records of HeadDim + 2 floats per query row and key range. Invalid problems answer 0.
func (a *Attention) ScratchLength(p AttentionProblem) int {
	if p.Batch < 1 || p.Heads < 1 || p.QLen < 1 || p.KLen < 1 || p.HeadDim < 1 {
		return 0
	}
	r, _, _ := a.rangesFor(p)
	if r < 2 {
		return 0
	}
	n := int64(r) * int64(p.Batch) * int64(p.Heads) * int64(p.QLen) * int64(p.HeadDim+2)
	if n > math.MaxInt32 {
		return 0
	}
	return int(n)
}

// attnReach returns one past the last element index a layout touches, or -1 when it overflows 31 bits.
func attnReach(l AttentionLayout, b, h, rows, d int) int64 {
	if b == 0 || h == 0 || rows == 0 || d == 0 {
		return int64(l.Offset)
	}
	n := int64(l.Offset) + int64(b-1)*int64(l.BatchStride) + int64(h-1)*int64(l.HeadStride) + int64(rows-1)*int64(l.RowStride) + int64(d)
	if n > math.MaxInt32 {
		return -1
	}
	return n
}

func (a *Attention) check(name, arg string, buf *onegpu.Buffer, t Type, l AttentionLayout, b, h, rows, d int) (int64, error) {
	if l.Offset < 0 || l.BatchStride < 0 || l.HeadStride < 0 || l.RowStride < 0 {
		return 0, shapeErr(name, arg, "offset and strides must not be negative")
	}
	if l.Offset > math.MaxInt32 || l.BatchStride > math.MaxInt32 || l.HeadStride > math.MaxInt32 || l.RowStride > math.MaxInt32 {
		return 0, shapeErr(name, arg, "offset and strides must fit 31 bits")
	}
	reach := attnReach(l, b, h, rows, d)
	if reach < 0 {
		return 0, shapeErr(name, arg, "the tensor reaches past 2^31-1 elements")
	}
	if err := a.e.span(name, arg, Span{buf, t, 0}, int(reach)); err != nil {
		return 0, err
	}
	return reach, nil
}

func defaultLayout(l AttentionLayout, heads, rows, d int) AttentionLayout {
	if l == (AttentionLayout{}) {
		return HeadsFirstLayout(heads, rows, d)
	}
	return l
}

// Encode records the attention of p into enc: O = softmax(Scale Q K^T + Mask) V over the operands, in the family's mode
// (both modes run the same bits). Every size, offset and stride is checked before anything is recorded; a bad one is a
// [*onegpu.ShapeError] with operation "Attention". Elements of O's buffer that no output element covers keep their bits.
// A head dimension above [MaxAttentionHeadDim] or odd for 16-bit types is a shape error; bfloat16 on a device without
// bfloat16 matrix hardware is an [*onegpu.UnsupportedError].
func (a *Attention) Encode(enc *onegpu.Encoder, p AttentionProblem, ops AttentionOperands) error {
	const name = "Attention"
	defer a.e.lock()()
	if p.Batch < 0 || p.Heads < 0 || p.QLen < 0 || p.KLen < 0 {
		return shapeErr(name, "problem", "Batch, Heads, QLen and KLen must not be negative")
	}
	if p.HeadDim < 1 || p.HeadDim > MaxAttentionHeadDim {
		return shapeErr(name, "HeadDim", itoa(p.HeadDim)+" is outside 1.."+itoa(MaxAttentionHeadDim))
	}
	if ops.Type != Float32 && ops.Type != Float16 && ops.Type != BFloat16 {
		return shapeErr(name, "type", "Q, K, V and O must be float32, float16 or bfloat16")
	}
	if ops.Type != Float32 && p.HeadDim%2 != 0 {
		return shapeErr(name, "HeadDim", "a 16-bit element type needs an even head dimension, not "+itoa(p.HeadDim))
	}
	kvh := p.KVHeads
	if kvh == 0 {
		kvh = p.Heads
	}
	if kvh < 0 || p.Heads > 0 && (kvh < 1 || p.Heads%kvh != 0) {
		return shapeErr(name, "KVHeads", itoa(p.KVHeads)+" does not divide Heads "+itoa(p.Heads))
	}
	if p.Heads > 65535 || p.Batch > math.MaxInt32 {
		return shapeErr(name, "problem", "too many heads or batch entries")
	}
	if ops.Type == BFloat16 {
		if !a.BFloat16Available() {
			return &onegpu.UnsupportedError{Capability: onegpu.CapabilityCooperativeMatrix, Detail: "expected bfloat16 matrix hardware for bfloat16 attention; actual not available"}
		}
		if p.HeadDim > MaxAttentionMatrixHeadDim {
			return &onegpu.UnsupportedError{Capability: onegpu.CapabilityHeadDim, Need: uint64(p.HeadDim), Have: MaxAttentionMatrixHeadDim, Limit: true, Detail: "bfloat16 attention takes a head dimension of at most " + itoa(MaxAttentionMatrixHeadDim)}
		}
	}
	lq := defaultLayout(p.Q, p.Heads, p.QLen, p.HeadDim)
	lk := defaultLayout(p.K, kvh, p.KLen, p.HeadDim)
	lv := defaultLayout(p.V, kvh, p.KLen, p.HeadDim)
	lo := defaultLayout(p.O, p.Heads, p.QLen, p.HeadDim)
	qReach, err := a.check(name, "q", ops.Q, ops.Type, lq, p.Batch, p.Heads, p.QLen, p.HeadDim)
	if err != nil {
		return err
	}
	kReach, err := a.check(name, "k", ops.K, ops.Type, lk, p.Batch, kvh, p.KLen, p.HeadDim)
	if err != nil {
		return err
	}
	vReach, err := a.check(name, "v", ops.V, ops.Type, lv, p.Batch, kvh, p.KLen, p.HeadDim)
	if err != nil {
		return err
	}
	oReach, err := a.check(name, "o", ops.O, ops.Type, lo, p.Batch, p.Heads, p.QLen, p.HeadDim)
	if err != nil {
		return err
	}
	// The output must not overlap an input: ranges in one buffer are compared whole.
	empty := p.Batch == 0 || p.Heads == 0 || p.QLen == 0
	for _, in := range []struct {
		b     *onegpu.Buffer
		lay   AttentionLayout
		reach int64
	}{{ops.Q, lq, qReach}, {ops.K, lk, kReach}, {ops.V, lv, vReach}} {
		if in.b == ops.O && !empty && p.KLen > 0 && int64(lo.Offset) < in.reach && int64(in.lay.Offset) < oReach {
			return shapeErr(name, "o", "overlaps an input in the same buffer")
		}
	}
	var maskLay AttentionLayout
	if ops.Mask != nil {
		maskLay = p.Mask
		if _, err := a.check(name, "mask", ops.Mask, Float32, maskLay, p.Batch, p.Heads, p.QLen, p.KLen); err != nil {
			return err
		}
	}
	if ops.KeyLengths != nil {
		if p.KeyLengthsOffset < 0 {
			return shapeErr(name, "keyLengths", "offset is negative")
		}
		if err := a.e.span(name, "keyLengths", Span{ops.KeyLengths, Int32, p.KeyLengthsOffset}, p.Batch); err != nil {
			return err
		}
	}
	ranges, rangeKeys, small := 1, p.KLen, false
	if !empty && p.KLen > 0 {
		ranges, rangeKeys, small = a.rangesFor(p)
	}
	need := 0
	if ranges > 1 {
		n := int64(ranges) * int64(p.Batch) * int64(p.Heads) * int64(p.QLen) * int64(p.HeadDim+2)
		if n > math.MaxInt32 {
			return shapeErr(name, "problem", "the key-range scratch needs more than 2^31-1 elements")
		}
		need = int(n)
	}
	if ops.Scratch != nil && need > 0 {
		if err := a.e.span(name, "scratch", Span{ops.Scratch, Float32, 0}, need); err != nil {
			return err
		}
	}
	if empty {
		return nil
	}
	scale := float32(1) / float32(math.Sqrt(float64(p.HeadDim)))
	if p.HasScale {
		scale = p.Scale
	}
	causalOff := p.KLen - p.QLen
	if p.HasCausalOffset {
		causalOff = p.CausalOffset
	}
	if causalOff > math.MaxInt32/2 || causalOff < -math.MaxInt32/2 {
		return shapeErr(name, "CausalOffset", "out of range")
	}
	scratch := ops.Scratch
	if need > 0 && scratch == nil {
		if scratch, err = a.ownScratch(need); err != nil {
			return err
		}
	}
	if a.dummy == nil {
		d, err := a.e.dev.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage, Label: "attention.unused"})
		if err != nil {
			return err
		}
		a.dummy = d
	}
	pick := func(b *onegpu.Buffer) *onegpu.Buffer {
		if b == nil {
			return a.dummy
		}
		return b
	}
	var flags uint32
	switch ops.Type {
	case Float16:
		flags = 1
	case BFloat16:
		flags = 2
	}
	if ops.Mask != nil {
		flags |= 4
	}
	if ops.KeyLengths != nil {
		flags |= 8
	}
	if p.Causal {
		flags |= 16
	}
	if p.MaskedRows == MaskedZero {
		flags |= 32
	}
	flags |= uint32(ranges) << 8
	rowsPer := 64
	if a.pairs {
		rowsPer = 32
	}
	if small {
		rowsPer = 1
	}
	groups := int64(ranges) * int64(p.Batch) * int64(p.Heads) * int64((p.QLen+rowsPer-1)/rowsPer)
	if groups > math.MaxInt32 {
		return shapeErr(name, "problem", "too many workgroups")
	}
	gx, gy, err := a.e.gridGroups(name, int(groups))
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(flags, uint32(p.Batch), uint32(p.Heads), uint32(kvh), uint32(p.QLen), uint32(p.KLen), uint32(p.HeadDim))
	w.f32(scale)
	w.u32(uint32(int32(causalOff)), uint32(p.KeyLengthsOffset))
	for _, l := range []AttentionLayout{lq, lk, lv, lo, maskLay} {
		w.u32(uint32(l.Offset), uint32(l.BatchStride), uint32(l.HeadStride), uint32(l.RowStride))
	}
	w.u32(uint32(rangeKeys), gx)
	pd := 3
	switch {
	case p.HeadDim <= 32:
		pd = 0
	case p.HeadDim <= 64:
		pd = 1
	case p.HeadDim <= 128:
		pd = 2
	}
	entry := attnRows[pd]
	if a.pairs {
		entry = attnPairs[pd]
	}
	if small {
		entry = attnSmall[min(pd, 2)]
	}
	rowsPer = 64
	// Apple GPUs run float32 and float16 tensors on the direct-load matrix kernel when every fragment can be read in bounds.
	simdOK := a.e.dev.Backend() == "metal" && a.simd && (ops.Type == Float32 || ops.Type == Float16) &&
		(p.HeadDim == 32 || p.HeadDim == 64) && p.QLen >= 16 && p.KLen >= 16 && attnCoopDevice("metal", a.e.caps.Compute, driver.ScalarF32) &&
		(ops.Type == Float32 || (lo.Offset|lo.BatchStride|lo.HeadStride|lo.RowStride)&1 == 0)
	// The matrix kernels multiply a hidden key's V by a zero weight, so a NaN there reaches rows that cannot see that
	// key; under one tile of keys the scalar kernels cost the same and keep hidden keys out of the product.
	if !small && (simdOK || a.coop && p.KLen >= 16 && ops.Type != Float32 && p.HeadDim <= MaxAttentionMatrixHeadDim && (lo.Offset|lo.BatchStride|lo.HeadStride|lo.RowStride)&1 == 0 && attnCoopDevice(a.e.dev.Backend(), a.e.caps.Compute, scalarOf(ops.Type))) {
		// entry is the outer variable: a new one here would leave the pairs or rows kernel running with this block's grid.
		var coopRows int64
		entry, coopRows = attnCoop[ops.Type == BFloat16][min(pd, 2)], 64
		if simdOK {
			entry, coopRows = attnSimd[ops.Type == Float16][pd], 32
		} else if a.e.dev.Backend() == "metal" {
			// Metal's form declares less workgroup memory (shader validation counts it twice against 32 KB): 32 rows
			// per group up to head dimension 64, 16 above.
			entry, coopRows = attnCoopMetal[ops.Type == BFloat16][min(pd, 2)], int64(32)
			if pd >= 2 {
				coopRows = 16
			}
		}
		a.e.pinned[entry] = 32
		groups = int64(ranges) * int64(p.Batch) * int64(p.Heads) * ((int64(p.QLen) + coopRows - 1) / coopRows)
		if gx, gy, err = a.e.gridGroups(name, int(groups)); err != nil {
			return err
		}
		w.b = nil
		w.u32(flags, uint32(p.Batch), uint32(p.Heads), uint32(kvh), uint32(p.QLen), uint32(p.KLen), uint32(p.HeadDim))
		w.f32(scale)
		w.u32(uint32(int32(causalOff)), uint32(p.KeyLengthsOffset))
		for _, l := range []AttentionLayout{lq, lk, lv, lo, maskLay} {
			w.u32(uint32(l.Offset), uint32(l.BatchStride), uint32(l.HeadStride), uint32(l.RowStride))
		}
		w.u32(uint32(rangeKeys), gx)
	}
	bufs := [8]*onegpu.Buffer{ops.Q, ops.K, ops.V, ops.O, pick(ops.Mask), pick(ops.KeyLengths), pick(scratch)}
	steps := []step{{entry: entry, bufs: bufs, push: w.b, gx: gx, gy: gy}}
	if ranges > 1 {
		var m pushWriter
		m.u32(flags, uint32(p.Batch), uint32(p.Heads), uint32(p.QLen), uint32(p.HeadDim),
			uint32(lo.Offset), uint32(lo.BatchStride), uint32(lo.HeadStride), uint32(lo.RowStride))
		total := int64(p.Batch) * int64(p.Heads) * int64(p.QLen) * int64(p.HeadDim)
		mg, my, err := a.e.grid(name, int(min(total, math.MaxInt32-256)))
		if err != nil {
			return err
		}
		m.u32(mg)
		steps = append(steps, step{entry: shaders.AtMergeAttnMerge, bufs: bufs, push: m.b, gx: mg, gy: my})
	}
	ReportWork(enc, 4*float64(p.Batch)*float64(p.Heads)*float64(p.QLen)*float64(p.KLen)*float64(p.HeadDim))
	return a.e.record(enc, steps...)
}

// ownScratch returns the family's own scratch buffer with room for n float32 elements, growing it when needed.
func (a *Attention) ownScratch(n int) (*onegpu.Buffer, error) {
	if a.own != nil && a.ownLn >= n {
		return a.own, nil
	}
	n = max(n, a.ownLn*2)
	b, err := a.e.dev.NewBuffer(onegpu.BufferDesc{Size: uint64(n) * 4, Usage: onegpu.DefaultComputeUsage, Label: "attention.scratch"})
	if err != nil {
		return nil, err
	}
	if a.own != nil {
		a.old = append(a.old, a.own)
	}
	a.own, a.ownLn = b, n
	return b, nil
}

func scalarOf(t Type) driver.ScalarType {
	if t == BFloat16 {
		return driver.ScalarBF
	}
	return driver.ScalarF16
}

var attnCoop = map[bool][3]*shader.Entry{
	false: {shaders.CoopAttnF1632AttnCoopF16, shaders.CoopAttnF1664AttnCoopF16, shaders.CoopAttnF16128AttnCoopF16},
	true:  {shaders.CoopAttnBf1632AttnCoopBF16, shaders.CoopAttnBf1664AttnCoopBF16, shaders.CoopAttnBf16128AttnCoopBF16},
}

var attnCoopMetal = map[bool][3]*shader.Entry{
	false: {shaders.CoopmAttnF1632AttnCoopF16, shaders.CoopmAttnF1664AttnCoopF16, shaders.CoopmAttnF16128AttnCoopF16},
	true:  {shaders.CoopmAttnBf1632AttnCoopBF16, shaders.CoopmAttnBf1664AttnCoopBF16, shaders.CoopmAttnBf16128AttnCoopBF16},
}

var attnRows = [4]*shader.Entry{shaders.AtRows32AttnMain, shaders.AtRows64AttnMain, shaders.AtRows128AttnMain, shaders.AtRows256AttnMain}

// attnSimd holds the direct-load matrix kernels of Apple GPUs by element type (float32, float16) and head dimension.
var attnSimd = map[bool][2]*shader.Entry{
	false: {shaders.CoopmSimdF3232AttnSimdF32, shaders.CoopmSimdF3264AttnSimdF32},
	true:  {shaders.CoopmSimdF1632AttnSimdF16, shaders.CoopmSimdF1664AttnSimdF16},
}

// attnSmall holds the small-query kernels by padded head dimension (32, 64, 128).
var attnSmall = [3]*shader.Entry{shaders.AtSq32AttnSmallQ, shaders.AtSq64AttnSmallQ, shaders.AtSq128AttnSmallQ}

var attnPairs = [4]*shader.Entry{shaders.AtPairs32AttnMain, shaders.AtPairs64AttnMain, shaders.AtPairs128AttnMain, shaders.AtPairs256AttnMain}
