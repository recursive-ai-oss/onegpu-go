package onegpu

import (
	"errors"
	"strings"

	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/spirv"
)

// spvCapabilityNeeds maps a SPIR-V capability to what the device must report for it (SPIR-V 1.6 3.31, Vulkan 1.3
// appendix "Features" and "Shader capabilities"). A capability not listed is not checked here: the driver refuses
// what it cannot run.
var spvCapabilityNeeds = map[uint32]struct {
	name string
	need func(*driver.ComputeCapabilities) bool
}{
	9:    {"Float16", feat(driver.FeatureFloat16)},
	10:   {"Float64", feat(driver.FeatureFloat64)},
	11:   {"Int64", feat(driver.FeatureInt64)},
	12:   {"Int64Atomics", feat(driver.FeatureInt64Atomics)},
	22:   {"Int16", feat(driver.FeatureInt16)},
	39:   {"Int8", func(c *driver.ComputeCapabilities) bool { return c.Integer8 }},
	4433: {"StorageBuffer16BitAccess", feat(driver.FeatureStorageBuffer16)},
	4434: {"UniformAndStorageBuffer16BitAccess", feat(driver.FeatureUniformBuffer16)},
	4435: {"StoragePushConstant16", feat(driver.FeaturePushConstant16)},
	4436: {"StorageInputOutput16", feat(driver.FeatureInputOutput16)},
	4448: {"StorageBuffer8BitAccess", func(c *driver.ComputeCapabilities) bool { return c.Integer8 }},
	4449: {"UniformAndStorageBuffer8BitAccess", func(c *driver.ComputeCapabilities) bool { return c.Integer8 }},
	4450: {"StoragePushConstant8", func(c *driver.ComputeCapabilities) bool { return c.Integer8 }},
	61:   {"GroupNonUniform", subgroup(driver.SubgroupBasic)},
	62:   {"GroupNonUniformVote", subgroup(driver.SubgroupVote)},
	63:   {"GroupNonUniformArithmetic", subgroup(driver.SubgroupArithmetic)},
	64:   {"GroupNonUniformBallot", subgroup(driver.SubgroupBallot)},
	65:   {"GroupNonUniformShuffle", subgroup(driver.SubgroupShuffle)},
	66:   {"GroupNonUniformShuffleRelative", subgroup(driver.SubgroupShuffleRelative)},
	67:   {"GroupNonUniformClustered", subgroup(driver.SubgroupClustered)},
	68:   {"GroupNonUniformQuad", subgroup(driver.SubgroupQuad)},
	6022: {"CooperativeMatrix", func(c *driver.ComputeCapabilities) bool { return c.CooperativeMatrix }},
	5116: {"BFloat16", func(c *driver.ComputeCapabilities) bool { return c.BFloat16 }},
	5118: {"BFloat16CooperativeMatrix", func(c *driver.ComputeCapabilities) bool { return c.BFloat16 && c.CooperativeMatrix }},
	6016: {"DotProductInputAll", func(c *driver.ComputeCapabilities) bool { return c.Int8DotProduct }},
	6017: {"DotProductInput4x8Bit", func(c *driver.ComputeCapabilities) bool { return c.Int8DotProduct }},
	6018: {"DotProductInput4x8BitPacked", func(c *driver.ComputeCapabilities) bool { return c.Int8DotProduct }},
	6019: {"DotProduct", func(c *driver.ComputeCapabilities) bool { return c.Int8DotProduct }},
}

// spvExtensionNeeds maps the extensions that name a device feature to the capability that must be reported.
var spvExtensionNeeds = map[string]struct {
	name string
	need func(*driver.ComputeCapabilities) bool
}{
	"SPV_KHR_cooperative_matrix":  {"CooperativeMatrix", func(c *driver.ComputeCapabilities) bool { return c.CooperativeMatrix }},
	"SPV_KHR_bfloat16":            {"BFloat16", func(c *driver.ComputeCapabilities) bool { return c.BFloat16 }},
	"SPV_KHR_8bit_storage":        {"Int8", func(c *driver.ComputeCapabilities) bool { return c.Integer8 }},
	"SPV_KHR_integer_dot_product": {"IntegerDotProduct", func(c *driver.ComputeCapabilities) bool { return c.Int8DotProduct }},
}

func feat(f driver.ShaderFeatures) func(*driver.ComputeCapabilities) bool {
	return func(c *driver.ComputeCapabilities) bool { return c.ShaderFeatures&f == f }
}

