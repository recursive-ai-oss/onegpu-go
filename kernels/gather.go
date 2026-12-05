package kernels

import (
	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// maxIndexedRank is the largest rank GatherElements and ScatterElements take, and the longest index tuple of GatherND
// and ScatterND.
const maxIndexedRank = 6

// Gather is the gather family: [Gather.Axis], [Gather.Elements] and [Gather.ND]. Values are copied bit for bit, so any
// element type works. A negative index counts from the end of its axis; an index outside its axis gives zero for that
// element, never a read outside the data, and is recorded in the call's [IndexStatus] when it has one. Indices are
// [Int32] or [Int64] (a 64-bit index that does not fit in 32 bits is out of range). Both modes give the same bits.
type Gather struct{ e *engine }

// NewGather creates the family for a device.
func NewGather(dev *onegpu.Device, opts ...Option) (*Gather, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	return &Gather{e}, nil
}

// Bindings returns the family's bind-group cache report.
func (g *Gather) Bindings() Bindings { return g.e.bindings() }

// ReleaseBindings drops the cached bind groups now; the pipelines stay.
func (g *Gather) ReleaseBindings() { g.e.releaseBindings() }

// Close releases the family's pipelines and bind groups. Close it after submitting the encoders that use it.
func (g *Gather) Close() error { return g.e.close() }

func (e *engine) indexType(name string, idx Span) (int, error) {
	if idx.Type != Int32 && idx.Type != Int64 {
		return 0, shapeErr(name, "indices", "must hold int32 or int64 elements")
	}
	return idx.Type.Size(), nil
}

// gatherRecord checks the output, builds the push block and records the pass.
func (g *Gather) gatherRecord(name string, enc *onegpu.Encoder, mode uint32, data Span, dataCount int, idx Span, idxCount int, out Span, n int,
	status *IndexStatus, op uint32, u [16]uint32) error {
	e := g.e
	if out.Type != data.Type {
		return shapeErr(name, "output", "must hold "+data.Type.String()+" elements like the data")
	}
	if err := e.span(name, "output", out, n); err != nil {
		return err
	}
	if err := outOverlap(name, out, n, data, dataCount, false); err != nil {
		return err
	}
	if err := outOverlap(name, out, n, idx, idxCount, false); err != nil {
		return err
	}
	sb, code, err := e.statusFor(name, status, op, out.Buffer)
	if err != nil {
		return err
	}
	if n == 0 {
		return nil
	}
	threads := n
	if out.Type.Size() < 8 {
		threads = wordThreads(out, n)
	}
	gx, gy, err := e.grid(name, threads)
	if err != nil {
		return err
	}
	var w pushWriter
	w.u32(mode, uint32(n), uint32(data.Type.Size()), uint32(idx.Type.Size()), uint32(data.Offset), uint32(idx.Offset), uint32(out.Offset), gx, code, 0)
	w.u32(u[:]...)
	return e.record(enc, step{entry: shaders.GtGatherGtGather, bufs: [8]*onegpu.Buffer{data.Buffer, idx.Buffer, out.Buffer, sb}, push: w.b, gx: gx, gy: gy})
}

// GatherProblem describes [Gather.EncodeAxis]: Count indices read from the Indices span, gathered along Axis of Data.
type GatherProblem struct {
	Data    Tensor
	Axis    int
	Indices Span
	Count   int
}

// GatherElementsProblem describes [Gather.EncodeElements]: Indices select along Axis of Data.
type GatherElementsProblem struct {
	Data    Tensor
	Axis    int
	Indices Tensor
}

// GatherNDProblem describes [Gather.EncodeND]: tuples of Indices select slices of Data after BatchDims shared leading
// dimensions.
type GatherNDProblem struct {
	Data      Tensor
	BatchDims int
	Indices   Tensor
}

// EncodeAxis records ONNX Gather: out[o, j, i] = data[o, indices[j], i] along axis (negative counts from the end), for count
// indices read from the span. out holds outer x count x inner elements, where outer and inner are the products of the
// data dimensions before and after the axis. An invalid index j gives zeros for out[:, j, :] and records position j.
func (g *Gather) EncodeAxis(enc *onegpu.Encoder, p GatherProblem, out Span, status *IndexStatus) error {
	const name = "Gather.Axis"
	defer g.e.lock()()
	data, axis, indices, count := p.Data, p.Axis, p.Indices, p.Count
	if _, err := g.e.indexType(name, indices); err != nil {
		return err
	}
	ax, ok := normAxis(axis, len(data.Shape))
	if !ok {
		return shapeErr(name, "axis", "axis "+itoa(axis)+" is outside ["+itoa(-len(data.Shape))+", "+itoa(len(data.Shape))+")")
	}
	if count < 0 {
		return shapeErr(name, "count", "is negative")
	}
	if err := g.e.tensor(name, "data", data); err != nil {
		return err
	}
	if err := g.e.span(name, "indices", indices, count); err != nil {
		return err
	}
	outer, inner := numel(data.Shape[:ax]), numel(data.Shape[ax+1:])
	n := numel([]int{outer, count, inner})
	if n < 0 {
		return shapeErr(name, "count", "the output would hold more than 2^31-1 elements")
	}
	var u [16]uint32
	u[0], u[1], u[2], u[3] = uint32(outer), uint32(data.Shape[ax]), uint32(inner), uint32(count)
	return g.gatherRecord(name, enc, 0, data.Span(), data.Len(), indices, count, out, n, status, opGather, u)
}

// EncodeElements records ONNX GatherElements: out[i0, .., ik] = data[i0, .., indices[i0, .., ik], .., in] along axis. data and
// indices have the same rank (at most 6) and agree off the axis, except that indices may be smaller; out has the
// indices' shape. An invalid index gives zero and records its position in the indices tensor.
func (g *Gather) EncodeElements(enc *onegpu.Encoder, p GatherElementsProblem, out Span, status *IndexStatus) error {
	const name = "Gather.Elements"
	defer g.e.lock()()
	data, axis, indices := p.Data, p.Axis, p.Indices
	if _, err := g.e.indexType(name, indices.Span()); err != nil {
		return err
	}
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
	if err := g.e.tensor(name, "data", data); err != nil {
		return err
	}
	if err := g.e.tensor(name, "indices", indices); err != nil {
		return err
	}
	n := indices.Len()
	dst := rowMajorStrides(data.Shape)
	var u [16]uint32
	u[0], u[1], u[2], u[3] = uint32(rank), uint32(ax), uint32(data.Shape[ax]), uint32(dst[ax])
	for d := range rank {
		u[4+d], u[10+d] = uint32(indices.Shape[d]), uint32(dst[d])
	}
	return g.gatherRecord(name, enc, 1, data.Span(), data.Len(), indices.Span(), n, out, n, status, opGatherElements, u)
}

// ndGeometry is what GatherND and ScatterND derive from the shapes.
type ndGeometry struct {
	k, tuples, slice int
	batches, per     int
	batchStride      int
	dims, strides    [maxIndexedRank]uint32
}

// ndShape checks the data and index shapes of an ND operation and derives its geometry. batchDims leading dimensions
// are shared by data and indices; the last index dimension holds tuples of k components addressing the data axes after
// them, and what is left of the data after those axes is the slice each tuple selects.
func ndShape(name string, dshape, ishape []int, batchDims int) (ndGeometry, error) {
	var g ndGeometry
	if len(ishape) < 1 {
		return g, shapeErr(name, "indices", "must have at least one dimension")
	}
	if batchDims < 0 || batchDims >= len(ishape) || batchDims > len(dshape) {
		return g, shapeErr(name, "batchDims", "must be in [0, rank of the indices) and no more than the rank of the data")
	}
	for d := range batchDims {
		if dshape[d] != ishape[d] {
			return g, shapeErr(name, "indices", "the first "+itoa(batchDims)+" dimensions must equal the data's")
		}
	}
	k := ishape[len(ishape)-1]
	if k < 1 || k > maxIndexedRank || k > len(dshape)-batchDims {
		return g, shapeErr(name, "indices", "index tuples of "+itoa(k)+" components do not fit: they must have 1 to "+itoa(maxIndexedRank)+" and no more than the data's remaining "+itoa(len(dshape)-batchDims)+" axes")
	}
	g.k = k
	g.batches = numel(dshape[:batchDims])
	g.per = numel(ishape[batchDims : len(ishape)-1])
	g.slice = numel(dshape[batchDims+k:])
	g.batchStride = numel(dshape[batchDims:])
	if g.batches < 0 || g.per < 0 || g.slice < 0 || g.batchStride < 0 {
		return g, shapeErr(name, "data", "a shape holds more than 2^31-1 elements")
	}
	g.tuples = numel([]int{g.batches, g.per})
	if g.tuples < 0 || numel([]int{g.tuples, g.slice}) < 0 {
		return g, shapeErr(name, "indices", "the result would hold more than 2^31-1 elements")
	}
	stride := g.slice
	for j := k - 1; j >= 0; j-- {
		g.strides[j] = uint32(stride)
		g.dims[j] = uint32(dshape[batchDims+j])
		stride *= dshape[batchDims+j]
	}
	return g, nil
}

// EncodeND records ONNX GatherND: each tuple of k indices selects a slice of data after batchDims shared leading dimensions,
// and out holds the slices in the order of the tuples (shape: the indices' shape without its last dimension, then the
// data's remaining dimensions). k is at most 6. A tuple with an invalid component gives a zero slice and records the
// element position of its first invalid component.
func (g *Gather) EncodeND(enc *onegpu.Encoder, p GatherNDProblem, out Span, status *IndexStatus) error {
	const name = "Gather.ND"
	defer g.e.lock()()
	data, batchDims, indices := p.Data, p.BatchDims, p.Indices
	if _, err := g.e.indexType(name, indices.Span()); err != nil {
		return err
	}
	geo, err := ndShape(name, data.Shape, indices.Shape, batchDims)
	if err != nil {
		return err
	}
	if err := g.e.tensor(name, "data", data); err != nil {
		return err
	}
	if err := g.e.tensor(name, "indices", indices); err != nil {
		return err
	}
	var u [16]uint32
	u[0], u[1], u[2], u[3] = uint32(geo.k), uint32(max(geo.per, 1)), uint32(geo.slice), uint32(geo.batchStride)
	for j := range geo.k {
		u[4+j], u[10+j] = geo.dims[j], geo.strides[j]
	}
	return g.gatherRecord(name, enc, 2, data.Span(), data.Len(), indices.Span(), indices.Len(), out, geo.tuples*geo.slice, status, opGatherND, u)
}
