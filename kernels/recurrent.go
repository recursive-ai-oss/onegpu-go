package kernels

import (
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// RecurrentCell is the kind of recurrent layer.
type RecurrentCell uint8

// The cells. Gate order in W, R and B is the operator's: i, o, f, c for CellLSTM and z, r, h for CellGRU.
const (
	CellRNN RecurrentCell = iota
	CellGRU
	CellLSTM
)

// String returns the ONNX operator name of the cell: "RNN", "GRU" or "LSTM".
func (c RecurrentCell) String() string {
	switch c {
	case CellRNN:
		return "RNN"
	case CellGRU:
		return "GRU"
	case CellLSTM:
		return "LSTM"
	}
	return "RecurrentCell(invalid)"
}

// Gates returns the number of gates: 1, 3 or 4.
func (c RecurrentCell) Gates() int {
	switch c {
	case CellGRU:
		return 3
	case CellLSTM:
		return 4
	}
	return 1
}

// RecurrentDirection is the direction a layer runs.
type RecurrentDirection uint8

// The directions. DirectionBidirectional uses the forward activations for direction 0 and the reverse ones for direction 1.
const (
	DirectionForward RecurrentDirection = iota
	DirectionReverse
	DirectionBidirectional
)

// Directions returns 2 for [DirectionBidirectional], else 1.
func (d RecurrentDirection) Directions() int {
	if d == DirectionBidirectional {
		return 2
	}
	return 1
}

// ActivationKind names an activation of the operator set; Alpha and Beta of a [RecurrentActivation] parametrise some.
type ActivationKind uint8

// The activations, as the ONNX operators define them.
const (
	ActSigmoid         ActivationKind = iota // 1 / (1 + exp(-x))
	ActTanh                                  // tanh(x)
	ActRelu                                  // max(x, 0); NaN stays NaN
	ActAffine                                // alpha x + beta
	ActLeakyRelu                             // x < 0 ? alpha x : x
	ActThresholdedRelu                       // x > alpha ? x : 0
	ActScaledTanh                            // alpha tanh(beta x)
	ActHardSigmoid                           // min(1, max(0, alpha x + beta))
	ActElu                                   // x >= 0 ? x : alpha (exp(x) - 1)
	ActSoftsign                              // x / (1 + |x|)
	ActSoftplus                              // log(1 + exp(x))
)

// RecurrentActivation is one activation with its parameters (already resolved from the operator's activation_alpha
// and activation_beta by the caller; kinds that use neither ignore them).
type RecurrentActivation struct {
	Kind        ActivationKind
	Alpha, Beta float32
}

// The activations without parameters, ready to use.
var (
	SigmoidActivation = RecurrentActivation{Kind: ActSigmoid}
	TanhActivation    = RecurrentActivation{Kind: ActTanh}
	ReluActivation    = RecurrentActivation{Kind: ActRelu}
)

// DefaultActivations returns the operator's default activations of a cell: Sigmoid, Tanh, Tanh for LSTM and GRU,
// Tanh for RNN (three entries, the unused ones Tanh).
func DefaultActivations(c RecurrentCell) []RecurrentActivation {
	if c == CellRNN {
		return []RecurrentActivation{TanhActivation, TanhActivation, TanhActivation}
	}
	return []RecurrentActivation{SigmoidActivation, TanhActivation, TanhActivation}
}

// RecurrentProblem describes one layer.
type RecurrentProblem struct {
	Cell                   RecurrentCell
	Seq, Batch, Input, Hid int
	Direction              RecurrentDirection
	// BatchFirst selects layout 1: X is [batch, seq, input], Y is [batch, seq, dirs, hidden], the states
	// [batch, dirs, hidden]. The default (layout 0) is [seq, batch, input], [seq, dirs, batch, hidden] and
	// [dirs, batch, hidden].
	BatchFirst bool
	// Clip clamps every gate's pre-activation to [-Clip, Clip] when positive; negative is an error.
	Clip float32
	// InputForget couples the forget gate, f = 1 - i (LSTM only).
	InputForget bool
	// LinearBeforeReset applies the reset gate after the recurrent product (GRU only).
	LinearBeforeReset bool
	// MaxLength, when positive and sequence lengths are given, bounds them from above and shortens the loop.
	MaxLength int
	// Activations are the three activations of the forward direction (f, g, h of the operator) and
	// ReverseActivations those of the reverse direction of a bidirectional layer; nil means the defaults, and for
	// ReverseActivations the forward ones. Otherwise exactly three.
	Activations, ReverseActivations []RecurrentActivation
}

// Dirs returns the number of directions.
func (p RecurrentProblem) Dirs() int { return p.Direction.Directions() }

// RecurrentOperands are the operands of one layer. Spans hold the element type of X (float32 or float16) except
// SequenceLens (int32) and the scratch spans (float32); a nil Buffer means the operand is absent. W is
// [dirs, gates*hidden, input], R [dirs, gates*hidden, hidden], B [dirs, 2*gates*hidden] (Wb then Rb), P
// [dirs, 3*hidden] (LSTM peepholes i, o, f). Outputs that are absent are not written. XwScratch (at least
// [Recurrent.XwLength] elements) and StateScratch ([Recurrent.StateLength]) are optional; absent ones are kept by the
// family.
type RecurrentOperands struct {
	X, W, R, B, SequenceLens, InitialH, InitialC, P Span
	Y, YH, YC                                       Span
	XwScratch, StateScratch                         Span
}

// Recurrent runs ONNX RNN, GRU and LSTM layers. The input projection of every step and direction is one batched
// [Gemm]; then one pass per step (two for a GRU without LinearBeforeReset) runs the recurrence: eight lanes sum each
// recurrent product in increasing index order and a fixed tree joins them, and the gate arithmetic follows the
// operator's order, so Fast and Deterministic give the same bits, a run equals the next on one device, and nothing
// depends on the subgroup size. Hidden state and sums are float32 whatever the element type; Y, Y_h and Y_c round to
// it. The semantics settle what the operator leaves open: a row of length 0 has Y_h = Y_c = 0, Y is zero past a row's
// length, Seq = 0 leaves the initial states.
type Recurrent struct {
	e     *engine
	mode  Mode
	gemms map[Type]*Gemm
	last  *Gemm
	xw    *onegpu.Buffer
	xwLn  int
	st    *onegpu.Buffer
	stLn  int
	old   []*onegpu.Buffer
	dummy *onegpu.Buffer
}

// NewRecurrent creates the family. mode selects the mode of the input projection ([Gemm]); [WithoutMatrixHardware]
// reaches it. The recurrence itself is the same in both modes.
func NewRecurrent(dev *onegpu.Device, mode Mode, opts ...Option) (*Recurrent, error) {
	if mode > Deterministic {
		return nil, shapeErr("NewRecurrent", "mode", "unknown mode")
	}
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Recurrent{e: e, mode: mode, gemms: map[Type]*Gemm{}}, nil
}

// Mode returns the family's mode.
func (r *Recurrent) Mode() Mode { return r.mode }

// ProjectionVariant names the [Gemm] variant the input projection used on the last call, or "" before the first.
//
// The text is a diagnostic, not an API: its wording may change.
func (r *Recurrent) ProjectionVariant() string {
	if r.last == nil {
		return ""
	}
	return r.last.Variant()
}

// XwLength returns the number of float32 elements the input projection of p needs: dirs * seq * batch * gates * hidden.
func (r *Recurrent) XwLength(p RecurrentProblem) int {
	return p.Dirs() * p.Seq * p.Batch * p.Cell.Gates() * p.Hid
}

// StateLength returns the number of float32 elements the state of p needs: (5 + seq) * dirs * batch * hidden.
func (r *Recurrent) StateLength(p RecurrentProblem) int {
	return (5 + p.Seq) * p.Dirs() * p.Batch * p.Hid
}

// Bindings returns the family's bind-group cache report; it includes the input projection's.
func (r *Recurrent) Bindings() Bindings { return Bindings{r.e} }

// BindGroupsCreated returns how many bind groups the family and its projections built.
func (r *Recurrent) BindGroupsCreated() int {
	defer r.e.lock()()
	n := r.e.created
	for _, g := range r.gemms {
		n += g.Bindings().Created()
	}
	return n
}

// ReleaseBindings drops the cached bind groups now (the projection's too); the pipelines stay.
func (r *Recurrent) ReleaseBindings() {
	defer r.e.lock()()
	r.e.dropGroups()
	for _, g := range r.gemms {
		g.ReleaseBindings()
	}
}

// Close releases the family's pipelines, bind groups and scratch buffers.
func (r *Recurrent) Close() error {
	defer r.e.lock()()
	err := r.e.closeLocked()
	for _, g := range r.gemms {
		_ = g.Close()
	}
	r.gemms = map[Type]*Gemm{}
	for _, b := range append(r.old, r.xw, r.st, r.dummy) {
		if b != nil {
			_ = b.Close()
		}
	}
	r.old, r.xw, r.st, r.dummy = nil, nil, nil, nil
	return err
}

func (r *Recurrent) scratch(cur **onegpu.Buffer, curLen *int, n int, label string) (*onegpu.Buffer, error) {
	if *cur != nil && *curLen >= n {
		return *cur, nil
	}
	n = max(n, *curLen*2, 4)
	b, err := r.e.dev.NewBuffer(onegpu.BufferDesc{Size: uint64(n) * 4, Usage: onegpu.DefaultComputeUsage, Label: label})
	if err != nil {
		return nil, err
	}
	if *cur != nil {
		r.old = append(r.old, *cur)
	}
	*cur, *curLen = b, n
	return b, nil
}

func rangesOverlap(a Span, an int, b Span, bn int) bool {
	if a.Buffer != b.Buffer || an == 0 || bn == 0 {
		return false
	}
	as, bs := uint64(a.Type.Size()), uint64(b.Type.Size())
	a0, a1 := uint64(a.Offset)*as, uint64(a.Offset+an)*as
	b0, b1 := uint64(b.Offset)*bs, uint64(b.Offset+bn)*bs
	return a0 < b1 && b0 < a1
}

func packActivations(fwd, rev []RecurrentActivation) (kinds uint32, alpha, beta [6]float32) {
	for i := 0; i < 3; i++ {
		kinds |= uint32(fwd[i].Kind) << (4 * i)
		kinds |= uint32(rev[i].Kind) << (4 * (i + 3))
		alpha[i], beta[i] = fwd[i].Alpha, fwd[i].Beta
		alpha[i+3], beta[i+3] = rev[i].Alpha, rev[i].Beta
	}
	return
}

// Encode records the layer into enc. Every size, offset and operand is checked before anything is recorded; a bad one
// is a [*onegpu.ShapeError] whose operation is the cell's name ("LSTM", "GRU" or "RNN"). Seq or Batch of 0 records
// nothing except, for Seq 0, the writes of Y_h and Y_c (the initial states or zeros).
func (r *Recurrent) Encode(enc *onegpu.Encoder, p RecurrentProblem, ops RecurrentOperands) error {
	name := p.Cell.String()
	defer r.e.lock()()
	if p.Cell > CellLSTM {
		return shapeErr("Recurrent", "Cell", "unknown cell")
	}
	if p.Direction > DirectionBidirectional {
		return shapeErr(name, "Direction", "unknown direction")
	}
	if p.Seq < 0 || p.Batch < 0 {
		return shapeErr(name, "problem", "Seq and Batch must not be negative")
	}
	if p.Input < 1 {
		return shapeErr(name, "Input", "must be at least 1")
	}
	if p.Hid < 1 {
		return shapeErr(name, "Hidden", "must be at least 1")
	}
	if p.Clip < 0 || p.Clip != p.Clip {
		return shapeErr(name, "Clip", "must not be negative or NaN")
	}
	if p.MaxLength < 0 {
		return shapeErr(name, "MaxLength", "must not be negative")
	}
	if p.InputForget && p.Cell != CellLSTM {
		return shapeErr(name, "InputForget", "exists only for an LSTM")
	}
	if p.LinearBeforeReset && p.Cell != CellGRU {
		return shapeErr(name, "LinearBeforeReset", "exists only for a GRU")
	}
	if p.Cell != CellLSTM {
		if ops.P.Buffer != nil {
			return shapeErr(name, "P", "peepholes exist only for an LSTM")
		}
		if ops.InitialC.Buffer != nil {
			return shapeErr(name, "InitialC", "exists only for an LSTM")
		}
		if ops.YC.Buffer != nil {
			return shapeErr(name, "YC", "exists only for an LSTM")
		}
	}
	fwd, rev := p.Activations, p.ReverseActivations
	if fwd == nil {
		fwd = DefaultActivations(p.Cell)
	}
	if rev == nil {
		rev = fwd
	}
	if len(fwd) != 3 || len(rev) != 3 {
		return shapeErr(name, "Activations", "need exactly three activations (f, g, h)")
	}
	for _, a := range append(append([]RecurrentActivation(nil), fwd...), rev...) {
		if a.Kind > ActSoftplus {
			return shapeErr(name, "Activations", "unknown activation kind")
		}
	}
	if ops.X.Buffer == nil || ops.W.Buffer == nil || ops.R.Buffer == nil {
		return shapeErr(name, "operands", "X, W and R are required")
	}
	et := ops.X.Type
	if et != Float32 && et != Float16 {
		return shapeErr(name, "X", "the element type must be float32 or float16")
	}
	dirs, g, hid := p.Dirs(), p.Cell.Gates(), p.Hid
	big := func(v ...int) (int, bool) {
		n := int64(1)
		for _, x := range v {
			n *= int64(x)
			if n > math.MaxInt32 {
				return 0, false
			}
		}
		return int(n), true
	}
	type opnd struct {
		arg string
		s   Span
		t   Type
		n   int
	}
	counts := map[string][]int{
		"X": {p.Seq, p.Batch, p.Input}, "W": {dirs, g, hid, p.Input}, "R": {dirs, g, hid, hid}, "B": {dirs, 2, g, hid},
		"InitialH": {dirs, p.Batch, hid}, "InitialC": {dirs, p.Batch, hid}, "P": {dirs, 3, hid},
		"Y": {p.Seq, dirs, p.Batch, hid}, "YH": {dirs, p.Batch, hid}, "YC": {dirs, p.Batch, hid},
	}
	var list []opnd
	for _, o := range []struct {
		arg string
		s   Span
	}{{"X", ops.X}, {"W", ops.W}, {"R", ops.R}, {"B", ops.B}, {"InitialH", ops.InitialH}, {"InitialC", ops.InitialC}, {"P", ops.P}, {"Y", ops.Y}, {"YH", ops.YH}, {"YC", ops.YC}} {
		if o.s.Buffer == nil {
			continue
		}
		n, ok := big(counts[o.arg]...)
		if !ok {
			return shapeErr(name, o.arg, "too many elements")
		}
		if o.s.Type != et {
			return shapeErr(name, o.arg, "the element type must be that of X ("+et.String()+")")
		}
		list = append(list, opnd{o.arg, o.s, et, n})
	}
	hasLens := ops.SequenceLens.Buffer != nil
	if hasLens {
		if ops.SequenceLens.Type != Int32 {
			return shapeErr(name, "SequenceLens", "must hold int32 elements")
		}
		list = append(list, opnd{"SequenceLens", ops.SequenceLens, Int32, p.Batch})
	}
	for _, o := range list {
		if err := r.e.span(name, o.arg, o.s, o.n); err != nil {
			return err
		}
	}
	for _, out := range list {
		if out.arg != "Y" && out.arg != "YH" && out.arg != "YC" {
			continue
		}
		for _, other := range list {
			if other.arg == out.arg {
				continue
			}
			if rangesOverlap(out.s, out.n, other.s, other.n) {
				return shapeErr(name, out.arg, "overlaps "+other.arg+" in the same buffer")
			}
		}
	}
	xwLen, stLen := r.XwLength(p), r.StateLength(p)
	if int64(xwLen) != int64(dirs)*int64(p.Seq)*int64(p.Batch)*int64(g)*int64(hid) || int64(stLen) != int64(5+p.Seq)*int64(dirs)*int64(p.Batch)*int64(hid) ||
		int64(xwLen) > math.MaxInt32/2 || int64(stLen) > math.MaxInt32/2 {
		return shapeErr(name, "problem", "the layer's scratch needs more than 2^30 elements")
	}
	for _, s := range []struct {
		arg string
		sp  Span
		n   int
	}{{"XwScratch", ops.XwScratch, xwLen}, {"StateScratch", ops.StateScratch, stLen}} {
		if s.sp.Buffer == nil {
			continue
		}
		if s.sp.Type != Float32 {
			return shapeErr(name, s.arg, "must hold float32 elements")
		}
		if err := r.e.span(name, s.arg, s.sp, s.n); err != nil {
			return err
		}
	}
	if p.Batch == 0 {
		return nil
	}

	// ---- scratch ----
	var err error
	xw, st := ops.XwScratch, ops.StateScratch
	if p.Seq > 0 && xw.Buffer == nil {
		b, err := r.scratch(&r.xw, &r.xwLn, xwLen, "recurrent.xw")
		if err != nil {
			return err
		}
		xw = Span{b, Float32, 0}
	}
	if st.Buffer == nil {
		b, err := r.scratch(&r.st, &r.stLn, stLen, "recurrent.state")
		if err != nil {
			return err
		}
		st = Span{b, Float32, 0}
	}
	if r.dummy == nil {
		if r.dummy, err = r.e.dev.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage, Label: "recurrent.unused"}); err != nil {
			return err
		}
	}
	pick := func(b *onegpu.Buffer) *onegpu.Buffer {
		if b == nil {
			return r.dummy
		}
		return b
	}
	if xw.Buffer == nil {
		xw = Span{r.dummy, Float32, 0}
	}

	// ---- the input projection: Xw[d] = X * W[d]^T ----
	if p.Seq > 0 {
		gm, ok := r.gemms[et]
		if !ok {
			var opts []GemmOption
			if r.e.cfg.noMatrixHW {
				opts = append(opts, WithoutMatrixHardware())
			}
			opts = append(opts, WithMaxCachedBindGroups(r.e.cfg.maxCached))
			if r.e.dev.Backend() == "metal" && et == Float32 {
				// Fast and Deterministic must give the same bits for a layer, and Deterministic projects with the
				// portable tile; Metal's float32 matrix kernel sums in another order, so the projection skips it.
				opts = append(opts, WithoutMatrixHardware())
			}
			if gm, err = NewGemm(r.e.dev, r.mode, et, opts...); err != nil {
				return err
			}
			r.gemms[et] = gm
		}
		r.last = gm
		m := p.Seq * p.Batch
		gp := GemmProblem{M: m, N: g * hid, K: p.Input, Batch: dirs, TransposeB: true, Alpha: 1,
			StrideA: 0, StrideB: g * hid * p.Input, StrideC: m * g * hid}
		if err := gm.Encode(enc, gp, ops.X, ops.W, xw, GemmEpilogue{}); err != nil {
			return err
		}
	}

	// ---- the recurrence ----
	steps := p.Seq
	if hasLens && p.MaxLength > 0 {
		steps = min(steps, p.MaxLength)
	}
	var flags uint32 = uint32(p.Cell)
	if p.LinearBeforeReset {
		flags |= 4
	}
	if p.InputForget {
		flags |= 8
	}
	if ops.B.Buffer != nil {
		flags |= 16
	}
	if ops.P.Buffer != nil {
		flags |= 32
	}
	if hasLens {
		flags |= 64
	}
	if p.BatchFirst {
		flags |= 128
	}
	flags |= elemCode(et) << 8
	if p.Direction == DirectionBidirectional {
		flags |= 1024
	}
	if p.Direction == DirectionReverse {
		flags |= 2048
	}
	kinds, al, be := packActivations(fwd, rev)
	bufs := [8]*onegpu.Buffer{ops.R.Buffer, pick(ops.B.Buffer), pick(ops.P.Buffer), pick(ops.SequenceLens.Buffer), xw.Buffer, st.Buffer}
	var all []step

	// state setup
	{
		unit := dirs * p.Batch * hid
		gx, gy, err := r.e.grid(name, unit)
		if err != nil {
			return err
		}
		var f uint32 = elemCode(et) << 8
		if ops.InitialH.Buffer != nil {
			f |= 1
		}
		if ops.InitialC.Buffer != nil {
			f |= 2
		}
		if p.BatchFirst {
			f |= 4
		}
		var w pushWriter
		w.u32(f, uint32(dirs), uint32(p.Batch), uint32(hid), uint32(ops.InitialH.Offset), uint32(ops.InitialC.Offset), uint32(st.Offset), gx)
		all = append(all, step{entry: shaders.RcInitRcInit, bufs: [8]*onegpu.Buffer{pick(ops.InitialH.Buffer), pick(ops.InitialC.Buffer), nil, nil, nil, st.Buffer}, push: w.b, gx: gx, gy: gy})
	}
	stepPush := func(s int, phase uint32, gates int) (step, error) {
		upw := 32 / gates
		groups := dirs * ((hid + upw - 1) / upw) * ((p.Batch + 7) / 8)
		gx, gy, err := r.e.gridGroups(name, groups)
		if err != nil {
			return step{}, err
		}
		var w pushWriter
		w.u32(flags|phase<<12, uint32(p.Seq), uint32(p.Batch), uint32(hid), uint32(s))
		w.f32(p.Clip)
		w.u32(kinds)
		for _, v := range al {
			w.f32(v)
		}
		for _, v := range be {
			w.f32(v)
		}
		w.u32(uint32(ops.R.Offset), uint32(ops.B.Offset), uint32(ops.P.Offset), uint32(ops.SequenceLens.Offset), uint32(xw.Offset), uint32(st.Offset), gx)
		entry := shaders.RcStepRcStep
		if be := r.e.dev.Backend(); be == "metal" || be == "vulkan" {
			// Four consecutive k per lane turn: the lanes of a row read contiguous 16-byte words, which the driver
			// compilers pipeline; the order is as fixed as the portable kernel's, and both modes use it.
			entry = shaders.CoopmRcStepRcStep
			if p.Batch == 1 && et == Float32 && hid%4 == 0 {
				// One batch row: every load of a block of eight turns is issued before the first product.
				entry = shaders.CoopmRcStep1RcStep
			}
		}
		return step{entry: entry, bufs: bufs, push: w.b, gx: gx, gy: gy}, nil
	}
	for s := 0; s < steps; s++ {
		if p.Cell == CellGRU && !p.LinearBeforeReset {
			s1, err := stepPush(s, 1, 2)
			if err != nil {
				return err
			}
			s2, err := stepPush(s, 2, 1)
			if err != nil {
				return err
			}
			all = append(all, s1, s2)
			continue
		}
		s1, err := stepPush(s, 0, g)
		if err != nil {
			return err
		}
		all = append(all, s1)
	}

	// outputs
	outStep := func(entry int, out Span, total int, which uint32) error {
		if out.Buffer == nil || total == 0 {
			return nil
		}
		gx, gy, err := r.e.grid(name, total)
		if err != nil {
			return err
		}
		var f uint32 = elemCode(et)<<8 | which<<12
		if hasLens {
			f |= 1
		}
		if p.BatchFirst {
			f |= 2
		}
		if p.Direction == DirectionBidirectional {
			f |= 4
		}
		if p.Direction == DirectionReverse {
			f |= 8
		}
		var w pushWriter
		w.u32(f, uint32(p.Seq), uint32(p.Batch), uint32(hid), uint32(steps), uint32(ops.SequenceLens.Offset), uint32(out.Offset), uint32(st.Offset), gx)
		e := shaders.RcOutRcOutY
		if entry == 1 {
			e = shaders.RcOutRcOutS
		}
		all = append(all, step{entry: e, bufs: [8]*onegpu.Buffer{nil, nil, nil, pick(ops.SequenceLens.Buffer), nil, st.Buffer, out.Buffer}, push: w.b, gx: gx, gy: gy})
		return nil
	}
	if err := outStep(0, ops.Y, p.Seq*dirs*p.Batch*hid, 0); err != nil {
		return err
	}
	if err := outStep(1, ops.YH, dirs*p.Batch*hid, 0); err != nil {
		return err
	}
	if err := outStep(1, ops.YC, dirs*p.Batch*hid, 1); err != nil {
		return err
	}
	return r.e.record(enc, all...)
}

func elemCode(t Type) uint32 {
	if t == Float16 {
		return 1
	}
	return 0
}
