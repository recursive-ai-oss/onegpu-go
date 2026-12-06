package onegpu_test

import (
	"regexp"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"
)

var cmpKernelName = regexp.MustCompile(`kernel\s+void\s+(\w+)\s*\(`)

// cmpShader compiles one compute entry point of HLSL source into the value a pipeline takes: SPIR-V and IR code, the
// workgroup size, the resources with their Vulkan slots, the push block and the features the compiler reports.
func cmpShader(t testing.TB, src, entry string) *shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithTargets(oneshader.TargetSPIRV, oneshader.TargetIR, oneshader.TargetMSL, oneshader.TargetDXIL),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: entry, Stage: oneshader.StageCompute}))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	var ep *oneshader.EntryPoint
	for i := range res.Reflection.EntryPoints {
		if res.Reflection.EntryPoints[i].Name == entry {
			ep = &res.Reflection.EntryPoints[i]
		}
	}
	if ep == nil {
		t.Fatal("no entry point")
	}
	e := &shader.Entry{Name: entry, Stage: shader.Compute, Workgroup: ep.WorkgroupSize, Features: ep.RequiredFeatures, Subgroups: ep.SubgroupOperations}
	if b, ok := res.Find(entry, oneshader.TargetSPIRV); ok {
		e.Blobs[shader.SPIRV] = b.Data
	}
	if b, ok := res.Find(entry, oneshader.TargetIR); ok {
		e.Blobs[shader.IR] = b.Data
	}
	// The same entry point for Metal, so a test that runs on every backend has code for each.
	// And for Direct3D 12.
	if b, ok := res.Find(entry, oneshader.TargetDXIL); ok {
		e.Blobs[shader.DXIL] = b.Data
	}
	if b, ok := res.Find(entry, oneshader.TargetMSL); ok {
		e.Blobs[shader.MSL] = b.Data
		if m := cmpKernelName.FindSubmatch(b.Data); m != nil {
			e.MSLFunction = string(m[1])
		}
	}
	for _, used := range ep.UsedResources {
		for _, r := range res.Reflection.Resources {
			if r.Name == used {
				sr := shader.Resource{Name: r.Name, Kind: r.Kind, Count: r.Count, Stages: shader.StagesCompute}
				for _, sl := range r.Slots {
					if sl.Target == oneshader.TargetSPIRV || sl.Target == oneshader.TargetMSL || sl.Target == oneshader.TargetDXIL {
						sr.Slots[sl.Target] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
					}
				}
				e.Used = append(e.Used, sr)
			}
		}
	}
	if ep.PushConstant != "" {
		for _, p := range res.Reflection.PushConstants {
			if p.Name == ep.PushConstant {
				e.Push = &shader.PushBlock{Name: p.Name, Size: p.Layout.Size, Stages: shader.StagesCompute}
				for _, sl := range p.Slots {
					if sl.Target == oneshader.TargetMSL {
						e.Push.Slots[shader.MSL] = shader.Slot{Valid: true, Binding: sl.Binding}
					}
					if sl.Target == oneshader.TargetDXIL {
						e.Push.Slots[shader.DXIL] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
					}
				}
			}
		}
	}
	return e
}

const cmpAddSrc = `
struct P { uint count; uint add; };
[[vk::push_constant]] P pc;
[[vk::binding(0, 0)]] StructuredBuffer<uint> In;
[[vk::binding(1, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { if (id.x < pc.count) Out[id.x] = In[id.x] + pc.add; }
`
