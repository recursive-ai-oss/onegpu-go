package cpu

import (
	"fmt"
	"math"
	"runtime"
	"sort"
	"strings"
	"sync"

	"recursiveai.org/go/oneshader/ir"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
	"recursiveai.org/go/onegpu/internal/texel"
)

var _ driver.GraphicsDevice = (*device)(nil)

const (
	maxTargets = 8
	tileSize   = 64
)

type outInfo struct {
	off, n int
	kind   irexec.IOKind
	ok     bool
}

// varying carries one vertex shader output to the pixel shader input of the same location.
type varying struct {
	vsOff, psOff, n int
	flat, noPersp   bool
}

// vsInput feeds one vertex shader input from a vertex buffer attribute.
type vsInput struct {
	off, n   int
	kind     irexec.IOKind
	slot     int // vertex buffer slot
	offset   uint64
	instance bool
	size     int
	nc       int // components the format has
	class    irexec.IOKind
	decode   func(b []byte) [4]uint64
	missing  bool // no attribute at the input's location: reads zero
}

type graphicsPipeline struct {
	desc   driver.GraphicsPipelineDesc
	layout *pipelineLayout
	vs, ps *irexec.Stage

	vsIn                                             []vsInput
	vertexIndex, instanceIndex, baseVertex, baseInst int
	posOff, sizeOff                                  int
	vary                                             []varying
	fragCoord, frontFacing, sampleID, primID         int
	colorOut                                         [maxTargets]outInfo
	depthOut                                         int
	perSample                                        bool
}

func (*graphicsPipeline) Close() error { return nil }

