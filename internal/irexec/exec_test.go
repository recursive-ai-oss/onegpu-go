package irexec_test

import (
	"encoding/binary"
	"errors"
	"math"
	"strings"
	"sync/atomic"
	"testing"
	"time"

	"recursiveai.org/go/oneshader"
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/internal/irexec"
)

// irCompile compiles one compute entry point of src to a program.
func irCompile(t testing.TB, src, entry string) *irexec.Program {
	t.Helper()
	res, err := oneshader.Compile([]byte(src), oneshader.WithName("t.hlsl"), oneshader.WithTargets(oneshader.TargetSPIRV, oneshader.TargetIR),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: entry, Stage: oneshader.StageCompute}))
	if err != nil {
		t.Fatalf("compile: %v", err)
	}
	b, ok := res.Find(entry, oneshader.TargetIR)
	if !ok {
		t.Fatal("no IR blob")
	}
	m, err := ir.Decode(b.Data)
	if err != nil {
		t.Fatal(err)
	}
	p, err := irexec.Compile(m, entry, irexec.Limits{})
	if err != nil {
		t.Fatalf("irexec.Compile: %v", err)
	}
	return p
}

type irBuf struct{ w []uint32 }

func newBuf(words int) *irBuf { return &irBuf{w: make([]uint32, words)} }

func (b *irBuf) res() irexec.Resource {
	return irexec.Resource{Words: b.w, Len: uint64(len(b.w)) * 4}
}

func irRun(t testing.TB, p *irexec.Program, groups [3]uint32, push []byte, bufs map[[2]uint32]*irBuf) {
	t.Helper()
	err := p.Run(&irexec.Job{Groups: groups, Push: push, SubgroupSize: 32, Resource: func(set, binding, i uint32) (irexec.Resource, bool) {
		b, ok := bufs[[2]uint32{set, binding}]
		if !ok {
			return irexec.Resource{}, false
		}
		return b.res(), true
	}})
	if err != nil {
		t.Fatal(err)
	}
}

func TestFillAndPush(t *testing.T) {
	p := irCompile(t, `
struct P { uint count; uint mul; uint add; };
[[vk::push_constant]] P pc;
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { if (id.x < pc.count) Out[id.x] = id.x * pc.mul + pc.add; }
`, "main")
	out := newBuf(200)
	push := make([]byte, 12)
	binary.LittleEndian.PutUint32(push[0:], 150)
	binary.LittleEndian.PutUint32(push[4:], 7)
	binary.LittleEndian.PutUint32(push[8:], 3)
	irRun(t, p, [3]uint32{3, 1, 1}, push, map[[2]uint32]*irBuf{{0, 0}: out})
	for i := 0; i < 200; i++ {
		want := uint32(0)
		if i < 150 {
			want = uint32(i*7 + 3)
		}
		if out.w[i] != want {
			t.Fatalf("word %d = %d, want %d", i, out.w[i], want)
		}
	}
}

func TestSharedReverseBarrier(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] StructuredBuffer<uint> In;
[[vk::binding(1, 0)]] RWStructuredBuffer<uint> Out;
groupshared uint tile[64];
[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID, uint3 gtid : SV_GroupThreadID)
{
    tile[gtid.x] = In[id.x];
    GroupMemoryBarrierWithGroupSync();
    Out[id.x] = tile[63 - gtid.x];
}`, "main")
	in, out := newBuf(256), newBuf(256)
	for i := range in.w {
		in.w[i] = uint32(i * 3)
	}
	irRun(t, p, [3]uint32{4, 1, 1}, nil, map[[2]uint32]*irBuf{{0, 0}: in, {0, 1}: out})
	for g := 0; g < 4; g++ {
		for i := 0; i < 64; i++ {
			if out.w[g*64+i] != in.w[g*64+63-i] {
				t.Fatalf("group %d lane %d: %d", g, i, out.w[g*64+i])
			}
		}
	}
}

func TestAtomicsAcrossGroups(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Hist;
groupshared uint local;
[numthreads(32, 1, 1)]
void main(uint3 id : SV_DispatchThreadID, uint gi : SV_GroupIndex)
{
    if (gi == 0) local = 0;
    GroupMemoryBarrierWithGroupSync();
    uint old;
    InterlockedAdd(local, 1, old);
    uint o2;
    InterlockedAdd(Hist[id.x % 4], 1, o2);
    GroupMemoryBarrierWithGroupSync();
    if (gi == 0) { uint o3; InterlockedAdd(Hist[4], local, o3); InterlockedMax(Hist[5], id.x, o3); }
}`, "main")
	h := newBuf(8)
	irRun(t, p, [3]uint32{100, 1, 1}, nil, map[[2]uint32]*irBuf{{0, 0}: h})
	for i := 0; i < 4; i++ {
		if h.w[i] != 800 {
			t.Fatalf("bucket %d = %d", i, h.w[i])
		}
	}
	if h.w[4] != 3200 || h.w[5] != 3168 {
		t.Fatalf("totals %d %d", h.w[4], h.w[5])
	}
}

