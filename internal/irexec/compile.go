package irexec

import (
	"errors"
	"fmt"

	"recursiveai.org/go/oneshader/ir"
)

// ErrUnsupported is matched (errors.Is) by the error Compile returns for IR it cannot run.
var ErrUnsupported = errors.New("irexec: unsupported")

type unsupportedError struct{ what string }

func (e *unsupportedError) Error() string   { return "irexec: unsupported: " + e.what }
func (e *unsupportedError) Is(t error) bool { return t == ErrUnsupported }

// Unsupported returns what the program cannot run, for an error that matches ErrUnsupported; "" for other errors.
func Unsupported(err error) string {
	var u *unsupportedError
	if errors.As(err, &u) {
		return u.what
	}
	return ""
}

func unsup(f string, a ...any) error { return &unsupportedError{fmt.Sprintf(f, a...)} }

// Limits bound what Compile accepts, so a hostile module cannot make it allocate without bound.
type Limits struct {
	MaxInsts int // instructions over all functions
	MaxSlots int // value slots in one frame, and leaf scalars of one type
	// MaxInvocations bounds the workgroup size (x*y*z) and MaxResources the descriptors of all bindings.
	MaxInvocations, MaxResources int
}

// DefaultLimits are used when a Limits field is zero.
var DefaultLimits = Limits{MaxInsts: 1 << 20, MaxSlots: 1 << 16, MaxInvocations: 1 << 14, MaxResources: 1 << 12}

// Region kinds of a pointer value.
const (
	rFunc    = 0
	rPriv    = 1
	rShared  = 2
	rInput   = 3
	rRes     = 4
	rPush    = 5
	rOutput  = 6
	rInvalid = 15

	ptrKindShift = 60
	ptrResShift  = 40
	ptrOffMask   = 1<<40 - 1
	ptrResMask   = 1<<20 - 1
)

func mkPtr(kind uint64, res, off int64) uint64 {
	if off < 0 || off > ptrOffMask || res < 0 || res > ptrResMask {
		return rInvalid << ptrKindShift
	}
	return kind<<ptrKindShift | uint64(res)<<ptrResShift | uint64(off)
}

type xop uint8

const (
	xNop xop = iota
	xBin
	xUn
	xTern
	xSelect
	xAny
	xAll
	xConv
	xBitcast
	xCopy
	xSplat
	xExtractDyn
	xInsertDyn
	xMatMul
	xDot
	xVec
	xLoad
	xStore
	xChain
	xAlloca
	xAtomic
	xAtomicCmp
	xAtomicLoad
	xAtomicStore
	xBarrier
	xWave
	xBufLen
	xCall
	xRet
	xBr
	xCondBr
	xSwitch
	xEnd
	xPack
	xUnpack
	xDot4
	xTex
	xDeriv
	xKill
)

type move struct{ dst, src, n int32 }

type edge struct {
	pc    int32
	moves []move
	blk   *ir.Block
}

type leaf struct {
	slot int32
	off  int32
	k    kind
}

type chainStep struct {
	dyn     int32 // operand slot of a dynamic index, -1 for none
	k       kind  // kind of the dynamic index
	slotMul int64
	byteMul int64
	resMul  int64
}

type memAcc struct {
	byteSpace bool
	n         int32 // slots of the plain pointee
	leaves    []leaf
	// Access chain.
	steps              []chainStep
	slot0, byte0, res0 int64
	last               int64 // BufferLength: byte offset of the runtime array's first element
	stride             int64
	atomicWidth        int
	space              ir.Space
}

type inst struct {
	op           xop
	k            kind
	n            int32
	dst, a, b, c int32
	sa, sb, sc   int32
	f1           func(uint64) uint64
	f2           func(uint64, uint64) uint64
	f3           func(uint64, uint64, uint64) uint64
	sub          uint8
	imm          int64
	list         []int32
	mem          *memAcc
	e            [2]*edge
	cases        []int64
	caseEdges    []*edge
	fn           *fn
	args         []move
	pos          ir.Pos
	dims         [3]int32
	tex          *texInfo
}

type fn struct {
	name     string
	code     []inst
	consts   []uint64 // the first len(consts) slots of every frame
	nregs    int
	fslots   int
	paramOff []int32
	retN     int32
	ir       *ir.Func
	done     bool
}

// ResourceInfo describes one binding of the program: Count consecutive descriptors at (Set, Binding).
type ResourceInfo struct {
	Name         string
	Set, Binding uint32
	Count        uint32
	Writable     bool
	Uniform      bool
	// Kind says whether the descriptors are buffers, images or samplers; Image describes an image, Compare a sampler.
	Kind    ResKind
	Image   ImageInfo
	Compare bool
}

