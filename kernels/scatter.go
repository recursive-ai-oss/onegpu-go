package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// ScatterReduction says how an update combines with the value already in its target.
type ScatterReduction uint8

// The reductions. Float sums and products round to the element type after every update (a Float16 update is computed in
// float32 and rounded to Float16), integers wrap, and min and max keep the existing value on a tie and let NaN win.
const (
	ScatterNone ScatterReduction = iota // the update replaces the value; with duplicate targets the last update in row-major order wins
	ScatterAdd
	ScatterMul
	ScatterMin
	ScatterMax
)

// Scatter is the scatter family: [Scatter.Elements] and [Scatter.ND]. The output starts as a copy of the data and the
// updates are applied to it in the row-major order of the updates tensor, so duplicate targets combine in a fixed
// order, with no float atomics, and both modes give the same bits. An update whose index is outside its axis is
// skipped and recorded in the call's [IndexStatus] when it has one. Data is [Float32], [Float16], [Int32] or [Int64];
// indices are [Int32] or [Int64].
type Scatter struct {
	e *engine

	// The sorted path's scratch (see sortedSteps): two key/permutation buffers, the digit table, and the buffers they
	// replaced when they grew, which stay until Close because an encoder may still refer to them.
	keysA, keysB, table *onegpu.Buffer
	keysLn, tableLn     int
	old                 []*onegpu.Buffer
}

// NewScatter creates the family for a device.
func NewScatter(dev *onegpu.Device, opts ...Option) (*Scatter, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Scatter{e: e}, nil
}

