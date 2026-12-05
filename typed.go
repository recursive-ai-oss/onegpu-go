package onegpu

import (
	"context"
	"encoding/binary"
	"math"
)

// Element is the set of fixed-size element types typed buffers carry. Values are stored little-endian, as the
// shaders read them. Half-precision data travels as uint16 bit patterns.
type Element interface {
	uint8 | int8 | uint16 | int16 | uint32 | int32 | uint64 | int64 | float32 | float64
}

func elemSize[T Element]() int {
	var z T
	switch any(z).(type) {
	case uint8, int8:
		return 1
	case uint16, int16:
		return 2
	case uint32, int32, float32:
		return 4
	}
	return 8
}

func encodeElems[T Element](dst []byte, src []T) {
	le := binary.LittleEndian
	switch s := any(src).(type) {
	case []uint8:
		copy(dst, s)
	case []int8:
		for i, v := range s {
			dst[i] = byte(v)
		}
	case []uint16:
		for i, v := range s {
			le.PutUint16(dst[2*i:], v)
		}
	case []int16:
		for i, v := range s {
			le.PutUint16(dst[2*i:], uint16(v))
		}
	case []uint32:
		for i, v := range s {
			le.PutUint32(dst[4*i:], v)
		}
	case []int32:
		for i, v := range s {
			le.PutUint32(dst[4*i:], uint32(v))
		}
	case []float32:
		for i, v := range s {
			le.PutUint32(dst[4*i:], math.Float32bits(v))
		}
	case []uint64:
		for i, v := range s {
			le.PutUint64(dst[8*i:], v)
		}
	case []int64:
		for i, v := range s {
			le.PutUint64(dst[8*i:], uint64(v))
		}
	case []float64:
		for i, v := range s {
			le.PutUint64(dst[8*i:], math.Float64bits(v))
		}
	}
}

func decodeElems[T Element](dst []T, src []byte) {
	le := binary.LittleEndian
	switch d := any(dst).(type) {
	case []uint8:
		copy(d, src)
	case []int8:
		for i := range d {
			d[i] = int8(src[i])
		}
	case []uint16:
		for i := range d {
			d[i] = le.Uint16(src[2*i:])
		}
	case []int16:
		for i := range d {
			d[i] = int16(le.Uint16(src[2*i:]))
		}
	case []uint32:
		for i := range d {
			d[i] = le.Uint32(src[4*i:])
		}
	case []int32:
		for i := range d {
			d[i] = int32(le.Uint32(src[4*i:]))
		}
	case []float32:
		for i := range d {
			d[i] = math.Float32frombits(le.Uint32(src[4*i:]))
		}
	case []uint64:
		for i := range d {
			d[i] = le.Uint64(src[8*i:])
		}
	case []int64:
		for i := range d {
			d[i] = int64(le.Uint64(src[8*i:]))
		}
	case []float64:
		for i := range d {
			d[i] = math.Float64frombits(le.Uint64(src[8*i:]))
		}
	}
}

// BufferOption configures a typed buffer.
type BufferOption func(*bufferOpts)

type bufferOpts struct {
	usage BufferUsage
	label string
}

// WithBufferUsage sets the usage of a typed buffer; the default is [DefaultComputeUsage].
func WithBufferUsage(u BufferUsage) BufferOption { return func(o *bufferOpts) { o.usage = u } }

// WithBufferLabel sets the label of a typed buffer; the default is empty.
func WithBufferLabel(s string) BufferOption { return func(o *bufferOpts) { o.label = s } }

// TypedBuffer is a [Buffer] holding Length elements of T. The byte size is rounded up to a whole number of 32-bit
// words (an odd count of 8- or 16-bit elements leaves padding bytes at the end).
type TypedBuffer[T Element] struct {
	*Buffer
	length int
}

// Length returns the number of elements the buffer was created for.
func (t *TypedBuffer[T]) Length() int { return t.length }

// NewTypedBuffer creates a typed buffer of length elements. Errors as [Device.NewBuffer]; a length that is
// not positive, or whose byte size overflows, is a [*ShapeError].
func NewTypedBuffer[T Element](d *Device, length int, opts ...BufferOption) (*TypedBuffer[T], error) {
	const op = "NewTypedBuffer"
	if length <= 0 {
		return nil, &ShapeError{Op: op, Arg: "length", Msg: "must be positive"}
	}
	o := bufferOpts{usage: DefaultComputeUsage}
	for _, f := range opts {
		f(&o)
	}
	es := uint64(elemSize[T]())
	if uint64(length) > (math.MaxUint64-3)/es {
		return nil, &ShapeError{Op: op, Arg: "length", Msg: "the byte size overflows"}
	}
	b, err := d.NewBuffer(BufferDesc{Size: (uint64(length)*es + 3) &^ 3, Usage: o.usage, Label: o.label})
	if err != nil {
		return nil, err
	}
	return &TypedBuffer[T]{Buffer: b, length: length}, nil
}

