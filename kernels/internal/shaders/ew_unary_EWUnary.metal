// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct UnaryParams_mem {
    uint n;
    uint xoff;
    uint yoff;
    uint op;
    float p0;
    float p1;
    uint ty;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(UnaryParams_mem) == 32, "UnaryParams_mem size");
static_assert(__builtin_offsetof(UnaryParams_mem, n) == 0, "UnaryParams_mem.n offset");
static_assert(__builtin_offsetof(UnaryParams_mem, xoff) == 4, "UnaryParams_mem.xoff offset");
static_assert(__builtin_offsetof(UnaryParams_mem, yoff) == 8, "UnaryParams_mem.yoff offset");
static_assert(__builtin_offsetof(UnaryParams_mem, op) == 12, "UnaryParams_mem.op offset");
static_assert(__builtin_offsetof(UnaryParams_mem, p0) == 16, "UnaryParams_mem.p0 offset");
static_assert(__builtin_offsetof(UnaryParams_mem, p1) == 20, "UnaryParams_mem.p1 offset");
static_assert(__builtin_offsetof(UnaryParams_mem, ty) == 24, "UnaryParams_mem.ty offset");
static_assert(__builtin_offsetof(UnaryParams_mem, gridX) == 28, "UnaryParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void EWUnary(
    constant UnaryParams_mem& up [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& UX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& UY [[buffer(2)]],
    uint3 EWUnary_gid_in [[threadgroup_position_in_grid]],
    uint3 EWUnary_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 EWUnary_gid = uint3(EWUnary_gid_in);
    thread uint3 EWUnary_tid = uint3(EWUnary_tid_in);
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
    uint v_9;
    uint v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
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
    float ApplyUnary_ret;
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
    float ApplyUnary_ret_1;
    uint word_1;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    bool sc_3;
    bool v_41;
    uint TSize_ret_1;
    bool v_42;
    bool sc_4;
    bool v_43;
    bool v_44;
    bool v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint LoadBits_ret;
    bool v_49;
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
    bool v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    float v_77;
    float HalfToFloat_ret;
    bool v_78;
    bool v_79;
    float v_80;
    float v_81;
    float v_82;
    uint v_83;
    uint v_84;
    float v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    float v_91;
    float BitsToFloat_ret;
    bool v_92;
    uint v_93;
    float v_94;
    float v_95;
    uint v_96;
    float v_97;
    float v_98;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_99;
    uint v_100;
    float v_101;
    uint v_102;
    uint v_103;
    float v_104;
    float v_105;
    float v_106;
    float v_107;
    float v_108;
    float v_109;
    float v_110;
    float v_111;
    float v_112;
    float v_113;
    float v_114;
    float v_115;
    bool v_116;
    float v_117;
    float cond_1;
    uint v_118;
    uint v_119;
    bool v_120;
    uint v_121;
    bool v_122;
    bool sc_5;
    float cond_2;
    float v_123;
    bool v_124;
    bool v_125;
    float cond_3;
    float ErfF_ret;
    float v_126;
    float v_127;
    float t;
    float s;
    uint n;
    bool v_128;
    float s_1;
    float v_129;
    uint t_1;
    float v_130;
    float v_131;
    float v_132;
    float v_133;
    bool v_134;
    uint v_135;
    float v_136;
    float v_137;
    float v_138;
    float v_139;
    bool v_140;
    float v_141;
    float cond_4;
    float v_142;
    float v_143;
    float v_144;
    float v_145;
    uint v_146;
    uint v_147;
    bool v_148;
    uint v_149;
    bool v_150;
    bool sc_6;
    float cond_5;
    float v_151;
    float v_152;
    float v_153;
    bool v_154;
    bool v_155;
    float cond_6;
    float ErfF_ret_1;
    float v_156;
    float v_157;
    float t_2;
    float s_2;
    uint n_1;
    bool v_158;
    float s_3;
    float v_159;
    uint t_3;
    float v_160;
    float v_161;
    float v_162;
    float v_163;
    bool v_164;
    uint v_165;
    float v_166;
    float v_167;
    float v_168;
    float v_169;
    bool v_170;
    float v_171;
    float cond_7;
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
    float v_184;
    float v_185;
    float v_186;
    bool v_187;
    float v_188;
    float cond_8;
    uint v_189;
    uint v_190;
    bool v_191;
    uint v_192;
    bool v_193;
    bool sc_7;
    float cond_9;
    float v_194;
    float v_195;
    float v_196;
    float v_197;
    float v_198;
    float v_199;
    float v_200;
    float v_201;
    float v_202;
    float v_203;
    float v_204;
    float v_205;
    float v_206;
    float v_207;
    float v_208;
    float v_209;
    float v_210;
    float v_211;
    bool v_212;
    float cond_10;
    float v_213;
    float ApplyUnary_ret_3;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    bool v_218;
    uint v_219;
    uint FloatToHalf_ret;
    bool v_220;
    uint v_221;
    bool v_222;
    uint v_223;
    bool v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    bool v_236;
    bool sc_8;
    bool v_237;
    uint v_238;
    bool v_239;
    bool sc_9;
    uint v_240;
    uint q;
    uint v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    bool v_248;
    bool sc_10;
    bool v_249;
    uint v_250;
    bool v_251;
    bool sc_11;
    uint v_252;
    uint q_1;
    uint v_253;
    uint FloatToBits_ret;
    bool v_254;
    uint v_255;
    uint v_256;
    bool v_257;
    uint v_258;
    bool v_259;
    bool sc_12;
    uint v_260;
    uint v_261;
    uint v_262;
    uint FloatToBF16_ret;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    bool v_271;
    uint cond_11;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint cond_12;
    uint v_279;
    uint v_280;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = EWUnary_gid;
    v_2 = EWUnary_tid;
    while (true) {
        v_3 = up.ty;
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
        v_9 = 4u / TSize_ret;
        v_10 = up.gridX;
        v_11 = v_1.y;
        v_12 = v_11 * v_10;
        v_13 = v_1.x;
        v_14 = v_12 + v_13;
        v_15 = v_14 * 256u;
        v_16 = v_2.x;
        v_17 = v_15 + v_16;
        v_18 = up.yoff;
        v_19 = v_18 / v_9;
        v_20 = v_17 + v_19;
        v_21 = v_20 * v_9;
        v_22 = up.n;
        v_23 = v_18 + v_22;
        v_24 = v_21 >= v_23;
        if (v_24) {
            break;
        }
        v_25 = v_9 > 1u;
        if (v_25) {
            v_26 = v_20 * 4u;
            v_27 = v_26 >> 2u;
            v_28 = UY.data[v_27];
            cond = v_28;
        } else {
            cond = 0u;
        }
        ApplyUnary_ret = 0.0f;
        word = cond;
        l = 0u;
        while (true) {
            v_29 = l < v_9;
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
                ApplyUnary_ret_1 = ApplyUnary_ret;
                word_1 = word;
                v_37 = l + 1u;
                ApplyUnary_ret = ApplyUnary_ret_1;
                word = word_1;
                l = v_37;
                continue;
            }
            v_38 = up.xoff;
            v_39 = uint(v_33);
            v_40 = v_38 + v_39;
            while (true) {
                if (v_4) {
                    sc_3 = v_4;
                } else {
                    v_41 = v_3 == 2u;
                    sc_3 = v_41;
                }
                if (sc_3) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_42 = v_3 == 6u;
                if (v_42) {
                    sc_4 = v_42;
                } else {
                    v_43 = v_3 == 7u;
                    sc_4 = v_43;
                }
                if (sc_4) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_44 = v_3 == 5u;
                if (v_44) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_45 = TSize_ret_1 == 4u;
                if (v_45) {
                    v_46 = v_40 * 4u;
                    v_47 = v_46 >> 2u;
                    v_48 = UX.data[v_47];
                    LoadBits_ret = v_48;
                    break;
                }
                v_49 = TSize_ret_1 == 2u;
                if (v_49) {
                    v_50 = v_40 >> 1u;
                    v_51 = v_50 * 4u;
                    v_52 = v_51 >> 2u;
                    v_53 = UX.data[v_52];
                    v_54 = v_40 & 1u;
                    v_55 = v_54 * 16u;
                    v_56 = v_55 & 31u;
                    v_57 = v_53 >> ((v_56 & 31u));
                    v_58 = v_57 & 65535u;
                    LoadBits_ret = v_58;
                    break;
                }
                v_59 = v_40 >> 2u;
                v_60 = v_59 * 4u;
                v_61 = v_60 >> 2u;
                v_62 = UX.data[v_61];
                v_63 = v_40 & 3u;
                v_64 = v_63 * 8u;
                v_65 = v_64 & 31u;
                v_66 = v_62 >> ((v_65 & 31u));
                v_67 = v_66 & 255u;
                LoadBits_ret = v_67;
                break;
            }
            while (true) {
                if (v_4) {
                    while (true) {
                        v_68 = LoadBits_ret & 32768u;
                        v_69 = v_68 << 16u;
                        v_70 = LoadBits_ret >> 10u;
                        v_71 = v_70 & 31u;
                        v_72 = LoadBits_ret & 1023u;
                        v_73 = v_71 == 31u;
                        if (v_73) {
                            v_74 = v_69 | 2139095040u;
                            v_75 = v_72 << 13u;
                            v_76 = v_74 | v_75;
                            v_77 = as_type<float>(v_76);
                            HalfToFloat_ret = v_77;
                            break;
                        }
                        v_78 = v_71 == 0u;
                        if (v_78) {
                            v_79 = v_72 == 0u;
                            if (v_79) {
                                v_80 = as_type<float>(v_69);
                                HalfToFloat_ret = v_80;
                                break;
                            }
                            v_81 = float(v_72);
                            v_82 = v_81 * (5.9604645e-08f);
                            v_83 = as_type<uint>(v_82);
                            v_84 = v_83 | v_69;
                            v_85 = as_type<float>(v_84);
                            HalfToFloat_ret = v_85;
                            break;
                        }
                        v_86 = v_71 + 112u;
                        v_87 = v_86 << 23u;
                        v_88 = v_69 | v_87;
                        v_89 = v_72 << 13u;
                        v_90 = v_88 | v_89;
                        v_91 = as_type<float>(v_90);
                        HalfToFloat_ret = v_91;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_92 = v_3 == 2u;
                if (v_92) {
                    v_93 = LoadBits_ret << 16u;
                    v_94 = as_type<float>(v_93);
                    BitsToFloat_ret = v_94;
                    break;
                }
                v_95 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_95;
                break;
            }
            v_96 = up.op;
            v_97 = up.p0;
            v_98 = up.p1;
            while (true) {
                switch (v_96) {
                default:
                {
                    ApplyUnary_ret_2 = ApplyUnary_ret;
                    ApplyUnary_returned = false;
                    break;
                }
                case 1u:
                {
                    v_99 = as_type<uint>(BitsToFloat_ret);
                    v_100 = v_99 ^ 2147483648u;
                    v_101 = as_type<float>(v_100);
                    ApplyUnary_ret_2 = v_101;
                    ApplyUnary_returned = true;
                    break;
                }
                case 2u:
                {
                    v_102 = as_type<uint>(BitsToFloat_ret);
                    v_103 = v_102 & 2147483647u;
                    v_104 = as_type<float>(v_103);
                    ApplyUnary_ret_2 = v_104;
                    ApplyUnary_returned = true;
                    break;
                }
                case 3u:
                {
                    v_105 = sqrt(BitsToFloat_ret);
                    ApplyUnary_ret_2 = v_105;
                    ApplyUnary_returned = true;
                    break;
                }
                case 4u:
                {
                    v_106 = 1.0f / BitsToFloat_ret;
                    ApplyUnary_ret_2 = v_106;
                    ApplyUnary_returned = true;
                    break;
                }
                case 5u:
                {
                    v_107 = exp(BitsToFloat_ret);
                    ApplyUnary_ret_2 = v_107;
                    ApplyUnary_returned = true;
                    break;
                }
                case 6u:
                {
                    v_108 = log(BitsToFloat_ret);
                    ApplyUnary_ret_2 = v_108;
                    ApplyUnary_returned = true;
                    break;
                }
                case 7u:
                {
                    v_109 = abs(BitsToFloat_ret);
                    v_110 = min(v_109, 20.0f);
                    v_111 = ((-2.0f)) * v_110;
                    v_112 = exp(v_111);
                    v_113 = 1.0f - v_112;
                    v_114 = 1.0f + v_112;
                    v_115 = v_113 / v_114;
                    v_116 = BitsToFloat_ret < 0.0f;
                    if (v_116) {
                        v_117 = -v_115;
                        cond_1 = v_117;
                    } else {
                        v_118 = as_type<uint>(BitsToFloat_ret);
                        v_119 = v_118 & 2139095040u;
                        v_120 = v_119 == 2139095040u;
                        if (v_120) {
                            v_121 = v_118 & 8388607u;
                            v_122 = v_121 != 0u;
                            sc_5 = v_122;
                        } else {
                            sc_5 = v_120;
                        }
                        if (sc_5) {
                            cond_2 = BitsToFloat_ret;
                        } else {
                            cond_2 = v_115;
                        }
                        cond_1 = cond_2;
                    }
                    ApplyUnary_ret_2 = cond_1;
                    ApplyUnary_returned = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_123 = abs(BitsToFloat_ret);
                        v_124 = v_123 >= 3.9f;
                        if (v_124) {
                            v_125 = BitsToFloat_ret < 0.0f;
                            if (v_125) {
                                cond_3 = (-1.0f);
                            } else {
                                cond_3 = 1.0f;
                            }
                            ErfF_ret = cond_3;
                            break;
                        }
                        v_126 = v_123 * v_123;
                        v_127 = 2.0f * v_126;
                        t = v_123;
                        s = v_123;
                        n = 0u;
                        while (true) {
                            v_128 = n < 80u;
                            if (!(v_128)) {
                                s_1 = s;
                                break;
                            }
                            v_129 = t * v_127;
                            t_1 = n;
                            v_130 = kErfInv[t_1];
                            v_131 = v_129 * v_130;
                            v_132 = s + v_131;
                            v_133 = v_132 * (1e-08f);
                            v_134 = v_131 < v_133;
                            if (v_134) {
                                s_1 = v_132;
                                break;
                            }
                            v_135 = n + 1u;
                            t = v_131;
                            s = v_132;
                            n = v_135;
                        }
                        v_136 = -v_126;
                        v_137 = exp(v_136);
                        v_138 = 1.1283792f * v_137;
                        v_139 = v_138 * s_1;
                        v_140 = BitsToFloat_ret < 0.0f;
                        if (v_140) {
                            v_141 = -v_139;
                            cond_4 = v_141;
                        } else {
                            cond_4 = v_139;
                        }
                        ErfF_ret = cond_4;
                        break;
                    }
                    ApplyUnary_ret_2 = ErfF_ret;
                    ApplyUnary_returned = true;
                    break;
                }
                case 9u:
                {
                    v_142 = -BitsToFloat_ret;
                    v_143 = exp(v_142);
                    v_144 = 1.0f + v_143;
                    v_145 = 1.0f / v_144;
                    ApplyUnary_ret_2 = v_145;
                    ApplyUnary_returned = true;
                    break;
                }
                case 10u:
                {
                    v_146 = as_type<uint>(BitsToFloat_ret);
                    v_147 = v_146 & 2139095040u;
                    v_148 = v_147 == 2139095040u;
                    if (v_148) {
                        v_149 = v_146 & 8388607u;
                        v_150 = v_149 != 0u;
                        sc_6 = v_150;
                    } else {
                        sc_6 = v_148;
                    }
                    if (sc_6) {
                        cond_5 = BitsToFloat_ret;
                    } else {
                        v_151 = max(BitsToFloat_ret, 0.0f);
                        cond_5 = v_151;
                    }
                    ApplyUnary_ret_2 = cond_5;
                    ApplyUnary_returned = true;
                    break;
                }
                case 11u:
                {
                    v_152 = BitsToFloat_ret * 0.70710677f;
                    while (true) {
                        v_153 = abs(v_152);
                        v_154 = v_153 >= 3.9f;
                        if (v_154) {
                            v_155 = v_152 < 0.0f;
                            if (v_155) {
                                cond_6 = (-1.0f);
                            } else {
                                cond_6 = 1.0f;
                            }
                            ErfF_ret_1 = cond_6;
                            break;
                        }
                        v_156 = v_153 * v_153;
                        v_157 = 2.0f * v_156;
                        t_2 = v_153;
                        s_2 = v_153;
                        n_1 = 0u;
                        while (true) {
                            v_158 = n_1 < 80u;
                            if (!(v_158)) {
                                s_3 = s_2;
                                break;
                            }
                            v_159 = t_2 * v_157;
                            t_3 = n_1;
                            v_160 = kErfInv[t_3];
                            v_161 = v_159 * v_160;
                            v_162 = s_2 + v_161;
                            v_163 = v_162 * (1e-08f);
                            v_164 = v_161 < v_163;
                            if (v_164) {
                                s_3 = v_162;
                                break;
                            }
                            v_165 = n_1 + 1u;
                            t_2 = v_161;
                            s_2 = v_162;
                            n_1 = v_165;
                        }
                        v_166 = -v_156;
                        v_167 = exp(v_166);
                        v_168 = 1.1283792f * v_167;
                        v_169 = v_168 * s_3;
                        v_170 = v_152 < 0.0f;
                        if (v_170) {
                            v_171 = -v_169;
                            cond_7 = v_171;
                        } else {
                            cond_7 = v_169;
                        }
                        ErfF_ret_1 = cond_7;
                        break;
                    }
                    v_172 = 1.0f + ErfF_ret_1;
                    v_173 = BitsToFloat_ret * 0.5f;
                    v_174 = v_173 * v_172;
                    ApplyUnary_ret_2 = v_174;
                    ApplyUnary_returned = true;
                    break;
                }
                case 12u:
                {
                    v_175 = BitsToFloat_ret * BitsToFloat_ret;
                    v_176 = v_175 * BitsToFloat_ret;
                    v_177 = 0.044715f * v_176;
                    v_178 = BitsToFloat_ret + v_177;
                    v_179 = 0.7978846f * v_178;
                    v_180 = abs(v_179);
                    v_181 = min(v_180, 20.0f);
                    v_182 = ((-2.0f)) * v_181;
                    v_183 = exp(v_182);
                    v_184 = 1.0f - v_183;
                    v_185 = 1.0f + v_183;
                    v_186 = v_184 / v_185;
                    v_187 = v_179 < 0.0f;
                    if (v_187) {
                        v_188 = -v_186;
                        cond_8 = v_188;
                    } else {
                        v_189 = as_type<uint>(v_179);
                        v_190 = v_189 & 2139095040u;
                        v_191 = v_190 == 2139095040u;
                        if (v_191) {
                            v_192 = v_189 & 8388607u;
                            v_193 = v_192 != 0u;
                            sc_7 = v_193;
                        } else {
                            sc_7 = v_191;
                        }
                        if (sc_7) {
                            cond_9 = v_179;
                        } else {
                            cond_9 = v_186;
                        }
                        cond_8 = cond_9;
                    }
                    v_194 = 1.0f + cond_8;
                    v_195 = 0.5f * BitsToFloat_ret;
                    v_196 = v_195 * v_194;
                    ApplyUnary_ret_2 = v_196;
                    ApplyUnary_returned = true;
                    break;
                }
                case 13u:
                {
                    v_197 = -BitsToFloat_ret;
                    v_198 = exp(v_197);
                    v_199 = 1.0f + v_198;
                    v_200 = BitsToFloat_ret / v_199;
                    ApplyUnary_ret_2 = v_200;
                    ApplyUnary_returned = true;
                    break;
                }
                case 14u:
                {
                    v_201 = v_97 * BitsToFloat_ret;
                    v_202 = v_201 + v_98;
                    v_203 = min(1.0f, v_202);
                    v_204 = max(0.0f, v_203);
                    ApplyUnary_ret_2 = v_204;
                    ApplyUnary_returned = true;
                    break;
                }
                case 15u:
                {
                    v_205 = precise::divide(BitsToFloat_ret, 6.0f);
                    v_206 = v_205 + 0.5f;
                    v_207 = min(1.0f, v_206);
                    v_208 = max(0.0f, v_207);
                    v_209 = BitsToFloat_ret * v_208;
                    ApplyUnary_ret_2 = v_209;
                    ApplyUnary_returned = true;
                    break;
                }
                case 16u:
                {
                    v_210 = max(BitsToFloat_ret, v_97);
                    v_211 = min(v_210, v_98);
                    ApplyUnary_ret_2 = v_211;
                    ApplyUnary_returned = true;
                    break;
                }
                case 17u:
                {
                    v_212 = BitsToFloat_ret >= 0.0f;
                    if (v_212) {
                        cond_10 = BitsToFloat_ret;
                    } else {
                        v_213 = v_97 * BitsToFloat_ret;
                        cond_10 = v_213;
                    }
                    ApplyUnary_ret_2 = cond_10;
                    ApplyUnary_returned = true;
                    break;
                }
                }
                if (ApplyUnary_returned) {
                    ApplyUnary_ret_3 = ApplyUnary_ret_2;
                    break;
                }
                ApplyUnary_ret_3 = BitsToFloat_ret;
                break;
            }
            while (true) {
                if (v_4) {
                    while (true) {
                        v_214 = as_type<uint>(ApplyUnary_ret_3);
                        v_215 = v_214 >> 16u;
                        v_216 = v_215 & 32768u;
                        v_217 = v_214 & 2147483647u;
                        v_218 = v_217 > 2139095040u;
                        if (v_218) {
                            v_219 = v_216 | 32256u;
                            FloatToHalf_ret = v_219;
                            break;
                        }
                        v_220 = v_217 >= 1199566848u;
                        if (v_220) {
                            v_221 = v_216 | 31744u;
                            FloatToHalf_ret = v_221;
                            break;
                        }
                        v_222 = v_217 < 855638017u;
                        if (v_222) {
                            FloatToHalf_ret = v_216;
                            break;
                        }
                        v_223 = v_217 >> 23u;
                        v_224 = v_223 < 113u;
                        if (v_224) {
                            v_225 = v_217 & 8388607u;
                            v_226 = v_225 | 8388608u;
                            v_227 = 126u - v_223;
                            v_228 = v_227 & 31u;
                            v_229 = v_226 >> ((v_228 & 31u));
                            v_230 = 1u << ((v_228 & 31u));
                            v_231 = v_230 - 1u;
                            v_232 = v_226 & v_231;
                            v_233 = v_227 - 1u;
                            v_234 = v_233 & 31u;
                            v_235 = 1u << ((v_234 & 31u));
                            v_236 = v_232 > v_235;
                            if (v_236) {
                                sc_8 = v_236;
                            } else {
                                v_237 = v_232 == v_235;
                                if (v_237) {
                                    v_238 = v_229 & 1u;
                                    v_239 = v_238 != 0u;
                                    sc_9 = v_239;
                                } else {
                                    sc_9 = v_237;
                                }
                                sc_8 = sc_9;
                            }
                            if (sc_8) {
                                v_240 = v_229 + 1u;
                                q = v_240;
                            } else {
                                q = v_229;
                            }
                            v_241 = v_216 | q;
                            FloatToHalf_ret = v_241;
                            break;
                        }
                        v_242 = v_217 & 8388607u;
                        v_243 = v_223 - 112u;
                        v_244 = v_243 << 10u;
                        v_245 = v_242 >> 13u;
                        v_246 = v_244 | v_245;
                        v_247 = v_242 & 8191u;
                        v_248 = v_247 > 4096u;
                        if (v_248) {
                            sc_10 = v_248;
                        } else {
                            v_249 = v_247 == 4096u;
                            if (v_249) {
                                v_250 = v_246 & 1u;
                                v_251 = v_250 != 0u;
                                sc_11 = v_251;
                            } else {
                                sc_11 = v_249;
                            }
                            sc_10 = sc_11;
                        }
                        if (sc_10) {
                            v_252 = v_246 + 1u;
                            q_1 = v_252;
                        } else {
                            q_1 = v_246;
                        }
                        v_253 = v_216 | q_1;
                        FloatToHalf_ret = v_253;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_254 = v_3 == 2u;
                if (v_254) {
                    while (true) {
                        v_255 = as_type<uint>(ApplyUnary_ret_3);
                        v_256 = v_255 & 2139095040u;
                        v_257 = v_256 == 2139095040u;
                        if (v_257) {
                            v_258 = v_255 & 8388607u;
                            v_259 = v_258 != 0u;
                            sc_12 = v_259;
                        } else {
                            sc_12 = v_257;
                        }
                        if (sc_12) {
                            v_260 = v_255 >> 16u;
                            v_261 = v_260 | 64u;
                            v_262 = v_261 & 65535u;
                            FloatToBF16_ret = v_262;
                            break;
                        }
                        v_263 = v_255 + 32767u;
                        v_264 = v_255 >> 16u;
                        v_265 = v_264 & 1u;
                        v_266 = v_263 + v_265;
                        v_267 = v_266 >> 16u;
                        FloatToBF16_ret = v_267;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_268 = as_type<uint>(ApplyUnary_ret_3);
                FloatToBits_ret = v_268;
                break;
            }
            if (v_25) {
                v_269 = TSize_ret * 8u;
                v_270 = l * v_269;
                v_271 = TSize_ret == 2u;
                if (v_271) {
                    cond_11 = 65535u;
                } else {
                    cond_11 = 255u;
                }
                v_272 = v_270 & 31u;
                v_273 = cond_11 << ((v_272 & 31u));
                v_274 = ~v_273;
                v_275 = word & v_274;
                v_276 = FloatToBits_ret << ((v_272 & 31u));
                v_277 = v_276 & v_273;
                v_278 = v_275 | v_277;
                cond_12 = v_278;
            } else {
                cond_12 = FloatToBits_ret;
            }
            ApplyUnary_ret_1 = ApplyUnary_ret_3;
            word_1 = cond_12;
            v_37 = l + 1u;
            ApplyUnary_ret = ApplyUnary_ret_1;
            word = word_1;
            l = v_37;
        }
        v_279 = v_20 * 4u;
        v_280 = v_279 >> 2u;
        UY.data[v_280] = word;
        break;
    }
    return;
}

