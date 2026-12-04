#include "common.hlsli"

// Strided copy: out[e] = x[xoff + sum(coord_d * stride_d)] for the output element e, with the output contiguous.
// Permutations, slices (negative steps too) and broadcasts are all this kernel with different strides. Elements are
// 1, 2, 4 or 8 bytes; sub-word elements are written a word at a time and the neighbours of the range are kept.

struct CopyParams {
    uint n; uint xoff; uint ooff; uint sz;
    uint gridX; uint pad0; uint pad1; uint pad2;
    uint dims[6]; int st[6];
};
[[vk::push_constant]] CopyParams cp;
[[vk::binding(0, 0)]] RWByteAddressBuffer CX;
[[vk::binding(2, 0)]] RWByteAddressBuffer CO;

uint SrcIndex(uint e) {
    uint r = e;
    int ix = int(cp.xoff);
    [unroll] for (int d = 5; d >= 0; d--) {
        uint dm = cp.dims[d];
        uint c = r % dm;
        r /= dm;
        ix += int(c) * cp.st[d];
    }
    return uint(ix);
}

[shader("compute")][numthreads(256, 1, 1)]
void MvCopy(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    if (cp.sz == 8) {
        uint e = FlatThread(gid, tid, cp.gridX);
        if (e >= cp.n) return;
        Store64(CO, cp.ooff + e, Load64(CX, SrcIndex(e)));
        return;
    }
    uint lanes = 4 / cp.sz;
    uint w = FlatThread(gid, tid, cp.gridX) + cp.ooff / lanes;
    if (w * lanes >= cp.ooff + cp.n) return;
    uint word = lanes > 1 ? CO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(cp.ooff);
        if (e < 0 || e >= int(cp.n)) continue;
        uint bits = LoadBits(CX, cp.sz, SrcIndex(uint(e)));
        word = lanes > 1 ? PutLane(word, cp.sz, l, bits) : bits;
    }
    CO.Store(w * 4, word);
}