func TestWaveOps(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint b = id.x * 4;
    uint lane = WaveGetLaneIndex();
    Out[b] = WaveActiveSum(lane);
    Out[b + 1] = WavePrefixSum(1u);
    Out[b + 2] = WaveReadLaneAt(id.x, 5);
    Out[b + 3] = WaveActiveCountBits(lane % 2 == 0);
}`, "main")
	out := newBuf(256)
	irRun(t, p, [3]uint32{1, 1, 1}, nil, map[[2]uint32]*irBuf{{0, 0}: out})
	for i := 0; i < 64; i++ {
		sg := i / 32 * 32
		want := [4]uint32{496, uint32(i % 32), uint32(sg + 5), 16}
		for j := 0; j < 4; j++ {
			if out.w[i*4+j] != want[j] {
				t.Fatalf("thread %d word %d = %d, want %d", i, j, out.w[i*4+j], want[j])
			}
		}
	}
}

func TestLoopsCallsStructsFloats(t *testing.T) {
	p := irCompile(t, `
struct S { float a; uint b; float3 v; };
[[vk::binding(0, 0)]] RWStructuredBuffer<S> Data;
[[vk::binding(1, 0)]] RWStructuredBuffer<float> F;
float poly(float x) { return x * x * 0.5 + 3.0; }
uint tri(uint n) { uint s = 0; for (uint i = 1; i <= n; i++) { if (i % 7 == 0) continue; s += i; } return s; }
[numthreads(8, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    S s = Data[id.x];
    s.a = poly(s.a) + sqrt(s.v.x * s.v.x + s.v.y * s.v.y);
    s.b = tri(s.b) ^ (s.b << 3);
    s.v = normalize(s.v) * 2.0;
    Data[id.x] = s;
    F[id.x] = lerp(1.0, 5.0, 0.25) + (float)id.x + dot(s.v, s.v) + saturate(s.a);
}`, "main")
	data := newBuf(8 * 8) // struct S: float a @0, uint b @4, float3 v @16 -> 32 bytes
	f := newBuf(8)
	for i := 0; i < 8; i++ {
		base := i * 8
		data.w[base] = math.Float32bits(float32(i))
		data.w[base+1] = uint32(10 + i)
		data.w[base+4] = math.Float32bits(3)
		data.w[base+5] = math.Float32bits(4)
		data.w[base+6] = math.Float32bits(0)
	}
	irRun(t, p, [3]uint32{1, 1, 1}, nil, map[[2]uint32]*irBuf{{0, 0}: data, {0, 1}: f})
	for i := 0; i < 8; i++ {
		base := i * 8
		x := float32(i)
		wantA := float32(float64(x)*float64(x)*0.5+3.0) + 5
		if got := math.Float32frombits(data.w[base]); math.Abs(float64(got-wantA)) > 1e-5 {
			t.Fatalf("a[%d] = %v, want %v", i, got, wantA)
		}
		n := uint32(10 + i)
		var s uint32
		for k := uint32(1); k <= n; k++ {
			if k%7 != 0 {
				s += k
			}
		}
		if wantB := s ^ (n << 3); data.w[base+1] != wantB {
			t.Fatalf("b[%d] = %d, want %d", i, data.w[base+1], wantB)
		}
		if v := math.Float32frombits(data.w[base+4]); math.Abs(float64(v)-1.2) > 1e-6 {
			t.Fatalf("v.x[%d] = %v", i, v)
		}
	}
}

func TestSpinningShaderFails(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint i = 0;
    while (Out[0] == 0) { i++; }
    Out[1] = i;
}`, "main")
	out := newBuf(4)
	err := p.Run(&irexec.Job{Groups: [3]uint32{1, 1, 1}, MaxBranches: 1000, Workers: 1, Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return out.res(), true }})
	if err == nil || !strings.Contains(err.Error(), "branches") || !errors.Is(err, irexec.ErrBudget) {
		t.Fatalf("err = %v, want the branch bound", err)
	}
}

