// Shared helpers of the kernel shaders. Element types are named by a code the host passes in push constants, so one
// pipeline serves every type. Sub-word elements live in 32-bit words, low element first; a thread owns whole output
// words, so no atomics are needed.

#define T_F32 0
#define T_F16 1
#define T_BF16 2
#define T_I32 3
#define T_U32 4
#define T_I64 5
#define T_U8 6
#define T_I8 7

uint TSize(uint t) {
    if (t == T_F16 || t == T_BF16) return 2;
    if (t == T_U8 || t == T_I8) return 1;
    if (t == T_I64) return 8;
    return 4;
}

// Element i of a 1-, 2- or 4-byte type, as the raw bits (zero extended).
uint LoadBits(RWByteAddressBuffer b, uint sz, uint i) {
    if (sz == 4) return b.Load(i * 4);
    if (sz == 2) return (b.Load((i >> 1) * 4) >> ((i & 1) * 16)) & 0xFFFFu;
    return (b.Load((i >> 2) * 4) >> ((i & 3) * 8)) & 0xFFu;
}

// Replaces lane `lane` of a word that holds 4/sz elements.
uint PutLane(uint word, uint sz, uint lane, uint bits) {
    uint sh = lane * (sz * 8);
    uint m = (sz == 2 ? 0xFFFFu : 0xFFu) << sh;
    return (word & ~m) | ((bits << sh) & m);
}

bool IsNaNBits(uint u) { return (u & 0x7F800000u) == 0x7F800000u && (u & 0x007FFFFFu) != 0; }

float HalfToFloat(uint h) {
    uint s = (h & 0x8000u) << 16;
    uint e = (h >> 10) & 0x1Fu;
    uint m = h & 0x3FFu;
    if (e == 0x1Fu) return asfloat(s | 0x7F800000u | (m << 13));
    if (e == 0) {
        if (m == 0) return asfloat(s);
        // a subnormal half: value = m * 2^-24
        float v = float(m) * 5.9604644775390625e-8;
        return asfloat(asuint(v) | s);
    }
    return asfloat(s | ((e + 112u) << 23) | (m << 13));
}

// Round to nearest even; overflow gives infinity, NaN stays NaN.
uint FloatToHalf(float f) {
    uint u = asuint(f);
    uint s = (u >> 16) & 0x8000u;
    uint a = u & 0x7FFFFFFFu;
    if (a > 0x7F800000u) return s | 0x7E00u;
    if (a >= 0x477FF000u) return s | 0x7C00u; // rounds to or beyond 65520
    if (a < 0x33000001u) return s;            // at most 2^-25: ties to zero
    uint e = a >> 23;
    if (e < 113u) {
        // subnormal half: shift the 24-bit significand
        uint m = (a & 0x007FFFFFu) | 0x00800000u;
        uint sh = 126u - e; // 14..24
        uint q = m >> sh;
        uint rem = m & ((1u << sh) - 1u);
        uint half = 1u << (sh - 1u);
        if (rem > half || (rem == half && (q & 1u) != 0)) q++;
        return s | q;
    }
    uint m = a & 0x007FFFFFu;
    uint q = ((e - 112u) << 10) | (m >> 13);
    uint rem = m & 0x1FFFu;
    if (rem > 0x1000u || (rem == 0x1000u && (q & 1u) != 0)) q++;
    return s | q;
}

float BF16ToFloat(uint h) { return asfloat(h << 16); }

uint FloatToBF16(float f) {
    uint u = asuint(f);
    if (IsNaNBits(u)) return ((u >> 16) | 0x40u) & 0xFFFFu;
    uint r = u + 0x7FFFu + ((u >> 16) & 1u);
    return r >> 16;
}

float BitsToFloat(uint t, uint bits) {
    if (t == T_F16) return HalfToFloat(bits);
    if (t == T_BF16) return BF16ToFloat(bits);
    return asfloat(bits);
}

