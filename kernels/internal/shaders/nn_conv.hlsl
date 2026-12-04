#include "common.hlsli"

// Convolution and transposed convolution over NCHW float32 or Half, one output element per thread (a thread owns the
// whole 32-bit word a Half output lives in). Sums run in blocks of 32 terms that are added to the total in order, so a
// long sum loses less than one chain; Half operands are widened exactly and the result is rounded once. The epilogue
// is sum, bias, residual, activation, each step rounded to float32.
struct ConvParams {
    uint n; uint t; uint mode; uint gridX;
    uint cin; uint h; uint w; uint cout;
    uint kh; uint kw; uint sh; uint sw;
    uint dh; uint dw; uint pt; uint pl;
    uint groups; uint oh; uint ow; uint batch;
    uint xoff; uint woff; uint boff; uint roff; uint ooff;
    uint act; float p0; float p1; uint flags;
};
[[vk::push_constant]] ConvParams cp;
[[vk::binding(0, 0)]] RWByteAddressBuffer CX;
[[vk::binding(1, 0)]] RWByteAddressBuffer CW;
[[vk::binding(2, 0)]] RWByteAddressBuffer CB;
[[vk::binding(3, 0)]] RWByteAddressBuffer CR;
[[vk::binding(4, 0)]] RWByteAddressBuffer CO;

float OneOutput(uint e) {
    uint ox = e % cp.ow;
    uint r = e / cp.ow;
    uint oy = r % cp.oh;
    r /= cp.oh;
    uint m = r % cp.cout;
    uint b = r / cp.cout;
    float total = 0.0f;
    float block = 0.0f;
    uint terms = 0;
    if (cp.mode == 0) {
        uint cg = cp.cin / cp.groups;
        uint mg = cp.cout / cp.groups;
        uint g = m / mg;
        for (uint c = 0; c < cg; c++) {
            uint xplane = cp.xoff + (b * cp.cin + g * cg + c) * cp.h * cp.w;
            uint wplane = cp.woff + (m * cg + c) * cp.kh * cp.kw;
            for (uint ky = 0; ky < cp.kh; ky++) {
                int iy = int(oy * cp.sh + ky * cp.dh) - int(cp.pt);
                if (iy < 0 || iy >= int(cp.h)) continue;
                for (uint kx = 0; kx < cp.kw; kx++) {
                    int ix = int(ox * cp.sw + kx * cp.dw) - int(cp.pl);
                    if (ix < 0 || ix >= int(cp.w)) continue;
                    float xv = LoadF(CX, cp.t, xplane + uint(iy) * cp.w + uint(ix));
                    float wv = LoadF(CW, cp.t, wplane + ky * cp.kw + kx);
                    precise float p = xv * wv;
                    block += p;
                    terms++;
                    if (terms == 32) {
                        total += block;
                        block = 0.0f;
                        terms = 0;
                    }
                }
            }
        }
    } else {
        uint cg = cp.cin / cp.groups;
        uint og = cp.cout / cp.groups;
        uint g = m / og;
        uint ml = m % og;
        for (uint c = 0; c < cg; c++) {
            uint ci = g * cg + c;
            uint xplane = cp.xoff + (b * cp.cin + ci) * cp.h * cp.w;
            uint wplane = cp.woff + (ci * og + ml) * cp.kh * cp.kw;
            for (uint ky = 0; ky < cp.kh; ky++) {
                int ty = int(oy + cp.pt) - int(ky * cp.dh);
                if (ty < 0 || uint(ty) % cp.sh != 0) continue;
                uint iy = uint(ty) / cp.sh;
                if (iy >= cp.h) continue;
                for (uint kx = 0; kx < cp.kw; kx++) {
                    int tx = int(ox + cp.pl) - int(kx * cp.dw);
                    if (tx < 0 || uint(tx) % cp.sw != 0) continue;
                    uint ix = uint(tx) / cp.sw;
                    if (ix >= cp.w) continue;
                    float xv = LoadF(CX, cp.t, xplane + iy * cp.w + ix);
                    float wv = LoadF(CW, cp.t, wplane + ky * cp.kw + kx);
                    precise float p = xv * wv;
                    block += p;
                    terms++;
                    if (terms == 32) {
                        total += block;
                        block = 0.0f;
                        terms = 0;
                    }
                }
            }
        }
    }
    precise float y = total + block;
    if ((cp.flags & 1u) != 0) y = y + LoadF(CB, cp.t, cp.boff + m);
    if ((cp.flags & 2u) != 0) y = y + LoadF(CR, cp.t, cp.roff + e);
    return ApplyUnary(cp.act, y, cp.p0, cp.p1);
}

[shader("compute")][numthreads(256, 1, 1)]
void CvDirect(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, cp.gridX);
    if (cp.t == T_F32) {
        if (flat >= cp.n) return;
        CO.Store((cp.ooff + flat) * 4, asuint(OneOutput(flat)));
        return;
    }
    uint w = flat + cp.ooff / 2;
    if (w * 2 >= cp.ooff + cp.n) return;
    uint word = CO.Load(w * 4);
    for (uint l = 0; l < 2; l++) {
        int e = int(w * 2 + l) - int(cp.ooff);
        if (e < 0 || e >= int(cp.n)) continue;
        word = PutLane(word, 2, l, FloatToHalf(OneOutput(uint(e))));
    }
    CO.Store(w * 4, word);
}
