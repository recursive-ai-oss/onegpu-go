#include "int_common.hlsli"

[[vk::binding(0, 0)]] RWByteAddressBuffer IA;
[[vk::binding(1, 0)]] RWByteAddressBuffer IB;
[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntLogic(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint w = FlatThread(gid, tid, ip.gridX) + ip.ooff / 4;
    if (w * 4 >= ip.ooff + ip.n) return;
    uint word = IO.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(ip.ooff);
        if (e < 0 || e >= int(ip.n)) continue;
        uint ia, ib;
        Broadcast(uint(e), ia, ib);
        bool a = LoadBits(IA, 1, ia) != 0, b = LoadBits(IB, 1, ib) != 0;
        bool r = ip.op == 0 ? (a && b) : (ip.op == 1 ? (a || b) : (a != b));
        word = PutLane(word, 1, l, r ? 1u : 0u);
    }
    IO.Store(w * 4, word);
}

// y = not x for bool tensors: x at aoff, y at ooff.
