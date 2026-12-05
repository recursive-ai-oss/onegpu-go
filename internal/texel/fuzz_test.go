package texel

import (
	"math"
	"testing"
	"time"

	"recursiveai.org/go/onegpu/driver"
)

// These targets build textures the way the root hands them to a backend (the rules on driver.TextureDesc and
// driver.TextureRegion hold) and let the fuzz bytes choose everything else: sizes, formats, regions, pitches, sampler
// state and coordinates, including NaN and infinities.

// fzBound fails an iteration that takes long: every operation here is bounded by the size of the small image, so a
// slow input is a loop that follows its coordinates instead.
func fzBound(t *testing.T) func() {
	start := time.Now()
	return func() {
		if d := time.Since(start); d > 2*time.Second {
			t.Fatalf("one input took %v", d)
		}
	}
}

type fzReader struct {
	b []byte
	i int
}

func (r *fzReader) u8() byte {
	if r.i >= len(r.b) {
		return 0
	}
	v := r.b[r.i]
	r.i++
	return v
}

// n returns a value in [0, m).
func (r *fzReader) n(m int) int { return int(r.u8()) % m }

func (r *fzReader) u32() uint32 {
	return uint32(r.u8()) | uint32(r.u8())<<8 | uint32(r.u8())<<16 | uint32(r.u8())<<24
}

// f64 picks a special value or a finite one from the bytes.
func (r *fzReader) f64() float64 {
	switch r.u8() % 12 {
	case 0:
		return math.NaN()
	case 1:
		return math.Inf(1)
	case 2:
		return math.Inf(-1)
	case 3:
		return math.MaxFloat64
	case 4:
		return -math.MaxFloat64
	case 5:
		return math.SmallestNonzeroFloat64
	case 6:
		return 0
	case 7:
		return float64(int32(r.u32()))
	}
	return float64(int32(r.u32())) / 65536
}

func (r *fzReader) f32() float32 { return float32(r.f64()) }

// fzDesc builds a texture description that meets the contract, small enough to allocate every iteration.
func fzDesc(r *fzReader, multisample bool) driver.TextureDesc {
	d := driver.TextureDesc{Format: driver.Format(1 + r.n(driver.FormatCount-1)), Samples: 1, Usage: driver.TextureSampled | driver.TextureCopySrc | driver.TextureCopyDst}
	d.Dimension = driver.TextureDimension(r.n(4))
	d.Width, d.Height, d.Depth, d.Layers = uint32(1+r.n(9)), uint32(1+r.n(9)), 1, uint32(1+r.n(4))
	switch d.Dimension {
	case driver.Dimension1D:
		d.Height = 1
	case driver.DimensionCube:
		d.Height = d.Width
		d.Layers = 6 * uint32(1+r.n(2))
	case driver.Dimension3D:
		d.Depth, d.Layers = uint32(1+r.n(6)), 1
	}
	full := 1
	for m := max(d.Width, d.Height, d.Depth); m > 1; m >>= 1 {
		full++
	}
	d.Mips = uint32(1 + r.n(full))
	if multisample && d.Dimension == driver.Dimension2D && r.n(3) == 0 {
		d.Samples, d.Mips = 4, 1
	}
	return d
}

func fzRegion(r *fzReader, im *Image) driver.TextureRegion {
	mip := r.n(im.Mips)
	w, h, d := im.Level(mip)
	reg := driver.TextureRegion{Mip: uint32(mip), Layer: uint32(r.n(im.Layers))}
	reg.X, reg.Y, reg.Z = uint32(r.n(w)), uint32(r.n(h)), uint32(r.n(d))
	reg.Width, reg.Height, reg.Depth = uint32(1+r.n(w-int(reg.X))), uint32(1+r.n(h-int(reg.Y))), uint32(1+r.n(d-int(reg.Z)))
	return reg
}

