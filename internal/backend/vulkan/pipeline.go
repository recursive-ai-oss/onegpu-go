//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"fmt"
	"runtime"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
	"recursiveai.org/go/onegpu/internal/spirv"
)

// vkPipeline implements driver.ComputePipeline.
type vkPipeline struct {
	d      *vkDevice
	handle vk.Pipeline
	l      *vkPipelineLayout
	key    uint64
	done   bool
}

// CreateComputePipeline implements driver.ComputeDevice. The SPIR-V is read before the driver sees it (header,
// instruction sizes, entry point), so bytes that are not a module never reach vkCreateShaderModule.
func (d *vkDevice) CreateComputePipeline(desc driver.ComputePipelineDesc) (driver.ComputePipeline, error) {
	if err := d.lostError("CreateComputePipeline"); err != nil {
		return nil, err
	}
	code := desc.Code[driver.CodeSPIRV]
	if len(code) == 0 {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityShaderCode, Detail: "expected SPIR-V; actual no SPIR-V code"}
	}
	m, err := spirv.Parse(code)
	if err != nil {
		return nil, &driver.InvalidError{Arg: "shader", Msg: err.Error()}
	}
	entry := desc.Function[driver.CodeSPIRV]
	if entry == "" {
		entry = desc.Entry
	}
	if _, ok := m.Entry(entry); !ok {
		return nil, &driver.InvalidError{Arg: "shader", Msg: fmt.Sprintf("SPIR-V: no compute entry point called %q", entry)}
	}
	l := desc.Layout.(*vkPipelineLayout)
	// Vulkan 1.3 9.1: pCode is an array of 32-bit words; a Go byte slice has no such alignment promise.
	words := make([]uint32, len(code)/4)
	for i := range words {
		words[i] = uint32(code[4*i]) | uint32(code[4*i+1])<<8 | uint32(code[4*i+2])<<16 | uint32(code[4*i+3])<<24
	}
	smi := vk.NewShaderModuleCreateInfo()
	smi.CodeSize = uintptr(len(code))
	smi.PCode = &words[0]
	var mod vk.ShaderModule
	r := d.fns.CreateShaderModule(d.handle, &smi, nil, &mod)
	runtime.KeepAlive(words)
	if r != vk.Success {
		return nil, d.fail("vkCreateShaderModule", r)
	}
	d.registerHandle(uint64(mod))
	defer func() {
		d.fns.DestroyShaderModule(d.handle, mod, nil)
		d.unregisterHandle(uint64(mod))
	}()

	name := vkCStrings1(entry)
	stage := vk.NewPipelineShaderStageCreateInfo()
	stage.Stage = vk.ShaderStageComputeBit
	stage.Module = mod
	stage.PName = name
	if desc.RequireFullSubgroups {
		// Vulkan 1.3 9.1: VK_PIPELINE_SHADER_STAGE_CREATE_REQUIRE_FULL_SUBGROUPS_BIT.
		stage.Flags |= vk.PipelineShaderStageCreateRequireFullSubgroupsBit
	}
	var sg vk.PipelineShaderStageRequiredSubgroupSizeCreateInfo
	// Vulkan 1.3 9.1: the structure needs the subgroupSizeControl feature. A device with one subgroup size and no
	// control already runs every pipeline at the size asked for (the root checked it), so the request is dropped.
	if desc.RequiredSubgroupSize != 0 && d.caps.Compute.SubgroupSizeControl {
		sg = vk.NewPipelineShaderStageRequiredSubgroupSizeCreateInfo()
		sg.RequiredSubgroupSize = desc.RequiredSubgroupSize
		stage.PNext = unsafe.Pointer(&sg)
	}
	ci := vk.NewComputePipelineCreateInfo()
	ci.Stage = stage
	ci.Layout = l.handle
	var p vkPipeline
	r = d.fns.CreateComputePipelines(d.handle, 0, 1, &ci, nil, &p.handle)
	runtime.KeepAlive(name)
	runtime.KeepAlive(&sg)
	if r != vk.Success {
		return nil, d.fail("vkCreateComputePipelines", r)
	}
	d.registerHandle(uint64(p.handle))
	d.mu.Lock()
	defer d.mu.Unlock()
	p.d, p.l = d, l
	l.refs++
	p.key = d.track(p.destroy)
	return &p, nil
}

// ReportedWorkgroupMemoryBytes implements driver.ComputePipeline. Vulkan reports no figure.
func (p *vkPipeline) ReportedWorkgroupMemoryBytes() uint32 { return 0 }

// destroy releases the pipeline; d.mu is held and the GPU is done with it.
func (p *vkPipeline) destroy() {
	p.d.fns.DestroyPipeline(p.d.handle, p.handle, nil)
	p.d.unregisterHandle(uint64(p.handle))
	p.l.unref()
}

// Close implements driver.ComputePipeline. Submissions already made that use the pipeline still finish.
func (p *vkPipeline) Close() error {
	d := p.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !p.done {
		p.done = true
		d.retire(p.key)
	}
	return nil
}
