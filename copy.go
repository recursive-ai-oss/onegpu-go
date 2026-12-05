package onegpu

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// BufferLayout says how the buffer side of a copy between a buffer and a texture is laid out.
//
// The first texel row of the region is at Offset; rows are BytesPerRow apart, and for a 3-D region the depth slices are
// RowsPerImage rows apart. Zero BytesPerRow means rows follow each other with no gap (width*BytesPerTexel) and zero
// RowsPerImage means slices follow each other with no gap (height rows). Offset and BytesPerRow must be multiples of
// the texel size and Offset a multiple of 4 (Vulkan 1.3 VUID-vkCmdCopyBufferToImage-pRegions-07978 and the buffer
// offset rules of 20.4.1); BytesPerRow must hold a row and RowsPerImage a whole slice. The buffer range the copy
// touches, from Offset to the end of the last row, must lie inside the buffer.
type BufferLayout struct {
	Offset       uint64
	BytesPerRow  uint64
	RowsPerImage uint64
}

type encBufTex struct {
	buf    *Buffer
	tex    *Texture
	region TextureRegion
	layout driver.BufferTextureCopy
	toTex  bool
}

func (c encBufTex) lower(op string) (driver.Command, error) {
	if c.buf.isClosed() || c.tex.isClosed() {
		return nil, &MisuseError{Op: op, Msg: "a buffer or texture the encoder copies was closed before the submission"}
	}
	if c.toTex {
		return driver.CopyBufferToTexture{Src: c.buf.be, Dst: c.tex.be, Region: c.region, Layout: c.layout}, nil
	}
	return driver.CopyTextureToBuffer{Src: c.tex.be, Dst: c.buf.be, Region: c.region, Layout: c.layout}, nil
}

type encTexTex struct {
	src, dst *Texture
	regions  []driver.TextureCopyRegion
}

func (c encTexTex) lower(op string) (driver.Command, error) {
	if c.src.isClosed() || c.dst.isClosed() {
		return nil, &MisuseError{Op: op, Msg: "a texture the encoder copies was closed before the submission"}
	}
	return driver.CopyTexture{Src: c.src.be, Dst: c.dst.be, Regions: c.regions}, nil
}

type encMips struct{ tex *Texture }

func (c encMips) lower(op string) (driver.Command, error) {
	if c.tex.isClosed() {
		return nil, &MisuseError{Op: op, Msg: "a texture the encoder generates levels for was closed before the submission"}
	}
	return driver.GenerateMips{Texture: c.tex.be}, nil
}

