package driver

// This file is the texture half of the backend interface. A backend implements [TextureDevice] on its Device value next to
// [Device]; the root package asks with a type assertion.
//
// What the root guarantees before it calls: every handle belongs to the device and is open; the description meets the
// limits in [Capabilities] and the rules documented on [TextureDesc]; every region lies inside its level; buffer ranges
// of copies lie inside their buffers; usages needed by the call are present; offsets and row pitches meet the alignment
// rules of the copy commands.
//
// Storage layout every backend presents to the caller: one subresource per (mip level, array layer), a 3-D texture has
// one layer that holds all depth slices of a level. Inside a subresource texels are tightly packed rows, rows of a slice
// are tightly packed, slices follow each other: texel (x, y, z) starts at ((z*height + y)*width + x) * BytesPerTexel.
// Level sizes halve per level, rounded down, to at least one texel.

import "fmt"

// Format is a texel format.
type Format uint8

// The texel formats. The byte layout of each is the Vulkan format of the same name (FormatR8Unorm is VK_FORMAT_R8_UNORM and so
// on), little-endian.
const (
	FormatUndefined Format = iota
	FormatR8Unorm
	FormatRg8Unorm
	FormatRgba8Unorm
	FormatRgba8UnormSrgb
	FormatBgra8Unorm
	FormatBgra8UnormSrgb
	FormatR16Float
	FormatRg16Float
	FormatRgba16Float
	FormatR32Float
	FormatRg32Float
	FormatRgba32Float
	FormatR32Uint
	FormatRg11B10Float
	FormatRgb10A2Unorm
	FormatDepth16Unorm
	FormatDepth32Float
	// FormatDepth32FloatStencil8 takes 8 bytes per texel: the 32-bit float depth, then the 8-bit stencil, then three bytes of padding.
	FormatDepth32FloatStencil8
	FormatR8Uint
	FormatR16Uint
	FormatRgba8Uint
	FormatRg32Uint
	FormatRgba32Uint
	FormatR32Sint
	numFormats
)

// FormatCount is one more than the largest valid Format; valid formats are 1 up to FormatCount-1.
const FormatCount = int(numFormats)

// FormatClass says what type a shader reads from a format.
type FormatClass uint8

// The format classes.
const (
	ClassFloat FormatClass = iota // normalized and floating-point formats, read as float
	ClassUint
	ClassSint
)

type formatInfo struct {
	name     string
	bytes    uint8
	channels uint8
	class    FormatClass
	srgb     bool
	depth    bool
	stencil  bool
	packed   bool
}

