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

kernel void IntRange(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(1)]],
    uint3 IntRange_gid_in [[threadgroup_position_in_grid]],
    uint3 IntRange_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 IntRange_gid = uint3(IntRange_gid_in);
    thread uint3 IntRange_tid = uint3(IntRange_tid_in);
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
    bool v_14;
    float v_15;
    uint v_16;
    float v_17;
    float v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    float v_22;
    uint v_23;
    float v_24;
    float v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    bool v_31;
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
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    bool v_62;
    uint cond;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = IntRange_gid;
    v_2 = IntRange_tid;
    while (true) {
        v_3 = ip.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = ip.n;
        v_12 = v_10 >= v_11;
        if (v_12) {
            break;
        }
        v_13 = ip.ty;
        v_14 = v_13 == 0u;
        if (v_14) {
            v_15 = float(v_10);
            v_16 = ip.v2;
            v_17 = as_type<float>(v_16);
            v_18 = v_15 * v_17;
            v_19 = as_type<uint>(v_18);
            v_20 = v_11 >> 31u;
            v_21 = v_19 | v_20;
            v_22 = as_type<float>(v_21);
            v_23 = ip.v0;
            v_24 = as_type<float>(v_23);
            v_25 = v_22 + v_24;
            v_26 = ip.ooff;
            v_27 = v_26 + v_10;
            v_28 = v_27 * 4u;
            v_29 = v_28 >> 2u;
            v_30 = as_type<uint>(v_25);
            IO.data[v_29] = v_30;
        } else {
            v_31 = v_13 == 5u;
            if (v_31) {
                v_32 = ip.v0;
                v_33 = ip.v1;
                v_34 = ip.v2;
                v_35 = ip.v3;
                v_36 = v_34 & 65535u;
                v_37 = v_34 >> 16u;
                v_38 = v_10 & 65535u;
                v_39 = v_10 >> 16u;
                v_40 = v_36 * v_38;
                v_41 = v_36 * v_39;
                v_42 = v_37 * v_38;
                v_43 = v_37 * v_39;
                v_44 = v_40 >> 16u;
                v_45 = v_41 & 65535u;
                v_46 = v_44 + v_45;
                v_47 = v_42 & 65535u;
                v_48 = v_46 + v_47;
                v_49 = v_40 & 65535u;
                v_50 = v_48 << 16u;
                v_51 = v_49 | v_50;
                v_52 = v_41 >> 16u;
                v_53 = v_43 + v_52;
                v_54 = v_42 >> 16u;
                v_55 = v_53 + v_54;
                v_56 = v_48 >> 16u;
                v_57 = v_55 + v_56;
                v_58 = v_35 * v_10;
                v_59 = v_57 + v_58;
                v_60 = v_32 + v_51;
                v_61 = v_33 + v_59;
                v_62 = v_60 < v_32;
                if (v_62) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_63 = v_61 + cond;
                v_64 = ip.ooff;
                v_65 = v_64 + v_10;
                v_66 = v_65 * 8u;
                v_67 = v_66 >> 2u;
                IO.data[v_67] = v_60;
                v_68 = v_66 + 4u;
                v_69 = v_68 >> 2u;
                IO.data[v_69] = v_63;
            } else {
                v_70 = ip.ooff;
                v_71 = v_70 + v_10;
                v_72 = v_71 * 4u;
                v_73 = v_72 >> 2u;
                v_74 = ip.v0;
                v_75 = ip.v2;
                v_76 = v_75 * v_10;
                v_77 = v_74 + v_76;
                IO.data[v_73] = v_77;
            }
        }
        break;
    }
    return;
}