// recordable checks the encoder can take a copy now and the device has textures.
func (e *Encoder) recordable(op string) error {
	if e.submitted {
		return &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	if e.passOpen() {
		return &MisuseError{Op: op, Msg: "a pass is open; end it first"}
	}
	_, err := e.dev.textureBackend(op)
	if err == nil {
		e.dev.leave()
	}
	return err
}

// resolveLayout checks a buffer layout against a region of t and returns the backend form and the byte length of the
// buffer range it touches.
func resolveLayout(op string, t *Texture, r TextureRegion, l BufferLayout) (driver.BufferTextureCopy, uint64, error) {
	bpt := uint64(t.desc.Format.BytesPerTexel())
	rowBytes := uint64(r.Width) * bpt
	bpr, rpi := l.BytesPerRow, l.RowsPerImage
	if bpr == 0 {
		bpr = rowBytes
	}
	if rpi == 0 {
		rpi = uint64(r.Height)
	}
	shape := func(arg, msg string) error { return &ShapeError{Op: op, Arg: arg, Msg: msg} }
	if l.Offset%4 != 0 || l.Offset%bpt != 0 {
		return driver.BufferTextureCopy{}, 0, shape("offset", fmt.Sprintf("%d is not a multiple of 4 and of the %d-byte texel", l.Offset, bpt))
	}
	if bpr%bpt != 0 {
		return driver.BufferTextureCopy{}, 0, shape("bytesPerRow", fmt.Sprintf("%d is not a multiple of the %d-byte texel", bpr, bpt))
	}
	if bpr < rowBytes {
		return driver.BufferTextureCopy{}, 0, shape("bytesPerRow", fmt.Sprintf("%d is less than a row of %d bytes", bpr, rowBytes))
	}
	if rpi < uint64(r.Height) {
		return driver.BufferTextureCopy{}, 0, shape("rowsPerImage", fmt.Sprintf("%d is less than the region's %d rows", rpi, r.Height))
	}
	n := (uint64(r.Depth)-1)*rpi*bpr + (uint64(r.Height)-1)*bpr + rowBytes
	return driver.BufferTextureCopy{Offset: l.Offset, BytesPerRow: bpr, RowsPerImage: rpi}, n, nil
}

// CopyBufferToTexture records a copy of buffer data into the region of dst. src needs [BufferCopySrc], dst needs
// [TextureCopyDst] and one sample; the buffer range given by layout is checked now (see [BufferLayout]).
func (e *Encoder) CopyBufferToTexture(src *Buffer, layout BufferLayout, dst *Texture, region TextureRegion) error {
	return e.bufTex("Encoder.CopyBufferToTexture", src, layout, dst, region, true)
}

// CopyTextureToBuffer records a copy of the region of src into a buffer. src needs [TextureCopySrc] and one sample,
// dst needs [BufferCopyDst]. Bytes of the buffer between rows keep their value.
func (e *Encoder) CopyTextureToBuffer(src *Texture, region TextureRegion, dst *Buffer, layout BufferLayout) error {
	return e.bufTex("Encoder.CopyTextureToBuffer", dst, layout, src, region, false)
}

func (e *Encoder) bufTex(op string, buf *Buffer, layout BufferLayout, tex *Texture, region TextureRegion, toTex bool) error {
	if err := e.recordable(op); err != nil {
		return err
	}
	d := e.dev
	texNeed, bufNeed := TextureCopySrc, BufferCopyDst
	if toTex {
		texNeed, bufNeed = TextureCopyDst, BufferCopySrc
	}
	if err := d.checkTexture(op, "texture", tex, texNeed); err != nil {
		return err
	}
	if err := notMultisampled(op, tex, "a buffer copy"); err != nil {
		return err
	}
	if err := d.checkRegion(op, tex, region); err != nil {
		return err
	}
	bl, n, err := resolveLayout(op, tex, region, layout)
	if err != nil {
		return err
	}
	if err := d.checkRange(op, buf, bl.Offset, n, bufNeed, "buffer"); err != nil {
		return err
	}
	e.cmds = append(e.cmds, encBufTex{buf: buf, tex: tex, region: region, layout: bl, toTex: toTex})
	return nil
}

// CopyTexture records a copy of the whole of src into dst: every level and layer. The two must have the same format,
// dimension, size, level count, layer count and sample count and be different textures. src needs [TextureCopySrc]
// and dst [TextureCopyDst].
func (e *Encoder) CopyTexture(src, dst *Texture) error {
	const op = "Encoder.CopyTexture"
	if err := e.recordable(op); err != nil {
		return err
	}
	d := e.dev
	if err := d.checkTexture(op, "source", src, TextureCopySrc); err != nil {
		return err
	}
	if err := d.checkTexture(op, "destination", dst, TextureCopyDst); err != nil {
		return err
	}
	if src == dst {
		return &ShapeError{Op: op, Arg: "destination", Msg: "is the source texture"}
	}
	a, b := src.desc, dst.desc
	shape := func(msg string) error { return &ShapeError{Op: op, Arg: "destination", Msg: msg} }
	switch {
	case a.Format != b.Format:
		return shape(fmt.Sprintf("has format %s, the source %s", b.Format, a.Format))
	case a.Dimension != b.Dimension:
		return shape(fmt.Sprintf("is %s, the source %s", b.Dimension, a.Dimension))
	case a.Width != b.Width || a.Height != b.Height || a.Depth != b.Depth:
		return shape(fmt.Sprintf("is %dx%dx%d, the source %dx%dx%d", b.Width, b.Height, b.Depth, a.Width, a.Height, a.Depth))
	case a.Mips != b.Mips:
		return shape(fmt.Sprintf("has %d levels, the source %d", b.Mips, a.Mips))
	case a.Layers != b.Layers:
		return shape(fmt.Sprintf("has %d layers, the source %d", b.Layers, a.Layers))
	case a.SampleCount != b.SampleCount:
		return shape(fmt.Sprintf("has %d samples, the source %d", b.SampleCount, a.SampleCount))
	}
	var regs []driver.TextureCopyRegion
	for m := uint32(0); m < a.Mips; m++ {
		for l := uint32(0); l < a.Layers; l++ {
			r := src.Level(m, l)
			regs = append(regs, driver.TextureCopyRegion{Src: r, Dst: r})
		}
	}
	e.cmds = append(e.cmds, encTexTex{src: src, dst: dst, regions: regs})
	return nil
}

// CopyTextureRegion records a copy of a box of src to a box of dst. The textures have the same format and sample
// count, the regions the same size, and when the textures are one the regions must not overlap. src needs
// [TextureCopySrc] and dst [TextureCopyDst].
func (e *Encoder) CopyTextureRegion(src *Texture, srcRegion TextureRegion, dst *Texture, dstRegion TextureRegion) error {
	const op = "Encoder.CopyTextureRegion"
	if err := e.recordable(op); err != nil {
		return err
	}
	d := e.dev
	if err := d.checkTexture(op, "source", src, TextureCopySrc); err != nil {
		return err
	}
	if err := d.checkTexture(op, "destination", dst, TextureCopyDst); err != nil {
		return err
	}
	if err := d.checkRegion(op, src, srcRegion); err != nil {
		return err
	}
	if err := d.checkRegion(op, dst, dstRegion); err != nil {
		return err
	}
	shape := func(msg string) error { return &ShapeError{Op: op, Arg: "destination", Msg: msg} }
	if src.desc.Format != dst.desc.Format {
		return shape(fmt.Sprintf("has format %s, the source %s", dst.desc.Format, src.desc.Format))
	}
	if src.desc.SampleCount != dst.desc.SampleCount {
		return shape("has another sample count than the source")
	}
	if srcRegion.Width != dstRegion.Width || srcRegion.Height != dstRegion.Height || srcRegion.Depth != dstRegion.Depth {
		return shape("region has another size than the source region")
	}
	if src == dst && srcRegion.Mip == dstRegion.Mip && srcRegion.Layer == dstRegion.Layer &&
		overlap(srcRegion.X, dstRegion.X, srcRegion.Width) && overlap(srcRegion.Y, dstRegion.Y, srcRegion.Height) && overlap(srcRegion.Z, dstRegion.Z, srcRegion.Depth) {
		return shape("overlaps the source region")
	}
	e.cmds = append(e.cmds, encTexTex{src: src, dst: dst, regions: []driver.TextureCopyRegion{{Src: srcRegion, Dst: dstRegion}}})
	return nil
}

func overlap(a, b, n uint32) bool {
	return uint64(a) < uint64(b)+uint64(n) && uint64(b) < uint64(a)+uint64(n)
}

// GenerateMips records the filling of levels 1 and up of every layer from level 0: each level is made from the one
// before it by a linear filter sampled at each texel's center with clamped edges, computed in float and rounded to the
// format (sRGB formats filter in linear light). The texture needs [TextureCopySrc] and [TextureCopyDst], more than
// a non-multisampled color format that is not an integer one (depth formats are refused). A texture with one level has
// nothing to generate and records nothing.
func (e *Encoder) GenerateMips(t *Texture) error {
	const op = "Encoder.GenerateMips"
	if err := e.recordable(op); err != nil {
		return err
	}
	if err := e.dev.checkTexture(op, "texture", t, TextureCopySrc|TextureCopyDst); err != nil {
		return err
	}
	if t.desc.Format.IsDepth() || t.desc.Format.IsInteger() {
		return &UnsupportedError{Capability: CapabilityGenerateMipsFormat, Detail: "expected a filterable color format; actual " + t.desc.Format.String()}
	}
	if err := notMultisampled(op, t, "mip generation"); err != nil {
		return err
	}
	if t.desc.Mips < 2 {
		return nil // one level has nothing to generate
	}
	e.cmds = append(e.cmds, encMips{tex: t})
	return nil
}
