package onegpu_test

import (
	"context"
	"encoding/binary"
	"errors"
	"testing"

	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

func cmpWords(t testing.TB, d *onegpu.Device, words ...uint32) *onegpu.Buffer {
	t.Helper()
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(4 * len(words)), Usage: onegpu.DefaultComputeUsage | onegpu.BufferIndirect | onegpu.BufferUniform})
	if err != nil {
		t.Fatal(err)
	}
	var raw []byte
	for _, w := range words {
		raw = binary.LittleEndian.AppendUint32(raw, w)
	}
	if err := d.WriteBuffer(context.Background(), b, 0, raw); err != nil {
		t.Fatal(err)
	}
	return b
}

func cmpRead(t testing.TB, d *onegpu.Device, b *onegpu.Buffer) []uint32 {
	t.Helper()
	raw := make([]byte, b.Size())
	if err := d.ReadBuffer(context.Background(), b, 0, raw); err != nil {
		t.Fatal(err)
	}
	out := make([]uint32, len(raw)/4)
	for i := range out {
		out[i] = binary.LittleEndian.Uint32(raw[4*i:])
	}
	return out
}

func TestKernelDispatchPushIndirect(t *testing.T) {
	d := openCPU(t)
	k, err := d.NewKernel(cmpShader(t, cmpAddSrc, "main"))
	if err != nil {
		t.Fatal(err)
	}
	defer k.Close()
	if k.Workgroup() != [3]uint32{64, 1, 1} || k.GroupsFor(65, 1, 1) != [3]uint32{2, 1, 1} || k.GroupsFor(0, 1, 1)[0] != 0 {
		t.Fatalf("workgroup %v groups %v", k.Workgroup(), k.GroupsFor(65, 1, 1))
	}
	if k.Layout().SetCount() != 1 || k.Layout().Push().Size != 8 {
		t.Fatalf("layout: %d sets, push %+v", k.Layout().SetCount(), k.Layout().Push())
	}
	const n = 100
	in := make([]uint32, n)
	for i := range in {
		in[i] = uint32(i * i)
	}
	inB, outB := cmpWords(t, d, in...), cmpWords(t, d, make([]uint32, n)...)
	args := cmpWords(t, d, 2, 1, 1)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	if err != nil {
		t.Fatal(err)
	}
	enc, _ := d.NewEncoder()
	for _, indirect := range []bool{false, true} {
		p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
		if err != nil {
			t.Fatal(err)
		}
		must(t, p.SetPipeline(k.Pipeline()))
		must(t, p.SetBindGroup(0, g))
		push := make([]byte, 8)
		binary.LittleEndian.PutUint32(push, n)
		binary.LittleEndian.PutUint32(push[4:], 7)
		if indirect {
			binary.LittleEndian.PutUint32(push[4:], 9)
		}
		must(t, p.SetPushConstants(0, push))
		if indirect {
			must(t, p.DispatchIndirect(args, 0))
		} else {
			must(t, p.Dispatch(2, 1, 1))
		}
		must(t, p.End())
	}
	if enc.Stats().ComputePasses != 2 || enc.Stats().Dispatches != 2 {
		t.Fatalf("counts %d %d", enc.Stats().ComputePasses, enc.Stats().Dispatches)
	}
	must(t, d.Submit(context.Background(), enc))
	got := cmpRead(t, d, outB)
	for i := range got {
		if want := in[i] + 9; got[i] != want {
			t.Fatalf("out[%d] = %d, want %d", i, got[i], want)
		}
	}
}

func must(t testing.TB, err error) {
	t.Helper()
	if err != nil {
		t.Fatal(err)
	}
}

