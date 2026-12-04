//go:build windows && amd64

package d3d12

import (
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
)

// Shader visibility values of D3D12_SHADER_VISIBILITY.
const (
	visAll    = 0
	visVertex = 1
	visPixel  = 5
)

// rootEntry is one root parameter of a root signature: a descriptor table of one range, or the push block as root
// constants.
type rootEntry struct {
	push       bool
	binding    int // index into the layout's bindings
	class      uint32
	count      uint32
	vis        uint32
	space, reg uint32 // register space and first register of the range (the block's own for push)
}

// stageRegs is one shader stage's register table and the visibility its root parameters get.
type stageRegs struct {
	vis uint32
	dx  driver.DXILInterface
}

// rootState is what a pipeline needs to bind resources: its root signature and the parameters in order.
type rootState struct {
	layout   *layout
	rootSig  com
	root     []rootEntry
	pushN32  uint32
	nSV, nSm uint32 // shader-visible descriptors one use of the pipeline needs
}

func rangeClass(k driver.BindingKind) uint32 {
	switch k {
	case driver.BindingConstantBuffer:
		return rangeCBV
	case driver.BindingReadOnlyStorageBuffer, driver.BindingSampledTexture:
		return rangeSRV
	case driver.BindingSampler:
		return rangeSampler
	}
	return rangeUAV
}

// buildRoot makes the root signature for a layout and the register tables of the stages that use it: one descriptor table
// per binding a stage declares (one range of the binding's class at its register space and register) and the push block as
// root constants. When every stage that declares a resource puts it at the same register, one parameter serves all stages;
// when they disagree each stage gets a parameter of its own with its own visibility (D3D12 allows the same register in
// parameters of different visibility). flags are D3D12_ROOT_SIGNATURE_FLAGS.
func (d *device) buildRoot(l *layout, flags uint32, stages []stageRegs) (rootState, error) {
	rs := rootState{layout: l}
	type at struct{ space, reg uint32 }
	// Register tables by stage.
	regs := make([]map[[2]uint32]at, len(stages))
	for i, st := range stages {
		regs[i] = map[[2]uint32]at{}
		for _, b := range st.dx.Bindings {
			regs[i][[2]uint32{b.Set, b.Binding}] = at{b.Space, b.Register}
		}
	}
	pushStages := 0
	var pushAt at
	pushSame := true
	for _, st := range stages {
		if st.dx.HasPush && l.desc.PushSize > 0 {
			a := at{st.dx.PushSpace, st.dx.PushRegister}
			if pushStages > 0 && a != pushAt {
				pushSame = false
			}
			pushAt = a
			pushStages++
		}
	}
	if pushStages > 0 {
		rs.pushN32 = l.desc.PushSize / 4
		if pushSame {
			rs.root = append(rs.root, rootEntry{push: true, vis: visAll, space: pushAt.space, reg: pushAt.reg})
		} else {
			for _, st := range stages {
				if st.dx.HasPush {
					rs.root = append(rs.root, rootEntry{push: true, vis: st.vis, space: st.dx.PushSpace, reg: st.dx.PushRegister})
				}
			}
		}
	}
	for i, b := range l.desc.Bindings {
		key := [2]uint32{b.Set, b.Binding}
		var users []int
		same := true
		var first at
		for si := range stages {
			a, ok := regs[si][key]
			if !ok {
				continue
			}
			if len(users) > 0 && a != first {
				same = false
			}
			first = a
			users = append(users, si)
		}
		if len(users) == 0 {
			continue // no stage uses it
		}
		c := rangeClass(b.Kind)
		add := func(vis uint32, a at) {
			rs.root = append(rs.root, rootEntry{binding: i, class: c, count: b.Count, vis: vis, space: a.space, reg: a.reg})
			if c == rangeSampler {
				rs.nSm += b.Count
			} else {
				rs.nSV += b.Count
			}
		}
		if same {
			vis := uint32(visAll)
			if len(stages) == 1 {
				vis = stages[0].vis
			}
			add(vis, first)
			continue
		}
		for _, si := range users {
			add(stages[si].vis, regs[si][key])
		}
	}
	// D3D12_ROOT_SIGNATURE_DESC: parameters of 32 bytes, ranges of 20.
	n := len(rs.root)
	params := newMem(32*max(n, 1) + 20*max(n, 1))
	rangesOff := 32 * max(n, 1)
	for i, e := range rs.root {
		o := 32 * i
		params.u32(o+24, e.vis)
		if e.push {
			params.u32(o, rootConstants)
			params.u32(o+8, e.reg)
			params.u32(o+12, e.space)
			params.u32(o+16, rs.pushN32)
			continue
		}
		ro := rangesOff + 20*i
		params.u32(ro, e.class)
		params.u32(ro+4, e.count)
		params.u32(ro+8, e.reg)
		params.u32(ro+12, e.space)
		params.u32(ro+16, 0)
		params.u32(o, rootTable)
		params.u32(o+8, 1)
		params.ptr(o+16, params.addr(ro))
	}
	desc := newMem(40)
	desc.u32(0, uint32(n))
	desc.ptr(8, params.addr(0))
	desc.u32(32, flags)
	var blob, errBlob uintptr
	r := ffi.Call(d.s.serializeRoot, desc.addr(0), rootSignatureVersion1, uintptr(unsafe.Pointer(&blob)), uintptr(unsafe.Pointer(&errBlob)))
	params.free()
	desc.free()
	if err := check(r); err != nil {
		msg := ""
		if errBlob != 0 {
			msg = ": " + blobText(com(errBlob))
			com(errBlob).release()
		}
		return rs, &driver.InvalidError{Arg: "layout", Msg: "the root signature could not be built" + msg + " (" + err.Error() + ")"}
	}
	bp, bs := com(blob).call(3), com(blob).call(4) // GetBufferPointer, GetBufferSize
	var sig uintptr
	r = d.dev.call(16, 0, bp, bs, uintptr(unsafe.Pointer(&iidID3D12RootSignature)), uintptr(unsafe.Pointer(&sig)))
	com(blob).release()
	if err := check(r); err != nil {
		return rs, &driver.InvalidError{Arg: "layout", Msg: "the runtime refused the root signature: " + err.Error()}
	}
	rs.rootSig = com(sig)
	return rs, nil
}

