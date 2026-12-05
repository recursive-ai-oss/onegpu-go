#include "cvs_common.hlsli"

// First pass of a product whose k is cut into ranges (a small grid over a long k leaves most of a large GPU idle): the
// tile kernel's 64 x 64 tile and summation order, restricted to one range of k per workgroup, writing the raw sums to
// its own plane of a scratch buffer instead of C. Ranges start at multiples of 32 terms, so every staged step is
// aligned; the last range's tail is zero-filled.
[[vk::binding(0, 0)]] RWByteAddressBuffer GA;
[[vk::binding(1, 0)]] RWByteAddressBuffer GB;
[[vk::binding(2, 0)]] RWByteAddressBuffer GS;

groupshared float As[64 * 16];
groupshared float Bs[16 * 64];

[shader("compute")][numthreads(256, 1, 1)]
void GemmSplitK(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * gp.gridX + gid.x;
    uint per = gp.tilesM * gp.tilesN;
    uint s = g / (per * gp.batch);
    g = g % (per * gp.batch);
    uint b = g / per;
    uint r = g % per;
    uint mt = r / gp.tilesN;
    uint nt = r % gp.tilesN;
    if (s >= gp.split) return;
    uint t = tid.x;
    uint tx = t % 16, ty = t / 16;
    bool ta = (gp.flags & 1u) != 0, tb = (gp.flags & 2u) != 0;
    uint abase = gp.oa + b * gp.sa, bbase = gp.ob + b * gp.sb;

    float acc0 = 0, acc1 = 0, acc2 = 0, acc3 = 0, acc4 = 0, acc5 = 0, acc6 = 0, acc7 = 0;
    float acc8 = 0, acc9 = 0, acc10 = 0, acc11 = 0, acc12 = 0, acc13 = 0, acc14 = 0, acc15 = 0;

    uint kBegin = s * gp.range, kEnd = min(gp.k, kBegin + gp.range);
    for (uint k0 = kBegin; k0 < kEnd; k0 += 16) {
        [unroll] for (uint i = 0; i < 4; i++) {
            uint idx = t + i * 256;
            uint row = idx / 16, kk = idx % 16;
            uint gm = mt * 64 + row, gk = k0 + kk;
            float v = 0.0f;
            if (gm < gp.m && gk < kEnd) v = LoadF(GA, gp.ty, abase + (ta ? gk * gp.lda + gm : gm * gp.lda + gk));
            As[row * 16 + kk] = v;
            uint kb = idx / 64, col = idx % 64;
            uint gk2 = k0 + kb, gn = nt * 64 + col;
            float w = 0.0f;
            if (gk2 < kEnd && gn < gp.n) w = LoadF(GB, gp.ty, bbase + (tb ? gn * gp.ldb + gk2 : gk2 * gp.ldb + gn));
            Bs[kb * 64 + col] = w;
        }
        GroupMemoryBarrierWithGroupSync();
        for (uint kk = 0; kk < 16; kk++) {
            float a0 = As[(ty) * 16 + kk], a1 = As[(ty + 16) * 16 + kk], a2 = As[(ty + 32) * 16 + kk], a3 = As[(ty + 48) * 16 + kk];
            float b0 = Bs[kk * 64 + tx], b1 = Bs[kk * 64 + tx + 16], b2 = Bs[kk * 64 + tx + 32], b3 = Bs[kk * 64 + tx + 48];
            acc0 += a0 * b0; acc1 += a0 * b1; acc2 += a0 * b2; acc3 += a0 * b3;
            acc4 += a1 * b0; acc5 += a1 * b1; acc6 += a1 * b2; acc7 += a1 * b3;
            acc8 += a2 * b0; acc9 += a2 * b1; acc10 += a2 * b2; acc11 += a2 * b3;
            acc12 += a3 * b0; acc13 += a3 * b1; acc14 += a3 * b2; acc15 += a3 * b3;
        }
        GroupMemoryBarrierWithGroupSync();
    }

    float acc[16] = { acc0, acc1, acc2, acc3, acc4, acc5, acc6, acc7, acc8, acc9, acc10, acc11, acc12, acc13, acc14, acc15 };
    uint plane = gp.batch * gp.m * gp.n;
    [unroll] for (uint i = 0; i < 4; i++) {
        [unroll] for (uint j = 0; j < 4; j++) {
            uint gm = mt * 64 + ty + 16 * i, gn = nt * 64 + tx + 16 * j;
            if (gm < gp.m && gn < gp.n) GS.Store((s * plane + (b * gp.m + gm) * gp.n + gn) * 4, asuint(acc[i * 4 + j]));
        }
    }
}
