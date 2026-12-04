package kernels_test

import (
	"context"
	"sync"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// Several goroutines record into their own encoders through one family at once. A cache bound of 4 makes them evict
// each other's bind groups, which is what the family's mutex has to keep consistent; run with -race.
func TestFamiliesAreSafeForConcurrentEncode(t *testing.T) {
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		ew, err := kernels.NewElementwise(d, kernels.WithMaxCachedBindGroups(4))
		if err != nil {
			t.Fatal(err)
		}
		defer ew.Close()
		rd, err := kernels.NewReduce(d, kernels.Fast, kernels.WithMaxCachedBindGroups(4))
		if err != nil {
			t.Fatal(err)
		}
		defer rd.Close()
		const workers, rounds = 8, 12
		type job struct {
			enc  *onegpu.Encoder
			y, s *onegpu.Buffer
			v    float32
		}
		jobs := make([][]job, workers)
		var wg sync.WaitGroup
		errs := make([]error, workers)
		for w := 0; w < workers; w++ {
			// Buffers and encoders are made on this goroutine; only the families are shared.
			x := newBuf(t, d, floatBytes(1, 2, 3, 4))
			for r := 0; r < rounds; r++ {
				enc, err := d.NewEncoder()
				if err != nil {
					t.Fatal(err)
				}
				jobs[w] = append(jobs[w], job{enc: enc, y: zeroBuf(t, d, 16), s: zeroBuf(t, d, 4), v: float32(w)})
			}
			wg.Add(1)
			go func() {
				defer wg.Done()
				for _, j := range jobs[w] {
					f32 := func(b *onegpu.Buffer) kernels.Span { return kernels.Span{Buffer: b, Type: kernels.Float32} }
					if err := ew.Unary(j.enc, kernels.UnaryProblem{Op: kernels.UnaryNeg, X: f32(x), Y: f32(j.y), Count: 4}); err != nil {
						errs[w] = err
						return
					}
					if err := rd.Encode(j.enc, kernels.ReduceProblem{Op: kernels.ReduceSum, X: kernels.Tensor{Buffer: x, Type: kernels.Float32, Shape: []int{4}}, Out: f32(j.s)}); err != nil {
						errs[w] = err
						return
					}
				}
			}()
		}
		wg.Wait()
		for w, err := range errs {
			if err != nil {
				t.Fatalf("worker %d: %v", w, err)
			}
		}
		for _, js := range jobs {
			for _, j := range js {
				if err := d.Submit(context.Background(), j.enc); err != nil {
					t.Fatal(err)
				}
			}
		}
		if err := d.WaitIdle(context.Background()); err != nil {
			t.Fatal(err)
		}
		for _, js := range jobs {
			for _, j := range js {
				if got := readF32(t, d, j.y, 4); got[0] != -1 || got[3] != -4 {
					t.Fatalf("unary %v", got)
				}
				if got := readF32(t, d, j.s, 1); got[0] != 10 {
					t.Fatalf("sum %v", got)
				}
			}
		}
	})
}
