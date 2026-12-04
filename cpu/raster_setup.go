package cpu

import (
	"math"

	"recursiveai.org/go/onegpu/driver"
)

// The rasterizer follows Vulkan 1.3 chapter 27 (Rasterization): primitives are clipped against the near and far planes
// (or their depth clamped), mapped through the viewport, snapped to a fixed-point grid of 1/256 pixel, and covered by the
// top-left rule on that grid. Everything after the vertex shader is float64 with an explicit conversion around every
// product, so a fused multiply-add cannot change a result on any architecture.

const (
	subBits = 8 // fractional bits of the fixed-point window coordinates
	subOne  = 1 << subBits
	// guardBand bounds clip-space x and y (in multiples of w) that the rasterizer sees, so window coordinates stay far
	// from int64 overflow in the edge functions; it is wide enough that nothing visible is lost.
	guardBand = 16.0
	// minW is the smallest clip-space w the clipper keeps (the plane w >= minW).
	minW = 1e-9
)

// Primitive kinds.
const (
	primTri = iota
	primLine
	primPoint
)

// prim is one primitive ready to rasterize: a convex polygon of up to four edges on the fixed-point grid, plus what the
// fragment stage needs to interpolate attributes and depth.
type prim struct {
	kind uint8
	n    uint8 // edges of the covering polygon (3 or 4)
	// ids are the vertex slots attributes interpolate between (a line uses the first two); prov is the provoking vertex.
	ids  [3]int32
	prov int32
	// Edge functions E(x, y) = A*x + B*y + C on the fixed-point grid, positive inside; tl marks a top or left edge.
	ea, eb, ec [4]int64
	tl         [4]bool
	// Interpolation: screen position of the interpolation vertices (fixed grid), twice the area, window depth and 1/w
	// of each, and each vertex's weights on the original vertices.
	sx, sy [3]int64
	area   int64
	z, iw  [3]float64
	bary   [3][3]float64
	front  bool
	primID uint32
	// bias is the depth offset of the primitive.
	bias float64
	// bbox is the pixel rectangle the polygon touches: x0, y0 inclusive, x1, y1 exclusive.
	x0, y0, x1, y1 int32
	// dzdx and dzdy are the window depth gradients per pixel (triangles).
	dzdx, dzdy float64
	// Lines: direction in grid units, for the parameter along the segment.
	lx, ly, llen2 int64
}

// vertex is a shaded vertex as the setup stage sees it.
type vertex struct {
	clip [4]float64
	size float64
	out  []uint64 // the vertex shader's output slots
}

// clipVert is a vertex of a clipped polygon: clip position and weights on the original vertices.
type clipVert struct {
	p [4]float64
	b [3]float64
}

// viewportXf maps clip-space positions to window coordinates for one draw.
type viewportXf struct {
	x, y, w, h, zmin, zmax float64
	clampDepth             bool
}

func (v *viewportXf) window(c [4]float64) (x, y, z, iw float64) {
	iw = 1 / c[3]
	ndcx, ndcy, ndcz := float64(c[0]*iw), float64(c[1]*iw), float64(c[2]*iw)
	x = v.x + float64(float64(ndcx+1)*float64(0.5*v.w))
	y = v.y + float64(float64(1-ndcy)*float64(0.5*v.h))
	z = v.zmin + float64(ndcz*float64(v.zmax-v.zmin))
	if v.clampDepth {
		lo, hi := math.Min(v.zmin, v.zmax), math.Max(v.zmin, v.zmax)
		z = math.Min(math.Max(z, lo), hi)
	}
	return
}

func snap(f float64) int64 {
	return int64(math.RoundToEven(float64(f * subOne)))
}

