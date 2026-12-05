package kernels

import (
	"encoding/binary"
	"math/bits"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// scatterSortChain is how many updates one thread of the plain scatter would apply one after another before the sorted
// path is cheaper. The plain path gives every line (ScatterElements) or slice element (ScatterND) to one thread, which
// walks its updates in order; with few lines that is one long dependent chain of loads and stores (hundreds of
// nanoseconds per update). Sorting the updates by target first costs a fixed few hundred microseconds and leaves chains
// as long as the most-hit target's updates. Tests lower it to exercise the sorted path on small inputs.
var scatterSortChain = 4096

// sortBlock is the number of updates one workgroup ranks per radix pass (one per thread).
const sortBlock = 256

// sortedSteps replaces the final step of a scatter with a stable sort of its updates by target element, then applies
// each target's updates in their own order, one thread per target, so the result has the bits of the sequential order
// without a thread per line. It returns false (and no steps) when the sort scratch would not fit the device's binding
// limit; the caller then uses the plain path.
//
// keys is the shader step that writes the n (key, update position) pairs to its binding 1, with the key of an invalid
// update set to sentinel (the data length: larger than any target). prefix holds the steps that must run first.
func (s *Scatter) sortedSteps(name string, prefix []step, keys step, n, sentinel int, t Type, red ScatterReduction, out, updates Span) ([]step, bool, error) {
	e := s.e
	if n > 1<<28 || sentinel >= 1<<31-1 {
		return nil, false, nil
	}
	nb := (n + sortBlock - 1) / sortBlock
	pairWords := 2 * n
	tableWords := (nb + 1 + 16) * 256
	if lim := int(e.caps.Compute.MaxStorageBufferBindingBytes); lim != 0 && 4*max(pairWords, tableWords) > lim {
		return nil, false, nil
	}
	if err := s.ensureSortScratch(pairWords, tableWords); err != nil {
		return nil, false, err
	}
	// Equal digits per pass (for 11 bits, two of 6) rather than 8 bits and the rest: a pass whose digit takes few values
	// makes a whole workgroup count into the same few bins.
	keyBits := max(bits.Len32(uint32(sentinel)), 1)
	passes := (keyBits + 7) / 8
	width := (keyBits + passes - 1) / passes
	gx, gy, err := e.grid(name, n)
	if err != nil {
		return nil, false, err
	}
	keys.push = append([]byte(nil), keys.push...)
	binary.LittleEndian.PutUint32(keys.push[12:], gx)
	keys.bufs[1] = s.keysA
	keys.gx, keys.gy = gx, gy
	steps := append(append([]step(nil), prefix...), keys)

	src, dst := s.keysA, s.keysB
	for p := range passes {
		var w pushWriter
		w.u32(uint32(n), uint32(width*p), uint32(nb), gx, uint32(1)<<width-1)
		sort := w.b
		var sc pushWriter
		sc.u32(uint32(nb), 0, 0, 0)
		steps = append(steps,
			step{entry: shaders.ScCountScCount, bufs: [8]*onegpu.Buffer{src, s.table}, push: sort, gx: gx, gy: gy},
			step{entry: shaders.ScScanScScanSums, bufs: [8]*onegpu.Buffer{s.table}, push: sc.b, gx: 16, gy: 1},
			step{entry: shaders.ScScanScScanJoin, bufs: [8]*onegpu.Buffer{s.table}, push: sc.b, gx: 1, gy: 1},
			step{entry: shaders.ScScanScScanApply, bufs: [8]*onegpu.Buffer{s.table}, push: sc.b, gx: 16, gy: 1},
			step{entry: shaders.ScRankScRank, bufs: [8]*onegpu.Buffer{src, s.table, dst}, push: sort, gx: gx, gy: gy})
		src, dst = dst, src
	}
	var w pushWriter
	w.u32(uint32(n), uint32(t), uint32(red), uint32(out.Offset), uint32(updates.Offset), uint32(sentinel), gx, 0)
	steps = append(steps, step{entry: shaders.ScApplyScApply, bufs: [8]*onegpu.Buffer{out.Buffer, updates.Buffer, src}, push: w.b, gx: gx, gy: gy})
	return steps, true, nil
}

// ensureSortScratch grows the sort buffers to hold pairWords words each (keys and positions) and tableWords of digit table.
func (s *Scatter) ensureSortScratch(pairWords, tableWords int) error {
	mk := func(words int, label string) (*onegpu.Buffer, error) {
		return s.e.dev.NewBuffer(onegpu.BufferDesc{Size: uint64(words) * 4, Usage: onegpu.DefaultComputeUsage, Label: label})
	}
	if s.keysA == nil || s.keysLn < pairWords {
		words := max(pairWords, s.keysLn*2)
		if lim := int(s.e.caps.Compute.MaxStorageBufferBindingBytes); lim != 0 {
			words = min(words, lim/4)
		}
		words = max(words, pairWords)
		a, err := mk(words, "scatter.keysA")
		if err != nil {
			return err
		}
		b, err := mk(words, "scatter.keysB")
		if err != nil {
			_ = a.Close()
			return err
		}
		s.old = append(s.old, s.keysA, s.keysB)
		s.keysA, s.keysB, s.keysLn = a, b, words
	}
	if s.table == nil || s.tableLn < tableWords {
		words := max(tableWords, s.tableLn*2)
		if lim := int(s.e.caps.Compute.MaxStorageBufferBindingBytes); lim != 0 {
			words = max(min(words, lim/4), tableWords)
		}
		t, err := mk(words, "scatter.table")
		if err != nil {
			return err
		}
		s.old = append(s.old, s.table)
		s.table, s.tableLn = t, words
	}
	return nil
}
