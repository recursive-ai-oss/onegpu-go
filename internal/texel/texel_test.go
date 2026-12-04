package texel

import (
	"math"
	"testing"

	"recursiveai.org/go/onegpu/driver"
)

func newTestImage(t testing.TB, f driver.Format, dim driver.TextureDimension, w, h, d, layers, mips int) *Image {
	t.Helper()
	im, err := NewImage(driver.TextureDesc{Width: uint32(w), Height: uint32(h), Depth: uint32(d), Layers: uint32(layers), Mips: uint32(mips), Samples: 1, Format: f, Dimension: dim})
	if err != nil {
		t.Fatal(err)
	}
	return im
}

func TestHalfFloat(t *testing.T) {
	cases := []struct {
		f    float32
		bits uint16
	}{
		{0, 0}, {1, 0x3c00}, {-2, 0xc000}, {65504, 0x7bff}, {65520, 0x7c00}, {float32(math.Inf(1)), 0x7c00},
		{float32(math.Ldexp(1, -24)), 0x0001}, {float32(math.Ldexp(1, -14)), 0x0400}, {float32(math.Ldexp(1, -25)), 0},
		{1 + float32(math.Ldexp(1, -11)), 0x3c00},                              // tie to even: stays 1
		{1 + float32(math.Ldexp(3, -11)), 0x3c02},                              // tie to even: rounds up to the even mantissa
		{float32(math.Ldexp(1, -25)) * 1.5, 0x0001},                            // above half the smallest subnormal rounds up
		{float32(math.Ldexp(1023, -24)) + float32(math.Ldexp(1, -25)), 0x0400}, // carries into the smallest normal
	}
	for _, c := range cases {
		if got := f32ToF16(c.f); got != c.bits {
			t.Errorf("f32ToF16(%v) = %#04x, want %#04x", c.f, got, c.bits)
		}
	}
	for bits := 0; bits < 1<<16; bits++ {
		h := uint16(bits)
		v := f16ToF64(h)
		if math.IsNaN(v) {
			if e := (h >> 10) & 0x1f; e != 0x1f || h&0x3ff == 0 {
				t.Fatalf("%#04x decodes as NaN", h)
			}
			continue
		}
		if back := f32ToF16(float32(v)); back != h {
			t.Fatalf("round trip of %#04x gives %#04x (%v)", h, back, v)
		}
	}
}

func TestSmallFloats(t *testing.T) {
	var b [4]byte
	Encode(driver.FormatRg11B10Float, b[:], Texel{F: [4]float64{1, 0.5, 2, 1}})
	if got := le32(b[:]); got != 15<<6|14<<6<<11|16<<5<<22 {
		t.Fatalf("Rg11B10 of (1, 0.5, 2) = %#08x", got)
	}
	got := Decode(driver.FormatRg11B10Float, b[:])
	if got.F != [4]float64{1, 0.5, 2, 1} {
		t.Fatalf("decode = %v", got.F)
	}
	// Saturation and sign: negative values give 0, huge values the largest finite number.
	Encode(driver.FormatRg11B10Float, b[:], Texel{F: [4]float64{-1, 1e9, 0, 1}})
	g := Decode(driver.FormatRg11B10Float, b[:])
	if g.F[0] != 0 || g.F[1] != 65024 {
		t.Fatalf("clamped = %v", g.F)
	}
	// Every 11-bit pattern that is not NaN survives a round trip.
	for bits := uint32(0); bits < 2048; bits++ {
		v := smallFloat(bits, 6)
		if math.IsNaN(v) {
			continue
		}
		if back := toSmallFloat(v, 6); back != bits && !math.IsInf(v, 1) {
			t.Fatalf("11-bit %#x -> %v -> %#x", bits, v, back)
		}
	}
}

