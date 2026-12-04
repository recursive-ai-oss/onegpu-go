package texel

import (
	"math"

	"recursiveai.org/go/onegpu/driver"
)

// Sampler is the sampling state of a sampler object, resolved: MaxLod holds driver.LodUnbounded when unlimited.
type Sampler struct {
	Mag, Min, Mip  driver.FilterMode
	U, V, W        driver.AddressMode
	Compare        driver.CompareFunc
	MaxAniso       float64
	MinLod, MaxLod float64
}

// NewSampler converts a driver description.
func NewSampler(d driver.SamplerDesc) *Sampler {
	return &Sampler{Mag: d.Mag, Min: d.Min, Mip: d.Mip, U: d.AddressU, V: d.AddressV, W: d.AddressW, Compare: d.Compare,
		MaxAniso: float64(d.MaxAnisotropy), MinLod: float64(d.MinLod), MaxLod: float64(d.MaxLod)}
}

// View is a range of an image's levels and layers seen as one kind of image (driver.TextureView resolved).
type View struct {
	Img                   *Image
	Kind                  driver.ViewKind
	BaseMip, MipCount     int
	BaseLayer, LayerCount int
}

type tap struct {
	i int
	w float64
}

type axis struct {
	t [2]tap
	n int
}

// wrap maps the texel index i of an axis of n texels under an address mode (Vulkan 1.3 16.6, Texel Coordinate Wrapping).
func wrap(i, n int, mode driver.AddressMode) int {
	switch mode {
	case driver.AddressRepeat:
		i %= n
		if i < 0 {
			i += n
		}
		return i
	case driver.AddressMirror:
		k := i % (2 * n)
		if k < 0 {
			k += 2 * n
		}
		if k < n {
			return k
		}
		return 2*n - 1 - k
	}
	return min(max(i, 0), n-1)
}

const coordLimit = 1 << 30

// sane keeps a coordinate inside a range where float to int conversion is defined; NaN reads as 0.
func sane(x float64) float64 {
	if x != x {
		return 0
	}
	return math.Max(-coordLimit, math.Min(coordLimit, x))
}

// axisTaps returns the texels and weights along one axis for the normalized coordinate u on an axis of n texels, with a
// constant texel offset added before wrapping (Vulkan 1.3 16.6, Texel Filtering).
func axisTaps(u float64, n int, linear bool, mode driver.AddressMode, off int) axis {
	x := sane(float64(u * float64(n)))
	if !linear {
		return axis{t: [2]tap{{wrap(int(math.Floor(x))+off, n, mode), 1}}, n: 1}
	}
	x -= 0.5
	f := math.Floor(x)
	a := x - f
	i0 := int(f) + off
	return axis{t: [2]tap{{wrap(i0, n, mode), 1 - a}, {wrap(i0+1, n, mode), a}}, n: 2}
}

// pickLevels chooses the levels of a view with q+1 levels for an explicit level of detail: lambda clamped to the sampler's
// range, then the nearest level (ties go to the smaller one: ceil(lambda + 1/2) - 1) or the two around lambda. It also
// reports whether the minification filter applies (lambda > 0), Vulkan 1.3 16.6, Image Level(s) Selection.
func pickLevels(q int, lod float64, s *Sampler) (magnified bool, lv [2]tap, n int) {
	lam := lod
	if lam != lam {
		lam = 0
	}
	lam = math.Min(math.Max(lam, s.MinLod), s.MaxLod)
	if s.Mip == driver.FilterNearest {
		d := int(math.Min(math.Max(math.Ceil(lam+0.5)-1, 0), float64(q)))
		return lam <= 0, [2]tap{{d, 1}}, 1
	}
	if lam <= 0 {
		return true, [2]tap{{0, 1}}, 1
	}
	if lam >= float64(q) {
		return false, [2]tap{{q, 1}}, 1
	}
	d0 := math.Floor(lam)
	f := lam - d0
	if f > 0 {
		return false, [2]tap{{int(d0), 1 - f}, {int(d0) + 1, f}}, 2
	}
	return false, [2]tap{{int(d0), 1}}, 1
}