// clipPoly clips the polygon against the planes the draw needs (Vulkan 1.3 27.4): w >= minW always, 0 <= z <= w unless depth
// is clamped, and the guard band on x and y. It returns the polygon in the same winding; at most len(in)+7 vertices.
func clipPoly(in []clipVert, clampDepth bool, out []clipVert) []clipVert {
	type plane struct{ a, b, c, d float64 } // a*x + b*y + c*z + d*w >= 0
	planes := [...]plane{{0, 0, 0, 1}, {0, 0, 1, 0}, {0, 0, -1, 1}, {1, 0, 0, guardBand}, {-1, 0, 0, guardBand}, {0, 1, 0, guardBand}, {0, -1, 0, guardBand}}
	np := len(planes)
	var bufA, bufB [16]clipVert
	cur := append(bufA[:0], in...)
	alt := bufB[:0]
	for pi := 0; pi < np; pi++ {
		if clampDepth && (pi == 1 || pi == 2) {
			continue
		}
		pl := planes[pi]
		dist := func(v *clipVert) float64 {
			d := float64(pl.a*v.p[0]) + float64(pl.b*v.p[1])
			d += float64(pl.c * v.p[2])
			d += float64(pl.d * v.p[3])
			if pi == 0 {
				d -= minW
			}
			return d
		}
		alt = alt[:0]
		n := len(cur)
		for i := 0; i < n; i++ {
			a, b := &cur[i], &cur[(i+1)%n]
			da, db := dist(a), dist(b)
			if da >= 0 {
				alt = append(alt, *a)
			}
			if (da >= 0) != (db >= 0) {
				t := da / (da - db)
				var v clipVert
				for k := 0; k < 4; k++ {
					v.p[k] = a.p[k] + float64(t*(b.p[k]-a.p[k]))
				}
				for k := 0; k < 3; k++ {
					v.b[k] = a.b[k] + float64(t*(b.b[k]-a.b[k]))
				}
				alt = append(alt, v)
			}
		}
		cur, alt = alt, cur
		if len(cur) == 0 {
			return nil
		}
	}
	return append(out[:0], cur...)
}

// edgeOf fills edge i of p from a to b (grid coordinates), the interior being on the side where E is positive.
func (p *prim) edgeOf(i int, ax, ay, bx, by int64) {
	dx, dy := bx-ax, by-ay
	p.ea[i], p.eb[i], p.ec[i] = -dy, dx, dy*ax-dx*ay
	p.tl[i] = (dy == 0 && dx > 0) || dy < 0
}

func (p *prim) e(i int, x, y int64) int64 { return p.ea[i]*x + p.eb[i]*y + p.ec[i] }

// covers reports whether the sample at grid position (x, y) is inside the polygon, with the top-left rule on its edges
// (Vulkan 1.3 27.? Basic Polygon Rasterization).
func (p *prim) covers(x, y int64) bool {
	for i := 0; i < int(p.n); i++ {
		e := p.ea[i]*x + p.eb[i]*y + p.ec[i]
		if e < 0 || (e == 0 && !p.tl[i]) {
			return false
		}
	}
	return true
}

// setBounds computes the pixel bounding box of the polygon vertices (grid coordinates).
func (p *prim) setBounds(xs, ys []int64) {
	minx, maxx, miny, maxy := xs[0], xs[0], ys[0], ys[0]
	for i := 1; i < len(xs); i++ {
		minx, maxx = min(minx, xs[i]), max(maxx, xs[i])
		miny, maxy = min(miny, ys[i]), max(maxy, ys[i])
	}
	p.x0, p.y0 = int32(floorDiv(minx, subOne)), int32(floorDiv(miny, subOne))
	p.x1, p.y1 = int32(floorDiv(maxx, subOne)+1), int32(floorDiv(maxy, subOne)+1)
}

func floorDiv(a, b int64) int64 {
	q := a / b
	if a%b != 0 && (a < 0) != (b < 0) {
		q--
	}
	return q
}

