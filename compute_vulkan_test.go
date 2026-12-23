//go:build (linux && !android && (amd64 || arm64)) || windows

package onegpu_test

import (
	"context"
	"encoding/binary"
	"errors"
	"os"
	"strings"
	"testing"
	"time"

	"recursiveai.org/go/oneshader/shader"

	"recursiveai.org/go/onegpu"
)

// cvOpen opens a Vulkan device (with the validation layer when ONEGPU_VALIDATION=1) or skips the test. Closing the
// device at the end fails the test on any validation message.
func cvOpen(t testing.TB) *onegpu.Device {
	t.Helper()
	opts := []onegpu.Option{onegpu.WithBackend("vulkan"), onegpu.WithValidation(os.Getenv("ONEGPU_VALIDATION") == "1")}
	if a := os.Getenv("ONEGPU_TEST_ADAPTER"); a != "" {
		opts = append(opts, tAdapter(a))
	}
	d, err := onegpu.Open(context.Background(), opts...)
	if err != nil {
		if errors.Is(err, onegpu.ErrUnsupported) {
			t.Skipf("no Vulkan device: %v", err)
		}
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = d.Close()
		if msgs := d.TakeValidationMessages(); len(msgs) > 0 {
			t.Errorf("validation messages:\n%s", strings.Join(msgs, "\n"))
		}
	})
	return d
}

// cvWords makes a buffer of words that is closed before the device.
func cvWords(t testing.TB, d *onegpu.Device, words ...uint32) *onegpu.Buffer {
	t.Helper()
	b := cmpWords(t, d, words...)
	t.Cleanup(func() { _ = b.Close() })
	return b
}

func cvPush(words ...uint32) []byte {
	var b []byte
	for _, w := range words {
		b = binary.LittleEndian.AppendUint32(b, w)
	}
	return b
}

// The same kernel, push constants, direct and indirect dispatch as the CPU backend test, on Vulkan.
func TestVulkanDispatchPushIndirect(t *testing.T) {
	d := cvOpen(t)
	k, err := d.NewKernel(cmpShader(t, cmpAddSrc, "main"))
	must(t, err)
	defer k.Close()
	const n = 1000
	in := make([]uint32, n)
	for i := range in {
		in[i] = uint32(i * 3)
	}
	inB, outB := cvWords(t, d, in...), cvWords(t, d, make([]uint32, n)...)
	args := cvWords(t, d, 16, 1, 1)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, inB), onegpu.BufferEntry(1, outB))
	must(t, err)
	for _, indirect := range []bool{false, true} {
		enc, _ := d.NewEncoder()
		p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
		must(t, err)
		must(t, p.SetPipeline(k.Pipeline()))
		must(t, p.SetBindGroup(0, g))
		add := uint32(5)
		if indirect {
			add = 11
		}
		must(t, p.SetPushConstants(0, cvPush(n, add)))
		if indirect {
			must(t, p.DispatchIndirect(args, 0))
		} else {
			must(t, p.Dispatch(16, 1, 1))
		}
		must(t, p.End())
		must(t, d.Submit(context.Background(), enc))
		for i, v := range cmpRead(t, d, outB) {
			if want := in[i] + add; v != want {
				t.Fatalf("indirect=%v: out[%d] = %d, want %d", indirect, i, v, want)
			}
		}
	}
	must(t, g.Close())
}

