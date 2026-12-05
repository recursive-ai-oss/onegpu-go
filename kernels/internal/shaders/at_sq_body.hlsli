#include "common.hlsli"

// Attention for a few query rows (decoding, cross-attention over a long memory): one workgroup of 128 threads takes one
// query row and one contiguous range of keys, always one of two or more ranges whose partial states AttnMerge combines
// in range order. The scalar kernels give a row to one or two lanes and walk its keys one after another; here the
// threads split the keys. Scores come eight head dimensions per lane, LPK lanes per key, added in increasing element
// order and then across the lanes by a butterfly (every lane of a key gets the same bits); the range maximum is exact in
// any order; the weights are summed by a fixed halving tree; the weighted values by KS key slices, each walking its keys
// in increasing order, added in slice order. All orders depend on the shapes only, so Fast and Deterministic agree and
// two runs give equal bits. Meaning matches AttnMain: a hidden key (mask, key length, causal rule) has weight zero and
// its V is never read; a score of -infinity likewise; a NaN or +infinity score marks the range NaN. The including file
// sets PD (the head dimension padded to 32, 64 or 128); a range holds at most MAXK keys.
#define LPK (PD / 8)
#define KPS (128 / LPK)
#define DG (PD / 4)
#define KS (128 / DG)
#define MAXK 2048

struct AttnParams {
    uint flags;      // bits 0-1 element type (0 f32, 1 f16, 2 bf16), 2 mask, 3 key lengths, 4 causal, 5 zero masked rows, 8-15 key ranges
    uint batch; uint heads; uint kvHeads; uint qlen; uint klen; uint hd;
    float scale; int causalOff; uint klOff;
    uint qo; uint qbs; uint qhs; uint qrs;
    uint ko; uint kbs; uint khs; uint krs;
    uint vo; uint vbs; uint vhs; uint vrs;
    uint oo; uint obs; uint ohs; uint ors;
    uint mo; uint mbs; uint mhs; uint mrs;
    uint rangeKeys; uint gridX;
};
[[vk::push_constant]] AttnParams ap;
[[vk::binding(0, 0)]] RWByteAddressBuffer AQ;
[[vk::binding(1, 0)]] RWByteAddressBuffer AK;
[[vk::binding(2, 0)]] RWByteAddressBuffer AV;
[[vk::binding(3, 0)]] RWByteAddressBuffer AO;
[[vk::binding(4, 0)]] RWByteAddressBuffer AM;
[[vk::binding(5, 0)]] RWByteAddressBuffer AKL;
[[vk::binding(6, 0)]] RWByteAddressBuffer AS;

groupshared float Sc[MAXK];
groupshared float Red[128];
groupshared float Part[KS * PD];
groupshared uint BadFlag;

