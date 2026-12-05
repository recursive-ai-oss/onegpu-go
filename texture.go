package onegpu

import (
	"context"
	"errors"
	"fmt"
	"image"
	"math/bits"

	"recursiveai.org/go/onegpu/driver"
)

// Format is a texel format; see the constants. Its methods give the texel size, channels and class.
type Format = driver.Format

// The texel formats. Each has the byte layout of the Vulkan format of the same name, little-endian; texels of a texture
// are tightly packed (see [Texture]). The names follow WebGPU's spelling ("Rgba8UnormSrgb"), not Go's initialism style;
// the field [SwapchainDesc].SRGB and the Go-style names elsewhere refer to the same thing.
const (
	FormatUndefined            = driver.FormatUndefined
	FormatR8Unorm              = driver.FormatR8Unorm
	FormatRg8Unorm             = driver.FormatRg8Unorm
	FormatRgba8Unorm           = driver.FormatRgba8Unorm
	FormatRgba8UnormSrgb       = driver.FormatRgba8UnormSrgb
	FormatBgra8Unorm           = driver.FormatBgra8Unorm
	FormatBgra8UnormSrgb       = driver.FormatBgra8UnormSrgb
	FormatR16Float             = driver.FormatR16Float
	FormatRg16Float            = driver.FormatRg16Float
	FormatRgba16Float          = driver.FormatRgba16Float
	FormatR32Float             = driver.FormatR32Float
	FormatRg32Float            = driver.FormatRg32Float
	FormatRgba32Float          = driver.FormatRgba32Float
	FormatR32Uint              = driver.FormatR32Uint
	FormatRg11B10Float         = driver.FormatRg11B10Float
	FormatRgb10A2Unorm         = driver.FormatRgb10A2Unorm
	FormatDepth16Unorm         = driver.FormatDepth16Unorm
	FormatDepth32Float         = driver.FormatDepth32Float
	FormatDepth32FloatStencil8 = driver.FormatDepth32FloatStencil8
	FormatR8Uint               = driver.FormatR8Uint
	FormatR16Uint              = driver.FormatR16Uint
	FormatRgba8Uint            = driver.FormatRgba8Uint
	FormatRg32Uint             = driver.FormatRg32Uint
	FormatRgba32Uint           = driver.FormatRgba32Uint
	FormatR32Sint              = driver.FormatR32Sint
)

// ParseFormat returns the format a name such as "Rgba8Unorm" spells, as [Format.String] writes it.
func ParseFormat(name string) (Format, bool) { return driver.ParseFormat(name) }

// TextureUsage is a set of the ways a texture may be used.
type TextureUsage = driver.TextureUsage

// Texture usage bits.
const (
	TextureSampled      = driver.TextureSampled
	TextureStorage      = driver.TextureStorage
	TextureRenderTarget = driver.TextureRenderTarget
	TextureCopySrc      = driver.TextureCopySrc
	TextureCopyDst      = driver.TextureCopyDst

	allTextureUsage = TextureSampled | TextureStorage | TextureRenderTarget | TextureCopySrc | TextureCopyDst
)

// TextureDimension is the kind of a texture.
type TextureDimension = driver.TextureDimension

// The texture dimensions. The zero value is a 2-D texture.
const (
	Dimension2D   = driver.Dimension2D
	Dimension1D   = driver.Dimension1D
	DimensionCube = driver.DimensionCube
	Dimension3D   = driver.Dimension3D
)

// TextureRegion is a box of one subresource: the level Mip of array layer Layer (always 0 for a 3-D texture), from
// texel (X, Y, Z), Width x Height x Depth texels. Width, Height and Depth must be at least 1 (a 2-D region has Depth 1).
// [Texture.Level] returns the whole of a subresource.
type TextureRegion = driver.TextureRegion