func FuzzTexelCodec(f *testing.F) {
	f.Add([]byte{3, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16}, uint8(0))
	f.Add([]byte{9, 0xff, 0xff, 0x7f, 0x7f, 0, 0, 0xc0, 0x7f, 1, 2, 3, 4, 5, 6, 7, 8}, uint8(1))
	f.Fuzz(func(t *testing.T, data []byte, fmtByte uint8) {
		fm := driver.Format(1 + int(fmtByte)%(driver.FormatCount-1))
		buf := make([]byte, 16)
		copy(buf, data)
		tx := Decode(fm, buf)
		out := make([]byte, 16)
		Encode(fm, out, tx)
		switch fm {
		case driver.FormatR8Uint, driver.FormatR16Uint, driver.FormatRgba8Uint, driver.FormatR32Uint, driver.FormatR32Sint,
			driver.FormatRg32Uint, driver.FormatRgba32Uint, driver.FormatR8Unorm, driver.FormatRg8Unorm, driver.FormatRgba8Unorm,
			driver.FormatBgra8Unorm, driver.FormatDepth16Unorm:
			n := fm.BytesPerTexel()
			for i := 0; i < n; i++ {
				if buf[i] != out[i] {
					t.Fatalf("%v: texel % x re-encoded as % x", fm, buf[:n], out[:n])
				}
			}
		}
		// Encoding any decoded float texel, and any texel with wild floats, never leaves the texel's own bytes.
		var wild Texel
		r := &fzReader{b: data}
		for i := range wild.F {
			wild.F[i] = r.f64()
			wild.I[i] = r.u32()
		}
		guard := make([]byte, 32)
		Encode(fm, guard[8:8+fm.BytesPerTexel()], wild)
		for i := 0; i < 8; i++ {
			if guard[i] != 0 || guard[24+i] != 0 {
				t.Fatalf("%v: Encode wrote outside its texel", fm)
			}
		}
	})
}

// FuzzImageOps runs allocation, region reads and writes with pitches, texture-to-texture copies and mip generation.
func FuzzImageOps(f *testing.F) {
	f.Add([]byte{3, 5, 5, 1, 1, 2, 0, 2, 0, 0, 1, 1, 7, 7, 7, 3, 3, 3})
	f.Add([]byte{0, 8, 8, 2, 4, 3, 0, 3, 2, 1, 1, 0, 1, 1, 4, 4, 4, 4, 9, 9, 9})
	f.Fuzz(func(t *testing.T, data []byte) {
		defer fzBound(t)()
		r := &fzReader{b: data}
		desc := fzDesc(r, true)
		im, err := NewImage(desc)
		if err != nil {
			t.Fatal(err)
		}
		ms := desc.Samples > 1
		for k := 0; k < 4; k++ {
			reg := fzRegion(r, im)
			bpt := im.BPT
			if ms {
				// Multisampled textures are copied through render passes, never by region.
				break
			}
			tight := int(reg.Width) * int(reg.Height) * int(reg.Depth) * bpt
			src := make([]byte, tight)
			for i := range src {
				src[i] = byte(r.u8() + byte(i))
			}
			im.WriteRegion(reg, src)
			back := make([]byte, tight)
			im.ReadRegion(reg, back)
			for i := range src {
				if src[i] != back[i] {
					t.Fatalf("region read back differs at byte %d", i)
				}
			}
			// Pitches as the root resolves them: a row at least tight, slices at least a region high.
			bpr := uint64(int(reg.Width)*bpt) + uint64(r.n(3))*uint64(bpt)
			rpi := uint64(reg.Height) + uint64(r.n(3))
			n := StridedSize(reg, bpt, bpr, rpi)
			buf := make([]byte, n)
			for i := range buf {
				buf[i] = byte(i * 7)
			}
			im.ReadRegionStrided(reg, buf, bpr, rpi)
			im.WriteRegionStrided(reg, buf, bpr, rpi)
			im.ReadRegion(reg, back)
			for i := range src {
				if i < len(back) && back[i] != tightFromStrided(buf, reg, bpt, bpr, rpi)[i] {
					t.Fatalf("strided read differs from tight at byte %d", i)
				}
			}
		}
		if !ms {
			dst, err := NewImage(desc)
			if err != nil {
				t.Fatal(err)
			}
			sr := fzRegion(r, im)
			dr := fzRegion(r, dst)
			// A copy region has the same size at both ends: clip the second box to fit the first's size.
			dw, dh, dd := dst.Level(int(dr.Mip))
			sr.Width, sr.Height, sr.Depth = min(sr.Width, uint32(dw)-dr.X), min(sr.Height, uint32(dh)-dr.Y), min(sr.Depth, uint32(dd)-dr.Z)
			dr.Width, dr.Height, dr.Depth = sr.Width, sr.Height, sr.Depth
			CopyRegion(dst, dr, im, sr)
			// Overlap inside one image, regions disjoint by construction when they are in different layers or levels.
			if im.Layers > 1 {
				a, b := sr, sr
				a.Layer, b.Layer = 0, 1
				CopyRegion(im, b, im, a)
			}
		}
		if !ms && im.Mips > 1 && !im.Format.IsDepth() && !im.Format.IsInteger() {
			im.GenerateMips()
		}
		if im.Bytes() == 0 {
			t.Fatal("an image takes no bytes")
		}
	})
}

