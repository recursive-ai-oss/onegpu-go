#include "int_common.hlsli"

[[vk::binding(0, 0)]] RWByteAddressBuffer IA;
[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntUnary(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint e = FlatThread(gid, tid, ip.gridX);
    if (e >= ip.n) return;
    // op 0 neg, 1 abs; x at aoff, y at ooff
    if (ip.ty == T_I64) {
        I64 v = Load64(IA, ip.aoff + e);
        Store64(IO, ip.ooff + e, ip.op == 0 ? Neg64(v) : Abs64(v));
    } else {
        uint v = IA.Load((ip.aoff + e) * 4);
        uint r = ip.op == 0 ? 0u - v : (int(v) < 0 ? 0u - v : v);
        IO.Store((ip.ooff + e) * 4, r);
    }
}
