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

kernel void IntCompare(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(3)]],
    uint3 IntCompare_gid_in [[threadgroup_position_in_grid]],
    uint3 IntCompare_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 IntCompare_gid = uint3(IntCompare_gid_in);
    thread uint3 IntCompare_tid = uint3(IntCompare_tid_in);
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
    uint r;
    int d;
    uint ia;
    uint ib;
    bool v_32;
    int t;
    uint v_33;
    uint v_34;
    uint v_35;
    int t_1;
    uint v_36;
    uint v_37;
    uint v_38;
    int t_2;
    uint v_39;
    uint v_40;
    uint v_41;
    int v_42;
    uint v_43;
    bool v_44;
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
    bool v_58;
    uint v_59;
    bool v_60;
    bool v_61;
    bool Less64_ret;
    bool v_62;
    bool sc_1;
    bool v_63;
    bool v_64;
    bool sc_2;
    bool v_65;
    bool v_66;
    bool sc_3;
    bool lt;
    bool eq;
    bool v_67;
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
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    bool v_86;
    bool v_87;
    bool lt_1;
    bool eq_1;
    uint v_88;
    uint v_89;
    uint v_90;
    int v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    int v_95;
    bool v_96;
    bool v_97;
    uint v_98;
    bool v_99;
    bool r_1;
    bool v_100;
    bool v_101;
    bool sc_4;
    bool sc_5;
    uint cond;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = IntCompare_gid;
    v_2 = IntCompare_tid;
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
            v_29 = uint(v_24);
            v_30 = ip.aoff;
            v_31 = ip.boff;
            r = v_29;
            d = 5;
            ia = v_30;
            ib = v_31;
            while (true) {
                v_32 = d >= 0;
                if (!(v_32)) {
                    break;
                }
                t = d;
                v_33 = ip.dims[t];
                v_34 = r % v_33;
                v_35 = r / v_33;
                t_1 = d;
                v_36 = ip.sa[t_1];
                v_37 = v_34 * v_36;
                v_38 = ia + v_37;
                t_2 = d;
                v_39 = ip.sb[t_2];
                v_40 = v_34 * v_39;
                v_41 = ib + v_40;
                v_42 = d - 1;
                r = v_35;
                d = v_42;
                ia = v_38;
                ib = v_41;
            }
            v_43 = ip.ty;
            v_44 = v_43 == 5u;
            if (v_44) {
                v_45 = ia * 8u;
                v_46 = v_45 >> 2u;
                v_47 = IA.data[v_46];
                v_48 = v_45 + 4u;
                v_49 = v_48 >> 2u;
                v_50 = IA.data[v_49];
                v_51 = ib * 8u;
                v_52 = v_51 >> 2u;
                v_53 = IB.data[v_52];
                v_54 = v_51 + 4u;
                v_55 = v_54 >> 2u;
                v_56 = IB.data[v_55];
                while (true) {
                    v_57 = v_50 & 2147483648u;
                    v_58 = v_57 != 0u;
                    v_59 = v_56 & 2147483648u;
                    v_60 = v_59 != 0u;
                    v_61 = v_58 != v_60;
                    if (v_61) {
                        Less64_ret = v_58;
                        break;
                    }
                    v_62 = v_50 < v_56;
                    if (v_62) {
                        sc_1 = v_62;
                    } else {
                        v_63 = v_50 == v_56;
                        if (v_63) {
                            v_64 = v_47 < v_53;
                            sc_2 = v_64;
                        } else {
                            sc_2 = v_63;
                        }
                        sc_1 = sc_2;
                    }
                    Less64_ret = sc_1;
                    break;
                }
                v_65 = v_47 == v_53;
                if (v_65) {
                    v_66 = v_50 == v_56;
                    sc_3 = v_66;
                } else {
                    sc_3 = v_65;
                }
                lt = Less64_ret;
                eq = sc_3;
            } else {
                v_67 = v_43 == 6u;
                if (v_67) {
                    while (true) {
                        v_68 = ia >> 2u;
                        v_69 = v_68 * 4u;
                        v_70 = v_69 >> 2u;
                        v_71 = IA.data[v_70];
                        v_72 = ia & 3u;
                        v_73 = v_72 * 8u;
                        v_74 = v_73 & 31u;
                        v_75 = v_71 >> ((v_74 & 31u));
                        v_76 = v_75 & 255u;
                        break;
                    }
                    while (true) {
                        v_77 = ib >> 2u;
                        v_78 = v_77 * 4u;
                        v_79 = v_78 >> 2u;
                        v_80 = IB.data[v_79];
                        v_81 = ib & 3u;
                        v_82 = v_81 * 8u;
                        v_83 = v_82 & 31u;
                        v_84 = v_80 >> ((v_83 & 31u));
                        v_85 = v_84 & 255u;
                        break;
                    }
                    v_86 = v_76 < v_85;
                    v_87 = v_76 == v_85;
                    lt_1 = v_86;
                    eq_1 = v_87;
                } else {
                    v_88 = ia * 4u;
                    v_89 = v_88 >> 2u;
                    v_90 = IA.data[v_89];
                    v_91 = int(v_90);
                    v_92 = ib * 4u;
                    v_93 = v_92 >> 2u;
                    v_94 = IB.data[v_93];
                    v_95 = int(v_94);
                    v_96 = v_91 < v_95;
                    v_97 = v_91 == v_95;
                    lt_1 = v_96;
                    eq_1 = v_97;
                }
                lt = lt_1;
                eq = eq_1;
            }
            v_98 = ip.op;
            switch (v_98) {
            default:
            {
                v_99 = !lt;
                r_1 = v_99;
                break;
            }
            case 0u:
            {
                r_1 = eq;
                break;
            }
            case 1u:
            {
                r_1 = lt;
                break;
            }
            case 2u:
            {
                v_100 = !lt;
                if (v_100) {
                    v_101 = !eq;
                    sc_4 = v_101;
                } else {
                    sc_4 = v_100;
                }
                r_1 = sc_4;
                break;
            }
            case 3u:
            {
                if (lt) {
                    sc_5 = lt;
                } else {
                    sc_5 = eq;
                }
                r_1 = sc_5;
                break;
            }
            }
            if (r_1) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_102 = l * 8u;
            v_103 = v_102 & 31u;
            v_104 = 255u << ((v_103 & 31u));
            v_105 = ~v_104;
            v_106 = word & v_105;
            v_107 = cond << ((v_103 & 31u));
            v_108 = v_107 & v_104;
            v_109 = v_106 | v_108;
            word_1 = v_109;
            v_28 = l + 1u;
            word = word_1;
            l = v_28;
        }
        IO.data[v_18] = word;
        break;
    }
    return;
}

