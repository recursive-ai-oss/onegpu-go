package irexec_test

import (
	"slices"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/internal/irexec"
)

// One module holds every entry point of a compilation: each program takes the variables and resources that its own
// entry point reaches, through calls too, and no others.
func TestEntryPointInterfaceOfASharedModule(t *testing.T) {
	const src = `
[[vk::binding(0, 0)]] StructuredBuffer<float4> A;
[[vk::binding(1, 0)]] StructuredBuffer<float4> B;
[[vk::binding(2, 0)]] RWStructuredBuffer<uint> Out;
struct V { float4 pos : SV_Position; [[vk::location(1)]] float4 extra : TEXCOORD0; };
V vs() { V v; v.pos = B[0]; v.extra = B[1]; return v; }
[noinline] float4 inner() { return A[0]; }
[noinline] float4 outer() { return inner(); }
float4 ps() : SV_Target { return outer(); }
[numthreads(1, 1, 1)] void cs() { Out[0] = 1; }
`
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("s.hlsl"), oneshader.WithTargets(oneshader.TargetIR), oneshader.WithOptimize(false), // keep the calls
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "vs", Stage: oneshader.StageVertex},
			oneshader.EntryRequest{Name: "ps", Stage: oneshader.StagePixel}, oneshader.EntryRequest{Name: "cs", Stage: oneshader.StageCompute}))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	for _, entry := range []string{"vs", "ps", "cs"} {
		b, _ := res.Find(entry, oneshader.TargetIR)
		m, err := ir.Decode(b.Data)
		if err != nil {
			t.Fatal(err)
		}
		if len(m.Entries) != 3 || len(m.Funcs) < 5 {
			t.Fatalf("%s: the module has %d entry points and %d functions; the test needs a shared module with calls", entry, len(m.Entries), len(m.Funcs))
		}
		var bindings []uint32
		outputs := 0
		var list []irexec.ResourceInfo
		if entry == "cs" {
			p, err := irexec.Compile(m, entry, irexec.Limits{})
			if err != nil {
				t.Fatalf("%s: %v", entry, err)
			}
			list = p.Resources()
		} else {
			stage := ir.StageVertex
			if entry == "ps" {
				stage = ir.StageFragment
			}
			s, err := irexec.CompileStage(m, entry, stage, irexec.Limits{})
			if err != nil {
				t.Fatalf("%s: %v", entry, err)
			}
			list, outputs = s.Resources(), len(s.Outputs())
		}
		for _, r := range list {
			bindings = append(bindings, r.Binding)
		}
		want := map[string]struct {
			binding uint32
			outputs int
		}{"vs": {1, 2}, "ps": {0, 1}, "cs": {2, 0}}[entry]
		if !slices.Equal(bindings, []uint32{want.binding}) || outputs != want.outputs {
			t.Errorf("%s: bindings %v and %d outputs, want [%d] and %d", entry, bindings, outputs, want.binding, want.outputs)
		}
	}
}
