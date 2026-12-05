package onegpu_test

import (
	"bytes"
	"context"
	"errors"
	"math"
	"testing"

	"recursiveai.org/go/onegpu"
)

const texCopyUsage = onegpu.TextureSampled | onegpu.TextureCopySrc | onegpu.TextureCopyDst

func texNew(t testing.TB, d *onegpu.Device, desc onegpu.TextureDesc) *onegpu.Texture {
	t.Helper()
	tx, err := d.NewTexture(desc)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = tx.Close() })
	return tx
}

func texBytes(n int, seed byte) []byte {
	b := make([]byte, n)
	for i := range b {
		b[i] = seed + byte(i*7)
	}
	return b
}

func texRead(t testing.TB, d *onegpu.Device, tx *onegpu.Texture, r onegpu.TextureRegion) []byte {
	t.Helper()
	out := make([]byte, uint64(r.Width)*uint64(r.Height)*uint64(r.Depth)*uint64(tx.Format().BytesPerTexel()))
	if err := d.ReadTexture(context.Background(), tx, r, out); err != nil {
		t.Fatal(err)
	}
	return out
}

func TestNewTextureRules(t *testing.T) {
	d := openCPU(t)
	caps := d.Capabilities()
	ok := onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, texCopyUsage)
	mod := func(f func(*onegpu.TextureDesc)) onegpu.TextureDesc { c := ok; f(&c); return c }
	shape := []struct {
		name string
		desc onegpu.TextureDesc
	}{
		{"undefined format", mod(func(c *onegpu.TextureDesc) { c.Format = onegpu.FormatUndefined })},
		{"unknown format", mod(func(c *onegpu.TextureDesc) { c.Format = 200 })},
		{"no usage", mod(func(c *onegpu.TextureDesc) { c.Usage = 0 })},
		{"unknown usage", mod(func(c *onegpu.TextureDesc) { c.Usage |= 1 << 20 })},
		{"zero width", mod(func(c *onegpu.TextureDesc) { c.Width = 0 })},
		{"zero height", mod(func(c *onegpu.TextureDesc) { c.Height = 0 })},
		{"too many mips", mod(func(c *onegpu.TextureDesc) { c.Mips = 4 })},
		{"2-D with depth", mod(func(c *onegpu.TextureDesc) { c.Depth = 2 })},
		{"1-D with height", mod(func(c *onegpu.TextureDesc) { c.Dimension = onegpu.Dimension1D })},
		{"3-D with layers", mod(func(c *onegpu.TextureDesc) { c.Dimension, c.Layers = onegpu.Dimension3D, 2 })},
		{"cube one layer", mod(func(c *onegpu.TextureDesc) { c.Dimension = onegpu.DimensionCube })},
		{"cube five layers", mod(func(c *onegpu.TextureDesc) { c.Dimension, c.Layers = onegpu.DimensionCube, 5 })},
		{"cube not square", mod(func(c *onegpu.TextureDesc) { c.Dimension, c.Layers, c.Height = onegpu.DimensionCube, 6, 2 })},
		{"three samples", mod(func(c *onegpu.TextureDesc) { c.SampleCount, c.Usage = 3, onegpu.TextureRenderTarget })},
		{"samples with mips", mod(func(c *onegpu.TextureDesc) { c.SampleCount, c.Mips, c.Usage = 4, 2, onegpu.TextureRenderTarget })},
		{"samples without render target", mod(func(c *onegpu.TextureDesc) { c.SampleCount = 4 })},
		{"samples of a volume", mod(func(c *onegpu.TextureDesc) {
			c.SampleCount, c.Dimension, c.Usage = 4, onegpu.Dimension3D, onegpu.TextureRenderTarget
		})},
	}
	for _, c := range shape {
		_, err := d.NewTexture(c.desc)
		var se *onegpu.ShapeError
		if !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", c.name, err)
		}
	}
	limit := []struct {
		name string
		desc onegpu.TextureDesc
	}{
		{"width over max", mod(func(c *onegpu.TextureDesc) { c.Width = caps.MaxTextureSize + 1; c.Height = 1 })},
		{"layers over max", mod(func(c *onegpu.TextureDesc) { c.Layers = caps.MaxArrayLayers + 1 })},
		{"volume over max", onegpu.Texture3D(1, 1, caps.MaxTextureSize3D+1, onegpu.FormatR8Unorm, texCopyUsage)},
		{"too many samples", mod(func(c *onegpu.TextureDesc) { c.SampleCount, c.Usage = 8, onegpu.TextureRenderTarget })},
		{"storage of sRGB", mod(func(c *onegpu.TextureDesc) { c.Format, c.Usage = onegpu.FormatRgba8UnormSrgb, onegpu.TextureStorage })},
		{"storage of Rg11B10", mod(func(c *onegpu.TextureDesc) { c.Format, c.Usage = onegpu.FormatRg11B10Float, onegpu.TextureStorage })},
		{"storage of depth", mod(func(c *onegpu.TextureDesc) { c.Format, c.Usage = onegpu.FormatDepth32Float, onegpu.TextureStorage })},
	}
	for _, c := range limit {
		_, err := d.NewTexture(c.desc)
		var ue *onegpu.UnsupportedError
		if !errors.As(err, &ue) || !errors.Is(err, onegpu.ErrUnsupported) {
			t.Errorf("%s: err = %v, want an UnsupportedError", c.name, err)
		}
	}
	// A texture over the memory the host can give is an out-of-memory error with nothing left allocated.
	_, err := d.NewTexture(onegpu.Texture2D(16384, 16384, onegpu.FormatRgba32Float, texCopyUsage))
	if !errors.Is(err, onegpu.ErrOutOfMemory) {
		t.Errorf("a 4 GiB texture: err = %v", err)
	}
	// What the rules allow.
	for _, desc := range []onegpu.TextureDesc{
		ok, onegpu.TextureCube(8, 2, onegpu.FormatRgba8Unorm, texCopyUsage), onegpu.Texture3D(4, 4, 4, onegpu.FormatR32Float, texCopyUsage),
		mod(func(c *onegpu.TextureDesc) { c.Mips = 3; c.Layers = 5 }),
		mod(func(c *onegpu.TextureDesc) { c.Dimension, c.Height = onegpu.Dimension1D, 1 }),
		mod(func(c *onegpu.TextureDesc) { c.SampleCount, c.Usage = 4, onegpu.TextureRenderTarget }),
		mod(func(c *onegpu.TextureDesc) {
			c.Width, c.Height = caps.MaxTextureSize, 1
			c.Format = onegpu.FormatR8Unorm
		}),
	} {
		tx, err := d.NewTexture(desc)
		if err != nil {
			t.Errorf("%+v: %v", desc, err)
			continue
		}
		if tx.Desc() != desc || tx.Format() != desc.Format || tx.Mips() != desc.Mips {
			t.Errorf("texture reports %+v", tx.Desc())
		}
		_ = tx.Close()
		if err := tx.Close(); err != nil {
			t.Errorf("closing twice: %v", err)
		}
	}
}

