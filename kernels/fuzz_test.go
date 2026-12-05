package kernels_test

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

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

// FuzzKernelProblems fills the problem, operand and option structs of every family's Encode methods from the fuzz bytes
// with reflection, on the CPU backend, and records and runs the result. The property: no panic, no unbounded work, and
// either an error or a result. Buffers are small, so a problem that is accepted does bounded work.

type kfReader struct {
	b []byte
	i int
}

func (r *kfReader) u8() byte {
	if r.i >= len(r.b) {
		return 0
	}
	v := r.b[r.i]
	r.i++
	return v
}
func (r *kfReader) n(m int) int { return int(r.u8()) % m }
func (r *kfReader) u32() uint32 {
	return uint32(r.u8()) | uint32(r.u8())<<8 | uint32(r.u8())<<16 | uint32(r.u8())<<24
}

func (r *kfReader) int() int {
	switch r.u8() % 16 {
	case 0:
		return 0
	case 1:
		return 1
	case 2:
		return -1
	case 3:
		return 2
	case 4:
		return 3
	case 5:
		return 4
	case 6, 7, 8, 9:
		return 1 + r.n(16)
	case 10:
		return 1 + r.n(70)
	case 11:
		return r.n(300)
	case 12:
		return int(int32(r.u32()))
	case 13:
		return 1<<31 - 1
	case 14:
		return 1 << 31
	}
	return int(int64(r.u32()) << 16)
}

func (r *kfReader) float() float64 {
	switch r.u8() % 8 {
	case 0:
		return math.NaN()
	case 1:
		return math.Inf(1)
	case 2:
		return math.Inf(-1)
	case 3:
		return 0
	case 4:
		return 1
	}
	return float64(int8(r.u8())) / 8
}

var (
	kfOnce sync.Once
	kfDev  *onegpu.Device
	kfBufs []*onegpu.Buffer
)

func kfSetup(t testing.TB) {
	kfOnce.Do(func() {
		d, err := onegpu.Open(context.Background(), onegpu.WithBackend(onegpu.BackendCPU))
		if err != nil {
			t.Fatal(err)
		}
		kfDev = d
		for _, n := range []uint64{16, 256, 1024, 4096, 8192, 8192} {
			b, err := d.NewBuffer(onegpu.BufferDesc{Size: n, Usage: onegpu.DefaultComputeUsage | onegpu.BufferIndirect | onegpu.BufferUniform})
			if err != nil {
				t.Fatal(err)
			}
			kfBufs = append(kfBufs, b)
		}
	})
}

var (
	bufferType = reflect.TypeOf((*onegpu.Buffer)(nil))
	encType    = reflect.TypeOf((*onegpu.Encoder)(nil))
)

// kfFill sets v from the bytes. Depth bounds slices and nested structs.
func kfFill(r *kfReader, v reflect.Value, depth int) {
	switch v.Kind() {
	case reflect.Int, reflect.Int8, reflect.Int16, reflect.Int32, reflect.Int64:
		x := r.int()
		if v.Kind() != reflect.Int && v.Kind() != reflect.Int64 {
			x = int(int8(x))
		}
		v.SetInt(int64(x))
	case reflect.Uint, reflect.Uint8, reflect.Uint16, reflect.Uint32, reflect.Uint64:
		// Enumerations: mostly their small values, sometimes anything.
		if r.u8()%8 == 0 {
			v.SetUint(uint64(r.u32()))
		} else {
			v.SetUint(uint64(r.n(12)))
		}
	case reflect.Float32, reflect.Float64:
		v.SetFloat(r.float())
	case reflect.Bool:
		v.SetBool(r.u8()&1 == 1)
	case reflect.String:
		v.SetString(strings.Repeat("x", r.n(4)))
	case reflect.Slice:
		if depth > 3 {
			return
		}
		n := r.n(5)
		s := reflect.MakeSlice(v.Type(), n, n)
		for i := 0; i < n; i++ {
			kfFill(r, s.Index(i), depth+1)
		}
		v.Set(s)
	case reflect.Array:
		for i := 0; i < v.Len(); i++ {
			kfFill(r, v.Index(i), depth+1)
		}
	case reflect.Struct:
		if depth > 4 {
			return
		}
		for i := 0; i < v.NumField(); i++ {
			if f := v.Field(i); f.CanSet() {
				kfFill(r, f, depth+1)
			}
		}
	case reflect.Ptr:
		if v.Type() == bufferType {
			if k := r.n(len(kfBufs) + 2); k < len(kfBufs) {
				v.Set(reflect.ValueOf(kfBufs[k]))
			}
		}
	}
}