var formats = [numFormats]formatInfo{
	FormatUndefined:            {name: "Undefined"},
	FormatR8Unorm:              {name: "R8Unorm", bytes: 1, channels: 1},
	FormatRg8Unorm:             {name: "Rg8Unorm", bytes: 2, channels: 2},
	FormatRgba8Unorm:           {name: "Rgba8Unorm", bytes: 4, channels: 4},
	FormatRgba8UnormSrgb:       {name: "Rgba8UnormSrgb", bytes: 4, channels: 4, srgb: true},
	FormatBgra8Unorm:           {name: "Bgra8Unorm", bytes: 4, channels: 4},
	FormatBgra8UnormSrgb:       {name: "Bgra8UnormSrgb", bytes: 4, channels: 4, srgb: true},
	FormatR16Float:             {name: "R16Float", bytes: 2, channels: 1},
	FormatRg16Float:            {name: "Rg16Float", bytes: 4, channels: 2},
	FormatRgba16Float:          {name: "Rgba16Float", bytes: 8, channels: 4},
	FormatR32Float:             {name: "R32Float", bytes: 4, channels: 1},
	FormatRg32Float:            {name: "Rg32Float", bytes: 8, channels: 2},
	FormatRgba32Float:          {name: "Rgba32Float", bytes: 16, channels: 4},
	FormatR32Uint:              {name: "R32Uint", bytes: 4, channels: 1, class: ClassUint},
	FormatRg11B10Float:         {name: "Rg11B10Float", bytes: 4, channels: 3, packed: true},
	FormatRgb10A2Unorm:         {name: "Rgb10A2Unorm", bytes: 4, channels: 4, packed: true},
	FormatDepth16Unorm:         {name: "Depth16Unorm", bytes: 2, channels: 1, depth: true},
	FormatDepth32Float:         {name: "Depth32Float", bytes: 4, channels: 1, depth: true},
	FormatDepth32FloatStencil8: {name: "Depth32FloatStencil8", bytes: 8, channels: 1, depth: true, stencil: true},
	FormatR8Uint:               {name: "R8Uint", bytes: 1, channels: 1, class: ClassUint},
	FormatR16Uint:              {name: "R16Uint", bytes: 2, channels: 1, class: ClassUint},
	FormatRgba8Uint:            {name: "Rgba8Uint", bytes: 4, channels: 4, class: ClassUint},
	FormatRg32Uint:             {name: "Rg32Uint", bytes: 8, channels: 2, class: ClassUint},
	FormatRgba32Uint:           {name: "Rgba32Uint", bytes: 16, channels: 4, class: ClassUint},
	FormatR32Sint:              {name: "R32Sint", bytes: 4, channels: 1, class: ClassSint},
}

// Valid reports whether f is a defined texel format (not [FormatUndefined]).
func (f Format) Valid() bool { return f > FormatUndefined && f < numFormats }

// String returns the format's name, "Rgba8Unorm" and so on; "Undefined" for the zero value and "Format(n)" for an unknown number.
func (f Format) String() string {
	if f < numFormats {
		return formats[f].name
	}
	return fmt.Sprintf("Format(%d)", uint8(f))
}

// ParseFormat returns the format named name as [Format.String] spells it.
func ParseFormat(name string) (Format, bool) {
	for i := Format(1); i < numFormats; i++ {
		if formats[i].name == name {
			return i, true
		}
	}
	return FormatUndefined, false
}

// BytesPerTexel is the size of one texel in bytes; 0 for an invalid format.
func (f Format) BytesPerTexel() int {
	if f < numFormats {
		return int(formats[f].bytes)
	}
	return 0
}

// Channels is the number of components a texel has (depth formats have one).
func (f Format) Channels() int {
	if f < numFormats {
		return int(formats[f].channels)
	}
	return 0
}

// Class is the type a shader reads: float for normalized, floating-point and depth formats, uint and sint for integer ones.
func (f Format) Class() FormatClass {
	if f < numFormats {
		return formats[f].class
	}
	return ClassFloat
}

// IsSRGB reports whether the color channels are stored in the sRGB transfer function (decoded on read, encoded on write).
func (f Format) IsSRGB() bool { return f < numFormats && formats[f].srgb }

// IsDepth reports whether the format has a depth aspect.
func (f Format) IsDepth() bool { return f < numFormats && formats[f].depth }

// HasStencil reports whether the format also has a stencil aspect.
func (f Format) HasStencil() bool { return f < numFormats && formats[f].stencil }

// IsInteger reports whether a shader reads the format as integers.
func (f Format) IsInteger() bool { return f.Valid() && formats[f].class != ClassFloat }

// IsPacked reports whether the channels share one 32-bit word with unequal widths (FormatRg11B10Float, FormatRgb10A2Unorm).
func (f Format) IsPacked() bool { return f < numFormats && formats[f].packed }

// CanStore reports whether a texture of the format may have [TextureStorage] usage: color formats other than sRGB and
// FormatRg11B10Float.
func (f Format) CanStore() bool {
	return f.Valid() && !formats[f].srgb && !formats[f].depth && f != FormatRg11B10Float
}

