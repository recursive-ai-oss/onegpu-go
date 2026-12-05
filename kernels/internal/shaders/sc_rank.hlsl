#include "common.hlsli"

// Moves every pair to its place for this digit: digits smaller than its own, then the same digit in earlier blocks,
// then the same digit earlier in its own block, so equal digits keep their order (a stable sort).
struct SortParams { uint n; uint shift; uint nb; uint gridX; uint mask; };
[[vk::push_constant]] SortParams sp;
[[vk::binding(0, 0)]] RWByteAddressBuffer RI;
[[vk::binding(1, 0)]] RWByteAddressBuffer RT;
[[vk::binding(2, 0)]] RWByteAddressBuffer RO;

groupshared uint sd[256];

[shader("compute")][numthreads(256, 1, 1)]
void ScRank(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint flat = FlatThread(gid, tid, sp.gridX);
    uint lane = tid.x;
    uint key = 0;
    uint digit = 256;
    if (flat < sp.n) {
        key = RI.Load(flat * 4);
        digit = (key >> sp.shift) & sp.mask;
    }
    sd[lane] = digit;
    GroupMemoryBarrierWithGroupSync();
    if (flat < sp.n) {
        uint rank = 0;
        for (uint j = 0; j < lane; j++) rank += sd[j] == digit ? 1u : 0u;
        uint block = flat >> 8;
        uint dst = RT.Load((block * 256 + digit) * 4) + RT.Load((sp.nb * 256 + digit) * 4) + rank;
        RO.Store(dst * 4, key);
        RO.Store((sp.n + dst) * 4, RI.Load((sp.n + flat) * 4));
    }
}
