package driver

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
	Timestamps              bool
	MultiDrawIndirect       bool
	IndirectFirstInstance   bool
	DepthClamp              bool
	DepthBiasClamp          bool
	NonUniformArrayIndexing bool
	PushConstants           bool
	MaxSampleCount          uint32
	MaxTextureSize          uint32
	MaxTextureSize3D        uint32
	MaxArrayLayers          uint32
	MaxResourceArrayCount   uint32
	Compute                 ComputeCapabilities
}
