package onegpu

import (
	"context"
	"errors"
	"os"
	"runtime"
	"sort"
	"strconv"
	"time"

	"recursiveai.org/go/onegpu/driver"
	_ "recursiveai.org/go/onegpu/internal/backend/cpu" // the CPU backend is always present
)

// AdapterKind classifies an adapter; see the constants.
type AdapterKind = driver.AdapterKind

// The adapter kinds, in the order [Adapters] lists them.
const (
	AdapterDiscrete   = driver.AdapterDiscrete
	AdapterIntegrated = driver.AdapterIntegrated
	AdapterVirtual    = driver.AdapterVirtual
	AdapterSoftware   = driver.AdapterSoftware
	AdapterOther      = driver.AdapterOther
)

// Backend names a way of reaching devices. [Backends], [Selected], [WithBackend] and [Device.Backend] speak in these
// values; the environment variable ONEGPU_BACKEND takes the same words, in any case.
type Backend string

// The backends. A program contains the ones its platform and build tags allow: the CPU backend always, Vulkan on
// Linux and Windows, Metal on Apple systems, Direct3D 12 on Windows, WebGPU in a browser (GOOS=js).
const (
	BackendCPU    Backend = "cpu"
	BackendVulkan Backend = "vulkan"
	BackendMetal  Backend = "metal"
	BackendD3D12  Backend = "d3d12"
	BackendWebGPU Backend = "webgpu"
)

// AdapterInfo describes an adapter. Adapters of one backend are listed by [Adapters] in a fixed order, which
// [WithAdapterFunc] sees them in.
type AdapterInfo struct {
	Name       string      // human-readable name as the platform reports it; never empty
	Kind       AdapterKind // what sort of device it is
	VendorID   uint32      // PCI vendor id, 0 when the platform has none
	DeviceID   uint32      // PCI device id, 0 when the platform has none
	APIVersion string      // "major.minor.patch" of the graphics API the adapter supports

	index int // the backend's handle for the adapter
}

// asciiLower folds ASCII upper case only: adapter names and environment values are matched without locale rules.
func asciiLower(s string) string {
	for i := 0; i < len(s); i++ {
		if s[i] >= 'A' && s[i] <= 'Z' {
			b := []byte(s)
			for j := i; j < len(b); j++ {
				if b[j] >= 'A' && b[j] <= 'Z' {
					b[j] += 'a' - 'A'
				}
			}
			return string(b)
		}
	}
	return s
}

func asciiContainsFold(s, sub string) bool {
	s, sub = asciiLower(s), asciiLower(sub)
	for i := 0; i+len(sub) <= len(s); i++ {
		if s[i:i+len(sub)] == sub {
			return true
		}
	}
	return false
}

func envTrue(name string) bool {
	v := asciiLower(os.Getenv(name))
	return v == "1" || v == "true"
}

var knownBackends = []Backend{BackendCPU, BackendVulkan, BackendMetal, BackendD3D12, BackendWebGPU}

// preferred is the platform's order of backends for automatic selection (the CPU backend is the last resort).
func preferred() []Backend {
	switch runtime.GOOS {
	case "darwin", "ios":
		return []Backend{BackendMetal}
	case "windows":
		return []Backend{BackendD3D12, BackendVulkan}
	case "js":
		return []Backend{BackendWebGPU}
	}
	return []Backend{BackendVulkan}
}

// chooseBackend returns the backend an Open or Adapters call uses: the named one (option, then a recognised
// ONEGPU_BACKEND), else the first available one of the platform's order with an adapter, else the CPU backend.
func chooseBackend(c *config) (driver.Backend, error) {
	name := Backend(asciiLower(string(c.backend)))
	if name == "" {
		env, err := envBackend()
		if err != nil {
			return nil, err
		}
		name = env
	}
	if name != "" {
		return lookupBackend(name)
	}
	for _, n := range preferred() {
		b, ok := driver.Lookup(string(n))
		if !ok || b.Available() != nil {
			continue
		}
		if list, err := b.Adapters(); err == nil && len(list) > 0 {
			return b, nil
		}
	}
	b, _ := driver.Lookup(string(BackendCPU))
	return b, nil
}

// envBackend reads ONEGPU_BACKEND: empty when unset, else one of the known backends in lower case. Any other value is
// an [*UnsupportedError] naming it, so a typo is not mistaken for the platform's choice.
func envBackend() (Backend, error) {
	raw := os.Getenv("ONEGPU_BACKEND")
	if raw == "" {
		return "", nil
	}
	env := Backend(asciiLower(raw))
	for _, k := range knownBackends {
		if env == k {
			return k, nil
		}
	}
	return "", &UnsupportedError{Capability: CapabilityBackend, Detail: "expected ONEGPU_BACKEND to be cpu, vulkan, metal, d3d12 or webgpu; actual " + strconv.Quote(raw)}
}

