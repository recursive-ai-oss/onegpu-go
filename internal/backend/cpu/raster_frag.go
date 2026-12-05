package cpu

import (
	"math"
	"sync/atomic"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
	"recursiveai.org/go/onegpu/internal/texel"
)

// Standard sample locations (Vulkan 1.3, Multisampling), in 1/16 pixel, y down; index by sample count.
var sampleLocations = map[int][][2]int64{
	1: {{8, 8}},
	2: {{12, 12}, {4, 4}},
	4: {{6, 2}, {14, 6}, {2, 10}, {10, 14}},
	8: {{9, 5}, {7, 11}, {13, 9}, {5, 3}, {3, 13}, {1, 7}, {11, 15}, {15, 1}},
}

// colorTarget is one color attachment of the pass being drawn.
type colorTarget struct {
	img        *texel.Image
	mip, layer int
	format     driver.Format
	fixed      bool // unorm or sRGB: source colors are clamped to [0, 1] before blending
}

type depthTarget struct {
	img        *texel.Image
	mip, layer int
	format     driver.Format
	stencil    bool
}

// passState is the attachments of one render pass.
type passState struct {
	w, h    int
	samples int
	colors  []colorTarget
	depth   *depthTarget
	// vertexBudget is what is left of the pass's vertex shader invocations (see maxPassVertices).
	vertexBudget uint64
	// stop is the submission's stop flag (see stop.go).
	stop *atomic.Bool
}

// fragWorker shades and merges the fragments of the tiles one goroutine processes.
type fragWorker struct {
	pipe  *graphicsPipeline
	pass  *passState
	setup *drawSetup
	inv   *irexec.Invoker
	spos  [][2]int64 // sample positions on the fixed grid
	// per-draw dynamic state
	stencilRef uint32
	blendConst [4]float64
	x0, y0     int32 // draw clip rectangle (pixels)
	x1, y1     int32
}

// laneOut is what one pixel shader invocation produced.
type laneOut struct {
	color [maxTargets][4]float64
	ints  [maxTargets][4]uint32
	depth float64
	hasZ  bool
}

// weights returns the screen-space weights of the polygon's interpolation vertices at grid position (x, y).
func (p *prim) weights(x, y int64) [3]float64 {
	switch p.kind {
	case primTri:
		a := float64(p.area)
		return [3]float64{float64(p.e(0, x, y)) / a, float64(p.e(1, x, y)) / a, float64(p.e(2, x, y)) / a}
	case primLine:
		t := float64((x-p.sx[0])*p.lx+(y-p.sy[0])*p.ly) / float64(p.llen2)
		t = math.Min(math.Max(t, 0), 1)
		return [3]float64{1 - t, t, 0}
	}
	return [3]float64{1, 0, 0}
}

// rasterPrim covers prim p inside the pixel rectangle [rx0, rx1) x [ry0, ry1) and shades every quad it touches.
func (w *fragWorker) rasterPrim(p *prim, rx0, ry0, rx1, ry1 int32) {
	x0, y0, x1, y1 := max(rx0, p.x0, w.x0), max(ry0, p.y0, w.y0), min(rx1, p.x1, w.x1), min(ry1, p.y1, w.y1)
	if x0 >= x1 || y0 >= y1 {
		return
	}
	ns := w.pass.samples
	for qy := y0 &^ 1; qy < y1; qy += 2 {
		for qx := x0 &^ 1; qx < x1; qx += 2 {
			var cov [4]uint8
			any := false
			for lane := 0; lane < 4; lane++ {
				px, py := qx+int32(lane&1), qy+int32(lane>>1)
				if px < x0 || px >= x1 || py < y0 || py >= y1 {
					continue
				}
				for s := 0; s < ns; s++ {
					gx := int64(px)*subOne + w.spos[s][0]*(subOne/16)
					gy := int64(py)*subOne + w.spos[s][1]*(subOne/16)
					if p.covers(gx, gy) {
						cov[lane] |= 1 << uint(s)
						any = true
					}
				}
			}
			if any {
				w.shadeQuad(p, qx, qy, &cov)
			}
		}
	}
}