// A run with no budget ends when another goroutine sets Job.Stop.
func TestStopEndsSpinningShader(t *testing.T) {
	p := irCompile(t, `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint i = 0;
    while (Out[0] == 0) { i++; }
    Out[1] = i;
}`, "main")
	out := newBuf(4)
	var stop atomic.Bool
	done := make(chan error, 1)
	go func() {
		done <- p.Run(&irexec.Job{Groups: [3]uint32{4, 1, 1}, Workers: 2, Stop: &stop, Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return out.res(), true }})
	}()
	time.Sleep(20 * time.Millisecond)
	stop.Store(true)
	select {
	case err := <-done:
		if !errors.Is(err, irexec.ErrStopped) {
			t.Fatalf("err = %v, want ErrStopped", err)
		}
	case <-time.After(20 * time.Second):
		t.Fatal("the run did not stop")
	}
}

func TestUnsupportedAndLimits(t *testing.T) {
	res, err := oneshader.Compile([]byte(`
Texture2D<float4> T; SamplerState S;
[[vk::binding(0, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(8, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { Out[id.x] = T.Sample(S, float2(0.5, 0.5)); }`), oneshader.WithTargets(oneshader.TargetIR),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "main", Stage: oneshader.StageCompute}))
	if err != nil {
		t.Fatal(err)
	}
	b, _ := res.Find("main", oneshader.TargetIR)
	m, err := ir.Decode(b.Data)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := irexec.Compile(m, "main", irexec.Limits{}); !errors.Is(err, irexec.ErrUnsupported) {
		t.Fatalf("implicit-derivative sample: err = %v, want ErrUnsupported", err)
	}
	if _, err := irexec.Compile(m, "nope", irexec.Limits{}); err == nil {
		t.Fatal("a missing entry point compiled")
	}
}

func FuzzCompileRun(f *testing.F) {
	for _, src := range []string{
		`[[vk::binding(0, 0)]] RWStructuredBuffer<uint> O; [numthreads(8, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { O[id.x] = id.x * 3 + 1; }`,
		`[[vk::binding(0, 0)]] RWStructuredBuffer<float> O; groupshared float t[16]; [numthreads(16, 1, 1)] void main(uint3 id : SV_DispatchThreadID, uint3 g : SV_GroupThreadID) { t[g.x] = sqrt((float)id.x); GroupMemoryBarrierWithGroupSync(); O[id.x] = t[15 - g.x] + WaveActiveSum(1.0); }`,
		`[[vk::binding(0, 0)]] Texture2DArray<float4> T; [[vk::binding(1, 0)]] SamplerState S; [[vk::binding(2, 0)]] RWTexture2D<uint> A; [[vk::binding(3, 0)]] TextureCube<float4> C; [[vk::binding(4, 0)]] RWStructuredBuffer<float4> O; [numthreads(4, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { uint n, h, l; T.GetDimensions(0, n, h, l, l); InterlockedAdd(A[id.xy], 1); O[id.x] = T.SampleLevel(S, float3(id.x * 0.3, 0.5, 1), id.x) + T.GatherRed(S, float3(0.5, 0.5, 2)) + C.SampleLevel(S, float3(id.x, 1, -1), 1) + T.SampleGrad(S, float3(0.2, 0.2, 0), float2(0.3, 0), float2(0, 0.1)); }`,
		`[[vk::binding(0, 0)]] RWStructuredBuffer<uint> O; [numthreads(4, 1, 1)] void main(uint3 id : SV_DispatchThreadID) { uint s = 0; for (uint i = 0; i < 10; i++) { InterlockedAdd(O[i % 3], i, s); } }`,
	} {
		res, err := oneshader.Compile([]byte(src), oneshader.WithTargets(oneshader.TargetIR), oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "main", Stage: oneshader.StageCompute}))
		if err != nil {
			f.Fatal(err)
		}
		b, _ := res.Find("main", oneshader.TargetIR)
		f.Add(b.Data)
	}
	f.Fuzz(func(t *testing.T, data []byte) {
		m, err := ir.DecodeWith(data, ir.Limits{})
		if err != nil {
			return
		}
		for _, e := range m.Entries {
			if e.Stage != ir.StageCompute {
				continue
			}
			p, err := irexec.Compile(m, e.Name, irexec.Limits{MaxInsts: 1 << 14, MaxSlots: 1 << 10, MaxInvocations: 64, MaxResources: 16})
			if err != nil {
				continue
			}
			buf := newBuf(64)
			img, smp := fuzzJob(p)
			err = p.Run(&irexec.Job{Groups: [3]uint32{2, 1, 1}, Workers: 1, MaxBranches: 2000, Push: make([]byte, 16), Image: img, Sampler: smp,
				Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return buf.res(), true }})
			if err != nil && strings.Contains(err.Error(), "internal error") {
				t.Fatal(err)
			}
		}
	})
}
