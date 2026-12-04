// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct DaParams_mem {
    uint n;
    uint gridX;
    uint xoff;
    uint ooff;
    uint soff;
    uint zoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(DaParams_mem) == 24, "DaParams_mem size");
static_assert(__builtin_offsetof(DaParams_mem, n) == 0, "DaParams_mem.n offset");
static_assert(__builtin_offsetof(DaParams_mem, gridX) == 4, "DaParams_mem.gridX offset");
static_assert(__builtin_offsetof(DaParams_mem, xoff) == 8, "DaParams_mem.xoff offset");
static_assert(__builtin_offsetof(DaParams_mem, ooff) == 12, "DaParams_mem.ooff offset");
static_assert(__builtin_offsetof(DaParams_mem, soff) == 16, "DaParams_mem.soff offset");
static_assert(__builtin_offsetof(DaParams_mem, zoff) == 20, "DaParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtDynApply(
    constant DaParams_mem& da [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AZ [[buffer(4)]],
    uint3 QtDynApply_gid_in [[threadgroup_position_in_grid]],
    uint3 QtDynApply_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 QtDynApply_gid = uint3(QtDynApply_gid_in);
    thread uint3 QtDynApply_tid = uint3(QtDynApply_tid_in);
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
    uint v_20;
    uint v_21;
    float v_22;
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
    float v_33;
    uint v_34;
    uint v_35;
    uint word;
    uint l;
    bool v_36;
    uint v_37;
    int v_38;
    int v_39;
    int v_40;
    bool v_41;
    bool sc;
    int v_42;
    bool v_43;
    uint word_1;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    float v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    bool v_56;
    bool sc_1;
    bool v_57;
    bool sc_2;
    bool v_58;
    bool sc_3;
    bool v_59;
    float v_60;
    float DivExact_ret;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint q;
    uint r;
    uint i;
    bool v_65;
    uint v_66;
    bool v_67;
    uint v_68;
    uint v_69;
    uint q_1;
    uint r_1;
    uint v_70;
    uint v_71;
    int v_72;
    int v_73;
    int v_74;
    int v_75;
    bool v_76;
    int e;
    uint shift;
    int v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    bool v_86;
    bool sc_4;
    bool v_87;
    bool v_88;
    bool sc_5;
    uint v_89;
    bool v_90;
    bool sc_6;
    uint v_91;
    uint m;
    bool v_92;
    int v_93;
    int e_1;
    uint m_1;
    bool v_94;
    bool sc_7;
    bool v_95;
    float v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    float v_104;
    float v_105;
    float v_106;
    uint v_107;
    uint v_108;
    bool v_109;
    uint v_110;
    bool v_111;
    bool sc_8;
    bool v_112;
    float v_113;
    float v_114;
    uint v_115;
    uint b;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = QtDynApply_gid;
    v_2 = QtDynApply_tid;
    while (true) {
        v_3 = da.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = da.ooff;
        v_12 = v_11 / 4u;
        v_13 = v_10 + v_12;
        v_14 = v_13 * 4u;
        v_15 = da.n;
        v_16 = v_11 + v_15;
        v_17 = v_14 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = da.soff;
        v_19 = v_18 * 4u;
        v_20 = v_19 >> 2u;
        v_21 = AS.data[v_20];
        v_22 = as_type<float>(v_21);
        v_23 = da.zoff;
        while (true) {
            v_24 = v_23 >> 2u;
            v_25 = v_24 * 4u;
            v_26 = v_25 >> 2u;
            v_27 = AZ.data[v_26];
            v_28 = v_23 & 3u;
            v_29 = v_28 * 8u;
            v_30 = v_29 & 31u;
            v_31 = v_27 >> ((v_30 & 31u));
            v_32 = v_31 & 255u;
            break;
        }
        v_33 = float(v_32);
        v_34 = v_14 >> 2u;
        v_35 = AO.data[v_34];
        word = v_35;
        l = 0u;
        while (true) {
            v_36 = l < 4u;
            if (!(v_36)) {
                break;
            }
            v_37 = v_14 + l;
            v_38 = int(v_37);
            v_39 = int(v_11);
            v_40 = v_38 - v_39;
            v_41 = v_40 < 0;
            if (v_41) {
                sc = v_41;
            } else {
                v_42 = int(v_15);
                v_43 = v_40 >= v_42;
                sc = v_43;
            }
            if (sc) {
                word_1 = word;
                v_44 = l + 1u;
                word = word_1;
                l = v_44;
                continue;
            }
            v_45 = da.xoff;
            v_46 = uint(v_40);
            v_47 = v_45 + v_46;
            v_48 = v_47 * 4u;
            v_49 = v_48 >> 2u;
            v_50 = AX.data[v_49];
            v_51 = as_type<float>(v_50);
            while (true) {
                v_52 = v_50 >> 23u;
                v_53 = v_52 & 255u;
                v_54 = v_21 >> 23u;
                v_55 = v_54 & 255u;
                v_56 = v_53 == 0u;
                if (v_56) {
                    sc_1 = v_56;
                } else {
                    v_57 = v_53 == 255u;
                    sc_1 = v_57;
                }
                if (sc_1) {
                    sc_2 = sc_1;
                } else {
                    v_58 = v_55 == 0u;
                    sc_2 = v_58;
                }
                if (sc_2) {
                    sc_3 = sc_2;
                } else {
                    v_59 = v_55 == 255u;
                    sc_3 = v_59;
                }
                if (sc_3) {
                    v_60 = v_51 / v_22;
                    DivExact_ret = v_60;
                    break;
                }
                v_61 = v_50 & 8388607u;
                v_62 = v_61 | 8388608u;
                v_63 = v_21 & 8388607u;
                v_64 = v_63 | 8388608u;
                q = 0u;
                r = v_62;
                i = 0u;
                while (true) {
                    v_65 = i < 27u;
                    if (!(v_65)) {
                        break;
                    }
                    v_66 = q << 1u;
                    v_67 = r >= v_64;
                    if (v_67) {
                        v_68 = v_66 | 1u;
                        v_69 = r - v_64;
                        q_1 = v_68;
                        r_1 = v_69;
                    } else {
                        q_1 = v_66;
                        r_1 = r;
                    }
                    v_70 = r_1 << 1u;
                    v_71 = i + 1u;
                    q = q_1;
                    r = v_70;
                    i = v_71;
                }
                v_72 = int(v_53);
                v_73 = int(v_55);
                v_74 = v_72 - v_73;
                v_75 = v_74 + 127;
                v_76 = q >= 67108864u;
                if (v_76) {
                    e = v_75;
                    shift = 3u;
                } else {
                    v_77 = v_75 - 1;
                    e = v_77;
                    shift = 2u;
                }
                v_78 = shift & 31u;
                v_79 = q >> ((v_78 & 31u));
                v_80 = 1u << ((v_78 & 31u));
                v_81 = v_80 - 1u;
                v_82 = q & v_81;
                v_83 = shift - 1u;
                v_84 = v_83 & 31u;
                v_85 = 1u << ((v_84 & 31u));
                v_86 = v_82 > v_85;
                if (v_86) {
                    sc_4 = v_86;
                } else {
                    v_87 = v_82 == v_85;
                    if (v_87) {
                        v_88 = r != 0u;
                        if (v_88) {
                            sc_5 = v_88;
                        } else {
                            v_89 = v_79 & 1u;
                            v_90 = v_89 != 0u;
                            sc_5 = v_90;
                        }
                        sc_6 = sc_5;
                    } else {
                        sc_6 = v_87;
                    }
                    sc_4 = sc_6;
                }
                if (sc_4) {
                    v_91 = v_79 + 1u;
                    m = v_91;
                } else {
                    m = v_79;
                }
                v_92 = m == 16777216u;
                if (v_92) {
                    v_93 = e + 1;
                    e_1 = v_93;
                    m_1 = 8388608u;
                } else {
                    e_1 = e;
                    m_1 = m;
                }
                v_94 = e_1 <= 0;
                if (v_94) {
                    sc_7 = v_94;
                } else {
                    v_95 = e_1 >= 255;
                    sc_7 = v_95;
                }
                if (sc_7) {
                    v_96 = v_51 / v_22;
                    DivExact_ret = v_96;
                    break;
                }
                v_97 = v_50 ^ v_21;
                v_98 = v_97 & 2147483648u;
                v_99 = uint(e_1);
                v_100 = v_99 << 23u;
                v_101 = v_98 | v_100;
                v_102 = m_1 & 8388607u;
                v_103 = v_101 | v_102;
                v_104 = as_type<float>(v_103);
                DivExact_ret = v_104;
                break;
            }
            v_105 = rint(DivExact_ret);
            v_106 = v_105 + v_33;
            v_107 = as_type<uint>(v_106);
            v_108 = v_107 & 2139095040u;
            v_109 = v_108 == 2139095040u;
            if (v_109) {
                v_110 = v_107 & 8388607u;
                v_111 = v_110 != 0u;
                sc_8 = v_111;
            } else {
                sc_8 = v_109;
            }
            v_112 = !sc_8;
            if (v_112) {
                v_113 = max(v_106, 0.0f);
                v_114 = min(v_113, 255.0f);
                v_115 = uint(v_114);
                b = v_115;
            } else {
                b = 0u;
            }
            v_116 = l * 8u;
            v_117 = v_116 & 31u;
            v_118 = 255u << ((v_117 & 31u));
            v_119 = ~v_118;
            v_120 = word & v_119;
            v_121 = b << ((v_117 & 31u));
            v_122 = v_121 & v_118;
            v_123 = v_120 | v_122;
            word_1 = v_123;
            v_44 = l + 1u;
            word = word_1;
            l = v_44;
        }
        AO.data[v_34] = word;
        break;
    }
    return;
}

