//go:build darwin && !ios && arm64

// Package objc is the thin layer the Metal backend uses to talk to the Objective-C runtime and Foundation through the
// cgo-free call mechanism of recursiveai.org/go/internal/ffi: message sends, selectors, classes, strings, errors, retain and release and
// autorelease pools.
//
// Ownership rules the callers follow:
//   - an object returned by a method whose name starts with alloc, new or copy, or by a Create function, is owned (+1)
//     and must be released once;
//   - every other returned object is autoreleased: it is valid until the innermost enclosing [Pool] ends, so a caller
//     that keeps it past the pool retains it first;
//   - a call into the runtime always happens inside a [Pool], so autoreleased temporaries die with the operation.
package objc

import (
	"errors"
	"runtime"
	"sync"
	"sync/atomic"
	"unsafe"

	"recursiveai.org/go/internal/ffi"
)

// ID is an Objective-C object pointer; 0 is nil.
type ID = uintptr

// Sel is a selector that is registered the first time it is used.
type Sel struct {
	name string
	v    atomic.Uintptr
}

// NewSel declares a selector by its full name ("setBuffer:offset:atIndex:").
func NewSel(name string) *Sel { return &Sel{name: name} }

var (
	loadOnce sync.Once
	loadErr  error
	// quartzErr is why QuartzCore could not be opened (nil when it could).
	quartzErr error

	fnMsgSend, fnSelReg, fnGetClass, fnPoolPush, fnPoolPop uintptr
	fnRetain, fnRelease                                    uintptr
	// Metal entry points.
	fnCopyAllDevices, fnCreateSystemDefault uintptr
)

var (
	selAlloc       = NewSel("alloc")
	selInitBytes   = NewSel("initWithBytes:length:encoding:")
	selUTF8        = NewSel("UTF8String")
	selCount       = NewSel("count")
	selObjectAt    = NewSel("objectAtIndex:")
	selDescription = NewSel("localizedDescription")
	selCode        = NewSel("code")
	selDomain      = NewSel("domain")
)

// Load opens libobjc, Foundation and Metal and resolves the entry points. It is cheap after the first call and returns
// the first failure on every call.
func Load() error {
	loadOnce.Do(func() { loadErr = load() })
	return loadErr
}

func load() error {
	objc, err := ffi.Open("/usr/lib/libobjc.A.dylib")
	if err != nil {
		return err
	}
	if _, err := ffi.Open("/System/Library/Frameworks/Foundation.framework/Foundation"); err != nil {
		return err
	}
	mtl, err := ffi.Open("/System/Library/Frameworks/Metal.framework/Metal")
	if err != nil {
		return errors.New("Metal framework not available: " + err.Error())
	}
	// CAMetalLayer lives in QuartzCore; a missing framework only disables surfaces.
	if _, err := ffi.Open("/System/Library/Frameworks/QuartzCore.framework/QuartzCore"); err != nil {
		quartzErr = err
	}
	syms := []struct {
		lib  uintptr
		name string
		dst  *uintptr
	}{
		{objc, "objc_msgSend", &fnMsgSend}, {objc, "sel_registerName", &fnSelReg}, {objc, "objc_getClass", &fnGetClass},
		{objc, "objc_autoreleasePoolPush", &fnPoolPush}, {objc, "objc_autoreleasePoolPop", &fnPoolPop},
		{objc, "objc_retain", &fnRetain}, {objc, "objc_release", &fnRelease},
		{mtl, "MTLCopyAllDevices", &fnCopyAllDevices}, {mtl, "MTLCreateSystemDefaultDevice", &fnCreateSystemDefault},
	}
	for _, s := range syms {
		p, err := ffi.Sym(s.lib, s.name)
		if err != nil {
			return err
		}
		*s.dst = p
	}
	return nil
}

// SEL returns the registered selector.
func (s *Sel) SEL() uintptr {
	if v := s.v.Load(); v != 0 {
		return v
	}
	v := ffi.Call(fnSelReg, uintptr(unsafe.Pointer(ffi.CString(s.name))))
	s.v.Store(v)
	return v
}

// Class returns the class called name, 0 when there is none.
func Class(name string) ID {
	return ffi.Call(fnGetClass, uintptr(unsafe.Pointer(ffi.CString(name))))
}

// Msg sends a message whose arguments and result are integers or pointers.
//
// A Go pointer argument is written as uintptr(unsafe.Pointer(p)) in the argument list of the call, which the compiler
// keeps on the heap for the length of the call (see ffi.Call).
//
//go:uintptrescapes
func Msg(self ID, s *Sel, args ...uintptr) uintptr {
	if self == 0 {
		return 0 // a message to nil does nothing and returns zero, as in Objective-C
	}
	var buf [ffi.MaxArgs]uintptr
	buf[0], buf[1] = self, s.SEL()
	n := copy(buf[2:], args)
	return ffi.Call(fnMsgSend, buf[:2+n]...)
}

