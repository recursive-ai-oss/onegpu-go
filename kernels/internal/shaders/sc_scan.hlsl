#include "common.hlsli"

// Turns the per-block digit counts (table[block * 256 + digit]) into the number of pairs with the same digit in earlier
// blocks, and stores in row nb the number of pairs with a smaller digit. The blocks are cut into 16 segments so that no
// thread chains more than nb / 16 values: ScanSums adds up each segment (workgroup = segment), ScanJoin turns the segment
// sums into running offsets, ScanApply writes the running sums inside each segment.
struct ScanParams { uint nb; uint p0; uint p1; uint p2; };
[[vk::push_constant]] ScanParams sp;
[[vk::binding(0, 0)]] RWByteAddressBuffer ST;

groupshared uint tot[256];

uint SegLen() { return (sp.nb + 15) / 16; }

// Row nb holds the digit bases; row nb + 1 + s the sum of segment s.
[shader("compute")][numthreads(256, 1, 1)]
void ScScanSums(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint d = tid.x, s = gid.x;
    uint lo = min(s * SegLen(), sp.nb), hi = min(lo + SegLen(), sp.nb);
    uint run = 0;
    uint b = lo;
    for (; b + 8 <= hi; b += 8) {
        uint c0 = ST.Load((b * 256 + d) * 4), c1 = ST.Load(((b + 1) * 256 + d) * 4), c2 = ST.Load(((b + 2) * 256 + d) * 4), c3 = ST.Load(((b + 3) * 256 + d) * 4);
        uint c4 = ST.Load(((b + 4) * 256 + d) * 4), c5 = ST.Load(((b + 5) * 256 + d) * 4), c6 = ST.Load(((b + 6) * 256 + d) * 4), c7 = ST.Load(((b + 7) * 256 + d) * 4);
        run += c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
    }
    for (; b < hi; b++) run += ST.Load((b * 256 + d) * 4);
    ST.Store(((sp.nb + 1 + s) * 256 + d) * 4, run);
}

[shader("compute")][numthreads(256, 1, 1)]
void ScScanJoin(uint3 tid : SV_GroupThreadID) {
    uint d = tid.x;
    uint run = 0;
    for (uint s = 0; s < 16; s++) {
        uint c = ST.Load(((sp.nb + 1 + s) * 256 + d) * 4);
        ST.Store(((sp.nb + 1 + s) * 256 + d) * 4, run);
        run += c;
    }
    tot[d] = run;
    GroupMemoryBarrierWithGroupSync();
    if (d == 0) {
        uint acc = 0;
        for (uint i = 0; i < 256; i++) {
            uint c = tot[i];
            tot[i] = acc;
            acc += c;
        }
    }
    GroupMemoryBarrierWithGroupSync();
    ST.Store((sp.nb * 256 + d) * 4, tot[d]);
}

[shader("compute")][numthreads(256, 1, 1)]
void ScScanApply(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint d = tid.x, s = gid.x;
    uint lo = min(s * SegLen(), sp.nb), hi = min(lo + SegLen(), sp.nb);
    uint run = ST.Load(((sp.nb + 1 + s) * 256 + d) * 4);
    uint b = lo;
    for (; b + 8 <= hi; b += 8) {
        uint c0 = ST.Load((b * 256 + d) * 4), c1 = ST.Load(((b + 1) * 256 + d) * 4), c2 = ST.Load(((b + 2) * 256 + d) * 4), c3 = ST.Load(((b + 3) * 256 + d) * 4);
        uint c4 = ST.Load(((b + 4) * 256 + d) * 4), c5 = ST.Load(((b + 5) * 256 + d) * 4), c6 = ST.Load(((b + 6) * 256 + d) * 4), c7 = ST.Load(((b + 7) * 256 + d) * 4);
        ST.Store((b * 256 + d) * 4, run); run += c0;
        ST.Store(((b + 1) * 256 + d) * 4, run); run += c1;
        ST.Store(((b + 2) * 256 + d) * 4, run); run += c2;
        ST.Store(((b + 3) * 256 + d) * 4, run); run += c3;
        ST.Store(((b + 4) * 256 + d) * 4, run); run += c4;
        ST.Store(((b + 5) * 256 + d) * 4, run); run += c5;
        ST.Store(((b + 6) * 256 + d) * 4, run); run += c6;
        ST.Store(((b + 7) * 256 + d) * 4, run); run += c7;
    }
    for (; b < hi; b++) {
        uint c = ST.Load((b * 256 + d) * 4);
        ST.Store((b * 256 + d) * 4, run);
        run += c;
    }
}
