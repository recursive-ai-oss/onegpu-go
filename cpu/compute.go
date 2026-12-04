package cpu

import (
	"fmt"

	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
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
	set     uint32
	entries map[uint32][]driver.BufferRange
}

func (g *bindGroup) Close() error { return nil }

// maxBranches bounds the branches one invocation takes (about a minute of looping); a shader that spins ends the
// submission with a command failure instead of hanging it.
const maxBranches = 1 << 31

// irLimits bound the module a pipeline decodes: a shader is untrusted input.
var irLimits = ir.Limits{}

func (d *device) CreatePipelineLayout(desc driver.PipelineLayoutDesc) (driver.PipelineLayout, error) {
	return &pipelineLayout{bindings: append([]driver.Binding(nil), desc.Bindings...), push: desc.PushSize}, nil
}

func (d *device) CreateComputePipeline(desc driver.ComputePipelineDesc) (driver.ComputePipeline, error) {
	code := desc.Code[driver.CodeIR]
	if len(code) == 0 {
		return nil, &driver.UnsupportedError{Capability: "ShaderCode", Expected: "an IR blob", Actual: "none"}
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
			return nil, &driver.UnsupportedError{Capability: "ShaderOperation", Expected: what, Actual: "the CPU backend does not run it"}
		}
		return nil, &driver.InvalidError{Arg: "shader", Msg: err.Error()}
	}
	lay := desc.Layout.(*pipelineLayout)
	for _, r := range prog.Resources() {
		found := false
		for _, b := range lay.bindings {
			if b.Set == r.Set && b.Binding == r.Binding {
				found = b.Count >= r.Count && (b.Kind == driver.BindConstantBuffer) == r.Uniform
			}
		}
		if !found {
			return nil, &driver.InvalidError{Arg: "layout", Msg: fmt.Sprintf("has no matching binding at set %d binding %d for %s", r.Set, r.Binding, r.Name)}
		}
	}
	// The code's own workgroup size is what runs; desc.Workgroup is the reflection's copy and may be edited by the caller.
	return &computePipeline{prog: prog, layout: lay}, nil
}

func (d *device) CreateBindGroup(desc driver.BindGroupDesc) (driver.BindGroup, error) {
	g := &bindGroup{set: desc.Set, entries: map[uint32][]driver.BufferRange{}}
	for _, e := range desc.Entries {
		g.entries[e.Binding] = append([]driver.BufferRange(nil), e.Buffers...)
	}
	return g, nil
}

func (d *device) CreateQuerySet(count uint32) (driver.QuerySet, error) {
	return nil, &driver.UnsupportedError{Capability: "Timestamps", Expected: "timestamp queries", Actual: "the CPU backend has no GPU clock"}
}

func (d *device) ReadQueries(set driver.QuerySet, first uint32, into []uint64) (bool, error) {
	return false, &driver.UnsupportedError{Capability: "Timestamps", Expected: "timestamp queries", Actual: "the CPU backend has no GPU clock"}
}

// runPass runs the dispatches of a pass in order. d.mu is held, so no other call sees a half-run pass.
func (d *device) runPass(p driver.ComputePass) error {
	for i := range p.Dispatches {
		if err := d.runDispatch(&p.Dispatches[i]); err != nil {
			return fmt.Errorf("%w: %v", driver.ErrCommandFailed, err)
		}
	}
	return nil
}

func (d *device) runDispatch(dp *driver.Dispatch) error {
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
	// Resolve every bound range, moving dynamic bindings by their offsets.
	type key struct{ set, binding uint32 }
	table := map[key][]irexec.Resource{}
	for _, g := range dp.Groups {
		bg := g.Group.(*bindGroup)
		dyn := 0
		for _, b := range pl.layout.bindings {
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
		}
	}
	return pl.prog.Run(&irexec.Job{
		Groups:       counts,
		Push:         dp.Push,
		SubgroupSize: subgroupSize,
		MaxBranches:  maxBranches,
		Resource: func(set, binding, index uint32) (irexec.Resource, bool) {
			rs := table[key{set, binding}]
			if int(index) >= len(rs) {
				return irexec.Resource{}, false
			}
			return rs[index], true
		},
	})
}
