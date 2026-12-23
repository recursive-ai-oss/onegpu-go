//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"runtime"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

// recordPass records a compute pass into the open recording; d.mu is held and d.rec is open. The root has checked
// every handle, range, count and offset (driver.ComputeDevice), so nothing here validates caller input again.
//
// Ordering (Vulkan 1.3 7.1): a full barrier opens the pass, so it sees every earlier write, and one follows every
// dispatch, so each dispatch sees every write of the ones before it and later commands see the whole pass.
func (d *vkDevice) recordPass(p driver.ComputePass) {
	cb := d.rec
	d.fullBarrier(cb)
	clear(d.recDst)
	if t := p.Timing; t != nil {
		q := t.Set.(*vkQuerySet)
		d.fns.CmdResetQueryPool(cb, q.handle, t.Begin, 1)
		d.fns.CmdResetQueryPool(cb, q.handle, t.End, 1)
		d.fns.CmdWriteTimestamp(cb, vk.PipelineStageTopOfPipeBit, q.handle, t.Begin)
		v := d.last + 1
		q.written[t.Begin], q.written[t.End] = v, v
	}
	var cur *vkPipeline
	var offs []uint32
	for i := range p.Dispatches {
		dp := &p.Dispatches[i]
		pl := dp.Pipeline.(*vkPipeline)
		if pl != cur {
			d.fns.CmdBindPipeline(cb, vk.PipelineBindPointCompute, pl.handle)
			cur = pl
		}
		for _, g := range dp.Groups {
			bg := g.Group.(*vkBindGroup)
			// One offset per dynamic binding in binding order; Vulkan takes one per dynamic descriptor.
			offs = offs[:0]
			next := 0
			for _, b := range bg.l.sets[g.Set].bindings {
				if !b.Dynamic {
					continue
				}
				for n := max(b.Count, 1); n > 0; n-- {
					offs = append(offs, g.Offsets[next])
				}
				next++
			}
			ds := bg.ds
			var po *uint32
			if len(offs) > 0 {
				po = &offs[0]
			}
			d.fns.CmdBindDescriptorSets(cb, vk.PipelineBindPointCompute, pl.l.handle, g.Set, 1, &ds, uint32(len(offs)), po)
			runtime.KeepAlive(&ds)
		}
		if len(dp.Push) > 0 {
			d.fns.CmdPushConstants(cb, pl.l.handle, vkAllStages, 0, uint32(len(dp.Push)), unsafe.Pointer(&dp.Push[0]))
			runtime.KeepAlive(dp.Push)
		}
		if dp.Indirect != nil {
			d.fns.CmdDispatchIndirect(cb, dp.Indirect.(*vkBuffer).buf, vk.DeviceSize(dp.IndirectOffset))
		} else {
			d.fns.CmdDispatch(cb, dp.Count[0], dp.Count[1], dp.Count[2])
		}
		d.fullBarrier(cb)
	}
	if t := p.Timing; t != nil {
		q := t.Set.(*vkQuerySet)
		d.fns.CmdWriteTimestamp(cb, vk.PipelineStageBottomOfPipeBit, q.handle, t.End)
	}
}