// kfFamilies construct each family in each mode and element type the constructors take.
var kfFamilies = []struct {
	name string
	make func(*onegpu.Device) (any, error)
}{
	{"gemm32", func(d *onegpu.Device) (any, error) { return kernels.NewGemm(d, kernels.Fast, kernels.Float32) }},
	{"gemm16d", func(d *onegpu.Device) (any, error) { return kernels.NewGemm(d, kernels.Deterministic, kernels.Float16) }},
	{"gemmbf", func(d *onegpu.Device) (any, error) { return kernels.NewGemm(d, kernels.Fast, kernels.BFloat16) }},
	{"conv", func(d *onegpu.Device) (any, error) { return kernels.NewConv(d) }},
	{"convint", func(d *onegpu.Device) (any, error) { return kernels.NewConvInteger(d) }},
	{"elementwise", func(d *onegpu.Device) (any, error) { return kernels.NewElementwise(d) }},
	{"gather", func(d *onegpu.Device) (any, error) { return kernels.NewGather(d) }},
	{"int8gemm", func(d *onegpu.Device) (any, error) { return kernels.NewInt8Gemm(d) }},
	{"integer", func(d *onegpu.Device) (any, error) { return kernels.NewInteger(d) }},
	{"layout", func(d *onegpu.Device) (any, error) { return kernels.NewLayout(d) }},
	{"norm", func(d *onegpu.Device) (any, error) { return kernels.NewNorm(d, kernels.Deterministic) }},
	{"pool", func(d *onegpu.Device) (any, error) { return kernels.NewPool(d) }},
	{"quant", func(d *onegpu.Device) (any, error) { return kernels.NewQuant(d) }},
	{"recurrent", func(d *onegpu.Device) (any, error) { return kernels.NewRecurrent(d, kernels.Fast) }},
	{"reduce", func(d *onegpu.Device) (any, error) { return kernels.NewReduce(d, kernels.Deterministic) }},
	{"resize", func(d *onegpu.Device) (any, error) { return kernels.NewResize(d) }},
	{"scatter", func(d *onegpu.Device) (any, error) { return kernels.NewScatter(d) }},
	{"softmax", func(d *onegpu.Device) (any, error) { return kernels.NewSoftmax(d, kernels.Fast) }},
	{"transpose", func(d *onegpu.Device) (any, error) { return kernels.NewTranspose(d) }},
	{"attention", func(d *onegpu.Device) (any, error) { return kernels.NewAttention(d, kernels.Fast) }},
}

var (
	kfMu       sync.Mutex
	kfInstance = map[int]any{}
	kfMethods  = map[int][]reflect.Method{}
)

func kfFamily(t testing.TB, i int) (reflect.Value, []reflect.Method) {
	kfMu.Lock()
	defer kfMu.Unlock()
	if _, ok := kfInstance[i]; !ok {
		f, err := kfFamilies[i].make(kfDev)
		if err != nil {
			t.Fatalf("%s: %v", kfFamilies[i].name, err)
		}
		kfInstance[i] = f
		ty := reflect.TypeOf(f)
		for m := 0; m < ty.NumMethod(); m++ {
			if strings.HasPrefix(ty.Method(m).Name, "Encode") {
				kfMethods[i] = append(kfMethods[i], ty.Method(m))
			}
		}
	}
	return reflect.ValueOf(kfInstance[i]), kfMethods[i]
}

func FuzzKernelProblems(f *testing.F) {
	f.Add([]byte{0, 0, 9, 9, 9, 9, 9, 9, 9, 9, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1})
	f.Add([]byte{3, 0, 9, 7, 8, 9, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1})
	f.Add([]byte{19, 0, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7})
	f.Fuzz(func(t *testing.T, data []byte) {
		kfSetup(t)
		r := &kfReader{b: data}
		fam, methods := kfFamily(t, r.n(len(kfFamilies)))
		if len(methods) == 0 {
			return
		}
		m := methods[r.n(len(methods))]
		done := make(chan error, 1)
		go func() {
			defer func() {
				if p := recover(); p != nil {
					done <- fmt.Errorf("panic in %s: %v", m.Name, p)
				}
			}()
			done <- kfCall(r, fam, m)
		}()
		select {
		case err := <-done:
			if err != nil {
				t.Fatal(err)
			}
		case <-time.After(20 * time.Second):
			t.Fatalf("%s ran for more than 20 s", m.Name)
		}
	})
}

// kfCall records one call with filled arguments and, when it was accepted, submits and waits.
func kfCall(r *kfReader, fam reflect.Value, m reflect.Method) error {
	ctx := context.Background()
	var callErr error
	err := kfDev.Run(ctx, func(enc *onegpu.Encoder) error {
		in := []reflect.Value{fam}
		for i := 1; i < m.Type.NumIn(); i++ {
			ty := m.Type.In(i)
			if ty == encType {
				in = append(in, reflect.ValueOf(enc))
				continue
			}
			v := reflect.New(ty).Elem()
			kfFill(r, v, 0)
			in = append(in, v)
		}
		out := m.Func.Call(in)
		if len(out) > 0 {
			if e, ok := out[len(out)-1].Interface().(error); ok && e != nil {
				callErr = e
				return e
			}
		}
		return nil
	})
	if err == nil || callErr != nil && errors.Is(err, callErr) {
		return nil
	}
	// A device error after an accepted recording means a validated problem failed to run.
	return fmt.Errorf("%s: accepted, then failed to run: %w", m.Name, err)
}