// NewTypedBufferFrom creates a typed buffer holding data and writes it, so the buffer needs copy-destination usage
// (the default has it; with [WithBufferUsage] add [BufferCopyDst], else a [*ShapeError]). data must not be empty. ctx
// bounds the write as for [Device.WriteBuffer]; when it ends the buffer is closed again.
func NewTypedBufferFrom[T Element](ctx context.Context, d *Device, data []T, opts ...BufferOption) (*TypedBuffer[T], error) {
	o := bufferOpts{usage: DefaultComputeUsage}
	for _, f := range opts {
		f(&o)
	}
	if o.usage&BufferCopyDst == 0 {
		return nil, &ShapeError{Op: "NewTypedBufferFrom", Arg: "usage", Msg: "must include BufferCopyDst, which the initial write needs"}
	}
	t, err := NewTypedBuffer[T](d, len(data), opts...)
	if err != nil {
		return nil, err
	}
	if err := t.Write(ctx, 0, data); err != nil {
		_ = t.Close()
		return nil, err
	}
	return t, nil
}

func (t *TypedBuffer[T]) byteRange(op string, elemOffset, n int) (uint64, uint64, error) {
	if elemOffset < 0 || n < 0 || elemOffset > t.length || n > t.length-elemOffset {
		return 0, 0, &ShapeError{Op: op, Arg: "range", Msg: "elements outside the buffer of " + u64s(uint64(t.length))}
	}
	es := uint64(elemSize[T]())
	return uint64(elemOffset) * es, uint64(n) * es, nil
}

// Write copies src into the buffer starting at element elemOffset. A range outside the buffer is a [*ShapeError]. ctx
// behaves as for [Device.WriteBuffer].
func (t *TypedBuffer[T]) Write(ctx context.Context, elemOffset int, src []T) error {
	off, n, err := t.byteRange("TypedBuffer.Write", elemOffset, len(src))
	if err != nil {
		return err
	}
	raw := make([]byte, n)
	encodeElems(raw, src)
	return t.dev.WriteBuffer(ctx, t.Buffer, off, raw)
}

// Read fills dst from the buffer starting at element elemOffset, after all submitted work has finished.
func (t *TypedBuffer[T]) Read(ctx context.Context, elemOffset int, dst []T) error {
	p, err := t.ReadAsync(elemOffset, dst)
	if err != nil {
		return err
	}
	return p.Wait(ctx)
}

// ReadAsync starts a read into dst; dst is filled when the returned [*Pending] reports done.
func (t *TypedBuffer[T]) ReadAsync(elemOffset int, dst []T) (*Pending, error) {
	off, n, err := t.byteRange("TypedBuffer.ReadAsync", elemOffset, len(dst))
	if err != nil {
		return nil, err
	}
	raw := make([]byte, n)
	return t.dev.readAsync("TypedBuffer.ReadAsync", t.Buffer, off, raw, func() { decodeElems(dst, raw) })
}

// ReadAs reads n elements of T from b starting at byte offset, after all submitted work has finished, and returns them.
// It is [Device.ReadBuffer] with the decoding done: b needs [BufferCopySrc]; the range, n elements from offset, must lie
// inside the buffer, else a [*ShapeError]. A zero n returns an empty slice. ctx ends the wait as for [Device.ReadBuffer]:
// the returned slice is then nil.
func ReadAs[T Element](ctx context.Context, b *Buffer, offset uint64, n int) ([]T, error) {
	const op = "ReadAs"
	if b == nil {
		return nil, &ShapeError{Op: op, Arg: "buffer", Msg: "is nil"}
	}
	if n < 0 {
		return nil, &ShapeError{Op: op, Arg: "n", Msg: "must not be negative"}
	}
	es := uint64(elemSize[T]())
	if uint64(n) > b.size/es { // also keeps the allocation below the buffer's size
		return nil, &ShapeError{Op: op, Arg: "n", Msg: "is more elements than the buffer holds"}
	}
	raw := make([]byte, uint64(n)*es)
	if err := b.dev.ReadBuffer(ctx, b, offset, raw); err != nil {
		return nil, err
	}
	out := make([]T, n)
	decodeElems(out, raw)
	return out, nil
}
