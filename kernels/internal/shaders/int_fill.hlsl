#include "int_common.hlsli"

[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntFill(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint sz = TSize(ip.ty);
    if (sz == 8) {
        uint e = FlatThread(gid, tid, ip.gridX);
        if (e >= ip.n) return;
        Store64(IO, ip.ooff + e, MakeI64(ip.v0, ip.v1));
        return;
    }
    uint lanes = 4 / sz;
    uint w = FlatThread(gid, tid, ip.gridX) + ip.ooff / lanes;
    if (w * lanes >= ip.ooff + ip.n) return;
    uint word = lanes > 1 ? IO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(ip.ooff);
        if (e < 0 || e >= int(ip.n)) continue;
        word = lanes > 1 ? PutLane(word, sz, l, ip.v0) : ip.v0;
    }
    IO.Store(w * 4, word);
}

// Range: out[i] = start + i * delta. Integers wrap; float32 rounds the product and the sum separately.
// start is (v0, v1) and delta (v2, v3) as raw bits (float32 in the low words).
