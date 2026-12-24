package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// rdShader compiles one vertex or pixel entry point of HLSL source into the value a pipeline takes.
func rdShader(t testing.TB, src, entry string, stage oneshader.Stage) *shader.Entry {
	t.Helper()
	return rdEntries(t, src, oneshader.EntryRequest{Name: entry, Stage: stage})[0]
}

// rdEntries compiles the entry points together, in one Compile call, and returns them in the order asked for.
func rdEntries(t testing.TB, src string, reqs ...oneshader.EntryRequest) []*shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithDXILPixelPosition(true), oneshader.WithTargets(oneshader.TargetSPIRV, oneshader.TargetIR, oneshader.TargetMSL, oneshader.TargetDXIL),
		oneshader.WithEntryPoints(reqs...))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	out := make([]*shader.Entry, len(reqs))
	for i, r := range reqs {
		out[i] = rdEntry(t, res, r.Name, r.Stage)
	}
	return out
}

func rdEntry(t testing.TB, res *oneshader.Result, entry string, stage oneshader.Stage) *shader.Entry {
	t.Helper()
	var ep *oneshader.EntryPoint
	for i := range res.Reflection.EntryPoints {
		if res.Reflection.EntryPoints[i].Name == entry {
			ep = &res.Reflection.EntryPoints[i]
		}
	}
	if ep == nil {
		t.Fatal("no entry point")
	}
	st := shader.Pixel
	switch stage {
	case oneshader.StageVertex:
		st = shader.Vertex
	case oneshader.StageCompute:
		st = shader.Compute
	}
	e := &shader.Entry{Name: entry, Stage: st, Features: shader.Features(ep.RequiredFeatures), Subgroups: shader.SubgroupOps(ep.SubgroupOperations)}
	if st == shader.Compute {
		e.Workgroup = ep.WorkgroupSize
	}
	if b, ok := res.Find(entry, oneshader.TargetSPIRV); ok {
		e.Blobs[shader.SPIRV] = b.Data
	}
	if b, ok := res.Find(entry, oneshader.TargetIR); ok {
		e.Blobs[shader.IR] = b.Data
	}
	// And for Direct3D 12.
	if b, ok := res.Find(entry, oneshader.TargetDXIL); ok {
		e.Blobs[shader.DXIL] = b.Data
	}
	if b, ok := res.Find(entry, oneshader.TargetMSL); ok {
		e.Blobs[shader.MSL] = b.Data
		e.MSLFunction = oneshader.MSLFunctionName(entry)
	}
	if stage == oneshader.StageVertex {
		e.VertexStride = ep.VertexStride
		for _, v := range ep.Inputs {
			if v.BuiltIn == oneshader.BuiltInNone && v.Location >= 0 {
				e.Attributes = append(e.Attributes, shader.VertexAttribute{Location: uint32(v.Location), Format: shader.VertexFormat(v.Format), Offset: v.Offset})
			}
		}
	}
	for _, used := range ep.UsedResources {
		for _, r := range res.Reflection.Resources {
			if r.Name == used {
				sr := shader.Resource{Name: r.Name, Kind: r.Kind, Count: r.Count, Stages: shader.StageSet(1) << st}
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
				e.Push = &shader.PushBlock{Name: p.Name, Size: p.Layout.Size, Stages: shader.StageSet(1) << st}
			}
		}
	}
	return e
}

// rdColorSrc writes a point size the front end leaves unmarked, at the location of the color: the rasterizer must
// still feed the pixel stage the color.
const rdColorSrc = `
struct VSIn { [[vk::location(0)]] float3 pos : POSITION; [[vk::location(1)]] float4 color : COLOR0; };
struct VSOut { float4 pos : SV_Position; [[vk::location(0)]] float4 color : COLOR0; [[vk::builtin("PointSize")]] float size : PSIZE; };
VSOut vs(VSIn i) { VSOut o; o.pos = float4(i.pos, 1.0); o.color = i.color; o.size = 1.0; return o; }
float4 ps([[vk::location(0)]] float4 color : COLOR0) : SV_Target { return color; }
`

// rdDevice opens the CPU device.
func rdDevice(t testing.TB) *onegpu.Device {
	t.Helper()
	d, err := onegpu.Open(context.Background(), onegpu.WithBackend("cpu"))
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { d.Close() })
	return d
}

func rdFloats(v ...float32) []byte {
	b := make([]byte, 4*len(v))
	for i, f := range v {
		u := mathFloat32bits(f)
		b[4*i], b[4*i+1], b[4*i+2], b[4*i+3] = byte(u), byte(u>>8), byte(u>>16), byte(u>>24)
	}
	return b
}

// exampleShaders compiles rdColorSrc's vertex and pixel entry points for the examples.
func exampleShaders() (vs, ps *shader.Entry) {
	t := &testing.T{}
	return rdShader(t, rdColorSrc, "vs", oneshader.StageVertex), rdShader(t, rdColorSrc, "ps", oneshader.StagePixel)
}