func (d *device) CreateGraphicsPipeline(desc driver.GraphicsPipelineDesc) (driver.GraphicsPipeline, error) {
	lay := desc.Layout.(*pipelineLayout)
	pl := &graphicsPipeline{desc: desc, layout: lay, vertexIndex: -1, instanceIndex: -1, baseVertex: -1, baseInst: -1, posOff: -1, sizeOff: -1,
		fragCoord: -1, frontFacing: -1, sampleID: -1, primID: -1, depthOut: -1}
	if len(desc.Colors) > maxTargets {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityColorTargets, Detail: "expected " + fmt.Sprint(len(desc.Colors)) + "; actual " + fmt.Sprint(maxTargets)}
	}
	compile := func(sc driver.ShaderCode, stage ir.Stage) (*irexec.Stage, error) {
		code := sc.Code[driver.CodeIR]
		if len(code) == 0 {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected an IR blob; actual none"}
		}
		mod, err := ir.DecodeWith(code, irLimits)
		if err != nil {
			return nil, &driver.InvalidError{Arg: "shader", Msg: err.Error()}
		}
		entry := sc.Function[driver.CodeIR]
		if entry == "" {
			entry = sc.Entry
		}
		st, err := irexec.CompileStage(mod, entry, stage, irexec.Limits{})
		if err != nil {
			if what := irexec.Unsupported(err); what != "" {
				return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderOperation, Detail: "expected " + what + "; actual the CPU backend does not run it"}
			}
			return nil, &driver.InvalidError{Arg: "shader", Msg: err.Error()}
		}
		for _, r := range st.Resources() {
			found := false
			for _, b := range lay.bindings {
				if b.Set == r.Set && b.Binding == r.Binding {
					found = b.Count >= r.Count && bindingMatches(b.Kind, r)
				}
			}
			if !found {
				return nil, &driver.InvalidError{Arg: "layout", Msg: fmt.Sprintf("has no matching binding at set %d binding %d for %s", r.Set, r.Binding, r.Name)}
			}
		}
		return st, nil
	}
	var err error
	if pl.vs, err = compile(desc.Vertex, ir.StageVertex); err != nil {
		return nil, err
	}
	if desc.HasPixel {
		if pl.ps, err = compile(desc.Pixel, ir.StageFragment); err != nil {
			return nil, err
		}
	}
	// Vertex outputs.
	vsOut := map[int]irexec.IO{}
	for _, o := range pl.vs.Outputs() {
		switch {
		case o.BuiltIn == ir.BuiltInPosition:
			pl.posOff = o.Off
		case o.BuiltIn == ir.BuiltInPointSize:
			pl.sizeOff = o.Off
		case o.Location >= 0:
			// Two outputs at one location cannot come from a valid shader; the first in module order is the one
			// a pixel input reads (a point size the front end left unmarked would otherwise shadow the colour).
			if _, dup := vsOut[o.Location*4+o.Component]; !dup {
				vsOut[o.Location*4+o.Component] = o
			}
		}
	}
	if pl.posOff < 0 {
		return nil, &driver.InvalidError{Arg: "shader", Msg: "the vertex shader writes no position (SV_Position)"}
	}
	// Vertex inputs.
	for _, in := range pl.vs.Inputs() {
		switch in.BuiltIn {
		case ir.BuiltInVertexIndex:
			pl.vertexIndex = in.Off
			continue
		case ir.BuiltInInstanceIndex:
			pl.instanceIndex = in.Off
			continue
		case ir.BuiltInBaseVertex:
			pl.baseVertex = in.Off
			continue
		case ir.BuiltInBaseInstance:
			pl.baseInst = in.Off
			continue
		}
		if in.Location < 0 {
			continue
		}
		vi := vsInput{off: in.Off, n: in.N, kind: in.Kind, missing: true}
		for slot, vb := range desc.VertexBuffers {
			for _, a := range vb.Attributes {
				if int(a.Location) != in.Location {
					continue
				}
				f, ok := vertexFormat(a.Format)
				if !ok {
					return nil, &driver.InvalidError{Arg: "vertexBuffers", Msg: "unknown vertex format " + a.Format}
				}
				vi.missing, vi.slot, vi.offset, vi.instance = false, slot, uint64(a.Offset), vb.Step == driver.StepModeInstance
				vi.size, vi.nc, vi.class, vi.decode = f.size, f.n, f.class, f.decode
			}
		}
		pl.vsIn = append(pl.vsIn, vi)
	}
	// Pixel inputs and outputs.
	if pl.ps != nil {
		for _, in := range pl.ps.Inputs() {
			switch in.BuiltIn {
			case ir.BuiltInFragCoord:
				pl.fragCoord = in.Off
				continue
			case ir.BuiltInFrontFacing:
				pl.frontFacing = in.Off
				continue
			case ir.BuiltInSampleID:
				pl.sampleID, pl.perSample = in.Off, true
				continue
			case ir.BuiltInPrimitiveID:
				pl.primID = in.Off
				continue
			}
			if in.Location < 0 {
				continue
			}
			if in.SampleRate {
				pl.perSample = true
			}
			if o, ok := vsOut[in.Location*4+in.Component]; ok {
				pl.vary = append(pl.vary, varying{vsOff: o.Off, psOff: in.Off, n: min(in.N, o.N), flat: in.Flat || in.Kind != irexec.IOFloat, noPersp: in.NoPerspective})
			}
		}
		for _, o := range pl.ps.Outputs() {
			switch {
			case o.BuiltIn == ir.BuiltInFragDepth:
				pl.depthOut = o.Off
			// Vulkan 1.3, Fragment Output Interface: "If an output variable is declared, but there is no color
			// attachment at that Location, any values written to it are discarded."
			case o.Location >= 0 && o.Location < len(desc.Colors):
				pl.colorOut[o.Location] = outInfo{off: o.Off, n: o.N, kind: o.Kind, ok: true}
			}
		}
	}
	return pl, nil
}

// vertexFormatInfo describes how a vertex format's bytes become the (up to four) components a shader input reads.
type vertexFormatInfo struct {
	size, n int
	class   irexec.IOKind
	decode  func(b []byte) [4]uint64
}

func le16(b []byte) uint16 { return uint16(b[0]) | uint16(b[1])<<8 }
func le32(b []byte) uint32 {
	return uint32(b[0]) | uint32(b[1])<<8 | uint32(b[2])<<16 | uint32(b[3])<<24
}

