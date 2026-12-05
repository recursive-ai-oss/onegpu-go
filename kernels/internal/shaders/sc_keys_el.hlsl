#include "sc_common.hlsli"

// ScatterElements, sorted path, step 1: the target element of every update. Writes key[i] (the element's offset from the
// start of the output, or `sent` for an update with an invalid index) and perm[i] = i into one buffer of 2n words, for
// the radix passes that group the updates by target while keeping each target's updates in their own order.
struct KeyParams {
    uint n; uint isz; uint ioff; uint gridX;
    uint opcode; uint rank; uint axis; uint axisLen;
    uint sent; uint pad0; uint pad1; uint pad2;
    uint dims[6]; uint dst[6];
};
[[vk::push_constant]] KeyParams kp;
[[vk::binding(0, 0)]] RWByteAddressBuffer KI;
[[vk::binding(1, 0)]] RWByteAddressBuffer KK;
[[vk::binding(2, 0)]] RWByteAddressBuffer KS;

[shader("compute")][numthreads(256, 1, 1)]
void ScKeysEl(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, kp.gridX);
    if (flat == 0 && kp.opcode != 0) KS.Store(4, kp.opcode);
    if (flat >= kp.n) return;
    uint rem = flat;
    uint dbase = 0;
    [unroll] for (int d = 5; d >= 0; d--) {
        if (uint(d) < kp.rank) {
            uint dm = kp.dims[d];
            uint c = rem % dm;
            rem /= dm;
            if (uint(d) != kp.axis) dbase += c * kp.dst[d];
        }
    }
    int v;
    uint tj;
    uint key = kp.sent;
    if (LoadIndex(KI, kp.isz, kp.ioff + flat, v) && NormIndex(v, kp.axisLen, tj)) {
        key = dbase + tj * kp.dst[kp.axis];
    } else if (kp.opcode != 0) {
        uint o;
        KS.InterlockedMin(0, flat, o);
    }
    KK.Store(flat * 4, key);
    KK.Store((kp.n + flat) * 4, flat);
}
