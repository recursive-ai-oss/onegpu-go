//go:build (linux && !android && (amd64 || arm64)) || windows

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

// The Vulkan texture tests run the same operations on the CPU backend and on a Vulkan device and compare the bytes:
// the CPU backend implements the layouts of driver/texture.go in plain Go, so any difference is the Vulkan backend's.

func tvRoundTrip(t *testing.T, d *onegpu.Device, desc onegpu.TextureDesc, seed byte) [][]byte {
	t.Helper()
	tx := texNew(t, d, desc)
	var out [][]byte
	for m := uint32(0); m < tx.Mips(); m++ {
		for l := uint32(0); l < tx.Layers(); l++ {
			r := tx.Level(m, l)
			data := texBytes(int(tx.LevelBytes(m)), seed+byte(13*m+l))
			if err := d.WriteTexture(context.Background(), tx, r, data); err != nil {
				t.Fatal(err)
			}
			got := texRead(t, d, tx, r)
			if !bytes.Equal(got, data) {
				t.Fatalf("%v mip %d layer %d: round trip differs", desc.Format, m, l)
			}
			out = append(out, got)
		}
	}
	return out
}

func TestVulkanTextureRoundTrip(t *testing.T) {
	d := cvOpen(t)
	for _, f := range []onegpu.Format{onegpu.FormatR8Unorm, onegpu.FormatRg8Unorm, onegpu.FormatRgba8Unorm, onegpu.FormatBgra8Unorm,
		onegpu.FormatR16Float, onegpu.FormatRgba16Float, onegpu.FormatR32Float, onegpu.FormatRgba32Float, onegpu.FormatR32Uint,
		onegpu.FormatRgb10A2Unorm, onegpu.FormatRgba8Uint, onegpu.FormatRg32Uint, onegpu.FormatR32Sint} {
		desc := onegpu.Texture2D(13, 7, f, texCopyUsage)
		desc.Mips, desc.Layers = 3, 2
		tvRoundTrip(t, d, desc, byte(f))
	}
	// 3-D and cube textures.
	desc := onegpu.Texture3D(5, 4, 3, onegpu.FormatRgba8Unorm, texCopyUsage)
	desc.Mips = 2
	tvRoundTrip(t, d, desc, 3)
	cube := onegpu.TextureCube(4, 1, onegpu.FormatRgba8Unorm, texCopyUsage)
	tvRoundTrip(t, d, cube, 9)
	// A region larger than one staging chunk goes through several copies.
	big := onegpu.Texture2D(2048, 1024, onegpu.FormatRgba32Float, texCopyUsage)
	tx := texNew(t, d, big)
	data := texBytes(2048*1024*16, 5)
	if err := d.WriteTexture(context.Background(), tx, tx.Level(0, 0), data); err != nil {
		t.Fatal(err)
	}
	if !bytes.Equal(texRead(t, d, tx, tx.Level(0, 0)), data) {
		t.Fatal("multi-chunk upload differs")
	}
	// A sub-rectangle changes only its own texels.
	small := texNew(t, d, onegpu.Texture2D(6, 6, onegpu.FormatR8Unorm, texCopyUsage))
	_ = d.WriteTexture(context.Background(), small, small.Level(0, 0), make([]byte, 36))
	if err := d.WriteTexture(context.Background(), small, rect(0, 0, 2, 3, 2, 2), []byte{1, 2, 3, 4}); err != nil {
		t.Fatal(err)
	}
	got := texRead(t, d, small, small.Level(0, 0))
	if got[3*6+2] != 1 || got[3*6+3] != 2 || got[4*6+2] != 3 || got[4*6+3] != 4 || got[0] != 0 {
		t.Fatalf("sub-rectangle write: %v", got)
	}
}

func TestVulkanDepthStencilRoundTrip(t *testing.T) {
	d := cvOpen(t)
	desc := onegpu.TextureDesc{Width: 7, Height: 5, Depth: 1, Layers: 1, Mips: 1, SampleCount: 1, Format: onegpu.FormatDepth32FloatStencil8, Usage: texCopyUsage}
	tx, err := d.NewTexture(desc)
	if err != nil {
		var ue *onegpu.UnsupportedError
		if errors.As(err, &ue) {
			t.Skip(err)
		}
		t.Fatal(err)
	}
	defer tx.Close()
	data := texBytes(7*5*8, 1)
	if err := d.WriteTexture(context.Background(), tx, tx.Level(0, 0), data); err != nil {
		t.Fatal(err)
	}
	got := texRead(t, d, tx, tx.Level(0, 0))
	for i := 0; i < 35; i++ {
		if !bytes.Equal(got[8*i:8*i+5], data[8*i:8*i+5]) {
			t.Fatalf("texel %d: depth and stencil %x, want %x", i, got[8*i:8*i+5], data[8*i:8*i+5])
		}
	}
}