// MsgF is Msg for methods whose arguments after the integer ones are float32 (setLodMinClamp:).
func MsgF(self ID, s *Sel, args []uintptr, floats ...float32) uintptr {
	var buf [ffi.MaxArgs]uintptr
	buf[0], buf[1] = self, s.SEL()
	n := copy(buf[2:], args)
	return ffi.CallF(fnMsgSend, buf[:2+n], floats)
}

// MsgS sends a message whose result is a structure larger than 16 bytes written to ret (MTLSize, three words).
//
//go:uintptrescapes
func MsgS(ret uintptr, self ID, s *Sel, args ...uintptr) {
	var buf [ffi.MaxArgs]uintptr
	buf[0], buf[1] = self, s.SEL()
	n := copy(buf[2:], args)
	ffi.CallS(fnMsgSend, ret, buf[:2+n]...)
}

// MsgD is Msg for methods with float64 arguments after the integer ones (setClearDepth:, a MTLClearColor or CGSize
// passed by value as doubles) and a result that may be one or two doubles (a CGSize comes back in d0 and d1).
func MsgD(self ID, s *Sel, args []uintptr, doubles ...float64) (r uintptr, d0, d1 float64) {
	if self == 0 {
		return 0, 0, 0
	}
	var buf [ffi.MaxArgs]uintptr
	buf[0], buf[1] = self, s.SEL()
	n := copy(buf[2:], args)
	return ffi.CallD(fnMsgSend, buf[:2+n], doubles)
}

// QuartzAvailable reports whether QuartzCore (CAMetalLayer) could be loaded.
func QuartzAvailable() bool { return Load() == nil && quartzErr == nil }

// Bool is a BOOL argument or result: one byte, so only the low byte of a returned register counts.
func Bool(r uintptr) bool { return r&0xff != 0 }

// B converts a Go bool to a BOOL argument.
func B(v bool) uintptr {
	if v {
		return 1
	}
	return 0
}

// Retain adds an owner to the object and returns it.
func Retain(o ID) ID {
	if o == 0 {
		return 0
	}
	return ffi.Call(fnRetain, o)
}

// Release drops one owner.
func Release(o ID) {
	if o != 0 {
		ffi.Call(fnRelease, o)
	}
}

// Pool runs f inside an autorelease pool on a locked thread: the pool is per thread, so the goroutine must stay on one
// thread from push to pop.
func Pool(f func()) {
	runtime.LockOSThread()
	p := ffi.Call(fnPoolPush)
	defer func() {
		ffi.Call(fnPoolPop, p)
		runtime.UnlockOSThread()
	}()
	f()
}

// NewString makes an owned NSString from UTF-8 text, or 0 when the bytes are not valid UTF-8.
func NewString(b []byte) ID {
	const utf8Encoding = 4 // NSUTF8StringEncoding
	s := Msg(Class("NSString"), selAlloc)
	if len(b) == 0 {
		return Msg(s, selInitBytes, uintptr(unsafe.Pointer(&emptyByte)), 0, utf8Encoding)
	}
	return Msg(s, selInitBytes, uintptr(unsafe.Pointer(&b[0])), uintptr(len(b)), utf8Encoding)
}

var emptyByte byte

// GoString copies an NSString (0 gives "").
func GoString(s ID) string {
	if s == 0 {
		return ""
	}
	p := Msg(s, selUTF8)
	return ffi.GoString(p, 1<<16)
}

// Count returns -[NSArray count].
func Count(a ID) int { return int(Msg(a, selCount)) }

// ObjectAt returns -[NSArray objectAtIndex:] (autoreleased).
func ObjectAt(a ID, i int) ID { return Msg(a, selObjectAt, uintptr(i)) }

// Error describes an NSError: its domain, code and localized description.
type Error struct {
	Domain string
	Code   int
	Text   string
}

// Error implements error.
func (e *Error) Error() string { return e.Text }

// NewError copies an NSError (0 gives nil).
func NewError(e ID) *Error {
	if e == 0 {
		return nil
	}
	return &Error{Domain: GoString(Msg(e, selDomain)), Code: int(Msg(e, selCode)), Text: GoString(Msg(e, selDescription))}
}

// CopyAllDevices returns the owned array of every Metal device.
func CopyAllDevices() ID { return ffi.Call(fnCopyAllDevices) }

// DefaultDevice returns the system's default device (owned), 0 when there is none.
func DefaultDevice() ID { return ffi.Call(fnCreateSystemDefault) }
