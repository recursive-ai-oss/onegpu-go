//go:build windows && amd64

package d3d12

import (
	"math"

	"recursiveai.org/go/onegpu/driver"
)

func f32bits(f float32) uint32 { return math.Float32bits(f) }

// Direct3D 12 and DXGI enumerations, with the values of d3d12.h, dxgiformat.h and dxgi.h.
const (
	featureLevel11_0 = 0xB000
	featureLevel12_0 = 0xC000

	// D3D12_FEATURE
	featD3D12Options       = 0
	featFeatureLevels      = 2
	featShaderModel        = 7
	featMultisampleQuality = 4
	featD3D12Options1      = 8
	featArchitecture1      = 16
	featD3D12Options3      = 21
	featD3D12Options4      = 23

	// D3D12_HEAP_TYPE
	heapDefault  = 1
	heapUpload   = 2
	heapReadback = 3

	// D3D12_RESOURCE_DIMENSION
	dimBuffer    = 1
	dimTexture1D = 2
	dimTexture2D = 3
	dimTexture3D = 4

	// D3D12_TEXTURE_LAYOUT
	layoutUnknown  = 0
	layoutRowMajor = 1

	// D3D12_RESOURCE_FLAGS
	resFlagRenderTarget = 0x1
	resFlagDepthStencil = 0x2
	resFlagUAV          = 0x4
	resFlagDenySRV      = 0x8

	// D3D12_RESOURCE_STATES
	stateCommon        = 0
	stateConstant      = 0x1
	stateVertex        = 0x1
	stateIndex         = 0x2
	stateRenderTarget  = 0x4
	stateUAV           = 0x8
	stateDepthWrite    = 0x10
	stateDepthRead     = 0x20
	stateNonPixelSRV   = 0x40
	statePixelSRV      = 0x80
	stateIndirect      = 0x200
	stateCopyDest      = 0x400
	stateCopySource    = 0x800
	stateResolveDest   = 0x1000
	stateResolveSource = 0x2000
	stateGenericRead   = 0xAC3

	// D3D12_RESOURCE_BARRIER_TYPE
	barrierTransition = 0
	barrierUAV        = 2

	allSubresources = 0xFFFFFFFF

	// D3D12_DESCRIPTOR_HEAP_TYPE and flags
	heapCbvSrvUav     = 0
	heapSampler       = 1
	heapRTV           = 2
	heapDSV           = 3
	heapFlagVisible   = 1
	maxVisibleCbvSrvU = 1000000
	maxVisibleSampler = 2048

	// D3D12_ROOT_PARAMETER_TYPE
	rootTable     = 0
	rootConstants = 1

	// D3D12_DESCRIPTOR_RANGE_TYPE
	rangeSRV     = 0
	rangeUAV     = 1
	rangeCBV     = 2
	rangeSampler = 3

	rootSignatureVersion1 = 1

	// D3D12_SRV_DIMENSION
	srvBuffer         = 1
	srvTexture1D      = 2
	srvTexture1DArray = 3
	srvTexture2D      = 4
	srvTexture2DArray = 5
	srvTexture2DMS    = 6
	srvTexture3D      = 8
	srvTextureCube    = 9
	srvTextureCubeArr = 10
	uavBuffer         = 1
	uavTexture1D      = 2
	uavTexture1DArray = 3
	uavTexture2D      = 4
	uavTexture2DArray = 5
	uavTexture3D      = 8
	srvDefaultMapping = 0x1688 // D3D12_DEFAULT_SHADER_4_COMPONENT_MAPPING: 0,1,2,3 with the always-set bit 12
	bufferFlagRaw     = 1

	dxgiR32Typeless = 39

	// D3D12_QUERY_HEAP_TYPE and D3D12_QUERY_TYPE
	queryHeapTimestamp = 1
	queryTimestamp     = 2

	// D3D12_INDIRECT_ARGUMENT_TYPE
	indirectDispatch = 2

	// D3D12_TEXTURE_COPY_TYPE
	copyTypeSubresource = 0
	copyTypePlaced      = 1

	// D3D12 alignments
	textureDataPitchAlignment     = 256
	textureDataPlacementAlignment = 512
	constantBufferDataAlignment   = 256
	resourcePlacementAlignment    = 65536

	// D3D12_FILTER pieces
	filterMinLinear   = 0x10
	filterMagLinear   = 0x4
	filterMipLinear   = 0x1
	filterComparison  = 0x80
	filterAnisotropic = 0x55

	// D3D12_TEXTURE_ADDRESS_MODE
	addrWrap   = 1
	addrMirror = 2
	addrClamp  = 3

	// D3D12_COMPARISON_FUNC
	cmpNever = 1

	// D3D12_MESSAGE_SEVERITY
	msgCorruption = 0
	msgError      = 1
	msgWarning    = 2

	// DXGI_ADAPTER_FLAG
	adapterFlagSoftware = 2

	// DXGI_ERROR codes
	dxgiErrorDeviceRemoved = 0x887A0005
)

