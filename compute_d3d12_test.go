//go:build windows && amd64 && !onegpu_nogpu

package onegpu_test

import (
	"context"
	"errors"
	"os"
	"strings"
	"testing"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// dxSkipNoAdapter is the one skip text of every Direct3D 12 test that finds no adapter: a CI run that must have WARP can match
// on it.
const dxSkipNoAdapter = "d3d12: no hardware or WARP adapter"

// dxOpen opens a Direct3D 12 device with the debug layer on when the machine has it. It uses the first hardware adapter and
// falls back to WARP, the software adapter, on a machine with none (a virtual machine without a GPU); it skips the test with
// dxSkipNoAdapter only when neither can be opened. ONEGPU_TEST_ADAPTER picks an adapter by name ("software" selects the
// software one). Closing the device at the end fails the test on any validation message, except the note that the debug
// layer is not installed (it is an optional Windows feature, and a test machine may lack it).
func dxOpen(t testing.TB) *onegpu.Device {
	t.Helper()
	opts := []onegpu.Option{onegpu.WithBackend("d3d12"), onegpu.WithValidation(os.Getenv("ONEGPU_TEST_NOVALIDATION") == "")}
	list, err := onegpu.Adapters(context.Background(), onegpu.Backend("d3d12"))
	if err != nil || len(list) == 0 {
		t.Skip(dxSkipNoAdapter)
	}
	if a := os.Getenv("ONEGPU_TEST_ADAPTER"); a != "" {
		opts = append(opts, tAdapter(a))
	} else {
		hw := false
		for _, a := range list {
			hw = hw || a.Kind != onegpu.AdapterSoftware
		}
		if !hw {
			opts = append(opts, onegpu.WithAdapterKind(onegpu.AdapterSoftware))
		}
	}
	d, err := onegpu.Open(context.Background(), opts...)
	if err != nil {
		if errors.Is(err, onegpu.ErrUnsupported) {
			t.Skip(dxSkipNoAdapter)
		}
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = d.Close()
		var bad []string
		for _, m := range d.TakeValidationMessages() {
			if !strings.HasPrefix(m, "validation was asked for but is unavailable") {
				bad = append(bad, m)
			}
		}
		if len(bad) > 0 {
			t.Errorf("validation messages:\n%s", strings.Join(bad, "\n"))
		}
	})
	return d
}

// dxShader compiles one compute entry point to DXIL with the registers the container assigns.
func dxShader(t testing.TB, src, entry string) *shader.Entry {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("test.hlsl"), oneshader.WithTargets(oneshader.TargetSPIRV, oneshader.TargetDXIL),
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
	for _, tg := range []struct {
		from oneshader.Target
		to   shader.Target
	}{{oneshader.TargetSPIRV, shader.SPIRV}, {oneshader.TargetDXIL, shader.DXIL}} {
		if b, ok := res.Find(entry, tg.from); ok {
			e.Blobs[tg.to] = b.Data
		}
	}
	for _, used := range ep.UsedResources {
		for _, r := range res.Reflection.Resources {
			if r.Name != used {
				continue
			}
			sr := shader.Resource{Name: r.Name, Kind: r.Kind, Count: r.Count, Stages: shader.StagesCompute}
			for _, sl := range r.Slots {
				switch sl.Target {
				case oneshader.TargetSPIRV:
					sr.Slots[shader.SPIRV] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
				case oneshader.TargetDXIL:
					sr.Slots[shader.DXIL] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
				}
			}
			e.Used = append(e.Used, sr)
		}
	}
	if ep.PushConstant != "" {
		for _, p := range res.Reflection.PushConstants {
			if p.Name != ep.PushConstant || p.Layout == nil {
				continue
			}
			pb := &shader.PushBlock{Name: p.Name, Size: p.Layout.Size, Stages: shader.StagesCompute}
			for _, sl := range p.Slots {
				if sl.Target == oneshader.TargetDXIL {
					pb.Slots[shader.DXIL] = shader.Slot{Valid: true, Set: sl.Set, Binding: sl.Binding}
				}
			}
			e.Push = pb
		}
	}
	return e
}

func dxWords(t testing.TB, d *onegpu.Device, words ...uint32) *onegpu.Buffer {
	t.Helper()
	b := cmpWords(t, d, words...)
	t.Cleanup(func() { _ = b.Close() })
	return b
}

func TestD3D12Adapters(t *testing.T) {
	list, err := onegpu.Adapters(context.Background(), onegpu.Backend("d3d12"))
	if err != nil {
		t.Skip(dxSkipNoAdapter)
	}
	for _, a := range list {
		t.Logf("%s kind=%s vendor=%#x device=%#x api=%s", a.Name, a.Kind, a.VendorID, a.DeviceID, a.APIVersion)
	}
	if len(list) == 0 {
		t.Fatal("no adapters")
	}
}