// CanFilter reports whether a linear filter may be used on the format (all but integer formats; depth formats filter
// through a comparison sampler or as plain depth).
func (f Format) CanFilter() bool { return f.Valid() && formats[f].class == ClassFloat }

// TextureUsage is a set of the ways a texture may be used.
type TextureUsage uint32

// Texture usage bits.
const (
	TextureSampled TextureUsage = 1 << iota
	TextureStorage
	TextureRenderTarget
	TextureCopySrc
	TextureCopyDst
)

// TextureDimension is the kind of a texture.
type TextureDimension uint8

// The texture dimensions.
const (
	Dimension2D TextureDimension = iota
	Dimension1D
	DimensionCube
	Dimension3D
)

// String returns "2d", "1d", "cube" or "3d".
func (d TextureDimension) String() string {
	switch d {
	case Dimension1D:
		return "1d"
	case DimensionCube:
		return "cube"
	case Dimension3D:
		return "3d"
	}
	return "2d"
}

// TextureDesc describes a texture to create. The root has checked:
//   - Format is valid, Usage is not empty and has only known bits, Width, Height, Depth, Layers, Mips and Samples are at least 1;
//   - sizes are within MaxTextureSize (2-D, cube, 1-D), MaxTextureSize3D (3-D), MaxArrayLayers; Mips is at most the full chain;
//   - a 1-D texture has Height 1 and Depth 1; a 2-D one Depth 1; a cube has Width = Height, Layers a multiple of 6 and Depth 1;
//     a 3-D one has Layers 1;
//   - Samples is 1, or a power of two up to MaxSampleCount with Dimension2D, one mip, no storage usage and a render-target usage;
//   - Storage usage only on formats with [Format.CanStore].
//
// Layers counts array layers; a cube texture's layers are its faces (six per cube).
type TextureDesc struct {
	Width, Height, Depth uint32
	Layers, Mips         uint32
	Samples              uint32
	Format               Format
	Usage                TextureUsage
	Dimension            TextureDimension
	Label                string
}

// Texture is a backend's texture. The root keeps its description.
type Texture interface {
	// Close releases the texture. Work already submitted that uses it still completes. Close is called once.
	Close() error
}

// FilterMode is how texels are combined.
type FilterMode uint8

// The filter modes.
const (
	FilterNearest FilterMode = iota
	FilterLinear
)

// AddressMode is how coordinates outside a texture are mapped inside.
type AddressMode uint8

// The address modes. Vulkan 1.3 16.5 (Wrapping Operation).
const (
	AddressClamp  AddressMode = iota // clamp to edge
	AddressRepeat                    // wrap around
	AddressMirror                    // mirror repeat
)

// CompareFunc is the comparison of a comparison sampler: reference OP stored depth.
type CompareFunc uint8

// The comparison functions; [CompareNone] means the sampler does not compare.
const (
	CompareNone CompareFunc = iota
	CompareNever
	CompareLess
	CompareEqual
	CompareLessEqual
	CompareGreater
	CompareNotEqual
	CompareGreaterEqual
	CompareAlways
)

// SamplerDesc describes a sampler. The root has resolved defaults: MaxAnisotropy is in [1, Capabilities.MaxAnisotropy],
// MinLod is not negative and not above MaxLod, and MaxLod is [LodUnbounded] when the caller set no limit.
type SamplerDesc struct {
	Mag, Min, Mip                FilterMode
	AddressU, AddressV, AddressW AddressMode
	Compare                      CompareFunc
	MaxAnisotropy                float32
	MinLod, MaxLod               float32
	Label                        string
}

// LodUnbounded is the MaxLod that places no upper limit on the level of detail.
const LodUnbounded = 1000

// Sampler is a backend's sampler.
type Sampler interface {
	Close() error
}

// ViewKind is how a view presents its texture to a shader.
type ViewKind uint8

// The view kinds. [ViewAuto] picks the kind that matches the texture and the view's layer count.
const (
	ViewAuto ViewKind = iota
	View1D
	View2D
	View2DArray
	ViewCube
	ViewCubeArray
	View3D
)

