package spirv

import (
	"unicode/utf8"
)

// This file holds the structural validator: every instruction is decoded against the grammar tables, ids are checked for
// definition, uniqueness and the kind of thing they name, and the module's logical layout (SPIR-V 1.6 2.4) is checked
// section by section and function by function. The walk is linear in the module's size and never recurses. It refuses
// what no driver should be handed (a driver may crash on it); it does not type-check expressions, which the driver's
// own compiler does.

type operand struct{ kind, quant, enum uint8 }

type instrDesc struct {
	op  uint32
	typ bool // the instruction declares a type
	ops []operand
}

type enumVal struct {
	value  uint32
	params []operand
}

type enumDesc struct {
	bit  bool
	vals []enumVal
}

const (
	qOne uint8 = iota
	qOpt
	qMany
)

// lookup returns the grammar entry of an opcode.
func lookup(op uint32) (*instrDesc, bool) {
	lo, hi := 0, len(instrs)
	for lo < hi {
		m := int(uint(lo+hi) >> 1)
		if instrs[m].op < op {
			lo = m + 1
		} else {
			hi = m
		}
	}
	if lo < len(instrs) && instrs[lo].op == op {
		return &instrs[lo], true
	}
	return nil, false
}

func (e *enumDesc) find(v uint32) (*enumVal, bool) {
	lo, hi := 0, len(e.vals)
	for lo < hi {
		m := int(uint(lo+hi) >> 1)
		if e.vals[m].value < v {
			lo = m + 1
		} else {
			hi = m
		}
	}
	if lo < len(e.vals) && e.vals[lo].value == v {
		return &e.vals[lo], true
	}
	return nil, false
}

// Opcodes the validator needs by number (SPIR-V 1.6 3.56).
const (
	opNop                   = 0
	opSourceContinued       = 2
	opSource                = 3
	opSourceExtension       = 4
	opName                  = 5
	opMemberName            = 6
	opString                = 7
	opLine                  = 8
	opExtInst               = 12
	opExtInstImport         = 11
	opExecutionMode         = 16
	opFunctionParameter     = 55
	opFunctionEnd           = 56
	opFunctionCall          = 57
	opDecorate              = 71
	opMemberDecorate        = 72
	opDecorationGroup       = 73
	opGroupDecorate         = 74
	opGroupMemberDecorate   = 75
	opPhi                   = 245
	opLoopMerge             = 246
	opSelectionMerge        = 247
	opLabel                 = 248
	opBranch                = 249
	opBranchConditional     = 250
	opSwitch                = 251
	opKill                  = 252
	opReturn                = 253
	opReturnValue           = 254
	opUnreachable           = 255
	opNoLine                = 317
	opModuleProcessed       = 330
	opExecutionModeID       = 331
	opDecorateID            = 332
	opTerminateInvocation   = 4416
	opDecorateString        = 5632
	opMemberDecorateString  = 5633
	opTerminateRayKHR       = 4448
	opIgnoreIntersectionKHR = 4449
	opEmitMeshTasksEXT      = 5294
	opSetMeshOutputsEXT     = 5295
)

// Logical layout sections (SPIR-V 1.6 2.4), in the order they must appear.
const (
	secCapability = iota + 1
	secExtension
	secExtImport
	secMemoryModel
	secEntryPoint
	secExecMode
	secDebug
	secAnnotation
	secGlobals
	secFunctions
)

func isTerminator(op uint32) bool {
	switch op {
	case opBranch, opBranchConditional, opSwitch, opKill, opReturn, opReturnValue, opUnreachable,
		opTerminateInvocation, opTerminateRayKHR, opIgnoreIntersectionKHR, opEmitMeshTasksEXT:
		return true
	}
	return false
}

