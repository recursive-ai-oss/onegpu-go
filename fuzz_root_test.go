package onegpu_test

import (
	"context"
	"errors"
	"fmt"
	"math"
	"reflect"
	"strings"
	"sync"
	"testing"
	"time"

	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// Root-level fuzz targets on the CPU backend. The property is the one every public function owes: no panic, no
// unbounded work, and either a typed error or a result.

type rfReader struct {
	b []byte
	i int
}

func (r *rfReader) u8() byte {
	if r.i >= len(r.b) {
		return 0
	}
	v := r.b[r.i]
	r.i++
	return v
}
func (r *rfReader) n(m int) int { return int(r.u8()) % m }
func (r *rfReader) u32() uint32 {
	return uint32(r.u8()) | uint32(r.u8())<<8 | uint32(r.u8())<<16 | uint32(r.u8())<<24
}

// u64 picks small values most of the time and the edges of the range otherwise.
func (r *rfReader) u64() uint64 {
	switch r.u8() % 12 {
	case 0:
		return 0
	case 1:
		return math.MaxUint64
	case 2:
		return 1 << 32
	case 3:
		return uint64(r.u32())
	case 4:
		return math.MaxUint64 - uint64(r.n(8))
	}
	return uint64(r.n(40)) * 4
}

func (r *rfReader) u32v() uint32 {
	switch r.u8() % 10 {
	case 0:
		return 0
	case 1:
		return math.MaxUint32
	case 2:
		return r.u32()
	case 3:
		return 65536
	}
	return uint32(r.n(8))
}

var (
	rfOnce  sync.Once
	rfDev   *onegpu.Device
	rfAdd   *shader.Entry
	rfBufs  []*onegpu.Buffer
	rfUsage = []onegpu.BufferUsage{onegpu.BufferStorage | onegpu.BufferCopySrc | onegpu.BufferCopyDst, onegpu.BufferUniform | onegpu.BufferCopyDst,
		onegpu.DefaultComputeUsage | onegpu.BufferIndirect | onegpu.BufferUniform, onegpu.BufferVertex}
)

func rfSetup(t testing.TB) {
	rfOnce.Do(func() {
		d, err := onegpu.Open(context.Background(), onegpu.WithBackend(onegpu.BackendCPU))
		if err != nil {
			t.Fatal(err)
		}
		rfDev = d
		rfAdd = cmpShader(t, cmpAddSrc, "main")
		for i, n := range []uint64{16, 256, 4096, 1024} {
			b, err := d.NewBuffer(onegpu.BufferDesc{Size: n, Usage: rfUsage[min(i, 2)]})
			if err != nil {
				t.Fatal(err)
			}
			rfBufs = append(rfBufs, b)
		}
		b, err := d.NewBuffer(onegpu.BufferDesc{Size: 64, Usage: rfUsage[3]})
		if err != nil {
			t.Fatal(err)
		}
		rfBufs = append(rfBufs, b)
	})
}

// rfRun runs fn with a bound on its time and turns a panic into a failure of the input.
func rfRun(t *testing.T, name string, fn func() error) {
	done := make(chan error, 1)
	go func() {
		defer func() {
			if p := recover(); p != nil {
				done <- fmt.Errorf("panic in %s: %v", name, p)
			}
		}()
		done <- fn()
	}()
	select {
	case err := <-done:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(20 * time.Second):
		t.Fatalf("%s ran for more than 20 s", name)
	}
}

// rfMutate returns b changed by a few byte edits or cut short.
func rfMutate(r *rfReader, b []byte) []byte {
	out := append([]byte(nil), b...)
	switch r.u8() % 6 {
	case 0:
		return out
	case 1:
		return out[:r.n(len(out)+1)*len(out)/256]
	case 2:
		return nil
	}
	for k := 0; k < 1+r.n(4) && len(out) > 0; k++ {
		out[(int(r.u32())&0x7fffffff)%len(out)] = r.u8()
	}
	return out
}

func rfFill(r *rfReader, v reflect.Value, depth int) {
	switch v.Kind() {
	case reflect.Uint8, reflect.Uint16, reflect.Uint32, reflect.Uint64, reflect.Uint:
		if r.u8()%4 == 0 {
			v.SetUint(r.u64())
		} else {
			v.SetUint(uint64(r.n(8)))
		}
	case reflect.Int, reflect.Int32, reflect.Int64, reflect.Int8, reflect.Int16:
		v.SetInt(int64(int8(r.u8())))
	case reflect.Bool:
		v.SetBool(r.u8()&1 == 1)
	case reflect.String:
		v.SetString(strings.Repeat("a", r.n(5)))
	case reflect.Slice:
		if depth > 2 {
			return
		}
		n := r.n(4)
		s := reflect.MakeSlice(v.Type(), n, n)
		for i := 0; i < n; i++ {
			rfFill(r, s.Index(i), depth+1)
		}
		v.Set(s)
	case reflect.Array:
		for i := 0; i < v.Len(); i++ {
			rfFill(r, v.Index(i), depth+1)
		}
	case reflect.Struct:
		if depth > 3 {
			return
		}
		for i := 0; i < v.NumField(); i++ {
			if f := v.Field(i); f.CanSet() {
				rfFill(r, f, depth+1)
			}
		}
	}
}

// rfEntry returns a copy of the add shader's entry with some fields and blobs changed.
func rfEntry(r *rfReader) *shader.Entry {
	e := *rfAdd
	e.Used = append([]shader.Resource(nil), rfAdd.Used...)
	for i := range e.Blobs {
		if r.u8()%2 == 0 {
			e.Blobs[i] = rfMutate(r, e.Blobs[i])
		}
	}
	ev := reflect.ValueOf(&e).Elem()
	for _, name := range []string{"Workgroup", "Features", "Subgroups", "SpecConstantIDs", "VertexStride", "Stage"} {
		if r.u8()%3 == 0 {
			rfFill(r, ev.FieldByName(name), 0)
		}
	}
	for i := range e.Used {
		if r.u8()%3 == 0 {
			rv := reflect.ValueOf(&e.Used[i]).Elem()
			rfFill(r, rv.Field(r.n(rv.NumField())), 0)
		}
	}
	if r.u8()%4 == 0 {
		e.Push = &shader.PushBlock{Name: "pc", Size: r.u32v(), Stages: shader.StagesCompute}
	}
	if r.u8()%6 == 0 {
		e.Used = append(e.Used, e.Used...)
	}
	return &e
}

// FuzzRootAdmission changes the interface and the code a shader carries and makes modules, layouts, pipelines and
// kernels from it: the checks against the device and between layout and shader must refuse, not panic.
func FuzzRootAdmission(f *testing.F) {
	f.Add([]byte{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0})
	f.Add([]byte{5, 1, 9, 9, 3, 3, 3, 4, 4, 4, 7, 7, 7, 7, 1, 2, 3, 4, 5, 6})
	f.Add([]byte{2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2})
	f.Fuzz(func(t *testing.T, data []byte) {
		rfSetup(t)
		r := &rfReader{b: data}
		rfRun(t, "admission", func() error {
			e := rfEntry(r)
			if m, err := rfDev.NewShaderModule(e); err == nil {
				if desc, err := onegpu.LayoutOf([]onegpu.Shader{e}, onegpu.LayoutOptions{Dynamic: [][2]uint32{{r.u32v(), r.u32v()}}}); err == nil {
					if l, err := rfDev.NewPipelineLayout(desc); err == nil {
						if p, err := rfDev.NewComputePipeline(onegpu.ComputePipelineDesc{Layout: l, Shader: m, RequireFullSubgroups: r.u8()&1 == 1, RequiredSubgroupSize: r.u32v()}); err == nil {
							_ = p.Close()
						}
						_ = l.Close()
					}
				}
				_ = m.Close()
			}
			if k, err := rfDev.NewKernel(e, onegpu.WithKernelSubgroupSize(r.u32v()), onegpu.WithKernelDynamic(r.u32v(), r.u32v())); err == nil {
				_ = k.Close()
			}
			// A layout written by hand, with arbitrary bindings.
			var bs []onegpu.Binding
			for i := 0; i < r.n(5); i++ {
				bs = append(bs, onegpu.Binding{Set: r.u32v(), Binding: r.u32v(), Count: r.u32v(), Kind: onegpu.BindingKind(r.n(8)), Dynamic: r.u8()&1 == 1, Stages: onegpu.Stages(r.n(9))})
			}
			if l, err := rfDev.NewPipelineLayout(onegpu.PipelineLayoutDesc{Bindings: bs, Push: onegpu.PushRange{Size: r.u32v(), Stages: onegpu.Stages(r.n(9))}}); err == nil {
				_ = l.Close()
			}
			return nil
		})
	})
}

// FuzzRootDispatch binds ranges of buffers to the add kernel with arbitrary offsets and sizes and records passes with
// arbitrary dynamic offsets, push data, group counts and indirect arguments, then submits what was accepted.
func FuzzRootDispatch(f *testing.F) {
	f.Add([]byte{1, 1, 0, 0, 0, 0, 0, 1, 1, 3, 1, 0, 0, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0})
	f.Add([]byte{0, 5, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3})
	f.Fuzz(func(t *testing.T, data []byte) {
		rfSetup(t)
		r := &rfReader{b: data}
		rfRun(t, "dispatch", func() error {
			k, err := rfDev.NewKernel(rfAdd)
			if err != nil {
				return fmt.Errorf("the add kernel: %w", err)
			}
			defer k.Close()
			entry := func(binding uint32) onegpu.BindEntry {
				b := rfBufs[r.n(len(rfBufs))]
				if r.u8()%16 == 0 {
					b = nil
				}
				return onegpu.BufferRangeEntry(binding, b, r.u64(), r.u64())
			}
			var g *onegpu.BindGroup
			if r.u8()%8 != 0 {
				if g, err = k.NewBindGroup(r.u32v()%3, entry(r.u32v()%3), entry(r.u32v()%3)); err != nil {
					g = nil
				}
			}
			if g == nil {
				if g, err = k.NewBindGroup(0, entry(0), entry(1)); err != nil {
					// Retry with whole buffers so the pass is exercised.
					g, err = k.NewBindGroup(0, onegpu.BufferEntry(0, rfBufs[2]), onegpu.BufferEntry(1, rfBufs[2]))
					if err != nil {
						return fmt.Errorf("a plain bind group: %w", err)
					}
				}
			}
			defer g.Close()
			run := rfDev.Run(context.Background(), func(enc *onegpu.Encoder) error {
				p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
				if err != nil {
					return nil
				}
				for step := 0; step < 1+r.n(6); step++ {
					switch r.n(5) {
					case 0:
						_ = p.SetPipeline(k.Pipeline())
					case 1:
						var offs []uint32
						for i := 0; i < r.n(3); i++ {
							offs = append(offs, r.u32v())
						}
						_ = p.SetBindGroup(r.u32v()%3, g, offs...)
					case 2:
						data := make([]byte, r.n(24))
						_ = p.SetPushConstants(r.u32v(), data)
					case 3:
						// Counts are small or over the device limit: a count in between is real work.
						c := func() uint32 {
							if r.u8()%6 == 0 {
								return 65536 + uint32(r.n(5))
							}
							return uint32(r.n(4))
						}
						_ = p.Dispatch(c(), c(), c())
					case 4:
						_ = p.DispatchIndirect(rfBufs[r.n(len(rfBufs))], r.u64())
					}
				}
				_ = p.End()
				return nil
			})
			if run != nil && !errors.Is(run, onegpu.ErrMisuse) && !errors.Is(run, onegpu.ErrCommandFailed) {
				var se *onegpu.ShapeError
				var ue *onegpu.UnsupportedError
				if !errors.As(run, &se) && !errors.As(run, &ue) {
					return fmt.Errorf("an untyped error: %w", run)
				}
			}
			return nil
		})
	})
}

// FuzzRootEnv sets the ONEGPU_* variables to arbitrary text and opens a device: a variable that makes no sense is an
// error that names it, never a panic.
func FuzzRootEnv(f *testing.F) {
	f.Add("cpu", "software", "5", "1", "0")
	f.Add("", "", "inf", "true", "1")
	f.Add("vulkan\x00", "\xff", "1e400", "TRUE", "")
	f.Add("CPU", "CPU", "-1", "yes", "x")
	f.Fuzz(func(t *testing.T, backend, adapter, lost, validation, optional string) {
		if strings.ContainsRune(backend+adapter+lost+validation+optional, 0) {
			return // the process environment cannot hold a NUL
		}
		// A named backend other than the CPU one would open a real GPU API; the point here is the parsing.
		switch strings.TrimSpace(strings.ToLower(backend)) {
		case "vulkan", "metal", "d3d12", "webgpu", "":
			return
		}
		t.Setenv("ONEGPU_BACKEND", backend)
		t.Setenv("ONEGPU_ADAPTER", adapter)
		t.Setenv("ONEGPU_DEVICE_LOST_TIMEOUT", lost)
		t.Setenv("ONEGPU_VALIDATION", validation)
		t.Setenv("ONEGPU_VALIDATION_OPTIONAL", optional)
		rfRun(t, "open", func() error {
			ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
			defer cancel()
			d, err := onegpu.Open(ctx)
			if err == nil {
				_ = d.Close()
			}
			_, _ = onegpu.Adapters(ctx, onegpu.BackendCPU)
			return nil
		})
	})
}