func TestUnormAndSRGB(t *testing.T) {
	var b [4]byte
	Encode(driver.FormatRgba8Unorm, b[:], Texel{F: [4]float64{0, 0.5, 1, -3}})
	if b != [4]byte{0, 128, 255, 0} {
		t.Fatalf("unorm = %v", b)
	}
	Encode(driver.FormatRgba8Unorm, b[:], Texel{F: [4]float64{math.NaN(), 2, 0.001, 0.999}})
	if b != [4]byte{0, 255, 0, 255} {
		t.Fatalf("unorm edge = %v", b)
	}
	Encode(driver.FormatRgba8UnormSrgb, b[:], Texel{F: [4]float64{0.5, 0.0, 1, 0.5}})
	if b != [4]byte{188, 0, 255, 128} {
		t.Fatalf("srgb = %v", b)
	}
	d := Decode(driver.FormatRgba8UnormSrgb, []byte{188, 0, 255, 128})
	if math.Abs(d.F[0]-0.5) > 0.003 || d.F[2] != 1 || d.F[3] != 128.0/255 {
		t.Fatalf("srgb decode = %v", d.F)
	}
	// Every sRGB code survives decode then encode.
	for c := 0; c < 256; c++ {
		in := []byte{byte(c), byte(c), byte(c), 0}
		Encode(driver.FormatBgra8UnormSrgb, b[:], Decode(driver.FormatBgra8UnormSrgb, in))
		if int(b[0]) != c {
			t.Fatalf("sRGB code %d returns %d", c, b[0])
		}
	}
	// Formats put missing channels at 0 and alpha at 1.
	if d := Decode(driver.FormatR8Unorm, []byte{51}); d.F != [4]float64{0.2, 0, 0, 1} {
		t.Fatalf("R8 = %v", d.F)
	}
	if d := Decode(driver.FormatBgra8Unorm, []byte{1, 2, 3, 4}); d.F[0] != 3.0/255 || d.F[2] != 1.0/255 {
		t.Fatalf("Bgra8 = %v", d.F)
	}
}

func TestIntegerFormats(t *testing.T) {
	var b [16]byte
	Encode(driver.FormatRgba32Uint, b[:], Texel{I: [4]uint32{1, 0xffffffff, 3, 4}})
	if d := Decode(driver.FormatRgba32Uint, b[:]); d.I != [4]uint32{1, 0xffffffff, 3, 4} {
		t.Fatalf("Rgba32Uint = %v", d.I)
	}
	Encode(driver.FormatR8Uint, b[:], Texel{I: [4]uint32{300}})
	if b[0] != 44 {
		t.Fatalf("R8Uint keeps the low bits: %d", b[0])
	}
	if d := Decode(driver.FormatR32Sint, []byte{0xff, 0xff, 0xff, 0xff}); int32(d.I[0]) != -1 {
		t.Fatalf("R32Sint = %v", d.I)
	}
}

// ramp fills a w x 1 R32Float image with the values 0, 10, 20, ...
func ramp(t testing.TB, w int, mips int) *Image {
	im := newTestImage(t, driver.FormatR32Float, driver.Dimension2D, w, 1, 1, 1, mips)
	for m := 0; m < mips; m++ {
		lw, _, _ := im.Level(m)
		for x := 0; x < lw; x++ {
			im.Put(m, 0, x, 0, 0, 0, Texel{F: [4]float64{float64(10 * x * (m + 1))}})
		}
	}
	return im
}

func view(im *Image, kind driver.ViewKind) *View {
	return &View{Img: im, Kind: kind, MipCount: im.Mips, LayerCount: im.Layers}
}

func TestFilteringAndAddressing(t *testing.T) {
	im := ramp(t, 4, 1)
	v := view(im, driver.View2D)
	lin := &Sampler{Mag: driver.FilterLinear, Min: driver.FilterLinear, MaxLod: driver.LodUnbounded}
	near := &Sampler{MaxLod: driver.LodUnbounded}
	at := func(s *Sampler, u float64) float64 {
		return v.SampleLevel(s, Request{Coord: [3]float64{u, 0.5}}, 0).F[0]
	}
	// Texel centers sit at (i + 1/2) / 4.
	for _, c := range []struct{ u, near, lin float64 }{
		{0.125, 0, 0}, {0.25, 10, 5}, {0.375, 10, 10}, {0.5, 20, 15}, {0.99, 30, 30}, {0.0, 0, 0},
	} {
		if g := at(near, c.u); g != c.near {
			t.Errorf("nearest(%v) = %v, want %v", c.u, g, c.near)
		}
		if g := at(lin, c.u); math.Abs(g-c.lin) > 1e-12 {
			t.Errorf("linear(%v) = %v, want %v", c.u, g, c.lin)
		}
	}
	// Address modes outside [0, 1).
	for _, c := range []struct {
		mode driver.AddressMode
		u    float64
		want float64
	}{
		{driver.AddressClamp, -1, 0}, {driver.AddressClamp, 7, 30},
		{driver.AddressRepeat, 1.125, 0}, {driver.AddressRepeat, -0.125, 30},
		{driver.AddressMirror, -0.125, 0}, {driver.AddressMirror, 1.125, 30}, {driver.AddressMirror, 1.375, 20}, {driver.AddressMirror, -0.375, 10},
	} {
		s := &Sampler{U: c.mode, MaxLod: driver.LodUnbounded}
		if g := at(s, c.u); g != c.want {
			t.Errorf("mode %d at %v = %v, want %v", c.mode, c.u, g, c.want)
		}
	}
	// A linear tap that crosses the edge wraps with repeat and clamps with clamp.
	rep := &Sampler{Mag: driver.FilterLinear, U: driver.AddressRepeat, MaxLod: driver.LodUnbounded}
	if g := at(rep, 0); math.Abs(g-15) > 1e-12 {
		t.Errorf("repeat linear at 0 = %v, want the mean of the last and first texel 15", g)
	}
	// Texel offsets move the lookup by whole texels.
	if g := v.SampleLevel(near, Request{Coord: [3]float64{0.125, 0.5}, Offset: [3]int{2, 0}}, 0).F[0]; g != 20 {
		t.Errorf("offset 2 = %v", g)
	}
	// NaN and infinite coordinates do not escape the image.
	for _, u := range []float64{math.NaN(), math.Inf(1), math.Inf(-1), 1e300} {
		g := at(lin, u)
		if g < 0 || g > 30 {
			t.Errorf("coordinate %v gives %v", u, g)
		}
	}
}

