package onegpu

import "context"

// Dispatch records one dispatch of k over groups workgroups (see [Kernel.GroupsFor]) as a pass of its own. Each bind group
// goes to the set it was made for; a kernel with several sets takes one group per set. It is the short form of
// [Encoder.BeginComputePass], [ComputePass.SetPipeline], [ComputePass.SetBindGroup], [ComputePass.Dispatch] and
// [ComputePass.End], with the same checks and errors; a failed call records nothing. Bind groups with dynamic
// bindings and timed passes need the pass methods.
func (e *Encoder) Dispatch(k *Kernel, groups [3]uint32, bind ...*BindGroup) error {
	return e.dispatch("Encoder.Dispatch", k, nil, bind, func(p *ComputePass) error {
		return p.Dispatch(groups[0], groups[1], groups[2])
	})
}

// DispatchPush is [Encoder.Dispatch] for a kernel with push constants: push is written at offset 0 of the push block,
// whose size is a multiple of 4 and at most the layout's push range.
func (e *Encoder) DispatchPush(k *Kernel, groups [3]uint32, push []byte, bind ...*BindGroup) error {
	return e.dispatch("Encoder.DispatchPush", k, push, bind, func(p *ComputePass) error {
		return p.Dispatch(groups[0], groups[1], groups[2])
	})
}

// DispatchIndirect records a dispatch of k whose group counts are read from buf at offset when it runs, as
// [ComputePass.DispatchIndirect] does; bind as for [Encoder.Dispatch].
func (e *Encoder) DispatchIndirect(k *Kernel, buf *Buffer, offset uint64, bind ...*BindGroup) error {
	return e.dispatch("Encoder.DispatchIndirect", k, nil, bind, func(p *ComputePass) error {
		return p.DispatchIndirect(buf, offset)
	})
}

func (e *Encoder) dispatch(op string, k *Kernel, push []byte, bind []*BindGroup, record func(*ComputePass) error) error {
	if k == nil {
		return &ShapeError{Op: op, Arg: "kernel", Msg: "is nil"}
	}
	p, err := e.BeginComputePass(ComputePassDesc{})
	if err != nil {
		return err
	}
	fail := func(err error) error {
		// Drop the half-recorded pass so the encoder stays usable and unchanged.
		e.pass = nil
		p.ended = true
		e.passes--
		return err
	}
	if err := p.SetPipeline(k.pipeline); err != nil {
		return fail(err)
	}
	for _, g := range bind {
		if g == nil {
			return fail(&ShapeError{Op: op, Arg: "bind", Msg: "holds a nil bind group"})
		}
		if err := p.SetBindGroup(g.set, g); err != nil {
			return fail(err)
		}
	}
	if len(push) > 0 {
		if err := p.SetPushConstants(0, push); err != nil {
			return fail(err)
		}
	}
	if err := record(p); err != nil {
		return fail(err)
	}
	return p.End()
}

// Run records with one encoder, submits it and waits until the device has finished: the short form of
// [Device.NewEncoder], [Device.Submit] and [Device.WaitIdle]. record fills the encoder; when it returns an error nothing
// is submitted and Run returns that error. ctx bounds the submission and the wait; the work it started keeps running
// when ctx ends, as for [Device.WaitIdle]. Objects the recording uses can be closed once Run returns.
func (d *Device) Run(ctx context.Context, record func(*Encoder) error) error {
	enc, err := d.NewEncoder()
	if err != nil {
		return err
	}
	if err := record(enc); err != nil {
		return err
	}
	if err := d.Submit(ctx, enc); err != nil {
		return err
	}
	return d.WaitIdle(ctx)
}
