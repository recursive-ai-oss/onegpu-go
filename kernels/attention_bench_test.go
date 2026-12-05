package kernels_test

import (
	"fmt"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// BenchmarkAttention times the fused kernel on the shapes of common models (indicative; needs a Vulkan device). A
// correctness check against the float64 reference comes first.
func BenchmarkAttention(b *testing.B) {
	d := benchDevice(b)
	shapes := []struct {
		name           string
		bt, h, q, k, d int
		causal         bool
		elem           kernels.Type
	}{
		{"MiniLM-B8-S128", 8, 12, 128, 128, 32, false, kernels.Float32},
		{"BERT-B1-S512", 1, 12, 512, 512, 64, false, kernels.Float32},
		{"BERT-B1-S512-f16", 1, 12, 512, 512, 64, false, kernels.Float16},
		{"Whisper-enc-1500", 1, 12, 1500, 1500, 64, false, kernels.Float32},
		{"decoder-448-cached", 1, 12, 1, 448, 64, true, kernels.Float32},
		{"cross-1-query", 1, 12, 1, 1500, 64, false, kernels.Float32},
	}
	for _, s := range shapes {
		b.Run(s.name, func(b *testing.B) {
			small := attCase{b: 1, h: 2, q: 33, k: 70, d: s.d, causal: s.causal, elem: s.elem}
			got, want := runAttention(&testing.T{}, d, small, kernels.Fast)
			tol := 1e-5
			if s.elem == kernels.Float16 {
				tol = 2e-3
			}
			if e := scaledErrNaN(got, want); e > tol {
				b.Fatalf("scaled error %.3g before timing", e)
			}
			sz := 4
			if s.elem != kernels.Float32 {
				sz = 2
			}
			q, k := s.bt*s.h*s.q*s.d, s.bt*s.h*s.k*s.d
			qb, kb, vb, ob := newBuf(b, d, make([]byte, q*sz)), newBuf(b, d, make([]byte, k*sz)), newBuf(b, d, make([]byte, k*sz)), newBuf(b, d, make([]byte, q*sz))
			fam, err := kernels.NewAttention(d, kernels.Fast)
			if err != nil {
				b.Fatal(err)
			}
			defer fam.Close()
			p := kernels.AttentionProblem{Batch: s.bt, Heads: s.h, QLen: s.q, KLen: s.k, HeadDim: s.d, Causal: s.causal}
			flops := 4 * float64(s.bt*s.h) * float64(s.q) * float64(s.k) * float64(s.d)
			timeRuns(b, d, flops, func(enc *onegpu.Encoder) error {
				return fam.Encode(enc, p, kernels.AttentionOperands{Type: s.elem, Q: qb, K: kb, V: vb, O: ob})
			})
		})
	}
}

// BenchmarkRecurrent times a bidirectional LSTM of the shape a text-line recognizer uses (indicative; needs a Vulkan device).
func BenchmarkRecurrent(b *testing.B) {
	d := benchDevice(b)
	for _, bs := range [][3]int{{1, 80, 256}, {8, 80, 256}, {1, 1, 256}, {1, 40, 256}, {1, 80, 32}} {
		batch, seqLen, hidden := bs[0], bs[1], bs[2]
		b.Run(fmt.Sprintf("BiLSTM-seq%d-in256-h%d-b%d", seqLen, hidden, batch), func(b *testing.B) {
			c := rnnCase{cell: kernels.CellLSTM, seq: 20, b: 2, in: 32, hid: 24, dir: kernels.DirectionBidirectional, bias: true}
			y, wy, _, _, _, _ := runRecurrent(&testing.T{}, d, c)
			if e := f64Err(y, wy); e > 1e-5 {
				b.Fatalf("scaled error %.3g before timing", e)
			}
			seq, in, hid := seqLen, 256, hidden
			p := kernels.RecurrentProblem{Cell: kernels.CellLSTM, Seq: seq, Batch: batch, Input: in, Hid: hid, Direction: kernels.DirectionBidirectional}
			fam, err := kernels.NewRecurrent(d, kernels.Fast)
			if err != nil {
				b.Fatal(err)
			}
			defer fam.Close()
			buf := func(n int) kernels.Span {
				return kernels.Span{Buffer: newBuf(b, d, make([]byte, 4*n)), Type: kernels.Float32}
			}
			ops := kernels.RecurrentOperands{X: buf(seq * batch * in), W: buf(2 * 4 * hid * in), R: buf(2 * 4 * hid * hid), Y: buf(seq * 2 * batch * hid), YH: buf(2 * batch * hid)}
			flops := 2 * float64(seq*batch) * 2 * 4 * float64(hid) * float64(in+hid)
			timeRuns(b, d, flops, func(enc *onegpu.Encoder) error { return fam.Encode(enc, p, ops) })
		})
	}
}
