package debugring

import (
	"sync"
	"syscall"

	"recursiveai.org/go/internal/ffi"
)

var (
	mu       sync.Mutex
	queue    []message
	callback uintptr
	once     sync.Once
)

type message struct {
	sev uint32
	obj uint64
	msg string
}

// Callback is the address of a C-ABI function with the signature of the
// Vulkan debug-utils messenger callback; it queues (severity, message) for
// Drain.
func Callback() uintptr {
	once.Do(func() {
		callback = syscall.NewCallback(func(sev, types uint32, data, user uintptr) uintptr {
			// pMessage is at offset 40 of the callback data.
			p := *(*uintptr)(ffi.Ptr(data + 40))
			m := ffi.GoString(p, 1000)
			var obj uint64
			if n := *(*uint32)(ffi.Ptr(data + 80)); n > 0 {
				if po := *(*uintptr)(ffi.Ptr(data + 88)); po != 0 {
					obj = *(*uint64)(ffi.Ptr(po + 24))
				}
			}
			mu.Lock()
			queue = append(queue, message{sev, obj, m})
			mu.Unlock()
			return 0
		})
	})
	return callback
}

// Drain passes every queued message to f in arrival order.
func Drain(f func(severity uint32, object uint64, msg string)) {
	mu.Lock()
	m := queue
	queue = nil
	mu.Unlock()
	for _, x := range m {
		f(x.sev, x.obj, x.msg)
	}
}
