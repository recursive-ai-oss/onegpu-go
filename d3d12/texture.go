//go:build windows && amd64

package d3d12

import (
	"context"
	"fmt"
	"math"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/ffi"
)

// texture is a committed texture resource. The whole resource has one tracked state: every subresource is moved
// together, which is enough for the copies and bindings the driver interface expresses.
type texture struct {
	d      *device
	res    com
	desc   driver.TextureDesc
	fi     fmtInfo
	layers uint32 // array slices of the resource (1 for a 3-D texture)
	state  uint32
	bytes  uint64
	closed bool
}

func texDimension(t driver.TextureDimension) uint32 {
	switch t {
	case driver.Dimension1D:
		return dimTexture1D
	case driver.Dimension3D:
		return dimTexture3D
	}
	return dimTexture2D
}

// CreateTexture implements driver.TextureDevice.
func (d *device) CreateTexture(desc driver.TextureDesc) (driver.Texture, error) {
	if err := d.lostError("CreateTexture"); err != nil {
		return nil, err
	}
	t := &texture{d: d, desc: desc, fi: formatTable[desc.Format], layers: desc.Layers}
	if desc.Dimension == driver.Dimension3D {
		t.layers = 1
	}
	flags := uint32(0)
	if desc.Usage&driver.TextureStorage != 0 {
		flags |= resFlagUAV
	}
	if desc.Usage&driver.TextureRenderTarget != 0 {
		if desc.Format.IsDepth() {
			flags |= resFlagDepthStencil
		} else {
			flags |= resFlagRenderTarget
		}
	}
	depthOrLayers := t.layers
	if desc.Dimension == driver.Dimension3D {
		depthOrLayers = desc.Depth
	}
	rd := newMem(56)
	rd.u32(0, texDimension(desc.Dimension))
	rd.u64(16, uint64(desc.Width))
	rd.u32(24, desc.Height)
	rd.u16(28, uint16(depthOrLayers))
	rd.u16(30, uint16(desc.Mips))
	rd.u32(32, t.fi.res)
	rd.u32(36, max(desc.Samples, 1))
	rd.u32(44, layoutUnknown)
	rd.u32(48, flags)
	hp := newMem(20)
	hp.u32(0, heapDefault)
	hp.u32(12, 1)
	hp.u32(16, 1)
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		rd.free()
		hp.free()
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	var out uintptr
	r := d.dev.call(27, hp.addr(0), 0, rd.addr(0), stateCommon, 0, uintptr(unsafe.Pointer(&iidID3D12Resource)), uintptr(unsafe.Pointer(&out)))
	hp.free()
	rd.free()
	if err := check(r); err != nil {
		if h, ok := err.(hres); ok && uint32(h) == 0x8007000E {
			return nil, fmt.Errorf("d3d12: cannot allocate a texture: %w", driver.ErrOutOfMemory)
		}
		if h, ok := err.(hres); ok && uint32(h) == 0x80070057 {
			return nil, &driver.UnsupportedError{Capability: "TextureFormat", Expected: fmt.Sprintf("%s with usage %b", desc.Format, desc.Usage), Actual: "the runtime refused the description"}
		}
		return nil, d.failure("CreateCommittedResource", err)
	}
	t.res = com(out)
	if desc.Label != "" {
		setName(t.res, desc.Label)
	}
	w, h, dp := uint64(desc.Width), uint64(desc.Height), uint64(max(desc.Depth, 1))
	for m := uint32(0); m < desc.Mips; m++ {
		t.bytes += w * h * dp * uint64(desc.Format.BytesPerTexel()) * uint64(t.layers) * uint64(max(desc.Samples, 1))
		w, h, dp = max(w/2, 1), max(h/2, 1), max(dp/2, 1)
	}
	d.used += t.bytes
	d.allocs++
	return t, nil
}

// Close implements driver.Texture.
func (t *texture) Close() error {
	d := t.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if t.closed {
		return nil
	}
	t.closed = true
	d.used -= t.bytes
	d.allocs--
	res := t.res
	d.deferRelease(func() { res.release() })
	d.reclaim()
	return nil
}

// sampler is a sampler description; its descriptor is written when a dispatch uses it.
type sampler struct {
	d      *device
	filter uint32
	addr   [3]uint32
	aniso  uint32
	cmp    uint32
	minLod float32
	maxLod float32
}