// TextureDesc describes a texture for [Device.NewTexture]. Depth, Layers, Mips and SampleCount default to 1 when zero
// (Mips 0 is one level, not a full chain: ask for [FullMipCount] levels); Width, Height, Format and Usage must be given.
// [Texture2D] and friends fill the counts in. [Texture.Desc] returns the description with the defaults applied.
//
// The rules: Width and Height are at least 1 and at most Capabilities().MaxTextureSize (1-D textures have Height 1);
// a 3-D texture's Width, Height and Depth are at most MaxTextureSize3D and its Layers is 1; a cube texture has Width
// equal to Height and Layers a positive multiple of 6 (its faces), a 2-D or 1-D one has Depth 1; Layers is at most
// MaxArrayLayers; Mips is between 1 and [FullMipCount]; SampleCount is 1, or 2, 4, 8 up to MaxSampleCount, and then the
// texture is 2-D with one level, one layer, [TextureRenderTarget] usage and no [TextureStorage] usage. Usage names at
// least one usage; [TextureStorage] needs a color format that is not sRGB and not Rg11B10Float.
type TextureDesc struct {
	Width, Height, Depth uint32
	// Layers is the number of array layers; for a cube texture, six per cube.
	Layers      uint32
	Mips        uint32
	SampleCount uint32
	Format      Format
	Usage       TextureUsage
	Dimension   TextureDimension
	Label       string
}

// Texture2D returns the description of a 2-D texture with one level, one layer and one sample.
func Texture2D(width, height uint32, format Format, usage TextureUsage) TextureDesc {
	return TextureDesc{Width: width, Height: height, Depth: 1, Layers: 1, Mips: 1, SampleCount: 1, Format: format, Usage: usage}
}

// Texture3D returns the description of a 3-D texture with one level.
func Texture3D(width, height, depth uint32, format Format, usage TextureUsage) TextureDesc {
	return TextureDesc{Width: width, Height: height, Depth: depth, Layers: 1, Mips: 1, SampleCount: 1, Format: format, Usage: usage, Dimension: Dimension3D}
}

// TextureCube returns the description of a cube texture of size by size faces with one level; cubes is the number of
// cubes (6 layers each).
func TextureCube(size, cubes uint32, format Format, usage TextureUsage) TextureDesc {
	return TextureDesc{Width: size, Height: size, Depth: 1, Layers: 6 * cubes, Mips: 1, SampleCount: 1, Format: format, Usage: usage, Dimension: DimensionCube}
}

// FullMipCount returns the length of a full level chain of a texture of the given size: floor(log2(max)) + 1.
func FullMipCount(width, height, depth uint32) uint32 {
	return uint32(bits.Len32(max(width, height, depth)))
}

// LevelSize returns the size of mip level mip of a texture whose level 0 is width x height x depth: halved per level,
// rounded down, at least 1.
func LevelSize(width, height, depth, mip uint32) (w, h, d uint32) {
	sh := min(mip, 31)
	return max(1, width>>sh), max(1, height>>sh), max(1, depth>>sh)
}

// LevelByteSize returns the bytes of one tightly packed level (all depth slices) of a layer.
func LevelByteSize(f Format, width, height, depth, mip uint32) uint64 {
	w, h, d := LevelSize(width, height, depth, mip)
	return uint64(w) * uint64(h) * uint64(d) * uint64(f.BytesPerTexel())
}

// Texture is an image with levels, layers and a format. Its methods are safe for concurrent use.
//
// Storage as seen through reads, writes and copies: one subresource per (level, layer); a 3-D texture has one layer that
// holds all depth slices. Inside a subresource texels are tightly packed, row by row and slice by slice, so texel
// (x, y, z) of a level of width w and height h is at byte ((z*h + y)*w + x) * BytesPerTexel. Depth32FloatStencil8 has 8
// bytes per texel: the 32-bit depth, the 8-bit stencil and three bytes of padding. The padding is not texture content:
// the CPU backend keeps what was written there, GPU backends read it back as zero. Buffer copies of Depth32FloatStencil8
// are refused on GPU backends; WriteTexture and ReadTexture work.
type Texture struct {
	dev  *Device
	be   driver.Texture
	desc TextureDesc
	closeOnce
}

// Desc returns the description the texture was made with.
func (t *Texture) Desc() TextureDesc { return t.desc }

// Width returns the width of the base level in texels.
func (t *Texture) Width() uint32 { return t.desc.Width }

