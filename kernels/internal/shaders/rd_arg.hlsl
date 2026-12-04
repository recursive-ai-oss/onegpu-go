#include "common.hlsli"

// ArgMax and ArgMin along one axis, viewed as (outer, axis, inner), with a 64-bit result. NaN counts as the extreme
// value and the first NaN wins; among equal values the lowest index wins. One group per output; a fixed tree joins
// the threads.
struct ArgParams {
    uint isMax; uint ty; uint xoff; uint ooff;
    uint outputs; uint axisLen; uint inner; uint gridX;
};
[[vk::push_constant]] ArgParams ap;
[[vk::binding(0, 0)]] RWByteAddressBuffer AX;
[[vk::binding(2, 0)]] RWByteAddressBuffer AO;

groupshared float ash[256];
groupshared uint aidx[256];

// true when (a, ia) beats (b, ib)
bool Beats(float a, uint ia, float b, uint ib) {
    bool na = IsNaNBits(asuint(a)), nb = IsNaNBits(asuint(b));
    if (na || nb) {
        if (na && nb) return ia < ib;
        return na;
    }
    if (a == b) return ia < ib;
    return ap.isMax != 0 ? a > b : a < b;
}

[shader("compute")][numthreads(256, 1, 1)]
void RdArg(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint o = gid.y * ap.gridX + gid.x;
    uint t = tid.x;
    if (o >= ap.outputs) return;
    uint base = ap.xoff + (o / ap.inner) * ap.axisLen * ap.inner + (o % ap.inner);
    float best = 0;
    uint bi = 0xFFFFFFFFu;
    for (uint k = t; k < ap.axisLen; k += 256) {
        float v = LoadF(AX, ap.ty, base + k * ap.inner);
        if (bi == 0xFFFFFFFFu || Beats(v, k, best, bi)) { best = v; bi = k; }
    }
    ash[t] = best;
    aidx[t] = bi;
    GroupMemoryBarrierWithGroupSync();
    for (uint s = 128; s > 0; s >>= 1) {
        if (t < s) {
            uint ib = aidx[t + s];
            if (ib != 0xFFFFFFFFu && (aidx[t] == 0xFFFFFFFFu || Beats(ash[t + s], ib, ash[t], aidx[t]))) {
                ash[t] = ash[t + s];
                aidx[t] = ib;
            }
        }
        GroupMemoryBarrierWithGroupSync();
    }
    if (t == 0) Store64(AO, ap.ooff + o, MakeI64(aidx[0], 0));
}