// String returns "auto", "1d", "2d", "2d-array", "cube", "cube-array" or "3d".
func (k ViewKind) String() string {
	return [...]string{"auto", "1d", "2d", "2d-array", "cube", "cube-array", "3d"}[min(int(k), 6)]
}

// TextureView is a range of levels and layers of a texture seen as one kind of image. The root has resolved ViewAuto,
// zero counts and checked the ranges: MipCount and LayerCount are at least 1 and the ranges lie inside the texture; a
// cube view has 6 layers, a cube-array view a multiple of 6, a 2-D view 1, a 1-D view 1 (3-D views have layer 0 and one layer).
type TextureView struct {
	Texture               Texture
	Kind                  ViewKind
	BaseMip, MipCount     uint32
	BaseLayer, LayerCount uint32
}

// TextureRegion is a box of one subresource: the level Mip of layer Layer (0 for 3-D textures), starting at texel
// (X, Y, Z), Width x Height x Depth texels. The root has checked it lies inside the level and is not empty.
type TextureRegion struct {
	Mip, Layer    uint32
	X, Y, Z       uint32
	Width, Height uint32
	Depth         uint32
}

// BufferTextureCopy gives the buffer side of a copy between a buffer and a texture region: the first texel row starts at
// Offset, rows are BytesPerRow apart and the slices of a 3-D region RowsPerImage rows apart. The root has resolved zero
// values to the tightly packed sizes and checked that Offset and BytesPerRow are multiples of the texel size, Offset a
// multiple of 4, BytesPerRow at least a row and RowsPerImage at least the region's height.
type BufferTextureCopy struct {
	Offset       uint64
	BytesPerRow  uint64
	RowsPerImage uint64
}

// CopyBufferToTexture copies the region of Dst from Src. Within the region the data is laid out as BufferLayout says.
type CopyBufferToTexture struct {
	Src    Buffer
	Dst    Texture
	Region TextureRegion
	Layout BufferTextureCopy
}

func (CopyBufferToTexture) driverCommand() {}

// CopyTextureToBuffer copies the region of Src into Dst, laid out as Layout says.
type CopyTextureToBuffer struct {
	Src    Texture
	Dst    Buffer
	Region TextureRegion
	Layout BufferTextureCopy
}

func (CopyTextureToBuffer) driverCommand() {}

// TextureCopyRegion is one region of a texture-to-texture copy: the Src box lands at the Dst corner; the Dst region's
// size equals the Src one's.
type TextureCopyRegion struct {
	Src, Dst TextureRegion
}

// CopyTexture copies regions between two textures of the same format and sample count. Source and destination may be
// the same texture when the regions do not overlap.
type CopyTexture struct {
	Src, Dst Texture
	Regions  []TextureCopyRegion
}

func (CopyTexture) driverCommand() {}

// GenerateMips fills levels 1.. of every layer from level 0 with a linear filter, level by level: each texel of a level
// is the linear filter (Vulkan 1.3 16.6) of the previous level sampled at the texel's center with clamped edges,
// computed in the format's float representation and rounded when stored. The root has refused depth and integer formats
// and textures with one level.
type GenerateMips struct {
	Texture Texture
}

func (GenerateMips) driverCommand() {}

// TextureDevice is implemented by a [Device] that has textures.
type TextureDevice interface {
	CreateTexture(desc TextureDesc) (Texture, error)
	CreateSampler(desc SamplerDesc) (Sampler, error)
	// WriteTexture copies tightly packed data into the region. It is ordered like [Device.Write].
	WriteTexture(dst Texture, r TextureRegion, data []byte) error
	// ReadTexture starts copying the region, tightly packed, into the slice, behind all work submitted so far.
	ReadTexture(src Texture, r TextureRegion, into []byte) (Pending, error)
}
