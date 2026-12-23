//go:build !android

#include "textflag.h"

// C ABI: VkBool32 cb(severity, types, const CallbackData *d, void *user)
// Slot: seq 0, severity 8, length 12, object 16, text 24 (see the amd64 file).
TEXT callback<>(SB),NOSPLIT|NOFRAME,$0
	MOVD $·head(SB), R9
retry:
	LDAXR (R9), R10
	ADD $1, R10, R11
	STLXR R11, (R9), R12
	CBNZ R12, retry
	MOVD $·ring(SB), R13
	AND $1023, R10, R14
	LSL $10, R14
	ADD R14, R13
	MOVW R0, 8(R13)
	MOVD $0, R7
	MOVWU 80(R2), R8
	CBZ R8, dbgnoobj
	MOVD 88(R2), R8
	CBZ R8, dbgnoobj
	MOVD 24(R8), R7
dbgnoobj:
	MOVD R7, 16(R13)
	MOVD 40(R2), R3
	MOVD $0, R4
	CBZ R3, dbgdone
	ADD $24, R13, R6
dbgloop:
	CMP $1000, R4
	BHS dbgdone
	MOVBU (R3)(R4), R5
	CBZ R5, dbgdone
	MOVB R5, (R6)(R4)
	ADD $1, R4
	B dbgloop
dbgdone:
	MOVW R4, 12(R13)
	ADD $1, R10, R10
	STLR R10, (R13)
	MOVD $0, R0
	RET

TEXT ·callbackAddr(SB),NOSPLIT,$0-8
	MOVD $callback<>(SB), R0
	MOVD R0, ret+0(FP)
	RET