type builtinInit struct {
	off, n int
	b      ir.BuiltIn
}

// Program is a compiled compute entry point. It is immutable and safe for concurrent use.
type Program struct {
	entry     *fn
	funcs     map[*ir.Func]*fn
	wg        [3]uint32
	resources []ResourceInfo
	resBase   map[*ir.Global]int
	pmemInit  []uint64
	imemN     int
	smemN     int
	builtins  []builtinInit
	// WorkgroupMemoryBytes is the declared size of the workgroup variables, at four bytes per scalar.
	workgroupBytes int
	usesWave       bool
	// Graphics entry points: the stage, the stage variables and the slots of the output memory.
	stage ir.Stage
	omemN int
	ioIn  []IO
	ioOut []IO
}

// Workgroup returns the workgroup size of the entry point.
func (p *Program) Workgroup() [3]uint32 { return p.wg }

// Resources lists the bindings the entry point uses, itself or through the functions it calls, in module order.
func (p *Program) Resources() []ResourceInfo { return p.resources }

// WorkgroupMemoryBytes returns the declared workgroup memory in bytes.
func (p *Program) WorkgroupMemoryBytes() int { return p.workgroupBytes }

type compiler struct {
	stage  ir.Stage
	p      *Program
	mod    *ir.Module
	lim    Limits
	insts  int
	slotsC map[*ir.Type]int
	gptr   map[*ir.Global]uint64
}

// Compile builds the program for the compute entry point named entry.
//
// Errors: *DecodeError-free by construction (the module is verified by the decoder); an error matching ErrUnsupported
// names the first construct the interpreter does not run (textures, derivatives, cooperative matrices, bfloat16,
// 64-bit atomics, counters, matrix inverse and determinant).
func Compile(mod *ir.Module, entry string, lim Limits) (*Program, error) {
	return compileEntry(mod, entry, ir.StageCompute, lim)
}

func compileEntry(mod *ir.Module, entry string, stage ir.Stage, lim Limits) (*Program, error) {
	if lim.MaxInsts == 0 {
		lim.MaxInsts = DefaultLimits.MaxInsts
	}
	if lim.MaxSlots == 0 {
		lim.MaxSlots = DefaultLimits.MaxSlots
	}
	if lim.MaxInvocations == 0 {
		lim.MaxInvocations = DefaultLimits.MaxInvocations
	}
	if lim.MaxResources == 0 {
		lim.MaxResources = DefaultLimits.MaxResources
	}
	var ep *ir.EntryPoint
	for _, e := range mod.Entries {
		if e.Name == entry && e.Stage == stage {
			ep = e
			break
		}
	}
	if ep == nil {
		return nil, fmt.Errorf("irexec: the module has no %s entry point %q", stage, entry)
	}
	c := &compiler{stage: stage, p: &Program{funcs: map[*ir.Func]*fn{}, resBase: map[*ir.Global]int{}, stage: stage}, mod: mod, lim: lim, slotsC: map[*ir.Type]int{}, gptr: map[*ir.Global]uint64{}}
	p := c.p
	for i := 0; i < 3 && stage == ir.StageCompute; i++ {
		w := ep.WorkgroupSize[i]
		if w < 1 {
			w = 1
		}
		if w > lim.MaxInvocations {
			return nil, unsup("a workgroup of %d invocations on one axis (limit %d)", w, lim.MaxInvocations)
		}
		p.wg[i] = uint32(w)
	}
	if n := uint64(p.wg[0]) * uint64(p.wg[1]) * uint64(p.wg[2]); stage == ir.StageCompute && n > uint64(lim.MaxInvocations) {
		return nil, unsup("a workgroup of %d invocations (limit %d)", n, lim.MaxInvocations)
	}
	if err := c.layoutGlobals(usedGlobals(ep.Func)); err != nil {
		return nil, err
	}
	f, err := c.compileFunc(ep.Func)
	if err != nil {
		return nil, err
	}
	p.entry = f
	return p, nil
}

// layoutImage assigns descriptors to an image or sampler global, or an array of them.
func (c *compiler) layoutImage(g *ir.Global) error {
	p := c.p
	pt := g.Pointee
	count := 1
	if pt.Kind == ir.KArray {
		count = pt.N
		if count == 0 {
			return unsup("unbounded descriptor array %s", g.Name)
		}
		pt = pt.Elem
	}
	if g.Set < 0 || g.Binding < 0 {
		return unsup("texture or sampler %s without a binding", g.Name)
	}
	base := 0
	for _, r := range p.resources {
		base += int(r.Count)
	}
	if base+count > c.lim.MaxResources {
		return unsup("more than %d descriptors", c.lim.MaxResources)
	}
	ri := ResourceInfo{Name: g.Name, Set: uint32(g.Set), Binding: uint32(g.Binding), Count: uint32(count)}
	switch pt.Kind {
	case ir.KImage:
		ri.Kind = ResImage
		ri.Image = ImageInfo{Dim: pt.Dim, Arrayed: pt.Arrayed, MS: pt.MS, Storage: pt.Storage, Depth: pt.Depth}
		ri.Writable = pt.Storage && !g.NonWritable
	case ir.KSampler:
		ri.Kind = ResSampler
		ri.Compare = pt.Compare
	default:
		return unsup("resource of type %s", pt)
	}
	p.resBase[g] = base
	p.resources = append(p.resources, ri)
	c.gptr[g] = mkPtr(rRes, int64(base), 0)
	return nil
}