// Height returns the height of the base level in texels.
func (t *Texture) Height() uint32 { return t.desc.Height }

// Depth returns the depth of the base level in texels; 1 for a texture that is not 3-D.
func (t *Texture) Depth() uint32 { return t.desc.Depth }

// Layers returns the number of array layers; 1 for a texture that is not an array.
func (t *Texture) Layers() uint32 { return t.desc.Layers }

// Mips returns the number of mip levels.
func (t *Texture) Mips() uint32 { return t.desc.Mips }

// SampleCount returns the number of samples per texel.
func (t *Texture) SampleCount() uint32 { return t.desc.SampleCount }

// Format returns the texel format.
func (t *Texture) Format() Format { return t.desc.Format }

// Usage returns the usage the texture was created with.
func (t *Texture) Usage() TextureUsage { return t.desc.Usage }

// Dimension returns the kind of texture.
func (t *Texture) Dimension() TextureDimension { return t.desc.Dimension }

// Label returns the label the texture was created with.
func (t *Texture) Label() string { return t.desc.Label }

// Device returns the device that made the texture.
func (t *Texture) Device() *Device { return t.dev }

// LevelSize returns the size of mip level mip.
func (t *Texture) LevelSize(mip uint32) (w, h, d uint32) {
	return LevelSize(t.desc.Width, t.desc.Height, t.desc.Depth, mip)
}

// LevelBytes returns the bytes of one tightly packed level of a layer.
func (t *Texture) LevelBytes(mip uint32) uint64 {
	return LevelByteSize(t.desc.Format, t.desc.Width, t.desc.Height, t.desc.Depth, mip)
}

// Level returns the region that covers the whole of level mip of the layer.
func (t *Texture) Level(mip, layer uint32) TextureRegion {
	w, h, d := t.LevelSize(mip)
	return TextureRegion{Mip: mip, Layer: layer, Width: w, Height: h, Depth: d}
}

// Close releases the texture. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (t *Texture) Close() error {
	if t.markClosed() {
		t.dev.release(t.be)
	}
	return nil
}

func (d *Device) textureBackend(op string) (driver.TextureDevice, error) {
	if err := d.enter(op); err != nil {
		return nil, err
	}
	td, ok := d.be.(driver.TextureDevice)
	if !ok {
		d.leave()
		return nil, &UnsupportedError{Capability: CapabilityTextures, Detail: "expected textures; actual " + "backend " + d.backend + " has none"}
	}
	return td, nil
}

// NewTexture creates a texture with zeroed contents on the CPU backend and undefined contents elsewhere until written.
//
// Errors: [*ShapeError] for a count of zero, a size over the limits' shape rules, an undefined format or an unknown or
// empty usage; [*UnsupportedError] (a limit, matching [ErrLimit]) for a size over MaxTextureSize, MaxTextureSize3D,
// MaxArrayLayers or MaxSampleCount, and for storage usage on a format that cannot be stored to;
// [*OutOfMemoryError] when the memory is not there.
func (d *Device) NewTexture(desc TextureDesc) (*Texture, error) {
	const op = "Device.NewTexture"
	td, err := d.textureBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	desc.Depth, desc.Layers, desc.Mips, desc.SampleCount = max(desc.Depth, 1), max(desc.Layers, 1), max(desc.Mips, 1), max(desc.SampleCount, 1)
	if err := d.checkTextureDesc(op, desc); err != nil {
		return nil, err
	}
	be, err := td.CreateTexture(driver.TextureDesc{Width: desc.Width, Height: desc.Height, Depth: desc.Depth, Layers: desc.Layers, Mips: desc.Mips,
		Samples: desc.SampleCount, Format: desc.Format, Usage: desc.Usage, Dimension: desc.Dimension, Label: desc.Label})
	if err != nil {
		if errors.Is(err, driver.ErrOutOfMemory) {
			// The memory asked for is the whole mip chain of every layer, one sample set per texel.
			var total uint64
			for m := uint32(0); m < desc.Mips; m++ {
				total += LevelByteSize(desc.Format, desc.Width, desc.Height, desc.Depth, m)
			}
			layers := uint64(desc.Layers)
			if desc.Dimension == Dimension3D {
				layers = 1
			}
			return nil, d.wrap(op, err, total*layers*uint64(desc.SampleCount))
		}
		return nil, d.wrapCompute(op, err)
	}
	return &Texture{dev: d, be: be, desc: desc}, nil
}

