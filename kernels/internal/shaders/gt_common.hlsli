// Shared by the gather and scatter shaders: index decoding and the index status record.
#include "common.hlsli"

// The index status is two words: the smallest invalid position seen since the last reset (0xFFFFFFFF: none) and the
// code of the operation that recorded last.

// Element i of an int32 or int64 index buffer. False when a 64-bit index does not fit in 32 bits (it is out of range
// for any axis).
bool LoadIndex(RWByteAddressBuffer b, uint isz, uint i, out int v) {
    if (isz == 8) {
        uint lo = b.Load(i * 8);
        uint hi = b.Load(i * 8 + 4);
        v = int(lo);
        uint ext = (lo & 0x80000000u) != 0 ? 0xFFFFFFFFu : 0u;
        return hi == ext;
    }
    v = int(b.Load(i * 4));
    return true;
}

// A negative index counts from the end of its axis; j is the index counted from the start. False outside [-n, n).
bool NormIndex(int v, uint n, out uint j) {
    int ni = int(n);
    j = 0;
    if (v < 0) {
        if (v < -ni) return false;
        j = uint(v + ni);
        return true;
    }
    if (v >= ni) return false;
    j = uint(v);
    return true;
}
