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
	b, err := d.NewBuffer(onegpu.BufferDesc{Size: uint64(len(data)), Usage: onegpu.DefaultComputeUsage})
	if err != nil {
		panic(err)
	}
	if err := d.WriteBuffer(context.Background(), b, 0, data); err != nil {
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

	g, err := kernels.NewGemm(dev, kernels.Fast, kernels.Float32)
	if err != nil {
		panic(err)
	}
	defer g.Close()

	enc, _ := dev.NewEncoder()
	err = g.Encode(enc, kernels.NewGemmProblem(2, 2, 3), kernels.Span{Buffer: a, Type: kernels.Float32}, kernels.Span{Buffer: b, Type: kernels.Float32}, kernels.Span{Buffer: c, Type: kernels.Float32}, kernels.GemmEpilogue{
		Bias:       kernels.Span{Buffer: bias, Type: kernels.Float32},
		Activation: kernels.GemmRelu,
	})
	if err != nil {
		panic(err)
	}
	if err := dev.Submit(context.Background(), enc); err != nil {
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
	g, _ := kernels.NewGemm(dev, kernels.Fast, kernels.Float32)
	defer g.Close()
	enc, _ := dev.NewEncoder()
	err = g.Encode(enc, kernels.NewGemmProblem(16, 16, 16), kernels.Span{Buffer: small, Type: kernels.Float32}, kernels.Span{Buffer: small, Type: kernels.Float32}, kernels.Span{Buffer: small, Type: kernels.Float32}, kernels.GemmEpilogue{})
	var se *onegpu.ShapeError
	fmt.Println(errors.As(err, &se), se.Op, enc.Stats().ComputePasses)
	// Output: true Gemm 0
}

// Gather rows of a table by index; an index outside the table gives a zero row and is reported by the status.
func ExampleGather_EncodeAxis() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		panic(err)
	}
	defer dev.Close()
	table := storage(dev, floatBytes(10, 11, 20, 21, 30, 31))                   // 3 rows of 2
	indices := storage(dev, []byte{2, 0, 0, 0, 9, 0, 0, 0, 255, 255, 255, 255}) // 2, 9, -1
	out := storage(dev, make([]byte, 3*2*4))
	g, _ := kernels.NewGather(dev)
	defer g.Close()
	st, _ := kernels.NewIndexStatus(context.Background(), dev)
	defer st.Close()

	enc, _ := dev.NewEncoder()
	_ = st.Reset(enc)
	err = g.EncodeAxis(enc, kernels.GatherProblem{Data: kernels.Tensor{Buffer: table, Type: kernels.Float32, Shape: []int{3, 2}},
		Indices: kernels.Span{Buffer: indices, Type: kernels.Int32}, Count: 3}, kernels.Span{Buffer: out, Type: kernels.Float32}, st)
	if err != nil {
		panic(err)
	}
	_ = dev.Submit(context.Background(), enc)

	raw := make([]byte, 3*2*4)
	_ = dev.ReadBuffer(ctx, out, 0, raw)
	for i := 0; i < 6; i += 2 {
		fmt.Println(math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i:])), math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i+4:])))
	}
	var ie *kernels.IndexError
	if errors.As(st.Err(ctx), &ie) {
		fmt.Println(ie.Op, "position", ie.Position)
	}
	// Output:
	// 30 31
	// 0 0
	// 30 31
	// Gather position 1
}

// Convolve a 3 x 3 image with a 2 x 2 kernel of ones, add a bias and apply ReLU.
func ExampleConv_Encode() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		panic(err)
	}
	defer dev.Close()
	x := storage(dev, floatBytes(1, 2, 3, 4, 5, 6, 7, 8, 9))
	w := storage(dev, floatBytes(1, 1, 1, 1))
	bias := storage(dev, floatBytes(-12))
	y := storage(dev, make([]byte, 4*4))
	c, _ := kernels.NewConv(dev)
	defer c.Close()

	p := kernels.NewConvProblem(1, 1, 3, 3, 1, 2, 2)
	p.Activation = kernels.Activation{Op: kernels.UnaryRelu}
	b := kernels.Span{Buffer: bias, Type: kernels.Float32}
	enc, _ := dev.NewEncoder()
	if err := c.Encode(enc, p, kernels.ConvArgs{X: kernels.Span{Buffer: x, Type: kernels.Float32}, W: kernels.Span{Buffer: w, Type: kernels.Float32},
		Y: kernels.Span{Buffer: y, Type: kernels.Float32}, Bias: b}); err != nil {
		panic(err)
	}
	_ = dev.Submit(context.Background(), enc)
	raw := make([]byte, 16)
	_ = dev.ReadBuffer(ctx, y, 0, raw)
	for i := 0; i < 4; i++ {
		fmt.Print(math.Float32frombits(binary.LittleEndian.Uint32(raw[4*i:])), " ")
	}
	fmt.Println()
	// Output:
	// 0 4 12 16
}