func addressMode(a driver.AddressMode) uint32 {
	switch a {
	case driver.AddressRepeat:
		return addrWrap
	case driver.AddressMirror:
		return addrMirror
	}
	return addrClamp
}

// CreateSampler implements driver.TextureDevice.
func (d *device) CreateSampler(desc driver.SamplerDesc) (driver.Sampler, error) {
	if err := d.lostError("CreateSampler"); err != nil {
		return nil, err
	}
	s := &sampler{d: d, aniso: uint32(max(desc.MaxAnisotropy, 1)), minLod: desc.MinLod, maxLod: desc.MaxLod,
		addr: [3]uint32{addressMode(desc.AddressU), addressMode(desc.AddressV), addressMode(desc.AddressW)}}
	if desc.Compare != driver.CompareNone {
		s.cmp = uint32(desc.Compare) // CompareNever..CompareAlways are D3D12_COMPARISON_FUNC_NEVER..ALWAYS
	} else {
		s.cmp = cmpNever
	}
	switch {
	case desc.MaxAnisotropy > 1:
		s.filter = filterAnisotropic
	default:
		if desc.Min == driver.FilterLinear {
			s.filter |= filterMinLinear
		}
		if desc.Mag == driver.FilterLinear {
			s.filter |= filterMagLinear
		}
		if desc.Mip == driver.FilterLinear {
			s.filter |= filterMipLinear
		}
	}
	if desc.Compare != driver.CompareNone {
		s.filter |= filterComparison
	}
	if s.filter&filterMipLinear == 0 && desc.MaxAnisotropy <= 1 {
		// With a nearest mip filter the level is the clamped LOD rounded (ties down), and rounding is monotonic, so rounding the
		// bounds first gives the same level. Some hardware floors a fractional bound instead of rounding the clamped LOD.
		s.minLod, s.maxLod = roundLodTiesDown(s.minLod), roundLodTiesDown(s.maxLod)
	}
	return s, nil
}

// roundLodTiesDown is ceil(x+1/2)-1: the nearest whole level, a tie going to the lower one.
func roundLodTiesDown(x float32) float32 {
	if x > 1<<20 {
		return x
	}
	return float32(math.Ceil(float64(x)+0.5) - 1)
}

// Close implements driver.Sampler.
func (s *sampler) Close() error { return nil }

// ---- views ----

// transitionView queues the state change a view bound as kind needs.
func (d *device) transitionView(f *frame, tv driver.TextureView, kind driver.BindingKind) {
	t := tv.Texture.(*texture)
	st := uint32(stateNonPixelSRV)
	if kind == driver.BindStorageTexture {
		st = stateUAV
	}
	f.transition(t.res, &t.state, st)
}

