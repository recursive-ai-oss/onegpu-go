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
    thread uint3 QtQuant_gid = uint3(QtQuant_gid_in);
    thread uint3 QtQuant_tid = uint3(QtQuant_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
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
    bool v_16;
    uint v_17;
    uint v_18;
    uint word;
    uint l;
    bool v_19;
    uint v_20;
    int v_21;
    int v_22;
    int v_23;
    bool v_24;
    bool sc;
    int v_25;
    bool v_26;
    uint word_1;
    uint v_27;
    uint v_28;
    uint v_29;
    bool v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint cond;
    uint v_35;
    bool v_36;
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
    bool v_49;
    uint v_50;
    int v_51;
    int v_52;
    float v_53;
    float cond_1;
    float v_54;
    float z;
    uint v_55;
    uint v_56;
    uint v_57;
    bool v_58;
    bool sc_1;
    bool v_59;
    uint TSize_ret;
    bool v_60;
    bool sc_2;
    bool v_61;
    bool v_62;
    bool v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint LoadBits_ret;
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
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    bool v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    float v_95;
    float HalfToFloat_ret;
    bool v_96;
    bool v_97;
    float v_98;
    float v_99;
    float v_100;
    uint v_101;
    uint v_102;
    float v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    float v_109;
    float BitsToFloat_ret;
    bool v_110;
    uint v_111;
    float v_112;
    float v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    float v_119;
    uint v_120;
    bool v_121;
    float cond_2;
    float cond_3;
    float v_122;
    float v_123;
    float v_124;
    uint v_125;
    uint v_126;
    bool v_127;
    uint v_128;
    bool v_129;
    bool sc_3;
    uint cond_4;
    uint OneQ_ret;
    float v_130;
    float v_131;
    int v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    v = QtQuant_gid;
    v_1 = QtQuant_tid;
    while (true) {
        v_2 = qp.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = qp.ooff;
        v_11 = v_10 / 4u;
        v_12 = v_9 + v_11;
        v_13 = v_12 * 4u;
        v_14 = qp.n;
        v_15 = v_10 + v_14;
        v_16 = v_13 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_13 >> 2u;
        v_18 = QO.data[v_17];
        word = v_18;
        l = 0u;
        while (true) {
            v_19 = l < 4u;
            if (!(v_19)) {
                break;
            }
            v_20 = v_13 + l;
            v_21 = int(v_20);
            v_22 = int(v_10);
            v_23 = v_21 - v_22;
            v_24 = v_23 < 0;
            if (v_24) {
                sc = v_24;
            } else {
                v_25 = int(v_14);
                v_26 = v_23 >= v_25;
                sc = v_26;
            }
            if (sc) {
                word_1 = word;
                v_27 = l + 1u;
                word = word_1;
                l = v_27;
                continue;
            }
            v_28 = uint(v_23);
            while (true) {
                v_29 = qp.perAxis;
                v_30 = v_29 != 0u;
                if (v_30) {
                    v_31 = qp.inner;
                    v_32 = v_28 / v_31;
                    v_33 = qp.axisLen;
                    v_34 = v_32 % v_33;
                    cond = v_34;
                } else {
                    cond = 0u;
                }
                v_35 = qp.hasZero;
                v_36 = v_35 != 0u;
                if (v_36) {
                    v_37 = qp.zoff;
                    v_38 = v_37 + cond;
                    while (true) {
                        v_39 = v_38 >> 2u;
                        v_40 = v_39 * 4u;
                        v_41 = v_40 >> 2u;
                        v_42 = QZ.data[v_41];
                        v_43 = v_38 & 3u;
                        v_44 = v_43 * 8u;
                        v_45 = v_44 & 31u;
                        v_46 = v_42 >> ((v_45 & 31u));
                        v_47 = v_46 & 255u;
                        break;
                    }
                    v_48 = qp.ot;
                    v_49 = v_48 == 7u;
                    if (v_49) {
                        v_50 = v_47 << 24u;
                        v_51 = int(v_50);
                        v_52 = v_51 >> 24;
                        v_53 = float(v_52);
                        cond_1 = v_53;
                    } else {
                        v_54 = float(v_47);
                        cond_1 = v_54;
                    }
                    z = cond_1;
                } else {
                    z = 0.0f;
                }
                v_55 = qp.xt;
                v_56 = qp.xoff;
                v_57 = v_56 + v_28;
                while (true) {
                    v_58 = v_55 == 1u;
                    if (v_58) {
                        sc_1 = v_58;
                    } else {
                        v_59 = v_55 == 2u;
                        sc_1 = v_59;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_60 = v_55 == 6u;
                    if (v_60) {
                        sc_2 = v_60;
                    } else {
                        v_61 = v_55 == 7u;
                        sc_2 = v_61;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_62 = v_55 == 5u;
                    if (v_62) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_63 = TSize_ret == 4u;
                    if (v_63) {
                        v_64 = v_57 * 4u;
                        v_65 = v_64 >> 2u;
                        v_66 = QX.data[v_65];
                        LoadBits_ret = v_66;
                        break;
                    }
                    v_67 = TSize_ret == 2u;
                    if (v_67) {
                        v_68 = v_57 >> 1u;
                        v_69 = v_68 * 4u;
                        v_70 = v_69 >> 2u;
                        v_71 = QX.data[v_70];
                        v_72 = v_57 & 1u;
                        v_73 = v_72 * 16u;
                        v_74 = v_73 & 31u;
                        v_75 = v_71 >> ((v_74 & 31u));
                        v_76 = v_75 & 65535u;
                        LoadBits_ret = v_76;
                        break;
                    }
                    v_77 = v_57 >> 2u;
                    v_78 = v_77 * 4u;
                    v_79 = v_78 >> 2u;
                    v_80 = QX.data[v_79];
                    v_81 = v_57 & 3u;
                    v_82 = v_81 * 8u;
                    v_83 = v_82 & 31u;
                    v_84 = v_80 >> ((v_83 & 31u));
                    v_85 = v_84 & 255u;
                    LoadBits_ret = v_85;
                    break;
                }
                while (true) {
                    if (v_58) {
                        while (true) {
                            v_86 = LoadBits_ret & 32768u;
                            v_87 = v_86 << 16u;
                            v_88 = LoadBits_ret >> 10u;
                            v_89 = v_88 & 31u;
                            v_90 = LoadBits_ret & 1023u;
                            v_91 = v_89 == 31u;
                            if (v_91) {
                                v_92 = v_87 | 2139095040u;
                                v_93 = v_90 << 13u;
                                v_94 = v_92 | v_93;
                                v_95 = as_type<float>(v_94);
                                HalfToFloat_ret = v_95;
                                break;
                            }
                            v_96 = v_89 == 0u;
                            if (v_96) {
                                v_97 = v_90 == 0u;
                                if (v_97) {
                                    v_98 = as_type<float>(v_87);
                                    HalfToFloat_ret = v_98;
                                    break;
                                }
                                v_99 = float(v_90);
                                v_100 = v_99 * (5.9604645e-08f);
                                v_101 = as_type<uint>(v_100);
                                v_102 = v_101 | v_87;
                                v_103 = as_type<float>(v_102);
                                HalfToFloat_ret = v_103;
                                break;
                            }
                            v_104 = v_89 + 112u;
                            v_105 = v_104 << 23u;
                            v_106 = v_87 | v_105;
                            v_107 = v_90 << 13u;
                            v_108 = v_106 | v_107;
                            v_109 = as_type<float>(v_108);
                            HalfToFloat_ret = v_109;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_110 = v_55 == 2u;
                    if (v_110) {
                        v_111 = LoadBits_ret << 16u;
                        v_112 = as_type<float>(v_111);
                        BitsToFloat_ret = v_112;
                        break;
                    }
                    v_113 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_113;
                    break;
                }
                v_114 = qp.soff;
                v_115 = v_114 + cond;
                v_116 = v_115 * 4u;
                v_117 = v_116 >> 2u;
                v_118 = QS.data[v_117];
                v_119 = as_type<float>(v_118);
                v_120 = qp.ot;
                v_121 = v_120 == 7u;
                if (v_121) {
                    cond_2 = (-128.0f);
                } else {
                    cond_2 = 0.0f;
                }
                if (v_121) {
                    cond_3 = 127.0f;
                } else {
                    cond_3 = 255.0f;
                }
                v_122 = precise::divide(BitsToFloat_ret, v_119);
                v_123 = rint(v_122);
                v_124 = v_123 + z;
                v_125 = as_type<uint>(v_124);
                v_126 = v_125 & 2139095040u;
                v_127 = v_126 == 2139095040u;
                if (v_127) {
                    v_128 = v_125 & 8388607u;
                    v_129 = v_128 != 0u;
                    sc_3 = v_129;
                } else {
                    sc_3 = v_127;
                }
                if (sc_3) {
                    if (v_121) {
                        cond_4 = 128u;
                    } else {
                        cond_4 = 0u;
                    }
                    OneQ_ret = cond_4;
                    break;
                }
                v_130 = max(v_124, cond_2);
                v_131 = min(v_130, cond_3);
                v_132 = int(v_131);
                v_133 = uint(v_132);
                v_134 = v_133 & 255u;
                OneQ_ret = v_134;
                break;
            }
            v_135 = l * 8u;
            v_136 = v_135 & 31u;
            v_137 = 255u << ((v_136 & 31u));
            v_138 = ~v_137;
            v_139 = word & v_138;
            v_140 = OneQ_ret << ((v_136 & 31u));
            v_141 = v_140 & v_137;
            v_142 = v_139 | v_141;
            word_1 = v_142;
            v_27 = l + 1u;
            word = word_1;
            l = v_27;
        }
        QO.data[v_17] = word;
        break;
    }
    return;
}

