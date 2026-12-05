#include "common.hlsli"

// Convolution as an implicit GEMM on Metal's simdgroup matrices, float16 NCHW (products exact, sums in float32, one rounding on store). The output is a matrix of pixels (batch x
// height x width) by the output channels of one group; k runs over (input channel of the group, kernel row, kernel
// column), the order the direct kernel visits them. One 64 x 64 tile per workgroup of four 32-wide subgroups, each owning
// a 32 x 32 quarter as four 16 x 16 accumulators and walking k in steps of 16; the input window is gathered while the
// tile is staged, so no column matrix exists. The sums run in the hardware's order and a run depends on the shapes
// and the device only. The tiles are small (13.6 KB) because Metal's shader validation counts workgroup memory twice
// against its 32 KB limit. The epilogue is sum, bias, residual, activation, each step rounded to float32.
struct ConvCoopParams {
    uint m; uint k; uint tilesM; uint tilesN;
    uint cin; uint h; uint w; uint cout;
    uint kh; uint kw; uint sh; uint sw;
    uint dh; uint dw; uint pt; uint pl;
    uint groups; uint oh; uint ow; uint batch;
    uint xoff; uint woff; uint boff; uint roff; uint ooff;
    uint act; float p0; float p1; uint flags; uint gridX;
};
[[vk::push_constant]] ConvCoopParams cp;
[[vk::binding(0, 0)]] RWByteAddressBuffer CX;
[[vk::binding(1, 0)]] RWByteAddressBuffer CW;
[[vk::binding(2, 0)]] RWByteAddressBuffer CB;
[[vk::binding(3, 0)]] RWByteAddressBuffer CR;
[[vk::binding(4, 0)]] RWByteAddressBuffer CO;

#define AS_LD 20
#define BS_LD 68

groupshared float16_t As[64 * AS_LD];
groupshared float16_t Bs[16 * BS_LD];
groupshared float Cs[4 * 16 * 16];

typedef CooperativeMatrix<float16_t, 16, 16, MatrixUse::A> MatA;
typedef CooperativeMatrix<float16_t, 16, 16, MatrixUse::B> MatB;
typedef CooperativeMatrix<float, 16, 16, MatrixUse::Accumulator> MatC;

void ConvStore(uint grp, uint mg, uint pix, uint co, float acc) {
    uint hw = cp.oh * cp.ow;
    uint n = pix / hw;
    uint rem = pix % hw;
    uint ch = grp * mg + co;
    uint e = (n * cp.cout + ch) * hw + rem;
    precise float y = acc;
    if ((cp.flags & 1u) != 0) y = y + LoadF(CB, T_F16, cp.boff + ch);
    if ((cp.flags & 2u) != 0) y = y + LoadF(CR, T_F16, cp.roff + e);
    y = ApplyUnary(cp.act, y, cp.p0, cp.p1);
    // Neighbouring outputs may belong to other threads: replace one 16-bit lane of the word in place.
    uint bits = FloatToBits(T_F16, y);
    uint sh = ((cp.ooff + e) & 1u) * 16u;
    uint wd = ((cp.ooff + e) >> 1) * 4u;
    uint old;
    CO.InterlockedAnd(wd, ~(0xFFFFu << sh), old);
    CO.InterlockedOr(wd, (bits & 0xFFFFu) << sh, old);
}

#define CONV_EPILOGUE(ACC, QR, QC) \
    ACC.Store(Cs, sg * 256, 16, MatrixLayout::RowMajor); \
    GroupMemoryBarrierWithGroupSync(); \
    [unroll] for (uint i = 0; i < 8; i++) { \
        uint idx = t + i * 128; \
        uint q = idx / 256, e = idx % 256; \
        uint rl = e % 16, cl = e / 16; \
        uint pix = mt * 64 + (q / 2) * 32 + (QR) * 16 + rl; \
        uint co = nt * 64 + (q % 2) * 32 + (QC) * 16 + cl; \
        if (pix < cp.m && co < mg) ConvStore(grp, mg, pix, co, Cs[q * 256 + rl * 16 + cl]); \
    } \
    GroupMemoryBarrierWithGroupSync();

