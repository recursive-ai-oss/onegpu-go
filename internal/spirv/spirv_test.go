package spirv

import (
	"encoding/binary"
	"errors"
	"os"
	"path/filepath"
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
	w = append(w, spvIns(19, 2, 2)...)    // OpTypeVoid %2
	w = append(w, spvIns(33, 3, 3, 2)...) // OpTypeFunction %3 %2
	w = append(w, spvIns(opFunction, 5, 2, 4, 0, 3)...)
	w = append(w, spvIns(opLabel, 2, 5)...) // OpLabel %5
	w = append(w, spvIns(opReturn, 1)...)
	w = append(w, spvIns(opFunctionEnd, 1)...)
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
	f.Add(spvModule(spvBase()...))
	f.Add([]byte{})
	f.Fuzz(func(t *testing.T, b []byte) { _, _ = Parse(b) })
}

// The modules the library's own kernels ship are real compiler output: every one must pass the validator.
func TestSpirvKernelModules(t *testing.T) {
	files, _ := filepath.Glob("../../kernels/internal/shaders/*.spv")
	if len(files) == 0 {
		t.Skip("no kernel modules")
	}
	for _, f := range files {
		b, err := os.ReadFile(f)
		if err != nil {
			t.Fatal(err)
		}
		if _, err := Parse(b); err != nil {
			t.Errorf("%s: %v", filepath.Base(f), err)
		}
	}
}

// spvModule assembles a header and instruction words into a module with bound 20.
func spvModule(ins ...[]uint32) []byte {
	w := []uint32{magic, 0x10500, 0, 20, 0}
	for _, i := range ins {
		w = append(w, i...)
	}
	return spvWords(w...)
}

// spvBase returns the instructions of spvMinimal(1) as a slice a test can edit.
func spvBase() [][]uint32 {
	return [][]uint32{
		spvIns(opCapability, 2, 1),
		spvIns(opMemoryModel, 3, 0, 1),
		spvIns(opEntryPoint, 5, modelGLCompute, 4, 0x6e69616d, 0),
		spvIns(opExecutionMode, 6, 4, 17, 64, 1, 1),
		spvIns(19, 2, 2),
		spvIns(33, 3, 3, 2),
		spvIns(opFunction, 5, 2, 4, 0, 3),
		spvIns(opLabel, 2, 5),
		spvIns(opReturn, 1),
		spvIns(opFunctionEnd, 1),
	}
}

func TestSpirvValidator(t *testing.T) {
	if m, err := Parse(spvModule(spvBase()...)); err != nil {
		t.Fatalf("the base module: %v", err)
	} else if ep, _ := m.Entry("main"); !ep.HasLocalSize || ep.LocalSize != [3]uint32{64, 1, 1} {
		t.Errorf("local size %+v", ep)
	}
	edit := func(f func(b [][]uint32) [][]uint32) []byte { return spvModule(f(spvBase())...) }
	cases := map[string][]byte{
		"unknown opcode":         edit(func(b [][]uint32) [][]uint32 { b[8] = spvIns(193, 1); return b }),
		"undefined enumerant":    edit(func(b [][]uint32) [][]uint32 { b[1] = spvIns(opMemoryModel, 3, 0, 77); return b }),
		"unknown capability":     edit(func(b [][]uint32) [][]uint32 { b[0] = spvIns(opCapability, 2, 99999); return b }),
		"used id never defined":  edit(func(b [][]uint32) [][]uint32 { b[5] = spvIns(33, 3, 3, 15); return b }),
		"result type not a type": edit(func(b [][]uint32) [][]uint32 { b[6] = spvIns(opFunction, 5, 5, 4, 0, 3); return b }),
		"id defined twice":       edit(func(b [][]uint32) [][]uint32 { b[7] = spvIns(opLabel, 2, 3); return b }),
		"id past the bound":      edit(func(b [][]uint32) [][]uint32 { b[7] = spvIns(opLabel, 2, 20); return b }),
		"capability after model": edit(func(b [][]uint32) [][]uint32 { b[0], b[1] = b[1], b[0]; return b }),
		"no terminator":          edit(func(b [][]uint32) [][]uint32 { return append(b[:8], b[9]) }),
		"branch to a non-label":  edit(func(b [][]uint32) [][]uint32 { b[8] = spvIns(opBranch, 2, 2); return b }),
		"entry is not a function": edit(func(b [][]uint32) [][]uint32 {
			b[2] = spvIns(opEntryPoint, 5, modelGLCompute, 3, 0x6e69616d, 0)
			return b
		}),
		"unterminated name": edit(func(b [][]uint32) [][]uint32 {
			b[2] = spvIns(opEntryPoint, 5, modelGLCompute, 4, 0x6e69616d, 0x41414141)
			return b
		}),
		"extra operand words": edit(func(b [][]uint32) [][]uint32 { b[8] = spvIns(opReturn, 2, 7); return b }),
		"schema not zero":     append(append([]byte(nil), spvModule(spvBase()...)...)[:16], 1, 0, 0, 0),
	}
	for name, b := range cases {
		if name == "schema not zero" {
			base := spvModule(spvBase()...)
			b = append(append([]byte(nil), base[:16]...), append([]byte{1, 0, 0, 0}, base[20:]...)...)
		}
		_, err := Parse(b)
		var fe *FormatError
		if !errors.As(err, &fe) {
			t.Errorf("%s: got %v, want a FormatError", name, err)
		}
	}
}

// A module that declares the largest id bound is checked in time and memory proportional to the bound, not refused or crashed.
func TestSpirvBoundMax(t *testing.T) {
	b := spvModule(spvBase()...)
	binary.LittleEndian.PutUint32(b[12:], MaxBound)
	if _, err := Parse(b); err != nil {
		t.Fatal(err)
	}
	binary.LittleEndian.PutUint32(b[12:], MaxBound+1)
	if _, err := Parse(b); err == nil {
		t.Fatal("a bound past the limit was accepted")
	}
}
