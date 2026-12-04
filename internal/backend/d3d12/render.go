//go:build windows && amd64

package d3d12

import (
	"math"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
)

// rtvDimension values and the layouts of the view descriptions (d3d12.h).
const (
	rtvTexture2D        = 4
	rtvTexture2DArray   = 5
	rtvTexture2DMS      = 6
	rtvTexture2DMSArray = 7
	rtvTexture3D        = 8
	dsvTexture2D        = 3
	dsvTexture2DArray   = 4
	dsvTexture2DMS      = 5
	dsvTexture2DMSArray = 6

	clearFlagDepth   = 1
	clearFlagStencil = 2

	indirectDraw        = 0
	indirectDrawIndexed = 1
)

// writeRTV creates a render target view of one mip level of one layer of t (D3D12_RENDER_TARGET_VIEW_DESC).
func (d *device) writeRTV(t *texture, v driver.TextureView, dst uint64) {
	m := newMem(32)
	m.u32(0, t.fi.srv)
	ms := t.desc.Samples > 1
	switch {
	case t.desc.Dimension == driver.Dimension3D:
		m.u32(4, rtvTexture3D)
		m.u32(8, v.BaseMip)
		m.u32(12, v.BaseLayer)
		m.u32(16, 1)
	case ms && t.layers > 1:
		m.u32(4, rtvTexture2DMSArray)
		m.u32(8, v.BaseLayer)
		m.u32(12, 1)
	case ms:
		m.u32(4, rtvTexture2DMS)
	case t.layers > 1:
		m.u32(4, rtvTexture2DArray)
		m.u32(8, v.BaseMip)
		m.u32(12, v.BaseLayer)
		m.u32(16, 1)
	default:
		m.u32(4, rtvTexture2D)
		m.u32(8, v.BaseMip)
	}
	d.dev.call(20, uintptr(t.res), m.addr(0), uintptr(dst)) // CreateRenderTargetView
	m.free()
}

// writeDSV creates a depth-stencil view (D3D12_DEPTH_STENCIL_VIEW_DESC).
func (d *device) writeDSV(t *texture, v driver.TextureView, dst uint64) {
	m := newMem(32)
	m.u32(0, t.fi.dsv)
	ms := t.desc.Samples > 1
	switch {
	case ms && t.layers > 1:
		m.u32(4, dsvTexture2DMSArray)
		m.u32(12, v.BaseLayer)
		m.u32(16, 1)
	case ms:
		m.u32(4, dsvTexture2DMS)
	case t.layers > 1:
		m.u32(4, dsvTexture2DArray)
		m.u32(12, v.BaseMip)
		m.u32(16, v.BaseLayer)
		m.u32(20, 1)
	default:
		m.u32(4, dsvTexture2D)
		m.u32(12, v.BaseMip)
	}
	d.dev.call(21, uintptr(t.res), m.addr(0), uintptr(dst)) // CreateDepthStencilView
	m.free()
}

// signature returns the command signature of one indirect argument type (a draw or an indexed draw of the stride a
// record has); d.mu is held.
func (d *device) signature(kind, stride uint32) (com, error) {
	if s, ok := d.sigs[kind]; ok {
		return s, nil
	}
	arg := newMem(16)
	arg.u32(0, kind)
	desc := newMem(24)
	desc.u32(0, stride)
	desc.u32(4, 1)
	desc.ptr(8, arg.addr(0))
	var out uintptr
	r := d.dev.call(41, desc.addr(0), 0, uintptr(unsafe.Pointer(&iidID3D12CommandSignature)), uintptr(unsafe.Pointer(&out)))
	arg.free()
	desc.free()
	if err := check(r); err != nil {
		return 0, d.failure("CreateCommandSignature", err)
	}
	if d.sigs == nil {
		d.sigs = map[uint32]com{}
	}
	d.sigs[kind] = com(out)
	return com(out), nil
}

// layoutWrites reports whether a layout binds anything a shader may write.
func layoutWrites(l *layout) bool {
	for _, b := range l.desc.Bindings {
		if b.Kind == driver.BindingStorageBuffer || b.Kind == driver.BindingStorageTexture {
			return true
		}
	}
	return false
}

