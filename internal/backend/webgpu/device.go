//go:build js && wasm

package webgpu

import (
	"context"
	"sync"
	"syscall/js"

	"recursiveai.org/go/onegpu/driver"
)

// GPUBufferUsage flags (WebGPU 5.1).
const (
	bufMapRead  = 1
	bufCopySrc  = 4
	bufCopyDst  = 8
	bufIndex    = 16
	bufVertex   = 32
	bufUniform  = 64
	bufStorage  = 128
	bufIndirect = 256
)

// pushRingBytes is the size of the push-constant ring; one submission may use it once.
const pushRingBytes = 16 << 20

// bigBuffer is the size from which a buffer's creation is watched for an out-of-memory error.
const bigBuffer = 16 << 20

type device struct {
	adapter driver.AdapterInfo
	dev     js.Value
	queue   js.Value
	feats   map[string]bool
	caps    driver.Capabilities
	onLost  func(driver.LostInfo)

	mu      sync.Mutex
	closing bool
	lost    *driver.LostInfo
	msgs    []string
	funcs   []js.Func

	ring    js.Value
	ringGen int
	ringOff uint64

	bgls  map[string]*bgl
	reads sync.WaitGroup // reads in flight; Close lets them finish
	mips  *mipGen
	mips3 *mipGen
	rp    *repacker
}

func (backend) Open(ctx context.Context, opts driver.OpenOptions) (dd driver.Device, err error) {
	defer catch(&err)
	es, err := probeAdapters(ctx)
	if err != nil {
		return nil, err
	}
	if opts.Adapter < 0 || opts.Adapter >= len(es) {
		return nil, errf("no adapter %d", opts.Adapter)
	}
	e := es[opts.Adapter]
	var adapter js.Value
	if e.fallback {
		adapter, err = await(ctx, navigatorGPU().Call("requestAdapter", obj("forceFallbackAdapter", true)))
	} else {
		adapter, err = await(ctx, navigatorGPU().Call("requestAdapter"))
	}
	if err != nil {
		return nil, err
	}
	if adapter.IsNull() || adapter.IsUndefined() {
		return nil, errf("the browser no longer offers the adapter %q", e.info.Name)
	}
	feats := map[string]bool{}
	var req []any
	af := adapter.Get("features")
	for _, f := range wantedFeatures {
		if af.Call("has", f).Bool() {
			req = append(req, f)
			feats[f] = true
		}
	}
	desc := obj("requiredFeatures", js.ValueOf(req), "requiredLimits", requestedLimits(adapter))
	dev, err := await(ctx, adapter.Call("requestDevice", desc))
	if err != nil {
		return nil, err
	}
	d := &device{adapter: e.info, dev: dev, queue: dev.Get("queue"), feats: feats, onLost: opts.OnLost, bgls: map[string]*bgl{}}
	d.caps = capabilitiesOf(dev, feats)
	d.ring = d.newRing()
	// Validation errors that no error scope caught are collected for TakeValidationMessages.
	errFn := js.FuncOf(func(_ js.Value, a []js.Value) any {
		msg := "uncaptured error"
		if len(a) > 0 {
			if er := a[0].Get("error"); !er.IsUndefined() {
				msg = (&jsError{er}).Error()
			}
		}
		d.mu.Lock()
		d.msgs = append(d.msgs, msg)
		d.mu.Unlock()
		return nil
	})
	dev.Call("addEventListener", "uncapturederror", errFn)
	lostFn := js.FuncOf(func(_ js.Value, a []js.Value) any {
		info := driver.LostInfo{Reason: driver.LostUnknown, Msg: "the device was lost"}
		if len(a) > 0 {
			if r := a[0].Get("reason"); r.Type() == js.TypeString && r.String() == "destroyed" {
				info.Reason = driver.LostDestroyed
			} else {
				info.Reason = driver.LostReported
			}
			if m := a[0].Get("message"); m.Type() == js.TypeString {
				info.Msg = m.String()
			}
		}
		d.mu.Lock()
		if d.closing || d.lost != nil {
			d.mu.Unlock()
			return nil
		}
		d.lost = &info
		cb := d.onLost
		d.mu.Unlock()
		if cb != nil {
			go cb(info)
		}
		return nil
	})
	dev.Get("lost").Call("then", lostFn)
	d.funcs = append(d.funcs, errFn, lostFn)
	return d, nil
}

