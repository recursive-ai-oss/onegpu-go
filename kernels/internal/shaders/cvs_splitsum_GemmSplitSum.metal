// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct GemmParams_mem {
    uint ty;
    uint m;
    uint n;
    uint k;
    uint batch;
    uint flags;
    float alpha;
    float beta;
    uint lda;
    uint ldb;
    uint ldc;
    uint oa;
    uint ob;
    uint oc;
    uint sa;
    uint sb;
    uint sc;
    uint hasBias;
    uint biasOff;
    uint biasRow;
    uint act;
    float p0;
    float p1;
    uint gridX;
    uint tilesM;
    uint tilesN;
    uint split;
    uint range;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(GemmParams_mem) == 112, "GemmParams_mem size");
static_assert(__builtin_offsetof(GemmParams_mem, ty) == 0, "GemmParams_mem.ty offset");
static_assert(__builtin_offsetof(GemmParams_mem, m) == 4, "GemmParams_mem.m offset");
static_assert(__builtin_offsetof(GemmParams_mem, n) == 8, "GemmParams_mem.n offset");
static_assert(__builtin_offsetof(GemmParams_mem, k) == 12, "GemmParams_mem.k offset");
static_assert(__builtin_offsetof(GemmParams_mem, batch) == 16, "GemmParams_mem.batch offset");
static_assert(__builtin_offsetof(GemmParams_mem, flags) == 20, "GemmParams_mem.flags offset");
static_assert(__builtin_offsetof(GemmParams_mem, alpha) == 24, "GemmParams_mem.alpha offset");
static_assert(__builtin_offsetof(GemmParams_mem, beta) == 28, "GemmParams_mem.beta offset");
static_assert(__builtin_offsetof(GemmParams_mem, lda) == 32, "GemmParams_mem.lda offset");
static_assert(__builtin_offsetof(GemmParams_mem, ldb) == 36, "GemmParams_mem.ldb offset");
static_assert(__builtin_offsetof(GemmParams_mem, ldc) == 40, "GemmParams_mem.ldc offset");
static_assert(__builtin_offsetof(GemmParams_mem, oa) == 44, "GemmParams_mem.oa offset");
static_assert(__builtin_offsetof(GemmParams_mem, ob) == 48, "GemmParams_mem.ob offset");
static_assert(__builtin_offsetof(GemmParams_mem, oc) == 52, "GemmParams_mem.oc offset");
static_assert(__builtin_offsetof(GemmParams_mem, sa) == 56, "GemmParams_mem.sa offset");
static_assert(__builtin_offsetof(GemmParams_mem, sb) == 60, "GemmParams_mem.sb offset");
static_assert(__builtin_offsetof(GemmParams_mem, sc) == 64, "GemmParams_mem.sc offset");
static_assert(__builtin_offsetof(GemmParams_mem, hasBias) == 68, "GemmParams_mem.hasBias offset");
static_assert(__builtin_offsetof(GemmParams_mem, biasOff) == 72, "GemmParams_mem.biasOff offset");
static_assert(__builtin_offsetof(GemmParams_mem, biasRow) == 76, "GemmParams_mem.biasRow offset");
static_assert(__builtin_offsetof(GemmParams_mem, act) == 80, "GemmParams_mem.act offset");
static_assert(__builtin_offsetof(GemmParams_mem, p0) == 84, "GemmParams_mem.p0 offset");
static_assert(__builtin_offsetof(GemmParams_mem, p1) == 88, "GemmParams_mem.p1 offset");
static_assert(__builtin_offsetof(GemmParams_mem, gridX) == 92, "GemmParams_mem.gridX offset");
static_assert(__builtin_offsetof(GemmParams_mem, tilesM) == 96, "GemmParams_mem.tilesM offset");
static_assert(__builtin_offsetof(GemmParams_mem, tilesN) == 100, "GemmParams_mem.tilesN offset");
static_assert(__builtin_offsetof(GemmParams_mem, split) == 104, "GemmParams_mem.split offset");
static_assert(__builtin_offsetof(GemmParams_mem, range) == 108, "GemmParams_mem.range offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void GemmSplitSum(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GS [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(3)]],
    uint3 GemmSplitSum_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmSplitSum_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 GemmSplitSum_gid = uint3(GemmSplitSum_gid_in);
    thread uint3 GemmSplitSum_tid = uint3(GemmSplitSum_tid_in);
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
    bool v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    float v_25;
    float s;
    uint i;
    uint v_26;
    bool v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    float v_33;
    float v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    float v_44;
    float v_45;
    float v_46;
    bool v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    float v_51;
    float v_52;
    float v_53;
    float v_54;
    uint v_55;
    bool v_56;
    uint v_57;
    uint v_58;
    bool v_59;
    uint cond;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    float v_64;
    float v_65;
    float v_66;
    uint v_67;
    bool v_68;
    float v_69;
    float v_70;
    float ApplyUnary_ret;
    bool ApplyUnary_returned;
    uint v_71;
    uint v_72;
    float v_73;
    uint v_74;
    uint v_75;
    float v_76;
    float v_77;
    float v_78;
    float v_79;
    float v_80;
    float v_81;
    float v_82;
    float v_83;
    float v_84;
    float v_85;
    float v_86;
    float v_87;
    bool v_88;
    float v_89;
    float cond_1;
    uint v_90;
    uint v_91;
    bool v_92;
    uint v_93;
    bool v_94;
    bool sc;
    float cond_2;
    float v_95;
    bool v_96;
    bool v_97;
    float cond_3;
    float ErfF_ret;
    float v_98;
    float v_99;
    float t;
    float s_1;
    uint n;
    bool v_100;
    float s_2;
    float v_101;
    uint t_1;
    float v_102;
    float v_103;
    float v_104;
    float v_105;
    bool v_106;
    uint v_107;
    float v_108;
    float v_109;
    float v_110;
    float v_111;
    bool v_112;
    float v_113;
    float cond_4;
    float v_114;
    float v_115;
    float v_116;
    float v_117;
    uint v_118;
    uint v_119;
    bool v_120;
    uint v_121;
    bool v_122;
    bool sc_1;
    float cond_5;
    float v_123;
    float v_124;
    float v_125;
    bool v_126;
    bool v_127;
    float cond_6;
    float ErfF_ret_1;
    float v_128;
    float v_129;
    float t_2;
    float s_3;
    uint n_1;
    bool v_130;
    float s_4;
    float v_131;
    uint t_3;
    float v_132;
    float v_133;
    float v_134;
    float v_135;
    bool v_136;
    uint v_137;
    float v_138;
    float v_139;
    float v_140;
    float v_141;
    bool v_142;
    float v_143;
    float cond_7;
    float v_144;
    float v_145;
    float v_146;
    float v_147;
    float v_148;
    float v_149;
    float v_150;
    float v_151;
    float v_152;
    float v_153;
    float v_154;
    float v_155;
    float v_156;
    float v_157;
    float v_158;
    bool v_159;
    float v_160;
    float cond_8;
    uint v_161;
    uint v_162;
    bool v_163;
    uint v_164;
    bool v_165;
    bool sc_2;
    float cond_9;
    float v_166;
    float v_167;
    float v_168;
    float v_169;
    float v_170;
    float v_171;
    float v_172;
    float v_173;
    float v_174;
    float v_175;
    float v_176;
    float v_177;
    float v_178;
    float v_179;
    float v_180;
    float v_181;
    float v_182;
    float v_183;
    bool v_184;
    float cond_10;
    float v_185;
    float ApplyUnary_ret_1;
    float v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmSplitSum_gid;
    v_2 = GemmSplitSum_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = gp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = gp.batch;
        v_12 = gp.m;
        v_13 = v_11 * v_12;
        v_14 = gp.n;
        v_15 = v_13 * v_14;
        v_16 = v_10 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_12 * v_14;
        v_18 = v_10 / v_17;
        v_19 = v_10 % v_17;
        v_20 = v_19 / v_14;
        v_21 = v_19 % v_14;
        v_22 = v_10 * 4u;
        v_23 = v_22 >> 2u;
        v_24 = GS.data[v_23];
        v_25 = as_type<float>(v_24);
        s = v_25;
        i = 1u;
        while (true) {
            v_26 = gp.split;
            v_27 = i < v_26;
            if (!(v_27)) {
                break;
            }
            v_28 = i * v_15;
            v_29 = v_28 + v_10;
            v_30 = v_29 * 4u;
            v_31 = v_30 >> 2u;
            v_32 = GS.data[v_31];
            v_33 = as_type<float>(v_32);
            v_34 = s + v_33;
            v_35 = i + 1u;
            s = v_34;
            i = v_35;
        }
        v_36 = gp.oc;
        v_37 = gp.sc;
        v_38 = v_18 * v_37;
        v_39 = v_36 + v_38;
        v_40 = gp.ldc;
        v_41 = v_20 * v_40;
        v_42 = v_39 + v_41;
        v_43 = v_42 + v_21;
        v_44 = gp.alpha;
        v_45 = v_44 * s;
        v_46 = gp.beta;
        v_47 = v_46 != 0.0f;
        if (v_47) {
            v_48 = v_43 * 4u;
            v_49 = v_48 >> 2u;
            v_50 = GC.data[v_49];
            v_51 = as_type<float>(v_50);
            v_52 = v_46 * v_51;
            v_53 = v_45 + v_52;
            v_54 = v_53;
        } else {
            v_54 = v_45;
        }
        v_55 = gp.hasBias;
        v_56 = v_55 != 0u;
        if (v_56) {
            v_57 = gp.biasOff;
            v_58 = gp.biasRow;
            v_59 = v_58 != 0u;
            if (v_59) {
                cond = v_20;
            } else {
                cond = v_21;
            }
            v_60 = v_57 + cond;
            v_61 = v_60 * 4u;
            v_62 = v_61 >> 2u;
            v_63 = GBias.data[v_62];
            v_64 = as_type<float>(v_63);
            v_65 = v_54 + v_64;
            v_66 = v_65;
        } else {
            v_66 = v_54;
        }
        v_67 = gp.act;
        v_68 = v_67 != 255u;
        if (v_68) {
            v_69 = gp.p0;
            v_70 = gp.p1;
            while (true) {
                switch (v_67) {
                default:
                {
                    ApplyUnary_ret = 0.0f;
                    ApplyUnary_returned = false;
                    break;
                }
                case 1u:
                {
                    v_71 = as_type<uint>(v_66);
                    v_72 = v_71 ^ 2147483648u;
                    v_73 = as_type<float>(v_72);
                    ApplyUnary_ret = v_73;
                    ApplyUnary_returned = true;
                    break;
                }
                case 2u:
                {
                    v_74 = as_type<uint>(v_66);
                    v_75 = v_74 & 2147483647u;
                    v_76 = as_type<float>(v_75);
                    ApplyUnary_ret = v_76;
                    ApplyUnary_returned = true;
                    break;
                }
                case 3u:
                {
                    v_77 = sqrt(v_66);
                    ApplyUnary_ret = v_77;
                    ApplyUnary_returned = true;
                    break;
                }
                case 4u:
                {
                    v_78 = 1.0f / v_66;
                    ApplyUnary_ret = v_78;
                    ApplyUnary_returned = true;
                    break;
                }
                case 5u:
                {
                    v_79 = exp(v_66);
                    ApplyUnary_ret = v_79;
                    ApplyUnary_returned = true;
                    break;
                }
                case 6u:
                {
                    v_80 = log(v_66);
                    ApplyUnary_ret = v_80;
                    ApplyUnary_returned = true;
                    break;
                }
                case 7u:
                {
                    v_81 = abs(v_66);
                    v_82 = min(v_81, 20.0f);
                    v_83 = ((-2.0f)) * v_82;
                    v_84 = exp(v_83);
                    v_85 = 1.0f - v_84;
                    v_86 = 1.0f + v_84;
                    v_87 = v_85 / v_86;
                    v_88 = v_66 < 0.0f;
                    if (v_88) {
                        v_89 = -v_87;
                        cond_1 = v_89;
                    } else {
                        v_90 = as_type<uint>(v_66);
                        v_91 = v_90 & 2139095040u;
                        v_92 = v_91 == 2139095040u;
                        if (v_92) {
                            v_93 = v_90 & 8388607u;
                            v_94 = v_93 != 0u;
                            sc = v_94;
                        } else {
                            sc = v_92;
                        }
                        if (sc) {
                            cond_2 = v_66;
                        } else {
                            cond_2 = v_87;
                        }
                        cond_1 = cond_2;
                    }
                    ApplyUnary_ret = cond_1;
                    ApplyUnary_returned = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_95 = abs(v_66);
                        v_96 = v_95 >= 3.9f;
                        if (v_96) {
                            v_97 = v_66 < 0.0f;
                            if (v_97) {
                                cond_3 = (-1.0f);
                            } else {
                                cond_3 = 1.0f;
                            }
                            ErfF_ret = cond_3;
                            break;
                        }
                        v_98 = v_95 * v_95;
                        v_99 = 2.0f * v_98;
                        t = v_95;
                        s_1 = v_95;
                        n = 0u;
                        while (true) {
                            v_100 = n < 80u;
                            if (!(v_100)) {
                                s_2 = s_1;
                                break;
                            }
                            v_101 = t * v_99;
                            t_1 = n;
                            v_102 = kErfInv[t_1];
                            v_103 = v_101 * v_102;
                            v_104 = s_1 + v_103;
                            v_105 = v_104 * (1e-08f);
                            v_106 = v_103 < v_105;
                            if (v_106) {
                                s_2 = v_104;
                                break;
                            }
                            v_107 = n + 1u;
                            t = v_103;
                            s_1 = v_104;
                            n = v_107;
                        }
                        v_108 = -v_98;
                        v_109 = exp(v_108);
                        v_110 = 1.1283792f * v_109;
                        v_111 = v_110 * s_2;
                        v_112 = v_66 < 0.0f;
                        if (v_112) {
                            v_113 = -v_111;
                            cond_4 = v_113;
                        } else {
                            cond_4 = v_111;
                        }
                        ErfF_ret = cond_4;
                        break;
                    }
                    ApplyUnary_ret = ErfF_ret;
                    ApplyUnary_returned = true;
                    break;
                }
                case 9u:
                {
                    v_114 = -v_66;
                    v_115 = exp(v_114);
                    v_116 = 1.0f + v_115;
                    v_117 = 1.0f / v_116;
                    ApplyUnary_ret = v_117;
                    ApplyUnary_returned = true;
                    break;
                }
                case 10u:
                {
                    v_118 = as_type<uint>(v_66);
                    v_119 = v_118 & 2139095040u;
                    v_120 = v_119 == 2139095040u;
                    if (v_120) {
                        v_121 = v_118 & 8388607u;
                        v_122 = v_121 != 0u;
                        sc_1 = v_122;
                    } else {
                        sc_1 = v_120;
                    }
                    if (sc_1) {
                        cond_5 = v_66;
                    } else {
                        v_123 = max(v_66, 0.0f);
                        cond_5 = v_123;
                    }
                    ApplyUnary_ret = cond_5;
                    ApplyUnary_returned = true;
                    break;
                }
                case 11u:
                {
                    v_124 = v_66 * 0.70710677f;
                    while (true) {
                        v_125 = abs(v_124);
                        v_126 = v_125 >= 3.9f;
                        if (v_126) {
                            v_127 = v_124 < 0.0f;
                            if (v_127) {
                                cond_6 = (-1.0f);
                            } else {
                                cond_6 = 1.0f;
                            }
                            ErfF_ret_1 = cond_6;
                            break;
                        }
                        v_128 = v_125 * v_125;
                        v_129 = 2.0f * v_128;
                        t_2 = v_125;
                        s_3 = v_125;
                        n_1 = 0u;
                        while (true) {
                            v_130 = n_1 < 80u;
                            if (!(v_130)) {
                                s_4 = s_3;
                                break;
                            }
                            v_131 = t_2 * v_129;
                            t_3 = n_1;
                            v_132 = kErfInv[t_3];
                            v_133 = v_131 * v_132;
                            v_134 = s_3 + v_133;
                            v_135 = v_134 * (1e-08f);
                            v_136 = v_133 < v_135;
                            if (v_136) {
                                s_4 = v_134;
                                break;
                            }
                            v_137 = n_1 + 1u;
                            t_2 = v_133;
                            s_3 = v_134;
                            n_1 = v_137;
                        }
                        v_138 = -v_128;
                        v_139 = exp(v_138);
                        v_140 = 1.1283792f * v_139;
                        v_141 = v_140 * s_4;
                        v_142 = v_124 < 0.0f;
                        if (v_142) {
                            v_143 = -v_141;
                            cond_7 = v_143;
                        } else {
                            cond_7 = v_141;
                        }
                        ErfF_ret_1 = cond_7;
                        break;
                    }
                    v_144 = 1.0f + ErfF_ret_1;
                    v_145 = v_66 * 0.5f;
                    v_146 = v_145 * v_144;
                    ApplyUnary_ret = v_146;
                    ApplyUnary_returned = true;
                    break;
                }
                case 12u:
                {
                    v_147 = v_66 * v_66;
                    v_148 = v_147 * v_66;
                    v_149 = 0.044715f * v_148;
                    v_150 = v_66 + v_149;
                    v_151 = 0.7978846f * v_150;
                    v_152 = abs(v_151);
                    v_153 = min(v_152, 20.0f);
                    v_154 = ((-2.0f)) * v_153;
                    v_155 = exp(v_154);
                    v_156 = 1.0f - v_155;
                    v_157 = 1.0f + v_155;
                    v_158 = v_156 / v_157;
                    v_159 = v_151 < 0.0f;
                    if (v_159) {
                        v_160 = -v_158;
                        cond_8 = v_160;
                    } else {
                        v_161 = as_type<uint>(v_151);
                        v_162 = v_161 & 2139095040u;
                        v_163 = v_162 == 2139095040u;
                        if (v_163) {
                            v_164 = v_161 & 8388607u;
                            v_165 = v_164 != 0u;
                            sc_2 = v_165;
                        } else {
                            sc_2 = v_163;
                        }
                        if (sc_2) {
                            cond_9 = v_151;
                        } else {
                            cond_9 = v_158;
                        }
                        cond_8 = cond_9;
                    }
                    v_166 = 1.0f + cond_8;
                    v_167 = 0.5f * v_66;
                    v_168 = v_167 * v_166;
                    ApplyUnary_ret = v_168;
                    ApplyUnary_returned = true;
                    break;
                }
                case 13u:
                {
                    v_169 = -v_66;
                    v_170 = exp(v_169);
                    v_171 = 1.0f + v_170;
                    v_172 = v_66 / v_171;
                    ApplyUnary_ret = v_172;
                    ApplyUnary_returned = true;
                    break;
                }
                case 14u:
                {
                    v_173 = v_69 * v_66;
                    v_174 = v_173 + v_70;
                    v_175 = min(1.0f, v_174);
                    v_176 = max(0.0f, v_175);
                    ApplyUnary_ret = v_176;
                    ApplyUnary_returned = true;
                    break;
                }
                case 15u:
                {
                    v_177 = precise::divide(v_66, 6.0f);
                    v_178 = v_177 + 0.5f;
                    v_179 = min(1.0f, v_178);
                    v_180 = max(0.0f, v_179);
                    v_181 = v_66 * v_180;
                    ApplyUnary_ret = v_181;
                    ApplyUnary_returned = true;
                    break;
                }
                case 16u:
                {
                    v_182 = max(v_66, v_69);
                    v_183 = min(v_182, v_70);
                    ApplyUnary_ret = v_183;
                    ApplyUnary_returned = true;
                    break;
                }
                case 17u:
                {
                    v_184 = v_66 >= 0.0f;
                    if (v_184) {
                        cond_10 = v_66;
                    } else {
                        v_185 = v_69 * v_66;
                        cond_10 = v_185;
                    }
                    ApplyUnary_ret = cond_10;
                    ApplyUnary_returned = true;
                    break;
                }
                }
                if (ApplyUnary_returned) {
                    ApplyUnary_ret_1 = ApplyUnary_ret;
                    break;
                }
                ApplyUnary_ret_1 = v_66;
                break;
            }
            v_186 = ApplyUnary_ret_1;
        } else {
            v_186 = v_66;
        }
        v_187 = v_43 * 4u;
        v_188 = v_187 >> 2u;
        v_189 = as_type<uint>(v_186);
        GC.data[v_188] = v_189;
        break;
    }
    return;
}

