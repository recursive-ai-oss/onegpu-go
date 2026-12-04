//go:build (linux && (amd64 || arm64)) || windows

package vulkan

import (
	"context"
	"fmt"
	"runtime"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
)

// Textures live in one image layout, VK_IMAGE_LAYOUT_GENERAL, from creation on. Vulkan 1.3 12.4 allows GENERAL for
// every use a texture has here (sampled and storage descriptors, transfer source and destination), so a texture never
// needs a per-use transition; each command that touches one is ordered by the full barriers around it (see
// recordPass and the copy commands).

// vkFormats maps each driver format to the Vulkan format of the same name (driver/texture.go documents the layouts).
var vkFormats = [driver.FormatCount]vk.Format{
	driver.FormatR8Unorm:              vk.FormatR8Unorm,
	driver.FormatRg8Unorm:             vk.FormatR8G8Unorm,
	driver.FormatRgba8Unorm:           vk.FormatR8G8B8A8Unorm,
	driver.FormatRgba8UnormSrgb:       vk.FormatR8G8B8A8Srgb,
	driver.FormatBgra8Unorm:           vk.FormatB8G8R8A8Unorm,
	driver.FormatBgra8UnormSrgb:       vk.FormatB8G8R8A8Srgb,
	driver.FormatR16Float:             vk.FormatR16Sfloat,
	driver.FormatRg16Float:            vk.FormatR16G16Sfloat,
	driver.FormatRgba16Float:          vk.FormatR16G16B16A16Sfloat,
	driver.FormatR32Float:             vk.FormatR32Sfloat,
	driver.FormatRg32Float:            vk.FormatR32G32Sfloat,
	driver.FormatRgba32Float:          vk.FormatR32G32B32A32Sfloat,
	driver.FormatR32Uint:              vk.FormatR32Uint,
	driver.FormatRg11B10Float:         vk.FormatB10G11R11UfloatPACK32,
	driver.FormatRgb10A2Unorm:         vk.FormatA2B10G10R10UnormPACK32,
	driver.FormatDepth16Unorm:         vk.FormatD16Unorm,
	driver.FormatDepth32Float:         vk.FormatD32Sfloat,
	driver.FormatDepth32FloatStencil8: vk.FormatD32SfloatS8Uint,
	driver.FormatR8Uint:               vk.FormatR8Uint,
	driver.FormatR16Uint:              vk.FormatR16Uint,
	driver.FormatRgba8Uint:            vk.FormatR8G8B8A8Uint,
	driver.FormatRg32Uint:             vk.FormatR32G32Uint,
	driver.FormatRgba32Uint:           vk.FormatR32G32B32A32Uint,
	driver.FormatR32Sint:              vk.FormatR32Sint,
}

// vkTexture is an image with its own memory range.
type vkTexture struct {
	d      *vkDevice
	img    vk.Image
	al     *vkAllocation
	desc   driver.TextureDesc
	format vk.Format
	// aspects is every aspect of the format; sampled is the aspect a shader reads (depth only for depth-stencil).
	aspects, sampled vk.ImageAspectFlags
	features         vk.FormatFeatureFlags // optimal-tiling features of the format
	key              uint64
	closed           bool
	// external marks a swapchain image: the swapchain owns it and closing the texture does nothing.
	external bool
}

func vkAspects(f driver.Format) (all, sampled vk.ImageAspectFlags) {
	switch {
	case f.HasStencil():
		return vk.ImageAspectDepthBit | vk.ImageAspectStencilBit, vk.ImageAspectDepthBit
	case f.IsDepth():
		return vk.ImageAspectDepthBit, vk.ImageAspectDepthBit
	}
	return vk.ImageAspectColorBit, vk.ImageAspectColorBit
}

func vkImageType(dim driver.TextureDimension) vk.ImageType {
	switch dim {
	case driver.Dimension1D:
		return vk.ImageType1D
	case driver.Dimension3D:
		return vk.ImageType3D
	}
	return vk.ImageType2D
}

