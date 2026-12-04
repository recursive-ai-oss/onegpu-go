//go:build darwin && arm64

package metal

import (
	"fmt"
	"math"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

// MTLPixelFormat values (MTLPixelFormat.h).
var mtlPixelFormats = [driver.FormatCount]uintptr{
	driver.FormatR8Unorm:              10,
	driver.FormatRg8Unorm:             30,
	driver.FormatRgba8Unorm:           70,
	driver.FormatRgba8UnormSrgb:       71,
	driver.FormatBgra8Unorm:           80,
	driver.FormatBgra8UnormSrgb:       81,
	driver.FormatR16Float:             25,
	driver.FormatRg16Float:            65,
	driver.FormatRgba16Float:          115,
	driver.FormatR32Float:             55,
	driver.FormatRg32Float:            105,
	driver.FormatRgba32Float:          125,
	driver.FormatR32Uint:              53,
	driver.FormatRg11B10Float:         92,
	driver.FormatRgb10A2Unorm:         90,
	driver.FormatDepth16Unorm:         250,
	driver.FormatDepth32Float:         252,
	driver.FormatDepth32FloatStencil8: 260,
	driver.FormatR8Uint:               13,
	driver.FormatR16Uint:              23,
	driver.FormatRgba8Uint:            73,
	driver.FormatRg32Uint:             103,
	driver.FormatRgba32Uint:           123,
	driver.FormatR32Sint:              54,
}

// MTLTextureType values (MTLTexture.h).
const (
	mtlTex1D      = 0
	mtlTex1DArray = 1
	mtlTex2D      = 2
	mtlTex2DArray = 3
	mtlTex2DMS    = 4
	mtlTexCube    = 5
	mtlTexCubeArr = 6
	mtlTex3D      = 7
)

// MTLTextureUsage bits.
const (
	mtlUsageRead       = 1
	mtlUsageWrite      = 2
	mtlUsageRender     = 4
	mtlUsagePixelView  = 16
	mtlBlitDepthFromDS = 1 // MTLBlitOptionDepthFromDepthStencil
	mtlBlitStencilFrom = 2 // MTLBlitOptionStencilFromDepthStencil
)

type mtlTexture struct {
	d    *mtlDevice
	id   objc.ID
	desc driver.TextureDesc
	typ  uintptr
}

// textureType is the Metal type of a texture made from desc.
func textureType(desc driver.TextureDesc) uintptr {
	switch desc.Dimension {
	case driver.Dimension1D:
		if desc.Layers > 1 {
			return mtlTex1DArray
		}
		return mtlTex1D
	case driver.DimensionCube:
		if desc.Layers > 6 {
			return mtlTexCubeArr
		}
		return mtlTexCube
	case driver.Dimension3D:
		return mtlTex3D
	}
	switch {
	case desc.Samples > 1:
		return mtlTex2DMS
	case desc.Layers > 1:
		return mtlTex2DArray
	}
	return mtlTex2D
}

// CreateTexture implements driver.TextureDevice. Every texture lives in private storage: Apple GPUs lay textures out for
// themselves, and the host moves texels with blits.
func (d *mtlDevice) CreateTexture(desc driver.TextureDesc) (driver.Texture, error) {
	if err := d.lostError("CreateTexture"); err != nil {
		return nil, err
	}
	t := &mtlTexture{d: d, desc: desc, typ: textureType(desc)}
	objc.Pool(func() {
		td := objc.Msg(objc.Class("MTLTextureDescriptor"), sNew)
		defer objc.Release(td)
		objc.Msg(td, sSetTexType, t.typ)
		objc.Msg(td, sSetPixFmt, mtlPixelFormats[desc.Format])
		objc.Msg(td, sSetWidth, uintptr(desc.Width))
		objc.Msg(td, sSetHeight, uintptr(desc.Height))
		objc.Msg(td, sSetDepth, uintptr(desc.Depth))
		objc.Msg(td, sSetMips, uintptr(desc.Mips))
		objc.Msg(td, sSetSamples, uintptr(desc.Samples))
		layers := desc.Layers
		if desc.Dimension == driver.DimensionCube {
			layers /= 6
		} else if desc.Dimension == driver.Dimension3D {
			layers = 1
		}
		objc.Msg(td, sSetArrayLen, uintptr(layers))
		usage := uintptr(mtlUsageRead | mtlUsagePixelView)
		if desc.Usage&driver.TextureStorage != 0 {
			usage |= mtlUsageWrite
		}
		if desc.Usage&driver.TextureRenderTarget != 0 {
			usage |= mtlUsageRender
		}
		objc.Msg(td, sSetUsage, usage)
		objc.Msg(td, sSetStorage, mtlStoragePrivate>>4)
		t.id = objc.Msg(d.dev, sNewTexture, td)
		if t.id != 0 && desc.Label != "" {
			s := objc.NewString([]byte(desc.Label))
			objc.Msg(t.id, sSetLabel, s)
			objc.Release(s)
		}
	})
	if t.id == 0 {
		return nil, fmt.Errorf("metal: cannot create a %dx%d %s texture: %w", desc.Width, desc.Height, desc.Format, driver.ErrOutOfMemory)
	}
	d.own(t.id, fmt.Sprintf("texture %dx%d %s", desc.Width, desc.Height, desc.Format))
	return t, nil
}

// Close implements driver.Texture.
func (t *mtlTexture) Close() error {
	t.d.disown(t.id)
	return nil
}

// viewType is the Metal type a view of kind k presents; multisample textures keep theirs.
func (t *mtlTexture) viewType(k driver.ViewKind) uintptr {
	switch k {
	case driver.View1D:
		return mtlTex1D
	case driver.View2D:
		if t.desc.Samples > 1 {
			return mtlTex2DMS
		}
		return mtlTex2D
	case driver.View2DArray:
		return mtlTex2DArray
	case driver.ViewCube:
		return mtlTexCube
	case driver.ViewCubeArray:
		return mtlTexCubeArr
	case driver.View3D:
		return mtlTex3D
	}
	return t.typ
}

// viewObject returns the texture object a shader binds for the view: the texture itself when the view is all of it with
// its own type, else a new texture view (owned is true then; inside a pool).
func (d *mtlDevice) viewObject(v driver.TextureView) (id objc.ID, owned bool, err error) {
	t := v.Texture.(*mtlTexture)
	typ := t.viewType(v.Kind)
	layers := t.desc.Layers
	if t.desc.Dimension == driver.Dimension3D {
		layers = 1
	}
	if typ == t.typ && v.BaseMip == 0 && v.MipCount == t.desc.Mips && v.BaseLayer == 0 && v.LayerCount == layers {
		return t.id, false, nil
	}
	lv := nsRange{uintptr(v.BaseMip), uintptr(v.MipCount)}
	sl := nsRange{uintptr(v.BaseLayer), uintptr(v.LayerCount)}
	id = objc.Msg(t.id, sNewView, mtlPixelFormats[t.desc.Format], typ, lv.loc, lv.n, sl.loc, sl.n)
	if id == 0 {
		return 0, false, fmt.Errorf("metal: cannot make a %s view of a %s texture: %w", v.Kind, t.desc.Dimension, driver.ErrCommandFailed)
	}
	return id, true, nil
}

// ---- samplers ----

type mtlSampler struct {
	d  *mtlDevice
	id objc.ID
}

// MTLSamplerAddressMode values.
var mtlAddress = [...]uintptr{driver.AddressClamp: 0, driver.AddressRepeat: 2, driver.AddressMirror: 3}

// MTLCompareFunction values for driver.CompareNever.. (CompareNone is not set).
var mtlCompare = [...]uintptr{driver.CompareNever: 0, driver.CompareLess: 1, driver.CompareEqual: 2, driver.CompareLessEqual: 3,
	driver.CompareGreater: 4, driver.CompareNotEqual: 5, driver.CompareGreaterEqual: 6, driver.CompareAlways: 7}

// CreateSampler implements driver.TextureDevice.
func (d *mtlDevice) CreateSampler(desc driver.SamplerDesc) (driver.Sampler, error) {
	if err := d.lostError("CreateSampler"); err != nil {
		return nil, err
	}
	s := &mtlSampler{d: d}
	objc.Pool(func() {
		sd := objc.Msg(objc.Class("MTLSamplerDescriptor"), sNew)
		defer objc.Release(sd)
		objc.Msg(sd, sSetMinFilter, uintptr(desc.Min))
		objc.Msg(sd, sSetMagFilter, uintptr(desc.Mag))
		objc.Msg(sd, sSetMipFilter, uintptr(desc.Mip)+1) // MTLSamplerMipFilterNearest is 1, Linear 2
		objc.Msg(sd, sSetAddrS, mtlAddress[desc.AddressU])
		objc.Msg(sd, sSetAddrT, mtlAddress[desc.AddressV])
		objc.Msg(sd, sSetAddrR, mtlAddress[desc.AddressW])
		if desc.Compare != driver.CompareNone {
			objc.Msg(sd, sSetCompare, mtlCompare[desc.Compare])
		}
		if a := uintptr(math.Round(float64(desc.MaxAnisotropy))); a > 1 {
			objc.Msg(sd, sSetAniso, a)
		}
		objc.MsgF(sd, sSetLodMin, nil, desc.MinLod)
		objc.MsgF(sd, sSetLodMax, nil, desc.MaxLod)
		s.id = objc.Msg(d.dev, sNewSampler, sd)
	})
	if s.id == 0 {
		return nil, fmt.Errorf("metal: cannot create a sampler: %w", driver.ErrOutOfMemory)
	}
	d.own(s.id, "sampler")
	return s, nil
}

// Close implements driver.Sampler.
func (s *mtlSampler) Close() error {
	s.d.disown(s.id)
	return nil
}

// ---- copies ----

func (r mtlRegionOf) origin() mtlOrigin { return mtlOrigin{uintptr(r.X), uintptr(r.Y), uintptr(r.Z)} }
func (r mtlRegionOf) size() mtlSize {
	return mtlSize{uintptr(r.Width), uintptr(r.Height), uintptr(r.Depth)}
}

type mtlRegionOf driver.TextureRegion

// slice is the Metal array slice of the region: layers number the faces of cubes one after the other, as Metal does.
func (r mtlRegionOf) slice() uintptr { return uintptr(r.Layer) }

// encodeTexture records the texture commands; inside a pool.
func (d *mtlDevice) encodeTexture(cb objc.ID, c driver.Command) error {
	switch c := c.(type) {
	case driver.CopyBufferToTexture:
		if c.Dst.(*mtlTexture).desc.Format == driver.FormatDepth32FloatStencil8 {
			return mtlDepthStencilCopy()
		}
		enc := objc.Msg(cb, sBlitEncoder)
		d.blitBufferToTexture(enc, c.Src.(*mtlBuffer).id, c.Layout, c.Dst.(*mtlTexture), c.Region)
		objc.Msg(enc, sEndEncoding)
	case driver.CopyTextureToBuffer:
		if c.Src.(*mtlTexture).desc.Format == driver.FormatDepth32FloatStencil8 {
			return mtlDepthStencilCopy()
		}
		enc := objc.Msg(cb, sBlitEncoder)
		d.blitTextureToBuffer(enc, c.Src.(*mtlTexture), c.Region, c.Dst.(*mtlBuffer).id, c.Layout)
		objc.Msg(enc, sEndEncoding)
	case driver.CopyTexture:
		src, dst := c.Src.(*mtlTexture), c.Dst.(*mtlTexture)
		for _, r := range c.Regions {
			enc := objc.Msg(cb, sBlitEncoder)
			so, ss := mtlRegionOf(r.Src).origin(), mtlRegionOf(r.Src).size()
			do := mtlRegionOf(r.Dst).origin()
			objc.Msg(enc, sCopyTexTex, src.id, mtlRegionOf(r.Src).slice(), uintptr(r.Src.Mip),
				uintptr(unsafe.Pointer(&so)), uintptr(unsafe.Pointer(&ss)),
				dst.id, mtlRegionOf(r.Dst).slice(), uintptr(r.Dst.Mip), uintptr(unsafe.Pointer(&do)))
			objc.Msg(enc, sEndEncoding)
		}
	case driver.GenerateMips:
		enc := objc.Msg(cb, sBlitEncoder)
		objc.Msg(enc, sGenMips, c.Texture.(*mtlTexture).id)
		objc.Msg(enc, sEndEncoding)
	default:
		return fmt.Errorf("metal: command %T is not supported by this backend yet: %w", c, driver.ErrCommandFailed)
	}
	return nil
}

// mtlDepthStencilCopy is the refusal of a GPU copy between a buffer and a combined depth-stencil texture: the library's
// buffer layout interleaves the two planes in one 8-byte texel, which Metal's blits (one plane at a time) cannot read or
// write in place. The host-side WriteTexture and ReadTexture split and join the planes themselves.
func mtlDepthStencilCopy() error {
	return &driver.UnsupportedError{Capability: driver.CapabilityDepthStencilBufferCopy, Detail: "expected a buffer copy of the interleaved depth and stencil planes; actual Metal copies one plane at a time"}
}

func (d *mtlDevice) blitBufferToTexture(enc, buf objc.ID, l driver.BufferTextureCopy, t *mtlTexture, r driver.TextureRegion) {
	rr := mtlRegionOf(r)
	sz, org := rr.size(), rr.origin()
	bpi := uintptr(l.BytesPerRow * l.RowsPerImage)
	objc.Msg(enc, sCopyBufTex, buf, uintptr(l.Offset), uintptr(l.BytesPerRow), bpi,
		uintptr(unsafe.Pointer(&sz)), t.id, rr.slice(), uintptr(r.Mip), uintptr(unsafe.Pointer(&org)))
}

func (d *mtlDevice) blitTextureToBuffer(enc objc.ID, t *mtlTexture, r driver.TextureRegion, buf objc.ID, l driver.BufferTextureCopy) {
	rr := mtlRegionOf(r)
	sz, org := rr.size(), rr.origin()
	bpi := uintptr(l.BytesPerRow * l.RowsPerImage)
	objc.Msg(enc, sCopyTexBuf, t.id, rr.slice(), uintptr(r.Mip), uintptr(unsafe.Pointer(&org)), uintptr(unsafe.Pointer(&sz)),
		buf, uintptr(l.Offset), uintptr(l.BytesPerRow), bpi)
}

// tightLayout is the packed buffer layout of a region of texture t.
func tightLayout(t *mtlTexture, r driver.TextureRegion) driver.BufferTextureCopy {
	bpr := uint64(r.Width) * uint64(t.desc.Format.BytesPerTexel())
	return driver.BufferTextureCopy{BytesPerRow: bpr, RowsPerImage: uint64(r.Height)}
}

// WriteTexture implements driver.TextureDevice: a staging buffer and a blit on the queue, which orders the write with
// every other submission.
func (d *mtlDevice) WriteTexture(dst driver.Texture, r driver.TextureRegion, data []byte) error {
	if err := d.lostError("WriteTexture"); err != nil {
		return err
	}
	t := dst.(*mtlTexture)
	if t.desc.Format == driver.FormatDepth32FloatStencil8 {
		return d.writeDepthStencil(t, r, data)
	}
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		st := objc.Msg(d.dev, sNewBufferBytes, uintptr(unsafe.Pointer(&data[0])), uintptr(len(data)), mtlStorageShared)
		if st == 0 {
			err = fmt.Errorf("metal: cannot allocate %d bytes of staging: %w", len(data), driver.ErrOutOfMemory)
			return
		}
		defer objc.Release(st)
		cb := d.newCommandBuffer()
		enc := objc.Msg(cb, sBlitEncoder)
		d.blitBufferToTexture(enc, st, tightLayout(t, r), t, r)
		objc.Msg(enc, sEndEncoding)
		d.commit(cb)
	})
	return err
}

