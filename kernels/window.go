package kernels

// AutoPad is how the padding of a sliding window is chosen, as in ONNX auto_pad.
type AutoPad uint8

// The padding rules.
const (
	PadExplicit  AutoPad = iota // use the explicit pads (the default)
	PadValid                    // no padding
	PadSameUpper                // output extent ceil(size/stride); an odd element of padding goes at the end
	PadSameLower                // the same with the odd element at the beginning
)

// String returns the rule's name.
func (p AutoPad) String() string {
	switch p {
	case PadExplicit:
		return "explicit"
	case PadValid:
		return "valid"
	case PadSameUpper:
		return "same-upper"
	case PadSameLower:
		return "same-lower"
	}
	return "AutoPad(invalid)"
}

// Largest window a convolution or pooling problem may have: a shader visits every tap of a window for every output, so the
// bounds keep one output's work, and the padding a "same" rule derives from the kernel, finite.
const (
	maxWindowAxis = 1 << 16 // dilated kernel extent along one axis
	maxWindowTaps = 1 << 22 // kernel height x kernel width
)

// windowTooLarge reports whether a kernel and dilation pair exceeds the window bounds.
func windowTooLarge(kernelH, kernelW, dilationH, dilationW int) bool {
	ext := func(k, d int) int64 { return int64(d)*(int64(k)-1) + 1 }
	return ext(kernelH, dilationH) > maxWindowAxis || ext(kernelW, dilationW) > maxWindowAxis || int64(kernelH)*int64(kernelW) > maxWindowTaps
}

const windowTooLargeMsg = "the window is over 65536 elements along an axis (dilation included) or over 4194304 taps"

// autoPads returns the padding a rule derives for one axis; explicit padding is the caller's own.
func autoPads(rule AutoPad, size, kernel, stride, dilation, explicitBegin, explicitEnd int) (begin, end int) {
	switch rule {
	case PadValid:
		return 0, 0
	case PadSameUpper, PadSameLower:
		out := (int64(size) + int64(stride) - 1) / int64(stride)
		total := max(0, (out-1)*int64(stride)+(int64(kernel)-1)*int64(dilation)+1-int64(size))
		small := total / 2
		if rule == PadSameUpper {
			return int(small), int(total - small)
		}
		return int(total - small), int(small)
	}
	return explicitBegin, explicitEnd
}

// windowExtent is floor((size + begin + end - dilation (kernel - 1) - 1) / stride) + 1, or the ceiling when ceil is set
// (where the last window must still start inside the input or its leading padding); 0 when the window does not fit.
func windowExtent(size, kernel, stride, dilation, begin, end int, ceil bool) int {
	span := int64(size) + int64(begin) + int64(end) - int64(dilation)*(int64(kernel)-1) - 1
	if span < 0 {
		return 0
	}
	st := int64(stride)
	out := span/st + 1
	if ceil {
		out = (span+st-1)/st + 1
		if (out-1)*st >= int64(size)+int64(begin) {
			out--
		}
	}
	if out < 0 || out > 1<<31-1 {
		return 0
	}
	return int(out)
}

// Window is the geometry of a sliding window along one axis, as convolution and pooling use it. Stride and Dilation
// must be at least 1 (otherwise the extent is 0).
type Window struct {
	Size, Kernel     int // input extent and kernel extent
	Stride, Dilation int
	PadBegin, PadEnd int  // explicit padding, used when AutoPad is [PadExplicit]
	CeilMode         bool // round the output extent up instead of down
	AutoPad          AutoPad
}

// OutputExtent returns the output extent of the window and the padding it used (the explicit pads, or those the AutoPad
// rule derived). The extent is 0 when the kernel does not fit.
func (w Window) OutputExtent() (extent, padBegin, padEnd int) {
	stride, dil := w.Stride, w.Dilation
	if w.Size < 0 || w.Kernel < 1 || stride < 1 || dil < 1 {
		return 0, w.PadBegin, w.PadEnd
	}
	pb, pe := autoPads(w.AutoPad, w.Size, w.Kernel, stride, dil, w.PadBegin, w.PadEnd)
	return windowExtent(w.Size, w.Kernel, stride, dil, pb, pe, w.CeilMode), pb, pe
}

// TransposeOutputExtent returns the output extent of a transposed convolution along one axis:
// stride (size - 1) + outputPadding + dilation (kernel - 1) + 1 - padBegin - padEnd, or 0 when that is not positive.
// Stride and dilation must be at least 1 (otherwise the extent is 0).
func TransposeOutputExtent(size, kernel, stride, dilation, padBegin, padEnd, outputPadding int) int {
	dil := dilation
	if stride < 1 || dil < 1 {
		return 0
	}
	v := int64(stride)*(int64(size)-1) + int64(outputPadding) + int64(dil)*(int64(kernel)-1) + 1 - int64(padBegin) - int64(padEnd)
	if v <= 0 || v > 1<<31-1 {
		return 0
	}
	return int(v)
}