func TestComputeRefusals(t *testing.T) {
	d := openCPU(t)
	sh := cmpShader(t, cmpAddSrc, "main")
	k, err := d.NewKernel(sh)
	must(t, err)
	a, b := cmpWords(t, d, 1, 2, 3, 4), cmpWords(t, d, 0, 0, 0, 0)
	noStorage, _ := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.BufferCopyDst})
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, a), onegpu.BufferEntry(1, b))
	must(t, err)

	var ue *onegpu.UnsupportedError
	var se *onegpu.ShapeError
	var me *onegpu.MisuseError
	cases := []struct {
		name string
		err  error
		as   any
	}{
		{"missing entry", second(k.NewBindGroup(0, onegpu.BufferEntry(0, a))), &se},
		{"unknown binding", second(k.NewBindGroup(0, onegpu.BufferEntry(0, a), onegpu.BufferEntry(1, b), onegpu.BufferEntry(5, b))), &se},
		{"set out of range", second(k.NewBindGroup(1, onegpu.BufferEntry(0, a), onegpu.BufferEntry(1, b))), &se},
		{"no storage usage", second(k.NewBindGroup(0, onegpu.BufferEntry(0, a), onegpu.BufferEntry(1, noStorage))), &me},
		{"misaligned offset", second(k.NewBindGroup(0, onegpu.BufferEntry(0, a), onegpu.BufferRangeEntry(1, b, 4, 0))), &se},
		{"past the end", second(k.NewBindGroup(0, onegpu.BufferEntry(0, a), onegpu.BufferRangeEntry(1, b, 0, 64))), &se},
		{"workgroup over limit", second(d.NewKernel(tweakWG{sh, [3]uint32{2048, 1, 1}})), &ue},
		{"subgroup size", second(d.NewKernel(sh, onegpu.WithKernelSubgroupSize(7))), &ue},
		{"timestamps", second(d.NewTimestampSet(4)), &ue},
		{"push range", secondv(d.NewPipelineLayout(onegpu.PipelineLayoutDesc{Push: onegpu.PushRange{Size: 6}})), &se},
	}
	for _, c := range cases {
		if c.err == nil {
			t.Errorf("%s: no error", c.name)
			continue
		}
		if !errors.As(c.err, c.as) {
			t.Errorf("%s: %T %v", c.name, c.err, c.err)
		}
	}
	if err := second(d.NewKernel(tweakWG{sh, [3]uint32{2048, 1, 1}})); !errors.Is(err, onegpu.ErrUnsupported) || !errors.Is(err, onegpu.ErrLimit) {
		t.Errorf("workgroup over limit: %v", err)
	}
	enc, _ := d.NewEncoder()
	p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
	if err := p.Dispatch(1, 1, 1); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("dispatch with no pipeline: %v", err)
	}
	must(t, p.SetPipeline(k.Pipeline()))
	if err := p.Dispatch(1, 1, 1); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("dispatch with no bind group: %v", err)
	}
	must(t, p.SetBindGroup(0, g))
	if err := p.SetPushConstants(0, make([]byte, 12)); !errors.As(err, &se) {
		t.Errorf("push past the range: %v", err)
	}
	if err := p.Dispatch(1<<20, 1, 1); !errors.Is(err, onegpu.ErrLimit) {
		t.Errorf("grid over the limit: %v", err)
	}
	if err := enc.CopyBuffer(a, 0, b, 0, 4); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("copy inside an open pass: %v", err)
	}
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("submit with an open pass: %v", err)
	}
	must(t, p.End())
	if err := p.End(); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("second End: %v", err)
	}
	// Closing is idempotent, and a closed buffer in a recorded pass fails the submission.
	p2, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
	must(t, p2.SetPipeline(k.Pipeline()))
	must(t, p2.SetBindGroup(0, g))
	must(t, p2.Dispatch(1, 1, 1))
	must(t, p2.End())
	must(t, a.Close())
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("submit with a closed buffer: %v", err)
	}
	must(t, g.Close())
	must(t, g.Close())
}

func second[T any](_ T, err error) error  { return err }
func secondv[T any](_ T, err error) error { return err }

// tweakWG reports another workgroup size than the compiled code has.
type tweakWG struct {
	onegpu.Shader
	wg [3]uint32
}

func (t tweakWG) WorkgroupSize() [3]uint32 { return t.wg }

func TestDynamicOffsetsAndArrays(t *testing.T) {
	d := openCPU(t)
	sh := cmpShader(t, `
[[vk::binding(0, 0)]] StructuredBuffer<uint> In;
[[vk::binding(1, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { Out[id.x] = In[id.x] * 2; }`, "main")
	k, err := d.NewKernel(sh, onegpu.WithKernelDynamic(0, 0))
	must(t, err)
	words := make([]uint32, 128) // 512 bytes: two 256-byte windows
	for i := range words {
		words[i] = uint32(i)
	}
	in, out := cmpWords(t, d, words...), cmpWords(t, d, 0, 0, 0, 0)
	g, err := k.NewBindGroup(0, onegpu.BufferRangeEntry(0, in, 0, 256), onegpu.BufferEntry(1, out))
	must(t, err)
	enc, _ := d.NewEncoder()
	p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
	must(t, p.SetPipeline(k.Pipeline()))
	if err := p.SetBindGroup(0, g); err == nil {
		t.Errorf("no dynamic offsets: %v", err)
	}
	if err := p.SetBindGroup(0, g, 100); err == nil {
		t.Error("misaligned dynamic offset accepted")
	}
	if err := p.SetBindGroup(0, g, 512); err == nil {
		t.Error("dynamic offset past the end accepted")
	}
	must(t, p.SetBindGroup(0, g, 256))
	must(t, p.Dispatch(1, 1, 1))
	must(t, p.End())
	must(t, d.Submit(context.Background(), enc))
	for i, v := range cmpRead(t, d, out) {
		if want := uint32((64 + i) * 2); v != want {
			t.Fatalf("out[%d] = %d, want %d", i, v, want)
		}
	}
}