func ExampleWindow_OutputExtent() {
	w := kernels.Window{Size: 10, Kernel: 3, Stride: 2, Dilation: 1, AutoPad: kernels.PadSameUpper}
	ext, begin, end := w.OutputExtent()
	fmt.Println(ext, begin, end)
	// Output: 5 0 1
}

func ExampleValidateIndices() {
	err := kernels.ValidateIndices("Gather", []int32{-4, 3, 4}, 4)
	fmt.Println(err)
	// Output: kernels: Gather: index 4 at position 2 is outside an axis of length 4
}

// Attention over one head: two queries, three keys, head dimension two, with a causal rule that hides later keys.
func ExampleAttention() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		panic(err)
	}
	defer dev.Close()
	q := storage(dev, floatBytes(1, 0, 0, 1))
	k := storage(dev, floatBytes(1, 0, 0, 1, 1, 1))
	v := storage(dev, floatBytes(1, 2, 3, 4, 5, 6))
	o := storage(dev, make([]byte, 16))
	att, err := kernels.NewAttention(dev, kernels.Fast)
	if err != nil {
		panic(err)
	}
	defer att.Close()
	enc, _ := dev.NewEncoder()
	p := kernels.AttentionProblem{Batch: 1, Heads: 1, QLen: 2, KLen: 3, HeadDim: 2, Causal: true, HasCausalOffset: true, Scale: 1, HasScale: true}
	if err := att.Encode(enc, p, kernels.AttentionOperands{Type: kernels.Float32, Q: q, K: k, V: v, O: o}); err != nil {
		panic(err)
	}
	if err := dev.Submit(context.Background(), enc); err != nil {
		panic(err)
	}
	out := make([]byte, 16)
	if err := dev.ReadBuffer(ctx, o, 0, out); err != nil {
		panic(err)
	}
	for i := 0; i < 4; i++ {
		fmt.Printf("%.4f ", math.Float32frombits(binary.LittleEndian.Uint32(out[4*i:])))
	}
	fmt.Println()
	// Output: 1.0000 2.0000 2.4621 3.4621
}

// A one-step RNN: h = tanh(x W^T + h0 R^T) with a 1-wide input and hidden state.
func ExampleRecurrent() {
	ctx := context.Background()
	dev, err := onegpu.Open(ctx, onegpu.WithBackend("cpu"))
	if err != nil {
		panic(err)
	}
	defer dev.Close()
	span := func(v ...float32) kernels.Span {
		return kernels.Span{Buffer: storage(dev, floatBytes(v...)), Type: kernels.Float32}
	}
	ops := kernels.RecurrentOperands{X: span(0.5), W: span(2), R: span(0.5), InitialH: span(1), Y: span(0), YH: span(0)}
	rnn, err := kernels.NewRecurrent(dev, kernels.Fast)
	if err != nil {
		panic(err)
	}
	defer rnn.Close()
	enc, _ := dev.NewEncoder()
	p := kernels.RecurrentProblem{Cell: kernels.CellRNN, Seq: 1, Batch: 1, Input: 1, Hid: 1}
	if err := rnn.Encode(enc, p, ops); err != nil {
		panic(err)
	}
	if err := dev.Submit(context.Background(), enc); err != nil {
		panic(err)
	}
	out := make([]byte, 4)
	if err := dev.ReadBuffer(ctx, ops.Y.Buffer, 0, out); err != nil {
		panic(err)
	}
	fmt.Printf("%.4f\n", math.Float32frombits(binary.LittleEndian.Uint32(out)))
	// Output: 0.9051
}
