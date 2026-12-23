//go:build darwin && !ios && arm64

package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/onegpu"
)

// BenchmarkMetalDispatchOverhead submits one dispatch of one workgroup per iteration and waits for it: the fixed cost of a
// round trip through the encoder, the queue and the wait.
func BenchmarkMetalDispatchOverhead(b *testing.B) {
	d := mtOpen(b)
	k, err := d.NewKernel(mtShader(b, cmpAddSrc, "main"))
	if err != nil {
		b.Fatal(err)
	}
	defer k.Close()
	buf := mtWords(b, d, make([]uint32, 64)...)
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
		_ = p.SetPushConstants(0, mtPush(64, 1))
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

// BenchmarkMetalAdd1M adds a constant to 1M words. The result is checked once before timing.
func BenchmarkMetalAdd1M(b *testing.B) {
	const n = 1 << 20
	d := mtOpen(b)
	k, err := d.NewKernel(mtShader(b, cmpAddSrc, "main"))
	if err != nil {
		b.Fatal(err)
	}
	defer k.Close()
	in := make([]uint32, n)
	for i := range in {
		in[i] = uint32(i)
	}
	inB, outB := mtWords(b, d, in...), mtWords(b, d, make([]uint32, n)...)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	if err != nil {
		b.Fatal(err)
	}
	run := func() {
		enc, _ := d.NewEncoder()
		p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
		_ = p.SetPipeline(k.Pipeline())
		_ = p.SetBindGroup(0, g)
		_ = p.SetPushConstants(0, mtPush(n, 3))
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

// BenchmarkMetalTextureUpload writes a 1024x1024 RGBA8 texture per iteration and waits for it. The first upload is read
// back and checked before timing.
func BenchmarkMetalTextureUpload(b *testing.B) {
	const w, h = 1024, 1024
	d := mtOpen(b)
	t, err := d.NewTexture(onegpu.Texture2D(w, h, onegpu.FormatRgba8Unorm, onegpu.TextureSampled|onegpu.TextureCopySrc|onegpu.TextureCopyDst))
	if err != nil {
		b.Fatal(err)
	}
	defer t.Close()
	data := make([]byte, w*h*4)
	for i := range data {
		data[i] = byte(i * 7)
	}
	r := onegpu.TextureRegion{Width: w, Height: h, Depth: 1}
	ctx := context.Background()
	if err := d.WriteTexture(context.Background(), t, r, data); err != nil {
		b.Fatal(err)
	}
	got := make([]byte, len(data))
	if err := d.ReadTexture(ctx, t, r, got); err != nil {
		b.Fatal(err)
	}
	for i := range got {
		if got[i] != data[i] {
			b.Fatalf("texel byte %d = %d, want %d", i, got[i], data[i])
		}
	}
	b.SetBytes(int64(len(data)))
	b.ReportAllocs()
	for b.Loop() {
		if err := d.WriteTexture(context.Background(), t, r, data); err != nil {
			b.Fatal(err)
		}
		if err := d.WaitIdle(ctx); err != nil {
			b.Fatal(err)
		}
	}
}
