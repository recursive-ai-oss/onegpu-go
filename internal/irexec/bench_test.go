package irexec_test

import (
	"testing"

	"recursiveai.org/go/onegpu/internal/irexec"
)

const spinBenchSrc = `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
struct P { uint n; };
[[vk::push_constant]] P pc;
[numthreads(64, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint a = id.x;
    for (uint i = 0; i < pc.n; i++) { a = a * 1664525u + 1013904223u; }
    Out[id.x] = a;
}`

// BenchmarkSpinLoop times the interpreter's branch path: one workgroup of 64 invocations, each looping 20000 times.
func BenchmarkSpinLoop(b *testing.B) {
	p := irCompile(b, spinBenchSrc, "main")
	out := newBuf(64)
	push := []byte{0x20, 0x4e, 0, 0}
	job := irexec.Job{Groups: [3]uint32{1, 1, 1}, Push: push, SubgroupSize: 32, Workers: 1,
		Resource: func(set, binding, i uint32) (irexec.Resource, bool) { return out.res(), true }}
	b.ReportAllocs()
	for b.Loop() {
		if err := p.Run(&job); err != nil {
			b.Fatal(err)
		}
	}
	if out.w[1] == 0 {
		b.Fatal("no output")
	}
}
