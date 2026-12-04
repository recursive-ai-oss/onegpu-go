package webgpu

import (
	"regexp"
	"strconv"
	"strings"
)

// This file has no browser in it, so it builds and is tested on every platform.
//
// WebGPU checks a pipeline's bind group layouts against the types the shader declares, so the backend reads the
// module-scope resource declarations of the WGSL it is given. The text comes from oneshader's WGSL backend (or the same
// shape from any other generator): `@group(G) @binding(B) var<space> name: type;`.

type wgDecl struct {
	group, binding uint32
	space          string // "uniform", "storage", "" (handles)
	access         string // "read", "read_write" for storage
	name, typ      string
	vis            int // shader stages that declare it
}

var declRE = regexp.MustCompile(`@group\(\s*(\d+)\s*\)\s*@binding\(\s*(\d+)\s*\)\s*var\s*(?:<([^>]*)>)?\s*(\w+)\s*:\s*([^;]+);`)

// scanWGSL lists the resource declarations of src, in source order.
func scanWGSL(src string, vis int) []wgDecl {
	var out []wgDecl
	for _, m := range declRE.FindAllStringSubmatch(src, -1) {
		g, _ := strconv.ParseUint(m[1], 10, 32)
		b, _ := strconv.ParseUint(m[2], 10, 32)
		d := wgDecl{group: uint32(g), binding: uint32(b), name: m[4], typ: strings.TrimSpace(m[5]), vis: vis}
		if sp := strings.TrimSpace(m[3]); sp != "" {
			parts := strings.Split(sp, ",")
			d.space = strings.TrimSpace(parts[0])
			d.access = "read"
			if len(parts) > 1 {
				d.access = strings.TrimSpace(parts[1])
			}
		}
		out = append(out, d)
	}
	return out
}

// samplesTexture reports whether src samples (or gathers from) the texture called name with a sampler.
func samplesTexture(src, name string) bool {
	re := regexp.MustCompile(`texture(?:Sample|Gather)\w*\(\s*` + regexp.QuoteMeta(name) + `\b`)
	return re.MatchString(src)
}

// texInfo is the bind group layout entry a texture or sampler declaration needs.
type texInfo struct {
	kind         string // "texture", "storage", "sampler"
	dim          string
	sampleType   string
	multi        bool
	format       string
	access       string
	comparison   bool
	depth        bool
	nonFiltering bool
}

var texRE = regexp.MustCompile(`^texture_(multisampled_|depth_multisampled_|depth_|storage_)?(1d|2d_array|2d|3d|cube_array|cube)\s*(?:<\s*([^>]*)>)?$`)

func parseTexType(t string) (texInfo, bool) {
	switch t {
	case "sampler":
		return texInfo{kind: "sampler"}, true
	case "sampler_comparison":
		return texInfo{kind: "sampler", comparison: true}, true
	}
	m := texRE.FindStringSubmatch(t)
	if m == nil {
		return texInfo{}, false
	}
	ti := texInfo{kind: "texture", dim: strings.ReplaceAll(m[2], "_", "-")}
	args := strings.TrimSpace(m[3])
	switch m[1] {
	case "storage_":
		ti.kind = "storage"
		parts := strings.Split(args, ",")
		ti.format = strings.TrimSpace(parts[0])
		acc := "write"
		if len(parts) > 1 {
			acc = strings.TrimSpace(parts[1])
		}
		ti.access = map[string]string{"write": "write-only", "read": "read-only", "read_write": "read-write"}[acc]
	case "depth_":
		ti.sampleType, ti.depth = "depth", true
	case "depth_multisampled_":
		ti.sampleType, ti.depth, ti.multi = "depth", true, true
	case "multisampled_":
		ti.multi = true
		ti.sampleType = scalarSampleType(args)
	default:
		ti.sampleType = scalarSampleType(args)
	}
	return ti, true
}

func scalarSampleType(a string) string {
	switch a {
	case "i32":
		return "sint"
	case "u32":
		return "uint"
	}
	return "float"
}

// shader stage visibility bits (GPUShaderStage).
const (
	visVertex   = 1
	visFragment = 2
	visCompute  = 4
)

var rwStorageRE = regexp.MustCompile(`(var\s+(\w+)\s*:\s*texture_storage_\w+\s*<\s*(\w+)\s*,\s*)read_write(\s*>)`)

// rwFormats are the storage texture formats WebGPU lets a shader read and write (WebGPU 26.1.1, STORAGE_BINDING).
var rwFormats = map[string]bool{"r32float": true, "r32uint": true, "r32sint": true}

// writeOnlyStorage rewrites the storage textures of src that are declared read_write, whose format allows no reading, and
// that the shader never loads from, as write-only. HLSL's RWTexture2D is read-write by name, and a shader that only stores
// to one would otherwise need a format the browser does not give a read-write binding. A shader that loads from the
// texture keeps its declaration (and the browser's refusal, which is the honest answer).
func writeOnlyStorage(src string) string {
	return rwStorageRE.ReplaceAllStringFunc(src, func(m string) string {
		sub := rwStorageRE.FindStringSubmatch(m)
		name, format := sub[2], sub[3]
		if rwFormats[format] || regexp.MustCompile(`textureLoad\(\s*`+regexp.QuoteMeta(name)+`\b`).MatchString(src) {
			return m
		}
		return sub[1] + "write" + sub[4]
	})
}
