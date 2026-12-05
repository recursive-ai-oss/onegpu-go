package onegpu

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// ComputePass records dispatches into an [Encoder]. Dispatches of one pass, and passes of one encoder, run in the order
// they were recorded: each sees every write of the ones before it. Recording is not safe for concurrent use.
type ComputePass struct {
	enc      *Encoder
	pipeline *ComputePipeline
	groups   map[uint32]boundGroup
	push     [MaxPushConstantBytes]byte
	rec      []dispatchRec
	ts       *PassTimestamps
	ended    bool
}

type boundGroup struct {
	group   *BindGroup
	offsets []uint32
}

type dispatchRec struct {
	pipeline       *ComputePipeline
	groups         []boundRec
	push           []byte
	count          [3]uint32
	indirect       *Buffer
	indirectOffset uint64
}

type boundRec struct {
	set uint32
	boundGroup
}

type passCmd struct {
	rec []dispatchRec
	ts  *PassTimestamps // nil: not timed
}

// PassTimestamps asks for two timestamps around a pass: slot Begin of Set when the pass starts and slot End when it
// ends, in nanoseconds once the submission has finished (see [Device.ReadTimestamps]). The slots must differ and lie
// inside the set; every pass needs slots of its own.
type PassTimestamps struct {
	Set        *TimestampSet
	Begin, End uint32
}

// ComputePassDesc describes a compute pass for [Encoder.BeginComputePass]. The zero value is an untimed pass.
type ComputePassDesc struct {
	// Timestamps, when not nil, times the pass. A device without timestamps ([Capabilities].Timestamps false) cannot
	// make the [TimestampSet] it needs ([*UnsupportedError]).
	Timestamps *PassTimestamps
}

