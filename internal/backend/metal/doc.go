// Package metal is the Metal backend of onegpu. It reaches Metal and the Objective-C runtime through the cgo-free call
// mechanism in recursiveai.org/go/internal/ffi and registers itself with the driver package when imported; importing it touches nothing
// until a device is asked for.
//
// The backend supports macOS (darwin, not iOS) on arm64 (Apple silicon). Elsewhere the package is empty and registers nothing.
//
// # Conventions
//
// Every operation that talks to Objective-C runs inside an autorelease pool on a locked thread, so temporaries die with
// the operation. Objects the backend keeps are retained (or are owned by their "new" call) and released when their Go
// owner closes. Metal command buffers retain the resources they use, so a resource may be released as soon as the last
// command that names it is committed.
//
// No Objective-C block or callback ever calls into Go: completion is observed by waiting on the command buffer from a
// goroutine, and status and errors are read by polling.
package metal
