// Vulkan matrix-hardware GEMM, 128 x 128 tile: eight 32-wide subgroups, each owning 64 x 32 of C as eight 16 x 16
// accumulators, walking k in steps of 32. A tile twice as wide in both directions halves the operand traffic per
// product, which is what bounds the 64 x 64 kernel on large products. Operand staging as in cvk_gemm_body.hlsli.
#include "cvk_common.hlsli"

#define AS_LD 40
#define BS_LD 136
#define AS_SZ (128 * AS_LD)
#define BS_SZ (32 * BS_LD)

groupshared ET As[2 * AS_SZ];
groupshared ET Bs[2 * BS_SZ];
groupshared float Cs[8 * 16 * 16];

void GemmCoopMain(uint3 gid, uint t) {
    uint g = gid.y * gp.gridX + gid.x;
    uint per = gp.tilesM * gp.tilesN;
    uint b = g / per;
    uint r = g % per;
    uint mt = r / gp.tilesN;
    uint nt = r % gp.tilesN;
    if (b >= gp.batch) return;
    uint sg = t / 32;
    uint sy = sg / 4, sx = sg % 4;
    bool ta = (gp.flags & 1u) != 0, tb = (gp.flags & 2u) != 0;
    uint abase = gp.oa + b * gp.sa, bbase = gp.ob + b * gp.sb, cbase = gp.oc + b * gp.sc;
    bool aWord = ((gp.lda | abase) & 1u) == 0;
    bool bWord = ((gp.ldb | bbase) & 1u) == 0;

    // A 128 x 32 tile is 512 runs of eight elements: two per thread, for each operand.
    uint4 ra0, ra1, rb0, rb1;
    uint aRow0, aK0, aRow1, aK1, bK0, bCol0, bK1, bCol1;
    {
        uint i0 = t, i1 = t + 256;
        if (!ta) { aRow0 = i0 >> 2; aK0 = (i0 & 3) * 8; aRow1 = i1 >> 2; aK1 = (i1 & 3) * 8; }
        else     { aK0 = i0 >> 4; aRow0 = (i0 & 15) * 8; aK1 = i1 >> 4; aRow1 = (i1 & 15) * 8; }
        if (!tb) { bK0 = i0 >> 4; bCol0 = (i0 & 15) * 8; bK1 = i1 >> 4; bCol1 = (i1 & 15) * 8; }
        else     { bCol0 = i0 >> 2; bK0 = (i0 & 3) * 8; bCol1 = i1 >> 2; bK1 = (i1 & 3) * 8; }
    }

    MatC c00 = MatC::Zero(), c01 = MatC::Zero();
    MatC c10 = MatC::Zero(), c11 = MatC::Zero();
    MatC c20 = MatC::Zero(), c21 = MatC::Zero();
    MatC c30 = MatC::Zero(), c31 = MatC::Zero();

#define CVK_FETCH(K0) { \
        uint gm0 = mt * 128 + aRow0, gk0 = (K0) + aK0, gm1 = mt * 128 + aRow1, gk1 = (K0) + aK1; \
        if (!ta) { \
            ra0 = CvkLoad8(GA, aWord, abase + gm0 * gp.lda + gk0, gm0 < gp.m, gk0 < gp.k ? gp.k - gk0 : 0); \
            ra1 = CvkLoad8(GA, aWord, abase + gm1 * gp.lda + gk1, gm1 < gp.m, gk1 < gp.k ? gp.k - gk1 : 0); \
        } else { \
            ra0 = CvkLoad8(GA, aWord, abase + gk0 * gp.lda + gm0, gk0 < gp.k, gm0 < gp.m ? gp.m - gm0 : 0); \
            ra1 = CvkLoad8(GA, aWord, abase + gk1 * gp.lda + gm1, gk1 < gp.k, gm1 < gp.m ? gp.m - gm1 : 0); \
        } \
        uint kb0 = (K0) + bK0, gn0 = nt * 128 + bCol0, kb1 = (K0) + bK1, gn1 = nt * 128 + bCol1; \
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
        uint ao = cur * AS_SZ + (sy * 64) * AS_LD, bo = cur * BS_SZ + sx * 32;
        [unroll] for (uint s = 0; s < 2; s++) {
            MatA a0, a1, a2, a3;
            MatB b0, b1;
            b0.Load(Bs, bo + (s * 16) * BS_LD, BS_LD, MatrixLayout::RowMajor);
            b1.Load(Bs, bo + (s * 16) * BS_LD + 16, BS_LD, MatrixLayout::RowMajor);
            a0.Load(As, ao + s * 16, AS_LD, MatrixLayout::RowMajor);
            c00 = MatC::MulAdd(a0, b0, c00);
            c01 = MatC::MulAdd(a0, b1, c01);
            a1.Load(As, ao + 16 * AS_LD + s * 16, AS_LD, MatrixLayout::RowMajor);
            c10 = MatC::MulAdd(a1, b0, c10);
            c11 = MatC::MulAdd(a1, b1, c11);
            a2.Load(As, ao + 32 * AS_LD + s * 16, AS_LD, MatrixLayout::RowMajor);
            c20 = MatC::MulAdd(a2, b0, c20);
            c21 = MatC::MulAdd(a2, b1, c21);
            a3.Load(As, ao + 48 * AS_LD + s * 16, AS_LD, MatrixLayout::RowMajor);
            c30 = MatC::MulAdd(a3, b0, c30);
            c31 = MatC::MulAdd(a3, b1, c31);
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
        uint idx = t + i * 256; \
        uint q = idx / 256, e = idx % 256; \
        uint row = (q / 4) * 64 + (QR) * 16 + e / 16; \
        uint col = (q % 4) * 32 + (QC) * 16 + e % 16; \
        uint gm = mt * 128 + row, gn = nt * 128 + col; \
        if (gm < gp.m && gn < gp.n) { \
            float acc = Cs[q * 256 + e]; \
            GemmStore(cbase, gm, gn, acc); \
        } \
    } \
    GroupMemoryBarrierWithGroupSync();
    GEMM_EPILOGUE(c00, 0, 0)
    GEMM_EPILOGUE(c01, 0, 1)
    GEMM_EPILOGUE(c10, 1, 0)
    GEMM_EPILOGUE(c11, 1, 1)
    GEMM_EPILOGUE(c20, 2, 0)
    GEMM_EPILOGUE(c21, 2, 1)
    GEMM_EPILOGUE(c30, 3, 0)
    GEMM_EPILOGUE(c31, 3, 1)
}

[shader("compute")][numthreads(256, 1, 1)]
void GemmVk128(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { GemmCoopMain(gid, tid.x); }
