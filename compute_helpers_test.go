package onegpu_test

import (
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"
)

// cmpShader compiles one compute entry point of HLSL source into the value a pipeline takes: SPIR-V and IR code, the
// workgroup size, the resources with their Vulkan slots, the push block and the features the compiler reports.
func cmpShader(t testing.TB, src, entry string) *shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithTargets(oneshader.TargetSPIRV, oneshader.TargetIR),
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
	e := &shader.Entry{Name: entry, Stage: shader.Compute, Workgroup: ep.WorkgroupSize, Features: shader.Features(ep.RequiredFeatures), Subgroups: shader.SubgroupOps(ep.SubgroupOperations)}
	if b, ok := res.Find(entry, oneshader.TargetSPIRV); ok {
		e.Blobs[shader.SPIRV] = b.Data
	}
	if b, ok := res.Find(entry, oneshader.TargetIR); ok {
		e.Blobs[shader.IR] = b.Data
	}
	for _, used := range ep.UsedResources {
		for _, r := range res.Reflection.Resources {
			if r.Name == used {
				sr := shader.Resource{Name: r.Name, Kind: shader.Kind(r.Kind), Count: r.Count, Stages: shader.StagesCompute}
				for _, sl := range r.Slots {
					if sl.Target == oneshader.TargetSPIRV {
						sr.Set, sr.Binding = sl.Set, sl.Binding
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
