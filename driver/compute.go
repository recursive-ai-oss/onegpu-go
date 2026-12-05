package driver

import "fmt"

// This file is the compute half of the backend interface. A backend implements [ComputeDevice] on its Device value
// next to [Device]; the root package asks with a type assertion, so a backend that has no compute yet still compiles
// and reports the capability as unsupported.
//
// What the root guarantees before it calls (so a backend does not repeat these checks): every handle belongs to the
// device and is open; every range lies inside its buffer and meets the alignment rules; dynamic offsets match the
// layout and keep their ranges inside the buffer; the pipeline's workgroup size, features, subgroup operations and
// subgroup requirements fit [Capabilities]; every dispatch count is within MaxWorkgroupCount; bind groups of the
// pipeline's layout are all set; push constants are in range and a multiple of four bytes.

// Code targets, the indices of [ComputePipelineDesc.Code]. They have the numbering of oneshader's shader.Target.
const (
	CodeSPIRV = iota
	CodeMSL
	CodeWGSL
	CodeIR
	CodeDXIL
	NumCodeTargets
)

// BindingKind is the class of a resource binding.
type BindingKind uint8

// The binding kinds. Textures and samplers are named here so layouts can carry them; backends accept them once
// they implement textures.
const (
	BindingConstantBuffer BindingKind = iota
	BindingStorageBuffer
	BindingReadOnlyStorageBuffer
	BindingSampledTexture
	BindingSampler
	BindingStorageTexture
)

var bindingKindNames = [...]string{"constant-buffer", "storage-buffer", "readonly-storage-buffer", "sampled-texture", "sampler", "storage-texture"}

// String returns the kind's name as the kit and the reflection text spell it.
func (k BindingKind) String() string {
	if int(k) < len(bindingKindNames) {
		return bindingKindNames[k]
	}
	return "binding-kind?"
}

// Binding is one resource slot of a pipeline layout: Count consecutive descriptors at (Set, Binding).
type Binding struct {
	Set, Binding, Count uint32
	Kind                BindingKind
	// Dynamic marks a buffer binding whose offset is given when the bind group is set.
	Dynamic bool
}

// PipelineLayout is the set of bindings and the push-constant size that pipelines and bind groups share.
type PipelineLayout interface {
	Close() error
}

// PipelineLayoutDesc describes a layout. Bindings are sorted by (Set, Binding) with no duplicates; PushSize is a
// multiple of four and at most the device's push-constant limit.
type PipelineLayoutDesc struct {
	Bindings []Binding
	PushSize uint32
	// SetCount is one more than the highest set index of any binding (0 for none); sets without bindings are empty.
	SetCount uint32
}

// ComputePipelineDesc describes a compute pipeline.
type ComputePipelineDesc struct {
	Label  string
	Layout PipelineLayout
	// Entry is the entry point's name in the source; Function[t] is its name inside Code[t] (empty means Entry).
	Entry    string
	Code     [NumCodeTargets][]byte
	Function [NumCodeTargets]string
	// Workgroup is the workgroup size the shader declares.
	Workgroup [3]uint32
	// RequireFullSubgroups and RequiredSubgroupSize carry the pipeline's subgroup requirements (0 = none).
	RequireFullSubgroups bool
	RequiredSubgroupSize uint32
	// MSL says where the module's MSL code takes each resource: Metal has argument tables of its own, numbered per
	// resource class, so (set, binding) alone does not name a slot. It is empty when the shader's reflection gave no MSL
	// slots; a Metal backend then uses the binding number as the index.
	MSL MSLInterface
	// DXIL says where the module's DXIL code takes each resource: Direct3D 12 addresses resources by register space and
	// register, which oneshader numbers per module. It is empty when the shader's reflection gave no DXIL slots.
	DXIL DXILInterface
}

// MSLBinding places the resource at (Set, Binding) at Index of Metal's buffer, texture or sampler table, by the class
// of the binding's kind. A resource array takes Count consecutive indices from Index.
type MSLBinding struct {
	Set, Binding, Index uint32
}

// MSLInterface is the Metal slot table of one entry point.
type MSLInterface struct {
	Bindings []MSLBinding
	// HasPush is true when the entry point reads a push-constant block, which Metal takes as a bytes argument at
	// PushIndex of the buffer table.
	HasPush   bool
	PushIndex uint32
}

// DXILBinding places the resource at (Set, Binding) at register Register of register space Space in the DXIL module. A
// resource array takes Count consecutive registers from Register. The hidden counter of an append or consume
// buffer is listed as a binding of its own.
type DXILBinding struct {
	Set, Binding    uint32
	Space, Register uint32
}

