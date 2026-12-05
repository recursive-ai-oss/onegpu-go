package d3d12

import (
	"encoding/binary"
	"fmt"
)

// This file has no build tag and makes no platform call: the container reader runs, and is fuzzed, on every platform.

// sigRow is one register row of a DXIL container's input signature.
type sigRow struct {
	name  string
	index uint32
	sys   uint32 // D3D_NAME: 0 for a user-defined semantic
}

// dxilInputSignature reads the rows of the ISG1 part of a DXIL container (the signature part layout the DXIL and DXBC
// container formats fix: an element count, the offset of the table, 32-byte elements, names as NUL-terminated strings
// addressed from the start of the part).
func dxilInputSignature(code []byte) ([]sigRow, error) {
	if len(code) < 32 || string(code[:4]) != "DXBC" {
		return nil, fmt.Errorf("not a DXIL container")
	}
	le := binary.LittleEndian
	n := int(le.Uint32(code[28:]))
	if n < 0 || n > 64 || 32+4*n > len(code) {
		return nil, fmt.Errorf("bad part count")
	}
	for i := 0; i < n; i++ {
		off := int(le.Uint32(code[32+4*i:]))
		if off < 0 || off+8 > len(code) {
			return nil, fmt.Errorf("bad part offset")
		}
		if string(code[off:off+4]) != "ISG1" {
			continue
		}
		size := int(le.Uint32(code[off+4:]))
		if size < 8 || off+8+size > len(code) {
			return nil, fmt.Errorf("bad signature part")
		}
		part := code[off+8 : off+8+size]
		cnt := int(le.Uint32(part))
		tab := int(le.Uint32(part[4:]))
		if cnt < 0 || cnt > 4096 || tab < 8 || tab+32*cnt > len(part) {
			return nil, fmt.Errorf("bad signature table")
		}
		rows := make([]sigRow, 0, cnt)
		for r := 0; r < cnt; r++ {
			e := part[tab+32*r:]
			no := int(le.Uint32(e[4:]))
			if no < 0 || no >= len(part) {
				return nil, fmt.Errorf("bad semantic name")
			}
			end := no
			for end < len(part) && part[end] != 0 {
				end++
			}
			rows = append(rows, sigRow{name: string(part[no:end]), index: le.Uint32(e[8:]), sys: le.Uint32(e[12:])})
		}
		return rows, nil
	}
	return nil, fmt.Errorf("no input signature")
}
