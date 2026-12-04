#include "common.hlsli"

// Combines the partial states of the key ranges of AttnMain, in range order: for every output element
// M = the largest range maximum, then O = sum_r exp(m_r - M) acc_r / sum_r exp(m_r - M) l_r. A range maximum of NaN marks
// a NaN row; -infinity marks a range that saw no key. One thread per output element.
struct MergeParams {
    uint flags;      // bits 0-1 element type, 5 zero masked rows, 8-15 key ranges
    uint batch; uint heads; uint qlen; uint hd;
    uint oo; uint obs; uint ohs; uint ors;
    uint gridX;
};
[[vk::push_constant]] MergeParams mp;
[[vk::binding(3, 0)]] RWByteAddressBuffer AO;
[[vk::binding(6, 0)]] RWByteAddressBuffer AS;

void StoreHalfLane(uint ty, uint idx, float v) {
    uint bits = FloatToBits(ty, v);
    uint sh = (idx & 1u) * 16u;
    uint w = (idx >> 1) * 4u;
    uint old;
    AO.InterlockedAnd(w, ~(0xFFFFu << sh), old);
    AO.InterlockedOr(w, (bits & 0xFFFFu) << sh, old);
}

[shader("compute")][numthreads(256, 1, 1)]
void AttnMerge(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint i = (gid.y * mp.gridX + gid.x) * 256 + tid.x;
    uint rows = mp.batch * mp.heads * mp.qlen;
    if (i >= rows * mp.hd) return;
    uint d = i % mp.hd;
    uint rec = i / mp.hd;
    uint nr = (mp.flags >> 8) & 0xFFu;
    uint ty = mp.flags & 3u;
    uint stride = rows * (mp.hd + 2);
    float top = asfloat(0xFF800000u);
    bool bad = false;
    for (uint r = 0; r < nr; r++) {
        float mr = asfloat(AS.Load((r * stride + rec * (mp.hd + 2)) * 4));
        if (IsNaNBits(asuint(mr))) bad = true;
        else top = max(top, mr);
    }
    float l = 0.0f;
    float a = 0.0f;
    if (!bad && asuint(top) != 0xFF800000u) {
        for (uint r = 0; r < nr; r++) {
            uint base = r * stride + rec * (mp.hd + 2);
            float mr = asfloat(AS.Load(base * 4));
            if (asuint(mr) == 0xFF800000u) continue;
            float w = exp(mr - top);
            precise float lw = w * asfloat(AS.Load((base + 1) * 4));
            precise float aw = w * asfloat(AS.Load((base + 2 + d) * 4));
            l = l + lw;
            a = a + aw;
        }
    }
    float v = asfloat(0x7FC00000u);
    if (!bad) {
        if (l == 0.0f) v = (mp.flags & 32u) != 0 ? 0.0f : asfloat(0x7FC00000u);
        else v = a / l;
    }
    uint bh = rec / mp.qlen;
    uint row = rec % mp.qlen;
    uint b = bh / mp.heads;
    uint h = bh % mp.heads;
    uint idx = mp.oo + b * mp.obs + h * mp.ohs + row * mp.ors + d;
    if (ty == T_F32) AO.Store(idx * 4, asuint(v));
    else StoreHalfLane(ty, idx, v);
}
