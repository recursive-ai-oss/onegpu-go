#include "rd_common.hlsli"

// Pass one. With one chunk per output the group owns an output word (one output of a 32-bit type, two of a 16-bit
// type, so neighbours are never written by two groups) and stores the finished values. With several chunks it
// stores one partial per (output, chunk) in float32 scratch.
[[vk::binding(0, 0)]] RWByteAddressBuffer RX;
[[vk::binding(1, 0)]] RWByteAddressBuffer RP;
[[vk::binding(2, 0)]] RWByteAddressBuffer RO;

[shader("compute")][numthreads(256, 1, 1)]
void RdPartial(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) {
    uint g = gid.y * rp.gridX + gid.x;
    uint t = tid.x;
    if (rp.chunks > 1) {
        uint o = g / rp.chunks, c = g % rp.chunks;
        if (o >= rp.outputs) return;
        uint lo = c * rp.chunkLen;
        uint hi = min(rp.rlen, lo + rp.chunkLen);
        float v = GroupReduce(RX, o, lo, hi, t);
        if (t == 0) RP.Store((rp.scoff + g) * 4, asuint(v));
        return;
    }
    uint sz = TSize(rp.ty);
    uint lanes = 4 / sz;
    uint w = g + rp.ooff / lanes;
    if (w * lanes >= rp.ooff + rp.outputs) return;
    uint word = lanes > 1 ? RO.Load(w * 4) : 0;
    for (uint l = 0; l < lanes; l++) {
        int e = int(w * lanes + l) - int(rp.ooff);
        bool valid = e >= 0 && e < int(rp.outputs);
        // every thread takes part in the reduction; an output outside the range is computed for output 0 and dropped
        float v = GroupReduce(RX, valid ? uint(e) : 0u, 0, rp.rlen, t);
        if (valid) {
            uint bits = FloatToBits(rp.ty, RFinal(rp.op, v, rp.rlen));
            word = lanes > 1 ? PutLane(word, sz, l, bits) : bits;
        }
    }
    if (t == 0) RO.Store(w * 4, word);
}
