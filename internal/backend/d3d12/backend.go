//go:build windows && amd64

package d3d12

import (
	"context"
	"errors"
	"fmt"
	"sync"
	"unicode/utf16"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/ffi"
)

func init() { driver.Register(backend{}) }

type backend struct{}

// Name implements driver.Backend.
func (backend) Name() string { return "d3d12" }

// system is the loaded Direct3D 12 and DXGI libraries.
type system struct {
	createDevice   uintptr // D3D12CreateDevice
	debugInterface uintptr // D3D12GetDebugInterface
	serializeRoot  uintptr // D3D12SerializeRootSignature
	createFactory  uintptr // CreateDXGIFactory2
}

var (
	sysOnce sync.Once
	sysVal  *system
	sysErr  error

	debugOnce  sync.Once
	debugOn    bool
	debugErr   error
	debugState sync.Mutex
)

func loadSystem() (*system, error) {
	sysOnce.Do(func() {
		if !ffi.Available {
			sysErr = errors.New("d3d12 is not supported on this platform")
			return
		}
		d3, err := ffi.Open("d3d12.dll")
		if err != nil {
			sysErr = fmt.Errorf("d3d12.dll could not be loaded: %w", err)
			return
		}
		dx, err := ffi.Open("dxgi.dll")
		if err != nil {
			sysErr = fmt.Errorf("dxgi.dll could not be loaded: %w", err)
			return
		}
		s := &system{}
		for _, e := range []struct {
			lib  uintptr
			name string
			dst  *uintptr
		}{{d3, "D3D12CreateDevice", &s.createDevice}, {d3, "D3D12GetDebugInterface", &s.debugInterface},
			{d3, "D3D12SerializeRootSignature", &s.serializeRoot}, {dx, "CreateDXGIFactory2", &s.createFactory}} {
			p, err := ffi.Sym(e.lib, e.name)
			if err != nil {
				sysErr = fmt.Errorf("%s is missing: %w", e.name, err)
				return
			}
			*e.dst = p
		}
		sysVal = s
	})
	return sysVal, sysErr
}

// Available implements driver.Backend.
func (backend) Available() error {
	_, err := loadSystem()
	return err
}

// enableDebugLayer turns the D3D12 debug layer on for the process, once. It must happen before the first device is made:
// enabling it later can remove devices that already exist. gpuValidation adds GPU-based validation (slow), read from
// ONEGPU_D3D12_GPU_VALIDATION by the caller.
func enableDebugLayer(s *system, gpuValidation bool) (bool, error) {
	debugOnce.Do(func() {
		var out uintptr
		r := ffi.Call(s.debugInterface, uintptr(unsafe.Pointer(&iidID3D12Debug)), uintptr(unsafe.Pointer(&out)))
		if err := check(r); err != nil || out == 0 {
			debugErr = errors.New("the D3D12 debug layer is not installed (the Graphics Tools optional feature of Windows)")
			return
		}
		dbg := com(out)
		dbg.call(3) // ID3D12Debug::EnableDebugLayer
		if gpuValidation {
			if d1 := dbg.queryInterface(&iidID3D12Debug1); d1 != 0 {
				d1.call(4, 1) // ID3D12Debug1::SetEnableGPUBasedValidation
				d1.release()
			}
		}
		dbg.release()
		dxgiInfoQueue() // turns DXGI's break-on-error off before any swap chain exists
		debugOn = true
	})
	return debugOn, debugErr
}

// factory creates a DXGI factory (IDXGIFactory4), with DXGI's debug flag when the D3D12 debug layer is on.
func (s *system) factory() (com, error) {
	flags := uintptr(0)
	debugState.Lock()
	if debugOn {
		flags = 1 // DXGI_CREATE_FACTORY_DEBUG
	}
	debugState.Unlock()
	var out uintptr
	r := ffi.Call(s.createFactory, flags, uintptr(unsafe.Pointer(&iidIDXGIFactory4)), uintptr(unsafe.Pointer(&out)))
	if err := check(r); err != nil {
		return 0, fmt.Errorf("CreateDXGIFactory2: %w", err)
	}
	return com(out), nil
}

// dxgiAdapter is an adapter the factory listed and the facts read from it.
type dxgiAdapter struct {
	ptr  com
	info driver.AdapterInfo
	desc adapterDesc
}

type adapterDesc struct {
	vendor, device     uint32
	dedicated, sharedS uint64
	flags              uint32
	luidLow            uint32
	luidHigh           int32
}

const dxgiErrorNotFound = 0x887A0002