func subgroup(o driver.SubgroupOps) func(*driver.ComputeCapabilities) bool {
	return func(c *driver.ComputeCapabilities) bool { return c.SubgroupOps&o == o }
}

// checkSPIRV reads the SPIR-V the shader carries, when the backend takes it, so bytes that are not a module are refused
// with a typed error before any driver sees them, and returns the names of the declared capabilities and extensions
// the device lacks. Reflection-derived checks do not cover a raw blob, which lists no features.
func (d *Device) checkSPIRV(op string, sh Shader) (missing []string, err error) {
	code := sh.Code(shader.SPIRV)
	if len(code) == 0 {
		return nil, nil
	}
	if ts := d.caps.CodeTargets; ts != 0 && ts&(1<<uint(shader.SPIRV)) == 0 {
		return nil, nil
	}
	m, perr := spirv.Parse(code)
	if perr != nil {
		var fe *spirv.FormatError
		if errors.As(perr, &fe) {
			return nil, &ShapeError{Op: op, Arg: "shader", Msg: perr.Error()}
		}
		return nil, perr
	}
	name := sh.FunctionName(shader.SPIRV)
	if name == "" {
		name = sh.EntryName()
	}
	model, stageName := uint32(spirv.ModelCompute), "compute"
	switch sh.ShaderStage() {
	case shader.Vertex:
		model, stageName = spirv.ModelVertex, "vertex"
	case shader.Pixel:
		model, stageName = spirv.ModelFragment, "fragment"
	}
	ep, found := m.EntryFor(name, model)
	if !found {
		return nil, &ShapeError{Op: op, Arg: "shader", Msg: "SPIR-V: the module has no " + stageName + " entry point called \"" + name + "\""}
	}
	c := &d.caps.Compute
	seen := map[string]bool{}
	add := func(n string) {
		if !seen[n] {
			seen[n] = true
			missing = append(missing, n)
		}
	}
	if ep.HasLocalSize && model == spirv.ModelCompute {
		// Vulkan 1.3 maxComputeWorkGroupSize and maxComputeWorkGroupInvocations: a module's own LocalSize must fit.
		inv := uint64(1)
		for i, n := range ep.LocalSize {
			if n == 0 {
				return nil, &ShapeError{Op: op, Arg: "shader", Msg: "SPIR-V: the entry point's LocalSize is zero on an axis"}
			}
			if m := c.MaxWorkgroupSize[i]; m != 0 && n > m {
				add("MaxWorkgroupSize")
			}
			inv *= uint64(n)
		}
		if m := c.MaxWorkgroupInvocations; m != 0 && inv > uint64(m) {
			add("MaxWorkgroupInvocations")
		}
	}
	for _, cp := range m.Capabilities {
		if need, ok := spvCapabilityNeeds[cp]; ok && !need.need(c) {
			add(need.name)
		}
	}
	for _, e := range m.Extensions {
		if !strings.HasPrefix(e, "SPV_") {
			return nil, &ShapeError{Op: op, Arg: "shader", Msg: "SPIR-V: the extension name " + quoteShort(e) + " is not a SPIR-V extension"}
		}
		if need, ok := spvExtensionNeeds[e]; ok && !need.need(c) {
			add(need.name)
		}
	}
	if c.CooperativeMatrix {
		for _, cm := range m.CoopMatrices {
			if !coopListed(c.CooperativeMatrices, cm) {
				add("CooperativeMatrixShape")
				break
			}
		}
	}
	return missing, nil
}

// coopListed reports whether the device lists a shape that has the matrix as its A, B or accumulator operand
// (VK_KHR_cooperative_matrix: an operand of any other size or type is not supported at subgroup scope).
func coopListed(shapes []driver.CooperativeMatrixShape, cm spirv.CoopMatrix) bool {
	const scopeSubgroup = 3
	if cm.Scope != scopeSubgroup {
		return false
	}
	t := driver.ScalarType(cm.Component)
	for _, s := range shapes {
		switch cm.Use {
		case 0:
			if s.M == cm.Rows && s.K == cm.Cols && s.A == t {
				return true
			}
		case 1:
			if s.K == cm.Rows && s.N == cm.Cols && s.B == t {
				return true
			}
		default:
			if s.M == cm.Rows && s.N == cm.Cols && (s.C == t || s.Result == t) {
				return true
			}
		}
	}
	return false
}

func quoteShort(s string) string {
	if len(s) > 40 {
		s = s[:40] + "..."
	}
	return `"` + s + `"`
}
