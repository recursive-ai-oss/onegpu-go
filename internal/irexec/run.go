package irexec

import (
	"errors"
	"fmt"
	"math"
	"runtime"
	"sync"
	"sync/atomic"

	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/internal/texel"
)

// Resource is a bound range of a buffer: Len bytes starting Off bytes into Words (little-endian 32-bit words).
// A shader's loads and stores past Len read zero and write nothing, as robust buffer access defines.
type Resource struct {
	Words []uint32
	Off   uint64
	Len   uint64
}

// Job is one dispatch.
type Job struct {
	// Groups is the workgroup count on each axis.
	Groups [3]uint32
	// Resource returns the range bound at (set, binding) for descriptor index (ok false when nothing is bound).
	Resource func(set, binding, index uint32) (Resource, bool)
	// Image returns the view bound at (set, binding) for descriptor index, and Sampler the sampler; nil when nothing is
	// bound (a read of it gives zeros).
	Image   func(set, binding, index uint32) *texel.View
	Sampler func(set, binding, index uint32) *texel.Sampler
	// Push is the push-constant block.
	Push []byte
	// SubgroupSize is the subgroup width the shader sees; consecutive invocations of a workgroup form a subgroup. Default 32.
	SubgroupSize int
	// Workers bounds the goroutines used; 0 means GOMAXPROCS.
	Workers int
	// MaxBranches bounds the branches one invocation may take; a shader that exceeds it fails the dispatch instead of
	// spinning forever. 0 means no bound.
	MaxBranches uint64
	// Stop, when non-nil, ends the run with [ErrStopped] soon after it becomes true: it is read between workgroups and
	// every 1024 branches of an invocation, so a shader that never finishes can be cut off from another goroutine.
	Stop *atomic.Bool
}

var (
	// ErrBudget is wrapped by the error of a run in which an invocation took more than Job.MaxBranches branches.
	ErrBudget = errors.New("execution budget exceeded")
	// ErrStopped is the error of a run that saw Job.Stop become true.
	ErrStopped = errors.New("execution stopped")
)

const (
	stRun uint8 = iota
	stDone
	stBarrier
	stWave
)

const maxDepth = 128

type frame struct {
	fn   *fn
	regs []uint64
	pc   int
	fp   int
	dst  int32
}

type thread struct {
	fn     *fn
	code   []inst
	regs   []uint64
	entry  []uint64
	pc     int
	fp     int
	fmem   []uint64
	pmem   []uint64
	imem   []uint64
	omem   []uint64
	killed bool
	tmpD   [4]float64
	dres   [4]uint64
	frames []frame
	pool   [][]uint64
	tmp    []uint64
	status uint8
	err    error
	lid    int
	steps  uint64
}

type group struct {
	p        *Program
	res      []Resource
	views    []*texel.View
	smps     []*texel.Sampler
	push     []byte
	smem     []uint64
	threads  []thread
	gid      [3]uint32
	counts   [3]uint32
	wg       [3]int
	n        int
	S        int
	ps       []*thread
	maxSteps uint64
	stop     *atomic.Bool
}

// nextCheck is the branch count after steps at which over must run: the next multiple of 1024, or the one past the
// budget, whichever comes first.
func (g *group) nextCheck(steps uint64) uint64 {
	lim := (steps | 0x3ff) + 1
	if g.maxSteps != 0 && g.maxSteps < lim-1 {
		lim = g.maxSteps + 1
	}
	return lim
}

// over reports whether the invocation t must end now, and records why. The interpreter calls it only when t.steps
// is a multiple of 1024 or over the budget, so the stop flag is read once per 1024 branches.
func (g *group) over(t *thread, in *inst) bool {
	if g.maxSteps != 0 && t.steps > g.maxSteps {
		t.err = fmt.Errorf("irexec: %s: %w: more than %d branches in one invocation", in.pos, ErrBudget, g.maxSteps)
		return true
	}
	if t.steps&0x3ff == 0 && g.stop != nil && g.stop.Load() {
		t.err = ErrStopped
		return true
	}
	return false
}

func newThread(p *Program) thread {
	f := p.entry
	t := thread{fn: f, code: f.code, regs: make([]uint64, f.nregs), fmem: make([]uint64, 256+f.fslots), pmem: make([]uint64, len(p.pmemInit)), imem: make([]uint64, p.imemN), omem: make([]uint64, p.omemN)}
	copy(t.regs, f.consts)
	t.entry = t.regs
	return t
}