func TestD3D12BufferRoundTrip(t *testing.T) {
	d := dxOpen(t)
	words := make([]uint32, 1000)
	for i := range words {
		words[i] = uint32(i)*7 + 1
	}
	b := dxWords(t, d, words...)
	for i, v := range cmpRead(t, d, b) {
		if v != words[i] {
			t.Fatalf("word %d = %d, want %d", i, v, words[i])
		}
	}
	st := d.MemoryStats()
	if st.UsedBytes < 4000 {
		t.Fatalf("used %d", st.UsedBytes)
	}
}

func TestD3D12DispatchPushIndirect(t *testing.T) {
	d := dxOpen(t)
	k, err := d.NewKernel(dxShader(t, cmpAddSrc, "main"))
	must(t, err)
	defer k.Close()
	const n = 1000
	in := make([]uint32, n)
	for i := range in {
		in[i] = uint32(i * 3)
	}
	inB, outB := dxWords(t, d, in...), dxWords(t, d, make([]uint32, n)...)
	args := dxWords(t, d, 16, 1, 1)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	must(t, err)
	for _, indirect := range []bool{false, true} {
		enc, _ := d.NewEncoder()
		p, err := enc.BeginComputePass()
		must(t, err)
		must(t, p.SetPipeline(k.Pipeline()))
		must(t, p.SetBindGroup(0, g))
		add := uint32(5)
		if indirect {
			add = 11
		}
		must(t, p.SetPushConstants(0, cvPush(n, add)))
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

func TestD3D12DynamicOffsets(t *testing.T) {
	d := dxOpen(t)
	sh := dxShader(t, `
[[vk::binding(0, 0)]] StructuredBuffer<uint> In;
[[vk::binding(1, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { Out[id.x] = In[id.x] * 2; }`, "main")
	k, err := d.NewKernel(sh, onegpu.WithKernelDynamic(0, 0))
	must(t, err)
	defer k.Close()
	align := max(int(d.Capabilities().Compute.StorageBufferOffsetAlignment), 256)
	words := make([]uint32, 2*align/4)
	for i := range words {
		words[i] = uint32(i)
	}
	in, out := dxWords(t, d, words...), dxWords(t, d, 0, 0, 0, 0)
	g, err := k.NewBindGroup(0, onegpu.BufferRangeEntry(0, in, 0, 256), onegpu.BufferEntry(1, out))
	must(t, err)
	enc, _ := d.NewEncoder()
	p, _ := enc.BeginComputePass()
	must(t, p.SetPipeline(k.Pipeline()))
	must(t, p.SetBindGroup(0, g, uint32(align)))
	must(t, p.Dispatch(1, 1, 1))
	must(t, p.End())
	must(t, d.Submit(context.Background(), enc))
	for i, v := range cmpRead(t, d, out) {
		if want := uint32((align/4 + i) * 2); v != want {
			t.Fatalf("out[%d] = %d, want %d", i, v, want)
		}
	}
}

func TestD3D12Timestamps(t *testing.T) {
	d := dxOpen(t)
	if !d.Capabilities().Timestamps {
		t.Skip("no timestamps")
	}
	k, err := d.NewKernel(dxShader(t, cmpAddSrc, "main"))
	must(t, err)
	defer k.Close()
	ts, err := d.NewTimestampSet(2)
	must(t, err)
	defer ts.Close()
	inB, outB := dxWords(t, d, 1, 2, 3, 4), dxWords(t, d, 0, 0, 0, 0)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	must(t, err)
	enc, _ := d.NewEncoder()
	must(t, enc.BeginPassTiming(onegpu.PassTiming{Set: ts, First: 0, MaxPasses: 1}))
	p, _ := enc.BeginComputePass()
	must(t, p.SetPipeline(k.Pipeline()))
	must(t, p.SetBindGroup(0, g))
	must(t, p.SetPushConstants(0, cvPush(4, 1)))
	must(t, p.Dispatch(1, 1, 1))
	must(t, p.End())
	if n, err := enc.EndPassTiming(); err != nil || n != 1 {
		t.Fatalf("timed %d passes: %v", n, err)
	}
	must(t, d.Submit(context.Background(), enc))
	must(t, d.WaitIdle(context.Background()))
	out := make([]uint64, 2)
	ok, err := d.ReadTimestamps(ts, 0, out)
	must(t, err)
	if !ok || out[1] < out[0] {
		t.Fatalf("timestamps ok=%v %v", ok, out)
	}
}
