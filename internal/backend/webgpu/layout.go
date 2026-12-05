//go:build js && wasm

package webgpu

import (
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

// bglEntry is one resource of a bind group layout.
type bglEntry struct {
	binding uint32
	kind    driver.BindingKind
	dynamic bool
	tex     texInfo
	push    bool
	vis     int
}

// bgl is a GPUBindGroupLayout and the entries it was made from.
type bgl struct {
	js      js.Value
	key     string
	entries []bglEntry
	push    int // index of the push entry in entries, -1 for none
}