// encodeRender records a render pass; d.mu is held. Attachments are moved to their states once at the start, the draws
// follow in order, and multisampled attachments are resolved at the end.
func (d *device) encodeRender(f *frame, rp driver.RenderPass) error {
	var sv, sm uint32
	for _, dr := range rp.Draws {
		p := dr.Pipeline.(*gfxPipeline)
		sv += p.nSV
		sm += p.nSm
	}
	h, err := d.passHeaps(f, sv, sm)
	if err != nil {
		return err
	}
	var rtv, dsv *visibleHeap
	if len(rp.Colors) > 0 {
		if rtv, err = d.acquireHeap(f, heapRTV, uint32(len(rp.Colors))); err != nil {
			return err
		}
	}
	if rp.Depth != nil {
		if dsv, err = d.acquireHeap(f, heapDSV, 1); err != nil {
			return err
		}
	}
	// Attachment states.
	for _, c := range rp.Colors {
		t := c.View.Texture.(*texture)
		f.transition(t.res, &t.state, stateRenderTarget)
	}
	if rp.Depth != nil {
		t := rp.Depth.View.Texture.(*texture)
		f.transition(t.res, &t.state, stateDepthWrite)
	}
	f.flushBarriers(d)
	for i, c := range rp.Colors {
		d.writeRTV(c.View.Texture.(*texture), c.View, rtv.cpu+uint64(i)*uint64(d.incRTV))
	}
	if rp.Depth != nil {
		d.writeDSV(rp.Depth.View.Texture.(*texture), rp.Depth.View, dsv.cpu)
	}
	// Load operations. A clear covers the whole attachment, every sample.
	for i, c := range rp.Colors {
		if c.Load != driver.LoadClear {
			continue
		}
		col := newMem(16)
		for k := 0; k < 4; k++ {
			col.f32(4*k, float32(c.Clear[k]))
		}
		f.list.call(48, uintptr(rtv.cpu+uint64(i)*uint64(d.incRTV)), col.addr(0), 0, 0) // ClearRenderTargetView
		col.free()
	}
	if da := rp.Depth; da != nil {
		var flags uint32
		if da.DepthLoad == driver.LoadClear {
			flags |= clearFlagDepth
		}
		if da.StencilLoad == driver.LoadClear && da.View.Texture.(*texture).desc.Format.HasStencil() {
			flags |= clearFlagStencil
		}
		if flags != 0 {
			// The depth argument sits in the fourth position, which Windows x64 passes in a float register; the call helper
			// loads each of the first four slots into both register files, so the float's bits go in the slot.
			f.list.call(47, uintptr(dsv.cpu), uintptr(flags), uintptr(math.Float32bits(da.ClearDepth)), uintptr(da.ClearStencil), 0, 0) // ClearDepthStencilView
		}
	}
	return d.encodeRenderBody(f, rp, h, rtv, dsv)
}

// encodeRenderBody is the part of encodeRender after the views exist.
func (d *device) encodeRenderBody(f *frame, rp driver.RenderPass, h *heapUse, rtv, dsv *visibleHeap) error {
	// OMSetRenderTargets with one handle to a contiguous range.
	var rh, dh *mem
	if rtv != nil {
		rh = newMem(8)
		rh.u64(0, rtv.cpu)
		defer rh.free()
	}
	if dsv != nil {
		dh = newMem(8)
		dh.u64(0, dsv.cpu)
		defer dh.free()
	}
	{
		var rp0, dp0 uintptr
		if rh != nil {
			rp0 = rh.addr(0)
		}
		if dh != nil {
			dp0 = dh.addr(0)
		}
		f.list.call(46, uintptr(len(rp.Colors)), rp0, 1, dp0) // OMSetRenderTargets
	}
	if len(rp.Draws) > 0 {
		d.setHeaps(f, h)
	}
	for i := range rp.Draws {
		if err := d.encodeDraw(f, &rp.Draws[i], h); err != nil {
			return err
		}
	}
	// Resolve the multisampled attachments.
	for _, c := range rp.Colors {
		if c.Resolve == nil {
			continue
		}
		src, dst := c.View.Texture.(*texture), c.Resolve.Texture.(*texture)
		f.transition(src.res, &src.state, stateResolveSource)
		f.transition(dst.res, &dst.state, stateResolveDest)
		f.flushBarriers(d)
		f.list.call(19, uintptr(dst.res), uintptr(dst.subresource(c.Resolve.BaseMip, c.Resolve.BaseLayer, 0)),
			uintptr(src.res), uintptr(src.subresource(c.View.BaseMip, c.View.BaseLayer, 0)), uintptr(src.fi.srv)) // ResolveSubresource
	}
	return nil
}