func limitErr(name Capability, got uint64, max uint32) error {
	return &UnsupportedError{Capability: name, Need: got, Have: uint64(max), Limit: true}
}

func (d *Device) checkTextureDesc(op string, t TextureDesc) error {
	shape := func(arg, msg string) error { return &ShapeError{Op: op, Arg: arg, Msg: msg} }
	if !t.Format.Valid() {
		return shape("format", "is not a defined texel format")
	}
	if t.Usage == 0 || t.Usage&^allTextureUsage != 0 {
		return shape("usage", "must be a non-empty set of the Texture usage constants")
	}
	if t.Dimension > Dimension3D {
		return shape("dimension", "is not a texture dimension")
	}
	for _, c := range []struct {
		name string
		v    uint32
	}{{"width", t.Width}, {"height", t.Height}, {"depth", t.Depth}, {"layers", t.Layers}, {"mips", t.Mips}, {"sampleCount", t.SampleCount}} {
		if c.v == 0 {
			return shape(c.name, "must be at least 1")
		}
	}
	caps := &d.caps
	switch t.Dimension {
	case Dimension1D:
		if t.Height != 1 || t.Depth != 1 {
			return shape("height", "a 1-D texture has height 1 and depth 1")
		}
	case Dimension2D:
		if t.Depth != 1 {
			return shape("depth", "a 2-D texture has depth 1; use Dimension3D for volumes")
		}
	case DimensionCube:
		if t.Depth != 1 {
			return shape("depth", "a cube texture has depth 1")
		}
		if t.Width != t.Height {
			return shape("height", "a cube texture's faces are square")
		}
		if t.Layers%6 != 0 {
			return shape("layers", fmt.Sprintf("a cube texture has six layers per cube; %d is not a multiple of 6", t.Layers))
		}
	case Dimension3D:
		if t.Layers != 1 {
			return shape("layers", "a 3-D texture has one layer; its depth is the third size")
		}
	}
	if t.Dimension == Dimension3D {
		if m := caps.MaxTextureSize3D; m != 0 {
			for _, v := range []uint32{t.Width, t.Height, t.Depth} {
				if v > m {
					return limitErr(CapabilityMaxTextureSize3D, uint64(v), m)
				}
			}
		}
	} else {
		if m := caps.MaxTextureSize; m != 0 && (t.Width > m || t.Height > m) {
			return limitErr(CapabilityMaxTextureSize, uint64(max(t.Width, t.Height)), m)
		}
	}
	if m := caps.MaxArrayLayers; m != 0 && t.Layers > m {
		return limitErr(CapabilityMaxArrayLayers, uint64(t.Layers), m)
	}
	if full := FullMipCount(t.Width, t.Height, t.Depth); t.Mips > full {
		return shape("mips", fmt.Sprintf("%d levels exceed the %d of a full chain for %dx%dx%d", t.Mips, full, t.Width, t.Height, t.Depth))
	}
	if t.Usage&TextureStorage != 0 && !t.Format.CanStore() {
		return &UnsupportedError{Capability: CapabilityTextureStorageFormat, Detail: "expected " + "storage usage of " + t.Format.String() + "; actual sRGB, depth and Rg11B10Float formats cannot be stored to"}
	}
	if t.SampleCount != 1 {
		n := t.SampleCount
		if n&(n-1) != 0 || n > 64 {
			return shape("sampleCount", fmt.Sprintf("%d is not 1, 2, 4, 8, 16, 32 or 64", n))
		}
		if t.Dimension != Dimension2D || t.Mips != 1 || t.Layers != 1 {
			return shape("sampleCount", "a multisampled texture is 2-D with one level and one layer")
		}
		if t.Usage&TextureStorage != 0 || t.Usage&TextureRenderTarget == 0 {
			return shape("usage", "a multisampled texture is a render target and cannot be a storage texture")
		}
		if m := caps.MaxSampleCount; n > m {
			return limitErr(CapabilityMaxSampleCount, uint64(n), m)
		}
	}
	return nil
}

