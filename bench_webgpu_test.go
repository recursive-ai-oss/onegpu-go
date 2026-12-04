//go:build js && wasm

package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/onegpu"
)

// These benchmarks run in a page with WebGPU (a browser; under Node there is no navigator.gpu and they skip).

func openWeb(b *testing.B) *onegpu.Device {
	b.Helper()
	d, err := onegpu.Open(context.Background(), onegpu.WithBackend("webgpu"))
	if err != nil {
		b.Skip("no WebGPU:", err)
	}
	b.Cleanup(func() { _ = d.Close() })
	return d
}

func benchWebTransfer(b *testing.B, size int, read bool) {
	d := openWeb(b)
	buf, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(size), Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		b.Fatal(err)
	}
	data := make([]byte, size)
	for i := range data {
		data[i] = byte(i * 7)
	}
	chk := make([]byte, size)
	ctx := context.Background()
	if err := d.WriteBuffer(context.Background(), buf, 0, data); err != nil { // correctness before timing: the bytes arrive
		b.Fatal(err)
	}
	if err := d.ReadBuffer(ctx, buf, 0, chk); err != nil || chk[size-1] != data[size-1] || chk[size/2] != data[size/2] {
		b.Fatal("round trip failed", err)
	}
	b.SetBytes(int64(size))
	b.ReportAllocs()
	for b.Loop() {
		if read {
			err = d.ReadBuffer(ctx, buf, 0, chk)
		} else {
			err = d.WriteBuffer(context.Background(), buf, 0, data)
			if err == nil {
				err = d.WaitIdle(ctx) // a write returns when queued; the figure is bytes the device has taken
			}
		}
		if err != nil {
			b.Fatal(err)
		}
	}
}

func BenchmarkWebUpload64KiB(b *testing.B)   { benchWebTransfer(b, 64<<10, false) }
func BenchmarkWebUpload64MiB(b *testing.B)   { benchWebTransfer(b, 64<<20, false) }
func BenchmarkWebReadback64KiB(b *testing.B) { benchWebTransfer(b, 64<<10, true) }
func BenchmarkWebReadback64MiB(b *testing.B) { benchWebTransfer(b, 64<<20, true) }