// tightFromStrided repacks a strided buffer as the tight bytes a region read gives.
func tightFromStrided(buf []byte, r driver.TextureRegion, bpt int, bpr, rpi uint64) []byte {
	rb := int(r.Width) * bpt
	var out []byte
	for z := uint64(0); z < uint64(r.Depth); z++ {
		for y := uint64(0); y < uint64(r.Height); y++ {
			o := z*rpi*bpr + y*bpr
			out = append(out, buf[o:o+uint64(rb)]...)
		}
	}
	return out
}

// FuzzImageLimits creates textures at the sizes the CPU backend advertises: huge level sizes must be refused, not
// overflow into a small allocation.
func FuzzImageLimits(f *testing.F) {
	f.Add(uint32(16384), uint32(16384), uint32(1), uint32(2048), uint32(15), uint8(12), uint8(0), uint8(1))
	f.Add(uint32(2048), uint32(2048), uint32(2048), uint32(1), uint32(12), uint8(12), uint8(3), uint8(1))
	f.Add(uint32(16384), uint32(16384), uint32(1), uint32(1), uint32(1), uint8(12), uint8(0), uint8(4))
	f.Fuzz(func(t *testing.T, w, h, d, layers, mips uint32, format, dim, samples uint8) {
		desc := driver.TextureDesc{Format: driver.Format(1 + int(format)%(driver.FormatCount-1)), Dimension: driver.TextureDimension(dim % 4),
			Width: 1 + w%16384, Height: 1 + h%16384, Depth: 1 + d%2048, Layers: 1 + layers%2048, Mips: 1, Samples: 1}
		switch desc.Dimension {
		case driver.Dimension1D:
			desc.Height, desc.Depth = 1, 1
		case driver.Dimension2D:
			desc.Depth = 1
		case driver.DimensionCube:
			desc.Height, desc.Depth = desc.Width, 1
			desc.Layers = 6 * (1 + desc.Layers%341)
		case driver.Dimension3D:
			desc.Width, desc.Height, desc.Layers = 1+w%2048, 1+h%2048, 1
		}
		full := uint32(1)
		for m := max(desc.Width, desc.Height, desc.Depth); m > 1; m >>= 1 {
			full++
		}
		desc.Mips = 1 + mips%full
		if desc.Dimension == driver.Dimension2D && samples%5 == 4 {
			desc.Samples, desc.Mips = 4, 1
		}
		im, err := NewImage(desc)
		if err != nil {
			return
		}
		if im.Bytes() > MaxBytes {
			t.Fatalf("an image of %d bytes was allocated, over the limit", im.Bytes())
		}
	})
}

func fzSampler(r *fzReader) driver.SamplerDesc {
	s := driver.SamplerDesc{Mag: driver.FilterMode(r.n(2)), Min: driver.FilterMode(r.n(2)), Mip: driver.FilterMode(r.n(2)),
		AddressU: driver.AddressMode(r.n(3)), AddressV: driver.AddressMode(r.n(3)), AddressW: driver.AddressMode(r.n(3)),
		Compare: driver.CompareFunc(r.n(9)), MaxAnisotropy: float32(1 + r.n(16))}
	s.MinLod = float32(r.n(4))
	s.MaxLod = s.MinLod + float32(r.n(8))
	if r.n(3) == 0 {
		s.MaxLod = driver.LodUnbounded
	}
	return s
}

