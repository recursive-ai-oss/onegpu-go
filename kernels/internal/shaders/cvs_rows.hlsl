#include "cvs_common.hlsli"

// Float32 products of at most four rows of A (decoding one to four tokens), A not transposed. The product reads all of B
// once, so it is bound by the weight stream; these kernels spend the whole workgroup on columns and a split of k instead of
// on a 64-row tile. Every thread chains its terms in increasing k; one thread then adds the slice sums in slice order
// through workgroup memory, so the order depends on the shape only.
[[vk::binding(0, 0)]] RWByteAddressBuffer GA;
[[vk::binding(1, 0)]] RWByteAddressBuffer GB;
[[vk::binding(2, 0)]] RWByteAddressBuffer GC;
[[vk::binding(3, 0)]] RWByteAddressBuffer GBias;

groupshared float Ps[4 * 256];

float RowA(uint abase, uint row, uint k) {
    return row < gp.m ? asfloat(GA.Load((abase + row * gp.lda + k) * 4)) : 0.0f;
}

// B stored K x N. A workgroup owns gp.split columns (16, or 32 for wide N) and splits k into 256 / gp.split interleaved
// slices, so a warp reads whole segments of a row of B. gp.tilesN is the number of column groups per matrix.
[shader("compute")][numthreads(256, 1, 1)]
void GemmRowsKN(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * gp.gridX + gid.x;
    uint b = g / gp.tilesN, nt = g % gp.tilesN;
    if (b >= gp.batch) return;
    uint cols = gp.split, slices = 256 / cols;
    uint t = tid.x;
    uint col = t % cols, sl = t / cols;
    uint gn = nt * cols + col;
    uint abase = gp.oa + b * gp.sa, bbase = gp.ob + b * gp.sb;
    float acc0 = 0, acc1 = 0, acc2 = 0, acc3 = 0;
    if (gn < gp.n) {
        // Four terms of the slice per step: the loads are independent, so they are issued together, while the sums still
        // chain in increasing k.
        for (uint k = sl; k < gp.k; k += 4 * slices) {
            uint k1 = k + slices, k2 = k + 2 * slices, k3 = k + 3 * slices;
            float w0 = asfloat(GB.Load((bbase + k * gp.ldb + gn) * 4));
            float w1 = k1 < gp.k ? asfloat(GB.Load((bbase + k1 * gp.ldb + gn) * 4)) : 0.0f;
            float w2 = k2 < gp.k ? asfloat(GB.Load((bbase + k2 * gp.ldb + gn) * 4)) : 0.0f;
            float w3 = k3 < gp.k ? asfloat(GB.Load((bbase + k3 * gp.ldb + gn) * 4)) : 0.0f;
            acc0 += RowA(abase, 0, k) * w0;
            acc1 += RowA(abase, 1, k) * w0;
            acc2 += RowA(abase, 2, k) * w0;
            acc3 += RowA(abase, 3, k) * w0;
            if (k1 < gp.k) {
                acc0 += RowA(abase, 0, k1) * w1; acc1 += RowA(abase, 1, k1) * w1; acc2 += RowA(abase, 2, k1) * w1; acc3 += RowA(abase, 3, k1) * w1;
            }
            if (k2 < gp.k) {
                acc0 += RowA(abase, 0, k2) * w2; acc1 += RowA(abase, 1, k2) * w2; acc2 += RowA(abase, 2, k2) * w2; acc3 += RowA(abase, 3, k2) * w2;
            }
            if (k3 < gp.k) {
                acc0 += RowA(abase, 0, k3) * w3; acc1 += RowA(abase, 1, k3) * w3; acc2 += RowA(abase, 2, k3) * w3; acc3 += RowA(abase, 3, k3) * w3;
            }
        }
    }
    Ps[0 * 256 + sl * cols + col] = acc0;
    Ps[1 * 256 + sl * cols + col] = acc1;
    Ps[2 * 256 + sl * cols + col] = acc2;
    Ps[3 * 256 + sl * cols + col] = acc3;
    GroupMemoryBarrierWithGroupSync();
    uint row = t / cols, c = t % cols;
    uint gc = nt * cols + c;
    if (row < gp.m && gc < gp.n) {
        float s = Ps[row * 256 + c];
        for (uint i = 1; i < slices; i++) s += Ps[row * 256 + i * cols + c];
        StoreC(GC, GBias, s, gp.oc + b * gp.sc + row * gp.ldc + gc, row, gc);
    }
}

