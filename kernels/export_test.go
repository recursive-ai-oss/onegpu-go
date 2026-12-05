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