// writeDepthStencil writes a region of a combined depth-stencil texture from the library's 8-byte texels (float32 depth,
// uint8 stencil, three bytes of padding): the planes are split on the host and copied one at a time.
func (d *mtlDevice) writeDepthStencil(t *mtlTexture, r driver.TextureRegion, data []byte) error {
	n := int(r.Width) * int(r.Height) * int(r.Depth)
	depth, stencil := make([]byte, 4*n), make([]byte, n)
	for i := 0; i < n; i++ {
		copy(depth[4*i:4*i+4], data[8*i:8*i+4])
		stencil[i] = data[8*i+4]
	}
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		sd := objc.Msg(d.dev, sNewBufferBytes, uintptr(unsafe.Pointer(&depth[0])), uintptr(len(depth)), mtlStorageShared)
		ss := objc.Msg(d.dev, sNewBufferBytes, uintptr(unsafe.Pointer(&stencil[0])), uintptr(len(stencil)), mtlStorageShared)
		defer objc.Release(sd)
		defer objc.Release(ss)
		if sd == 0 || ss == 0 {
			err = fmt.Errorf("metal: cannot allocate staging: %w", driver.ErrOutOfMemory)
			return
		}
		cb := d.newCommandBuffer()
		rr := mtlRegionOf(r)
		sz, org := rr.size(), rr.origin()
		for _, p := range []struct {
			buf   objc.ID
			bytes uint64
			opt   uintptr
		}{{sd, 4, mtlBlitDepthFromDS}, {ss, 1, mtlBlitStencilFrom}} {
			enc := objc.Msg(cb, sBlitEncoder)
			bpr := uintptr(uint64(r.Width) * p.bytes)
			objc.Msg(enc, sCopyBufTexO, p.buf, 0, bpr, bpr*uintptr(r.Height), uintptr(unsafe.Pointer(&sz)), t.id, rr.slice(), uintptr(r.Mip),
				uintptr(unsafe.Pointer(&org)), p.opt)
			objc.Msg(enc, sEndEncoding)
		}
		d.commit(cb)
	})
	return err
}