uint FloatToBits(uint t, float f) {
    if (t == T_F16) return FloatToHalf(f);
    if (t == T_BF16) return FloatToBF16(f);
    return asuint(f);
}

// A float element of any float type.
float LoadF(RWByteAddressBuffer b, uint t, uint i) { return BitsToFloat(t, LoadBits(b, TSize(t), i)); }

// a / b rounded to nearest even with integer arithmetic. Vulkan lets a driver divide with a reciprocal (an error of a few
// ulp), and one-ulp scale errors are visible in quantization and in nearest-neighbour source coordinates. Operands and
// quotients that are zero, subnormal, infinite or NaN take the ordinary division.
float DivExact(float a, float b) {
    uint ua = asuint(a), ub = asuint(b);
    uint ea = (ua >> 23) & 0xFFu, eb = (ub >> 23) & 0xFFu;
    if (ea == 0 || ea == 255 || eb == 0 || eb == 255) return a / b;
    uint ma = (ua & 0x007FFFFFu) | 0x00800000u;
    uint mb = (ub & 0x007FFFFFu) | 0x00800000u;
    uint q = 0;
    uint r = ma;
    // q = floor(ma * 2^26 / mb), 26 or 27 bits; r is the remainder scaled to the last step
    for (uint i = 0; i < 27; i++) {
        q = q << 1;
        if (r >= mb) { q |= 1u; r -= mb; }
        r = r << 1;
    }
    int e = int(ea) - int(eb) + 127;
    uint shift = 2;
    if (q >= 0x04000000u) shift = 3; else e -= 1;
    uint m = q >> shift;
    uint rem = q & ((1u << shift) - 1u);
    uint half = 1u << (shift - 1u);
    if (rem > half || (rem == half && (r != 0 || (m & 1u) != 0))) m += 1;
    if (m == 0x01000000u) { m = 0x00800000u; e += 1; }
    if (e <= 0 || e >= 255) return a / b;
    return asfloat(((ua ^ ub) & 0x80000000u) | (uint(e) << 23) | (m & 0x007FFFFFu));
}

// ---- scalar functions ----

// 1 / (2n + 3) rounded to float32. A table, not a division, because a driver divides a loop-carried divisor and a
// constant one by different means (true division, or a reciprocal once the loop is unrolled), which made the same
// function differ by an ulp between the kernels it is inlined into.
static const float kErfInv[80] = { 0.333333343, 0.200000003, 0.142857149, 0.111111112, 0.0909090936, 0.0769230798, 0.0666666701, 0.0588235296, 0.0526315793, 0.0476190485, 0.0434782617, 0.0399999991, 0.0370370373, 0.0344827585, 0.0322580636, 0.0303030312, 0.0285714287, 0.0270270277, 0.025641026, 0.024390243, 0.0232558139, 0.0222222228, 0.0212765951, 0.0204081628, 0.0196078438, 0.0188679248, 0.0181818176, 0.0175438598, 0.0169491526, 0.0163934417, 0.0158730168, 0.0153846154, 0.0149253728, 0.0144927539, 0.0140845068, 0.01369863, 0.0133333337, 0.012987013, 0.0126582282, 0.0123456791, 0.0120481923, 0.0117647061, 0.0114942528, 0.0112359552, 0.0109890113, 0.0107526882, 0.0105263162, 0.010309278, 0.0101010101, 0.00990098994, 0.00970873795, 0.00952380989, 0.0093457941, 0.00917431153, 0.00900900923, 0.00884955749, 0.00869565178, 0.00854700897, 0.00840336177, 0.00826446246, 0.008130081, 0.00800000038, 0.00787401572, 0.00775193796, 0.00763358781, 0.00751879718, 0.00740740728, 0.00729927002, 0.00719424477, 0.00709219836, 0.00699300691, 0.0068965517, 0.00680272095, 0.00671140943, 0.00662251655, 0.00653594779, 0.0064516128, 0.00636942685, 0.00628930796, 0.00621118024 };

