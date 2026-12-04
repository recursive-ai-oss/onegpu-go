// Matrix-hardware attention for 16-bit tensors: O = softmax(scale * Q K^T + mask) V with float32 scores, sums and
// output. A workgroup of four 32-wide subgroups owns 64 query rows (16 per subgroup) and one range of keys. Q K^T and
// P V run as 16 x 16 x 16 cooperative matrices; the matrix elements have no specified layout, so the scores pass through
// workgroup memory, where lane l of a subgroup owns row l & 15 and every other column of it.
// Two passes over the keys avoid rescaling a matrix accumulator: the first finds the exact maximum of every row, the
// second recomputes the scores, forms p = exp(score - max) rounded to the element type, sums the rounded values and
// accumulates P V. Every sum has an order the code fixes (a lane's columns in increasing order, then the two lanes of a
// row once; the matrix products are a fixed function of their operands), so two runs give the same bits.
// A hidden key's V is still an operand of the product: NaN or infinity there reaches every row of its workgroup.
// The including file defines ET, FROMBITS(bits), PD (32, 64 or 128) and the element type code TYC.

// NSG (default 4) subgroups per workgroup own 16 query rows each; the Metal variants use fewer subgroups and 16 keys per
// tile so the declared workgroup memory stays under 16 KB, because Metal's shader validation counts it twice against 32 KB.
// The bits do not depend on NSG or TK: a row's sums run in increasing key order either way.
#ifndef NSG
#define NSG 4
#endif
#define ROWS (NSG * 16)
#define THREADS (NSG * 32)
#define QLD (PD + 8)
#ifndef TK
#if PD >= 128
#define TK 16
#else
#define TK 32
#endif
#endif
#define SLD (TK + 8)
#define PLD (TK + 8)

