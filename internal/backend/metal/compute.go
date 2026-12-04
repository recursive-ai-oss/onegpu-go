//go:build darwin && arm64

package metal

import (
	"bytes"
	"fmt"
	"sort"
	"sync"
	"time"
	"unicode/utf8"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

var (
	_ driver.ComputeDevice = (*mtlDevice)(nil)
	_ driver.TextureDevice = (*mtlDevice)(nil)
)

// mtlMaxSourceBytes bounds the MSL text handed to the compiler: the compiler runs in the process and a larger module is not a shader
// this library's kernels produce.
const mtlMaxSourceBytes = 16 << 20

// MTLLanguageVersion2_4 (MTLLibrary.h: major in the high 16 bits, minor in the low 16).
const mtlLanguage24 = 2<<16 | 4

// MTLLanguageVersion3_1: bfloat and the matrix operations on it need it (Metal Shading Language spec, 2.18 and the
// simdgroup matrix chapter).
const mtlLanguage31 = 3<<16 | 1

// mtlLanguageFor picks the language version a module is compiled with from the requirement line the shader compiler
// writes first ("// OneShader: Metal Shading Language 3.1 or newer"); modules without 3.1 features stay on 2.4.
func mtlLanguageFor(code []byte) uintptr {
	const key = "Metal Shading Language 3.1"
	head := code
	if len(head) > 128 {
		head = head[:128]
	}
	if bytes.Contains(head, []byte(key)) {
		return mtlLanguage31
	}
	return mtlLanguage24
}

// mtlCompiles reports whether the device's compiler accepts the source at the language version: Metal has no feature
// list for its shader language, so a feature counts when a kernel that uses it compiles.
func mtlCompiles(dev objc.ID, src string, lang uintptr) bool {
	ok := false
	objc.Pool(func() {
		s := objc.NewString([]byte(src))
		if s == 0 {
			return
		}
		defer objc.Release(s)
		opts := objc.Msg(objc.Class("MTLCompileOptions"), sNew)
		defer objc.Release(opts)
		objc.Msg(opts, sSetLangVer, lang)
		var nserr objc.ID
		lib := objc.Msg(dev, sNewLibrary, s, opts, uintptr(unsafe.Pointer(&nserr)))
		if lib != 0 {
			objc.Release(lib)
			ok = true
		}
	})
	return ok
}

// ---- layouts ----

type mtlLayout struct {
	d        *mtlDevice
	bindings []driver.Binding
	push     uint32
	sets     uint32
}

// CreatePipelineLayout implements driver.ComputeDevice.
func (d *mtlDevice) CreatePipelineLayout(desc driver.PipelineLayoutDesc) (driver.PipelineLayout, error) {
	if err := d.lostError("CreatePipelineLayout"); err != nil {
		return nil, err
	}
	return &mtlLayout{d: d, bindings: append([]driver.Binding(nil), desc.Bindings...), push: desc.PushSize, sets: desc.SetCount}, nil
}

// Close implements driver.PipelineLayout.
func (l *mtlLayout) Close() error { return nil }

// setBindings returns the bindings of one set in binding order.
func (l *mtlLayout) setBindings(set uint32) []driver.Binding {
	i := sort.Search(len(l.bindings), func(i int) bool { return l.bindings[i].Set >= set })
	j := i
	for j < len(l.bindings) && l.bindings[j].Set == set {
		j++
	}
	return l.bindings[i:j]
}

// ---- pipelines ----

type mtlPipeline struct {
	d       *mtlDevice
	pso     objc.ID
	layout  *mtlLayout
	wg      mtlSize
	slots   map[[2]uint32]uint32 // (set, binding) -> Metal argument index; nil when the shader's reflection gave none
	push    int64                // Metal buffer index of the push-constant block, -1 for none
	reports uint32
}

// CreateComputePipeline implements driver.ComputeDevice: MSL text is compiled with MSL 2.4 (3.1 when the module says so) and precise math, the entry
// function is looked up by name and the pipeline state is made from it. The compiler's refusal text comes back as a
// typed [driver.InvalidError].
func (d *mtlDevice) CreateComputePipeline(desc driver.ComputePipelineDesc) (driver.ComputePipeline, error) {
	if err := d.lostError("CreateComputePipeline"); err != nil {
		return nil, err
	}
	code := desc.Code[driver.CodeMSL]
	if len(code) == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected MSL; actual no MSL code"}
	}
	if len(code) > mtlMaxSourceBytes {
		return nil, &driver.InvalidError{Arg: "shader", Msg: fmt.Sprintf("MSL source of %d bytes is over the limit of %d", len(code), mtlMaxSourceBytes)}
	}
	if !utf8.Valid(code) {
		return nil, &driver.InvalidError{Arg: "shader", Msg: "MSL source is not valid UTF-8"}
	}
	entry := desc.Function[driver.CodeMSL]
	if entry == "" {
		entry = desc.Entry
	}
	p := &mtlPipeline{d: d, layout: desc.Layout.(*mtlLayout), push: -1}
	if len(desc.MSL.Bindings) > 0 || desc.MSL.HasPush {
		p.slots = make(map[[2]uint32]uint32, len(desc.MSL.Bindings))
		for _, b := range desc.MSL.Bindings {
			p.slots[[2]uint32{b.Set, b.Binding}] = b.Index
		}
		if desc.MSL.HasPush {
			p.push = int64(desc.MSL.PushIndex)
		}
	}
	var err error
	objc.Pool(func() {
		src := objc.NewString(code)
		if src == 0 {
			err = &driver.InvalidError{Arg: "shader", Msg: "MSL source cannot be read as text"}
			return
		}
		defer objc.Release(src)
		opts := objc.Msg(objc.Class("MTLCompileOptions"), sNew)
		defer objc.Release(opts)
		objc.Msg(opts, sSetLangVer, mtlLanguageFor(code))
		// Precise math: the shader's NaN and infinity behaviour must not depend on a compiler shortcut.
		objc.Msg(opts, sSetFastMath, 0)
		var nserr objc.ID
		lib := objc.Msg(d.dev, sNewLibrary, src, opts, uintptr(unsafe.Pointer(&nserr)))
		if lib == 0 {
			err = &driver.InvalidError{Arg: "shader", Msg: "the Metal compiler refused the MSL: " + errText(nserr)}
			return
		}
		defer objc.Release(lib)
		name := objc.NewString([]byte(entry))
		if name == 0 {
			err = &driver.InvalidError{Arg: "shader", Msg: "the entry point name is not valid UTF-8"}
			return
		}
		defer objc.Release(name)
		fn := objc.Msg(lib, sNewFunction, name)
		if fn == 0 {
			err = &driver.InvalidError{Arg: "shader", Msg: fmt.Sprintf("MSL: no function called %q", entry)}
			return
		}
		defer objc.Release(fn)
		// A pipeline descriptor tells the compiler the largest threadgroup the pipeline will run, so it keeps register
		// pressure low enough for it: without that, a 1024-thread group can exceed the pipeline's own limit.
		pd := objc.Msg(objc.Class("MTLComputePipelineDescriptor"), sNew)
		defer objc.Release(pd)
		objc.Msg(pd, sSetCompFunc, fn)
		if n := uintptr(desc.Workgroup[0]) * uintptr(desc.Workgroup[1]) * uintptr(desc.Workgroup[2]); n > 0 && n <= 1024 {
			objc.Msg(pd, sSetMaxTotal, n)
		}
		if desc.RequireFullSubgroups {
			objc.Msg(pd, sSetMultiple, 1)
		}
		nserr = 0
		p.pso = objc.Msg(d.dev, sNewPipelineDesc, pd, 0, 0, uintptr(unsafe.Pointer(&nserr)))
		if p.pso == 0 {
			err = &driver.InvalidError{Arg: "shader", Msg: "the Metal pipeline could not be made: " + errText(nserr)}
			return
		}
		p.reports = uint32(objc.Msg(p.pso, sStaticTGMemory))
		max := uint32(objc.Msg(p.pso, sMaxTotalThr))
		if wg := desc.Workgroup; uint64(wg[0])*uint64(wg[1])*uint64(wg[2]) > uint64(max) {
			objc.Release(p.pso)
			p.pso = 0
			err = &driver.UnsupportedError{Capability: driver.CapabilityMaxWorkgroupInvocations, Detail: "expected " + u(uint64(wg[0])*uint64(wg[1])*uint64(wg[2])) + "; actual " + u(uint64(max)) + " for this pipeline"}
		}
	})
	if err != nil {
		return nil, err
	}
	p.wg = mtlSize{uintptr(desc.Workgroup[0]), uintptr(desc.Workgroup[1]), uintptr(desc.Workgroup[2])}
	d.own(p.pso, "compute pipeline")
	return p, nil
}

