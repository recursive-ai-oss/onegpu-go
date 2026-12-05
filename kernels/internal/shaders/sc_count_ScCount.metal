// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct SortParams_mem {
    uint n;
    uint shift;
    uint nb;
    uint gridX;
    uint mask;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(SortParams_mem) == 20, "SortParams_mem size");
static_assert(__builtin_offsetof(SortParams_mem, n) == 0, "SortParams_mem.n offset");
static_assert(__builtin_offsetof(SortParams_mem, shift) == 4, "SortParams_mem.shift offset");
static_assert(__builtin_offsetof(SortParams_mem, nb) == 8, "SortParams_mem.nb offset");
static_assert(__builtin_offsetof(SortParams_mem, gridX) == 12, "SortParams_mem.gridX offset");
static_assert(__builtin_offsetof(SortParams_mem, mask) == 16, "SortParams_mem.mask offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScCount(
    constant SortParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CK [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CT [[buffer(2)]],
    uint3 ScCount_gid_in [[threadgroup_position_in_grid]],
    uint3 ScCount_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<uint, 256> hc;
    thread uint3 ScCount_gid = uint3(ScCount_gid_in);
    thread uint3 ScCount_tid = uint3(ScCount_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    uint v_9;
    uint v_10;
    uint v_11;
    bool v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScCount_gid;
    v_2 = ScCount_tid;
    v_3 = sp.gridX;
    v_4 = v_1.y;
    v_5 = v_4 * v_3;
    v_6 = v_1.x;
    v_7 = v_5 + v_6;
    v_8 = v_7 * 256u;
    v_9 = v_2.x;
    v_10 = v_8 + v_9;
    hc[v_9] = 0u;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_11 = sp.n;
    v_12 = v_10 < v_11;
    if (v_12) {
        v_13 = v_10 * 4u;
        v_14 = v_13 >> 2u;
        v_15 = CK.data[v_14];
        v_16 = sp.shift;
        v_17 = v_16 & 31u;
        v_18 = v_15 >> ((v_17 & 31u));
        v_19 = sp.mask;
        v_20 = v_18 & v_19;
        v_21 = atomic_fetch_add_explicit((threadgroup atomic_uint*)&(hc[v_20]), 1u, memory_order_relaxed);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_22 = v_10 >> 8u;
    v_23 = sp.nb;
    v_24 = v_22 < v_23;
    if (v_24) {
        v_25 = v_22 * 256u;
        v_26 = v_25 + v_9;
        v_27 = v_26 * 4u;
        v_28 = v_27 >> 2u;
        v_29 = hc[v_9];
        CT.data[v_28] = v_29;
    }
    return;
}

