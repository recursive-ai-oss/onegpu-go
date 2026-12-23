//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// vkBuffer is a device-local buffer with its own memory range.
type vkBuffer struct {
	d      *vkDevice
	buf    vk.Buffer
	al     *vkAllocation
	size   uint64
	closed bool
}

func vkBufferUsage(u driver.BufferUsage) vk.BufferUsageFlags {
	// Every buffer can be the source and target of a copy: Write and Read go through copies.
	f := vk.BufferUsageTransferSrcBit | vk.BufferUsageTransferDstBit
	if u&driver.BufferVertex != 0 {
		f |= vk.BufferUsageVertexBufferBit
	}
	if u&driver.BufferIndex != 0 {
		f |= vk.BufferUsageIndexBufferBit
	}
	if u&driver.BufferUniform != 0 {
		f |= vk.BufferUsageUniformBufferBit
	}
	if u&driver.BufferStorage != 0 {
		f |= vk.BufferUsageStorageBufferBit
	}
	if u&driver.BufferIndirect != 0 {
		f |= vk.BufferUsageIndirectBufferBit
	}
	return f
}

// CreateBuffer implements driver.Device.
func (d *vkDevice) CreateBuffer(desc driver.BufferDesc) (driver.Buffer, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	if err := d.lostError("CreateBuffer"); err != nil {
		return nil, err
	}
	d.reap()
	bi := vk.NewBufferCreateInfo()
	bi.Size = vk.DeviceSize(desc.Size)
	bi.Usage = vkBufferUsage(desc.Usage)
	var buf vk.Buffer
	if r := d.fns.CreateBuffer(d.handle, &bi, nil, &buf); r != vk.Success {
		return nil, d.fail("vkCreateBuffer", r)
	}
	d.registerHandle(uint64(buf))
	fail := func(err error) (driver.Buffer, error) {
		d.fns.DestroyBuffer(d.handle, buf, nil)
		d.unregisterHandle(uint64(buf))
		return nil, err
	}
	var req vk.MemoryRequirements
	d.fns.GetBufferMemoryRequirements(d.handle, buf, &req)
	al, err := d.alloc.alloc(req, vkMemWant{preferred: vk.MemoryPropertyDeviceLocalBit}, false, false)
	if err != nil {
		return fail(fmt.Errorf("buffer of %d bytes: %w", desc.Size, err))
	}
	mem, off := al.memory()
	if r := d.fns.BindBufferMemory(d.handle, buf, mem, vk.DeviceSize(off)); r != vk.Success {
		d.alloc.release(al)
		return fail(d.fail("vkBindBufferMemory", r))
	}
	b := &vkBuffer{d: d, buf: buf, al: al, size: desc.Size}
	d.buffers[b] = struct{}{}
	d.usedBytes += desc.Size
	d.liveBuffers++
	return b, nil
}

// Close implements driver.Buffer. The memory is released once the submissions that may use the buffer have finished.
func (b *vkBuffer) Close() error {
	d := b.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if b.closed {
		return nil
	}
	b.closed = true
	delete(d.buffers, b)
	if d.closed {
		return nil
	}
	// Anything still in the open recording gets the next value.
	v := d.last
	if d.rec != 0 {
		v++
	}
	d.deferred = append(d.deferred, vkDeferred{value: v, free: func() { d.destroyBuffer(b) }})
	d.reap()
	return nil
}

// destroyBuffer releases the Vulkan objects of a buffer; d.mu is held and the GPU is done with it.
func (d *vkDevice) destroyBuffer(b *vkBuffer) {
	d.fns.DestroyBuffer(d.handle, b.buf, nil)
	d.unregisterHandle(uint64(b.buf))
	d.alloc.release(b.al)
	d.usedBytes -= b.size
	d.liveBuffers--
}
