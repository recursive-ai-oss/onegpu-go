#include "sc_common.hlsli"

// ScatterElements: out[... idx ...] = combine(out[... idx ...], updates[...]) in the row-major order of the updates.
// mode 0: one thread per line (the updates that share their coordinates off the axis), which walks the line in order;
//         lines never share a target, so the order of every element's updates is the updates' own.
// mode 1: one thread per update, for callers whose indices never repeat.
// An update with an invalid index is skipped and its position goes to the status.
struct ScatterParams {
    uint mode; uint n; uint t; uint red;
    uint isz; uint ioff; uint uoff; uint ooff;
    uint gridX; uint opcode; uint rank; uint axis;
    uint axisLen;
    uint dims[6]; uint dst[6]; uint ist[6];
};
[[vk::push_constant]] ScatterParams sp;
[[vk::binding(0, 0)]] RWByteAddressBuffer SO;
[[vk::binding(1, 0)]] RWByteAddressBuffer SI;
[[vk::binding(2, 0)]] RWByteAddressBuffer SU;
[[vk::binding(3, 0)]] RWByteAddressBuffer SS;

void One(uint pos, uint dbase) {
    int v;
    uint tj;
    if (!LoadIndex(SI, sp.isz, sp.ioff + pos, v) || !NormIndex(v, sp.axisLen, tj)) {
        if (sp.opcode != 0) {
            uint o;
            SS.InterlockedMin(0, pos, o);
        }
        return;
    }
    ApplyUpdate(SO, SU, sp.t, sp.red, sp.ooff + dbase + tj * sp.dst[sp.axis], sp.uoff + pos);
}

[shader("compute")][numthreads(256, 1, 1)]
void ScElements(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, sp.gridX);
    if (flat == 0 && sp.opcode != 0) SS.Store(4, sp.opcode);
    if (flat >= sp.n) return;
    uint rem = flat;
    uint dbase = 0;
    uint ibase = 0;
    [unroll] for (int d = 5; d >= 0; d--) {
        if (uint(d) < sp.rank && (sp.mode == 1 || uint(d) != sp.axis)) {
            uint dm = sp.dims[d];
            uint c = rem % dm;
            rem /= dm;
            if (uint(d) != sp.axis) {
                dbase += c * sp.dst[d];
                ibase += c * sp.ist[d];
            }
        }
    }
    if (sp.mode == 1) {
        One(flat, dbase);
        return;
    }
    uint cnt = sp.dims[sp.axis];
    uint step = sp.ist[sp.axis];
    for (uint j = 0; j < cnt; j++) One(ibase + j * step, dbase);
}