func TestTextureHelpers(t *testing.T) {
	if onegpu.FullMipCount(1, 1, 1) != 1 || onegpu.FullMipCount(16, 4, 1) != 5 || onegpu.FullMipCount(5, 6, 7) != 3 || onegpu.FullMipCount(1, 1, 33) != 6 {
		t.Error("FullMipCount")
	}
	if w, h, d := onegpu.LevelSize(10, 3, 5, 2); w != 2 || h != 1 || d != 1 {
		t.Errorf("LevelSize = %d %d %d", w, h, d)
	}
	if n := onegpu.LevelByteSize(onegpu.FormatRgba16Float, 8, 8, 1, 1); n != 4*4*8 {
		t.Errorf("LevelByteSize = %d", n)
	}
	for f := onegpu.Format(1); int(f) < 25; f++ {
		g, ok := onegpu.ParseFormat(f.String())
		if !ok || g != f || f.BytesPerTexel() == 0 {
			t.Errorf("format %d: %q parses as %d", f, f, g)
		}
	}
	if n := onegpu.FormatDepth32FloatStencil8.BytesPerTexel(); n != 8 {
		t.Errorf("Depth32FloatStencil8 has %d bytes", n)
	}
}

func TestTextureWriteRead(t *testing.T) {
	d := openCPU(t)
	desc := onegpu.Texture2D(5, 3, onegpu.FormatRg16Float, texCopyUsage)
	desc.Mips, desc.Layers = 3, 2
	tx := texNew(t, d, desc)
	for m := uint32(0); m < 3; m++ {
		for l := uint32(0); l < 2; l++ {
			data := texBytes(int(tx.LevelBytes(m)), byte(10*m+l))
			if err := d.WriteTexture(context.Background(), tx, tx.Level(m, l), data); err != nil {
				t.Fatal(err)
			}
			if got := texRead(t, d, tx, tx.Level(m, l)); !bytes.Equal(got, data) {
				t.Fatalf("level %d layer %d round trip differs", m, l)
			}
		}
	}
	// A sub-rectangle touches only its texels.
	zero := rect(0, 0, 0, 0, 5, 3)
	_ = d.WriteTexture(context.Background(), tx, zero, make([]byte, 5*3*4))
	if err := d.WriteTexture(context.Background(), tx, rect(0, 0, 1, 1, 2, 2), []byte{1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4}); err != nil {
		t.Fatal(err)
	}
	got := texRead(t, d, tx, zero)
	for y := 0; y < 3; y++ {
		for x := 0; x < 5; x++ {
			in := x >= 1 && x < 3 && y >= 1 && y < 3
			if (got[4*(y*5+x)] != 0) != in {
				t.Fatalf("texel (%d,%d) = %v", x, y, got[4*(y*5+x):4*(y*5+x)+4])
			}
		}
	}
	// Reading back a region reads exactly it.
	if got := texRead(t, d, tx, rect(0, 0, 2, 2, 1, 1)); !bytes.Equal(got, []byte{4, 4, 4, 4}) {
		t.Fatalf("texel (2,2) = %v", got)
	}
	// Errors.
	var se *onegpu.ShapeError
	for name, f := range map[string]func() error{
		"short data":   func() error { return d.WriteTexture(context.Background(), tx, tx.Level(0, 0), make([]byte, 59)) },
		"long data":    func() error { return d.WriteTexture(context.Background(), tx, tx.Level(0, 0), make([]byte, 61)) },
		"no level":     func() error { return d.WriteTexture(context.Background(), tx, tx.Level(3, 0), nil) },
		"no layer":     func() error { return d.WriteTexture(context.Background(), tx, tx.Level(0, 2), make([]byte, 60)) },
		"empty region": func() error { return d.WriteTexture(context.Background(), tx, rect(0, 0, 0, 0, 0, 1), nil) },
		"past right":   func() error { return d.WriteTexture(context.Background(), tx, rect(0, 0, 4, 0, 2, 1), make([]byte, 8)) },
		"past bottom":  func() error { return d.WriteTexture(context.Background(), tx, rect(0, 0, 0, 2, 1, 2), make([]byte, 8)) },
		"z in 2-D": func() error {
			r := rect(0, 0, 0, 0, 1, 1)
			r.Z = 1
			return d.WriteTexture(context.Background(), tx, r, make([]byte, 4))
		},
		"read size":   func() error { return d.ReadTexture(context.Background(), tx, tx.Level(0, 0), make([]byte, 5)) },
		"nil texture": func() error { return d.WriteTexture(context.Background(), nil, tx.Level(0, 0), nil) },
	} {
		if err := f(); !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", name, err)
		}
	}
	// Usage and closed textures are misuse.
	ro := texNew(t, d, onegpu.Texture2D(2, 2, onegpu.FormatR8Unorm, onegpu.TextureSampled))
	if err := d.WriteTexture(context.Background(), ro, ro.Level(0, 0), make([]byte, 4)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("write without copy-dst: %v", err)
	}
	if err := d.ReadTexture(context.Background(), ro, ro.Level(0, 0), make([]byte, 4)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("read without copy-src: %v", err)
	}
	_ = tx.Close()
	if err := d.WriteTexture(context.Background(), tx, tx.Level(0, 0), make([]byte, 60)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("write to a closed texture: %v", err)
	}
	// A texture of another device is refused.
	other := openCPU(t)
	if err := other.WriteTexture(context.Background(), ro, ro.Level(0, 0), make([]byte, 4)); !errors.As(err, &se) {
		t.Errorf("foreign texture: %v", err)
	}
	// Async reads finish in order.
	a := texNew(t, d, onegpu.Texture2D(2, 2, onegpu.FormatR8Unorm, texCopyUsage))
	_ = d.WriteTexture(context.Background(), a, a.Level(0, 0), []byte{1, 2, 3, 4})
	buf := make([]byte, 4)
	p, err := d.ReadTextureAsync(a, a.Level(0, 0), buf)
	if err != nil {
		t.Fatal(err)
	}
	if err := p.Wait(context.Background()); err != nil || !bytes.Equal(buf, []byte{1, 2, 3, 4}) {
		t.Fatalf("async read: %v %v", err, buf)
	}
}

