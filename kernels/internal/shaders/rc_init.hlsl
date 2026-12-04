#include "rc_common.hlsli"

// Writes the initial hidden state (block 0) and the cell state (block 1) of the state buffer from the optional initial
// operands (layout 0: [dirs, batch, hidden]; layout 1: [batch, dirs, hidden]) or zeros.
struct InitParams {
    uint flags;   // bit 0 has initial H, 1 has initial C, 2 layout 1, 8-9 element type
    uint dirs; uint batch; uint hid; uint ho; uint co; uint so; uint gridX;
};
[[vk::push_constant]] InitParams ip;
[[vk::binding(0, 0)]] RWByteAddressBuffer IH;
[[vk::binding(1, 0)]] RWByteAddressBuffer IC;
[[vk::binding(5, 0)]] RWByteAddressBuffer IS;

[shader("compute")][numthreads(256, 1, 1)]
void RcInit(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint i = (gid.y * ip.gridX + gid.x) * 256 + tid.x;
    uint unit = ip.dirs * ip.batch * ip.hid;
    if (i >= unit) return;
    uint u = i % ip.hid;
    uint r = i / ip.hid;
    uint b = r % ip.batch;
    uint d = r / ip.batch;
    uint src = (ip.flags & 4u) != 0 ? (b * ip.dirs + d) * ip.hid + u : i;
    uint ty = (ip.flags >> 8) & 3u;
    float h = 0.0f, c = 0.0f;
    if ((ip.flags & 1u) != 0) h = LoadF(IH, ty, ip.ho + src);
    if ((ip.flags & 2u) != 0) c = LoadF(IC, ty, ip.co + src);
    IS.Store((ip.so + i) * 4, asuint(h));
    IS.Store((ip.so + unit + i) * 4, asuint(c));
}
