#include "common.hlsli"

// Global max and average pooling: one workgroup per output word reduces the planes whose results live in it (two for
// Half). Sums use a fixed tree, so the result is the same on every run. Max ignores NaN and never goes below the lowest
// finite value of the type.
struct GlobalParams {
    uint planes; uint size; uint t; uint kind;
    uint xoff; uint ooff; uint gridX; uint pad0;
};
[[vk::push_constant]] GlobalParams gl;
[[vk::binding(0, 0)]] RWByteAddressBuffer GX;
[[vk::binding(1, 0)]] RWByteAddressBuffer GO;

groupshared float gsh[256];

[shader("compute")][numthreads(256, 1, 1)]
void PlGlobal(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint lanes = gl.t == T_F32 ? 1 : 2;
    uint w = gid.y * gl.gridX + gid.x + gl.ooff / lanes;
    uint word = 0;
    if (lanes > 1) word = GO.Load(w * 4);
    float low = gl.t == T_F16 ? -65504.0f : -3.4028234663852886e38f;
    bool touched = false;
    for (uint l = 0; l < lanes; l++) {
        int p = int(w * lanes + l) - int(gl.ooff);
        bool live = p >= 0 && p < int(gl.planes);
        if (live) touched = true;
        float acc = gl.kind == 0 ? -3.4028234663852886e38f : 0.0f;
        if (live) {
            uint base = gl.xoff + uint(p) * gl.size;
            if (gl.kind == 0) acc = asfloat(0xFF800000u);
            for (uint i = tid.x; i < gl.size; i += 256) {
                float v = LoadF(GX, gl.t, base + i);
                if (gl.kind == 0) {
                    if (!IsNaNBits(asuint(v)) && v > acc) acc = v;
                } else {
                    acc += v;
                }
            }
        }
        gsh[tid.x] = acc;
        GroupMemoryBarrierWithGroupSync();
        for (uint s = 128; s > 0; s >>= 1) {
            if (tid.x < s) {
                float a = gsh[tid.x];
                float b = gsh[tid.x + s];
                gsh[tid.x] = gl.kind == 0 ? (b > a ? b : a) : a + b;
            }
            GroupMemoryBarrierWithGroupSync();
        }
        if (tid.x == 0 && live) {
            float r = gsh[0];
            if (gl.kind == 0) r = max(r, low);
            else r = r / float(gl.size);
            uint bits = FloatToBits(gl.t, r);
            if (lanes == 1) word = bits;
            else word = PutLane(word, 2, l, bits);
        }
        GroupMemoryBarrierWithGroupSync();
    }
    if (tid.x == 0 && touched) GO.Store(w * 4, word);
}