// tvBoth runs fn on a CPU and a Vulkan device and returns what each produced.
func tvBoth(t *testing.T, fn func(*testing.T, *onegpu.Device) []byte) (cpu, vkb []byte) {
	t.Helper()
	return fn(t, openCPU(t)), fn(t, cvOpen(t))
}

func TestVulkanBufferTextureCopies(t *testing.T) {
	run := func(t *testing.T, d *onegpu.Device) []byte {
		desc := onegpu.Texture2D(9, 6, onegpu.FormatRgba8Unorm, texCopyUsage)
		desc.Mips = 2
		tx := texNew(t, d, desc)
		// The CPU backend starts zeroed, a GPU texture undefined: write both zeros first.
		_ = d.WriteTexture(context.Background(), tx, tx.Level(0, 0), make([]byte, 9*6*4))
		src, err := d.NewBuffer(onegpu.BufferDesc{Size: 4096, Usage: onegpu.BufferCopySrc | onegpu.BufferCopyDst})
		if err != nil {
			t.Fatal(err)
		}
		defer src.Close()
		if err := d.WriteBuffer(context.Background(), src, 0, texBytes(4096, 3)); err != nil {
			t.Fatal(err)
		}
		// 5x3 texels at (2,1) from a pitch of 64 bytes starting 8 bytes in, then 2x1 texels at (1,0) of level 1.
		enc, _ := d.NewEncoder()
		if err := enc.CopyBufferToTexture(src, onegpu.BufferLayout{Offset: 8, BytesPerRow: 64}, tx, rect(0, 0, 2, 1, 5, 3)); err != nil {
			t.Fatal(err)
		}
		if err := enc.CopyBufferToTexture(src, onegpu.BufferLayout{Offset: 256}, tx, rect(1, 0, 1, 0, 2, 1)); err != nil {
			t.Fatal(err)
		}
		dst, err := d.NewBuffer(onegpu.BufferDesc{Size: 4096, Usage: onegpu.BufferCopySrc | onegpu.BufferCopyDst})
		if err != nil {
			t.Fatal(err)
		}
		defer dst.Close()
		if err := enc.CopyTextureToBuffer(tx, rect(0, 0, 0, 0, 9, 6), dst, onegpu.BufferLayout{Offset: 16, BytesPerRow: 48}); err != nil {
			t.Fatal(err)
		}
		if err := d.Submit(context.Background(), enc); err != nil {
			t.Fatal(err)
		}
		out := make([]byte, 4096)
		if err := d.ReadBuffer(context.Background(), dst, 0, out); err != nil {
			t.Fatal(err)
		}
		return out
	}
	cpu, vkb := tvBoth(t, run)
	// Only the texel bytes of each row are written; the padding up to the 48-byte pitch is not.
	for row := 0; row < 6; row++ {
		at := 16 + 48*row
		if !bytes.Equal(cpu[at:at+36], vkb[at:at+36]) {
			t.Fatalf("row %d of the texture-to-buffer copy differs from the CPU backend", row)
		}
	}
}

func TestVulkanCopyTexture(t *testing.T) {
	run := func(t *testing.T, d *onegpu.Device) []byte {
		desc := onegpu.Texture2D(8, 8, onegpu.FormatRg16Float, texCopyUsage)
		desc.Mips, desc.Layers = 3, 2
		a, b := texNew(t, d, desc), texNew(t, d, desc)
		for m := uint32(0); m < 3; m++ {
			for l := uint32(0); l < 2; l++ {
				_ = d.WriteTexture(context.Background(), a, a.Level(m, l), texBytes(int(a.LevelBytes(m)), byte(40*m+l)))
			}
		}
		enc, _ := d.NewEncoder()
		if err := enc.CopyTexture(a, b); err != nil {
			t.Fatal(err)
		}
		// A region copy inside one texture between two layers.
		if err := enc.CopyTextureRegion(a, rect(0, 0, 1, 1, 3, 2), b, rect(0, 1, 4, 5, 3, 2)); err != nil {
			t.Fatal(err)
		}
		if err := d.Submit(context.Background(), enc); err != nil {
			t.Fatal(err)
		}
		var all []byte
		for m := uint32(0); m < 3; m++ {
			for l := uint32(0); l < 2; l++ {
				all = append(all, texRead(t, d, b, b.Level(m, l))...)
			}
		}
		return all
	}
	cpu, vkb := tvBoth(t, run)
	if !bytes.Equal(cpu, vkb) {
		t.Fatal("texture copy differs from the CPU backend")
	}
}