func TestLevelSelection(t *testing.T) {
	im := ramp(t, 4, 3) // level m holds 10*x*(m+1) over max(1, 4>>m) texels
	v := view(im, driver.View2D)
	val := func(s *Sampler, lod float64) float64 {
		return v.SampleLevel(s, Request{Coord: [3]float64{0.99, 0.5}}, lod).F[0]
	}
	nearMip := &Sampler{MaxLod: driver.LodUnbounded}
	// Nearest mip: ceil(lod + 1/2) - 1, so 0.5 stays on level 0 and 0.51 moves up. Last texels: 30, 20, 0.
	for _, c := range []struct{ lod, want float64 }{{0, 30}, {0.5, 30}, {0.51, 20}, {1.5, 20}, {1.51, 0}, {5, 0}, {-3, 30}} {
		if g := val(nearMip, c.lod); g != c.want {
			t.Errorf("nearest mip lod %v = %v, want %v", c.lod, g, c.want)
		}
	}
	linMip := &Sampler{Mip: driver.FilterLinear, MaxLod: driver.LodUnbounded}
	for _, c := range []struct{ lod, want float64 }{{0, 30}, {0.25, 0.75*30 + 0.25*20}, {1, 20}, {1.5, 10}, {2, 0}, {9, 0}} {
		if g := val(linMip, c.lod); math.Abs(g-c.want) > 1e-9 {
			t.Errorf("linear mip lod %v = %v, want %v", c.lod, g, c.want)
		}
	}
	// MinLod and MaxLod clamp the level of detail.
	lim := &Sampler{Mip: driver.FilterLinear, MinLod: 1, MaxLod: 1}
	if g := val(lim, 0); g != 20 {
		t.Errorf("min lod 1 at 0 = %v", g)
	}
	if g := val(lim, 7); g != 20 {
		t.Errorf("max lod 1 at 7 = %v", g)
	}
	base := &Sampler{Mip: driver.FilterLinear, MaxLod: 0}
	if g := val(base, 2); g != 30 {
		t.Errorf("max lod 0 at 2 = %v", g)
	}
	// A view that starts at level 1 sees that level as its level 0.
	v2 := &View{Img: im, Kind: driver.View2D, BaseMip: 1, MipCount: 2, LayerCount: 1}
	if g := v2.SampleLevel(nearMip, Request{Coord: [3]float64{0.99, 0.5}}, 0).F[0]; g != 20 {
		t.Errorf("view of level 1 = %v", g)
	}
}