void ConvCoopMain(uint3 gid, uint t) {
    uint g = gid.y * cp.gridX + gid.x;
    uint per = cp.tilesM * cp.tilesN;
    uint grp = g / per;
    uint r = g % per;
    uint mt = r / cp.tilesN;
    uint nt = r % cp.tilesN;
    // Whole workgroups leave together, so the barriers below stay uniform.
    if (grp >= cp.groups) return;
    uint sg = t / 32;
    uint sy = sg / 2, sx = sg % 2;
    uint cg = cp.cin / cp.groups;
    uint mg = cp.cout / cp.groups;
    uint khw = cp.kh * cp.kw;
    uint hw = cp.oh * cp.ow;

    MatC acc00 = MatC::Zero();
    MatC acc01 = MatC::Zero();
    MatC acc10 = MatC::Zero();
    MatC acc11 = MatC::Zero();

    for (uint k0 = 0; k0 < cp.k; k0 += 16) {
        [unroll] for (uint i = 0; i < 8; i++) {
            uint idx = t + i * 128;
            uint row = idx % 64, kk = idx / 64;
            uint pix = mt * 64 + row, k = k0 + kk;
            float16_t av = (float16_t)0;
            if (pix < cp.m && k < cp.k) {
                uint n = pix / hw;
                uint rem = pix % hw;
                uint oy = rem / cp.ow, ox = rem % cp.ow;
                uint ci = k / khw;
                uint kr = k % khw;
                uint ky = kr / cp.kw, kx = kr % cp.kw;
                int iy = int(oy * cp.sh + ky * cp.dh) - int(cp.pt);
                int ix = int(ox * cp.sw + kx * cp.dw) - int(cp.pl);
                if (iy >= 0 && iy < int(cp.h) && ix >= 0 && ix < int(cp.w))
                    av = (float16_t)LoadF(CX, T_F16, cp.xoff + ((n * cp.cin + grp * cg + ci) * cp.h + uint(iy)) * cp.w + uint(ix));
            }
            As[row * AS_LD + kk] = av;
            uint kb = idx % 16, col = idx / 16;
            uint co = nt * 64 + col, kg = k0 + kb;
            float16_t bv = (float16_t)0;
            if (co < mg && kg < cp.k) bv = (float16_t)LoadF(CW, T_F16, cp.woff + (grp * mg + co) * cp.k + kg);
            Bs[kb * BS_LD + col] = bv;
        }
        GroupMemoryBarrierWithGroupSync();
        MatA a0, a1;
        MatB b0, b1;
        a0.Load(As, (sy * 32) * AS_LD, AS_LD, MatrixLayout::RowMajor);
        a1.Load(As, (sy * 32 + 16) * AS_LD, AS_LD, MatrixLayout::RowMajor);
        b0.Load(Bs, sx * 32, BS_LD, MatrixLayout::RowMajor);
        b1.Load(Bs, sx * 32 + 16, BS_LD, MatrixLayout::RowMajor);
        acc00 = MatC::MulAdd(a0, b0, acc00);
        acc01 = MatC::MulAdd(a0, b1, acc01);
        acc10 = MatC::MulAdd(a1, b0, acc10);
        acc11 = MatC::MulAdd(a1, b1, acc11);
        GroupMemoryBarrierWithGroupSync();
    }

    CONV_EPILOGUE(acc00, 0, 0)
    CONV_EPILOGUE(acc01, 0, 1)
    CONV_EPILOGUE(acc10, 1, 0)
    CONV_EPILOGUE(acc11, 1, 1)
}

[shader("compute")][numthreads(128, 1, 1)]
void ConvCoopF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { ConvCoopMain(gid, tid.x); }
