package cpu

import (
	"errors"
	"fmt"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/texel"
)

// Textures live in host memory as one byte slice per (level, layer); see internal/texel. Copies, writes and reads happen
// under the device lock, in submission order, so they are ordered with buffer work and compute passes.

var _ driver.TextureDevice = (*device)(nil)

type texture struct {
	dev  *device
	img  *texel.Image
	desc driver.TextureDesc
}

func (t *texture) Close() error { return nil }

type sampler struct{ s *texel.Sampler }

func (*sampler) Close() error { return nil }

func (d *device) CreateTexture(desc driver.TextureDesc) (driver.Texture, error) {
	img, err := texel.NewImage(desc)
	if err != nil {
		if errors.Is(err, texel.ErrTooLarge) {
			return nil, fmt.Errorf("%w: a %dx%dx%d texture of %d levels and %d layers takes more than %d bytes", driver.ErrOutOfMemory,
				desc.Width, desc.Height, desc.Depth, desc.Mips, desc.Layers, texel.MaxBytes)
		}
		return nil, err
	}
	return &texture{dev: d, img: img, desc: desc}, nil
}

func (d *device) CreateSampler(desc driver.SamplerDesc) (driver.Sampler, error) {
	return &sampler{s: texel.NewSampler(desc)}, nil
}

func (d *device) WriteTexture(dst driver.Texture, r driver.TextureRegion, data []byte) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	dst.(*texture).img.WriteRegion(r, data)
	return nil
}

func (d *device) ReadTexture(src driver.Texture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	src.(*texture).img.ReadRegion(r, into)
	return donePending{closedChan}, nil
}

// submitTexture runs a texture command; d.mu is held. It reports false for a command that is not a texture command.
func (d *device) submitTexture(c driver.Command) (bool, error) {
	switch c := c.(type) {
	case driver.CopyBufferToTexture:
		img := c.Dst.(*texture).img
		buf := c.Src.(*buffer)
		n := texel.StridedSize(c.Region, img.BPT, c.Layout.BytesPerRow, c.Layout.RowsPerImage)
		tmp := make([]byte, n)
		getBytes(buf.words, c.Layout.Offset, tmp)
		img.WriteRegionStrided(c.Region, tmp, c.Layout.BytesPerRow, c.Layout.RowsPerImage)
	case driver.CopyTextureToBuffer:
		img := c.Src.(*texture).img
		buf := c.Dst.(*buffer)
		n := texel.StridedSize(c.Region, img.BPT, c.Layout.BytesPerRow, c.Layout.RowsPerImage)
		tmp := make([]byte, n)
		// Bytes between rows that the copy does not write keep the buffer's old contents.
		getBytes(buf.words, c.Layout.Offset, tmp)
		img.ReadRegionStrided(c.Region, tmp, c.Layout.BytesPerRow, c.Layout.RowsPerImage)
		putBytes(buf.words, c.Layout.Offset, tmp)
	case driver.CopyTexture:
		src, dst := c.Src.(*texture).img, c.Dst.(*texture).img
		for _, r := range c.Regions {
			texel.CopyRegion(dst, r.Dst, src, r.Src)
		}
	case driver.GenerateMips:
		c.Texture.(*texture).img.GenerateMips()
	default:
		return false, nil
	}
	return true, nil
}
