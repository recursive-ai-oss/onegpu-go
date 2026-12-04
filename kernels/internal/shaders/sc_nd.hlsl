#include "sc_common.hlsli"

// ScatterND: tuples of k indices address slices of the data. Updates apply in tuple order.
// mode 0: one thread per element of a slice, walking every tuple in order (a thread owns all updates to its elements).
// mode 1: one thread per update element, for callers whose tuples never repeat.
// A tuple with an invalid component is skipped; the position of its first invalid component goes to the status.
struct NdParams {
    uint mode; uint n; uint t; uint red;
    uint isz; uint ioff; uint uoff; uint ooff;
    uint gridX; uint opcode; uint k; uint tuples;
    uint slice; uint pad0;
    uint dims[6]; uint strides[6];
};
[[vk::push_constant]] NdParams np;
[[vk::binding(0, 0)]] RWByteAddressBuffer NO;
[[vk::binding(1, 0)]] RWByteAddressBuffer NI;
[[vk::binding(2, 0)]] RWByteAddressBuffer NU;
[[vk::binding(3, 0)]] RWByteAddressBuffer NS;

void Tuple(uint t, uint s) {
    uint base = 0;
    [unroll] for (uint j = 0; j < 6; j++) {
        if (j < np.k) {
            int v;
            uint jj;
            if (!LoadIndex(NI, np.isz, np.ioff + t * np.k + j, v) || !NormIndex(v, np.dims[j], jj)) {
                if (s == 0 && np.opcode != 0) {
                    uint o;
                    NS.InterlockedMin(0, t * np.k + j, o);
                }
                return;
            }
            base += jj * np.strides[j];
        }
    }
    ApplyUpdate(NO, NU, np.t, np.red, np.ooff + base + s, np.uoff + t * np.slice + s);
}

[shader("compute")][numthreads(256, 1, 1)]
void ScNd(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, np.gridX);
    if (flat == 0 && np.opcode != 0) NS.Store(4, np.opcode);
    if (flat >= np.n) return;
    if (np.mode == 1) {
        Tuple(flat / np.slice, flat % np.slice);
        return;
    }
    for (uint t = 0; t < np.tuples; t++) Tuple(t, flat);
}
