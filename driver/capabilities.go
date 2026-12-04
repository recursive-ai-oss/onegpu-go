package driver

import "fmt"

// SubgroupOps is a set of subgroup operation classes a compute shader may use.
type SubgroupOps uint32

// The subgroup operation classes, in the order the kit and the Vulkan specification list them.
const (
	SubgroupBasic SubgroupOps = 1 << iota
	SubgroupVote
	SubgroupArithmetic
	SubgroupBallot
	SubgroupShuffle
	SubgroupShuffleRelative
	SubgroupClustered
	SubgroupQuad
)

// ShaderFeatures is a set of optional shader capabilities of a device.
type ShaderFeatures uint32

// The shader features. Names match what oneshader reports for a shader that needs them.
const (
	FeatureFloat16 ShaderFeatures = 1 << iota
	FeatureInt16
	FeatureFloat64
	FeatureInt64
	FeatureStorageBuffer16
	FeatureUniformBuffer16
	FeaturePushConstant16
	FeatureInputOutput16
	FeatureInt64Atomics
	FeatureBFloat16
	FeatureIntegerDotProduct
	FeatureCooperativeMatrix
	// FeatureVulkanMemoryModel is the Vulkan memory model, which cooperative-matrix shaders declare.
	FeatureVulkanMemoryModel
)

// ScalarType names an element type of a cooperative matrix.
type ScalarType string

// The cooperative-matrix element types.
const (
	ScalarF16 ScalarType = "float16"
	ScalarF32 ScalarType = "float32"
	ScalarF64 ScalarType = "float64"
	ScalarI8  ScalarType = "sint8"
	ScalarU8  ScalarType = "uint8"
	ScalarI32 ScalarType = "sint32"
	ScalarU32 ScalarType = "uint32"
	ScalarBF  ScalarType = "bfloat16"
)

// CooperativeMatrixShape is one matrix-multiply-accumulate shape a device supports at subgroup scope.
type CooperativeMatrixShape struct {
	M, N, K    uint32
	A, B, C    ScalarType
	Result     ScalarType
	Saturating bool
}

// ComputeCapabilities are the compute limits and features of a device. Zero means the platform did not report the value.
type ComputeCapabilities struct {
	SubgroupSize, SubgroupMinSize, SubgroupMaxSize uint32
	FullSubgroups, SubgroupSizeControl             bool
	SubgroupOps                                    SubgroupOps
	ShaderFeatures                                 ShaderFeatures
	Integer8, Int8DotProduct, BFloat16             bool
	CooperativeMatrix                              bool
	// CooperativeMatrices lists the shapes; CooperativeMatrix is true exactly when it is not empty.
	CooperativeMatrices []CooperativeMatrixShape

	MaxWorkgroupSize        [3]uint32
	MaxWorkgroupInvocations uint32
	// MaxWorkgroupCount is the largest dispatch count on every axis.
	MaxWorkgroupCount       uint32
	MaxWorkgroupMemoryBytes uint32
	// MaxStorageBufferBindingBytes is the largest range of a storage buffer a shader can be bound to.
	MaxStorageBufferBindingBytes uint64
	// MaxBufferBytes is the largest buffer CreateBuffer accepts.
	MaxBufferBytes            uint64
	MaxStorageBuffersPerStage uint32
	MaxBindGroups             uint32
	// StorageBufferOffsetAlignment is the alignment of a storage-buffer binding offset, a power of two.
	StorageBufferOffsetAlignment uint32
	// SubmissionWorkBudget is the largest amount of shader work one submission may carry; 0 when there is no such limit.
	SubmissionWorkBudget uint64
}

// Capabilities are everything a device reports about itself, as plain data.
type Capabilities struct {
	// CodeTargets is the set of shader code targets the backend takes, bit 1<<CodeSPIRV and so on. Zero means the
	// backend does not say, and the root passes any code to it.
	CodeTargets             uint32
	Timestamps              bool
	MultiDrawIndirect       bool
	IndirectFirstInstance   bool
	DepthClamp              bool
	DepthBiasClamp          bool
	NonUniformArrayIndexing bool
	// FillModeNonSolid says whether pipelines may rasterize triangles as lines or points.
	FillModeNonSolid      bool
	PushConstants         bool
	MaxSampleCount        uint32
	MaxTextureSize        uint32
	MaxTextureSize3D      uint32
	MaxArrayLayers        uint32
	MaxResourceArrayCount uint32
	// MaxAnisotropy is the largest sampler anisotropy; 0 or 1 means anisotropic filtering is not available.
	MaxAnisotropy uint32
	Compute       ComputeCapabilities
}