func TestBufferTextureCopies(t *testing.T) {
	d := openCPU(t)
	ctx := context.Background()
	tx := texNew(t, d, onegpu.Texture2D(4, 3, onegpu.FormatRgba8Unorm, texCopyUsage))
	data := texBytes(4*3*4, 3)
	if err := d.WriteTexture(context.Background(), tx, tx.Level(0, 0), data); err != nil {
		t.Fatal(err)
	}
	buf, err := d.NewBuffer(onegpu.BufferDesc{Size: 256, Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		t.Fatal(err)
	}
	// Texture to buffer with a 32-byte row pitch, from offset 16.
	enc, _ := d.NewEncoder()
	if err := enc.CopyTextureToBuffer(tx, tx.Level(0, 0), buf, onegpu.BufferLayout{Offset: 16, BytesPerRow: 32}); err != nil {
		t.Fatal(err)
	}
	if err := d.Submit(context.Background(), enc); err != nil {
		t.Fatal(err)
	}
	raw := make([]byte, 256)
	if err := d.ReadBuffer(ctx, buf, 0, raw); err != nil {
		t.Fatal(err)
	}
	for y := 0; y < 3; y++ {
		if !bytes.Equal(raw[16+32*y:16+32*y+16], data[16*y:16*y+16]) {
			t.Fatalf("row %d: %v", y, raw[16+32*y:16+32*y+16])
		}
		if y < 2 && !bytes.Equal(raw[16+32*y+16:16+32*y+32], make([]byte, 16)) {
			t.Fatalf("padding of row %d was written", y)
		}
	}
	// Buffer to another texture, a 2x2 sub-rectangle, and back through the same pitch.
	dst := texNew(t, d, onegpu.Texture2D(4, 3, onegpu.FormatRgba8Unorm, texCopyUsage))
	enc, _ = d.NewEncoder()
	if err := enc.CopyBufferToTexture(buf, onegpu.BufferLayout{Offset: 16, BytesPerRow: 32}, dst, rect(0, 0, 1, 1, 2, 2)); err != nil {
		t.Fatal(err)
	}
	_ = d.Submit(context.Background(), enc)
	got := texRead(t, d, dst, dst.Level(0, 0))
	for y := 0; y < 3; y++ {
		for x := 0; x < 4; x++ {
			in := x >= 1 && x < 3 && y >= 1
			texel := got[4*(4*y+x) : 4*(4*y+x)+4]
			if in {
				sy, sx := y-1, x-1
				if !bytes.Equal(texel, raw[16+32*sy+4*sx:16+32*sy+4*sx+4]) {
					t.Fatalf("texel (%d,%d) = %v", x, y, texel)
				}
			} else if !bytes.Equal(texel, []byte{0, 0, 0, 0}) {
				t.Fatalf("texel (%d,%d) outside the region = %v", x, y, texel)
			}
		}
	}
	// Rules of the buffer side.
	enc, _ = d.NewEncoder()
	var se *onegpu.ShapeError
	for name, f := range map[string]func() error{
		"unaligned offset": func() error {
			return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{Offset: 2}, dst, dst.Level(0, 0))
		},
		"offset not a multiple": func() error {
			return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{Offset: 6}, dst, dst.Level(0, 0))
		},
		"row pitch too small": func() error {
			return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{BytesPerRow: 8}, dst, dst.Level(0, 0))
		},
		"row pitch not texels": func() error {
			return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{BytesPerRow: 18}, dst, dst.Level(0, 0))
		},
		"images too short": func() error {
			return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{RowsPerImage: 2}, dst, dst.Level(0, 0))
		},
		"past the buffer": func() error {
			return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{Offset: 224}, dst, dst.Level(0, 0))
		},
		"missing level": func() error { return enc.CopyBufferToTexture(buf, onegpu.BufferLayout{}, dst, dst.Level(1, 0)) },
		"to buffer past": func() error {
			return enc.CopyTextureToBuffer(tx, tx.Level(0, 0), buf, onegpu.BufferLayout{Offset: 240})
		},
	} {
		if err := f(); !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", name, err)
		}
	}
	noSrc, _ := d.NewBuffer(onegpu.BufferDesc{Size: 64, Usage: onegpu.BufferCopyDst})
	if err := enc.CopyBufferToTexture(noSrc, onegpu.BufferLayout{}, dst, dst.Level(0, 0)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("buffer without copy-src: %v", err)
	}
	noDst := texNew(t, d, onegpu.Texture2D(4, 3, onegpu.FormatRgba8Unorm, onegpu.TextureSampled))
	if err := enc.CopyBufferToTexture(buf, onegpu.BufferLayout{}, noDst, noDst.Level(0, 0)); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("texture without copy-dst: %v", err)
	}
	// A closed texture fails the submission rather than the recording.
	enc, _ = d.NewEncoder()
	if err := enc.CopyBufferToTexture(buf, onegpu.BufferLayout{}, dst, dst.Level(0, 0)); err != nil {
		t.Fatal(err)
	}
	_ = dst.Close()
	if err := d.Submit(context.Background(), enc); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("submit with a closed texture: %v", err)
	}
	// 3-D regions use both pitches.
	vol := texNew(t, d, onegpu.Texture3D(2, 2, 2, onegpu.FormatR8Unorm, texCopyUsage))
	enc, _ = d.NewEncoder()
	_ = d.WriteBuffer(context.Background(), buf, 0, []byte{1, 2, 0, 0, 3, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 6, 0, 0, 7, 8})
	if err := enc.CopyBufferToTexture(buf, onegpu.BufferLayout{BytesPerRow: 4, RowsPerImage: 4}, vol, vol.Level(0, 0)); err != nil {
		t.Fatal(err)
	}
	_ = d.Submit(context.Background(), enc)
	if got := texRead(t, d, vol, vol.Level(0, 0)); !bytes.Equal(got, []byte{1, 2, 3, 4, 5, 6, 7, 8}) {
		t.Fatalf("volume = %v", got)
	}
}

