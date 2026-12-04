package onegpu

import (
	"fmt"
	"math"

	"recursiveai.org/go/onegpu/driver"
)

// SetPipeline selects the pipeline later draws use. The pipeline's color formats, depth-stencil format and sample count must
// equal the pass's attachments' ([*ShapeError] otherwise).
func (p *RenderPass) SetPipeline(pl *GraphicsPipeline) error {
	const op = "RenderPass.SetPipeline"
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
	if pl.samples != p.samples {
		return &ShapeError{Op: op, Arg: "pipeline", Msg: fmt.Sprintf("has %d samples; the pass's attachments have %d", pl.samples, p.samples)}
	}
	cs := pl.desc.Colors
	if len(cs) != len(p.colorFormats) {
		return &ShapeError{Op: op, Arg: "pipeline", Msg: fmt.Sprintf("has %d color targets; the pass has %d color attachments", len(cs), len(p.colorFormats))}
	}
	for i, c := range cs {
		if c.Format != p.colorFormats[i] {
			return &ShapeError{Op: op, Arg: "pipeline", Msg: fmt.Sprintf("color target %d is %s; the attachment is %s", i, c.Format, p.colorFormats[i])}
		}
	}
	switch ds := pl.desc.DepthStencil; {
	case ds == nil && p.depth != nil:
		return &ShapeError{Op: op, Arg: "pipeline", Msg: fmt.Sprintf("has no depth-stencil state; the pass has a %s attachment", p.depthFormat)}
	case ds != nil && p.depth == nil:
		return &ShapeError{Op: op, Arg: "pipeline", Msg: "has a depth-stencil state; the pass has no depth-stencil attachment"}
	case ds != nil && ds.Format != p.depthFormat:
		return &ShapeError{Op: op, Arg: "pipeline", Msg: fmt.Sprintf("depth-stencil format %s; the attachment is %s", ds.Format, p.depthFormat)}
	}
	p.pipeline = pl
	return nil
}

// checkBindGroup validates a bind group set at a set index with its dynamic offsets, as [ComputePass.SetBindGroup] does.
func checkBindGroup(op string, d *Device, set uint32, g *BindGroup, dynamicOffsets []uint32) (boundGroup, error) {
	if g == nil {
		return boundGroup{}, &ShapeError{Op: op, Arg: "group", Msg: "is nil"}
	}
	if g.dev != d {
		return boundGroup{}, &ShapeError{Op: op, Arg: "group", Msg: "belongs to another device"}
	}
	if g.isClosed() {
		return boundGroup{}, &MisuseError{Op: op, Msg: "the bind group is closed"}
	}
	if g.set != set {
		return boundGroup{}, &ShapeError{Op: op, Arg: "set", Msg: fmt.Sprintf("the group was made for set %d, not %d", g.set, set)}
	}
	if max := d.caps.Compute.MaxBindGroups; max != 0 && set >= max {
		return boundGroup{}, &UnsupportedError{Capability: "MaxBindGroups", Expected: u64s(uint64(set) + 1), Actual: u64s(uint64(max)), Limit: true}
	}
	n := 0
	for _, e := range g.entries {
		if e.binding.Dynamic {
			n++
		}
	}
	if len(dynamicOffsets) != n {
		return boundGroup{}, &ShapeError{Op: op, Arg: "dynamicOffsets", Msg: fmt.Sprintf("the group has %d dynamic bindings; %d offsets were given", n, len(dynamicOffsets))}
	}
	i := 0
	for _, e := range g.entries {
		if !e.binding.Dynamic {
			continue
		}
		off := uint64(dynamicOffsets[i])
		i++
		if off%DynamicOffsetAlignment != 0 {
			return boundGroup{}, &ShapeError{Op: op, Arg: "dynamicOffsets", Msg: fmt.Sprintf("%d is not a multiple of %d", off, DynamicOffsetAlignment)}
		}
		for _, r := range e.ranges {
			if r.Offset+off > r.Buffer.size || r.Size > r.Buffer.size-(r.Offset+off) {
				return boundGroup{}, &ShapeError{Op: op, Arg: "dynamicOffsets", Msg: fmt.Sprintf("offset %d moves a range of %d bytes at %d past the end of a buffer of %d bytes", off, r.Size, r.Offset, r.Buffer.size)}
			}
		}
	}
	return boundGroup{group: g, offsets: append([]uint32(nil), dynamicOffsets...)}, nil
}

