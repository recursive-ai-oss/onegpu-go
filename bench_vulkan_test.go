//go:build (linux && (amd64 || arm64)) || windows

package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/onegpu"
)

func BenchmarkVulkanPipelineCreate(b *testing.B) {
	d := cvOpen(b)
	sh := cmpShader(b, cmpAddSrc, "main")
	b.ReportAllocs()
	for b.Loop() {
		k, err := d.NewKernel(sh)
		if err != nil {
			b.Fatal(err)
		}
		_ = k.Close()
	}
}

// BenchmarkVulkanDispatchOverhead submits one empty-grid dispatch per iteration and waits for it: the fixed cost of a
// round trip through the encoder, the queue and the timeline.
func BenchmarkVulkanDispatchOverhead(b *testing.B) {
	d := cvOpen(b)
	k, err := d.NewKernel(cmpShader(b, cmpAddSrc, "main"))
	if err != nil {
		b.Fatal(err)
	}
	defer k.Close()
	buf := cvWords(b, d, make([]uint32, 64)...)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, buf), onegpu.BufferEntry(1, buf))
	if err != nil {
		b.Fatal(err)
	}
	ctx := context.Background()
	b.ReportAllocs()
	for b.Loop() {
		enc, _ := d.NewEncoder()
		p, _ := enc.BeginComputePass()
		_ = p.SetPipeline(k.Pipeline())
		_ = p.SetBindGroup(0, g)
		_ = p.SetPushConstants(0, cvPush(64, 1))
		_ = p.Dispatch(1, 1, 1)
		_ = p.End()
		if err := d.Submit(enc); err != nil {
			b.Fatal(err)
		}
		if err := d.WaitIdle(ctx); err != nil {
			b.Fatal(err)
		}
	}
}

// BenchmarkVulkanAdd1M adds a constant to 1M words. The result is checked once before timing.
func BenchmarkVulkanAdd1M(b *testing.B) {
	const n = 1 << 20
	d := cvOpen(b)
	k, err := d.NewKernel(cmpShader(b, cmpAddSrc, "main"))
	if err != nil {
		b.Fatal(err)
	}
	defer k.Close()
	in := make([]uint32, n)
	for i := range in {
		in[i] = uint32(i)
	}
	inB, outB := cvWords(b, d, in...), cvWords(b, d, make([]uint32, n)...)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	if err != nil {
		b.Fatal(err)
	}
	run := func() {
		enc, _ := d.NewEncoder()
		p, _ := enc.BeginComputePass()
		_ = p.SetPipeline(k.Pipeline())
		_ = p.SetBindGroup(0, g)
		_ = p.SetPushConstants(0, cvPush(n, 3))
		_ = p.Dispatch(n/64, 1, 1)
		_ = p.End()
		if err := d.Submit(enc); err != nil {
			b.Fatal(err)
		}
		if err := d.WaitIdle(context.Background()); err != nil {
			b.Fatal(err)
		}
	}
	run()
	for i, v := range cmpRead(b, d, outB) {
		if v != uint32(i)+3 {
			b.Fatalf("out[%d] = %d", i, v)
		}
	}
	b.SetBytes(2 * 4 * n)
	b.ReportAllocs()
	for b.Loop() {
		run()
	}
}
