//go:build (linux && !android && (amd64 || arm64)) || windows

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
		p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
		_ = p.SetPipeline(k.Pipeline())
		_ = p.SetBindGroup(0, g)
		_ = p.SetPushConstants(0, cvPush(64, 1))
		_ = p.Dispatch(1, 1, 1)
		_ = p.End()
		if err := d.Submit(context.Background(), enc); err != nil {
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
		p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
		_ = p.SetPipeline(k.Pipeline())
		_ = p.SetBindGroup(0, g)
		_ = p.SetPushConstants(0, cvPush(n, 3))
		_ = p.Dispatch(n/64, 1, 1)
		_ = p.End()
		if err := d.Submit(context.Background(), enc); err != nil {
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

// benchTexture1024 uploads (or reads back) a 1024x1024 RGBA8 texture, 4 MiB, per iteration. The round trip is
// checked once before timing.
func benchTexture1024(b *testing.B, read bool) {
	d := cvOpen(b)
	tx, err := d.NewTexture(onegpu.Texture2D(1024, 1024, onegpu.FormatRgba8Unorm, onegpu.TextureCopySrc|onegpu.TextureCopyDst|onegpu.TextureSampled))
	if err != nil {
		b.Fatal(err)
	}
	defer tx.Close()
	data := make([]byte, 4<<20)
	for i := range data {
		data[i] = byte(i * 7)
	}
	r := tx.Level(0, 0)
	if err := d.WriteTexture(context.Background(), tx, r, data); err != nil {
		b.Fatal(err)
	}
	got := make([]byte, len(data))
	ctx := context.Background()
	if err := d.ReadTexture(ctx, tx, r, got); err != nil {
		b.Fatal(err)
	}
	for i := range got {
		if got[i] != data[i] {
			b.Fatalf("round trip differs at byte %d", i)
		}
	}
	b.SetBytes(int64(len(data)))
	b.ReportAllocs()
	for b.Loop() {
		if read {
			if err := d.ReadTexture(ctx, tx, r, got); err != nil {
				b.Fatal(err)
			}
		} else {
			if err := d.WriteTexture(context.Background(), tx, r, data); err != nil {
				b.Fatal(err)
			}
			if err := d.WaitIdle(ctx); err != nil {
				b.Fatal(err)
			}
		}
	}
}

func BenchmarkVulkanTextureUpload1024(b *testing.B)   { benchTexture1024(b, false) }
func BenchmarkVulkanTextureReadback1024(b *testing.B) { benchTexture1024(b, true) }

// BenchmarkVulkanSamplerCreate creates and closes one linear, anisotropic, comparing sampler per iteration.
func BenchmarkVulkanSamplerCreate(b *testing.B) {
	d := cvOpen(b)
	desc := onegpu.SamplerDesc{Mag: onegpu.FilterLinear, Min: onegpu.FilterLinear, Mip: onegpu.FilterLinear, MaxAnisotropy: 4, Compare: onegpu.CompareLess}
	s, err := d.NewSampler(desc)
	if err != nil {
		b.Fatal(err)
	}
	_ = s.Close()
	b.ReportAllocs()
	for b.Loop() {
		s, err := d.NewSampler(desc)
		if err != nil {
			b.Fatal(err)
		}
		_ = s.Close()
	}
}
