package irexec_test

import (
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/internal/irexec"
)

func compilePixel(t testing.TB, src string) *irexec.Stage {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("p.hlsl"), oneshader.WithTargets(oneshader.TargetIR),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "main", Stage: oneshader.StagePixel}))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	b, _ := res.Find("main", oneshader.TargetIR)
	m, err := ir.Decode(b.Data)
	if err != nil {
		t.Fatal(err)
	}
	s, err := irexec.CompileStage(m, "main", ir.StageFragment, irexec.Limits{})
	if err != nil {
		t.Fatalf("CompileStage: %v", err)
	}
	return s
}

// A pixel shader sees its quad neighbours: ddx/ddy of a per-lane value are the differences across the quad, and discard
// kills only the lane that executes it (Vulkan 1.3 15.9, derivative operations).
func TestPixelQuadDerivativesAndDiscard(t *testing.T) {
	s := compilePixel(t, `
float4 main([[vk::location(0)]] float2 uv : TEXCOORD0) : SV_Target
{
    float dx = ddx(uv.x);
    float dy = ddy(uv.y);
    if (uv.x > 2.5 && uv.y > 0.5) discard;
    return float4(dx, dy, uv.x, uv.y);
}`)
	var uv *irexec.IO
	for i, in := range s.Inputs() {
		if in.Location == 0 {
			uv = &s.Inputs()[i]
		}
	}
	if uv == nil {
		t.Fatal("no location 0 input")
	}
	inv := s.NewInvoker(&irexec.Job{})
	// Lane = x&1 | (y&1)<<1; uv.x grows by 3 across the quad, uv.y by 2 down it.
	for lane := 0; lane < 4; lane++ {
		in := inv.In(lane)
		in[uv.Off] = irexec.F32(float32(lane&1) * 3)
		in[uv.Off+1] = irexec.F32(float32(lane>>1) * 2)
	}
	if err := inv.Run(4); err != nil {
		t.Fatal(err)
	}
	var out *irexec.IO
	for i, o := range s.Outputs() {
		if o.Location == 0 {
			out = &s.Outputs()[i]
		}
	}
	for lane := 0; lane < 4; lane++ {
		killed := lane == 3 // uv = (3, 2): the only lane with x > 2.5 and y > 0.5
		if inv.Killed(lane) != killed {
			t.Errorf("lane %d killed = %v, want %v", lane, inv.Killed(lane), killed)
		}
		if killed {
			continue
		}
		o := inv.Out(lane)
		got := [2]float32{irexec.ToF32(o[out.Off]), irexec.ToF32(o[out.Off+1])}
		if got != [2]float32{3, 2} {
			t.Errorf("lane %d: (ddx, ddy) = %v, want (3, 2)", lane, got)
		}
	}
}

// A compute entry point is not a stage.
func TestCompileStageRefusesCompute(t *testing.T) {
	if _, err := irexec.CompileStage(&ir.Module{}, "main", ir.StageCompute, irexec.Limits{}); err == nil {
		t.Fatal("CompileStage accepted a compute stage")
	}
}
