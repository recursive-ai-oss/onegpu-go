// Shared pieces of the Vulkan matrix-hardware GEMM kernels (64 x 64 and 128 x 128 tiles): parameters, bindings, the
// element type's cooperative-matrix shapes, the output store and the 16-byte operand loads. All of them keep the
// grouping of terms of the Metal-facing body in coop_gemm_body.hlsli (one chain per output element, 16 terms of k per
// matrix product in increasing k), so results differ from it only by what the matrix unit does inside a product.
struct GemmParams {
    uint ty; uint m; uint n; uint k;
    uint batch; uint flags; float alpha; float beta;
    uint lda; uint ldb; uint ldc; uint oa;
    uint ob; uint oc; uint sa; uint sb;
    uint sc; uint hasBias; uint biasOff; uint biasRow;
    uint act; float p0; float p1; uint gridX;
    uint tilesM; uint tilesN; uint pad0; uint pad1;
};
[[vk::push_constant]] GemmParams gp;
[[vk::binding(0, 0)]] RWByteAddressBuffer GA;
[[vk::binding(1, 0)]] RWByteAddressBuffer GB;
[[vk::binding(2, 0)]] RWByteAddressBuffer GC;
[[vk::binding(3, 0)]] RWByteAddressBuffer GBias;


typedef CooperativeMatrix<ET, 16, 16, MatrixUse::A> MatA;
typedef CooperativeMatrix<ET, 16, 16, MatrixUse::B> MatB;
typedef CooperativeMatrix<float, 16, 16, MatrixUse::Accumulator> MatC;

void GemmStore(uint cbase, uint gm, uint gn, float acc) {
    uint ci = cbase + gm * gp.ldc + gn;
    precise float v = gp.alpha * acc;
    if (gp.beta != 0.0f) {
        precise float cv = gp.beta * asfloat(GC.Load(ci * 4));
        v = v + cv;
    }
    if (gp.hasBias != 0) {
        precise float bv = asfloat(GBias.Load((gp.biasOff + (gp.biasRow != 0 ? gm : gn)) * 4));
        v = v + bv;
    }
    if (gp.act != U_NONE) v = ApplyUnary(gp.act, v, gp.p0, gp.p1);
    GC.Store(ci * 4, asuint(v));
}

// Eight consecutive elements of one matrix row (or column, for the transposed storage) as four words, zero where the
// element lies outside the matrix. `off` is the element offset of the first one; `inRow` says the run's first element
// is inside the matrix in the direction across the run; `run` is the number of elements of the run that remain inside
// the matrix along it. Elements beyond `run` read as zero.
uint4 CvkLoad8(RWByteAddressBuffer buf, bool wordAligned, uint off, bool inRow, uint run) {
    uint4 r = uint4(0, 0, 0, 0);
    if (!inRow || run == 0) return r;
    if (wordAligned) {
        if (run >= 8) {
            // A run that starts on a 16-byte boundary is read as one aligned quad; building the address as a multiple
            // of 16 lets the driver see that and issue a single 128-bit load.
            if ((off & 7u) == 0) {
                uint a = (off >> 3) << 4;
                return uint4(buf.Load(a), buf.Load(a + 4), buf.Load(a + 8), buf.Load(a + 12));
            }
            return buf.Load4(off * 2);
        }
        [unroll] for (uint w = 0; w < 4; w++) {
            if (w * 2 < run) {
                uint word = buf.Load((off + w * 2) * 2);
                r[w] = (w * 2 + 1 < run) ? word : (word & 0xFFFFu);
            }
        }
    } else {
        [unroll] for (uint w = 0; w < 4; w++) {
            uint lo = 0, hi = 0;
            if (w * 2 < run) lo = LoadBits(buf, 2, off + w * 2);
            if (w * 2 + 1 < run) hi = LoadBits(buf, 2, off + w * 2 + 1);
            r[w] = lo | (hi << 16);
        }
    }
    return r;
}

// Writes the eight elements of one run into a tile; successive elements are STRIDE apart.
#define CVK_PUT(TILE, BASE, V, STRIDE) { \
        [unroll] for (uint w = 0; w < 4; w++) { \
            TILE[(BASE) + (2 * w) * (STRIDE)] = FROMBITS((V)[w] & 0xFFFFu); \
            TILE[(BASE) + (2 * w + 1) * (STRIDE)] = FROMBITS((V)[w] >> 16); \
        } \
    }