// sectionOf names the section an opcode belongs to before the first function; 0 means it may appear in any section
// (debug line information and extended instructions of the non-semantic sets are placed where they annotate).
func sectionOf(op uint32) int {
	switch op {
	case 17:
		return secCapability
	case 10:
		return secExtension
	case opExtInstImport:
		return secExtImport
	case 14:
		return secMemoryModel
	case 15:
		return secEntryPoint
	case opExecutionMode, opExecutionModeID:
		return secExecMode
	case opSourceContinued, opSource, opSourceExtension, opName, opMemberName, opString, opModuleProcessed:
		return secDebug
	case opDecorate, opMemberDecorate, opDecorationGroup, opGroupDecorate, opGroupMemberDecorate, opDecorateID, opDecorateString, opMemberDecorateString:
		return secAnnotation
	case opLine, opNoLine, opNop, opExtInst:
		return 0
	case opFunction:
		return secFunctions
	}
	return secGlobals
}

// idKinds records, per id, what defined it.
type idInfo struct {
	op   uint16 // opcode of the defining instruction (0: not defined); opcodes above 65535 are folded to 65535
	typ  bool   // the defining instruction declares a type
	ty   uint32 // result type id, where the instruction has one
	line int32  // word offset of the definition
}

func opFold(op uint32) uint16 {
	if op > 0xffff {
		return 0xffff
	}
	return uint16(op)
}

// validator carries the state of one walk.
type validator struct {
	code    []byte
	total   int
	bound   uint32
	ids     []idInfo
	intBits map[uint32]uint32 // OpTypeInt id -> width, for OpSwitch literals
	// Forward references: ids used before their definition. Plain uses go in a bit set; uses that need a kind of
	// definition (a type, a label, a function) are listed and checked once every definition is known.
	fwdAny []uint64
	fwd    []use
	// Layout.
	section   int
	inFunc    bool
	inBlock   bool
	blockSeen bool // a block has begun in the current function
	afterMrg  bool
	haveModel bool
	entries   []entryRef
	localSize map[uint32][3]uint32
}

type entryRef struct {
	id   uint32
	name string
}

// use is a forward reference whose definition must be of a given kind.
type use struct {
	id   uint32
	want uint8
	word int32
}

const (
	wantAny uint8 = iota
	wantType
	wantLabel
	wantFunction
)

// maxForwardRefs bounds the list of forward references that need a kind check.
const maxForwardRefs = 1 << 22

func (v *validator) word(i int) uint32 {
	c := v.code
	return uint32(c[4*i]) | uint32(c[4*i+1])<<8 | uint32(c[4*i+2])<<16 | uint32(c[4*i+3])<<24
}

// validate checks the whole module after its header has been read, and records the local sizes of m's entry points.
func validate(code []byte, m *Module) error {
	total := len(code) / 4
	v := &validator{code: code, total: total, bound: m.Bound, intBits: map[uint32]uint32{}, localSize: map[uint32][3]uint32{}}
	if w := v.word(4); w != 0 {
		return bad("the schema word is %d; it is reserved and must be 0", w)
	}
	v.ids = make([]idInfo, m.Bound)
	v.fwdAny = make([]uint64, (m.Bound+63)/64)
	for i := headerWords; i < total; {
		w := v.word(i)
		op, cnt := w&0xffff, int(w>>16)
		if cnt == 0 {
			return bad("an instruction at word %d has word count 0", i)
		}
		if i+cnt > total {
			return bad("the instruction at word %d needs %d words and %d remain (truncated module)", i, cnt, total-i)
		}
		if err := v.instruction(i, op, cnt); err != nil {
			return err
		}
		i += cnt
	}
	if v.inFunc {
		return bad("the module ends inside a function (no OpFunctionEnd)")
	}
	if !v.haveModel {
		return bad("the module has no OpMemoryModel")
	}
	for w, bits := range v.fwdAny {
		for bits != 0 {
			low := bits & -bits
			bits &^= low
			id := uint32(w*64 + trailing(low))
			if v.ids[id].op == 0 {
				return bad("id %d is used but the module never defines it", id)
			}
		}
	}
	for _, u := range v.fwd {
		if err := v.kindOK(int(u.word), u.id, u.want); err != nil {
			return err
		}
	}
	for id := range v.localSize {
		if v.ids[id].op != opFunction {
			return bad("an OpExecutionMode names id %d, which is not a function the module defines", id)
		}
	}
	m.localSizes = v.localSize
	return nil
}