// SetBindGroup binds a group at a set index, with one dynamic offset per dynamic binding of the group in binding order;
// see [ComputePass.SetBindGroup] for the rules.
func (p *RenderPass) SetBindGroup(set uint32, g *BindGroup, dynamicOffsets ...uint32) error {
	const op = "RenderPass.SetBindGroup"
	if err := p.open(op); err != nil {
		return err
	}
	bg, err := checkBindGroup(op, p.enc.dev, set, g, dynamicOffsets)
	if err != nil {
		return err
	}
	p.groups[set] = bg
	return nil
}

// SetPushConstants writes data into the push-constant block at a byte offset; the block persists across draws and
// pipelines of the pass and starts zeroed. A pipeline must be set first; offset and length are multiples of 4 and the range
// must lie inside the pipeline layout's push range, else [*ShapeError].
func (p *RenderPass) SetPushConstants(offset uint32, data []byte) error {
	const op = "RenderPass.SetPushConstants"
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

// SetVertexBuffer binds size bytes of b from offset to a vertex buffer slot; size 0 means to the end of the buffer. b needs
// [UsageVertex]; offset is a multiple of 4. Reads past the bound range read zeros.
func (p *RenderPass) SetVertexBuffer(slot uint32, b *Buffer, offset, size uint64) error {
	const op = "RenderPass.SetVertexBuffer"
	if err := p.open(op); err != nil {
		return err
	}
	if slot >= MaxVertexBuffers {
		return &ShapeError{Op: op, Arg: "slot", Msg: fmt.Sprintf("%d is not below %d", slot, MaxVertexBuffers)}
	}
	if err := p.enc.dev.checkRange(op, b, offset, size, UsageVertex, "buffer"); err != nil {
		return err
	}
	if offset%4 != 0 {
		return &ShapeError{Op: op, Arg: "offset", Msg: "must be a multiple of 4"}
	}
	if size == 0 {
		size = b.size - offset
	}
	p.vbs[slot] = vbBind{buf: b, offset: offset, size: size}
	return nil
}

// SetIndexBuffer binds size bytes of b from offset as the index buffer; size 0 means to the end. b needs [UsageIndex];
// offset is a multiple of the index size (2 or 4 bytes).
func (p *RenderPass) SetIndexBuffer(b *Buffer, format IndexFormat, offset, size uint64) error {
	const op = "RenderPass.SetIndexBuffer"
	if err := p.open(op); err != nil {
		return err
	}
	if err := p.enc.dev.checkRange(op, b, offset, size, UsageIndex, "buffer"); err != nil {
		return err
	}
	unit := uint64(2)
	switch format {
	case Index16:
	case Index32:
		unit = 4
	default:
		return &ShapeError{Op: op, Arg: "format", Msg: "is not an index format"}
	}
	if offset%unit != 0 {
		return &ShapeError{Op: op, Arg: "offset", Msg: fmt.Sprintf("must be a multiple of %d", unit)}
	}
	if size == 0 {
		size = b.size - offset
	}
	p.ib = &ibBind{buf: b, offset: offset, size: size, format: format}
	return nil
}

// SetViewport sets the viewport of later draws. The rectangle lies inside the attachments and is not empty; the depth
// range is inside 0..1 (MinDepth may exceed MaxDepth). Errors are [*ShapeError].
func (p *RenderPass) SetViewport(v Viewport) error {
	const op = "RenderPass.SetViewport"
	if err := p.open(op); err != nil {
		return err
	}
	f := func(x float32) bool { return !math.IsNaN(float64(x)) && !math.IsInf(float64(x), 0) }
	if !f(v.X) || !f(v.Y) || !f(v.Width) || !f(v.Height) || !(v.Width > 0) || !(v.Height > 0) {
		return &ShapeError{Op: op, Arg: "viewport", Msg: "needs a finite position and a positive size"}
	}
	if v.X < 0 || v.Y < 0 || float64(v.X)+float64(v.Width) > float64(p.w) || float64(v.Y)+float64(v.Height) > float64(p.h) {
		return &ShapeError{Op: op, Arg: "viewport", Msg: fmt.Sprintf("lies outside the %dx%d attachments", p.w, p.h)}
	}
	if !(v.MinDepth >= 0 && v.MinDepth <= 1 && v.MaxDepth >= 0 && v.MaxDepth <= 1) {
		return &ShapeError{Op: op, Arg: "viewport", Msg: "the depth range must lie inside 0..1"}
	}
	p.viewport = v
	return nil
}

// SetScissor sets the scissor rectangle of later draws; nothing outside it is drawn. It lies inside the attachments ([*ShapeError] otherwise).
func (p *RenderPass) SetScissor(s ScissorRect) error {
	const op = "RenderPass.SetScissor"
	if err := p.open(op); err != nil {
		return err
	}
	if uint64(s.X)+uint64(s.Width) > uint64(p.w) || uint64(s.Y)+uint64(s.Height) > uint64(p.h) {
		return &ShapeError{Op: op, Arg: "scissor", Msg: fmt.Sprintf("lies outside the %dx%d attachments", p.w, p.h)}
	}
	p.scissor = s
	return nil
}

// SetStencilReference sets the reference value of the stencil test and of the replace operation.
func (p *RenderPass) SetStencilReference(ref uint32) error {
	if err := p.open("RenderPass.SetStencilReference"); err != nil {
		return err
	}
	p.stencilRef = ref
	return nil
}

// SetBlendConstant sets the color the constant blend factors use.
func (p *RenderPass) SetBlendConstant(c [4]float32) error {
	if err := p.open("RenderPass.SetBlendConstant"); err != nil {
		return err
	}
	p.blendConst = c
	return nil
}

// ready checks the state a draw needs and captures it.
func (p *RenderPass) ready(op string, indexed bool) (drawRec, error) {
	if err := p.open(op); err != nil {
		return drawRec{}, err
	}
	pl := p.pipeline
	if pl == nil {
		return drawRec{}, &MisuseError{Op: op, Msg: "no pipeline is set"}
	}
	if pl.isClosed() {
		return drawRec{}, &MisuseError{Op: op, Msg: "the pipeline is closed"}
	}
	r := drawRec{pipeline: pl, viewport: p.viewport, scissor: p.scissor, stencilRef: p.stencilRef, blendConst: p.blendConst}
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
			return drawRec{}, &MisuseError{Op: op, Msg: fmt.Sprintf("no bind group is set for set %d", set)}
		}
		if !sameSetLayout(bg.group.layout, pl.layout, set) {
			return drawRec{}, &ShapeError{Op: op, Arg: "group", Msg: fmt.Sprintf("the bind group at set %d was made for a layout that differs from the pipeline's", set)}
		}
		r.groups = append(r.groups, boundRec{set: set, boundGroup: bg})
	}
	r.push = append([]byte(nil), p.push[:pl.layout.push.Size]...)
	for slot := 0; slot < pl.vertexSlots; slot++ {
		if p.vbs[slot].buf == nil {
			return drawRec{}, &MisuseError{Op: op, Msg: fmt.Sprintf("no vertex buffer is set for slot %d", slot)}
		}
		if p.vbs[slot].buf.isClosed() {
			return drawRec{}, &MisuseError{Op: op, Msg: fmt.Sprintf("the vertex buffer of slot %d is closed", slot)}
		}
	}
	r.vbs = append([]vbBind(nil), p.vbs[:pl.vertexSlots]...)
	if indexed {
		if p.ib == nil {
			return drawRec{}, &MisuseError{Op: op, Msg: "no index buffer is set"}
		}
		if p.ib.buf.isClosed() {
			return drawRec{}, &MisuseError{Op: op, Msg: "the index buffer is closed"}
		}
		ib := *p.ib
		r.ib = &ib
	}
	return r, nil
}

