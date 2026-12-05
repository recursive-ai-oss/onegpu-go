//go:build js && wasm

package webgpu

import (
	"context"
	"errors"
	"sync"
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

func init() { driver.Register(backend{}) }

// apiVersion is what an adapter reports as its API version: WebGPU hides the driver, so the backend names the API.
const apiVersion = "WebGPU"

// adapterEntry is one adapter. A GPUAdapter can create one device only, so the entry remembers how to ask for a fresh one.
type adapterEntry struct {
	fallback bool // request with forceFallbackAdapter
	info     driver.AdapterInfo
}

var (
	probeMu sync.Mutex
	probed  []adapterEntry
	probeOK bool
)

type backend struct{}

func (backend) Name() string { return "webgpu" }

func navigatorGPU() js.Value {
	nav := js.Global().Get("navigator")
	if nav.IsUndefined() || nav.IsNull() {
		return js.Undefined()
	}
	return nav.Get("gpu")
}

// Available reports whether the page has navigator.gpu.
func (backend) Available() error {
	g := navigatorGPU()
	if g.IsUndefined() || g.IsNull() {
		return errors.New("navigator.gpu is not available (a secure context in a browser with WebGPU is needed)")
	}
	return nil
}

func adapterName(a js.Value) string {
	info := a.Get("info")
	if !info.IsUndefined() && !info.IsNull() {
		for _, k := range []string{"description", "device"} {
			if v := info.Get(k); v.Type() == js.TypeString && v.String() != "" {
				return v.String()
			}
		}
		var s string
		for _, k := range []string{"vendor", "architecture"} {
			if v := info.Get(k); v.Type() == js.TypeString && v.String() != "" {
				if s != "" {
					s += " "
				}
				s += v.String()
			}
		}
		if s != "" {
			return s
		}
	}
	return "WebGPU adapter"
}

func (backend) Adapters() (list []driver.AdapterInfo, err error) {
	defer catch(&err)
	es, err := probeAdapters(context.Background())
	if err != nil {
		return nil, err
	}
	for _, e := range es {
		list = append(list, e.info)
	}
	return list, nil
}

// probeAdapters asks the browser for its adapters once: the one it chooses and, when it has one, the fallback
// (software) adapter. The two are one entry when the browser's choice is the fallback adapter.
func probeAdapters(ctx context.Context) ([]adapterEntry, error) {
	probeMu.Lock()
	defer probeMu.Unlock()
	if probeOK {
		return probed, nil
	}
	g := navigatorGPU()
	if g.IsUndefined() || g.IsNull() {
		return nil, errors.New("navigator.gpu is not available")
	}
	var out []adapterEntry
	def, err := await(ctx, g.Call("requestAdapter"))
	if err != nil {
		return nil, err
	}
	if !def.IsNull() && !def.IsUndefined() {
		kind := driver.AdapterOther
		if def.Get("isFallbackAdapter").Truthy() {
			kind = driver.AdapterSoftware
		}
		out = append(out, adapterEntry{info: driver.AdapterInfo{Name: adapterName(def), Kind: kind, APIVersion: apiVersion, Index: len(out)}})
	}
	if len(out) == 0 || out[0].info.Kind != driver.AdapterSoftware {
		fb, err := await(ctx, g.Call("requestAdapter", obj("forceFallbackAdapter", true)))
		if err == nil && !fb.IsNull() && !fb.IsUndefined() {
			out = append(out, adapterEntry{fallback: true, info: driver.AdapterInfo{Name: adapterName(fb), Kind: driver.AdapterSoftware, APIVersion: apiVersion, Index: len(out)}})
		}
	}
	probed, probeOK = out, true
	return out, nil
}
