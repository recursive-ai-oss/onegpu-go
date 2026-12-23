//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"fmt"
	"runtime"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// Objects the device creates for compute (pipeline layouts, pipelines, bind groups, query sets) are tracked in
// d.objs so that what a caller never closes is destroyed with the device, and retired through d.timeline: an object
// the GPU may still use is destroyed only after the submissions that could use it have finished.

// track registers destroy for the device's teardown and returns the object's key; d.mu is held.
func (d *vkDevice) track(destroy func()) uint64 {
	if d.objs == nil {
		d.objs = map[uint64]func(){}
	}
	d.objSeq++
	d.objs[d.objSeq] = destroy
	return d.objSeq
}

// retire destroys object key once every submission that may use it has finished; d.mu is held.
func (d *vkDevice) retire(key uint64) {
	fn := d.objs[key]
	if fn == nil || d.closed {
		return
	}
	v := d.last
	if d.rec != 0 {
		v++
	}
	d.deferred = append(d.deferred, vkDeferred{value: v, free: func() {
		delete(d.objs, key)
		fn()
	}})
	d.reap()
}

// vkSetLayout is one descriptor set layout of a pipeline layout, with the pools its sets come from.
type vkSetLayout struct {
	handle   vk.DescriptorSetLayout
	bindings []driver.Binding // sorted by binding number
	dynamic  int              // dynamic descriptors, counting array elements
	sizes    []vk.DescriptorPoolSize
	pools    []*vkDescPool
}

// vkDescPool is a descriptor pool whose sets are freed one by one.
type vkDescPool struct {
	handle vk.DescriptorPool
	max    uint32
	live   uint32
}

// vkPipelineLayout implements driver.PipelineLayout. Pipelines and bind groups made from it keep it alive.
type vkPipelineLayout struct {
	d        *vkDevice
	handle   vk.PipelineLayout
	sets     []vkSetLayout
	pushSize uint32
	refs     int // the caller's reference plus one per live pipeline and bind group; guarded by d.mu
	key      uint64
	closed   bool
}

func vkDescriptorType(b driver.Binding) (vk.DescriptorType, bool) {
	switch b.Kind {
	case driver.BindingConstantBuffer:
		if b.Dynamic {
			return vk.DescriptorTypeUniformBufferDynamic, true
		}
		return vk.DescriptorTypeUniformBuffer, true
	case driver.BindingStorageBuffer, driver.BindingReadOnlyStorageBuffer:
		if b.Dynamic {
			return vk.DescriptorTypeStorageBufferDynamic, true
		}
		return vk.DescriptorTypeStorageBuffer, true
	case driver.BindingSampledTexture:
		return vk.DescriptorTypeSampledImage, true
	case driver.BindingSampler:
		return vk.DescriptorTypeSampler, true
	case driver.BindingStorageTexture:
		return vk.DescriptorTypeStorageImage, true
	}
	return 0, false
}

