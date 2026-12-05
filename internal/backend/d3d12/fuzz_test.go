package d3d12

import (
	"encoding/binary"
	"testing"
)

// dxTestContainer builds a container with one ISG1 part holding the rows (name, index, system value).
func dxTestContainer(names []string, index, sys []uint32) []byte {
	le := binary.LittleEndian
	var part []byte
	part = le.AppendUint32(part, uint32(len(names)))
	part = le.AppendUint32(part, 8)
	strs := 8 + 32*len(names)
	var text []byte
	for i, n := range names {
		var e [32]byte
		le.PutUint32(e[4:], uint32(strs+len(text)))
		le.PutUint32(e[8:], index[i])
		le.PutUint32(e[12:], sys[i])
		part = append(part, e[:]...)
		text = append(append(text, n...), 0)
	}
	part = append(part, text...)
	c := make([]byte, 36)
	copy(c, "DXBC")
	le.PutUint32(c[28:], 1)
	le.PutUint32(c[32:], 36)
	c = append(c, "ISG1"...)
	c = le.AppendUint32(c, uint32(len(part)))
	return append(c, part...)
}

func TestDxilInputSignature(t *testing.T) {
	rows, err := dxilInputSignature(dxTestContainer([]string{"POSITION", "TEXCOORD"}, []uint32{0, 3}, []uint32{0, 0}))
	if err != nil || len(rows) != 2 || rows[0].name != "POSITION" || rows[1].name != "TEXCOORD" || rows[1].index != 3 {
		t.Fatalf("rows %+v, err %v", rows, err)
	}
}

// FuzzDxilInputSignature reads containers a caller supplied as shader code: any bytes must give rows or an error.
func FuzzDxilInputSignature(f *testing.F) {
	f.Add(dxTestContainer([]string{"POSITION", "TEXCOORD"}, []uint32{0, 3}, []uint32{0, 0}))
	f.Add(dxTestContainer(nil, nil, nil))
	f.Add([]byte("DXBC"))
	f.Fuzz(func(t *testing.T, code []byte) {
		rows, err := dxilInputSignature(code)
		if err == nil && rows == nil {
			t.Fatal("neither rows nor an error")
		}
	})
}
