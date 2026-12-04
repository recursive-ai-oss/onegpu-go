//go:build windows && amd64

package d3d12

import (
	"os"
	"strings"
	"syscall"
)

var (
	kernel32         = syscall.NewLazyDLL("kernel32.dll")
	procCreateEventW = kernel32.NewProc("CreateEventW")
	procWaitObject   = kernel32.NewProc("WaitForSingleObject")
	procCloseHandle  = kernel32.NewProc("CloseHandle")
)

const waitObject0 = 0

// newEvent creates an auto-reset event for a fence wait.
func newEvent() (uintptr, error) {
	h, _, err := procCreateEventW.Call(0, 0, 0, 0)
	if h == 0 {
		return 0, err
	}
	return h, nil
}

func closeHandle(h uintptr) { procCloseHandle.Call(h) }

// waitEvent waits up to ms milliseconds for the event and reports whether it was signalled.
func waitEvent(h uintptr, ms uint32) bool {
	r, _, _ := procWaitObject.Call(h, uintptr(ms))
	return r == waitObject0
}

func envFlag(name string) bool {
	v := strings.TrimSpace(os.Getenv(name))
	return v == "1" || v == "true" || v == "TRUE" || v == "True"
}

// utf16z returns the NUL-terminated UTF-16 form of s in pinned memory; the caller frees it.
func utf16z(s string) *mem {
	u, _ := syscall.UTF16FromString(s)
	m := newMem(2 * len(u))
	b := m.bytes()
	for i, c := range u {
		b[2*i], b[2*i+1] = byte(c), byte(c>>8)
	}
	return m
}