// listAdapters enumerates the adapters that can create a D3D12 device, in DXGI's order. The caller releases every
// adapter pointer and the factory.
func (s *system) listAdapters(fac com) []dxgiAdapter {
	var out []dxgiAdapter
	for i := 0; i < 64; i++ {
		var p uintptr
		r := fac.call(12, uintptr(i), uintptr(unsafe.Pointer(&p))) // IDXGIFactory1::EnumAdapters1
		if uint32(r) == dxgiErrorNotFound || hres(int32(r)).failed() || p == 0 {
			break
		}
		ad := com(p)
		d := newMem(320)
		ad.call(10, d.addr(0)) // IDXGIAdapter1::GetDesc1
		a := dxgiAdapter{ptr: ad}
		raw := d.bytes()
		var name []uint16
		for j := 0; j < 128; j++ {
			c := uint16(raw[2*j]) | uint16(raw[2*j+1])<<8
			if c == 0 {
				break
			}
			name = append(name, c)
		}
		a.desc = adapterDesc{vendor: d.rd32(256), device: d.rd32(260), dedicated: d.rd64(272), sharedS: d.rd64(288),
			luidLow: d.rd32(296), luidHigh: int32(d.rd32(300)), flags: d.rd32(304)}
		d.free()
		a.info = driver.AdapterInfo{Name: string(utf16.Decode(name)), VendorID: a.desc.vendor, DeviceID: a.desc.device, Index: len(out)}
		if a.info.Name == "" {
			a.info.Name = "Direct3D 12 adapter"
		}
		// The adapter must be able to make a D3D12 device at all (a NULL device pointer only tests).
		if hres(int32(ffi.Call(s.createDevice, uintptr(ad), featureLevel11_0, uintptr(unsafe.Pointer(&iidID3D12Device)), 0))).failed() {
			ad.release()
			continue
		}
		a.info.Index = len(out)
		out = append(out, a)
	}
	return out
}

// classify fills the kind and API version of the adapters by creating a device on each: unified memory marks an
// integrated GPU, the software flag the WARP rasterizer.
func (s *system) classify(list []dxgiAdapter) {
	for i := range list {
		a := &list[i]
		a.info.APIVersion = "11.0.0"
		a.info.Kind = driver.AdapterOther
		if a.desc.flags&adapterFlagSoftware != 0 {
			a.info.Kind = driver.AdapterSoftware
		}
		var p uintptr
		r := ffi.Call(s.createDevice, uintptr(a.ptr), featureLevel11_0, uintptr(unsafe.Pointer(&iidID3D12Device)), uintptr(unsafe.Pointer(&p)))
		if hres(int32(r)).failed() || p == 0 {
			continue
		}
		dev := com(p)
		if v, ok := maxFeatureLevel(dev); ok {
			a.info.APIVersion = v
		}
		if a.info.Kind != driver.AdapterSoftware {
			m := newMem(20)
			if !hres(int32(dev.call(13, featArchitecture1, m.addr(0), 20))).failed() { // CheckFeatureSupport
				if m.rd32(8) != 0 { // UMA
					a.info.Kind = driver.AdapterIntegrated
				} else {
					a.info.Kind = driver.AdapterDiscrete
				}
			} else {
				a.info.Kind = driver.AdapterDiscrete
			}
			m.free()
		}
		dev.release()
	}
}

// maxFeatureLevel reads the highest feature level a device supports as "major.minor.0".
func maxFeatureLevel(dev com) (string, bool) {
	levels := []uint32{0xB000, 0xB100, 0xC000, 0xC100, 0xC200}
	m := newMem(24 + 4*len(levels))
	defer m.free()
	for i, l := range levels {
		m.u32(24+4*i, l)
	}
	m.u32(0, uint32(len(levels)))
	m.ptr(8, m.addr(24))
	if hres(int32(dev.call(13, featFeatureLevels, m.addr(0), 24))).failed() {
		return "", false
	}
	v := m.rd32(16)
	return fmt.Sprintf("%d.%d.0", v>>12, (v>>8)&0xF), true
}

func releaseAll(list []dxgiAdapter) {
	for _, a := range list {
		a.ptr.release()
	}
}

// Adapters implements driver.Backend.
func (backend) Adapters() ([]driver.AdapterInfo, error) {
	s, err := loadSystem()
	if err != nil {
		return nil, err
	}
	fac, err := s.factory()
	if err != nil {
		return nil, err
	}
	defer fac.release()
	list := s.listAdapters(fac)
	defer releaseAll(list)
	s.classify(list)
	out := make([]driver.AdapterInfo, len(list))
	for i, a := range list {
		out[i] = a.info
	}
	return out, nil
}

// Open implements driver.Backend.
func (backend) Open(ctx context.Context, opts driver.OpenOptions) (driver.Device, error) {
	if err := ctx.Err(); err != nil {
		return nil, err
	}
	s, err := loadSystem()
	if err != nil {
		return nil, err
	}
	var notes []string
	if opts.Validation {
		debugState.Lock()
		on, derr := enableDebugLayer(s, envFlag("ONEGPU_D3D12_GPU_VALIDATION"))
		debugState.Unlock()
		if !on {
			if opts.RequireValidation {
				return nil, driver.ErrValidationUnavailable
			}
			notes = append(notes, "validation was asked for but is unavailable: "+derr.Error())
		}
	}
	fac, err := s.factory()
	if err != nil {
		return nil, err
	}
	defer fac.release()
	list := s.listAdapters(fac)
	defer releaseAll(list)
	s.classify(list)
	if opts.Adapter < 0 || opts.Adapter >= len(list) {
		return nil, fmt.Errorf("d3d12: no adapter %d (%d listed): %w", opts.Adapter, len(list), driver.ErrCommandFailed)
	}
	a := list[opts.Adapter]
	return openDevice(s, a, opts, notes)
}
