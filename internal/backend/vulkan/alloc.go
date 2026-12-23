//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"fmt"
	"sync"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

const (
	vkBlockSize      = 64 << 20 // size of a shared block taken from the driver
	vkDedicatedAbove = 16 << 20 // allocations above this get a block of their own
)

type vkSpan struct{ off, size uint64 }

// vkBlock is one VkDeviceMemory carved into allocations by a first-fit free list.
type vkBlock struct {
	pool      *vkPool
	mem       vk.DeviceMemory
	size      uint64
	mapped    uintptr // base of the persistent mapping, 0 when the memory is not host-visible
	free      []vkSpan
	used      uint64
	dedicated bool
}

type vkPoolKey struct {
	typeIdx uint32
	optimal bool // images in optimal tiling live apart from linear resources (bufferImageGranularity)
}

type vkPool struct {
	key    vkPoolKey
	blocks []*vkBlock
}

// vkAllocation is a range of a block.
type vkAllocation struct {
	block *vkBlock
	off   uint64
	size  uint64
}

// Memory is the device memory the allocation lives in and the offset to bind at.
func (a *vkAllocation) memory() (vk.DeviceMemory, uint64) { return a.block.mem, a.off }

// ptr is the host address of the allocation's first byte, 0 when it is not mapped.
func (a *vkAllocation) ptr() uintptr {
	if a.block.mapped == 0 {
		return 0
	}
	return a.block.mapped + uintptr(a.off)
}

// vkAllocator is the device's own memory sub-allocator: it takes large blocks from the driver and hands out aligned
// ranges, so a device makes few vkAllocateMemory calls (drivers allow as few as 4096 live ones).
type vkAllocator struct {
	d  *vkDevice
	mu sync.Mutex

	pools     map[vkPoolKey]*vkPool
	reserved  uint64 // bytes held from the driver
	used      uint64 // bytes of live allocations
	allocs    uint64 // live allocations
	blockSize uint64
}

func newVkAllocator(d *vkDevice) *vkAllocator {
	a := &vkAllocator{d: d, pools: map[vkPoolKey]*vkPool{}, blockSize: vkBlockSize}
	// A device with little memory gets smaller blocks.
	var best uint64
	for i := uint32(0); i < d.mem.MemoryHeapCount && i < 16; i++ {
		best = max(best, uint64(d.mem.MemoryHeaps[i].Size))
	}
	if best > 0 && best/8 < a.blockSize {
		a.blockSize = max(best/8, 1<<20)
	}
	return a
}

// vkMemWant says which memory a resource wants: required properties must be there, preferred ones are taken when a type has them.
type vkMemWant struct {
	required, preferred vk.MemoryPropertyFlags
}

// typeFor picks the memory type: among the types the resource allows, the first that has the required and the
// preferred properties, else the first that has the required ones.
func (a *vkAllocator) typeFor(bits uint32, w vkMemWant) (uint32, bool) {
	m := &a.d.mem
	for pass := 0; pass < 2; pass++ {
		need := w.required | w.preferred
		if pass == 1 {
			need = w.required
		}
		for i := uint32(0); i < m.MemoryTypeCount && i < 32; i++ {
			if bits&(1<<i) == 0 {
				continue
			}
			if m.MemoryTypes[i].PropertyFlags&need == need {
				return i, true
			}
		}
	}
	return 0, false
}

func (a *vkAllocator) coherent(typeIdx uint32) bool {
	return a.d.mem.MemoryTypes[typeIdx].PropertyFlags&vk.MemoryPropertyHostCoherentBit != 0
}

func (a *vkAllocator) hostVisible(typeIdx uint32) bool {
	return a.d.mem.MemoryTypes[typeIdx].PropertyFlags&vk.MemoryPropertyHostVisibleBit != 0
}