func (t *thread) reset(g *group, lid int) {
	p := g.p
	t.fn, t.code, t.regs = p.entry, p.entry.code, t.entry
	t.pc, t.fp, t.status, t.err, t.lid, t.steps = 0, 0, stRun, nil, lid, 0
	t.killed = false
	clear(t.omem)
	t.frames = t.frames[:0]
	clear(t.fmem[:p.entry.fslots])
	copy(t.pmem, p.pmemInit)
	lx, ly, lz := lid%g.wg[0], (lid/g.wg[0])%g.wg[1], lid/(g.wg[0]*g.wg[1])
	for _, b := range p.builtins {
		v := t.imem[b.off : b.off+b.n]
		set := func(a, b2, c uint64) {
			v[0] = a
			if len(v) > 1 {
				v[1] = b2
			}
			if len(v) > 2 {
				v[2] = c
			}
		}
		switch b.b {
		case ir.BuiltInGlobalInvocationID:
			set(uint64(int(g.gid[0])*g.wg[0]+lx), uint64(int(g.gid[1])*g.wg[1]+ly), uint64(int(g.gid[2])*g.wg[2]+lz))
		case ir.BuiltInLocalInvocationID:
			set(uint64(lx), uint64(ly), uint64(lz))
		case ir.BuiltInWorkgroupID:
			set(uint64(g.gid[0]), uint64(g.gid[1]), uint64(g.gid[2]))
		case ir.BuiltInLocalInvocationIndex:
			set(uint64(lid), 0, 0)
		case ir.BuiltInNumWorkgroups:
			set(uint64(g.counts[0]), uint64(g.counts[1]), uint64(g.counts[2]))
		case ir.BuiltInSubgroupSize:
			set(uint64(g.S), 0, 0)
		case ir.BuiltInSubgroupLocalInvocationID:
			set(uint64(lid%g.S), 0, 0)
		case ir.BuiltInNumSubgroups:
			set(uint64((g.n+g.S-1)/g.S), 0, 0)
		case ir.BuiltInSubgroupID:
			set(uint64(lid/g.S), 0, 0)
		}
	}
}

// Run executes the dispatch. It returns when every workgroup has finished.
//
// A panic inside the interpreter is returned as an error naming it; it is not hidden.
func (p *Program) Run(job *Job) error {
	S := job.SubgroupSize
	if S <= 0 {
		S = 32
	}
	total := uint64(job.Groups[0]) * uint64(job.Groups[1]) * uint64(job.Groups[2])
	if total == 0 {
		return nil
	}
	res, views, smps := p.gather(job)
	workers := job.Workers
	if workers <= 0 {
		workers = runtime.GOMAXPROCS(0)
	}
	if uint64(workers) > total {
		workers = int(total)
	}
	var next atomic.Uint64
	var firstErr atomic.Pointer[error]
	work := func() {
		defer func() {
			if r := recover(); r != nil {
				err := fmt.Errorf("irexec: internal error: %v", r)
				firstErr.CompareAndSwap(nil, &err)
			}
		}()
		g := p.newGroup(res, views, smps, job, S)
		for firstErr.Load() == nil {
			if job.Stop != nil && job.Stop.Load() {
				err := error(ErrStopped)
				firstErr.CompareAndSwap(nil, &err)
				return
			}
			i := next.Add(1) - 1
			if i >= total {
				return
			}
			g.gid = [3]uint32{uint32(i % uint64(job.Groups[0])), uint32(i / uint64(job.Groups[0]) % uint64(job.Groups[1])), uint32(i / (uint64(job.Groups[0]) * uint64(job.Groups[1])))}
			if err := g.schedule(); err != nil {
				firstErr.CompareAndSwap(nil, &err)
				return
			}
		}
	}
	if workers <= 1 {
		work()
	} else {
		var wg sync.WaitGroup
		for w := 0; w < workers; w++ {
			wg.Add(1)
			go func() { defer wg.Done(); work() }()
		}
		wg.Wait()
	}
	if e := firstErr.Load(); e != nil {
		return *e
	}
	return nil
}

