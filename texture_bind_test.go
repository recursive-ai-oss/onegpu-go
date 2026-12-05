package onegpu_test

import (
	"bytes"
	"context"
	"encoding/binary"
	"errors"
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
)

const texSampleSrc = `
[[vk::binding(0, 0)]] Texture2D<float4> T;
[[vk::binding(1, 0)]] SamplerState S;
[[vk::binding(2, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { Out[id.x] = T.SampleLevel(S, float2((id.x + 0.5) / 4, 0.5), 0); }
`

const texStoreSrc = `
[[vk::binding(0, 0)]] RWTexture2D<float4> W;
[numthreads(4, 4, 1)]
void main(uint3 id : SV_DispatchThreadID) { W[id.xy] = float4(id.x, id.y, 1, 1); }
`

func texRunPass(t testing.TB, d *onegpu.Device, k *onegpu.Kernel, g *onegpu.BindGroup, x, y uint32) error {
	t.Helper()
	enc, err := d.NewEncoder()
	if err != nil {
		t.Fatal(err)
	}
	p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
	if err != nil {
		t.Fatal(err)
	}
	if err := p.SetPipeline(k.Pipeline()); err != nil {
		t.Fatal(err)
	}
	if err := p.SetBindGroup(0, g); err != nil {
		t.Fatal(err)
	}
	if err := p.Dispatch(x, y, 1); err != nil {
		t.Fatal(err)
	}
	if err := p.End(); err != nil {
		t.Fatal(err)
	}
	return d.Submit(context.Background(), enc)
}

