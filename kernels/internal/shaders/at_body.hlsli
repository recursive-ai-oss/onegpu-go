#include "common.hlsli"

// Fused attention, O = softmax(scale * Q K^T + mask) V, one query row at a time (online normaliser, keys in increasing
// order). The including file sets PD (the head dimension padded to 32, 64, 128 or 256) and PAIRS: 0 gives one thread a
// whole query row (64 rows per workgroup of 64 threads); 1 gives two neighbouring lanes a row, each half of the head
// dimension, which add their two halves of a dot product after one shuffle (32 rows per workgroup).
//
// Keys come through workgroup memory in tiles of TK. A thread sums every dot product in increasing element order and
// folds keys into its row one at a time, so the bits depend on the shapes only, never on scheduling; Fast and
// Deterministic run this same code. Every product, sum, rescale and division is `precise`: a driver may recompile a pipeline after its first dispatch, and without it the new code could fuse or reassociate them and change the last bits.
// A row that sees no key gives NaN (or zero when the caller asks); a NaN or +infinity score gives NaN; a score of
// -infinity (a hidden key) has weight zero and its V is never read as a factor.
//
// With nr > 1 key ranges the workgroup handles one contiguous range of keys and writes its partial state
// (maximum, sum, accumulator) to the scratch buffer; AttnMerge combines the ranges in range order.

#if PAIRS
#define HP (PD / 2)
#define RPW 32
#else
#define HP PD
#define RPW 64
#endif

#if PD >= 256
#define TK 8
#elif PD >= 128
#define TK 16
#else
#define TK 32
#endif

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

groupshared float Ks[TK * PD];
groupshared float Vs[TK * PD];

// Element idx of the output as one 16-bit lane, leaving the other lane of its word alone (two threads may share a word).
void StoreHalfLane(uint ty, uint idx, float v) {
    uint bits = FloatToBits(ty, v);
    uint sh = (idx & 1u) * 16u;
    uint w = (idx >> 1) * 4u;
    uint old;
    AO.InterlockedAnd(w, ~(0xFFFFu << sh), old);
    AO.InterlockedOr(w, (bits & 0xFFFFu) << sh, old);
}

float OutVal(float a, float l, bool bad, bool zeroRows) {
    if (bad) return asfloat(0x7FC00000u);
    if (l == 0.0f) return zeroRows ? 0.0f : asfloat(0x7FC00000u);
    precise float q = a / l;
    return q;
}
#define OUTV(a) OutVal((a), l, bad, zeroRows)