func f16ToF32(h uint16) float32 {
	s := uint32(h>>15) << 31
	e := uint32(h>>10) & 31
	m := uint32(h) & 1023
	switch {
	case e == 0 && m == 0:
		return math.Float32frombits(s)
	case e == 0:
		// subnormal: normalise
		f := float32(m) / 1024 / 16384
		if s != 0 {
			f = -f
		}
		return f
	case e == 31:
		return math.Float32frombits(s | 0x7f800000 | m<<13)
	}
	return math.Float32frombits(s | (e+112)<<23 | m<<13)
}

// vertexFormat returns the decoder of a vertex format named as oneshader's reflection spells it (WebGPU's names).
func vertexFormat(name string) (vertexFormatInfo, bool) {
	type conv func(b []byte, i int) uint64
	f32 := func(v float32) uint64 { return irexec.F32(v) }
	mk := func(size, n int, class irexec.IOKind, c conv) (vertexFormatInfo, bool) {
		return vertexFormatInfo{size: size, n: n, class: class, decode: func(b []byte) [4]uint64 {
			var v [4]uint64
			for i := 0; i < n; i++ {
				v[i] = c(b, i)
			}
			return v
		}}, true
	}
	unorm := func(x, max float64) uint64 { return f32(float32(x / max)) }
	snorm := func(x, max float64) uint64 { return f32(float32(math.Max(x/max, -1))) }
	switch name {
	case "float32", "float32x2", "float32x3", "float32x4":
		n := int(name[len(name)-1]-'0') % 10
		if name == "float32" {
			n = 1
		}
		return mk(4*n, n, irexec.IOFloat, func(b []byte, i int) uint64 { return uint64(le32(b[4*i:])) })
	case "sint32", "sint32x2", "sint32x3", "sint32x4", "uint32", "uint32x2", "uint32x3", "uint32x4":
		n := int(name[len(name)-1] - '0')
		if n > 4 {
			n = 1
		}
		cl := irexec.IOUint
		if name[0] == 's' {
			cl = irexec.IOSint
		}
		return mk(4*n, n, cl, func(b []byte, i int) uint64 { return uint64(le32(b[4*i:])) })
	case "float16x2", "float16x4":
		n := int(name[len(name)-1] - '0')
		return mk(2*n, n, irexec.IOFloat, func(b []byte, i int) uint64 { return f32(f16ToF32(le16(b[2*i:]))) })
	case "unorm8x4":
		return mk(4, 4, irexec.IOFloat, func(b []byte, i int) uint64 { return unorm(float64(b[i]), 255) })
	case "snorm8x4":
		return mk(4, 4, irexec.IOFloat, func(b []byte, i int) uint64 { return snorm(float64(int8(b[i])), 127) })
	case "uint8x4":
		return mk(4, 4, irexec.IOUint, func(b []byte, i int) uint64 { return uint64(b[i]) })
	case "sint8x4":
		return mk(4, 4, irexec.IOSint, func(b []byte, i int) uint64 { return uint64(uint32(int32(int8(b[i])))) })
	case "unorm16x2", "unorm16x4":
		n := int(name[len(name)-1] - '0')
		return mk(2*n, n, irexec.IOFloat, func(b []byte, i int) uint64 { return unorm(float64(le16(b[2*i:])), 65535) })
	case "snorm16x2", "snorm16x4":
		n := int(name[len(name)-1] - '0')
		return mk(2*n, n, irexec.IOFloat, func(b []byte, i int) uint64 { return snorm(float64(int16(le16(b[2*i:]))), 32767) })
	case "uint16x2", "uint16x4":
		n := int(name[len(name)-1] - '0')
		return mk(2*n, n, irexec.IOUint, func(b []byte, i int) uint64 { return uint64(le16(b[2*i:])) })
	case "sint16x2", "sint16x4":
		n := int(name[len(name)-1] - '0')
		return mk(2*n, n, irexec.IOSint, func(b []byte, i int) uint64 { return uint64(uint32(int32(int16(le16(b[2*i:]))))) })
	}
	return vertexFormatInfo{}, false
}

// drawState is the state shared by the workers of one draw; the first failure is kept.
type drawState struct {
	mu  sync.Mutex
	err error
}

func (s *drawSetup) fail(err error) {
	s.mu.Lock()
	if s.err == nil {
		s.err = err
	}
	s.mu.Unlock()
}

func (s *drawSetup) failed() bool {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.err != nil
}

