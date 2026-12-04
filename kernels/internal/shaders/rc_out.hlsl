#include "rc_common.hlsli"

// Y (all steps), Y_h and Y_c from the state buffer, one thread per output element, rounded to the element type. A
// 16-bit element is stored on its own lane of its word, so a neighbour keeps its half.
struct OutParams {
    uint flags;   // bit 0 has lengths, 1 layout 1, 2 bidirectional, 3 reverse, 8-9 element type
    uint seq; uint batch; uint hid; uint steps;
    uint lo; uint oo; uint so; uint gridX;
};
[[vk::push_constant]] OutParams op;
[[vk::binding(3, 0)]] RWByteAddressBuffer OL;
[[vk::binding(5, 0)]] RWByteAddressBuffer OS;
[[vk::binding(6, 0)]] RWByteAddressBuffer OO;

void Put(uint ty, uint idx, float v) {
    if (ty == T_F32) { OO.Store(idx * 4, asuint(v)); return; }
    uint bits = FloatToBits(ty, v);
    uint sh = (idx & 1u) * 16u;
    uint old;
    OO.InterlockedAnd((idx >> 1) * 4, ~(0xFFFFu << sh), old);
    OO.InterlockedOr((idx >> 1) * 4, (bits & 0xFFFFu) << sh, old);
}

uint RowLen(uint b) {
    if ((op.flags & 1u) != 0) return uint(clamp(asint(OL.Load((op.lo + b) * 4)), 0, int(op.seq)));
    return op.seq;
}

// Y: layout 0 [seq, dirs, batch, hidden], layout 1 [batch, seq, dirs, hidden].
[shader("compute")][numthreads(256, 1, 1)]
void RcOutY(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint i = (gid.y * op.gridX + gid.x) * 256 + tid.x;
    uint dirs = (op.flags & 4u) != 0 ? 2u : 1u;
    if (i >= op.seq * dirs * op.batch * op.hid) return;
    uint u = i % op.hid;
    uint r = i / op.hid;
    uint t, d, b;
    if ((op.flags & 2u) != 0) {
        d = r % dirs; r = r / dirs;
        t = r % op.seq; b = r / op.seq;
    } else {
        b = r % op.batch; r = r / op.batch;
        d = r % dirs; t = r / dirs;
    }
    uint len = RowLen(b);
    float v = 0.0f;
    if (t < len) {
        bool rev = (op.flags & 8u) != 0 || (dirs == 2 && d == 1);
        uint s = rev ? len - 1 - t : t;
        uint unit = dirs * op.batch * op.hid;
        v = asfloat(OS.Load((op.so + (5u + s) * unit + (d * op.batch + b) * op.hid + u) * 4));
    }
    Put((op.flags >> 8) & 3u, op.oo + i, v);
}

// Y_h (which 0) and Y_c (which 1): layout 0 [dirs, batch, hidden], layout 1 [batch, dirs, hidden]. A row of length 0 has
// zero final states, unless the layer has no steps at all.
[shader("compute")][numthreads(256, 1, 1)]
void RcOutS(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint i = (gid.y * op.gridX + gid.x) * 256 + tid.x;
    uint dirs = (op.flags & 4u) != 0 ? 2u : 1u;
    if (i >= dirs * op.batch * op.hid) return;
    uint which = (op.flags >> 12) & 1u;
    uint u = i % op.hid;
    uint r = i / op.hid;
    uint b, d;
    uint dst;
    if ((op.flags & 2u) != 0) {
        d = r % dirs; b = r / dirs;
        dst = (b * dirs + d) * op.hid + u;
    } else {
        b = r % op.batch; d = r / op.batch;
        dst = i;
    }
    uint unit = dirs * op.batch * op.hid;
    uint len = RowLen(b);
    float v = 0.0f;
    if (len > 0 || op.seq == 0) {
        uint src = which == 1 ? 1u : (op.steps == 0 ? 0u : 5u + op.steps - 1u);
        v = asfloat(OS.Load((op.so + src * unit + (d * op.batch + b) * op.hid + u) * 4));
    }
    Put((op.flags >> 8) & 3u, op.oo + dst, v);
}
