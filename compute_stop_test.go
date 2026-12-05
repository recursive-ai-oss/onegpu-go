package onegpu_test

import (
	"context"
	"errors"
	"sync"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
)

const cmpSpinSrc = `
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    uint i = 0;
    while (Out[1] == 0) { i++; Out[0] = i; }
}`

// spinSubmit starts a submission on the CPU backend whose shader never finishes and returns its eventual error.
func spinSubmit(t *testing.T, ctx context.Context, d *onegpu.Device) <-chan error {
	t.Helper()
	k, err := d.NewKernel(cmpShader(t, cmpSpinSrc, "main"))
	must(t, err)
	b := cmpWords(t, d, 0, 0, 0, 0)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, b))
	must(t, err)
	enc, _ := d.NewEncoder()
	p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
	must(t, err)
	must(t, p.SetPipeline(k.Pipeline()))
	must(t, p.SetBindGroup(0, g))
	must(t, p.Dispatch(1, 1, 1))
	must(t, p.End())
	done := make(chan error, 1)
	go func() { done <- d.Submit(ctx, enc) }()
	time.Sleep(50 * time.Millisecond)
	return done
}

func waitErr(t *testing.T, done <-chan error) error {
	t.Helper()
	select {
	case err := <-done:
		return err
	case <-time.After(20 * time.Second):
		t.Fatal("the spinning shader did not stop")
		return nil
	}
}

// A shader that never finishes must not hold the caller: cancelling the context, closing the device and losing it
// each end the submission with a typed error.
func TestCPUSpinningShaderStops(t *testing.T) {
	t.Run("context", func(t *testing.T) {
		d := openCPU(t)
		ctx, cancel := context.WithCancel(context.Background())
		done := spinSubmit(t, ctx, d)
		cancel()
		if err := waitErr(t, done); !errors.Is(err, context.Canceled) {
			t.Fatalf("err = %v, want context.Canceled", err)
		}
		// The device carries on.
		if d.Err() != nil {
			t.Fatalf("device lost after a cancelled submission: %v", d.Err())
		}
	})
	t.Run("close", func(t *testing.T) {
		d := openCPU(t)
		done := spinSubmit(t, context.Background(), d)
		var wg sync.WaitGroup
		wg.Add(1)
		go func() { defer wg.Done(); _ = d.Close() }()
		err := waitErr(t, done)
		var le *onegpu.DeviceLostError
		if !errors.Is(err, onegpu.ErrDeviceLost) || !errors.As(err, &le) || le.Reason != onegpu.LostDestroyed {
			t.Fatalf("err = %v, want a destroyed device loss", err)
		}
		wg.Wait()
	})
	t.Run("simulated loss", func(t *testing.T) {
		d := openCPU(t)
		done := spinSubmit(t, context.Background(), d)
		d.SimulateLoss()
		err := waitErr(t, done)
		var le *onegpu.DeviceLostError
		if !errors.Is(err, onegpu.ErrDeviceLost) || !errors.As(err, &le) || le.Reason != onegpu.LostSimulated {
			t.Fatalf("err = %v, want a simulated device loss", err)
		}
	})
}