// interp fills the pixel shader's inputs of one lane for the position (gx, gy) (grid units).
func (w *fragWorker) fillInputs(p *prim, lane int, gx, gy int64, sampleID int) {
	pl := w.pipe
	in := w.inv.In(lane)
	l := p.weights(gx, gy)
	var z, iw float64
	for k := 0; k < 3; k++ {
		z += float64(l[k] * p.z[k])
		iw += float64(l[k] * p.iw[k])
	}
	var ws [3]float64
	var den float64
	for k := 0; k < 3; k++ {
		ws[k] = float64(l[k] * p.iw[k])
		den += ws[k]
	}
	var lam [3]float64
	if den != 0 {
		for k := 0; k < 3; k++ {
			lam[k] = ws[k] / den
		}
	} else {
		lam = l
	}
	bary := func(wt [3]float64) (b [3]float64) {
		for k := 0; k < 3; k++ {
			for o := 0; o < 3; o++ {
				b[o] += float64(wt[k] * p.bary[k][o])
			}
		}
		return
	}
	bp, bl := bary(lam), bary(l)
	verts := w.setup.verts
	prov := verts[p.prov].out
	for i := range pl.vary {
		v := &pl.vary[i]
		if v.flat {
			for j := 0; j < v.n; j++ {
				in[v.psOff+j] = prov[v.vsOff+j]
			}
			continue
		}
		b := bp
		if v.noPersp {
			b = bl
		}
		o0, o1, o2 := verts[p.ids[0]].out, verts[p.ids[1]].out, verts[p.ids[2]].out
		for j := 0; j < v.n; j++ {
			val := float64(b[0] * float64(irexec.ToF32(o0[v.vsOff+j])))
			val += float64(b[1] * float64(irexec.ToF32(o1[v.vsOff+j])))
			val += float64(b[2] * float64(irexec.ToF32(o2[v.vsOff+j])))
			in[v.psOff+j] = irexec.F32(float32(val))
		}
	}
	if pl.fragCoord >= 0 {
		in[pl.fragCoord] = irexec.F32(float32(float64(gx) / subOne))
		in[pl.fragCoord+1] = irexec.F32(float32(float64(gy) / subOne))
		in[pl.fragCoord+2] = irexec.F32(float32(z))
		in[pl.fragCoord+3] = irexec.F32(float32(iw))
	}
	if pl.frontFacing >= 0 {
		if p.front {
			in[pl.frontFacing] = 1
		} else {
			in[pl.frontFacing] = 0
		}
	}
	if pl.sampleID >= 0 {
		in[pl.sampleID] = uint64(sampleID)
	}
	if pl.primID >= 0 {
		in[pl.primID] = uint64(p.primID)
	}
}

// shadeQuad runs the pixel shader on the quad at (qx, qy) and merges the results of the covered samples.
func (w *fragWorker) shadeQuad(p *prim, qx, qy int32, cov *[4]uint8) {
	pl := w.pipe
	ns := w.pass.samples
	units := 1
	if pl.perSample {
		units = ns
	}
	for u := 0; u < units; u++ {
		sx, sy := int64(8), int64(8)
		if pl.perSample {
			sx, sy = w.spos[u][0], w.spos[u][1]
		}
		var mask [4]uint8
		for lane := 0; lane < 4; lane++ {
			px, py := int64(qx)+int64(lane&1), int64(qy)+int64(lane>>1)
			gx, gy := px*subOne+sx*(subOne/16), py*subOne+sy*(subOne/16)
			if pl.ps != nil { // a depth-only pipeline has no pixel shader to feed
				w.fillInputs(p, lane, gx, gy, u)
			}
			if pl.perSample {
				mask[lane] = cov[lane] & (1 << uint(u))
			} else {
				mask[lane] = cov[lane]
			}
		}
		if pl.ps != nil {
			if err := w.inv.Run(4); err != nil {
				w.setup.fail(err)
				return
			}
		}
		for lane := 0; lane < 4; lane++ {
			if mask[lane] == 0 {
				continue
			}
			px, py := int(qx)+lane&1, int(qy)+lane>>1
			var out laneOut
			if pl.ps != nil {
				if w.inv.Killed(lane) {
					continue
				}
				w.readOutputs(lane, &out)
			}
			m := mask[lane]
			if pl.desc.AlphaToCoverage && pl.ps != nil {
				m &= alphaCoverage(out.color[0][3], ns)
				if m == 0 {
					continue
				}
			}
			gx, gy := (int64(px))*subOne, int64(py)*subOne
			for s := 0; s < ns; s++ {
				if m&(1<<uint(s)) == 0 {
					continue
				}
				var z float64
				if out.hasZ {
					z = out.depth
				} else {
					l := p.weights(gx+w.spos[s][0]*(subOne/16), gy+w.spos[s][1]*(subOne/16))
					for k := 0; k < 3; k++ {
						z += float64(l[k] * p.z[k])
					}
					z += p.bias
				}
				w.mergeSample(px, py, s, z, &out, p.front)
			}
		}
	}
}

// alphaCoverage is the sample mask alpha-to-coverage keeps: the first round(alpha*n) samples (Vulkan 1.3, Multisample
// Coverage leaves the pattern to the implementation).
func alphaCoverage(a float64, n int) uint8 {
	a = math.Min(math.Max(a, 0), 1)
	k := int(float64(a*float64(n)) + 0.5)
	return uint8(1<<uint(k) - 1)
}

