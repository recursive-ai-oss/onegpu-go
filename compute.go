package onegpu

import (
	"errors"
	"fmt"
	"sort"
	"strings"
	"sync"

	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu/driver"
)

// Shader is what a compute pipeline is made from: the entry point's name, stage and compiled code for each target,
// the workgroup size, and the resources, push block, features and subgroup operations the module declares. The
// oneshader command's generated entry values and [shader.Entry] satisfy it, so a compiled shader passes straight in.
// A raw blob is a *shader.Entry with only Name, Stage and the blob of one target filled in; with no resources
// listed, the layout is the caller's.
type Shader = shader.Shader

// BindingKind is the class of a resource binding.
type BindingKind = driver.BindingKind

// The binding kinds.
const (
	BindingConstantBuffer        = driver.BindingConstantBuffer
	BindingStorageBuffer         = driver.BindingStorageBuffer
	BindingReadOnlyStorageBuffer = driver.BindingReadOnlyStorageBuffer
	BindingSampledTexture        = driver.BindingSampledTexture
	BindingSampler               = driver.BindingSampler
	BindingStorageTexture        = driver.BindingStorageTexture
)

// Stages is a set of pipeline stages.
type Stages = shader.StageSet

// The stage sets.
const (
	StagesVertex  = shader.StagesVertex
	StagesPixel   = shader.StagesPixel
	StagesCompute = shader.StagesCompute
)

// Binding is one resource slot of a pipeline layout: Count consecutive descriptors at (Set, Binding).
type Binding struct {
	Set, Binding uint32
	// Count is the array size; 0 means 1.
	Count uint32
	Kind  BindingKind
	// Stages that use the binding; 0 means compute.
	Stages Stages
	// Dynamic marks a buffer binding whose offset is chosen each time its bind group is set.
	Dynamic bool
}

// PushRange is the push-constant block of a layout: Size bytes, readable by Stages.
type PushRange struct {
	Size   uint32
	Stages Stages
}

// PipelineLayoutDesc describes a pipeline layout.
type PipelineLayoutDesc struct {
	Bindings []Binding
	// Push is the push-constant range; a zero Size declares none. Size is a multiple of 4 and at most [MaxPushConstantBytes].
	Push  PushRange
	Label string
}

// PipelineLayout is the set of bindings and the push range that pipelines and bind groups share. It may be closed once
// the pipelines and bind groups made with it are made: they keep what they need.
type PipelineLayout struct {
	dev      *Device
	be       driver.PipelineLayout
	bindings []Binding // normalised: sorted, Count >= 1, Stages non-zero
	push     PushRange
	sets     uint32
	closeOnce
}

// closeOnce is the closed flag every compute object carries.
type closeOnce struct {
	mu     sync.Mutex
	closed bool
}

func (c *closeOnce) markClosed() bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	if c.closed {
		return false
	}
	c.closed = true
	return true
}

func (c *closeOnce) isClosed() bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.closed
}

// Bindings returns the layout's bindings sorted by set and binding, with every default filled in.
func (l *PipelineLayout) Bindings() []Binding { return append([]Binding(nil), l.bindings...) }

// Push returns the push-constant range.
func (l *PipelineLayout) Push() PushRange { return l.push }

// SetCount is one more than the highest set index that has a binding, 0 for a layout with none.
func (l *PipelineLayout) SetCount() uint32 { return l.sets }

// Close releases the layout. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (l *PipelineLayout) Close() error {
	if l.markClosed() {
		l.dev.release(l.be)
	}
	return nil
}

// release closes a backend object unless the device is already closed (its own Close destroys everything). The
// device's Close waits for it.
func (d *Device) release(c interface{ Close() error }) {
	if c == nil || !d.hold() {
		return
	}
	defer d.leave()
	_ = c.Close()
}

// computeBackend returns the backend's compute interface or the error that says it has none.
func (d *Device) computeBackend(op string) (driver.ComputeDevice, error) {
	if err := d.enter(op); err != nil {
		return nil, err
	}
	cd, ok := d.be.(driver.ComputeDevice)
	if !ok {
		d.leave()
		return nil, &UnsupportedError{Capability: CapabilityCompute, Detail: "expected compute pipelines; actual " + "backend " + d.backend + " has none"}
	}
	return cd, nil
}

func normalise(bs []Binding) []Binding {
	out := make([]Binding, len(bs))
	copy(out, bs)
	for i := range out {
		if out[i].Count == 0 {
			out[i].Count = 1
		}
		if out[i].Stages == 0 {
			out[i].Stages = StagesCompute
		}
	}
	return out
}