func trailing(low uint64) int {
	n := 0
	for low > 1 {
		low >>= 1
		n++
	}
	return n
}

func (v *validator) kindOK(at int, id uint32, want uint8) error {
	info := v.ids[id]
	switch want {
	case wantType:
		if !info.typ {
			return bad("the instruction at word %d needs id %d to be a type, but opcode %d defines it", at, id, info.op)
		}
	case wantLabel:
		if info.op != opLabel {
			return bad("the instruction at word %d names id %d as a block, but opcode %d defines it", at, id, info.op)
		}
	case wantFunction:
		if info.op != opFunction {
			return bad("the instruction at word %d needs id %d to be a function, but opcode %d defines it", at, id, info.op)
		}
	}
	return nil
}

func (v *validator) define(i int, id uint32, op uint32, typ bool, ty uint32) error {
	if id == 0 || id >= v.bound {
		return bad("the instruction at word %d defines id %d, outside 1..%d (the module's id bound)", i, id, v.bound-1)
	}
	if v.ids[id].op != 0 {
		return bad("the instruction at word %d defines id %d, which the instruction at word %d already defined", i, id, v.ids[id].line)
	}
	v.ids[id] = idInfo{op: opFold(op), typ: typ, ty: ty, line: int32(i)}
	return nil
}

// ref checks one id operand: inside the bound, and either already defined (then of the wanted kind) or recorded as a forward reference.
func (v *validator) ref(at int, id uint32, want uint8) error {
	if id == 0 || id >= v.bound {
		return bad("the instruction at word %d uses id %d, outside 1..%d (the module's id bound)", at, id, v.bound-1)
	}
	if v.ids[id].op != 0 {
		return v.kindOK(at, id, want)
	}
	if want == wantAny {
		v.fwdAny[id/64] |= 1 << (id % 64)
		return nil
	}
	if len(v.fwd) >= maxForwardRefs {
		return bad("the module has more than %d forward references", maxForwardRefs)
	}
	v.fwd = append(v.fwd, use{id: id, want: want, word: int32(at)})
	v.fwdAny[id/64] |= 1 << (id % 64)
	return nil
}

// instruction decodes one instruction at word i with count cnt.
func (v *validator) instruction(i int, op uint32, cnt int) error {
	d, ok := lookup(op)
	if !ok {
		return bad("the instruction at word %d has opcode %d, which the SPIR-V grammar does not define", i, op)
	}
	if err := v.layout(i, op); err != nil {
		return err
	}
	c := cursor{v: v, i: i + 1, end: i + cnt, op: op, at: i}
	for k, o := range d.ops {
		switch o.quant {
		case qOne:
			if c.i >= c.end {
				return bad("the instruction at word %d (opcode %d) ends before operand %d", i, op, k+1)
			}
			if err := v.operand(&c, o); err != nil {
				return err
			}
		case qOpt:
			if c.i < c.end {
				if err := v.operand(&c, o); err != nil {
					return err
				}
			}
		case qMany:
			for c.i < c.end {
				if err := v.operand(&c, o); err != nil {
					return err
				}
			}
		}
	}
	if c.i != c.end {
		return bad("the instruction at word %d (opcode %d) has %d words, %d more than its operands use", i, op, cnt, c.end-c.i)
	}
	if c.haveID {
		if err := v.define(i, c.resultID, op, d.typ, c.resultType); err != nil {
			return err
		}
		if op == opTypeInt {
			v.intBits[c.resultID] = v.word(i + 2)
		}
	}
	return v.special(i, op, cnt)
}

// cursor is the read position inside one instruction.
type cursor struct {
	v          *validator
	i, end, at int // next word, one past the last, the instruction's first word
	op         uint32
	resultType uint32
	resultID   uint32
	haveID     bool
}

