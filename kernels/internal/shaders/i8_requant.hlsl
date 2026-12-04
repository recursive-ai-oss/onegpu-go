#include "common.hlsli"

// The second pass of the requantized form: y = clamp(round_half_even(float(sum) * multiplier) + zeroY) from the int32
// sums of the first pass, with NaN going to the smallest value. A thread owns a whole output word, so neighbours of
// the range keep their bytes.
struct RqParams {
    uint n; uint total; uint ooff; uint soff;
    uint vec; uint moff; uint zpy; uint signedY;
    uint gridX; uint pad0; uint pad1; uint pad2;
};
[[vk::push_constant]] RqParams rq;
[[vk::binding(0, 0)]] RWByteAddressBuffer RS;
[[vk::binding(1, 0)]] RWByteAddressBuffer RM;
[[vk::binding(2, 0)]] RWByteAddressBuffer RY;

[shader("compute")][numthreads(256, 1, 1)]
void I8Requant(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint w = FlatThread(gid, tid, rq.gridX) + rq.ooff / 4;
    if (w * 4 >= rq.ooff + rq.total) return;
    uint word = RY.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(rq.ooff);
        if (e < 0 || e >= int(rq.total)) continue;
        uint col = uint(e) % rq.n;
        precise float f = float(int(RS.Load((rq.soff + uint(e)) * 4)));
        float mult = asfloat(RM.Load((rq.moff + (rq.vec != 0 ? col : 0)) * 4));
        precise float p = f * mult;
        float rr = round(p);
        float lo = rq.signedY != 0 ? -128.0f : 0.0f;
        float hi = rq.signedY != 0 ? 127.0f : 255.0f;
        float v;
        if (IsNaNBits(asuint(rr))) v = lo;
        else v = clamp(rr + float(int(rq.zpy)), lo, hi);
        word = PutLane(word, 1, l, uint(int(v)) & 0xFFu);
    }
    RY.Store(w * 4, word);
}
