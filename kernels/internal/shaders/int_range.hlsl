#include "int_common.hlsli"

[[vk::binding(2, 0)]] RWByteAddressBuffer IO;

[shader("compute")][numthreads(256, 1, 1)]
void IntRange(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint e = FlatThread(gid, tid, ip.gridX);
    if (e >= ip.n) return;
    if (ip.ty == T_F32) {
        // A count is below 2^31, so the OR adds nothing; it only hides the product from a driver compiler that would otherwise fuse it
        // with the add below (some Direct3D 12 drivers contract a precise multiply and add).
        precise float m = asfloat(asuint(float(e) * asfloat(ip.v2)) | (ip.n >> 31));
        precise float r = m + asfloat(ip.v0);
        IO.Store((ip.ooff + e) * 4, asuint(r));
    } else if (ip.ty == T_I64) {
        I64 r = Add64(MakeI64(ip.v0, ip.v1), Mul64(MakeI64(ip.v2, ip.v3), MakeI64(e, 0)));
        Store64(IO, ip.ooff + e, r);
    } else {
        IO.Store((ip.ooff + e) * 4, ip.v0 + ip.v2 * e);
    }
}
