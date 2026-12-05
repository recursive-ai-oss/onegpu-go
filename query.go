package onegpu

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// TimestampSet holds GPU timestamps written around compute passes that name it in [ComputePassDesc.Timestamps]. Devices that report no timestamps
// ([Capabilities].Timestamps false) refuse to make one.
type TimestampSet struct {
	dev   *Device
	be    driver.QuerySet
	count uint32
	closeOnce
}

// Count returns the number of timestamp slots.
func (s *TimestampSet) Count() uint32 { return s.count }

// Close releases the set. Work already submitted that uses it still completes; an encoder that records it and has not been
// submitted fails at [Device.Submit] with [ErrMisuse]. Closing twice, or after the device was lost or closed, does nothing and returns nil.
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
	defer d.leave()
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

// ReadTimestamps fills dst with the slots first.. of the set in nanoseconds. Like [Pending.Poll] it returns ready false
// and a nil error, leaving dst untouched, while the submissions that write the slots have not finished or a slot was
// never written; an error means the read itself failed. A range outside the set is a [*ShapeError].
func (d *Device) ReadTimestamps(s *TimestampSet, first uint32, dst []uint64) (ready bool, err error) {
	const op = "Device.ReadTimestamps"
	cd, err := d.computeBackend(op)
	if err != nil {
		return false, err
	}
	defer d.leave()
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
