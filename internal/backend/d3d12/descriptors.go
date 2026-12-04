//go:build windows && amd64

package d3d12

import (
	"fmt"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
)

// visibleHeap is a shader-visible descriptor heap and the handles of its start.
type visibleHeap struct {
	heap     com
	typ      int // heapCbvSrvUav or heapSampler
	capacity uint32
	cpu, gpu uint64
}

// acquireHeap returns a shader-visible heap of the type with room for n descriptors, reusing an idle one when it fits;
// d.mu is held. The frame owns it until the queue has finished the frame.
func (d *device) acquireHeap(f *frame, typ int, n uint32) (*visibleHeap, error) {
	limit := uint32(maxVisibleCbvSrvU)
	switch typ {
	case heapSampler:
		limit = maxVisibleSampler
	case heapRTV, heapDSV:
		limit = 64 // render target and depth views are never shader-visible; a pass uses at most nine
	}
	if n > limit {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityDescriptorHeap, Detail: "expected " + fmt.Sprintf("at most %d descriptors in one pass", limit) + "; actual " + fmt.Sprintf("%d", n)}
	}
	pool := d.heapPool[typ]
	for i, h := range pool {
		if h.capacity >= n {
			d.heapPool[typ] = append(pool[:i], pool[i+1:]...)
			f.heaps = append(f.heaps, h)
			return h, nil
		}
	}
	size := uint32(256)
	if typ == heapRTV || typ == heapDSV {
		size = 16
	}
	for size < n {
		size *= 2
	}
	size = min(size, limit)
	m := newMem(16)
	m.u32(0, uint32(typ))
	m.u32(4, size)
	if typ == heapRTV || typ == heapDSV {
		m.u32(8, 0)
	} else {
		m.u32(8, heapFlagVisible)
	}
	var out uintptr
	r := d.dev.call(14, m.addr(0), uintptr(unsafe.Pointer(&iidID3D12DescriptorHeap)), uintptr(unsafe.Pointer(&out)))
	m.free()
	if err := check(r); err != nil {
		return nil, d.failure("CreateDescriptorHeap", err)
	}
	h := &visibleHeap{heap: com(out), typ: typ, capacity: size}
	cpu := newMem(8)
	h.heap.call(9, cpu.addr(0)) // GetCPUDescriptorHandleForHeapStart(RetVal)
	h.cpu = cpu.rd64(0)
	cpu.free()
	if typ != heapRTV && typ != heapDSV {
		gpu := newMem(8)
		h.heap.call(10, gpu.addr(0)) // GetGPUDescriptorHandleForHeapStart(RetVal)
		h.gpu = gpu.rd64(0)
		gpu.free()
	}
	f.heaps = append(f.heaps, h)
	return h, nil
}

// bufferView describes one buffer range written into a descriptor.
type bufferView struct {
	b      *buffer
	offset uint64
	size   uint64
}

// writeCBV writes a constant-buffer view; the range is rounded up to the 256 bytes a CBV spans, which the buffer's
// allocation always holds because binding offsets are 256-byte aligned.
func (d *device) writeCBV(v bufferView, dst uint64) {
	m := newMem(16)
	m.u64(0, v.b.gpu+v.offset)
	m.u32(8, uint32(min(alignUp(v.size, constantBufferDataAlignment), v.b.asize-v.offset)))
	d.dev.call(17, m.addr(0), uintptr(dst)) // CreateConstantBufferView
	m.free()
}

// gpuAddress is the buffer's GPU virtual address (ID3D12Resource::GetGPUVirtualAddress).
func (b *buffer) gpuAddress() uint64 { return uint64(b.res.call(11)) }

// writeBufferSRV writes a raw (byte-address) shader-resource view of the range.
func (d *device) writeBufferSRV(v bufferView, dst uint64) {
	m := newMem(40)
	m.u32(0, dxgiR32Typeless)
	m.u32(4, srvBuffer)
	m.u32(8, srvDefaultMapping)
	m.u64(16, v.offset/4)
	m.u32(24, uint32(alignUp(v.size, 4)/4))
	m.u32(32, bufferFlagRaw)
	d.dev.call(18, uintptr(v.b.res), m.addr(0), uintptr(dst)) // CreateShaderResourceView
	m.free()
}

// writeBufferUAV writes a raw unordered-access view of the range.
func (d *device) writeBufferUAV(v bufferView, dst uint64) {
	m := newMem(40)
	m.u32(0, dxgiR32Typeless)
	m.u32(4, uavBuffer)
	m.u64(8, v.offset/4)
	m.u32(16, uint32(alignUp(v.size, 4)/4))
	m.u32(32, bufferFlagRaw)
	d.dev.call(19, uintptr(v.b.res), 0, m.addr(0), uintptr(dst)) // CreateUnorderedAccessView
	m.free()
}

// writeSampler writes a sampler descriptor.
func (d *device) writeSampler(s *sampler, dst uint64) {
	m := newMem(52)
	m.u32(0, s.filter)
	m.u32(4, s.addr[0])
	m.u32(8, s.addr[1])
	m.u32(12, s.addr[2])
	m.f32(16, 0)
	m.u32(20, s.aniso)
	m.u32(24, s.cmp)
	m.f32(44, s.minLod)
	m.f32(48, s.maxLod)
	d.dev.call(22, m.addr(0), uintptr(dst)) // CreateSampler
	m.free()
}
