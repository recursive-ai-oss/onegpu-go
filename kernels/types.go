package kernels

import (
	"recursiveai.org/go/onegpu"
)

// Type is the element type of an operand. The numbering is the one the shaders use.
type Type uint8

// The element types. Bool tensors are [Uint8] elements, one byte each, 0 or 1.
const (
	Float32  Type = iota // IEEE binary32
	Float16              // IEEE binary16, two to a 32-bit word
	BFloat16             // the high half of a binary32, two to a word
	Int32                // two's complement, one per word
	Uint32               // one per word
	Int64                // two words, low then high
	Uint8                // one byte, four to a word; also bool
	Int8                 // one signed byte, four to a word
)

// Bool is the element type of bool tensors: one byte, 0 or 1.
const Bool = Uint8

var typeNames = [...]string{"float32", "float16", "bfloat16", "int32", "uint32", "int64", "uint8", "int8"}

// String returns the type's name.
func (t Type) String() string {
	if int(t) < len(typeNames) {
		return typeNames[t]
	}
	return "Type(invalid)"
}

// Size returns the size of one element in bytes.
func (t Type) Size() int {
	switch t {
	case Float16, BFloat16:
		return 2
	case Uint8, Int8:
		return 1
	case Int64:
		return 8
	}
	return 4
}

func (t Type) valid() bool { return t <= Int8 }

func (t Type) isFloat() bool { return t == Float32 || t == Float16 || t == BFloat16 }

// Mode selects between the fast variant of a kernel and the deterministic one.
type Mode uint8

const (
	// Fast is the default: the best variant the device offers.
	Fast Mode = iota
	// Deterministic fixes the order of every reduction, so two runs on one device and driver give the same bits.
	// It does not promise the same bits on another device.
	Deterministic
)

// String returns "fast" or "deterministic".
func (m Mode) String() string {
	if m == Deterministic {
		return "deterministic"
	}
	if m == Fast {
		return "fast"
	}
	return "Mode(invalid)"
}

// Span is a flat range of elements: a buffer, the element type it holds and the element offset the range starts at.
type Span struct {
	Buffer *onegpu.Buffer
	Type   Type
	Offset int
}

// Tensor is a dense row-major tensor in a buffer: a [Span] and a shape. A shape of rank 0 is a scalar of one element.
type Tensor struct {
	Buffer *onegpu.Buffer
	Type   Type
	Offset int
	Shape  []int
}

// Span returns the tensor's first element as a flat range.
func (t Tensor) Span() Span { return Span{t.Buffer, t.Type, t.Offset} }

// Len returns how many elements the shape holds, or -1 if a dimension is negative or the product overflows 2^31-1.
func (t Tensor) Len() int { return numel(t.Shape) }

func numel(shape []int) int {
	n := 1
	for _, d := range shape {
		if d < 0 {
			return -1
		}
		if d == 0 {
			n = 0
			continue
		}
		if n > 0 && n > (1<<31-1)/d {
			return -1
		}
		n *= d
	}
	return n
}

// DefaultMaxCachedBindGroups is the default bound of a family's bind-group cache.
const DefaultMaxCachedBindGroups = 1024

// PaddedLength returns the smallest element count of type t, at least n, that fills whole 32-bit words: n rounded up
// to a multiple of four for one-byte types, of two for half and bfloat16, and n itself for the rest. A negative n or
// one whose padded length exceeds 2^31-1 is a [*onegpu.ShapeError].
func PaddedLength(t Type, n int) (int, error) {
	if n < 0 || !t.valid() {
		return 0, &onegpu.ShapeError{Op: "PaddedLength", Arg: "n", Msg: "must not be negative"}
	}
	p := n
	switch t.Size() {
	case 1:
		p = (n + 3) &^ 3
	case 2:
		p = (n + 1) &^ 1
	}
	if p > 1<<31-1 || p < n {
		return 0, &onegpu.ShapeError{Op: "PaddedLength", Arg: "n", Msg: "the padded length does not fit in 31 bits"}
	}
	return p, nil
}

// Option tunes any family's constructor. The family-specific options have their own types ([GemmOption],
// [AttentionOption]); an Option is accepted wherever one of those is.
type Option func(*config)

// GemmOption tunes [NewGemm]: any [Option] or one of the Gemm-only options such as [WithoutSplitting].
type GemmOption interface{ applyGemm(*config) }

// AttentionOption tunes [NewAttention]: any [Option] or [WithAttentionVariant].
type AttentionOption interface{ applyAttention(*config) }

func (o Option) applyGemm(c *config)      { o(c) }
func (o Option) applyAttention(c *config) { o(c) }

type gemmOnly func(*config)

func (o gemmOnly) applyGemm(c *config) { o(c) }

type attentionOnly func(*config)

func (o attentionOnly) applyAttention(c *config) { o(c) }

type config struct {
	maxCached   int
	noSubgroups bool
	noMatrixHW  bool
	noSplitting bool
	budget      uint64
	attnVariant AttentionVariant
}

// WithMaxCachedBindGroups sets the bound of the family's bind-group cache; n below 1 means
// [DefaultMaxCachedBindGroups]. A smaller bound is correct, only slower.
func WithMaxCachedBindGroups(n int) Option { return func(c *config) { c.maxCached = n } }

// WithoutSubgroups keeps a family off its subgroup variants, which the device may offer, and on its portable ones.
// Only [Attention] has subgroup variants; the other families ignore it.
func WithoutSubgroups() Option { return func(c *config) { c.noSubgroups = true } }

// WithoutMatrixHardware keeps a family off the device's matrix hardware even where the device has it: [Gemm] stays on its
// portable tiled kernel, [Attention] and [Conv] on their scalar ones. The other families ignore it.
func WithoutMatrixHardware() Option { return func(c *config) { c.noMatrixHW = true } }

// WithWorkBudget sets the number of operations above which [Gemm] cuts a product into pieces, instead of the device's
// own submission budget; 0 keeps the device's (no cut where it has none). The other families ignore it.
func WithWorkBudget(ops uint64) Option { return func(c *config) { c.budget = ops } }

// WithoutSplitting stops [Gemm] cutting a product that exceeds the submission work budget into pieces.
func WithoutSplitting() GemmOption { return gemmOnly(func(c *config) { c.noSplitting = true }) }

// WithAttentionVariant forces the kernel an [Attention] family runs; the default is [AttentionAuto].
func WithAttentionVariant(v AttentionVariant) AttentionOption {
	return attentionOnly(func(c *config) { c.attnVariant = v })
}

func newConfig(opts []func(*config)) config {
	c := config{maxCached: DefaultMaxCachedBindGroups}
	for _, o := range opts {
		o(&c)
	}
	if c.maxCached < 1 {
		c.maxCached = DefaultMaxCachedBindGroups
	}
	return c
}

// ReportWork tells the encoder that the recording holds about ops more shader operations. A backend that limits the
// work of one submission (Metal) cuts the command buffer at a pass boundary once the reported work reaches the
// device's budget; elsewhere it records nothing. Reporting never changes results.
func ReportWork(enc *onegpu.Encoder, ops float64) {}

// SplitSubmission asks for the command buffer to be cut at this pass boundary where the backend splits long
// submissions; elsewhere it records nothing.
func SplitSubmission(enc *onegpu.Encoder) {}

func shapeErr(op, arg, msg string) error { return &onegpu.ShapeError{Op: op, Arg: arg, Msg: msg} }
