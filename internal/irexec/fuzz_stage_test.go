package irexec_test

import (
	"strings"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/internal/irexec"
)

// FuzzStage compiles and runs the vertex and pixel entry points of a decoded module the way the rasterizer does: inputs
// written into the invocation's slots, up to four lanes in lock step.
func FuzzStage(f *testing.F) {
	for _, c := range []struct {
		src, entry string
		stage      oneshader.Stage
	}{
		{`struct V { float4 p : SV_Position; float2 uv : TEXCOORD0; }; V main([[vk::location(0)]] float3 pos : POSITION, uint id : SV_VertexID) { V v; v.p = float4(pos, 1) * (1 + id); v.uv = pos.xy; return v; }`, "main", oneshader.StageVertex},
		{`float4 main([[vk::location(0)]] float2 uv : TEXCOORD0) : SV_Target { float dx = ddx(uv.x); if (uv.x > 2.5) discard; return float4(dx, ddy(uv.y), uv.x, uv.y); }`, "main", oneshader.StagePixel},
		{`[[vk::binding(0, 0)]] Texture2D<float4> T; [[vk::binding(1, 0)]] SamplerState S; float4 main([[vk::location(0)]] float2 uv : TEXCOORD0) : SV_Target { return T.Sample(S, uv) + T.SampleBias(S, uv, 1.0); }`, "main", oneshader.StagePixel},
		{`struct O { float4 c : SV_Target; float d : SV_Depth; }; O main(float4 p : SV_Position, bool ff : SV_IsFrontFace, uint s : SV_SampleIndex) { O o; o.c = p * (ff ? 1 : 2) + s; o.d = saturate(p.z); return o; }`, "main", oneshader.StagePixel},
	} {
		res, err := oneshader.Compile([]byte(c.src), oneshader.WithName("s.hlsl"), oneshader.WithTargets(oneshader.TargetIR), oneshader.WithEntryPoints(oneshader.EntryRequest{Name: c.entry, Stage: c.stage}))
		if err != nil {
			f.Fatal(err)
		}
		b, _ := res.Find(c.entry, oneshader.TargetIR)
		f.Add(b.Data, []byte{1, 2, 3, 4, 5, 6, 7, 8}, uint8(4))
	}
	f.Fuzz(func(t *testing.T, data, inputs []byte, lanes uint8) {
		m, err := ir.DecodeWith(data, ir.Limits{})
		if err != nil {
			return
		}
		for _, e := range m.Entries {
			if e.Stage == ir.StageCompute {
				continue
			}
			s, err := irexec.CompileStage(m, e.Name, e.Stage, irexec.Limits{MaxInsts: 1 << 14, MaxSlots: 1 << 10, MaxInvocations: 64, MaxResources: 16})
			if err != nil {
				continue
			}
			buf := newBuf(64)
			img, smp := fuzzViews(s.Resources())
			inv := s.NewInvoker(&irexec.Job{Push: make([]byte, 16), Image: img, Sampler: smp,
				Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return buf.res(), true }})
			n := 1 + int(lanes)%4
			if e.Stage == ir.StageVertex {
				n = 1
			}
			for lane := 0; lane < n; lane++ {
				in := inv.In(lane)
				for i := range in {
					if len(inputs) > 0 {
						in[i] = uint64(inputs[(i+lane)%len(inputs)]) * 0x01010101
					}
				}
			}
			if err := inv.Run(n); err != nil && strings.Contains(err.Error(), "internal error") {
				t.Fatal(err)
			}
			for lane := 0; lane < n; lane++ {
				_ = inv.Out(lane)
				_ = inv.Killed(lane)
			}
		}
	})
}