// CreatePipelineLayout implements driver.ComputeDevice.
func (d *vkDevice) CreatePipelineLayout(desc driver.PipelineLayoutDesc) (driver.PipelineLayout, error) {
	if err := d.lostError("CreatePipelineLayout"); err != nil {
		return nil, err
	}
	l := &vkPipelineLayout{d: d, pushSize: desc.PushSize, refs: 1, sets: make([]vkSetLayout, desc.SetCount)}
	for _, b := range desc.Bindings {
		if b.Set >= desc.SetCount {
			return nil, &driver.InvalidError{Arg: "layout", Msg: fmt.Sprintf("binding (%d,%d) is in set %d, outside the %d sets", b.Set, b.Binding, b.Set, desc.SetCount)}
		}
		if _, ok := vkDescriptorType(b); !ok {
			return nil, &driver.UnsupportedError{Capability: driver.CapabilityBindingKind, Detail: "expected a known binding kind; actual " + b.Kind.String()}
		}
		sl := &l.sets[b.Set]
		sl.bindings = append(sl.bindings, b)
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	var made []vk.DescriptorSetLayout
	cleanup := func() {
		for _, h := range made {
			d.fns.DestroyDescriptorSetLayout(d.handle, h, nil)
			d.unregisterHandle(uint64(h))
		}
	}
	for i := range l.sets {
		sl := &l.sets[i]
		vb := make([]vk.DescriptorSetLayoutBinding, len(sl.bindings))
		counts := map[vk.DescriptorType]uint32{}
		var order []vk.DescriptorType
		for j, b := range sl.bindings {
			t, _ := vkDescriptorType(b)
			n := max(b.Count, 1)
			vb[j] = vk.DescriptorSetLayoutBinding{Binding: b.Binding, DescriptorType: t, DescriptorCount: n, StageFlags: vkAllStages}
			if b.Dynamic {
				sl.dynamic += int(n)
			}
			if counts[t] == 0 {
				order = append(order, t)
			}
			counts[t] += n
		}
		for _, t := range order {
			sl.sizes = append(sl.sizes, vk.DescriptorPoolSize{Type: t, DescriptorCount: counts[t]})
		}
		ci := vk.NewDescriptorSetLayoutCreateInfo()
		ci.BindingCount = uint32(len(vb))
		if len(vb) > 0 {
			ci.PBindings = &vb[0]
		}
		r := d.fns.CreateDescriptorSetLayout(d.handle, &ci, nil, &sl.handle)
		runtime.KeepAlive(vb)
		if r != vk.Success {
			cleanup()
			return nil, d.fail("vkCreateDescriptorSetLayout", r)
		}
		d.registerHandle(uint64(sl.handle))
		made = append(made, sl.handle)
	}
	handles := make([]vk.DescriptorSetLayout, len(l.sets))
	for i := range l.sets {
		handles[i] = l.sets[i].handle
	}
	pci := vk.NewPipelineLayoutCreateInfo()
	pci.SetLayoutCount = uint32(len(handles))
	if len(handles) > 0 {
		pci.PSetLayouts = &handles[0]
	}
	var pr vk.PushConstantRange
	if desc.PushSize > 0 {
		pr = vk.PushConstantRange{StageFlags: vkAllStages, Size: desc.PushSize}
		pci.PushConstantRangeCount = 1
		pci.PPushConstantRanges = &pr
	}
	r := d.fns.CreatePipelineLayout(d.handle, &pci, nil, &l.handle)
	runtime.KeepAlive(handles)
	runtime.KeepAlive(&pr)
	if r != vk.Success {
		cleanup()
		return nil, d.fail("vkCreatePipelineLayout", r)
	}
	d.registerHandle(uint64(l.handle))
	l.key = d.track(l.destroy)
	return l, nil
}

// destroy releases the Vulkan objects; d.mu is held and the GPU is done with them.
func (l *vkPipelineLayout) destroy() {
	d := l.d
	d.fns.DestroyPipelineLayout(d.handle, l.handle, nil)
	d.unregisterHandle(uint64(l.handle))
	for i := range l.sets {
		for _, p := range l.sets[i].pools {
			d.fns.DestroyDescriptorPool(d.handle, p.handle, nil)
			d.unregisterHandle(uint64(p.handle))
		}
		d.fns.DestroyDescriptorSetLayout(d.handle, l.sets[i].handle, nil)
		d.unregisterHandle(uint64(l.sets[i].handle))
	}
}

// unref drops one reference; d.mu is held. The layout is destroyed when the last one goes.
func (l *vkPipelineLayout) unref() {
	l.refs--
	if l.refs == 0 {
		l.d.retire(l.key)
	}
}

// Close implements driver.PipelineLayout. Pipelines and bind groups made from the layout keep it alive.
func (l *vkPipelineLayout) Close() error {
	d := l.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !l.closed {
		l.closed = true
		l.unref()
	}
	return nil
}

// vkBindGroup implements driver.BindGroup: one descriptor set.
type vkBindGroup struct {
	l    *vkPipelineLayout
	set  uint32
	pool *vkDescPool
	ds   vk.DescriptorSet
	// views are the image views of the group's texture entries.
	views []vk.ImageView
	key   uint64
	done  bool
}

// allocSet takes a descriptor set of set layout i; d.mu is held.
func (l *vkPipelineLayout) allocSet(i int) (*vkDescPool, vk.DescriptorSet, error) {
	d := l.d
	sl := &l.sets[i]
	try := func(p *vkDescPool) (vk.DescriptorSet, vk.Result) {
		var ds vk.DescriptorSet
		h := sl.handle
		ai := vk.NewDescriptorSetAllocateInfo()
		ai.DescriptorPool = p.handle
		ai.DescriptorSetCount = 1
		ai.PSetLayouts = &h
		r := d.fns.AllocateDescriptorSets(d.handle, &ai, &ds)
		runtime.KeepAlive(&h)
		return ds, r
	}
	for _, p := range sl.pools {
		if p.live < p.max {
			ds, r := try(p)
			if r == vk.Success {
				p.live++
				return p, ds, nil
			}
			if r != vk.ErrorOutOfPoolMemory && r != vk.ErrorFragmentedPool {
				return nil, 0, d.fail("vkAllocateDescriptorSets", r)
			}
		}
	}
	// A new pool, twice the size of the last (at most 256 sets).
	n := uint32(16)
	if k := len(sl.pools); k > 0 {
		n = min(sl.pools[k-1].max*2, 256)
	}
	sizes := make([]vk.DescriptorPoolSize, len(sl.sizes))
	for j, s := range sl.sizes {
		sizes[j] = vk.DescriptorPoolSize{Type: s.Type, DescriptorCount: s.DescriptorCount * n}
	}
	ci := vk.NewDescriptorPoolCreateInfo()
	ci.Flags = vk.DescriptorPoolCreateFreeDescriptorSetBit
	ci.MaxSets = n
	ci.PoolSizeCount = uint32(len(sizes))
	if len(sizes) > 0 {
		ci.PPoolSizes = &sizes[0]
	}
	p := &vkDescPool{max: n}
	r := d.fns.CreateDescriptorPool(d.handle, &ci, nil, &p.handle)
	runtime.KeepAlive(sizes)
	if r != vk.Success {
		return nil, 0, d.fail("vkCreateDescriptorPool", r)
	}
	d.registerHandle(uint64(p.handle))
	sl.pools = append(sl.pools, p)
	ds, r := try(p)
	if r != vk.Success {
		return nil, 0, d.fail("vkAllocateDescriptorSets", r)
	}
	p.live++
	return p, ds, nil
}

// CreateBindGroup implements driver.ComputeDevice.
func (d *vkDevice) CreateBindGroup(desc driver.BindGroupDesc) (driver.BindGroup, error) {
	if err := d.lostError("CreateBindGroup"); err != nil {
		return nil, err
	}
	l := desc.Layout.(*vkPipelineLayout)
	if int(desc.Set) >= len(l.sets) {
		return nil, &driver.InvalidError{Arg: "set", Msg: fmt.Sprintf("set %d is outside the layout's %d sets", desc.Set, len(l.sets))}
	}
	sl := &l.sets[desc.Set]
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	d.reap()
	pool, ds, err := l.allocSet(int(desc.Set))
	if err != nil {
		return nil, err
	}
	g := &vkBindGroup{l: l, set: desc.Set, pool: pool, ds: ds}
	d.registerHandle(uint64(ds))
	// One write per entry; the infos of all entries live in two slices so every pointer stays valid.
	var infos []vk.DescriptorBufferInfo
	var imgs []vk.DescriptorImageInfo
	for _, e := range desc.Entries {
		for _, r := range e.Buffers {
			infos = append(infos, vk.DescriptorBufferInfo{Buffer: r.Buffer.(*vkBuffer).buf, Offset: vk.DeviceSize(r.Offset), Range: vk.DeviceSize(r.Size)})
		}
		for _, s := range e.Samplers {
			imgs = append(imgs, vk.DescriptorImageInfo{Sampler: s.(*vkSampler).handle})
		}
	}
	// Views are made first; they belong to the group and go with it.
	viewAt := len(imgs)
	for _, e := range desc.Entries {
		for _, v := range e.Textures {
			iv, err := d.createView(v)
			if err != nil {
				g.release()
				g.destroyViews()
				return nil, err
			}
			g.views = append(g.views, iv)
			imgs = append(imgs, vk.DescriptorImageInfo{ImageView: iv, ImageLayout: vk.ImageLayoutGeneral})
		}
	}
	writes := make([]vk.WriteDescriptorSet, 0, len(desc.Entries))
	at, sampAt, texAt := 0, 0, viewAt
	for _, e := range desc.Entries {
		var b *driver.Binding
		for j := range sl.bindings {
			if sl.bindings[j].Binding == e.Binding {
				b = &sl.bindings[j]
				break
			}
		}
		if b == nil {
			g.release()
			g.destroyViews()
			return nil, &driver.InvalidError{Arg: "entries", Msg: fmt.Sprintf("binding %d is not in set %d of the layout", e.Binding, desc.Set)}
		}
		t, _ := vkDescriptorType(*b)
		w := vk.NewWriteDescriptorSet()
		w.DstSet = ds
		w.DstBinding = e.Binding
		w.DescriptorType = t
		switch {
		case len(e.Textures) > 0:
			w.DescriptorCount = uint32(len(e.Textures))
			w.PImageInfo = &imgs[texAt]
			texAt += len(e.Textures)
		case len(e.Samplers) > 0:
			w.DescriptorCount = uint32(len(e.Samplers))
			w.PImageInfo = &imgs[sampAt]
			sampAt += len(e.Samplers)
		default:
			w.DescriptorCount = uint32(len(e.Buffers))
			if len(e.Buffers) > 0 {
				w.PBufferInfo = &infos[at]
			}
			at += len(e.Buffers)
		}
		writes = append(writes, w)
	}
	if len(writes) > 0 {
		d.fns.UpdateDescriptorSets(d.handle, uint32(len(writes)), &writes[0], 0, nil)
	}
	runtime.KeepAlive(infos)
	runtime.KeepAlive(imgs)
	runtime.KeepAlive(writes)
	l.refs++
	g.key = d.track(g.destroy)
	return g, nil
}

// release frees a set that was never used by a submission; d.mu is held.
func (g *vkBindGroup) release() {
	d := g.l.d
	ds := g.ds
	d.fns.FreeDescriptorSets(d.handle, g.pool.handle, 1, &ds)
	runtime.KeepAlive(&ds)
	d.unregisterHandle(uint64(g.ds))
	g.pool.live--
}

// destroy frees the set once the GPU is done with it and drops its hold on the layout; d.mu is held.
func (g *vkBindGroup) destroy() {
	g.destroyViews()
	g.release()
	g.l.unref()
}

// Close implements driver.BindGroup.
func (g *vkBindGroup) Close() error {
	d := g.l.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !g.done {
		g.done = true
		d.retire(g.key)
	}
	return nil
}

// destroyViews destroys the group's image views; d.mu is held and the GPU is done with them.
func (g *vkBindGroup) destroyViews() {
	d := g.l.d
	for _, v := range g.views {
		d.fns.DestroyImageView(d.handle, v, nil)
		d.unregisterHandle(uint64(v))
	}
	g.views = nil
}