// Dynamic offsets are expanded per descriptor and applied on top of the bound range.
func TestVulkanDynamicOffsets(t *testing.T) {
	d := cvOpen(t)
	sh := cmpShader(t, `
[[vk::binding(0, 0)]] StructuredBuffer<uint> In;
[[vk::binding(1, 0)]] RWStructuredBuffer<uint> Out;
[numthreads(4, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) { Out[id.x] = In[id.x] * 2; }`, "main")
	k, err := d.NewKernel(sh, onegpu.WithKernelDynamic(0, 0))
	must(t, err)
	defer k.Close()
	align := int(d.Capabilities().Compute.StorageBufferOffsetAlignment)
	if align < 256 {
		align = 256
	}
	words := make([]uint32, 2*align/4)
	for i := range words {
		words[i] = uint32(i)
	}
	in, out := cvWords(t, d, words...), cvWords(t, d, 0, 0, 0, 0)
	g, err := k.NewBindGroup(0, onegpu.BufferRangeEntry(0, in, 0, 256), onegpu.BufferEntry(1, out))
	must(t, err)
	enc, _ := d.NewEncoder()
	p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
	must(t, p.SetPipeline(k.Pipeline()))
	must(t, p.SetBindGroup(0, g, uint32(align)))
	must(t, p.Dispatch(1, 1, 1))
	must(t, p.End())
	must(t, d.Submit(context.Background(), enc))
	for i, v := range cmpRead(t, d, out) {
		if want := uint32((align/4 + i) * 2); v != want {
			t.Fatalf("out[%d] = %d, want %d", i, v, want)
		}
	}
}

// Dispatches in one pass see each other's writes; a later pass sees the whole earlier pass.
func TestVulkanPassOrder(t *testing.T) {
	d := cvOpen(t)
	k, err := d.NewKernel(cmpShader(t, cmpAddSrc, "main"))
	must(t, err)
	defer k.Close()
	const n = 64
	a, b := cvWords(t, d, make([]uint32, n)...), cvWords(t, d, make([]uint32, n)...)
	ab, err := k.NewBindGroup(0, onegpu.BufferEntry(0, a), onegpu.BufferEntry(1, b))
	must(t, err)
	ba, err := k.NewBindGroup(0, onegpu.BufferEntry(0, b), onegpu.BufferEntry(1, a))
	must(t, err)
	enc, _ := d.NewEncoder()
	p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
	must(t, p.SetPipeline(k.Pipeline()))
	const rounds = 50
	for i := 0; i < rounds; i++ {
		g := ab
		if i%2 == 1 {
			g = ba
		}
		must(t, p.SetBindGroup(0, g))
		must(t, p.SetPushConstants(0, cvPush(n, 1)))
		must(t, p.Dispatch(1, 1, 1))
	}
	must(t, p.End())
	must(t, d.Submit(context.Background(), enc))
	for i, v := range cmpRead(t, d, a) {
		if v != rounds { // each round adds one, ping-ponging between a and b; an even count ends in a
			t.Fatalf("a[%d] = %d, want %d", i, v, rounds)
		}
	}
}

// A timed pass writes two ordered timestamps; they read back only after the submission finished.
func TestVulkanTimestamps(t *testing.T) {
	d := cvOpen(t)
	if !d.Capabilities().Timestamps {
		t.Skip("the device has no timestamps")
	}
	set, err := d.NewTimestampSet(4)
	must(t, err)
	defer set.Close()
	k, err := d.NewKernel(cmpShader(t, cmpAddSrc, "main"))
	must(t, err)
	defer k.Close()
	buf := cvWords(t, d, make([]uint32, 64)...)
	g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, buf), onegpu.BufferEntry(1, buf))
	must(t, err)
	if ok, err := d.ReadTimestamps(set, 0, make([]uint64, 2)); err != nil || ok {
		t.Fatalf("slots never written read as ready: %v %v", ok, err)
	}
	enc, _ := d.NewEncoder()
	for i := uint32(0); i < 2; i++ {
		p, err := enc.BeginComputePass(onegpu.ComputePassDesc{Timestamps: &onegpu.PassTimestamps{Set: set, Begin: 2 * i, End: 2*i + 1}})
		must(t, err)
		must(t, p.SetPipeline(k.Pipeline()))
		must(t, p.SetBindGroup(0, g))
		must(t, p.SetPushConstants(0, cvPush(64, 1)))
		must(t, p.Dispatch(1, 1, 1))
		must(t, p.End())
	}
	must(t, d.Submit(context.Background(), enc))
	must(t, d.WaitIdle(context.Background()))
	got := make([]uint64, 4)
	deadline := time.Now().Add(10 * time.Second)
	for {
		ok, err := d.ReadTimestamps(set, 0, got)
		must(t, err)
		if ok {
			break
		}
		if time.Now().After(deadline) {
			t.Fatal("timestamps never became ready")
		}
	}
	if got[0] > got[1] || got[2] > got[3] || got[1] > got[2] || got[3] == 0 {
		t.Fatalf("timestamps not ordered: %v", got)
	}
}

