//go:build darwin && !ios && arm64

package metal

import (
	"errors"

	"recursiveai.org/go/onegpu/internal/backend/metal/internal/objc"
)

var sLayer = objc.NewSel("layer")

// NewLayer makes a CAMetalLayer that belongs to no window, of the given size in pixels, and returns its address for
// onegpu.SurfaceFromMetalLayer. A swapchain on it acquires drawables and presents them without anything being shown, which
// is what a headless program and the tests need; a program with a window passes the layer of its view instead. The caller
// owns one reference and gives it back with [ReleaseLayer] after closing the swapchains made on the layer.
func NewLayer(width, height uint32) (uintptr, error) {
	if err := objc.Load(); err != nil {
		return 0, err
	}
	if !objc.QuartzAvailable() {
		return 0, errors.New("metal: QuartzCore is not available")
	}
	var layer objc.ID
	objc.Pool(func() {
		layer = objc.Retain(objc.Msg(objc.Class("CAMetalLayer"), sLayer))
		if layer != 0 {
			objc.MsgD(layer, sSetDrawableSz, nil, float64(width), float64(height))
		}
	})
	if layer == 0 {
		return 0, errors.New("metal: cannot make a CAMetalLayer")
	}
	return layer, nil
}

// ResizeLayer sets the drawable size of a layer from [NewLayer], as a window system does when its view changes size.
func ResizeLayer(layer uintptr, width, height uint32) {
	if layer == 0 {
		return
	}
	objc.Pool(func() { objc.MsgD(layer, sSetDrawableSz, nil, float64(width), float64(height)) })
}

// ReleaseLayer gives back the reference [NewLayer] returned.
func ReleaseLayer(layer uintptr) { objc.Release(layer) }