func TestVulkanGenerateMips(t *testing.T) {
	d := cvOpen(t)
	desc := onegpu.Texture2D(8, 8, onegpu.FormatRgba8Unorm, texCopyUsage)
	desc.Mips = 4
	tx := texNew(t, d, desc)
	data := make([]byte, 8*8*4)
	for i := 0; i < 64; i++ {
		v := byte(0)
		if (i%8+i/8)%2 == 0 {
			v = 255
		}
		copy(data[4*i:], []byte{v, v, v, 255})
	}
	_ = d.WriteTexture(context.Background(), tx, tx.Level(0, 0), data)
	enc, _ := d.NewEncoder()
	if err := enc.GenerateMips(tx); err != nil {
		t.Fatal(err)
	}
	if err := d.Submit(context.Background(), enc); err != nil {
		t.Fatal(err)
	}
	// A checkerboard averages to mid grey at every level.
	for m := uint32(1); m < 4; m++ {
		for i, b := range texRead(t, d, tx, tx.Level(m, 0)) {
			if i%4 == 3 && b != 255 || i%4 != 3 && (b < 127 || b > 129) {
				t.Fatalf("level %d byte %d = %d", m, i, b)
			}
		}
	}
}

const tvSampleSrc = `
Texture2D<float4> Tex : register(t0);
SamplerState Smp : register(s1);
RWStructuredBuffer<float4> Out : register(u2);
[numthreads(16, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    float2 uv = float2((id.x + 0.5) / 16.0, 0.3125);
    Out[id.x] = Tex.SampleLevel(Smp, uv, 0);
}
`

// TestVulkanSampleTexture binds a texture and a sampler to a compute shader and compares the samples with the CPU
// backend's, for the filters and address modes.
func TestVulkanSampleTexture(t *testing.T) {
	run := func(t *testing.T, d *onegpu.Device, sd onegpu.SamplerDesc) []float32 {
		tx := texNew(t, d, onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, texCopyUsage))
		_ = d.WriteTexture(context.Background(), tx, tx.Level(0, 0), texBytes(64, 11))
		smp, err := d.NewSampler(sd)
		if err != nil {
			t.Fatal(err)
		}
		defer smp.Close()
		k, err := d.NewKernel(cmpShader(t, tvSampleSrc, "main"))
		if err != nil {
			t.Fatal(err)
		}
		defer k.Close()
		out, err := d.NewBuffer(onegpu.BufferDesc{Size: 16 * 16, Usage: onegpu.BufferStorage | onegpu.BufferCopySrc})
		if err != nil {
			t.Fatal(err)
		}
		defer out.Close()
		g, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tx), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out))
		if err != nil {
			t.Fatal(err)
		}
		defer g.Close()
		enc, _ := d.NewEncoder()
		p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
		_ = p.SetPipeline(k.Pipeline())
		_ = p.SetBindGroup(0, g)
		_ = p.Dispatch(1, 1, 1)
		_ = p.End()
		if err := d.Submit(context.Background(), enc); err != nil {
			t.Fatal(err)
		}
		raw := make([]byte, 256)
		if err := d.ReadBuffer(context.Background(), out, 0, raw); err != nil {
			t.Fatal(err)
		}
		f := make([]float32, 64)
		for i := range f {
			f[i] = math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i:]))
		}
		return f
	}
	cpu, vkd := openCPU(t), cvOpen(t)
	for name, sd := range map[string]onegpu.SamplerDesc{
		"nearest": onegpu.NearestSampler(),
		"linear":  onegpu.LinearSampler(),
		"mirror":  {Mag: onegpu.FilterLinear, Min: onegpu.FilterLinear, AddressU: onegpu.AddressMirror, AddressV: onegpu.AddressRepeat},
	} {
		want, got := run(t, cpu, sd), run(t, vkd, sd)
		for i := range want {
			if math.Abs(float64(want[i]-got[i])) > 0.01 {
				t.Fatalf("%s: sample %d is %v, the CPU backend's is %v", name, i, got[i], want[i])
			}
		}
	}
}

func TestVulkanTextureLimits(t *testing.T) {
	d := cvOpen(t)
	var ue *onegpu.UnsupportedError
	// Storage usage on a format the device does not list for it is refused before the driver is called.
	_, err := d.NewTexture(onegpu.Texture2D(4, 4, onegpu.FormatRgba8UnormSrgb, onegpu.TextureStorage))
	if !errors.As(err, &ue) {
		t.Errorf("sRGB storage: %v", err)
	}
	if _, err := d.NewTexture(onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, onegpu.TextureSampled)); err != nil {
		t.Errorf("sampled only: %v", err)
	}
}
