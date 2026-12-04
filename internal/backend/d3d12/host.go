//go:build windows && amd64

package d3d12

import (
	"errors"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/texel"
)

// Some commands have no Direct3D 12 equivalent that runs on the queue: there is no blit to generate mip levels, a texture
// cannot be copy source and destination at once, and the interleaved depth-stencil texel the driver interface presents has
// to be taken apart plane by plane. They run through the host: the commands recorded before them are submitted and
// finished, the data moves through readbacks and uploads, and recording starts again behind them. The result is the one the
// queue would give; only the timing differs.

// needsHost says whether the command runs through the host.
func needsHost(c driver.Command) bool {
	switch c := c.(type) {
	case driver.GenerateMips:
		return true
	case driver.CopyBufferToTexture:
		return c.Dst.(*texture).desc.Format == driver.FormatDepth32FloatStencil8
	case driver.CopyTextureToBuffer:
		return c.Src.(*texture).desc.Format == driver.FormatDepth32FloatStencil8
	case driver.CopyTexture:
		return c.Src == c.Dst
	}
	return false
}

func (d *device) readTextureSync(t *texture, r driver.TextureRegion) ([]byte, error) {
	out := make([]byte, uint64(r.Width)*uint64(r.Height)*uint64(r.Depth)*uint64(t.desc.Format.BytesPerTexel()))
	p, err := d.ReadTexture(t, r, out)
	if err != nil {
		return nil, err
	}
	<-p.Done()
	return out, p.Err()
}

func (d *device) readBufferSync(b *buffer, off uint64, n uint64) ([]byte, error) {
	out := make([]byte, n)
	p, err := d.Read(b, off, out)
	if err != nil {
		return nil, err
	}
	<-p.Done()
	return out, p.Err()
}

// stridedSpan is the number of bytes from the first byte of a strided region to the end of its last row.
func stridedSpan(r driver.TextureRegion, rowBytes, bytesPerRow, rowsPerImage uint64) uint64 {
	return (uint64(r.Depth)-1)*rowsPerImage*bytesPerRow + (uint64(r.Height)-1)*bytesPerRow + rowBytes
}

// hostCommand runs one command that needs the host.
func (d *device) hostCommand(c driver.Command) error {
	switch c := c.(type) {
	case driver.GenerateMips:
		return d.generateMips(c.Texture.(*texture))
	case driver.CopyBufferToTexture:
		t, b, r, l := c.Dst.(*texture), c.Src.(*buffer), c.Region, c.Layout
		texelBytes := uint64(t.desc.Format.BytesPerTexel())
		rowBytes := uint64(r.Width) * texelBytes
		span, err := d.readBufferSync(b, l.Offset, stridedSpan(r, rowBytes, l.BytesPerRow, l.RowsPerImage))
		if err != nil {
			return err
		}
		tight := make([]byte, 0, rowBytes*uint64(r.Height)*uint64(r.Depth))
		for z := uint64(0); z < uint64(r.Depth); z++ {
			for y := uint64(0); y < uint64(r.Height); y++ {
				at := (z*l.RowsPerImage + y) * l.BytesPerRow
				tight = append(tight, span[at:at+rowBytes]...)
			}
		}
		return d.WriteTexture(t, r, tight)
	case driver.CopyTextureToBuffer:
		t, b, r, l := c.Src.(*texture), c.Dst.(*buffer), c.Region, c.Layout
		texelBytes := uint64(t.desc.Format.BytesPerTexel())
		rowBytes := uint64(r.Width) * texelBytes
		tight, err := d.readTextureSync(t, r)
		if err != nil {
			return err
		}
		// Only the rows are written: the bytes between them belong to the caller, so the span is read, patched and written back.
		span, err := d.readBufferSync(b, l.Offset, stridedSpan(r, rowBytes, l.BytesPerRow, l.RowsPerImage))
		if err != nil {
			return err
		}
		for z := uint64(0); z < uint64(r.Depth); z++ {
			for y := uint64(0); y < uint64(r.Height); y++ {
				at := (z*l.RowsPerImage + y) * l.BytesPerRow
				copy(span[at:at+rowBytes], tight[(z*uint64(r.Height)+y)*rowBytes:])
			}
		}
		return d.Write(b, l.Offset, span)
	case driver.CopyTexture:
		t := c.Src.(*texture)
		data := make([][]byte, len(c.Regions))
		for i, rg := range c.Regions {
			var err error
			if data[i], err = d.readTextureSync(t, rg.Src); err != nil {
				return err
			}
		}
		for i, rg := range c.Regions {
			if err := d.WriteTexture(t, rg.Dst, data[i]); err != nil {
				return err
			}
		}
		return nil
	}
	return &driver.UnsupportedError{Capability: driver.CapabilityCommand, Detail: "expected a host-run command; actual other"}
}

// generateMips fills levels 1.. of every layer from level 0 with the library's reference filter (every texel the linear
// filter of the previous level at the texel's centre, clamped edges, computed in float64 and rounded when stored).
func (d *device) generateMips(t *texture) error {
	im, err := texel.NewImage(t.desc)
	if err != nil {
		if errors.Is(err, texel.ErrTooLarge) {
			return &driver.UnsupportedError{Capability: driver.CapabilityGenerateMips, Detail: "expected a texture the host can filter; actual texture too large"}
		}
		return err
	}
	for l := uint32(0); l < t.layers; l++ {
		r := driver.TextureRegion{Mip: 0, Layer: l, Width: t.desc.Width, Height: t.desc.Height, Depth: max(t.desc.Depth, 1)}
		if t.desc.Dimension != driver.Dimension3D {
			r.Depth = 1
		}
		data, err := d.readTextureSync(t, r)
		if err != nil {
			return err
		}
		im.WriteRegion(r, data)
	}
	im.GenerateMips()
	for m := uint32(1); m < t.desc.Mips; m++ {
		for l := uint32(0); l < t.layers; l++ {
			w, h, dp := im.Level(int(m))
			r := driver.TextureRegion{Mip: m, Layer: l, Width: uint32(w), Height: uint32(h), Depth: uint32(dp)}
			buf := make([]byte, w*h*dp*t.desc.Format.BytesPerTexel())
			im.ReadRegion(r, buf)
			if err := d.WriteTexture(t, r, buf); err != nil {
				return err
			}
		}
	}
	return nil
}
