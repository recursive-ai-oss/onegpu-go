package onegpu

import (
	"errors"
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

func asUnsupported(err error, target **driver.UnsupportedError) bool { return errors.As(err, target) }

// BufferBinding is a range of a buffer bound to one descriptor.
type BufferBinding struct {
	Buffer *Buffer
	// Offset is where the range starts; it must be a multiple of the device's storage-buffer offset alignment for a
	// storage binding and of [DynamicOffsetAlignment] for a constant buffer.
	Offset uint64
	// Size is the range's length; 0 binds from Offset to the end of the buffer, which must not be empty.
	Size uint64
}

// BindEntry gives the resources of one binding of a layout: one buffer range per descriptor of its array.
type BindEntry struct {
	Binding uint32
	// Buffers fills a buffer binding, Textures a sampled- or storage-texture binding and Samplers a sampler binding;
	// each has one item per descriptor of the binding's array.
	Buffers  []BufferBinding
	Textures []TextureBinding
	Samplers []*Sampler
}

// TextureBinding is a texture seen through a view, bound to one descriptor.
type TextureBinding struct {
	Texture *Texture
	// View selects levels, layers and kind; the zero value is the whole texture ([ViewDesc]). For a storage binding a
	// zero MipCount means the single level BaseMip, as storage views have one level.
	View ViewDesc
}

// TextureEntry binds t at binding as a sampled or storage texture, through the view if one is given.
func TextureEntry(binding uint32, t *Texture, view ...ViewDesc) BindEntry {
	tb := TextureBinding{Texture: t}
	if len(view) > 0 {
		tb.View = view[0]
	}
	return BindEntry{Binding: binding, Textures: []TextureBinding{tb}}
}

// TextureArrayEntry binds an array of whole textures at binding.
func TextureArrayEntry(binding uint32, ts ...*Texture) BindEntry {
	e := BindEntry{Binding: binding}
	for _, t := range ts {
		e.Textures = append(e.Textures, TextureBinding{Texture: t})
	}
	return e
}

// SamplerEntry binds s at binding.
func SamplerEntry(binding uint32, s *Sampler) BindEntry {
	return BindEntry{Binding: binding, Samplers: []*Sampler{s}}
}

// SamplerArrayEntry binds an array of samplers at binding.
func SamplerArrayEntry(binding uint32, ss ...*Sampler) BindEntry {
	return BindEntry{Binding: binding, Samplers: append([]*Sampler(nil), ss...)}
}

// BufferEntry binds the whole of b at binding.
func BufferEntry(binding uint32, b *Buffer) BindEntry {
	return BindEntry{Binding: binding, Buffers: []BufferBinding{{Buffer: b}}}
}

// BufferRangeEntry binds size bytes of b from offset at binding; size 0 means to the end.
func BufferRangeEntry(binding uint32, b *Buffer, offset, size uint64) BindEntry {
	return BindEntry{Binding: binding, Buffers: []BufferBinding{{Buffer: b, Offset: offset, Size: size}}}
}

// BufferArrayEntry binds an array of buffers at binding, each seen from offset 0 for size bytes (0 = all of it).
func BufferArrayEntry(binding uint32, size uint64, bufs ...*Buffer) BindEntry {
	e := BindEntry{Binding: binding}
	for _, b := range bufs {
		e.Buffers = append(e.Buffers, BufferBinding{Buffer: b, Size: size})
	}
	return e
}

// BindGroup holds the resources of one set of a layout.
type BindGroup struct {
	dev    *Device
	be     driver.BindGroup
	layout *PipelineLayout
	set    uint32
	// entries is in binding order, one per binding of the set, with sizes resolved.
	entries []bindResolved
	closeOnce
}

type bindResolved struct {
	binding  Binding
	ranges   []BufferBinding // Size resolved, never 0
	textures []*Texture
	samplers []*Sampler
}

// Set returns the set index the group was made for.
func (g *BindGroup) Set() uint32 { return g.set }

// Layout returns the layout the group was made for.
func (g *BindGroup) Layout() *PipelineLayout { return g.layout }

// Close releases the group. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (g *BindGroup) Close() error {
	if g.markClosed() {
		g.dev.release(g.be)
	}
	return nil
}

