//go:build js && wasm

package webgpu

import (
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

// WebGPU copies between buffers and textures only in rows of a multiple of 256 bytes. A caller's layout has any row
// pitch, so such a copy goes through a scratch buffer: a small compute pass moves the rows between the two pitches
// (one thread per destination word, so no two threads write a word), and the real copy uses the scratch buffer.

const repackWGSL = `
struct P {
  srcOff: u32, srcPitch: u32, dstOff: u32, dstPitch: u32,
  rowBytes: u32, rows: u32, firstWord: u32, endWord: u32,
  stride: u32, pad0: u32, pad1: u32, pad2: u32,
};
@group(0) @binding(0) var<storage, read> src: array<u32>;
@group(0) @binding(1) var<storage, read_write> dst: array<u32>;
@group(0) @binding(2) var<uniform> p: P;
fn srcByte(i: u32) -> u32 { return (src[i >> 2u] >> ((i & 3u) * 8u)) & 255u; }
@compute @workgroup_size(64)
fn main(@builtin(global_invocation_id) gid: vec3<u32>) {
  let w = p.firstWord + gid.x + gid.y * p.stride;
  if (w >= p.endWord) { return; }
  var word = dst[w];
  for (var k = 0u; k < 4u; k = k + 1u) {
    let db = w * 4u + k;
    if (db < p.dstOff) { continue; }
    let rel = db - p.dstOff;
    let row = rel / p.dstPitch;
    let col = rel % p.dstPitch;
    if (row >= p.rows || col >= p.rowBytes) { continue; }
    let sb = p.srcOff + row * p.srcPitch + col;
    word = (word & ~(255u << (k * 8u))) | (srcByte(sb) << (k * 8u));
  }
  dst[w] = word;
}
`

type repacker struct {
	pipe js.Value
	bgl  js.Value
}

func (d *device) repack() *repacker {
	if d.rp != nil {
		return d.rp
	}
	entries := arr(
		obj("binding", 0, "visibility", visCompute, "buffer", obj("type", "read-only-storage")),
		obj("binding", 1, "visibility", visCompute, "buffer", obj("type", "storage")),
		obj("binding", 2, "visibility", visCompute, "buffer", obj("type", "uniform")),
	)
	bgl := d.dev.Call("createBindGroupLayout", obj("entries", entries))
	pl := d.dev.Call("createPipelineLayout", obj("bindGroupLayouts", arr(bgl)))
	mod := d.dev.Call("createShaderModule", obj("code", repackWGSL))
	d.rp = &repacker{bgl: bgl, pipe: d.dev.Call("createComputePipeline", obj("layout", pl, "compute", obj("module", mod, "entryPoint", "main")))}
	return d.rp
}

// bindRange is the part of a buffer a pass binds: all of it, up to the storage binding limit.
func (d *device) bindSize(gpu uint64) float64 {
	if m := d.caps.Compute.MaxStorageBufferBindingBytes; gpu > m {
		gpu = m
	}
	return float64(gpu)
}

// encodeRepack moves rows bytes-by-bytes: row r of the source starts at srcOff+r*srcPitch, row r of the destination at
// dstOff+r*dstPitch, each rowBytes long. Bytes of the destination outside the rows stay as they were.
func (d *device) encodeRepack(enc, src js.Value, srcGPU uint64, dst js.Value, dstGPU uint64, srcOff, srcPitch, dstOff, dstPitch, rowBytes, rows uint64, temps *[]js.Value) {
	rp := d.repack()
	first := dstOff / 4
	end := (dstOff + (rows-1)*dstPitch + rowBytes + 3) / 4
	groups := (end - first + 63) / 64
	gx := groups
	if gx > 65535 {
		gx = 65535
	}
	gy := (groups + gx - 1) / gx
	params := []uint32{uint32(srcOff), uint32(srcPitch), uint32(dstOff), uint32(dstPitch), uint32(rowBytes), uint32(rows), uint32(first), uint32(end), uint32(gx * 64), 0, 0, 0}
	raw := make([]byte, 48)
	for i, v := range params {
		raw[i*4], raw[i*4+1], raw[i*4+2], raw[i*4+3] = byte(v), byte(v>>8), byte(v>>16), byte(v>>24)
	}
	ub := d.dev.Call("createBuffer", obj("size", 48, "usage", bufUniform|bufCopyDst))
	*temps = append(*temps, ub)
	d.queue.Call("writeBuffer", ub, 0, toJSBytes(raw))
	bg := d.dev.Call("createBindGroup", obj("layout", rp.bgl, "entries", arr(
		obj("binding", 0, "resource", obj("buffer", src, "offset", 0, "size", d.bindSize(srcGPU))),
		obj("binding", 1, "resource", obj("buffer", dst, "offset", 0, "size", d.bindSize(dstGPU))),
		obj("binding", 2, "resource", obj("buffer", ub, "offset", 0, "size", 48)),
	)))
	pass := enc.Call("beginComputePass")
	pass.Call("setPipeline", rp.pipe)
	pass.Call("setBindGroup", 0, bg)
	pass.Call("dispatchWorkgroups", gx, gy, 1)
	pass.Call("end")
}

func (d *device) scratch(size uint64, temps *[]js.Value) js.Value {
	b := d.dev.Call("createBuffer", obj("size", float64(size), "usage", bufStorage|bufCopySrc|bufCopyDst))
	*temps = append(*temps, b)
	return b
}

func texelLayoutCheck(t *texture) error {
	if t.desc.Format == driver.FormatDepth32FloatStencil8 || t.desc.Format == driver.FormatDepth32Float {
		return &driver.UnsupportedError{Capability: driver.CapabilityDepthCopy, Detail: "expected a buffer copy of the depth aspect; actual WebGPU copies depth32float only between textures of the same format (26.1.2.2)"}
	}
	return nil
}

func (d *device) copyBufferToTexture(enc js.Value, c driver.CopyBufferToTexture, temps *[]js.Value) error {
	t, b := c.Dst.(*texture), c.Src.(*buffer)
	if err := texelLayoutCheck(t); err != nil {
		return err
	}
	bpt := uint64(t.desc.Format.BytesPerTexel())
	r := c.Region
	slices := uint64(1)
	if t.desc.Dimension == driver.Dimension3D {
		slices = uint64(r.Depth)
	}
	h, rowBytes := uint64(r.Height), uint64(r.Width)*bpt
	origin, size := regionGeom(t, r)
	if c.Layout.BytesPerRow%256 == 0 || (h == 1 && slices == 1) {
		enc.Call("copyBufferToTexture", bufLayout(b.js, c.Layout, h == 1 && slices == 1), obj("texture", t.js, "mipLevel", r.Mip, "origin", origin), size)
		return nil
	}
	pitch := roundUp(rowBytes, 256)
	sc := d.scratch(pitch*h*slices, temps)
	for z := uint64(0); z < slices; z++ {
		d.encodeRepack(enc, b.js, b.gpu, sc, pitch*h*slices, c.Layout.Offset+z*c.Layout.RowsPerImage*c.Layout.BytesPerRow, c.Layout.BytesPerRow, z*pitch*h, pitch, rowBytes, h, temps)
	}
	enc.Call("copyBufferToTexture", obj("buffer", sc, "offset", 0, "bytesPerRow", float64(pitch), "rowsPerImage", float64(h)),
		obj("texture", t.js, "mipLevel", r.Mip, "origin", origin), size)
	return nil
}

func (d *device) copyTextureToBuffer(enc js.Value, c driver.CopyTextureToBuffer, temps *[]js.Value) error {
	t, b := c.Src.(*texture), c.Dst.(*buffer)
	if err := texelLayoutCheck(t); err != nil {
		return err
	}
	bpt := uint64(t.desc.Format.BytesPerTexel())
	r := c.Region
	slices := uint64(1)
	if t.desc.Dimension == driver.Dimension3D {
		slices = uint64(r.Depth)
	}
	h, rowBytes := uint64(r.Height), uint64(r.Width)*bpt
	origin, size := regionGeom(t, r)
	if c.Layout.BytesPerRow%256 == 0 || (h == 1 && slices == 1) {
		enc.Call("copyTextureToBuffer", obj("texture", t.js, "mipLevel", r.Mip, "origin", origin), bufLayout(b.js, c.Layout, h == 1 && slices == 1), size)
		return nil
	}
	pitch := roundUp(rowBytes, 256)
	sc := d.scratch(pitch*h*slices, temps)
	enc.Call("copyTextureToBuffer", obj("texture", t.js, "mipLevel", r.Mip, "origin", origin),
		obj("buffer", sc, "offset", 0, "bytesPerRow", float64(pitch), "rowsPerImage", float64(h)), size)
	for z := uint64(0); z < slices; z++ {
		d.encodeRepack(enc, sc, pitch*h*slices, b.js, b.gpu, z*pitch*h, pitch, c.Layout.Offset+z*c.Layout.RowsPerImage*c.Layout.BytesPerRow, c.Layout.BytesPerRow, rowBytes, h, temps)
	}
	return nil
}

// bufLayout is the buffer side of a copy. A copy of one row names no pitch: WebGPU wants every given bytesPerRow to be a
// multiple of 256, and a single row needs none (WebGPU 13.5).
func bufLayout(b js.Value, l driver.BufferTextureCopy, single bool) js.Value {
	if single {
		return obj("buffer", b, "offset", float64(l.Offset))
	}
	return obj("buffer", b, "offset", float64(l.Offset), "bytesPerRow", float64(l.BytesPerRow), "rowsPerImage", float64(l.RowsPerImage))
}
