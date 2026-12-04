// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct CompareParams_mem {
    uint n;
    uint aoff;
    uint boff;
    uint ooff;
    uint op;
    uint ty;
    uint gridX;
    uint pad0;
    uint dims[6];
    uint sa[6];
    uint sb[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(CompareParams_mem) == 104, "CompareParams_mem size");
static_assert(__builtin_offsetof(CompareParams_mem, n) == 0, "CompareParams_mem.n offset");
static_assert(__builtin_offsetof(CompareParams_mem, aoff) == 4, "CompareParams_mem.aoff offset");
static_assert(__builtin_offsetof(CompareParams_mem, boff) == 8, "CompareParams_mem.boff offset");
static_assert(__builtin_offsetof(CompareParams_mem, ooff) == 12, "CompareParams_mem.ooff offset");
static_assert(__builtin_offsetof(CompareParams_mem, op) == 16, "CompareParams_mem.op offset");
static_assert(__builtin_offsetof(CompareParams_mem, ty) == 20, "CompareParams_mem.ty offset");
static_assert(__builtin_offsetof(CompareParams_mem, gridX) == 24, "CompareParams_mem.gridX offset");
static_assert(__builtin_offsetof(CompareParams_mem, pad0) == 28, "CompareParams_mem.pad0 offset");
static_assert(__builtin_offsetof(CompareParams_mem, dims) == 32, "CompareParams_mem.dims offset");
static_assert(__builtin_offsetof(CompareParams_mem, sa) == 56, "CompareParams_mem.sa offset");
static_assert(__builtin_offsetof(CompareParams_mem, sb) == 80, "CompareParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void EWCompare(
    constant CompareParams_mem& cp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(3)]],
    uint3 EWCompare_gid_in [[threadgroup_position_in_grid]],
    uint3 EWCompare_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 EWCompare_gid = uint3(EWCompare_gid_in);
    thread uint3 EWCompare_tid = uint3(EWCompare_tid_in);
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
    uint ia;
    uint ib;
    int d;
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
    bool sc_1;
    bool v_45;
    uint TSize_ret;
    bool v_46;
    bool sc_2;
    bool v_47;
    bool v_48;
    bool v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint LoadBits_ret;
    bool v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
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
    bool v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    float v_81;
    float HalfToFloat_ret;
    bool v_82;
    bool v_83;
    float v_84;
    float v_85;
    float v_86;
    uint v_87;
    uint v_88;
    float v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    float v_95;
    float BitsToFloat_ret;
    bool v_96;
    uint v_97;
    float v_98;
    float v_99;
    bool sc_3;
    bool v_100;
    uint TSize_ret_1;
    bool v_101;
    bool sc_4;
    bool v_102;
    bool v_103;
    bool v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint LoadBits_ret_1;
    bool v_108;
    uint v_109;
    uint v_110;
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
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    bool v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    float v_136;
    float HalfToFloat_ret_1;
    bool v_137;
    bool v_138;
    float v_139;
    float v_140;
    float v_141;
    uint v_142;
    uint v_143;
    float v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    float v_150;
    float BitsToFloat_ret_1;
    bool v_151;
    uint v_152;
    float v_153;
    float v_154;
    uint v_155;
    uint v_156;
    bool v_157;
    uint v_158;
    bool v_159;
    bool sc_5;
    bool v_160;
    uint v_161;
    uint v_162;
    bool v_163;
    uint v_164;
    bool v_165;
    bool sc_6;
    bool v_166;
    bool sc_7;
    uint v_167;
    bool v_168;
    bool res;
    bool v_169;
    bool v_170;
    bool v_171;
    bool v_172;
    bool res_1;
    uint cond;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = EWCompare_gid;
    v_2 = EWCompare_tid;
    while (true) {
        v_3 = cp.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = cp.ooff;
        v_12 = v_11 / 4u;
        v_13 = v_10 + v_12;
        v_14 = v_13 * 4u;
        v_15 = cp.n;
        v_16 = v_11 + v_15;
        v_17 = v_14 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_14 >> 2u;
        v_19 = CO.data[v_18];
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
            v_30 = cp.aoff;
            v_31 = cp.boff;
            r = v_29;
            ia = v_30;
            ib = v_31;
            d = 5;
            while (true) {
                v_32 = d >= 0;
                if (!(v_32)) {
                    break;
                }
                t = d;
                v_33 = cp.dims[t];
                v_34 = r % v_33;
                v_35 = r / v_33;
                t_1 = d;
                v_36 = cp.sa[t_1];
                v_37 = v_34 * v_36;
                v_38 = ia + v_37;
                t_2 = d;
                v_39 = cp.sb[t_2];
                v_40 = v_34 * v_39;
                v_41 = ib + v_40;
                v_42 = d - 1;
                r = v_35;
                ia = v_38;
                ib = v_41;
                d = v_42;
            }
            v_43 = cp.ty;
            while (true) {
                v_44 = v_43 == 1u;
                if (v_44) {
                    sc_1 = v_44;
                } else {
                    v_45 = v_43 == 2u;
                    sc_1 = v_45;
                }
                if (sc_1) {
                    TSize_ret = 2u;
                    break;
                }
                v_46 = v_43 == 6u;
                if (v_46) {
                    sc_2 = v_46;
                } else {
                    v_47 = v_43 == 7u;
                    sc_2 = v_47;
                }
                if (sc_2) {
                    TSize_ret = 1u;
                    break;
                }
                v_48 = v_43 == 5u;
                if (v_48) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_49 = TSize_ret == 4u;
                if (v_49) {
                    v_50 = ia * 4u;
                    v_51 = v_50 >> 2u;
                    v_52 = CA.data[v_51];
                    LoadBits_ret = v_52;
                    break;
                }
                v_53 = TSize_ret == 2u;
                if (v_53) {
                    v_54 = ia >> 1u;
                    v_55 = v_54 * 4u;
                    v_56 = v_55 >> 2u;
                    v_57 = CA.data[v_56];
                    v_58 = ia & 1u;
                    v_59 = v_58 * 16u;
                    v_60 = v_59 & 31u;
                    v_61 = v_57 >> ((v_60 & 31u));
                    v_62 = v_61 & 65535u;
                    LoadBits_ret = v_62;
                    break;
                }
                v_63 = ia >> 2u;
                v_64 = v_63 * 4u;
                v_65 = v_64 >> 2u;
                v_66 = CA.data[v_65];
                v_67 = ia & 3u;
                v_68 = v_67 * 8u;
                v_69 = v_68 & 31u;
                v_70 = v_66 >> ((v_69 & 31u));
                v_71 = v_70 & 255u;
                LoadBits_ret = v_71;
                break;
            }
            while (true) {
                if (v_44) {
                    while (true) {
                        v_72 = LoadBits_ret & 32768u;
                        v_73 = v_72 << 16u;
                        v_74 = LoadBits_ret >> 10u;
                        v_75 = v_74 & 31u;
                        v_76 = LoadBits_ret & 1023u;
                        v_77 = v_75 == 31u;
                        if (v_77) {
                            v_78 = v_73 | 2139095040u;
                            v_79 = v_76 << 13u;
                            v_80 = v_78 | v_79;
                            v_81 = as_type<float>(v_80);
                            HalfToFloat_ret = v_81;
                            break;
                        }
                        v_82 = v_75 == 0u;
                        if (v_82) {
                            v_83 = v_76 == 0u;
                            if (v_83) {
                                v_84 = as_type<float>(v_73);
                                HalfToFloat_ret = v_84;
                                break;
                            }
                            v_85 = float(v_76);
                            v_86 = v_85 * (5.9604645e-08f);
                            v_87 = as_type<uint>(v_86);
                            v_88 = v_87 | v_73;
                            v_89 = as_type<float>(v_88);
                            HalfToFloat_ret = v_89;
                            break;
                        }
                        v_90 = v_75 + 112u;
                        v_91 = v_90 << 23u;
                        v_92 = v_73 | v_91;
                        v_93 = v_76 << 13u;
                        v_94 = v_92 | v_93;
                        v_95 = as_type<float>(v_94);
                        HalfToFloat_ret = v_95;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_96 = v_43 == 2u;
                if (v_96) {
                    v_97 = LoadBits_ret << 16u;
                    v_98 = as_type<float>(v_97);
                    BitsToFloat_ret = v_98;
                    break;
                }
                v_99 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_99;
                break;
            }
            while (true) {
                if (v_44) {
                    sc_3 = v_44;
                } else {
                    v_100 = v_43 == 2u;
                    sc_3 = v_100;
                }
                if (sc_3) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_101 = v_43 == 6u;
                if (v_101) {
                    sc_4 = v_101;
                } else {
                    v_102 = v_43 == 7u;
                    sc_4 = v_102;
                }
                if (sc_4) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_103 = v_43 == 5u;
                if (v_103) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_104 = TSize_ret_1 == 4u;
                if (v_104) {
                    v_105 = ib * 4u;
                    v_106 = v_105 >> 2u;
                    v_107 = CB.data[v_106];
                    LoadBits_ret_1 = v_107;
                    break;
                }
                v_108 = TSize_ret_1 == 2u;
                if (v_108) {
                    v_109 = ib >> 1u;
                    v_110 = v_109 * 4u;
                    v_111 = v_110 >> 2u;
                    v_112 = CB.data[v_111];
                    v_113 = ib & 1u;
                    v_114 = v_113 * 16u;
                    v_115 = v_114 & 31u;
                    v_116 = v_112 >> ((v_115 & 31u));
                    v_117 = v_116 & 65535u;
                    LoadBits_ret_1 = v_117;
                    break;
                }
                v_118 = ib >> 2u;
                v_119 = v_118 * 4u;
                v_120 = v_119 >> 2u;
                v_121 = CB.data[v_120];
                v_122 = ib & 3u;
                v_123 = v_122 * 8u;
                v_124 = v_123 & 31u;
                v_125 = v_121 >> ((v_124 & 31u));
                v_126 = v_125 & 255u;
                LoadBits_ret_1 = v_126;
                break;
            }
            while (true) {
                if (v_44) {
                    while (true) {
                        v_127 = LoadBits_ret_1 & 32768u;
                        v_128 = v_127 << 16u;
                        v_129 = LoadBits_ret_1 >> 10u;
                        v_130 = v_129 & 31u;
                        v_131 = LoadBits_ret_1 & 1023u;
                        v_132 = v_130 == 31u;
                        if (v_132) {
                            v_133 = v_128 | 2139095040u;
                            v_134 = v_131 << 13u;
                            v_135 = v_133 | v_134;
                            v_136 = as_type<float>(v_135);
                            HalfToFloat_ret_1 = v_136;
                            break;
                        }
                        v_137 = v_130 == 0u;
                        if (v_137) {
                            v_138 = v_131 == 0u;
                            if (v_138) {
                                v_139 = as_type<float>(v_128);
                                HalfToFloat_ret_1 = v_139;
                                break;
                            }
                            v_140 = float(v_131);
                            v_141 = v_140 * (5.9604645e-08f);
                            v_142 = as_type<uint>(v_141);
                            v_143 = v_142 | v_128;
                            v_144 = as_type<float>(v_143);
                            HalfToFloat_ret_1 = v_144;
                            break;
                        }
                        v_145 = v_130 + 112u;
                        v_146 = v_145 << 23u;
                        v_147 = v_128 | v_146;
                        v_148 = v_131 << 13u;
                        v_149 = v_147 | v_148;
                        v_150 = as_type<float>(v_149);
                        HalfToFloat_ret_1 = v_150;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_151 = v_43 == 2u;
                if (v_151) {
                    v_152 = LoadBits_ret_1 << 16u;
                    v_153 = as_type<float>(v_152);
                    BitsToFloat_ret_1 = v_153;
                    break;
                }
                v_154 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_154;
                break;
            }
            v_155 = as_type<uint>(BitsToFloat_ret);
            v_156 = v_155 & 2139095040u;
            v_157 = v_156 == 2139095040u;
            if (v_157) {
                v_158 = v_155 & 8388607u;
                v_159 = v_158 != 0u;
                sc_5 = v_159;
            } else {
                sc_5 = v_157;
            }
            v_160 = !sc_5;
            if (v_160) {
                v_161 = as_type<uint>(BitsToFloat_ret_1);
                v_162 = v_161 & 2139095040u;
                v_163 = v_162 == 2139095040u;
                if (v_163) {
                    v_164 = v_161 & 8388607u;
                    v_165 = v_164 != 0u;
                    sc_6 = v_165;
                } else {
                    sc_6 = v_163;
                }
                v_166 = !sc_6;
                sc_7 = v_166;
            } else {
                sc_7 = v_160;
            }
            if (sc_7) {
                v_167 = cp.op;
                switch (v_167) {
                default:
                {
                    v_168 = BitsToFloat_ret >= BitsToFloat_ret_1;
                    res = v_168;
                    break;
                }
                case 0u:
                {
                    v_169 = BitsToFloat_ret == BitsToFloat_ret_1;
                    res = v_169;
                    break;
                }
                case 1u:
                {
                    v_170 = BitsToFloat_ret < BitsToFloat_ret_1;
                    res = v_170;
                    break;
                }
                case 2u:
                {
                    v_171 = BitsToFloat_ret > BitsToFloat_ret_1;
                    res = v_171;
                    break;
                }
                case 3u:
                {
                    v_172 = BitsToFloat_ret <= BitsToFloat_ret_1;
                    res = v_172;
                    break;
                }
                }
                res_1 = res;
            } else {
                res_1 = false;
            }
            if (res_1) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_173 = l * 8u;
            v_174 = v_173 & 31u;
            v_175 = 255u << ((v_174 & 31u));
            v_176 = ~v_175;
            v_177 = word & v_176;
            v_178 = cond << ((v_174 & 31u));
            v_179 = v_178 & v_175;
            v_180 = v_177 | v_179;
            word_1 = v_180;
            v_28 = l + 1u;
            word = word_1;
            l = v_28;
        }
        CO.data[v_18] = word;
        break;
    }
    return;
}

