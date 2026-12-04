// Package cpu is the pure-Go backend: a device whose "GPU" is the host, behind the same [driver] interface as the
// hardware backends. It is always available, has one adapter of kind software, and runs every submission to
// completion before returning, so its results are the same on every platform.
//
// The package registers itself under the name "cpu"; the root package onegpu imports it. It imports no unsafe.
package cpu

import (
	"context"
	"sync"

	"recursiveai.org/go/onegpu/driver"
)

func init() { driver.Register(backend{}) }

type backend struct{}

func (backend) Name() string     { return "cpu" }
func (backend) Available() error { return nil }

func (backend) Adapters() ([]driver.AdapterInfo, error) {
	return []driver.AdapterInfo{{Name: "Go CPU backend", Kind: driver.KindSoftware, APIVersion: "1.0.0"}}, nil
}

func (backend) Open(ctx context.Context, opts driver.OpenOptions) (driver.Device, error) {
	if err := ctx.Err(); err != nil {
		return nil, err
	}
	if opts.RequireValidation {
		// The CPU backend has no validation layer to require; its checks are the root's and always on.
		opts.RequireValidation = false
	}
	ad, _ := backend{}.Adapters()
	return &device{adapter: ad[0]}, nil
}

// capabilities are what the CPU backend commits to. Limits meet the Vulkan 1.3 required minimums the kit judges;
// subgroups are one invocation wide.
func capabilities() driver.Capabilities {
	return driver.Capabilities{
		PushConstants:         true,
		MaxSampleCount:        4,
		MaxTextureSize:        16384,
		MaxTextureSize3D:      2048,
		MaxArrayLayers:        2048,
		MaxResourceArrayCount: 1 << 16,
		Compute: driver.ComputeCapabilities{
			SubgroupSize:                 1,
			SubgroupMinSize:              1,
			SubgroupMaxSize:              1,
			SubgroupOps:                  driver.SubgroupBasic,
			ShaderFeatures:               driver.FeatureFloat64 | driver.FeatureInt64 | driver.FeatureInt16,
			MaxWorkgroupSize:             [3]uint32{1024, 1024, 64},
			MaxWorkgroupInvocations:      1024,
			MaxWorkgroupCount:            65535,
			MaxWorkgroupMemoryBytes:      32768,
			MaxStorageBufferBindingBytes: maxBinding,
			MaxBufferBytes:               maxBuffer,
			MaxStorageBuffersPerStage:    16,
			MaxBindGroups:                8,
			StorageBufferOffsetAlignment: 16,
		},
	}
}

// Buffer limits: host memory is the only bound, so buffers are capped well below the address space.
const (
	maxBuffer  = 1 << 30
	maxBinding = 1 << 30
)

type device struct {
	adapter driver.AdapterInfo
	mu      sync.Mutex
	used    uint64
	allocs  uint64
	closed  bool
}

type buffer struct {
	dev  *device
	data []byte
}

func (d *device) Adapter() driver.AdapterInfo       { return d.adapter }
func (d *device) Capabilities() driver.Capabilities { return capabilities() }

func (d *device) CreateBuffer(desc driver.BufferDesc) (driver.Buffer, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	if desc.Size > maxBuffer {
		return nil, driver.ErrOutOfMemory
	}
	b := &buffer{dev: d, data: make([]byte, desc.Size)}
	d.used += desc.Size
	d.allocs++
	return b, nil
}

func (b *buffer) Close() error {
	d := b.dev
	d.mu.Lock()
	defer d.mu.Unlock()
	if b.data != nil {
		d.used -= uint64(len(b.data))
		d.allocs--
		b.data = nil
	}
	return nil
}

func (d *device) Write(dst driver.Buffer, offset uint64, data []byte) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	copy(dst.(*buffer).data[offset:], data)
	return nil
}

// donePending is a read that finished before Read returned.
type donePending struct{ ch chan struct{} }

func (p donePending) Done() <-chan struct{} { return p.ch }
func (donePending) Err() error              { return nil }

var closedChan = func() chan struct{} { c := make(chan struct{}); close(c); return c }()

func (d *device) Read(src driver.Buffer, offset uint64, into []byte) (driver.Pending, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	copy(into, src.(*buffer).data[offset:])
	return donePending{closedChan}, nil
}

func (d *device) Submit(cmds []driver.Command) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	for _, c := range cmds {
		switch c := c.(type) {
		case driver.CopyBuffer:
			// copy handles overlapping ranges of one buffer like memmove; the root refuses overlap anyway.
			copy(c.Dst.(*buffer).data[c.DstOffset:c.DstOffset+c.Size], c.Src.(*buffer).data[c.SrcOffset:c.SrcOffset+c.Size])
		default:
			return driver.ErrCommandFailed
		}
	}
	return nil
}

func (d *device) WaitIdle(ctx context.Context) error { return ctx.Err() }

func (d *device) MemoryStats() driver.MemoryStats {
	d.mu.Lock()
	defer d.mu.Unlock()
	return driver.MemoryStats{ReservedBytes: d.used, UsedBytes: d.used, Allocations: d.allocs}
}

func (d *device) TakeValidationMessages() []string { return nil }

func (d *device) Close(bool) error {
	d.mu.Lock()
	d.closed = true
	d.mu.Unlock()
	return nil
}