// BeginComputePass opens a compute pass. Only one pass is open at a time; end it with [ComputePass.End] before copies,
// another pass or [Device.Submit]. A [ComputePassDesc] with Timestamps times the pass; a slot outside the set, equal
// slots, a set of another device or a closed one are a [*ShapeError] or [*MisuseError].
func (e *Encoder) BeginComputePass(desc ComputePassDesc) (*ComputePass, error) {
	const op = "Encoder.BeginComputePass"
	if e.submitted {
		return nil, &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	if e.passOpen() {
		return nil, &MisuseError{Op: op, Msg: "a pass is already open"}
	}
	if err := e.dev.enter(op); err != nil {
		return nil, err
	}
	defer e.dev.leave()
	if _, ok := e.dev.be.(driver.ComputeDevice); !ok {
		return nil, &UnsupportedError{Capability: CapabilityCompute, Detail: "expected compute passes; actual " + "backend " + e.dev.backend + " has none"}
	}
	var ts *PassTimestamps
	if t := desc.Timestamps; t != nil {
		if t.Set == nil || t.Set.dev != e.dev {
			return nil, &ShapeError{Op: op, Arg: "timestamps", Msg: "the set is nil or belongs to another device"}
		}
		if t.Set.isClosed() {
			return nil, &MisuseError{Op: op, Msg: "the timestamp set is closed"}
		}
		if t.Begin == t.End || t.Begin >= t.Set.count || t.End >= t.Set.count {
			return nil, &ShapeError{Op: op, Arg: "timestamps", Msg: fmt.Sprintf("slots %d and %d must differ and lie inside the set of %d", t.Begin, t.End, t.Set.count)}
		}
		c := *t
		ts = &c
	}
	p := &ComputePass{enc: e, groups: map[uint32]boundGroup{}, ts: ts}
	e.pass = p
	e.passes++
	return p, nil
}

// EncoderStats counts what was recorded on an [Encoder]: the same on every backend, whatever the backend does with it.
type EncoderStats struct {
	ComputePasses int // compute passes begun
	Dispatches    int // dispatches recorded, direct and indirect, an empty grid included
	RenderPasses  int // render passes begun
	Draws         int // draw calls recorded, direct, indexed and indirect
}

// Stats returns what was recorded so far. It works after Submit.
func (e *Encoder) Stats() EncoderStats {
	return EncoderStats{ComputePasses: e.passes, Dispatches: e.dispatches, RenderPasses: e.rpasses, Draws: e.drawCalls}
}

func (p *ComputePass) open(op string) error {
	if p.ended || p.enc.pass != p {
		return &MisuseError{Op: op, Msg: "the pass has ended"}
	}
	if p.enc.submitted {
		return &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	return nil
}

// SetPipeline selects the pipeline later dispatches of the pass run.
func (p *ComputePass) SetPipeline(pl *ComputePipeline) error {
	const op = "ComputePass.SetPipeline"
	if err := p.open(op); err != nil {
		return err
	}
	if pl == nil {
		return &ShapeError{Op: op, Arg: "pipeline", Msg: "is nil"}
	}
	if pl.dev != p.enc.dev {
		return &ShapeError{Op: op, Arg: "pipeline", Msg: "belongs to another device"}
	}
	if pl.isClosed() {
		return &MisuseError{Op: op, Msg: "the pipeline is closed"}
	}
	p.pipeline = pl
	return nil
}

// SetBindGroup binds a group at a set index. dynamicOffsets gives one offset per dynamic binding of the group, in binding
// order; each is a multiple of [DynamicOffsetAlignment] and moves its binding's range, which must still lie inside its
// buffer. The group must have been made for this set index. A wrong number of offsets, a misaligned one or a range moved
// past the end of its buffer is a [*ShapeError].
func (p *ComputePass) SetBindGroup(set uint32, g *BindGroup, dynamicOffsets ...uint32) error {
	const op = "ComputePass.SetBindGroup"
	if err := p.open(op); err != nil {
		return err
	}
	if g == nil {
		return &ShapeError{Op: op, Arg: "group", Msg: "is nil"}
	}
	if g.dev != p.enc.dev {
		return &ShapeError{Op: op, Arg: "group", Msg: "belongs to another device"}
	}
	if g.isClosed() {
		return &MisuseError{Op: op, Msg: "the bind group is closed"}
	}
	if g.set != set {
		return &ShapeError{Op: op, Arg: "set", Msg: fmt.Sprintf("the group was made for set %d, not %d", g.set, set)}
	}
	if max := p.enc.dev.caps.Compute.MaxBindGroups; max != 0 && set >= max {
		return &UnsupportedError{Capability: CapabilityMaxBindGroups, Need: uint64(set) + 1, Have: uint64(max), Limit: true}
	}
	n := 0
	for _, e := range g.entries {
		if e.binding.Dynamic {
			n++
		}
	}
	if len(dynamicOffsets) != n {
		return &ShapeError{Op: op, Arg: "dynamicOffsets", Msg: fmt.Sprintf("the group has %d dynamic bindings; %d offsets were given", n, len(dynamicOffsets))}
	}
	i := 0
	for _, e := range g.entries {
		if !e.binding.Dynamic {
			continue
		}
		off := uint64(dynamicOffsets[i])
		i++
		if off%DynamicOffsetAlignment != 0 {
			return &ShapeError{Op: op, Arg: "dynamicOffsets", Msg: fmt.Sprintf("%d is not a multiple of %d", off, DynamicOffsetAlignment)}
		}
		for _, r := range e.ranges {
			if r.Offset+off > r.Buffer.size || r.Size > r.Buffer.size-(r.Offset+off) {
				return &ShapeError{Op: op, Arg: "dynamicOffsets", Msg: fmt.Sprintf("offset %d moves a range of %d bytes at %d past the end of a buffer of %d bytes", off, r.Size, r.Offset, r.Buffer.size)}
			}
		}
	}
	p.groups[set] = boundGroup{group: g, offsets: append([]uint32(nil), dynamicOffsets...)}
	return nil
}

// SetPushConstants writes data into the push-constant block at a byte offset. The block persists across dispatches
// and pipelines of the pass and starts zeroed. A pipeline must be set first; offset and length are multiples of 4 and the
// range must lie inside the pipeline layout's push range, else [*ShapeError].
func (p *ComputePass) SetPushConstants(offset uint32, data []byte) error {
	const op = "ComputePass.SetPushConstants"
	if err := p.open(op); err != nil {
		return err
	}
	if p.pipeline == nil {
		return &MisuseError{Op: op, Msg: "no pipeline is set; the push range comes from its layout"}
	}
	size := uint64(p.pipeline.layout.push.Size)
	if offset%4 != 0 || len(data)%4 != 0 {
		return &ShapeError{Op: op, Arg: "data", Msg: "offset and length must be multiples of 4 bytes"}
	}
	if size == 0 {
		return &ShapeError{Op: op, Arg: "data", Msg: "the pipeline's layout declares no push constants"}
	}
	if uint64(offset) > size || uint64(len(data)) > size-uint64(offset) {
		return &ShapeError{Op: op, Arg: "data", Msg: fmt.Sprintf("range %d+%d is outside the push range of %d bytes", offset, len(data), size)}
	}
	copy(p.push[offset:], data)
	return nil
}

// ready checks the state a dispatch needs and captures it.
func (p *ComputePass) ready(op string) (dispatchRec, error) {
	if err := p.open(op); err != nil {
		return dispatchRec{}, err
	}
	pl := p.pipeline
	if pl == nil {
		return dispatchRec{}, &MisuseError{Op: op, Msg: "no pipeline is set"}
	}
	if pl.isClosed() {
		return dispatchRec{}, &MisuseError{Op: op, Msg: "the pipeline is closed"}
	}
	r := dispatchRec{pipeline: pl}
	for set := uint32(0); set < pl.layout.sets; set++ {
		has := false
		for _, b := range pl.layout.bindings {
			if b.Set == set {
				has = true
				break
			}
		}
		if !has {
			continue
		}
		bg, ok := p.groups[set]
		if !ok {
			return dispatchRec{}, &MisuseError{Op: op, Msg: fmt.Sprintf("no bind group is set for set %d", set)}
		}
		if !sameSetLayout(bg.group.layout, pl.layout, set) {
			return dispatchRec{}, &ShapeError{Op: op, Arg: "group", Msg: fmt.Sprintf("the bind group at set %d was made for a layout that differs from the pipeline's", set)}
		}
		r.groups = append(r.groups, boundRec{set: set, boundGroup: bg})
	}
	r.push = append([]byte(nil), p.push[:pl.layout.push.Size]...)
	return r, nil
}

// Dispatch records a dispatch of x by y by z workgroups. Each count must be at most the device's MaxWorkgroupCount
// ([*UnsupportedError], a limit); a zero count runs nothing but is counted.
func (p *ComputePass) Dispatch(x, y, z uint32) error {
	const op = "ComputePass.Dispatch"
	r, err := p.ready(op)
	if err != nil {
		return err
	}
	if m := p.enc.dev.caps.Compute.MaxWorkgroupCount; m != 0 {
		for _, c := range [3]uint32{x, y, z} {
			if c > m {
				return &UnsupportedError{Capability: CapabilityMaxWorkgroupCount, Need: uint64(c), Have: uint64(m), Limit: true}
			}
		}
	}
	r.count = [3]uint32{x, y, z}
	p.rec = append(p.rec, r)
	p.enc.dispatches++
	return nil
}

// DispatchIndirect records a dispatch whose counts are the three little-endian words (see [DispatchIndirectArgs]) at
// offset of buf, read when the dispatch runs. buf needs [BufferIndirect]; offset is a multiple of 4 and the 12-byte record
// must lie inside the buffer. The counts cannot be checked while recording: a count above MaxWorkgroupCount makes the
// device skip that dispatch (backends differ for it; keep counts in range).
func (p *ComputePass) DispatchIndirect(buf *Buffer, offset uint64) error {
	const op = "ComputePass.DispatchIndirect"
	r, err := p.ready(op)
	if err != nil {
		return err
	}
	if err := p.enc.dev.checkRange(op, buf, offset, DispatchIndirectArgsSize, BufferIndirect, "buffer"); err != nil {
		return err
	}
	if offset%4 != 0 {
		return &ShapeError{Op: op, Arg: "offset", Msg: "must be a multiple of 4"}
	}
	r.indirect, r.indirectOffset = buf, offset
	p.rec = append(p.rec, r)
	p.enc.dispatches++
	return nil
}

// End closes the pass. Ending twice is a [*MisuseError].
func (p *ComputePass) End() error {
	const op = "ComputePass.End"
	if err := p.open(op); err != nil {
		return err
	}
	p.ended = true
	e := p.enc
	e.pass = nil
	cmd := &passCmd{rec: p.rec, ts: p.ts}
	e.cmds = append(e.cmds, cmd)
	return nil
}

func (c *passCmd) lower(op string) (driver.Command, error) {
	out := driver.ComputePass{Dispatches: make([]driver.Dispatch, 0, len(c.rec))}
	for _, r := range c.rec {
		if r.pipeline.isClosed() {
			return nil, &MisuseError{Op: op, Msg: "a pipeline the encoder dispatches was closed before the submission"}
		}
		d := driver.Dispatch{Pipeline: r.pipeline.be, Push: r.push, Count: r.count}
		for _, g := range r.groups {
			if g.group.isClosed() {
				return nil, &MisuseError{Op: op, Msg: "a bind group the encoder uses was closed before the submission"}
			}
			for _, e := range g.group.entries {
				for _, t := range e.textures {
					if t.isClosed() {
						return nil, &MisuseError{Op: op, Msg: "a texture bound by a bind group was closed before the submission"}
					}
				}
				for _, s := range e.samplers {
					if s.isClosed() {
						return nil, &MisuseError{Op: op, Msg: "a sampler bound by a bind group was closed before the submission"}
					}
				}
				for _, rg := range e.ranges {
					if rg.Buffer.isClosed() {
						return nil, &MisuseError{Op: op, Msg: "a buffer bound by a bind group was closed before the submission"}
					}
				}
			}
			d.Groups = append(d.Groups, driver.BoundGroup{Set: g.set, Group: g.group.be, Offsets: g.offsets})
		}
		if r.indirect != nil {
			if r.indirect.isClosed() {
				return nil, &MisuseError{Op: op, Msg: "an indirect buffer was closed before the submission"}
			}
			d.Indirect, d.IndirectOffset = r.indirect.be, r.indirectOffset
		}
		out.Dispatches = append(out.Dispatches, d)
	}
	if c.ts != nil {
		if c.ts.Set.isClosed() {
			return nil, &MisuseError{Op: op, Msg: "the timestamp set was closed before the submission"}
		}
		out.Timing = &driver.PassTiming{Set: c.ts.Set.be, Begin: c.ts.Begin, End: c.ts.End}
	}
	return out, nil
}
