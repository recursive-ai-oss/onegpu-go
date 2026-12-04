#include "textflag.h"

// Runtime hooks. The runtime reads these variables to find the functions it
// calls for thread creation and startup when it believes C owns the threads.
DATA _cgo_init+0(SB)/8, $ffiInit<>(SB)
GLOBL _cgo_init(SB), NOPTR, $8
DATA _cgo_thread_start+0(SB)/8, $ffiThreadStart<>(SB)
GLOBL _cgo_thread_start(SB), NOPTR, $8
DATA _cgo_notify_runtime_init_done+0(SB)/8, $ffiNop<>(SB)
GLOBL _cgo_notify_runtime_init_done(SB), NOPTR, $8
DATA runtime·_cgo_setenv+0(SB)/8, $ffiSetenv<>(SB)
GLOBL runtime·_cgo_setenv(SB), NOPTR, $8
DATA runtime·_cgo_unsetenv+0(SB)/8, $ffiUnsetenv<>(SB)
GLOBL runtime·_cgo_unsetenv(SB), NOPTR, $8
GLOBL ffiKeyCreated<>(SB), NOPTR, $8
DATA _cgo_pthread_key_created+0(SB)/8, $ffiKeyCreated<>(SB)
GLOBL _cgo_pthread_key_created(SB), NOPTR, $8

// The runtime's function that installs g in thread-local storage, handed to
// ffiInit at startup.
GLOBL ffiSetg<>(SB), NOPTR, $8

// C ABI: void init(G *g0, void (*setg)(void*), void *, void *)
TEXT ffiInit<>(SB),NOSPLIT|NOFRAME,$0
	MOVQ SI, ffiSetg<>(SB)
	RET

TEXT ffiNop<>(SB),NOSPLIT|NOFRAME,$0
	RET

// C ABI: void setenv(char *kv[2]) keeps the C environment in step with os.Setenv.
TEXT ffiSetenv<>(SB),NOSPLIT|NOFRAME,$0
	PUSHQ BP
	MOVQ SP, BP
	MOVQ 8(DI), SI
	MOVQ 0(DI), DI
	MOVQ $1, DX
	CALL libc_setenv(SB)
	POPQ BP
	RET

TEXT ffiUnsetenv<>(SB),NOSPLIT|NOFRAME,$0
	PUSHQ BP
	MOVQ SP, BP
	MOVQ 0(DI), DI
	CALL libc_unsetenv(SB)
	POPQ BP
	RET

// C ABI: void threadStart(struct { G *g; void *tls; void (*fn)(void); } *ts)
// Starts a C-library thread that runs fn (the runtime's thread entry) with g
// installed. g.stack.hi carries the stack size; the runtime derives the low
// bound from the live stack pointer.
TEXT ffiThreadStart<>(SB),NOSPLIT|NOFRAME,$0
	PUSHQ BP
	MOVQ SP, BP
	PUSHQ BX
	PUSHQ R12
	SUBQ $128, SP
	MOVQ DI, R12
	MOVQ $24, DI
	CALL libc_malloc(SB)
	MOVQ AX, BX
	MOVQ 0(R12), CX
	MOVQ CX, 0(BX)
	MOVQ 8(R12), CX
	MOVQ CX, 8(BX)
	MOVQ 16(R12), CX
	MOVQ CX, 16(BX)
	LEAQ 0(SP), DI
	CALL libc_pthread_attr_init(SB)
	LEAQ 0(SP), DI
	LEAQ 64(SP), SI
	CALL libc_pthread_attr_getstacksize(SB)
	MOVQ 64(SP), CX
	MOVQ 0(BX), DX
	MOVQ CX, 8(DX)
	LEAQ 72(SP), DI
	LEAQ 0(SP), SI
	LEAQ ffiThreadEntry<>(SB), DX
	MOVQ BX, CX
	CALL libc_pthread_create(SB)
	ADDQ $128, SP
	POPQ R12
	POPQ BX
	POPQ BP
	RET

