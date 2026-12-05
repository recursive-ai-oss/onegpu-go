package onegpu

import (
	"time"

	"recursiveai.org/go/onegpu/driver"
)

// InfiniteTimeout as the argument of [WithLostTimeout] means a wait for the GPU is never given up on.
const InfiniteTimeout = driver.InfiniteTimeout

// The library's own constants; they are the same on every backend.
const (
	// MaxFramesInFlight is how many submissions may be running before a new one waits.
	MaxFramesInFlight = 2
	// DynamicOffsetAlignment is the alignment of dynamic binding offsets, a multiple of every backend's own alignment.
	DynamicOffsetAlignment = 256
	// MaxPushConstantBytes is the size of the push-constant block every backend provides.
	MaxPushConstantBytes = 128
	// StagingBudgetBytes bounds the host-visible staging memory one device keeps; uploads past it wait for the GPU to drain.
	StagingBudgetBytes = 64 << 20
)

// Option configures [Open] and [Adapters].
type Option func(*config)

type config struct {
	backend              Backend
	adapters             []adapterFilter
	appName              string
	validation           bool
	requireValidation    bool
	lostTimeout          time.Duration
	lostTimeoutSet       bool
	haveValidationOption bool
}

// WithBackend selects a backend, over ONEGPU_BACKEND. A backend that is not built into the program or not available
// makes Open fail with an [*UnsupportedError] whose Capability is [CapabilityBackend]. The words of the Backend
// constants are matched in any case.
func WithBackend(b Backend) Option { return func(c *config) { c.backend = b } }

// WithAdapterName picks the first adapter, in [Adapters] order, whose name contains substr (any case, ASCII).
// Several adapter options must all hold. ONEGPU_ADAPTER, when set, wins over every adapter option. No match is an
// [*UnsupportedError] with Capability [CapabilityAdapter].
func WithAdapterName(substr string) Option {
	return func(c *config) {
		c.adapters = append(c.adapters, adapterFilter{func(a AdapterInfo) bool { return asciiContainsFold(a.Name, substr) }, "an adapter named " + substr})
	}
}

// WithAdapterKind picks the first adapter of the kind. See [WithAdapterName] for how adapter options combine.
func WithAdapterKind(k AdapterKind) Option {
	return func(c *config) {
		c.adapters = append(c.adapters, adapterFilter{func(a AdapterInfo) bool { return a.Kind == k }, "a " + k.String() + " adapter"})
	}
}

// WithAdapterFunc picks the first adapter fn accepts; fn sees the adapters in [Adapters] order, one at a time, and
// must not call into the library. A nil fn accepts every adapter. See [WithAdapterName] for how adapter options combine.
func WithAdapterFunc(fn func(AdapterInfo) bool) Option {
	return func(c *config) {
		if fn == nil {
			return
		}
		c.adapters = append(c.adapters, adapterFilter{fn, "an adapter the selection function accepts"})
	}
}

// WithApplicationName names the application to the platform where it takes a name. The default is empty.
func WithApplicationName(name string) Option { return func(c *config) { c.appName = name } }

// WithValidation turns the platform's validation layer on or off. ONEGPU_VALIDATION=1 turns it on when this option
// is not given. Messages are collected per device ([Device.TakeValidationMessages]). Backends without a layer ignore it.
func WithValidation(on bool) Option {
	return func(c *config) { c.validation, c.haveValidationOption = on, true }
}

// WithRequireValidation makes a missing validation layer an error (an [*UnsupportedError] with Capability "Validation")
// unless ONEGPU_VALIDATION_OPTIONAL is 1 or true. It implies WithValidation(true).
func WithRequireValidation() Option {
	return func(c *config) { c.requireValidation, c.validation, c.haveValidationOption = true, true, true }
}

// WithLostTimeout sets how long a wait may see no submission finish before the device is lost with [LostNoProgress].
// d must be positive, or [InfiniteTimeout]; zero and negative values make Open fail with a [*ShapeError], because a
// zero timeout is more likely a forgotten setting than a request for no limit (use [WithoutLostTimeout] for that).
// Without either option ONEGPU_DEVICE_LOST_TIMEOUT is used, else 10 s on hardware adapters and no limit on software
// adapters.
func WithLostTimeout(d time.Duration) Option {
	return func(c *config) { c.lostTimeout, c.lostTimeoutSet = d, true }
}

// WithoutLostTimeout makes waits for the GPU wait for as long as it takes: the device is never declared lost for lack
// of progress (a loss the platform reports still counts). It overrides ONEGPU_DEVICE_LOST_TIMEOUT.
func WithoutLostTimeout() Option {
	return func(c *config) { c.lostTimeout, c.lostTimeoutSet = InfiniteTimeout, true }
}