// slots returns the number of 64-bit slots a value of type t takes.
func (c *compiler) slots(t *ir.Type) (int, error) {
	if n, ok := c.slotsC[t]; ok {
		return n, nil
	}
	var n int
	switch t.Kind {
	case ir.KVoid:
		n = 0
	case ir.KBool, ir.KInt, ir.KFloat:
		if _, ok := kindOf(t); !ok {
			return 0, unsup("scalar type %s", t)
		}
		n = 1
	case ir.KVector:
		if _, ok := kindOf(t); !ok {
			return 0, unsup("vector type %s", t)
		}
		n = t.N
	case ir.KMatrix:
		if _, ok := kindOf(t); !ok {
			return 0, unsup("matrix type %s", t)
		}
		n = t.Rows * t.Cols
	case ir.KArray:
		e, err := c.slots(t.Elem)
		if err != nil {
			return 0, err
		}
		n = e * t.N
	case ir.KStruct:
		for _, f := range t.Fields {
			e, err := c.slots(f.Type)
			if err != nil {
				return 0, err
			}
			n += e
		}
	case ir.KPointer:
		n = 1
	default:
		return 0, unsup("type %s", t)
	}
	if n > c.lim.MaxSlots || n < 0 {
		return 0, unsup("a value of %d scalars (limit %d)", n, c.lim.MaxSlots)
	}
	c.slotsC[t] = n
	return n, nil
}

func (c *compiler) mustSlots(t *ir.Type) int {
	n, _ := c.slots(t)
	return n
}

// usedGlobals returns the globals that entry, or a function it calls, names in an operand. A module holds every
// entry point of one compilation, so the other variables belong to other entry points and are no part of this one's
// interface or bindings. The SPIR-V a GPU backend gets declares the same set.
func usedGlobals(entry *ir.Func) map[*ir.Global]bool {
	used := map[*ir.Global]bool{}
	seen := map[*ir.Func]bool{entry: true}
	for todo := []*ir.Func{entry}; len(todo) > 0; {
		f := todo[len(todo)-1]
		todo = todo[:len(todo)-1]
		for _, b := range f.Blocks {
			for _, in := range b.Insts {
				if in.Op == ir.OpCall && !seen[in.Callee] {
					seen[in.Callee] = true
					todo = append(todo, in.Callee)
				}
				for _, a := range in.Args {
					if g, ok := a.(*ir.Global); ok {
						used[g] = true
					}
				}
			}
		}
	}
	return used
}