// Describe returns a few lines of plain text naming what the compute capabilities report. The zero value (a device
// that reports nothing) describes as the empty string.
func (c ComputeCapabilities) Describe() string {
	if c.SubgroupSize == 0 && c.SubgroupMinSize == 0 && c.SubgroupMaxSize == 0 && c.SubgroupOps == 0 && c.ShaderFeatures == 0 &&
		!c.FullSubgroups && !c.SubgroupSizeControl && !c.Integer8 && !c.Int8DotProduct && !c.BFloat16 && !c.CooperativeMatrix &&
		c.MaxWorkgroupInvocations == 0 && c.MaxWorkgroupCount == 0 && c.MaxWorkgroupMemoryBytes == 0 && c.MaxBufferBytes == 0 &&
		c.MaxStorageBufferBindingBytes == 0 && c.MaxBindGroups == 0 && c.SubmissionWorkBudget == 0 && c.StorageBufferOffsetAlignment == 0 &&
		c.MaxWorkgroupSize == [3]uint32{} && c.MaxStorageBuffersPerStage == 0 {
		return ""
	}
	var b []byte
	line := func(format string, args ...any) { b = fmt.Appendf(b, format+"\n", args...) }
	line("Subgroup size %d (range %d..%d), operations %s", c.SubgroupSize, c.SubgroupMinSize, c.SubgroupMaxSize, subgroupNames(c.SubgroupOps))
	line("Workgroup size %dx%dx%d, at most %d invocations, %d groups per axis, %d bytes of workgroup memory",
		c.MaxWorkgroupSize[0], c.MaxWorkgroupSize[1], c.MaxWorkgroupSize[2], c.MaxWorkgroupInvocations, c.MaxWorkgroupCount, c.MaxWorkgroupMemoryBytes)
	line("Buffers up to %d bytes, storage bindings up to %d bytes, %d bind groups, storage offset alignment %d",
		c.MaxBufferBytes, c.MaxStorageBufferBindingBytes, c.MaxBindGroups, c.StorageBufferOffsetAlignment)
	line("Features: 8-bit integers %t, int8 dot product %t, bfloat16 %t, cooperative matrix %t (%d shapes), full subgroups %t, subgroup size control %t",
		c.Integer8, c.Int8DotProduct, c.BFloat16, c.CooperativeMatrix, len(c.CooperativeMatrices), c.FullSubgroups, c.SubgroupSizeControl)
	return string(b)
}

var subgroupOpNames = [...]string{"basic", "vote", "arithmetic", "ballot", "shuffle", "shuffle_relative", "clustered", "quad"}

// Names returns the lower-case names of the operations in the set, in the order of the constants:
// "basic", "vote", "arithmetic", "ballot", "shuffle", "shuffle_relative", "clustered", "quad".
func (o SubgroupOps) Names() []string {
	var out []string
	for i, n := range subgroupOpNames {
		if o&(1<<i) != 0 {
			out = append(out, n)
		}
	}
	return out
}

func subgroupNames(o SubgroupOps) string {
	n := o.Names()
	if len(n) == 0 {
		return "none"
	}
	s := n[0]
	for _, x := range n[1:] {
		s += ", " + x
	}
	return s
}

var shaderFeatureNames = [...]string{"float16", "int16", "float64", "int64", "storagebuffer16", "uniformbuffer16", "pushconstant16",
	"inputoutput16", "int64atomics", "bfloat16", "integerdotproduct", "cooperativematrix", "vulkanmemorymodel"}

// Names returns the lower-case names of the features in the set, in the order of the constants.
func (f ShaderFeatures) Names() []string {
	var out []string
	for i, n := range shaderFeatureNames {
		if f&(1<<i) != 0 {
			out = append(out, n)
		}
	}
	return out
}