// runRender executes a render pass: load operations, the draws in order, resolves. d.mu is held.
func (d *device) runRender(rs *runState, rp driver.RenderPass) error {
	ps := &passState{stop: &rs.flag, w: int(rp.Width), h: int(rp.Height), samples: int(max(rp.Samples, 1)), vertexBudget: maxPassVertices}
	if _, ok := sampleLocations[ps.samples]; !ok {
		return fmt.Errorf("%w: %d samples", driver.ErrCommandFailed, ps.samples)
	}
	for _, c := range rp.Colors {
		img := c.View.Texture.(*texture).img
		ps.colors = append(ps.colors, colorTarget{img: img, mip: int(c.View.BaseMip), layer: int(c.View.BaseLayer), format: img.Format,
			fixed: !img.Format.IsInteger() && fixedPoint(img.Format)})
	}
	if rp.Depth != nil {
		img := rp.Depth.View.Texture.(*texture).img
		ps.depth = &depthTarget{img: img, mip: int(rp.Depth.View.BaseMip), layer: int(rp.Depth.View.BaseLayer), format: img.Format, stencil: img.Format.HasStencil()}
	}
	for i, c := range rp.Colors {
		if c.Load == driver.LoadClear {
			ct := &ps.colors[i]
			w, h, _ := ct.img.Level(ct.mip)
			var t texel.Texel
			if ct.format.IsInteger() {
				for k := 0; k < 4; k++ {
					t.I[k] = uint32(int64(c.Clear[k]))
				}
			} else {
				t.F = c.Clear
			}
			for s := 0; s < ct.img.Samples; s++ {
				for y := 0; y < h; y++ {
					for x := 0; x < w; x++ {
						ct.img.Put(ct.mip, ct.layer, x, y, 0, s, t)
					}
				}
			}
		}
	}
	if rp.Depth != nil {
		dt, da := ps.depth, rp.Depth
		w, h, _ := dt.img.Level(dt.mip)
		for s := 0; s < dt.img.Samples; s++ {
			for y := 0; y < h; y++ {
				for x := 0; x < w; x++ {
					if da.DepthLoad == driver.LoadClear {
						dt.img.Put(dt.mip, dt.layer, x, y, 0, s, texel.Texel{F: [4]float64{math.Min(math.Max(float64(da.ClearDepth), 0), 1)}})
					}
					if dt.stencil && da.StencilLoad == driver.LoadClear {
						dt.img.Raw(dt.mip, dt.layer, x, y, 0, s)[4] = byte(da.ClearStencil)
					}
				}
			}
		}
	}
	for i := range rp.Draws {
		if err := d.drawOne(ps, &rp.Draws[i]); err != nil {
			return fmt.Errorf("%w: %w", driver.ErrCommandFailed, err)
		}
	}
	for i, c := range rp.Colors {
		if c.Resolve != nil {
			resolve(&ps.colors[i], c.Resolve)
		}
	}
	return nil
}

func fixedPoint(f driver.Format) bool {
	switch f {
	case driver.FormatR8Unorm, driver.FormatRg8Unorm, driver.FormatRgba8Unorm, driver.FormatRgba8UnormSrgb, driver.FormatBgra8Unorm, driver.FormatBgra8UnormSrgb, driver.FormatRgb10A2Unorm:
		return true
	}
	return false
}

// resolve averages the samples of src into the single-sampled view dst (Vulkan 1.3, Resolve Operations: the mean of the
// samples, rounded to the format; integer formats take the first sample).
func resolve(src *colorTarget, dst *driver.TextureView) {
	di := dst.Texture.(*texture).img
	w, h, _ := src.img.Level(src.mip)
	n := src.img.Samples
	for y := 0; y < h; y++ {
		for x := 0; x < w; x++ {
			t := src.img.Texel(src.mip, src.layer, x, y, 0, 0)
			if !src.format.IsInteger() {
				for s := 1; s < n; s++ {
					u := src.img.Texel(src.mip, src.layer, x, y, 0, s)
					for c := 0; c < 4; c++ {
						t.F[c] += u.F[c]
					}
				}
				for c := 0; c < 4; c++ {
					t.F[c] /= float64(n)
				}
			}
			di.Put(int(dst.BaseMip), int(dst.BaseLayer), x, y, 0, 0, t)
		}
	}
}