// triSetup turns the clipped polygon of one triangle into primitives (a fan of triangles). front is the face of the
// original triangle. The caller has already decided culling.
func (s *drawSetup) triFan(poly []clipVert, ids [3]int32, prov int32, front bool, primID uint32, emit func(*prim)) {
	// Window coordinates of every polygon vertex.
	var wx, wy, wz, wiw [16]float64
	for i := range poly {
		wx[i], wy[i], wz[i], wiw[i] = s.xf.window(poly[i].p)
	}
	for k := 1; k+1 < len(poly); k++ {
		idx := [3]int{0, k, k + 1}
		p := prim{kind: primTri, n: 3, ids: ids, prov: prov, front: front, primID: primID}
		for j, v := range idx {
			p.sx[j], p.sy[j] = snap(wx[v]), snap(wy[v])
			p.z[j], p.iw[j] = wz[v], wiw[v]
			p.bary[j] = poly[v].b
		}
		area := (p.sx[1]-p.sx[0])*(p.sy[2]-p.sy[0]) - (p.sy[1]-p.sy[0])*(p.sx[2]-p.sx[0])
		if area == 0 {
			continue
		}
		if area < 0 {
			p.sx[1], p.sx[2] = p.sx[2], p.sx[1]
			p.sy[1], p.sy[2] = p.sy[2], p.sy[1]
			p.z[1], p.z[2] = p.z[2], p.z[1]
			p.iw[1], p.iw[2] = p.iw[2], p.iw[1]
			p.bary[1], p.bary[2] = p.bary[2], p.bary[1]
			area = -area
		}
		p.area = area
		for i := 0; i < 3; i++ {
			a, b := (i+1)%3, (i+2)%3
			p.edgeOf(i, p.sx[a], p.sy[a], p.sx[b], p.sy[b])
		}
		p.setBounds(p.sx[:3], p.sy[:3])
		p.dzdx, p.dzdy = p.gradients()
		p.bias = s.depthBias(&p)
		emit(&p)
	}
}

// gradients returns the window-depth derivatives per pixel of a triangle.
func (p *prim) gradients() (dzdx, dzdy float64) {
	var gx, gy float64
	for k := 0; k < 3; k++ {
		gx += float64(p.z[k] * float64(p.ea[k]))
		gy += float64(p.z[k] * float64(p.eb[k]))
	}
	f := float64(subOne) / float64(p.area)
	return float64(gx * f), float64(gy * f)
}

// depthBias is the offset added to the depth of a triangle (Vulkan 1.3 27.? Depth Bias): m*slope + r*constant, limited by the
// clamp.
func (s *drawSetup) depthBias(p *prim) float64 {
	b := s.bias
	if b.Constant == 0 && b.Slope == 0 {
		return 0
	}
	m := math.Max(math.Abs(p.dzdx), math.Abs(p.dzdy))
	var r float64
	switch s.depthFormat {
	case driver.Depth16Unorm:
		r = 1.0 / 65535
	default:
		zmax := math.Max(math.Abs(p.z[0]), math.Max(math.Abs(p.z[1]), math.Abs(p.z[2])))
		e := 0
		if zmax > 0 {
			_, e = math.Frexp(zmax)
			e-- // Frexp returns [0.5, 1) * 2^e
		} else {
			e = -126
		}
		r = math.Ldexp(1, e-23)
	}
	o := float64(m*float64(b.Slope)) + float64(r*float64(b.Constant))
	if b.Clamp > 0 {
		o = math.Min(o, float64(b.Clamp))
	} else if b.Clamp < 0 {
		o = math.Max(o, float64(b.Clamp))
	}
	return o
}

// drawSetup holds what primitive setup needs for one draw.
type drawSetup struct {
	xf          viewportXf
	cull        driver.CullMode
	frontCCW    bool
	polygon     driver.PolygonMode
	bias        driver.DepthBias
	depthFormat driver.Format
	verts       []vertex
	prims       []prim
	// clip is the rectangle (grid-aligned pixels) rasterization is limited to: viewport, scissor and attachment.
	clipX0, clipY0, clipX1, clipY1 int32
	drawState
}

func (s *drawSetup) add(p *prim) { s.prims = append(s.prims, *p) }

