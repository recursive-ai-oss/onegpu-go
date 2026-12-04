#include "int_common.hlsli"

[[vk::binding(0, 0)]] RWByteAddressBuffer IA;
[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntNot(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint w = FlatThread(gid, tid, ip.gridX) + ip.ooff / 4;
    if (w * 4 >= ip.ooff + ip.n) return;
    uint word = IO.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(ip.ooff);
        if (e < 0 || e >= int(ip.n)) continue;
        word = PutLane(word, 1, l, LoadBits(IA, 1, ip.aoff + uint(e)) == 0 ? 1u : 0u);
    }
    IO.Store(w * 4, word);
}

// Fill with the element bits in v0 (v1 as the high word of an 8-byte element); ty gives the element size through its type.