// NewPipelineLayout creates a layout. Bindings may come in any order; an exact duplicate of a binding is merged
// (its stages are joined), and two bindings at one (set, binding) that differ in kind, count or dynamic flag are refused.
//
// Errors: [*ShapeError] for conflicting duplicates, a push size that is not a multiple of 4, or a dynamic binding that
// is not a buffer; [*UnsupportedError] (a limit) for a push range over [MaxPushConstantBytes] or a set index at or over
// the device's bind-group limit.
func (d *Device) NewPipelineLayout(desc PipelineLayoutDesc) (*PipelineLayout, error) {
	const op = "Device.NewPipelineLayout"
	cd, err := d.computeBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	bs := normalise(desc.Bindings)
	sort.SliceStable(bs, func(i, j int) bool {
		if bs[i].Set != bs[j].Set {
			return bs[i].Set < bs[j].Set
		}
		return bs[i].Binding < bs[j].Binding
	})
	merged := bs[:0]
	for _, b := range bs {
		if n := len(merged); n > 0 && merged[n-1].Set == b.Set && merged[n-1].Binding == b.Binding {
			p := &merged[n-1]
			if p.Kind != b.Kind || p.Count != b.Count || p.Dynamic != b.Dynamic {
				return nil, &ShapeError{Op: op, Arg: "bindings", Msg: fmt.Sprintf("set %d binding %d is declared twice with different kind, count or dynamic flag", b.Set, b.Binding)}
			}
			p.Stages |= b.Stages
			continue
		}
		merged = append(merged, b)
	}
	bs = merged
	maxSets := d.caps.Compute.MaxBindGroups
	var sets uint32
	for _, b := range bs {
		if b.Dynamic && b.Kind != BindingConstantBuffer && b.Kind != BindingStorageBuffer && b.Kind != BindingReadOnlyStorageBuffer {
			return nil, &ShapeError{Op: op, Arg: "bindings", Msg: fmt.Sprintf("set %d binding %d is dynamic but is not a buffer", b.Set, b.Binding)}
		}
		if int(b.Kind) > int(BindingStorageTexture) {
			return nil, &ShapeError{Op: op, Arg: "bindings", Msg: "unknown binding kind"}
		}
		if maxSets != 0 && b.Set >= maxSets {
			return nil, &UnsupportedError{Capability: CapabilityMaxBindGroups, Need: uint64(b.Set) + 1, Have: uint64(maxSets), Limit: true}
		}
		if b.Set+1 > sets {
			sets = b.Set + 1
		}
	}
	if desc.Push.Size%4 != 0 {
		return nil, &ShapeError{Op: op, Arg: "push", Msg: "size must be a multiple of 4 bytes"}
	}
	if desc.Push.Size > MaxPushConstantBytes {
		return nil, &UnsupportedError{Capability: CapabilityMaxPushConstantBytes, Need: uint64(desc.Push.Size), Have: MaxPushConstantBytes, Limit: true}
	}
	push := desc.Push
	if push.Size != 0 && push.Stages == 0 {
		push.Stages = StagesCompute
	}
	db := make([]driver.Binding, len(bs))
	for i, b := range bs {
		db[i] = driver.Binding{Set: b.Set, Binding: b.Binding, Count: b.Count, Kind: b.Kind, Dynamic: b.Dynamic}
	}
	be, err := cd.CreatePipelineLayout(driver.PipelineLayoutDesc{Bindings: db, PushSize: push.Size, SetCount: sets})
	if err != nil {
		return nil, d.wrapCompute(op, err)
	}
	return &PipelineLayout{dev: d, be: be, bindings: bs, push: push, sets: sets}, nil
}

// wrapCompute turns a backend error of a creation call into the library's error values.
func (d *Device) wrapCompute(op string, err error) error {
	var ue *driver.UnsupportedError
	if asUnsupported(err, &ue) {
		return &UnsupportedError{Capability: ue.Capability, Limit: ue.Limit, Need: ue.Need, Have: ue.Have, Detail: ue.Detail}
	}
	var ie *driver.InvalidError
	if errors.As(err, &ie) {
		return &ShapeError{Op: op, Arg: ie.Arg, Msg: ie.Msg}
	}
	return d.wrap(op, err, 0)
}

