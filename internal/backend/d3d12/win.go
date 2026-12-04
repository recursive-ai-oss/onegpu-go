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

	user32            = syscall.NewLazyDLL("user32.dll")
	procIsWindow      = user32.NewProc("IsWindow")
	procIsIconic      = user32.NewProc("IsIconic")
	procGetClientRect = user32.NewProc("GetClientRect")
)

// isWindow reports whether h names an existing window.
func isWindow(h uintptr) bool {
	r, _, _ := procIsWindow.Call(h)
	return r != 0
}

// isIconic reports whether the window is minimized.
func isIconic(h uintptr) bool {
	r, _, _ := procIsIconic.Call(h)
	return r != 0
}

// clientSize is the size of the window's client area in pixels; ok is false when the window gives none.
func clientSize(h uintptr) (w, ht uint32, ok bool) {
	m := newMem(16)
	defer m.free()
	r, _, _ := procGetClientRect.Call(h, m.addr(0))
	if r == 0 {
		return 0, 0, false
	}
	l, t, rr, b := int32(m.rd32(0)), int32(m.rd32(4)), int32(m.rd32(8)), int32(m.rd32(12))
	if rr < l || b < t {
		return 0, 0, false
	}
	return uint32(rr - l), uint32(b - t), true
}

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