func (d *device) newRing() js.Value {
	d.ringGen++
	d.ringOff = 0
	return d.dev.Call("createBuffer", obj("size", pushRingBytes, "usage", bufUniform|bufCopyDst, "label", "onegpu push ring"))
}

func (d *device) Adapter() driver.AdapterInfo       { return d.adapter }
func (d *device) Capabilities() driver.Capabilities { return d.caps }

// lostErr returns the loss error when the device is lost.
func (d *device) lostErr(op string) error {
	d.mu.Lock()
	defer d.mu.Unlock()
	if d.lost == nil {
		return nil
	}
	i := *d.lost
	i.Op = op
	return &driver.LostError{Info: i}
}

// scope runs f between pushErrorScope and popErrorScope of the given filter and returns the scope's error message ("" when none).
func (d *device) scope(filter string, f func()) (string, error) {
	d.dev.Call("pushErrorScope", filter)
	f()
	v, err := awaitBG(d.dev.Call("popErrorScope"))
	if err != nil {
		return "", err
	}
	if v.IsNull() || v.IsUndefined() {
		return "", nil
	}
	m := v.Get("message")
	if m.Type() == js.TypeString {
		return m.String(), nil
	}
	return "error", nil
}

type buffer struct {
	dev    *device
	js     js.Value
	size   uint64 // logical size
	gpu    uint64 // allocated size, a multiple of 4
	closed bool
}

func bufferUsage(u driver.BufferUsage) int {
	f := bufCopySrc | bufCopyDst | bufStorage // storage lets the repacking pass read and write any buffer
	for _, m := range [...]struct {
		u driver.BufferUsage
		f int
	}{{driver.BufferVertex, bufVertex}, {driver.BufferIndex, bufIndex}, {driver.BufferUniform, bufUniform}, {driver.BufferStorage, bufStorage}, {driver.BufferIndirect, bufIndirect}} {
		if u&m.u != 0 {
			f |= m.f
		}
	}
	return f
}

func (d *device) CreateBuffer(desc driver.BufferDesc) (b driver.Buffer, err error) {
	defer catch(&err)
	if e := d.lostErr("CreateBuffer"); e != nil {
		return nil, e
	}
	gpu := roundUp(desc.Size, 4)
	if gpu < 4 {
		gpu = 4
	}
	var jb js.Value
	mk := func() {
		jb = d.dev.Call("createBuffer", obj("size", float64(gpu), "usage", bufferUsage(desc.Usage), "label", desc.Label))
	}
	if gpu >= bigBuffer {
		msg, err := d.scope("out-of-memory", mk)
		if err != nil {
			return nil, err
		}
		if msg != "" {
			if jb.Truthy() {
				jb.Call("destroy")
			}
			return nil, errf("%w: %s", driver.ErrOutOfMemory, msg)
		}
	} else {
		mk()
	}
	return &buffer{dev: d, js: jb, size: desc.Size, gpu: gpu}, nil
}

func (b *buffer) Close() error {
	if !b.closed {
		b.closed = true
		b.js.Call("destroy")
	}
	return nil
}

// byteGranularity is the refusal for a write that is not in whole four-byte words (WebGPU 3.6.4, GPUQueue.writeBuffer).
func byteGranularity(op string, offset, n uint64) error {
	return &driver.UnsupportedError{Capability: driver.CapabilityByteGranularity, Detail: "expected offset and size in multiples of 4 bytes; actual " + op + ": offset " + u64(offset) + ", size " + u64(n)}
}

func u64(n uint64) string { return js.Global().Get("String").Invoke(float64(n)).String() }