func TestGradientsAndAnisotropy(t *testing.T) {
	im := newTestImage(t, driver.FormatR32Float, driver.Dimension2D, 8, 8, 1, 1, 4)
	v := view(im, driver.View2D)
	s := &Sampler{Mip: driver.FilterLinear, MaxLod: driver.LodUnbounded, MaxAniso: 1}
	// One texel per pixel: lambda 0. Two texels per pixel: lambda 1.
	if lam, _ := v.lodOf(s, Request{Coord: [3]float64{0.5, 0.5}}, [3]float64{1.0 / 8, 0}, [3]float64{0, 1.0 / 8}); math.Abs(lam) > 1e-12 {
		t.Errorf("lambda = %v, want 0", lam)
	}
	if lam, _ := v.lodOf(s, Request{Coord: [3]float64{0.5, 0.5}}, [3]float64{2.0 / 8, 0}, [3]float64{0, 2.0 / 8}); math.Abs(lam-1) > 1e-12 {
		t.Errorf("lambda = %v, want 1", lam)
	}
	// A footprint stretched 4:1 with anisotropy 4 takes four steps along the long axis at lambda log2(4/4) = 0.
	sa := *s
	sa.MaxAniso = 4
	lam, an := v.lodOf(&sa, Request{Coord: [3]float64{0.5, 0.5}}, [3]float64{4.0 / 8, 0}, [3]float64{0, 1.0 / 8})
	if an == nil || an.n != 4 || math.Abs(lam) > 1e-12 || an.d[0] != 0.5 {
		t.Errorf("anisotropic footprint = lambda %v, %+v", lam, an)
	}
	// Without anisotropy the long axis sets the level.
	if lam, an := v.lodOf(s, Request{Coord: [3]float64{0.5, 0.5}}, [3]float64{4.0 / 8, 0}, [3]float64{0, 1.0 / 8}); an != nil || math.Abs(lam-2) > 1e-12 {
		t.Errorf("isotropic lambda = %v", lam)
	}
	// Zero derivatives select the smallest level of detail, which MinLod clamps.
	if lam, _ := v.lodOf(s, Request{Coord: [3]float64{0.5, 0.5}}, [3]float64{}, [3]float64{}); !math.IsInf(lam, -1) {
		t.Errorf("lambda for no change = %v", lam)
	}
	c, raw := v.QueryLod(s, Request{Coord: [3]float64{0.5, 0.5}}, [3]float64{16.0 / 8, 0}, [3]float64{0, 16.0 / 8})
	if raw != 4 || c != 3 {
		t.Errorf("QueryLod = %v, %v; want the level clamped to the 4 levels", c, raw)
	}
}

func TestCompareAndGather(t *testing.T) {
	im := newTestImage(t, driver.FormatDepth32Float, driver.Dimension2D, 2, 2, 1, 1, 1)
	for i, d := range []float64{0.1, 0.4, 0.6, 0.9} { // row-major: (0,0) (1,0) (0,1) (1,1)
		im.Put(0, 0, i%2, i/2, 0, 0, Texel{F: [4]float64{d}})
	}
	v := view(im, driver.View2D)
	s := &Sampler{Compare: driver.CompareLess, MaxLod: driver.LodUnbounded} // reference < stored depth
	at := func(s *Sampler, ref float64, u, w float64) float64 {
		return v.SampleLevel(s, Request{Coord: [3]float64{u, w}, Compare: true, Ref: ref}, 0).F[0]
	}
	if g := at(s, 0.5, 0.25, 0.25); g != 0 {
		t.Errorf("0.5 < 0.1 = %v", g)
	}
	if g := at(s, 0.5, 0.75, 0.75); g != 1 {
		t.Errorf("0.5 < 0.9 = %v", g)
	}
	// Linear filtering filters the comparison results (percentage closer): half of the row passes.
	sl := &Sampler{Mag: driver.FilterLinear, Compare: driver.CompareLess, MaxLod: driver.LodUnbounded}
	if g := at(sl, 0.5, 0.5, 0.5); math.Abs(g-0.5) > 1e-12 {
		t.Errorf("filtered comparison = %v, want 0.5", g)
	}
	// Gather returns (i0, j1), (i1, j1), (i1, j0), (i0, j0) of the 2x2 footprint around the point.
	got := v.Gather(&Sampler{MaxLod: driver.LodUnbounded}, Request{Coord: [3]float64{0.5, 0.5}}, 0)
	if got != [4]float64{float64(float32(0.6)), float64(float32(0.9)), float64(float32(0.4)), float64(float32(0.1))} {
		t.Errorf("gather = %v", got)
	}
	cmp := v.Gather(s, Request{Coord: [3]float64{0.5, 0.5}, Compare: true, Ref: 0.5}, 0)
	if cmp != [4]float64{1, 1, 0, 0} {
		t.Errorf("gather compare = %v", cmp)
	}
	// Depth reads as (d, 0, 0, 1).
	if p := v.SampleLevel(&Sampler{MaxLod: driver.LodUnbounded}, Request{Coord: [3]float64{0.25, 0.25}}, 0); p.F[1] != 0 || p.F[3] != 1 {
		t.Errorf("depth texel = %v", p.F)
	}
}

