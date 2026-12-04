#include "common.hlsli"

// DynamicQuantizeLinear, second pass: y = clamp(round_half_even(x / scale) + zero, 0, 255), NaN going to 0; an all-zero
// input (scale 1, zero point 0 from the first pass) gives zeros.
struct DaParams { uint n; uint gridX; uint xoff; uint ooff; uint soff; uint zoff; };
[[vk::push_constant]] DaParams da;
[[vk::binding(0, 0)]] RWByteAddressBuffer AX;
[[vk::binding(1, 0)]] RWByteAddressBuffer AO;
[[vk::binding(2, 0)]] RWByteAddressBuffer AS;
[[vk::binding(3, 0)]] RWByteAddressBuffer AZ;

[shader("compute")][numthreads(256, 1, 1)]
void QtDynApply(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, da.gridX);
    uint w = flat + da.ooff / 4;
    if (w * 4 >= da.ooff + da.n) return;
    float scale = asfloat(AS.Load(da.soff * 4));
    float zp = float(LoadBits(AZ, 1, da.zoff));
    uint word = AO.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(da.ooff);
        if (e < 0 || e >= int(da.n)) continue;
        float x = asfloat(AX.Load((da.xoff + uint(e)) * 4));
        precise float q = DivExact(x, scale);
        precise float r = round(q);
        precise float t = r + zp;
        uint b = 0;
        if (!IsNaNBits(asuint(t))) b = uint(min(max(t, 0.0f), 255.0f));
        word = PutLane(word, 1, l, b);
    }
    AO.Store(w * 4, word);
}
