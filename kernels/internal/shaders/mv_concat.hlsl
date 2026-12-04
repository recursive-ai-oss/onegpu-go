#include "common.hlsli"

// Concat of up to four inputs along one axis, viewed as (outer, axis, inner). Output elements that belong to none of
// this pass's inputs keep their value, so a longer list is chained over several passes.

struct ConcatParams {
    uint n; uint ooff; uint sz; uint gridX;
    uint inner; uint axisTotal; uint count; uint pad0;
    uint a0[4]; uint len[4]; uint off[4];
};
[[vk::push_constant]] ConcatParams kp;
[[vk::binding(0, 0)]] RWByteAddressBuffer K0;
[[vk::binding(1, 0)]] RWByteAddressBuffer K1;
[[vk::binding(2, 0)]] RWByteAddressBuffer K2;
[[vk::binding(3, 0)]] RWByteAddressBuffer K3;
[[vk::binding(4, 0)]] RWByteAddressBuffer KO;

uint LoadIn(uint j, uint i, out bool ok) {
    ok = true;
    if (kp.sz == 8) { ok = false; return 0; }
    if (j == 0) return LoadBits(K0, kp.sz, i);
    if (j == 1) return LoadBits(K1, kp.sz, i);
    if (j == 2) return LoadBits(K2, kp.sz, i);
    return LoadBits(K3, kp.sz, i);
}

I64 LoadIn64(uint j, uint i) {
    if (j == 0) return Load64(K0, i);
    if (j == 1) return Load64(K1, i);
    if (j == 2) return Load64(K2, i);
    return Load64(K3, i);
}

// The input and its element index for output element e, or j = 4 when no input of this pass holds it.
void Locate(uint e, out uint j, out uint idx) {
    uint i = e % kp.inner;
    uint t = e / kp.inner;
    uint a = t % kp.axisTotal;
    uint o = t / kp.axisTotal;
    j = 4;
    idx = 0;
    for (uint q = 0; q < 4; q++) {
        if (q < kp.count && a >= kp.a0[q] && a < kp.a0[q] + kp.len[q]) {
            j = q;
            idx = kp.off[q] + (o * kp.len[q] + (a - kp.a0[q])) * kp.inner + i;
        }
    }
}

[shader("compute")][numthreads(256, 1, 1)]
void MvConcat(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    if (kp.sz == 8) {
        uint e = FlatThread(gid, tid, kp.gridX);
        if (e >= kp.n) return;
        uint j, idx;
        Locate(e, j, idx);
        if (j < 4) Store64(KO, kp.ooff + e, LoadIn64(j, idx));
        return;
    }
    uint lanes = 4 / kp.sz;
    uint w = FlatThread(gid, tid, kp.gridX) + kp.ooff / lanes;
    if (w * lanes >= kp.ooff + kp.n) return;
    uint word = lanes > 1 ? KO.Load(w * 4) : 0;
    bool any = false;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(kp.ooff);
        if (e < 0 || e >= int(kp.n)) continue;
        uint j, idx;
        Locate(uint(e), j, idx);
        if (j >= 4) continue;
        bool ok;
        uint bits = LoadIn(j, idx, ok);
        word = lanes > 1 ? PutLane(word, kp.sz, l, bits) : bits;
        any = true;
    }
    if (any || lanes > 1) KO.Store(w * 4, word);
}