// vkImageLayers is the arrayLayers of the image: 3-D images have one.
func vkImageLayers(t driver.TextureDesc) uint32 {
	if t.Dimension == driver.Dimension3D {
		return 1
	}
	return max(t.Layers, 1)
}

func vkSamples(n uint32) vk.SampleCountFlags {
	// The sample count flag bits are the counts themselves (Vulkan 1.3 VkSampleCountFlagBits).
	return vk.SampleCountFlags(n)
}

// vkTextureUsage turns the usages into image usage flags. Transfer usage is added by the caller where the format allows.
func vkTextureUsage(t driver.TextureDesc) vk.ImageUsageFlags {
	var f vk.ImageUsageFlags
	u := t.Usage
	if u&driver.TextureSampled != 0 {
		f |= vk.ImageUsageSampledBit
	}
	if u&driver.TextureStorage != 0 {
		f |= vk.ImageUsageStorageBit
	}
	if u&driver.TextureRenderTarget != 0 {
		if t.Format.IsDepth() {
			f |= vk.ImageUsageDepthStencilAttachmentBit
		} else {
			f |= vk.ImageUsageColorAttachmentBit
		}
	}
	if u&driver.TextureCopySrc != 0 {
		f |= vk.ImageUsageTransferSrcBit
	}
	if u&driver.TextureCopyDst != 0 {
		f |= vk.ImageUsageTransferDstBit
	}
	return f
}

