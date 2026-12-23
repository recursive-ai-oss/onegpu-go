//go:build (linux && !android && (amd64 || arm64)) || windows

// Package debugring receives the messages of the Vulkan debug-utils messenger.
// Vulkan calls the messenger from C, on whatever thread is in the driver, so the
// callback cannot be an ordinary Go function: on Linux it is written in assembly
// and appends to a fixed ring that Go drains, and on Windows it is made by the
// standard library.
package debugring