// encodeDraw records one draw with the state it carries.
func (d *device) encodeDraw(f *frame, dr *driver.Draw, h *heapUse) error {
	p := dr.Pipeline.(*gfxPipeline)
	var u useList
	collectUses(&u, &p.rootState, dr.Groups, true)
	for _, vb := range dr.VertexBuffers {
		u.buffer(vb.Buffer.(*buffer), stateVertex)
	}
	indexed := dr.Kind == driver.DrawIndexed || dr.Kind == driver.DrawIndexedIndirect
	if indexed && dr.Index != nil {
		u.buffer(dr.Index.Buffer.(*buffer), stateIndex)
	}
	if dr.Indirect != nil {
		u.buffer(dr.Indirect.(*buffer), stateIndirect)
	}
	u.apply(f)
	f.flushBarriers(d)

	cut := 0
	if p.restart {
		cut = 2
		if indexed && dr.Index != nil && dr.Index.Format == driver.IndexUint16 {
			cut = 1
		}
	}
	f.list.call(30, uintptr(p.rootSig)) // SetGraphicsRootSignature
	f.list.call(25, uintptr(p.pso[cut]))
	f.list.call(20, uintptr(p.topology)) // IASetPrimitiveTopology
	d.bindResources(f, &p.rootState, graphicsSlots, dr.Groups, dr.Push, h)

	vp := newMem(24)
	vp.f32(0, dr.Viewport.X)
	vp.f32(4, dr.Viewport.Y)
	vp.f32(8, dr.Viewport.Width)
	vp.f32(12, dr.Viewport.Height)
	vp.f32(16, dr.Viewport.MinDepth)
	vp.f32(20, dr.Viewport.MaxDepth)
	f.list.call(21, 1, vp.addr(0)) // RSSetViewports
	vp.free()
	sc := newMem(16)
	sc.u32(0, dr.Scissor.X)
	sc.u32(4, dr.Scissor.Y)
	sc.u32(8, dr.Scissor.X+dr.Scissor.Width)
	sc.u32(12, dr.Scissor.Y+dr.Scissor.Height)
	f.list.call(22, 1, sc.addr(0)) // RSSetScissorRects
	sc.free()
	bc := newMem(16)
	for k := 0; k < 4; k++ {
		bc.f32(4*k, dr.BlendConstant[k])
	}
	f.list.call(23, bc.addr(0)) // OMSetBlendFactor
	bc.free()
	f.list.call(24, uintptr(dr.StencilRef)) // OMSetStencilRef

	if n := len(dr.VertexBuffers); n > 0 {
		views := newMem(16 * n)
		for i, vb := range dr.VertexBuffers {
			b := vb.Buffer.(*buffer)
			views.u64(16*i, b.gpu+vb.Offset)
			views.u32(16*i+8, uint32(min(vb.Size, math.MaxUint32)))
			if i < len(p.strides) {
				views.u32(16*i+12, p.strides[i])
			}
		}
		f.list.call(44, 0, uintptr(n), views.addr(0)) // IASetVertexBuffers
		views.free()
	}
	if indexed && dr.Index != nil {
		b := dr.Index.Buffer.(*buffer)
		iv := newMem(16)
		iv.u64(0, b.gpu+dr.Index.Offset)
		iv.u32(8, uint32(min(dr.Index.Size, math.MaxUint32)))
		if dr.Index.Format == driver.IndexUint16 {
			iv.u32(12, dxgiFormatR16Uint)
		} else {
			iv.u32(12, dxgiFormatR32Uint)
		}
		f.list.call(43, iv.addr(0)) // IASetIndexBuffer
		iv.free()
	}

	switch dr.Kind {
	case driver.DrawDirect:
		f.list.call(12, uintptr(dr.Count), uintptr(dr.Instances), uintptr(dr.First), uintptr(dr.FirstInstance)) // DrawInstanced
	case driver.DrawIndexed:
		f.list.call(13, uintptr(dr.Count), uintptr(dr.Instances), uintptr(dr.First), uintptr(uint32(dr.BaseVertex)), uintptr(dr.FirstInstance)) // DrawIndexedInstanced
	case driver.DrawIndirect, driver.DrawIndexedIndirect:
		kind, size := uint32(indirectDraw), uint32(driver.DrawIndirectArgsSize)
		if dr.Kind == driver.DrawIndexedIndirect {
			kind, size = indirectDrawIndexed, driver.DrawIndexedIndirectArgsSize
		}
		sig, err := d.signature(kind, size)
		if err != nil {
			return err
		}
		stride := uint64(dr.Stride)
		if stride == 0 {
			stride = uint64(size)
		}
		ib := dr.Indirect.(*buffer)
		for i := uint32(0); i < dr.DrawCount; i++ {
			f.list.call(59, uintptr(sig), 1, uintptr(ib.res), uintptr(dr.IndirectOffset+uint64(i)*stride), 0, 0) // ExecuteIndirect
		}
	}
	// A draw sees every write of the ones before it.
	if layoutWrites(p.layout) {
		f.uavBarrier()
	}
	return nil
}
