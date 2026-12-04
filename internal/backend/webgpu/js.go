//go:build js && wasm

package webgpu

import (
	"context"
	"fmt"
	"syscall/js"
)

// jsError is a JavaScript exception or a rejected promise's reason.
type jsError struct{ v js.Value }

func (e *jsError) Error() string {
	if e.v.IsUndefined() || e.v.IsNull() {
		return "javascript error"
	}
	name, msg := e.v.Get("name"), e.v.Get("message")
	if msg.IsUndefined() {
		return e.v.String()
	}
	if name.IsUndefined() {
		return msg.String()
	}
	return name.String() + ": " + msg.String()
}

// catch turns a JavaScript exception (which syscall/js raises as a panic of type js.Error) into an error; any other
// panic is a bug and goes on.
func catch(err *error) {
	if p := recover(); p != nil {
		if je, ok := p.(js.Error); ok {
			*err = &jsError{je.Value}
			return
		}
		panic(p)
	}
}

// obj makes a plain JavaScript object from alternating names and values.
func obj(kv ...any) js.Value {
	m := make(map[string]any, len(kv)/2)
	for i := 0; i+1 < len(kv); i += 2 {
		m[kv[i].(string)] = kv[i+1]
	}
	return js.ValueOf(m)
}

// arr makes a JavaScript array.
func arr(vs ...any) js.Value { return js.ValueOf(vs) }

var uint8Array = js.Global().Get("Uint8Array")

// toJSBytes copies data into a new Uint8Array.
func toJSBytes(data []byte) js.Value {
	a := uint8Array.New(len(data))
	if len(data) > 0 {
		js.CopyBytesToJS(a, data)
	}
	return a
}

// await waits for a promise. It returns the fulfilment value, a *jsError for a rejection, or ctx's error when ctx ends
// first (the promise is then left to finish on its own).
func await(ctx context.Context, p js.Value) (js.Value, error) {
	type result struct {
		v   js.Value
		err error
	}
	ch := make(chan result, 1)
	ok := js.FuncOf(func(_ js.Value, a []js.Value) any {
		var v js.Value
		if len(a) > 0 {
			v = a[0]
		}
		ch <- result{v: v}
		return nil
	})
	bad := js.FuncOf(func(_ js.Value, a []js.Value) any {
		var v js.Value
		if len(a) > 0 {
			v = a[0]
		}
		ch <- result{err: &jsError{v}}
		return nil
	})
	p.Call("then", ok, bad)
	select {
	case r := <-ch:
		ok.Release()
		bad.Release()
		return r.v, r.err
	case <-ctx.Done():
		go func() { // the callbacks must stay valid until the promise settles
			<-ch
			ok.Release()
			bad.Release()
		}()
		return js.Undefined(), ctx.Err()
	}
}

// awaitBG is await without a deadline.
func awaitBG(p js.Value) (js.Value, error) { return await(context.Background(), p) }

// tick yields to the browser's event loop once, so queued events (uncaptured errors, device loss) are delivered.
func tick() {
	done := make(chan struct{})
	f := js.FuncOf(func(js.Value, []js.Value) any { close(done); return nil })
	js.Global().Call("setTimeout", f, 0)
	<-done
	f.Release()
}

func roundUp(n, a uint64) uint64 { return (n + a - 1) / a * a }

func errf(format string, args ...any) error { return fmt.Errorf("onegpu/webgpu: "+format, args...) }