// layoutGlobals assigns resources, workgroup, private and input memory to the used globals and builds the pointer
// constant of each.
func (c *compiler) layoutGlobals(used map[*ir.Global]bool) error {
	p := c.p
	var shared, priv, in, out int
	for _, g := range c.mod.Globals {
		if !used[g] {
			continue
		}
		pt := g.Pointee
		switch g.Space {
		case ir.SpaceStorage, ir.SpaceUniform:
			if g.Counter {
				return unsup("append/consume buffer counters")
			}
			if g.Set < 0 || g.Binding < 0 {
				return unsup("buffer %s without a binding", g.Name)
			}
			count := 1
			if pt.Kind == ir.KArray {
				count = pt.N
				if count == 0 {
					return unsup("unbounded descriptor array %s", g.Name)
				}
			}
			base := 0
			for _, r := range p.resources {
				base += int(r.Count)
			}
			if base+count > c.lim.MaxResources {
				return unsup("more than %d descriptors", c.lim.MaxResources)
			}
			p.resBase[g] = base
			p.resources = append(p.resources, ResourceInfo{Name: g.Name, Set: uint32(g.Set), Binding: uint32(g.Binding), Count: uint32(count),
				Writable: g.Space == ir.SpaceStorage && !g.NonWritable, Uniform: g.Space == ir.SpaceUniform})
			c.gptr[g] = mkPtr(rRes, int64(base), 0)
		case ir.SpacePushConstant:
			c.gptr[g] = mkPtr(rPush, 0, 0)
		case ir.SpaceWorkgroup:
			n, err := c.slots(pt)
			if err != nil {
				return err
			}
			c.gptr[g] = mkPtr(rShared, 0, int64(shared))
			shared += n
			p.workgroupBytes += c.bytesOf(pt)
		case ir.SpacePrivate:
			n, err := c.slots(pt)
			if err != nil {
				return err
			}
			c.gptr[g] = mkPtr(rPriv, 0, int64(priv))
			if len(p.pmemInit) < priv+n {
				p.pmemInit = append(p.pmemInit, make([]uint64, priv+n-len(p.pmemInit))...)
			}
			if g.Init != nil {
				if _, err := c.flattenConst(g.Init, p.pmemInit[priv:priv+n]); err != nil {
					return err
				}
			}
			priv += n
		case ir.SpaceInput:
			n, err := c.slots(pt)
			if err != nil {
				return err
			}
			c.gptr[g] = mkPtr(rInput, 0, int64(in))
			if g.BuiltIn != ir.BuiltInNone {
				p.builtins = append(p.builtins, builtinInit{off: in, n: n, b: g.BuiltIn})
			}
			if c.stage != ir.StageCompute {
				p.ioIn = append(p.ioIn, c.ioOf(g, in, n))
			}
			in += n
		case ir.SpaceUniformConstant:
			if err := c.layoutImage(g); err != nil {
				return err
			}
		case ir.SpaceOutput:
			if c.stage == ir.StageCompute {
				return unsup("stage outputs in a compute shader")
			}
			n, err := c.slots(pt)
			if err != nil {
				return err
			}
			c.gptr[g] = mkPtr(rOutput, 0, int64(out))
			p.ioOut = append(p.ioOut, c.ioOf(g, out, n))
			out += n
		default:
			return unsup("address space %s", g.Space)
		}
		if shared > c.lim.MaxSlots*16 || priv > c.lim.MaxSlots*16 {
			return unsup("memory beyond the limits")
		}
	}
	p.smemN, p.imemN, p.omemN = shared, in, out
	if len(p.pmemInit) < priv {
		p.pmemInit = append(p.pmemInit, make([]uint64, priv-len(p.pmemInit))...)
	}
	return nil
}

// bytesOf is the size in bytes of a plain type with scalars at their natural width (a bool takes 4).
func (c *compiler) bytesOf(t *ir.Type) int {
	switch t.Kind {
	case ir.KBool:
		return 4
	case ir.KInt, ir.KFloat:
		return t.Width / 8
	case ir.KVector:
		return t.N * c.bytesOf(t.Elem)
	case ir.KMatrix:
		return t.Rows * t.Cols * c.bytesOf(t.Elem)
	case ir.KArray:
		return t.N * c.bytesOf(t.Elem)
	case ir.KStruct:
		n := 0
		for _, f := range t.Fields {
			n += c.bytesOf(f.Type)
		}
		return n
	}
	return 0
}

// flattenConst writes a constant's scalars into out (len = slots of its type) and returns the count.
func (c *compiler) flattenConst(k *ir.Const, out []uint64) (int, error) {
	n, err := c.slots(k.Ty)
	if err != nil {
		return 0, err
	}
	if n > len(out) {
		return 0, unsup("constant larger than its slot")
	}
	switch k.Kind {
	case ir.ConstScalar:
		out[0] = k.Bits
	case ir.ConstComposite:
		o := 0
		for _, e := range k.Elems {
			m, err := c.flattenConst(e, out[o:n])
			if err != nil {
				return 0, err
			}
			o += m
		}
	}
	return n, nil
}

type fcomp struct {
	c       *compiler
	f       *fn
	src     *ir.Func
	consts  []uint64
	constAt map[*ir.Const]int32
	specAt  map[*ir.SpecConst]int32
	globAt  map[*ir.Global]int32
	paramAt map[*ir.Param]int32
	instAt  map[*ir.Inst]int32
	blockPC map[*ir.Block]int32
	pending []*edge
	fslots  int
}

// compileFunc compiles f and everything it calls (memoised).
func (c *compiler) compileFunc(src *ir.Func) (*fn, error) {
	if f, ok := c.p.funcs[src]; ok {
		return f, nil
	}
	f := &fn{name: src.Name, ir: src}
	c.p.funcs[src] = f
	fc := &fcomp{c: c, f: f, src: src, constAt: map[*ir.Const]int32{}, specAt: map[*ir.SpecConst]int32{}, globAt: map[*ir.Global]int32{},
		paramAt: map[*ir.Param]int32{}, instAt: map[*ir.Inst]int32{}, blockPC: map[*ir.Block]int32{}}
	if err := fc.build(); err != nil {
		return nil, err
	}
	f.done = true
	return f, nil
}