// triangle sets up one triangle of vertices a, b, c (slots in s.verts).
func (s *drawSetup) triangle(a, b, c int32, primID uint32) {
	v := [3]*vertex{&s.verts[a], &s.verts[b], &s.verts[c]}
	poly := [3]clipVert{{p: v[0].clip, b: [3]float64{1, 0, 0}}, {p: v[1].clip, b: [3]float64{0, 1, 0}}, {p: v[2].clip, b: [3]float64{0, 0, 1}}}
	for i := range poly {
		for k := 0; k < 4; k++ {
			if x := poly[i].p[k]; x != x {
				return
			}
		}
	}
	var out [16]clipVert
	cl := clipPoly(poly[:], s.xf.clampDepth, out[:0])
	if len(cl) < 3 {
		return
	}
	// Facing from the clipped polygon's window-space area (clipping keeps the winding); y grows downward, so a
	// counter-clockwise triangle on the screen has a negative shoelace sum.
	var wx, wy [16]float64
	for i := range cl {
		wx[i], wy[i], _, _ = s.xf.window(cl[i].p)
	}
	var sum float64
	for i := range cl {
		j := (i + 1) % len(cl)
		sum += float64(wx[i]*wy[j]) - float64(wx[j]*wy[i])
	}
	if sum == 0 {
		return
	}
	ccw := sum < 0
	front := ccw == s.frontCCW
	if (s.cull == driver.CullFront && front) || (s.cull == driver.CullBack && !front) {
		return
	}
	ids := [3]int32{a, b, c}
	switch s.polygon {
	case driver.PolygonLine:
		s.line(a, b, primID, ids[0], front)
		s.line(b, c, primID, ids[0], front)
		s.line(c, a, primID, ids[0], front)
	case driver.PolygonPoint:
		for _, id := range ids {
			s.point(id, primID, ids[0], front)
		}
	default:
		s.triFan(cl, ids, a, front, primID, s.add)
	}
}

// clipSegment clips the segment a-b against the planes of [clipPoly]; ok is false when nothing remains.
func clipSegment(a, b clipVert, clampDepth bool) (clipVert, clipVert, bool) {
	type plane struct{ a, b, c, d float64 }
	planes := [...]plane{{0, 0, 0, 1}, {0, 0, 1, 0}, {0, 0, -1, 1}, {1, 0, 0, guardBand}, {-1, 0, 0, guardBand}, {0, 1, 0, guardBand}, {0, -1, 0, guardBand}}
	for pi, pl := range planes {
		if clampDepth && (pi == 1 || pi == 2) {
			continue
		}
		dist := func(v *clipVert) float64 {
			d := float64(pl.a*v.p[0]) + float64(pl.b*v.p[1])
			d += float64(pl.c * v.p[2])
			d += float64(pl.d * v.p[3])
			if pi == 0 {
				d -= minW
			}
			return d
		}
		da, db := dist(&a), dist(&b)
		if da < 0 && db < 0 {
			return a, b, false
		}
		if da >= 0 && db >= 0 {
			continue
		}
		t := da / (da - db)
		var v clipVert
		for k := 0; k < 4; k++ {
			v.p[k] = a.p[k] + float64(t*(b.p[k]-a.p[k]))
		}
		for k := 0; k < 3; k++ {
			v.b[k] = a.b[k] + float64(t*(b.b[k]-a.b[k]))
		}
		if da < 0 {
			a = v
		} else {
			b = v
		}
	}
	return a, b, true
}

// rect fills the polygon of p from four corners in grid coordinates, in either winding.
func (p *prim) rect(xs, ys [4]int64) bool {
	var sum int64
	for i := 0; i < 4; i++ {
		j := (i + 1) % 4
		sum += xs[i]*ys[j] - xs[j]*ys[i]
	}
	if sum == 0 {
		return false
	}
	if sum < 0 {
		xs[1], xs[3] = xs[3], xs[1]
		ys[1], ys[3] = ys[3], ys[1]
	}
	p.n = 4
	for i := 0; i < 4; i++ {
		j := (i + 1) % 4
		p.edgeOf(i, xs[i], ys[i], xs[j], ys[j])
	}
	p.setBounds(xs[:], ys[:])
	return true
}