// checkTexture checks a texture argument.
func (d *Device) checkTexture(op, name string, t *Texture, need TextureUsage) error {
	if t == nil {
		return &ShapeError{Op: op, Arg: name, Msg: "is nil"}
	}
	if t.dev != d {
		return &ShapeError{Op: op, Arg: name, Msg: "belongs to another device"}
	}
	if t.isClosed() {
		return &MisuseError{Op: op, Msg: name + " is closed"}
	}
	if need != 0 && t.desc.Usage&need != need {
		return &MisuseError{Op: op, Msg: name + " was not created with the needed usage"}
	}
	return nil
}

// checkRegion checks that r names a non-empty box inside one subresource of t.
func (d *Device) checkRegion(op string, t *Texture, r TextureRegion) error {
	shape := func(msg string) error { return &ShapeError{Op: op, Arg: "region", Msg: msg} }
	if r.Mip >= t.desc.Mips {
		return shape(fmt.Sprintf("level %d does not exist; the texture has %d", r.Mip, t.desc.Mips))
	}
	if r.Layer >= t.desc.Layers {
		return shape(fmt.Sprintf("layer %d does not exist; the texture has %d", r.Layer, t.desc.Layers))
	}
	if r.Width == 0 || r.Height == 0 || r.Depth == 0 {
		return shape("is empty")
	}
	w, h, dp := t.LevelSize(r.Mip)
	if t.desc.Dimension != Dimension3D && (r.Depth != 1 || r.Z != 0) {
		return shape("a region of a texture that is not 3-D has depth 1 at z 0")
	}
	if uint64(r.X)+uint64(r.Width) > uint64(w) || uint64(r.Y)+uint64(r.Height) > uint64(h) || uint64(r.Z)+uint64(r.Depth) > uint64(dp) {
		return shape(fmt.Sprintf("%dx%dx%d at (%d, %d, %d) is outside the %dx%dx%d level", r.Width, r.Height, r.Depth, r.X, r.Y, r.Z, w, h, dp))
	}
	return nil
}

func regionBytes(t *Texture, r TextureRegion) uint64 {
	return uint64(r.Width) * uint64(r.Height) * uint64(r.Depth) * uint64(t.desc.Format.BytesPerTexel())
}

func notMultisampled(op string, t *Texture, name string) error {
	if t.desc.SampleCount > 1 {
		return &UnsupportedError{Capability: CapabilityMultisampledTextureAccess, Detail: "expected " + name + " of a texture with one sample" + "; actual a multisampled texture; resolve it to read it"}
	}
	return nil
}

// WriteTexture copies data, tightly packed, into the region of t. data must hold exactly the region's texels
// (width*height*depth*BytesPerTexel bytes). The write is ordered after every earlier write and submission and before
// every later one; data may be reused when the call returns. t needs [TextureCopyDst] and one sample. ctx behaves as
// for [Device.WriteBuffer].
func (d *Device) WriteTexture(ctx context.Context, t *Texture, r TextureRegion, data []byte) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.writeTexture(ctx, "Device.WriteTexture", t, r, data)
}

func (d *Device) writeTexture(ctx context.Context, op string, t *Texture, r TextureRegion, data []byte) error {
	td, err := d.textureBackend(op)
	if err != nil {
		return err
	}
	defer d.leave()
	if err := d.checkTexture(op, "texture", t, TextureCopyDst); err != nil {
		return err
	}
	if err := notMultisampled(op, t, "a write"); err != nil {
		return err
	}
	if err := d.checkRegion(op, t, r); err != nil {
		return err
	}
	if want := regionBytes(t, r); uint64(len(data)) != want {
		return &ShapeError{Op: op, Arg: "data", Msg: fmt.Sprintf("has %d bytes; the %dx%dx%d region of %s needs %d", len(data), r.Width, r.Height, r.Depth, t.desc.Format, want)}
	}
	if cd, ok := d.be.(driver.ContextDevice); ok && ctx.Done() != nil {
		return d.wrapCtx(op, cd.WriteTextureContext(ctx, t.be, r, data), 0)
	}
	return d.wrap(op, td.WriteTexture(t.be, r, data), 0)
}