func (p *Program) newGroup(res []Resource, views []*texel.View, smps []*texel.Sampler, job *Job, S int) *group {
	g := &group{p: p, res: res, views: views, smps: smps, push: job.Push, S: S, counts: job.Groups, maxSteps: job.MaxBranches, stop: job.Stop}
	for i := 0; i < 3; i++ {
		g.wg[i] = int(p.wg[i])
	}
	g.n = g.wg[0] * g.wg[1] * g.wg[2]
	g.smem = make([]uint64, p.smemN)
	g.threads = make([]thread, g.n)
	for i := range g.threads {
		g.threads[i] = newThread(p)
	}
	return g
}

func (g *group) schedule() error {
	clear(g.smem)
	ths := g.threads
	for i := range ths {
		ths[i].reset(g, i)
	}
	alive := len(ths)
	for alive > 0 {
		if g.stop != nil && g.stop.Load() {
			return ErrStopped
		}
		for i := range ths {
			t := &ths[i]
			if t.status != stRun {
				continue
			}
			t.status = t.run(g)
			if t.err != nil {
				return t.err
			}
			if t.status == stDone {
				alive--
			}
		}
		if alive == 0 {
			break
		}
		progressed := false
		if g.p.usesWave {
			for s := 0; s < g.n; s += g.S {
				end := min(s+g.S, g.n)
				var first *inst
				g.ps = g.ps[:0]
				for i := s; i < end; i++ {
					t := &ths[i]
					if t.status != stWave {
						continue
					}
					in := &t.code[t.pc]
					if first == nil {
						first = in
					}
					if in == first {
						g.ps = append(g.ps, t)
					}
				}
				if first != nil {
					switch first.op {
					case xDeriv:
						g.resolveDeriv(first, s)
					case xTex:
						g.resolveImplicit(first, s)
					default:
						g.resolveWave(first, s)
					}
					for _, t := range g.ps {
						t.pc++
						t.status = stRun
					}
					progressed = true
				}
			}
		}
		if progressed {
			continue
		}
		for i := range ths {
			if ths[i].status == stBarrier {
				ths[i].pc++
				ths[i].status = stRun
			}
		}
	}
	return nil
}

// ---- memory ----

func (r *Resource) load(pos uint64, k kind) uint64 {
	sz := uint64(k.size())
	if pos+sz > r.Len {
		return 0
	}
	abs := r.Off + pos
	w := abs >> 2
	if int(w) >= len(r.Words) {
		return 0
	}
	switch {
	case sz == 4 && abs&3 == 0:
		v := uint64(r.Words[w])
		if k == kBool {
			return b2u(v != 0)
		}
		return v
	case sz == 8 && abs&3 == 0:
		if int(w)+1 >= len(r.Words) {
			return 0
		}
		return uint64(r.Words[w]) | uint64(r.Words[w+1])<<32
	}
	var v uint64
	for i := uint64(0); i < sz; i++ {
		a := abs + i
		if int(a>>2) >= len(r.Words) {
			return 0
		}
		v |= uint64(byte(r.Words[a>>2]>>((a&3)*8))) << (8 * i)
	}
	return v
}

func (r *Resource) store(pos uint64, k kind, v uint64) {
	sz := uint64(k.size())
	if pos+sz > r.Len {
		return
	}
	abs := r.Off + pos
	w := abs >> 2
	if int(w) >= len(r.Words) {
		return
	}
	switch {
	case sz == 4 && abs&3 == 0:
		if k == kBool {
			v = b2u(v != 0)
		}
		r.Words[w] = uint32(v)
		return
	case sz == 8 && abs&3 == 0:
		if int(w)+1 < len(r.Words) {
			r.Words[w] = uint32(v)
			r.Words[w+1] = uint32(v >> 32)
		}
		return
	}
	for i := uint64(0); i < sz; i++ {
		a := abs + i
		if int(a>>2) >= len(r.Words) {
			return
		}
		sh := (a & 3) * 8
		p := &r.Words[a>>2]
		for {
			old := atomic.LoadUint32(p)
			nw := old&^(0xff<<sh) | uint32(byte(v>>(8*i)))<<sh
			if atomic.CompareAndSwapUint32(p, old, nw) {
				break
			}
		}
	}
}

func loadPush(b []byte, pos uint64, k kind) uint64 {
	sz := uint64(k.size())
	if pos+sz > uint64(len(b)) {
		return 0
	}
	var v uint64
	for i := uint64(0); i < sz; i++ {
		v |= uint64(b[pos+i]) << (8 * i)
	}
	if k == kBool {
		return b2u(v != 0)
	}
	return v
}

