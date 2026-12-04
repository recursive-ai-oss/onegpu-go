package onegpu_test

import (
	"context"
	"errors"
	"fmt"
	"os"

	"recursiveai.org/go/onegpu"
)

// Open picks a backend and adapter; the CPU backend works everywhere. Typed buffers move fixed-size elements.
func ExampleOpen() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		fmt.Println(err)
		return
	}
	defer dev.Close()

	buf, err := onegpu.NewTypedBufferFrom(dev, []float32{1, 2, 3, 4})
	if err != nil {
		fmt.Println(err)
		return
	}
	got := make([]float32, 4)
	if err := buf.Read(ctx, 0, got); err != nil {
		fmt.Println(err)
		return
	}
	fmt.Println(dev.Backend(), dev.Adapter().Kind, got)
	// Output: cpu software [1 2 3 4]
}

// Copies are recorded on an Encoder and run by Submit; reads wait for earlier work.
func ExampleEncoder_CopyBuffer() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	defer dev.Close()
	src, _ := onegpu.NewTypedBufferFrom(dev, []uint32{10, 20, 30, 40})
	dst, _ := onegpu.NewTypedBuffer[uint32](dev, 4)

	enc, _ := dev.NewEncoder()
	_ = enc.CopyBuffer(src.Buffer, 4, dst.Buffer, 0, 8)
	_ = dev.Submit(enc)

	got := make([]uint32, 4)
	_ = dst.Read(ctx, 0, got)
	fmt.Println(got)
	// Output: [20 30 0 0]
}

// Errors are values: a range outside a buffer is a *ShapeError, a lost device matches ErrDeviceLost.
func ExampleDevice_SimulateLoss() {
	ctx := context.Background()
	dev, _ := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	defer dev.Close()
	buf, _ := onegpu.NewTypedBuffer[byte](dev, 16)

	var shape *onegpu.ShapeError
	err := dev.WriteBuffer(buf.Buffer, 12, make([]byte, 8))
	fmt.Println(errors.As(err, &shape))

	dev.SimulateLoss()
	err = dev.WaitIdle(ctx)
	var lost *onegpu.DeviceLostError
	fmt.Println(errors.Is(err, onegpu.ErrDeviceLost), errors.As(err, &lost) && lost.Reason == onegpu.LostSimulated)
	// Output:
	// true
	// true true
}

// Selected reports the backend Open tries first and whether it can be used.
func ExampleSelected() {
	os.Setenv("ONEGPU_BACKEND", "cpu")
	defer os.Unsetenv("ONEGPU_BACKEND")
	name, unavailable := onegpu.Selected()
	fmt.Println(name, unavailable)
	// Output: cpu <nil>
}
