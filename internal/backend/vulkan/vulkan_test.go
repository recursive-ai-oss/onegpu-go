//go:build (linux && !android && (amd64 || arm64)) || windows

package vulkan

import (
	"bytes"
	"context"
	"errors"
	"os"
	"strings"
	"testing"
	"time"
	"unsafe"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/backend/vulkan/internal/vk"
)

func vkTestOpen(t testing.TB) driver.Device {
	t.Helper()
	b := backend{}
	if err := b.Available(); err != nil {
		t.Skipf("no Vulkan: %v", err)
	}
	ads, err := b.Adapters()
	if err != nil || len(ads) == 0 {
		t.Skipf("no adapters: %v", err)
	}
	idx := 0
	if want := os.Getenv("ONEGPU_TEST_ADAPTER"); want != "" {
		idx = -1
		for _, a := range ads {
			if strings.Contains(strings.ToLower(a.Name), strings.ToLower(want)) {
				idx = a.Index
			}
		}
		if idx < 0 {
			t.Skipf("no adapter named %q", want)
		}
	}
	d, err := b.Open(context.Background(), driver.OpenOptions{
		Adapter: idx, Validation: os.Getenv("ONEGPU_VALIDATION") == "1", LostTimeout: driver.InfiniteTimeout,
	})
	if err != nil {
		t.Fatal(err)
	}
	return d
}

func vkTestClose(t testing.TB, d driver.Device) {
	t.Helper()
	if err := d.Close(false); err != nil {
		t.Fatal(err)
	}
	if msgs := d.TakeValidationMessages(); len(msgs) > 0 {
		t.Fatalf("validation messages:\n%s", strings.Join(msgs, "\n"))
	}
}

func vkTestWait(t testing.TB, p driver.Pending) {
	t.Helper()
	select {
	case <-p.Done():
	case <-time.After(30 * time.Second):
		t.Fatal("read did not finish")
	}
	if err := p.Err(); err != nil {
		t.Fatal(err)
	}
}

func TestStructSizes(t *testing.T) {
	// Sizes of the C structs on LP64 targets (Vulkan headers).
	for _, c := range []struct {
		name string
		got  uintptr
		want uintptr
	}{
		{"PhysicalDeviceProperties", unsafe.Sizeof(vk.PhysicalDeviceProperties{}), 824},
		{"PhysicalDeviceLimits", unsafe.Sizeof(vk.PhysicalDeviceLimits{}), 504},
		{"PhysicalDeviceFeatures", unsafe.Sizeof(vk.PhysicalDeviceFeatures{}), 220},
		{"PhysicalDeviceMemoryProperties", unsafe.Sizeof(vk.PhysicalDeviceMemoryProperties{}), 520},
		{"BufferCreateInfo", unsafe.Sizeof(vk.BufferCreateInfo{}), 56},
		{"SubmitInfo", unsafe.Sizeof(vk.SubmitInfo{}), 72},
		{"MemoryAllocateInfo", unsafe.Sizeof(vk.MemoryAllocateInfo{}), 32},
		{"InstanceCreateInfo", unsafe.Sizeof(vk.InstanceCreateInfo{}), 64},
		{"DeviceCreateInfo", unsafe.Sizeof(vk.DeviceCreateInfo{}), 72},
		{"SemaphoreWaitInfo", unsafe.Sizeof(vk.SemaphoreWaitInfo{}), 40},
		{"TimelineSemaphoreSubmitInfo", unsafe.Sizeof(vk.TimelineSemaphoreSubmitInfo{}), 48},
		{"MemoryRequirements", unsafe.Sizeof(vk.MemoryRequirements{}), 24},
	} {
		if c.got != c.want {
			t.Errorf("%s is %d bytes, want %d", c.name, c.got, c.want)
		}
	}
}

func TestAdaptersAndCapabilities(t *testing.T) {
	d := vkTestOpen(t)
	defer vkTestClose(t, d)
	c := d.Capabilities()
	if c.Compute.MaxBufferBytes == 0 || c.Compute.MaxWorkgroupInvocations < 128 || c.Compute.MaxStorageBufferBindingBytes < 1<<27 {
		t.Fatalf("implausible capabilities: %+v", c.Compute)
	}
	if d.Adapter().Name == "" || d.Adapter().APIVersion == "" {
		t.Fatalf("adapter %+v", d.Adapter())
	}
}