func TestLayoutOf(t *testing.T) {
	a := cmpShader(t, cmpAddSrc, "main")
	desc, err := onegpu.LayoutOf([]onegpu.Shader{a, a}, onegpu.LayoutOptions{Dynamic: [][2]uint32{{0, 1}}, Widen: map[uint32]onegpu.Stages{0: onegpu.StagesVertex}})
	must(t, err)
	if len(desc.Bindings) != 2 || desc.Push.Size != 8 || !desc.Bindings[1].Dynamic || desc.Bindings[0].Dynamic {
		t.Fatalf("%+v", desc)
	}
	if got := onegpu.StageNames(desc.Bindings[0].Stages); len(got) != 2 || got[0] != "vertex" || got[1] != "compute" {
		t.Fatalf("stages %v", got)
	}
	rw := cmpShader(t, `[[vk::binding(0, 0)]] RWStructuredBuffer<uint> A; [[vk::binding(1, 0)]] RWStructuredBuffer<uint> B; [numthreads(1,1,1)] void main() { A[0] = B[0]; }`, "main")
	ro := cmpShader(t, `[[vk::binding(0, 0)]] StructuredBuffer<uint> A; [[vk::binding(1, 0)]] RWStructuredBuffer<uint> B; [numthreads(1,1,1)] void main() { B[0] = A[0]; }`, "main")
	var se *onegpu.ShapeError
	if _, err := onegpu.LayoutOf([]onegpu.Shader{rw, ro}, onegpu.LayoutOptions{}); !errors.As(err, &se) {
		t.Fatalf("conflicting access: %v", err)
	}
}

func TestShaderAdmission(t *testing.T) {
	d := openCPU(t)
	spirvOnly := cmpShader(t, cmpAddSrc, "main")
	spirvOnly.Blobs[shader.IR] = nil
	var ue *onegpu.UnsupportedError
	if _, err := d.NewShaderModule(spirvOnly); !errors.As(err, &ue) || ue.Capability != "ShaderCode" {
		t.Fatalf("SPIR-V only: %v", err)
	}
	vs := &shader.Entry{Name: "vs", Stage: shader.Vertex}
	// A module may hold any stage; a vertex entry with no code is refused for its code, and a compute pipeline refuses it as a stage.
	if _, err := d.NewShaderModule(vs); !errors.As(err, &ue) || ue.Capability != "ShaderCode" {
		t.Fatalf("vertex entry without code: %v", err)
	}
	var se *onegpu.ShapeError
	bad := cmpShader(t, cmpAddSrc, "main")
	bad.Blobs[shader.IR] = []byte("not IR")
	m, err := d.NewShaderModule(bad)
	must(t, err)
	l, err := d.NewPipelineLayout(onegpu.PipelineLayoutDesc{Bindings: []onegpu.Binding{{Binding: 0, Kind: onegpu.BindingReadOnlyStorageBuffer}, {Binding: 1, Kind: onegpu.BindingStorageBuffer}}, Push: onegpu.PushRange{Size: 8}})
	must(t, err)
	if _, err := d.NewComputePipeline(onegpu.ComputePipelineDesc{Layout: l, Shader: m}); !errors.As(err, &se) {
		t.Fatalf("code that does not decode: %v", err)
	}
}

func TestPipelineSubgroupRules(t *testing.T) {
	d := openCPU(t)
	sh := cmpShader(t, cmpAddSrc, "main")
	m, err := d.NewShaderModule(sh)
	must(t, err)
	desc, _ := onegpu.LayoutOf([]onegpu.Shader{sh}, onegpu.LayoutOptions{})
	l, err := d.NewPipelineLayout(desc)
	must(t, err)
	sg := d.Capabilities().Compute.SubgroupSize
	if sg == 0 {
		t.Skip("the device reports no subgroup size")
	}
	if _, err := d.NewComputePipeline(onegpu.ComputePipelineDesc{Layout: l, Shader: m, RequireFullSubgroups: true, RequiredSubgroupSize: sg}); err != nil {
		t.Fatalf("full subgroups at the device size: %v", err)
	}
	var ue *onegpu.UnsupportedError
	if _, err := d.NewComputePipeline(onegpu.ComputePipelineDesc{Layout: l, Shader: m, RequiredSubgroupSize: sg * 2}); !errors.As(err, &ue) || ue.Capability != "RequiredSubgroupSize" {
		t.Fatalf("size above the range: %v", err)
	}
	if _, err := d.NewComputePipeline(onegpu.ComputePipelineDesc{Layout: l, Shader: m, RequireFullSubgroups: true, RequiredSubgroupSize: 48}); !errors.As(err, &ue) {
		t.Fatalf("unaligned full subgroups: %v", err)
	}
}