// fzView picks a view of im that meets the contract on driver.TextureView.
func fzView(r *fzReader, im *Image) *View {
	v := &View{Img: im}
	v.BaseMip = r.n(im.Mips)
	v.MipCount = 1 + r.n(im.Mips-v.BaseMip)
	switch im.Dim {
	case driver.Dimension3D:
		v.Kind, v.LayerCount = driver.View3D, 1
	case driver.Dimension1D:
		v.Kind, v.LayerCount = driver.View1D, 1
		v.BaseLayer = r.n(im.Layers)
	case driver.DimensionCube:
		switch r.n(3) {
		case 0:
			v.Kind, v.LayerCount = driver.ViewCube, 6
			v.BaseLayer = 6 * r.n(im.Layers/6)
		case 1:
			v.Kind, v.LayerCount = driver.ViewCubeArray, im.Layers/6*6
		default:
			v.Kind, v.LayerCount = driver.View2DArray, im.Layers-r.n(im.Layers)
			v.BaseLayer = im.Layers - v.LayerCount
		}
	default:
		if r.n(2) == 0 || im.Samples > 1 {
			v.Kind, v.LayerCount = driver.View2D, 1
			v.BaseLayer = r.n(im.Layers)
		} else {
			v.LayerCount = 1 + r.n(im.Layers)
			v.Kind, v.BaseLayer = driver.View2DArray, r.n(im.Layers-v.LayerCount+1)
		}
	}
	return v
}

func fzRequest(r *fzReader) Request {
	q := Request{Layer: r.f64(), Compare: r.n(2) == 0, Ref: r.f64()}
	for i := range q.Coord {
		q.Coord[i] = r.f64()
		q.Offset[i] = int(int8(r.u8()))
	}
	return q
}

// FuzzSample samples, gathers, loads and stores through every view kind with wild coordinates, derivatives and samplers.
func FuzzSample(f *testing.F) {
	f.Add([]byte{3, 5, 5, 1, 1, 2, 0, 2, 0, 0, 1, 1, 7, 7, 7, 3, 3, 3, 9, 9, 9, 9, 9, 9, 9, 9})
	f.Add([]byte{0, 8, 8, 2, 4, 3, 0, 3, 2, 1, 1, 0, 1, 1, 4, 4, 4, 4, 9, 9, 9, 0, 1, 2, 3, 4, 5, 6, 7})
	f.Add([]byte{1, 4, 4, 0, 0, 0, 0, 6, 1, 1, 1, 1, 0, 0, 1, 255, 255, 255, 255, 0, 0, 0, 1, 2, 3, 4, 5})
	f.Fuzz(func(t *testing.T, data []byte) {
		defer fzBound(t)()
		r := &fzReader{b: data}
		desc := fzDesc(r, true)
		im, err := NewImage(desc)
		if err != nil {
			t.Fatal(err)
		}
		for i := range im.subs {
			for j := range im.subs[i] {
				im.subs[i][j] = byte(i*31 + j*17 + int(r.u8()))
			}
		}
		v := fzView(r, im)
		s := NewSampler(fzSampler(r))
		for k := 0; k < 6; k++ {
			q := fzRequest(r)
			var dx, dy [3]float64
			for i := range dx {
				dx[i], dy[i] = r.f64(), r.f64()
			}
			lod := r.f64()
			v.SampleLevel(s, q, lod)
			v.SampleGrad(s, q, dx, dy)
			v.SampleBias(s, q, dx, dy, r.f64())
			v.QueryLod(s, q, dx, dy)
			v.Gather(s, q, r.n(4))
			v.Size(r.n(v.MipCount))
			v.Load(int(int16(r.u32())), int(int16(r.u32())), int(int16(r.u32())), int(int16(r.u32())), int(int8(r.u8())), int(int8(r.u8())))
			v.Store(int(int16(r.u32())), int(int16(r.u32())), int(int16(r.u32())), int(int16(r.u32())), Texel{F: [4]float64{r.f64(), r.f64(), r.f64(), r.f64()}})
			// Image atomics are defined for 32-bit texels only; the shader compiler checks the format.
			if im.BPT == 4 {
				v.AtomicApply(int(int16(r.u32())), int(int16(r.u32())), int(int16(r.u32())), int(int16(r.u32())), func(o uint32) uint32 { return o + 1 })
			}
		}
	})
}
