package spirv

import (
	"encoding/binary"
	"errors"
	"strings"
	"testing"
)

func spvWords(w ...uint32) []byte {
	b := make([]byte, 0, 4*len(w))
	for _, x := range w {
		b = binary.LittleEndian.AppendUint32(b, x)
	}
	return b
}

func spvIns(op, count uint32, rest ...uint32) []uint32 {
	return append([]uint32{count<<16 | op}, rest...)
}

// spvMinimal is a module with one compute entry point called "main" and the given capabilities.
func spvMinimal(caps ...uint32) []byte {
	w := []uint32{magic, 0x10500, 0, 20, 0}
	for _, c := range caps {
		w = append(w, spvIns(opCapability, 2, c)...)
	}
	w = append(w, spvIns(opMemoryModel, 3, 0, 1)...)
	w = append(w, spvIns(opEntryPoint, 5, modelGLCompute, 4, 0x6e69616d, 0)...)
	w = append(w, spvIns(opFunction, 5, 2, 4, 0, 3)...)
	return spvWords(w...)
}

func TestSpirvParse(t *testing.T) {
	m, err := Parse(spvMinimal(1, 5345))
	if err != nil {
		t.Fatal(err)
	}
	if len(m.Capabilities) != 2 || m.Capabilities[1] != 5345 {
		t.Errorf("capabilities %v", m.Capabilities)
	}
	if _, ok := m.Entry("main"); !ok {
		t.Errorf("entry main missing: %+v", m.EntryPoints)
	}
	if _, ok := m.Entry("other"); ok {
		t.Error("found an entry that is not there")
	}
}

func TestSpirvRefuses(t *testing.T) {
	good := spvMinimal(1)
	cases := map[string][]byte{
		"empty":       nil,
		"odd":         good[:len(good)-1],
		"header only": good[:20],
		"not spirv":   []byte(strings.Repeat("abcdefgh", 8)),
		"truncated":   good[:len(good)-8],
		"no function": spvWords(magic, 0x10500, 0, 20, 0, 3<<16|opMemoryModel, 0, 1, 5<<16|opEntryPoint, modelGLCompute, 4, 0x6e69616d, 0),
		"zero count":  spvWords(magic, 0x10500, 0, 20, 0, 0),
		"bad version": spvWords(magic, 0x20000, 0, 20, 0),
		"zero bound":  spvWords(magic, 0x10500, 0, 0, 0),
		"swapped":     spvWords(0x03022307, 0x10500, 0, 20, 0),
	}
	for name, b := range cases {
		_, err := Parse(b)
		var fe *FormatError
		if !errors.As(err, &fe) {
			t.Errorf("%s: got %v, want a FormatError", name, err)
		}
	}
}

func FuzzSpirvParse(f *testing.F) {
	f.Add(spvMinimal(1))
	f.Add([]byte{})
	f.Fuzz(func(t *testing.T, b []byte) { _, _ = Parse(b) })
}
