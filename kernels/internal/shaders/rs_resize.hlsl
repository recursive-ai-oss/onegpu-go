#include "common.hlsli"

// Resize of the two trailing axes: nearest copies bits, linear weighs two taps per axis. The source coordinate of every
// output index is computed in float32 with the operations of the ONNX operator definition; every product that could
// be fused with a neighbouring add is `precise`. A tap of weight zero is skipped, so an infinity next to an exact hit
// stays out of the result.
struct ResizeParams {
    uint n; uint t; uint mode; uint gridX;   // mode 0 nearest, 1 linear
    uint h; uint w; uint oh; uint ow;
    uint coord; uint nearest; float sh; float sw; // coordinate mode; nearest rule; the scales
    uint xoff; uint ooff;
};
[[vk::push_constant]] ResizeParams rp;
[[vk::binding(0, 0)]] RWByteAddressBuffer RX;
[[vk::binding(1, 0)]] RWByteAddressBuffer RO;

#define C_HALF_PIXEL 0
#define C_PYTORCH 1
#define C_ALIGN 2
#define C_ASYMMETRIC 3
#define C_SYMMETRIC 4

float SourceCoord(uint j, uint outLen, uint size, float scale) {
    float jf = float(j);
    if (rp.coord == C_HALF_PIXEL) { precise float a = jf + 0.5f; precise float b = DivExact(a, scale); precise float c = b - 0.5f; return c; }
    if (rp.coord == C_PYTORCH) {
        if (outLen <= 1) return 0.0f;
        precise float a = jf + 0.5f; precise float b = DivExact(a, scale); precise float c = b - 0.5f; return c;
    }
    if (rp.coord == C_ALIGN) {
        if (outLen <= 1) return 0.0f;
        precise float a = float(size) - 1.0f;
        precise float b = jf * a;
        precise float d = float(outLen) - 1.0f; return DivExact(b, d);
    }
    if (rp.coord == C_ASYMMETRIC) return DivExact(jf, scale);
    precise float outputWidth = scale * float(size);
    precise float adjustment = DivExact(float(outLen), outputWidth);
    precise float center = float(size) / 2.0f;
    precise float k = 1.0f - adjustment;
    precise float offset = center * k;
    precise float a = jf + 0.5f;
    precise float b = DivExact(a, scale);
    precise float c = b - 0.5f;
    return offset + c;
}

uint NearestIndex(float x, uint size) {
    float fl = floor(x);
    float i;
    if (rp.nearest == 0) {          // round_prefer_floor
        i = (x == fl + 0.5f) ? fl : floor(x + 0.5f);
    } else if (rp.nearest == 1) {   // round_prefer_ceil
        i = floor(x + 0.5f);
    } else if (rp.nearest == 2) {   // floor
        i = fl;
    } else {                        // ceil
        i = ceil(x);
    }
    if (!(i >= 0.0f)) return 0;
    if (i > float(size - 1)) return size - 1;
    return uint(i);
}

void LinearTaps(float x, uint size, out uint i0, out uint i1, out float w1) {
    float xc = min(max(x, 0.0f), float(size - 1));
    if (IsNaNBits(asuint(x))) xc = 0.0f;
    float f = floor(xc);
    i0 = uint(f);
    i1 = min(i0 + 1, size - 1);
    precise float d = xc - f;
    w1 = d;
}

float Tap(uint plane, uint y, uint x) { return LoadF(RX, rp.t, rp.xoff + (plane * rp.h + y) * rp.w + x); }

// A weighted tap v * w for 0 < w <= 1. Infinities and NaNs are passed on by their bits: a driver may assume that none
// occur (Vulkan only preserves them on request) and rewrite a sum of weighted taps in a way that turns an infinity into NaN.
float WTap(float v, float w) {
    if ((asuint(v) & 0x7F800000u) == 0x7F800000u) return v;
    precise float p = v * w;
    return p;
}

// a + b with infinities and NaNs decided by their bits.
float WSum(float a, float b) {
    uint ua = asuint(a), ub = asuint(b);
    bool fa = (ua & 0x7F800000u) == 0x7F800000u, fb = (ub & 0x7F800000u) == 0x7F800000u;
    if (fa || fb) {
        if (IsNaNBits(ua) || IsNaNBits(ub)) return asfloat(0x7FC00000u);
        if (fa && fb) return ua == ub ? a : asfloat(0x7FC00000u);
        return fa ? a : b;
    }
    precise float s = a + b;
    return s;
}

float Mix(float a, float b, float wb) {
    precise float wa = 1.0f - wb;
    float ra = 0.0f;
    float rb = 0.0f;
    if (wa != 0.0f) ra = WTap(a, wa);
    if (wb != 0.0f) rb = WTap(b, wb);
    return WSum(ra, rb);
}

uint OneResize(uint e) {
    uint ox = e % rp.ow;
    uint r = e / rp.ow;
    uint oy = r % rp.oh;
    uint plane = r / rp.oh;
    float ys = SourceCoord(oy, rp.oh, rp.h, rp.sh);
    float xs = SourceCoord(ox, rp.ow, rp.w, rp.sw);
    if (rp.mode == 0) {
        uint iy = NearestIndex(ys, rp.h);
        uint ix = NearestIndex(xs, rp.w);
        return LoadBits(RX, TSize(rp.t), rp.xoff + (plane * rp.h + iy) * rp.w + ix);
    }
    uint y0, y1, x0, x1;
    float wy, wx;
    LinearTaps(ys, rp.h, y0, y1, wy);
    LinearTaps(xs, rp.w, x0, x1, wx);
    float res;
    if (wy == 0.0f) {
        res = Mix(Tap(plane, y0, x0), Tap(plane, y0, x1), wx);
    } else if (wy == 1.0f) {
        res = Mix(Tap(plane, y1, x0), Tap(plane, y1, x1), wx);
    } else {
        float r0 = Mix(Tap(plane, y0, x0), Tap(plane, y0, x1), wx);
        float r1 = Mix(Tap(plane, y1, x0), Tap(plane, y1, x1), wx);
        precise float wy0 = 1.0f - wy;
        res = WSum(WTap(r0, wy0), WTap(r1, wy));
    }
    return FloatToBits(rp.t, res);
}

[shader("compute")][numthreads(256, 1, 1)]
void RsResize(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, rp.gridX);
    uint sz = TSize(rp.t);
    uint lanes = 4 / sz;
    uint w = flat + rp.ooff / lanes;
    if (w * lanes >= rp.ooff + rp.n) return;
    uint word = lanes > 1 ? RO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(rp.ooff);
        if (e < 0 || e >= int(rp.n)) continue;
        uint bits = OneResize(uint(e));
        word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
    }
    RO.Store(w * 4, word);
}