// Bindings returns the family's bind-group cache report.
func (s *Scatter) Bindings() Bindings { return s.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (s *Scatter) ReleaseBindings() { s.e.releaseBindings() }

// Close releases the family's pipelines, bind groups and scratch. Close it after submitting the encoders that use it.
func (s *Scatter) Close() error {
	defer s.e.lock()()
	err := s.e.closeLocked()
	for _, b := range append(s.old, s.keysA, s.keysB, s.table) {
		if b != nil {
			_ = b.Close()
		}
	}
	s.old, s.keysA, s.keysB, s.table = nil, nil, nil, nil
	return err
}

func scatterType(name string, t Type) error {
	switch t {
	case Float32, Float16, Int32, Int64:
		return nil
	}
	return shapeErr(name, "type", "scatter takes float32, float16, int32 or int64 data, not "+t.String())
}

// dataCopyStep copies n elements of data into out with the strided-copy shader, or returns false when out already is the
// data (same range of one buffer), which scatters in place.
func (s *Scatter) dataCopyStep(name string, data, out Span, n int) (st step, needed bool, err error) {
	if data.Buffer == out.Buffer && data.Offset == out.Offset {
		return st, false, nil
	}
	if err := outOverlap(name, out, n, data, n, false); err != nil {
		return st, false, err
	}
	if n == 0 {
		return st, false, nil
	}
	threads := n
	if out.Type.Size() < 8 {
		threads = wordThreads(out, n)
	}
	gx, gy, err := s.e.grid(name, threads)
	if err != nil {
		return st, false, err
	}
	var w pushWriter
	w.u32(uint32(n), uint32(data.Offset), uint32(out.Offset), uint32(out.Type.Size()), gx, 0, 0, 0)
	w.u32(1, 1, 1, 1, 1, uint32(n))
	w.u32(0, 0, 0, 0, 0, 1)
	return step{entry: shaders.MvCopyMvCopy, bufs: [8]*onegpu.Buffer{data.Buffer, nil, out.Buffer}, push: w.b, gx: gx, gy: gy}, true, nil
}

// scatterCommon checks what Elements and ND share and returns the copy step (if any) and the status binding.
func (s *Scatter) scatterCommon(name string, data Tensor, indices Tensor, updates Span, updCount int, out Span, red ScatterReduction,
	status *IndexStatus, op uint32) (steps []step, sb *onegpu.Buffer, code uint32, err error) {
	e := s.e
	if err = scatterType(name, data.Type); err != nil {
		return
	}
	if _, err = e.indexType(name, indices.Span()); err != nil {
		return
	}
	if updates.Type != data.Type || out.Type != data.Type {
		err = shapeErr(name, "type", "updates and output must hold "+data.Type.String()+" elements like the data")
		return
	}
	if red > ScatterMax {
		err = shapeErr(name, "reduction", "unknown reduction")
		return
	}
	if err = e.tensor(name, "data", data); err != nil {
		return
	}
	if err = e.tensor(name, "indices", indices); err != nil {
		return
	}
	if err = e.span(name, "updates", updates, updCount); err != nil {
		return
	}
	if err = e.span(name, "output", out, data.Len()); err != nil {
		return
	}
	for _, in := range []struct {
		sp Span
		n  int
	}{{indices.Span(), indices.Len()}, {updates, updCount}} {
		if err = outOverlap(name, out, data.Len(), in.sp, in.n, false); err != nil {
			return
		}
	}
	cp, needed, err := s.dataCopyStep(name, data.Span(), out, data.Len())
	if err != nil {
		return
	}
	if needed {
		steps = append(steps, cp)
	}
	sb, code, err = e.statusFor(name, status, op, out.Buffer)
	return
}

// ScatterElementsProblem describes [Scatter.EncodeElements].
type ScatterElementsProblem struct {
	Data    Tensor
	Axis    int
	Indices Tensor
	Updates Span
	// Reduction says how an update combines with the element it addresses.
	Reduction ScatterReduction
	// Distinct promises that no two valid indices of one line (one position off the axis) are equal: the updates then
	// run in parallel one per thread instead of one thread per line.
	Distinct bool
}

// ScatterNDProblem describes [Scatter.EncodeND].
type ScatterNDProblem struct {
	Data    Tensor
	Indices Tensor
	Updates Span
	// Reduction says how an update combines with the element it addresses.
	Reduction ScatterReduction
	// Distinct promises that no two valid tuples are equal: the updates then run in parallel one per thread.
	Distinct bool
}

// EncodeElements records ONNX ScatterElements: out is data with out[.., indices[i0, .., ik], ..] (along axis) combined with
// updates[i0, .., ik] for every position of the indices tensor, in row-major order. indices and updates have the data's
// rank (at most 6) and agree with it off the axis, except that they may be smaller; updates is a flat range holding
// the indices' number of elements. out has the data's shape and may be the data itself. See [ScatterElementsProblem.Distinct].
func (s *Scatter) EncodeElements(enc *onegpu.Encoder, p ScatterElementsProblem, out Span, status *IndexStatus) error {
	const name = "Scatter.Elements"
	defer s.e.lock()()
	data, axis, indices, updates, red, indicesAreDistinct := p.Data, p.Axis, p.Indices, p.Updates, p.Reduction, p.Distinct
	rank := len(data.Shape)
	ax, ok := normAxis(axis, rank)
	if !ok {
		return shapeErr(name, "axis", "axis "+itoa(axis)+" is outside ["+itoa(-rank)+", "+itoa(rank)+")")
	}
	if rank > maxIndexedRank || len(indices.Shape) != rank {
		return shapeErr(name, "indices", "data and indices must have the same rank, at most "+itoa(maxIndexedRank))
	}
	for d := range rank {
		if d != ax && indices.Shape[d] > data.Shape[d] {
			return shapeErr(name, "indices", "shape "+shapeText(indices.Shape)+" is larger than the data "+shapeText(data.Shape)+" off the axis")
		}
	}
	n := indices.Len()
	steps, sb, code, err := s.scatterCommon(name, data, indices, updates, n, out, red, status, opScatterElements)
	if err != nil {
		return err
	}
	if n > 0 {
		mode, work := uint32(0), n/indices.Shape[ax]
		if indicesAreDistinct {
			mode, work = 1, n
		}
		gx, gy, err := s.e.grid(name, work)
		if err != nil {
			return err
		}
		dst, ist := rowMajorStrides(data.Shape), rowMajorStrides(indices.Shape)
		if !indicesAreDistinct && n/work >= scatterSortChain && n >= 2*scatterSortChain {
			var w pushWriter
			w.u32(uint32(n), uint32(indices.Type.Size()), uint32(indices.Offset), gx, code, uint32(rank), uint32(ax), uint32(data.Shape[ax]),
				uint32(data.Len()), 0, 0, 0)
			w.ints(indices.Shape, maxIndexedRank)
			w.ints(dst, maxIndexedRank)
			// gx here is the grid of the lines; the key step covers every update.
			keys := step{entry: shaders.ScKeysElScKeysEl, bufs: [8]*onegpu.Buffer{indices.Buffer, nil, sb}, push: w.b}
			if sorted, ok, err := s.sortedSteps(name, steps, keys, n, data.Len(), data.Type, red, out, updates); err != nil {
				return err
			} else if ok {
				return s.recordAll(enc, sorted)
			}
		}
		var w pushWriter
		w.u32(mode, uint32(work), uint32(data.Type), uint32(red), uint32(indices.Type.Size()), uint32(indices.Offset), uint32(updates.Offset), uint32(out.Offset),
			gx, code, uint32(rank), uint32(ax), uint32(data.Shape[ax]))
		for _, v := range [][]int{indices.Shape, dst, ist} {
			w.ints(v, maxIndexedRank)
		}
		steps = append(steps, step{entry: shaders.ScElementsScElements, bufs: [8]*onegpu.Buffer{out.Buffer, indices.Buffer, updates.Buffer, sb}, push: w.b, gx: gx, gy: gy})
	}
	return s.recordAll(enc, steps)
}

// EncodeND records ONNX ScatterND: each tuple of k indices (k at most 6, the last dimension of indices) addresses a slice of
// the data, and the matching slice of updates combines with it, tuple by tuple in order. updates is a flat range
// holding tuples x slice elements. out has the data's shape and may be the data itself. Set indicesAreDistinct when
// no two valid tuples are equal: the updates then run in parallel one per thread. An invalid tuple is skipped and the
// element position of its first invalid component is recorded.
func (s *Scatter) EncodeND(enc *onegpu.Encoder, p ScatterNDProblem, out Span, status *IndexStatus) error {
	const name = "Scatter.ND"
	defer s.e.lock()()
	data, indices, updates, red, indicesAreDistinct := p.Data, p.Indices, p.Updates, p.Reduction, p.Distinct
	geo, err := ndShape(name, data.Shape, indices.Shape, 0)
	if err != nil {
		return err
	}
	updCount := numel([]int{geo.tuples, geo.slice})
	steps, sb, code, err := s.scatterCommon(name, data, indices, updates, updCount, out, red, status, opScatterND)
	if err != nil {
		return err
	}
	if updCount > 0 {
		mode, work := uint32(0), geo.slice
		if indicesAreDistinct {
			mode, work = 1, updCount
		}
		gx, gy, err := s.e.grid(name, work)
		if err != nil {
			return err
		}
		if !indicesAreDistinct && geo.tuples >= scatterSortChain {
			var w pushWriter
			w.u32(uint32(updCount), uint32(indices.Type.Size()), uint32(indices.Offset), 0, code, uint32(geo.k), uint32(geo.slice), uint32(data.Len()))
			w.u32(geo.dims[:]...)
			w.u32(geo.strides[:]...)
			keys := step{entry: shaders.ScKeysNdScKeysNd, bufs: [8]*onegpu.Buffer{indices.Buffer, nil, sb}, push: w.b}
			if sorted, ok, err := s.sortedSteps(name, steps, keys, updCount, data.Len(), data.Type, red, out, updates); err != nil {
				return err
			} else if ok {
				return s.recordAll(enc, sorted)
			}
		}
		var w pushWriter
		w.u32(mode, uint32(work), uint32(data.Type), uint32(red), uint32(indices.Type.Size()), uint32(indices.Offset), uint32(updates.Offset), uint32(out.Offset),
			gx, code, uint32(geo.k), uint32(geo.tuples), uint32(geo.slice), 0)
		w.u32(geo.dims[:]...)
		w.u32(geo.strides[:]...)
		steps = append(steps, step{entry: shaders.ScNdScNd, bufs: [8]*onegpu.Buffer{out.Buffer, indices.Buffer, updates.Buffer, sb}, push: w.b, gx: gx, gy: gy})
	}
	return s.recordAll(enc, steps)
}

func (s *Scatter) recordAll(enc *onegpu.Encoder, steps []step) error {
	if len(steps) == 0 {
		return nil
	}
	return s.e.record(enc, steps...)
}
