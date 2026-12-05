// Direct-load matrix attention for Apple GPUs: O = softmax(scale * Q K^T + mask) V with float32 scores, sums and
// output, for float32 and float16 tensors whose head dimension is a multiple of 16 (the including file sets PD to it)
// and that have at least 16 queries and 16 keys. A workgroup of NSG 32-wide simdgroups owns 16 * NSG query rows and one
// range of keys; each simdgroup owns 16 rows. Q K^T and P V run as 16 x 16 x 16 cooperative matrices (the shader compiler
// lowers each to 2 x 2 simdgroup 8 x 8 matrices) whose operands are read straight from the tensors, so no tile is staged
// through workgroup memory and the workgroup declares only the scores, the probabilities and an output square per
// simdgroup. A fragment that would reach past the tensor slides back: the last query block starts at qlen - 16 and the
// last key block at klen - 16, and keys before the block's own start (already folded in by the previous block) count as
// absent, so every load is in bounds and no row is folded twice.
// Two passes over the keys avoid rescaling a matrix accumulator: the first finds the exact maximum of every row, the
// second recomputes the scores, forms p = exp(score - max) rounded to the element type, sums the rounded values and
// accumulates P V. The scores pass between the matrix units and the lanes through workgroup memory, where lane l owns row
// l & 15 and every other column of it; the two lanes of a row meet once per pass in a shuffle that adds or maximises two
// numbers. Every sum has an order the code fixes, so two runs give the same bits.
// A hidden key's V is still an operand of the product: NaN or infinity there reaches the rows of its block.
// The including file defines ET (float or float16_t), TYC (T_F32 or T_F16), PD and optionally NSG.

#ifndef NSG
#define NSG 2
#endif
#define ROWS (NSG * 16)
#define THREADS (NSG * 32)
#define SLD 24
#define PLD 24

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
[[vk::binding(0, 0)]] RWStructuredBuffer<ET> AQ;
[[vk::binding(1, 0)]] RWStructuredBuffer<ET> AK;
[[vk::binding(2, 0)]] RWStructuredBuffer<ET> AV;
[[vk::binding(3, 0)]] RWByteAddressBuffer AO;
[[vk::binding(4, 0)]] RWByteAddressBuffer AM;
[[vk::binding(5, 0)]] RWByteAddressBuffer AKL;
[[vk::binding(6, 0)]] RWByteAddressBuffer AS;

groupshared float Ss[ROWS * SLD];
groupshared ET Ps[ROWS * PLD];
groupshared float Os[NSG * 256];

typedef CooperativeMatrix<ET, 16, 16, MatrixUse::A> MatA;
typedef CooperativeMatrix<ET, 16, 16, MatrixUse::B> MatB;
typedef CooperativeMatrix<float, 16, 16, MatrixUse::Accumulator> MatC;

