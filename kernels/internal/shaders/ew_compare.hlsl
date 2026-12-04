#include "common.hlsli"

// ---- compare: float or half operands, bool result ----

#define C_EQ 0
#define C_LT 1
#define C_GT 2
#define C_LE 3
#define C_GE 4

struct CompareParams {
    uint n; uint aoff; uint boff; uint ooff;
    uint op; uint ty; uint gridX; uint pad0;
    uint dims[6]; uint sa[6]; uint sb[6];
};
[[vk::push_constant]] CompareParams cp;
[[vk::binding(0, 0)]] RWByteAddressBuffer CA;
[[vk::binding(1, 0)]] RWByteAddressBuffer CB;
[[vk::binding(2, 0)]] RWByteAddressBuffer CO;

[shader("compute")][numthreads(256, 1, 1)]
void EWCompare(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint w = FlatThread(gid, tid, cp.gridX) + cp.ooff / 4;
    if (w * 4 >= cp.ooff + cp.n) return;
    uint word = CO.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(cp.ooff);
        if (e < 0 || e >= int(cp.n)) continue;
        uint r = uint(e);
        uint ia = cp.aoff, ib = cp.boff;
        [unroll] for (int d = 5; d >= 0; d--) {
            uint dm = cp.dims[d];
            uint c = r % dm;
            r /= dm;
            ia += c * cp.sa[d];
            ib += c * cp.sb[d];
        }
        float a = LoadF(CA, cp.ty, ia), b = LoadF(CB, cp.ty, ib);
        bool res = false;
        if (!IsNaNBits(asuint(a)) && !IsNaNBits(asuint(b))) {
            switch (cp.op) {
            case C_EQ: res = a == b; break;
            case C_LT: res = a < b; break;
            case C_GT: res = a > b; break;
            case C_LE: res = a <= b; break;
            default: res = a >= b; break;
            }
        }
        word = PutLane(word, 1, l, res ? 1u : 0u);
    }
    CO.Store(w * 4, word);
}