// alloc returns memory for a resource with the given requirements.
func (a *vkAllocator) alloc(req vk.MemoryRequirements, w vkMemWant, optimal, dedicated bool) (*vkAllocation, error) {
	idx, ok := a.typeFor(req.MemoryTypeBits, w)
	if !ok {
		return nil, fmt.Errorf("no memory type has the required properties: %w", driver.ErrCommandFailed)
	}
	size := uint64(req.Size)
	// Vulkan 1.3 vkAllocateMemory (VUID-vkAllocateMemory-pAllocateInfo-01713, and maxMemoryAllocationSize in
	// VkPhysicalDeviceMaintenance3Properties): a request over the heap or the allocation limit is refused here, as out
	// of memory, instead of being handed to the driver.
	heap := uint64(a.d.mem.MemoryHeaps[a.d.mem.MemoryTypes[idx].HeapIndex&15].Size)
	if limit := a.d.caps.Compute.MaxBufferBytes; size > heap || (limit != 0 && size > limit) {
		return nil, fmt.Errorf("an allocation of %d bytes is larger than the device's memory (heap %d bytes, allocation limit %d): %w", size, heap, limit, driver.ErrOutOfMemory)
	}
	align := max(uint64(req.Alignment), 1)
	if a.hostVisible(idx) && !a.coherent(idx) {
		align = max(align, uint64(a.d.props.Limits.NonCoherentAtomSize))
		size = (size + align - 1) &^ (align - 1)
	}
	a.mu.Lock()
	defer a.mu.Unlock()
	pool := a.pools[vkPoolKey{idx, optimal}]
	if pool == nil {
		pool = &vkPool{key: vkPoolKey{idx, optimal}}
		a.pools[pool.key] = pool
	}
	if size <= vkDedicatedAbove && !dedicated {
		for _, b := range pool.blocks {
			if !b.dedicated {
				if al, ok := b.carve(size, align); ok {
					a.used += size
					a.allocs++
					return al, nil
				}
			}
		}
		b, err := a.newBlock(pool, a.blockSize, false)
		if err != nil {
			// The driver refused a whole block: try one that fits this allocation alone.
			b, err = a.newBlock(pool, size, true)
			if err != nil {
				return nil, err
			}
		}
		al, _ := b.carve(size, align)
		a.used += size
		a.allocs++
		return al, nil
	}
	b, err := a.newBlock(pool, size, true)
	if err != nil {
		return nil, err
	}
	al, _ := b.carve(size, 1)
	a.used += size
	a.allocs++
	return al, nil
}

// newBlock takes a block from the driver; a.mu is held.
func (a *vkAllocator) newBlock(pool *vkPool, size uint64, dedicated bool) (*vkBlock, error) {
	d := a.d
	ai := vk.NewMemoryAllocateInfo()
	ai.AllocationSize = vk.DeviceSize(size)
	ai.MemoryTypeIndex = pool.key.typeIdx
	var mem vk.DeviceMemory
	r := d.fns.AllocateMemory(d.handle, &ai, nil, &mem)
	if r != vk.Success {
		return nil, vkResultError("vkAllocateMemory", r)
	}
	b := &vkBlock{pool: pool, mem: mem, size: size, dedicated: dedicated, free: []vkSpan{{0, size}}}
	d.registerHandle(uint64(mem))
	if a.hostVisible(pool.key.typeIdx) {
		var p unsafe.Pointer
		if r := d.fns.MapMemory(d.handle, mem, 0, vk.DeviceSize(size), 0, &p); r != vk.Success {
			d.fns.FreeMemory(d.handle, mem, nil)
			d.unregisterHandle(uint64(mem))
			return nil, vkResultError("vkMapMemory", r)
		}
		b.mapped = uintptr(p)
	}
	pool.blocks = append(pool.blocks, b)
	a.reserved += size
	return b, nil
}