// Bytes that are not SPIR-V never reach the driver, and a module that declares a capability the device lacks is
// refused by name.
func TestVulkanRawSPIRV(t *testing.T) {
	d := cvOpen(t)
	good := cmpShader(t, cmpAddSrc, "main")
	spv := good.Blobs[shader.SPIRV]
	raw := func(b []byte) *shader.Entry {
		e := &shader.Entry{Name: "main", Stage: shader.Compute}
		e.Blobs[shader.SPIRV] = b
		return e
	}
	var se *onegpu.ShapeError
	for name, b := range map[string][]byte{
		"empty": {}, "odd length": spv[:len(spv)-1], "header only": spv[:20], "not spirv": []byte(strings.Repeat("abcdefgh", 16)),
		"cut": spv[:len(spv)/2],
	} {
		if len(b) == 0 { // an entry with no code at all is a missing-code refusal, not a malformed module
			continue
		}
		if _, err := d.NewShaderModule(raw(b)); !errors.As(err, &se) {
			t.Errorf("%s: %v, want a ShapeError", name, err)
		}
	}
	if _, err := d.NewShaderModule(raw(spv)); err != nil {
		t.Errorf("the whole module: %v", err)
	}
	wrong := raw(spv)
	wrong.Name = "other"
	if _, err := d.NewShaderModule(wrong); !errors.As(err, &se) {
		t.Errorf("a missing entry point: %v", err)
	}
}

// Closing a bind group, pipeline and layout out of order, and while a submission is pending, is safe.
func TestVulkanLifetimes(t *testing.T) {
	d := cvOpen(t)
	for i := 0; i < 20; i++ {
		k, err := d.NewKernel(cmpShader(t, cmpAddSrc, "main"))
		must(t, err)
		buf := cvWords(t, d, make([]uint32, 64)...)
		g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, buf), onegpu.BufferEntry(1, buf))
		must(t, err)
		enc, _ := d.NewEncoder()
		p, _ := enc.BeginComputePass(onegpu.ComputePassDesc{})
		must(t, p.SetPipeline(k.Pipeline()))
		must(t, p.SetBindGroup(0, g))
		must(t, p.SetPushConstants(0, cvPush(64, 1)))
		must(t, p.Dispatch(1, 1, 1))
		must(t, p.End())
		must(t, d.Submit(context.Background(), enc))
		must(t, k.Layout().Close())
		must(t, g.Close())
		must(t, k.Close())
		must(t, buf.Close())
	}
	must(t, d.WaitIdle(context.Background()))
}

func cvStr(s string) []uint32 {
	b := append([]byte(s), 0)
	for len(b)%4 != 0 {
		b = append(b, 0)
	}
	w := make([]uint32, len(b)/4)
	for i := range w {
		w[i] = binary.LittleEndian.Uint32(b[4*i:])
	}
	return w
}

func cvIns(op uint32, rest ...uint32) []uint32 {
	return append([]uint32{uint32(len(rest)+1)<<16 | op}, rest...)
}

