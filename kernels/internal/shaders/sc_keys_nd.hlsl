#include "sc_common.hlsli"

// ScatterND, sorted path, step 1: the target element of every update element (see sc_keys_el.hlsl).
struct NdKeyParams {
    uint n; uint isz; uint ioff; uint gridX;
    uint opcode; uint k; uint slice; uint sent;
    uint dims[6]; uint strides[6];
};
[[vk::push_constant]] NdKeyParams kp;
[[vk::binding(0, 0)]] RWByteAddressBuffer KI;
[[vk::binding(1, 0)]] RWByteAddressBuffer KK;
[[vk::binding(2, 0)]] RWByteAddressBuffer KS;

[shader("compute")][numthreads(256, 1, 1)]
void ScKeysNd(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, kp.gridX);
    if (flat == 0 && kp.opcode != 0) KS.Store(4, kp.opcode);
    if (flat >= kp.n) return;
    uint t = flat / kp.slice;
    uint s = flat % kp.slice;
    uint base = 0;
    uint key = kp.sent;
    bool ok = true;
    [unroll] for (uint j = 0; j < 6; j++) {
        if (ok && j < kp.k) {
            int v;
            uint jj;
            if (!LoadIndex(KI, kp.isz, kp.ioff + t * kp.k + j, v) || !NormIndex(v, kp.dims[j], jj)) {
                ok = false;
                if (s == 0 && kp.opcode != 0) {
                    uint o;
                    KS.InterlockedMin(0, t * kp.k + j, o);
                }
            } else {
                base += jj * kp.strides[j];
            }
        }
    }
    if (ok) key = base + s;
    KK.Store(flat * 4, key);
    KK.Store((kp.n + flat) * 4, flat);
}