func (v *validator) operand(c *cursor, o operand) error {
	i := c.i
	switch o.kind {
	case kIdResultType:
		c.resultType = v.word(i)
		c.i++
		return v.ref(c.at, c.resultType, wantType)
	case kIdResult:
		c.resultID, c.haveID = v.word(i), true
		c.i++
	case kIdRef, kIdScope, kIdMemorySemantics:
		c.i++
		return v.ref(c.at, v.word(i), wantAny)
	case kLiteralInteger, kLiteralFloat, kLiteralExtInstInteger:
		c.i++
	case kLiteralString:
		return v.str(c)
	case kLiteralContextDependentNumber:
		// The width comes from the result type: take what is left of the instruction (the driver refuses a width it cannot use).
		c.i = c.end
	case kLiteralSpecConstantOpInteger:
		inner := v.word(i)
		c.i++
		d, ok := lookup(inner)
		if !ok || len(d.ops) < 2 {
			return bad("the OpSpecConstantOp at word %d names opcode %d, which is not an operation with a result", c.at, inner)
		}
		for _, io := range d.ops[2:] {
			if io.kind != kIdRef && io.kind != kLiteralInteger {
				return bad("the OpSpecConstantOp at word %d names opcode %d, whose operands it cannot take", c.at, inner)
			}
			for c.i < c.end || io.quant == qOne {
				if c.i >= c.end {
					return bad("the OpSpecConstantOp at word %d ends before the operands of opcode %d", c.at, inner)
				}
				if io.kind == kIdRef {
					if err := v.ref(c.at, v.word(c.i), wantAny); err != nil {
						return err
					}
				}
				c.i++
				if io.quant != qMany {
					break
				}
			}
		}
	case kPairLiteralIntegerIdRef:
		width := 1
		if c.op == opSwitch {
			// OpSwitch literals are as wide as the selector's integer type.
			if sel := v.word(c.at + 1); sel < v.bound {
				if w, ok := v.intBits[v.ids[sel].ty]; ok && w > 32 {
					width = 2
				}
			}
		}
		if c.i+width+1 > c.end {
			return bad("the instruction at word %d ends inside a (literal, label) pair", c.at)
		}
		c.i += width + 1
		return v.ref(c.at, v.word(c.i-1), wantLabel)
	case kPairIdRefLiteralInteger:
		if c.i+2 > c.end {
			return bad("the instruction at word %d ends inside an (id, literal) pair", c.at)
		}
		c.i += 2
		return v.ref(c.at, v.word(c.i-2), wantAny)
	case kPairIdRefIdRef:
		if c.i+2 > c.end {
			return bad("the instruction at word %d ends inside an (id, id) pair", c.at)
		}
		c.i += 2
		if err := v.ref(c.at, v.word(c.i-2), wantAny); err != nil {
			return err
		}
		if c.op == opPhi {
			return v.ref(c.at, v.word(c.i-1), wantLabel)
		}
		return v.ref(c.at, v.word(c.i-1), wantAny)
	case kEnum:
		val := v.word(i)
		c.i++
		e := &enums[o.enum]
		if !e.bit {
			ev, ok := e.find(val)
			if !ok {
				return bad("the instruction at word %d (opcode %d) has operand value %d, which is not a defined enumerant", c.at, c.op, val)
			}
			return v.params(c, ev.params)
		}
		// A mask: every set bit must be an enumerant, and the parameters follow in bit order.
		for rem := val; rem != 0; {
			bit := rem & -rem
			rem &^= bit
			ev, ok := e.find(bit)
			if !ok {
				return bad("the instruction at word %d (opcode %d) sets mask bit %#x, which is not a defined enumerant", c.at, c.op, bit)
			}
			if err := v.params(c, ev.params); err != nil {
				return err
			}
		}
	}
	return nil
}

func (v *validator) params(c *cursor, ps []operand) error {
	for _, p := range ps {
		if c.i >= c.end {
			return bad("the instruction at word %d (opcode %d) ends before an enumerant's parameters", c.at, c.op)
		}
		if err := v.operand(c, p); err != nil {
			return err
		}
	}
	return nil
}