// writeTextureView writes the shader-resource or unordered-access view of tv into the descriptor at dst.
func (d *device) writeTextureView(tv driver.TextureView, kind driver.BindingKind, dst uint64) {
	t := tv.Texture.(*texture)
	isArrayTex := t.layers > 1 || t.desc.Dimension == driver.DimensionCube
	if kind == driver.BindStorageTexture {
		m := newMem(40)
		m.u32(0, t.fi.uav)
		switch {
		case t.desc.Dimension == driver.Dimension3D:
			m.u32(4, uavTexture3D)
			m.u32(8, tv.BaseMip)
			m.u32(12, 0)
			m.u32(16, max(t.desc.Depth>>tv.BaseMip, 1))
		case t.desc.Dimension == driver.Dimension1D:
			if isArrayTex {
				m.u32(4, uavTexture1DArray)
				m.u32(8, tv.BaseMip)
				m.u32(12, tv.BaseLayer)
				m.u32(16, tv.LayerCount)
			} else {
				m.u32(4, uavTexture1D)
				m.u32(8, tv.BaseMip)
			}
		default:
			if isArrayTex {
				m.u32(4, uavTexture2DArray)
				m.u32(8, tv.BaseMip)
				m.u32(12, tv.BaseLayer)
				m.u32(16, tv.LayerCount)
			} else {
				m.u32(4, uavTexture2D)
				m.u32(8, tv.BaseMip)
			}
		}
		d.dev.call(19, uintptr(t.res), 0, m.addr(0), uintptr(dst)) // CreateUnorderedAccessView
		m.free()
		return
	}
	m := newMem(40)
	m.u32(0, t.fi.srv)
	m.u32(8, srvDefaultMapping)
	m.u32(16, tv.BaseMip)
	m.u32(20, tv.MipCount)
	switch tv.Kind {
	case driver.View1D:
		if t.layers > 1 {
			m.u32(4, srvTexture1DArray)
			m.u32(24, tv.BaseLayer)
			m.u32(28, 1)
		} else {
			m.u32(4, srvTexture1D)
		}
	case driver.View2DArray:
		m.u32(4, srvTexture2DArray)
		m.u32(24, tv.BaseLayer)
		m.u32(28, tv.LayerCount)
	case driver.ViewCube:
		if tv.BaseLayer == 0 && t.layers == 6 {
			m.u32(4, srvTextureCube)
		} else {
			m.u32(4, srvTextureCubeArr)
			m.u32(24, tv.BaseLayer)
			m.u32(28, 1)
		}
	case driver.ViewCubeArray:
		m.u32(4, srvTextureCubeArr)
		m.u32(24, tv.BaseLayer)
		m.u32(28, tv.LayerCount/6)
	case driver.View3D:
		m.u32(4, srvTexture3D)
	default: // View2D
		if t.layers > 1 {
			m.u32(4, srvTexture2DArray)
			m.u32(24, tv.BaseLayer)
			m.u32(28, 1)
		} else if t.desc.Samples > 1 {
			m.u32(4, srvTexture2DMS)
		} else {
			m.u32(4, srvTexture2D)
		}
	}
	d.dev.call(18, uintptr(t.res), m.addr(0), uintptr(dst)) // CreateShaderResourceView
	m.free()
}

// ---- copies ----

// plane is one aspect of a texture as D3D12 copies it. Depth32FloatStencil8 has two: 32-bit depth and 8-bit stencil;
// the library's 8-byte texel holds the depth at byte 0 and the stencil at byte 4.
type plane struct {
	index   uint32
	bpt     uint32 // bytes per texel of the plane
	format  dxgiFormat
	texelAt uint32 // where the plane's bytes sit inside the library's texel
}

func (t *texture) planes() []plane {
	if t.desc.Format == driver.Depth32FloatStencil8 {
		return []plane{{0, 4, dxgiDepthPlane, 0}, {1, 1, dxgiStencilPlane, 4}}
	}
	return []plane{{0, uint32(t.desc.Format.BytesPerTexel()), t.fi.copyF, 0}}
}

func (t *texture) subresource(mip, layer, plane uint32) uint32 {
	l := layer
	if t.desc.Dimension == driver.Dimension3D {
		l = 0
	}
	return mip + l*t.desc.Mips + plane*t.desc.Mips*t.layers
}

// regionLayout is the staging buffer layout of a region: per plane an offset (512-aligned), a row pitch (256-aligned)
// and the total size.
type regionLayout struct {
	off   []uint64
	pitch []uint32
	size  uint64
}

func (t *texture) layoutOf(r driver.TextureRegion) regionLayout {
	var l regionLayout
	var at uint64
	for _, p := range t.planes() {
		pitch := uint32(alignUp(uint64(r.Width)*uint64(p.bpt), textureDataPitchAlignment))
		at = alignUp(at, textureDataPlacementAlignment)
		l.off = append(l.off, at)
		l.pitch = append(l.pitch, pitch)
		at += uint64(pitch) * uint64(r.Height) * uint64(r.Depth)
	}
	l.size = at
	return l
}

// wholeSubresource reports whether the region covers the level it names.
func (t *texture) wholeSubresource(r driver.TextureRegion) bool {
	return r.X == 0 && r.Y == 0 && r.Z == 0 && r.Width == max(t.desc.Width>>r.Mip, 1) && r.Height == max(t.desc.Height>>r.Mip, 1) &&
		r.Depth == max(t.desc.Depth>>r.Mip, 1)
}

func (t *texture) checkDepthRegion(r driver.TextureRegion) error {
	if t.desc.Format.IsDepth() && !t.wholeSubresource(r) {
		return &driver.UnsupportedError{Capability: "DepthTextureCopyRegion", Expected: "a copy of a whole depth-stencil subresource", Actual: "a partial region (Direct3D 12 copies depth-stencil subresources whole)"}
	}
	return nil
}

