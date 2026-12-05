// Vulkan implicit-GEMM convolution (portable, no matrix hardware): C[co][pixel] = sum over k = (channel, ky, kx) of
// W[co][k] * X[k, pixel], one image and one group per workgroup column. A workgroup owns a BM x BN tile (output channels
// by output pixels) with 256 invocations, every invocation a (BM/16) x (BN/16) register tile; k runs in steps of 16
// through two workgroup-memory tiles. The window's taps are decoded once per k step by sixteen invocations into a
// table, so the gather costs no integer division per element. Every output element is a float32 sum in increasing k
// by one invocation, so the bits do not depend on the tile shape or on scheduling. The epilogue is sum, bias, residual,
// activation, each step rounded to float32; Half outputs are written one 16-bit lane at a time with AND and OR, since
// neighbouring lanes may belong to other workgroups.
// With nsplit > 1 the sum over k is cut into nsplit ranges of kper taps: each workgroup sums one range and stores the
// float32 partial, for the reduction kernel to add in range order and finish; the ranges depend on the shape only.
// The including file defines BM and BN.
#define TM (BM / 16)
#define TN (BN / 16)

struct ConvVkParams {
    uint ty; uint mg; uint npix; uint k;
    uint tilesM; uint tilesP; uint groups; uint batch;
    uint cin; uint h; uint w; uint kh;
    uint kw; uint sh; uint sw; uint dh;
    uint dw; uint pt; uint pl; uint ow;
    uint xoff; uint woff; uint boff; uint roff;
    uint ooff; uint act; float p0; float p1;
    uint flags; uint gridX;
    uint kper; uint nsplit;
};
[[vk::push_constant]] ConvVkParams cv;
[[vk::binding(0, 0)]] RWByteAddressBuffer CX;
[[vk::binding(1, 0)]] RWByteAddressBuffer CW;
[[vk::binding(2, 0)]] RWByteAddressBuffer CB;
[[vk::binding(3, 0)]] RWByteAddressBuffer CR;
[[vk::binding(4, 0)]] RWByteAddressBuffer CO;

groupshared float As[BM * 16];
groupshared float Bs[16 * BN];
groupshared uint TabC[16];
groupshared int TabY[16];
groupshared int TabX[16];

// Table entry for tap k: the channel plane offset and the window offsets, or an invalid mark past the end.
void DecodeTap(uint slot, uint k, uint kend, uint cgBase) {
    if (k >= kend) {
        TabC[slot] = 0xFFFFFFFFu;
        TabY[slot] = 0;
        TabX[slot] = 0;
        return;
    }
    uint area = cv.kh * cv.kw;
    uint c = k / area;
    uint r = k - c * area;
    uint ky = r / cv.kw;
    uint kx = r - ky * cv.kw;
    TabC[slot] = (cgBase + c) * cv.h * cv.w;
    TabY[slot] = int(ky * cv.dh);
    TabX[slot] = int(kx * cv.dw);
}