func TestCopyTexture(t *testing.T) {
	d := openCPU(t)
	desc := onegpu.Texture2D(4, 4, onegpu.FormatR16Float, texCopyUsage)
	desc.Mips, desc.Layers = 3, 2
	a, b := texNew(t, d, desc), texNew(t, d, desc)
	want := map[[2]uint32][]byte{}
	for m := uint32(0); m < 3; m++ {
		for l := uint32(0); l < 2; l++ {
			data := texBytes(int(a.LevelBytes(m)), byte(40*m+l))
			want[[2]uint32{m, l}] = data
			_ = d.WriteTexture(context.Background(), a, a.Level(m, l), data)
		}
	}
	enc, _ := d.NewEncoder()
	if err := enc.CopyTexture(a, b); err != nil {
		t.Fatal(err)
	}
	_ = d.Submit(context.Background(), enc)
	for k, w := range want {
		if got := texRead(t, d, b, b.Level(k[0], k[1])); !bytes.Equal(got, w) {
			t.Fatalf("level %d layer %d differs after the copy", k[0], k[1])
		}
	}
	// A region copy inside one texture.
	enc, _ = d.NewEncoder()
	if err := enc.CopyTextureRegion(a, rect(0, 0, 0, 0, 2, 2), a, rect(0, 1, 2, 2, 2, 2)); err != nil {
		t.Fatal(err)
	}
	if err := enc.CopyTextureRegion(a, rect(0, 0, 0, 0, 2, 2), a, rect(0, 0, 1, 1, 2, 2)); err == nil {
		t.Error("overlapping regions of one subresource were accepted")
	}
	_ = d.Submit(context.Background(), enc)
	l0 := want[[2]uint32{0, 0}]
	got := texRead(t, d, a, a.Level(0, 1))
	for y := 0; y < 2; y++ {
		for x := 0; x < 2; x++ {
			if !bytes.Equal(got[2*(4*(y+2)+x+2):2*(4*(y+2)+x+2)+2], l0[2*(4*y+x):2*(4*y+x)+2]) {
				t.Fatalf("region copy texel (%d,%d)", x, y)
			}
		}
	}
	// Mismatches are refused at recording.
	other := func(f func(*onegpu.TextureDesc)) *onegpu.Texture {
		c := desc
		f(&c)
		return texNew(t, d, c)
	}
	var se *onegpu.ShapeError
	enc, _ = d.NewEncoder()
	for name, dst := range map[string]*onegpu.Texture{
		"format":    other(func(c *onegpu.TextureDesc) { c.Format = onegpu.FormatR8Unorm }),
		"size":      other(func(c *onegpu.TextureDesc) { c.Width, c.Height, c.Mips = 8, 8, 4 }),
		"mips":      other(func(c *onegpu.TextureDesc) { c.Mips = 2 }),
		"layers":    other(func(c *onegpu.TextureDesc) { c.Layers = 3 }),
		"dimension": other(func(c *onegpu.TextureDesc) { c.Dimension, c.Layers = onegpu.DimensionCube, 6 }),
		"itself":    a,
	} {
		if err := enc.CopyTexture(a, dst); !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", name, err)
		}
	}
	noSrc := other(func(c *onegpu.TextureDesc) { c.Usage = onegpu.TextureCopyDst })
	if err := enc.CopyTexture(noSrc, b); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("source without copy-src: %v", err)
	}
	if err := enc.CopyTexture(a, noSrc); err != nil {
		t.Errorf("destination with only copy-dst: %v", err)
	}
}

