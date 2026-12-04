#include "common.hlsli"

// QuantizeLinear: y = saturate(round_half_even(x / scale) + zero), the division correctly rounded in float32, the zero
// point added in float32, the result clamped to the output type, NaN going to the lowest value. Per tensor or per axis.
struct QParams {
    uint n; uint xt; uint ot; uint gridX;
    uint inner; uint axisLen; uint perAxis; uint hasZero;
    uint xoff; uint ooff; uint soff; uint zoff;
};
[[vk::push_constant]] QParams qp;
[[vk::binding(0, 0)]] RWByteAddressBuffer QX;
[[vk::binding(1, 0)]] RWByteAddressBuffer QS;
[[vk::binding(2, 0)]] RWByteAddressBuffer QZ;
[[vk::binding(3, 0)]] RWByteAddressBuffer QO;

uint OneQ(uint e) {
    uint a = qp.perAxis != 0 ? (e / qp.inner) % qp.axisLen : 0;
    float z = 0.0f;
    if (qp.hasZero != 0) {
        uint zv = LoadBits(QZ, 1, qp.zoff + a);
        z = qp.ot == T_I8 ? float(int(zv << 24) >> 24) : float(zv);
    }
    float x = LoadF(QX, qp.xt, qp.xoff + e);
    float s = asfloat(QS.Load((qp.soff + a) * 4));
    float lo = qp.ot == T_I8 ? -128.0f : 0.0f;
    float hi = qp.ot == T_I8 ? 127.0f : 255.0f;
    precise float q = x / s;
    precise float r = round(q);
    precise float t = r + z;
    if (IsNaNBits(asuint(t))) return qp.ot == T_I8 ? 0x80u : 0u;
    t = min(max(t, lo), hi);
    return uint(int(t)) & 0xFFu;
}

[shader("compute")][numthreads(256, 1, 1)]
void QtQuant(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, qp.gridX);
    uint w = flat + qp.ooff / 4;
    if (w * 4 >= qp.ooff + qp.n) return;
    uint word = QO.Load(w * 4);
    for (uint l = 0; l < 4; l++) {
        int e = int(w * 4 + l) - int(qp.ooff);
        if (e < 0 || e >= int(qp.n)) continue;
        word = PutLane(word, 1, l, OneQ(uint(e)));
    }
    QO.Store(w * 4, word);
}