[shader("compute")][numthreads(64, 1, 1)]
void AttnMain(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint t = tid.x;
    uint g = gid.y * ap.gridX + gid.x;
    uint qblocks = (ap.qlen + RPW - 1) / RPW;
    uint qb = g % qblocks;
    g = g / qblocks;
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
    bool zeroRows = (ap.flags & 32u) != 0;
#if PAIRS
    uint hlf = t & 1u;
    uint row = qb * RPW + (t >> 1);
#else
    uint hlf = 0;
    uint row = qb * RPW + t;
#endif
    bool live = row < ap.qlen;
    uint dbase = hlf * HP;
    uint kvh = h / (ap.heads / ap.kvHeads);

    float qv[HP];
    uint qbase = ap.qo + b * ap.qbs + h * ap.qhs + row * ap.qrs;
    [unroll] for (uint d = 0; d < HP; d++) {
        float v = 0.0f;
        if (live && dbase + d < ap.hd) v = LoadF(AQ, ty, qbase + dbase + d);
        qv[d] = v;
    }

    uint k0 = rng * ap.rangeKeys;
    uint k1 = min(ap.klen, k0 + ap.rangeKeys);
    uint lim = k1;
    if (hasKl) {
        int n = clamp(asint(AKL.Load((ap.klOff + b) * 4)), 0, int(ap.klen));
        lim = min(lim, uint(n));
    }
    if (causal) lim = min(lim, uint(max(int(row) + ap.causalOff + 1, 0)));
    if (!live) lim = 0;
    uint mbase = ap.mo + b * ap.mbs + h * ap.mhs + row * ap.mrs;

    float m = asfloat(0xFF800000u);
    float l = 0.0f;
    bool bad = false;
    float acc[HP + 1];
    [unroll] for (uint d = 0; d < HP + 1; d++) acc[d] = 0.0f;

    for (uint kt = k0; kt < k1; kt += TK) {
        for (uint i = t; i < TK * PD; i += 64) {
            uint j = i / PD;
            uint d = i % PD;
            uint key = kt + j;
            float kv = 0.0f, vv = 0.0f;
            if (key < k1 && d < ap.hd) {
                kv = LoadF(AK, ty, ap.ko + b * ap.kbs + kvh * ap.khs + key * ap.krs + d);
                vv = LoadF(AV, ty, ap.vo + b * ap.vbs + kvh * ap.vhs + key * ap.vrs + d);
            }
            Ks[i] = kv;
            Vs[i] = vv;
        }
        GroupMemoryBarrierWithGroupSync();
        uint jn = lim > kt ? min(uint(TK), lim - kt) : 0u;
        for (uint j = 0; j < jn; j++) {
            float part = 0.0f;
            uint kb = j * PD + dbase;
            [unroll] for (uint d = 0; d < HP; d++) {
                precise float pr = qv[d] * Ks[kb + d];
                precise float np = part + pr;
                part = np;
            }
#if PAIRS
            float other = WaveReadLaneAt(part, WaveGetLaneIndex() ^ 1u);
            precise float dot = part + other;
#else
            float dot = part;
#endif
            precise float s = dot * ap.scale;
            if (hasMask) {
                precise float mv = asfloat(AM.Load((mbase + kt + j) * 4));
                s = s + mv;
            }
            uint sb = asuint(s);
            if (IsNaNBits(sb) || sb == 0x7F800000u) { bad = true; continue; }
            if (sb == 0xFF800000u) continue;
            if (s > m) {
                precise float dm = m - s;
                float c = exp(dm);
                [unroll] for (uint d = 0; d < HP; d++) {
                    precise float sc = acc[d] * c;
                    acc[d] = sc;
                }
                precise float lc = l * c;
                l = lc;
                m = s;
            }
            precise float ds = s - m;
            float p = exp(ds);
            precise float ln = l + p;
            l = ln;
            uint vb = j * PD + dbase;
            [unroll] for (uint d = 0; d < HP; d++) {
                precise float pv = p * Vs[vb + d];
                precise float an = acc[d] + pv;
                acc[d] = an;
            }
        }
        GroupMemoryBarrierWithGroupSync();
    }
    if (!live) return;

    if (nr > 1) {
        uint rec = ((rng * ap.batch * ap.heads + b * ap.heads + h) * ap.qlen + row) * (ap.hd + 2);
        if (hlf == 0) {
            AS.Store(rec * 4, bad ? 0x7FC00000u : asuint(m));
            AS.Store((rec + 1) * 4, asuint(l));
        }
        [unroll] for (uint d = 0; d < HP; d++) {
            if (dbase + d < ap.hd) AS.Store((rec + 2 + dbase + d) * 4, asuint(acc[d]));
        }
        return;
    }

    uint obase = ap.oo + b * ap.obs + h * ap.ohs + row * ap.ors + dbase;
    [unroll] for (uint d = 0; d < HP; d++) {
        if (dbase + d < ap.hd) {
            uint idx = obase + d;
            if (ty == T_F32) {
                AO.Store(idx * 4, asuint(OUTV(acc[d])));
            } else if ((idx & 1u) == 0) {
                bool hasNext = (dbase + d + 1 < ap.hd) && (d + 1 < HP);
                if (hasNext) {
                    AO.Store((idx >> 1) * 4, FloatToBits(ty, OUTV(acc[d])) | (FloatToBits(ty, OUTV(acc[d + 1])) << 16));
                } else {
                    StoreHalfLane(ty, idx, OUTV(acc[d]));
                }
            } else if (d == 0) {
                StoreHalfLane(ty, idx, OUTV(acc[d]));
            }
        }
    }
}