func TestWriteReadRoundTrip(t *testing.T) {
	d := vkTestOpen(t)
	defer vkTestClose(t, d)
	b, err := d.CreateBuffer(driver.BufferDesc{Size: 1 << 20, Usage: driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst})
	if err != nil {
		t.Fatal(err)
	}
	src := make([]byte, 1<<20)
	for i := range src {
		src[i] = byte(i*7 + i>>8)
	}
	if err := d.Write(b, 0, src); err != nil {
		t.Fatal(err)
	}
	// A later write wins over an earlier one on the same range.
	if err := d.Write(b, 100, []byte("later")); err != nil {
		t.Fatal(err)
	}
	copy(src[100:], "later")
	dst := make([]byte, len(src))
	p, err := d.Read(b, 0, dst)
	if err != nil {
		t.Fatal(err)
	}
	vkTestWait(t, p)
	if !bytes.Equal(src, dst) {
		t.Fatal("read back differs from what was written")
	}
	// Copy between buffers.
	b2, err := d.CreateBuffer(driver.BufferDesc{Size: 4096, Usage: driver.BufferStorage | driver.BufferCopyDst | driver.BufferCopySrc})
	if err != nil {
		t.Fatal(err)
	}
	if err := d.Submit([]driver.Command{driver.CopyBuffer{Src: b, Dst: b2, SrcOffset: 50, DstOffset: 10, Size: 200}}); err != nil {
		t.Fatal(err)
	}
	out := make([]byte, 4096)
	p, err = d.Read(b2, 0, out)
	if err != nil {
		t.Fatal(err)
	}
	vkTestWait(t, p)
	if !bytes.Equal(out[10:210], src[50:250]) {
		t.Fatal("copy differs")
	}
	if err := b.Close(); err != nil {
		t.Fatal(err)
	}
	if err := d.WaitIdle(context.Background()); err != nil {
		t.Fatal(err)
	}
	if st := d.MemoryStats(); st.Allocations != 1 || st.UsedBytes != 4096 {
		t.Fatalf("stats %+v", st)
	}
	_ = b2.Close()
}

func TestLargeWriteAcrossStaging(t *testing.T) {
	if testing.Short() {
		t.Skip("large transfer")
	}
	d := vkTestOpen(t)
	defer vkTestClose(t, d)
	const n = 100 << 20 // more than the staging budget
	b, err := d.CreateBuffer(driver.BufferDesc{Size: n, Usage: driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst})
	if err != nil {
		t.Fatal(err)
	}
	src := make([]byte, n)
	for i := range src {
		src[i] = byte(i ^ i>>13)
	}
	if err := d.Write(b, 0, src); err != nil {
		t.Fatal(err)
	}
	dst := make([]byte, n)
	p, err := d.Read(b, 0, dst)
	if err != nil {
		t.Fatal(err)
	}
	vkTestWait(t, p)
	if !bytes.Equal(src, dst) {
		t.Fatal("mismatch")
	}
	_ = b.Close()
}

func TestOutOfMemory(t *testing.T) {
	d := vkTestOpen(t)
	defer vkTestClose(t, d)
	max := d.Capabilities().Compute.MaxBufferBytes
	b, err := d.CreateBuffer(driver.BufferDesc{Size: max, Usage: driver.BufferStorage})
	if err == nil {
		_ = b.Close()
		t.Skip("the largest buffer fit")
	}
	if !errors.Is(err, driver.ErrOutOfMemory) {
		t.Fatalf("got %v", err)
	}
	if st := d.MemoryStats(); st.Allocations != 0 {
		t.Fatalf("left %+v", st)
	}
}

func TestCloseWithPendingRead(t *testing.T) {
	d := vkTestOpen(t)
	b, _ := d.CreateBuffer(driver.BufferDesc{Size: 64 << 10, Usage: driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst})
	_ = d.Write(b, 0, bytes.Repeat([]byte{9}, 1000))
	dst := make([]byte, 1000)
	p, err := d.Read(b, 0, dst)
	if err != nil {
		t.Fatal(err)
	}
	// Closing the buffer with the read pending defers its destruction until the read has finished (a buffer left
	// open at Close is reported by the validation layer: TestLeakedBufferReported).
	if err := b.Close(); err != nil {
		t.Fatal(err)
	}
	if err := d.Close(false); err != nil {
		t.Fatal(err)
	}
	select {
	case <-p.Done():
	default:
		t.Fatal("Close returned with a read pending")
	}
	if p.Err() != nil || dst[0] != 9 {
		t.Fatalf("read: %v %v", p.Err(), dst[0])
	}
	if msgs := d.TakeValidationMessages(); len(msgs) > 0 {
		t.Fatal(msgs)
	}
}