[shader("compute")][numthreads(256, 1, 1)]
void ConvVk(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * cv.gridX + gid.x;
    uint per = cv.tilesM * cv.tilesP;
    uint ig = g / per;
    uint r = g - ig * per;
    uint split = ig % cv.nsplit;
    ig = ig / cv.nsplit;
    if (ig >= cv.batch * cv.groups) return;
    uint kbeg = split * cv.kper;
    uint kend = min(cv.k, kbeg + cv.kper);
    uint mt = r / cv.tilesP;
    uint pt = r - mt * cv.tilesP;
    uint b = ig / cv.groups;
    uint grp = ig - b * cv.groups;
    uint t = tid.x;
    uint tx = t % 16, ty = t / 16;
    uint cg = cv.cin / (cv.groups);
    uint cgBase = grp * cg;
    uint hw = cv.h * cv.w;

    // The pixel this invocation stages: fixed for the whole run (256 is a multiple of BN).
    uint col = t % BN;
    uint pix = pt * BN + col;
    bool pixOk = pix < cv.npix;
    uint oy = pixOk ? pix / cv.ow : 0;
    uint ox = pixOk ? pix - oy * cv.ow : 0;
    int iy0 = int(oy * cv.sh) - int(cv.pt);
    int ix0 = int(ox * cv.sw) - int(cv.pl);
    bool one = cv.kh == 1 && cv.kw == 1 && cv.sh == 1 && cv.sw == 1 && cv.pt == 0 && cv.pl == 0;

    float acc[TM * TN];
    [unroll] for (uint i = 0; i < TM * TN; i++) acc[i] = 0.0f;

    if (t < 16) DecodeTap(t, kbeg + t, kend, cgBase);
    GroupMemoryBarrierWithGroupSync();

    for (uint k0 = kbeg; k0 < kend; k0 += 16) {
        [unroll] for (uint i = 0; i < (BM * 16) / 256; i++) {
            uint idx = t + i * 256;
            uint row = idx / 16, kk = idx % 16;
            uint gm = mt * BM + row, gk = k0 + kk;
            float v = 0.0f;
            if (gm < cv.mg && gk < kend) v = LoadF(CW, cv.ty, cv.woff + (grp * cv.mg + gm) * cv.k + gk);
            As[row * 16 + kk] = v;
        }
        [unroll] for (uint i = 0; i < (16 * BN) / 256; i++) {
            uint kb = t / BN + i * (256 / BN);
            float v = 0.0f;
            uint pc = TabC[kb];
            if (pixOk && pc != 0xFFFFFFFFu) {
                if (one) {
                    v = LoadF(CX, cv.ty, cv.xoff + b * cv.cin * hw + pc + pix);
                } else {
                    int iy = iy0 + TabY[kb], ix = ix0 + TabX[kb];
                    if (iy >= 0 && iy < int(cv.h) && ix >= 0 && ix < int(cv.w))
                        v = LoadF(CX, cv.ty, cv.xoff + b * cv.cin * hw + pc + uint(iy) * cv.w + uint(ix));
                }
            }
            Bs[kb * BN + col] = v;
        }
        GroupMemoryBarrierWithGroupSync();
        if (t < 16) DecodeTap(t, k0 + 16 + t, kend, cgBase);
        for (uint kk = 0; kk < 16; kk++) {
            float av[TM], bv[TN];
            [unroll] for (uint i = 0; i < TM; i++) av[i] = As[(ty + 16 * i) * 16 + kk];
            [unroll] for (uint j = 0; j < TN; j++) bv[j] = Bs[kk * BN + tx + 16 * j];
            [unroll] for (uint i = 0; i < TM; i++)
                [unroll] for (uint j = 0; j < TN; j++) acc[i * TN + j] += av[i] * bv[j];
        }
        GroupMemoryBarrierWithGroupSync();
    }

    uint cout = cv.groups * cv.mg;
    [unroll] for (uint i = 0; i < TM; i++) {
        uint gm = mt * BM + ty + 16 * i;
        if (gm >= cv.mg) continue;
        uint ch = grp * cv.mg + gm;
        [unroll] for (uint j = 0; j < TN; j++) {
            uint gn = pt * BN + tx + 16 * j;
            if (gn >= cv.npix) continue;
            uint e = (b * cout + ch) * cv.npix + gn;
            if (cv.nsplit > 1) {
                CO.Store((split * cv.batch * cout * cv.npix + e) * 4, asuint(acc[i * TN + j]));
                continue;
            }
            precise float y = acc[i * TN + j];
            if ((cv.flags & 1u) != 0) y = y + LoadF(CB, cv.ty, cv.boff + ch);
            if ((cv.flags & 2u) != 0) y = y + LoadF(CR, cv.ty, cv.roff + e);
            y = ApplyUnary(cv.act, y, cv.p0, cv.p1);
            uint oi = cv.ooff + e;
            if (cv.ty == T_F32) {
                CO.Store(oi * 4, asuint(y));
            } else {
                uint sh = (oi & 1u) * 16;
                uint old;
                CO.InterlockedAnd((oi >> 1) * 4, ~(0xFFFFu << sh), old);
                CO.InterlockedOr((oi >> 1) * 4, (FloatToHalf(y) & 0xFFFFu) << sh, old);
            }
        }
    }
}
