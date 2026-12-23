//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"runtime"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// The copy commands are recorded behind a full barrier (they run in submission order with every earlier write
// visible) and the textures stay in GENERAL layout, so no transition is needed (see texture.go). The root has checked
// every region, offset, pitch and usage (driver/texture.go).

func (t *vkTexture) copyOffset(r driver.TextureRegion) vk.Offset3D {
	return vk.Offset3D{X: int32(r.X), Y: int32(r.Y), Z: int32(r.Z)}
}

func (t *vkTexture) copyExtent(r driver.TextureRegion) vk.Extent3D {
	return vk.Extent3D{Width: r.Width, Height: r.Height, Depth: r.Depth}
}

// recordCopyBufferToTexture records c; d.mu is held and d.rec is open.
func (d *vkDevice) recordCopyBufferToTexture(c driver.CopyBufferToTexture) error {
	b, t := c.Src.(*vkBuffer), c.Dst.(*vkTexture)
	aspect, err := t.copyAspect()
	if err != nil {
		return err
	}
	bpt := uint64(t.desc.Format.BytesPerTexel())
	d.fullBarrier(d.rec)
	cp := vk.BufferImageCopy{
		BufferOffset:      vk.DeviceSize(c.Layout.Offset),
		BufferRowLength:   uint32(c.Layout.BytesPerRow / bpt),
		BufferImageHeight: uint32(c.Layout.RowsPerImage),
		ImageSubresource:  t.layers(c.Region, aspect),
		ImageOffset:       t.copyOffset(c.Region),
		ImageExtent:       t.copyExtent(c.Region),
	}
	d.fns.CmdCopyBufferToImage(d.rec, b.buf, t.img, vk.ImageLayoutGeneral, 1, &cp)
	return nil
}

// recordCopyTextureToBuffer records c; d.mu is held and d.rec is open.
func (d *vkDevice) recordCopyTextureToBuffer(c driver.CopyTextureToBuffer) error {
	t, b := c.Src.(*vkTexture), c.Dst.(*vkBuffer)
	aspect, err := t.copyAspect()
	if err != nil {
		return err
	}
	bpt := uint64(t.desc.Format.BytesPerTexel())
	d.fullBarrier(d.rec)
	cp := vk.BufferImageCopy{
		BufferOffset:      vk.DeviceSize(c.Layout.Offset),
		BufferRowLength:   uint32(c.Layout.BytesPerRow / bpt),
		BufferImageHeight: uint32(c.Layout.RowsPerImage),
		ImageSubresource:  t.layers(c.Region, aspect),
		ImageOffset:       t.copyOffset(c.Region),
		ImageExtent:       t.copyExtent(c.Region),
	}
	d.fns.CmdCopyImageToBuffer(d.rec, t.img, vk.ImageLayoutGeneral, b.buf, 1, &cp)
	return nil
}

// recordCopyTexture records c; d.mu is held and d.rec is open. Regions of one command are independent (the driver
// contract says they do not overlap), so they go in one vkCmdCopyImage.
func (d *vkDevice) recordCopyTexture(c driver.CopyTexture) {
	s, t := c.Src.(*vkTexture), c.Dst.(*vkTexture)
	d.fullBarrier(d.rec)
	regs := make([]vk.ImageCopy, len(c.Regions))
	for i, r := range c.Regions {
		regs[i] = vk.ImageCopy{
			SrcSubresource: s.layers(r.Src, s.aspects), SrcOffset: s.copyOffset(r.Src),
			DstSubresource: t.layers(r.Dst, t.aspects), DstOffset: t.copyOffset(r.Dst),
			Extent: s.copyExtent(r.Src),
		}
	}
	if len(regs) > 0 {
		d.fns.CmdCopyImage(d.rec, s.img, vk.ImageLayoutGeneral, t.img, vk.ImageLayoutGeneral, uint32(len(regs)), &regs[0])
	}
	runtime.KeepAlive(regs)
}

// recordGenerateMips records the chain of linear blits level by level (Vulkan 1.3 vkCmdBlitImage with VK_FILTER_LINEAR:
// each destination texel samples the source at its center with clamped edges); d.mu is held and d.rec is open. All
// layers of a level go in one blit. The format must allow blits and linear filtering.
func (d *vkDevice) recordGenerateMips(g driver.GenerateMips) error {
	t := g.Texture.(*vkTexture)
	const need = vk.FormatFeatureBlitSrcBit | vk.FormatFeatureBlitDstBit | vk.FormatFeatureSampledImageFilterLinearBit
	if t.features&need != need {
		return &driver.UnsupportedError{Capability: driver.CapabilityGenerateMipsFormat, Detail: "expected " + "blit and linear filtering of " + t.desc.Format.String() + "; actual the device lists no such features"}
	}
	layers := vkImageLayers(t.desc)
	w, h, dp := int32(t.desc.Width), int32(t.desc.Height), int32(t.desc.Depth)
	for m := uint32(1); m < t.desc.Mips; m++ {
		nw, nh, nd := max(w/2, 1), max(h/2, 1), max(dp/2, 1)
		d.fullBarrier(d.rec)
		bl := vk.ImageBlit{
			SrcSubresource: vk.ImageSubresourceLayers{AspectMask: t.aspects, MipLevel: m - 1, LayerCount: layers},
			SrcOffsets:     [2]vk.Offset3D{{}, {X: w, Y: h, Z: dp}},
			DstSubresource: vk.ImageSubresourceLayers{AspectMask: t.aspects, MipLevel: m, LayerCount: layers},
			DstOffsets:     [2]vk.Offset3D{{}, {X: nw, Y: nh, Z: nd}},
		}
		d.fns.CmdBlitImage(d.rec, t.img, vk.ImageLayoutGeneral, t.img, vk.ImageLayoutGeneral, 1, &bl, vk.FilterLinear)
		w, h, dp = nw, nh, nd
	}
	return nil
}