// CreateTexture implements driver.TextureDevice. The format, usage, size, mip, layer and sample limits are asked of
// the device (vkGetPhysicalDeviceImageFormatProperties) before the image is created, so a request the device cannot
// meet is a typed unsupported error rather than a driver failure.
func (d *vkDevice) CreateTexture(desc driver.TextureDesc) (driver.Texture, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("CreateTexture"); err != nil {
		return nil, err
	}
	if d.closed {
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	d.reap()
	if !desc.Format.Valid() || int(desc.Format) >= len(vkFormats) || vkFormats[desc.Format] == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityTextureFormat, Detail: "expected " + desc.Format.String() + "; actual no Vulkan format"}
	}
	t := &vkTexture{d: d, desc: desc, format: vkFormats[desc.Format]}
	t.aspects, t.sampled = vkAspects(desc.Format)
	layers := vkImageLayers(desc)
	usage := vkTextureUsage(desc)
	var flags vk.ImageCreateFlags
	if desc.Dimension == driver.DimensionCube {
		flags |= vk.ImageCreateCubeCompatibleBit
	}
	typ := vkImageType(desc.Dimension)

	var fp vk.FormatProperties
	d.in.fns.GetPhysicalDeviceFormatProperties(d.ad.pd, t.format, &fp)
	t.features = fp.OptimalTilingFeatures

	// Every texture can be the source and target of the library's own copies (WriteTexture, ReadTexture, GenerateMips)
	// where the format allows; a format that allows only the requested uses still creates.
	query := func(u vk.ImageUsageFlags) (vk.ImageFormatProperties, vk.Result) {
		var p vk.ImageFormatProperties
		r := d.in.fns.GetPhysicalDeviceImageFormatProperties(d.ad.pd, t.format, typ, vk.ImageTilingOptimal, u, flags, &p)
		return p, r
	}
	const xfer = vk.ImageUsageTransferSrcBit | vk.ImageUsageTransferDstBit
	props, r := query(usage | xfer)
	if r == vk.Success {
		usage |= xfer
	} else if r == vk.ErrorFormatNotSupported {
		props, r = query(usage)
	}
	if r == vk.ErrorFormatNotSupported {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityTextureFormat, Detail: "expected " + fmt.Sprintf("%s with usage %s", desc.Format, vkUsageNames(desc.Usage)) + "; actual the device lists no such image format"}
	}
	if r != vk.Success {
		return nil, d.fail("vkGetPhysicalDeviceImageFormatProperties", r)
	}
	limit := func(name driver.Capability, got, max uint64) error {
		return &driver.UnsupportedError{Capability: name, Limit: true, Need: got, Have: max}
	}
	if uint64(desc.Width) > uint64(props.MaxExtent.Width) || uint64(desc.Height) > uint64(props.MaxExtent.Height) || uint64(desc.Depth) > uint64(props.MaxExtent.Depth) {
		return nil, limit(driver.CapabilityTextureSize, uint64(max(desc.Width, desc.Height, desc.Depth)), uint64(max(props.MaxExtent.Width, props.MaxExtent.Height)))
	}
	if desc.Mips > props.MaxMipLevels {
		return nil, limit(driver.CapabilityTextureMips, uint64(desc.Mips), uint64(props.MaxMipLevels))
	}
	if layers > props.MaxArrayLayers {
		return nil, limit(driver.CapabilityMaxArrayLayers, uint64(layers), uint64(props.MaxArrayLayers))
	}
	samples := max(desc.Samples, 1)
	if props.SampleCounts&vkSamples(samples) == 0 {
		return nil, limit(driver.CapabilitySampleCount, uint64(samples), uint64(d.caps.MaxSampleCount))
	}
	// The largest the image can need is bounded before any driver call: the format's size over all levels and layers.
	if need := vkImageBytesBound(desc, layers); need > uint64(props.MaxResourceSize) {
		return nil, limit(driver.CapabilityTextureBytes, need, uint64(props.MaxResourceSize))
	}

	ci := vk.NewImageCreateInfo()
	ci.Flags = flags
	ci.ImageType = typ
	ci.Format = t.format
	ci.Extent = vk.Extent3D{Width: desc.Width, Height: desc.Height, Depth: desc.Depth}
	ci.MipLevels = desc.Mips
	ci.ArrayLayers = layers
	ci.Samples = vkSamples(samples)
	ci.Tiling = vk.ImageTilingOptimal
	ci.Usage = usage
	ci.SharingMode = vk.SharingModeExclusive
	ci.InitialLayout = vk.ImageLayoutUndefined
	if r := d.fns.CreateImage(d.handle, &ci, nil, &t.img); r != vk.Success {
		return nil, d.fail("vkCreateImage", r)
	}
	d.registerHandle(uint64(t.img))
	fail := func(err error) (driver.Texture, error) {
		d.fns.DestroyImage(d.handle, t.img, nil)
		d.unregisterHandle(uint64(t.img))
		return nil, err
	}
	var req vk.MemoryRequirements
	d.fns.GetImageMemoryRequirements(d.handle, t.img, &req)
	al, err := d.alloc.alloc(req, vkMemWant{preferred: vk.MemoryPropertyDeviceLocalBit}, true, false)
	if err != nil {
		return fail(fmt.Errorf("texture %dx%dx%d %s: %w", desc.Width, desc.Height, desc.Depth, desc.Format, err))
	}
	t.al = al
	mem, off := al.memory()
	if r := d.fns.BindImageMemory(d.handle, t.img, mem, vk.DeviceSize(off)); r != vk.Success {
		d.alloc.release(al)
		return fail(d.fail("vkBindImageMemory", r))
	}
	// Move every subresource to GENERAL before the first command that uses it.
	if err := d.ensureRec(); err != nil {
		d.alloc.release(al)
		return fail(err)
	}
	b := vk.NewImageMemoryBarrier()
	b.OldLayout = vk.ImageLayoutUndefined
	b.NewLayout = vk.ImageLayoutGeneral
	b.SrcQueueFamilyIndex = vk.QueueFamilyIgnored
	b.DstQueueFamilyIndex = vk.QueueFamilyIgnored
	b.Image = t.img
	b.SubresourceRange = vk.ImageSubresourceRange{AspectMask: t.aspects, LevelCount: desc.Mips, LayerCount: layers}
	b.DstAccessMask = vk.AccessMemoryReadBit | vk.AccessMemoryWriteBit
	d.fns.CmdPipelineBarrier(d.rec, vk.PipelineStageAllCommandsBit, vk.PipelineStageAllCommandsBit, 0, 0, nil, 0, nil, 1, &b)
	runtime.KeepAlive(&b)
	t.key = d.track(t.destroy)
	return t, nil
}