// NewBindGroup binds buffers to every binding of one set of the layout.
//
// Entries may come in any order and must cover every binding of the set exactly once, each with as many ranges as the
// binding's array has. A constant-buffer binding needs [BufferUniform] buffers and a storage binding [BufferStorage] ones.
// Every range must lie inside its buffer and be aligned (see [BufferBinding]); a range bound to a storage buffer is at most the
// device's MaxStorageBufferBindingBytes. A set index at or over the layout's SetCount, a missing or surplus entry, a
// buffer without the needed usage or a misaligned or out-of-range range is an error ([*ShapeError], [*MisuseError] for
// usage, [*UnsupportedError] for the binding-size limit).
func (d *Device) NewBindGroup(layout *PipelineLayout, set uint32, entries ...BindEntry) (*BindGroup, error) {
	const op = "Device.NewBindGroup"
	cd, err := d.computeBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	if layout == nil {
		return nil, &ShapeError{Op: op, Arg: "layout", Msg: "is nil"}
	}
	if layout.dev != d {
		return nil, &ShapeError{Op: op, Arg: "layout", Msg: "belongs to another device"}
	}
	if layout.isClosed() {
		return nil, &MisuseError{Op: op, Msg: "the layout is closed"}
	}
	if set >= layout.sets {
		return nil, &ShapeError{Op: op, Arg: "set", Msg: fmt.Sprintf("%d is outside the layout's %d sets", set, layout.sets)}
	}
	var want []Binding
	for _, b := range layout.bindings {
		if b.Set == set {
			want = append(want, b)
		}
	}
	byBinding := map[uint32]BindEntry{}
	for _, e := range entries {
		if _, dup := byBinding[e.Binding]; dup {
			return nil, &ShapeError{Op: op, Arg: "entries", Msg: fmt.Sprintf("binding %d is given twice", e.Binding)}
		}
		byBinding[e.Binding] = e
	}
	for k := range byBinding {
		found := false
		for _, b := range want {
			if b.Binding == k {
				found = true
			}
		}
		if !found {
			return nil, &ShapeError{Op: op, Arg: "entries", Msg: fmt.Sprintf("set %d has no binding %d", set, k)}
		}
	}
	g := &BindGroup{dev: d, layout: layout, set: set}
	var dEntries []driver.BindGroupEntry
	c := &d.caps.Compute
	for _, b := range want {
		e, ok := byBinding[b.Binding]
		if !ok {
			return nil, &ShapeError{Op: op, Arg: "entries", Msg: fmt.Sprintf("binding %d of set %d has no entry", b.Binding, set)}
		}
		if b.Kind == BindingSampledTexture || b.Kind == BindingStorageTexture || b.Kind == BindingSampler {
			res, de, err := d.resolveImageEntry(op, b, e)
			if err != nil {
				return nil, err
			}
			g.entries = append(g.entries, res)
			dEntries = append(dEntries, de)
			continue
		}
		if len(e.Textures) != 0 || len(e.Samplers) != 0 {
			return nil, &ShapeError{Op: op, Arg: "entries", Msg: fmt.Sprintf("binding %d is a %s; only buffers can be bound to it", b.Binding, b.Kind)}
		}
		if uint32(len(e.Buffers)) != b.Count {
			return nil, &ShapeError{Op: op, Arg: "entries", Msg: fmt.Sprintf("binding %d is an array of %d; the entry has %d buffers", b.Binding, b.Count, len(e.Buffers))}
		}
		need, align, what := BufferStorage, uint64(c.StorageBufferOffsetAlignment), "storage"
		if b.Kind == BindingConstantBuffer {
			need, align, what = BufferUniform, DynamicOffsetAlignment, "constant"
		}
		if align == 0 {
			align = 1
		}
		res := bindResolved{binding: b}
		de := driver.BindGroupEntry{Binding: b.Binding}
		for _, r := range e.Buffers {
			if err := d.checkRange(op, r.Buffer, 0, 0, need, "buffer"); err != nil {
				return nil, err
			}
			if r.Offset%align != 0 {
				return nil, &ShapeError{Op: op, Arg: "offset", Msg: fmt.Sprintf("%d is not a multiple of the %s binding alignment %d", r.Offset, what, align)}
			}
			if r.Offset > r.Buffer.size {
				return nil, &ShapeError{Op: op, Arg: "offset", Msg: fmt.Sprintf("%d is past the end of a buffer of %d bytes", r.Offset, r.Buffer.size)}
			}
			size := r.Size
			if size == 0 {
				size = r.Buffer.size - r.Offset
				if size == 0 {
					return nil, &ShapeError{Op: op, Arg: "size", Msg: "the range to the end of the buffer is empty"}
				}
			}
			if size > r.Buffer.size-r.Offset {
				return nil, &ShapeError{Op: op, Arg: "size", Msg: fmt.Sprintf("range %d+%d is outside the buffer of %d bytes", r.Offset, size, r.Buffer.size)}
			}
			if b.Kind != BindingConstantBuffer {
				if m := c.MaxStorageBufferBindingBytes; m != 0 && size > m {
					return nil, &UnsupportedError{Capability: CapabilityMaxStorageBufferBindingBytes, Need: size, Have: m, Limit: true}
				}
			}
			res.ranges = append(res.ranges, BufferBinding{Buffer: r.Buffer, Offset: r.Offset, Size: size})
			de.Buffers = append(de.Buffers, driver.BufferRange{Buffer: r.Buffer.be, Offset: r.Offset, Size: size})
		}
		g.entries = append(g.entries, res)
		dEntries = append(dEntries, de)
	}
	be, err := cd.CreateBindGroup(driver.BindGroupDesc{Layout: layout.be, Set: set, Entries: dEntries})
	if err != nil {
		return nil, d.wrapCompute(op, err)
	}
	g.be = be
	return g, nil
}