[shader("compute")][numthreads(128, 1, 1)]
void AttnSmallQ(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint t = tid.x;
    uint g = gid.y * ap.gridX + gid.x;
    uint row = g % ap.qlen;
    g = g / ap.qlen;
    uint h = g % ap.heads;
    g = g / ap.heads;
    uint b = g % ap.batch;
    uint rng = g / ap.batch;
    uint nr = (ap.flags >> 8) & 0xFFu;
    if (rng >= nr) return;

    uint ty = ap.flags & 3u;
    bool hasMask = (ap.flags & 4u) != 0;
    bool hasKl = (ap.flags & 8u) != 0;
    bool causal = (ap.flags & 16u) != 0;
    uint kvh = h / (ap.heads / ap.kvHeads);
    uint lane = t % LPK;
    uint kk = t / LPK;

    float qv[8];
    uint qbase = ap.qo + b * ap.qbs + h * ap.qhs + row * ap.qrs + lane * 8;
    [unroll] for (uint i = 0; i < 8; i++) {
        float v = 0.0f;
        if (lane * 8 + i < ap.hd) v = LoadF(AQ, ty, qbase + i);
        qv[i] = v;
    }

    uint k0 = rng * ap.rangeKeys;
    uint k1 = min(ap.klen, k0 + ap.rangeKeys);
    uint lim = k1;
    if (hasKl) {
        int n = clamp(asint(AKL.Load((ap.klOff + b) * 4)), 0, int(ap.klen));
        lim = min(lim, uint(n));
    }
    if (causal) lim = min(lim, uint(max(int(row) + ap.causalOff + 1, 0)));
    uint nv = lim > k0 ? lim - k0 : 0u;
    uint mbase = ap.mo + b * ap.mbs + h * ap.mhs + row * ap.mrs;
    float ninf = asfloat(0xFF800000u);

    if (t == 0) BadFlag = 0;
    GroupMemoryBarrierWithGroupSync();

    // Scores. Every thread runs the same number of steps so the lane exchanges below stay uniform.
    uint steps = (nv + KPS - 1) / KPS;
    for (uint s = 0; s < steps; s++) {
        uint j = s * KPS + kk;
        bool valid = j < nv;
        uint key = k0 + j;
        float part = 0.0f;
        if (valid) {
            uint kb = ap.ko + b * ap.kbs + kvh * ap.khs + key * ap.krs + lane * 8;
            [unroll] for (uint i = 0; i < 8; i++) {
                if (lane * 8 + i < ap.hd) {
                    precise float pr = qv[i] * LoadF(AK, ty, kb + i);
                    part = part + pr;
                }
            }
        }
        [unroll] for (uint o = 1; o < LPK; o <<= 1) {
            float other = WaveReadLaneAt(part, WaveGetLaneIndex() ^ o);
            precise float sum = part + other;
            part = sum;
        }
        precise float sc = part * ap.scale;
        if (hasMask && valid) {
            precise float mv = asfloat(AM.Load((mbase + key) * 4));
            sc = sc + mv;
        }
        if (valid) {
            uint sb = asuint(sc);
            float stored = sc;
            if (IsNaNBits(sb) || sb == 0x7F800000u) {
                InterlockedOr(BadFlag, 1u);
                stored = ninf;
            }
            if (lane == 0) Sc[j] = stored;
        }
    }
    GroupMemoryBarrierWithGroupSync();

    // Range maximum over the visible scores (exact in any order).
    float mx = ninf;
    for (uint j = t; j < nv; j += 128) mx = max(mx, Sc[j]);
    Red[t] = mx;
    GroupMemoryBarrierWithGroupSync();
    [unroll] for (uint st = 64; st > 0; st >>= 1) {
        if (t < st) Red[t] = max(Red[t], Red[t + st]);
        GroupMemoryBarrierWithGroupSync();
    }
    float M = Red[0];
    GroupMemoryBarrierWithGroupSync();

    // Weights (hidden keys get -1: never a factor), summed by a fixed tree.
    float ps = 0.0f;
    for (uint j = t; j < nv; j += 128) {
        float v = Sc[j];
        float p = -1.0f;
        if (asuint(v) != 0xFF800000u) {
            p = exp(v - M);
            precise float acc = ps + p;
            ps = acc;
        }
        Sc[j] = p;
    }
    Red[t] = ps;
    GroupMemoryBarrierWithGroupSync();
    [unroll] for (uint st2 = 64; st2 > 0; st2 >>= 1) {
        if (t < st2) {
            precise float sm = Red[t] + Red[t + st2];
            Red[t] = sm;
        }
        GroupMemoryBarrierWithGroupSync();
    }
    float l = Red[0];

    // Weighted values: thread = four consecutive dimensions of one key slice.
    uint dg = t % DG;
    uint ks = t / DG;
    float a0 = 0.0f, a1 = 0.0f, a2 = 0.0f, a3 = 0.0f;
    for (uint j = ks; j < nv; j += KS) {
        float p = Sc[j];
        if (p < 0.0f) continue;
        uint vb = ap.vo + b * ap.vbs + kvh * ap.vhs + (k0 + j) * ap.vrs + dg * 4;
        uint d0 = dg * 4;
        if (d0 + 0 < ap.hd) { precise float x = p * LoadF(AV, ty, vb + 0); a0 = a0 + x; }
        if (d0 + 1 < ap.hd) { precise float x = p * LoadF(AV, ty, vb + 1); a1 = a1 + x; }
        if (d0 + 2 < ap.hd) { precise float x = p * LoadF(AV, ty, vb + 2); a2 = a2 + x; }
        if (d0 + 3 < ap.hd) { precise float x = p * LoadF(AV, ty, vb + 3); a3 = a3 + x; }
    }
    Part[ks * PD + dg * 4 + 0] = a0;
    Part[ks * PD + dg * 4 + 1] = a1;
    Part[ks * PD + dg * 4 + 2] = a2;
    Part[ks * PD + dg * 4 + 3] = a3;
    GroupMemoryBarrierWithGroupSync();

    uint rec = ((rng * ap.batch * ap.heads + b * ap.heads + h) * ap.qlen + row) * (ap.hd + 2);
    if (t < ap.hd) {
        float tot = 0.0f;
        for (uint q = 0; q < KS; q++) {
            precise float x = tot + Part[q * PD + t];
            tot = x;
        }
        AS.Store((rec + 2 + t) * 4, asuint(tot));
    }
    if (t == 0) {
        AS.Store(rec * 4, BadFlag != 0 ? 0x7FC00000u : asuint(M));
        AS.Store((rec + 1) * 4, asuint(l));
    }
}
