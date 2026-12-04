#include "common.hlsli"

#define B_ADD 0
#define B_SUB 1
#define B_MUL 2
#define B_DIV 3
#define B_POW 4
#define B_MIN 5
#define B_MAX 6

struct BinaryParams {
    uint n; uint aoff; uint boff; uint ooff;
    uint op; uint act; float p0; float p1;
    uint ty; uint gridX; uint pad0; uint pad1;
    uint dims[6]; uint sa[6]; uint sb[6];
};
[[vk::push_constant]] BinaryParams bp;
[[vk::binding(0, 0)]] RWByteAddressBuffer BA;
[[vk::binding(1, 0)]] RWByteAddressBuffer BB;
[[vk::binding(2, 0)]] RWByteAddressBuffer BO;

float PowF(float a, float b) {
    if (b == 0.0f || a == 1.0f) return 1.0f;
    if (IsNaNBits(asuint(a)) || IsNaNBits(asuint(b))) return asfloat(0x7FC00000u);
    bool bint = (b == floor(b)) && abs(b) < 16777216.0f;
    bool odd = bint && (fmod(abs(b), 2.0f) == 1.0f);
    if (a < 0.0f) {
        if (!bint) return asfloat(0x7FC00000u);
        float r = pow(-a, b);
        return odd ? -r : r;
    }
    if (a == 0.0f) {
        if (b > 0.0f) return odd ? a : 0.0f;
        return odd ? (asuint(a) != 0 ? asfloat(0xFF800000u) : asfloat(0x7F800000u)) : asfloat(0x7F800000u);
    }
    return pow(a, b);
}

float BinF(uint op, float a, float b) {
    switch (op) {
    case B_ADD: return a + b;
    case B_SUB: return a - b;
    case B_MUL: return a * b;
    case B_DIV: return a / b;
    case B_POW: return PowF(a, b);
    case B_MIN:
        if (IsNaNBits(asuint(a))) return a;
        if (IsNaNBits(asuint(b))) return b;
        return min(a, b);
    }
    if (IsNaNBits(asuint(a))) return a;
    if (IsNaNBits(asuint(b))) return b;
    return max(a, b);
}

[shader("compute")][numthreads(256, 1, 1)]
void EWBinary(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint sz = TSize(bp.ty);
    uint lanes = 4 / sz;
    uint w = FlatThread(gid, tid, bp.gridX) + bp.ooff / lanes;
    if (w * lanes >= bp.ooff + bp.n) return;
    uint word = lanes > 1 ? BO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(bp.ooff);
        if (e < 0 || e >= int(bp.n)) continue;
        uint r = uint(e);
        uint ia = bp.aoff, ib = bp.boff;
        [unroll] for (int d = 5; d >= 0; d--) {
            uint dm = bp.dims[d];
            uint c = r % dm;
            r /= dm;
            ia += c * bp.sa[d];
            ib += c * bp.sb[d];
        }
        float v = BinF(bp.op, LoadF(BA, bp.ty, ia), LoadF(BB, bp.ty, ib));
        if (bp.act != U_NONE) {
            // the activation sees the value as stored in the element type
            v = BitsToFloat(bp.ty, FloatToBits(bp.ty, v));
            v = ApplyUnary(bp.act, v, bp.p0, bp.p1);
        }
        uint bits = FloatToBits(bp.ty, v);
        word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
    }
    BO.Store(w * 4, word);
}