func (fc *fcomp) build() error {
	c, src := fc.c, fc.src
	// Pass 1: constants used anywhere get slots at the front, so every frame starts with them. Gather in order of first use.
	collect := func(v ir.Value) error {
		switch x := v.(type) {
		case *ir.Const:
			if _, ok := fc.constAt[x]; !ok {
				n, err := c.slots(x.Ty)
				if err != nil {
					return err
				}
				at := int32(len(fc.consts))
				fc.consts = append(fc.consts, make([]uint64, n)...)
				if _, err := c.flattenConst(x, fc.consts[at:]); err != nil {
					return err
				}
				fc.constAt[x] = at
			}
		case *ir.SpecConst:
			if _, ok := fc.specAt[x]; !ok {
				fc.specAt[x] = int32(len(fc.consts))
				fc.consts = append(fc.consts, x.Default)
			}
		case *ir.Global:
			if _, ok := fc.globAt[x]; !ok {
				ptr, ok := c.gptr[x]
				if !ok {
					return unsup("global %s", x.Name)
				}
				fc.globAt[x] = int32(len(fc.consts))
				fc.consts = append(fc.consts, ptr)
			}
		}
		return nil
	}
	nInsts := 0
	for _, b := range src.Blocks {
		for _, in := range b.Insts {
			nInsts++
			for _, a := range in.Args {
				if err := collect(a); err != nil {
					return err
				}
			}
		}
	}
	c.insts += nInsts
	if c.insts > c.lim.MaxInsts {
		return unsup("more than %d instructions", c.lim.MaxInsts)
	}
	top := int32(len(fc.consts))
	fc.f.paramOff = make([]int32, len(src.Params))
	for i, p := range src.Params {
		n, err := c.slots(p.Ty)
		if err != nil {
			return err
		}
		fc.f.paramOff[i] = top
		fc.paramAt[p] = top
		top += int32(n)
	}
	for _, b := range src.Blocks {
		for _, in := range b.Insts {
			if !in.HasValue() {
				continue
			}
			n, err := c.slots(in.Ty)
			if err != nil {
				return err
			}
			fc.instAt[in] = top
			top += int32(n)
			if int(top) > c.lim.MaxSlots*4 {
				return unsup("a function with more than %d value slots", c.lim.MaxSlots*4)
			}
		}
	}
	fc.f.nregs = int(top)
	if src.Ret != nil && src.Ret.Kind != ir.KVoid {
		n, err := c.slots(src.Ret)
		if err != nil {
			return err
		}
		fc.f.retN = int32(n)
	}
	// Pass 2: emit.
	for _, b := range src.Blocks {
		fc.blockPC[b] = int32(len(fc.f.code))
		for _, in := range b.Insts {
			if in.Op == ir.OpPhi {
				continue
			}
			if err := fc.emit(in); err != nil {
				return fmt.Errorf("%s: %w", in.Pos, err)
			}
		}
	}
	for _, e := range fc.pending {
		pc, ok := fc.blockPC[e.blk]
		if !ok {
			return unsup("branch to a block outside the function")
		}
		e.pc = pc
	}
	fc.f.nregs++ // the last slot is never written: it reads as zero
	fc.f.consts = fc.consts
	fc.f.fslots = fc.fslots
	return nil
}

// slot returns where operand v lives in the frame.
func (fc *fcomp) slot(v ir.Value) int32 {
	switch x := v.(type) {
	case *ir.Const:
		return fc.constAt[x]
	case *ir.SpecConst:
		return fc.specAt[x]
	case *ir.Global:
		return fc.globAt[x]
	case *ir.Param:
		return fc.paramAt[x]
	case *ir.Inst:
		return fc.instAt[x]
	}
	return 0
}

func (fc *fcomp) add(in inst) { fc.f.code = append(fc.f.code, in) }

func (fc *fcomp) edgeTo(from, to *ir.Block) *edge {
	e := &edge{blk: to}
	for _, in := range to.Insts {
		if in.Op != ir.OpPhi {
			break
		}
		for i, t := range in.Targets {
			if t == from {
				e.moves = append(e.moves, move{dst: fc.instAt[in], src: fc.slot(in.Args[i]), n: int32(fc.c.mustSlots(in.Ty))})
				break
			}
		}
	}
	fc.pending = append(fc.pending, e)
	return e
}

// laneKind returns the scalar kind of a value of type t.
func laneKind(t *ir.Type) (kind, error) {
	k, ok := kindOf(t)
	if !ok {
		return 0, unsup("type %s", t)
	}
	return k, nil
}