// drawOne runs one draw: vertex shading, primitive setup, binning and fragment processing, once per instance.
func (d *device) drawOne(pass *passState, dr *driver.Draw) error {
	pl := dr.Pipeline.(*graphicsPipeline)
	jt := buildTables(pl.layout, dr.Groups)
	if pl.ps != nil {
		if err := jt.checkImages(pl.ps.Resources()); err != nil {
			return err
		}
	}
	if err := jt.checkImages(pl.vs.Resources()); err != nil {
		return err
	}
	job := jt.job([3]uint32{1, 1, 1}, dr.Push, pass.stop)

	// Counts and indices of the draw.
	count, instances, first, firstInst, baseVertex := dr.Count, dr.Instances, dr.First, dr.FirstInstance, dr.BaseVertex
	indexed := dr.Kind == driver.DrawIndexed || dr.Kind == driver.DrawIndexedIndirect
	if dr.Kind == driver.DrawIndirect || dr.Kind == driver.DrawIndexedIndirect {
		return d.drawIndirect(pass, dr, pl, job)
	}
	return d.drawDirect(pass, dr, pl, job, indexed, count, instances, first, firstInst, baseVertex)
}

func (d *device) drawIndirect(pass *passState, dr *driver.Draw, pl *graphicsPipeline, job *irexec.Job) error {
	b := dr.Indirect.(*buffer)
	size := uint64(driver.DrawIndirectArgsSize)
	indexed := dr.Kind == driver.DrawIndexedIndirect
	if indexed {
		size = driver.DrawIndexedIndirectArgsSize
	}
	stride := uint64(dr.Stride)
	if stride == 0 {
		stride = size
	}
	for i := uint32(0); i < dr.DrawCount; i++ {
		off := dr.IndirectOffset + uint64(i)*stride
		if off+size > b.size {
			return nil
		}
		var rec [20]byte
		getBytes(b.words, off, rec[:size])
		w := func(k int) uint32 { return le32(rec[4*k:]) }
		var err error
		if indexed {
			err = d.drawDirect(pass, dr, pl, job, true, w(0), w(1), w(2), w(4), int32(w(3)))
		} else {
			err = d.drawDirect(pass, dr, pl, job, false, w(0), w(1), w(2), w(3), 0)
		}
		if err != nil {
			return err
		}
	}
	return nil
}

// maxDrawVertices bounds the vertices (or indices) of one draw instance. The backend shades every vertex of an instance into
// memory before it assembles primitives, so a count read from an indirect buffer, which the root cannot check, would
// otherwise ask for gigabytes. A draw over the bound ends the submission with a command failure.
const maxDrawVertices = 1 << 20

// maxPassVertices bounds the vertex shader invocations of a whole render pass (vertices times instances over all its draws, indirect
// draws included). Counts and instance numbers read from an indirect buffer are unchecked, and the time of a draw grows with their product.
const maxPassVertices = 1 << 22

