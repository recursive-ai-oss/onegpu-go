package cpu

import (
	"context"
	"errors"
	"sync/atomic"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/irexec"
)

// A CPU submission runs on the caller's goroutine, so a shader that never finishes would hold the caller for good.
// Three things end it:
//
//   - the caller's context, through SubmitContext (the submission returns ctx.Err());
//   - the root declaring the device lost or closing it, through Interrupt (the submission returns a *driver.LostError);
//   - the execution budget: an invocation that takes more than maxBranches branches ends the submission with a
//     *driver.LostError of reason LostNoProgress, the part a GPU's watchdog plays.
//
// The shader interpreter reads one atomic flag between workgroups and every 1024 branches, so the check costs
// nothing a benchmark can see.

// runState is the stop signal of one submission.
type runState struct {
	flag  atomic.Bool
	cause atomic.Pointer[error]
}

// trip ends the submission with err; the first cause wins.
func (r *runState) trip(err error) {
	r.cause.CompareAndSwap(nil, &err)
	r.flag.Store(true)
}

var _ driver.Interrupter = (*device)(nil)
var _ driver.ContextSubmitter = (*device)(nil)

// Interrupt implements driver.Interrupter.
func (d *device) Interrupt(info driver.LostInfo) {
	d.dead.CompareAndSwap(nil, &info)
	if r := d.run.Load(); r != nil {
		r.trip(&driver.LostError{Info: info})
	}
}

// SubmitContext implements driver.ContextSubmitter.
func (d *device) SubmitContext(ctx context.Context, cmds []driver.Command) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	rs := new(runState)
	if ctx.Done() != nil {
		defer context.AfterFunc(ctx, func() { rs.trip(ctx.Err()) })()
	}
	d.mu.Lock()
	defer d.mu.Unlock()
	d.run.Store(rs)
	defer d.run.Store(nil)
	// Interrupt stores the loss before it looks for a run, and this stores the run before it looks for the loss, so one
	// of the two sees the other.
	if info := d.dead.Load(); info != nil {
		return &driver.LostError{Info: *info}
	}
	err := d.submit(rs, cmds)
	switch {
	case err == nil:
		return nil
	case errors.Is(err, irexec.ErrStopped):
		if c := rs.cause.Load(); c != nil {
			return *c
		}
		return err
	case errors.Is(err, irexec.ErrBudget):
		return &driver.LostError{Info: driver.LostInfo{Reason: driver.LostNoProgress, Op: "Device.Submit",
			Msg: "a shader exceeded the CPU backend's execution budget: " + err.Error()}}
	}
	return err
}