// ReadTextureAsync starts copying the region of t, tightly packed, into dst, behind all submitted work, and returns at
// once. dst must hold exactly the region's bytes and stay untouched until the returned [*Pending] is done. t needs
// [TextureCopySrc] and one sample.
func (d *Device) ReadTextureAsync(t *Texture, r TextureRegion, dst []byte) (*Pending, error) {
	const op = "Device.ReadTextureAsync"
	td, err := d.textureBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	if err := d.checkTexture(op, "texture", t, TextureCopySrc); err != nil {
		return nil, err
	}
	if err := notMultisampled(op, t, "a read"); err != nil {
		return nil, err
	}
	if err := d.checkRegion(op, t, r); err != nil {
		return nil, err
	}
	if want := regionBytes(t, r); uint64(len(dst)) != want {
		return nil, &ShapeError{Op: op, Arg: "dst", Msg: fmt.Sprintf("has %d bytes; the %dx%dx%d region of %s needs %d", len(dst), r.Width, r.Height, r.Depth, t.desc.Format, want)}
	}
	be, err := td.ReadTexture(t.be, r, dst)
	if err != nil {
		return nil, d.wrap(op, err, 0)
	}
	return &Pending{dev: d, be: be}, nil
}

// ReadTextureRGBA reads a 2-D region of an 8-bit RGBA or BGRA texture ([FormatRgba8Unorm], [FormatRgba8UnormSrgb],
// [FormatBgra8Unorm], [FormatBgra8UnormSrgb]) into a new image, after all submitted work has finished. BGRA texels are
// swizzled to RGBA order. The bytes are copied as stored: an sRGB texture gives sRGB-encoded values, and the image
// package treats them as premultiplied alpha, which they are only if the texture was rendered that way. The region
// must have Depth 1 and t needs [TextureCopySrc]; other formats are a [*ShapeError]. Errors and ctx as [Device.ReadTexture].
func (d *Device) ReadTextureRGBA(ctx context.Context, t *Texture, r TextureRegion) (*image.RGBA, error) {
	const op = "Device.ReadTextureRGBA"
	if t == nil {
		return nil, &ShapeError{Op: op, Arg: "texture", Msg: "is nil"}
	}
	bgra := false
	switch t.desc.Format {
	case FormatRgba8Unorm, FormatRgba8UnormSrgb:
	case FormatBgra8Unorm, FormatBgra8UnormSrgb:
		bgra = true
	default:
		return nil, &ShapeError{Op: op, Arg: "texture", Msg: "has format " + t.desc.Format.String() + "; an 8-bit RGBA or BGRA format is needed"}
	}
	if r.Depth != 1 {
		return nil, &ShapeError{Op: op, Arg: "region", Msg: "must have depth 1"}
	}
	if err := d.checkRegion(op, t, r); err != nil {
		return nil, err
	}
	img := image.NewRGBA(image.Rect(0, 0, int(r.Width), int(r.Height)))
	if err := d.ReadTexture(ctx, t, r, img.Pix); err != nil {
		return nil, err
	}
	if bgra {
		for i := 0; i+3 < len(img.Pix); i += 4 {
			img.Pix[i], img.Pix[i+2] = img.Pix[i+2], img.Pix[i]
		}
	}
	return img, nil
}

// ReadTexture copies the region of t, tightly packed, into dst after all submitted work has finished; it blocks until
// the bytes are there or ctx ends; a read that ends early leaves dst untouched, as for [Device.ReadBuffer]. See
// [Device.ReadTextureAsync] for the rules.
func (d *Device) ReadTexture(ctx context.Context, t *Texture, r TextureRegion, dst []byte) error {
	return readInto(ctx, dst, func(into []byte) (*Pending, error) { return d.ReadTextureAsync(t, r, into) })
}
