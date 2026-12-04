#include "rd_common.hlsli"

// Pass two: one group per output word joins the chunk partials in chunk order and stores the finished values.
[[vk::binding(1, 0)]] RWByteAddressBuffer FP;
[[vk::binding(2, 0)]] RWByteAddressBuffer FO;

[shader("compute")][numthreads(256, 1, 1)]
void RdFinal(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * rp.gridX + gid.x;
    if (tid.x != 0) return;
    uint sz = TSize(rp.ty);
    uint lanes = 4 / sz;
    uint w = g + rp.ooff / lanes;
    if (w * lanes >= rp.ooff + rp.outputs) return;
    uint word = lanes > 1 ? FO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(rp.ooff);
        if (e < 0 || e >= int(rp.outputs)) continue;
        float acc = RIdentity(rp.op);
        for (uint c = 0; c < rp.chunks; c++) acc = RCombine(rp.op, acc, asfloat(FP.Load((rp.scoff + uint(e) * rp.chunks + c) * 4)));
        uint bits = FloatToBits(rp.ty, RFinal(rp.op, acc, rp.rlen));
        word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
    }
    FO.Store(w * 4, word);
}
