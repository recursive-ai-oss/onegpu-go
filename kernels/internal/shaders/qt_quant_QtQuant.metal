// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct QParams_mem {
    uint n;
    uint xt;
    uint ot;
    uint gridX;
    uint inner;
    uint axisLen;
    uint perAxis;
    uint hasZero;
    uint xoff;
    uint ooff;
    uint soff;
    uint zoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(QParams_mem) == 48, "QParams_mem size");
static_assert(__builtin_offsetof(QParams_mem, n) == 0, "QParams_mem.n offset");
static_assert(__builtin_offsetof(QParams_mem, xt) == 4, "QParams_mem.xt offset");
static_assert(__builtin_offsetof(QParams_mem, ot) == 8, "QParams_mem.ot offset");
static_assert(__builtin_offsetof(QParams_mem, gridX) == 12, "QParams_mem.gridX offset");
static_assert(__builtin_offsetof(QParams_mem, inner) == 16, "QParams_mem.inner offset");
static_assert(__builtin_offsetof(QParams_mem, axisLen) == 20, "QParams_mem.axisLen offset");
static_assert(__builtin_offsetof(QParams_mem, perAxis) == 24, "QParams_mem.perAxis offset");
static_assert(__builtin_offsetof(QParams_mem, hasZero) == 28, "QParams_mem.hasZero offset");
static_assert(__builtin_offsetof(QParams_mem, xoff) == 32, "QParams_mem.xoff offset");
static_assert(__builtin_offsetof(QParams_mem, ooff) == 36, "QParams_mem.ooff offset");
static_assert(__builtin_offsetof(QParams_mem, soff) == 40, "QParams_mem.soff offset");
static_assert(__builtin_offsetof(QParams_mem, zoff) == 44, "QParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtQuant(
    constant QParams_mem& qp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& QX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& QS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& QZ [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& QO [[buffer(4)]],
    uint3 QtQuant_gid_in [[threadgroup_position_in_grid]],
    uint3 QtQuant_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 QtQuant_gid = uint3(QtQuant_gid_in);
    thread uint3 QtQuant_tid = uint3(QtQuant_tid_in);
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
    bool v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint cond;
    uint v_36;
    bool v_37;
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
    bool v_50;
    uint v_51;
    int v_52;
    int v_53;
    float v_54;
    float cond_1;
    float v_55;
    float z;
    uint v_56;
    uint v_57;
    uint v_58;
    bool v_59;
    bool sc_1;
    bool v_60;
    uint TSize_ret;
    bool v_61;
    bool sc_2;
    bool v_62;
    bool v_63;
    bool v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint LoadBits_ret;
    bool v_68;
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
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    bool v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    float v_96;
    float HalfToFloat_ret;
    bool v_97;
    bool v_98;
    float v_99;
    float v_100;
    float v_101;
    uint v_102;
    uint v_103;
    float v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    float v_110;
    float BitsToFloat_ret;
    bool v_111;
    uint v_112;
    float v_113;
    float v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    float v_120;
    uint v_121;
    bool v_122;
    float cond_2;
    float cond_3;
    float v_123;
    float v_124;
    float v_125;
    uint v_126;
    uint v_127;
    bool v_128;
    uint v_129;
    bool v_130;
    bool sc_3;
    uint cond_4;
    uint OneQ_ret;
    float v_131;
    float v_132;
    int v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = QtQuant_gid;
    v_2 = QtQuant_tid;
    while (true) {
        v_3 = qp.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = qp.ooff;
        v_12 = v_11 / 4u;
        v_13 = v_10 + v_12;
        v_14 = v_13 * 4u;
        v_15 = qp.n;
        v_16 = v_11 + v_15;
        v_17 = v_14 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_14 >> 2u;
        v_19 = QO.data[v_18];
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
            while (true) {
                v_30 = qp.perAxis;
                v_31 = v_30 != 0u;
                if (v_31) {
                    v_32 = qp.inner;
                    v_33 = v_29 / v_32;
                    v_34 = qp.axisLen;
                    v_35 = v_33 % v_34;
                    cond = v_35;
                } else {
                    cond = 0u;
                }
                v_36 = qp.hasZero;
                v_37 = v_36 != 0u;
                if (v_37) {
                    v_38 = qp.zoff;
                    v_39 = v_38 + cond;
                    while (true) {
                        v_40 = v_39 >> 2u;
                        v_41 = v_40 * 4u;
                        v_42 = v_41 >> 2u;
                        v_43 = QZ.data[v_42];
                        v_44 = v_39 & 3u;
                        v_45 = v_44 * 8u;
                        v_46 = v_45 & 31u;
                        v_47 = v_43 >> ((v_46 & 31u));
                        v_48 = v_47 & 255u;
                        break;
                    }
                    v_49 = qp.ot;
                    v_50 = v_49 == 7u;
                    if (v_50) {
                        v_51 = v_48 << 24u;
                        v_52 = int(v_51);
                        v_53 = v_52 >> 24;
                        v_54 = float(v_53);
                        cond_1 = v_54;
                    } else {
                        v_55 = float(v_48);
                        cond_1 = v_55;
                    }
                    z = cond_1;
                } else {
                    z = 0.0f;
                }
                v_56 = qp.xt;
                v_57 = qp.xoff;
                v_58 = v_57 + v_29;
                while (true) {
                    v_59 = v_56 == 1u;
                    if (v_59) {
                        sc_1 = v_59;
                    } else {
                        v_60 = v_56 == 2u;
                        sc_1 = v_60;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_61 = v_56 == 6u;
                    if (v_61) {
                        sc_2 = v_61;
                    } else {
                        v_62 = v_56 == 7u;
                        sc_2 = v_62;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_63 = v_56 == 5u;
                    if (v_63) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_64 = TSize_ret == 4u;
                    if (v_64) {
                        v_65 = v_58 * 4u;
                        v_66 = v_65 >> 2u;
                        v_67 = QX.data[v_66];
                        LoadBits_ret = v_67;
                        break;
                    }
                    v_68 = TSize_ret == 2u;
                    if (v_68) {
                        v_69 = v_58 >> 1u;
                        v_70 = v_69 * 4u;
                        v_71 = v_70 >> 2u;
                        v_72 = QX.data[v_71];
                        v_73 = v_58 & 1u;
                        v_74 = v_73 * 16u;
                        v_75 = v_74 & 31u;
                        v_76 = v_72 >> ((v_75 & 31u));
                        v_77 = v_76 & 65535u;
                        LoadBits_ret = v_77;
                        break;
                    }
                    v_78 = v_58 >> 2u;
                    v_79 = v_78 * 4u;
                    v_80 = v_79 >> 2u;
                    v_81 = QX.data[v_80];
                    v_82 = v_58 & 3u;
                    v_83 = v_82 * 8u;
                    v_84 = v_83 & 31u;
                    v_85 = v_81 >> ((v_84 & 31u));
                    v_86 = v_85 & 255u;
                    LoadBits_ret = v_86;
                    break;
                }
                while (true) {
                    if (v_59) {
                        while (true) {
                            v_87 = LoadBits_ret & 32768u;
                            v_88 = v_87 << 16u;
                            v_89 = LoadBits_ret >> 10u;
                            v_90 = v_89 & 31u;
                            v_91 = LoadBits_ret & 1023u;
                            v_92 = v_90 == 31u;
                            if (v_92) {
                                v_93 = v_88 | 2139095040u;
                                v_94 = v_91 << 13u;
                                v_95 = v_93 | v_94;
                                v_96 = as_type<float>(v_95);
                                HalfToFloat_ret = v_96;
                                break;
                            }
                            v_97 = v_90 == 0u;
                            if (v_97) {
                                v_98 = v_91 == 0u;
                                if (v_98) {
                                    v_99 = as_type<float>(v_88);
                                    HalfToFloat_ret = v_99;
                                    break;
                                }
                                v_100 = float(v_91);
                                v_101 = v_100 * (5.9604645e-08f);
                                v_102 = as_type<uint>(v_101);
                                v_103 = v_102 | v_88;
                                v_104 = as_type<float>(v_103);
                                HalfToFloat_ret = v_104;
                                break;
                            }
                            v_105 = v_90 + 112u;
                            v_106 = v_105 << 23u;
                            v_107 = v_88 | v_106;
                            v_108 = v_91 << 13u;
                            v_109 = v_107 | v_108;
                            v_110 = as_type<float>(v_109);
                            HalfToFloat_ret = v_110;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_111 = v_56 == 2u;
                    if (v_111) {
                        v_112 = LoadBits_ret << 16u;
                        v_113 = as_type<float>(v_112);
                        BitsToFloat_ret = v_113;
                        break;
                    }
                    v_114 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_114;
                    break;
                }
                v_115 = qp.soff;
                v_116 = v_115 + cond;
                v_117 = v_116 * 4u;
                v_118 = v_117 >> 2u;
                v_119 = QS.data[v_118];
                v_120 = as_type<float>(v_119);
                v_121 = qp.ot;
                v_122 = v_121 == 7u;
                if (v_122) {
                    cond_2 = (-128.0f);
                } else {
                    cond_2 = 0.0f;
                }
                if (v_122) {
                    cond_3 = 127.0f;
                } else {
                    cond_3 = 255.0f;
                }
                v_123 = precise::divide(BitsToFloat_ret, v_120);
                v_124 = rint(v_123);
                v_125 = v_124 + z;
                v_126 = as_type<uint>(v_125);
                v_127 = v_126 & 2139095040u;
                v_128 = v_127 == 2139095040u;
                if (v_128) {
                    v_129 = v_126 & 8388607u;
                    v_130 = v_129 != 0u;
                    sc_3 = v_130;
                } else {
                    sc_3 = v_128;
                }
                if (sc_3) {
                    if (v_122) {
                        cond_4 = 128u;
                    } else {
                        cond_4 = 0u;
                    }
                    OneQ_ret = cond_4;
                    break;
                }
                v_131 = max(v_125, cond_2);
                v_132 = min(v_131, cond_3);
                v_133 = int(v_132);
                v_134 = uint(v_133);
                v_135 = v_134 & 255u;
                OneQ_ret = v_135;
                break;
            }
            v_136 = l * 8u;
            v_137 = v_136 & 31u;
            v_138 = 255u << ((v_137 & 31u));
            v_139 = ~v_138;
            v_140 = word & v_139;
            v_141 = OneQ_ret << ((v_137 & 31u));
            v_142 = v_141 & v_138;
            v_143 = v_140 | v_142;
            word_1 = v_143;
            v_28 = l + 1u;
            word = word_1;
            l = v_28;
        }
        QO.data[v_18] = word;
        break;
    }
    return;
}

