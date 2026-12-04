#include "common.hlsli"

// Max, average and average-including-padding pooling over NCHW float32 or Half, one output per thread (a thread owns
// the word a Half output lives in). Max skips NaN taps unless every tap is NaN; a window with no tap inside the input
// gives the lowest finite value of the type. Average divides by the taps inside the input (an empty window: NaN);
// kind 2 divides by the taps inside the padded input.
struct PoolParams {
    uint n; uint t; uint kind; uint gridX;
    uint c; uint h; uint w; uint kh;
    uint kw; uint sh; uint sw; uint dh;
    uint dw; uint pt; uint pl; uint pb;
    uint pr; uint oh; uint ow; uint xoff;
    uint ooff;
};
[[vk::push_constant]] PoolParams pp;
[[vk::binding(0, 0)]] RWByteAddressBuffer PX;
[[vk::binding(1, 0)]] RWByteAddressBuffer PO;

float OnePool(uint e) {
    uint ox = e % pp.ow;
    uint r = e / pp.ow;
    uint oy = r % pp.oh;
    uint plane = r / pp.oh; // batch * channel
    uint base = pp.xoff + plane * pp.h * pp.w;
    int y0 = int(oy * pp.sh) - int(pp.pt);
    int x0 = int(ox * pp.sw) - int(pp.pl);
    float best = -3.4028234663852886e38f;
    bool seen = false;
    bool allNaN = true;
    float sum = 0.0f;
    uint inside = 0;
    uint padded = 0;
    for (uint ky = 0; ky < pp.kh; ky++) {
        int iy = y0 + int(ky * pp.dh);
        bool rowPad = iy >= -int(pp.pt) && iy < int(pp.h + pp.pb);
        bool rowIn = iy >= 0 && iy < int(pp.h);
        for (uint kx = 0; kx < pp.kw; kx++) {
            int ix = x0 + int(kx * pp.dw);
            if (rowPad && ix >= -int(pp.pl) && ix < int(pp.w + pp.pr)) padded++;
            if (!rowIn || ix < 0 || ix >= int(pp.w)) continue;
            float v = LoadF(PX, pp.t, base + uint(iy) * pp.w + uint(ix));
            inside++;
            if (pp.kind == 0) {
                if (!IsNaNBits(asuint(v))) {
                    allNaN = false;
                    if (!seen || v > best) best = v;
                    seen = true;
                }
            } else {
                sum += v;
            }
        }
    }
    if (pp.kind == 0) {
        if (inside == 0) return pp.t == T_F16 ? -65504.0f : -3.4028234663852886e38f;
        if (allNaN) return asfloat(0x7FC00000u);
        return best;
    }
    uint cnt = pp.kind == 2 ? padded : inside;
    if (inside == 0) return asfloat(0x7FC00000u);
    return sum / float(cnt);
}

[shader("compute")][numthreads(256, 1, 1)]
void PlPool(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, pp.gridX);
    if (pp.t == T_F32) {
        if (flat >= pp.n) return;
        PO.Store((pp.ooff + flat) * 4, asuint(OnePool(flat)));
        return;
    }
    uint w = flat + pp.ooff / 2;
    if (w * 2 >= pp.ooff + pp.n) return;
    uint word = PO.Load(w * 4);
    for (uint l = 0; l < 2; l++) {
        int e = int(w * 2 + l) - int(pp.ooff);
        if (e < 0 || e >= int(pp.n)) continue;
        word = PutLane(word, 2, l, FloatToHalf(OnePool(uint(e))));
    }
    PO.Store(w * 4, word);
}