func (t *thread) slotMem(g *group, kd uint64) []uint64 {
	switch kd {
	case rFunc:
		return t.fmem
	case rPriv:
		return t.pmem
	case rShared:
		return g.smem
	case rInput:
		return t.imem
	case rOutput:
		return t.omem
	}
	return nil
}

func (t *thread) fail(in *inst, f string, a ...any) {
	t.err = fmt.Errorf("irexec: %s: %s", in.pos, fmt.Sprintf(f, a...))
}

// ---- the interpreter ----

// moves performs the register moves of a taken edge; the caller has counted the branch and set the pc.
func (t *thread) moves(e *edge) {
	switch len(e.moves) {
	case 0:
		return
	case 1:
		m := e.moves[0]
		copy(t.regs[m.dst:m.dst+m.n], t.regs[m.src:m.src+m.n])
		return
	case 2:
		// The common loop back edge: two scalar phis. Read both before writing either.
		m0, m1 := e.moves[0], e.moves[1]
		if m0.n == 1 && m1.n == 1 {
			v0, v1 := t.regs[m0.src], t.regs[m1.src]
			t.regs[m0.dst], t.regs[m1.dst] = v0, v1
			return
		}
	}
	t.tmp = t.tmp[:0]
	for _, m := range e.moves {
		t.tmp = append(t.tmp, t.regs[m.src:m.src+m.n]...)
	}
	o := 0
	for _, m := range e.moves {
		copy(t.regs[m.dst:m.dst+m.n], t.tmp[o:o+int(m.n)])
		o += int(m.n)
	}
}