// ---- resource states ----

// useList collects the states the resources of one dispatch or draw must be in, so a resource bound in several roles
// gets one transition to the combination (D3D12 allows read states to be combined, and a write state stands alone).
type useList struct {
	bufs []bufUse
	texs []texUse
}

type bufUse struct {
	b    *buffer
	want uint32
}

type texUse struct {
	t    *texture
	want uint32
}

func (u *useList) buffer(b *buffer, st uint32) {
	for i := range u.bufs {
		if u.bufs[i].b == b {
			u.bufs[i].want |= st
			return
		}
	}
	u.bufs = append(u.bufs, bufUse{b, st})
}

func (u *useList) texture(t *texture, st uint32) {
	for i := range u.texs {
		if u.texs[i].t == t {
			u.texs[i].want |= st
			return
		}
	}
	u.texs = append(u.texs, texUse{t, st})
}

// merged is the state a resource wanted in several roles is moved to. The unordered-access state cannot be combined
// with others (D3D12 resource states, "write states"), so a resource bound for writing too is moved to it alone; the
// shader reads it through the same memory.
func merged(want uint32) uint32 {
	if want&stateUAV != 0 {
		return stateUAV
	}
	if want&(stateRenderTarget|stateDepthWrite|stateCopyDest|stateResolveDest) != 0 {
		return want & (stateRenderTarget | stateDepthWrite | stateCopyDest | stateResolveDest)
	}
	return want
}

// apply queues the transitions.
func (u *useList) apply(f *frame) {
	for _, x := range u.bufs {
		f.transition(x.b.res, &x.b.state, merged(x.want))
	}
	for _, x := range u.texs {
		f.transition(x.t.res, &x.t.state, merged(x.want))
	}
}

// bufferState is the resource state a binding of the kind needs; graphics bindings are read by the pixel stage too.
func bufferState(k driver.BindingKind, gfx bool) uint32 {
	switch k {
	case driver.BindingConstantBuffer:
		return stateConstant
	case driver.BindingReadOnlyStorageBuffer:
		if gfx {
			return stateNonPixelSRV | statePixelSRV
		}
		return stateNonPixelSRV
	}
	return stateUAV
}

// ---- binding ----

// rootSlots are the vtable slots of the command list calls that differ between compute and graphics.
type rootSlots struct {
	table, consts int
}

var (
	computeSlots  = rootSlots{table: 31, consts: 35} // SetComputeRootDescriptorTable, SetComputeRoot32BitConstants
	graphicsSlots = rootSlots{table: 32, consts: 36} // SetGraphicsRootDescriptorTable, SetGraphicsRoot32BitConstants
)

// heapUse is a pass's shader-visible heaps and how much of each is used.
type heapUse struct {
	sv, sm         *visibleHeap
	usedSV, usedSm uint32
}

