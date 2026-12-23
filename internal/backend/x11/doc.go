// Package x11 is test support: it opens X11 connections and plain windows through the system's libX11, for programs and tests that
// need a window to present to and have no window system library of their own (a window toolkit normally owns the
// display and the windows, and gives onegpu their handles).
//
// Opening the first display installs a process-wide Xlib error handler that ignores X protocol errors (Xlib's default
// handler ends the process, and drivers presenting to a window that was destroyed provoke such errors). A program whose
// window toolkit installs its own handler should not use this package.
//
// It exists only on linux/amd64 and linux/arm64 (not Android); elsewhere every function returns [ErrNoX11].
package x11