struct AttnParams {
    uint flags; uint batch; uint heads; uint kvHeads; uint qlen; uint klen; uint hd;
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

groupshared ET Qs[ROWS * QLD];
groupshared ET Ks[TK * QLD];
groupshared ET Vs[TK * QLD];
groupshared float Ss[ROWS * SLD];
groupshared ET Ps[ROWS * PLD];
groupshared float Os[NSG * 256];

typedef CooperativeMatrix<ET, 16, 16, MatrixUse::A> MatA;
typedef CooperativeMatrix<ET, 16, 16, MatrixUse::B> MatB;
typedef CooperativeMatrix<float, 16, 16, MatrixUse::Accumulator> MatC;

void AttnCoop(uint3 gid, uint t) {
    uint g = gid.y * ap.gridX + gid.x;
    uint qblocks = (ap.qlen + ROWS - 1) / ROWS;
    uint qb = g % qblocks;
    g = g / qblocks;
    uint h = g % ap.heads;
    g = g / ap.heads;
    uint b = g % ap.batch;
    uint rng = g / ap.batch;
    uint nr = (ap.flags >> 8) & 0xFFu;
    if (rng >= nr) return;
    bool hasMask = (ap.flags & 4u) != 0;
    bool hasKl = (ap.flags & 8u) != 0;
    bool causal = (ap.flags & 16u) != 0;
    bool zeroRows = (ap.flags & 32u) != 0;
    uint sg = t / 32;
    uint lane = t % 32;
    uint rowL = lane & 15u;
    uint hc = lane >> 4;
    uint wr = sg * 16 + rowL;
    uint row = qb * ROWS + wr;
    bool live = row < ap.qlen;
    uint kvh = h / (ap.heads / ap.kvHeads);

    for (uint i = t; i < ROWS * PD; i += THREADS) {
        uint r = i / PD, d = i % PD;
        uint bits = 0;
        if (qb * ROWS + r < ap.qlen && d < ap.hd) bits = LoadBits(AQ, 2, ap.qo + b * ap.qbs + h * ap.qhs + (qb * ROWS + r) * ap.qrs + d);
        Qs[r * QLD + d] = FROMBITS(bits);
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

    float rowMax = asfloat(0xFF800000u);
    bool bad = false;
    float lsum = 0.0f;
    MatC o0 = MatC::Zero();
    MatC o1 = MatC::Zero();
    MatC o2 = MatC::Zero();
    MatC o3 = MatC::Zero();
    MatC o4 = MatC::Zero();
    MatC o5 = MatC::Zero();
    MatC o6 = MatC::Zero();
    MatC o7 = MatC::Zero();

    for (uint pass = 0; pass < 2; pass++) {
        for (uint kt = k0; kt < k1; kt += TK) {
            for (uint i = t; i < TK * PD; i += THREADS) {
                uint j = i / PD, d = i % PD;
                uint key = kt + j;
                uint kbits = 0, vbits = 0;
                if (key < k1 && d < ap.hd) {
                    kbits = LoadBits(AK, 2, ap.ko + b * ap.kbs + kvh * ap.khs + key * ap.krs + d);
                    if (pass == 1) vbits = LoadBits(AV, 2, ap.vo + b * ap.vbs + kvh * ap.vhs + key * ap.vrs + d);
                }
                Ks[j * QLD + d] = FROMBITS(kbits);
                Vs[j * QLD + d] = FROMBITS(vbits);
            }
            GroupMemoryBarrierWithGroupSync();
            MatC s0 = MatC::Zero();
#if TK >= 32
            MatC s1 = MatC::Zero();
#endif
            [unroll] for (uint kk = 0; kk < PD / 16; kk++) {
                MatA qa;
                qa.Load(Qs, (sg * 16) * QLD + kk * 16, QLD, MatrixLayout::RowMajor);
                MatB kb0;
                kb0.Load(Ks, 0 * QLD + kk * 16, QLD, MatrixLayout::ColumnMajor);
                s0 = MatC::MulAdd(qa, kb0, s0);
#if TK >= 32
                MatB kb1;
                kb1.Load(Ks, 16 * QLD + kk * 16, QLD, MatrixLayout::ColumnMajor);
                s1 = MatC::MulAdd(qa, kb1, s1);
#endif
            }
            s0.Store(Ss, (sg * 16) * SLD, SLD, MatrixLayout::RowMajor);
#if TK >= 32
            s1.Store(Ss, (sg * 16) * SLD + 16, SLD, MatrixLayout::RowMajor);
#endif
            GroupMemoryBarrierWithGroupSync();
            // this lane's columns of its row: j = hc, hc + 2, ...
            for (uint j = hc; j < TK; j += 2) {
                uint key = kt + j;
                float p = 0.0f;
                if (key < lim) {
                    precise float s = Ss[wr * SLD + j] * ap.scale;
                    if (hasMask) {
                        precise float mv = asfloat(AM.Load((mbase + key) * 4));
                        s = s + mv;
                    }
                    uint sb = asuint(s);
                    if (IsNaNBits(sb) || sb == 0x7F800000u) {
                        bad = true;
                    } else if (sb != 0xFF800000u) {
                        if (pass == 0) rowMax = max(rowMax, s);
                        else p = exp(s - rowMax);
                    }
                }
                if (pass == 1) {
                    uint pb = FloatToBits(TYC, p);
                    Ps[wr * PLD + j] = FROMBITS(pb);
                    precise float pr = BitsToFloat(TYC, pb);
                    lsum = lsum + pr;
                }
            }
            if (pass == 1) {
                GroupMemoryBarrierWithGroupSync();
                [unroll] for (uint kk = 0; kk < TK / 16; kk++) {
                    MatA pa;
                    pa.Load(Ps, (sg * 16) * PLD + kk * 16, PLD, MatrixLayout::RowMajor);
                    MatB v0;
                    v0.Load(Vs, (kk * 16) * QLD + 0, QLD, MatrixLayout::RowMajor);
                    o0 = MatC::MulAdd(pa, v0, o0);
#if PD >= 32
                    MatB v1;
                    v1.Load(Vs, (kk * 16) * QLD + 16, QLD, MatrixLayout::RowMajor);
                    o1 = MatC::MulAdd(pa, v1, o1);
#endif
#if PD >= 64
                    MatB v2;
                    v2.Load(Vs, (kk * 16) * QLD + 32, QLD, MatrixLayout::RowMajor);
                    o2 = MatC::MulAdd(pa, v2, o2);
                    MatB v3;
                    v3.Load(Vs, (kk * 16) * QLD + 48, QLD, MatrixLayout::RowMajor);
                    o3 = MatC::MulAdd(pa, v3, o3);
#endif
#if PD >= 128
                    MatB v4;
                    v4.Load(Vs, (kk * 16) * QLD + 64, QLD, MatrixLayout::RowMajor);
                    o4 = MatC::MulAdd(pa, v4, o4);
                    MatB v5;
                    v5.Load(Vs, (kk * 16) * QLD + 80, QLD, MatrixLayout::RowMajor);
                    o5 = MatC::MulAdd(pa, v5, o5);
                    MatB v6;
                    v6.Load(Vs, (kk * 16) * QLD + 96, QLD, MatrixLayout::RowMajor);
                    o6 = MatC::MulAdd(pa, v6, o6);
                    MatB v7;
                    v7.Load(Vs, (kk * 16) * QLD + 112, QLD, MatrixLayout::RowMajor);
                    o7 = MatC::MulAdd(pa, v7, o7);
#endif
                }
            }
            GroupMemoryBarrierWithGroupSync();
        }
        if (pass == 0) {
            // the two lanes of a row meet: the exact maximum and any NaN or +infinity seen
            float other = WaveReadLaneAt(rowMax, lane ^ 16u);
            rowMax = max(rowMax, other);
            uint ob = WaveReadLaneAt(bad ? 1u : 0u, lane ^ 16u);
            bad = bad || ob != 0;
            if (asuint(rowMax) == 0xFF800000u || bad) rowMax = 0.0f;
        }
    }
    float other = WaveReadLaneAt(lsum, lane ^ 16u);
    precise float l = lsum + other;
    bool none = !bad && asuint(rowMax) != 0xFF800000u && l == 0.0f;
    // a row without a visible key has l 0 (rowMax was reset to 0 only to keep exp finite)
    float lval = l;

    uint obase = ap.oo + b * ap.obs + h * ap.ohs + row * ap.ors;
    uint rec = ((rng * ap.batch * ap.heads + b * ap.heads + h) * ap.qlen + row) * (ap.hd + 2);
    if (nr > 1 && live && hc == 0) {
        float mrec = bad ? asfloat(0x7FC00000u) : (lval == 0.0f ? asfloat(0xFF800000u) : rowMax);
        AS.Store(rec * 4, asuint(mrec));
        AS.Store((rec + 1) * 4, asuint(lval));
    }
    [unroll] for (uint n = 0; n < PD / 16; n++) {
        if (n == 0) o0.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
        if (n == 1) o1.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
#if PD >= 64
        if (n == 2) o2.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
        if (n == 3) o3.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
#endif
#if PD >= 128
        if (n == 4) o4.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
        if (n == 5) o5.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
        if (n == 6) o6.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
        if (n == 7) o7.Store(Os, sg * 256, 16, MatrixLayout::RowMajor);
#endif
        GroupMemoryBarrierWithGroupSync();
        if (live) {
            // every lane writes four whole words: the host sends the kernel only outputs whose offset and strides are even,
            // and a head dimension is even for 16-bit types, so no word is shared (a storage atomic would need the
            // Vulkan memory model's device scope, which the kernel avoids)
            for (uint e = 0; e < 8; e += 2) {
                uint d = n * 16 + hc * 8 + e;
                if (d >= ap.hd) break;
                float a0 = Os[sg * 256 + rowL * 16 + hc * 8 + e];
                float a1 = Os[sg * 256 + rowL * 16 + hc * 8 + e + 1];
                if (nr > 1) {
                    AS.Store((rec + 2 + d) * 4, asuint(a0));
                    AS.Store((rec + 2 + d + 1) * 4, asuint(a1));
                } else {
                    float v0 = bad ? asfloat(0x7FC00000u) : (lval == 0.0f ? (zeroRows ? 0.0f : asfloat(0x7FC00000u)) : a0 / lval);
                    float v1 = bad ? asfloat(0x7FC00000u) : (lval == 0.0f ? (zeroRows ? 0.0f : asfloat(0x7FC00000u)) : a1 / lval);
                    AO.Store(((obase + d) >> 1) * 4, FloatToBits(TYC, v0) | (FloatToBits(TYC, v1) << 16));
                }
            }
        }
        GroupMemoryBarrierWithGroupSync();
    }
}