func (w *fragWorker) readOutputs(lane int, out *laneOut) {
	pl := w.pipe
	o := w.inv.Out(lane)
	for i := range pl.colorOut {
		c := &pl.colorOut[i]
		if !c.ok {
			continue
		}
		ct := pl.desc.Colors[i]
		if ct.Format.IsInteger() {
			out.ints[i] = [4]uint32{0, 0, 0, 1}
			for j := 0; j < c.n && j < 4; j++ {
				out.ints[i][j] = uint32(o[c.off+j])
			}
			continue
		}
		out.color[i] = [4]float64{0, 0, 0, 1}
		for j := 0; j < c.n && j < 4; j++ {
			if c.kind == irexec.IOFloat {
				out.color[i][j] = float64(irexec.ToF32(o[c.off+j]))
			} else {
				out.color[i][j] = float64(uint32(o[c.off+j]))
			}
		}
	}
	if pl.depthOut >= 0 {
		out.hasZ = true
		out.depth = float64(irexec.ToF32(o[pl.depthOut]))
	}
}

func compareOK(fn driver.CompareFunc, a, b float64) bool {
	switch fn {
	case driver.CompareNever:
		return false
	case driver.CompareLess:
		return a < b
	case driver.CompareEqual:
		return a == b
	case driver.CompareLessEqual:
		return a <= b
	case driver.CompareGreater:
		return a > b
	case driver.CompareNotEqual:
		return a != b
	case driver.CompareGreaterEqual:
		return a >= b
	}
	return true
}

func applyStencil(op driver.StencilOp, cur, ref uint8) uint8 {
	switch op {
	case driver.StencilZero:
		return 0
	case driver.StencilReplace:
		return ref
	case driver.StencilIncrementClamp:
		if cur < 255 {
			return cur + 1
		}
		return cur
	case driver.StencilDecrementClamp:
		if cur > 0 {
			return cur - 1
		}
		return cur
	case driver.StencilInvert:
		return ^cur
	case driver.StencilIncrementWrap:
		return cur + 1
	case driver.StencilDecrementWrap:
		return cur - 1
	}
	return cur
}

// mergeSample runs the per-sample operations of one fragment: stencil test, depth test, blending and the writes
// (Vulkan 1.3 chapter 27 Fragment Operations and 28 The Framebuffer).
func (w *fragWorker) mergeSample(px, py, s int, z float64, out *laneOut, front bool) {
	pl := w.pipe
	if d := w.pass.depth; d != nil && pl.desc.Depth != nil {
		st := pl.desc.Depth
		var stored uint8
		var raw []byte
		if d.stencil {
			raw = d.img.Raw(d.mip, d.layer, px, py, 0, s)
			stored = raw[4]
		}
		face := &st.Front
		if !front {
			face = &st.Back
		}
		stencilOn := st.StencilTest && d.stencil
		ref := uint8(w.stencilRef)
		if stencilOn {
			rm := st.StencilReadMask
			if !compareOK(face.Compare, float64(ref&rm), float64(stored&rm)) {
				w.writeStencil(raw, face.FailOp, stored, ref, st.StencilWriteMask)
				return
			}
		}
		zq := w.quantizeDepth(z, d.format)
		if st.DepthCompare != driver.CompareNone {
			cur := d.img.Texel(d.mip, d.layer, px, py, 0, s).F[0]
			if !compareOK(st.DepthCompare, zq, cur) {
				if stencilOn {
					w.writeStencil(raw, face.DepthFailOp, stored, ref, st.StencilWriteMask)
				}
				return
			}
		}
		if stencilOn {
			w.writeStencil(raw, face.PassOp, stored, ref, st.StencilWriteMask)
		}
		// Depth writes happen only when the depth test is enabled (Vulkan 1.3, Depth Test).
		if st.DepthWrite && st.DepthCompare != driver.CompareNone {
			d.img.Put(d.mip, d.layer, px, py, 0, s, texel.Texel{F: [4]float64{zq}})
		}
	}
	for i := range w.pass.colors {
		ct := &w.pass.colors[i]
		desc := &pl.desc.Colors[i]
		if desc.Mask == 0 || !pl.colorOut[i].ok {
			continue
		}
		if ct.format.IsInteger() {
			var t texel.Texel
			if desc.Mask == driver.ColorWriteAll {
				t.I = out.ints[i]
			} else {
				t = ct.img.Texel(ct.mip, ct.layer, px, py, 0, s)
				for c := 0; c < 4; c++ {
					if desc.Mask&(1<<uint(c)) != 0 {
						t.I[c] = out.ints[i][c]
					}
				}
			}
			ct.img.Put(ct.mip, ct.layer, px, py, 0, s, t)
			continue
		}
		src := out.color[i]
		var dst texel.Texel
		needDst := desc.Blend != nil || desc.Mask != driver.ColorWriteAll
		if needDst {
			dst = ct.img.Texel(ct.mip, ct.layer, px, py, 0, s)
		}
		if ct.fixed {
			for c := 0; c < 4; c++ {
				src[c] = math.Min(math.Max(src[c], 0), 1)
			}
		}
		res := src
		if desc.Blend != nil {
			res = blendColors(desc.Blend, src, dst.F, w.blendConst)
		}
		t := dst
		for c := 0; c < 4; c++ {
			if desc.Mask&(1<<uint(c)) != 0 {
				t.F[c] = res[c]
			}
		}
		ct.img.Put(ct.mip, ct.layer, px, py, 0, s, t)
	}
}