// lookupBackend returns the named backend when it is built in and available.
func lookupBackend(name Backend) (driver.Backend, error) {
	b, ok := driver.Lookup(string(name))
	if !ok {
		return nil, &UnsupportedError{Capability: CapabilityBackend, Detail: "expected " + string(name) + "; actual not built into this program"}
	}
	if err := b.Available(); err != nil {
		return nil, &UnsupportedError{Capability: CapabilityBackend, Detail: "expected " + string(name) + "; actual unavailable: " + err.Error()}
	}
	return b, nil
}

// sortedAdapters lists a backend's adapters in the public order: kind, vendor id, device id, name, API version newest first.
func sortedAdapters(b driver.Backend) ([]AdapterInfo, error) {
	list, err := b.Adapters()
	if err != nil {
		return nil, err
	}
	out := make([]AdapterInfo, len(list))
	for i, a := range list {
		out[i] = AdapterInfo{Name: a.Name, Kind: a.Kind, VendorID: a.VendorID, DeviceID: a.DeviceID, APIVersion: a.APIVersion, index: a.Index}
	}
	sort.SliceStable(out, func(i, j int) bool {
		x, y := out[i], out[j]
		if x.Kind != y.Kind {
			return x.Kind < y.Kind
		}
		if x.VendorID != y.VendorID {
			return x.VendorID < y.VendorID
		}
		if x.DeviceID != y.DeviceID {
			return x.DeviceID < y.DeviceID
		}
		if x.Name != y.Name {
			return x.Name < y.Name
		}
		return versionLess(y.APIVersion, x.APIVersion)
	})
	return out, nil
}

func versionLess(a, b string) bool {
	pa, pb := versionParts(a), versionParts(b)
	for i := range pa {
		if pa[i] != pb[i] {
			return pa[i] < pb[i]
		}
	}
	return false
}

func versionParts(s string) [3]int {
	var v [3]int
	n := 0
	cur := -1
	for i := 0; i <= len(s) && n < 3; i++ {
		if i < len(s) && s[i] >= '0' && s[i] <= '9' {
			if cur < 0 {
				cur = 0
			}
			cur = cur*10 + int(s[i]-'0')
			continue
		}
		if cur >= 0 {
			v[n] = cur
			n++
			cur = -1
		}
	}
	return v
}

// Adapters lists the adapters of each named backend, in the order the backends are named, each backend's in a fixed
// order: kind (discrete, integrated, virtual, software, other), vendor id, device id, name, then API version newest
// first. Without backends it lists those of the backend an [Open] without [WithBackend] would use. A named backend that
// is not built in or not available is an [*UnsupportedError] (Capability [CapabilityBackend]). Loading a driver cannot
// be interrupted, so ctx is checked before each backend only.
func Adapters(ctx context.Context, backends ...Backend) ([]AdapterInfo, error) {
	if len(backends) == 0 {
		if err := ctx.Err(); err != nil {
			return nil, err
		}
		b, err := chooseBackend(&config{})
		if err != nil {
			return nil, err
		}
		return sortedAdapters(b)
	}
	var out []AdapterInfo
	for _, n := range backends {
		if err := ctx.Err(); err != nil {
			return nil, err
		}
		b, err := lookupBackend(Backend(asciiLower(string(n))))
		if err != nil {
			return nil, err
		}
		list, err := sortedAdapters(b)
		if err != nil {
			return nil, err
		}
		out = append(out, list...)
	}
	return out, nil
}

// Selected names the backend an [Open] without [WithBackend] tries first: the one ONEGPU_BACKEND names (any case), else the platform's own among the backends built into the program (Vulkan on Linux, Metal on
// Apple systems, Direct3D 12 then Vulkan on Windows, WebGPU in a browser), else [BackendCPU]. The error is nil when that
// backend can be used and otherwise says why not (no loader, no driver). Open falls back to the CPU backend when the
// platform's choice is unavailable or has no adapter; Selected reports the choice itself, so a program can tell its
// users why it runs on the CPU. An ONEGPU_BACKEND value that names no backend is an [*UnsupportedError] naming it
// (Capability [CapabilityBackend]) with an empty Backend; [Open] and [Adapters] return the same error.
func Selected() (Backend, error) {
	env, err := envBackend()
	if err != nil {
		return "", err
	}
	if env != "" {
		return env, backendAvailability(env)
	}
	for _, n := range preferred() {
		if _, ok := driver.Lookup(string(n)); ok {
			return n, backendAvailability(n)
		}
	}
	return BackendCPU, nil
}

func backendAvailability(name Backend) error {
	b, ok := driver.Lookup(string(name))
	if !ok {
		return errors.New("onegpu: backend " + string(name) + " is not built into this program")
	}
	return b.Available()
}