// placed fills a D3D12_TEXTURE_COPY_LOCATION for a buffer footprint into m at off.
func placed(m *mem, off int, res com, offset uint64, format dxgiFormat, w, h, dp, pitch uint32) {
	m.ptr(off, uintptr(res))
	m.u32(off+8, copyTypePlaced)
	m.u64(off+16, offset)
	m.u32(off+24, format)
	m.u32(off+28, w)
	m.u32(off+32, h)
	m.u32(off+36, dp)
	m.u32(off+40, pitch)
}

func subresLoc(m *mem, off int, res com, sub uint32) {
	m.ptr(off, uintptr(res))
	m.u32(off+8, copyTypeSubresource)
	m.u32(off+16, sub)
}

// copyRegion records CopyTextureRegion between a texture subresource and a placed buffer footprint, in either direction.
func (t *texture) copyRegion(f *frame, r driver.TextureRegion, p plane, buf com, bufOff uint64, pitch uint32, toTexture bool) {
	loc := newMem(96)
	sub := t.subresource(r.Mip, r.Layer, p.index)
	box := newMem(24)
	if toTexture {
		subresLoc(loc, 0, t.res, sub)
		placed(loc, 48, buf, bufOff, p.format, r.Width, r.Height, r.Depth, pitch)
		box.u32(12, r.Width)
		box.u32(16, r.Height)
		box.u32(20, r.Depth)
		f.list.call(16, loc.addr(0), uintptr(r.X), uintptr(r.Y), uintptr(r.Z), loc.addr(48), box.addr(0)) // CopyTextureRegion
	} else {
		placed(loc, 0, buf, bufOff, p.format, r.Width, r.Height, r.Depth, pitch)
		subresLoc(loc, 48, t.res, sub)
		box.u32(0, r.X)
		box.u32(4, r.Y)
		box.u32(8, r.Z)
		box.u32(12, r.X+r.Width)
		box.u32(16, r.Y+r.Height)
		box.u32(20, r.Z+r.Depth)
		boxArg := box.addr(0)
		if t.desc.Format.IsDepth() {
			boxArg = 0 // a depth-stencil source is copied whole
		}
		f.list.call(16, loc.addr(0), 0, 0, 0, loc.addr(48), boxArg)
	}
	loc.free()
	box.free()
}

// WriteTexture implements driver.TextureDevice.
func (d *device) WriteTexture(dst driver.Texture, r driver.TextureRegion, data []byte) error {
	t := dst.(*texture)
	if err := t.checkDepthRegion(r); err != nil {
		return err
	}
	if len(data) == 0 {
		return nil
	}
	_, err := d.submit("WriteTexture", func(f *frame) error {
		lay := t.layoutOf(r)
		up, err := d.stagingBuffer(f, heapUpload, lay.size)
		if err != nil {
			return err
		}
		var p uintptr
		rng := newMem(16)
		if e := check(up.call(8, 0, rng.addr(0), uintptr(unsafe.Pointer(&p)))); e != nil {
			rng.free()
			return d.failure("Map", e)
		}
		rng.free()
		buf := ffi.Bytes(p, int(lay.size))
		texel := uint64(t.desc.Format.BytesPerTexel())
		for pi, pl := range t.planes() {
			for z := uint32(0); z < r.Depth; z++ {
				for y := uint32(0); y < r.Height; y++ {
					row := buf[lay.off[pi]+(uint64(z)*uint64(r.Height)+uint64(y))*uint64(lay.pitch[pi]):]
					src := data[(uint64(z)*uint64(r.Height)+uint64(y))*uint64(r.Width)*texel:]
					for x := uint32(0); x < r.Width; x++ {
						copy(row[x*pl.bpt:x*pl.bpt+pl.bpt], src[uint64(x)*texel+uint64(pl.texelAt):])
					}
				}
			}
		}
		wr := newMem(16)
		wr.u64(8, lay.size)
		up.call(9, 0, wr.addr(0))
		wr.free()
		f.transition(t.res, &t.state, stateCopyDest)
		f.flushBarriers(d)
		for pi, pl := range t.planes() {
			t.copyRegion(f, r, pl, up, lay.off[pi], lay.pitch[pi], true)
		}
		return nil
	})
	return err
}

