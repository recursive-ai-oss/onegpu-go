package onegpu

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// TimestampSet holds GPU timestamps written around timed compute passes. Devices that report no timestamps
// ([Capabilities].Timestamps false) refuse to make one.
type TimestampSet struct {
	dev   *Device
	be    driver.QuerySet
	count uint32
	closeOnce
}

// Count returns the number of timestamp slots.
func (s *TimestampSet) Count() uint32 { return s.count }

// Close releases the set. Closing twice does nothing.
func (s *TimestampSet) Close() error {
	if s.markClosed() {
		s.dev.release(s.be)
	}
	return nil
}

// NewTimestampSet creates a set of count timestamp slots. A device without timestamps returns [*UnsupportedError] with
// Capability "Timestamps"; a zero count is a [*ShapeError].
func (d *Device) NewTimestampSet(count uint32) (*TimestampSet, error) {
	const op = "Device.NewTimestampSet"
	cd, err := d.computeBackend(op)
	if err != nil {
		return nil, err
	}
	if !d.caps.Timestamps {
		return nil, &UnsupportedError{Capability: CapabilityTimestamps, Detail: "expected timestamp queries; actual " + "the " + d.backend + " device reports none"}
	}
	if count == 0 {
		return nil, &ShapeError{Op: op, Arg: "count", Msg: "must be positive"}
	}
	be, err := cd.CreateQuerySet(count)
	if err != nil {
		return nil, d.wrapCompute(op, err)
	}
	return &TimestampSet{dev: d, be: be, count: count}, nil
}

// ReadTimestamps fills dst with the slots first.. of the set in nanoseconds. It reports false, leaving dst untouched,
// when the submissions that write them have not finished or a slot was never written. A range outside the set is a [*ShapeError].
func (d *Device) ReadTimestamps(s *TimestampSet, first uint32, dst []uint64) (bool, error) {
	const op = "Device.ReadTimestamps"
	cd, err := d.computeBackend(op)
	if err != nil {
		return false, err
	}
	if s == nil || s.dev != d {
		return false, &ShapeError{Op: op, Arg: "set", Msg: "is nil or belongs to another device"}
	}
	if s.isClosed() {
		return false, &MisuseError{Op: op, Msg: "the timestamp set is closed"}
	}
	if uint64(first) > uint64(s.count) || uint64(len(dst)) > uint64(s.count)-uint64(first) {
		return false, &ShapeError{Op: op, Arg: "first", Msg: fmt.Sprintf("range %d+%d is outside the set of %d", first, len(dst), s.count)}
	}
	ok, err := cd.ReadQueries(s.be, first, dst)
	return ok, d.wrapCompute(op, err)
}

// PassTiming asks an encoder to time the compute passes recorded after it: pass n uses slots First+2n (start) and
// First+2n+1 (end), for at most MaxPasses passes; later passes are not timed.
type PassTiming struct {
	Set       *TimestampSet
	First     uint32
	MaxPasses uint32
}

type passTiming struct {
	set        *TimestampSet
	first, max uint32
	used       int
}

// BeginPassTiming starts timing. The slots First..First+2*MaxPasses must lie inside the set. Only one timing is active.
func (e *Encoder) BeginPassTiming(t PassTiming) error {
	const op = "Encoder.BeginPassTiming"
	if e.submitted {
		return &MisuseError{Op: op, Msg: "the encoder was already submitted"}
	}
	if e.timing != nil {
		return &MisuseError{Op: op, Msg: "a timing is already active"}
	}
	if t.Set == nil || t.Set.dev != e.dev {
		return &ShapeError{Op: op, Arg: "set", Msg: "is nil or belongs to another device"}
	}
	if uint64(t.First)+2*uint64(t.MaxPasses) > uint64(t.Set.count) {
		return &ShapeError{Op: op, Arg: "maxPasses", Msg: fmt.Sprintf("slots %d..%d are outside the set of %d", t.First, uint64(t.First)+2*uint64(t.MaxPasses), t.Set.count)}
	}
	e.timing = &passTiming{set: t.Set, first: t.First, max: t.MaxPasses}
	return nil
}

// EndPassTiming stops timing and returns how many passes were timed.
func (e *Encoder) EndPassTiming() (int, error) {
	if e.timing == nil {
		return 0, &MisuseError{Op: "Encoder.EndPassTiming", Msg: "no timing is active"}
	}
	n := e.timing.used
	e.timing = nil
	return n, nil
}
