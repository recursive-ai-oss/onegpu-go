// Package spirv reads the header and the declarations of a SPIR-V module: enough to refuse bytes that are not a module
// and to learn which capabilities and extensions a module declares, before a driver sees it.
//
// The walk is linear in the module's size, never recurses, and allocates only for the declarations it lists.
// Specification: SPIR-V 1.6 section 2.3 (physical layout of a module) and 2.4 (logical layout).
package spirv

import (
	"fmt"
)

// Limits, in bytes and words.
const (
	// MaxBytes is the largest module the walk accepts.
	MaxBytes = 64 << 20
	// MaxBound is the largest id bound accepted (the bound is an implementation limit; Vulkan drivers take far less).
	MaxBound = 1 << 22
)

// Opcodes the walk looks at.
const (
	opExtension    = 10
	opMemoryModel  = 14
	opEntryPoint   = 15
	opCapability   = 17
	opFunction     = 54
	opTypeInt      = 21
	opTypeFloat    = 22
	opConstant     = 43
	opTypeCoopMat  = 4456
	magic          = 0x07230203
	headerWords    = 5
	modelGLCompute = 5
)

// EntryPoint is one OpEntryPoint declaration.
type EntryPoint struct {
	Model uint32 // execution model; 5 is GLCompute
	ID    uint32
	Name  string
	// LocalSize is the workgroup size an OpExecutionMode LocalSize gives the entry point; HasLocalSize says whether it did.
	LocalSize    [3]uint32
	HasLocalSize bool
}

// Module is what the walk learned about a module.
type Module struct {
	Version      uint32 // the version word: 0x00MMmm00
	Bound        uint32
	Capabilities []uint32 // in declaration order
	Extensions   []string
	EntryPoints  []EntryPoint
	// CoopMatrices lists the OpTypeCooperativeMatrixKHR types whose element type, scope, shape and use the module
	// states with constants.
	CoopMatrices []CoopMatrix

	localSizes map[uint32][3]uint32
}

// CoopMatrix is one cooperative-matrix type: Component is the element type's name as the device reports it
// ("float16", "sint8", "bfloat16", ...), Scope the SPIR-V scope (3 is Subgroup), Use 0 for A, 1 for B, 2 for the accumulator.
type CoopMatrix struct {
	Component  string
	Scope      uint32
	Rows, Cols uint32
	Use        uint32
}

// FormatError says why bytes are not a usable SPIR-V module.
type FormatError struct{ Msg string }

// Error implements error.
func (e *FormatError) Error() string { return "SPIR-V: " + e.Msg }

func bad(format string, args ...any) error { return &FormatError{Msg: fmt.Sprintf(format, args...)} }

