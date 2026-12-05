package cpu

import (
	"fmt"
	"sync/atomic"

	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
	"recursiveai.org/go/onegpu/internal/texel"
)

// The CPU backend runs a compute pipeline by decoding the IR blob of the shader (oneshader's serialized intermediate
// representation) and interpreting it with internal/irexec. Workgroups run on goroutines; a submission finishes before
// Submit returns, so a pass sees every write of the passes before it.

var _ driver.ComputeDevice = (*device)(nil)

type pipelineLayout struct {
	bindings []driver.Binding
	push     uint32
}

func (l *pipelineLayout) Close() error { return nil }

type computePipeline struct {
	prog   *irexec.Program
	layout *pipelineLayout
}

func (p *computePipeline) ReportedWorkgroupMemoryBytes() uint32 { return 0 }
func (p *computePipeline) Close() error                         { return nil }

type bindGroup struct {
	set      uint32
	entries  map[uint32][]driver.BufferRange
	views    map[uint32][]*texel.View
	samplers map[uint32][]*texel.Sampler
}

func (g *bindGroup) Close() error { return nil }

// maxBranches bounds the branches one invocation takes (about a minute of looping); a shader that spins ends the
// submission with a command failure instead of hanging it.
var maxBranches uint64 = 1 << 31

// irLimits bound the module a pipeline decodes: a shader is untrusted input.
var irLimits = ir.Limits{}

func (d *device) CreatePipelineLayout(desc driver.PipelineLayoutDesc) (driver.PipelineLayout, error) {
	return &pipelineLayout{bindings: append([]driver.Binding(nil), desc.Bindings...), push: desc.PushSize}, nil
}

func (d *device) CreateComputePipeline(desc driver.ComputePipelineDesc) (driver.ComputePipeline, error) {
	code := desc.Code[driver.CodeIR]
	if len(code) == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected an IR blob; actual none"}
	}
	mod, err := ir.DecodeWith(code, irLimits)
	if err != nil {
		return nil, &driver.InvalidError{Arg: "shader", Msg: err.Error()}
	}
	entry := desc.Function[driver.CodeIR]
	if entry == "" {
		entry = desc.Entry
	}
	prog, err := irexec.Compile(mod, entry, irexec.Limits{})
	if err != nil {
		if what := irexec.Unsupported(err); what != "" {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderOperation, Detail: "expected " + what + "; actual the CPU backend does not run it"}
		}
		return nil, &driver.InvalidError{Arg: "shader", Msg: err.Error()}
	}
	lay := desc.Layout.(*pipelineLayout)
	for _, r := range prog.Resources() {
		found := false
		for _, b := range lay.bindings {
			if b.Set == r.Set && b.Binding == r.Binding {
				found = b.Count >= r.Count && bindingMatches(b.Kind, r)
			}
		}
		if !found {
			return nil, &driver.InvalidError{Arg: "layout", Msg: fmt.Sprintf("has no matching binding at set %d binding %d for %s", r.Set, r.Binding, r.Name)}
		}
	}
	// The code's own workgroup size is what runs; desc.Workgroup is the reflection's copy and may be edited by the caller.
	return &computePipeline{prog: prog, layout: lay}, nil
}

// bindingMatches reports whether a layout binding of kind k can hold the descriptors the program declares.
func bindingMatches(k driver.BindingKind, r irexec.ResourceInfo) bool {
	switch r.Kind {
	case irexec.ResImage:
		if r.Image.Storage {
			return k == driver.BindingStorageTexture
		}
		return k == driver.BindingSampledTexture
	case irexec.ResSampler:
		return k == driver.BindingSampler
	}
	return (k == driver.BindingConstantBuffer) == r.Uniform && k != driver.BindingSampledTexture && k != driver.BindingSampler && k != driver.BindingStorageTexture
}

// imageFits reports whether a view has the shape the shader's image type was compiled for, else says what differs.
func imageFits(info irexec.ImageInfo, v *texel.View) string {
	want := info.ViewKind()
	if v.Kind != want {
		return fmt.Sprintf("is a %s view but the shader declares a %s image", v.Kind, want)
	}
	if info.MS != (v.Img.Samples > 1) {
		return "and the shader disagree about multisampling"
	}
	if info.Storage && v.MipCount != 1 {
		return "is a storage binding of more than one level"
	}
	return ""
}

func (d *device) CreateBindGroup(desc driver.BindGroupDesc) (driver.BindGroup, error) {
	g := &bindGroup{set: desc.Set, entries: map[uint32][]driver.BufferRange{}, views: map[uint32][]*texel.View{}, samplers: map[uint32][]*texel.Sampler{}}
	for _, e := range desc.Entries {
		g.entries[e.Binding] = append([]driver.BufferRange(nil), e.Buffers...)
		for _, tv := range e.Textures {
			g.views[e.Binding] = append(g.views[e.Binding], &texel.View{Img: tv.Texture.(*texture).img, Kind: tv.Kind,
				BaseMip: int(tv.BaseMip), MipCount: int(tv.MipCount), BaseLayer: int(tv.BaseLayer), LayerCount: int(tv.LayerCount)})
		}
		for _, sm := range e.Samplers {
			g.samplers[e.Binding] = append(g.samplers[e.Binding], sm.(*sampler).s)
		}
	}
	return g, nil
}