// line sets up a one-pixel-wide rectangular line from vertex a to b (Vulkan 1.3 27.? Line Segments, strict rectangular rasterization).
func (s *drawSetup) line(a, b int32, primID uint32, prov int32, front bool) {
	va, vb := &s.verts[a], &s.verts[b]
	ca := clipVert{p: va.clip, b: [3]float64{1, 0, 0}}
	cb := clipVert{p: vb.clip, b: [3]float64{0, 1, 0}}
	for k := 0; k < 4; k++ {
		if va.clip[k] != va.clip[k] || vb.clip[k] != vb.clip[k] {
			return
		}
	}
	ca, cb, ok := clipSegment(ca, cb, s.xf.clampDepth)
	if !ok {
		return
	}
	ax, ay, az, aiw := s.xf.window(ca.p)
	bx, by, bz, biw := s.xf.window(cb.p)
	p := prim{kind: primLine, ids: [3]int32{a, b, b}, prov: prov, front: front, primID: primID}
	p.sx[0], p.sy[0], p.sx[1], p.sy[1] = snap(ax), snap(ay), snap(bx), snap(by)
	if p.sx[0] == p.sx[1] && p.sy[0] == p.sy[1] {
		return
	}
	p.z[0], p.z[1], p.iw[0], p.iw[1] = az, bz, aiw, biw
	p.bary[0], p.bary[1] = ca.b, cb.b
	dx, dy := float64(p.sx[1]-p.sx[0]), float64(p.sy[1]-p.sy[0])
	l := math.Sqrt(float64(dx*dx) + float64(dy*dy))
	// Half the line width (one pixel) in grid units, perpendicular to the segment.
	h := float64(subOne)
	nx, ny := float64(-dy/l*float64(h*0.5)), float64(dx/l*float64(h*0.5))
	var xs, ys [4]int64
	xs[0], ys[0] = snapG(float64(p.sx[0])+nx), snapG(float64(p.sy[0])+ny)
	xs[1], ys[1] = snapG(float64(p.sx[1])+nx), snapG(float64(p.sy[1])+ny)
	xs[2], ys[2] = snapG(float64(p.sx[1])-nx), snapG(float64(p.sy[1])-ny)
	xs[3], ys[3] = snapG(float64(p.sx[0])-nx), snapG(float64(p.sy[0])-ny)
	if !p.rect(xs, ys) {
		return
	}
	p.lx, p.ly = p.sx[1]-p.sx[0], p.sy[1]-p.sy[0]
	p.llen2 = p.lx*p.lx + p.ly*p.ly
	s.add(&p)
}

// snapG rounds a value already in grid units.
func snapG(f float64) int64 { return int64(math.RoundToEven(f)) }

// point sets up a point as the square of its size around the vertex (Vulkan 1.3 27.? Points).
func (s *drawSetup) point(id int32, primID uint32, prov int32, front bool) {
	v := &s.verts[id]
	c := clipVert{p: v.clip, b: [3]float64{1, 0, 0}}
	for k := 0; k < 4; k++ {
		if v.clip[k] != v.clip[k] {
			return
		}
	}
	if c.p[3] < minW || (!s.xf.clampDepth && (c.p[2] < 0 || c.p[2] > c.p[3])) ||
		math.Abs(c.p[0]) > guardBand*c.p[3] || math.Abs(c.p[1]) > guardBand*c.p[3] {
		return
	}
	x, y, z, iw := s.xf.window(c.p)
	size := math.Min(math.Max(v.size, 1), 256)
	h := float64(size * 0.5)
	p := prim{kind: primPoint, ids: [3]int32{id, id, id}, prov: prov, front: front, primID: primID}
	p.sx[0], p.sy[0] = snap(x), snap(y)
	p.z[0], p.iw[0] = z, iw
	p.bary[0] = c.b
	lox, hix, loy, hiy := snap(x-h), snap(x+h), snap(y-h), snap(y+h)
	if !p.rect([4]int64{lox, hix, hix, lox}, [4]int64{loy, loy, hiy, hiy}) {
		return
	}
	s.add(&p)
}