// Parse walks code and returns its declarations. It refuses (with *FormatError) bytes whose length is not a
// multiple of four, a missing or foreign magic number, a version outside 1.0..1.6, an id bound of zero or beyond
// [MaxBound], an instruction that is empty or runs past the end, a missing memory model, a module with no entry point,
// and an entry point whose function the module does not define.
func Parse(code []byte) (*Module, error) {
	n := len(code)
	switch {
	case n == 0:
		return nil, bad("the module is empty")
	case n%4 != 0:
		return nil, bad("the length %d is not a multiple of 4", n)
	case n > MaxBytes:
		return nil, bad("the module is %d bytes, over the limit of %d", n, MaxBytes)
	case n < headerWords*4:
		return nil, bad("%d bytes are shorter than the 20-byte header", n)
	}
	word := func(i int) uint32 {
		return uint32(code[4*i]) | uint32(code[4*i+1])<<8 | uint32(code[4*i+2])<<16 | uint32(code[4*i+3])<<24
	}
	if w := word(0); w != magic {
		return nil, bad("the first word is %#x, not the magic number %#x (little-endian modules only)", w, uint32(magic))
	}
	m := &Module{Version: word(1), Bound: word(3)}
	if v := m.Version; v&0xff0000ff != 0 || v>>16&0xff != 1 || v>>8&0xff > 6 {
		return nil, bad("the version word %#x is not 1.0 to 1.6", v)
	}
	if m.Bound == 0 || m.Bound > MaxBound {
		return nil, bad("the id bound %d is outside 1..%d", m.Bound, MaxBound)
	}
	if err := validate(code, m); err != nil {
		return nil, err
	}
	total := n / 4
	defined := map[uint32]bool{} // entry point ids whose OpFunction was seen; entry points precede functions
	haveModel := false
	scalars := map[uint32]string{} // type id -> name, for the types a cooperative matrix can have
	consts := map[uint32]uint32{}  // id -> value of 32-bit scalar integer constants
	type rawMat struct{ comp, scope, rows, cols, use uint32 }
	var mats []rawMat
	for i := headerWords; i < total; {
		w := word(i)
		op, cnt := int(w&0xffff), int(w>>16)
		if cnt == 0 {
			return nil, bad("an instruction at word %d has word count 0", i)
		}
		if i+cnt > total {
			return nil, bad("the instruction at word %d needs %d words and %d remain (truncated module)", i, cnt, total-i)
		}
		switch op {
		case opCapability:
			if cnt != 2 {
				return nil, bad("OpCapability at word %d has %d words", i, cnt)
			}
			m.Capabilities = append(m.Capabilities, word(i+1))
		case opExtension:
			s, ok := str(code, i+1, i+cnt)
			if !ok {
				return nil, bad("OpExtension at word %d has an unterminated name", i)
			}
			m.Extensions = append(m.Extensions, s)
		case opMemoryModel:
			haveModel = true
		case opEntryPoint:
			if cnt < 4 {
				return nil, bad("OpEntryPoint at word %d has %d words", i, cnt)
			}
			s, ok := str(code, i+3, i+cnt)
			if !ok {
				return nil, bad("OpEntryPoint at word %d has an unterminated name", i)
			}
			m.EntryPoints = append(m.EntryPoints, EntryPoint{Model: word(i + 1), ID: word(i + 2), Name: s})
		case opTypeInt:
			if cnt == 4 {
				name := ""
				switch {
				case word(i+3) == 0 || word(i+3) == 1:
					name = map[uint32]string{8: "uint8", 16: "uint16", 32: "uint32", 64: "uint64"}[word(i+2)]
					if word(i+3) == 1 && name != "" {
						name = "sint" + name[4:]
					}
				}
				if name != "" {
					scalars[word(i+1)] = name
				}
			}
		case opTypeFloat:
			if cnt >= 3 {
				name := map[uint32]string{16: "float16", 32: "float32", 64: "float64"}[word(i+2)]
				if cnt == 4 && word(i+2) == 16 && word(i+3) == 0 {
					name = "bfloat16"
				}
				if name != "" {
					scalars[word(i+1)] = name
				}
			}
		case opConstant:
			if cnt == 4 {
				consts[word(i+2)] = word(i + 3)
			}
		case opTypeCoopMat:
			if cnt == 7 {
				mats = append(mats, rawMat{word(i + 2), word(i + 3), word(i + 4), word(i + 5), word(i + 6)})
			}
		case opFunction:
			if cnt < 5 {
				return nil, bad("OpFunction at word %d has %d words", i, cnt)
			}
			for _, e := range m.EntryPoints {
				if e.ID == word(i+2) {
					defined[e.ID] = true
				}
			}
		}
		i += cnt
	}
	for _, r := range mats {
		comp, ok1 := scalars[r.comp]
		scope, ok2 := consts[r.scope]
		rows, ok3 := consts[r.rows]
		cols, ok4 := consts[r.cols]
		use, ok5 := consts[r.use]
		if ok1 && ok2 && ok3 && ok4 && ok5 {
			m.CoopMatrices = append(m.CoopMatrices, CoopMatrix{Component: comp, Scope: scope, Rows: rows, Cols: cols, Use: use})
		}
	}
	if !haveModel {
		return nil, bad("the module has no OpMemoryModel")
	}
	if len(m.EntryPoints) == 0 {
		return nil, bad("the module declares no entry point")
	}
	for i := range m.EntryPoints {
		if sz, ok := m.localSizes[m.EntryPoints[i].ID]; ok {
			m.EntryPoints[i].LocalSize, m.EntryPoints[i].HasLocalSize = sz, true
		}
	}
	for _, e := range m.EntryPoints {
		if e.ID == 0 || e.ID >= m.Bound {
			return nil, bad("entry point %q has id %d outside the bound %d", e.Name, e.ID, m.Bound)
		}
		if !defined[e.ID] {
			return nil, bad("entry point %q names function id %d, which the module does not define", e.Name, e.ID)
		}
	}
	return m, nil
}

// Execution models of the entry points the library takes (SPIR-V 1.6 3.3).
const (
	ModelVertex   = 0
	ModelFragment = 4
	ModelCompute  = modelGLCompute
)

// EntryFor returns the entry point called name of the execution model (ModelVertex, ModelFragment or ModelCompute).
func (m *Module) EntryFor(name string, model uint32) (EntryPoint, bool) {
	for _, e := range m.EntryPoints {
		if e.Model == model && e.Name == name {
			return e, true
		}
	}
	return EntryPoint{}, false
}

// Entry returns the GLCompute entry point called name.
func (m *Module) Entry(name string) (EntryPoint, bool) {
	for _, e := range m.EntryPoints {
		if e.Model == modelGLCompute && e.Name == name {
			return e, true
		}
	}
	return EntryPoint{}, false
}

// str reads a nul-terminated UTF-8 literal from words [from, to) of code.
func str(code []byte, from, to int) (string, bool) {
	b := code[4*from : 4*to]
	for i, c := range b {
		if c == 0 {
			return string(b[:i]), true
		}
	}
	return "", false
}
