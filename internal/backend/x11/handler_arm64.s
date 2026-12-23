//go:build linux && !android && arm64

#include "textflag.h"

// noopHandler is an XErrorHandler (int (*)(Display *, XErrorEvent *)) that returns 0. It runs on the C stack of the
// thread that reads the error, touches no Go state and uses no stack.
TEXT ·noopHandler(SB), NOSPLIT|NOFRAME, $0-0
	MOVD $0, R0
	RET

// func handlerAddr() uintptr
TEXT ·handlerAddr(SB), NOSPLIT, $0-8
	MOVD $·noopHandler(SB), R0
	MOVD R0, ret+0(FP)
	RET