// cubeFace returns the face and the in-face coordinates of a direction (Vulkan 1.3 16.5.4, Cube Map Face Selection).
func cubeFace(x, y, z float64) (face int, s, t, ma float64) {
	ax, ay, az := math.Abs(x), math.Abs(y), math.Abs(z)
	var sc, tc float64
	switch {
	case ax >= ay && ax >= az:
		if x > 0 || (x == 0 && !math.Signbit(x)) {
			face, sc, tc = 0, -z, -y
		} else {
			face, sc, tc = 1, z, -y
		}
		ma = ax
	case ay >= az:
		if y > 0 || (y == 0 && !math.Signbit(y)) {
			face, sc, tc = 2, x, z
		} else {
			face, sc, tc = 3, x, -z
		}
		ma = ay
	default:
		if z > 0 || (z == 0 && !math.Signbit(z)) {
			face, sc, tc = 4, x, -y
		} else {
			face, sc, tc = 5, -x, -y
		}
		ma = az
	}
	if ma == 0 || ma != ma {
		return face, 0.5, 0.5, 0
	}
	return face, float64(0.5 * float64(sc/ma+1)), float64(0.5 * float64(tc/ma+1)), ma
}

func compare(fn driver.CompareFunc, ref, d float64) bool {
	switch fn {
	case driver.CompareNever:
		return false
	case driver.CompareLess:
		return ref < d
	case driver.CompareEqual:
		return ref == d
	case driver.CompareLessEqual:
		return ref <= d
	case driver.CompareGreater:
		return ref > d
	case driver.CompareNotEqual:
		return ref != d
	case driver.CompareGreaterEqual:
		return ref >= d
	}
	return true
}

// Request is one sampling operation.
type Request struct {
	// Coord is (u, v, w) in normalized coordinates, or the direction of a cube view; unused axes are ignored.
	Coord [3]float64
	// Layer is the array layer, or the cube index of a cube-array view; rounded to nearest even and clamped to the view.
	Layer float64
	// Offset is the constant texel offset added before wrapping.
	Offset [3]int
	// Compare, with Ref, makes each texel the result of the sampler's comparison (1 or 0 in the first channel).
	Compare bool
	Ref     float64
}

// Size returns the size of level mip of the view, and its layer count (cubes for a cube view).
func (v *View) Size(mip int) (w, h, d, layers int) {
	w, h, d = v.Img.Level(v.BaseMip + mip)
	layers = v.LayerCount
	if v.Kind == driver.ViewCube {
		layers = 1
	} else if v.Kind == driver.ViewCubeArray {
		layers = v.LayerCount / 6
	}
	if v.Kind == driver.View3D {
		layers = 1
	}
	return
}

// Load fetches the texel (x, y, z) of level mip and the given layer and sample, or all zeros when outside the view.
func (v *View) Load(x, y, z, layer, mip, sample int) Texel {
	if mip < 0 || mip >= v.MipCount || sample < 0 || sample >= v.Img.Samples {
		return Texel{}
	}
	w, h, d := v.Img.Level(v.BaseMip + mip)
	lay := layer
	if v.Kind == driver.View3D {
		lay = 0
	} else if lay < 0 || lay >= v.LayerCount {
		return Texel{}
	}
	if x < 0 || y < 0 || z < 0 || x >= w || y >= h || z >= d {
		return Texel{}
	}
	return v.Img.Texel(v.BaseMip+mip, v.BaseLayer+lay, x, y, z, sample)
}

// Store writes the texel; coordinates outside the view are ignored (robust image access).
func (v *View) Store(x, y, z, layer int, t Texel) {
	w, h, d := v.Img.Level(v.BaseMip)
	lay := layer
	if v.Kind == driver.View3D {
		lay = 0
	} else if lay < 0 || lay >= v.LayerCount {
		return
	}
	if x < 0 || y < 0 || z < 0 || x >= w || y >= h || z >= d {
		return
	}
	v.Img.Put(v.BaseMip, v.BaseLayer+lay, x, y, z, 0, t)
}