func u(v uint64) string { return fmt.Sprintf("%d", v) }

// errText reads an NSError that came back through an out parameter (autoreleased, so inside the caller's pool).
func errText(e objc.ID) string {
	if e == 0 {
		return "no reason given"
	}
	return objc.NewError(e).Text
}

// ReportedWorkgroupMemoryBytes implements driver.ComputePipeline: the pipeline's staticThreadgroupMemoryLength.
func (p *mtlPipeline) ReportedWorkgroupMemoryBytes() uint32 { return p.reports }

// Close implements driver.ComputePipeline.
func (p *mtlPipeline) Close() error {
	p.d.disown(p.pso)
	return nil
}

// ---- bind groups ----

type mtlBindGroup struct {
	d       *mtlDevice
	layout  *mtlLayout
	set     uint32
	entries []mtlEntry
	owned   []objc.ID // texture views made for this group
}

type mtlEntry struct {
	binding  uint32
	kind     driver.BindingKind
	dynamic  bool
	buffers  []driver.BufferRange
	textures []objc.ID
	samplers []objc.ID
}

// CreateBindGroup implements driver.ComputeDevice.
func (d *mtlDevice) CreateBindGroup(desc driver.BindGroupDesc) (driver.BindGroup, error) {
	if err := d.lostError("CreateBindGroup"); err != nil {
		return nil, err
	}
	l := desc.Layout.(*mtlLayout)
	g := &mtlBindGroup{d: d, layout: l, set: desc.Set}
	bs := l.setBindings(desc.Set)
	var err error
	objc.Pool(func() {
		for _, e := range desc.Entries {
			me := mtlEntry{binding: e.Binding, buffers: append([]driver.BufferRange(nil), e.Buffers...)}
			for _, b := range bs {
				if b.Binding == e.Binding {
					me.kind, me.dynamic = b.Kind, b.Dynamic
				}
			}
			for _, v := range e.Textures {
				id, owned, verr := d.viewObject(v)
				if verr != nil {
					err = verr
					return
				}
				if owned {
					g.owned = append(g.owned, id)
				}
				me.textures = append(me.textures, id)
			}
			for _, s := range e.Samplers {
				me.samplers = append(me.samplers, s.(*mtlSampler).id)
			}
			g.entries = append(g.entries, me)
		}
	})
	if err != nil {
		for _, id := range g.owned {
			objc.Release(id)
		}
		return nil, err
	}
	for _, id := range g.owned {
		d.own(id, "texture view")
	}
	return g, nil
}

