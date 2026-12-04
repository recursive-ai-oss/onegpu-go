// Package x11 opens X11 connections and plain windows through the system's libX11, for programs and tests that
// need a window to present to and have no window system library of their own (a window toolkit normally owns the
// display and the windows, and gives onegpu their handles).
//
// It exists only on linux/amd64 and linux/arm64; elsewhere every function returns [ErrUnsupported].
package x11
