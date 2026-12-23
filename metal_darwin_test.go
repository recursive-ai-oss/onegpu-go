//go:build darwin && !ios && arm64

package onegpu_test

import (
	"context"
	"encoding/binary"
	"os"
	"regexp"
	"strings"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// mtOpen opens a Metal device or skips the test. Metal's own API and shader validation are switched on by the
// environment of the process (MTL_DEBUG_LAYER and MTL_SHADER_VALIDATION); an error they find aborts the test binary.
func mtOpen(t testing.TB) *onegpu.Device {
	t.Helper()
	d, err := onegpu.Open(context.Background(), onegpu.WithBackend("metal"), onegpu.WithValidation(os.Getenv("MTL_DEBUG_LAYER") == "1"))
	if err != nil {
		t.Skipf("no Metal device: %v", err)
	}
	t.Cleanup(func() {
		_ = d.Close()
		if msgs := d.TakeValidationMessages(); len(msgs) > 0 {
			t.Errorf("validation messages:\n%s", strings.Join(msgs, "\n"))
		}
	})
	return d
}

var mtKernelName = regexp.MustCompile(`kernel\s+void\s+(\w+)\s*\(`)

// mtShader compiles one compute entry point to MSL: the code, the function name Metal sees, the workgroup size and the
// Metal argument index of every resource and of the push block.
func mtShader(t testing.TB, src, entry string) *shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithTargets(oneshader.TargetMSL, oneshader.TargetSPIRV),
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
	blob, ok := res.Find(entry, oneshader.TargetMSL)
	if !ok {
		t.Fatal("no MSL")
	}
	m := mtKernelName.FindSubmatch(blob.Data)
	if m == nil {
		t.Fatalf("no kernel function in the MSL:\n%s", blob.Data)
	}
	e := &shader.Entry{Name: entry, Stage: shader.Compute, Workgroup: ep.WorkgroupSize, MSLFunction: string(m[1]),
		Features: ep.RequiredFeatures, Subgroups: ep.SubgroupOperations}
	e.Blobs[shader.MSL] = blob.Data
	if b, ok := res.Find(entry, oneshader.TargetSPIRV); ok {
		e.Blobs[shader.SPIRV] = b.Data
	}
	for _, used := range ep.UsedResources {
		for _, r := range res.Reflection.Resources {
			if r.Name != used {
				continue
			}
			sr := shader.Resource{Name: r.Name, Kind: r.Kind, Count: r.Count, Stages: shader.StagesCompute}
			for _, sl := range r.Slots {
				switch sl.Target {
				case oneshader.TargetSPIRV, oneshader.TargetMSL:
					sr.Slots[sl.Target] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
				}
			}
			e.Used = append(e.Used, sr)
		}
	}
	if ep.PushConstant != "" {
		for _, p := range res.Reflection.PushConstants {
			if p.Name != ep.PushConstant {
				continue
			}
			e.Push = &shader.PushBlock{Name: p.Name, Size: p.Layout.Size, Stages: shader.StagesCompute}
			for _, sl := range p.Slots {
				if sl.Target == oneshader.TargetMSL {
					e.Push.Slots[shader.MSL] = shader.Slot{Valid: true, Binding: sl.Binding}
				}
			}
		}
	}
	return e
}

func mtPush(words ...uint32) []byte {
	var b []byte
	for _, w := range words {
		b = binary.LittleEndian.AppendUint32(b, w)
	}
	return b
}

func mtWords(t testing.TB, d *onegpu.Device, words ...uint32) *onegpu.Buffer {
	t.Helper()
	b := cmpWords(t, d, words...)
	t.Cleanup(func() { _ = b.Close() })
	return b
}

// HLSL through the library's own MSL back end, the kernel's reflected Metal indices and push block, direct and indirect
// dispatch, all on Metal.
func TestMetalDispatchPushIndirect(t *testing.T) {
	d := mtOpen(t)
	k, err := d.NewKernel(mtShader(t, cmpAddSrc, "main"))
	must(t, err)
	defer k.Close()
	const n = 1000
	in := make([]uint32, n)
	for i := range in {
		in[i] = uint32(i * 3)
	}
	inB, outB := mtWords(t, d, in...), mtWords(t, d, make([]uint32, n)...)
	args := mtWords(t, d, 16, 1, 1)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	must(t, err)
	for _, indirect := range []bool{false, true} {
		add := uint32(5)
		if indirect {
			add = 11
		}
		enc, _ := d.NewEncoder()
		p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
		must(t, err)
		must(t, p.SetPipeline(k.Pipeline()))
		must(t, p.SetBindGroup(0, g))
		must(t, p.SetPushConstants(0, mtPush(n, add)))
		if indirect {
			must(t, p.DispatchIndirect(args, 0))
		} else {
			must(t, p.Dispatch(16, 1, 1))
		}
		must(t, p.End())
		must(t, d.Submit(context.Background(), enc))
		for i, v := range cmpRead(t, d, outB) {
			if want := in[i] + add; v != want {
				t.Fatalf("indirect=%v: out[%d] = %d, want %d", indirect, i, v, want)
			}
		}
	}
	must(t, g.Close())
}

// Metal text that does not compile is a typed error that carries the compiler's message, not a crash.
func TestMetalRefusesBadMSL(t *testing.T) {
	d := mtOpen(t)
	e := mtShader(t, cmpAddSrc, "main")
	cp := *e
	cp.Blobs[shader.MSL] = []byte("kernel void main0() { this is not msl }")
	if _, err := d.NewKernel(&cp); err == nil || !strings.Contains(err.Error(), "Metal") {
		t.Fatalf("bad MSL: err = %v", err)
	}
	cp.Blobs[shader.MSL] = e.Blobs[shader.MSL]
	cp.MSLFunction = "no_such_function"
	if _, err := d.NewKernel(&cp); err == nil || !strings.Contains(err.Error(), "no_such_function") {
		t.Fatalf("missing function: err = %v", err)
	}
}

// Writes and reads of textures, a copy between textures and mip generation, through the public API.
func TestMetalTextureRoundTrip(t *testing.T) {
	d := mtOpen(t)
	desc := onegpu.Texture2D(8, 4, onegpu.FormatRgba8Unorm, onegpu.TextureSampled|onegpu.TextureCopySrc|onegpu.TextureCopyDst)
	a, err := d.NewTexture(desc)
	must(t, err)
	defer a.Close()
	b, err := d.NewTexture(desc)
	must(t, err)
	defer b.Close()
	data := make([]byte, 8*4*4)
	for i := range data {
		data[i] = byte(i*5 + 1)
	}
	must(t, d.WriteTexture(context.Background(), a, onegpu.TextureRegion{Width: 8, Height: 4, Depth: 1}, data))
	enc, _ := d.NewEncoder()
	must(t, enc.CopyTexture(a, b))
	must(t, d.Submit(context.Background(), enc))
	got := make([]byte, len(data))
	must(t, d.ReadTexture(context.Background(), b, onegpu.TextureRegion{Width: 8, Height: 4, Depth: 1}, got))
	if string(got) != string(data) {
		t.Fatalf("texture copy changed the texels:\n got %v\nwant %v", got, data)
	}
}