func vkUsageNames(u driver.TextureUsage) string {
	s := ""
	for i, n := range []string{"sampled", "storage", "render-target", "copy-src", "copy-dst"} {
		if u&(1<<i) != 0 {
			if s != "" {
				s += "|"
			}
			s += n
		}
	}
	return s
}

// vkImageBytesBound is the number of bytes of all levels and layers of the texture, as the tightly packed layout gives them.
func vkImageBytesBound(t driver.TextureDesc, layers uint32) uint64 {
	var total uint64
	w, h, dp := uint64(t.Width), uint64(t.Height), uint64(t.Depth)
	for m := uint32(0); m < t.Mips; m++ {
		total += w * h * dp
		w, h, dp = max(w/2, 1), max(h/2, 1), max(dp/2, 1)
	}
	return total * uint64(layers) * uint64(max(t.Samples, 1)) * uint64(t.Format.BytesPerTexel())
}

// destroy releases the image; d.mu is held and the GPU is done with it.
func (t *vkTexture) destroy() {
	d := t.d
	d.fns.DestroyImage(d.handle, t.img, nil)
	d.unregisterHandle(uint64(t.img))
	d.alloc.release(t.al)
}

// Close implements driver.Texture. The memory is released once the submissions that may use the texture have finished.
func (t *vkTexture) Close() error {
	if t.external {
		return nil
	}
	d := t.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !t.closed {
		t.closed = true
		d.retire(t.key)
	}
	return nil
}

// subresource is the Vulkan subresource layers of a region.
func (t *vkTexture) layers(r driver.TextureRegion, aspect vk.ImageAspectFlags) vk.ImageSubresourceLayers {
	return vk.ImageSubresourceLayers{AspectMask: aspect, MipLevel: r.Mip, BaseArrayLayer: r.Layer, LayerCount: 1}
}

// copyAspect is the aspect a buffer copy names (Vulkan 1.3 VUID-VkBufferImageCopy-aspectMask-09103: exactly one).
// A depth-stencil format has no tightly packed single-aspect layout, so its buffer copies are refused.
func (t *vkTexture) copyAspect() (vk.ImageAspectFlags, error) {
	if t.desc.Format.HasStencil() {
		return 0, &driver.UnsupportedError{Capability: driver.CapabilityTextureCopyFormat, Detail: "expected " + "a buffer copy of " + t.desc.Format.String() + "; actual a depth-stencil texel has two aspects; copy them through render passes or texture-to-texture copies"}
	}
	return t.aspects, nil
}

// ---- WriteTexture and ReadTexture ----

// WriteTexture implements driver.TextureDevice. The data goes through staging memory in chunks of whole rows.
func (d *vkDevice) WriteTexture(dst driver.Texture, r driver.TextureRegion, data []byte) error {
	return d.WriteTextureContext(context.Background(), dst, r, data)
}

// WriteTextureContext implements driver.ContextDevice; ctx ends a wait for staging memory (see WriteContext).
func (d *vkDevice) WriteTextureContext(ctx context.Context, dst driver.Texture, r driver.TextureRegion, data []byte) error {
	t := dst.(*vkTexture)
	if t.desc.Format.HasStencil() {
		return d.writeDepthStencil(ctx, t, r, data)
	}
	aspect, err := t.copyAspect()
	if err != nil {
		return err
	}
	bpt := uint64(t.desc.Format.BytesPerTexel())
	rowBytes := uint64(r.Width) * bpt
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("WriteTexture"); err != nil {
		return err
	}
	rowsPerChunk := max(vkStageChunkSize/rowBytes, 1)
	var at uint64 // bytes of data consumed
	for z := uint32(0); z < r.Depth; z++ {
		for y := uint32(0); y < r.Height; {
			rows := uint32(min(uint64(r.Height-y), rowsPerChunk))
			n := uint64(rows) * rowBytes
			if err := d.ensureRec(); err != nil {
				return err
			}
			c, off, err := d.stageAlloc(ctx, n)
			if err != nil {
				return err
			}
			copy(ffi.Bytes(c.ptr+uintptr(off), int(n)), data[at:at+n])
			d.alloc.flushRange(c.al, off, n)
			if d.recImg[t] {
				d.memBarrier(d.rec, vk.PipelineStageTransferBit, vk.PipelineStageTransferBit, vk.AccessTransferWriteBit, vk.AccessTransferWriteBit)
				clear(d.recImg)
				clear(d.recDst)
			}
			d.recImg[t] = true
			cp := vk.BufferImageCopy{
				BufferOffset:     vk.DeviceSize(off),
				ImageSubresource: t.layers(r, aspect),
				ImageOffset:      vk.Offset3D{X: int32(r.X), Y: int32(r.Y + y), Z: int32(r.Z + z)},
				ImageExtent:      vk.Extent3D{Width: r.Width, Height: rows, Depth: 1},
			}
			d.fns.CmdCopyBufferToImage(d.rec, c.buf, t.img, vk.ImageLayoutGeneral, 1, &cp)
			at += n
			y += rows
		}
	}
	return nil
}

