// Vulkan matrix-hardware GEMM, 64 x 64 tile: four 32-wide subgroups, each owning 32 x 32 of C as four 16 x 16
// accumulators, walking k in steps of 32. Used for products with too few tiles to fill the device with the 128 x 128
// kernel. Global loads are 16 bytes wide where a whole run of eight elements lies inside the matrix and rows start on a
// word boundary (guarded word or element loads otherwise); the next k step is read into registers before the current
// one is multiplied and the tiles are double buffered, so a k step costs one barrier.
#include "cvk_common.hlsli"

#define AS_LD 40
#define BS_LD 72
#define AS_SZ (64 * AS_LD)
#define BS_SZ (32 * BS_LD)

groupshared ET As[2 * AS_SZ];
groupshared ET Bs[2 * BS_SZ];
groupshared float Cs[4 * 16 * 16];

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
    bool aWord = ((gp.lda | abase) & 1u) == 0;
    bool bWord = ((gp.ldb | bbase) & 1u) == 0;

    // Each thread moves two runs of eight elements of A and two of B per k step (a 64 x 32 tile is 256 runs).
    // A not transposed: eight along k of one row. Transposed: eight along m of one k.
    // B not transposed: eight along n of one k. Transposed: eight along k of one column.
    uint4 ra0, ra1, rb0, rb1;
    uint aRow0, aK0, aRow1, aK1, bK0, bCol0, bK1, bCol1;
    {
        uint i0 = t, i1 = t + 128;
        if (!ta) { aRow0 = i0 >> 2; aK0 = (i0 & 3) * 8; aRow1 = i1 >> 2; aK1 = (i1 & 3) * 8; }
        else     { aK0 = i0 >> 3; aRow0 = (i0 & 7) * 8; aK1 = i1 >> 3; aRow1 = (i1 & 7) * 8; }
        if (!tb) { bK0 = i0 >> 3; bCol0 = (i0 & 7) * 8; bK1 = i1 >> 3; bCol1 = (i1 & 7) * 8; }
        else     { bCol0 = i0 >> 2; bK0 = (i0 & 3) * 8; bCol1 = i1 >> 2; bK1 = (i1 & 3) * 8; }
    }

    MatC acc00 = MatC::Zero();
    MatC acc01 = MatC::Zero();
    MatC acc10 = MatC::Zero();
    MatC acc11 = MatC::Zero();

#define CVK_FETCH(K0) { \
        uint gm0 = mt * 64 + aRow0, gk0 = (K0) + aK0, gm1 = mt * 64 + aRow1, gk1 = (K0) + aK1; \
        if (!ta) { \
            ra0 = CvkLoad8(GA, aWord, abase + gm0 * gp.lda + gk0, gm0 < gp.m, gk0 < gp.k ? gp.k - gk0 : 0); \
            ra1 = CvkLoad8(GA, aWord, abase + gm1 * gp.lda + gk1, gm1 < gp.m, gk1 < gp.k ? gp.k - gk1 : 0); \
        } else { \
            ra0 = CvkLoad8(GA, aWord, abase + gk0 * gp.lda + gm0, gk0 < gp.k, gm0 < gp.m ? gp.m - gm0 : 0); \
            ra1 = CvkLoad8(GA, aWord, abase + gk1 * gp.lda + gm1, gk1 < gp.k, gm1 < gp.m ? gp.m - gm1 : 0); \
        } \
        uint kb0 = (K0) + bK0, gn0 = nt * 64 + bCol0, kb1 = (K0) + bK1, gn1 = nt * 64 + bCol1; \
        if (!tb) { \
            rb0 = CvkLoad8(GB, bWord, bbase + kb0 * gp.ldb + gn0, kb0 < gp.k, gn0 < gp.n ? gp.n - gn0 : 0); \
            rb1 = CvkLoad8(GB, bWord, bbase + kb1 * gp.ldb + gn1, kb1 < gp.k, gn1 < gp.n ? gp.n - gn1 : 0); \
        } else { \
            rb0 = CvkLoad8(GB, bWord, bbase + gn0 * gp.ldb + kb0, gn0 < gp.n, kb0 < gp.k ? gp.k - kb0 : 0); \
            rb1 = CvkLoad8(GB, bWord, bbase + gn1 * gp.ldb + kb1, gn1 < gp.n, kb1 < gp.k ? gp.k - kb1 : 0); \
        } \
    }
#define CVK_STORE(BUF) { \
        uint aStride = ta ? AS_LD : 1, bStride = tb ? BS_LD : 1; \
        CVK_PUT(As, (BUF) * AS_SZ + aRow0 * AS_LD + aK0, ra0, aStride); \
        CVK_PUT(As, (BUF) * AS_SZ + aRow1 * AS_LD + aK1, ra1, aStride); \
        CVK_PUT(Bs, (BUF) * BS_SZ + bK0 * BS_LD + bCol0, rb0, bStride); \
        CVK_PUT(Bs, (BUF) * BS_SZ + bK1 * BS_LD + bCol1, rb1, bStride); \
    }

    CVK_FETCH(0);
    CVK_STORE(0);
    GroupMemoryBarrierWithGroupSync();

    uint cur = 0;
    for (uint k0 = 0; k0 < gp.k; k0 += 32) {
        bool more = k0 + 32 < gp.k;
        if (more) { CVK_FETCH(k0 + 32); }
        uint ao = cur * AS_SZ, bo = cur * BS_SZ;
        [unroll] for (uint s = 0; s < 2; s++) {
            MatA a0, a1;
            MatB b0, b1;
            a0.Load(As, ao + (sy * 32) * AS_LD + s * 16, AS_LD, MatrixLayout::RowMajor);
            a1.Load(As, ao + (sy * 32 + 16) * AS_LD + s * 16, AS_LD, MatrixLayout::RowMajor);
            b0.Load(Bs, bo + (s * 16) * BS_LD + sx * 32, BS_LD, MatrixLayout::RowMajor);
            b1.Load(Bs, bo + (s * 16) * BS_LD + sx * 32 + 16, BS_LD, MatrixLayout::RowMajor);
            acc00 = MatC::MulAdd(a0, b0, acc00);
            acc01 = MatC::MulAdd(a0, b1, acc01);
            acc10 = MatC::MulAdd(a1, b0, acc10);
            acc11 = MatC::MulAdd(a1, b1, acc11);
        }
        if (more) { CVK_STORE(cur ^ 1); }
        GroupMemoryBarrierWithGroupSync();
        cur ^= 1;
    }

    // The accumulators leave through a 16 x 16 float staging square per subgroup, one accumulator at a time.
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
void GemmVk64(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { GemmCoopMain(gid, tid.x); }