// run executes until the thread finishes or reaches a barrier or a wave operation.
func (t *thread) run(g *group) uint8 {
	code := t.code
	regs := t.regs
	pc := t.pc
	// steps counts the branches taken; lim is the count at which over must look again (a stop poll or the budget), so
	// a branch pays one compare.
	steps := t.steps
	lim := g.nextCheck(steps)
	for {
		in := &code[pc]
		switch in.op {
		case xBin:
			n, d, a, b := int(in.n), int(in.dst), int(in.a), int(in.b)
			f := in.f2
			if n == 1 {
				regs[d] = f(regs[a], regs[b])
			} else {
				sa, sb := int(in.sa), int(in.sb)
				for i := 0; i < n; i++ {
					regs[d+i] = f(regs[a+i*sa], regs[b+i*sb])
				}
			}
		case xUn:
			n, d, a := int(in.n), int(in.dst), int(in.a)
			f := in.f1
			for i := 0; i < n; i++ {
				regs[d+i] = f(regs[a+i])
			}
		case xTern:
			n, d := int(in.n), int(in.dst)
			a, b, c, sa, sb, sc := int(in.a), int(in.b), int(in.c), int(in.sa), int(in.sb), int(in.sc)
			for i := 0; i < n; i++ {
				regs[d+i] = in.f3(regs[a+i*sa], regs[b+i*sb], regs[c+i*sc])
			}
		case xSelect:
			n, d := int(in.n), int(in.dst)
			a, b, c, sc := int(in.a), int(in.b), int(in.c), int(in.sc)
			for i := 0; i < n; i++ {
				if regs[c+i*sc]&1 != 0 {
					regs[d+i] = regs[a+i]
				} else {
					regs[d+i] = regs[b+i]
				}
			}
		case xAny:
			r := uint64(0)
			for i := 0; i < int(in.n); i++ {
				r |= regs[int(in.a)+i]
			}
			regs[in.dst] = r & 1
		case xAll:
			r := uint64(1)
			for i := 0; i < int(in.n); i++ {
				r &= regs[int(in.a)+i]
			}
			regs[in.dst] = r
		case xCopy:
			copy(regs[in.dst:in.dst+in.n], regs[in.a:in.a+in.n])
		case xSplat:
			v := regs[in.a]
			for i := int32(0); i < in.n; i++ {
				regs[in.dst+i] = v
			}
		case xBitcast:
			// Regroup the source's bits into destination elements of imm bits, little-endian.
			sw := in.k.width()
			dw := uint(in.imm)
			dk := kind(in.sub)
			total := uint(in.n) * sw
			for o := uint(0); o < total/dw; o++ {
				var v uint64
				for b := uint(0); b < dw; b++ {
					bit := o*dw + b
					sv := regs[int(in.a)+int(bit/sw)]
					v |= (sv >> (bit % sw) & 1) << b
				}
				regs[int(in.dst)+int(o)] = v & dk.mask()
			}
		case xExtractDyn:
			i := int64(regs[in.b])
			if in.k.isSigned() {
				i = in.k.sx(regs[in.b])
			}
			if i >= 0 && i < int64(in.n) {
				regs[in.dst] = regs[int64(in.a)+i]
			} else {
				regs[in.dst] = 0
			}
		case xInsertDyn:
			copy(regs[in.dst:in.dst+in.n], regs[in.a:in.a+in.n])
			i := int64(regs[in.c])
			if in.k.isSigned() {
				i = in.k.sx(regs[in.c])
			}
			if i >= 0 && i < int64(in.n) {
				regs[int64(in.dst)+i] = regs[in.b]
			}
		case xMatMul:
			r, c, d := int(in.dims[0]), int(in.dims[1]), int(in.dims[2])
			k := in.k
			for i := 0; i < r; i++ {
				for j := 0; j < d; j++ {
					var acc uint64
					for kk := 0; kk < c; kk++ {
						p := fset(k, float64(fget(k, regs[int(in.a)+i*c+kk])*fget(k, regs[int(in.b)+kk*d+j])))
						if kk == 0 {
							acc = p
						} else {
							acc = fset(k, fget(k, acc)+fget(k, p))
						}
					}
					regs[int(in.dst)+i*d+j] = acc
				}
			}
		case xDot:
			k := in.k
			var acc uint64
			for i := 0; i < int(in.n); i++ {
				p := fset(k, float64(fget(k, regs[int(in.a)+i])*fget(k, regs[int(in.b)+i])))
				if i == 0 {
					acc = p
				} else {
					acc = fset(k, fget(k, acc)+fget(k, p))
				}
			}
			regs[in.dst] = acc
		case xVec:
			vecIntrinsic(regs, in)
		case xDot4:
			regs[in.dst] = dot4(ir.Intrinsic(in.sub), regs[in.a], regs[in.b], regs[in.c])
		case xPack:
			lo := f64ToF16(fget(kF32, regs[in.a]))
			hi := f64ToF16(fget(kF32, regs[in.a+1]))
			regs[in.dst] = uint64(lo) | uint64(hi)<<16
		case xUnpack:
			v := regs[in.a]
			regs[in.dst] = fset(kF32, f16ToF64(uint16(v)))
			regs[in.dst+1] = fset(kF32, f16ToF64(uint16(v>>16)))
		case xAlloca:
			clear(t.fmem[t.fp+int(in.imm) : t.fp+int(in.imm)+int(in.n)])
			regs[in.dst] = mkPtr(rFunc, 0, int64(t.fp)+in.imm)
		case xChain:
			m := in.mem
			p := regs[in.a]
			kd := p >> ptrKindShift
			if kd == rInvalid {
				regs[in.dst] = p
				break
			}
			res := int64(p >> ptrResShift & ptrResMask)
			off := int64(p & ptrOffMask)
			res += m.res0
			if m.byteSpace {
				off += m.byte0
			} else {
				off += m.slot0
			}
			for si := range m.steps {
				s := &m.steps[si]
				idx := int64(regs[s.dyn])
				if s.k.isSigned() {
					idx = s.k.sx(regs[s.dyn])
				}
				if m.byteSpace {
					off += idx * s.byteMul
				} else {
					off += idx * s.slotMul
				}
				res += idx * s.resMul
			}
			regs[in.dst] = mkPtr(kd, res, off)
		case xLoad:
			t.load(g, in, regs)
		case xStore:
			t.store(g, in, regs)
		case xAtomic, xAtomicCmp, xAtomicLoad, xAtomicStore:
			t.atomic(g, in, regs)
		case xTex:
			if in.tex.implicit {
				t.pc, t.regs, t.code = pc, regs, code
				return stWave
			}
			t.tex(g, in, regs)
		case xDeriv:
			t.pc, t.regs, t.code = pc, regs, code
			return stWave
		case xKill:
			t.killed = true
			t.pc, t.regs, t.code = pc, regs, code
			return stDone
		case xBufLen:
			p := regs[in.a]
			var n uint64
			if p>>ptrKindShift == rRes {
				if idx := int(p >> ptrResShift & ptrResMask); idx < len(g.res) {
					start := int64(p&ptrOffMask) + in.mem.last
					if l := int64(g.res[idx].Len); l > start && in.mem.stride > 0 {
						n = uint64((l - start) / in.mem.stride)
					}
				}
			}
			regs[in.dst] = n
		case xBarrier:
			t.pc, t.regs, t.code = pc, regs, code
			return stBarrier
		case xWave:
			t.pc, t.regs, t.code = pc, regs, code
			return stWave
		case xCall:
			callee := in.fn
			if len(t.frames) >= maxDepth {
				t.pc, t.regs, t.code = pc, regs, code
				t.fail(in, "call depth over %d", maxDepth)
				return stDone
			}
			t.frames = append(t.frames, frame{fn: t.fn, regs: regs, pc: pc + 1, fp: t.fp, dst: in.dst})
			depth := len(t.frames)
			for len(t.pool) <= depth {
				t.pool = append(t.pool, nil)
			}
			if cap(t.pool[depth]) < callee.nregs {
				t.pool[depth] = make([]uint64, callee.nregs)
			}
			nr := t.pool[depth][:callee.nregs]
			copy(nr, callee.consts)
			nr[callee.nregs-1] = 0
			for _, m := range in.args {
				copy(nr[m.dst:m.dst+m.n], regs[m.src:m.src+m.n])
			}
			t.fp += t.fn.fslots
			if need := t.fp + callee.fslots; need > len(t.fmem) {
				if need > 1<<22 {
					t.pc, t.regs, t.code = pc, regs, code
					t.fail(in, "function memory over the limit")
					return stDone
				}
				t.fmem = append(t.fmem, make([]uint64, need-len(t.fmem)+256)...)
			}
			t.fn, code, regs, pc = callee, callee.code, nr, 0
			continue
		case xRet:
			if len(t.frames) == 0 {
				t.pc, t.regs, t.code = pc, regs, code
				return stDone
			}
			f := t.frames[len(t.frames)-1]
			t.frames = t.frames[:len(t.frames)-1]
			if in.n > 0 {
				copy(f.regs[f.dst:f.dst+in.n], regs[in.a:in.a+in.n])
			}
			t.fn, code, regs, pc, t.fp = f.fn, f.fn.code, f.regs, f.pc, f.fp
			continue
		case xBr:
			pc = int(in.e[0].pc)
			if len(in.e[0].moves) != 0 {
				t.regs = regs
				t.moves(in.e[0])
			}
			steps++
			t.steps = steps
			if steps >= lim {
				t.pc, t.regs = pc, regs
				if g.over(t, in) {
					return stDone
				}
				lim = g.nextCheck(steps)
			}
			continue
		case xCondBr:
			e := in.e[1]
			if regs[in.a]&1 != 0 {
				e = in.e[0]
			}
			pc = int(e.pc)
			if len(e.moves) != 0 {
				t.regs = regs
				t.moves(e)
			}
			steps++
			t.steps = steps
			if steps >= lim {
				t.pc, t.regs = pc, regs
				if g.over(t, in) {
					return stDone
				}
				lim = g.nextCheck(steps)
			}
			continue
		case xSwitch:
			v := regs[in.a]
			e := in.e[0]
			for i, cv := range in.cases {
				if uint64(cv)&in.k.mask() == v {
					e = in.caseEdges[i]
					break
				}
			}
			pc = int(e.pc)
			if len(e.moves) != 0 {
				t.regs = regs
				t.moves(e)
			}
			steps++
			t.steps = steps
			if steps >= lim {
				t.pc, t.regs = pc, regs
				if g.over(t, in) {
					return stDone
				}
				lim = g.nextCheck(steps)
			}
			continue
		case xEnd:
			t.pc, t.regs, t.code = pc, regs, code
			return stDone
		}
		pc++
	}
}