// AtomicApply applies f to the 32-bit texel and returns the old value; outside the view it returns 0 and does nothing.
func (v *View) AtomicApply(x, y, z, layer int, f func(uint32) uint32) uint32 {
	w, h, d := v.Img.Level(v.BaseMip)
	lay := layer
	if v.Kind == driver.View3D {
		lay = 0
	} else if lay < 0 || lay >= v.LayerCount {
		return 0
	}
	if x < 0 || y < 0 || z < 0 || x >= w || y >= h || z >= d {
		return 0
	}
	return v.Img.Atomic(v.BaseMip, v.BaseLayer+lay, x, y, z, f)
}

func (v *View) layerOf(f float64) int {
	n := v.LayerCount
	if v.Kind == driver.ViewCubeArray {
		n /= 6
	}
	i := int(math.Min(math.Max(math.RoundToEven(sane(f)), 0), float64(n-1)))
	return i
}

// SampleLevel samples at an explicit level of detail.
func (v *View) SampleLevel(s *Sampler, r Request, lod float64) Texel {
	if v.Img.Format.IsInteger() {
		return v.sampleInt(s, r, lod)
	}
	return v.sampleLambda(s, r, lod, nil)
}

// sampleInt reads an integer texture: only nearest filtering exists, so the level and texel are picked as for nearest.
func (v *View) sampleInt(s *Sampler, r Request, lod float64) Texel {
	ns := *s
	ns.Mip, ns.Mag, ns.Min = driver.FilterNearest, driver.FilterNearest, driver.FilterNearest
	_, lv, _ := pickLevels(v.MipCount-1, lod, &ns)
	return v.sampleAt(&ns, r, lv[0].i, false)
}

// sampleLambda filters at the level of detail lod; footprint, when not nil, holds the anisotropic sub-sample steps.
func (v *View) sampleLambda(s *Sampler, r Request, lod float64, steps *aniso) Texel {
	mag, lv, n := pickLevels(v.MipCount-1, lod, s)
	linear := (s.Min == driver.FilterLinear && !mag) || (s.Mag == driver.FilterLinear && mag)
	var acc [4]float64
	for i := 0; i < n; i++ {
		var part [4]float64
		if steps == nil {
			part = v.sampleAt(s, r, lv[i].i, linear).F
		} else {
			for k := 1; k <= steps.n; k++ {
				f := float64(k)/float64(steps.n+1) - 0.5
				rr := r
				for c := 0; c < 3; c++ {
					rr.Coord[c] = r.Coord[c] + float64(f*steps.d[c])
				}
				t := v.sampleAt(s, rr, lv[i].i, linear).F
				for c := 0; c < 4; c++ {
					part[c] += float64(t[c] / float64(steps.n))
				}
			}
		}
		for c := 0; c < 4; c++ {
			acc[c] += float64(lv[i].w * part[c])
		}
	}
	return Texel{F: acc}
}

// sampleAt filters one level (relative to the view's base) and returns the weighted sum.
func (v *View) sampleAt(s *Sampler, r Request, mip int, linear bool) Texel {
	m := v.BaseMip + mip
	w, h, d := v.Img.Level(m)
	var px, py, pz axis
	lay := 0
	switch v.Kind {
	case driver.ViewCube, driver.ViewCubeArray:
		face, fs, ft, _ := cubeFace(r.Coord[0], r.Coord[1], r.Coord[2])
		lay = face
		if v.Kind == driver.ViewCubeArray {
			lay += 6 * v.layerOf(r.Layer)
		}
		px = axisTaps(fs, w, linear, driver.AddressClamp, r.Offset[0])
		py = axisTaps(ft, h, linear, driver.AddressClamp, r.Offset[1])
		pz = axis{t: [2]tap{{0, 1}}, n: 1}
	case driver.View3D:
		px = axisTaps(r.Coord[0], w, linear, s.U, r.Offset[0])
		py = axisTaps(r.Coord[1], h, linear, s.V, r.Offset[1])
		pz = axisTaps(r.Coord[2], d, linear, s.W, r.Offset[2])
	default:
		if v.Kind == driver.View2DArray {
			lay = v.layerOf(r.Layer)
		}
		px = axisTaps(r.Coord[0], w, linear, s.U, r.Offset[0])
		if v.Kind == driver.View1D {
			py = axis{t: [2]tap{{0, 1}}, n: 1}
		} else {
			py = axisTaps(r.Coord[1], h, linear, s.V, r.Offset[1])
		}
		pz = axis{t: [2]tap{{0, 1}}, n: 1}
	}
	var acc [4]float64
	for _, tz := range pz.t[:pz.n] {
		for _, ty := range py.t[:py.n] {
			for _, tx := range px.t[:px.n] {
				t := v.Img.Texel(m, v.BaseLayer+lay, tx.i, ty.i, tz.i, 0)
				if v.Img.Format.IsInteger() {
					return t
				}
				if r.Compare {
					d := t.F[0]
					t.F = [4]float64{}
					if compare(s.Compare, r.Ref, d) {
						t.F[0] = 1
					}
				}
				k := float64(float64(tz.w*ty.w) * tx.w)
				for c := 0; c < 4; c++ {
					acc[c] += float64(k * t.F[c])
				}
			}
		}
	}
	return Texel{F: acc}
}

