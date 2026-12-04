package irexec

import (
	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/texel"
)

// ResKind is the class of a descriptor a program declares.
type ResKind uint8

// The descriptor classes.
const (
	ResBuffer ResKind = iota
	ResImage
	ResSampler
)

// ImageInfo describes the image type of an image descriptor, so a dispatch can check that the bound view has the shape
// the shader was compiled for.
type ImageInfo struct {
	Dim                         ir.Dim
	Arrayed, MS, Storage, Depth bool
}

// ViewKind is the kind of view an image of this type reads: the one that matches its dimensionality and array flag.
func (i ImageInfo) ViewKind() driver.ViewKind {
	switch {
	case i.Dim == ir.Dim1D:
		return driver.View1D
	case i.Dim == ir.Dim3D:
		return driver.View3D
	case i.Dim == ir.DimCube && i.Arrayed:
		return driver.ViewCubeArray
	case i.Dim == ir.DimCube:
		return driver.ViewCube
	case i.Arrayed:
		return driver.View2DArray
	}
	return driver.View2D
}

// texInfo is what a texture instruction needs at run time.
type texInfo struct {
	op     ir.Op
	im     *ir.Type
	imm    []int64
	res    kind // kind of the result lanes (floats or integers)
	elem   kind // kind of the image's sampled type
	atomic ir.AtomicKind
	nres   int
	coordN int // components of the coordinate, layer included
	dims   int // coordinate components without the layer
	cube   bool
	// implicit marks an operation whose level of detail comes from the derivatives over a quad of pixels.
	implicit bool
}

func (fc *fcomp) tex(in *ir.Inst, dst int32) error {
	img := in.Args[0].Type().Elem
	implicit := false
	switch in.Op {
	case ir.OpTexSample, ir.OpTexSampleBias, ir.OpTexSampleCmp, ir.OpTexQueryLod:
		if fc.c.stage != ir.StageFragment {
			return unsup("implicit-derivative texture operation %s outside a pixel shader", in.Op)
		}
		implicit = true
		fc.c.p.usesWave = true
	}
	if img.Dim == ir.DimBuffer || img.Dim == ir.DimSubpass {
		return unsup("texel buffers and subpass inputs")
	}
	if img.Dim == ir.Dim1D && img.Arrayed {
		return unsup("1-D array textures")
	}
	ek, ok := kindOf(img.Elem)
	if !ok {
		return unsup("image of %s", img.Elem)
	}
	ti := &texInfo{op: in.Op, im: img, imm: in.Imm, elem: ek, atomic: ir.AtomicKind(in.Kind), implicit: implicit}
	switch img.Dim {
	case ir.Dim1D:
		ti.dims = 1
	case ir.Dim2D:
		ti.dims = 2
	default:
		ti.dims = 3
	}
	ti.cube = img.Dim == ir.DimCube
	ti.coordN = ti.dims
	if img.Arrayed {
		ti.coordN++
	}
	n := int32(0)
	if in.Ty != nil && in.Ty.Kind != ir.KVoid {
		n = int32(fc.c.mustSlots(in.Ty))
		rk, ok := kindOf(in.Ty)
		if !ok {
			return unsup("texture result %s", in.Ty)
		}
		ti.res = rk
	}
	ti.nres = int(n)
	slots := make([]int32, len(in.Args))
	for i, a := range in.Args {
		slots[i] = fc.slot(a)
	}
	fc.add(inst{op: xTex, dst: dst, n: n, list: slots, tex: ti, pos: in.Pos})
	return nil
}

// resIndex returns the descriptor index a pointer value names, or -1.
func resIndex(p uint64, n int) int {
	if p>>ptrKindShift != rRes {
		return -1
	}
	if idx := int(p >> ptrResShift & ptrResMask); idx < n {
		return idx
	}
	return -1
}

func (t *thread) readCoordF(regs []uint64, slot int32, n int) [4]float64 {
	var c [4]float64
	for i := 0; i < n && i < 4; i++ {
		c[i] = fget(kF32, regs[int(slot)+i])
	}
	return c
}

func (t *thread) readCoordI(regs []uint64, slot int32, n int) [4]int {
	var c [4]int
	for i := 0; i < n && i < 4; i++ {
		c[i] = int(int32(regs[int(slot)+i]))
	}
	return c
}

