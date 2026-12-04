#include "common.hlsli"

// Integer and bool kernels: int32 and int64 arithmetic that wraps, division and remainders with the CPU's rules,
// comparisons, bool logic, fill and range. int64 is a pair of 32-bit words, so no device needs 64-bit integers.

struct IntParams {
    uint n; uint aoff; uint boff; uint ooff;
    uint op; uint ty; uint gridX; uint pad0;
    uint v0; uint v1; uint v2; uint v3;
    uint dims[6]; uint sa[6]; uint sb[6];
};
[[vk::push_constant]] IntParams ip;

#define I_ADD 0
#define I_SUB 1
#define I_MUL 2
#define I_DIV 3
#define I_MOD 4
#define I_FMOD 5
#define I_MIN 6
#define I_MAX 7

void Broadcast(uint e, out uint ia, out uint ib) {
    uint r = e;
    ia = ip.aoff;
    ib = ip.boff;
    [unroll] for (int d = 5; d >= 0; d--) {
        uint dm = ip.dims[d];
        uint c = r % dm;
        r /= dm;
        ia += c * ip.sa[d];
        ib += c * ip.sb[d];
    }
}

uint Bin32(uint op, uint ua, uint ub) {
    int a = int(ua), b = int(ub);
    switch (op) {
    case I_ADD: return ua + ub;
    case I_SUB: return ua - ub;
    case I_MUL: return ua * ub;
    case I_DIV:
        if (b == 0) return 0;
        if (b == -1) return 0u - ua;
        return uint(a / b);
    // The remainder is a - (a / b) * b: some drivers (NVIDIA 595) answer a signed `%` as if both operands were unsigned.
    case I_MOD: {
        if (b == 0 || b == -1) return 0;
        int r = a - (a / b) * b;
        if (r != 0 && ((r < 0) != (b < 0))) r += b;
        return uint(r);
    }
    case I_FMOD:
        if (b == 0 || b == -1) return 0;
        return uint(a - (a / b) * b);
    case I_MIN: return uint(min(a, b));
    }
    return uint(max(a, b));
}

I64 Bin64(uint op, I64 a, I64 b) {
    switch (op) {
    case I_ADD: return Add64(a, b);
    case I_SUB: return Sub64(a, b);
    case I_MUL: return Mul64(a, b);
    case I_MIN: return Less64(b, a) ? b : a;
    case I_MAX: return Less64(a, b) ? b : a;
    }
    bool bzero = (b.lo | b.hi) == 0;
    bool bm1 = b.lo == 0xFFFFFFFFu && b.hi == 0xFFFFFFFFu;
    if (op != I_FMOD && op != I_MOD && op != I_DIV) return MakeI64(0, 0);
    if (bzero) return MakeI64(0, 0);
    if (op == I_DIV) {
        if (bm1) return Neg64(a);
        I64 q, r;
        DivMod64U(Abs64(a), Abs64(b), q, r);
        return (IsNeg64(a) != IsNeg64(b)) ? Neg64(q) : q;
    }
    if (bm1) return MakeI64(0, 0);
    I64 q, r;
    DivMod64U(Abs64(a), Abs64(b), q, r);
    I64 tr = IsNeg64(a) ? Neg64(r) : r;
    if (op == I_MOD && (tr.lo | tr.hi) != 0 && (IsNeg64(a) != IsNeg64(b))) tr = Add64(tr, b);
    return tr;
}

