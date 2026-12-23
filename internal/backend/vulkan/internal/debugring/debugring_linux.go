//go:build !android && (amd64 || arm64)

package debugring

import (
	"runtime"
	"sync/atomic"
	"unsafe"
)

func callbackAddr() uintptr

// Debug ring: the assembly callback claims a slot with an atomic add on
// head and publishes it by storing slot sequence number+1 in the slot's
// first word last.
const (
	slotSize  = 1024
	slotCount = 1024
)

var (
	ring [slotSize * slotCount]byte
	head uint64
	tail uint64
)

// Callback is the address of a C-ABI function with the signature of the
// Vulkan debug-utils messenger callback; it queues (severity, first object handle, message) for
// Drain.
func Callback() uintptr { return callbackAddr() }

// Drain passes every queued message to f in arrival order. Messages
// longer than 1000 bytes are cut; if more than 1024 arrive between drains the
// oldest are lost. Call from one goroutine at a time.
func Drain(f func(severity uint32, object uint64, msg string)) {
	end := atomic.LoadUint64(&head)
	at := tail
	if end-at > slotCount {
		at = end - slotCount
	}
	for ; at < end; at++ {
		s := ring[(at%slotCount)*slotSize:][:slotSize]
		seq := (*uint64)(unsafe.Pointer(&s[0]))
		for i := 0; atomic.LoadUint64(seq) != at+1; i++ {
			if i > 1000 { // claimed but never published (callback still running or lost)
				runtime.Gosched()
			}
			if i > 100000 {
				break
			}
		}
		sev := *(*uint32)(unsafe.Pointer(&s[8]))
		n := int(*(*uint32)(unsafe.Pointer(&s[12])))
		obj := *(*uint64)(unsafe.Pointer(&s[16]))
		if n > slotSize-24 {
			n = slotSize - 24
		}
		f(sev, obj, string(s[24:24+n]))
	}
	tail = at
}