func TestGenerateMipsEncoder(t *testing.T) {
	d := openCPU(t)
	desc := onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, texCopyUsage)
	desc.Mips = 3
	tx := texNew(t, d, desc)
	data := make([]byte, 64)
	for i := 0; i < 16; i++ {
		v := byte(0)
		if (i%4+i/4)%2 == 0 {
			v = 255
		}
		copy(data[4*i:], []byte{v, v, v, 255})
	}
	_ = d.WriteTexture(context.Background(), tx, tx.Level(0, 0), data)
	enc, _ := d.NewEncoder()
	if err := enc.GenerateMips(tx); err != nil {
		t.Fatal(err)
	}
	_ = d.Submit(context.Background(), enc)
	for _, m := range []uint32{1, 2} {
		for i, b := range texRead(t, d, tx, tx.Level(m, 0)) {
			if i%4 == 3 && b != 255 || i%4 != 3 && b != 128 {
				t.Fatalf("level %d byte %d = %d", m, i, b)
			}
		}
	}
	enc, _ = d.NewEncoder()
	var ue *onegpu.UnsupportedError
	depth := texNew(t, d, onegpu.TextureDesc{Width: 4, Height: 4, Depth: 1, Layers: 1, Mips: 3, SampleCount: 1, Format: onegpu.FormatDepth32Float, Usage: texCopyUsage})
	if err := enc.GenerateMips(depth); !errors.As(err, &ue) {
		t.Errorf("depth: err = %v", err)
	}
	ints := texNew(t, d, onegpu.TextureDesc{Width: 4, Height: 4, Depth: 1, Layers: 1, Mips: 3, SampleCount: 1, Format: onegpu.FormatR32Uint, Usage: texCopyUsage})
	if err := enc.GenerateMips(ints); !errors.As(err, &ue) {
		t.Errorf("integer: err = %v", err)
	}
	one := texNew(t, d, onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, texCopyUsage))
	if err := enc.GenerateMips(one); err != nil {
		t.Errorf("one level: %v", err)
	}
}