// LayoutOptions tune [LayoutOf].
type LayoutOptions struct {
	// Dynamic lists (set, binding) pairs of buffer bindings whose offsets are given when their bind group is set.
	Dynamic [][2]uint32
	// Widen lists, per set index, extra stages that can see every binding of that set (a set shared with a render pipeline).
	Widen map[uint32]Stages
}

// LayoutOf merges the resources and push blocks of the shaders into one layout description, as a pipeline made of those
// entry points needs it. A resource used by several shaders appears once with the union of their stages. Shaders that
// disagree about a binding's kind (a read-only storage buffer and a read-write one are different kinds) or array size
// are an error: [*ShapeError] naming the binding. The push range is the largest block of any shader.
func LayoutOf(shaders []Shader, opt LayoutOptions) (PipelineLayoutDesc, error) {
	const op = "LayoutOf"
	type key struct{ set, binding uint32 }
	seen := map[key]Binding{}
	var order []key
	var push PushRange
	for _, sh := range shaders {
		if sh == nil {
			return PipelineLayoutDesc{}, &ShapeError{Op: op, Arg: "shaders", Msg: "holds a nil shader"}
		}
		st := Stages(1) << sh.ShaderStage()
		for _, r := range sh.Resources() {
			vk := vkSlot(&r)
			k := key{vk.Set, vk.Binding}
			b := Binding{Set: vk.Set, Binding: vk.Binding, Count: r.Count, Kind: bindingKindOf(r.Kind), Stages: st}
			if b.Count == 0 {
				b.Count = 1
			}
			if o, ok := seen[k]; ok {
				if o.Kind != b.Kind || o.Count != b.Count {
					return PipelineLayoutDesc{}, &ShapeError{Op: op, Arg: "shaders", Msg: fmt.Sprintf("set %d binding %d is declared with different kinds or array sizes by two shaders", vk.Set, vk.Binding)}
				}
				o.Stages |= st
				seen[k] = o
				continue
			}
			seen[k] = b
			order = append(order, k)
		}
		if p := sh.PushConstants(); p != nil {
			if p.Size > push.Size {
				push.Size = p.Size
			}
			push.Stages |= st
		}
	}
	dyn := map[key]bool{}
	for _, d := range opt.Dynamic {
		dyn[key{d[0], d[1]}] = true
	}
	sort.Slice(order, func(i, j int) bool {
		if order[i].set != order[j].set {
			return order[i].set < order[j].set
		}
		return order[i].binding < order[j].binding
	})
	out := PipelineLayoutDesc{Push: push}
	for _, k := range order {
		b := seen[k]
		b.Dynamic = dyn[k]
		b.Stages |= opt.Widen[k.set]
		out.Bindings = append(out.Bindings, b)
	}
	return out, nil
}

func bindingKindOf(k shader.ResourceKind) BindingKind {
	switch k {
	case shader.ConstantBuffer:
		return BindingConstantBuffer
	case shader.ReadOnlyStorageBuffer:
		return BindingReadOnlyStorageBuffer
	case shader.SampledTexture:
		return BindingSampledTexture
	case shader.Sampler:
		return BindingSampler
	case shader.StorageTexture:
		return BindingStorageTexture
	}
	return BindingStorageBuffer
}

// StageNames returns the names of the stages in the set, "vertex", "pixel", "compute", in that order.
func StageNames(s Stages) []string {
	var out []string
	for i, n := range [...]string{"vertex", "pixel", "compute"} {
		if s&(1<<uint(i)) != 0 {
			out = append(out, n)
		}
	}
	return out
}

// ShaderModule is a shader the device has checked and accepted: its stage and entry point exist, the backend takes
// its code, and its declared needs fit the device. Pipelines are made from modules. It may be closed once the pipelines are made;
// they keep working.
type ShaderModule struct {
	dev *Device
	sh  Shader
	closeOnce
}

// Shader returns the shader the module was made from.
func (m *ShaderModule) Shader() Shader { return m.sh }

// Stage returns the module's stage.
func (m *ShaderModule) Stage() Stages { return Stages(1) << m.sh.ShaderStage() }

// EntryName returns the entry point's name.
func (m *ShaderModule) EntryName() string { return m.sh.EntryName() }

// Close releases the module. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (m *ShaderModule) Close() error { m.markClosed(); return nil }