func (fc *fcomp) emit(in *ir.Inst) error {
	c := fc.c
	dst := fc.instAt[in]
	arg := func(i int) int32 { return fc.slot(in.Args[i]) }
	ncomp := func(t *ir.Type) int32 { return int32(t.Components()) }
	switch in.Op {
	case ir.OpAlloca:
		n, err := c.slots(in.Ty.Elem)
		if err != nil {
			return err
		}
		fc.add(inst{op: xAlloca, dst: dst, imm: int64(fc.fslots), n: int32(n), pos: in.Pos})
		fc.fslots += n
		if fc.fslots > c.lim.MaxSlots*16 {
			return unsup("function memory beyond the limit")
		}
	case ir.OpLoad, ir.OpStore:
		pt := in.Args[0].Type()
		m, err := c.memFor(pt)
		if err != nil {
			return err
		}
		if in.Op == ir.OpLoad {
			fc.add(inst{op: xLoad, dst: dst, a: arg(0), mem: m, n: m.n, pos: in.Pos})
		} else {
			fc.add(inst{op: xStore, a: arg(0), b: arg(1), mem: m, n: m.n, pos: in.Pos})
		}
	case ir.OpAccessChain:
		m, err := fc.chain(in)
		if err != nil {
			return err
		}
		fc.add(inst{op: xChain, dst: dst, a: arg(0), mem: m, pos: in.Pos})
	case ir.OpAdd, ir.OpSub, ir.OpMul, ir.OpDiv, ir.OpRem, ir.OpAnd, ir.OpOr, ir.OpXor, ir.OpShl, ir.OpShr,
		ir.OpEq, ir.OpNe, ir.OpLt, ir.OpLe, ir.OpGt, ir.OpGe:
		xt, yt := in.Args[0].Type(), in.Args[1].Type()
		k, err := laneKind(xt)
		if err != nil {
			return err
		}
		f := binFunc(in.Op, k)
		if f == nil {
			return unsup("%s on %s", in.Op, xt)
		}
		n := ncomp(in.Ty)
		if in.Op >= ir.OpEq && in.Op <= ir.OpGe {
			n = ncomp(xt)
		}
		in2 := inst{op: xBin, k: k, n: n, dst: dst, a: arg(0), b: arg(1), f2: f, pos: in.Pos}
		if ncomp(xt) == n {
			in2.sa = 1
		}
		if ncomp(yt) == n {
			in2.sb = 1
		}
		fc.add(in2)
	case ir.OpNeg, ir.OpNot:
		k, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		f := unFunc(in.Op, k)
		if f == nil {
			return unsup("%s on %s", in.Op, in.Args[0].Type())
		}
		fc.add(inst{op: xUn, k: k, n: ncomp(in.Ty), dst: dst, a: arg(0), sa: 1, f1: f})
	case ir.OpMatMul:
		x, y := in.Args[0].Type(), in.Args[1].Type()
		k, err := laneKind(x)
		if err != nil {
			return err
		}
		var r, cc, d int32
		switch {
		case x.Kind == ir.KMatrix && y.Kind == ir.KMatrix:
			r, cc, d = int32(x.Rows), int32(x.Cols), int32(y.Cols)
		case x.Kind == ir.KMatrix:
			r, cc, d = int32(x.Rows), int32(x.Cols), 1
		default:
			r, cc, d = 1, int32(x.N), int32(y.Cols)
		}
		fc.add(inst{op: xMatMul, k: k, dst: dst, a: arg(0), b: arg(1), dims: [3]int32{r, cc, d}})
	case ir.OpTranspose:
		x := in.Args[0].Type()
		a := arg(0)
		for i := 0; i < x.Rows; i++ {
			for j := 0; j < x.Cols; j++ {
				// result[j][i] = x[i][j]; the result has x.Cols rows of x.Rows.
				fc.add(inst{op: xCopy, dst: dst + int32(j*x.Rows+i), a: a + int32(i*x.Cols+j), n: 1})
			}
		}
	case ir.OpDot:
		k, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		fc.add(inst{op: xDot, k: k, n: ncomp(in.Args[0].Type()), dst: dst, a: arg(0), b: arg(1)})
	case ir.OpSelect:
		ct := in.Args[0].Type()
		in2 := inst{op: xSelect, n: ncomp(in.Ty), dst: dst, c: arg(0), a: arg(1), b: arg(2), sa: 1, sb: 1}
		if ct.Kind == ir.KVector {
			in2.sc = 1
		}
		fc.add(in2)
	case ir.OpAny:
		fc.add(inst{op: xAny, n: ncomp(in.Args[0].Type()), dst: dst, a: arg(0)})
	case ir.OpAll:
		fc.add(inst{op: xAll, n: ncomp(in.Args[0].Type()), dst: dst, a: arg(0)})
	case ir.OpConvert:
		s, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		d, err := laneKind(in.Ty)
		if err != nil {
			return err
		}
		fc.add(inst{op: xUn, n: ncomp(in.Ty), dst: dst, a: arg(0), sa: 1, f1: convFunc(s, d)})
	case ir.OpBitcast:
		s, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		d, err := laneKind(in.Ty)
		if err != nil {
			return err
		}
		if s.width() == d.width() {
			fc.add(inst{op: xCopy, dst: dst, a: arg(0), n: ncomp(in.Ty)})
		} else {
			fc.add(inst{op: xBitcast, k: s, dst: dst, a: arg(0), n: ncomp(in.Args[0].Type()), imm: int64(d.width()), sub: uint8(d)})
		}
	case ir.OpConstruct:
		return fc.construct(in, dst)
	case ir.OpExtract:
		off, n, err := fc.indexPath(in.Args[0].Type(), in.Imm)
		if err != nil {
			return err
		}
		fc.add(inst{op: xCopy, dst: dst, a: arg(0) + off, n: n})
	case ir.OpInsert:
		off, n, err := fc.indexPath(in.Args[0].Type(), in.Imm)
		if err != nil {
			return err
		}
		fc.add(inst{op: xCopy, dst: dst, a: arg(0), n: ncomp0(c, in.Ty)})
		fc.add(inst{op: xCopy, dst: dst + off, a: arg(1), n: n})
	case ir.OpExtractDyn:
		k, err := laneKind(in.Args[1].Type())
		if err != nil {
			return err
		}
		fc.add(inst{op: xExtractDyn, k: k, dst: dst, a: arg(0), b: arg(1), n: ncomp(in.Args[0].Type())})
	case ir.OpInsertDyn:
		k, err := laneKind(in.Args[2].Type())
		if err != nil {
			return err
		}
		fc.add(inst{op: xInsertDyn, k: k, dst: dst, a: arg(0), b: arg(1), c: arg(2), n: ncomp(in.Args[0].Type())})
	case ir.OpShuffle:
		x, y := in.Args[0].Type(), in.Args[1].Type()
		for i, ix := range in.Imm {
			switch {
			case ix < 0:
				fc.add(inst{op: xSplat, dst: dst + int32(i), a: fc.zeroSlot(), n: 1})
			case int(ix) < x.N:
				fc.add(inst{op: xCopy, dst: dst + int32(i), a: arg(0) + int32(ix), n: 1})
			default:
				fc.add(inst{op: xCopy, dst: dst + int32(i), a: arg(1) + int32(int(ix)-x.N), n: 1})
			}
		}
		_ = y
	case ir.OpCall:
		callee, err := c.compileFunc(in.Callee)
		if err != nil {
			return err
		}
		var moves []move
		for i, a := range in.Args {
			moves = append(moves, move{dst: callee.paramOff[i], src: fc.slot(a), n: int32(c.mustSlots(a.Type()))})
		}
		fc.add(inst{op: xCall, fn: callee, args: moves, dst: dst, n: callee.retN, pos: in.Pos})
	case ir.OpIntrinsic:
		return fc.intrinsic(in, dst)
	case ir.OpAtomic, ir.OpAtomicCompEx, ir.OpAtomicLoad, ir.OpAtomicStore:
		if in.WideAtomic() {
			return unsup("64-bit atomics on a pair of 32-bit words")
		}
		pt := in.Args[0].Type()
		if pt.Elem.Width != 32 {
			return unsup("64-bit atomics")
		}
		k, _ := laneKind(pt.Elem)
		m := &memAcc{byteSpace: pt.Space == ir.SpaceStorage, space: pt.Space, atomicWidth: 32}
		switch in.Op {
		case ir.OpAtomic:
			fc.add(inst{op: xAtomic, k: k, dst: dst, a: arg(0), b: arg(1), sub: in.Kind, mem: m, pos: in.Pos})
		case ir.OpAtomicCompEx:
			fc.add(inst{op: xAtomicCmp, k: k, dst: dst, a: arg(0), b: arg(1), c: arg(2), mem: m, pos: in.Pos})
		case ir.OpAtomicLoad:
			fc.add(inst{op: xAtomicLoad, k: k, dst: dst, a: arg(0), mem: m, pos: in.Pos})
		default:
			fc.add(inst{op: xAtomicStore, k: k, a: arg(0), b: arg(1), mem: m, pos: in.Pos})
		}
	case ir.OpBarrier:
		fc.add(inst{op: xBarrier, imm: in.Imm[0], pos: in.Pos})
	case ir.OpWave:
		return fc.wave(in, dst)
	case ir.OpTexSample, ir.OpTexSampleBias, ir.OpTexSampleLevel, ir.OpTexSampleGrad, ir.OpTexSampleCmp, ir.OpTexSampleCmpLvl0,
		ir.OpTexGather, ir.OpTexGatherCmp, ir.OpTexLoad, ir.OpTexStore, ir.OpTexQuerySize, ir.OpTexQueryLevels, ir.OpTexQuerySamples,
		ir.OpTexQueryLod, ir.OpTexAtomic, ir.OpTexAtomicCompEx:
		return fc.tex(in, dst)
	case ir.OpBufferLength:
		st := in.Args[0].Type().Elem
		last := st.Fields[len(st.Fields)-1]
		if !st.Layout {
			return unsup("a buffer block without a layout")
		}
		fc.add(inst{op: xBufLen, dst: dst, a: arg(0), mem: &memAcc{last: int64(last.Offset), stride: int64(last.Type.Stride)}})
	case ir.OpBr:
		fc.add(inst{op: xBr, e: [2]*edge{fc.edgeTo(in.Block, in.Targets[0])}})
	case ir.OpCondBr:
		fc.add(inst{op: xCondBr, a: arg(0), e: [2]*edge{fc.edgeTo(in.Block, in.Targets[0]), fc.edgeTo(in.Block, in.Targets[1])}})
	case ir.OpSwitch:
		si := inst{op: xSwitch, a: arg(0), cases: in.Imm}
		k, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		si.k = k
		si.e[0] = fc.edgeTo(in.Block, in.Targets[0])
		for _, t := range in.Targets[1:] {
			si.caseEdges = append(si.caseEdges, fc.edgeTo(in.Block, t))
		}
		fc.add(si)
	case ir.OpRet:
		r := inst{op: xRet}
		if len(in.Args) == 1 {
			r.a, r.n = arg(0), int32(c.mustSlots(in.Args[0].Type()))
		}
		fc.add(r)
	case ir.OpKill:
		if c.stage != ir.StageFragment {
			return unsup("discard outside a pixel shader")
		}
		fc.add(inst{op: xKill})
	case ir.OpUnreachable:
		fc.add(inst{op: xEnd})
	case ir.OpDerivative:
		if c.stage != ir.StageFragment {
			return unsup("derivatives outside a pixel shader")
		}
		k, err := laneKind(in.Args[0].Type())
		if err != nil {
			return err
		}
		if k != kF32 && k != kF16 {
			return unsup("derivative of %s", in.Args[0].Type())
		}
		fc.add(inst{op: xDeriv, k: k, sub: in.Kind, n: ncomp(in.Ty), dst: dst, a: arg(0), pos: in.Pos})
		fc.c.p.usesWave = true
	default:
		return unsup("instruction %s", in.Op)
	}
	return nil
}

