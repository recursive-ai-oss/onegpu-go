#include "common.hlsli"

// MatMulInteger: sum over k of (A - zeroA) * (B - zeroB) for uint8 and int8 operands in any mix, int32 sums that wrap,
// plus an optional int32 bias. The result is stored as int32 (kind 0) or as float32 (kind 1: float(sum) * scale + bias,
// each step rounded). The same 64 x 64 x 16 tile as the float kernel. A zero point is one value or one per row of A
// (per column of B); a scale one value or one per column.
struct Int8Params {
    uint signedA; uint signedB; uint m; uint n;
    uint k; uint batch; uint tb; uint lda;
    uint ldb; uint oa; uint ob; uint oc;
    uint sa; uint sb; uint zpaMode; uint zpaOff;
    uint zpbMode; uint zpbOff; uint biasHas; uint biasOff;
    uint kind; uint scaleVec; uint scaleOff; uint fbiasHas;
    uint fbiasOff; uint gridX; uint tilesM; uint tilesN;
};
[[vk::push_constant]] Int8Params ip;
[[vk::binding(0, 0)]] RWByteAddressBuffer IA;
[[vk::binding(1, 0)]] RWByteAddressBuffer IB;
[[vk::binding(2, 0)]] RWByteAddressBuffer IC;
[[vk::binding(3, 0)]] RWByteAddressBuffer IZA;
[[vk::binding(4, 0)]] RWByteAddressBuffer IZB;
[[vk::binding(5, 0)]] RWByteAddressBuffer IBI;
[[vk::binding(6, 0)]] RWByteAddressBuffer ISC;
[[vk::binding(7, 0)]] RWByteAddressBuffer IFB;

groupshared int As[64 * 16];
groupshared int Bs[16 * 64];

int Byte(uint bits, uint isSigned) { return isSigned != 0 ? int(bits << 24) >> 24 : int(bits); }

[shader("compute")][numthreads(256, 1, 1)]
void I8Tile(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * ip.gridX + gid.x;
    uint per = ip.tilesM * ip.tilesN;
    uint b = g / per;
    uint r = g % per;
    uint mt = r / ip.tilesN;
    uint nt = r % ip.tilesN;
    if (b >= ip.batch) return;
    uint t = tid.x;
    uint tx = t % 16, ty = t / 16;
    uint abase = ip.oa + b * ip.sa, bbase = ip.ob + b * ip.sb;
    int zas = 0, zbs = 0;
    if (ip.zpaMode == 1) zas = Byte(LoadBits(IZA, 1, ip.zpaOff), ip.signedA);
    if (ip.zpbMode == 1) zbs = Byte(LoadBits(IZB, 1, ip.zpbOff), ip.signedB);

    uint acc[16];
    [unroll] for (uint z = 0; z < 16; z++) acc[z] = 0;

    for (uint k0 = 0; k0 < ip.k; k0 += 16) {
        [unroll] for (uint i = 0; i < 4; i++) {
            uint idx = t + i * 256;
            uint row = idx / 16, kk = idx % 16;
            uint gm = mt * 64 + row, gk = k0 + kk;
            int v = 0;
            if (gm < ip.m && gk < ip.k) {
                int za = ip.zpaMode == 2 ? Byte(LoadBits(IZA, 1, ip.zpaOff + gm), ip.signedA) : zas;
                v = Byte(LoadBits(IA, 1, abase + gm * ip.lda + gk), ip.signedA) - za;
            }
            As[row * 16 + kk] = v;
            uint kb = idx / 64, col = idx % 64;
            uint gk2 = k0 + kb, gn = nt * 64 + col;
            int w = 0;
            if (gk2 < ip.k && gn < ip.n) {
                int zb = ip.zpbMode == 2 ? Byte(LoadBits(IZB, 1, ip.zpbOff + gn), ip.signedB) : zbs;
                w = Byte(LoadBits(IB, 1, bbase + (ip.tb != 0 ? gn * ip.ldb + gk2 : gk2 * ip.ldb + gn)), ip.signedB) - zb;
            }
            Bs[kb * 64 + col] = w;
        }
        GroupMemoryBarrierWithGroupSync();
        for (uint kk = 0; kk < 16; kk++) {
            int a0 = As[ty * 16 + kk], a1 = As[(ty + 16) * 16 + kk], a2 = As[(ty + 32) * 16 + kk], a3 = As[(ty + 48) * 16 + kk];
            int b0 = Bs[kk * 64 + tx], b1 = Bs[kk * 64 + tx + 16], b2 = Bs[kk * 64 + tx + 32], b3 = Bs[kk * 64 + tx + 48];
            acc[0] += uint(a0 * b0); acc[1] += uint(a0 * b1); acc[2] += uint(a0 * b2); acc[3] += uint(a0 * b3);
            acc[4] += uint(a1 * b0); acc[5] += uint(a1 * b1); acc[6] += uint(a1 * b2); acc[7] += uint(a1 * b3);
            acc[8] += uint(a2 * b0); acc[9] += uint(a2 * b1); acc[10] += uint(a2 * b2); acc[11] += uint(a2 * b3);
            acc[12] += uint(a3 * b0); acc[13] += uint(a3 * b1); acc[14] += uint(a3 * b2); acc[15] += uint(a3 * b3);
        }
        GroupMemoryBarrierWithGroupSync();
    }

    [unroll] for (uint i = 0; i < 4; i++) {
        [unroll] for (uint j = 0; j < 4; j++) {
            uint gm = mt * 64 + ty + 16 * i, gn = nt * 64 + tx + 16 * j;
            if (gm < ip.m && gn < ip.n) {
                uint s = acc[i * 4 + j];
                if (ip.biasHas != 0) s += IBI.Load((ip.biasOff + gn) * 4);
                uint ci = ip.oc + (b * ip.m + gm) * ip.n + gn;
                if (ip.kind == 0) {
                    IC.Store(ci * 4, s);
                } else {
                    precise float f = float(int(s));
                    float sc = asfloat(ISC.Load((ip.scaleOff + (ip.scaleVec != 0 ? gn : 0)) * 4));
                    precise float v = f * sc;
                    if (ip.fbiasHas != 0) {
                        precise float fb = asfloat(IFB.Load((ip.fbiasOff + gn) * 4));
                        v = v + fb;
                    }
                    IC.Store(ci * 4, asuint(v));
                }
            }
        }
    }
}