// Close implements driver.BindGroup.
func (g *mtlBindGroup) Close() error {
	for _, id := range g.owned {
		g.d.disown(id)
	}
	g.owned = nil
	return nil
}

// ---- dispatch ----

// encodeCompute records one compute pass; inside a pool.
func (d *mtlDevice) encodeCompute(cb objc.ID, pass driver.ComputePass) error {
	var enc objc.ID
	if t := pass.Timing; t != nil {
		q := t.Set.(*mtlQuerySet)
		desc := objc.Msg(objc.Class("MTLComputePassDescriptor"), sCompPassDesc)
		att := objc.Msg(objc.Msg(desc, sSampleBufAtts), sObjectAtIdxSub, 0)
		objc.Msg(att, sSetSampleBuffer, q.id)
		objc.Msg(att, sSetStartIdx, uintptr(t.Slot))
		objc.Msg(att, sSetEndIdx, uintptr(t.Slot+1))
		enc = objc.Msg(cb, sCompEncDesc, desc)
		q.mu.Lock()
		for _, s := range [2]uint32{t.Slot, t.Slot + 1} {
			objc.Release(q.cbs[s])
			q.cbs[s] = objc.Retain(cb)
		}
		q.mu.Unlock()
	} else {
		enc = objc.Msg(cb, sCompEncoder)
	}
	if enc == 0 {
		return fmt.Errorf("metal: no compute encoder: %w", driver.ErrCommandFailed)
	}
	var cur *mtlPipeline
	for i := range pass.Dispatches {
		dp := &pass.Dispatches[i]
		if dp.Indirect == nil && (dp.Count[0] == 0 || dp.Count[1] == 0 || dp.Count[2] == 0) {
			continue // an empty grid does nothing; Metal refuses to encode one
		}
		pl := dp.Pipeline.(*mtlPipeline)
		if pl != cur {
			objc.Msg(enc, sSetPipeline, pl.pso)
			cur = pl
		}
		for _, g := range dp.Groups {
			pl.bindGroup(enc, g)
		}
		if len(dp.Push) > 0 && pl.push >= 0 {
			objc.Msg(enc, sSetBytes, uintptr(unsafe.Pointer(&dp.Push[0])), uintptr(len(dp.Push)), uintptr(pl.push))
		}
		if dp.Indirect != nil {
			objc.Msg(enc, sDispatchIndr, dp.Indirect.(*mtlBuffer).id, uintptr(dp.IndirectOffset), uintptr(unsafe.Pointer(&pl.wg)))
		} else {
			n := mtlSize{uintptr(dp.Count[0]), uintptr(dp.Count[1]), uintptr(dp.Count[2])}
			objc.Msg(enc, sDispatch, uintptr(unsafe.Pointer(&n)), uintptr(unsafe.Pointer(&pl.wg)))
		}
	}
	objc.Msg(enc, sEndEncoding)
	return nil
}