func ncomp0(c *compiler, t *ir.Type) int32 { return int32(c.mustSlots(t)) }

// zeroSlot returns a constant slot holding zero (added on demand).
func (fc *fcomp) zeroSlot() int32 {
	// Constants were collected before emission; slot 0 may not be zero. Keep one reserved zero at the end of the constants
	// by reusing a dedicated scratch slot beyond the values: the frame has an extra slot that is never written.
	return int32(fc.f.nregs)
}

// indexPath returns the slot offset and slot count of the element reached from type t by the constant indices.
func (fc *fcomp) indexPath(t *ir.Type, idx []int64) (int32, int32, error) {
	c := fc.c
	off := 0
	cur := t
	for _, i := range idx {
		switch cur.Kind {
		case ir.KStruct:
			for j := 0; j < int(i); j++ {
				off += c.mustSlots(cur.Fields[j].Type)
			}
			cur = cur.Fields[i].Type
		case ir.KArray:
			off += int(i) * c.mustSlots(cur.Elem)
			cur = cur.Elem
		case ir.KVector:
			off += int(i)
			cur = cur.Elem
		case ir.KMatrix:
			off += int(i) * cur.Cols
			cur = c.mod.Types.RowType(cur)
		default:
			return 0, 0, unsup("extract from %s", cur)
		}
	}
	return int32(off), int32(c.mustSlots(cur)), nil
}

func (fc *fcomp) construct(in *ir.Inst, dst int32) error {
	c := fc.c
	t := in.Ty
	total := int32(c.mustSlots(t))
	if t.Kind == ir.KVector && len(in.Args) == 1 && in.Args[0].Type() == t.Elem {
		fc.add(inst{op: xSplat, dst: dst, a: fc.slot(in.Args[0]), n: total})
		return nil
	}
	o := int32(0)
	for _, a := range in.Args {
		n := int32(c.mustSlots(a.Type()))
		fc.add(inst{op: xCopy, dst: dst + o, a: fc.slot(a), n: n})
		o += n
	}
	if o != total {
		return unsup("construct of %s from %d scalars", t, o)
	}
	return nil
}