// ReadTexture implements driver.TextureDevice.
func (d *vkDevice) ReadTexture(src driver.Texture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	t := src.(*vkTexture)
	if t.desc.Format.HasStencil() {
		return d.readDepthStencil(t, r, into)
	}
	aspect, err := t.copyAspect()
	if err != nil {
		return nil, err
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	return d.startRead("ReadTexture", uint64(len(into)), into, nil, func(buf vk.Buffer) {
		cp := vk.BufferImageCopy{
			ImageSubresource: t.layers(r, aspect),
			ImageOffset:      vk.Offset3D{X: int32(r.X), Y: int32(r.Y), Z: int32(r.Z)},
			ImageExtent:      vk.Extent3D{Width: r.Width, Height: r.Height, Depth: r.Depth},
		}
		d.fns.CmdCopyImageToBuffer(d.rec, t.img, vk.ImageLayoutGeneral, buf, 1, &cp)
	})
}

func vkViewType(v driver.TextureView) vk.ImageViewType {
	switch v.Kind {
	case driver.View1D:
		if v.LayerCount > 1 {
			return vk.ImageViewType1DArray
		}
		return vk.ImageViewType1D
	case driver.View2DArray:
		return vk.ImageViewType2DArray
	case driver.ViewCube:
		return vk.ImageViewTypeCube
	case driver.ViewCubeArray:
		return vk.ImageViewTypeCubeArray
	case driver.View3D:
		return vk.ImageViewType3D
	}
	return vk.ImageViewType2D
}

// createView makes the image view a descriptor of the view needs; d.mu is held. A depth-stencil texture is seen
// through its depth aspect, the one a shader samples (Vulkan 1.3 VUID-VkDescriptorImageInfo-imageView-01976).
func (d *vkDevice) createView(v driver.TextureView) (vk.ImageView, error) {
	t := v.Texture.(*vkTexture)
	ci := vk.NewImageViewCreateInfo()
	ci.Image = t.img
	ci.ViewType = vkViewType(v)
	ci.Format = t.format
	ci.SubresourceRange = vk.ImageSubresourceRange{AspectMask: t.sampled, BaseMipLevel: v.BaseMip, LevelCount: v.MipCount,
		BaseArrayLayer: v.BaseLayer, LayerCount: v.LayerCount}
	if t.desc.Dimension == driver.Dimension3D {
		ci.SubresourceRange.BaseArrayLayer, ci.SubresourceRange.LayerCount = 0, 1
	}
	var iv vk.ImageView
	if r := d.fns.CreateImageView(d.handle, &ci, nil, &iv); r != vk.Success {
		return 0, d.fail("vkCreateImageView", r)
	}
	d.registerHandle(uint64(iv))
	return iv, nil
}

// Depth32FloatStencil8 has no single-aspect buffer layout: Vulkan 1.3 names one aspect per buffer-image copy, and the
// driver layout (driver/texture.go) interleaves the aspects at 8 bytes a texel (float depth, stencil, three padding
// bytes). WriteTexture and ReadTexture therefore move a depth plane (4 bytes a texel) and a stencil plane (1 byte)
// through staging and interleave them on the host.

// writeDepthStencil writes data, in rows chunks like WriteTexture.
func (d *vkDevice) writeDepthStencil(ctx context.Context, t *vkTexture, r driver.TextureRegion, data []byte) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("WriteTexture"); err != nil {
		return err
	}
	rowTexels := uint64(r.Width)
	rowsPerChunk := max(vkStageChunkSize/(rowTexels*5+8), 1)
	var at uint64
	for z := uint32(0); z < r.Depth; z++ {
		for y := uint32(0); y < r.Height; {
			rows := uint32(min(uint64(r.Height-y), rowsPerChunk))
			texels := uint64(rows) * rowTexels
			if err := d.ensureRec(); err != nil {
				return err
			}
			c, off, err := d.stageAlloc(ctx, texels*5+4)
			if err != nil {
				return err
			}
			plane := ffi.Bytes(c.ptr+uintptr(off), int(texels*5+4))
			for i := uint64(0); i < texels; i++ {
				src := data[at+8*i:]
				copy(plane[4*i:4*i+4], src[:4])
				plane[texels*4+i] = src[4]
			}
			d.alloc.flushRange(c.al, off, texels*5+4)
			if d.recImg[t] {
				d.memBarrier(d.rec, vk.PipelineStageTransferBit, vk.PipelineStageTransferBit, vk.AccessTransferWriteBit, vk.AccessTransferWriteBit)
				clear(d.recImg)
				clear(d.recDst)
			}
			d.recImg[t] = true
			var cp [2]vk.BufferImageCopy
			for k, a := range [2]vk.ImageAspectFlags{vk.ImageAspectDepthBit, vk.ImageAspectStencilBit} {
				cp[k] = vk.BufferImageCopy{
					BufferOffset:     vk.DeviceSize(off + uint64(k)*texels*4),
					ImageSubresource: t.layers(r, a),
					ImageOffset:      vk.Offset3D{X: int32(r.X), Y: int32(r.Y + y), Z: int32(r.Z + z)},
					ImageExtent:      vk.Extent3D{Width: r.Width, Height: rows, Depth: 1},
				}
			}
			d.fns.CmdCopyBufferToImage(d.rec, c.buf, t.img, vk.ImageLayoutGeneral, 2, &cp[0])
			runtime.KeepAlive(&cp)
			at += 8 * texels
			y += rows
		}
	}
	return nil
}