func (w *fragWorker) writeStencil(raw []byte, op driver.StencilOp, cur, ref, wm uint8) {
	n := applyStencil(op, cur, ref)
	raw[4] = cur&^wm | n&wm
}

// quantizeDepth clamps a fragment depth to [0, 1] and rounds it to what the attachment stores.
func (w *fragWorker) quantizeDepth(z float64, f driver.Format) float64 {
	z = math.Min(math.Max(z, 0), 1)
	if z != z {
		z = 0
	}
	switch f {
	case driver.FormatDepth16Unorm:
		return math.Floor(float64(z*65535)+0.5) / 65535
	}
	return float64(float32(z))
}

func blendFactor(f driver.BlendFactor, src, dst, cc [4]float64) [4]float64 {
	switch f {
	case driver.BlendFactorZero:
		return [4]float64{}
	case driver.BlendFactorOne:
		return [4]float64{1, 1, 1, 1}
	case driver.BlendFactorSrc:
		return src
	case driver.BlendFactorOneMinusSrc:
		return [4]float64{1 - src[0], 1 - src[1], 1 - src[2], 1 - src[3]}
	case driver.BlendFactorSrcAlpha:
		return [4]float64{src[3], src[3], src[3], src[3]}
	case driver.BlendFactorOneMinusSrcAlpha:
		a := 1 - src[3]
		return [4]float64{a, a, a, a}
	case driver.BlendFactorDst:
		return dst
	case driver.BlendFactorOneMinusDst:
		return [4]float64{1 - dst[0], 1 - dst[1], 1 - dst[2], 1 - dst[3]}
	case driver.BlendFactorDstAlpha:
		return [4]float64{dst[3], dst[3], dst[3], dst[3]}
	case driver.BlendFactorOneMinusDstAlpha:
		a := 1 - dst[3]
		return [4]float64{a, a, a, a}
	case driver.BlendFactorSrcAlphaSaturated:
		f := math.Min(src[3], 1-dst[3])
		return [4]float64{f, f, f, 1}
	case driver.BlendFactorConstant:
		return cc
	case driver.BlendFactorOneMinusConstant:
		return [4]float64{1 - cc[0], 1 - cc[1], 1 - cc[2], 1 - cc[3]}
	case driver.BlendFactorConstantAlpha:
		return [4]float64{cc[3], cc[3], cc[3], cc[3]}
	case driver.BlendFactorOneMinusConstantAlpha:
		a := 1 - cc[3]
		return [4]float64{a, a, a, a}
	}
	return [4]float64{}
}

func blendOp(op driver.BlendOp, s, d, sf, df float64) float64 {
	switch op {
	case driver.BlendOpSubtract:
		return float64(s*sf) - float64(d*df)
	case driver.BlendOpReverseSubtract:
		return float64(d*df) - float64(s*sf)
	case driver.BlendOpMin:
		return math.Min(s, d)
	case driver.BlendOpMax:
		return math.Max(s, d)
	}
	return float64(s*sf) + float64(d*df)
}

// blendColors evaluates the blend equations (Vulkan 1.3 28.1.1); min and max ignore the factors.
func blendColors(b *driver.BlendState, src, dst, cc [4]float64) [4]float64 {
	var out [4]float64
	sfc, dfc := blendFactor(b.Color.Src, src, dst, cc), blendFactor(b.Color.Dst, src, dst, cc)
	sfa, dfa := blendFactor(b.Alpha.Src, src, dst, cc), blendFactor(b.Alpha.Dst, src, dst, cc)
	for c := 0; c < 3; c++ {
		out[c] = blendOp(b.Color.Op, src[c], dst[c], sfc[c], dfc[c])
	}
	out[3] = blendOp(b.Alpha.Op, src[3], dst[3], sfa[3], dfa[3])
	return out
}