func (p *RenderPass) add(r drawRec) {
	p.draws = append(p.draws, r)
	p.enc.drawCalls++
}

// Draw records a draw of vertexCount vertices from firstVertex, instanceCount instances from firstInstance. A zero count
// draws nothing but is counted. The vertex shader's vertex index starts at firstVertex and its instance index at firstInstance.
func (p *RenderPass) Draw(vertexCount, instanceCount, firstVertex, firstInstance uint32) error {
	r, err := p.ready("RenderPass.Draw", false)
	if err != nil {
		return err
	}
	if uint64(firstVertex)+uint64(vertexCount) > math.MaxUint32 || uint64(firstInstance)+uint64(instanceCount) > math.MaxUint32 {
		return &ShapeError{Op: "RenderPass.Draw", Arg: "count", Msg: "the vertex or instance range overflows 32 bits"}
	}
	r.kind, r.count, r.instances, r.first, r.firstInstance = driver.DrawDirect, vertexCount, instanceCount, firstVertex, firstInstance
	p.add(r)
	return nil
}

// DrawIndexed records a draw of indexCount indices from firstIndex of the index buffer; baseVertex is added to each
// index (it may be negative) to give the vertex index.
func (p *RenderPass) DrawIndexed(indexCount, instanceCount, firstIndex uint32, baseVertex int32, firstInstance uint32) error {
	const op = "RenderPass.DrawIndexed"
	r, err := p.ready(op, true)
	if err != nil {
		return err
	}
	if uint64(firstIndex)+uint64(indexCount) > math.MaxUint32 || uint64(firstInstance)+uint64(instanceCount) > math.MaxUint32 {
		return &ShapeError{Op: op, Arg: "count", Msg: "the index or instance range overflows 32 bits"}
	}
	unit := uint64(2)
	if r.ib.format == Index32 {
		unit = 4
	}
	if (uint64(firstIndex)+uint64(indexCount))*unit > r.ib.size {
		return &ShapeError{Op: op, Arg: "indexCount", Msg: fmt.Sprintf("indices %d..%d are outside the %d-byte index range", firstIndex, uint64(firstIndex)+uint64(indexCount), r.ib.size)}
	}
	r.kind, r.count, r.instances, r.first, r.baseVertex, r.firstInstance = driver.DrawIndexed, indexCount, instanceCount, firstIndex, baseVertex, firstInstance
	p.add(r)
	return nil
}

