package onegpu_test

import (
	"context"
	"testing"

	"recursiveai.org/go/onegpu"
)

func BenchmarkOpen(b *testing.B) {
	ctx := context.Background()
	b.ReportAllocs()
	for b.Loop() {
		d, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
		if err != nil {
			b.Fatal(err)
		}
		_ = d.Close()
	}
}

func BenchmarkBufferCreate(b *testing.B) {
	d := openCPU(b)
	b.ReportAllocs()
	for b.Loop() {
		buf, err := d.NewBuffer(onegpu.BufferDesc{Size: 65536, Usage: onegpu.DefaultComputeUsage})
		if err != nil {
			b.Fatal(err)
		}
		_ = buf.Close()
	}
}

func benchTransfer(b *testing.B, size int, read bool) {
	d := openCPU(b)
	buf, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(size), Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		b.Fatal(err)
	}
	data := make([]byte, size)
	for i := range data {
		data[i] = byte(i)
	}
	if err := d.WriteBuffer(context.Background(), buf, 0, data); err != nil { // correctness before timing: the bytes arrive
		b.Fatal(err)
	}
	chk := make([]byte, size)
	if err := d.ReadBuffer(context.Background(), buf, 0, chk); err != nil || chk[size-1] != data[size-1] || chk[size/2] != data[size/2] {
		b.Fatal("round trip failed")
	}
	ctx := context.Background()
	b.SetBytes(int64(size))
	b.ReportAllocs()
	for b.Loop() {
		if read {
			err = d.ReadBuffer(ctx, buf, 0, chk)
		} else {
			err = d.WriteBuffer(context.Background(), buf, 0, data)
		}
		if err != nil {
			b.Fatal(err)
		}
	}
}

func BenchmarkUpload64KiB(b *testing.B)   { benchTransfer(b, 64<<10, false) }
func BenchmarkUpload64MiB(b *testing.B)   { benchTransfer(b, 64<<20, false) }
func BenchmarkReadback64KiB(b *testing.B) { benchTransfer(b, 64<<10, true) }
func BenchmarkReadback64MiB(b *testing.B) { benchTransfer(b, 64<<20, true) }
