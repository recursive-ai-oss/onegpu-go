#include "common.hlsli"

// ---- where: bool condition, two operands of any 2-, 4- or 8-byte type ----

struct WhereParams {
    uint n; uint coff; uint aoff; uint boff;
    uint ooff; uint ty; uint gridX; uint pad0;
    uint dims[5]; uint sc[5]; uint sa[5]; uint sb[5];
};
[[vk::push_constant]] WhereParams wp;
[[vk::binding(0, 0)]] RWByteAddressBuffer WC;
[[vk::binding(1, 0)]] RWByteAddressBuffer WA;
[[vk::binding(2, 0)]] RWByteAddressBuffer WB;
[[vk::binding(3, 0)]] RWByteAddressBuffer WO;

[shader("compute")][numthreads(256, 1, 1)]
void EWWhere(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint sz = TSize(wp.ty);
    if (sz == 8) {
        uint e = FlatThread(gid, tid, wp.gridX);
        if (e >= wp.n) return;
        uint r = e;
        uint ic = wp.coff, ia = wp.aoff, ib = wp.boff;
        [unroll] for (int d = 4; d >= 0; d--) {
            uint dm = wp.dims[d];
            uint c = r % dm;
            r /= dm;
            ic += c * wp.sc[d];
            ia += c * wp.sa[d];
            ib += c * wp.sb[d];
        }
        bool cond = LoadBits(WC, 1, ic) != 0;
        Store64(WO, wp.ooff + e, cond ? Load64(WA, ia) : Load64(WB, ib));
        return;
    }
    uint lanes = 4 / sz;
    uint w = FlatThread(gid, tid, wp.gridX) + wp.ooff / lanes;
    if (w * lanes >= wp.ooff + wp.n) return;
    uint word = lanes > 1 ? WO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(wp.ooff);
        if (e < 0 || e >= int(wp.n)) continue;
        uint r = uint(e);
        uint ic = wp.coff, ia = wp.aoff, ib = wp.boff;
        [unroll] for (int d = 4; d >= 0; d--) {
            uint dm = wp.dims[d];
            uint c = r % dm;
            r /= dm;
            ic += c * wp.sc[d];
            ia += c * wp.sa[d];
            ib += c * wp.sb[d];
        }
        bool cond = LoadBits(WC, 1, ic) != 0;
        uint bits = cond ? LoadBits(WA, sz, ia) : LoadBits(WB, sz, ib);
        word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
    }
    WO.Store(w * 4, word);
}
