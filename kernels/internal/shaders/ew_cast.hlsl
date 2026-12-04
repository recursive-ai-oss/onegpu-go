#include "common.hlsli"

// Cast between float, half, int32, int64 and bool (one byte). Floats round to nearest even, float to integer
// truncates and saturates with NaN going to 0, anything to bool is "not equal to zero" (NaN counts, negative zero
// does not) and bool to a number is 0 or 1.

struct CastParams {
    uint n; uint soff; uint doff; uint st;
    uint dt; uint gridX; uint pad0; uint pad1;
};
[[vk::push_constant]] CastParams cpar;
[[vk::binding(0, 0)]] RWByteAddressBuffer CS;
[[vk::binding(1, 0)]] RWByteAddressBuffer CD;

// Exactly rounded (nearest even) conversion of an unsigned 64-bit magnitude to float.
float U64ToF32(I64 m) {
    if (m.hi == 0 && m.lo == 0) return 0.0f;
    uint lz = m.hi != 0 ? (31u - firstbithigh(m.hi)) : (32u + 31u - firstbithigh(m.lo));
    uint top = 63u - lz; // index of the leading one
    if (top < 24u) return float(m.lo);
    uint shift = top - 23u;
    I64 q;
    uint rem_hi_bits;
    // q = m >> shift (24 bits), and the discarded bits decide the rounding
    uint qv;
    bool half_set, rest_nonzero;
    if (shift >= 32u) {
        qv = m.hi >> (shift - 32u);
        uint dropped_hi = shift - 32u == 0 ? 0u : (m.hi & ((1u << (shift - 32u)) - 1u));
        uint halfbit_pos = shift - 1u;
        half_set = halfbit_pos >= 32u ? (((m.hi >> (halfbit_pos - 32u)) & 1u) != 0) : (((m.lo >> halfbit_pos) & 1u) != 0);
        // everything below the half bit
        uint below_hi = halfbit_pos > 32u ? (m.hi & ((1u << (halfbit_pos - 32u)) - 1u)) : 0u;
        uint below_lo = halfbit_pos >= 32u ? m.lo : (m.lo & ((1u << halfbit_pos) - 1u));
        rest_nonzero = (below_hi | below_lo) != 0;
    } else {
        qv = (m.lo >> shift) | (shift == 0 ? 0u : (m.hi << (32u - shift)));
        uint halfbit_pos = shift - 1u;
        half_set = ((m.lo >> halfbit_pos) & 1u) != 0;
        uint below_lo = halfbit_pos == 0 ? 0u : (m.lo & ((1u << halfbit_pos) - 1u));
        rest_nonzero = below_lo != 0;
    }
    if (half_set && (rest_nonzero || (qv & 1u) != 0)) qv++;
    return float(qv) * exp2(float(shift));
}

I64 F32ToI64(float f) {
    if (IsNaNBits(asuint(f))) return MakeI64(0, 0);
    if (f >= 9223372036854775808.0f) return MakeI64(0xFFFFFFFFu, 0x7FFFFFFFu);
    if (f <= -9223372036854775808.0f) return MakeI64(0, 0x80000000u);
    float a = abs(trunc(f));
    uint hi = uint(floor(a / 4294967296.0f));
    float lof = a - float(hi) * 4294967296.0f;
    I64 r = MakeI64(uint(lof), hi);
    return f < 0 ? Neg64(r) : r;
}

[shader("compute")][numthreads(256, 1, 1)]
void EWCast(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint dsz = TSize(cpar.dt);
    uint ssz = TSize(cpar.st);
    uint lanes = dsz == 8 ? 1 : 4 / dsz;
    uint w = FlatThread(gid, tid, cpar.gridX) + (dsz == 8 ? 0 : cpar.doff / lanes);
    if (dsz == 8) {
        if (w >= cpar.n) return;
    }
    if (dsz != 8 && w * lanes >= cpar.doff + cpar.n) return;
    uint word = (lanes > 1) ? CD.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = dsz == 8 ? int(w) : int(w * lanes + l) - int(cpar.doff);
        if (e < 0 || e >= int(cpar.n)) continue;
        uint si = cpar.soff + uint(e);
        // decode the source
        bool sfloat = cpar.st == T_F32 || cpar.st == T_F16 || cpar.st == T_BF16;
        float fv = 0; I64 iv = MakeI64(0, 0); bool nz = false;
        if (sfloat) {
            fv = LoadF(CS, cpar.st, si);
            nz = IsNaNBits(asuint(fv)) || (asuint(fv) & 0x7FFFFFFFu) != 0;
        } else if (cpar.st == T_I64) {
            iv = Load64(CS, si);
            nz = (iv.lo | iv.hi) != 0;
        } else if (cpar.st == T_U8) {
            uint b = LoadBits(CS, 1, si);
            nz = b != 0;
            iv = MakeI64(nz ? 1u : 0u, 0);
            fv = nz ? 1.0f : 0.0f;
        } else {
            uint b = LoadBits(CS, 4, si);
            iv = cpar.st == T_U32 ? MakeI64(b, 0) : MakeI64(b, (b & 0x80000000u) != 0 ? 0xFFFFFFFFu : 0u);
            nz = b != 0;
        }
        // encode
        uint lo = 0, hi = 0;
        if (cpar.dt == T_U8) {
            lo = nz ? 1u : 0u;
        } else if (cpar.dt == T_F32 || cpar.dt == T_F16 || cpar.dt == T_BF16) {
            float r;
            if (sfloat || cpar.st == T_U8) r = fv;
            else if (cpar.st == T_I64) r = IsNeg64(iv) ? -U64ToF32(Neg64(iv)) : U64ToF32(iv);
            else r = (cpar.st == T_U32) ? float(iv.lo) : float(int(iv.lo));
            lo = FloatToBits(cpar.dt, r);
        } else if (cpar.dt == T_I32) {
            if (sfloat) {
                float t = trunc(fv);
                if (IsNaNBits(asuint(fv))) lo = 0;
                else if (t >= 2147483648.0f) lo = 0x7FFFFFFFu;
                else if (t <= -2147483648.0f) lo = 0x80000000u;
                else lo = uint(int(t));
            } else lo = iv.lo;
        } else if (cpar.dt == T_I64) {
            I64 r = sfloat ? F32ToI64(fv) : iv;
            lo = r.lo; hi = r.hi;
        } else {
            lo = sfloat ? (uint)(int)clamp(trunc(fv), 0.0f, 4294967040.0f) : iv.lo;
        }
        if (dsz == 8) {
            CD.Store((cpar.doff + uint(e)) * 8, lo);
            CD.Store((cpar.doff + uint(e)) * 8 + 4, hi);
            return;
        }
        word = lanes > 1 ? PutLane(word, dsz, l, lo) : lo;
    }
    CD.Store(w * 4, word);
}
