// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct RqParams_mem {
    uint n;
    uint total;
    uint ooff;
    uint soff;
    uint vec;
    uint moff;
    uint zpy;
    uint signedY;
    uint gridX;
    uint pad0;
    uint pad1;
    uint pad2;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(RqParams_mem) == 48, "RqParams_mem size");
static_assert(__builtin_offsetof(RqParams_mem, n) == 0, "RqParams_mem.n offset");
static_assert(__builtin_offsetof(RqParams_mem, total) == 4, "RqParams_mem.total offset");
static_assert(__builtin_offsetof(RqParams_mem, ooff) == 8, "RqParams_mem.ooff offset");
static_assert(__builtin_offsetof(RqParams_mem, soff) == 12, "RqParams_mem.soff offset");
static_assert(__builtin_offsetof(RqParams_mem, vec) == 16, "RqParams_mem.vec offset");
static_assert(__builtin_offsetof(RqParams_mem, moff) == 20, "RqParams_mem.moff offset");
static_assert(__builtin_offsetof(RqParams_mem, zpy) == 24, "RqParams_mem.zpy offset");
static_assert(__builtin_offsetof(RqParams_mem, signedY) == 28, "RqParams_mem.signedY offset");
static_assert(__builtin_offsetof(RqParams_mem, gridX) == 32, "RqParams_mem.gridX offset");
static_assert(__builtin_offsetof(RqParams_mem, pad0) == 36, "RqParams_mem.pad0 offset");
static_assert(__builtin_offsetof(RqParams_mem, pad1) == 40, "RqParams_mem.pad1 offset");
static_assert(__builtin_offsetof(RqParams_mem, pad2) == 44, "RqParams_mem.pad2 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void I8Requant(
    constant RqParams_mem& rq [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RS [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RM [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& RY [[buffer(3)]],
    uint3 I8Requant_gid_in [[threadgroup_position_in_grid]],
    uint3 I8Requant_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 I8Requant_gid = uint3(I8Requant_gid_in);
    thread uint3 I8Requant_tid = uint3(I8Requant_tid_in);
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
    int v_37;
    float v_38;
    uint v_39;
    uint v_40;
    bool v_41;
    uint cond;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    float v_46;
    float v_47;
    float v_48;
    uint v_49;
    bool v_50;
    float cond_1;
    float cond_2;
    uint v_51;
    uint v_52;
    bool v_53;
    uint v_54;
    bool v_55;
    bool sc_1;
    float v_56;
    uint v_57;
    int v_58;
    float v_59;
    float v_60;
    float v_61;
    int v_62;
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
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = I8Requant_gid;
    v_2 = I8Requant_tid;
    while (true) {
        v_3 = rq.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = rq.ooff;
        v_12 = v_11 / 4u;
        v_13 = v_10 + v_12;
        v_14 = v_13 * 4u;
        v_15 = rq.total;
        v_16 = v_11 + v_15;
        v_17 = v_14 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_14 >> 2u;
        v_19 = RY.data[v_18];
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
            v_29 = uint(v_24);
            v_30 = rq.n;
            v_31 = v_29 % v_30;
            v_32 = rq.soff;
            v_33 = v_32 + v_29;
            v_34 = v_33 * 4u;
            v_35 = v_34 >> 2u;
            v_36 = RS.data[v_35];
            v_37 = int(v_36);
            v_38 = float(v_37);
            v_39 = rq.moff;
            v_40 = rq.vec;
            v_41 = v_40 != 0u;
            if (v_41) {
                cond = v_31;
            } else {
                cond = 0u;
            }
            v_42 = v_39 + cond;
            v_43 = v_42 * 4u;
            v_44 = v_43 >> 2u;
            v_45 = RM.data[v_44];
            v_46 = as_type<float>(v_45);
            v_47 = v_38 * v_46;
            v_48 = rint(v_47);
            v_49 = rq.signedY;
            v_50 = v_49 != 0u;
            if (v_50) {
                cond_1 = (-128.0f);
            } else {
                cond_1 = 0.0f;
            }
            if (v_50) {
                cond_2 = 127.0f;
            } else {
                cond_2 = 255.0f;
            }
            v_51 = as_type<uint>(v_48);
            v_52 = v_51 & 2139095040u;
            v_53 = v_52 == 2139095040u;
            if (v_53) {
                v_54 = v_51 & 8388607u;
                v_55 = v_54 != 0u;
                sc_1 = v_55;
            } else {
                sc_1 = v_53;
            }
            if (sc_1) {
                v_56 = cond_1;
            } else {
                v_57 = rq.zpy;
                v_58 = int(v_57);
                v_59 = float(v_58);
                v_60 = v_48 + v_59;
                v_61 = clamp(v_60, cond_1, cond_2);
                v_56 = v_61;
            }
            v_62 = int(v_56);
            v_63 = uint(v_62);
            v_64 = v_63 & 255u;
            v_65 = l * 8u;
            v_66 = v_65 & 31u;
            v_67 = 255u << ((v_66 & 31u));
            v_68 = ~v_67;
            v_69 = word & v_68;
            v_70 = v_64 << ((v_66 & 31u));
            v_71 = v_70 & v_67;
            v_72 = v_69 | v_71;
            word_1 = v_72;
            v_28 = l + 1u;
            word = word_1;
            l = v_28;
        }
        RY.data[v_18] = word;
        break;
    }
    return;
}