func TestCubeFaces(t *testing.T) {
	for _, c := range []struct {
		x, y, z float64
		face    int
	}{{1, 0, 0, 0}, {-1, 0, 0, 1}, {0, 1, 0, 2}, {0, -1, 0, 3}, {0, 0, 1, 4}, {0, 0, -1, 5}, {1, 1, 1, 0}, {0.5, 2, 1, 2}} {
		if f, _, _, _ := cubeFace(c.x, c.y, c.z); f != c.face {
			t.Errorf("face of (%v %v %v) = %d, want %d", c.x, c.y, c.z, f, c.face)
		}
	}
	// The center of +x is at s = t = 1/2 and a direction toward -z (sc = -z) lands at the right side.
	_, s, tt, _ := cubeFace(1, 0, 0)
	if s != 0.5 || tt != 0.5 {
		t.Errorf("center = %v %v", s, tt)
	}
	if _, s, _, _ := cubeFace(1, 0, -1); s != 1 {
		t.Errorf("+x toward -z: s = %v, want 1", s)
	}
	im := newTestImage(t, driver.FormatR8Unorm, driver.DimensionCube, 1, 1, 1, 12, 1)
	for l := 0; l < 12; l++ {
		im.Put(0, l, 0, 0, 0, 0, Texel{F: [4]float64{float64(l) / 255}})
	}
	v := view(im, driver.ViewCubeArray)
	s0 := &Sampler{MaxLod: driver.LodUnbounded}
	for _, c := range []struct {
		dir   [3]float64
		layer float64
		want  int
	}{{[3]float64{0, -1, 0}, 0, 3}, {[3]float64{0, 0, 1}, 1, 10}, {[3]float64{-1, 0, 0}, 9, 7}} {
		g := v.SampleLevel(s0, Request{Coord: c.dir, Layer: c.layer}, 0).F[0]
		if math.Round(g*255) != float64(c.want) {
			t.Errorf("cube %v layer %v = %v, want texel %d", c.dir, c.layer, g*255, c.want)
		}
	}
}

func TestVolumeAndArray(t *testing.T) {
	im := newTestImage(t, driver.FormatR8Unorm, driver.Dimension3D, 2, 2, 2, 1, 1)
	for z := 0; z < 2; z++ {
		im.Put(0, 0, 0, 0, z, 0, Texel{F: [4]float64{float64(100*z) / 255}})
		im.Put(0, 0, 1, 1, z, 0, Texel{F: [4]float64{float64(100*z) / 255}})
	}
	v := view(im, driver.View3D)
	lin := &Sampler{Mag: driver.FilterLinear, MaxLod: driver.LodUnbounded}
	// Trilinear halfway between the two slices.
	if g := v.SampleLevel(lin, Request{Coord: [3]float64{0.25, 0.25, 0.5}}, 0).F[0]; math.Abs(g*255-50) > 1e-9 {
		t.Errorf("3-D linear = %v", g*255)
	}
	arr := newTestImage(t, driver.FormatR8Unorm, driver.Dimension2D, 1, 1, 1, 3, 1)
	for l := 0; l < 3; l++ {
		arr.Put(0, l, 0, 0, 0, 0, Texel{F: [4]float64{float64(l+1) / 255}})
	}
	av := view(arr, driver.View2DArray)
	for _, c := range []struct{ layer, want float64 }{{0, 1}, {1.4, 2}, {1.5, 3}, {2.5, 3}, {99, 3}, {-4, 1}} {
		if g := av.SampleLevel(&Sampler{MaxLod: 1000}, Request{Coord: [3]float64{0.5, 0.5}, Layer: c.layer}, 0).F[0]; math.Round(g*255) != c.want {
			t.Errorf("array layer %v = %v, want %v", c.layer, g*255, c.want)
		}
	}
}

