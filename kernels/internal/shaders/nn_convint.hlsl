#include "common.hlsli"

// ConvInteger: y = sum (x - xZero) * (w - wZero[m]) in wrapping 32-bit integers, one output per thread. x and w are
// uint8 or int8 in any mix; a padded position is the real value zero, the zero point of x, and adds nothing.
struct CiParams {
    uint n; uint xt; uint wt; uint gridX;
    uint cin; uint h; uint w; uint cout;
    uint kh; uint kw; uint sh; uint sw;
    uint dh; uint dw; uint pt; uint pl;
    uint groups; uint oh; uint ow; uint flags; // bit0 x zero point, bit1 w zero point, bit2 w zero point per channel
    uint xoff; uint woff; uint ooff; uint xzoff; uint wzoff;
};
[[vk::push_constant]] CiParams ip;
[[vk::binding(0, 0)]] RWByteAddressBuffer IX;
[[vk::binding(1, 0)]] RWByteAddressBuffer IW;
[[vk::binding(2, 0)]] RWByteAddressBuffer IO;
[[vk::binding(3, 0)]] RWByteAddressBuffer IXZ;
[[vk::binding(4, 0)]] RWByteAddressBuffer IWZ;

int LoadI8U8(RWByteAddressBuffer b, uint t, uint i) {
    uint v = LoadBits(b, 1, i);
    if (t == T_I8) return int(v << 24) >> 24;
    return int(v);
}

[shader("compute")][numthreads(256, 1, 1)]
void CiDirect(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint e = FlatThread(gid, tid, ip.gridX);
    if (e >= ip.n) return;
    uint ox = e % ip.ow;
    uint r = e / ip.ow;
    uint oy = r % ip.oh;
    r /= ip.oh;
    uint m = r % ip.cout;
    uint b = r / ip.cout;
    int xz = (ip.flags & 1u) != 0 ? LoadI8U8(IXZ, ip.xt, ip.xzoff) : 0;
    int wz = 0;
    if ((ip.flags & 2u) != 0) wz = LoadI8U8(IWZ, ip.wt, (ip.flags & 4u) != 0 ? ip.wzoff + m : ip.wzoff);
    uint cg = ip.cin / ip.groups;
    uint mg = ip.cout / ip.groups;
    uint g = m / mg;
    int sum = 0;
    for (uint c = 0; c < cg; c++) {
        uint xplane = ip.xoff + (b * ip.cin + g * cg + c) * ip.h * ip.w;
        uint wplane = ip.woff + (m * cg + c) * ip.kh * ip.kw;
        for (uint ky = 0; ky < ip.kh; ky++) {
            int iy = int(oy * ip.sh + ky * ip.dh) - int(ip.pt);
            if (iy < 0 || iy >= int(ip.h)) continue;
            for (uint kx = 0; kx < ip.kw; kx++) {
                int ix = int(ox * ip.sw + kx * ip.dw) - int(ip.pl);
                if (ix < 0 || ix >= int(ip.w)) continue;
                int xv = LoadI8U8(IX, ip.xt, xplane + uint(iy) * ip.w + uint(ix)) - xz;
                int wv = LoadI8U8(IW, ip.wt, wplane + ky * ip.kw + kx) - wz;
                sum += xv * wv;
            }
        }
    }
    IO.Store((ip.ooff + e) * 4, uint(sum));
}
