package onegpu

import "encoding/binary"

// Sizes in bytes of the indirect argument records, as the graphics APIs fix them.
const (
	DispatchIndirectArgsSize    = 12
	DrawIndirectArgsSize        = 16
	DrawIndexedIndirectArgsSize = 20
)

// DispatchIndirectArgs is the record an indirect dispatch reads: the workgroup counts. Its binary form is three
// little-endian 32-bit words, X, Y, Z.
type DispatchIndirectArgs struct{ X, Y, Z uint32 }

// MarshalBinary returns the [DispatchIndirectArgsSize]-byte record.
func (a DispatchIndirectArgs) MarshalBinary() ([]byte, error) {
	return binary.LittleEndian.AppendUint32(binary.LittleEndian.AppendUint32(binary.LittleEndian.AppendUint32(nil, a.X), a.Y), a.Z), nil
}

// DrawIndirectArgs is the record an indirect draw reads. Its binary form is four little-endian 32-bit words in field order.
type DrawIndirectArgs struct{ VertexCount, InstanceCount, FirstVertex, FirstInstance uint32 }

// MarshalBinary returns the [DrawIndirectArgsSize]-byte record.
func (a DrawIndirectArgs) MarshalBinary() ([]byte, error) {
	b := make([]byte, 0, DrawIndirectArgsSize)
	for _, v := range [...]uint32{a.VertexCount, a.InstanceCount, a.FirstVertex, a.FirstInstance} {
		b = binary.LittleEndian.AppendUint32(b, v)
	}
	return b, nil
}

// DrawIndexedIndirectArgs is the record an indexed indirect draw reads. Its binary form is five little-endian
// 32-bit words in field order (BaseVertex as two's complement).
type DrawIndexedIndirectArgs struct {
	IndexCount, InstanceCount, FirstIndex uint32
	BaseVertex                            int32
	FirstInstance                         uint32
}

// MarshalBinary returns the [DrawIndexedIndirectArgsSize]-byte record.
func (a DrawIndexedIndirectArgs) MarshalBinary() ([]byte, error) {
	b := make([]byte, 0, DrawIndexedIndirectArgsSize)
	for _, v := range [...]uint32{a.IndexCount, a.InstanceCount, a.FirstIndex, uint32(a.BaseVertex), a.FirstInstance} {
		b = binary.LittleEndian.AppendUint32(b, v)
	}
	return b, nil
}