func (p *RenderPass) indirect(op string, indexed bool, buf *Buffer, offset uint64, drawCount, stride uint32) error {
	r, err := p.ready(op, indexed)
	if err != nil {
		return err
	}
	size := uint64(driver.IndirectDrawSize)
	kind := driver.DrawIndirect
	if indexed {
		size, kind = driver.IndirectIndexedDrawSize, driver.DrawIndexedIndirect
	}
	if offset%4 != 0 {
		return &ShapeError{Op: op, Arg: "offset", Msg: "must be a multiple of 4"}
	}
	if stride == 0 {
		stride = uint32(size)
	}
	if stride%4 != 0 || (drawCount > 1 && uint64(stride) < size) {
		return &ShapeError{Op: op, Arg: "stride", Msg: fmt.Sprintf("must be a multiple of 4 and at least %d bytes for several draws", size)}
	}
	if drawCount > 1 && !p.enc.dev.caps.MultiDrawIndirect {
		return &UnsupportedError{Capability: "MultiDrawIndirect", Expected: "several draws per indirect call", Actual: "the device lacks it"}
	}
	if drawCount == 0 {
		p.enc.drawCalls++
		return nil
	}
	span := size
	if drawCount > 1 {
		span += uint64(drawCount-1) * uint64(stride)
	}
	if err := p.enc.dev.checkRange(op, buf, offset, span, UsageIndirect, "buffer"); err != nil {
		return err
	}
	r.kind, r.indirect, r.indirectOff, r.drawCount, r.stride = kind, buf, offset, drawCount, stride
	p.add(r)
	return nil
}

// DrawIndirect records drawCount draws whose vertex counts, instance counts and first vertices and instances are read when
// the draw runs from 16-byte records (four little-endian 32-bit words: vertexCount, instanceCount, firstVertex,
// firstInstance) starting at offset of buf, stride bytes apart (0 means tightly packed). buf needs [UsageIndirect]; offset
// is a multiple of 4. More than one draw needs Capabilities.MultiDrawIndirect ([*UnsupportedError]). A record with a
// non-zero firstInstance needs Capabilities.IndirectFirstInstance; the library cannot check records, and on a device
// without it the result is undefined. A record with a zero count draws nothing.
func (p *RenderPass) DrawIndirect(buf *Buffer, offset uint64, drawCount, stride uint32) error {
	return p.indirect("RenderPass.DrawIndirect", false, buf, offset, drawCount, stride)
}

// DrawIndexedIndirect is [RenderPass.DrawIndirect] for indexed draws; its records are 20 bytes (five 32-bit words:
// indexCount, instanceCount, firstIndex, baseVertex as a signed value, firstInstance).
func (p *RenderPass) DrawIndexedIndirect(buf *Buffer, offset uint64, drawCount, stride uint32) error {
	return p.indirect("RenderPass.DrawIndexedIndirect", true, buf, offset, drawCount, stride)
}
