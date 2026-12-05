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

kernel void ScRank(
    constant SortParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RI [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RT [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& RO [[buffer(3)]],
    uint3 ScRank_gid_in [[threadgroup_position_in_grid]],
    uint3 ScRank_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<uint, 256> sd;
    thread uint3 ScRank_gid = uint3(ScRank_gid_in);
    thread uint3 ScRank_tid = uint3(ScRank_tid_in);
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
    uint key;
    uint digit;
    uint rank;
    uint j;
    bool v_21;
    uint t;
    uint v_22;
    bool v_23;
    uint cond;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScRank_gid;
    v_2 = ScRank_tid;
    v_3 = sp.gridX;
    v_4 = v_1.y;
    v_5 = v_4 * v_3;
    v_6 = v_1.x;
    v_7 = v_5 + v_6;
    v_8 = v_7 * 256u;
    v_9 = v_2.x;
    v_10 = v_8 + v_9;
    v_11 = sp.n;
    v_12 = v_10 < v_11;
    if (v_12) {
        v_13 = v_10 * 4u;
        v_14 = v_13 >> 2u;
        v_15 = RI.data[v_14];
        v_16 = sp.shift;
        v_17 = v_16 & 31u;
        v_18 = v_15 >> ((v_17 & 31u));
        v_19 = sp.mask;
        v_20 = v_18 & v_19;
        key = v_15;
        digit = v_20;
    } else {
        key = 0u;
        digit = 256u;
    }
    sd[v_9] = digit;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (v_12) {
        rank = 0u;
        j = 0u;
        while (true) {
            v_21 = j < v_9;
            if (!(v_21)) {
                break;
            }
            t = j;
            v_22 = sd[t];
            v_23 = v_22 == digit;
            if (v_23) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_24 = rank + cond;
            v_25 = j + 1u;
            rank = v_24;
            j = v_25;
        }
        v_26 = v_10 >> 8u;
        v_27 = v_26 * 256u;
        v_28 = v_27 + digit;
        v_29 = v_28 * 4u;
        v_30 = v_29 >> 2u;
        v_31 = RT.data[v_30];
        v_32 = sp.nb;
        v_33 = v_32 * 256u;
        v_34 = v_33 + digit;
        v_35 = v_34 * 4u;
        v_36 = v_35 >> 2u;
        v_37 = RT.data[v_36];
        v_38 = v_31 + v_37;
        v_39 = v_38 + rank;
        v_40 = v_39 * 4u;
        v_41 = v_40 >> 2u;
        RO.data[v_41] = key;
        v_42 = v_11 + v_39;
        v_43 = v_42 * 4u;
        v_44 = v_43 >> 2u;
        v_45 = v_11 + v_10;
        v_46 = v_45 * 4u;
        v_47 = v_46 >> 2u;
        v_48 = RI.data[v_47];
        RO.data[v_44] = v_48;
    }
    return;
}

