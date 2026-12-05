#include "common.hlsli"

// Finishes a split-k convolution: adds the float32 partial sums of each output element in range order, then bias,
// residual and the activation, each step rounded to float32. One invocation owns an element (float32) or a whole 32-bit
// word of two elements (Half), so no atomics are needed.
struct ReduceParams {
    uint ty; uint n; uint nsplit; uint npix;
    uint cout; uint flags; uint boff; uint roff;
    uint ooff; uint act; float p0; float p1;
    uint gridX;
};
[[vk::push_constant]] ReduceParams rp;
[[vk::binding(0, 0)]] RWByteAddressBuffer RP;
[[vk::binding(2, 0)]] RWByteAddressBuffer RB;
[[vk::binding(3, 0)]] RWByteAddressBuffer RR;
[[vk::binding(4, 0)]] RWByteAddressBuffer RO;

float Finish(uint e) {
    precise float y = asfloat(RP.Load(e * 4));
    for (uint s = 1; s < rp.nsplit; s++) y = y + asfloat(RP.Load((s * rp.n + e) * 4));
    if ((rp.flags & 1u) != 0) y = y + LoadF(RB, rp.ty, rp.boff + (e / rp.npix) % rp.cout);
    if ((rp.flags & 2u) != 0) y = y + LoadF(RR, rp.ty, rp.roff + e);
    return ApplyUnary(rp.act, y, rp.p0, rp.p1);
}

[shader("compute")][numthreads(256, 1, 1)]
void ConvReduce(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, rp.gridX);
    if (rp.ty == T_F32) {
        if (flat >= rp.n) return;
        RO.Store((rp.ooff + flat) * 4, asuint(Finish(flat)));
        return;
    }
    uint w = flat + rp.ooff / 2;
    if (w * 2 >= rp.ooff + rp.n) return;
    uint word = RO.Load(w * 4);
    for (uint l = 0; l < 2; l++) {
        int e = int(w * 2 + l) - int(rp.ooff);
        if (e < 0 || e >= int(rp.n)) continue;
        word = PutLane(word, 2, l, FloatToHalf(Finish(uint(e))));
    }
    RO.Store(w * 4, word);
}