func TestSampleTextureInShader(t *testing.T) {
	d := openCPU(t)
	k, err := d.NewKernel(cmpShader(t, texSampleSrc, "main"))
	if err != nil {
		t.Fatal(err)
	}
	defer k.Close()
	kinds := map[uint32]onegpu.BindingKind{}
	for _, b := range k.Layout().Bindings() {
		kinds[b.Binding] = b.Kind
	}
	if kinds[0] != onegpu.BindingSampledTexture || kinds[1] != onegpu.BindingSampler || kinds[2] != onegpu.BindingStorageBuffer {
		t.Fatalf("layout kinds = %v", kinds)
	}
	tx := texNew(t, d, onegpu.Texture2D(4, 1, onegpu.FormatRgba8Unorm, texCopyUsage))
	_ = d.WriteTexture(context.Background(), tx, tx.Level(0, 0), []byte{0, 0, 0, 255, 255, 0, 0, 255, 0, 255, 0, 255, 0, 0, 255, 255})
	smp, err := d.NewSampler(onegpu.NearestSampler())
	if err != nil {
		t.Fatal(err)
	}
	defer smp.Close()
	out, _ := d.NewBuffer(onegpu.BufferDesc{Size: 64, Usage: onegpu.DefaultComputeUsage})
	g, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out))
	if err != nil {
		t.Fatal(err)
	}
	defer g.Close()
	if err := texRunPass(t, d, k, g, 1, 1); err != nil {
		t.Fatal(err)
	}
	raw := make([]byte, 64)
	if err := d.ReadBuffer(context.Background(), out, 0, raw); err != nil {
		t.Fatal(err)
	}
	var got [16]float32
	for i := range got {
		got[i] = math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i:]))
	}
	want := [16]float32{0, 0, 0, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1}
	if got != want {
		t.Fatalf("samples = %v", got)
	}

	// Binding errors.
	var se *onegpu.ShapeError
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx), onegpu.SamplerEntry(1, smp)); !errors.As(err, &se) {
		t.Errorf("a missing entry: %v", err)
	}
	if _, err := k.NewBindGroup(0, onegpu.SamplerEntry(0, smp), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out)); !errors.As(err, &se) {
		t.Errorf("a sampler in a texture binding: %v", err)
	}
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx), onegpu.TextureEntry(1, tx), onegpu.BufferEntry(2, out)); !errors.As(err, &se) {
		t.Errorf("a texture in a sampler binding: %v", err)
	}
	if _, err := k.NewBindGroup(0, onegpu.BufferEntry(0, out), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out)); !errors.As(err, &se) {
		t.Errorf("a buffer in a texture binding: %v", err)
	}
	if _, err := k.NewBindGroup(0, onegpu.TextureArrayEntry(0, tx, tx), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out)); !errors.As(err, &se) {
		t.Errorf("two textures for one: %v", err)
	}
	noSampled := texNew(t, d, onegpu.Texture2D(4, 1, onegpu.FormatRgba8Unorm, onegpu.TextureCopyDst))
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, noSampled), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("a texture without sampled usage: %v", err)
	}
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx, onegpu.ViewDesc{BaseMip: 1}), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out)); !errors.As(err, &se) {
		t.Errorf("a missing level in a view: %v", err)
	}
	// A cube view of a plain texture does not fit it.
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx, onegpu.ViewDesc{Kind: onegpu.ViewCube}), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out)); !errors.As(err, &se) {
		t.Errorf("a cube view of a 2-D texture: %v", err)
	}
	// A view whose kind the shader did not declare fails the dispatch, naming the binding.
	arr := texNew(t, d, onegpu.TextureDesc{Width: 4, Height: 1, Depth: 1, Layers: 2, Mips: 1, SampleCount: 1, Format: onegpu.FormatRgba8Unorm, Usage: texCopyUsage})
	g2, err := k.NewBindGroup(0, onegpu.TextureEntry(0, arr), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out))
	if err != nil {
		t.Fatal(err)
	}
	if err := texRunPass(t, d, k, g2, 1, 1); !errors.Is(err, onegpu.ErrCommandFailed) {
		t.Errorf("an array view for a 2-D shader image: %v", err)
	}
	// Closing a bound texture before the submission fails the submission.
	gone := texNew(t, d, onegpu.Texture2D(4, 1, onegpu.FormatRgba8Unorm, texCopyUsage))
	g3, _ := k.NewBindGroup(0, onegpu.TextureEntry(0, gone), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out))
	enc, _ := d.NewEncoder()
	p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
	_ = p.SetPipeline(k.Pipeline())
	_ = p.SetBindGroup(0, g3)
	_ = p.Dispatch(1, 1, 1)
	_ = p.End()
	_ = gone.Close()
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("a closed bound texture: %v", err)
	}
	_ = smp.Close()
	enc, _ = d.NewEncoder()
	p, _ = enc.BeginComputePass(onegpu.ComputePassDesc{})
	_ = p.SetPipeline(k.Pipeline())
	_ = p.SetBindGroup(0, g)
	_ = p.Dispatch(1, 1, 1)
	_ = p.End()
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("a closed bound sampler: %v", err)
	}
}

