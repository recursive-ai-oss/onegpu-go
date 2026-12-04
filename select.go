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

// AdapterInfo describes an adapter. Its Index field is the backend's handle, not a position in [Adapters].
type AdapterInfo = driver.AdapterInfo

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

var knownBackends = []string{"cpu", "vulkan", "metal", "d3d12", "webgpu"}

// preferred is the platform's order of backends for automatic selection (the CPU backend is the last resort).
func preferred() []string {
	switch runtime.GOOS {
	case "darwin", "ios":
		return []string{"metal"}
	case "windows":
		return []string{"d3d12", "vulkan"}
	case "js":
		return []string{"webgpu"}
	}
	return []string{"vulkan"}
}

// chooseBackend returns the backend an Open or Adapters call uses: the named one (option, then a recognised
// ONEGPU_BACKEND), else the first available one of the platform's order with an adapter, else the CPU backend.
func chooseBackend(c *config) (driver.Backend, error) {
	name := asciiLower(c.backend)
	if name == "" {
		if env := asciiLower(os.Getenv("ONEGPU_BACKEND")); env != "" {
			for _, k := range knownBackends {
				if env == k {
					name = env
				}
			}
		}
	}
	if name != "" {
		b, ok := driver.Lookup(name)
		if !ok {
			return nil, &UnsupportedError{Capability: CapabilityBackend, Detail: "expected " + name + "; actual not built into this program"}
		}
		if err := b.Available(); err != nil {
			return nil, &UnsupportedError{Capability: CapabilityBackend, Detail: "expected " + name + "; actual " + "unavailable: " + err.Error()}
		}
		return b, nil
	}
	for _, n := range preferred() {
		b, ok := driver.Lookup(n)
		if !ok || b.Available() != nil {
			continue
		}
		if list, err := b.Adapters(); err == nil && len(list) > 0 {
			return b, nil
		}
	}
	b, _ := driver.Lookup("cpu")
	return b, nil
}

// sortedAdapters lists a backend's adapters in the public order: kind, vendor id, device id, name, API version newest first.
func sortedAdapters(b driver.Backend) ([]AdapterInfo, error) {
	list, err := b.Adapters()
	if err != nil {
		return nil, err
	}
	out := append([]AdapterInfo(nil), list...)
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

// Adapters lists the adapters of the backend an [Open] with the same options would use, in a fixed order: kind
// (discrete, integrated, virtual, software, other), vendor id, device id, name, then API version newest first.
// Only [WithBackend] is read from opts.
func Adapters(opts ...Option) ([]AdapterInfo, error) {
	var c config
	for _, o := range opts {
		o(&c)
	}
	b, err := chooseBackend(&c)
	if err != nil {
		return nil, err
	}
	return sortedAdapters(b)
}

// Selected names the backend an [Open] without [WithBackend] tries first: the one a recognised ONEGPU_BACKEND
// names (any case), else the platform's own among the backends built into the program (Vulkan on Linux, Metal on
// Apple systems, Direct3D 12 then Vulkan on Windows, WebGPU in a browser), else "cpu". unavailable is nil when that
// backend can be used and otherwise says why not (no loader, no driver). Open falls back to the CPU backend when the
// platform's choice is unavailable or has no adapter; Selected reports the choice itself, so a program can tell its
// users why it runs on the CPU.
func Selected() (name string, unavailable error) {
	if env := asciiLower(os.Getenv("ONEGPU_BACKEND")); env != "" {
		for _, k := range knownBackends {
			if env == k {
				return k, backendAvailability(k)
			}
		}
	}
	for _, n := range preferred() {
		if _, ok := driver.Lookup(n); ok {
			return n, backendAvailability(n)
		}
	}
	return "cpu", nil
}

func backendAvailability(name string) error {
	b, ok := driver.Lookup(name)
	if !ok {
		return errors.New("onegpu: backend " + name + " is not built into this program")
	}
	return b.Available()
}

// Backends returns the names of the backends built into the program that report themselves available, sorted.
func Backends() []string {
	var out []string
	for _, b := range driver.Backends() {
		if b.Available() == nil {
			out = append(out, b.Name())
		}
	}
	return out
}

func pickAdapter(list []AdapterInfo, text string) (AdapterInfo, error) {
	if len(list) == 0 {
		return AdapterInfo{}, &UnsupportedError{Capability: CapabilityAdapter, Detail: "expected an adapter; actual none"}
	}
	if text == "" {
		return list[0], nil
	}
	folded := asciiLower(text)
	for _, a := range list {
		if asciiContainsFold(a.Name, text) || a.Kind.String() == folded && (a.Kind == AdapterSoftware || a.Kind == AdapterDiscrete || a.Kind == AdapterIntegrated) {
			return a, nil
		}
	}
	return AdapterInfo{}, &UnsupportedError{Capability: CapabilityAdapter, Detail: "expected " + text + "; actual no adapter matches"}
}

// lostTimeoutFor resolves the lost timeout: option, then ONEGPU_DEVICE_LOST_TIMEOUT, then the kind's default.
func lostTimeoutFor(c *config, kind AdapterKind) (time.Duration, error) {
	if c.lostTimeoutSet {
		if c.lostTimeout <= 0 {
			return 0, &ShapeError{Op: "Open", Arg: "lost timeout", Msg: "must be positive; use InfiniteTimeout for no limit"}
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
	text := c.adapter
	if env := os.Getenv("ONEGPU_ADAPTER"); env != "" {
		text = env
	}
	ad, err := pickAdapter(list, text)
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
	be, err := b.Open(ctx, driver.OpenOptions{
		Adapter:           ad.Index,
		ApplicationName:   c.appName,
		Validation:        validation,
		RequireValidation: c.requireValidation && !envTrue("ONEGPU_VALIDATION_OPTIONAL"),
		LostTimeout:       timeout,
		OnLost:            func(i driver.LostInfo) { d.markLost(i) },
	})
	if err != nil {
		return nil, d.wrapOpen(err)
	}
	d.be = be
	d.caps = be.Capabilities()
	return d, nil
}