func (t *thread) load(g *group, in *inst, regs []uint64) {
	m := in.mem
	p := regs[in.a]
	kd := p >> ptrKindShift
	d := int(in.dst)
	if !m.byteSpace {
		mem := t.slotMem(g, kd)
		off := p & ptrOffMask
		n := uint64(in.n)
		if mem != nil && off+n <= uint64(len(mem)) {
			copy(regs[d:d+int(n)], mem[off:off+n])
		} else {
			clear(regs[d : d+int(n)])
		}
		return
	}
	base := p & ptrOffMask
	switch kd {
	case rRes:
		idx := int(p >> ptrResShift & ptrResMask)
		if idx < len(g.res) {
			r := &g.res[idx]
			for _, lf := range m.leaves {
				regs[d+int(lf.slot)] = r.load(base+uint64(lf.off), lf.k)
			}
			return
		}
	case rPush:
		for _, lf := range m.leaves {
			regs[d+int(lf.slot)] = loadPush(g.push, base+uint64(lf.off), lf.k)
		}
		return
	}
	clear(regs[d : d+int(in.n)])
}

func (t *thread) store(g *group, in *inst, regs []uint64) {
	m := in.mem
	p := regs[in.a]
	kd := p >> ptrKindShift
	v := int(in.b)
	if !m.byteSpace {
		mem := t.slotMem(g, kd)
		off := p & ptrOffMask
		n := uint64(in.n)
		if mem != nil && kd != rInput && off+n <= uint64(len(mem)) {
			copy(mem[off:off+n], regs[v:v+int(n)])
		}
		return
	}
	if kd != rRes {
		return
	}
	idx := int(p >> ptrResShift & ptrResMask)
	if idx >= len(g.res) {
		return
	}
	r := &g.res[idx]
	base := p & ptrOffMask
	for _, lf := range m.leaves {
		r.store(base+uint64(lf.off), lf.k, regs[v+int(lf.slot)])
	}
}