void AttnSimd(uint3 gid, uint t) {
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
    uint r0 = min(qb * ROWS + sg * 16, ap.qlen - 16);
    uint row = r0 + rowL;
    uint kvh = h / (ap.heads / ap.kvHeads);
    uint qbase = ap.qo + b * ap.qbs + h * ap.qhs + r0 * ap.qrs;
    uint kbase = ap.ko + b * ap.kbs + kvh * ap.khs;
    uint vbase = ap.vo + b * ap.vbs + kvh * ap.vhs;

    // Q^T as B operands, read once: the scores come out transposed (S^T = K Q^T), so K, the large operand, is read
    // row-major as the A operand instead of through a transposing load.
    MatB q0, q1;
    q0.Load(AQ, qbase, ap.qrs, MatrixLayout::ColumnMajor);
    q1.Load(AQ, qbase + 16, ap.qrs, MatrixLayout::ColumnMajor);
#if PD >= 64
    MatB q2, q3;
    q2.Load(AQ, qbase + 32, ap.qrs, MatrixLayout::ColumnMajor);
    q3.Load(AQ, qbase + 48, ap.qrs, MatrixLayout::ColumnMajor);
#endif

    uint k0 = rng * ap.rangeKeys;
    uint k1 = min(ap.klen, k0 + ap.rangeKeys);
    uint lim = k1;
    if (hasKl) {
        int n = clamp(asint(AKL.Load((ap.klOff + b) * 4)), 0, int(ap.klen));
        lim = min(lim, uint(n));
    }
    if (causal) lim = min(lim, uint(max(int(row) + ap.causalOff + 1, 0)));
    uint mbase = ap.mo + b * ap.mbs + h * ap.mhs + row * ap.mrs;

    float rowMax = asfloat(0xFF800000u);
    bool bad = false;
    float lsum = 0.0f;
    MatC o0 = MatC::Zero();
    MatC o1 = MatC::Zero();
#if PD >= 64
    MatC o2 = MatC::Zero();
    MatC o3 = MatC::Zero();
#endif

    for (uint pass = 0; pass < 2; pass++) {
        for (uint kt = k0; kt < k1; kt += 16) {
            // the block's first key in the tensor: slid back so 16 keys fit; keys below kt belong to the previous block
            uint ks = min(kt, ap.klen - 16);
            MatC s0 = MatC::Zero();
            MatA ka;
            ka.Load(AK, kbase + ks * ap.krs, ap.krs, MatrixLayout::RowMajor);
            s0 = MatC::MulAdd(ka, q0, s0);
            ka.Load(AK, kbase + ks * ap.krs + 16, ap.krs, MatrixLayout::RowMajor);
            s0 = MatC::MulAdd(ka, q1, s0);
#if PD >= 64
            ka.Load(AK, kbase + ks * ap.krs + 32, ap.krs, MatrixLayout::RowMajor);
            s0 = MatC::MulAdd(ka, q2, s0);
            ka.Load(AK, kbase + ks * ap.krs + 48, ap.krs, MatrixLayout::RowMajor);
            s0 = MatC::MulAdd(ka, q3, s0);
#endif
            s0.Store(Ss, (sg * 16) * SLD, SLD, MatrixLayout::RowMajor);
            GroupMemoryBarrierWithGroupSync();
            // this lane's columns of its row: j = hc, hc + 2, ...
            for (uint j = hc; j < 16; j += 2) {
                uint key = ks + j;
                float p = 0.0f;
                if (key >= kt && key < lim) {
                    precise float s = Ss[(sg * 16 + j) * SLD + rowL] * ap.scale;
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
                    // The weight rounded to the element type once (the hardware conversion rounds to nearest even), the
                    // rounded value is what the product and the row sum both use.
                    ET pe = (ET)p;
                    Ps[wr * PLD + j] = pe;
                    precise float pr = (float)pe;
                    lsum = lsum + pr;
                }
            }
            if (pass == 1) {
                GroupMemoryBarrierWithGroupSync();
                MatA pa;
                pa.Load(Ps, (sg * 16) * PLD, PLD, MatrixLayout::RowMajor);
                MatB v;
                v.Load(AV, vbase + ks * ap.vrs, ap.vrs, MatrixLayout::RowMajor);
                o0 = MatC::MulAdd(pa, v, o0);
                v.Load(AV, vbase + ks * ap.vrs + 16, ap.vrs, MatrixLayout::RowMajor);
                o1 = MatC::MulAdd(pa, v, o1);
#if PD >= 64
                v.Load(AV, vbase + ks * ap.vrs + 32, ap.vrs, MatrixLayout::RowMajor);
                o2 = MatC::MulAdd(pa, v, o2);
                v.Load(AV, vbase + ks * ap.vrs + 48, ap.vrs, MatrixLayout::RowMajor);
                o3 = MatC::MulAdd(pa, v, o3);
#endif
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
    float lval = l;

    uint obase = ap.oo + b * ap.obs + h * ap.ohs + row * ap.ors;
    uint rec = ((rng * ap.batch * ap.heads + b * ap.heads + h) * ap.qlen + row) * (ap.hd + 2);
    if (nr > 1 && hc == 0) {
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
        GroupMemoryBarrierWithGroupSync();
        // Two lanes of a row write the halves of its 16 columns. 16-bit outputs go in whole words (the host sends the
        // kernel only outputs whose offset and strides are even); float32 outputs one word per element.
        for (uint e = 0; e < 8; e += 1 + TYC_HALF) {
            uint d = n * 16 + hc * 8 + e;
            float a0 = Os[sg * 256 + rowL * 16 + hc * 8 + e];
            float a1 = 0.0f;
#if TYC_HALF
            a1 = Os[sg * 256 + rowL * 16 + hc * 8 + e + 1];
#endif
            if (nr > 1) {
                AS.Store((rec + 2 + d) * 4, asuint(a0));
#if TYC_HALF
                AS.Store((rec + 2 + d + 1) * 4, asuint(a1));
#endif
            } else {
                float v0 = bad ? asfloat(0x7FC00000u) : (lval == 0.0f ? (zeroRows ? 0.0f : asfloat(0x7FC00000u)) : a0 / lval);
#if TYC_HALF
                float v1 = bad ? asfloat(0x7FC00000u) : (lval == 0.0f ? (zeroRows ? 0.0f : asfloat(0x7FC00000u)) : a1 / lval);
                AO.Store(((obase + d) >> 1) * 4, FloatToBits(TYC, v0) | (FloatToBits(TYC, v1) << 16));
#else
                AO.Store((obase + d) * 4, asuint(v0));
#endif
            }
        }
        GroupMemoryBarrierWithGroupSync();
    }
}
