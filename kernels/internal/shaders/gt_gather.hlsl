#include "gt_common.hlsli"

// Gather, GatherElements and GatherND in one kernel. An invalid index gives zero and its position goes to the status.
// mode 0 (Gather):    u = {outer, axisLen, inner, count}
// mode 1 (Elements):  u = {rank, axis, axisLen, axisStride, dims[6] (index shape), strides[6] (data strides)}
// mode 2 (ND):        u = {k, perBatch, slice, batchStride, dims[6] (data dims of the k indexed axes), strides[6]}
struct GatherParams {
    uint mode; uint n; uint sz; uint isz;
    uint doff; uint ioff; uint ooff; uint gridX;
    uint opcode; uint pad0;
    uint u[16];
};
[[vk::push_constant]] GatherParams gp;
[[vk::binding(0, 0)]] RWByteAddressBuffer GD;
[[vk::binding(1, 0)]] RWByteAddressBuffer GI;
[[vk::binding(2, 0)]] RWByteAddressBuffer GO;
[[vk::binding(3, 0)]] RWByteAddressBuffer GS;

void Bad(uint pos) {
    if (gp.opcode != 0) {
        uint o;
        GS.InterlockedMin(0, pos, o);
    }
}

// The data element output element e copies; false when its index is invalid.
bool Source(uint e, out uint src) {
    src = 0;
    if (gp.mode == 0) {
        uint axisLen = gp.u[1];
        uint inner = gp.u[2];
        uint count = gp.u[3];
        uint i = e % inner;
        uint r = e / inner;
        uint j = r % count;
        uint o = r / count;
        int v;
        uint jj;
        if (!LoadIndex(GI, gp.isz, gp.ioff + j, v) || !NormIndex(v, axisLen, jj)) {
            Bad(j);
            return false;
        }
        src = gp.doff + (o * axisLen + jj) * inner + i;
        return true;
    }
    if (gp.mode == 1) {
        uint rank = gp.u[0];
        uint axis = gp.u[1];
        uint rem = e;
        uint base = gp.doff;
        [unroll] for (int d = 5; d >= 0; d--) {
            if (uint(d) < rank) {
                uint dm = gp.u[4 + d];
                uint c = rem % dm;
                rem /= dm;
                if (uint(d) != axis) base += c * gp.u[10 + d];
            }
        }
        int v;
        uint jj;
        if (!LoadIndex(GI, gp.isz, gp.ioff + e, v) || !NormIndex(v, gp.u[2], jj)) {
            Bad(e);
            return false;
        }
        src = base + jj * gp.u[3];
        return true;
    }
    uint k = gp.u[0];
    uint slice = gp.u[2];
    uint t = e / slice;
    uint s = e % slice;
    uint base = gp.doff + (t / gp.u[1]) * gp.u[3] + s;
    [unroll] for (uint j = 0; j < 6; j++) {
        if (j < k) {
            int v;
            uint jj;
            if (!LoadIndex(GI, gp.isz, gp.ioff + t * k + j, v) || !NormIndex(v, gp.u[4 + j], jj)) {
                Bad(t * k + j);
                return false;
            }
            base += jj * gp.u[10 + j];
        }
    }
    src = base;
    return true;
}

[shader("compute")][numthreads(256, 1, 1)]
void GtGather(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, gp.gridX);
    if (flat == 0 && gp.opcode != 0) GS.Store(4, gp.opcode);
    if (gp.sz == 8) {
        if (flat >= gp.n) return;
        uint src;
        I64 v = MakeI64(0, 0);
        if (Source(flat, src)) v = Load64(GD, src);
        Store64(GO, gp.ooff + flat, v);
        return;
    }
    uint lanes = 4 / gp.sz;
    uint w = flat + gp.ooff / lanes;
    if (w * lanes >= gp.ooff + gp.n) return;
    uint word = lanes > 1 ? GO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(gp.ooff);
        if (e < 0 || e >= int(gp.n)) continue;
        uint src;
        uint bits = 0;
        if (Source(uint(e), src)) bits = LoadBits(GD, gp.sz, src);
        word = lanes > 1 ? PutLane(word, gp.sz, l, bits) : bits;
    }
    GO.Store(w * 4, word);
}
