// Package cpu is the pure-Go backend: a device whose "GPU" is the host, behind the same [driver] interface as the
// hardware backends. It is always available, has one adapter of kind software, and runs every submission to
// completion before returning, so its results are the same on every platform. A shader that never finishes does not
// hold the caller for ever: the submission's context, a loss or close of the device, and an execution budget (an
// invocation may take at most 2^31 branches, 2^26 in a vertex or pixel shader) each end it; see stop.go.
//
// The package registers itself under the name "cpu"; the root package onegpu imports it. It imports no unsafe.
package cpu

import (
	"context"
	"encoding/binary"
	"sync"
	"sync/atomic"

	"recursiveai.org/go/onegpu/driver"
)

func init() { driver.Register(backend{}) }

// subgroupSize is the width of a subgroup: 32 consecutive invocations of a workgroup.
const subgroupSize = 32

type backend struct{}

func (backend) Name() string     { return "cpu" }
func (backend) Available() error { return nil }

func (backend) Adapters() ([]driver.AdapterInfo, error) {
	return []driver.AdapterInfo{{Name: "Go CPU backend", Kind: driver.AdapterSoftware, APIVersion: "1.0.0"}}, nil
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
// a subgroup is 32 consecutive invocations of a workgroup.
func capabilities() driver.Capabilities {
	return driver.Capabilities{
		CodeTargets:           1 << driver.CodeIR,
		PushConstants:         true,
		MultiDrawIndirect:     true,
		IndirectFirstInstance: true,
		DepthClamp:            true,
		DepthBiasClamp:        true,
		FillModeNonSolid:      true,
		MaxSampleCount:        4,
		MaxTextureSize:        16384,
		MaxTextureSize3D:      2048,
		MaxArrayLayers:        2048,
		MaxResourceArrayCount: 1 << 16,
		MaxAnisotropy:         16,
		Compute: driver.ComputeCapabilities{
			SubgroupSize:    subgroupSize,
			SubgroupMinSize: subgroupSize,
			SubgroupMaxSize: subgroupSize,
			FullSubgroups:   true,
			SubgroupOps:     driver.SubgroupBasic | driver.SubgroupVote | driver.SubgroupArithmetic | driver.SubgroupBallot | driver.SubgroupShuffle | driver.SubgroupQuad,
			ShaderFeatures: driver.FeatureFloat16 | driver.FeatureFloat64 | driver.FeatureInt16 | driver.FeatureInt64 | driver.FeatureStorageBuffer16 |
				driver.FeatureUniformBuffer16 | driver.FeaturePushConstant16 | driver.FeatureIntegerDotProduct,
			Integer8:                     true,
			Int8DotProduct:               true,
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
	// run is the stop signal of the submission in progress; see stop.go.
	run    atomic.Pointer[runState]
	dead   atomic.Pointer[driver.LostInfo] // set once the device is lost or closing: no further work runs
	mu     sync.Mutex
	used   uint64
	allocs uint64
	closed bool
}

// buffer holds its bytes as little-endian 32-bit words so shaders can use atomics on them; size is the byte size.
type buffer struct {
	dev   *device
	words []uint32
	size  uint64
}

func (d *device) Adapter() driver.AdapterInfo       { return d.adapter }
func (d *device) Capabilities() driver.Capabilities { return capabilities() }

func (d *device) CreateBuffer(desc driver.BufferDesc) (driver.Buffer, error) {
	d.mu.Lock()
	defer d.mu.Unlock()
	if desc.Size > maxBuffer {
		return nil, driver.ErrOutOfMemory
	}
	b := &buffer{dev: d, words: make([]uint32, (desc.Size+3)/4), size: desc.Size}
	d.used += desc.Size
	d.allocs++
	return b, nil
}

func (b *buffer) Close() error {
	d := b.dev
	d.mu.Lock()
	defer d.mu.Unlock()
	if b.words != nil {
		d.used -= b.size
		d.allocs--
		b.words = nil
	}
	return nil
}

func (d *device) Write(dst driver.Buffer, offset uint64, data []byte) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	putBytes(dst.(*buffer).words, offset, data)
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
	getBytes(src.(*buffer).words, offset, into)
	return donePending{closedChan}, nil
}

func (d *device) Submit(cmds []driver.Command) error {
	return d.SubmitContext(context.Background(), cmds)
}

// submit runs the commands; d.mu is held.
func (d *device) submit(rs *runState, cmds []driver.Command) error {
	for _, c := range cmds {
		switch c := c.(type) {
		case driver.CopyBuffer:
			// The root refuses overlapping ranges of one buffer, so a temporary copy is only for alignment.
			tmp := make([]byte, c.Size)
			getBytes(c.Src.(*buffer).words, c.SrcOffset, tmp)
			putBytes(c.Dst.(*buffer).words, c.DstOffset, tmp)
		case driver.ComputePass:
			if err := d.runPass(rs, c); err != nil {
				return err
			}
		case driver.RenderPass:
			if err := d.runRender(rs, c); err != nil {
				return err
			}
		default:
			if ok, err := d.submitTexture(c); err != nil || !ok {
				if err == nil {
					err = driver.ErrCommandFailed
				}
				return err
			}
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

// putBytes copies data into the words at byte offset off.
func putBytes(w []uint32, off uint64, data []byte) {
	for len(data) > 0 {
		i, sh := off>>2, (off&3)*8
		if sh == 0 && len(data) >= 4 {
			w[i] = binary.LittleEndian.Uint32(data)
			data, off = data[4:], off+4
			continue
		}
		w[i] = w[i]&^(0xff<<sh) | uint32(data[0])<<sh
		data, off = data[1:], off+1
	}
}

// getBytes copies len(into) bytes starting at byte offset off out of the words.
func getBytes(w []uint32, off uint64, into []byte) {
	for len(into) > 0 {
		i, sh := off>>2, (off&3)*8
		if sh == 0 && len(into) >= 4 {
			binary.LittleEndian.PutUint32(into, w[i])
			into, off = into[4:], off+4
			continue
		}
		into[0] = byte(w[i] >> sh)
		into, off = into[1:], off+1
	}
}
