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

kernel void IntFill(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(1)]],
    uint3 IntFill_gid_in [[threadgroup_position_in_grid]],
    uint3 IntFill_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 IntFill_gid = uint3(IntFill_gid_in);
    thread uint3 IntFill_tid = uint3(IntFill_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    bool v_4;
    bool sc;
    bool v_5;
    uint TSize_ret;
    bool v_6;
    bool sc_1;
    bool v_7;
    bool v_8;
    bool v_9;
    uint v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    bool v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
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
    bool v_43;
    bool v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint cond;
    uint word;
    uint l;
    bool v_48;
    uint v_49;
    int v_50;
    int v_51;
    int v_52;
    bool v_53;
    bool sc_2;
    int v_54;
    bool v_55;
    uint word_1;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    bool v_60;
    uint cond_1;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint cond_2;
    uint v_68;
    uint v_69;
    uint v_70;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = IntFill_gid;
    v_2 = IntFill_tid;
    while (true) {
        v_3 = ip.ty;
        while (true) {
            v_4 = v_3 == 1u;
            if (v_4) {
                sc = v_4;
            } else {
                v_5 = v_3 == 2u;
                sc = v_5;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_6 = v_3 == 6u;
            if (v_6) {
                sc_1 = v_6;
            } else {
                v_7 = v_3 == 7u;
                sc_1 = v_7;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_8 = v_3 == 5u;
            if (v_8) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_9 = TSize_ret == 8u;
        if (v_9) {
            v_10 = ip.gridX;
            v_11 = v_1.y;
            v_12 = v_11 * v_10;
            v_13 = v_1.x;
            v_14 = v_12 + v_13;
            v_15 = v_14 * 256u;
            v_16 = v_2.x;
            v_17 = v_15 + v_16;
            v_18 = ip.n;
            v_19 = v_17 >= v_18;
            if (v_19) {
                break;
            }
            v_20 = ip.ooff;
            v_21 = v_20 + v_17;
            v_22 = ip.v0;
            v_23 = ip.v1;
            v_24 = v_21 * 8u;
            v_25 = v_24 >> 2u;
            IO.data[v_25] = v_22;
            v_26 = v_24 + 4u;
            v_27 = v_26 >> 2u;
            IO.data[v_27] = v_23;
            break;
        }
        v_28 = 4u / TSize_ret;
        v_29 = ip.gridX;
        v_30 = v_1.y;
        v_31 = v_30 * v_29;
        v_32 = v_1.x;
        v_33 = v_31 + v_32;
        v_34 = v_33 * 256u;
        v_35 = v_2.x;
        v_36 = v_34 + v_35;
        v_37 = ip.ooff;
        v_38 = v_37 / v_28;
        v_39 = v_36 + v_38;
        v_40 = v_39 * v_28;
        v_41 = ip.n;
        v_42 = v_37 + v_41;
        v_43 = v_40 >= v_42;
        if (v_43) {
            break;
        }
        v_44 = v_28 > 1u;
        if (v_44) {
            v_45 = v_39 * 4u;
            v_46 = v_45 >> 2u;
            v_47 = IO.data[v_46];
            cond = v_47;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_48 = l < v_28;
            if (!(v_48)) {
                break;
            }
            v_49 = v_40 + l;
            v_50 = int(v_49);
            v_51 = int(v_37);
            v_52 = v_50 - v_51;
            v_53 = v_52 < 0;
            if (v_53) {
                sc_2 = v_53;
            } else {
                v_54 = int(v_41);
                v_55 = v_52 >= v_54;
                sc_2 = v_55;
            }
            if (sc_2) {
                word_1 = word;
                v_56 = l + 1u;
                word = word_1;
                l = v_56;
                continue;
            }
            if (v_44) {
                v_57 = ip.v0;
                v_58 = TSize_ret * 8u;
                v_59 = l * v_58;
                v_60 = TSize_ret == 2u;
                if (v_60) {
                    cond_1 = 65535u;
                } else {
                    cond_1 = 255u;
                }
                v_61 = v_59 & 31u;
                v_62 = cond_1 << ((v_61 & 31u));
                v_63 = ~v_62;
                v_64 = word & v_63;
                v_65 = v_57 << ((v_61 & 31u));
                v_66 = v_65 & v_62;
                v_67 = v_64 | v_66;
                cond_2 = v_67;
            } else {
                v_68 = ip.v0;
                cond_2 = v_68;
            }
            word_1 = cond_2;
            v_56 = l + 1u;
            word = word_1;
            l = v_56;
        }
        v_69 = v_39 * 4u;
        v_70 = v_69 >> 2u;
        IO.data[v_70] = word;
        break;
    }
    return;
}

