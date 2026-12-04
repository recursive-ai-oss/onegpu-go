//go:build !(linux && (amd64 || arm64))

package x11

import "errors"

// ErrUnsupported is returned on platforms without libX11 support.
var ErrUnsupported = errors.New("x11: not supported on this platform")

// Display is an X11 connection.
type Display struct{}

// Open always fails on this platform.
func Open(name string) (*Display, error) { return nil, ErrUnsupported }

// Handle returns 0.
func (d *Display) Handle() uintptr { return 0 }

// CreateWindow always fails on this platform.
func (d *Display) CreateWindow(width, height uint32) (uint64, error) { return 0, ErrUnsupported }

// Resize always fails on this platform.
func (d *Display) Resize(window uint64, width, height uint32) error { return ErrUnsupported }

// Destroy always fails on this platform.
func (d *Display) Destroy(window uint64) error { return ErrUnsupported }

// Close does nothing.
func (d *Display) Close() error { return nil }