// index returns the Metal argument index of descriptor 0 of (set, binding), false when the shader does not use it.
// Without reflection from the shader the index is the binding number.
func (p *mtlPipeline) index(set, binding uint32) (uint32, bool) {
	if p.slots == nil {
		return binding, true
	}
	i, ok := p.slots[[2]uint32{set, binding}]
	return i, ok
}

// bindGroup sets every resource of one bound group on the encoder.
func (p *mtlPipeline) bindGroup(enc objc.ID, g driver.BoundGroup) {
	bg := g.Group.(*mtlBindGroup)
	next := 0
	for i := range bg.entries {
		e := &bg.entries[i]
		var dyn uint64
		if e.dynamic {
			dyn = uint64(g.Offsets[next])
			next++
		}
		idx, ok := p.index(g.Set, e.binding)
		if !ok {
			continue
		}
		switch e.kind {
		case driver.BindingSampledTexture, driver.BindingStorageTexture:
			for j, t := range e.textures {
				objc.Msg(enc, sSetTexture, t, uintptr(idx)+uintptr(j))
			}
		case driver.BindingSampler:
			for j, s := range e.samplers {
				objc.Msg(enc, sSetSampler, s, uintptr(idx)+uintptr(j))
			}
		default:
			for j, r := range e.buffers {
				objc.Msg(enc, sSetBuffer, r.Buffer.(*mtlBuffer).id, uintptr(r.Offset+dyn), uintptr(idx)+uintptr(j))
			}
		}
	}
}

// ---- timestamps ----

// MTLCounterSamplingPointAtStageBoundary (MTLCounters.h).
const mtlSampleAtStageBoundary = 0

// setupTimestamps finds the timestamp counter set; inside a pool. Without it Capabilities.Timestamps stays false.
func (d *mtlDevice) setupTimestamps() {
	if !objc.Bool(objc.Msg(d.dev, sSupportsCounters, mtlSampleAtStageBoundary)) {
		return
	}
	sets := objc.Msg(d.dev, sCounterSets)
	for i, n := 0, objc.Count(sets); i < n; i++ {
		cs := objc.ObjectAt(sets, i)
		if objc.GoString(objc.Msg(cs, sCSName)) == "timestamp" {
			d.tsSet = objc.Retain(cs)
			d.caps.Timestamps = true
			var cpu, gpu uint64
			objc.Msg(d.dev, sSampleTimestamps, uintptr(unsafe.Pointer(&cpu)), uintptr(unsafe.Pointer(&gpu)))
			_ = cpu
			d.tsGPU0, d.tsAt = gpu, time.Now()
			return
		}
	}
}

type mtlQuerySet struct {
	d     *mtlDevice
	id    objc.ID
	count uint32
	mu    sync.Mutex
	cbs   []objc.ID // the command buffer that wrote each slot, retained; 0 when never written
}