// ReadTexture implements driver.TextureDevice.
func (d *device) ReadTexture(src driver.Texture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	t := src.(*texture)
	if err := t.checkDepthRegion(r); err != nil {
		return nil, err
	}
	if len(into) == 0 {
		return finishedRead(nil), nil
	}
	lay := t.layoutOf(r)
	size := alignUp(lay.size, 256)
	var rb com
	v, err := d.submit("ReadTexture", func(f *frame) error {
		var err error
		rb, err = d.newBuffer(heapReadback, size, 0, stateCopyDest)
		if err != nil {
			return d.failure("CreateCommittedResource", err)
		}
		d.staging += size
		f.transition(t.res, &t.state, stateCopySource)
		f.flushBarriers(d)
		for pi, pl := range t.planes() {
			t.copyRegion(f, r, pl, rb, lay.off[pi], lay.pitch[pi], false)
		}
		return nil
	})
	if err != nil {
		if rb != 0 {
			rb.release()
			d.mu.Lock()
			d.staging -= size
			d.mu.Unlock()
		}
		return nil, err
	}
	p := &pendingRead{done: make(chan struct{})}
	d.readers.Add(1)
	go func() {
		defer d.readers.Done()
		defer close(p.done)
		err := d.waitValue(context.Background(), "ReadTexture", v)
		if err == nil {
			raw := make([]byte, lay.size)
			if e := mapRead(rb, 0, raw); e != nil {
				err = d.failure("Map", e)
			} else {
				texel := uint64(t.desc.Format.BytesPerTexel())
				for i := range into {
					into[i] = 0
				}
				for pi, pl := range t.planes() {
					for z := uint32(0); z < r.Depth; z++ {
						for y := uint32(0); y < r.Height; y++ {
							row := raw[lay.off[pi]+(uint64(z)*uint64(r.Height)+uint64(y))*uint64(lay.pitch[pi]):]
							dstRow := into[(uint64(z)*uint64(r.Height)+uint64(y))*uint64(r.Width)*texel:]
							for x := uint32(0); x < r.Width; x++ {
								copy(dstRow[uint64(x)*texel+uint64(pl.texelAt):], row[x*pl.bpt:x*pl.bpt+pl.bpt])
							}
						}
					}
				}
			}
		}
		p.err = err
		d.mu.Lock()
		d.staging -= size
		d.mu.Unlock()
		rb.release()
	}()
	return p, nil
}

// encodeTexture records the texture commands of a submission; d.mu is held.
func (d *device) encodeTexture(f *frame, c driver.Command) error {
	switch c := c.(type) {
	case driver.CopyBufferToTexture:
		return d.copyBufferTexture(f, c.Src.(*buffer), c.Dst.(*texture), c.Region, c.Layout, true)
	case driver.CopyTextureToBuffer:
		return d.copyBufferTexture(f, c.Dst.(*buffer), c.Src.(*texture), c.Region, c.Layout, false)
	case driver.CopyTexture:
		return d.copyTexture(f, c)
	case driver.GenerateMips:
		return &driver.UnsupportedError{Capability: "GenerateMips", Expected: "mip generation", Actual: "not implemented on Direct3D 12 yet"}
	}
	return &driver.UnsupportedError{Capability: "Command", Expected: "a compute or copy command", Actual: fmt.Sprintf("%T", c)}
}

