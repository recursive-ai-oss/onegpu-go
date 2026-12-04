package webgpu

import "testing"

const wgslPush = `
struct type_u002e_PushConstant_u002e_Block {
    w: array<vec4<u32>, 8>,
}
struct type_u002e_RWStructuredBuffer_u002e_uint {
    member: array<u32>,
}
@group(0) @binding(1) var<uniform> pc: type_u002e_PushConstant_u002e_Block;
@group(0) @binding(0)
var<storage, read_write> Out: type_u002e_RWStructuredBuffer_u002e_uint;
@group(1) @binding(3) var<storage, read> In: array<u32>;
@compute @workgroup_size(32, 1, 1)
fn main() {}
`

func TestScanWGSL(t *testing.T) {
	got := scanWGSL(wgslPush, visCompute)
	want := []wgDecl{
		{group: 0, binding: 1, space: "uniform", access: "read", name: "pc", typ: "type_u002e_PushConstant_u002e_Block", vis: visCompute},
		{group: 0, binding: 0, space: "storage", access: "read_write", name: "Out", typ: "type_u002e_RWStructuredBuffer_u002e_uint", vis: visCompute},
		{group: 1, binding: 3, space: "storage", access: "read", name: "In", typ: "array<u32>", vis: visCompute},
	}
	if len(got) != len(want) {
		t.Fatalf("%d declarations, want %d: %+v", len(got), len(want), got)
	}
	for i := range want {
		if got[i] != want[i] {
			t.Errorf("declaration %d: %+v, want %+v", i, got[i], want[i])
		}
	}
}

func TestParseTexType(t *testing.T) {
	cases := []struct {
		in   string
		want texInfo
	}{
		{"sampler", texInfo{kind: "sampler"}},
		{"sampler_comparison", texInfo{kind: "sampler", comparison: true}},
		{"texture_2d<f32>", texInfo{kind: "texture", dim: "2d", sampleType: "float"}},
		{"texture_2d_array<u32>", texInfo{kind: "texture", dim: "2d-array", sampleType: "uint"}},
		{"texture_cube_array<i32>", texInfo{kind: "texture", dim: "cube-array", sampleType: "sint"}},
		{"texture_3d<f32>", texInfo{kind: "texture", dim: "3d", sampleType: "float"}},
		{"texture_depth_2d", texInfo{kind: "texture", dim: "2d", sampleType: "depth", depth: true}},
		{"texture_depth_multisampled_2d", texInfo{kind: "texture", dim: "2d", sampleType: "depth", depth: true, multi: true}},
		{"texture_multisampled_2d<f32>", texInfo{kind: "texture", dim: "2d", sampleType: "float", multi: true}},
		{"texture_storage_2d<rgba8unorm,write>", texInfo{kind: "storage", dim: "2d", format: "rgba8unorm", access: "write-only"}},
		{"texture_storage_2d<r32float, read_write>", texInfo{kind: "storage", dim: "2d", format: "r32float", access: "read-write"}},
	}
	for _, c := range cases {
		got, ok := parseTexType(c.in)
		if !ok || got != c.want {
			t.Errorf("%s: %+v (%v), want %+v", c.in, got, ok, c.want)
		}
	}
	if _, ok := parseTexType("array<u32>"); ok {
		t.Error("a buffer type is not a texture type")
	}
}

func TestSamplesTexture(t *testing.T) {
	src := "let a = textureSample(tex, smp, uv); let b = textureLoad(other, xy, 0);"
	if !samplesTexture(src, "tex") || samplesTexture(src, "other") || samplesTexture(src, "te") {
		t.Fatal("only a texture named in a sampling call is sampled")
	}
}

func TestWriteOnlyStorage(t *testing.T) {
	src := `@group(0) @binding(0) var T: texture_storage_2d<rgba8unorm,read_write>;
@group(0) @binding(1) var U: texture_storage_2d<rgba8unorm, read_write>;
@group(0) @binding(2) var V: texture_storage_2d<r32float,read_write>;
fn f() { textureStore(T, xy, v); let a = textureLoad(U, xy); }`
	want := `@group(0) @binding(0) var T: texture_storage_2d<rgba8unorm,write>;
@group(0) @binding(1) var U: texture_storage_2d<rgba8unorm, read_write>;
@group(0) @binding(2) var V: texture_storage_2d<r32float,read_write>;
fn f() { textureStore(T, xy, v); let a = textureLoad(U, xy); }`
	if got := writeOnlyStorage(src); got != want {
		t.Fatalf("got:\n%s", got)
	}
}