// CreateQuerySet implements driver.ComputeDevice.
func (d *mtlDevice) CreateQuerySet(count uint32) (driver.QuerySet, error) {
	if err := d.lostError("CreateQuerySet"); err != nil {
		return nil, err
	}
	if !d.caps.Timestamps {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp counters; actual none"}
	}
	q := &mtlQuerySet{d: d, count: count, cbs: make([]objc.ID, count)}
	var err error
	objc.Pool(func() {
		desc := objc.Msg(objc.Class("MTLCounterSampleBufferDescriptor"), sNew)
		defer objc.Release(desc)
		objc.Msg(desc, sSetCounterSet, d.tsSet)
		objc.Msg(desc, sSetStorageMode, mtlStorageShared>>4)
		objc.Msg(desc, sSetSampleCount, uintptr(count))
		var nserr objc.ID
		q.id = objc.Msg(d.dev, sNewCounterBuffer, desc, uintptr(unsafe.Pointer(&nserr)))
		if q.id == 0 {
			err = fmt.Errorf("metal: cannot make a timestamp buffer of %d samples: %s: %w", count, errText(nserr), driver.ErrCommandFailed)
		}
	})
	if err != nil {
		return nil, err
	}
	d.own(q.id, "timestamp query set")
	return q, nil
}

// Close implements driver.QuerySet.
func (q *mtlQuerySet) Close() error {
	q.d.disown(q.id)
	q.mu.Lock()
	for i, cb := range q.cbs {
		objc.Release(cb)
		q.cbs[i] = 0
	}
	q.mu.Unlock()
	return nil
}

// ReadQueries implements driver.ComputeDevice: the timestamps in nanoseconds. A slot never written reads as 0.
func (d *mtlDevice) ReadQueries(set driver.QuerySet, first uint32, into []uint64) (bool, error) {
	q := set.(*mtlQuerySet)
	if err := d.lostError("ReadQueries"); err != nil {
		return false, err
	}
	var ok = true
	var err error
	objc.Pool(func() {
		q.mu.Lock()
		defer q.mu.Unlock()
		for i := range into {
			cb := q.cbs[first+uint32(i)]
			if cb == 0 { // nothing has written the slot: there is nothing to read yet
				ok = false
				return
			}
			if cb != 0 {
				st := objc.Msg(cb, sStatus)
				if st < cbCompleted {
					ok = false
					return
				}
				if st == cbError {
					err = d.cbFailure("ReadQueries", cb)
					return
				}
			}
		}
		data := objc.Msg(q.id, sResolve, uintptr(first), uintptr(len(into)))
		if data == 0 {
			err = fmt.Errorf("metal: cannot resolve timestamps: %w", driver.ErrCommandFailed)
			return
		}
		raw := ffi.Bytes(objc.Msg(data, sNSDataBytes), int(objc.Msg(data, sNSDataLength)))
		ratio := d.nanosPerTick()
		for i := range into {
			if (i+1)*8 > len(raw) {
				into[i] = 0
				continue
			}
			t := uint64(raw[i*8]) | uint64(raw[i*8+1])<<8 | uint64(raw[i*8+2])<<16 | uint64(raw[i*8+3])<<24 |
				uint64(raw[i*8+4])<<32 | uint64(raw[i*8+5])<<40 | uint64(raw[i*8+6])<<48 | uint64(raw[i*8+7])<<56
			if t == ^uint64(0) || q.cbs[first+uint32(i)] == 0 {
				into[i] = 0 // MTLCounterErrorValue, or a slot nothing wrote
				continue
			}
			into[i] = uint64(float64(t) * ratio)
		}
	})
	return ok, err
}

// nanosPerTick calibrates GPU timestamp ticks against the wall clock: the device's own timestamp pair is read at open and
// again here, at least 20 ms later, and the ratio of the elapsed times is the tick length.
func (d *mtlDevice) nanosPerTick() float64 {
	d.tsMu.Lock()
	defer d.tsMu.Unlock()
	if d.tsRatio != 0 {
		return d.tsRatio
	}
	if wait := 20*time.Millisecond - time.Since(d.tsAt); wait > 0 {
		time.Sleep(wait)
	}
	var cpu, gpu uint64
	objc.Msg(d.dev, sSampleTimestamps, uintptr(unsafe.Pointer(&cpu)), uintptr(unsafe.Pointer(&gpu)))
	el := time.Since(d.tsAt)
	if gpu > d.tsGPU0 {
		d.tsRatio = float64(el.Nanoseconds()) / float64(gpu-d.tsGPU0)
	} else {
		d.tsRatio = 1
	}
	return d.tsRatio
}
