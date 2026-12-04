package onegpu

import (
	"time"

	"recursiveai.org/go/onegpu/driver"
)

// InfiniteTimeout as the argument of [WithLostTimeout] means a wait for the GPU is never given up on.
const InfiniteTimeout = driver.Infinite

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
	backend              string
	adapter              string
	appName              string
	validation           bool
	requireValidation    bool
	lostTimeout          time.Duration
	lostTimeoutSet       bool
	haveValidationOption bool
}

// WithBackend selects a backend by name ("cpu", "vulkan", "metal", "d3d12", "webgpu"; any case), over ONEGPU_BACKEND.
// An unknown or unavailable name makes Open fail with an [*UnsupportedError] whose Capability is "Backend".
func WithBackend(name string) Option { return func(c *config) { c.backend = name } }

// WithAdapter picks the adapter whose name contains text (any case) or whose kind is "software", "discrete" or
// "integrated". The first match in [Adapters] order wins; no match is an [*UnsupportedError] with Capability "Adapter".
// ONEGPU_ADAPTER wins over this option. The empty text picks the first adapter.
func WithAdapter(text string) Option { return func(c *config) { c.adapter = text } }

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
// It must be positive ([InfiniteTimeout] for no limit); otherwise Open fails with a [*ShapeError]. Without it
// ONEGPU_DEVICE_LOST_TIMEOUT is used, else 10 s on hardware adapters and no limit on software adapters.
func WithLostTimeout(d time.Duration) Option {
	return func(c *config) { c.lostTimeout, c.lostTimeoutSet = d, true }
}
