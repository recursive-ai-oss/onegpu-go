package kernels_test

import (
	"errors"
	"testing"
	"time"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// A kernel of two billion rows used to be accepted (the "same" rule derived padding to match) and made one output visit
// every tap; a window over the bounds is a shape error, found without running anything.
func TestHugeWindowIsRefused(t *testing.T) {
	start := time.Now()
	pool := kernels.NewPoolProblem(1, 1, 1, 3, 1<<31-1, 2)
	pool.AutoPad = kernels.PadSameUpper
	conv := kernels.NewConvProblem(1, 1, 1, 3, 1, 1<<31-1, 2)
	conv.AutoPad = kernels.PadSameUpper
	tr := kernels.NewConvTransposeProblem(1, 1, 1, 3, 1, 1<<31-1, 2)
	dil := kernels.NewPoolProblem(1, 1, 8, 8, 3, 3)
	dil.DilationH = 1 << 20
	for name, err := range map[string]error{
		"pool":      func() error { _, err := pool.Geometry(); return err }(),
		"conv":      func() error { _, err := conv.Geometry(); return err }(),
		"transpose": func() error { _, err := tr.Geometry(); return err }(),
		"dilation":  func() error { _, err := dil.Geometry(); return err }(),
	} {
		var se *onegpu.ShapeError
		if !errors.As(err, &se) {
			t.Errorf("%s: err = %v, want a ShapeError", name, err)
		}
	}
	if d := time.Since(start); d > time.Second {
		t.Fatalf("took %v", d)
	}
}