// Backends returns the backends built into the program that report themselves available, sorted by name.
func Backends() []Backend {
	var out []Backend
	for _, b := range driver.Backends() {
		if b.Available() == nil {
			out = append(out, Backend(b.Name()))
		}
	}
	return out
}

// adapterFilter is one adapter option: the test and its description for the error.
type adapterFilter struct {
	ok   func(AdapterInfo) bool
	what string
}

// pickAdapter returns the first adapter of list that text (ONEGPU_ADAPTER: a name substring in any case or the kind
// "software", "discrete" or "integrated") or, without text, every filter accepts.
func pickAdapter(list []AdapterInfo, text string, filters []adapterFilter) (AdapterInfo, error) {
	if len(list) == 0 {
		return AdapterInfo{}, &UnsupportedError{Capability: CapabilityAdapter, Detail: "expected an adapter; actual none"}
	}
	if text != "" {
		folded := asciiLower(text)
		for _, a := range list {
			if asciiContainsFold(a.Name, text) || a.Kind.String() == folded && (a.Kind == AdapterSoftware || a.Kind == AdapterDiscrete || a.Kind == AdapterIntegrated) {
				return a, nil
			}
		}
		return AdapterInfo{}, &UnsupportedError{Capability: CapabilityAdapter, Detail: "expected " + text + "; actual no adapter matches"}
	}
next:
	for _, a := range list {
		for _, f := range filters {
			if !f.ok(a) {
				continue next
			}
		}
		return a, nil
	}
	what := "an adapter"
	for i, f := range filters {
		if i == 0 {
			what = f.what
		} else {
			what += " and " + f.what
		}
	}
	return AdapterInfo{}, &UnsupportedError{Capability: CapabilityAdapter, Detail: "expected " + what + "; actual no adapter matches"}
}

// lostTimeoutFor resolves the lost timeout: option, then ONEGPU_DEVICE_LOST_TIMEOUT, then the kind's default.
func lostTimeoutFor(c *config, kind AdapterKind) (time.Duration, error) {
	if c.lostTimeoutSet {
		if c.lostTimeout <= 0 {
			return 0, &ShapeError{Op: "Open", Arg: "lost timeout", Msg: "must be positive; use WithoutLostTimeout for no limit"}
		}
		return c.lostTimeout, nil
	}
	if v, ok := os.LookupEnv("ONEGPU_DEVICE_LOST_TIMEOUT"); ok && v != "" {
		if asciiLower(v) == "inf" {
			return InfiniteTimeout, nil
		}
		f, err := strconv.ParseFloat(v, 64)
		if err != nil || f < 0 || f != f || f > 1e9 {
			return 0, &UnsupportedError{Capability: CapabilityLostTimeoutEnv, Detail: "expected seconds, 0 or inf; actual " + strconv.Quote(v)}
		}
		if f == 0 {
			return InfiniteTimeout, nil
		}
		return time.Duration(float64(f) * float64(time.Second)), nil
	}
	if kind == AdapterSoftware {
		return InfiniteTimeout, nil
	}
	return 10 * time.Second, nil
}

// Open creates a device. It picks the backend (WithBackend, ONEGPU_BACKEND, the platform's choice, the CPU backend
// when none has an adapter), then the adapter, and applies the options. ctx bounds the creation.
func Open(ctx context.Context, opts ...Option) (*Device, error) {
	var c config
	for _, o := range opts {
		o(&c)
	}
	if err := ctx.Err(); err != nil {
		return nil, err
	}
	b, err := chooseBackend(&c)
	if err != nil {
		return nil, err
	}
	list, err := sortedAdapters(b)
	if err != nil {
		return nil, err
	}
	ad, err := pickAdapter(list, os.Getenv("ONEGPU_ADAPTER"), c.adapters)
	if err != nil {
		return nil, err
	}
	timeout, err := lostTimeoutFor(&c, ad.Kind)
	if err != nil {
		return nil, err
	}
	validation := c.validation
	if !c.haveValidationOption && envTrue("ONEGPU_VALIDATION") {
		validation = true
	}
	d := &Device{backend: b.Name(), adapter: ad, lostTimeout: timeout, done: make(chan struct{})}
	d.idle.L = &d.mu
	be, err := b.Open(ctx, driver.OpenOptions{
		Adapter:           ad.index,
		ApplicationName:   c.appName,
		Validation:        validation,
		RequireValidation: c.requireValidation && !envTrue("ONEGPU_VALIDATION_OPTIONAL"),
		LostTimeout:       timeout,
		OnLost:            func(i driver.LostInfo) { d.markLost(i, nil) },
	})
	if err != nil {
		return nil, d.wrapOpen(err)
	}
	d.be = be
	d.caps = be.Capabilities()
	return d, nil
}
