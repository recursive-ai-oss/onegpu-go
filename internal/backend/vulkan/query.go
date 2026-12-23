//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// vkQuerySet implements driver.QuerySet: a pool of timestamp queries and, per slot, the submission value that wrote it.
type vkQuerySet struct {
	d       *vkDevice
	handle  vk.QueryPool
	count   uint32
	written []uint64 // timeline value of the submission that wrote each slot, 0 when never written; guarded by d.mu
	key     uint64
	done    bool
}

// CreateQuerySet implements driver.ComputeDevice.
func (d *vkDevice) CreateQuerySet(count uint32) (driver.QuerySet, error) {
	if !d.caps.Timestamps {
		return nil, &driver.UnsupportedError{Capability: driver.CapabilityTimestamps, Detail: "expected timestamp queries; actual the device reports none"}
	}
	if err := d.lostError("CreateQuerySet"); err != nil {
		return nil, err
	}
	ci := vk.NewQueryPoolCreateInfo()
	ci.QueryType = vk.QueryTypeTimestamp
	ci.QueryCount = count
	q := &vkQuerySet{d: d, count: count, written: make([]uint64, count)}
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.closed {
		return nil, &driver.InvalidError{Arg: "device", Msg: "closed"}
	}
	if r := d.fns.CreateQueryPool(d.handle, &ci, nil, &q.handle); r != vk.Success {
		return nil, d.fail("vkCreateQueryPool", r)
	}
	d.registerHandle(uint64(q.handle))
	q.key = d.track(q.destroy)
	return q, nil
}

func (q *vkQuerySet) destroy() {
	q.d.fns.DestroyQueryPool(q.d.handle, q.handle, nil)
	q.d.unregisterHandle(uint64(q.handle))
}

// Close implements driver.QuerySet.
func (q *vkQuerySet) Close() error {
	d := q.d
	d.mu.Lock()
	defer d.mu.Unlock()
	if !q.done {
		q.done = true
		d.retire(q.key)
	}
	return nil
}

// ReadQueries implements driver.ComputeDevice. Ticks become nanoseconds with the device's timestampPeriod
// (Vulkan 1.3 19.5), after dropping the bits above timestampValidBits.
func (d *vkDevice) ReadQueries(set driver.QuerySet, first uint32, into []uint64) (bool, error) {
	q := set.(*vkQuerySet)
	if len(into) == 0 {
		return true, nil
	}
	d.mu.Lock()
	if err := d.lostError("ReadTimestamps"); err != nil {
		d.mu.Unlock()
		return false, err
	}
	var need uint64
	for i := range into {
		v := q.written[int(first)+i]
		if v == 0 {
			d.mu.Unlock()
			return false, nil
		}
		need = max(need, v)
	}
	d.mu.Unlock()
	if d.completed.Load() < need {
		cur, r := d.readCounter()
		if r != vk.Success {
			return false, d.fail("vkGetSemaphoreCounterValue", r)
		}
		if cur < need {
			return false, nil
		}
	}
	ticks := make([]uint64, len(into))
	r := d.fns.GetQueryPoolResults(d.handle, q.handle, first, uint32(len(into)), uintptr(8*len(into)), unsafe.Pointer(&ticks[0]), 8, vk.QueryResult64Bit)
	if r != vk.Success {
		return false, d.fail("vkGetQueryPoolResults", r)
	}
	mask := ^uint64(0)
	if bits := d.tsBits; bits > 0 && bits < 64 {
		mask = 1<<bits - 1
	}
	period := float64(d.props.Limits.TimestampPeriod)
	for i, t := range ticks {
		into[i] = uint64(float64(t&mask) * period)
	}
	return true, nil
}
