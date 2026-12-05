package kernels_test

import (
	"context"
	"errors"
	"testing"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// seqScatter applies the updates one after another, the order the sorted path has to reproduce bit for bit. A target
// is the flat element index; invalid ones are negative.
func seqScatter(want []float32, targets []int, upd []float32, red kernels.ScatterReduction) {
	for p, j := range targets {
		if j < 0 {
			continue
		}
		e, u := want[j], upd[p]
		switch red {
		case kernels.ScatterNone:
			e = u
		case kernels.ScatterAdd:
			e = e + u
		case kernels.ScatterMul:
			e = e * u
		case kernels.ScatterMin:
			if u < e {
				e = u
			}
		case kernels.ScatterMax:
			if u > e {
				e = u
			}
		}
		want[j] = e
	}
}

// TestScatterSortedPath forces the sorted path (many updates per target) and compares every element with the
// sequential order, for 1-D and 2-D ScatterElements and ScatterND, with invalid indices and the index status.
func TestScatterSortedPath(t *testing.T) {
	defer kernels.SetScatterSortChain(16)()
	eachDevice(t, func(t *testing.T, d *onegpu.Device) {
		const n = 700
		updV := randFloats(9, n*3, 4)
		for _, red := range []kernels.ScatterReduction{kernels.ScatterNone, kernels.ScatterAdd, kernels.ScatterMul, kernels.ScatterMin, kernels.ScatterMax} {
			s, _ := kernels.NewScatter(d)
			// 1-D: eight targets, negatives and out-of-range indices mixed in.
			idx := make([]int32, n)
			targets := make([]int, n)
			firstBad := -1
			for i := range idx {
				idx[i] = int32(i*5%11) - 1
				switch j := int(idx[i]); {
				case j < -8 || j >= 8:
					targets[i] = -1
					if firstBad < 0 {
						firstBad = i
					}
				case j < 0:
					targets[i] = j + 8
				default:
					targets[i] = j
				}
			}
			dataV := randFloats(3, 8, 4)
			want := append([]float32(nil), dataV...)
			seqScatter(want, targets, updV[:n], red)
			out := zeroBuf(t, d, 32)
			st, _ := kernels.NewIndexStatus(context.Background(), d)
			run(t, d, func(enc *onegpu.Encoder) error {
				return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: newBuf(t, d, floatBytes(dataV...)), Type: kernels.Float32, Shape: []int{8}},
					Indices: kernels.Tensor{Buffer: newBuf(t, d, int32Bytes(idx...)), Type: kernels.Int32, Shape: []int{n}}, Updates: sp(newBuf(t, d, floatBytes(updV[:n]...)), kernels.Float32, 0), Reduction: red}, sp(out, kernels.Float32, 0), st)
			})
			checkF32(t, readF32(t, d, out, 8), want, "elements 1-D", red)
			var ie *kernels.IndexError
			if err := st.Err(context.Background()); !errors.As(err, &ie) || ie.Position != firstBad {
				t.Fatalf("status %v, want position %d", err, firstBad)
			}
			_ = st.Close()

			// 2-D, axis 0: three lines of 200 updates into a [8,3] table.
			const rows = 200
			idx2 := make([]int32, rows*3)
			targets2 := make([]int, rows*3)
			for i := range idx2 {
				r := i / 3
				idx2[i] = int32((r*7 + i%3) % 8)
				targets2[i] = int(idx2[i])*3 + i%3
			}
			data2 := randFloats(5, 24, 4)
			want2 := append([]float32(nil), data2...)
			seqScatter(want2, targets2, updV[:rows*3], red)
			out2 := zeroBuf(t, d, 96)
			run(t, d, func(enc *onegpu.Encoder) error {
				return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: newBuf(t, d, floatBytes(data2...)), Type: kernels.Float32, Shape: []int{8, 3}},
					Indices: kernels.Tensor{Buffer: newBuf(t, d, int32Bytes(idx2...)), Type: kernels.Int32, Shape: []int{rows, 3}}, Updates: sp(newBuf(t, d, floatBytes(updV[:rows*3]...)), kernels.Float32, 0),
					Reduction: red}, sp(out2, kernels.Float32, 0), nil)
			})
			checkF32(t, readF32(t, d, out2, 24), want2, "elements 2-D", red)

			// ScatterND with scalar slices: data [8], tuples of one index.
			run(t, d, func(enc *onegpu.Encoder) error {
				return s.EncodeND(enc, kernels.ScatterNDProblem{Data: kernels.Tensor{Buffer: newBuf(t, d, floatBytes(dataV...)), Type: kernels.Float32, Shape: []int{8}},
					Indices: kernels.Tensor{Buffer: newBuf(t, d, int32Bytes(idx...)), Type: kernels.Int32, Shape: []int{n, 1}}, Updates: sp(newBuf(t, d, floatBytes(updV[:n]...)), kernels.Float32, 0),
					Reduction: red}, sp(out, kernels.Float32, 0), nil)
			})
			checkF32(t, readF32(t, d, out, 8), want, "nd", red)

			// A wide key space (13 bits: two radix passes) with a few updates per target and some invalid indices.
			const wide = 5000
			idx3 := make([]int32, n)
			targets3 := make([]int, n)
			for i := range idx3 {
				idx3[i] = int32((i*37)%300) * 16
				targets3[i] = int(idx3[i])
				if i%97 == 5 {
					idx3[i], targets3[i] = int32(wide+i), -1
				}
			}
			data3 := randFloats(7, wide, 4)
			want3 := append([]float32(nil), data3...)
			seqScatter(want3, targets3, updV[:n], red)
			out3 := zeroBuf(t, d, 4*wide)
			run(t, d, func(enc *onegpu.Encoder) error {
				return s.EncodeElements(enc, kernels.ScatterElementsProblem{Data: kernels.Tensor{Buffer: newBuf(t, d, floatBytes(data3...)), Type: kernels.Float32, Shape: []int{wide}},
					Indices: kernels.Tensor{Buffer: newBuf(t, d, int32Bytes(idx3...)), Type: kernels.Int32, Shape: []int{n}}, Updates: sp(newBuf(t, d, floatBytes(updV[:n]...)), kernels.Float32, 0),
					Reduction: red}, sp(out3, kernels.Float32, 0), nil)
			})
			checkF32(t, readF32(t, d, out3, wide), want3, "elements wide", red)
			_ = s.Close()
		}
	})
}

func checkF32(t *testing.T, got, want []float32, what string, red kernels.ScatterReduction) {
	t.Helper()
	for i := range want {
		if got[i] != want[i] {
			t.Fatalf("%s, reduction %d, element %d: %v, want %v", what, red, i, got[i], want[i])
		}
	}
}