func (d *device) CreateQuerySet(count uint32) (driver.QuerySet, error) {
	return nil, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp queries; actual the CPU backend has no GPU clock"}
}

func (d *device) ReadQueries(set driver.QuerySet, first uint32, into []uint64) (bool, error) {
	return false, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp queries; actual the CPU backend has no GPU clock"}
}

// runPass runs the dispatches of a pass in order. d.mu is held, so no other call sees a half-run pass.
func (d *device) runPass(rs *runState, p driver.ComputePass) error {
	for i := range p.Dispatches {
		if err := d.runDispatch(rs, &p.Dispatches[i]); err != nil {
			return fmt.Errorf("%w: %w", driver.ErrCommandFailed, err)
		}
	}
	return nil
}

func (d *device) runDispatch(rs *runState, dp *driver.Dispatch) error {
	pl := dp.Pipeline.(*computePipeline)
	counts := dp.Count
	if dp.Indirect != nil {
		b := dp.Indirect.(*buffer)
		var rec [12]byte
		if dp.IndirectOffset+12 > b.size {
			return nil
		}
		getBytes(b.words, dp.IndirectOffset, rec[:])
		for i := range counts {
			counts[i] = uint32(rec[4*i]) | uint32(rec[4*i+1])<<8 | uint32(rec[4*i+2])<<16 | uint32(rec[4*i+3])<<24
		}
		// The device limit applies to indirect counts too; the root could not check them while recording.
		for _, c := range counts {
			if c > capabilities().Compute.MaxWorkgroupCount {
				return nil
			}
		}
	}
	jt := buildTables(pl.layout, dp.Groups)
	if err := jt.checkImages(pl.prog.Resources()); err != nil {
		return err
	}
	return pl.prog.Run(jt.job(counts, dp.Push, &rs.flag))
}

// jobTables are the buffers, views and samplers of the bound groups, by (set, binding), with dynamic offsets applied.
type jobTables struct {
	table     map[tkey][]irexec.Resource
	viewTable map[tkey][]*texel.View
	smpTable  map[tkey][]*texel.Sampler
}

type tkey struct{ set, binding uint32 }

func buildTables(layout *pipelineLayout, groups []driver.BoundGroup) *jobTables {
	type key = tkey
	table := map[key][]irexec.Resource{}
	viewTable := map[key][]*texel.View{}
	smpTable := map[key][]*texel.Sampler{}
	for _, g := range groups {
		bg := g.Group.(*bindGroup)
		dyn := 0
		for _, b := range layout.bindings {
			if b.Set != g.Set {
				continue
			}
			var off uint64
			if b.Dynamic {
				if dyn < len(g.Offsets) {
					off = uint64(g.Offsets[dyn])
				}
				dyn++
			}
			rs := make([]irexec.Resource, 0, len(bg.entries[b.Binding]))
			for _, r := range bg.entries[b.Binding] {
				buf := r.Buffer.(*buffer)
				rs = append(rs, irexec.Resource{Words: buf.words, Off: r.Offset + off, Len: r.Size})
			}
			table[key{b.Set, b.Binding}] = rs
			viewTable[key{b.Set, b.Binding}] = bg.views[b.Binding]
			smpTable[key{b.Set, b.Binding}] = bg.samplers[b.Binding]
		}
	}
	return &jobTables{table, viewTable, smpTable}
}

// checkImages refuses a view whose shape differs from the image type a shader declares.
func (jt *jobTables) checkImages(res []irexec.ResourceInfo) error {
	for _, ri := range res {
		if ri.Kind != irexec.ResImage {
			continue
		}
		for i, v := range jt.viewTable[tkey{ri.Set, ri.Binding}] {
			if i < int(ri.Count) {
				if why := imageFits(ri.Image, v); why != "" {
					return fmt.Errorf("the texture bound to %s (set %d binding %d) %s", ri.Name, ri.Set, ri.Binding, why)
				}
			}
		}
	}
	return nil
}

func (jt *jobTables) job(counts [3]uint32, push []byte, stop *atomic.Bool) *irexec.Job {
	table, viewTable, smpTable := jt.table, jt.viewTable, jt.smpTable
	type key = tkey
	return &irexec.Job{
		Groups:       counts,
		Push:         push,
		SubgroupSize: subgroupSize,
		MaxBranches:  maxBranches,
		Stop:         stop,
		Image: func(set, binding, index uint32) *texel.View {
			if vs := viewTable[key{set, binding}]; int(index) < len(vs) {
				return vs[index]
			}
			return nil
		},
		Sampler: func(set, binding, index uint32) *texel.Sampler {
			if ss := smpTable[key{set, binding}]; int(index) < len(ss) {
				return ss[index]
			}
			return nil
		},
		Resource: func(set, binding, index uint32) (irexec.Resource, bool) {
			rs := table[key{set, binding}]
			if int(index) >= len(rs) {
				return irexec.Resource{}, false
			}
			return rs[index], true
		},
	}
}
