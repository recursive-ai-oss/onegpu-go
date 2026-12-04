#include "common.hlsli"

// Layer and RMS normalisation over the last axis: one workgroup per row, fixed trees for the mean and the variance
// (two passes over the row, so the variance is a sum of squares of differences). Scale and bias are optional; RMS
// ignores the bias. Half rows are written a word at a time.
struct NormParams {
    uint ty; uint xoff; uint ooff; uint rows;
    uint len; uint rms; uint hasScale; uint hasBias;
    uint soff; uint boff; float eps; uint gridX;
};
[[vk::push_constant]] NormParams np;
[[vk::binding(0, 0)]] RWByteAddressBuffer NX;
[[vk::binding(1, 0)]] RWByteAddressBuffer NS;
[[vk::binding(2, 0)]] RWByteAddressBuffer NO;
[[vk::binding(3, 0)]] RWByteAddressBuffer NB;

groupshared float nsh[256];

float NTreeSum(float v, uint t) {
    nsh[t] = v;
    GroupMemoryBarrierWithGroupSync();
    for (uint s = 128; s > 0; s >>= 1) {
        if (t < s) nsh[t] = nsh[t] + nsh[t + s];
        GroupMemoryBarrierWithGroupSync();
    }
    float r = nsh[0];
    GroupMemoryBarrierWithGroupSync();
    return r;
}

float NormValue(uint row, uint k, float mean, float inv) {
    float x = LoadF(NX, np.ty, np.xoff + row * np.len + k);
    float y = (np.rms != 0 ? x : x - mean) * inv;
    if (np.hasScale != 0) y = y * LoadF(NS, np.ty, np.soff + k);
    if (np.hasBias != 0 && np.rms == 0) y = y + LoadF(NB, np.ty, np.boff + k);
    return y;
}

[shader("compute")][numthreads(256, 1, 1)]
void NmNorm(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint row = gid.y * np.gridX + gid.x;
    uint t = tid.x;
    if (row >= np.rows) return;
    float n = float(np.len);
    float mean = 0.0f;
    if (np.rms == 0) {
        float s = 0.0f;
        for (uint k = t; k < np.len; k += 256) s += LoadF(NX, np.ty, np.xoff + row * np.len + k);
        mean = NTreeSum(s, t) / n;
    }
    float q = 0.0f;
    for (uint k = t; k < np.len; k += 256) {
        float x = LoadF(NX, np.ty, np.xoff + row * np.len + k);
        float d = np.rms != 0 ? x : x - mean;
        q += d * d;
    }
    float inv = 1.0f / sqrt(NTreeSum(q, t) / n + np.eps);
    uint ob = np.ooff + row * np.len;
    if (TSize(np.ty) == 2) {
        for (uint k = 2 * t; k < np.len; k += 512) {
            uint lo = FloatToBits(np.ty, NormValue(row, k, mean, inv));
            uint hi = FloatToBits(np.ty, NormValue(row, k + 1, mean, inv));
            NO.Store((ob + k) * 2, lo | (hi << 16));
        }
        return;
    }
    for (uint k = t; k < np.len; k += 256) NO.Store((ob + k) * 4, asuint(NormValue(row, k, mean, inv)));
}
