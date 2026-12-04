package kernels

// maxRank is the largest rank an element-wise operand may have; after merging, at most maxMerged dimensions remain.
const (
	maxRank   = 8
	maxMerged = 6
)

// bplan is a broadcast, merged: the dimensions of the iteration space (slowest first, padded with 1 to width) and, for
// each operand, the element stride of every dimension (0 where the operand repeats).
type bplan struct {
	n       int
	dims    []int
	strides [][]int
}

// BroadcastShape returns the shape ONNX multidirectional broadcasting gives operands of shapes a and b: shapes align on
// the right and a dimension is equal or 1. Errors: [*onegpu.ShapeError] when they do not broadcast or a rank is above 8.
func BroadcastShape(a, b []int) ([]int, error) {
	return broadcastShapes("BroadcastShape", [][]int{a, b}, []string{"a", "b"})
}

func broadcastShapes(op string, shapes [][]int, names []string) ([]int, error) {
	rank := 0
	for i, s := range shapes {
		if len(s) > maxRank {
			return nil, shapeErr(op, names[i], "rank "+itoa(len(s))+" is above the limit of "+itoa(maxRank))
		}
		for _, d := range s {
			if d < 0 {
				return nil, shapeErr(op, names[i], "negative dimension")
			}
		}
		rank = max(rank, len(s))
	}
	out := make([]int, rank)
	for i := range out {
		out[i] = 1
	}
	for k, s := range shapes {
		for j, d := range s {
			i := rank - len(s) + j
			switch {
			case d == out[i] || d == 1:
			case out[i] == 1:
				out[i] = d
			default:
				return nil, shapeErr(op, names[k], "shape "+shapeText(s)+" cannot broadcast with the others at dimension "+itoa(j))
			}
		}
	}
	return out, nil
}

func shapeText(s []int) string {
	b := []byte{'['}
	for i, d := range s {
		if i > 0 {
			b = append(b, ',', ' ')
		}
		b = append(b, itoa(d)...)
	}
	return string(append(b, ']'))
}

// planBroadcast merges the operands' shapes into at most limit dimensions. It reports the unmerged output shape too.
func planBroadcast(op string, shapes [][]int, names []string, limit int) (bplan, []int, error) {
	out, err := broadcastShapes(op, shapes, names)
	if err != nil {
		return bplan{}, nil, err
	}
	rank := len(out)
	st := make([][]int, len(shapes))
	for k, s := range shapes {
		st[k] = make([]int, rank)
		stride := 1
		for j := len(s) - 1; j >= 0; j-- {
			i := rank - len(s) + j
			if s[j] != 1 {
				st[k][i] = stride
			}
			stride *= s[j]
		}
	}
	n := numel(out)
	if n < 0 {
		return bplan{}, nil, shapeErr(op, names[0], "the broadcast shape has more than 2^31-1 elements")
	}
	// drop size-1 dimensions, then merge neighbours every operand walks contiguously
	var dims []int
	strides := make([][]int, len(shapes))
	for i := 0; i < rank; i++ {
		if out[i] == 1 {
			continue
		}
		merge := false
		if len(dims) > 0 {
			merge = true
			last := len(dims) - 1
			for k := range shapes {
				if strides[k][last] != st[k][i]*out[i] {
					merge = false
				}
			}
		}
		if merge {
			last := len(dims) - 1
			dims[last] *= out[i]
			for k := range shapes {
				strides[k][last] = st[k][i]
			}
			continue
		}
		dims = append(dims, out[i])
		for k := range shapes {
			strides[k] = append(strides[k], st[k][i])
		}
	}
	if len(dims) > limit {
		return bplan{}, nil, shapeErr(op, names[0], "the shapes need "+itoa(len(dims))+" dimensions after merging; the limit is "+itoa(limit))
	}
	return bplan{n: n, dims: dims, strides: strides}, out, nil
}

// push appends the plan as the shaders read it: dims then one stride row per operand, each padded to width.
func (p bplan) push(w *pushWriter, width int) {
	w.ints(p.dims, width)
	for _, s := range p.strides {
		for i := 0; i < width; i++ {
			if i < len(s) {
				w.u32(uint32(s[i]))
			} else {
				w.u32(0)
			}
		}
	}
}
