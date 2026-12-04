#include "common.hlsli"

// Softmax and log-softmax along one axis, viewed as (outer, axis, inner). One workgroup per row; two fixed trees in
// workgroup memory (the maximum, then the sum of exponentials), so the bits do not depend on the mode or the run.
// A row with a NaN, a +infinity or only -infinity gives NaN for every element; -infinity beside finite values gives 0
// (log: -infinity). NaN is tested on the bits because compilers may assume it never occurs.
struct SoftmaxParams {
    uint ty; uint xoff; uint ooff; uint rows;
    uint len; uint inner; uint isLog; uint gridX;
};
[[vk::push_constant]] SoftmaxParams sp;
[[vk::binding(0, 0)]] RWByteAddressBuffer SX;
[[vk::binding(2, 0)]] RWByteAddressBuffer SO;

groupshared float ssh[256];

float TreeMax(float v, uint t) {
    ssh[t] = v;
    GroupMemoryBarrierWithGroupSync();
    for (uint s = 128; s > 0; s >>= 1) {
        if (t < s) {
            float a = ssh[t], b = ssh[t + s];
            ssh[t] = IsNaNBits(asuint(a)) ? a : (IsNaNBits(asuint(b)) ? b : max(a, b));
        }
        GroupMemoryBarrierWithGroupSync();
    }
    float r = ssh[0];
    GroupMemoryBarrierWithGroupSync();
    return r;
}

float TreeSum(float v, uint t) {
    ssh[t] = v;
    GroupMemoryBarrierWithGroupSync();
    for (uint s = 128; s > 0; s >>= 1) {
        if (t < s) ssh[t] = ssh[t] + ssh[t + s];
        GroupMemoryBarrierWithGroupSync();
    }
    float r = ssh[0];
    GroupMemoryBarrierWithGroupSync();
    return r;
}

[shader("compute")][numthreads(256, 1, 1)]
void SmSoftmax(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint row = gid.y * sp.gridX + gid.x;
    uint t = tid.x;
    if (row >= sp.rows) return;
    uint xb = sp.xoff + (row / sp.inner) * sp.len * sp.inner + (row % sp.inner);
    uint ob = sp.ooff + (row / sp.inner) * sp.len * sp.inner + (row % sp.inner);
    float m = asfloat(0xFF800000u);
    for (uint k = t; k < sp.len; k += 256) {
        float v = LoadF(SX, sp.ty, xb + k * sp.inner);
        m = IsNaNBits(asuint(m)) ? m : (IsNaNBits(asuint(v)) ? v : max(m, v));
    }
    m = TreeMax(m, t);
    bool bad = IsNaNBits(asuint(m)) || (asuint(m) & 0x7FFFFFFFu) == 0x7F800000u;
    float top = bad ? 0.0f : m;
    float s = 0.0f;
    for (uint k = t; k < sp.len; k += 256) s += exp(LoadF(SX, sp.ty, xb + k * sp.inner) - top);
    s = TreeSum(s, t);
    float ls = log(s);
    if (TSize(sp.ty) == 2) {
        // a row of 16-bit elements (inner is 1, offsets even): a thread writes whole words
        for (uint k = 2 * t; k < sp.len; k += 512) {
            uint word = 0;
            for (uint l = 0; l < 2; l++) {
                float r = asfloat(0x7FC00000u);
                if (!bad) {
                    float sh = LoadF(SX, sp.ty, xb + k + l) - top;
                    r = sp.isLog != 0 ? sh - ls : exp(sh) / s;
                }
                word |= FloatToBits(sp.ty, r) << (16 * l);
            }
            SO.Store((ob + k) * 2, word);
        }
        return;
    }
    for (uint k = t; k < sp.len; k += 256) {
        float r = asfloat(0x7FC00000u);
        if (!bad) {
            float sh = LoadF(SX, sp.ty, xb + k * sp.inner) - top;
            r = sp.isLog != 0 ? sh - ls : exp(sh) / s;
        }
        SO.Store((ob + k * sp.inner) * 4, asuint(r));
    }
}
