package irexec

import (
	"fmt"
	"math"

	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/internal/texel"
)

// This file runs vertex and pixel entry points. A stage invocation reads its inputs from, and leaves its outputs in,
// slots the caller addresses through the [IO] descriptors: one 64-bit slot per scalar, a float as the bits of its
// 32-bit format. A pixel shader runs on a quad of four lanes, lane = x&1 | (y&1)<<1, so that derivatives and implicit
// level-of-detail texture operations see their neighbours (Vulkan 1.3 15.9, derivative operations).

// IOKind is the scalar class of a stage variable.
type IOKind uint8

// The scalar classes.
const (
	IOFloat IOKind = iota
	IOUint
	IOSint
	IOBool
)

// IO describes one input or output variable of a stage entry point: N scalars at slot Off of the invocation's input or
// output memory. Location is -1 for a built-in, which BuiltIn names.
type IO struct {
	Name                                      string
	Location, Component                       int
	BuiltIn                                   ir.BuiltIn
	Off, N                                    int
	Kind                                      IOKind
	Flat, NoPerspective, Centroid, SampleRate bool
}

func (c *compiler) ioOf(g *ir.Global, off, n int) IO {
	io := IO{Name: g.Name, Location: g.Location, Component: g.Component, BuiltIn: g.BuiltIn, Off: off, N: n,
		Flat: g.Flat, NoPerspective: g.NoPerspective, Centroid: g.Centroid, SampleRate: g.Sample}
	if k, ok := kindOf(g.Pointee); ok {
		switch {
		case k == kBool:
			io.Kind = IOBool
		case k.isFloat():
			io.Kind = IOFloat
		case k.isSigned():
			io.Kind = IOSint
		default:
			io.Kind = IOUint
		}
	}
	return io
}

// Stage is a compiled vertex or pixel entry point. It is immutable and safe for concurrent use; each goroutine
// makes its own [Invoker].
type Stage struct{ p *Program }

// CompileStage builds the vertex or fragment entry point named entry. Errors match ErrUnsupported as for [Compile].
func CompileStage(mod *ir.Module, entry string, stage ir.Stage, lim Limits) (*Stage, error) {
	if stage == ir.StageCompute {
		return nil, fmt.Errorf("irexec: CompileStage takes a vertex or fragment entry point")
	}
	p, err := compileEntry(mod, entry, stage, lim)
	if err != nil {
		return nil, err
	}
	return &Stage{p: p}, nil
}

// Inputs lists the input variables the stage uses, in module order.
func (s *Stage) Inputs() []IO { return s.p.ioIn }

// Outputs lists the output variables the stage uses, in module order.
func (s *Stage) Outputs() []IO { return s.p.ioOut }

// Resources lists the bindings the entry point uses.
func (s *Stage) Resources() []ResourceInfo { return s.p.resources }

// EarlyTests is not tracked: the rasterizer always runs the depth test after the shader when the shader writes depth
// or discards, and before it otherwise (the results are the same, Vulkan 1.3 27.7).
func (s *Stage) WritesDepth() bool {
	for _, o := range s.p.ioOut {
		if o.BuiltIn == ir.BuiltInFragDepth {
			return true
		}
	}
	return false
}

// MaxStageBranches bounds the branches one invocation takes, so a shader that spins ends the submission.
const MaxStageBranches = 1 << 26

// Invoker runs invocations of one stage with one set of bindings. It is not safe for concurrent use.
type Invoker struct {
	g   *group
	all []thread
}

// NewInvoker binds the job's resources, images, samplers and push constants (its group counts are ignored) and makes room
// for four lanes. Vertex shaders use one lane, pixel shaders up to four.
func (s *Stage) NewInvoker(job *Job) *Invoker {
	res, views, smps := s.p.gather(job)
	g := &group{p: s.p, res: res, views: views, smps: smps, push: job.Push, S: 4, maxSteps: MaxStageBranches, stop: job.Stop}
	g.wg = [3]int{1, 1, 1}
	g.counts = [3]uint32{1, 1, 1}
	v := &Invoker{g: g, all: make([]thread, 4)}
	for i := range v.all {
		v.all[i] = newThread(s.p)
	}
	g.threads = v.all
	return v
}

// In returns the input slots of a lane: the caller writes them before Run.
func (v *Invoker) In(lane int) []uint64 { return v.all[lane].imem }

// Out returns the output slots of a lane after Run.
func (v *Invoker) Out(lane int) []uint64 { return v.all[lane].omem }

// Killed reports whether the lane executed a discard in the last Run.
func (v *Invoker) Killed(lane int) bool { return v.all[lane].killed }

// Run executes lanes 0..n-1 (n is 1 to 4), in lock step across derivative and wave operations.
func (v *Invoker) Run(n int) error {
	g := v.g
	g.threads = v.all[:n]
	g.n = n
	g.wg[0] = n
	defer func() { g.threads = v.all }()
	return g.schedule()
}

// F32 is the slot of a 32-bit float.
func F32(f float32) uint64 { return uint64(math.Float32bits(f)) }

// ToF32 reads a 32-bit float slot.
func ToF32(s uint64) float32 { return math.Float32frombits(uint32(s)) }