// C ABI: void *threadEntry(void *ts)
TEXT ffiThreadEntry<>(SB),NOSPLIT|NOFRAME,$0
	PUSHQ BP
	MOVQ SP, BP
	PUSHQ BX
	PUSHQ R12
	PUSHQ R13
	PUSHQ R14
	PUSHQ R15
	SUBQ $8, SP
	MOVQ DI, BX
	MOVQ 0(BX), R12
	MOVQ 16(BX), R13
	MOVQ BX, DI
	CALL libc_free(SB)
	MOVQ R12, DI
	MOVQ ffiSetg<>(SB), AX
	CALL AX
	CALL R13
	ADDQ $8, SP
	POPQ R15
	POPQ R14
	POPQ R13
	POPQ R12
	POPQ BX
	POPQ BP
	XORL AX, AX
	RET

// C ABI: void tramp(ffiFrame *f)
// Frame offsets: fn 0, nstack 8, ret 16, fret 24, ints 32, flts 96, stack 160.
TEXT ffiTramp<>(SB),NOSPLIT|NOFRAME,$0
	PUSHQ BP
	MOVQ SP, BP
	PUSHQ BX
	SUBQ $8, SP
	MOVQ DI, BX
	MOVQ 8(BX), CX
	MOVQ CX, AX
	ADDQ $1, AX
	ANDQ $~1, AX
	SHLQ $3, AX
	SUBQ AX, SP
	XORQ R8, R8
copy:
	CMPQ R8, CX
	JGE copied
	MOVQ 160(BX)(R8*8), AX
	MOVQ AX, 0(SP)(R8*8)
	INCQ R8
	JMP copy
copied:
	MOVSD 96(BX), X0
	MOVSD 104(BX), X1
	MOVSD 112(BX), X2
	MOVSD 120(BX), X3
	MOVSD 128(BX), X4
	MOVSD 136(BX), X5
	MOVSD 144(BX), X6
	MOVSD 152(BX), X7
	MOVQ 32(BX), DI
	MOVQ 40(BX), SI
	MOVQ 48(BX), DX
	MOVQ 56(BX), CX
	MOVQ 64(BX), R8
	MOVQ 72(BX), R9
	MOVQ 0(BX), R10
	MOVL $8, AX
	CALL R10
	MOVQ AX, 16(BX)
	MOVSD X0, 24(BX)
	LEAQ -8(BP), SP
	POPQ BX
	POPQ BP
	RET

// C ABI: VkBool32 cb(severity, types, const CallbackData *d, void *user).
// Appends severity, the first named object's handle (objectCount at offset 80,
// pObjects at 88, handle at offset 24 of each object) and pMessage (offset 40)
// to the ring. Slot: seq 0, severity 8, length 12, object 16, text 24.
TEXT ffiDebug<>(SB),NOSPLIT|NOFRAME,$0
	MOVQ $1, AX
	LOCK
	XADDQ AX, ·ffiDbgHead(SB)
	MOVQ AX, R9
	ANDQ $1023, R9
	SHLQ $10, R9
	LEAQ ·ffiDbgRing(SB), R8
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

TEXT ffiDlopenThunk<>(SB),NOSPLIT|NOFRAME,$0
	JMP libc_dlopen(SB)
TEXT ffiDlsymThunk<>(SB),NOSPLIT|NOFRAME,$0
	JMP libc_dlsym(SB)
TEXT ffiDlerrorThunk<>(SB),NOSPLIT|NOFRAME,$0
	JMP libc_dlerror(SB)

TEXT ·ffiTrampAddr(SB),NOSPLIT,$0-8
	LEAQ ffiTramp<>(SB), AX
	MOVQ AX, ret+0(FP)
	RET
TEXT ·ffiDlopenAddr(SB),NOSPLIT,$0-8
	LEAQ ffiDlopenThunk<>(SB), AX
	MOVQ AX, ret+0(FP)
	RET
TEXT ·ffiDlsymAddr(SB),NOSPLIT,$0-8
	LEAQ ffiDlsymThunk<>(SB), AX
	MOVQ AX, ret+0(FP)
	RET
TEXT ·ffiDlerrorAddr(SB),NOSPLIT,$0-8
	LEAQ ffiDlerrorThunk<>(SB), AX
	MOVQ AX, ret+0(FP)
	RET
TEXT ·ffiDebugAddr(SB),NOSPLIT,$0-8
	LEAQ ffiDebug<>(SB), AX
	MOVQ AX, ret+0(FP)
	RET
