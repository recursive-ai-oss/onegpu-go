// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct DqParams_mem {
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
static_assert(sizeof(DqParams_mem) == 48, "DqParams_mem size");
static_assert(__builtin_offsetof(DqParams_mem, n) == 0, "DqParams_mem.n offset");
static_assert(__builtin_offsetof(DqParams_mem, xt) == 4, "DqParams_mem.xt offset");
static_assert(__builtin_offsetof(DqParams_mem, ot) == 8, "DqParams_mem.ot offset");
static_assert(__builtin_offsetof(DqParams_mem, gridX) == 12, "DqParams_mem.gridX offset");
static_assert(__builtin_offsetof(DqParams_mem, inner) == 16, "DqParams_mem.inner offset");
static_assert(__builtin_offsetof(DqParams_mem, axisLen) == 20, "DqParams_mem.axisLen offset");
static_assert(__builtin_offsetof(DqParams_mem, perAxis) == 24, "DqParams_mem.perAxis offset");
static_assert(__builtin_offsetof(DqParams_mem, hasZero) == 28, "DqParams_mem.hasZero offset");
static_assert(__builtin_offsetof(DqParams_mem, xoff) == 32, "DqParams_mem.xoff offset");
static_assert(__builtin_offsetof(DqParams_mem, ooff) == 36, "DqParams_mem.ooff offset");
static_assert(__builtin_offsetof(DqParams_mem, soff) == 40, "DqParams_mem.soff offset");
static_assert(__builtin_offsetof(DqParams_mem, zoff) == 44, "DqParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtDequant(
    constant DqParams_mem& dq [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& DX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& DS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& DZ [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& DO [[buffer(4)]],
    uint3 QtDequant_gid_in [[threadgroup_position_in_grid]],
    uint3 QtDequant_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 QtDequant_gid = uint3(QtDequant_gid_in);
    thread uint3 QtDequant_tid = uint3(QtDequant_tid_in);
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
    bool sc;
    bool v_13;
    uint TSize_ret;
    bool v_14;
    bool sc_1;
    bool v_15;
    bool v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    bool v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint cond;
    uint word;
    uint l;
    bool v_29;
    uint v_30;
    int v_31;
    int v_32;
    int v_33;
    bool v_34;
    bool sc_2;
    int v_35;
    bool v_36;
    uint word_1;
    uint v_37;
    uint v_38;
    uint v_39;
    bool v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint cond_1;
    uint v_45;
    bool v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    bool v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    int v_54;
    int LoadQ_ret;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    bool v_64;
    uint v_65;
    int v_66;
    int v_67;
    int v_68;
    int cond_2;
    uint v_69;
    uint v_70;
    uint v_71;
    bool v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    int v_76;
    int LoadQ_ret_1;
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
    uint v_87;
    int v_88;
    int v_89;
    int v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    float v_96;
    int v_97;
    float v_98;
    float v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    bool v_104;
    uint v_105;
    uint FloatToHalf_ret;
    bool v_106;
    uint v_107;
    bool v_108;
    uint v_109;
    bool v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    bool v_122;
    bool sc_3;
    bool v_123;
    uint v_124;
    bool v_125;
    bool sc_4;
    uint v_126;
    uint q;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    bool v_134;
    bool sc_5;
    bool v_135;
    uint v_136;
    bool v_137;
    bool sc_6;
    uint v_138;
    uint q_1;
    uint v_139;
    uint FloatToBits_ret;
    bool v_140;
    uint v_141;
    uint v_142;
    bool v_143;
    uint v_144;
    bool v_145;
    bool sc_7;
    uint v_146;
    uint v_147;
    uint v_148;
    uint FloatToBF16_ret;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    bool v_157;
    uint cond_3;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint cond_4;
    uint v_165;
    uint v_166;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = QtDequant_gid;
    v_2 = QtDequant_tid;
    while (true) {
        v_3 = dq.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = dq.ot;
        while (true) {
            v_12 = v_11 == 1u;
            if (v_12) {
                sc = v_12;
            } else {
                v_13 = v_11 == 2u;
                sc = v_13;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_14 = v_11 == 6u;
            if (v_14) {
                sc_1 = v_14;
            } else {
                v_15 = v_11 == 7u;
                sc_1 = v_15;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_16 = v_11 == 5u;
            if (v_16) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_17 = 4u / TSize_ret;
        v_18 = dq.ooff;
        v_19 = v_18 / v_17;
        v_20 = v_10 + v_19;
        v_21 = v_20 * v_17;
        v_22 = dq.n;
        v_23 = v_18 + v_22;
        v_24 = v_21 >= v_23;
        if (v_24) {
            break;
        }
        v_25 = v_17 > 1u;
        if (v_25) {
            v_26 = v_20 * 4u;
            v_27 = v_26 >> 2u;
            v_28 = DO.data[v_27];
            cond = v_28;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_29 = l < v_17;
            if (!(v_29)) {
                break;
            }
            v_30 = v_21 + l;
            v_31 = int(v_30);
            v_32 = int(v_18);
            v_33 = v_31 - v_32;
            v_34 = v_33 < 0;
            if (v_34) {
                sc_2 = v_34;
            } else {
                v_35 = int(v_22);
                v_36 = v_33 >= v_35;
                sc_2 = v_36;
            }
            if (sc_2) {
                word_1 = word;
                v_37 = l + 1u;
                word = word_1;
                l = v_37;
                continue;
            }
            v_38 = uint(v_33);
            v_39 = dq.perAxis;
            v_40 = v_39 != 0u;
            if (v_40) {
                v_41 = dq.inner;
                v_42 = v_38 / v_41;
                v_43 = dq.axisLen;
                v_44 = v_42 % v_43;
                cond_1 = v_44;
            } else {
                cond_1 = 0u;
            }
            v_45 = dq.hasZero;
            v_46 = v_45 != 0u;
            if (v_46) {
                v_47 = dq.xt;
                v_48 = dq.zoff;
                v_49 = v_48 + cond_1;
                while (true) {
                    v_50 = v_47 == 3u;
                    if (v_50) {
                        v_51 = v_49 * 4u;
                        v_52 = v_51 >> 2u;
                        v_53 = DZ.data[v_52];
                        v_54 = int(v_53);
                        LoadQ_ret = v_54;
                        break;
                    }
                    while (true) {
                        v_55 = v_49 >> 2u;
                        v_56 = v_55 * 4u;
                        v_57 = v_56 >> 2u;
                        v_58 = DZ.data[v_57];
                        v_59 = v_49 & 3u;
                        v_60 = v_59 * 8u;
                        v_61 = v_60 & 31u;
                        v_62 = v_58 >> ((v_61 & 31u));
                        v_63 = v_62 & 255u;
                        break;
                    }
                    v_64 = v_47 == 7u;
                    if (v_64) {
                        v_65 = v_63 << 24u;
                        v_66 = int(v_65);
                        v_67 = v_66 >> 24;
                        LoadQ_ret = v_67;
                        break;
                    }
                    v_68 = int(v_63);
                    LoadQ_ret = v_68;
                    break;
                }
                cond_2 = LoadQ_ret;
            } else {
                cond_2 = 0;
            }
            v_69 = dq.xt;
            v_70 = dq.xoff;
            v_71 = v_70 + v_38;
            while (true) {
                v_72 = v_69 == 3u;
                if (v_72) {
                    v_73 = v_71 * 4u;
                    v_74 = v_73 >> 2u;
                    v_75 = DX.data[v_74];
                    v_76 = int(v_75);
                    LoadQ_ret_1 = v_76;
                    break;
                }
                while (true) {
                    v_77 = v_71 >> 2u;
                    v_78 = v_77 * 4u;
                    v_79 = v_78 >> 2u;
                    v_80 = DX.data[v_79];
                    v_81 = v_71 & 3u;
                    v_82 = v_81 * 8u;
                    v_83 = v_82 & 31u;
                    v_84 = v_80 >> ((v_83 & 31u));
                    v_85 = v_84 & 255u;
                    break;
                }
                v_86 = v_69 == 7u;
                if (v_86) {
                    v_87 = v_85 << 24u;
                    v_88 = int(v_87);
                    v_89 = v_88 >> 24;
                    LoadQ_ret_1 = v_89;
                    break;
                }
                v_90 = int(v_85);
                LoadQ_ret_1 = v_90;
                break;
            }
            v_91 = dq.soff;
            v_92 = v_91 + cond_1;
            v_93 = v_92 * 4u;
            v_94 = v_93 >> 2u;
            v_95 = DS.data[v_94];
            v_96 = as_type<float>(v_95);
            v_97 = LoadQ_ret_1 - cond_2;
            v_98 = float(v_97);
            v_99 = v_98 * v_96;
            while (true) {
                if (v_12) {
                    while (true) {
                        v_100 = as_type<uint>(v_99);
                        v_101 = v_100 >> 16u;
                        v_102 = v_101 & 32768u;
                        v_103 = v_100 & 2147483647u;
                        v_104 = v_103 > 2139095040u;
                        if (v_104) {
                            v_105 = v_102 | 32256u;
                            FloatToHalf_ret = v_105;
                            break;
                        }
                        v_106 = v_103 >= 1199566848u;
                        if (v_106) {
                            v_107 = v_102 | 31744u;
                            FloatToHalf_ret = v_107;
                            break;
                        }
                        v_108 = v_103 < 855638017u;
                        if (v_108) {
                            FloatToHalf_ret = v_102;
                            break;
                        }
                        v_109 = v_103 >> 23u;
                        v_110 = v_109 < 113u;
                        if (v_110) {
                            v_111 = v_103 & 8388607u;
                            v_112 = v_111 | 8388608u;
                            v_113 = 126u - v_109;
                            v_114 = v_113 & 31u;
                            v_115 = v_112 >> ((v_114 & 31u));
                            v_116 = 1u << ((v_114 & 31u));
                            v_117 = v_116 - 1u;
                            v_118 = v_112 & v_117;
                            v_119 = v_113 - 1u;
                            v_120 = v_119 & 31u;
                            v_121 = 1u << ((v_120 & 31u));
                            v_122 = v_118 > v_121;
                            if (v_122) {
                                sc_3 = v_122;
                            } else {
                                v_123 = v_118 == v_121;
                                if (v_123) {
                                    v_124 = v_115 & 1u;
                                    v_125 = v_124 != 0u;
                                    sc_4 = v_125;
                                } else {
                                    sc_4 = v_123;
                                }
                                sc_3 = sc_4;
                            }
                            if (sc_3) {
                                v_126 = v_115 + 1u;
                                q = v_126;
                            } else {
                                q = v_115;
                            }
                            v_127 = v_102 | q;
                            FloatToHalf_ret = v_127;
                            break;
                        }
                        v_128 = v_103 & 8388607u;
                        v_129 = v_109 - 112u;
                        v_130 = v_129 << 10u;
                        v_131 = v_128 >> 13u;
                        v_132 = v_130 | v_131;
                        v_133 = v_128 & 8191u;
                        v_134 = v_133 > 4096u;
                        if (v_134) {
                            sc_5 = v_134;
                        } else {
                            v_135 = v_133 == 4096u;
                            if (v_135) {
                                v_136 = v_132 & 1u;
                                v_137 = v_136 != 0u;
                                sc_6 = v_137;
                            } else {
                                sc_6 = v_135;
                            }
                            sc_5 = sc_6;
                        }
                        if (sc_5) {
                            v_138 = v_132 + 1u;
                            q_1 = v_138;
                        } else {
                            q_1 = v_132;
                        }
                        v_139 = v_102 | q_1;
                        FloatToHalf_ret = v_139;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_140 = v_11 == 2u;
                if (v_140) {
                    while (true) {
                        v_141 = as_type<uint>(v_99);
                        v_142 = v_141 & 2139095040u;
                        v_143 = v_142 == 2139095040u;
                        if (v_143) {
                            v_144 = v_141 & 8388607u;
                            v_145 = v_144 != 0u;
                            sc_7 = v_145;
                        } else {
                            sc_7 = v_143;
                        }
                        if (sc_7) {
                            v_146 = v_141 >> 16u;
                            v_147 = v_146 | 64u;
                            v_148 = v_147 & 65535u;
                            FloatToBF16_ret = v_148;
                            break;
                        }
                        v_149 = v_141 + 32767u;
                        v_150 = v_141 >> 16u;
                        v_151 = v_150 & 1u;
                        v_152 = v_149 + v_151;
                        v_153 = v_152 >> 16u;
                        FloatToBF16_ret = v_153;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_154 = as_type<uint>(v_99);
                FloatToBits_ret = v_154;
                break;
            }
            if (v_25) {
                v_155 = TSize_ret * 8u;
                v_156 = l * v_155;
                v_157 = TSize_ret == 2u;
                if (v_157) {
                    cond_3 = 65535u;
                } else {
                    cond_3 = 255u;
                }
                v_158 = v_156 & 31u;
                v_159 = cond_3 << ((v_158 & 31u));
                v_160 = ~v_159;
                v_161 = word & v_160;
                v_162 = FloatToBits_ret << ((v_158 & 31u));
                v_163 = v_162 & v_159;
                v_164 = v_161 | v_163;
                cond_4 = v_164;
            } else {
                cond_4 = FloatToBits_ret;
            }
            word_1 = cond_4;
            v_37 = l + 1u;
            word = word_1;
            l = v_37;
        }
        v_165 = v_20 * 4u;
        v_166 = v_165 >> 2u;
        DO.data[v_166] = word;
        break;
    }
    return;
}

