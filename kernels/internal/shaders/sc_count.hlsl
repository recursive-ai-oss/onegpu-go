#include "common.hlsli"

// Stable radix sort of (key, perm) pairs, 8 bits per pass. Every block of 256 consecutive pairs counts its digits.
// table[block * 256 + digit] = how many pairs of the block have the digit.
struct SortParams { uint n; uint shift; uint nb; uint gridX; uint mask; };
[[vk::push_constant]] SortParams sp;
[[vk::binding(0, 0)]] RWByteAddressBuffer CK;
[[vk::binding(1, 0)]] RWByteAddressBuffer CT;

groupshared uint hc[256];

[shader("compute")][numthreads(256, 1, 1)]
void ScCount(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, sp.gridX);
    uint lane = tid.x;
    hc[lane] = 0;
    GroupMemoryBarrierWithGroupSync();
    if (flat < sp.n) {
        uint o;
        InterlockedAdd(hc[(CK.Load(flat * 4) >> sp.shift) & sp.mask], 1u, o);
    }
    GroupMemoryBarrierWithGroupSync();
    uint block = flat >> 8;
    if (block < sp.nb) CT.Store((block * 256 + lane) * 4, hc[lane]);
}