func TestLoadStoreAndAtomics(t *testing.T) {
	im := newTestImage(t, driver.FormatR32Uint, driver.Dimension2D, 4, 4, 1, 2, 2)
	v := &View{Img: im, Kind: driver.View2DArray, MipCount: 2, LayerCount: 2}
	v.Store(1, 2, 0, 1, Texel{I: [4]uint32{77}})
	if g := v.Load(1, 2, 0, 1, 0, 0); g.I[0] != 77 || g.I[3] != 1 {
		t.Fatalf("load = %v", g.I)
	}
	// Out of range reads give zeros and writes vanish.
	if g := v.Load(4, 0, 0, 0, 0, 0); g.I != [4]uint32{} {
		t.Fatalf("out of range load = %v", g.I)
	}
	if g := v.Load(0, 0, 0, 2, 0, 0); g.I != [4]uint32{} {
		t.Fatalf("missing layer load = %v", g.I)
	}
	v.Store(-1, 0, 0, 0, Texel{I: [4]uint32{9}})
	if old := v.AtomicApply(1, 2, 0, 1, func(o uint32) uint32 { return o + 5 }); old != 77 {
		t.Fatalf("atomic old = %d", old)
	}
	if g := v.Load(1, 2, 0, 1, 0, 0); g.I[0] != 82 {
		t.Fatalf("after atomic = %d", g.I[0])
	}
	if got := v.AtomicApply(9, 9, 0, 0, func(o uint32) uint32 { return 1 }); got != 0 {
		t.Fatalf("out of range atomic = %d", got)
	}
}

func TestRegionsAndPitch(t *testing.T) {
	im := newTestImage(t, driver.FormatR8Unorm, driver.Dimension2D, 4, 3, 1, 1, 1)
	// A 2x2 region at (1, 1) written from a buffer with a 5-byte row pitch.
	src := []byte{1, 2, 99, 99, 99, 3, 4, 99, 99, 99}
	r := driver.TextureRegion{X: 1, Y: 1, Width: 2, Height: 2, Depth: 1}
	im.WriteRegionStrided(r, src, 5, 2)
	whole := make([]byte, 12)
	im.ReadRegion(driver.TextureRegion{Width: 4, Height: 3, Depth: 1}, whole)
	want := []byte{0, 0, 0, 0, 0, 1, 2, 0, 0, 3, 4, 0}
	for i := range want {
		if whole[i] != want[i] {
			t.Fatalf("image = %v, want %v", whole, want)
		}
	}
	out := make([]byte, StridedSize(r, 1, 5, 2))
	if len(out) != 7 {
		t.Fatalf("strided size = %d", len(out))
	}
	im.ReadRegionStrided(r, out, 5, 2)
	if out[0] != 1 || out[1] != 2 || out[5] != 3 || out[6] != 4 {
		t.Fatalf("strided read = %v", out)
	}
	// A copy takes the destination region first, then the source region; row 1 goes to row 0.
	CopyRegion(im, driver.TextureRegion{Y: 0, Width: 4, Height: 1, Depth: 1}, im, driver.TextureRegion{Y: 1, Width: 4, Height: 1, Depth: 1})
	im.ReadRegion(driver.TextureRegion{Y: 0, Width: 4, Height: 1, Depth: 1}, whole[:4])
	if whole[0] != 0 || whole[1] != 1 || whole[2] != 2 || whole[3] != 0 {
		t.Fatalf("copied row = %v", whole[:4])
	}
}

func TestGenerateMips(t *testing.T) {
	im := newTestImage(t, driver.FormatRgba8Unorm, driver.Dimension2D, 4, 4, 1, 1, 3)
	for y := 0; y < 4; y++ {
		for x := 0; x < 4; x++ {
			v := 0.0
			if (x+y)%2 == 0 {
				v = 1
			}
			im.Put(0, 0, x, y, 0, 0, Texel{F: [4]float64{v, v, v, 1}})
		}
	}
	im.GenerateMips()
	// A checkerboard filters to 1/2 at every level (rounded to the 8-bit code 128).
	for m := 1; m < 3; m++ {
		w, h, _ := im.Level(m)
		for y := 0; y < h; y++ {
			for x := 0; x < w; x++ {
				if g := im.Texel(m, 0, x, y, 0, 0); math.Round(g.F[0]*255) != 128 || g.F[3] != 1 {
					t.Fatalf("level %d texel (%d,%d) = %v", m, x, y, g.F)
				}
			}
		}
	}
}

func TestImageLimits(t *testing.T) {
	if _, err := NewImage(driver.TextureDesc{Width: 16384, Height: 16384, Depth: 1, Layers: 1, Mips: 1, Samples: 1, Format: driver.FormatRgba32Float}); err != ErrTooLarge {
		t.Fatalf("a 4 GiB image: err = %v", err)
	}
	im, err := NewImage(driver.TextureDesc{Width: 16384, Height: 1, Depth: 1, Layers: 1, Mips: 15, Samples: 1, Format: driver.FormatR8Unorm})
	if err != nil || im.Bytes() != 32767 {
		t.Fatalf("1-D chain: %v, %d bytes", err, im.Bytes())
	}
}
