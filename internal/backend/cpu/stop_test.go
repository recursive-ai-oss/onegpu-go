package cpu

import (
	"context"
	"errors"
	"testing"
	"time"

	"recursiveai.org/go/oneshader"

	"recursiveai.org/go/onegpu/driver"
)

const spinSrc = `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint i = 0;
    while (Out[1] == 0) { i++; Out[0] = i; }
}`

// spinPass builds a compute pass whose one invocation never finishes.
func spinPass(t *testing.T, d *device) driver.ComputePass {
	t.Helper()
	res, err := oneshader.Compile([]byte(spinSrc), oneshader.WithName("spin.hlsl"), oneshader.WithTargets(oneshader.TargetIR),
		oneshader.WithEntryPoints(oneshader.EntryRequest{Name: "main", Stage: oneshader.StageCompute}))
	if err != nil {
		t.Fatal(err)
	}
	blob, _ := res.Find("main", oneshader.TargetIR)
	lay, err := d.CreatePipelineLayout(driver.PipelineLayoutDesc{Bindings: []driver.Binding{{Set: 0, Binding: 0, Count: 1, Kind: driver.BindingStorageBuffer}}, SetCount: 1})
	if err != nil {
		t.Fatal(err)
	}
	pipe, err := d.CreateComputePipeline(driver.ComputePipelineDesc{Layout: lay, Entry: "main", Workgroup: [3]uint32{1, 1, 1},
		Code: [driver.NumCodeTargets][]byte{driver.CodeIR: blob.Data}})
	if err != nil {
		t.Fatal(err)
	}
	buf, err := d.CreateBuffer(driver.BufferDesc{Size: 16, Usage: driver.BufferStorage})
	if err != nil {
		t.Fatal(err)
	}
	if err := d.Write(buf, 0, make([]byte, 16)); err != nil {
		t.Fatal(err)
	}
	g, err := d.CreateBindGroup(driver.BindGroupDesc{Layout: lay, Set: 0, Entries: []driver.BindGroupEntry{{Binding: 0, Buffers: []driver.BufferRange{{Buffer: buf, Size: 16}}}}})
	if err != nil {
		t.Fatal(err)
	}
	return driver.ComputePass{Dispatches: []driver.Dispatch{{Pipeline: pipe, Groups: []driver.BoundGroup{{Set: 0, Group: g}}, Count: [3]uint32{1, 1, 1}}}}
}

func openFresh(t *testing.T) *device {
	d, err := backend{}.Open(context.Background(), driver.OpenOptions{})
	if err != nil {
		t.Fatal(err)
	}
	return d.(*device)
}

func wantLost(t *testing.T, err error, reason driver.LostReason) {
	t.Helper()
	var le *driver.LostError
	if !errors.As(err, &le) || le.Info.Reason != reason {
		t.Fatalf("err = %v, want a LostError with reason %v", err, reason)
	}
}

// The execution budget ends a shader that spins with a no-progress loss, not a hang.
func TestSpinEndsAtBudget(t *testing.T) {
	d := openFresh(t)
	pass := spinPass(t, d)
	start := time.Now()
	err := d.Submit([]driver.Command{pass})
	wantLost(t, err, driver.LostNoProgress)
	if time.Since(start) > 30*time.Second {
		t.Fatalf("took %v", time.Since(start))
	}
}

// With a budget nothing can reach, only the other signals can end the spin.
func TestSpinEndsOnSignal(t *testing.T) {
	old := maxBranches
	maxBranches = 0
	defer func() { maxBranches = old }()
	for _, tc := range []struct {
		name string
		stop func(d *device, cancel context.CancelFunc)
		want func(t *testing.T, err error)
	}{
		{"cancel", func(d *device, cancel context.CancelFunc) { cancel() }, func(t *testing.T, err error) {
			if !errors.Is(err, context.Canceled) {
				t.Fatalf("err = %v, want context.Canceled", err)
			}
		}},
		{"interrupt", func(d *device, cancel context.CancelFunc) {
			d.Interrupt(driver.LostInfo{Reason: driver.LostSimulated, Op: "test"})
		}, func(t *testing.T, err error) { wantLost(t, err, driver.LostSimulated) }},
	} {
		t.Run(tc.name, func(t *testing.T) {
			d := openFresh(t)
			pass := spinPass(t, d)
			ctx, cancel := context.WithCancel(context.Background())
			defer cancel()
			done := make(chan error, 1)
			go func() { done <- d.SubmitContext(ctx, []driver.Command{pass}) }()
			time.Sleep(50 * time.Millisecond)
			tc.stop(d, cancel)
			select {
			case err := <-done:
				tc.want(t, err)
			case <-time.After(20 * time.Second):
				t.Fatal("the spinning shader did not stop")
			}
			if tc.name == "interrupt" {
				wantLost(t, d.Submit([]driver.Command{pass}), driver.LostSimulated)
			}
		})
	}
}
