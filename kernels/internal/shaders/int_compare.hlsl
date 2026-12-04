#include "int_common.hlsli"

[[vk::binding(0, 0)]] RWByteAddressBuffer IA;
[[vk::binding(1, 0)]] RWByteAddressBuffer IB;
[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntCompare(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint w = FlatThread(gid, tid, ip.gridX) + ip.ooff / 4;
    if (w * 4 >= ip.ooff + ip.n) return;
    uint word = IO.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(ip.ooff);
        if (e < 0 || e >= int(ip.n)) continue;
        uint ia, ib;
        Broadcast(uint(e), ia, ib);
        bool lt, eq;
        if (ip.ty == T_I64) {
            I64 a = Load64(IA, ia), b = Load64(IB, ib);
            lt = Less64(a, b); eq = Eq64(a, b);
        } else if (ip.ty == T_U8) {
            uint a = LoadBits(IA, 1, ia), b = LoadBits(IB, 1, ib);
            lt = a < b; eq = a == b;
        } else {
            int a = int(IA.Load(ia * 4)), b = int(IB.Load(ib * 4));
            lt = a < b; eq = a == b;
        }
        bool r;
        switch (ip.op) {
        case 0: r = eq; break;
        case 1: r = lt; break;
        case 2: r = !lt && !eq; break;
        case 3: r = lt || eq; break;
        default: r = !lt; break;
        }
        word = PutLane(word, 1, l, r ? 1u : 0u);
    }
    IO.Store(w * 4, word);
}
