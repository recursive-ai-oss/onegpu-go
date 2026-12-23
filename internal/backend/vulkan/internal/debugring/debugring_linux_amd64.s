//go:build !android

#include "textflag.h"

// C ABI: VkBool32 cb(severity, types, const CallbackData *d, void *user).
// Appends severity, the first named object's handle (objectCount at offset 80,
// pObjects at 88, handle at offset 24 of each object) and pMessage (offset 40)
// to the ring. Slot: seq 0, severity 8, length 12, object 16, text 24.
TEXT callback<>(SB),NOSPLIT|NOFRAME,$0
	MOVQ $1, AX
	LOCK
	XADDQ AX, ·head(SB)
	MOVQ AX, R9
	ANDQ $1023, R9
	SHLQ $10, R9
	LEAQ ·ring(SB), R8
	ADDQ R9, R8
	MOVL DI, 8(R8)
	MOVQ $0, 16(R8)
	MOVL 80(DX), R10
	TESTL R10, R10
	JZ dbgnoobj
	MOVQ 88(DX), R10
	TESTQ R10, R10
	JZ dbgnoobj
	MOVQ 24(R10), R10
	MOVQ R10, 16(R8)
dbgnoobj:
	MOVQ 40(DX), SI
	XORQ CX, CX
	TESTQ SI, SI
	JZ dbgdone
dbgloop:
	CMPQ CX, $1000
	JAE dbgdone
	MOVBLZX 0(SI)(CX*1), R10
	TESTL R10, R10
	JZ dbgdone
	MOVB R10, 24(R8)(CX*1)
	INCQ CX
	JMP dbgloop
dbgdone:
	MOVL CX, 12(R8)
	INCQ AX
	MOVQ AX, 0(R8)
	XORL AX, AX
	RET

TEXT ·callbackAddr(SB),NOSPLIT,$0-8
	LEAQ callback<>(SB), AX
	MOVQ AX, ret+0(FP)
	RET