// str reads a nul-terminated UTF-8 literal that fills whole words, the last of which holds the terminator.
func (v *validator) str(c *cursor) error {
	b := v.code[4*c.i : 4*c.end]
	for n, ch := range b {
		if ch != 0 {
			continue
		}
		words := n/4 + 1
		for _, p := range b[n : 4*words] {
			if p != 0 {
				return bad("the string literal at word %d has a non-zero byte after its terminator", c.i)
			}
		}
		if !utf8.Valid(b[:n]) {
			return bad("the string literal at word %d is not valid UTF-8", c.i)
		}
		c.i += words
		return nil
	}
	return bad("the string literal at word %d has no terminating nul inside its instruction", c.i)
}

// layout checks where an instruction may appear (logical layout, SPIR-V 1.6 2.4).
func (v *validator) layout(i int, op uint32) error {
	if v.inFunc {
		switch op {
		case opFunctionEnd:
			if v.inBlock {
				return bad("OpFunctionEnd at word %d follows a block with no terminator", i)
			}
			v.inFunc = false
			return nil
		case opFunction:
			return bad("OpFunction at word %d begins inside another function", i)
		case opFunctionParameter:
			if v.blockSeen {
				return bad("OpFunctionParameter at word %d follows the function's first block", i)
			}
			return nil
		case opLabel:
			if v.inBlock {
				return bad("OpLabel at word %d begins a block inside an unfinished block", i)
			}
			v.inBlock, v.blockSeen = true, true
			return nil
		case opLine, opNoLine, opNop:
			return nil
		}
		if !v.inBlock {
			return bad("the instruction at word %d (opcode %d) is inside a function but outside a block", i, op)
		}
		if v.afterMrg && op != opBranch && op != opBranchConditional && op != opSwitch {
			return bad("the instruction at word %d (opcode %d) follows a merge instruction, which must be followed by a branch", i, op)
		}
		v.afterMrg = op == opSelectionMerge || op == opLoopMerge
		if isTerminator(op) {
			v.inBlock = false
		}
		return nil
	}
	switch op {
	case opFunction:
		v.section = secFunctions
		v.inFunc, v.inBlock, v.blockSeen, v.afterMrg = true, false, false, false
		return nil
	case opFunctionEnd, opFunctionParameter, opLabel:
		return bad("the instruction at word %d (opcode %d) is outside a function", i, op)
	}
	s := sectionOf(op)
	if s == 0 {
		return nil
	}
	if s < v.section {
		return bad("the instruction at word %d (opcode %d) is out of order: the module's logical layout places it before the instructions that precede it", i, op)
	}
	if s == secMemoryModel {
		if v.haveModel {
			return bad("OpMemoryModel at word %d repeats the module's memory model", i)
		}
		v.haveModel = true
	}
	v.section = s
	return nil
}

// special applies the rules that need operand values.
func (v *validator) special(i int, op uint32, cnt int) error {
	switch op {
	case opEntryPoint:
		name, _ := strAt(v.code, i+3, i+cnt)
		id := v.word(i + 2)
		if err := v.ref(i, id, wantFunction); err != nil {
			return err
		}
		v.entries = append(v.entries, entryRef{id: id, name: name})
	case opExecutionMode:
		if v.word(i+2) == 17 { // LocalSize x y z
			v.localSize[v.word(i+1)] = [3]uint32{v.word(i + 3), v.word(i + 4), v.word(i + 5)}
		}
	case opFunctionCall:
		return v.ref(i, v.word(i+3), wantFunction)
	case opBranch:
		return v.ref(i, v.word(i+1), wantLabel)
	case opBranchConditional:
		if err := v.ref(i, v.word(i+2), wantLabel); err != nil {
			return err
		}
		return v.ref(i, v.word(i+3), wantLabel)
	case opSelectionMerge:
		return v.ref(i, v.word(i+1), wantLabel)
	case opLoopMerge:
		if err := v.ref(i, v.word(i+1), wantLabel); err != nil {
			return err
		}
		return v.ref(i, v.word(i+2), wantLabel)
	case opSwitch:
		return v.ref(i, v.word(i+2), wantLabel)
	}
	return nil
}

func strAt(code []byte, from, to int) (string, bool) {
	b := code[4*from : 4*to]
	for i, c := range b {
		if c == 0 {
			return string(b[:i]), true
		}
	}
	return "", false
}
