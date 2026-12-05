#include "common.hlsli"
// Matrix-hardware GEMM for bfloat16 inputs on Metal's simdgroup matrices, widened to float32 in the workgroup tiles
// (a bfloat16 is the top half of a float32, so every product is exact and the sums equal those of bfloat16 matrices): C = alpha * op(A) * op(B) + beta * C. One 64 x 64 tile
// of C per workgroup of four 32-wide subgroups; each subgroup owns a 32 x 32 quarter held as four 16 x 16 accumulators
// and walks k in steps of 16 through two workgroup-memory tiles. Operands are staged so any leading
// dimension, offset or transpose works; edges are zero-filled. The tiles are small (13.6 KB) because Metal's shader
// validation counts workgroup memory twice against its 32 KB limit. The sums run in the hardware's order, so this
// variant is not bit-equal to the portable tile; it serves Fast mode only.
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

#define AS_LD 20
#define BS_LD 68

groupshared float As[64 * AS_LD];
groupshared float Bs[16 * BS_LD];
groupshared float Cs[4 * 16 * 16];

typedef CooperativeMatrix<float, 16, 16, MatrixUse::A> MatA;
typedef CooperativeMatrix<float, 16, 16, MatrixUse::B> MatB;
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

void GemmCoopMain(uint3 gid, uint t) {
    uint g = gid.y * gp.gridX + gid.x;
    uint per = gp.tilesM * gp.tilesN;
    uint b = g / per;
    uint r = g % per;
    uint mt = r / gp.tilesN;
    uint nt = r % gp.tilesN;
    // Whole workgroups leave together, so the barriers below stay uniform.
    if (b >= gp.batch) return;
    uint sg = t / 32;
    uint sy = sg / 2, sx = sg % 2;
    bool ta = (gp.flags & 1u) != 0, tb = (gp.flags & 2u) != 0;
    uint abase = gp.oa + b * gp.sa, bbase = gp.ob + b * gp.sb, cbase = gp.oc + b * gp.sc;

    MatC acc00 = MatC::Zero();
    MatC acc01 = MatC::Zero();
    MatC acc10 = MatC::Zero();
    MatC acc11 = MatC::Zero();

    // Operands are staged word by word when every row starts on a word boundary (even leading dimension and offset, the
    // usual case), element by element otherwise; both orders put the same values in the tiles.
    bool aFast = ((gp.lda | abase) & 1u) == 0;
    bool bFast = ((gp.ldb | bbase) & 1u) == 0;

    for (uint k0 = 0; k0 < gp.k; k0 += 16) {
        [unroll] for (uint i = 0; i < 4; i++) {
            uint w = t + i * 128;
            if (aFast) {
                uint lo = 0, hi = 0;
                if (!ta) {
                    uint row = w / 8, kk = (w % 8) * 2;
                    uint gm = mt * 64 + row, gk = k0 + kk;
                    if (gm < gp.m && gk < gp.k) {
                        uint word = GA.Load((abase + gm * gp.lda + gk) * 2);
                        lo = word & 0xFFFFu;
                        hi = (gk + 1 < gp.k) ? (word >> 16) : 0;
                    }
                    As[row * AS_LD + kk] = asfloat(lo << 16);
                    As[row * AS_LD + kk + 1] = asfloat(hi << 16);
                } else {
                    uint kk = w / 32, row = (w % 32) * 2;
                    uint gk = k0 + kk, gm = mt * 64 + row;
                    if (gk < gp.k && gm < gp.m) {
                        uint word = GA.Load((abase + gk * gp.lda + gm) * 2);
                        lo = word & 0xFFFFu;
                        hi = (gm + 1 < gp.m) ? (word >> 16) : 0;
                    }
                    As[row * AS_LD + kk] = asfloat(lo << 16);
                    As[(row + 1) * AS_LD + kk] = asfloat(hi << 16);
                }
            } else {
                [unroll] for (uint h = 0; h < 2; h++) {
                    uint idx = t + (i * 2 + h) * 128;
                    uint row = ta ? idx % 64 : idx / 16;
                    uint kk = ta ? idx / 64 : idx % 16;
                    uint gm = mt * 64 + row, gk = k0 + kk;
                    uint bits = 0;
                    if (gm < gp.m && gk < gp.k) bits = LoadBits(GA, 2, abase + (ta ? gk * gp.lda + gm : gm * gp.lda + gk));
                    As[row * AS_LD + kk] = asfloat(bits << 16);
                }
            }
            if (bFast) {
                uint lo = 0, hi = 0;
                if (!tb) {
                    uint kb = w / 32, col = (w % 32) * 2;
                    uint gk = k0 + kb, gn = nt * 64 + col;
                    if (gk < gp.k && gn < gp.n) {
                        uint word = GB.Load((bbase + gk * gp.ldb + gn) * 2);
                        lo = word & 0xFFFFu;
                        hi = (gn + 1 < gp.n) ? (word >> 16) : 0;
                    }
                    Bs[kb * BS_LD + col] = asfloat(lo << 16);
                    Bs[kb * BS_LD + col + 1] = asfloat(hi << 16);
                } else {
                    uint col = w / 8, kk = (w % 8) * 2;
                    uint gn = nt * 64 + col, gk = k0 + kk;
                    if (gn < gp.n && gk < gp.k) {
                        uint word = GB.Load((bbase + gn * gp.ldb + gk) * 2);
                        lo = word & 0xFFFFu;
                        hi = (gk + 1 < gp.k) ? (word >> 16) : 0;
                    }
                    Bs[kk * BS_LD + col] = asfloat(lo << 16);
                    Bs[(kk + 1) * BS_LD + col] = asfloat(hi << 16);
                }
            } else {
                [unroll] for (uint h = 0; h < 2; h++) {
                    uint idx = t + (i * 2 + h) * 128;
                    uint kb = tb ? idx % 16 : idx / 64;
                    uint col = tb ? idx / 16 : idx % 64;
                    uint gn = nt * 64 + col, gk = k0 + kb;
                    uint bits = 0;
                    if (gn < gp.n && gk < gp.k) bits = LoadBits(GB, 2, bbase + (tb ? gn * gp.ldb + gk : gk * gp.ldb + gn));
                    Bs[kb * BS_LD + col] = asfloat(bits << 16);
                }
            }
        }
        GroupMemoryBarrierWithGroupSync();
        MatA a0, a1;
        MatB b0, b1;
        a0.Load(As, (sy * 32) * AS_LD, AS_LD, MatrixLayout::RowMajor);
        a1.Load(As, (sy * 32 + 16) * AS_LD, AS_LD, MatrixLayout::RowMajor);
        b0.Load(Bs, sx * 32, BS_LD, MatrixLayout::RowMajor);
        b1.Load(Bs, sx * 32 + 16, BS_LD, MatrixLayout::RowMajor);
        acc00 = MatC::MulAdd(a0, b0, acc00);
        acc01 = MatC::MulAdd(a0, b1, acc01);
        acc10 = MatC::MulAdd(a1, b0, acc10);
        acc11 = MatC::MulAdd(a1, b1, acc11);
        GroupMemoryBarrierWithGroupSync();
    }

    // The accumulators leave through a 16 x 16 float staging square per subgroup, one accumulator at a time, so the
    // workgroup declares 13.8 KB: Metal's shader validation counts workgroup memory twice against its 32 KB limit.
#define GEMM_EPILOGUE(ACC, QR, QC) \
    ACC.Store(Cs, sg * 256, 16, MatrixLayout::RowMajor); \
    GroupMemoryBarrierWithGroupSync(); \
    [unroll] for (uint i = 0; i < 8; i++) { \
        uint idx = t + i * 128; \
        uint q = idx / 256, e = idx % 256; \
        uint row = (q / 2) * 32 + (QR) * 16 + e / 16; \
        uint col = (q % 2) * 32 + (QC) * 16 + e % 16; \
        uint gm = mt * 64 + row, gn = nt * 64 + col; \
        if (gm < gp.m && gn < gp.n) { \
            float acc = Cs[q * 256 + e]; \
            GemmStore(cbase, gm, gn, acc); \
        } \
    } \
    GroupMemoryBarrierWithGroupSync();
    GEMM_EPILOGUE(acc00, 0, 0)
    GEMM_EPILOGUE(acc01, 0, 1)
    GEMM_EPILOGUE(acc10, 1, 0)
    GEMM_EPILOGUE(acc11, 1, 1)
}

[shader("compute")][numthreads(128, 1, 1)]
void GemmCoopBF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { GemmCoopMain(gid, tid.x); }