// The shader.Features bits, in the order of the compiler's reflection.
const (
	sfFloat16 shader.Features = 1 << iota
	sfInt16
	sfFloat64
	sfInt64
	sfStorageBuffer16
	sfUniformBuffer16
	sfPushConstant16
	sfInputOutput16
	sfInt64Atomics
	sfRuntimeDescriptorArray
	sfNonUniformIndexing
	sfMutableDescriptorType
	sfCooperativeMatrix
	sfVulkanMemoryModel
	sfBFloat16
	sfBFloat16CooperativeMatrix
	sfIntegerDotProduct
	sfFullSubgroups
)

var featureMap = []struct {
	bit  shader.Features
	name Capability
	want driver.ShaderFeatures
}{
	{sfFloat16, CapabilityFloat16, driver.FeatureFloat16},
	{sfInt16, CapabilityInt16, driver.FeatureInt16},
	{sfFloat64, CapabilityFloat64, driver.FeatureFloat64},
	{sfInt64, CapabilityInt64, driver.FeatureInt64},
	{sfStorageBuffer16, CapabilityStorageBuffer16BitAccess, driver.FeatureStorageBuffer16},
	{sfUniformBuffer16, CapabilityUniformAndStorageBuffer16BitAccess, driver.FeatureUniformBuffer16},
	{sfPushConstant16, CapabilityStoragePushConstant16, driver.FeaturePushConstant16},
	{sfInputOutput16, CapabilityStorageInputOutput16, driver.FeatureInputOutput16},
	{sfInt64Atomics, CapabilityInt64Atomics, driver.FeatureInt64Atomics},
	{sfCooperativeMatrix, CapabilityCooperativeMatrix, driver.FeatureCooperativeMatrix},
	{sfBFloat16, CapabilityBFloat16, driver.FeatureBFloat16},
	{sfBFloat16CooperativeMatrix, CapabilityBFloat16CooperativeMatrix, driver.FeatureBFloat16 | driver.FeatureCooperativeMatrix},
	{sfIntegerDotProduct, CapabilityIntegerDotProduct, driver.FeatureIntegerDotProduct},
	{sfVulkanMemoryModel, CapabilityVulkanMemoryModel, driver.FeatureVulkanMemoryModel},
}

// Features with no device-side switch in the driver interface: a shader that needs one is refused until a backend reports it.
var unreportedFeatures = []struct {
	bit  shader.Features
	name Capability
}{
	{sfRuntimeDescriptorArray, CapabilityRuntimeDescriptorArray},
	{sfNonUniformIndexing, CapabilityShaderNonUniform},
	{sfMutableDescriptorType, CapabilityMutableDescriptorType},
}

// subgroupSizeProblem reports whether a required subgroup size cannot be met: the size must lie in the device's range,
// and a device with several sizes needs subgroup size control to pick one.
func subgroupSizeProblem(c *driver.ComputeCapabilities, size uint32) bool {
	if size == 0 {
		return false
	}
	if size < c.SubgroupMinSize || size > c.SubgroupMaxSize {
		return true
	}
	return c.SubgroupMinSize != c.SubgroupMaxSize && !c.SubgroupSizeControl
}

