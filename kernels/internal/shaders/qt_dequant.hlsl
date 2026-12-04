#include "common.hlsli"

// DequantizeLinear: y = float(x - zero) * scale; the subtraction wraps in 32 bits and the product is one float32
// multiply, so float32 output is bit-exact and Half output rounds that value to nearest even. Per tensor or per axis.
struct DqParams {
    uint n; uint xt; uint ot; uint gridX;
    uint inner; uint axisLen; uint perAxis; uint hasZero;
    uint xoff; uint ooff; uint soff; uint zoff;
};
[[vk::push_constant]] DqParams dq;
[[vk::binding(0, 0)]] RWByteAddressBuffer DX;
[[vk::binding(1, 0)]] RWByteAddressBuffer DS;
[[vk::binding(2, 0)]] RWByteAddressBuffer DZ;
[[vk::binding(3, 0)]] RWByteAddressBuffer DO;

int LoadQ(RWByteAddressBuffer b, uint t, uint i) {
    if (t == T_I32) return int(b.Load(i * 4));
    uint v = LoadBits(b, 1, i);
    if (t == T_I8) return int(v << 24) >> 24;
    return int(v);
}

uint OneDq(uint e) {
    uint a = dq.perAxis != 0 ? (e / dq.inner) % dq.axisLen : 0;
    int z = dq.hasZero != 0 ? LoadQ(DZ, dq.xt, dq.zoff + a) : 0;
    int x = LoadQ(DX, dq.xt, dq.xoff + e);
    float s = asfloat(DS.Load((dq.soff + a) * 4));
    precise float r = float(x - z) * s;
    return FloatToBits(dq.ot, r);
}

[shader("compute")][numthreads(256, 1, 1)]
void QtDequant(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, dq.gridX);
    uint sz = TSize(dq.ot);
    uint lanes = 4 / sz;
    uint w = flat + dq.ooff / lanes;
    if (w * lanes >= dq.ooff + dq.n) return;
    uint word = lanes > 1 ? DO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(dq.ooff);
        if (e < 0 || e >= int(dq.n)) continue;
        uint bits = OneDq(uint(e));
        word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
    }
    DO.Store(w * 4, word);
}