func TestSamplerDesc(t *testing.T) {
	d := openCPU(t)
	var se *onegpu.ShapeError
	for name, desc := range map[string]onegpu.SamplerDesc{
		"filter":          {Mag: 9},
		"address":         {AddressV: 7},
		"compare":         {Compare: 99},
		"anisotropy 0.5":  {MaxAnisotropy: 0.5},
		"anisotropy NaN":  {MaxAnisotropy: float32(math.NaN())},
		"negative minLod": {MinLod: -1},
		"NaN minLod":      {MinLod: float32(math.NaN())},
		"max below min":   {MinLod: 2, MaxLod: 1, LimitMaxLod: true},
	} {
		if _, err := d.NewSampler(desc); !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", name, err)
		}
	}
	if _, err := d.NewSampler(onegpu.SamplerDesc{MaxAnisotropy: 64}); !errors.Is(err, onegpu.ErrLimit) {
		t.Errorf("anisotropy over the device's: %v", err)
	}
	for _, desc := range []onegpu.SamplerDesc{{}, onegpu.LinearSampler(), onegpu.NearestSampler(), {MaxAnisotropy: 16, Compare: onegpu.CompareLessEqual},
		{MaxLod: 0, LimitMaxLod: true}, {MinLod: 1.25, MaxLod: 1.25, LimitMaxLod: true}} {
		s, err := d.NewSampler(desc)
		if err != nil {
			t.Errorf("%+v: %v", desc, err)
			continue
		}
		if s.Desc() != desc || s.Device() != d {
			t.Errorf("sampler reports %+v", s.Desc())
		}
		_ = s.Close()
		_ = s.Close()
	}
}