float ErfF(float x) {
    float ax = abs(x);
    if (ax >= 3.9f) return x < 0 ? -1.0f : 1.0f;
    // erf(x) = 2/sqrt(pi) * exp(-x^2) * sum_n 2^n x^(2n+1) / (1 3 5 ... (2n+1)); all terms are positive. Every step is
    // rounded to float32 (precise) so the result does not depend on what the kernel around it lets a compiler fuse.
    precise float x2 = ax * ax;
    precise float tx = 2.0f * x2;
    precise float t = ax;
    precise float s = ax;
    for (uint n = 0; n < 80; n++) {
        precise float tp = t * tx;
        t = tp * kErfInv[n];
        s = s + t;
        precise float lim = s * 1e-8f;
        if (t < lim) break;
    }
    precise float ex = exp(-x2);
    precise float c = 1.1283791670955126f * ex;
    precise float r = c * s;
    return x < 0 ? -r : r;
}

// tanh through exp of a bounded argument, so large inputs do not overflow.
float TanhF(float x) {
    precise float a = min(abs(x), 20.0f);
    precise float e = exp(-2.0f * a);
    precise float n = 1.0f - e;
    precise float d = 1.0f + e;
    float r = n / d;
    return x < 0 ? -r : (IsNaNBits(asuint(x)) ? x : r);
}

#define U_IDENTITY 0
#define U_NEG 1
#define U_ABS 2
#define U_SQRT 3
#define U_RECIPROCAL 4
#define U_EXP 5
#define U_LOG 6
#define U_TANH 7
#define U_ERF 8
#define U_SIGMOID 9
#define U_RELU 10
#define U_GELU_ERF 11
#define U_GELU_TANH 12
#define U_SILU 13
#define U_HARD_SIGMOID 14
#define U_HARD_SWISH 15
#define U_CLIP 16
#define U_LEAKY_RELU 17
#define U_NONE 255

// The unary functions of the element-wise family and of fused activations. Relu keeps NaN; Neg and Abs act on the sign bit.
float ApplyUnary(uint op, float x, float p0, float p1) {
    switch (op) {
    case U_NEG: return asfloat(asuint(x) ^ 0x80000000u);
    case U_ABS: return asfloat(asuint(x) & 0x7FFFFFFFu);
    case U_SQRT: return sqrt(x);
    case U_RECIPROCAL: return 1.0f / x;
    case U_EXP: return exp(x);
    case U_LOG: return log(x);
    case U_TANH: return TanhF(x);
    case U_ERF: return ErfF(x);
    case U_SIGMOID: {
        precise float e = exp(-x);
        precise float d = 1.0f + e;
        return 1.0f / d;
    }
    case U_RELU: return IsNaNBits(asuint(x)) ? x : max(x, 0.0f);
    case U_GELU_ERF: {
        precise float e = ErfF(x * 0.70710678118654752f);
        precise float s = 1.0f + e;
        precise float h = x * 0.5f;
        return h * s;
    }
    case U_GELU_TANH: {
        precise float x2 = x * x;
        precise float x3 = x2 * x;
        precise float c = 0.044715f * x3;
        precise float sum = x + c;
        precise float u = 0.7978845608028654f * sum;
        precise float th = TanhF(u);
        precise float s = 1.0f + th;
        precise float h = 0.5f * x;
        return h * s;
    }
    case U_SILU: {
        precise float e = exp(-x);
        precise float d = 1.0f + e;
        return x / d;
    }
    case U_HARD_SIGMOID: {
        precise float m = p0 * x;
        precise float v = m + p1;
        return max(0.0f, min(1.0f, v));
    }
    case U_HARD_SWISH: {
        precise float q = x / 6.0f;
        precise float v = q + 0.5f;
        return x * max(0.0f, min(1.0f, v));
    }
    case U_CLIP: return min(max(x, p0), p1);
    case U_LEAKY_RELU: return x >= 0 ? x : p0 * x;
    }
    return x;
}

