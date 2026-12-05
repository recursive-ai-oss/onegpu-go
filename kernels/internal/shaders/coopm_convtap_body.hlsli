// Convolution as an implicit GEMM on Metal's simdgroup matrices for float32 and float16 NCHW tensors. The output is a
// matrix of pixels (batch x height x width) by the output channels of one group; k is numbered in chunks of 16 input
// channels and, inside a chunk, over the taps of the window, so one k step is one tap of 16 channels: its row, column
// and padding test are the same for every element a thread stages, the 16 channels' addresses differ by one input plane,
// and a thread's share of a step is one test and eight independent loads from the input and eight from the weights.
// One 64 x 64 tile per workgroup of four 32-wide subgroups, each owning a 32 x 32 quarter as four 16 x 16 accumulators
// of float32. The next step is read into registers before the current one is multiplied, so loads overlap the matrix
// products. Half operands are multiplied as half (exact products) and summed in float32; the result is rounded once.
// The tiles are small (13.6 KB for float32) because Metal's shader validation counts workgroup memory twice against its
// 32 KB limit. The epilogue is sum, bias, residual, activation, each step rounded to float32 (then to half on store).
// The sums run in the hardware's order, which depends on the shapes and the device only, so Fast and Deterministic
// calls agree bit for bit. The including file defines ET (float or float16_t), TYC (T_F32 or T_F16) and CONV_HALF (0 or 1).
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
[[vk::binding(0, 0)]] RWStructuredBuffer<ET> CX;
[[vk::binding(1, 0)]] RWStructuredBuffer<ET> CW;
[[vk::binding(2, 0)]] RWByteAddressBuffer CB;
[[vk::binding(3, 0)]] RWByteAddressBuffer CR;
[[vk::binding(4, 0)]] RWByteAddressBuffer CO;

#define AS_LD 20
#define BS_LD 68

groupshared ET As[64 * AS_LD];
groupshared ET Bs[16 * BS_LD];
groupshared float Cs[4 * 16 * 16];

typedef CooperativeMatrix<ET, 16, 16, MatrixUse::A> MatA;
typedef CooperativeMatrix<ET, 16, 16, MatrixUse::B> MatB;
typedef CooperativeMatrix<float, 16, 16, MatrixUse::Accumulator> MatC;

// Replaces one 16-bit lane of a word in place (neighbouring outputs may belong to other threads).
void ConvPutHalf(uint idx, float v) {
    uint bits = FloatToBits(TYC, v);
    uint sh = (idx & 1u) * 16u;
    uint wd = (idx >> 1) * 4u;
    uint old;
    CO.InterlockedAnd(wd, ~(0xFFFFu << sh), old);
    CO.InterlockedOr(wd, (bits & 0xFFFFu) << sh, old);
}

void ConvStore(uint grp, uint mg, uint pix, uint co, float acc) {
    uint hw = cp.oh * cp.ow;
    uint n = pix / hw;
    uint rem = pix % hw;
    uint ch = grp * mg + co;
    uint e = (n * cp.cout + ch) * hw + rem;
    precise float y = acc;
    if ((cp.flags & 1u) != 0) y = y + LoadF(CB, TYC, cp.boff + ch);
    if ((cp.flags & 2u) != 0) y = y + LoadF(CR, TYC, cp.roff + e);
    y = ApplyUnary(cp.act, y, cp.p0, cp.p1);
#if !CONV_HALF
    CO.Store((cp.ooff + e) * 4, asuint(y));
#else
    ConvPutHalf(cp.ooff + e, y);
#endif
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
    uint inPlane = cp.h * cp.w;
    uint chunks = (cg + 15) / 16;
    uint steps = chunks * khw;

    // This thread stages pixel `row` of the tile and eight consecutive channels of each step (A), and output channel
    // `col` and the same eight channels (B).
    uint row = t % 64, kk0 = (t / 64) * 8;
    uint pix = mt * 64 + row;
    bool pixOk = pix < cp.m;
    uint n = pixOk ? pix / hw : 0;
    uint rem = pixOk ? pix % hw : 0;
    int oyb = int((rem / cp.ow) * cp.sh) - int(cp.pt);
    int oxb = int((rem % cp.ow) * cp.sw) - int(cp.pl);
    uint co = nt * 64 + row;
    bool coOk = co < mg;
    uint xbase = cp.xoff + (n * cp.cin + grp * cg) * inPlane;
    uint wbase = cp.woff + (grp * mg + co) * (cg * khw);

    MatC acc00 = MatC::Zero();
    MatC acc01 = MatC::Zero();
    MatC acc10 = MatC::Zero();
    MatC acc11 = MatC::Zero();

    ET av[8];
    ET bv[8];
    uint chunk = 0, tap = 0, ky = 0, kx = 0;
    // Reads step (chunk, tap) into av and bv; zero outside the image, past the channels and past the pixels.
#define CONV_FETCH() { \
        int iy = oyb + int(ky * cp.dh), ix = oxb + int(kx * cp.dw); \
        bool inside = pixOk && iy >= 0 && iy < int(cp.h) && ix >= 0 && ix < int(cp.w); \
        uint xo = xbase + uint(iy) * cp.w + uint(ix); \
        [unroll] for (uint j = 0; j < 8; j++) { \
            uint ci = chunk * 16 + kk0 + j; \
            ET xv = (ET)0; \
            if (inside && ci < cg) xv = CX[xo + ci * inPlane]; \
            av[j] = xv; \
            ET wv = (ET)0; \
            if (coOk && ci < cg) wv = CW[wbase + ci * khw + tap]; \
            bv[j] = wv; \
        } \
    }
#define CONV_PUT() { \
        [unroll] for (uint j = 0; j < 8; j++) { \
            As[row * AS_LD + kk0 + j] = av[j]; \
            Bs[(kk0 + j) * BS_LD + row] = bv[j]; \
        } \
    }
#define CONV_NEXT() { \
        tap++; kx++; \
        if (kx == cp.kw) { kx = 0; ky++; } \
        if (tap == khw) { tap = 0; kx = 0; ky = 0; chunk++; } \
    }

    if (steps > 0) {
        CONV_FETCH();
        CONV_PUT();
        CONV_NEXT();
        GroupMemoryBarrierWithGroupSync();
    }
    for (uint s = 0; s < steps; s++) {
        bool more = s + 1 < steps;
        if (more) { CONV_FETCH(); CONV_NEXT(); }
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
        if (more) { CONV_PUT(); GroupMemoryBarrierWithGroupSync(); }
    }

    CONV_EPILOGUE(acc00, 0, 0)
    CONV_EPILOGUE(acc01, 0, 1)
    CONV_EPILOGUE(acc10, 1, 0)
    CONV_EPILOGUE(acc11, 1, 1)
}

[shader("compute")][numthreads(128, 1, 1)]
void ConvTap(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { ConvCoopMain(gid, tid.x); }