func atomicApply(op ir.AtomicKind, k kind, old, v uint64) uint64 {
	switch op {
	case ir.AtomicAdd:
		return (old + v) & k.mask()
	case ir.AtomicSub:
		return (old - v) & k.mask()
	case ir.AtomicMin:
		if k.isSigned() {
			if k.sx(v) < k.sx(old) {
				return v
			}
			return old
		}
		return min(old, v)
	case ir.AtomicMax:
		if k.isSigned() {
			if k.sx(v) > k.sx(old) {
				return v
			}
			return old
		}
		return max(old, v)
	case ir.AtomicAnd:
		return old & v
	case ir.AtomicOr:
		return old | v
	case ir.AtomicXor:
		return old ^ v
	}
	return v
}

// atomic runs the atomic instructions on a 32-bit word of a buffer (compare-and-swap loops, so concurrent workgroups
// cannot lose updates) or of workgroup memory (one goroutine owns it).
func (t *thread) atomic(g *group, in *inst, regs []uint64) {
	p := regs[in.a]
	kd := p >> ptrKindShift
	k := in.k
	var word *uint32
	var slot *uint64
	switch kd {
	case rRes:
		idx := int(p >> ptrResShift & ptrResMask)
		if idx < len(g.res) {
			r := &g.res[idx]
			off := p & ptrOffMask
			abs := r.Off + off
			if off+4 <= r.Len && abs&3 == 0 && int(abs>>2) < len(r.Words) {
				word = &r.Words[abs>>2]
			}
		}
	case rShared, rFunc, rPriv:
		mem := t.slotMem(g, kd)
		if off := p & ptrOffMask; off < uint64(len(mem)) {
			slot = &mem[off]
		}
	}
	if word == nil && slot == nil {
		if in.op != xAtomicStore {
			regs[in.dst] = 0
		}
		return
	}
	read := func() uint64 {
		if word != nil {
			return uint64(atomic.LoadUint32(word))
		}
		return *slot
	}
	cas := func(old, nw uint64) bool {
		if word != nil {
			return atomic.CompareAndSwapUint32(word, uint32(old), uint32(nw))
		}
		*slot = nw
		return true
	}
	switch in.op {
	case xAtomicLoad:
		regs[in.dst] = read()
	case xAtomicStore:
		for {
			old := read()
			if cas(old, regs[in.b]) {
				return
			}
		}
	case xAtomic:
		v := regs[in.b]
		for {
			old := read()
			if cas(old, atomicApply(ir.AtomicKind(in.sub), k, old, v)) {
				regs[in.dst] = old
				return
			}
		}
	case xAtomicCmp:
		cmp, v := regs[in.b], regs[in.c]
		for {
			old := read()
			if old != cmp {
				regs[in.dst] = old
				return
			}
			if cas(old, v) {
				regs[in.dst] = old
				return
			}
		}
	}
}