// resolveImageEntry checks the textures or samplers of an entry against a texture or sampler binding.
func (d *Device) resolveImageEntry(op string, b Binding, e BindEntry) (bindResolved, driver.BindGroupEntry, error) {
	res := bindResolved{binding: b}
	de := driver.BindGroupEntry{Binding: b.Binding}
	shape := func(msg string) error { return &ShapeError{Op: op, Arg: "entries", Msg: msg} }
	if len(e.Buffers) != 0 {
		return res, de, shape(fmt.Sprintf("binding %d is a %s; buffers cannot be bound to it", b.Binding, b.Kind))
	}
	if b.Kind == BindingSampler {
		if len(e.Textures) != 0 {
			return res, de, shape(fmt.Sprintf("binding %d is a sampler; textures cannot be bound to it", b.Binding))
		}
		if uint32(len(e.Samplers)) != b.Count {
			return res, de, shape(fmt.Sprintf("binding %d is an array of %d samplers; the entry has %d", b.Binding, b.Count, len(e.Samplers)))
		}
		for _, s := range e.Samplers {
			if s == nil {
				return res, de, &ShapeError{Op: op, Arg: "sampler", Msg: "is nil"}
			}
			if s.dev != d {
				return res, de, &ShapeError{Op: op, Arg: "sampler", Msg: "belongs to another device"}
			}
			if s.isClosed() {
				return res, de, &MisuseError{Op: op, Msg: "a sampler is closed"}
			}
			res.samplers = append(res.samplers, s)
			de.Samplers = append(de.Samplers, s.be)
		}
		return res, de, nil
	}
	if len(e.Samplers) != 0 {
		return res, de, shape(fmt.Sprintf("binding %d is a %s; samplers cannot be bound to it", b.Binding, b.Kind))
	}
	if uint32(len(e.Textures)) != b.Count {
		return res, de, shape(fmt.Sprintf("binding %d is an array of %d textures; the entry has %d", b.Binding, b.Count, len(e.Textures)))
	}
	need := TextureSampled
	if b.Kind == BindingStorageTexture {
		need = TextureStorage
	}
	for _, tb := range e.Textures {
		if err := d.checkTexture(op, "texture", tb.Texture, need); err != nil {
			return res, de, err
		}
		v := tb.View
		if b.Kind == BindingStorageTexture && v.MipCount == 0 {
			v.MipCount = 1
		}
		tv, err := tb.Texture.resolveView(op, v)
		if err != nil {
			return res, de, err
		}
		if b.Kind == BindingStorageTexture && tv.MipCount != 1 {
			return res, de, &ShapeError{Op: op, Arg: "view", Msg: "a storage view has one level"}
		}
		res.textures = append(res.textures, tb.Texture)
		de.Textures = append(de.Textures, tv)
	}
	return res, de, nil
}

// sameSetLayout reports whether two layouts declare identical bindings for a set, which is what makes a group made for
// one usable with a pipeline made with the other.
func sameSetLayout(a, b *PipelineLayout, set uint32) bool {
	if a == b {
		return true
	}
	var x, y []Binding
	for _, v := range a.bindings {
		if v.Set == set {
			x = append(x, v)
		}
	}
	for _, v := range b.bindings {
		if v.Set == set {
			y = append(y, v)
		}
	}
	if len(x) != len(y) {
		return false
	}
	for i := range x {
		if x[i].Binding != y[i].Binding || x[i].Count != y[i].Count || x[i].Kind != y[i].Kind || x[i].Dynamic != y[i].Dynamic {
			return false
		}
	}
	return true
}
