package kernels

import (
	"context"
	"encoding/binary"
	"strconv"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// indexOp names the gather and scatter operations in an [IndexStatus]; the numbers are the codes the shaders write.
const (
	opGather = 1 + iota
	opGatherElements
	opGatherND
	opScatterElements
	opScatterND
)

var indexOpNames = [...]string{"", "Gather", "GatherElements", "GatherND", "ScatterElements", "ScatterND"}

// IndexStatus records the invalid indices that [Gather] and [Scatter] calls meet, without stopping the GPU: an index
// outside its axis gives zero (gather) or skips the update (scatter), and the smallest offending position of the
// indices tensor is kept here for the host to read after the work has run. Pass one to any number of calls (the status
// is shared and keeps the smallest position of all of them, and the operation of the one recorded last); a nil status
// leaves bad indices silent. [IndexStatus.Reset] clears it. The status belongs to one device; it is not safe for
// concurrent use.
type IndexStatus struct {
	e   *engine
	buf *onegpu.Buffer
}

// NewIndexStatus creates a clear status on a device. ctx bounds the write that clears it.
func NewIndexStatus(ctx context.Context, dev *onegpu.Device, opts ...Option) (*IndexStatus, error) {
	e, err := newEngine(dev, opts)
	if err != nil {
		return nil, err
	}
	buf, err := dev.NewBuffer(onegpu.BufferDesc{Size: 8, Usage: onegpu.DefaultComputeUsage, Label: "kernels.IndexStatus"})
	if err != nil {
		return nil, err
	}
	init := binary.LittleEndian.AppendUint32(nil, 0xFFFFFFFF)
	init = binary.LittleEndian.AppendUint32(init, 0)
	if err := dev.WriteBuffer(ctx, buf, 0, init); err != nil {
		_ = buf.Close()
		return nil, err
	}
	return &IndexStatus{e: e, buf: buf}, nil
}

// Reset records, into enc, clearing the status when the encoder runs: no invalid position and no operation.
func (s *IndexStatus) Reset(enc *onegpu.Encoder) error {
	if s != nil {
		defer s.e.lock()()
	}
	if s == nil || s.buf == nil {
		return &onegpu.MisuseError{Op: "IndexStatus.Reset", Msg: "the status is closed"}
	}
	return s.e.record(enc, step{entry: shaders.IxResetIxReset, bufs: [8]*onegpu.Buffer{s.buf}, gx: 1, gy: 1})
}

// IndexError reports invalid indices found by a [Gather] or [Scatter] call.
type IndexError struct {
	Op       string // "Gather", "GatherElements", "GatherND", "ScatterElements" or "ScatterND"
	Position int    // the smallest element position of the indices tensor (row-major) that was out of range
	// Detailed is true when the error comes from [ValidateIndices], which also knows the offending Index and the
	// AxisLength it was checked against; an [IndexStatus] read from the device knows only the position.
	Detailed   bool
	Index      int64
	AxisLength int
}

// Error names the operation and the position of the bad index; with Detailed set it also gives the index and the axis length.
func (e *IndexError) Error() string {
	if e.Detailed {
		return "kernels: " + e.Op + ": index " + strconv.FormatInt(e.Index, 10) + " at position " + strconv.Itoa(e.Position) + " is outside an axis of length " + strconv.Itoa(e.AxisLength)
	}
	return "kernels: " + e.Op + ": index at position " + strconv.Itoa(e.Position) + " is outside its axis"
}

// Is matches [onegpu.ErrGPU] and [onegpu.ErrInvalid].
func (e *IndexError) Is(target error) bool {
	return target == onegpu.ErrGPU || target == onegpu.ErrInvalid
}

// Err reads the status after the work recorded so far has run and returns nil when every index was valid, otherwise an
// [*IndexError]. It blocks until the read finishes or ctx ends.
func (s *IndexStatus) Err(ctx context.Context) error {
	p, err := s.Begin()
	if err != nil {
		return err
	}
	return p.Wait(ctx)
}

// IndexCheck is a status read that was started with [IndexStatus.Begin].
type IndexCheck struct {
	p   *onegpu.Pending
	raw []byte
}

// Begin starts reading the status behind all work submitted so far and returns at once; [IndexCheck.Wait] gives the
// outcome.
func (s *IndexStatus) Begin() (*IndexCheck, error) {
	if s == nil || s.buf == nil {
		return nil, &onegpu.MisuseError{Op: "IndexStatus.Begin", Msg: "the status is closed"}
	}
	c := &IndexCheck{raw: make([]byte, 8)}
	p, err := s.e.dev.ReadBufferAsync(s.buf, 0, c.raw)
	if err != nil {
		return nil, err
	}
	c.p = p
	return c, nil
}

// Wait blocks until the read has finished or ctx ends, then returns nil or an [*IndexError].
func (c *IndexCheck) Wait(ctx context.Context) error {
	if err := c.p.Wait(ctx); err != nil {
		return err
	}
	pos := binary.LittleEndian.Uint32(c.raw)
	if pos == 0xFFFFFFFF {
		return nil
	}
	op := int(binary.LittleEndian.Uint32(c.raw[4:]))
	name := ""
	if op > 0 && op < len(indexOpNames) {
		name = indexOpNames[op]
	}
	return &IndexError{Op: name, Position: int(pos)}
}

// Close releases the status. Close it after submitting the encoders that use it.
func (s *IndexStatus) Close() error {
	if s == nil || s.buf == nil {
		return nil
	}
	_ = s.e.close()
	err := s.buf.Close()
	s.buf = nil
	return err
}

// statusFor resolves a call's status argument: the buffer to bind and the operation code (0 when there is none, in which
// case the shader never writes it and the data buffer stands in).
func (e *engine) statusFor(name string, s *IndexStatus, op uint32, stand *onegpu.Buffer) (*onegpu.Buffer, uint32, error) {
	if s == nil {
		return stand, 0, nil
	}
	if s.buf == nil {
		return nil, 0, &onegpu.MisuseError{Op: name, Msg: "the status is closed"}
	}
	if s.e.dev != e.dev {
		return nil, 0, shapeErr(name, "status", "belongs to another device")
	}
	return s.buf, op, nil
}

// ValidateIndices checks on the host that every index addresses an axis of axisLength elements: it must lie in
// [-axisLength, axisLength). It returns an [*IndexError] naming operation, for the first offending position, or nil. Use
// it where the indices are in host memory and an exact report is wanted before any work is recorded.
func ValidateIndices[T int32 | int64](operation string, indices []T, axisLength int) error {
	n := int64(axisLength)
	for p, v := range indices {
		if i := int64(v); i < -n || i >= n {
			return &IndexError{Op: operation, Position: p, Detailed: true, Index: i, AxisLength: axisLength}
		}
	}
	return nil
}
