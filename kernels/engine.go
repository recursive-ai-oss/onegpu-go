package kernels

import (
	"encoding/binary"
	"math"
	"sync"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/oneshader/shader"
)

// Bindings reports a family's bind-group cache. Every family has one.
type Bindings struct{ e *engine }

// Created returns how many bind groups the family has built since it was made; it is never reset.
func (b Bindings) Created() int {
	defer b.e.lock()()
	return b.e.created
}

// step is one dispatch of a call: the entry point, the buffers by binding number, the push block and the grid.
type step struct {
	entry  *shader.Entry
	bufs   [8]*onegpu.Buffer
	push   []byte
	gx, gy uint32
}

type groupKey struct {
	entry *shader.Entry
	bufs  [8]*onegpu.Buffer
}

type retired struct {
	group *onegpu.BindGroup
	enc   *onegpu.Encoder
}

type cachedGroup struct {
	group *onegpu.BindGroup
	enc   *onegpu.Encoder // the last encoder that recorded it
}

// engine is what every family shares: its device, the pipelines built so far, the bind-group cache and the checks.
type engine struct {
	mu        sync.Mutex // serialises the family: its caches and scratch are shared by every caller
	dev       *onegpu.Device
	caps      onegpu.Capabilities
	cfg       config
	kernels   map[*shader.Entry]*onegpu.Kernel
	pinned    map[*shader.Entry]uint32 // entries whose pipeline pins a subgroup size
	groups    map[groupKey]*cachedGroup
	retired   []retired
	created   int
	closed    bool
	maxGroups uint32
}

func newEngine(dev *onegpu.Device, opts []Option) (*engine, error) {
	fs := make([]func(*config), len(opts))
	for i, o := range opts {
		fs[i] = o
	}
	return newEngineFuncs(dev, fs)
}

func newEngineFuncs(dev *onegpu.Device, opts []func(*config)) (*engine, error) {
	if dev == nil {
		return nil, shapeErr("kernels.New", "device", "is nil")
	}
	e := &engine{dev: dev, caps: dev.Capabilities(), cfg: newConfig(opts), kernels: map[*shader.Entry]*onegpu.Kernel{}, pinned: map[*shader.Entry]uint32{}, groups: map[groupKey]*cachedGroup{}}
	e.maxGroups = e.caps.Compute.MaxWorkgroupCount
	if e.maxGroups == 0 || e.maxGroups > 65535 {
		e.maxGroups = 65535
	}
	return e, nil
}

// lock takes the family's mutex and returns the function that releases it: defer e.lock()().
func (e *engine) lock() func() {
	e.mu.Lock()
	return e.mu.Unlock
}

func (e *engine) bindings() Bindings { return Bindings{e} }

// reapRetired closes the groups dropped from the cache whose encoders have been submitted (or never will be used).
func (e *engine) reapRetired(all bool) {
	keep := e.retired[:0]
	for _, r := range e.retired {
		if all || r.enc == nil || r.enc.Submitted() {
			_ = r.group.Close()
		} else {
			keep = append(keep, r)
		}
	}
	for i := len(keep); i < len(e.retired); i++ {
		e.retired[i] = retired{}
	}
	e.retired = keep
}

// releaseBindings drops every cached bind group now; pipelines stay.
func (e *engine) releaseBindings() {
	defer e.lock()()
	e.dropGroups()
}

// dropGroups is releaseBindings with the mutex held.
func (e *engine) dropGroups() {
	for k, g := range e.groups {
		e.retired = append(e.retired, retired{g.group, g.enc})
		delete(e.groups, k)
	}
	e.reapRetired(false)
}

func (e *engine) close() error {
	defer e.lock()()
	return e.closeLocked()
}

// closeLocked is close with the mutex held.
func (e *engine) closeLocked() error {
	if e.closed {
		return nil
	}
	e.closed = true
	for k, g := range e.groups {
		e.retired = append(e.retired, retired{g.group, nil})
		delete(e.groups, k)
	}
	e.reapRetired(true)
	for k, kn := range e.kernels {
		_ = kn.Close()
		delete(e.kernels, k)
	}
	return nil
}

func (e *engine) kernel(en *shader.Entry) (*onegpu.Kernel, error) {
	if k, ok := e.kernels[en]; ok {
		return k, nil
	}
	opts := []onegpu.KernelOption{onegpu.WithKernelLabel("kernels." + en.Name)}
	if size := e.pinned[en]; size != 0 {
		opts = append(opts, onegpu.WithKernelSubgroupSize(size))
	}
	k, err := e.dev.NewKernel(en, opts...)
	if err != nil {
		return nil, err
	}
	e.kernels[en] = k
	return k, nil
}

func (e *engine) group(k *onegpu.Kernel, en *shader.Entry, bufs [8]*onegpu.Buffer, enc *onegpu.Encoder) (*onegpu.BindGroup, error) {
	key := groupKey{en, bufs}
	if g, ok := e.groups[key]; ok {
		g.enc = enc
		return g.group, nil
	}
	if len(e.groups) >= e.cfg.maxCached {
		e.dropGroups()
	}
	var entries []onegpu.BindEntry
	for _, b := range k.Layout().Bindings() {
		if int(b.Binding) >= len(bufs) || bufs[b.Binding] == nil {
			return nil, &onegpu.Error{Msg: "kernels: " + en.Name + " has no buffer for binding " + itoa(int(b.Binding))}
		}
		entries = append(entries, onegpu.BufferEntry(b.Binding, bufs[b.Binding]))
	}
	g, err := k.NewBindGroup(0, entries...)
	if err != nil {
		return nil, err
	}
	e.created++
	e.groups[key] = &cachedGroup{g, enc}
	return g, nil
}

