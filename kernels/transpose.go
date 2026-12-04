package kernels

import "recursiveai.org/go/onegpu"

// Transpose is the family of permutations and layout changes that only move elements: N-d permutation, NCHW to NHWC
// and back, and the split and merge of attention heads. Elements are copied bit for bit, so every element type works
// and both modes give the same bits. A permutation may have at most 6 dimensions that cannot merge.
type Transpose struct{ m movement }

// NewTranspose creates the family for a device.
func NewTranspose(dev *onegpu.Device, opts ...Option) (*Transpose, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Transpose{movement{e}}, nil
}

// Bindings returns the family's bind-group cache report.
func (k *Transpose) Bindings() Bindings { return k.m.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (k *Transpose) ReleaseBindings() { k.m.e.releaseBindings() }

// Close releases the family's pipelines and bind groups.
func (k *Transpose) Close() error { return k.m.e.close() }

// Permute records out = x with its dimensions permuted: output dimension i is input dimension perm[i]. perm must be a
// permutation of 0..rank-1; the output is dense and holds x.Len() elements from out.Offset.
func (k *Transpose) Permute(enc *onegpu.Encoder, x Tensor, perm []int, out Span) error {
	const name = "Transpose"
	if len(perm) != len(x.Shape) {
		return shapeErr(name, "perm", "has "+itoa(len(perm))+" entries for a tensor of rank "+itoa(len(x.Shape)))
	}
	seen := make([]bool, len(perm))
	shape := make([]int, len(perm))
	in := rowMajorStrides(x.Shape)
	strides := make([]int, len(perm))
	for i, p := range perm {
		if p < 0 || p >= len(perm) {
			return shapeErr(name, "perm", "axis "+itoa(p)+" is outside [0, "+itoa(len(perm))+")")
		}
		if seen[p] {
			return shapeErr(name, "perm", "axis "+itoa(p)+" is repeated")
		}
		seen[p] = true
		shape[i], strides[i] = x.Shape[p], in[p]
	}
	if err := k.m.e.tensor(name, "input", x); err != nil {
		return err
	}
	return k.m.copyView(enc, name, x.Span(), view{shape: shape, strides: strides}, out)
}

func (k *Transpose) permute4(enc *onegpu.Encoder, name string, x Span, d [4]int, perm [4]int, out Span) error {
	for _, v := range d {
		if v < 0 {
			return shapeErr(name, "shape", "negative dimension")
		}
	}
	return k.Permute(enc, Tensor{x.Buffer, x.Type, x.Offset, d[:]}, perm[:], out)
}

// NCHWToNHWC records out[n][h][w][c] = x[n][c][h][w] for a dense (n, c, h, w) tensor.
func (k *Transpose) NCHWToNHWC(enc *onegpu.Encoder, x Span, n, c, h, w int, out Span) error {
	return k.permute4(enc, "NCHWToNHWC", x, [4]int{n, c, h, w}, [4]int{0, 2, 3, 1}, out)
}

// NHWCToNCHW records out[n][c][h][w] = x[n][h][w][c] for a dense (n, h, w, c) tensor.
func (k *Transpose) NHWCToNCHW(enc *onegpu.Encoder, x Span, n, c, h, w int, out Span) error {
	return k.permute4(enc, "NHWCToNCHW", x, [4]int{n, h, w, c}, [4]int{0, 3, 1, 2}, out)
}

// SplitHeads records out[b][h][s][d] = x[b][s][h][d]: the (batch, sequence, heads*headDim) layout of a projection to
// the head-first layout attention reads.
func (k *Transpose) SplitHeads(enc *onegpu.Encoder, x Span, batch, sequence, heads, headDim int, out Span) error {
	return k.permute4(enc, "SplitHeads", x, [4]int{batch, sequence, heads, headDim}, [4]int{0, 2, 1, 3}, out)
}

// MergeHeads records out[b][s][h][d] = x[b][h][s][d], the inverse of [Transpose.SplitHeads].
func (k *Transpose) MergeHeads(enc *onegpu.Encoder, x Span, batch, sequence, heads, headDim int, out Span) error {
	return k.permute4(enc, "MergeHeads", x, [4]int{batch, heads, sequence, headDim}, [4]int{0, 2, 1, 3}, out)
}
