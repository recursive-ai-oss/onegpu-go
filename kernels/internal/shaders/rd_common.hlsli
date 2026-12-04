#include "common.hlsli"

// Reductions over any set of axes. The input is described by up to four runs of kept and four runs of reduced
// dimensions (merged neighbours), each with its input stride. A workgroup reduces one output (or one chunk of
// one output): every thread sums a strided slice in increasing order, then a fixed halving tree in shared memory
// joins the threads, so the result is the same on every run. There are no atomics and no subgroup operations.

#define R_SUM 0
#define R_MEAN 1
#define R_MAX 2
#define R_MIN 3
#define R_PROD 4
#define R_L1 5
#define R_L2 6
#define R_SUMSQ 7
#define R_LOGSUM 8

struct ReduceParams {
    uint op; uint ty; uint xoff; uint ooff;
    uint outputs; uint rlen; uint chunks; uint chunkLen;
    uint scoff; uint gridX; uint pad0; uint pad1;
    uint kdims[4]; uint kstr[4]; uint rdims[4]; uint rstr[4];
};
[[vk::push_constant]] ReduceParams rp;

groupshared float rsh[256];

float RIdentity(uint op) {
    if (op == R_PROD) return 1.0f;
    if (op == R_MAX) return asfloat(0xFF800000u);
    if (op == R_MIN) return asfloat(0x7F800000u);
    return 0.0f;
}

float RMap(uint op, float v) {
    if (op == R_L1) return asfloat(asuint(v) & 0x7FFFFFFFu);
    if (op == R_L2 || op == R_SUMSQ) return v * v;
    return v;
}

float RCombine(uint op, float a, float b) {
    if (op == R_PROD) return a * b;
    if (op == R_MAX || op == R_MIN) {
        if (IsNaNBits(asuint(a))) return a;
        if (IsNaNBits(asuint(b))) return b;
        return op == R_MAX ? max(a, b) : min(a, b);
    }
    return a + b;
}

float RFinal(uint op, float acc, uint rlen) {
    if (op == R_MEAN) return acc / float(rlen);
    if (op == R_L2) return sqrt(acc);
    if (op == R_LOGSUM) return log(acc);
    return acc;
}

// Element offset (relative to xoff) of the first element of output o.
uint KeptBase(uint o) {
    uint r = o;
    uint base = 0;
    [unroll] for (int d = 3; d >= 0; d--) {
        uint dm = rp.kdims[d];
        base += (r % dm) * rp.kstr[d];
        r /= dm;
    }
    return base;
}

uint ReducedOffset(uint r) {
    uint off = 0;
    [unroll] for (int d = 3; d >= 0; d--) {
        uint dm = rp.rdims[d];
        off += (r % dm) * rp.rstr[d];
        r /= dm;
    }
    return off;
}

// Reduces elements [lo, hi) of the reduced index space of output o across the workgroup; every thread gets the result.
float GroupReduce(RWByteAddressBuffer X, uint o, uint lo, uint hi, uint t) {
    uint base = rp.xoff + KeptBase(o);
    float acc = RIdentity(rp.op);
    for (uint r = lo + t; r < hi; r += 256) {
        float v = RMap(rp.op, LoadF(X, rp.ty, base + ReducedOffset(r)));
        acc = RCombine(rp.op, acc, v);
    }
    rsh[t] = acc;
    GroupMemoryBarrierWithGroupSync();
    for (uint s = 128; s > 0; s >>= 1) {
        if (t < s) rsh[t] = RCombine(rp.op, rsh[t], rsh[t + s]);
        GroupMemoryBarrierWithGroupSync();
    }
    float res = rsh[0];
    GroupMemoryBarrierWithGroupSync();
    return res;
}