// putTexel writes a decoded texel as the four lanes of a result of kind rk.
func putTexel(regs []uint64, dst int, rk kind, cls driver.FormatClass, tx texel.Texel) {
	for c := 0; c < 4; c++ {
		switch {
		case rk.isFloat() && cls == driver.ClassFloat:
			regs[dst+c] = fset(rk, tx.F[c])
		case rk.isFloat():
			if cls == driver.ClassSint {
				regs[dst+c] = fset(rk, float64(int32(tx.I[c])))
			} else {
				regs[dst+c] = fset(rk, float64(tx.I[c]))
			}
		case cls == driver.ClassFloat:
			regs[dst+c] = uint64(uint32(int64(tx.F[c]))) & rk.mask()
		default:
			regs[dst+c] = uint64(tx.I[c]) & rk.mask()
		}
	}
}

func getTexel(regs []uint64, slot int, vk kind) texel.Texel {
	var tx texel.Texel
	for c := 0; c < 4; c++ {
		v := regs[slot+c]
		if vk.isFloat() {
			tx.F[c] = fget(vk, v)
			tx.I[c] = uint32(int64(tx.F[c]))
		} else {
			tx.I[c] = uint32(v)
			if vk.isSigned() {
				tx.F[c] = float64(int32(v))
			} else {
				tx.F[c] = float64(uint32(v))
			}
		}
	}
	return tx
}

