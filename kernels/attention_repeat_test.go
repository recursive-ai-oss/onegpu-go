package kernels_test

import (
	"fmt"
	"math"
	"os"
	"strconv"
	"testing"

	"recursiveai.org/go/onegpu/kernels"
)

// TestAttentionPairsRepeat runs an attention kernel many times per shape and wants one output every time. Shapes
// include one where half the workgroup's rows are past the end of the queries, so some lanes skip the key loop that the
// others run. ONEGPU_REPEAT sets the run count (default 20).
func TestAttentionPairsRepeat(t *testing.T) {
	if testing.Short() {
		t.Skip("stress")
	}
	n := 20
	if s := os.Getenv("ONEGPU_REPEAT"); s != "" {
		if v, err := strconv.Atoi(s); err == nil && v > 0 {
			n = v
		}
	}
	cases := []attCase{
		{name: "tiny", b: 1, h: 2, q: 8, k: 16, d: 16},
		{name: "tiny-causal", b: 1, h: 2, q: 8, k: 16, d: 16, causal: true},
		{name: "d64", b: 1, h: 2, q: 40, k: 200, d: 64, causal: true},
		{name: "split", b: 1, h: 2, q: 40, k: 1500, d: 64, causal: true},
	}
	variants := map[string]kernels.AttentionVariant{"pairs": kernels.AttentionPairs, "rows": kernels.AttentionRows}
	for name, d := range devices(t) {
		if name == "cpu" {
			continue // the interpreter is slow and has no wave hardware
		}
		d := d
		t.Run(name, func(t *testing.T) {
			for _, vn := range []string{"pairs", "rows"} {
				for _, c := range cases {
					c := c
					c.variant = variants[vn]
					t.Run(vn+"/"+c.name, func(t *testing.T) {
						var first []float32
						var want []float64
						bad := 0
						for i := 0; i < n; i++ {
							mode := kernels.Deterministic
							if i%2 == 1 {
								mode = kernels.Fast
							}
							got, w := runAttention(t, d, c, mode)
							if first == nil {
								first, want = got, w
								continue
							}
							if equalF32(first, got) {
								continue
							}
							bad++
							if bad > 3 {
								continue
							}
							diff := 0
							rows := map[int]bool{}
							sample := ""
							for j := range got {
								if got[j] != first[j] {
									if diff < 4 {
										sample += fmt.Sprintf(" [%d] %08x vs %08x", j, math.Float32bits(first[j]), math.Float32bits(got[j]))
									}
									diff++
									rows[j/c.d] = true
								}
							}
							t.Errorf("run %d (%v): %d of %d elements differ in %d rows; error vs reference: run 0 %.3g, this run %.3g:%s",
								i, mode, diff, len(got), len(rows), scaledErr(first, want), scaledErr(got, want), sample)
						}
						if bad > 0 {
							t.Errorf("%d of %d later runs differed from run 0", bad, n-1)
						}
					})
				}
			}
		})
	}
}