// readDepthStencil starts the read of a region of a combined depth-stencil texture, joining the planes into 8-byte texels.
func (d *mtlDevice) readDepthStencil(t *mtlTexture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	n := uint64(r.Width) * uint64(r.Height) * uint64(r.Depth)
	var sd, ss, cb objc.ID
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		sd, ss = d.stagingBuffer(4*n), d.stagingBuffer(n)
		if sd == 0 || ss == 0 {
			objc.Release(sd)
			objc.Release(ss)
			err = fmt.Errorf("metal: cannot allocate staging: %w", driver.ErrOutOfMemory)
			return
		}
		cb = d.newCommandBuffer()
		rr := mtlRegionOf(r)
		sz, org := rr.size(), rr.origin()
		for _, p := range []struct {
			buf   objc.ID
			bytes uint64
			opt   uintptr
		}{{sd, 4, mtlBlitDepthFromDS}, {ss, 1, mtlBlitStencilFrom}} {
			enc := objc.Msg(cb, sBlitEncoder)
			bpr := uintptr(uint64(r.Width) * p.bytes)
			objc.Msg(enc, sCopyTexBufO, t.id, rr.slice(), uintptr(r.Mip), uintptr(unsafe.Pointer(&org)), uintptr(unsafe.Pointer(&sz)),
				p.buf, 0, bpr, bpr*uintptr(r.Height), p.opt)
			objc.Msg(enc, sEndEncoding)
		}
		d.commit(cb)
		objc.Retain(cb)
		d.staging += 5 * n
	})
	if err != nil {
		return nil, err
	}
	p := &mtlRead{done: make(chan struct{})}
	d.readers.Add(1)
	go func() {
		defer d.readers.Done()
		defer close(p.done)
		objc.Pool(func() {
			objc.Msg(cb, sWait)
			if objc.Msg(cb, sStatus) == cbError {
				p.err = d.cbFailure("ReadTexture", cb)
			} else {
				depth, stencil := ffi.Bytes(objc.Msg(sd, sContents), int(4*n)), ffi.Bytes(objc.Msg(ss, sContents), int(n))
				for i := 0; i < int(n); i++ {
					copy(into[8*i:8*i+4], depth[4*i:4*i+4])
					into[8*i+4], into[8*i+5], into[8*i+6], into[8*i+7] = stencil[i], 0, 0, 0
				}
			}
			objc.Release(cb)
			objc.Release(sd)
			objc.Release(ss)
		})
		d.mu.Lock()
		d.staging -= 5 * n
		d.mu.Unlock()
	}()
	return p, nil
}