// DXILInterface is the Direct3D 12 register table of one entry point.
type DXILInterface struct {
	Bindings []DXILBinding
	// HasPush is true when the entry point reads a push-constant block, which Direct3D 12 takes as root constants bound to
	// the constant buffer at PushRegister of register space PushSpace.
	HasPush                 bool
	PushSpace, PushRegister uint32
}

// ComputePipeline is a compiled compute pipeline.
type ComputePipeline interface {
	// ReportedWorkgroupMemoryBytes is the workgroup memory the compiled pipeline reports, 0 when the backend does not.
	ReportedWorkgroupMemoryBytes() uint32
	Close() error
}

// BufferRange is a range of a buffer bound to one descriptor. Size is never 0.
type BufferRange struct {
	Buffer Buffer
	Offset uint64
	Size   uint64
}

// BindGroupEntry binds the resources of one binding: one per descriptor of its array.
//
// A sampled- or storage-texture binding fills Textures (one view per descriptor), a sampler binding fills Samplers; a
// buffer binding fills Buffers. Exactly one of the three is used, by the binding's kind.
type BindGroupEntry struct {
	Binding  uint32
	Buffers  []BufferRange
	Textures []TextureView
	Samplers []Sampler
}

// BindGroupDesc describes the resources of one set of a layout. Entries are sorted by Binding and cover every
// binding of the set.
type BindGroupDesc struct {
	Layout  PipelineLayout
	Set     uint32
	Entries []BindGroupEntry
}

// BindGroup holds the resources of one set.
type BindGroup interface {
	Close() error
}

// BoundGroup is a bind group set at a set index with its dynamic offsets (one per dynamic binding, in binding order).
type BoundGroup struct {
	Set     uint32
	Group   BindGroup
	Offsets []uint32
}

// Dispatch is one dispatch with the whole state it needs, so a backend does not track pass state.
type Dispatch struct {
	Pipeline ComputePipeline
	// Groups has one entry per set of the pipeline's layout that has bindings, in set order.
	Groups []BoundGroup
	// Push is the push-constant block in effect: the layout's PushSize bytes, zero where the pass never set them.
	Push []byte
	// Count is the workgroup count. When Indirect is not nil the counts are the three little-endian words at
	// IndirectOffset of that buffer, read when the dispatch runs.
	Count          [3]uint32
	Indirect       Buffer
	IndirectOffset uint64
}

// PassTiming asks for two timestamps around a pass: at slot Begin when it starts and at slot End when it ends. The
// slots differ and lie inside the set.
type PassTiming struct {
	Set        QuerySet
	Begin, End uint32
}

// ComputePass is a command that runs its dispatches in order. A dispatch sees every write of the ones before it,
// and later commands see every write of the pass.
type ComputePass struct {
	Dispatches []Dispatch
	// Timing is nil when the pass is not timed.
	Timing *PassTiming
}

func (ComputePass) driverCommand() {}

// QuerySet holds timestamps.
type QuerySet interface {
	Close() error
}

// ComputeDevice is implemented by a [Device] that runs compute shaders.
type ComputeDevice interface {
	CreatePipelineLayout(desc PipelineLayoutDesc) (PipelineLayout, error)
	// CreateComputePipeline returns *UnsupportedError when the backend cannot run the code it was given (for
	// example no blob for its target).
	CreateComputePipeline(desc ComputePipelineDesc) (ComputePipeline, error)
	CreateBindGroup(desc BindGroupDesc) (BindGroup, error)
	// CreateQuerySet returns *UnsupportedError with Capability "Timestamps" when Capabilities.Timestamps is false.
	CreateQuerySet(count uint32) (QuerySet, error)
	// ReadQueries copies timestamps first..first+len(into) into nanoseconds. It reports false when the submissions
	// that wrote them have not finished.
	ReadQueries(set QuerySet, first uint32, into []uint64) (bool, error)
}

// UnsupportedError is what a backend returns for a request it cannot meet. The root turns it into its own
// UnsupportedError, field for field. Need and Have are meaningful when Limit is true (a numeric device limit);
// Detail is the rest, as "expected <what>; actual <what the device has>".
type UnsupportedError struct {
	Capability Capability
	Need, Have uint64
	Limit      bool
	Detail     string
}

// Error implements error.
func (e *UnsupportedError) Error() string {
	if e.Limit {
		return fmt.Sprintf("onegpu/driver: unsupported: %s (need %d, have %d)", e.Capability, e.Need, e.Have)
	}
	return fmt.Sprintf("onegpu/driver: unsupported: %s: %s", e.Capability, e.Detail)
}

// InvalidError is what a backend returns for code or a request that is malformed rather than merely unsupported (code
// that does not decode, a layout that lacks a binding the code declares). The root turns it into its ShapeError.
type InvalidError struct {
	Arg string
	Msg string
}

// Error implements error.
func (e *InvalidError) Error() string { return "onegpu/driver: invalid " + e.Arg + ": " + e.Msg }