func (d *device) drawDirect(pass *passState, dr *driver.Draw, pl *graphicsPipeline, job *irexec.Job, indexed bool, count, instances, first, firstInst uint32, baseVertex int32) error {
	if count == 0 || instances == 0 {
		return nil
	}
	if count > maxDrawVertices {
		return fmt.Errorf("a draw of %d vertices is over the CPU backend's limit of %d", count, maxDrawVertices)
	}
	n := uint64(count) * uint64(instances)
	if n > pass.vertexBudget {
		return fmt.Errorf("the pass shades more than the CPU backend's limit of %d vertices", maxPassVertices)
	}
	pass.vertexBudget -= n
	// Viewport and scissor limit the pixels a draw may touch.
	vp := dr.Viewport
	setup := &drawSetup{
		xf:       viewportXf{x: float64(vp.X), y: float64(vp.Y), w: float64(vp.Width), h: float64(vp.Height), zmin: float64(vp.MinDepth), zmax: float64(vp.MaxDepth), clampDepth: pl.desc.DepthClamp},
		cull:     pl.desc.Cull,
		frontCCW: pl.desc.Front == driver.FrontCCW,
		polygon:  pl.desc.Polygon,
		bias:     pl.desc.Bias,
	}
	if pl.desc.Depth != nil {
		setup.depthFormat = pl.desc.Depth.Format
	}
	setup.clipX0 = int32(max(math.Floor(float64(vp.X)), float64(dr.Scissor.X), 0))
	setup.clipY0 = int32(max(math.Floor(float64(vp.Y)), float64(dr.Scissor.Y), 0))
	setup.clipX1 = int32(min(math.Ceil(float64(vp.X)+float64(vp.Width)), float64(dr.Scissor.X)+float64(dr.Scissor.Width), float64(pass.w)))
	setup.clipY1 = int32(min(math.Ceil(float64(vp.Y)+float64(vp.Height)), float64(dr.Scissor.Y)+float64(dr.Scissor.Height), float64(pass.h)))
	if setup.clipX0 >= setup.clipX1 || setup.clipY0 >= setup.clipY1 {
		return nil
	}

	// The vertex stream of one instance.
	var idxVals []uint32
	if indexed {
		ib := dr.Index
		if ib == nil {
			return fmt.Errorf("an indexed draw without an index buffer")
		}
		sz := uint64(2)
		if ib.Format == driver.IndexUint32 {
			sz = 4
		}
		buf := ib.Buffer.(*buffer)
		idxVals = make([]uint32, 0, count)
		for i := uint32(0); i < count; i++ {
			off := ib.Offset + (uint64(first)+uint64(i))*sz
			if (uint64(first)+uint64(i)+1)*sz > ib.Size || off+sz > buf.size {
				idxVals = append(idxVals, 0xffffffff-1) // out of range reads as an index no vertex has
				continue
			}
			var raw [4]byte
			getBytes(buf.words, off, raw[:sz])
			if sz == 2 {
				idxVals = append(idxVals, uint32(le16(raw[:])))
			} else {
				idxVals = append(idxVals, le32(raw[:]))
			}
		}
	}
	restart := uint32(0)
	if indexed && pl.desc.PrimitiveRestart {
		restart = 0xffff
		if dr.Index.Format == driver.IndexUint32 {
			restart = 0xffffffff
		}
	}
	_ = restart
	for inst := uint32(0); inst < instances; inst++ {
		instIndex := firstInst + inst
		if err := d.drawInstance(pass, dr, pl, job, setup, indexed, idxVals, count, first, baseVertex, instIndex, restart); err != nil {
			return err
		}
		if setup.failed() {
			return setup.err
		}
	}
	return nil
}