// checkShader refuses a shader the device cannot run, before anything is created. size is a required subgroup size.
func (d *Device) checkShader(op string, sh Shader, size uint32) error {
	c := &d.caps.Compute
	if sh == nil {
		return &ShapeError{Op: op, Arg: "shader", Msg: "is nil"}
	}
	if sh.EntryName() == "" {
		return &ShapeError{Op: op, Arg: "shader", Msg: "has no entry point name"}
	}
	if ts := d.caps.CodeTargets; ts != 0 {
		have, takes := false, false
		for t := shader.Target(0); t < shader.NumTargets; t++ {
			if len(sh.Code(t)) > 0 {
				have = true
				if ts&(1<<uint(t)) != 0 {
					takes = true
				}
			}
		}
		if !takes {
			actual := "no code"
			if have {
				actual = "code for other targets only"
			}
			return &UnsupportedError{Capability: CapabilityShaderCode, Detail: "expected " + "code for the " + d.backend + " backend" + "; actual " + actual}
		}
	}
	var causes []Capability
	var limNeed, limHave uint64 // the numbers of the first workgroup limit exceeded
	wg := sh.WorkgroupSize()
	if wg != [3]uint32{} {
		for i := 0; i < 3; i++ {
			if m := c.MaxWorkgroupSize[i]; m != 0 && wg[i] > m {
				causes = append(causes, CapabilityMaxWorkgroupSize)
				limNeed, limHave = uint64(wg[i]), uint64(m)
				break
			}
		}
		inv := uint64(wg[0]) * uint64(wg[1]) * uint64(wg[2])
		if m := c.MaxWorkgroupInvocations; m != 0 && inv > uint64(m) {
			causes = append(causes, CapabilityMaxWorkgroupInvocations)
			if limNeed == 0 {
				limNeed, limHave = inv, uint64(m)
			}
		}
	}
	f := sh.RequiredFeatures()
	var firstFeature Capability
	for _, m := range featureMap {
		if f&m.bit != 0 && c.ShaderFeatures&m.want != m.want {
			if firstFeature == "" {
				firstFeature = m.name
			}
			causes = append(causes, m.name)
		}
	}
	for _, m := range unreportedFeatures {
		if f&m.bit != 0 {
			causes = append(causes, m.name)
		}
	}
	if ops := driver.SubgroupOps(sh.SubgroupOperations()); ops&^c.SubgroupOps != 0 {
		causes = append(causes, CapabilitySubgroupOperations)
	}
	// SPIR-V bytes are read whatever reflection says: bytes that are not a module are refused here, and a module that
	// declares capabilities the device lacks is refused by name when reflection (a raw blob has none) found no cause.
	missing, err := d.checkSPIRV(op, sh)
	if err != nil {
		return err
	}
	if len(causes) == 0 {
		causes = append(causes, missing...)
	}
	isLimit := func(c Capability) bool {
		return c == CapabilityMaxWorkgroupSize || c == CapabilityMaxWorkgroupInvocations
	}
	if len(causes) > 1 || (len(causes) == 1 && size != 0 && subgroupSizeProblem(c, size)) {
		limit := true
		names := make([]string, len(causes))
		for i, c := range causes {
			limit = limit && isLimit(c)
			names[i] = string(c)
		}
		e := &UnsupportedError{Capability: causes[0], Limit: limit, Detail: "expected " + strings.Join(names, ", ") + "; actual the device lacks them"}
		if limit {
			e.Need, e.Have = limNeed, limHave
		}
		return e
	}
	if len(causes) == 1 {
		e := &UnsupportedError{Capability: causes[0], Limit: isLimit(causes[0]), Detail: "expected the shader's declared needs; actual the device lacks it"}
		if e.Limit {
			e.Need, e.Have = limNeed, limHave
		}
		return e
	}
	if subgroupSizeProblem(c, size) {
		return &UnsupportedError{Capability: CapabilityRequiredSubgroupSize, Detail: "expected " + u64s(uint64(size)) + "; actual " + fmt.Sprintf("%d..%d, size control %t", c.SubgroupMinSize, c.SubgroupMaxSize, c.SubgroupSizeControl)}
	}
	return nil
}

// NewShaderModule checks sh against the device and returns a module to make pipelines from. Nothing is compiled by
// the call on the CPU backend; hardware backends may build their driver object here.
//
// Any stage is accepted; a pipeline checks that the module's stage is the one it needs.
//
// Errors: [*ShapeError] for a nil shader or no entry name; [*UnsupportedError] when the
// backend takes no code the shader carries (Capability "ShaderCode"), or the workgroup size, scalar types or subgroup
// operations are beyond the device (Capability names the first missing one).
func (d *Device) NewShaderModule(sh Shader) (*ShaderModule, error) {
	const op = "Device.NewShaderModule"
	if _, err := d.computeBackend(op); err != nil {
		return nil, err
	}
	defer d.leave()
	if err := d.checkShader(op, sh, 0); err != nil {
		return nil, err
	}
	return &ShaderModule{dev: d, sh: sh}, nil
}

// ComputePipelineDesc describes a compute pipeline.
type ComputePipelineDesc struct {
	Label  string
	Layout *PipelineLayout
	Shader *ShaderModule
	// RequireFullSubgroups makes every subgroup of every workgroup full: the workgroup's x size must be a multiple of the subgroup size.
	RequireFullSubgroups bool
	// RequiredSubgroupSize pins the subgroup width (0 = the device's choice). It must lie in the device's range, and a device with several sizes needs subgroup size control.
	RequiredSubgroupSize uint32
}

// ComputePipeline is a compiled compute pipeline.
type ComputePipeline struct {
	dev      *Device
	be       driver.ComputePipeline
	layout   *PipelineLayout
	wg       [3]uint32
	label    string
	reported uint32
	closeOnce
}

// Layout returns the layout the pipeline was made with.
func (p *ComputePipeline) Layout() *PipelineLayout { return p.layout }