// ---- 64-bit integers as (lo, hi) word pairs ----

struct I64 { uint lo; uint hi; };

I64 MakeI64(uint lo, uint hi) { I64 r; r.lo = lo; r.hi = hi; return r; }

I64 Add64(I64 a, I64 b) {
    I64 r;
    r.lo = a.lo + b.lo;
    r.hi = a.hi + b.hi + (r.lo < a.lo ? 1u : 0u);
    return r;
}

I64 Neg64(I64 a) {
    I64 r;
    r.lo = ~a.lo + 1u;
    r.hi = ~a.hi + (r.lo == 0 ? 1u : 0u);
    return r;
}

I64 Sub64(I64 a, I64 b) { return Add64(a, Neg64(b)); }

// 32 x 32 -> 64 unsigned product.
I64 Mul32(uint a, uint b) {
    uint a0 = a & 0xFFFFu, a1 = a >> 16, b0 = b & 0xFFFFu, b1 = b >> 16;
    uint p00 = a0 * b0, p01 = a0 * b1, p10 = a1 * b0, p11 = a1 * b1;
    uint mid = (p00 >> 16) + (p01 & 0xFFFFu) + (p10 & 0xFFFFu);
    I64 r;
    r.lo = (p00 & 0xFFFFu) | (mid << 16);
    r.hi = p11 + (p01 >> 16) + (p10 >> 16) + (mid >> 16);
    return r;
}

I64 Mul64(I64 a, I64 b) {
    I64 r = Mul32(a.lo, b.lo);
    r.hi += a.lo * b.hi + a.hi * b.lo;
    return r;
}

bool IsNeg64(I64 a) { return (a.hi & 0x80000000u) != 0; }

bool Eq64(I64 a, I64 b) { return a.lo == b.lo && a.hi == b.hi; }

bool Less64U(I64 a, I64 b) { return a.hi < b.hi || (a.hi == b.hi && a.lo < b.lo); }

bool Less64(I64 a, I64 b) {
    bool na = IsNeg64(a), nb = IsNeg64(b);
    if (na != nb) return na;
    return Less64U(a, b);
}

I64 Abs64(I64 a) { return IsNeg64(a) ? Neg64(a) : a; }

I64 Shl1(I64 a) { I64 r; r.hi = (a.hi << 1) | (a.lo >> 31); r.lo = a.lo << 1; return r; }

// Unsigned division with remainder by shift and subtract; a quick path when both fit 32 bits.
void DivMod64U(I64 n, I64 d, out I64 q, out I64 r) {
    if (n.hi == 0 && d.hi == 0) {
        q = MakeI64(n.lo / d.lo, 0);
        r = MakeI64(n.lo % d.lo, 0);
        return;
    }
    q = MakeI64(0, 0);
    r = MakeI64(0, 0);
    for (int i = 63; i >= 0; i--) {
        r = Shl1(r);
        uint bit = i >= 32 ? (n.hi >> (i - 32)) & 1u : (n.lo >> i) & 1u;
        r.lo |= bit;
        if (!Less64U(r, d)) {
            r = Sub64(r, d);
            if (i >= 32) q.hi |= 1u << (i - 32); else q.lo |= 1u << i;
        }
    }
}

I64 Load64(RWByteAddressBuffer b, uint i) { return MakeI64(b.Load(i * 8), b.Load(i * 8 + 4)); }

void Store64(RWByteAddressBuffer b, uint i, I64 v) { b.Store(i * 8, v.lo); b.Store(i * 8 + 4, v.hi); }

// Index of the thread in a dispatch of gridX groups per row.
uint FlatThread(uint3 gid, uint3 tid, uint gridX) { return (gid.y * gridX + gid.x) * 256u + tid.x; }
