#include "int_common.hlsli"

[[vk::binding(0, 0)]] RWByteAddressBuffer IA;
[[vk::binding(1, 0)]] RWByteAddressBuffer IB;
[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntBinary(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint e = FlatThread(gid, tid, ip.gridX);
    if (e >= ip.n) return;
    uint ia, ib;
    Broadcast(e, ia, ib);
    if (ip.ty == T_I64) {
        Store64(IO, ip.ooff + e, Bin64(ip.op, Load64(IA, ia), Load64(IB, ib)));
    } else {
        IO.Store((ip.ooff + e) * 4, Bin32(ip.op, IA.Load(ia * 4), IB.Load(ib * 4)));
    }
}