// record builds what the steps need (which can fail) and only then opens one compute pass with all of them.
func (e *engine) record(enc *onegpu.Encoder, steps ...step) error {
	if enc == nil {
		return shapeErr("kernels", "encoder", "is nil")
	}
	if e.closed {
		return &onegpu.MisuseError{Op: "kernels", Msg: "the family was closed"}
	}
	e.reapRetired(false)
	type prepared struct {
		k *onegpu.Kernel
		g *onegpu.BindGroup
	}
	prep := make([]prepared, len(steps))
	for i, s := range steps {
		k, err := e.kernel(s.entry)
		if err != nil {
			return err
		}
		g, err := e.group(k, s.entry, s.bufs, enc)
		if err != nil {
			return err
		}
		prep[i] = prepared{k, g}
	}
	pass, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
	if err != nil {
		return err
	}
	for i, s := range steps {
		if err := pass.SetPipeline(prep[i].k.Pipeline()); err != nil {
			return err
		}
		if err := pass.SetBindGroup(0, prep[i].g); err != nil {
			return err
		}
		if len(s.push) > 0 {
			if err := pass.SetPushConstants(0, s.push); err != nil {
				return err
			}
		}
		if err := pass.Dispatch(s.gx, s.gy, 1); err != nil {
			return err
		}
	}
	return pass.End()
}

// grid returns the two-dimensional group counts that cover threads invocations of 256 and the row width to push.
func (e *engine) grid(op string, threads int) (gx, gy uint32, err error) {
	groups := (uint64(threads) + 255) / 256
	if groups == 0 {
		groups = 1
	}
	gx = uint32(min(groups, uint64(e.maxGroups)))
	gy = uint32((groups + uint64(gx) - 1) / uint64(gx))
	if gy > e.maxGroups {
		return 0, 0, shapeErr(op, "size", "too many elements for one dispatch")
	}
	return gx, gy, nil
}

// ---- operand checks ----

// buf checks a buffer operand: present, this device's, open, a storage buffer, within the binding limit, and ending on a
// word boundary when its elements are smaller than a word. It returns the element count the buffer holds.
func (e *engine) buf(op, arg string, b *onegpu.Buffer, t Type) (int, error) {
	if b == nil {
		return 0, shapeErr(op, arg, "buffer is nil")
	}
	if !t.valid() {
		return 0, shapeErr(op, arg, "unknown element type")
	}
	if b.Device() != e.dev {
		return 0, shapeErr(op, arg, "buffer belongs to another device")
	}
	if b.Usage()&onegpu.BufferStorage == 0 {
		return 0, &onegpu.MisuseError{Op: op, Msg: arg + " was not created with UsageStorage"}
	}
	sz := uint64(t.Size())
	if sz < 4 && b.Size()%4 != 0 {
		return 0, shapeErr(op, arg, "a buffer of "+t.String()+" elements must end on a 32-bit word boundary (see PaddedLength): it holds "+itoa(int(b.Size()))+" bytes")
	}
	if lim := e.caps.Compute.MaxStorageBufferBindingBytes; lim != 0 && b.Size() > lim {
		return 0, &onegpu.UnsupportedError{Capability: onegpu.CapabilityMaxStorageBufferBindingBytes, Need: uint64(int(min(b.Size(), math.MaxInt))), Have: uint64(int(lim)), Limit: true}
	}
	return int(min(b.Size()/sz, 1<<31-1)), nil
}

// span checks count elements at an element offset of the span's buffer.
func (e *engine) span(op, arg string, s Span, count int) error {
	n, err := e.buf(op, arg, s.Buffer, s.Type)
	if err != nil {
		return err
	}
	if s.Offset < 0 {
		return shapeErr(op, arg, "offset "+itoa(s.Offset)+" is negative")
	}
	if count < 0 || s.Offset > n || count > n-s.Offset {
		return shapeErr(op, arg, itoa(count)+" elements at offset "+itoa(s.Offset)+" reach past the buffer of "+itoa(n)+" elements")
	}
	return nil
}

// tensor checks a tensor operand against its shape.
func (e *engine) tensor(op, arg string, t Tensor) error {
	cnt := t.Len()
	if cnt < 0 {
		return shapeErr(op, arg, "the shape has a negative dimension or more than 2^31-1 elements")
	}
	return e.span(op, arg, t.Span(), cnt)
}

func itoa(v int) string {
	var b [20]byte
	i := len(b)
	neg := v < 0
	u := uint64(v)
	if neg {
		u = -u
	}
	for {
		i--
		b[i] = byte('0' + u%10)
		u /= 10
		if u == 0 {
			break
		}
	}
	if neg {
		i--
		b[i] = '-'
	}
	return string(b[i:])
}

// ---- push constants ----

type pushWriter struct{ b []byte }

func (p *pushWriter) u32(v ...uint32) {
	for _, x := range v {
		p.b = binary.LittleEndian.AppendUint32(p.b, x)
	}
}

func (p *pushWriter) f32(v float32) { p.u32(math.Float32bits(v)) }

func (p *pushWriter) ints(v []int, n int) {
	for i := 0; i < n; i++ {
		if i < len(v) {
			p.u32(uint32(v[i]))
		} else {
			p.u32(1)
		}
	}
}

func (p *pushWriter) zeros(n int) {
	for i := 0; i < n; i++ {
		p.u32(0)
	}
}

// gridGroups returns the two-dimensional workgroup counts for exactly groups workgroups.
func (e *engine) gridGroups(op string, groups int) (gx, gy uint32, err error) {
	if groups < 1 {
		groups = 1
	}
	return e.grid(op, groups*256)
}
