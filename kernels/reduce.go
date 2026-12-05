package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// ReduceOp is a reduction of [Reduce.Encode].
type ReduceOp uint8

// The reductions. Max and Min return one of the inputs and NaN when any input is NaN. L2 is sqrt of the sum of squares and
// LogSum the log of the sum. Float inputs accumulate in float32.
const (
	ReduceSum ReduceOp = iota
	ReduceMean
	ReduceMax
	ReduceMin
	ReduceProd
	ReduceL1
	ReduceL2
	ReduceSumSquare
	ReduceLogSum
)

// ArgOp is an arg reduction of [Reduce.EncodeArg].
type ArgOp uint8

// ArgMax and ArgMin return the index of the extreme value along an axis: the lowest index among equal values, and the
// first NaN, since NaN counts as the extreme value.
const (
	ArgMax ArgOp = iota
	ArgMin
)

// ScratchLength is the number of float32 elements of scratch a reduction can need: up to 128 outputs of up to 256
// partial results each. A call without caller scratch uses a buffer of this size the family keeps.
const ScratchLength = 128 * 256

// Reduce is the reduction family: Sum, Mean, Max, Min, Prod, L1, L2, SumSquare and LogSum over any set of axes, and
// ArgMax and ArgMin. The order of every sum is fixed by the shape alone, and a fixed tree joins the threads, so two runs give
// the same bits in both modes. Half and bfloat16 tensors need whole 32-bit words (see [PaddedLength]).
type Reduce struct {
	e    *engine
	mode Mode
	own  *onegpu.Buffer
}

// ReduceProblem describes one reduction: Op over Axes of X into Out.
type ReduceProblem struct {
	Op ReduceOp
	// Axes are in [-rank, rank), repeats are ignored, and none means every axis.
	Axes []int
	// X and Out are float32, float16 or bfloat16 of one type; Out holds the product of the kept dimensions.
	X   Tensor
	Out Span
	// Scratch is optional float32 space for partial results ([ScratchLength] elements always suffice; a Span with no
	// Buffer means the family keeps its own).
	Scratch Span
}

// NewReduce creates the family for a device. Both modes give the same bits.
func NewReduce(dev *onegpu.Device, mode Mode, opts ...Option) (*Reduce, error) {
	if mode > Deterministic {
		return nil, shapeErr("NewReduce", "mode", "unknown mode")
	}
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Reduce{e: e, mode: mode}, nil
}

// Mode returns the family's mode.
func (k *Reduce) Mode() Mode { return k.mode }

// Variant names the kernel variant in use: "shared", the workgroup-memory tree.
//
// The text is a diagnostic, not an API: its wording may change.
func (k *Reduce) Variant() string { return "shared" }

// Bindings returns the family's bind-group cache report.
func (k *Reduce) Bindings() Bindings { return k.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Reduce) ReleaseBindings() { k.e.releaseBindings() }

// Close releases the family's pipelines, bind groups and scratch buffer.
func (k *Reduce) Close() error {
	defer k.e.lock()()
	if k.own != nil {
		_ = k.own.Close()
		k.own = nil
	}
	return k.e.closeLocked()
}

func (k *Reduce) scratch(n int) (*onegpu.Buffer, error) {
	if k.own == nil {
		b, err := k.e.dev.NewBuffer(onegpu.BufferDesc{Size: ScratchLength * 4, Usage: onegpu.BufferStorage, Label: "kernels.reduce.scratch"})
		if err != nil {
			return nil, err
		}
		k.own = b
	}
	return k.own, nil
}

type run struct {
	dim, stride int
	reduced     bool
}

