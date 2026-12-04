#include "common.hlsli"

// ---- unary ----

struct UnaryParams {
    uint n; uint xoff; uint yoff; uint op;
    float p0; float p1; uint ty; uint gridX;
};
[[vk::push_constant]] UnaryParams up;
[[vk::binding(0, 0)]] RWByteAddressBuffer UX;
[[vk::binding(1, 0)]] RWByteAddressBuffer UY;

[shader("compute")][numthreads(256, 1, 1)]
void EWUnary(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint sz = TSize(up.ty);
    uint lanes = 4 / sz;
    uint w = FlatThread(gid, tid, up.gridX) + up.yoff / lanes;
    if (w * lanes >= up.yoff + up.n) return;
    uint word = lanes > 1 ? UY.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(up.yoff);
        if (e < 0 || e >= int(up.n)) continue;
        float x = LoadF(UX, up.ty, up.xoff + uint(e));
        uint bits = FloatToBits(up.ty, ApplyUnary(up.op, x, up.p0, up.p1));
        word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
    }
    UY.Store(w * 4, word);
}