// drawInstance shades the vertices of one instance, assembles primitives and rasterizes them.
func (d *device) drawInstance(pass *passState, dr *driver.Draw, pl *graphicsPipeline, job *irexec.Job, setup *drawSetup, indexed bool, idx []uint32,
	count, first uint32, baseVertex int32, instIndex uint32, restart uint32) error {
	n := int(count)
	setup.verts = make([]vertex, n)
	omemN := 0
	for _, o := range pl.vs.Outputs() {
		omemN = max(omemN, o.Off+o.N)
	}
	pool := make([]uint64, n*omemN)
	for i := range setup.verts {
		setup.verts[i].out = pool[i*omemN : (i+1)*omemN : (i+1)*omemN]
	}
	// Vertex shading in chunks.
	workers := min(runtime.GOMAXPROCS(0), (n+255)/256)
	var wg sync.WaitGroup
	var next int
	var mu sync.Mutex
	chunk := 256
	shadeWorker := func() {
		defer wg.Done()
		inv := pl.vs.NewInvoker(job)
		for {
			mu.Lock()
			lo := next
			next += chunk
			mu.Unlock()
			if lo >= n {
				return
			}
			if pass.stop.Load() {
				setup.fail(irexec.ErrStopped)
				return
			}
			for i := lo; i < min(lo+chunk, n); i++ {
				var vindex int64
				if indexed {
					vindex = int64(idx[i]) + int64(baseVertex)
				} else {
					vindex = int64(first) + int64(i)
				}
				if err := d.shadeVertex(pl, dr, inv, &setup.verts[i], vindex, instIndex, first, baseVertex, dr.FirstInstance); err != nil {
					setup.fail(err)
					return
				}
			}
		}
	}
	if workers <= 1 {
		wg.Add(1)
		shadeWorker()
	} else {
		for i := 0; i < workers; i++ {
			wg.Add(1)
			go shadeWorker()
		}
		wg.Wait()
	}
	if setup.failed() {
		return setup.err
	}
	// Primitive assembly (Vulkan 20.1 Primitive Topologies); the first vertex of a primitive provokes flat attributes.
	setup.prims = setup.prims[:0]
	var pid uint32
	isRestart := func(i int) bool { return indexed && restart != 0 && idx[i] == restart }
	switch pl.desc.Topology {
	case driver.PrimitiveTriangleList:
		for i := 0; i+2 < n; i += 3 {
			setup.triangle(int32(i), int32(i+1), int32(i+2), pid)
			pid++
		}
	case driver.PrimitiveTriangleStrip:
		start := 0
		for start < n {
			// A strip runs until the next restart index.
			end := start
			for end < n && !isRestart(end) {
				end++
			}
			for k := 0; k+2 < end-start; k++ {
				a, b, c := start+k, start+k+1, start+k+2
				if k%2 == 1 {
					a, b = b, a
				}
				setup.triangle(int32(a), int32(b), int32(c), pid)
				pid++
			}
			start = end + 1
		}
	case driver.PrimitiveLineList:
		for i := 0; i+1 < n; i += 2 {
			setup.line(int32(i), int32(i+1), pid, int32(i), true)
			pid++
		}
	case driver.PrimitiveLineStrip:
		start := 0
		for start < n {
			end := start
			for end < n && !isRestart(end) {
				end++
			}
			for k := 0; k+1 < end-start; k++ {
				setup.line(int32(start+k), int32(start+k+1), pid, int32(start+k), true)
				pid++
			}
			start = end + 1
		}
	case driver.PrimitivePointList:
		for i := 0; i < n; i++ {
			if isRestart(i) {
				continue
			}
			setup.point(int32(i), pid, int32(i), true)
			pid++
		}
	}
	if len(setup.prims) == 0 {
		return nil
	}
	return d.rasterize(pass, dr, pl, job, setup)
}

// shadeVertex fetches the vertex's attributes, runs the vertex shader and keeps its outputs.
func (d *device) shadeVertex(pl *graphicsPipeline, dr *driver.Draw, inv *irexec.Invoker, v *vertex, vindex int64, instIndex, first uint32, baseVertex int32, firstInst uint32) error {
	in := inv.In(0)
	if pl.vertexIndex >= 0 {
		in[pl.vertexIndex] = uint64(uint32(vindex))
	}
	if pl.instanceIndex >= 0 {
		in[pl.instanceIndex] = uint64(instIndex)
	}
	if pl.baseVertex >= 0 {
		in[pl.baseVertex] = uint64(uint32(baseVertex))
	}
	if pl.baseInst >= 0 {
		in[pl.baseInst] = uint64(firstInst)
	}
	for i := range pl.vsIn {
		a := &pl.vsIn[i]
		var comp [4]uint64
		one := uint64(1)
		if a.kind == irexec.IOFloat {
			one = irexec.F32(1)
		}
		comp = [4]uint64{0, 0, 0, one}
		if !a.missing && a.slot < len(dr.VertexBuffers) {
			vb := pl.desc.VertexBuffers[a.slot]
			bind := dr.VertexBuffers[a.slot]
			idx := vindex
			if a.instance {
				idx = int64(instIndex)
			}
			if idx >= 0 {
				off := uint64(idx)*uint64(vb.Stride) + a.offset
				if off+uint64(a.size) <= bind.Size && bind.Buffer != nil {
					var raw [16]byte
					getBytes(bind.Buffer.(*buffer).words, bind.Offset+off, raw[:a.size])
					dec := a.decode(raw[:a.size])
					for c := 0; c < a.nc; c++ {
						comp[c] = dec[c]
					}
					// A float input reading an integer format (or the reverse) converts the value.
					if a.class != a.kind && !(a.class != irexec.IOFloat && a.kind != irexec.IOFloat) {
						for c := 0; c < a.nc; c++ {
							comp[c] = convertComp(comp[c], a.class, a.kind)
						}
					}
				}
			}
		}
		for c := 0; c < a.n && c < 4; c++ {
			in[a.off+c] = comp[c]
		}
	}
	if err := inv.Run(1); err != nil {
		return err
	}
	out := inv.Out(0)
	copy(v.out, out)
	for k := 0; k < 4; k++ {
		v.clip[k] = float64(irexec.ToF32(out[pl.posOff+k]))
	}
	v.size = 1
	if pl.sizeOff >= 0 {
		v.size = float64(irexec.ToF32(out[pl.sizeOff]))
	}
	return nil
}