// Encode records p.Out = p.Op over p.Axes of p.X. Out has X's type and holds the product of the kept dimensions from
// Out.Offset.
func (k *Reduce) Encode(enc *onegpu.Encoder, prob ReduceProblem) error {
	const name = "Reduce"
	defer k.e.lock()()
	op, x, axes, out := prob.Op, prob.X, prob.Axes, prob.Out
	scratch := prob.Scratch.ptr()
	if op > ReduceLogSum {
		return shapeErr(name, "op", "unknown reduction")
	}
	if !x.Type.isFloat() || out.Type != x.Type {
		return shapeErr(name, "type", "x and the output must be float32, float16 or bfloat16 of one type")
	}
	rank := len(x.Shape)
	reduced := make([]bool, rank)
	for _, a := range axes {
		ax, ok := normAxis(a, rank)
		if !ok {
			return shapeErr(name, "axes", "axis "+itoa(a)+" is outside ["+itoa(-rank)+", "+itoa(rank)+")")
		}
		reduced[ax] = true
	}
	if len(axes) == 0 {
		for i := range reduced {
			reduced[i] = true
		}
	}
	if err := k.e.tensor(name, "x", x); err != nil {
		return err
	}
	in := rowMajorStrides(x.Shape)
	var runs []run
	outputs, rlen := 1, 1
	for i, d := range x.Shape {
		if reduced[i] {
			rlen *= d
		} else {
			outputs *= d
		}
		if d == 1 {
			continue
		}
		if n := len(runs); n > 0 && runs[n-1].reduced == reduced[i] && runs[n-1].stride == in[i]*d {
			runs[n-1].dim *= d
			runs[n-1].stride = in[i]
			continue
		}
		runs = append(runs, run{d, in[i], reduced[i]})
	}
	var kept, red []run
	for _, r := range runs {
		if r.reduced {
			red = append(red, r)
		} else {
			kept = append(kept, r)
		}
	}
	if len(kept) > 4 || len(red) > 4 {
		return shapeErr(name, "axes", "the axes leave "+itoa(len(kept))+" runs of kept and "+itoa(len(red))+" runs of reduced dimensions; the limit is 4 of each")
	}
	if err := k.e.span(name, "output", out, outputs); err != nil {
		return err
	}
	if err := outOverlap(name, out, outputs, x.Span(), x.Len(), false); err != nil {
		return err
	}
	if outputs == 0 {
		return nil
	}
	chunks, chunkLen := 1, rlen
	if outputs < 128 && rlen >= 16384 {
		chunks = min(256, rlen/4096)
		chunkLen = (rlen + chunks - 1) / chunks
	}
	var scratchBuf *onegpu.Buffer
	scoff := 0
	if chunks > 1 {
		need := outputs * chunks
		if scratch != nil {
			if scratch.Type != Float32 {
				return shapeErr(name, "scratch", "must hold float32 elements")
			}
			if err := k.e.span(name, "scratch", *scratch, need); err != nil {
				return err
			}
			if err := outOverlap(name, out, outputs, *scratch, need, false); err != nil {
				return err
			}
			scratchBuf, scoff = scratch.Buffer, scratch.Offset
		} else {
			b, err := k.scratch(need)
			if err != nil {
				return err
			}
			scratchBuf = b
		}
	}
	words := wordThreads(out, outputs)
	groups := words
	if chunks > 1 {
		groups = outputs * chunks
	}
	gx, gy, err := k.e.gridGroups(name, groups)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(uint32(op), uint32(x.Type), uint32(x.Offset), uint32(out.Offset), uint32(outputs), uint32(rlen), uint32(chunks), uint32(chunkLen), uint32(scoff), gx, 0, 0)
	pushRuns := func(rs []run) {
		for i := 0; i < 4; i++ {
			if i < len(rs) {
				w.u32(uint32(rs[i].dim))
			} else {
				w.u32(1)
			}
		}
		for i := 0; i < 4; i++ {
			if i < len(rs) {
				w.u32(uint32(rs[i].stride))
			} else {
				w.u32(0)
			}
		}
	}
	pushRuns(kept)
	pushRuns(red)
	// kdims, kstr, rdims, rstr are laid out as four arrays of four; pushRuns wrote dims then strides per list
	data := w.b
	p := scratchBuf
	if p == nil {
		p = out.Buffer
	}
	steps := []step{{entry: shaders.RdPartialRdPartial, bufs: [8]*onegpu.Buffer{x.Buffer, p, out.Buffer}, push: data, gx: gx, gy: gy}}
	if chunks > 1 {
		gx2, gy2, err := k.e.gridGroups(name, words)
		if err != nil {
			return err
		}
		d2 := append([]byte(nil), data...)
		putU32(d2, 9*4, gx2)
		steps = append(steps, step{entry: shaders.RdFinalRdFinal, bufs: [8]*onegpu.Buffer{nil, p, out.Buffer}, push: d2, gx: gx2, gy: gy2})
	}
	return k.e.record(enc, steps...)
}

func putU32(b []byte, at int, v uint32) {
	b[at], b[at+1], b[at+2], b[at+3] = byte(v), byte(v>>8), byte(v>>16), byte(v>>24)
}

// EncodeArg records out[i] = the index along axis of the extreme value of x (see [ArgOp]), as int64 elements: out holds
// the product of the other dimensions from out.Offset. The axis may not be empty.
func (k *Reduce) EncodeArg(enc *onegpu.Encoder, op ArgOp, x Tensor, axis int, out Span) error {
	const name = "ArgReduce"
	defer k.e.lock()()
	if op > ArgMin {
		return shapeErr(name, "op", "unknown reduction")
	}
	if !x.Type.isFloat() || out.Type != Int64 {
		return shapeErr(name, "type", "x must be float32, float16 or bfloat16 and the output int64")
	}
	ax, ok := normAxis(axis, len(x.Shape))
	if !ok {
		return shapeErr(name, "axis", "axis "+itoa(axis)+" is outside ["+itoa(-len(x.Shape))+", "+itoa(len(x.Shape))+")")
	}
	if err := k.e.tensor(name, "x", x); err != nil {
		return err
	}
	outer, inner := 1, 1
	for i, d := range x.Shape {
		if i < ax {
			outer *= d
		} else if i > ax {
			inner *= d
		}
	}
	n := x.Shape[ax]
	if n == 0 {
		return shapeErr(name, "x", "the axis is empty")
	}
	outputs := outer * inner
	if err := k.e.span(name, "output", out, outputs); err != nil {
		return err
	}
	if err := outOverlap(name, out, outputs, x.Span(), x.Len(), false); err != nil {
		return err
	}
	if outputs == 0 {
		return nil
	}
	gx, gy, err := k.e.gridGroups(name, outputs)
	if err != nil {
		return err
	}
	var w pushWriter
	isMax := uint32(0)
	if op == ArgMax {
		isMax = 1
	}
	w.u32(isMax, uint32(x.Type), uint32(x.Offset), uint32(out.Offset), uint32(outputs), uint32(n), uint32(inner), gx)
	return k.e.record(enc, step{entry: shaders.RdArgRdArg, bufs: [8]*onegpu.Buffer{x.Buffer, nil, out.Buffer}, push: w.b, gx: gx, gy: gy})
}
