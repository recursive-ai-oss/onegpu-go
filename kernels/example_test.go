package kernels_test

import (
	"context"
	"encoding/binary"
	"errors"
	"fmt"
	"math"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels"
)

func floatBytes(v ...float32) []byte {
	b := make([]byte, 4*len(v))
	for i, x := range v {
		binary.LittleEndian.PutUint32(b[4*i:], math.Float32bits(x))
	}
	return b
}

func storage(d *onegpu.Device, data []byte) *onegpu.Buffer {
	b, err := d.CreateBuffer(onegpu.BufferDesc{Size: uint64(len(data)), Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		panic(err)
	}
	if err := d.WriteBuffer(b, 0, data); err != nil {
		panic(err)
	}
	return b
}

// Multiply a 2 x 3 matrix by a 3 x 2 one, add a bias to every column and apply ReLU, in one pass.
func ExampleGemm() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		panic(err)
	}
	defer dev.Close()

	a := storage(dev, floatBytes(1, 2, 3, 4, 5, 6))
	b := storage(dev, floatBytes(1, 0, 0, 1, 1, -1))
	c := storage(dev, make([]byte, 16))
	bias := storage(dev, floatBytes(-5, 0))

	g, err := kernels.NewGemm(dev, kernels.Float32, kernels.Fast)
	if err != nil {
		panic(err)
	}
	defer g.Close()

	enc, _ := dev.NewEncoder()
	err = g.Encode(enc, kernels.NewGemmProblem(2, 2, 3), a, b, c, kernels.GemmEpilogue{
		Bias:       &kernels.Span{Buffer: bias, Type: kernels.Float32},
		Activation: kernels.GemmRelu,
	})
	if err != nil {
		panic(err)
	}
	if err := dev.Submit(enc); err != nil {
		panic(err)
	}
	out := make([]byte, 16)
	if err := dev.ReadBuffer(ctx, c, 0, out); err != nil {
		panic(err)
	}
	for i := 0; i < 4; i++ {
		fmt.Print(math.Float32frombits(binary.LittleEndian.Uint32(out[4*i:])), " ")
	}
	fmt.Println()
	// Output: 0 0 5 0
}

// A call whose arguments are wrong fails before anything is recorded.
func ExampleGemm_Encode_shapeError() {
	dev, err := onegpu.Open(context.Background(), onegpu.WithBackend("cpu"))
	if err != nil {
		panic(err)
	}
	defer dev.Close()
	small := storage(dev, make([]byte, 16))
	g, _ := kernels.NewGemm(dev, kernels.Float32, kernels.Fast)
	defer g.Close()
	enc, _ := dev.NewEncoder()
	err = g.Encode(enc, kernels.NewGemmProblem(16, 16, 16), small, small, small, kernels.GemmEpilogue{})
	var se *onegpu.ShapeError
	fmt.Println(errors.As(err, &se), se.Op, enc.ComputePassCount())
	// Output: true Gemm 0
}
