package kernels

import (
	"encoding/binary"

	"recursiveai.org/go/onegpu"
	"recursiveai.org/go/onegpu/kernels/internal/shaders"
)

// Small products: on Vulkan a grid of 64 x 64 tiles that is too small for a large GPU gets its k cut into ranges, and on Vulkan and Metal a
// float32 product of at most four rows streams B through a kernel of its own. Both are chosen from the shape alone and
// serve Fast and Deterministic mode alike, because each fixes the order in which an element's terms are added: a chain in
// increasing k per range or slice, and the range or slice sums added in index order. No atomics, no subgroup arithmetic.

const (
	// splitMinGroups is the number of 64 x 64 workgroups below which k is split, and the number the split aims at.
	splitMinGroups = 384
	// splitMinK is the least k worth splitting; splitMaxRanges the most ranges; splitMinRange the least terms in one.
	splitMinK      = 128
	splitMaxRanges = 16
	splitMinRange  = 64
	// splitScratchElems is the size of the scratch buffer in float32 elements (16 MiB): one plane per range.
	splitScratchElems = 4 << 20
	// rowsMaxM is the largest number of rows the few-rows kernels take.
	rowsMaxM = 4
	// rowsWideN is the column count from which the K x N kernel gives a workgroup 32 columns instead of 16.
	rowsWideN = 8192
	// rowsMinGroups is the number of 16-column workgroups below which the K x N kernel uses 8 columns per workgroup.
	rowsMinGroups = 96
)

// splitRanges returns the number of k ranges and the length of each (a multiple of 32, at least splitMinRange) for a
// product on 64 x 64 tiles, or 1 and k when it is not split. The result depends on the shape only.
func splitRanges(m, n, k, batch int) (ranges, length int) {
	groups := ((m + 63) / 64) * ((n + 63) / 64) * batch
	if groups >= splitMinGroups || k < splitMinK {
		return 1, k
	}
	r := min(splitMaxRanges, (splitMinGroups+groups-1)/groups)
	for ; r > 1; r-- {
		length = (k + r - 1) / r
		length = max(splitMinRange, (length+31)/32*32)
		n2 := (k + length - 1) / length
		if n2 < 2 {
			continue
		}
		if int64(n2)*int64(batch)*int64(m)*int64(n) <= splitScratchElems {
			return n2, length
		}
		// The planes do not fit: try fewer ranges.
	}
	return 1, k
}

func pushSetWord(b []byte, word int, v uint32) { binary.LittleEndian.PutUint32(b[4*word:], v) }

// Word positions of the last fields of the push block: gridX, tilesM, tilesN, split, range.
const (
	pushGridX = 23 + iota
	pushTilesM
	pushTilesN
	pushSplit
	pushRange
)

// smallSteps returns the steps of a split or few-rows product, with ok false when the product runs on the tile kernel.
// push is the tile kernel's block for q; the steps take their own copy.
func (g *Gemm) smallSteps(name string, q GemmProblem, whole bool, push []byte, lda, ldb, ldc int, a, b, c, bias *onegpu.Buffer) (steps []step, ok bool, err error) {
	backend := g.e.dev.Backend()
	if (backend != "vulkan" && backend != "metal") || q.K < 1 || !whole {
		return nil, false, nil
	}
	// Metal runs the few-rows kernels only: its larger products stay on the simdgroup-matrix tile.
	// Measured on an M2: for B stored K x N with a very wide N the simdgroup-matrix tile is 15% faster than the few-rows kernel.
	if backend == "metal" && !q.TransposeB && q.N >= rowsWideN {
		return nil, false, nil
	}
	if g.elem == Float32 && !q.TransposeA && q.M <= rowsMaxM {
		cols := 16
		entry := shaders.CvsRowsGemmRowsKN
		switch {
		case q.TransposeB:
			cols, entry = 8, shaders.CvsRowsGemmRowsNK
		case q.N >= rowsWideN:
			cols = 32
		case ((q.N+15)/16)*q.Batch < rowsMinGroups:
			// Too few workgroups to give every compute unit two: narrower groups, more slices of k.
			cols = 8
		}
		tilesN := (q.N + cols - 1) / cols
		groups := tilesN * q.Batch
		if groups/tilesN != q.Batch {
			return nil, false, shapeErr(name, "problem", "too many tiles")
		}
		gx, gy, err := g.e.gridGroups(name, groups)
		if err != nil {
			return nil, false, err
		}
		pb := append([]byte(nil), push...)
		pushSetWord(pb, pushGridX, gx)
		pushSetWord(pb, pushTilesN, uint32(tilesN))
		pushSetWord(pb, pushSplit, uint32(cols)) // the KN kernel's columns per workgroup; the NK kernel ignores it
		return []step{{entry: entry, bufs: [8]*onegpu.Buffer{a, b, c, bias}, push: pb, gx: gx, gy: gy}}, true, nil
	}
	if backend != "vulkan" || g.coop != nil {
		return nil, false, nil
	}
	ranges, length := splitRanges(q.M, q.N, q.K, q.Batch)
	if ranges < 2 {
		return nil, false, nil
	}
	scratch, err := g.splitScratch()
	if err != nil {
		return nil, false, err
	}
	tilesM, tilesN := (q.M+63)/64, (q.N+63)/64
	gx, gy, err := g.e.gridGroups(name, tilesM*tilesN*q.Batch*ranges)
	if err != nil {
		return nil, false, err
	}
	pb := append([]byte(nil), push...)
	pushSetWord(pb, pushGridX, gx)
	pushSetWord(pb, pushTilesM, uint32(tilesM))
	pushSetWord(pb, pushTilesN, uint32(tilesN))
	pushSetWord(pb, pushSplit, uint32(ranges))
	pushSetWord(pb, pushRange, uint32(length))
	first := step{entry: shaders.CvsSplitkGemmSplitK, bufs: [8]*onegpu.Buffer{a, b, scratch}, push: pb, gx: gx, gy: gy}
	total := q.Batch * q.M * q.N
	sx, sy, err := g.e.grid(name, total)
	if err != nil {
		return nil, false, err
	}
	sb := append([]byte(nil), pb...)
	pushSetWord(sb, pushGridX, sx)
	second := step{entry: shaders.CvsSplitsumGemmSplitSum, bufs: [8]*onegpu.Buffer{scratch, nil, c, bias}, push: sb, gx: sx, gy: sy}
	return []step{first, second}, true, nil
}

// splitScratch returns the family's scratch buffer for range sums, allocated on first use.
func (g *Gemm) splitScratch() (*onegpu.Buffer, error) {
	if g.scratch != nil {
		return g.scratch, nil
	}
	b, err := g.e.dev.NewBuffer(onegpu.BufferDesc{Size: splitScratchElems * 4, Usage: onegpu.DefaultComputeUsage, Label: "gemm.scratch"})
	if err != nil {
		return nil, err
	}
	g.scratch = b
	return b, nil
}