// rect is the region of a 2-D subresource from (x, y), width by height texels.
func rect(mip, layer, x, y, width, height uint32) onegpu.TextureRegion {
	return onegpu.TextureRegion{Mip: mip, Layer: layer, X: x, Y: y, Width: width, Height: height, Depth: 1}
}

// Zero Depth, Layers, Mips and SampleCount mean 1, and the texture reports the counts it got.
func TestTextureDescZeroCountsMeanOne(t *testing.T) {
	d := openCPU(t)
	tx := texNew(t, d, onegpu.TextureDesc{Width: 4, Height: 2, Format: onegpu.FormatRgba8Unorm, Usage: texCopyUsage})
	if tx.Depth() != 1 || tx.Layers() != 1 || tx.Mips() != 1 || tx.SampleCount() != 1 {
		t.Fatalf("counts %d %d %d %d, want all 1", tx.Depth(), tx.Layers(), tx.Mips(), tx.SampleCount())
	}
	vol := texNew(t, d, onegpu.TextureDesc{Width: 2, Height: 2, Format: onegpu.FormatRgba8Unorm, Usage: texCopyUsage, Dimension: onegpu.Dimension3D})
	if vol.Depth() != 1 {
		t.Fatalf("a 3-D texture with Depth 0 has depth %d", vol.Depth())
	}
}

// ReadTextureRGBA gives an image of RGBA texels, swizzles BGRA and refuses other formats.
func TestReadTextureRGBA(t *testing.T) {
	ctx := context.Background()
	d := openCPU(t)
	px := []byte{1, 2, 3, 4, 5, 6, 7, 8}
	for _, c := range []struct {
		f    onegpu.Format
		want []byte
	}{{onegpu.FormatRgba8Unorm, px}, {onegpu.FormatBgra8Unorm, []byte{3, 2, 1, 4, 7, 6, 5, 8}}} {
		tx := texNew(t, d, onegpu.Texture2D(2, 1, c.f, texCopyUsage))
		if err := d.WriteTexture(ctx, tx, tx.Level(0, 0), px); err != nil {
			t.Fatal(err)
		}
		img, err := d.ReadTextureRGBA(ctx, tx, tx.Level(0, 0))
		if err != nil {
			t.Fatal(err)
		}
		if !bytes.Equal(img.Pix, c.want) || img.Bounds().Dx() != 2 || img.Bounds().Dy() != 1 || img.Stride != 8 {
			t.Fatalf("%v: pix %v bounds %v", c.f, img.Pix, img.Bounds())
		}
	}
	r := texNew(t, d, onegpu.Texture2D(2, 1, onegpu.FormatR32Float, texCopyUsage))
	var se *onegpu.ShapeError
	if _, err := d.ReadTextureRGBA(ctx, r, r.Level(0, 0)); !errors.As(err, &se) {
		t.Fatalf("an R32Float texture: %v", err)
	}
}
