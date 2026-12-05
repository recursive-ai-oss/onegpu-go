package kernels

import (
	"os"
	"strconv"
)

// Tuning overrides for the Vulkan convolution plan, read from the environment in test binaries only.
func init() {
	for name, p := range map[string]*int{"CONV_FILL": &vkFillGroups, "CONV_MAXSPLIT": &vkMaxSplit, "CONV_MINRANGE": &vkMinRange} {
		if v, err := strconv.Atoi(os.Getenv(name)); err == nil {
			*p = v
		}
	}
}

// SetScatterSortChain lowers the length at which scatter sorts its updates by target and returns the function that
// restores it, so small tests reach the sorted path.
func SetScatterSortChain(n int) (restore func()) {
	old := scatterSortChain
	scatterSortChain = n
	return func() { scatterSortChain = old }
}