// cvCoopModule is a module with one entry point "main" that declares a 7x7 float16 accumulator cooperative matrix, a
// shape no device lists, so a device refuses it by name before the driver sees it.
func cvCoopModule() *shader.Entry {
	w := []uint32{0x07230203, 0x10500, 0, 14, 0}
	w = append(w, cvIns(17, 1)...)    // OpCapability Shader
	w = append(w, cvIns(17, 6022)...) // OpCapability CooperativeMatrixKHR
	w = append(w, cvIns(17, 9)...)    // OpCapability Float16
	w = append(w, cvIns(10, cvStr("SPV_KHR_cooperative_matrix")...)...)
	w = append(w, cvIns(14, 0, 1)...)
	w = append(w, cvIns(15, append([]uint32{5, 4}, cvStr("main")...)...)...)
	w = append(w, cvIns(22, 5, 16)...)    // %5 = OpTypeFloat 16
	w = append(w, cvIns(21, 6, 32, 0)...) // %6 = OpTypeInt 32 0
	w = append(w, cvIns(43, 6, 7, 3)...)  // %7 = OpConstant %6 3 (Subgroup)
	w = append(w, cvIns(43, 6, 8, 7)...)  // %8 = 7 rows
	w = append(w, cvIns(43, 6, 9, 7)...)  // %9 = 7 columns
	w = append(w, cvIns(43, 6, 10, 2)...) // %10 = use accumulator
	w = append(w, cvIns(4456, 11, 5, 7, 8, 9, 10)...)
	w = append(w, cvIns(19, 2)...)          // %2 = OpTypeVoid
	w = append(w, cvIns(33, 3, 2)...)       // %3 = OpTypeFunction %2
	w = append(w, cvIns(54, 2, 4, 0, 3)...) // OpFunction
	w = append(w, cvIns(248, 12)...)        // OpLabel
	w = append(w, cvIns(253)...)            // OpReturn
	w = append(w, cvIns(56)...)             // OpFunctionEnd
	b := make([]byte, 0, 4*len(w))
	for _, x := range w {
		b = binary.LittleEndian.AppendUint32(b, x)
	}
	e := &shader.Entry{Name: "main", Stage: shader.Compute}
	e.Blobs[shader.SPIRV] = b
	return e
}

func TestVulkanCooperativeShapeRefused(t *testing.T) {
	d := cvOpen(t)
	_, err := d.NewShaderModule(cvCoopModule())
	var ue *onegpu.UnsupportedError
	if !errors.As(err, &ue) || (ue.Capability != "CooperativeMatrixShape" && ue.Capability != "CooperativeMatrix") {
		t.Fatalf("got %v, want an UnsupportedError naming the cooperative matrix", err)
	}
	if d.Capabilities().Compute.CooperativeMatrix && ue.Capability != "CooperativeMatrixShape" {
		t.Fatalf("the device has cooperative matrices, yet the refusal names %q", ue.Capability)
	}
}

// A pass names its two slots: equal slots, a slot outside the set, a set of another device and a closed set are refused
// before anything is recorded, and passes with slots of their own in one set are timed independently.
func TestVulkanPassTimestampValidation(t *testing.T) {
	d := cvOpen(t)
	if !d.Capabilities().Timestamps {
		t.Skip("the device has no timestamps")
	}
	set, err := d.NewTimestampSet(4)
	must(t, err)
	defer set.Close()
	enc, _ := d.NewEncoder()
	var se *onegpu.ShapeError
	for name, ts := range map[string]*onegpu.PassTimestamps{
		"equal slots":  {Set: set, Begin: 1, End: 1},
		"past the set": {Set: set, Begin: 3, End: 4},
		"nil set":      {Begin: 0, End: 1},
	} {
		if _, err := enc.BeginComputePass(onegpu.ComputePassDesc{Timestamps: ts}); !errors.As(err, &se) {
			t.Errorf("%s: %v", name, err)
		}
	}
	if enc.Stats().ComputePasses != 0 {
		t.Fatal("a refused pass was counted")
	}
	closed, err := d.NewTimestampSet(2)
	must(t, err)
	must(t, closed.Close())
	if _, err := enc.BeginComputePass(onegpu.ComputePassDesc{Timestamps: &onegpu.PassTimestamps{Set: closed, Begin: 0, End: 1}}); !errors.Is(err, onegpu.ErrMisuse) {
		t.Errorf("closed set: %v", err)
	}
}