// ReadTexture implements driver.TextureDevice.
func (d *mtlDevice) ReadTexture(src driver.Texture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	if err := d.lostError("ReadTexture"); err != nil {
		return nil, err
	}
	t := src.(*mtlTexture)
	if t.desc.Format == driver.FormatDepth32FloatStencil8 {
		return d.readDepthStencil(t, r, into)
	}
	var st, cb objc.ID
	var err error
	objc.Pool(func() {
		d.mu.Lock()
		defer d.mu.Unlock()
		d.prune()
		if err = d.takeErr(); err != nil {
			return
		}
		st = d.stagingBuffer(uint64(len(into)))
		if st == 0 {
			err = fmt.Errorf("metal: cannot allocate %d bytes of staging: %w", len(into), driver.ErrOutOfMemory)
			return
		}
		cb = d.newCommandBuffer()
		enc := objc.Msg(cb, sBlitEncoder)
		d.blitTextureToBuffer(enc, t, r, st, tightLayout(t, r))
		objc.Msg(enc, sEndEncoding)
		d.commit(cb)
		objc.Retain(cb)
		d.staging += uint64(len(into))
	})
	if err != nil {
		return nil, err
	}
	p := &mtlRead{done: make(chan struct{})}
	n := uint64(len(into))
	d.readers.Add(1)
	go func() {
		defer d.readers.Done()
		defer close(p.done)
		p.err = d.waitRead(cb, st, into, n)
	}()
	return p, nil
}
