// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct IntParams_mem {
    uint n;
    uint aoff;
    uint boff;
    uint ooff;
    uint op;
    uint ty;
    uint gridX;
    uint pad0;
    uint v0;
    uint v1;
    uint v2;
    uint v3;
    uint dims[6];
    uint sa[6];
    uint sb[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(IntParams_mem) == 120, "IntParams_mem size");
static_assert(__builtin_offsetof(IntParams_mem, n) == 0, "IntParams_mem.n offset");
static_assert(__builtin_offsetof(IntParams_mem, aoff) == 4, "IntParams_mem.aoff offset");
static_assert(__builtin_offsetof(IntParams_mem, boff) == 8, "IntParams_mem.boff offset");
static_assert(__builtin_offsetof(IntParams_mem, ooff) == 12, "IntParams_mem.ooff offset");
static_assert(__builtin_offsetof(IntParams_mem, op) == 16, "IntParams_mem.op offset");
static_assert(__builtin_offsetof(IntParams_mem, ty) == 20, "IntParams_mem.ty offset");
static_assert(__builtin_offsetof(IntParams_mem, gridX) == 24, "IntParams_mem.gridX offset");
static_assert(__builtin_offsetof(IntParams_mem, pad0) == 28, "IntParams_mem.pad0 offset");
static_assert(__builtin_offsetof(IntParams_mem, v0) == 32, "IntParams_mem.v0 offset");
static_assert(__builtin_offsetof(IntParams_mem, v1) == 36, "IntParams_mem.v1 offset");
static_assert(__builtin_offsetof(IntParams_mem, v2) == 40, "IntParams_mem.v2 offset");
static_assert(__builtin_offsetof(IntParams_mem, v3) == 44, "IntParams_mem.v3 offset");
static_assert(__builtin_offsetof(IntParams_mem, dims) == 48, "IntParams_mem.dims offset");
static_assert(__builtin_offsetof(IntParams_mem, sa) == 72, "IntParams_mem.sa offset");
static_assert(__builtin_offsetof(IntParams_mem, sb) == 96, "IntParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void IntNot(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(2)]],
    uint3 IntNot_gid_in [[threadgroup_position_in_grid]],
    uint3 IntNot_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 IntNot_gid = uint3(IntNot_gid_in);
    thread uint3 IntNot_tid = uint3(IntNot_tid_in);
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
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    bool v_17;
    uint v_18;
    uint v_19;
    uint word;
    uint l;
    bool v_20;
    uint v_21;
    int v_22;
    int v_23;
    int v_24;
    bool v_25;
    bool sc;
    int v_26;
    bool v_27;
    uint word_1;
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
    bool v_41;
    uint cond;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = IntNot_gid;
    v_2 = IntNot_tid;
    while (true) {
        v_3 = ip.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = ip.ooff;
        v_12 = v_11 / 4u;
        v_13 = v_10 + v_12;
        v_14 = v_13 * 4u;
        v_15 = ip.n;
        v_16 = v_11 + v_15;
        v_17 = v_14 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_14 >> 2u;
        v_19 = IO.data[v_18];
        word = v_19;
        l = 0u;
        while (true) {
            v_20 = l < 4u;
            if (!(v_20)) {
                break;
            }
            v_21 = v_14 + l;
            v_22 = int(v_21);
            v_23 = int(v_11);
            v_24 = v_22 - v_23;
            v_25 = v_24 < 0;
            if (v_25) {
                sc = v_25;
            } else {
                v_26 = int(v_15);
                v_27 = v_24 >= v_26;
                sc = v_27;
            }
            if (sc) {
                word_1 = word;
                v_28 = l + 1u;
                word = word_1;
                l = v_28;
                continue;
            }
            v_29 = ip.aoff;
            v_30 = uint(v_24);
            v_31 = v_29 + v_30;
            while (true) {
                v_32 = v_31 >> 2u;
                v_33 = v_32 * 4u;
                v_34 = v_33 >> 2u;
                v_35 = IA.data[v_34];
                v_36 = v_31 & 3u;
                v_37 = v_36 * 8u;
                v_38 = v_37 & 31u;
                v_39 = v_35 >> ((v_38 & 31u));
                v_40 = v_39 & 255u;
                break;
            }
            v_41 = v_40 == 0u;
            if (v_41) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_42 = l * 8u;
            v_43 = v_42 & 31u;
            v_44 = 255u << ((v_43 & 31u));
            v_45 = ~v_44;
            v_46 = word & v_45;
            v_47 = cond << ((v_43 & 31u));
            v_48 = v_47 & v_44;
            v_49 = v_46 | v_48;
            word_1 = v_49;
            v_28 = l + 1u;
            word = word_1;
            l = v_28;
        }
        IO.data[v_18] = word;
        break;
    }
    return;
}