// fzRunModule compiles every entry point of m with small limits and runs it on small bindings; a failure that reports an
// internal error is a bug, everything else is a refusal or a shader that misbehaves in the way shaders may.
func fzRunModule(t *testing.T, m *ir.Module, inputs []byte) {
	for _, e := range m.Entries {
		// Small limits keep an input quick; the top bit of the first input byte asks for the library's own limits, which
		// is what the backend compiles with.
		lim := irexec.Limits{MaxInsts: 1 << 14, MaxSlots: 1 << 10, MaxInvocations: 64, MaxResources: 16}
		if len(inputs) > 0 && inputs[0]&0x80 != 0 {
			lim = irexec.Limits{}
		}
		buf := newBuf(64)
		if e.Stage == ir.StageCompute {
			p, err := irexec.Compile(m, e.Name, lim)
			if err != nil {
				continue
			}
			img, smp := fuzzJob(p)
			err = p.Run(&irexec.Job{Groups: [3]uint32{2, 1, 1}, Workers: 1, MaxBranches: 2000, Push: make([]byte, 16), Image: img, Sampler: smp,
				Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return buf.res(), true }})
			if err != nil && strings.Contains(err.Error(), "internal error") {
				t.Fatal(err)
			}
			continue
		}
		s, err := irexec.CompileStage(m, e.Name, e.Stage, lim)
		if err != nil {
			continue
		}
		img, smp := fuzzViews(s.Resources())
		inv := s.NewInvoker(&irexec.Job{Push: make([]byte, 16), Image: img, Sampler: smp,
			Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return buf.res(), true }})
		n := 4
		if e.Stage == ir.StageVertex {
			n = 1
		}
		for lane := 0; lane < n; lane++ {
			in := inv.In(lane)
			for i := range in {
				if len(inputs) > 0 {
					in[i] = uint64(inputs[(i+lane)%len(inputs)]) * 0x01010101
				}
			}
		}
		if err := inv.Run(n); err != nil && strings.Contains(err.Error(), "internal error") {
			t.Fatal(err)
		}
	}
}

// FuzzIRText mutates the text form of compiled modules: most mutants still parse and verify, so the compiler and the
// executor see many valid but unusual modules (odd types, widths, control flow) that byte mutation of the binary form
// rarely reaches.
func FuzzIRText(f *testing.F) {
	for _, c := range []struct {
		src, entry string
		stage      oneshader.Stage
	}{
		{`[[vk::binding(0, 0)]] RWStructuredBuffer<uint> O; [numthreads(8, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { O[id.x] = id.x * 3 + 1; }`, "main", oneshader.StageCompute},
		{`[[vk::binding(0, 0)]] RWStructuredBuffer<float> O; groupshared float t[16]; [numthreads(16, 1, 1)] void main(uint3 id : SV_DispatchThreadID, uint3 g : SV_GroupThreadID) { t[g.x] = sqrt((float)id.x); GroupMemoryBarrierWithGroupSync(); O[id.x] = t[15 - g.x] + WaveActiveSum(1.0); }`, "main", oneshader.StageCompute},
		{`[[vk::binding(0, 0)]] RWStructuredBuffer<uint> O; [numthreads(4, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { uint s = 0; for (uint i = 0; i < 10; i++) { InterlockedAdd(O[i % 3], i, s); } O[3] = s; }`, "main", oneshader.StageCompute},
		{`struct V { float4 p : SV_Position; float2 uv : TEXCOORD0; }; V main([[vk::location(0)]] float3 pos : POSITION, uint id : SV_VertexID) { V v; v.p = float4(pos, 1) * (1 + id); v.uv = pos.xy; return v; }`, "main", oneshader.StageVertex},
		{`[[vk::binding(0, 0)]] Texture2D<float4> T; [[vk::binding(1, 0)]] SamplerState S; float4 main([[vk::location(0)]] float2 uv : TEXCOORD0) : SV_Target { if (uv.x > 2.5) discard; return T.Sample(S, uv) + ddx(uv.x); }`, "main", oneshader.StagePixel},
	} {
		res, err := oneshader.Compile([]byte(c.src), oneshader.WithName("s.hlsl"), oneshader.WithTargets(oneshader.TargetIR), oneshader.WithEntryPoints(oneshader.EntryRequest{Name: c.entry, Stage: c.stage}))
		if err != nil {
			f.Fatal(err)
		}
		b, _ := res.Find(c.entry, oneshader.TargetIR)
		m, err := ir.Decode(b.Data)
		if err != nil {
			f.Fatal(err)
		}
		f.Add([]byte(ir.Print(m)), []byte{0x81, 2, 3, 4})
	}
	f.Fuzz(func(t *testing.T, text, inputs []byte) {
		m, err := ir.Parse(text)
		if err != nil {
			return
		}
		if err := ir.Verify(m); err != nil {
			return
		}
		fzRunModule(t, m, inputs)
	})
}