// copyBufferTexture copies between a buffer range of any row pitch and offset and a texture region. Direct3D 12 wants a
// 512-byte aligned offset and a 256-byte aligned pitch, so unless the caller's layout already has them the data goes
// through a scratch buffer of the aligned layout, filled or drained row by row with buffer copies.
func (d *device) copyBufferTexture(f *frame, b *buffer, t *texture, r driver.TextureRegion, l driver.BufferTextureCopy, toTexture bool) error {
	if err := t.checkDepthRegion(r); err != nil {
		return err
	}
	if t.desc.Format == driver.Depth32FloatStencil8 {
		return &driver.UnsupportedError{Capability: "Depth32FloatStencil8", Expected: "buffer copies of an interleaved depth-stencil texel", Actual: "Direct3D 12 copies the depth and stencil planes separately"}
	}
	pl := t.planes()[0]
	rowBytes := uint64(r.Width) * uint64(pl.bpt)
	direct := l.Offset%textureDataPlacementAlignment == 0 && l.BytesPerRow%textureDataPitchAlignment == 0 &&
		(r.Depth == 1 || l.RowsPerImage == uint64(r.Height)) && l.BytesPerRow <= 1<<31
	if direct {
		if toTexture {
			f.transition(b.res, &b.state, stateCopySource)
			f.transition(t.res, &t.state, stateCopyDest)
		} else {
			f.transition(b.res, &b.state, stateCopyDest)
			f.transition(t.res, &t.state, stateCopySource)
		}
		f.flushBarriers(d)
		t.copyRegion(f, r, pl, b.res, l.Offset, uint32(l.BytesPerRow), toTexture)
		return nil
	}
	pitch := uint32(alignUp(rowBytes, textureDataPitchAlignment))
	size := uint64(pitch) * uint64(r.Height) * uint64(r.Depth)
	scratch, err := d.newBuffer(heapDefault, alignUp(size, 256), 0, stateCommon)
	if err != nil {
		return d.failure("CreateCommittedResource", err)
	}
	d.staging += alignUp(size, 256)
	f.transient = append(f.transient, transient{scratch, alignUp(size, 256)})
	st := uint32(stateCommon)
	f.transition(scratch, &st, stateCopyDest)
	rows := func(toScratch bool) {
		for z := uint32(0); z < r.Depth; z++ {
			for y := uint32(0); y < r.Height; y++ {
				user := l.Offset + (uint64(z)*l.RowsPerImage+uint64(y))*l.BytesPerRow
				mine := (uint64(z)*uint64(r.Height) + uint64(y)) * uint64(pitch)
				if toScratch {
					f.list.call(15, uintptr(scratch), uintptr(mine), uintptr(b.res), uintptr(user), uintptr(rowBytes))
				} else {
					f.list.call(15, uintptr(b.res), uintptr(user), uintptr(scratch), uintptr(mine), uintptr(rowBytes))
				}
			}
		}
	}
	if toTexture {
		f.transition(b.res, &b.state, stateCopySource)
		f.flushBarriers(d)
		rows(true)
		f.transition(scratch, &st, stateCopySource)
		f.transition(t.res, &t.state, stateCopyDest)
		f.flushBarriers(d)
		t.copyRegion(f, r, pl, scratch, 0, pitch, true)
	} else {
		f.transition(t.res, &t.state, stateCopySource)
		f.flushBarriers(d)
		t.copyRegion(f, r, pl, scratch, 0, pitch, false)
		f.transition(scratch, &st, stateCopySource)
		f.transition(b.res, &b.state, stateCopyDest)
		f.flushBarriers(d)
		rows(false)
	}
	return nil
}

// copyTexture records texture-to-texture copies. A copy within one texture would need the resource in two states at once.
func (d *device) copyTexture(f *frame, c driver.CopyTexture) error {
	src, dst := c.Src.(*texture), c.Dst.(*texture)
	if src == dst {
		return &driver.UnsupportedError{Capability: "CopyWithinTexture", Expected: "a copy between regions of one texture", Actual: "Direct3D 12 cannot hold one resource in the copy-source and copy-destination states together"}
	}
	for _, rg := range c.Regions {
		if err := src.checkDepthRegion(rg.Src); err != nil {
			return err
		}
	}
	f.transition(src.res, &src.state, stateCopySource)
	f.transition(dst.res, &dst.state, stateCopyDest)
	f.flushBarriers(d)
	for _, rg := range c.Regions {
		for _, pl := range src.planes() {
			loc := newMem(96)
			subresLoc(loc, 0, dst.res, dst.subresource(rg.Dst.Mip, rg.Dst.Layer, pl.index))
			subresLoc(loc, 48, src.res, src.subresource(rg.Src.Mip, rg.Src.Layer, pl.index))
			box := newMem(24)
			box.u32(0, rg.Src.X)
			box.u32(4, rg.Src.Y)
			box.u32(8, rg.Src.Z)
			box.u32(12, rg.Src.X+rg.Src.Width)
			box.u32(16, rg.Src.Y+rg.Src.Height)
			box.u32(20, rg.Src.Z+rg.Src.Depth)
			boxArg := box.addr(0)
			if src.desc.Format.IsDepth() {
				boxArg = 0
			}
			f.list.call(16, loc.addr(0), uintptr(rg.Dst.X), uintptr(rg.Dst.Y), uintptr(rg.Dst.Z), loc.addr(48), boxArg)
			loc.free()
			box.free()
		}
	}
	return nil
}