// collectUses adds the resources the bound groups give the pipeline's parameters to u.
func collectUses(u *useList, rs *rootState, groups []driver.BoundGroup, gfx bool) {
	byset := map[uint32]driver.BoundGroup{}
	for _, g := range groups {
		byset[g.Set] = g
	}
	for _, e := range rs.root {
		if e.push {
			continue
		}
		b := rs.layout.desc.Bindings[e.binding]
		ent := byset[b.Set].Group.(*bindGroup).entries[b.Binding]
		switch b.Kind {
		case driver.BindingSampler:
		case driver.BindingSampledTexture, driver.BindingStorageTexture:
			for _, tv := range ent.textures {
				t := tv.Texture.(*texture)
				st := uint32(stateNonPixelSRV)
				if gfx {
					st |= statePixelSRV
				}
				if b.Kind == driver.BindingStorageTexture {
					st = stateUAV
				}
				u.texture(t, st)
			}
		default:
			for _, r := range ent.bufs {
				u.buffer(r.Buffer.(*buffer), bufferState(b.Kind, gfx))
			}
		}
	}
}

// bindResources writes the descriptors of the bound groups into the pass's heaps and sets the root parameters of the
// pipeline; the transitions have been flushed by the caller.
func (d *device) bindResources(f *frame, rs *rootState, sl rootSlots, groups []driver.BoundGroup, push []byte, h *heapUse) {
	byset := map[uint32]driver.BoundGroup{}
	for _, g := range groups {
		byset[g.Set] = g
	}
	for i, e := range rs.root {
		if e.push {
			if rs.pushN32 > 0 {
				pm := newMem(max(len(push), 4*int(rs.pushN32)))
				copy(pm.bytes(), push)
				f.list.call(sl.consts, uintptr(i), uintptr(rs.pushN32), pm.addr(0), 0)
				pm.free()
			}
			continue
		}
		b := rs.layout.desc.Bindings[e.binding]
		g := byset[b.Set]
		ent := g.Group.(*bindGroup).entries[b.Binding]
		var dyn uint64
		if o := rs.layout.dynamic[e.binding]; o >= 0 && o < len(g.Offsets) {
			dyn = uint64(g.Offsets[o])
		}
		if e.class == rangeSampler {
			start := h.usedSm
			for j, s := range ent.samplers {
				d.writeSampler(s.(*sampler), h.sm.cpu+uint64(start+uint32(j))*uint64(d.incSm))
			}
			h.usedSm += e.count
			f.list.call(sl.table, uintptr(i), uintptr(h.sm.gpu+uint64(start)*uint64(d.incSm)))
			continue
		}
		start := h.usedSV
		switch b.Kind {
		case driver.BindingSampledTexture, driver.BindingStorageTexture:
			for j, tv := range ent.textures {
				d.writeTextureView(tv, b.Kind, h.sv.cpu+uint64(start+uint32(j))*uint64(d.incSV))
			}
		default:
			for j, r := range ent.bufs {
				v := bufferView{b: r.Buffer.(*buffer), offset: r.Offset + dyn, size: r.Size}
				dst := h.sv.cpu + uint64(start+uint32(j))*uint64(d.incSV)
				switch b.Kind {
				case driver.BindingConstantBuffer:
					d.writeCBV(v, dst)
				case driver.BindingReadOnlyStorageBuffer:
					d.writeBufferSRV(v, dst)
				default:
					d.writeBufferUAV(v, dst)
				}
			}
		}
		h.usedSV += e.count
		f.list.call(sl.table, uintptr(i), uintptr(h.sv.gpu+uint64(start)*uint64(d.incSV)))
	}
}

// setHeaps binds the shader-visible heaps of a pass.
func (d *device) setHeaps(f *frame, h *heapUse) {
	hs := newMem(16)
	n := 0
	if h.sv != nil {
		hs.ptr(8*n, uintptr(h.sv.heap))
		n++
	}
	if h.sm != nil {
		hs.ptr(8*n, uintptr(h.sm.heap))
		n++
	}
	if n > 0 {
		f.flushBarriers(d)
		f.list.call(28, uintptr(n), hs.addr(0)) // SetDescriptorHeaps
	}
	hs.free()
}

// passHeaps acquires the heaps a pass with the given descriptor totals needs.
func (d *device) passHeaps(f *frame, sv, sm uint32) (*heapUse, error) {
	h := &heapUse{}
	var err error
	if sv > 0 {
		if h.sv, err = d.acquireHeap(f, heapCbvSrvUav, sv); err != nil {
			return nil, err
		}
	}
	if sm > 0 {
		if h.sm, err = d.acquireHeap(f, heapSampler, sm); err != nil {
			return nil, err
		}
	}
	return h, nil
}