// Workgroup returns the workgroup size the shader declares (zero for a raw blob that does not say).
func (p *ComputePipeline) Workgroup() [3]uint32 { return p.wg }

// Label returns the label the pipeline was made with.
func (p *ComputePipeline) Label() string { return p.label }

// WorkgroupMemoryBytes is the workgroup memory the compiled pipeline reports, in bytes; 0 on backends that report none
// (only Metal does).
func (p *ComputePipeline) WorkgroupMemoryBytes() uint32 { return p.reported }

// Close releases the pipeline. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
func (p *ComputePipeline) Close() error {
	if p.markClosed() {
		p.dev.release(p.be)
	}
	return nil
}

// checkLayoutFits refuses a layout that lacks a resource the shader declares, or declares it differently.
func checkLayoutFits(op string, l *PipelineLayout, sh Shader) error {
	for _, r := range sh.Resources() {
		vk := vkSlot(&r)
		var found *Binding
		for i := range l.bindings {
			if l.bindings[i].Set == vk.Set && l.bindings[i].Binding == vk.Binding {
				found = &l.bindings[i]
				break
			}
		}
		count := r.Count
		if count == 0 {
			count = 1
		}
		if found == nil {
			return &ShapeError{Op: op, Arg: "layout", Msg: fmt.Sprintf("has no binding at set %d binding %d, which the shader uses (%s)", vk.Set, vk.Binding, r.Name)}
		}
		want := bindingKindOf(r.Kind)
		okKind := found.Kind == want || (want == BindingReadOnlyStorageBuffer && found.Kind == BindingStorageBuffer)
		if !okKind || (!r.Unbounded && found.Count != count) {
			return &ShapeError{Op: op, Arg: "layout", Msg: fmt.Sprintf("declares set %d binding %d as %s x%d; the shader uses %s as %s x%d", vk.Set, vk.Binding, found.Kind, found.Count, r.Name, want, count)}
		}
	}
	if p := sh.PushConstants(); p != nil && p.Size > l.push.Size {
		return &ShapeError{Op: op, Arg: "layout", Msg: fmt.Sprintf("has a push range of %d bytes; the shader reads %d", l.push.Size, p.Size)}
	}
	return nil
}

// NewComputePipeline creates a compute pipeline from a module and a layout.
//
// The layout must declare every resource the module lists, with the same kind (a read-only resource may use a
// read-write storage binding) and array size, and a push range at least as large as the module's block; otherwise
// [*ShapeError]. A full-subgroups or subgroup-size request the device cannot meet is [*UnsupportedError] with Capability
// "FullSubgroups" or "RequiredSubgroupSize" (both problems at once name "FullSubgroups, RequiredSubgroupSize" jointly in
// Detail), before anything is created. Full subgroups need a workgroup whose x size is a multiple of the pinned size,
// or of the device's subgroup size when none is pinned (Vulkan 1.3 VUID-VkPipelineShaderStageCreateInfo-flags-02758, -02759).
func (d *Device) NewComputePipeline(desc ComputePipelineDesc) (*ComputePipeline, error) {
	const op = "Device.NewComputePipeline"
	cd, err := d.computeBackend(op)
	if err != nil {
		return nil, err
	}
	defer d.leave()
	l, m := desc.Layout, desc.Shader
	if l == nil || m == nil {
		return nil, &ShapeError{Op: op, Arg: "desc", Msg: "needs a layout and a shader module"}
	}
	if l.dev != d || m.dev != d {
		return nil, &ShapeError{Op: op, Arg: "desc", Msg: "holds an object of another device"}
	}
	if l.isClosed() || m.isClosed() {
		return nil, &MisuseError{Op: op, Msg: "the layout or the shader module is closed"}
	}
	sh := m.sh
	if sh.ShaderStage() != shader.Compute {
		return nil, &ShapeError{Op: op, Arg: "shader", Msg: "is a " + sh.ShaderStage().String() + " entry point; a compute pipeline needs a compute one"}
	}
	if err := checkLayoutFits(op, l, sh); err != nil {
		return nil, err
	}
	c := &d.caps.Compute
	wg := sh.WorkgroupSize()
	fullBad := false
	if desc.RequireFullSubgroups {
		unit := c.SubgroupSize
		if desc.RequiredSubgroupSize != 0 {
			unit = desc.RequiredSubgroupSize
		}
		fullBad = !c.FullSubgroups || (unit != 0 && wg[0]%unit != 0)
	}
	sizeBad := subgroupSizeProblem(c, desc.RequiredSubgroupSize)
	switch {
	case fullBad && sizeBad:
		return nil, &UnsupportedError{Capability: CapabilityFullSubgroups, Detail: "expected full subgroups of the pinned size; actual the device cannot provide both"}
	case fullBad:
		return nil, &UnsupportedError{Capability: CapabilityFullSubgroups, Detail: "expected a workgroup of whole subgroups on a device with full-subgroup support; actual " + fmt.Sprintf("workgroup x %d, subgroup size %d, full subgroups %t", wg[0], c.SubgroupSize, c.FullSubgroups)}
	case sizeBad:
		return nil, &UnsupportedError{Capability: CapabilityRequiredSubgroupSize, Detail: "expected " + u64s(uint64(desc.RequiredSubgroupSize)) + "; actual " + fmt.Sprintf("%d..%d, size control %t", c.SubgroupMinSize, c.SubgroupMaxSize, c.SubgroupSizeControl)}
	}
	dd := driver.ComputePipelineDesc{
		Label: desc.Label, Layout: l.be, Entry: sh.EntryName(), Workgroup: wg,
		RequireFullSubgroups: desc.RequireFullSubgroups, RequiredSubgroupSize: desc.RequiredSubgroupSize,
	}
	for t := shader.Target(0); t < shader.NumTargets && int(t) < driver.NumCodeTargets; t++ {
		dd.Code[t] = sh.Code(t)
		dd.Function[t] = sh.FunctionName(t)
	}
	dd.MSL = mslInterface(sh)
	dd.DXIL = dxilInterface(sh)
	be, err := cd.CreateComputePipeline(dd)
	if err != nil {
		return nil, d.wrapCompute(op, err)
	}
	return &ComputePipeline{dev: d, be: be, layout: l, wg: wg, label: desc.Label, reported: be.ReportedWorkgroupMemoryBytes()}, nil
}

