#include "textflag.h"

// F15: runtime.cgocall runs this on the system stack, 16-byte aligned, with the frame address in the first argument register.
// C ABI: void tramp(ffiFrame *f)
// Frame offsets: fn 0, nstack 8, ret 16, fret 24, ints 32, flts 96, stack 160.
TEXT ffiTramp<>(SB),NOSPLIT|NOFRAME,$0
	STP.W (R29, R30), -32(RSP)
	MOVD RSP, R29
	MOVD R19, 16(RSP)
	MOVD R0, R19
	MOVD 8(R19), R1
	ADD $1, R1, R2
	AND $-2, R2
	LSL $3, R2
	MOVD RSP, R3
	SUB R2, R3, R3
	MOVD R3, RSP
	ADD $160, R19, R5
	MOVD $0, R4
copy:
	CMP R1, R4
	BGE copied
	MOVD (R5)(R4<<3), R6
	MOVD R6, (R3)(R4<<3)
	ADD $1, R4
	B copy
copied:
	FMOVD 96(R19), F0
	FMOVD 104(R19), F1
	FMOVD 112(R19), F2
	FMOVD 120(R19), F3
	FMOVD 128(R19), F4
	FMOVD 136(R19), F5
	FMOVD 144(R19), F6
	FMOVD 152(R19), F7
	MOVD 32(R19), R0
	MOVD 40(R19), R1
	MOVD 48(R19), R2
	MOVD 56(R19), R3
	MOVD 64(R19), R4
	MOVD 72(R19), R5
	MOVD 80(R19), R6
	MOVD 88(R19), R7
	MOVD 0(R19), R16
	BL (R16)
	MOVD R0, 16(R19)
	FMOVD F0, 24(R19)
	MOVD R29, RSP
	MOVD 16(RSP), R19
	LDP.P 32(RSP), (R29, R30)
	RET

// C ABI: VkBool32 cb(severity, types, const CallbackData *d, void *user)
// Slot: seq 0, severity 8, length 12, object 16, text 24 (see the amd64 file).
TEXT ffiDebug<>(SB),NOSPLIT|NOFRAME,$0
	MOVD $·ffiDbgHead(SB), R9
retry:
	LDAXR (R9), R10
	ADD $1, R10, R11
	STLXR R11, (R9), R12
	CBNZ R12, retry
	MOVD $·ffiDbgRing(SB), R13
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

TEXT ffiDlopenThunk<>(SB),NOSPLIT|NOFRAME,$0
	B libc_dlopen(SB)
TEXT ffiDlsymThunk<>(SB),NOSPLIT|NOFRAME,$0
	B libc_dlsym(SB)
TEXT ffiDlerrorThunk<>(SB),NOSPLIT|NOFRAME,$0
	B libc_dlerror(SB)

TEXT ·ffiTrampAddr(SB),NOSPLIT,$0-8
	MOVD $ffiTramp<>(SB), R0
	MOVD R0, ret+0(FP)
	RET
TEXT ·ffiDlopenAddr(SB),NOSPLIT,$0-8
	MOVD $ffiDlopenThunk<>(SB), R0
	MOVD R0, ret+0(FP)
	RET
TEXT ·ffiDlsymAddr(SB),NOSPLIT,$0-8
	MOVD $ffiDlsymThunk<>(SB), R0
	MOVD R0, ret+0(FP)
	RET
TEXT ·ffiDlerrorAddr(SB),NOSPLIT,$0-8
	MOVD $ffiDlerrorThunk<>(SB), R0
	MOVD R0, ret+0(FP)
	RET
TEXT ·ffiDebugAddr(SB),NOSPLIT,$0-8
	MOVD $ffiDebug<>(SB), R0
	MOVD R0, ret+0(FP)
	RET
