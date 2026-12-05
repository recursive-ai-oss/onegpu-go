#include "rc_common.hlsli"

// One step of the recurrence for every direction and batch row. A workgroup owns UPW = 32 / gates hidden units of one
// direction and up to eight batch rows. Each of its 32 row slots is one row of R (one gate of one unit); eight lanes
// sum k = lane, lane + 8, ... in increasing order and the gate arithmetic joins the eight lane sums in a fixed tree, so
// the bits depend on the shapes only. Rows are read as stored (gate-major, [dirs, gates * hidden, hidden]).
// Phases: 0 all gates of the cell in one pass; 1 the GRU's update and reset gates (stores z and r * h); 2 the GRU's
// candidate from r * h.
struct RcParams {
    uint flags;   // bits 0-1 cell (0 RNN, 1 GRU, 2 LSTM), 2 linear_before_reset, 3 input_forget, 4 has bias, 5 has peepholes,
                  // 6 has lengths, 7 layout 1, 8-9 element type, 10 bidirectional, 11 reverse, 12-13 phase
    uint seq; uint batch; uint hid; uint step;
    float clip;
    uint actKinds;   // six 4-bit kinds: forward f, g, h then reverse f, g, h
    float a0; float a1; float a2; float a3; float a4; float a5;
    float b0; float b1; float b2; float b3; float b4; float b5;
    uint ro; uint bo; uint po; uint lo; uint xo; uint so; uint gridX;
};
[[vk::push_constant]] RcParams rp;
[[vk::binding(0, 0)]] RWByteAddressBuffer RR;
[[vk::binding(1, 0)]] RWByteAddressBuffer RB;
[[vk::binding(2, 0)]] RWByteAddressBuffer RP;
[[vk::binding(3, 0)]] RWByteAddressBuffer RL;
[[vk::binding(4, 0)]] RWByteAddressBuffer RX;
[[vk::binding(5, 0)]] RWByteAddressBuffer RS;

groupshared float sums[32 * 8 * 8];

float SlotAlpha(uint i) {
    if (i == 0) return rp.a0; if (i == 1) return rp.a1; if (i == 2) return rp.a2;
    if (i == 3) return rp.a3; if (i == 4) return rp.a4; return rp.a5;
}
float SlotBeta(uint i) {
    if (i == 0) return rp.b0; if (i == 1) return rp.b1; if (i == 2) return rp.b2;
    if (i == 3) return rp.b3; if (i == 4) return rp.b4; return rp.b5;
}