func (t *thread) tex(g *group, in *inst, regs []uint64) {
	ti := in.tex
	dst := int(in.dst)
	a := in.list
	vi := resIndex(regs[a[0]], len(g.views))
	var v *texel.View
	if vi >= 0 {
		v = g.views[vi]
	}
	zero := func() { clear(regs[dst : dst+int(in.n)]) }
	var s *texel.Sampler
	if len(a) > 1 && ti.op != ir.OpTexLoad && ti.op != ir.OpTexStore && ti.op != ir.OpTexAtomic && ti.op != ir.OpTexAtomicCompEx && ti.op != ir.OpTexQuerySize {
		if si := resIndex(regs[a[1]], len(g.smps)); si >= 0 {
			s = g.smps[si]
		}
	}
	fcls := driver.ClassFloat
	if v != nil {
		fcls = v.Img.Format.Class()
	}
	switch ti.op {
	case ir.OpTexQueryLevels:
		if v == nil {
			zero()
			return
		}
		regs[dst] = uint64(v.MipCount)
		return
	case ir.OpTexQuerySamples:
		if v == nil {
			zero()
			return
		}
		regs[dst] = uint64(v.Img.Samples)
		return
	case ir.OpTexQuerySize:
		if v == nil {
			zero()
			return
		}
		mip := 0
		if len(a) > 1 {
			mip = int(int32(regs[a[1]]))
		}
		mip = min(max(mip, 0), v.MipCount-1)
		w, h, d, layers := v.Size(mip)
		var out [4]int
		k := 0
		out[k] = w
		k++
		if ti.dims >= 2 || ti.cube {
			out[k] = h
			k++
		}
		if ti.dims == 3 && !ti.cube {
			out[k] = d
			k++
		}
		if ti.im.Arrayed {
			out[k] = layers
			k++
		}
		for i := 0; i < k && i < int(in.n); i++ {
			regs[dst+i] = uint64(uint32(out[i]))
		}
		return
	}
	if v == nil {
		zero()
		return
	}
	switch ti.op {
	case ir.OpTexLoad:
		c := t.readCoordI(regs, a[1], ti.coordN)
		for i := 0; i < ti.dims && i < len(ti.imm); i++ {
			c[i] += int(ti.imm[i])
		}
		x, y, z, layer := c[0], 0, 0, 0
		if ti.dims >= 2 {
			y = c[1]
		}
		if ti.dims == 3 {
			z = c[2]
		}
		if ti.im.Arrayed {
			layer = c[ti.dims]
		}
		if ti.cube {
			// A cube is loaded as an array of six 2-D faces.
			layer, z = z, 0
			if ti.im.Arrayed {
				layer = c[2] + 6*c[3]
			}
		}
		lvl, smp := 0, 0
		if len(a) > 2 {
			if ti.im.MS {
				smp = int(int32(regs[a[2]]))
			} else {
				lvl = int(int32(regs[a[2]]))
			}
		}
		putTexel(regs, dst, ti.res, fcls, v.Load(x, y, z, layer, lvl, smp))
		return
	case ir.OpTexStore:
		c := t.readCoordI(regs, a[1], ti.coordN)
		x, y, z, layer := c[0], 0, 0, 0
		if ti.dims >= 2 {
			y = c[1]
		}
		if ti.dims == 3 {
			z = c[2]
		}
		if ti.im.Arrayed {
			layer = c[ti.dims]
		}
		v.Store(x, y, z, layer, getTexel(regs, int(a[2]), ti.elem))
		return
	case ir.OpTexAtomic, ir.OpTexAtomicCompEx:
		c := t.readCoordI(regs, a[1], ti.coordN)
		x, y, z, layer := c[0], 0, 0, 0
		if ti.dims >= 2 {
			y = c[1]
		}
		if ti.dims == 3 {
			z = c[2]
		}
		if ti.im.Arrayed {
			layer = c[ti.dims]
		}
		k := ti.elem
		var f func(old uint32) uint32
		if ti.op == ir.OpTexAtomic {
			val := regs[a[2]]
			f = func(old uint32) uint32 { return uint32(atomicApply(ti.atomic, k, uint64(old), val)) }
		} else {
			cmp, val := uint32(regs[a[2]]), uint32(regs[a[3]])
			f = func(old uint32) uint32 {
				if old == cmp {
					return val
				}
				return old
			}
		}
		regs[dst] = uint64(v.AtomicApply(x, y, z, layer, f))
		return
	}
	if s == nil {
		zero()
		return
	}
	// Sampling operations: a float coordinate, then the operation's own operands.
	cf := t.readCoordF(regs, a[2], ti.coordN)
	r := ti.request(cf)
	switch ti.op {
	case ir.OpTexSampleLevel:
		lod := fget(kF32, regs[a[3]])
		putTexel(regs, dst, ti.res, fcls, v.SampleLevel(s, r, lod))
	case ir.OpTexSampleGrad:
		dx := t.readCoordF(regs, a[3], ti.dims)
		dy := t.readCoordF(regs, a[4], ti.dims)
		putTexel(regs, dst, ti.res, fcls, v.SampleGrad(s, r, [3]float64{dx[0], dx[1], dx[2]}, [3]float64{dy[0], dy[1], dy[2]}))
	case ir.OpTexSampleCmpLvl0:
		r.Compare, r.Ref = true, fget(kF32, regs[a[3]])
		tx := v.SampleLevel(s, r, 0)
		regs[dst] = fset(ti.res, tx.F[0])
	case ir.OpTexGather:
		comp := 0
		if len(ti.imm) > 0 {
			comp = int(ti.imm[0])
		}
		out := v.Gather(s, r, comp)
		if v.Img.Format.IsInteger() {
			for c := 0; c < 4; c++ {
				regs[dst+c] = uint64(uint32(out[c])) & ti.res.mask()
			}
		} else {
			for c := 0; c < 4; c++ {
				regs[dst+c] = fset(ti.res, out[c])
			}
		}
	case ir.OpTexGatherCmp:
		r.Compare, r.Ref = true, fget(kF32, regs[a[3]])
		out := v.Gather(s, r, 0)
		for c := 0; c < 4; c++ {
			regs[dst+c] = fset(ti.res, out[c])
		}
	default:
		zero()
	}
}

// request builds the sampling request for the coordinate cf (layer included) of a texture instruction.
func (ti *texInfo) request(cf [4]float64) texel.Request {
	r := texel.Request{}
	switch {
	case ti.cube:
		r.Coord = [3]float64{cf[0], cf[1], cf[2]}
		if ti.im.Arrayed {
			r.Layer = cf[3]
		}
	default:
		for i := 0; i < ti.dims; i++ {
			r.Coord[i] = cf[i]
		}
		if ti.im.Arrayed {
			r.Layer = cf[ti.dims]
		}
	}
	offStart := 0
	switch ti.op {
	case ir.OpTexGather, ir.OpTexGatherCmp:
		offStart = 1
	}
	for i := 0; i < 3 && offStart+i < len(ti.imm); i++ {
		r.Offset[i] = int(ti.imm[offStart+i])
	}
	return r
}