// carve takes an aligned range from the first free span that holds it.
func (b *vkBlock) carve(size, align uint64) (*vkAllocation, bool) {
	for i, s := range b.free {
		start := (s.off + align - 1) &^ (align - 1)
		end := start + size
		if end > s.off+s.size {
			continue
		}
		var rest []vkSpan
		if start > s.off {
			rest = append(rest, vkSpan{s.off, start - s.off})
		}
		if end < s.off+s.size {
			rest = append(rest, vkSpan{end, s.off + s.size - end})
		}
		b.free = append(b.free[:i], append(rest, b.free[i+1:]...)...)
		b.used += size
		return &vkAllocation{block: b, off: start, size: size}, true
	}
	return nil, false
}

// release returns an allocation's range; an empty shared block is given back unless it is the pool's last.
func (a *vkAllocator) release(al *vkAllocation) {
	a.mu.Lock()
	defer a.mu.Unlock()
	b := al.block
	// Insert in order and merge neighbours.
	i := 0
	for i < len(b.free) && b.free[i].off < al.off {
		i++
	}
	b.free = append(b.free, vkSpan{})
	copy(b.free[i+1:], b.free[i:])
	b.free[i] = vkSpan{al.off, al.size}
	if i+1 < len(b.free) && b.free[i].off+b.free[i].size == b.free[i+1].off {
		b.free[i].size += b.free[i+1].size
		b.free = append(b.free[:i+1], b.free[i+2:]...)
	}
	if i > 0 && b.free[i-1].off+b.free[i-1].size == b.free[i].off {
		b.free[i-1].size += b.free[i].size
		b.free = append(b.free[:i], b.free[i+1:]...)
	}
	b.used -= al.size
	a.used -= al.size
	a.allocs--
	if b.used == 0 && (b.dedicated || len(b.pool.blocks) > 1) {
		a.dropBlock(b)
	}
}

func (a *vkAllocator) dropBlock(b *vkBlock) {
	d := a.d
	if b.mapped != 0 {
		d.fns.UnmapMemory(d.handle, b.mem)
	}
	d.fns.FreeMemory(d.handle, b.mem, nil)
	d.unregisterHandle(uint64(b.mem))
	a.reserved -= b.size
	p := b.pool
	for i, x := range p.blocks {
		if x == b {
			p.blocks = append(p.blocks[:i], p.blocks[i+1:]...)
			break
		}
	}
}

// freeAll gives every block back; used when the device is destroyed.
func (a *vkAllocator) freeAll() {
	a.mu.Lock()
	defer a.mu.Unlock()
	for _, p := range a.pools {
		for len(p.blocks) > 0 {
			a.dropBlock(p.blocks[0])
		}
	}
	a.used, a.allocs = 0, 0
}

func (a *vkAllocator) stats() (reserved, used, allocs uint64) {
	a.mu.Lock()
	defer a.mu.Unlock()
	return a.reserved, a.used, a.allocs
}

// flushRange makes host writes to a non-coherent allocation visible to the device; invalidate does the reverse
// before the host reads. Both are no-ops on coherent memory.
func (a *vkAllocator) flushRange(al *vkAllocation, off, size uint64) {
	a.syncRange(al, off, size, true)
}

func (a *vkAllocator) invalidateRange(al *vkAllocation, off, size uint64) {
	a.syncRange(al, off, size, false)
}

func (a *vkAllocator) syncRange(al *vkAllocation, off, size uint64, flush bool) {
	if a.coherent(al.block.pool.key.typeIdx) || al.block.mapped == 0 || size == 0 {
		return
	}
	atom := uint64(a.d.props.Limits.NonCoherentAtomSize)
	start := (al.off + off) &^ (atom - 1)
	end := (al.off + off + size + atom - 1) &^ (atom - 1)
	if end > al.block.size {
		end = al.block.size
	}
	rng := vk.NewMappedMemoryRange()
	rng.Memory = al.block.mem
	rng.Offset = vk.DeviceSize(start)
	rng.Size = vk.DeviceSize(end - start)
	if flush {
		a.d.fns.FlushMappedMemoryRanges(a.d.handle, 1, &rng)
	} else {
		a.d.fns.InvalidateMappedMemoryRanges(a.d.handle, 1, &rng)
	}
}