func convertComp(v uint64, from, to irexec.IOKind) uint64 {
	var f float64
	switch from {
	case irexec.IOFloat:
		f = float64(irexec.ToF32(v))
	case irexec.IOSint:
		f = float64(int32(v))
	default:
		f = float64(uint32(v))
	}
	switch to {
	case irexec.IOFloat:
		return irexec.F32(float32(f))
	case irexec.IOSint:
		return uint64(uint32(int32(f)))
	}
	return uint64(uint32(f))
}

// rasterize bins the primitives into tiles and shades each tile on its own goroutine; within a tile primitives run in
// submission order, so the result does not depend on scheduling.
func (d *device) rasterize(pass *passState, dr *driver.Draw, pl *graphicsPipeline, job *irexec.Job, setup *drawSetup) error {
	x0, y0, x1, y1 := setup.clipX0, setup.clipY0, setup.clipX1, setup.clipY1
	tx0, ty0 := int(x0)/tileSize, int(y0)/tileSize
	tx1, ty1 := (int(x1)+tileSize-1)/tileSize, (int(y1)+tileSize-1)/tileSize
	nx := tx1 - tx0
	bins := make([][]int32, nx*(ty1-ty0))
	for i := range setup.prims {
		p := &setup.prims[i]
		bx0, by0, bx1, by1 := max(int(p.x0), int(x0)), max(int(p.y0), int(y0)), min(int(p.x1), int(x1)), min(int(p.y1), int(y1))
		if bx0 >= bx1 || by0 >= by1 {
			continue
		}
		for ty := by0 / tileSize; ty <= (by1-1)/tileSize; ty++ {
			for tx := bx0 / tileSize; tx <= (bx1-1)/tileSize; tx++ {
				k := (ty-ty0)*nx + (tx - tx0)
				bins[k] = append(bins[k], int32(i))
			}
		}
	}
	var work []int
	for k, b := range bins {
		if len(b) > 0 {
			work = append(work, k)
		}
	}
	sort.Ints(work)
	workers := min(runtime.GOMAXPROCS(0), len(work))
	var next int
	var mu sync.Mutex
	var wg sync.WaitGroup
	run := func() {
		defer wg.Done()
		w := &fragWorker{pipe: pl, pass: pass, setup: setup, spos: sampleLocations[pass.samples],
			stencilRef: dr.StencilRef, x0: x0, y0: y0, x1: x1, y1: y1}
		for c := 0; c < 4; c++ {
			w.blendConst[c] = float64(dr.BlendConstant[c])
		}
		if pl.ps != nil {
			w.inv = pl.ps.NewInvoker(job)
		}
		for {
			mu.Lock()
			i := next
			next++
			mu.Unlock()
			if i >= len(work) || setup.failed() {
				return
			}
			if pass.stop.Load() {
				setup.fail(irexec.ErrStopped)
				return
			}
			k := work[i]
			tx, ty := tx0+k%nx, ty0+k/nx
			for _, pi := range bins[k] {
				w.rasterPrim(&setup.prims[pi], int32(tx*tileSize), int32(ty*tileSize), int32((tx+1)*tileSize), int32((ty+1)*tileSize))
			}
		}
	}
	if workers <= 1 {
		wg.Add(1)
		run()
	} else {
		for i := 0; i < workers; i++ {
			wg.Add(1)
			go run()
		}
		wg.Wait()
	}
	return setup.err
}

var _ = strings.TrimSpace