// Gather returns component comp of the four texels of the 2x2 footprint around the coordinate in level 0 of the view,
// in the order (i0, j1), (i1, j1), (i1, j0), (i0, j0) (SPIR-V OpImageGather). With r.Compare each value is the
// comparison's result instead.
func (v *View) Gather(s *Sampler, r Request, comp int) [4]float64 {
	w, h, _ := v.Img.Level(v.BaseMip)
	lay := 0
	mode := [2]driver.AddressMode{s.U, s.V}
	var u, vv float64
	switch v.Kind {
	case driver.ViewCube, driver.ViewCubeArray:
		face, fs, ft, _ := cubeFace(r.Coord[0], r.Coord[1], r.Coord[2])
		lay = face
		if v.Kind == driver.ViewCubeArray {
			lay += 6 * v.layerOf(r.Layer)
		}
		u, vv, mode = fs, ft, [2]driver.AddressMode{driver.AddressClamp, driver.AddressClamp}
	default:
		if v.Kind == driver.View2DArray {
			lay = v.layerOf(r.Layer)
		}
		u, vv = r.Coord[0], r.Coord[1]
	}
	x := sane(float64(u*float64(w))) - 0.5
	y := sane(float64(vv*float64(h))) - 0.5
	i0 := int(math.Floor(x)) + r.Offset[0]
	j0 := int(math.Floor(y)) + r.Offset[1]
	at := [4][2]int{{i0, j0 + 1}, {i0 + 1, j0 + 1}, {i0 + 1, j0}, {i0, j0}}
	var out [4]float64
	for k, p := range at {
		t := v.Img.Texel(v.BaseMip, v.BaseLayer+lay, wrap(p[0], w, mode[0]), wrap(p[1], h, mode[1]), 0, 0)
		if r.Compare {
			if compare(s.Compare, r.Ref, t.F[0]) {
				out[k] = 1
			}
		} else if v.Img.Format.IsInteger() {
			out[k] = float64(t.I[comp])
		} else {
			out[k] = t.F[comp]
		}
	}
	return out
}

// aniso holds the sub-sample steps of anisotropic filtering: n samples spread over the vector d.
type aniso struct {
	n int
	d [3]float64
}