// Kernel is a compute pipeline together with the layout derived from the shader's own reflection, so the host cannot
// declare a layout that differs from the shader's. It is the happy path: NewKernel, NewBindGroup, then record dispatches.
type Kernel struct {
	pipeline *ComputePipeline
	module   *ShaderModule
}

// KernelOption tunes [Device.NewKernel].
type KernelOption func(*kernelConfig)

type kernelConfig struct {
	label   string
	size    uint32
	dynamic [][2]uint32
}

// WithKernelLabel names the kernel's pipeline for diagnostics.
func WithKernelLabel(label string) KernelOption { return func(c *kernelConfig) { c.label = label } }

// WithKernelSubgroupSize pins the subgroup width for a kernel written for one size.
func WithKernelSubgroupSize(size uint32) KernelOption { return func(c *kernelConfig) { c.size = size } }

// WithKernelDynamic marks the buffer binding at (set, binding) dynamic: its offset is given when the bind group is set.
func WithKernelDynamic(set, binding uint32) KernelOption {
	return func(c *kernelConfig) { c.dynamic = append(c.dynamic, [2]uint32{set, binding}) }
}

// NewKernel builds the shader module, the layout and the pipeline from sh and its declared resources.
// It checks the shader against the device first and names the missing capability in an [*UnsupportedError]: the
// workgroup size against the per-axis and total limits, the scalar types against the device's shader features,
// the subgroup operations against the device's, and a pinned subgroup size. A shader whose features include full
// subgroups gets a full-subgroups pipeline.
func (d *Device) NewKernel(sh Shader, opts ...KernelOption) (*Kernel, error) {
	const op = "Device.NewKernel"
	if _, err := d.computeBackend(op); err != nil {
		return nil, err
	}
	defer d.leave()
	var cfg kernelConfig
	for _, o := range opts {
		o(&cfg)
	}
	if sh != nil && sh.ShaderStage() != shader.Compute {
		return nil, &ShapeError{Op: op, Arg: "shader", Msg: "is a " + sh.ShaderStage().String() + " entry point; a kernel needs a compute one"}
	}
	if err := d.checkShader(op, sh, cfg.size); err != nil {
		return nil, err
	}
	desc, err := LayoutOf([]Shader{sh}, LayoutOptions{Dynamic: cfg.dynamic})
	if err != nil {
		return nil, err
	}
	desc.Label = cfg.label
	l, err := d.NewPipelineLayout(desc)
	if err != nil {
		return nil, err
	}
	m := &ShaderModule{dev: d, sh: sh}
	p, err := d.NewComputePipeline(ComputePipelineDesc{
		Label: cfg.label, Layout: l, Shader: m, RequiredSubgroupSize: cfg.size,
		RequireFullSubgroups: sh.RequiredFeatures()&sfFullSubgroups != 0,
	})
	if err != nil {
		_ = l.Close()
		return nil, err
	}
	return &Kernel{pipeline: p, module: m}, nil
}

