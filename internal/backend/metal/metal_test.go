//go:build darwin && !ios && arm64

package metal

import (
	"bytes"
	"context"
	"testing"
	"time"

	"recursiveai.org/go/onegpu/driver"
)

func mtlTestDevice(t *testing.T) driver.Device {
	t.Helper()
	b := backend{}
	if err := b.Available(); err != nil {
		t.Skipf("Metal is not available: %v", err)
	}
	list, err := b.Adapters()
	if err != nil || len(list) == 0 {
		t.Skipf("no Metal adapter: %v", err)
	}
	d, err := b.Open(context.Background(), driver.OpenOptions{Adapter: 0, LostTimeout: driver.InfiniteTimeout})
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { d.Close(false) })
	return d
}

func mtlWait(t *testing.T, p driver.Pending) {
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

func TestAdaptersAndCapabilities(t *testing.T) {
	d := mtlTestDevice(t)
	a := d.Adapter()
	c := d.Capabilities()
	t.Logf("%s kind=%s api=%s caps=%+v", a.Name, a.Kind, a.APIVersion, c)
	if a.Name == "" || c.Compute.MaxBufferBytes == 0 || c.Compute.MaxWorkgroupInvocations != 1024 || c.Compute.MaxWorkgroupMemoryBytes == 0 {
		t.Fatalf("implausible capabilities %+v", c)
	}
	t.Log(c.Compute.Describe())
}

func TestBufferWriteCopyRead(t *testing.T) {
	d := mtlTestDevice(t)
	mk := func(n uint64) driver.Buffer {
		b, err := d.CreateBuffer(driver.BufferDesc{Size: n, Usage: driver.BufferStorage | driver.BufferCopySrc | driver.BufferCopyDst})
		if err != nil {
			t.Fatal(err)
		}
		return b
	}
	a, b := mk(1<<20), mk(1<<20)
	src := make([]byte, 1<<20)
	for i := range src {
		src[i] = byte(i * 7)
	}
	if err := d.Write(a, 0, src); err != nil {
		t.Fatal(err)
	}
	if err := d.Submit([]driver.Command{driver.CopyBuffer{Src: a, Dst: b, Size: 1 << 20}}); err != nil {
		t.Fatal(err)
	}
	// A write while the copy may still run goes through the queue and lands after it.
	if err := d.Write(a, 0, bytes.Repeat([]byte{1}, 16)); err != nil {
		t.Fatal(err)
	}
	got := make([]byte, 1<<20)
	p, err := d.Read(b, 0, got)
	if err != nil {
		t.Fatal(err)
	}
	mtlWait(t, p)
	if !bytes.Equal(got, src) {
		t.Fatal("copy mismatch")
	}
	got2 := make([]byte, 32)
	p, _ = d.Read(a, 0, got2)
	mtlWait(t, p)
	if !bytes.Equal(got2[:16], bytes.Repeat([]byte{1}, 16)) || !bytes.Equal(got2[16:], src[16:32]) {
		t.Fatalf("write after copy lost: %v", got2)
	}
	if err := d.WaitIdle(context.Background()); err != nil {
		t.Fatal(err)
	}
	if s := d.MemoryStats(); s.Allocations != 2 || s.UsedBytes != 2<<20 {
		t.Fatalf("stats %+v", s)
	}
	a.Close()
	b.Close()
	if s := d.MemoryStats(); s.Allocations != 0 {
		t.Fatalf("stats after close %+v", s)
	}
}

// TestMatrixShapes checks the simdgroup matrix combinations the kernels rely on: 8 x 8 x 8 products of half and float
// operands accumulate in float, and bfloat is listed exactly when its feature is.
func TestMatrixShapes(t *testing.T) {
	c := mtlTestDevice(t).Capabilities().Compute
	has := func(s driver.ScalarType) bool {
		for _, m := range c.CooperativeMatrices {
			if m.M == 8 && m.N == 8 && m.K == 8 && m.A == s && m.B == s && m.C == driver.ScalarF32 && m.Result == driver.ScalarF32 {
				return true
			}
		}
		return false
	}
	if !has(driver.ScalarF16) || !has(driver.ScalarF32) {
		t.Errorf("no half or float operands with a float accumulator in %+v", c.CooperativeMatrices)
	}
	if has(driver.ScalarBF) != c.BFloat16 || c.BFloat16 != (c.ShaderFeatures&driver.FeatureBFloat16 != 0) {
		t.Errorf("bfloat: shape %v, BFloat16 %v, feature %v", has(driver.ScalarBF), c.BFloat16, c.ShaderFeatures&driver.FeatureBFloat16 != 0)
	}
}

func TestLanguageVersion(t *testing.T) {
	if mtlLanguageFor([]byte("// OneShader: Metal Shading Language 3.1 or newer\n#include <metal_stdlib>\n")) != mtlLanguage31 {
		t.Error("a module that asks for 3.1 compiles with 3.1")
	}
	if mtlLanguageFor([]byte("// OneShader: Metal Shading Language 2.4 or newer\n")) != mtlLanguage24 || mtlLanguageFor(nil) != mtlLanguage24 {
		t.Error("anything else compiles with 2.4")
	}
}