// readDepthStencil reads the region as a depth plane then a stencil plane and interleaves them into into.
func (d *vkDevice) readDepthStencil(t *vkTexture, r driver.TextureRegion, into []byte) (driver.Pending, error) {
	texels := uint64(r.Width) * uint64(r.Height) * uint64(r.Depth)
	d.mu.Lock()
	defer d.mu.Unlock()
	unpack := func(dst, src []byte) {
		for i := uint64(0); i < texels; i++ {
			o := dst[8*i : 8*i+8]
			copy(o[:4], src[4*i:4*i+4])
			o[4], o[5], o[6], o[7] = src[texels*4+i], 0, 0, 0
		}
	}
	return d.startRead("ReadTexture", texels*5, into, unpack, func(buf vk.Buffer) {
		var cp [2]vk.BufferImageCopy
		for k, a := range [2]vk.ImageAspectFlags{vk.ImageAspectDepthBit, vk.ImageAspectStencilBit} {
			cp[k] = vk.BufferImageCopy{
				BufferOffset:     vk.DeviceSize(uint64(k) * texels * 4),
				ImageSubresource: t.layers(r, a),
				ImageOffset:      vk.Offset3D{X: int32(r.X), Y: int32(r.Y), Z: int32(r.Z)},
				ImageExtent:      vk.Extent3D{Width: r.Width, Height: r.Height, Depth: r.Depth},
			}
		}
		d.fns.CmdCopyImageToBuffer(d.rec, t.img, vk.ImageLayoutGeneral, buf, 2, &cp[0])
		runtime.KeepAlive(&cp)
	})
}
