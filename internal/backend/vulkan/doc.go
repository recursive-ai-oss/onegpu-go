// Package vulkan is the Vulkan backend of onegpu. It reaches the system Vulkan loader through the cgo-free call
// mechanism in internal/backend/ffi and registers itself with the driver package when imported; importing it touches nothing
// until a device is asked for.
//
// The backend supports linux and windows on amd64 and arm64; elsewhere the package is empty and registers nothing.
package vulkan