[shader("compute")][numthreads(256, 1, 1)]
void RcStep(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint cell = rp.flags & 3u;
    uint phase = (rp.flags >> 12) & 3u;
    uint ty = (rp.flags >> 8) & 3u;
    bool bidir = (rp.flags & 1024u) != 0;
    uint dirs = bidir ? 2u : 1u;
    // rows of R per unit in this pass, and the first gate of the pass
    uint gates = cell == 2 ? 4u : (cell == 1 ? 3u : 1u);
    uint g0 = 0;
    if (cell == 1 && phase == 1) gates = 2;
    if (cell == 1 && phase == 2) { gates = 1; g0 = 2; }
    uint upw = 32u / gates;
    uint ucount = (rp.hid + upw - 1) / upw;
    uint bchunks = (rp.batch + 7) / 8;
    uint g = gid.y * rp.gridX + gid.x;
    uint uc = g % ucount;
    g = g / ucount;
    uint bc = g % bchunks;
    uint d = g / bchunks;
    if (d >= dirs) return;
    uint t = tid.x;
    uint unit = dirs * rp.batch * rp.hid;
    uint hid = rp.hid;

    // ---- the products R row . vector, eight lanes per row ----
    uint rs = t >> 3;
    uint lane = t & 7u;
    uint uloc = rs / gates;
    uint gate = rs % gates;
    uint u = uc * upw + uloc;
    bool rowOk = rs < gates * upw && u < hid;
    uint rrow = (g0 + gate) * hid + u;
    // R of direction d: [dirs, cellGates * hidden, hidden]
    uint cg = cell == 2 ? 4u : (cell == 1 ? 3u : 1u);
    uint rbase = rp.ro + d * cg * hid * hid + rrow * hid;
    uint vecUnit = phase == 2 ? 3u : (rp.step == 0 ? 0u : 5u + rp.step - 1u);
    float acc0 = 0, acc1 = 0, acc2 = 0, acc3 = 0, acc4 = 0, acc5 = 0, acc6 = 0, acc7 = 0;
#ifdef RC_ONE_ROW
    if (rowOk) {
        // One batch row of float32 with a hidden size divisible by four, the common case of a recognizer: every load of a
        // block of eight turns is issued before the first product so the memory latencies overlap. Same order as below.
        uint vb = rp.so + vecUnit * unit + d * hid;
        for (uint kb = 0; kb < hid; kb += 256) {
            float4 rv[8];
            float4 xv[8];
            [unroll] for (uint tn = 0; tn < 8; tn++) {
                uint k = kb + (tn * 8 + lane) * 4;
                uint kc = k < hid ? k : 0u;
                uint4 w4 = RR.Load4((rbase + kc) * 4);
                uint4 x4 = RS.Load4((vb + kc) * 4);
                rv[tn] = float4(asfloat(w4.x), asfloat(w4.y), asfloat(w4.z), asfloat(w4.w));
                xv[tn] = float4(asfloat(x4.x), asfloat(x4.y), asfloat(x4.z), asfloat(x4.w));
            }
            [unroll] for (uint tn = 0; tn < 8; tn++) {
                uint k = kb + (tn * 8 + lane) * 4;
                float a = acc0;
                precise float p0 = rv[tn].x * xv[tn].x; a = a + p0;
                precise float p1 = rv[tn].y * xv[tn].y; a = a + p1;
                precise float p2 = rv[tn].z * xv[tn].z; a = a + p2;
                precise float p3 = rv[tn].w * xv[tn].w; a = a + p3;
                acc0 = k < hid ? a : acc0;
            }
        }
    }
#else
    if (rowOk) {
        // Each lane walks four consecutive k per turn (lane, lane + 8, ... in units of four) so that the eight lanes of a
        // row read 128 contiguous bytes per turn; the sums are a fixed function of the shapes.
        uint vb = rp.so + vecUnit * unit + d * rp.batch * hid;
        uint b0 = bc * 8;
        uint nb = min(8u, rp.batch - b0);
        for (uint kb = 0; kb < hid; kb += 256) {
        [unroll] for (uint tn = 0; tn < 8; tn++) {
            uint k = kb + (tn * 8 + lane) * 4;
            if (k >= hid) continue;
            float rv0, rv1, rv2, rv3;
            if (ty == 0 && k + 4 <= hid) {
                uint4 w4 = RR.Load4((rbase + k) * 4);
                rv0 = asfloat(w4.x); rv1 = asfloat(w4.y); rv2 = asfloat(w4.z); rv3 = asfloat(w4.w);
            } else {
                rv0 = LoadF(RR, ty, rbase + k);
                rv1 = k + 1 < hid ? LoadF(RR, ty, rbase + k + 1) : 0.0f;
                rv2 = k + 2 < hid ? LoadF(RR, ty, rbase + k + 2) : 0.0f;
                rv3 = k + 3 < hid ? LoadF(RR, ty, rbase + k + 3) : 0.0f;
            }
            uint n4 = min(4u, hid - k);
            [unroll] for (uint bi = 0; bi < 8; bi++) {
                if (bi < nb) {
                    uint o = (vb + (b0 + bi) * hid + k) * 4;
                    float x0, x1, x2, x3;
                    if (n4 == 4) {
                        uint4 xv = RS.Load4(o);
                        x0 = asfloat(xv.x); x1 = asfloat(xv.y); x2 = asfloat(xv.z); x3 = asfloat(xv.w);
                    } else {
                        x0 = asfloat(RS.Load(o));
                        x1 = n4 > 1 ? asfloat(RS.Load(o + 4)) : 0.0f;
                        x2 = n4 > 2 ? asfloat(RS.Load(o + 8)) : 0.0f;
                        x3 = 0.0f;
                    }
                    float a = bi == 0 ? acc0 : bi == 1 ? acc1 : bi == 2 ? acc2 : bi == 3 ? acc3 : bi == 4 ? acc4 : bi == 5 ? acc5 : bi == 6 ? acc6 : acc7;
                    precise float p0 = rv0 * x0; a = a + p0;
                    precise float p1 = rv1 * x1; a = a + p1;
                    precise float p2 = rv2 * x2; a = a + p2;
                    precise float p3 = rv3 * x3; a = a + p3;
                    if (bi == 0) acc0 = a; else if (bi == 1) acc1 = a; else if (bi == 2) acc2 = a; else if (bi == 3) acc3 = a;
                    else if (bi == 4) acc4 = a; else if (bi == 5) acc5 = a; else if (bi == 6) acc6 = a; else acc7 = a;
                }
            }
        }
        }
    }
#endif
    uint sb = (rs * 8) * 8 + lane;
    sums[sb + 0 * 8] = acc0; sums[sb + 1 * 8] = acc1; sums[sb + 2 * 8] = acc2; sums[sb + 3 * 8] = acc3;
    sums[sb + 4 * 8] = acc4; sums[sb + 5 * 8] = acc5; sums[sb + 6 * 8] = acc6; sums[sb + 7 * 8] = acc7;
    GroupMemoryBarrierWithGroupSync();

    // ---- the gate arithmetic: one thread per (unit, batch row) ----
    if (t >= upw * 8) return;
    uint ul = t >> 3;
    uint bi = t & 7u;
    uint un = uc * upw + ul;
    uint b = bc * 8 + bi;
    if (un >= hid || b >= rp.batch) return;

    uint len = rp.seq;
    if ((rp.flags & 64u) != 0) len = uint(clamp(asint(RL.Load((rp.lo + b) * 4)), 0, int(rp.seq)));
    uint prevOff = rp.so + (rp.step == 0 ? 0u : 5u + rp.step - 1u) * unit + (d * rp.batch + b) * hid + un;
    uint outOff = rp.so + (5u + rp.step) * unit + (d * rp.batch + b) * hid + un;
    uint cOff = rp.so + unit + (d * rp.batch + b) * hid + un;
    uint zOff = rp.so + 2 * unit + (d * rp.batch + b) * hid + un;
    uint rhOff = rp.so + 3 * unit + (d * rp.batch + b) * hid + un;
    float hprev = asfloat(RS.Load(prevOff * 4));
    bool active = rp.step < len;
    if (!active) {
        if (phase != 1) RS.Store(outOff * 4, asuint(hprev));
        return;
    }
    bool rev = (rp.flags & 2048u) != 0 || (bidir && d == 1);
    uint tm = rev ? len - 1 - rp.step : rp.step;
    uint xrow = (rp.flags & 128u) != 0 ? b * rp.seq + tm : tm * rp.batch + b;
    uint xw = rp.xo + (d * rp.seq * rp.batch + xrow) * cg * hid;
    bool hasB = (rp.flags & 16u) != 0;
    uint bb = rp.bo + d * 2 * cg * hid;

    // the product of every gate of this unit: lane sums joined in a fixed tree
    float rec[4];
    [unroll] for (uint gi = 0; gi < 4; gi++) {
        float v = 0.0f;
        if (gi < gates) {
            uint si = (((ul * gates + gi) * 8) + bi) * 8;
            float p0 = sums[si], p1 = sums[si + 1], p2 = sums[si + 2], p3 = sums[si + 3];
            float p4 = sums[si + 4], p5 = sums[si + 5], p6 = sums[si + 6], p7 = sums[si + 7];
            v = ((p0 + p4) + (p2 + p6)) + ((p1 + p5) + (p3 + p7));
        }
        rec[gi] = v;
    }
    uint fk = rev && bidir ? 3u : 0u;
    uint kf = (rp.actKinds >> (4 * (fk + 0))) & 15u;
    uint kg = (rp.actKinds >> (4 * (fk + 1))) & 15u;
    uint kh = (rp.actKinds >> (4 * (fk + 2))) & 15u;
    float fa = SlotAlpha(fk), fb = SlotBeta(fk);
    float ga = SlotAlpha(fk + 1), gb = SlotBeta(fk + 1);
    float ha = SlotAlpha(fk + 2), hb = SlotBeta(fk + 2);

    // pre-activation of gate gi (absolute gate index g0 + gi): ((xw + rec) + Wb) + Rb
    float pre[4];
    [unroll] for (uint gi = 0; gi < 4; gi++) {
        float v = 0.0f;
        if (gi < gates) {
            uint ag = g0 + gi;
            float x = asfloat(RX.Load((xw + ag * hid + un) * 4));
            float wb = 0.0f, rb = 0.0f;
            if (hasB) {
                wb = LoadF(RB, ty, bb + ag * hid + un);
                rb = LoadF(RB, ty, bb + cg * hid + ag * hid + un);
            }
            precise float s1 = x + rec[gi];
            precise float s2 = s1 + wb;
            v = s2 + rb;
        }
        pre[gi] = v;
    }

    if (cell == 0) {
        float hn = RcAct(kf, fa, fb, RcClip(pre[0], rp.clip));
        RS.Store(outOff * 4, asuint(hn));
    } else if (cell == 2) {
        float c = asfloat(RS.Load(cOff * 4));
        float pi = 0.0f, po = 0.0f, pf = 0.0f;
        if ((rp.flags & 32u) != 0) {
            uint pb = rp.po + d * 3 * hid;
            pi = LoadF(RP, ty, pb + un);
            po = LoadF(RP, ty, pb + hid + un);
            pf = LoadF(RP, ty, pb + 2 * hid + un);
        }
        precise float tpi = pi * c;
        precise float ti = pre[0] + tpi;
        float ig = RcAct(kf, fa, fb, RcClip(ti, rp.clip));
        float fg = 1.0f - ig;
        if ((rp.flags & 8u) == 0) {
            precise float tpf = pf * c;
            precise float tf = pre[2] + tpf;
            fg = RcAct(kf, fa, fb, RcClip(tf, rp.clip));
        }
        float cc = RcAct(kg, ga, gb, RcClip(pre[3], rp.clip));
        precise float fc = fg * c;
        precise float ic = ig * cc;
        float cn = fc + ic;
        precise float tpo = po * cn;
        precise float to = pre[1] + tpo;
        float og = RcAct(kf, fa, fb, RcClip(to, rp.clip));
        precise float hn = og * RcAct(kh, ha, hb, cn);
        RS.Store(cOff * 4, asuint(cn));
        RS.Store(outOff * 4, asuint(hn));
    } else if (phase == 1) {
        float z = RcAct(kf, fa, fb, RcClip(pre[0], rp.clip));
        float r = RcAct(kf, fa, fb, RcClip(pre[1], rp.clip));
        precise float rh = r * hprev;
        RS.Store(zOff * 4, asuint(z));
        RS.Store(rhOff * 4, asuint(rh));
    } else {
        float z, cand;
        if (phase == 2) {
            z = asfloat(RS.Load(zOff * 4));
            cand = pre[0];
        } else {
            // linear_before_reset: h~ = g(xw_h + r * (rec_h + Rb_h) + Wb_h)
            z = RcAct(kf, fa, fb, RcClip(pre[0], rp.clip));
            float r = RcAct(kf, fa, fb, RcClip(pre[1], rp.clip));
            float xh = asfloat(RX.Load((xw + 2 * hid + un) * 4));
            float wbh = 0.0f, rbh = 0.0f;
            if (hasB) {
                wbh = LoadF(RB, ty, bb + 2 * hid + un);
                rbh = LoadF(RB, ty, bb + cg * hid + 2 * hid + un);
            }
            precise float q1 = rec[2] + rbh;
            precise float q2 = r * q1;
            precise float q3 = xh + q2;
            cand = q3 + wbh;
        }
        float hc = RcAct(kg, ga, gb, RcClip(cand, rp.clip));
        precise float t1 = 1.0f - z;
        precise float t2 = t1 * hc;
        precise float t3 = z * hprev;
        float hn = t2 + t3;
        RS.Store(outOff * 4, asuint(hn));
    }
}