// Pipeline returns the kernel's pipeline, for recording with [ComputePass.SetPipeline].
func (k *Kernel) Pipeline() *ComputePipeline { return k.pipeline }

// Layout returns the kernel's pipeline layout.
func (k *Kernel) Layout() *PipelineLayout { return k.pipeline.layout }

// Shader returns the shader the kernel was built from.
func (k *Kernel) Shader() Shader { return k.module.sh }

// Workgroup returns the workgroup size.
func (k *Kernel) Workgroup() [3]uint32 { return k.pipeline.wg }

// GroupsFor returns how many workgroups cover x by y by z threads: each axis rounded up to a whole number of
// workgroups. An axis of zero threads needs zero groups.
func (k *Kernel) GroupsFor(x, y, z uint32) [3]uint32 {
	w := k.pipeline.wg
	var out [3]uint32
	for i, t := range [3]uint32{x, y, z} {
		if w[i] == 0 {
			continue
		}
		out[i] = uint32((uint64(t) + uint64(w[i]) - 1) / uint64(w[i]))
	}
	return out
}

// NewBindGroup makes a bind group for one set of the kernel's layout.
func (k *Kernel) NewBindGroup(set uint32, entries ...BindEntry) (*BindGroup, error) {
	return k.pipeline.dev.NewBindGroup(k.pipeline.layout, set, entries...)
}

// Close releases the kernel's pipeline, layout and module, with the rules of each.
func (k *Kernel) Close() error {
	_ = k.pipeline.Close()
	_ = k.pipeline.layout.Close()
	_ = k.module.Close()
	return nil
}

// vkSlot is the Vulkan descriptor set and binding of a resource: its SPIR-V slot, or the WGSL one (the same
// numbers) when only WGSL was built.
func vkSlot(r *shader.Resource) shader.Slot {
	if s, ok := r.Slot(shader.SPIRV); ok {
		return s
	}
	s, _ := r.Slot(shader.WGSL)
	return s
}

// mslInterface collects the Metal argument indices the shader's reflection gives (HasMSL), for backends that run MSL.
// dxilInterface gathers the register of every resource of the shader in its DXIL module, and the push block's.
func dxilInterface(sh Shader) driver.DXILInterface {
	var m driver.DXILInterface
	for _, r := range sh.Resources() {
		ds, ok := r.Slot(shader.DXIL)
		if !ok {
			continue
		}
		vk := vkSlot(&r)
		m.Bindings = append(m.Bindings, driver.DXILBinding{Set: vk.Set, Binding: vk.Binding, Space: ds.Set, Register: ds.Binding})
		if cs, ok := r.CounterSlot(shader.DXIL); ok {
			cv, _ := r.CounterSlot(shader.SPIRV)
			m.Bindings = append(m.Bindings, driver.DXILBinding{Set: cv.Set, Binding: cv.Binding, Space: cs.Set, Register: cs.Binding})
		}
	}
	if p := sh.PushConstants(); p != nil {
		if ps, ok := p.Slot(shader.DXIL); ok {
			m.HasPush, m.PushSpace, m.PushRegister = true, ps.Set, ps.Binding
		}
	}
	return m
}

func mslInterface(sh Shader) driver.MSLInterface {
	var m driver.MSLInterface
	for _, r := range sh.Resources() {
		ms, ok := r.Slot(shader.MSL)
		if !ok {
			continue
		}
		vk := vkSlot(&r)
		m.Bindings = append(m.Bindings, driver.MSLBinding{Set: vk.Set, Binding: vk.Binding, Index: ms.Binding})
		if cs, ok := r.CounterSlot(shader.MSL); ok {
			cv, _ := r.CounterSlot(shader.SPIRV)
			m.Bindings = append(m.Bindings, driver.MSLBinding{Set: cv.Set, Binding: cv.Binding, Index: cs.Binding})
		}
	}
	if p := sh.PushConstants(); p != nil {
		if ps, ok := p.Slot(shader.MSL); ok {
			m.HasPush, m.PushIndex = true, ps.Binding
		}
	}
	return m
}