// With the layer on, a misuse reaches TakeValidationMessages: this proves the message path end to end.
func TestValidationReportsMisuse(t *testing.T) {
	if os.Getenv("ONEGPU_VALIDATION") != "1" {
		t.Skip("validation not requested")
	}
	d := vkTestOpen(t).(*vkDevice)
	if !d.in.validation {
		t.Fatal("device is not on the validation instance")
	}
	d.fns.DestroyBuffer(d.handle, vk.Buffer(0xdeadbeef), nil)
	msgs := d.TakeValidationMessages()
	if len(msgs) == 0 {
		t.Fatal("the layer said nothing about destroying a buffer that does not exist")
	}
	if err := d.Close(false); err != nil {
		t.Fatal(err)
	}
	_ = d.TakeValidationMessages()
}

// A buffer the program never closed is left to the validation layer when the device closes, which names it in a
// message routed to this device alone; without the layer the library destroys it.
func TestLeakedBufferReported(t *testing.T) {
	d := vkTestOpen(t).(*vkDevice)
	other := vkTestOpen(t)
	defer vkTestClose(t, other)
	if _, err := d.CreateBuffer(driver.BufferDesc{Size: 64, Usage: driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst}); err != nil {
		t.Fatal(err)
	}
	if err := d.Close(false); err != nil {
		t.Fatal(err)
	}
	msgs := d.TakeValidationMessages()
	if d.in.validation {
		found := false
		for _, m := range msgs {
			found = found || strings.Contains(m, "VkBuffer")
		}
		if !found {
			t.Fatalf("no leaked-buffer message after Close: %q", msgs)
		}
		if again := d.TakeValidationMessages(); len(again) != 0 {
			t.Fatalf("messages returned twice: %q", again)
		}
	} else if len(msgs) != 0 {
		t.Fatalf("messages without the layer: %q", msgs)
	}
	if msgs := other.TakeValidationMessages(); len(msgs) != 0 {
		t.Fatalf("the other device heard: %q", msgs)
	}
}

// A write that has to wait for staging memory stops when its context ends, leaves the device usable and leaks nothing.
func TestWriteContextCancelledAtFullStaging(t *testing.T) {
	if testing.Short() {
		t.Skip("large transfer")
	}
	d := vkTestOpen(t)
	defer vkTestClose(t, d)
	cd, ok := d.(driver.ContextDevice)
	if !ok {
		t.Fatal("the Vulkan device does not implement driver.ContextDevice")
	}
	const n = 100 << 20 // more than the staging budget, so the write must wait for a chunk to come free
	b, err := d.CreateBuffer(driver.BufferDesc{Size: n, Usage: driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst})
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	// Filling the budget copies 64 MiB on the host, far longer than this timer.
	timer := time.AfterFunc(time.Millisecond, cancel)
	defer timer.Stop()
	start := time.Now()
	err = cd.WriteContext(ctx, b, 0, make([]byte, n))
	if !errors.Is(err, context.Canceled) {
		t.Fatalf("WriteContext with a context that ended: %v", err)
	}
	if took := time.Since(start); took > 5*time.Second {
		t.Fatalf("the cancelled write took %v", took)
	}
	// The device still works: a plain write and a read see each other.
	want := bytes.Repeat([]byte{0xA5}, 4096)
	if err := d.Write(b, 0, want); err != nil {
		t.Fatal(err)
	}
	got := make([]byte, len(want))
	p, err := d.Read(b, 0, got)
	if err != nil {
		t.Fatal(err)
	}
	vkTestWait(t, p)
	if !bytes.Equal(got, want) {
		t.Fatal("the device returned wrong data after a cancelled write")
	}
	if err := d.WaitIdle(context.Background()); err != nil {
		t.Fatal(err)
	}
	_ = b.Close()
}
