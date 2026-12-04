// Shared by the scatter shaders: applying one update to one element.
#include "gt_common.hlsli"

#define R_NONE 0
#define R_ADD 1
#define R_MUL 2
#define R_MIN 3
#define R_MAX 4

// Float reductions round after every update (a Half sum is computed in float32 and rounded to Half). Min and max keep
// the existing value on a tie and let NaN win.
float CombineF(uint red, float e, float u) {
    if (red == R_ADD) return e + u;
    if (red == R_MUL) return e * u;
    bool nan = IsNaNBits(asuint(e)) || IsNaNBits(asuint(u));
    if (nan) return asfloat(0x7FC00000u);
    // Equal values, +0 and -0 included, keep the existing element; a compiler's min/max instruction would order -0 below +0.
    if (((asuint(e) | asuint(u)) & 0x7FFFFFFFu) == 0) return e;
    if (red == R_MIN) return u < e ? u : e;
    return u > e ? u : e;
}

int CombineI(uint red, int e, int u) {
    if (red == R_ADD) return e + u;
    if (red == R_MUL) return e * u;
    if (red == R_MIN) return u < e ? u : e;
    return u > e ? u : e;
}

I64 Combine64(uint red, I64 e, I64 u) {
    if (red == R_ADD) return Add64(e, u);
    if (red == R_MUL) return Mul64(e, u);
    if (red == R_MIN) return Less64(u, e) ? u : e;
    return Less64(e, u) ? u : e;
}

// Out element `tgt` of the output buffer becomes combine(existing, update). One thread owns every update to one
// element, so the order of its updates is the caller's. Half elements share words, so their word is replaced with a
// compare-exchange loop that keeps the neighbours another thread is writing.
void ApplyUpdate(RWByteAddressBuffer outb, RWByteAddressBuffer upd, uint t, uint red, uint tgt, uint uidx) {
    if (t == T_I64) {
        I64 u = Load64(upd, uidx);
        if (red == R_NONE) { Store64(outb, tgt, u); return; }
        Store64(outb, tgt, Combine64(red, Load64(outb, tgt), u));
        return;
    }
    if (t == T_F16) {
        uint u = LoadBits(upd, 2, uidx);
        uint lane = tgt & 1;
        uint addr = (tgt >> 1) * 4;
        for (uint tries = 0; tries < 1000000; tries++) {
            uint old = outb.Load(addr);
            uint cur = (old >> (lane * 16)) & 0xFFFFu;
            uint nb = u;
            if (red != R_NONE) nb = FloatToHalf(CombineF(red, HalfToFloat(cur), HalfToFloat(u)));
            uint nw = PutLane(old, 2, lane, nb);
            uint seen;
            outb.InterlockedCompareExchange(addr, old, nw, seen);
            if (seen == old) break;
        }
        return;
    }
    uint ub = upd.Load(uidx * 4);
    if (red == R_NONE) { outb.Store(tgt * 4, ub); return; }
    uint eb = outb.Load(tgt * 4);
    if (t == T_F32) outb.Store(tgt * 4, asuint(CombineF(red, asfloat(eb), asfloat(ub))));
    else outb.Store(tgt * 4, uint(CombineI(red, int(eb), int(ub))));
}
