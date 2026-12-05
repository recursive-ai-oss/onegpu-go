#include "cvs_common.hlsli"

// Second pass of a product whose k was cut into ranges: adds the range sums of each element of C in range order, then
// applies alpha, beta, the bias and the activation. The planes hold one raw sum per element and range, laid out
// (range, batch, row, column) without padding.
[[vk::binding(0, 0)]] RWByteAddressBuffer GS;
[[vk::binding(2, 0)]] RWByteAddressBuffer GC;
[[vk::binding(3, 0)]] RWByteAddressBuffer GBias;

[shader("compute")][numthreads(256, 1, 1)]
void GemmSplitSum(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint idx = (gid.y * gp.gridX + gid.x) * 256 + tid.x;
    uint plane = gp.batch * gp.m * gp.n;
    if (idx >= plane) return;
    uint mn = gp.m * gp.n;
    uint b = idx / mn, r = idx % mn;
    uint gm = r / gp.n, gn = r % gp.n;
    float s = asfloat(GS.Load(idx * 4));
    for (uint i = 1; i < gp.split; i++) s += asfloat(GS.Load((i * plane + idx) * 4));
    StoreC(GC, GBias, s, gp.oc + b * gp.sc + gm * gp.ldc + gn, gm, gn);
}