// dxgiFormat is a DXGI_FORMAT.
type dxgiFormat = uint32

// fmtInfo gives the DXGI formats a driver format uses in each role.
type fmtInfo struct {
	res   dxgiFormat // resource format: typeless where a view may reinterpret (depth)
	srv   dxgiFormat // shader view format
	uav   dxgiFormat // storage view format, 0 when the format cannot be stored to
	dsv   dxgiFormat // depth-stencil view format, 0 for colour formats
	copyF dxgiFormat // footprint format of a plain copy (the depth plane for depth formats)
}

var formatTable = [driver.FormatCount]fmtInfo{
	driver.FormatR8Unorm:              {61, 61, 61, 0, 61},
	driver.FormatRg8Unorm:             {49, 49, 49, 0, 49},
	driver.FormatRgba8Unorm:           {28, 28, 28, 0, 28},
	driver.FormatRgba8UnormSrgb:       {29, 29, 0, 0, 29},
	driver.FormatBgra8Unorm:           {87, 87, 87, 0, 87},
	driver.FormatBgra8UnormSrgb:       {91, 91, 0, 0, 91},
	driver.FormatR16Float:             {54, 54, 54, 0, 54},
	driver.FormatRg16Float:            {34, 34, 34, 0, 34},
	driver.FormatRgba16Float:          {10, 10, 10, 0, 10},
	driver.FormatR32Float:             {41, 41, 41, 0, 41},
	driver.FormatRg32Float:            {16, 16, 16, 0, 16},
	driver.FormatRgba32Float:          {2, 2, 2, 0, 2},
	driver.FormatR32Uint:              {42, 42, 42, 0, 42},
	driver.FormatRg11B10Float:         {26, 26, 0, 0, 26},
	driver.FormatRgb10A2Unorm:         {24, 24, 24, 0, 24},
	driver.FormatDepth16Unorm:         {53, 56, 0, 55, 56},
	driver.FormatDepth32Float:         {39, 41, 0, 40, 41},
	driver.FormatDepth32FloatStencil8: {19, 21, 0, 20, 21},
	driver.FormatR8Uint:               {62, 62, 62, 0, 62},
	driver.FormatR16Uint:              {57, 57, 57, 0, 57},
	driver.FormatRgba8Uint:            {30, 30, 30, 0, 30},
	driver.FormatRg32Uint:             {17, 17, 17, 0, 17},
	driver.FormatRgba32Uint:           {3, 3, 3, 0, 3},
	driver.FormatR32Sint:              {43, 43, 43, 0, 43},
}

// Plane formats of Depth32FloatStencil8 for footprints (dxgiformat.h).
const (
	dxgiDepthPlane   = 39 // DXGI_FORMAT_R32_TYPELESS: footprints of planar formats name the plane's own format
	dxgiStencilPlane = 60 // DXGI_FORMAT_R8_TYPELESS
)

func alignUp(v, a uint64) uint64 { return (v + a - 1) / a * a }