// Lod returns the level of detail of the coordinate for the screen-space derivatives dx and dy, with the anisotropy
// footprint when the sampler asks for one (Vulkan 1.3 16.8, Scale Factor Operation and Texel Anisotropic Filtering).
func (v *View) lodOf(s *Sampler, r Request, dx, dy [3]float64) (float64, *aniso) {
	w, h, d := v.Img.Level(v.BaseMip)
	var mx, my [3]float64
	var scaled [3]float64
	switch v.Kind {
	case driver.ViewCube, driver.ViewCubeArray:
		face, _, _, ma := cubeFace(r.Coord[0], r.Coord[1], r.Coord[2])
		if ma == 0 {
			return math.Inf(-1), nil
		}
		// s = (sc/|ma| + 1) / 2, so ds = (dsc |ma| - sc d|ma|) / (2 ma^2) (Vulkan 1.3 16.5.4).
		dir := r.Coord
		sc, tc := [6]float64{-dir[2], dir[2], dir[0], dir[0], dir[0], -dir[0]}[face], [6]float64{-dir[1], -dir[1], dir[2], -dir[2], -dir[1], -dir[1]}[face]
		proj := func(g [3]float64) (ds, dt float64) {
			dsc := [6]float64{-g[2], g[2], g[0], g[0], g[0], -g[0]}[face]
			dtc := [6]float64{-g[1], -g[1], g[2], -g[2], -g[1], -g[1]}[face]
			dma := [6]float64{g[0], -g[0], g[1], -g[1], g[2], -g[2]}[face]
			den := float64(2 * float64(ma*ma))
			return float64(float64(dsc*ma)-float64(sc*dma)) / den, float64(float64(dtc*ma)-float64(tc*dma)) / den
		}
		a, b := proj(dx)
		c, e := proj(dy)
		mx = [3]float64{float64(a * float64(w)), float64(b * float64(h)), 0}
		my = [3]float64{float64(c * float64(w)), float64(e * float64(h)), 0}
	default:
		scaled = [3]float64{float64(w), float64(h), float64(d)}
		if v.Kind == driver.View1D {
			scaled[1], scaled[2] = 0, 0
		} else if v.Kind != driver.View3D {
			scaled[2] = 0
		}
		for c := 0; c < 3; c++ {
			mx[c] = float64(dx[c] * scaled[c])
			my[c] = float64(dy[c] * scaled[c])
		}
	}
	norm := func(m [3]float64) float64 {
		return math.Sqrt(float64(float64(m[0]*m[0])+float64(m[1]*m[1])) + float64(m[2]*m[2]))
	}
	rx, ry := norm(mx), norm(my)
	rmax, rmin := math.Max(rx, ry), math.Min(rx, ry)
	if rmax != rmax || math.IsInf(rmax, 0) {
		return 0, nil
	}
	n := 1
	if s.MaxAniso > 1 && rmax > 0 && v.Kind != driver.View3D && v.Kind != driver.View1D {
		if rmin == 0 {
			n = int(s.MaxAniso)
		} else {
			n = int(math.Min(math.Ceil(rmax/rmin), s.MaxAniso))
		}
	}
	if rmax == 0 {
		return math.Inf(-1), nil
	}
	lam := math.Log2(rmax / float64(n))
	if n == 1 {
		return lam, nil
	}
	// The steps are in normalized coordinate units along the major axis.
	step := dx
	if ry > rx {
		step = dy
	}
	return lam, &aniso{n: n, d: step}
}

// SampleGrad samples with a level of detail derived from the derivatives of the coordinate.
func (v *View) SampleGrad(s *Sampler, r Request, dx, dy [3]float64) Texel {
	if v.Img.Format.IsInteger() {
		return v.sampleInt(s, r, 0)
	}
	lam, st := v.lodOf(s, r, dx, dy)
	return v.sampleLambda(s, r, lam, st)
}

// QueryLod returns the clamped and the unclamped level of detail for the derivatives (SPIR-V OpImageQueryLod).
func (v *View) QueryLod(s *Sampler, r Request, dx, dy [3]float64) (clamped, raw float64) {
	lam, _ := v.lodOf(s, r, dx, dy)
	q := float64(v.MipCount - 1)
	c := math.Min(math.Max(lam, s.MinLod), math.Min(s.MaxLod, q))
	if c != c {
		c = 0
	}
	return c, lam
}

// SampleBias samples at the level of detail of the derivatives plus bias (Vulkan 1.3 16.8: the shader's bias is added to the
// computed level before clamping).
func (v *View) SampleBias(s *Sampler, r Request, dx, dy [3]float64, bias float64) Texel {
	if v.Img.Format.IsInteger() {
		return v.sampleInt(s, r, 0)
	}
	lam, st := v.lodOf(s, r, dx, dy)
	return v.sampleLambda(s, r, lam+bias, st)
}