func (d *device) Write(dst driver.Buffer, offset uint64, data []byte) (err error) {
	defer catch(&err)
	if e := d.lostErr("Write"); e != nil {
		return e
	}
	b := dst.(*buffer)
	if offset%4 != 0 || (len(data)%4 != 0 && offset+uint64(len(data)) != b.size) {
		return byteGranularity("Write", offset, uint64(len(data)))
	}
	if len(data)%4 != 0 { // a tail that ends at the logical end: the allocation has room for the padding
		pad := make([]byte, roundUp(uint64(len(data)), 4))
		copy(pad, data)
		data = pad
	}
	if len(data) == 0 {
		return nil
	}
	d.queue.Call("writeBuffer", b.js, float64(offset), toJSBytes(data))
	return nil
}

// readPending is a read in flight.
type readPending struct {
	done chan struct{}
	err  error
}

func (p *readPending) Done() <-chan struct{} { return p.done }
func (p *readPending) Err() error            { return p.err }

func (d *device) Read(src driver.Buffer, offset uint64, into []byte) (pp driver.Pending, err error) {
	defer catch(&err)
	if e := d.lostErr("Read"); e != nil {
		return nil, e
	}
	b := src.(*buffer)
	start := offset &^ 3
	end := roundUp(offset+uint64(len(into)), 4)
	p := &readPending{done: make(chan struct{})}
	if len(into) == 0 {
		close(p.done)
		return p, nil
	}
	stage := d.dev.Call("createBuffer", obj("size", float64(end-start), "usage", bufMapRead|bufCopyDst, "label", "onegpu readback"))
	enc := d.dev.Call("createCommandEncoder")
	enc.Call("copyBufferToBuffer", b.js, float64(start), stage, 0, float64(end-start))
	d.queue.Call("submit", arr(enc.Call("finish")))
	mapped := stage.Call("mapAsync", 1)
	skip := int(offset - start)
	d.reads.Add(1)
	go func() {
		defer d.reads.Done()
		defer close(p.done)
		if _, err := awaitBG(mapped); err != nil {
			p.err = d.readFailed(err)
			return
		}
		func() {
			defer catch(&p.err)
			rng := stage.Call("getMappedRange")
			view := uint8Array.New(rng, skip, len(into))
			js.CopyBytesToGo(into, view)
			stage.Call("unmap")
			stage.Call("destroy")
		}()
	}()
	return p, nil
}

// readFailed turns a failed map into the loss error when the device was lost under it.
func (d *device) readFailed(err error) error {
	tick()
	if e := d.lostErr("Read"); e != nil {
		return e
	}
	return err
}

func (d *device) WaitIdle(ctx context.Context) (err error) {
	defer catch(&err)
	if e := d.lostErr("WaitIdle"); e != nil {
		return e
	}
	_, err = await(ctx, d.queue.Call("onSubmittedWorkDone"))
	if err != nil {
		if ctx.Err() != nil {
			return ctx.Err()
		}
		if e := d.lostErr("WaitIdle"); e != nil {
			return e
		}
	}
	return err
}

// MemoryStats is zeros: WebGPU keeps no tally.
func (d *device) MemoryStats() driver.MemoryStats { return driver.MemoryStats{} }

func (d *device) TakeValidationMessages() []string {
	if !d.closing {
		func() {
			var ignored error
			defer catch(&ignored) // a script error here (a page that is going away) loses no message; only a bug panics
			_, _ = awaitBG(d.queue.Call("onSubmittedWorkDone"))
		}()
	}
	tick()
	d.mu.Lock()
	defer d.mu.Unlock()
	m := d.msgs
	d.msgs = nil
	return m
}

func (d *device) Close(bool) (err error) {
	defer catch(&err)
	d.mu.Lock()
	if d.closing {
		d.mu.Unlock()
		return nil
	}
	d.closing = true
	d.mu.Unlock()
	d.reads.Wait() // a read in flight finishes (or fails with the loss) before the device goes
	d.dev.Call("destroy")
	return nil
}

// fixStorageAccess adapts the shader text to what the device's storage formats allow (see writeOnlyStorage).
func (d *device) fixStorageAccess(src string) string {
	if d.feats["texture-formats-tier1"] {
		return src // the feature gives read-write access to more formats
	}
	return writeOnlyStorage(src)
}
