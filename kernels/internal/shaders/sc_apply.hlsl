#include "sc_common.hlsli"

// Sorted path, last step: the pairs are grouped by target with each target's updates in their own order. The thread at
// the start of a group applies the group's updates one after another, so every element sees its updates in order.
struct ApplyParams { uint n; uint t; uint red; uint ooff; uint uoff; uint sent; uint gridX; uint pad; };
[[vk::push_constant]] ApplyParams ap;
[[vk::binding(0, 0)]] RWByteAddressBuffer AO;
[[vk::binding(1, 0)]] RWByteAddressBuffer AU;
[[vk::binding(2, 0)]] RWByteAddressBuffer AK;

[shader("compute")][numthreads(256, 1, 1)]
void ScApply(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint i = FlatThread(gid, tid, ap.gridX);
    if (i >= ap.n) return;
    uint key = AK.Load(i * 4);
    if (key == ap.sent) return;
    if (i > 0 && AK.Load((i - 1) * 4) == key) return;
    uint tgt = ap.ooff + key;
    if (ap.t == T_F32 || ap.t == T_I32 || ap.t == T_U32) {
        // One word per element: keep the running value in a register and store it once.
        // Eight pairs per step: their loads do not depend on the running value, so they are issued together.
        uint eb = AO.Load(tgt * 4);
        for (uint j = i; j < ap.n; j += 8) {
            uint ks[8], us[8];
            [unroll] for (uint q = 0; q < 8; q++) {
                bool inr = j + q < ap.n;
                ks[q] = inr ? AK.Load((j + q) * 4) : ap.sent + 1;
                us[q] = inr ? AU.Load((ap.uoff + AK.Load((ap.n + j + q) * 4)) * 4) : 0;
            }
            bool more = true;
            [unroll] for (uint r = 0; r < 8; r++) {
                if (more && ks[r] == key) {
                    if (ap.red == R_NONE) eb = us[r];
                    else if (ap.t == T_F32) eb = asuint(CombineF(ap.red, asfloat(eb), asfloat(us[r])));
                    else eb = uint(CombineI(ap.red, int(eb), int(us[r])));
                } else {
                    more = false;
                }
            }
            if (!more) break;
        }
        AO.Store(tgt * 4, eb);
        return;
    }
    for (uint j = i; j < ap.n; j++) {
        if (AK.Load(j * 4) != key) break;
        ApplyUpdate(AO, AU, ap.t, ap.red, tgt, ap.uoff + AK.Load((ap.n + j) * 4));
    }
}