func TestStoreTextureInShader(t *testing.T) {
	d := openCPU(t)
	k, err := d.NewKernel(cmpShader(t, texStoreSrc, "main"))
	if err != nil {
		t.Fatal(err)
	}
	defer k.Close()
	tx := texNew(t, d, onegpu.TextureDesc{Width: 4, Height: 4, Depth: 1, Layers: 1, Mips: 2, SampleCount: 1, Format: onegpu.FormatRgba8Unorm, Usage: onegpu.TextureStorage | onegpu.TextureCopySrc})
	// A storage binding with no mip count sees one level, the base one.
	g, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx))
	if err != nil {
		t.Fatal(err)
	}
	if err := texRunPass(t, d, k, g, 1, 1); err != nil {
		t.Fatal(err)
	}
	got := texRead(t, d, tx, tx.Level(0, 0))
	for y := 0; y < 4; y++ {
		for x := 0; x < 4; x++ {
			o := 4 * (4*y + x)
			// Values 0..3 clamp into the unorm range: 0, then 1 and above give 255.
			w := []byte{map[bool]byte{true: 255}[x > 0], map[bool]byte{true: 255}[y > 0], 255, 255}
			if !bytes.Equal(got[o:o+4], w) {
				t.Fatalf("texel (%d,%d) = %v, want %v", x, y, got[o:o+4], w)
			}
		}
	}
	if n := bytes.Count(texRead(t, d, tx, tx.Level(1, 0)), []byte{255}); n != 0 {
		t.Fatalf("level 1 was written")
	}
	// A storage view of level 1 writes level 1 only (the shader's 4x4 grid covers its 2x2 texels).
	g1, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx, onegpu.MipView(1)))
	if err != nil {
		t.Fatal(err)
	}
	if err := texRunPass(t, d, k, g1, 1, 1); err != nil {
		t.Fatal(err)
	}
	if got := texRead(t, d, tx, tx.Level(1, 0)); !bytes.Equal(got, []byte{0, 0, 255, 255, 255, 0, 255, 255, 0, 255, 255, 255, 255, 255, 255, 255}) {
		t.Fatalf("level 1 = %v", got)
	}
	var se *onegpu.ShapeError
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx, onegpu.ViewDesc{MipCount: 2})); !errors.As(err, &se) {
		t.Errorf("a storage view of two levels: %v", err)
	}
	sampledOnly := texNew(t, d, onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, onegpu.TextureSampled))
	if _, err := k.NewBindGroup(0, onegpu.TextureEntry(0, sampledOnly)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("a texture without storage usage: %v", err)
	}
}

func TestViewKinds(t *testing.T) {
	d := openCPU(t)
	k, err := d.NewKernel(cmpShader(t, texSampleSrc, "main"))
	if err != nil {
		t.Fatal(err)
	}
	defer k.Close()
	smp, _ := d.NewSampler(onegpu.NearestSampler())
	defer smp.Close()
	out, _ := d.NewBuffer(onegpu.BufferDesc{Size: 64, Usage: onegpu.DefaultComputeUsage})
	cube := texNew(t, d, onegpu.TextureCube(2, 2, onegpu.FormatRgba8Unorm, texCopyUsage))
	bind := func(tx *onegpu.Texture, v onegpu.ViewDesc) error {
		_, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx, v), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out))
		return err
	}
	for name, v := range map[string]onegpu.ViewDesc{
		"one face":        onegpu.LayerView(7),
		"face as 2d":      {Kind: onegpu.View2D, BaseLayer: 3, LayerCount: 1},
		"cube":            {Kind: onegpu.ViewCube, BaseLayer: 6, LayerCount: 6},
		"cube array":      {Kind: onegpu.ViewCubeArray},
		"layers":          {Kind: onegpu.View2DArray, BaseLayer: 2, LayerCount: 4},
		"auto six":        {BaseLayer: 6, LayerCount: 6},
		"auto to the end": {BaseLayer: 4},
	} {
		if err := bind(cube, v); err != nil {
			t.Errorf("%s: %v", name, err)
		}
	}
	var se *onegpu.ShapeError
	for name, v := range map[string]onegpu.ViewDesc{
		"cube of three":       {Kind: onegpu.ViewCube, LayerCount: 3},
		"cube array of 7":     {Kind: onegpu.ViewCubeArray, LayerCount: 7},
		"layers past the end": {BaseLayer: 11, LayerCount: 2},
		"layer past the end":  {BaseLayer: 12},
		"2d of two":           {Kind: onegpu.View2D, LayerCount: 2},
		"3d of a cube":        {Kind: onegpu.View3D},
		"unknown kind":        {Kind: 77},
	} {
		if err := bind(cube, v); !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", name, err)
		}
	}
	vol := texNew(t, d, onegpu.Texture3D(4, 4, 4, onegpu.FormatR8Unorm, texCopyUsage))
	if err := bind(vol, onegpu.ViewDesc{Kind: onegpu.View3D}); err != nil {
		t.Errorf("3-D view of a volume: %v", err)
	}
	if err := bind(vol, onegpu.ViewDesc{Kind: onegpu.View2D}); !errors.As(err, &se) {
		t.Errorf("2-D view of a volume: %v", err)
	}
}