func dot4(k ir.Intrinsic, a, b, acc uint64) uint64 {
	s := int64(0)
	for i := 0; i < 4; i++ {
		x, y := byte(a>>(8*i)), byte(b>>(8*i))
		if k == ir.IntrDot4AddI8Packed {
			s += int64(int8(x)) * int64(int8(y))
		} else {
			s += int64(x) * int64(y)
		}
	}
	return (uint64(s) + acc) & 0xffffffff
}

func vecIntrinsic(regs []uint64, in *inst) {
	k, n := in.k, int(in.n)
	f := func(base int32, i int) float64 { return fget(k, regs[int(base)+i]) }
	r := func(x float64) float64 { return fget(k, fset(k, x)) }
	dot := func(a, b int32) float64 {
		var acc float64
		for i := 0; i < n; i++ {
			p := r(float64(f(a, i) * f(b, i)))
			if i == 0 {
				acc = p
			} else {
				acc = r(acc + p)
			}
		}
		return acc
	}
	d := int(in.dst)
	switch ir.Intrinsic(in.sub) {
	case ir.IntrLength:
		regs[d] = fset(k, math.Sqrt(dot(in.a, in.a)))
	case ir.IntrDistance:
		var acc float64
		for i := 0; i < n; i++ {
			x := r(f(in.a, i) - f(in.b, i))
			p := r(float64(x * x))
			if i == 0 {
				acc = p
			} else {
				acc = r(acc + p)
			}
		}
		regs[d] = fset(k, math.Sqrt(acc))
	case ir.IntrNormalize:
		l := r(math.Sqrt(dot(in.a, in.a)))
		for i := 0; i < n; i++ {
			regs[d+i] = fset(k, f(in.a, i)/l)
		}
	case ir.IntrCross:
		a0, a1, a2 := f(in.a, 0), f(in.a, 1), f(in.a, 2)
		b0, b1, b2 := f(in.b, 0), f(in.b, 1), f(in.b, 2)
		regs[d] = fset(k, r(float64(a1*b2))-r(float64(a2*b1)))
		regs[d+1] = fset(k, r(float64(a2*b0))-r(float64(a0*b2)))
		regs[d+2] = fset(k, r(float64(a0*b1))-r(float64(a1*b0)))
	case ir.IntrReflect:
		// i - 2 * dot(n, i) * n with arguments (i, n).
		dn := dot(in.b, in.a)
		for i := 0; i < n; i++ {
			regs[d+i] = fset(k, f(in.a, i)-r(float64(r(float64(2*dn))*f(in.b, i))))
		}
	case ir.IntrRefract:
		// refract(i, n, eta).
		eta := fget(k, regs[in.c])
		ni := dot(in.b, in.a)
		kk := r(1 - r(float64(r(float64(eta*eta))*r(1-r(float64(ni*ni))))))
		for i := 0; i < n; i++ {
			if kk < 0 {
				regs[d+i] = fset(k, 0)
				continue
			}
			t := r(float64(eta*ni)) + math.Sqrt(kk)
			regs[d+i] = fset(k, r(float64(eta*f(in.a, i)))-r(float64(r(t)*f(in.b, i))))
		}
	case ir.IntrFaceForward:
		// faceforward(n, i, ng): n when dot(ng, i) < 0, else -n.
		neg := dot(in.c, in.b) >= 0
		for i := 0; i < n; i++ {
			x := f(in.a, i)
			if neg {
				x = -x
			}
			regs[d+i] = fset(k, x)
		}
	}
}

// gather resolves the job's bindings into one slot per descriptor of the program, in the program's resource order.
func (p *Program) gather(job *Job) ([]Resource, []*texel.View, []*texel.Sampler) {
	var res []Resource
	var views []*texel.View
	var smps []*texel.Sampler
	for _, ri := range p.resources {
		for i := uint32(0); i < ri.Count; i++ {
			var r Resource
			var v *texel.View
			var s *texel.Sampler
			switch ri.Kind {
			case ResBuffer:
				if job.Resource != nil {
					r, _ = job.Resource(ri.Set, ri.Binding, i)
				}
			case ResImage:
				if job.Image != nil {
					v = job.Image(ri.Set, ri.Binding, i)
				}
			case ResSampler:
				if job.Sampler != nil {
					s = job.Sampler(ri.Set, ri.Binding, i)
				}
			}
			res = append(res, r)
			views = append(views, v)
			smps = append(smps, s)
		}
	}
	return res, views, smps
}
