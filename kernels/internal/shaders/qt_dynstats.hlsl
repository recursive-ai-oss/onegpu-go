#include "common.hlsli"

// DynamicQuantizeLinear, first pass: one workgroup finds lo = min(0, min x) and hi = max(0, max x) and writes the
// scale (hi - lo) / 255 and the zero point clamp(round_half_even(-(lo / scale)), 0, 255). NaN elements are ignored. An
// all-zero input gives scale 1 and zero point 0.
struct DsParams { uint count; uint xoff; uint soff; uint zoff; };
[[vk::push_constant]] DsParams ds;
[[vk::binding(0, 0)]] RWByteAddressBuffer SX;
[[vk::binding(2, 0)]] RWByteAddressBuffer SS;
[[vk::binding(3, 0)]] RWByteAddressBuffer SZ;

groupshared float smin[256];
groupshared float smax[256];

[shader("compute")][numthreads(256, 1, 1)]
void QtDynStats(uint3 tid : SV_GroupThreadID) {
    float lo = 0.0f;
    float hi = 0.0f;
    for (uint i = tid.x; i < ds.count; i += 256) {
        float v = asfloat(SX.Load((ds.xoff + i) * 4));
        if (!IsNaNBits(asuint(v))) {
            lo = min(lo, v);
            hi = max(hi, v);
        }
    }
    smin[tid.x] = lo;
    smax[tid.x] = hi;
    GroupMemoryBarrierWithGroupSync();
    for (uint s = 128; s > 0; s >>= 1) {
        if (tid.x < s) {
            smin[tid.x] = min(smin[tid.x], smin[tid.x + s]);
            smax[tid.x] = max(smax[tid.x], smax[tid.x + s]);
        }
        GroupMemoryBarrierWithGroupSync();
    }
    if (tid.x != 0) return;
    float l = smin[0];
    float h = smax[0];
    precise float range = h - l;
    float scale = DivExact(range, 255.0f);
    float zp = 0.0f;
    if (scale == 0.0f) {
        scale = 1.0f;
    } else {
        precise float q = DivExact(l, scale);
        zp = min(max(round(-q), 0.0f), 255.0f);
    }
    SS.Store(ds.soff * 4, asuint(scale));
    uint zw = (ds.zoff / 4) * 4;
    uint lane = ds.zoff & 3;
    SZ.Store(zw, PutLane(SZ.Load(zw), 1, lane, uint(zp)));
}
