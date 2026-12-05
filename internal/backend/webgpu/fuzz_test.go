package webgpu

import "testing"

// The WGSL the backend scans comes from the shader the caller hands to a pipeline, so the scanners must take any text.

func FuzzWGSLScan(f *testing.F) {
	f.Add(wgslPush, "texture_2d<f32>")
	f.Add("@group(0) @binding(0) var t: texture_storage_2d<rgba8unorm, read_write>;\nfn main() { textureStore(t, vec2(0), vec4(0)); }", "texture_storage_2d<r32float, read_write>")
	f.Add("@group(99999999999) @binding(1) var<storage, read> x: array<u32>;", "texture_depth_multisampled_2d")
	f.Add("@group(0) @binding(0) var s: sampler_comparison; @group(0) @binding(1) var d: texture_depth_cube_array;", "sampler_comparison")
	f.Fuzz(func(t *testing.T, src, typ string) {
		for _, d := range scanWGSL(src, visFragment) {
			parseTexType(d.typ)
			// The names the backend asks about are the ones the scan found: word characters only.
			samplesTexture(src, d.name)
		}
		parseTexType(typ)
		_ = writeOnlyStorage(src)
	})
}
