//go:build darwin && arm64

package metal

import (
	"context"
	"fmt"
	"os"
	"sync"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/metal/internal/objc"
)

func init() { driver.Register(backend{}) }

type backend struct{}

// Name implements driver.Backend.
func (backend) Name() string { return "metal" }

// Available implements driver.Backend: it loads Metal and lists the devices.
func (backend) Available() error {
	_, err := mtlAdapters()
	return err
}

// Adapters implements driver.Backend.
func (backend) Adapters() ([]driver.AdapterInfo, error) {
	list, err := mtlAdapters()
	if err != nil {
		return nil, err
	}
	out := make([]driver.AdapterInfo, len(list))
	for i, a := range list {
		out[i] = a.info
	}
	return out, nil
}

// mtlAdapter is one Metal device. The device object is retained for the life of the process: the list is made once.
type mtlAdapter struct {
	id      objc.ID
	info    driver.AdapterInfo
	unified bool
}

var (
	mtlAdOnce sync.Once
	mtlAdList []mtlAdapter
	mtlAdErr  error
)

// MTLGPUFamily values (MTLDevice.h).
const (
	mtlFamilyApple7 = 1007
	mtlFamilyMetal3 = 5001
	mtlFamilyMetal4 = 5002
)

func mtlAdapters() ([]mtlAdapter, error) {
	mtlAdOnce.Do(func() {
		if mtlAdErr = objc.Load(); mtlAdErr != nil {
			return
		}
		objc.Pool(func() {
			arr := objc.CopyAllDevices()
			defer objc.Release(arr)
			for i, n := 0, objc.Count(arr); i < n; i++ {
				id := objc.Retain(objc.ObjectAt(arr, i))
				a := mtlAdapter{id: id, unified: objc.Bool(objc.Msg(id, sHasUnifiedMemory))}
				a.info = driver.AdapterInfo{Name: objc.GoString(objc.Msg(id, sName)), Index: i, Kind: driver.KindDiscrete}
				if a.info.Name == "" {
					a.info.Name = "Metal device"
				}
				if a.unified {
					a.info.Kind = driver.KindIntegrated
				}
				switch {
				case objc.Bool(objc.Msg(id, sSupportsFamily, mtlFamilyMetal4)):
					a.info.APIVersion = "4.0.0"
				case objc.Bool(objc.Msg(id, sSupportsFamily, mtlFamilyMetal3)):
					a.info.APIVersion = "3.0.0"
				default:
					a.info.APIVersion = "2.0.0"
				}
				mtlAdList = append(mtlAdList, a)
			}
		})
	})
	return mtlAdList, mtlAdErr
}

// Open implements driver.Backend.
func (backend) Open(ctx context.Context, opts driver.OpenOptions) (driver.Device, error) {
	if err := ctx.Err(); err != nil {
		return nil, err
	}
	list, err := mtlAdapters()
	if err != nil {
		return nil, err
	}
	if opts.Adapter < 0 || opts.Adapter >= len(list) {
		return nil, fmt.Errorf("metal: no adapter %d (%d listed): %w", opts.Adapter, len(list), driver.ErrCommandFailed)
	}
	// Metal's validation layers are switched on by the environment of the process before the first device is made; they
	// cannot be enabled afterwards, so a request that requires them is met only when the process was started with them.
	if opts.RequireValidation && os.Getenv("MTL_DEBUG_LAYER") != "1" {
		return nil, driver.ErrValidationUnavailable
	}
	return mtlOpen(list[opts.Adapter], opts)
}

// mtlSize is MTLSize, mtlOrigin MTLOrigin: three NSUInteger each. Structures over 16 bytes travel by reference
// (AAPCS64 B.4), so a pointer to one of these is the argument.
type mtlSize struct{ w, h, d uintptr }
type mtlOrigin struct{ x, y, z uintptr }
type mtlRegion struct {
	o mtlOrigin
	s mtlSize
}

// nsRange is NSRange: two words, passed in two registers.
type nsRange struct{ loc, n uintptr }