// B stored N x K. A workgroup owns 8 columns; 32 threads per column read consecutive k, so a warp reads 128 contiguous
// bytes of one row of B. gp.tilesN is the number of column groups per matrix.
[shader("compute")][numthreads(256, 1, 1)]
void GemmRowsNK(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * gp.gridX + gid.x;
    uint b = g / gp.tilesN, nt = g % gp.tilesN;
    if (b >= gp.batch) return;
    uint t = tid.x;
    uint lane = t % 32, cl = t / 32;
    uint gn = nt * 8 + cl;
    uint abase = gp.oa + b * gp.sa, bbase = gp.ob + b * gp.sb;
    float acc0 = 0, acc1 = 0, acc2 = 0, acc3 = 0;
    if (gn < gp.n) {
        // Four terms per step: the loads are independent, so they are issued together, while the sums still
        // chain in increasing k.
        for (uint k = lane; k < gp.k; k += 128) {
            uint k1 = k + 32, k2 = k + 64, k3 = k + 96;
            float w0 = asfloat(GB.Load((bbase + gn * gp.ldb + k) * 4));
            float w1 = k1 < gp.k ? asfloat(GB.Load((bbase + gn * gp.ldb + k1) * 4)) : 0.0f;
            float w2 = k2 < gp.k ? asfloat(GB.Load((bbase + gn * gp.ldb + k2) * 4)) : 0.0f;
            float w3 = k3 < gp.k ? asfloat(GB.Load((bbase + gn * gp.ldb + k3) * 4)) : 0.0f;
            acc0 += RowA(abase, 0, k) * w0;
            acc1 += RowA(abase, 1, k) * w0;
            acc2 += RowA(abase, 2, k) * w0;
            acc3 += RowA(abase, 3, k) * w0;
            if (k1 < gp.k) {
                acc0 += RowA(abase, 0, k1) * w1; acc1 += RowA(abase, 1, k1) * w1; acc2 += RowA(abase, 2, k1) * w1; acc3 += RowA(abase, 3, k1) * w1;
            }
            if (k2 < gp.k) {
                acc0 += RowA(abase, 0, k2) * w2; acc1 += RowA(abase, 1, k2) * w2; acc2 += RowA(abase, 2, k2) * w2; acc3 += RowA(abase, 3, k2) * w2;
            }
            if (k3 < gp.k) {
                acc0 += RowA(abase, 0, k3) * w3; acc1 += RowA(abase, 1, k3) * w3; acc2 += RowA(abase, 2, k3) * w3; acc3 += RowA(abase, 3, k3) * w3;
            }
        }
    }
    Ps[0 * 256 + cl * 32 + lane] = acc0;
    Ps[1 * 256 + cl * 32 + lane] = acc1;
    Ps[2 * 256 + cl * 32 + lane] = acc2;
    Ps[3 * 256 + cl * 32 + lane] = acc3;
    GroupMemoryBarrierWithGroupSync();
    uint row = t / 8, c = t % 8;
    uint gc = nt * 8 + c;
    if (row < gp.m && gc < gp.n) {
        float s = Ps[row * 256 + c * 32];
        for (uint i = 1; i < 32; i++) s += Ps[row * 256 + c * 32 + i];
        StoreC(GC, GBias, s, gp.oc + b * gp.sc + row * gp.ldc + gc, row, gc);
    }
}