// quadValue returns the lane l's register block at slot a, or the fallback thread's when l is not waiting.
func quadLane(ps []*thread, s, l int) *thread {
	for _, t := range ps {
		if t.lid-s == l {
			return t
		}
	}
	return nil
}

// resolveDeriv computes a derivative instruction for the lanes waiting at it (Vulkan 1.3 15.9). Fine derivatives
// difference a lane with its neighbour in the same row or column; coarse ones use the quad's top row and left column.
func (g *group) resolveDeriv(in *inst, s int) {
	ps := g.ps
	n := int(in.n)
	k := in.k
	diff := func(t *thread, l int, y bool, coarse bool) {
		var lo, hi int
		switch {
		case !y && coarse:
			lo, hi = 0, 1
		case !y:
			lo, hi = l&2, l&2|1
		case coarse:
			lo, hi = 0, 2
		default:
			lo, hi = l&1, l&1|2
		}
		a, b := quadLane(ps, s, lo), quadLane(ps, s, hi)
		for j := 0; j < n; j++ {
			var d float64
			if a != nil && b != nil {
				d = float64(fget(k, b.regs[int(in.a)+j]) - fget(k, a.regs[int(in.a)+j]))
			}
			t.tmpD[j] = d
		}
	}
	for _, t := range ps {
		l := t.lid - s
		switch ir.Deriv(in.sub) {
		case ir.DerivDdx, ir.DerivDdxFine, ir.DerivDdxCoarse:
			diff(t, l, false, ir.Deriv(in.sub) == ir.DerivDdxCoarse)
			for j := 0; j < n; j++ {
				t.dres[j] = fset(k, t.tmpD[j])
			}
		case ir.DerivDdy, ir.DerivDdyFine, ir.DerivDdyCoarse:
			diff(t, l, true, ir.Deriv(in.sub) == ir.DerivDdyCoarse)
			for j := 0; j < n; j++ {
				t.dres[j] = fset(k, t.tmpD[j])
			}
		default: // fwidth
			diff(t, l, false, false)
			var ax [4]float64
			copy(ax[:], t.tmpD[:])
			diff(t, l, true, false)
			for j := 0; j < n; j++ {
				t.dres[j] = fset(k, float64(math.Abs(ax[j])+math.Abs(t.tmpD[j])))
			}
		}
	}
	// Results are written after every lane has read its neighbours' arguments.
	for _, t := range ps {
		for j := 0; j < n; j++ {
			t.regs[int(in.dst)+j] = t.dres[j]
		}
	}
}

// viewSampler finds the view and sampler a texture instruction names in thread t.
func (g *group) viewSampler(ti *texInfo, a []int32, regs []uint64) (*texel.View, *texel.Sampler) {
	var v *texel.View
	var s *texel.Sampler
	if vi := resIndex(regs[a[0]], len(g.views)); vi >= 0 {
		v = g.views[vi]
	}
	if si := resIndex(regs[a[1]], len(g.smps)); si >= 0 {
		s = g.smps[si]
	}
	return v, s
}

// resolveImplicit runs an implicit-derivative texture operation (Sample, SampleBias, SampleCmp, QueryLod) for the lanes
// waiting at it: the level of detail comes from the quad's coordinate differences (Vulkan 1.3 16.8 and 15.9).
func (g *group) resolveImplicit(in *inst, s int) {
	ti := in.tex
	a := in.list
	ps := g.ps
	dims := ti.dims
	if ti.cube {
		dims = 3
	}
	type lane struct {
		cf [4]float64
	}
	var coords [4]lane
	var have [4]bool
	for _, t := range ps {
		l := t.lid - s
		coords[l].cf = t.readCoordF(t.regs, a[2], ti.coordN)
		have[l] = true
	}
	for _, t := range ps {
		l := t.lid - s
		regs := t.regs
		v, smp := g.viewSampler(ti, a, regs)
		dst := int(in.dst)
		if v == nil || smp == nil {
			clear(regs[dst : dst+int(in.n)])
			continue
		}
		grad := func(lo, hi int) [3]float64 {
			var d [3]float64
			if have[lo] && have[hi] {
				for i := 0; i < dims; i++ {
					d[i] = float64(coords[hi].cf[i] - coords[lo].cf[i])
				}
			}
			return d
		}
		dx := grad(l&2, l&2|1)
		dy := grad(l&1, l&1|2)
		r := ti.request(coords[l].cf)
		fcls := v.Img.Format.Class()
		switch ti.op {
		case ir.OpTexSample:
			putTexel(regs, dst, ti.res, fcls, v.SampleGrad(smp, r, dx, dy))
		case ir.OpTexSampleBias:
			putTexel(regs, dst, ti.res, fcls, v.SampleBias(smp, r, dx, dy, fget(kF32, regs[a[3]])))
		case ir.OpTexSampleCmp:
			r.Compare, r.Ref = true, fget(kF32, regs[a[3]])
			regs[dst] = fset(ti.res, v.SampleGrad(smp, r, dx, dy).F[0])
		case ir.OpTexQueryLod:
			c, raw := v.QueryLod(smp, r, dx, dy)
			regs[dst] = fset(kF32, c)
			regs[dst+1] = fset(kF32, raw)
		}
	}
}
