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
    thread uint3 EWUnary_gid = uint3(EWUnary_gid_in);
    thread uint3 EWUnary_tid = uint3(EWUnary_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    bool v_3;
    bool sc;
    bool v_4;
    uint TSize_ret;
    bool v_5;
    bool sc_1;
    bool v_6;
    bool v_7;
    uint v_8;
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
    bool v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint cond;
    float ApplyUnary_ret;
    uint word;
    uint l;
    bool v_28;
    uint v_29;
    int v_30;
    int v_31;
    int v_32;
    bool v_33;
    bool sc_2;
    int v_34;
    bool v_35;
    float ApplyUnary_ret_1;
    uint word_1;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    bool sc_3;
    bool v_40;
    uint TSize_ret_1;
    bool v_41;
    bool sc_4;
    bool v_42;
    bool v_43;
    bool v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint LoadBits_ret;
    bool v_48;
    uint v_49;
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
    bool v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    float v_76;
    float HalfToFloat_ret;
    bool v_77;
    bool v_78;
    float v_79;
    float v_80;
    float v_81;
    uint v_82;
    uint v_83;
    float v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    float v_90;
    float BitsToFloat_ret;
    bool v_91;
    uint v_92;
    float v_93;
    float v_94;
    uint v_95;
    float v_96;
    float v_97;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_98;
    uint v_99;
    float v_100;
    uint v_101;
    uint v_102;
    float v_103;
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
    bool v_115;
    float v_116;
    float cond_1;
    uint v_117;
    uint v_118;
    bool v_119;
    uint v_120;
    bool v_121;
    bool sc_5;
    float cond_2;
    float v_122;
    bool v_123;
    bool v_124;
    float cond_3;
    float ErfF_ret;
    float v_125;
    float t;
    float s;
    uint n;
    bool v_126;
    float s_1;
    float v_127;
    float v_128;
    uint v_129;
    uint v_130;
    float v_131;
    float v_132;
    float v_133;
    float v_134;
    bool v_135;
    uint v_136;
    float v_137;
    float v_138;
    float v_139;
    float v_140;
    bool v_141;
    float v_142;
    float cond_4;
    float v_143;
    float v_144;
    float v_145;
    float v_146;
    uint v_147;
    uint v_148;
    bool v_149;
    uint v_150;
    bool v_151;
    bool sc_6;
    float cond_5;
    float v_152;
    float v_153;
    float v_154;
    bool v_155;
    bool v_156;
    float cond_6;
    float ErfF_ret_1;
    float v_157;
    float t_1;
    float s_2;
    uint n_1;
    bool v_158;
    float s_3;
    float v_159;
    float v_160;
    uint v_161;
    uint v_162;
    float v_163;
    float v_164;
    float v_165;
    float v_166;
    bool v_167;
    uint v_168;
    float v_169;
    float v_170;
    float v_171;
    float v_172;
    bool v_173;
    float v_174;
    float cond_7;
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
    float v_187;
    float v_188;
    float v_189;
    bool v_190;
    float v_191;
    float cond_8;
    uint v_192;
    uint v_193;
    bool v_194;
    uint v_195;
    bool v_196;
    bool sc_7;
    float cond_9;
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
    float v_212;
    float v_213;
    float v_214;
    bool v_215;
    float cond_10;
    float v_216;
    float ApplyUnary_ret_3;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    bool v_221;
    uint v_222;
    uint FloatToHalf_ret;
    bool v_223;
    uint v_224;
    bool v_225;
    uint v_226;
    bool v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    bool v_239;
    bool sc_8;
    bool v_240;
    uint v_241;
    bool v_242;
    bool sc_9;
    uint v_243;
    uint q;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    bool v_251;
    bool sc_10;
    bool v_252;
    uint v_253;
    bool v_254;
    bool sc_11;
    uint v_255;
    uint q_1;
    uint v_256;
    uint FloatToBits_ret;
    bool v_257;
    uint v_258;
    uint v_259;
    bool v_260;
    uint v_261;
    bool v_262;
    bool sc_12;
    uint v_263;
    uint v_264;
    uint v_265;
    uint FloatToBF16_ret;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    bool v_274;
    uint cond_11;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint cond_12;
    uint v_282;
    uint v_283;
    v = EWUnary_gid;
    v_1 = EWUnary_tid;
    while (true) {
        v_2 = up.ty;
        while (true) {
            v_3 = v_2 == 1u;
            if (v_3) {
                sc = v_3;
            } else {
                v_4 = v_2 == 2u;
                sc = v_4;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_5 = v_2 == 6u;
            if (v_5) {
                sc_1 = v_5;
            } else {
                v_6 = v_2 == 7u;
                sc_1 = v_6;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_7 = v_2 == 5u;
            if (v_7) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_8 = 4u / TSize_ret;
        v_9 = up.gridX;
        v_10 = v.y;
        v_11 = v_10 * v_9;
        v_12 = v.x;
        v_13 = v_11 + v_12;
        v_14 = v_13 * 256u;
        v_15 = v_1.x;
        v_16 = v_14 + v_15;
        v_17 = up.yoff;
        v_18 = v_17 / v_8;
        v_19 = v_16 + v_18;
        v_20 = v_19 * v_8;
        v_21 = up.n;
        v_22 = v_17 + v_21;
        v_23 = v_20 >= v_22;
        if (v_23) {
            break;
        }
        v_24 = v_8 > 1u;
        if (v_24) {
            v_25 = v_19 * 4u;
            v_26 = v_25 >> 2u;
            v_27 = UY.data[v_26];
            cond = v_27;
        } else {
            cond = 0u;
        }
        ApplyUnary_ret = 0.0f;
        word = cond;
        l = 0u;
        while (true) {
            v_28 = l < v_8;
            if (!(v_28)) {
                break;
            }
            v_29 = v_20 + l;
            v_30 = int(v_29);
            v_31 = int(v_17);
            v_32 = v_30 - v_31;
            v_33 = v_32 < 0;
            if (v_33) {
                sc_2 = v_33;
            } else {
                v_34 = int(v_21);
                v_35 = v_32 >= v_34;
                sc_2 = v_35;
            }
            if (sc_2) {
                ApplyUnary_ret_1 = ApplyUnary_ret;
                word_1 = word;
                v_36 = l + 1u;
                ApplyUnary_ret = ApplyUnary_ret_1;
                word = word_1;
                l = v_36;
                continue;
            }
            v_37 = up.xoff;
            v_38 = uint(v_32);
            v_39 = v_37 + v_38;
            while (true) {
                if (v_3) {
                    sc_3 = v_3;
                } else {
                    v_40 = v_2 == 2u;
                    sc_3 = v_40;
                }
                if (sc_3) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_41 = v_2 == 6u;
                if (v_41) {
                    sc_4 = v_41;
                } else {
                    v_42 = v_2 == 7u;
                    sc_4 = v_42;
                }
                if (sc_4) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_43 = v_2 == 5u;
                if (v_43) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_44 = TSize_ret_1 == 4u;
                if (v_44) {
                    v_45 = v_39 * 4u;
                    v_46 = v_45 >> 2u;
                    v_47 = UX.data[v_46];
                    LoadBits_ret = v_47;
                    break;
                }
                v_48 = TSize_ret_1 == 2u;
                if (v_48) {
                    v_49 = v_39 >> 1u;
                    v_50 = v_49 * 4u;
                    v_51 = v_50 >> 2u;
                    v_52 = UX.data[v_51];
                    v_53 = v_39 & 1u;
                    v_54 = v_53 * 16u;
                    v_55 = v_54 & 31u;
                    v_56 = v_52 >> ((v_55 & 31u));
                    v_57 = v_56 & 65535u;
                    LoadBits_ret = v_57;
                    break;
                }
                v_58 = v_39 >> 2u;
                v_59 = v_58 * 4u;
                v_60 = v_59 >> 2u;
                v_61 = UX.data[v_60];
                v_62 = v_39 & 3u;
                v_63 = v_62 * 8u;
                v_64 = v_63 & 31u;
                v_65 = v_61 >> ((v_64 & 31u));
                v_66 = v_65 & 255u;
                LoadBits_ret = v_66;
                break;
            }
            while (true) {
                if (v_3) {
                    while (true) {
                        v_67 = LoadBits_ret & 32768u;
                        v_68 = v_67 << 16u;
                        v_69 = LoadBits_ret >> 10u;
                        v_70 = v_69 & 31u;
                        v_71 = LoadBits_ret & 1023u;
                        v_72 = v_70 == 31u;
                        if (v_72) {
                            v_73 = v_68 | 2139095040u;
                            v_74 = v_71 << 13u;
                            v_75 = v_73 | v_74;
                            v_76 = as_type<float>(v_75);
                            HalfToFloat_ret = v_76;
                            break;
                        }
                        v_77 = v_70 == 0u;
                        if (v_77) {
                            v_78 = v_71 == 0u;
                            if (v_78) {
                                v_79 = as_type<float>(v_68);
                                HalfToFloat_ret = v_79;
                                break;
                            }
                            v_80 = float(v_71);
                            v_81 = v_80 * (5.9604645e-08f);
                            v_82 = as_type<uint>(v_81);
                            v_83 = v_82 | v_68;
                            v_84 = as_type<float>(v_83);
                            HalfToFloat_ret = v_84;
                            break;
                        }
                        v_85 = v_70 + 112u;
                        v_86 = v_85 << 23u;
                        v_87 = v_68 | v_86;
                        v_88 = v_71 << 13u;
                        v_89 = v_87 | v_88;
                        v_90 = as_type<float>(v_89);
                        HalfToFloat_ret = v_90;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_91 = v_2 == 2u;
                if (v_91) {
                    v_92 = LoadBits_ret << 16u;
                    v_93 = as_type<float>(v_92);
                    BitsToFloat_ret = v_93;
                    break;
                }
                v_94 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_94;
                break;
            }
            v_95 = up.op;
            v_96 = up.p0;
            v_97 = up.p1;
            while (true) {
                switch (v_95) {
                default:
                {
                    ApplyUnary_ret_2 = ApplyUnary_ret;
                    ApplyUnary_returned = false;
                    break;
                }
                case 1u:
                {
                    v_98 = as_type<uint>(BitsToFloat_ret);
                    v_99 = v_98 ^ 2147483648u;
                    v_100 = as_type<float>(v_99);
                    ApplyUnary_ret_2 = v_100;
                    ApplyUnary_returned = true;
                    break;
                }
                case 2u:
                {
                    v_101 = as_type<uint>(BitsToFloat_ret);
                    v_102 = v_101 & 2147483647u;
                    v_103 = as_type<float>(v_102);
                    ApplyUnary_ret_2 = v_103;
                    ApplyUnary_returned = true;
                    break;
                }
                case 3u:
                {
                    v_104 = sqrt(BitsToFloat_ret);
                    ApplyUnary_ret_2 = v_104;
                    ApplyUnary_returned = true;
                    break;
                }
                case 4u:
                {
                    v_105 = 1.0f / BitsToFloat_ret;
                    ApplyUnary_ret_2 = v_105;
                    ApplyUnary_returned = true;
                    break;
                }
                case 5u:
                {
                    v_106 = exp(BitsToFloat_ret);
                    ApplyUnary_ret_2 = v_106;
                    ApplyUnary_returned = true;
                    break;
                }
                case 6u:
                {
                    v_107 = log(BitsToFloat_ret);
                    ApplyUnary_ret_2 = v_107;
                    ApplyUnary_returned = true;
                    break;
                }
                case 7u:
                {
                    v_108 = abs(BitsToFloat_ret);
                    v_109 = min(v_108, 20.0f);
                    v_110 = ((-2.0f)) * v_109;
                    v_111 = exp(v_110);
                    v_112 = 1.0f - v_111;
                    v_113 = 1.0f + v_111;
                    v_114 = v_112 / v_113;
                    v_115 = BitsToFloat_ret < 0.0f;
                    if (v_115) {
                        v_116 = -v_114;
                        cond_1 = v_116;
                    } else {
                        v_117 = as_type<uint>(BitsToFloat_ret);
                        v_118 = v_117 & 2139095040u;
                        v_119 = v_118 == 2139095040u;
                        if (v_119) {
                            v_120 = v_117 & 8388607u;
                            v_121 = v_120 != 0u;
                            sc_5 = v_121;
                        } else {
                            sc_5 = v_119;
                        }
                        if (sc_5) {
                            cond_2 = BitsToFloat_ret;
                        } else {
                            cond_2 = v_114;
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
                        v_122 = abs(BitsToFloat_ret);
                        v_123 = v_122 >= 3.9f;
                        if (v_123) {
                            v_124 = BitsToFloat_ret < 0.0f;
                            if (v_124) {
                                cond_3 = (-1.0f);
                            } else {
                                cond_3 = 1.0f;
                            }
                            ErfF_ret = cond_3;
                            break;
                        }
                        v_125 = v_122 * v_122;
                        t = v_122;
                        s = v_122;
                        n = 0u;
                        while (true) {
                            v_126 = n < 80u;
                            if (!(v_126)) {
                                s_1 = s;
                                break;
                            }
                            v_127 = 2.0f * v_125;
                            v_128 = t * v_127;
                            v_129 = 2u * n;
                            v_130 = v_129 + 3u;
                            v_131 = float(v_130);
                            v_132 = v_128 / v_131;
                            v_133 = s + v_132;
                            v_134 = v_133 * (1e-08f);
                            v_135 = v_132 < v_134;
                            if (v_135) {
                                s_1 = v_133;
                                break;
                            }
                            v_136 = n + 1u;
                            t = v_132;
                            s = v_133;
                            n = v_136;
                        }
                        v_137 = -v_125;
                        v_138 = exp(v_137);
                        v_139 = 1.1283792f * v_138;
                        v_140 = v_139 * s_1;
                        v_141 = BitsToFloat_ret < 0.0f;
                        if (v_141) {
                            v_142 = -v_140;
                            cond_4 = v_142;
                        } else {
                            cond_4 = v_140;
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
                    v_143 = -BitsToFloat_ret;
                    v_144 = exp(v_143);
                    v_145 = 1.0f + v_144;
                    v_146 = 1.0f / v_145;
                    ApplyUnary_ret_2 = v_146;
                    ApplyUnary_returned = true;
                    break;
                }
                case 10u:
                {
                    v_147 = as_type<uint>(BitsToFloat_ret);
                    v_148 = v_147 & 2139095040u;
                    v_149 = v_148 == 2139095040u;
                    if (v_149) {
                        v_150 = v_147 & 8388607u;
                        v_151 = v_150 != 0u;
                        sc_6 = v_151;
                    } else {
                        sc_6 = v_149;
                    }
                    if (sc_6) {
                        cond_5 = BitsToFloat_ret;
                    } else {
                        v_152 = max(BitsToFloat_ret, 0.0f);
                        cond_5 = v_152;
                    }
                    ApplyUnary_ret_2 = cond_5;
                    ApplyUnary_returned = true;
                    break;
                }
                case 11u:
                {
                    v_153 = BitsToFloat_ret * 0.70710677f;
                    while (true) {
                        v_154 = abs(v_153);
                        v_155 = v_154 >= 3.9f;
                        if (v_155) {
                            v_156 = v_153 < 0.0f;
                            if (v_156) {
                                cond_6 = (-1.0f);
                            } else {
                                cond_6 = 1.0f;
                            }
                            ErfF_ret_1 = cond_6;
                            break;
                        }
                        v_157 = v_154 * v_154;
                        t_1 = v_154;
                        s_2 = v_154;
                        n_1 = 0u;
                        while (true) {
                            v_158 = n_1 < 80u;
                            if (!(v_158)) {
                                s_3 = s_2;
                                break;
                            }
                            v_159 = 2.0f * v_157;
                            v_160 = t_1 * v_159;
                            v_161 = 2u * n_1;
                            v_162 = v_161 + 3u;
                            v_163 = float(v_162);
                            v_164 = v_160 / v_163;
                            v_165 = s_2 + v_164;
                            v_166 = v_165 * (1e-08f);
                            v_167 = v_164 < v_166;
                            if (v_167) {
                                s_3 = v_165;
                                break;
                            }
                            v_168 = n_1 + 1u;
                            t_1 = v_164;
                            s_2 = v_165;
                            n_1 = v_168;
                        }
                        v_169 = -v_157;
                        v_170 = exp(v_169);
                        v_171 = 1.1283792f * v_170;
                        v_172 = v_171 * s_3;
                        v_173 = v_153 < 0.0f;
                        if (v_173) {
                            v_174 = -v_172;
                            cond_7 = v_174;
                        } else {
                            cond_7 = v_172;
                        }
                        ErfF_ret_1 = cond_7;
                        break;
                    }
                    v_175 = 1.0f + ErfF_ret_1;
                    v_176 = BitsToFloat_ret * 0.5f;
                    v_177 = v_176 * v_175;
                    ApplyUnary_ret_2 = v_177;
                    ApplyUnary_returned = true;
                    break;
                }
                case 12u:
                {
                    v_178 = BitsToFloat_ret * BitsToFloat_ret;
                    v_179 = v_178 * BitsToFloat_ret;
                    v_180 = 0.044715f * v_179;
                    v_181 = BitsToFloat_ret + v_180;
                    v_182 = 0.7978846f * v_181;
                    v_183 = abs(v_182);
                    v_184 = min(v_183, 20.0f);
                    v_185 = ((-2.0f)) * v_184;
                    v_186 = exp(v_185);
                    v_187 = 1.0f - v_186;
                    v_188 = 1.0f + v_186;
                    v_189 = v_187 / v_188;
                    v_190 = v_182 < 0.0f;
                    if (v_190) {
                        v_191 = -v_189;
                        cond_8 = v_191;
                    } else {
                        v_192 = as_type<uint>(v_182);
                        v_193 = v_192 & 2139095040u;
                        v_194 = v_193 == 2139095040u;
                        if (v_194) {
                            v_195 = v_192 & 8388607u;
                            v_196 = v_195 != 0u;
                            sc_7 = v_196;
                        } else {
                            sc_7 = v_194;
                        }
                        if (sc_7) {
                            cond_9 = v_182;
                        } else {
                            cond_9 = v_189;
                        }
                        cond_8 = cond_9;
                    }
                    v_197 = 1.0f + cond_8;
                    v_198 = 0.5f * BitsToFloat_ret;
                    v_199 = v_198 * v_197;
                    ApplyUnary_ret_2 = v_199;
                    ApplyUnary_returned = true;
                    break;
                }
                case 13u:
                {
                    v_200 = -BitsToFloat_ret;
                    v_201 = exp(v_200);
                    v_202 = 1.0f + v_201;
                    v_203 = BitsToFloat_ret / v_202;
                    ApplyUnary_ret_2 = v_203;
                    ApplyUnary_returned = true;
                    break;
                }
                case 14u:
                {
                    v_204 = v_96 * BitsToFloat_ret;
                    v_205 = v_204 + v_97;
                    v_206 = min(1.0f, v_205);
                    v_207 = max(0.0f, v_206);
                    ApplyUnary_ret_2 = v_207;
                    ApplyUnary_returned = true;
                    break;
                }
                case 15u:
                {
                    v_208 = precise::divide(BitsToFloat_ret, 6.0f);
                    v_209 = v_208 + 0.5f;
                    v_210 = min(1.0f, v_209);
                    v_211 = max(0.0f, v_210);
                    v_212 = BitsToFloat_ret * v_211;
                    ApplyUnary_ret_2 = v_212;
                    ApplyUnary_returned = true;
                    break;
                }
                case 16u:
                {
                    v_213 = max(BitsToFloat_ret, v_96);
                    v_214 = min(v_213, v_97);
                    ApplyUnary_ret_2 = v_214;
                    ApplyUnary_returned = true;
                    break;
                }
                case 17u:
                {
                    v_215 = BitsToFloat_ret >= 0.0f;
                    if (v_215) {
                        cond_10 = BitsToFloat_ret;
                    } else {
                        v_216 = v_96 * BitsToFloat_ret;
                        cond_10 = v_216;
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
                if (v_3) {
                    while (true) {
                        v_217 = as_type<uint>(ApplyUnary_ret_3);
                        v_218 = v_217 >> 16u;
                        v_219 = v_218 & 32768u;
                        v_220 = v_217 & 2147483647u;
                        v_221 = v_220 > 2139095040u;
                        if (v_221) {
                            v_222 = v_219 | 32256u;
                            FloatToHalf_ret = v_222;
                            break;
                        }
                        v_223 = v_220 >= 1199566848u;
                        if (v_223) {
                            v_224 = v_219 | 31744u;
                            FloatToHalf_ret = v_224;
                            break;
                        }
                        v_225 = v_220 < 855638017u;
                        if (v_225) {
                            FloatToHalf_ret = v_219;
                            break;
                        }
                        v_226 = v_220 >> 23u;
                        v_227 = v_226 < 113u;
                        if (v_227) {
                            v_228 = v_220 & 8388607u;
                            v_229 = v_228 | 8388608u;
                            v_230 = 126u - v_226;
                            v_231 = v_230 & 31u;
                            v_232 = v_229 >> ((v_231 & 31u));
                            v_233 = 1u << ((v_231 & 31u));
                            v_234 = v_233 - 1u;
                            v_235 = v_229 & v_234;
                            v_236 = v_230 - 1u;
                            v_237 = v_236 & 31u;
                            v_238 = 1u << ((v_237 & 31u));
                            v_239 = v_235 > v_238;
                            if (v_239) {
                                sc_8 = v_239;
                            } else {
                                v_240 = v_235 == v_238;
                                if (v_240) {
                                    v_241 = v_232 & 1u;
                                    v_242 = v_241 != 0u;
                                    sc_9 = v_242;
                                } else {
                                    sc_9 = v_240;
                                }
                                sc_8 = sc_9;
                            }
                            if (sc_8) {
                                v_243 = v_232 + 1u;
                                q = v_243;
                            } else {
                                q = v_232;
                            }
                            v_244 = v_219 | q;
                            FloatToHalf_ret = v_244;
                            break;
                        }
                        v_245 = v_220 & 8388607u;
                        v_246 = v_226 - 112u;
                        v_247 = v_246 << 10u;
                        v_248 = v_245 >> 13u;
                        v_249 = v_247 | v_248;
                        v_250 = v_245 & 8191u;
                        v_251 = v_250 > 4096u;
                        if (v_251) {
                            sc_10 = v_251;
                        } else {
                            v_252 = v_250 == 4096u;
                            if (v_252) {
                                v_253 = v_249 & 1u;
                                v_254 = v_253 != 0u;
                                sc_11 = v_254;
                            } else {
                                sc_11 = v_252;
                            }
                            sc_10 = sc_11;
                        }
                        if (sc_10) {
                            v_255 = v_249 + 1u;
                            q_1 = v_255;
                        } else {
                            q_1 = v_249;
                        }
                        v_256 = v_219 | q_1;
                        FloatToHalf_ret = v_256;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_257 = v_2 == 2u;
                if (v_257) {
                    while (true) {
                        v_258 = as_type<uint>(ApplyUnary_ret_3);
                        v_259 = v_258 & 2139095040u;
                        v_260 = v_259 == 2139095040u;
                        if (v_260) {
                            v_261 = v_258 & 8388607u;
                            v_262 = v_261 != 0u;
                            sc_12 = v_262;
                        } else {
                            sc_12 = v_260;
                        }
                        if (sc_12) {
                            v_263 = v_258 >> 16u;
                            v_264 = v_263 | 64u;
                            v_265 = v_264 & 65535u;
                            FloatToBF16_ret = v_265;
                            break;
                        }
                        v_266 = v_258 + 32767u;
                        v_267 = v_258 >> 16u;
                        v_268 = v_267 & 1u;
                        v_269 = v_266 + v_268;
                        v_270 = v_269 >> 16u;
                        FloatToBF16_ret = v_270;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_271 = as_type<uint>(ApplyUnary_ret_3);
                FloatToBits_ret = v_271;
                break;
            }
            if (v_24) {
                v_272 = TSize_ret * 8u;
                v_273 = l * v_272;
                v_274 = TSize_ret == 2u;
                if (v_274) {
                    cond_11 = 65535u;
                } else {
                    cond_11 = 255u;
                }
                v_275 = v_273 & 31u;
                v_276 = cond_11 << ((v_275 & 31u));
                v_277 = ~v_276;
                v_278 = word & v_277;
                v_279 = FloatToBits_ret << ((v_275 & 31u));
                v_280 = v_279 & v_276;
                v_281 = v_278 | v_280;
                cond_12 = v_281;
            } else {
                cond_12 = FloatToBits_ret;
            }
            ApplyUnary_ret_1 = ApplyUnary_ret_3;
            word_1 = cond_12;
            v_36 = l + 1u;
            ApplyUnary_ret = ApplyUnary_ret_1;
            word = word_1;
            l = v_36;
        }
        v_282 = v_19 * 4u;
        v_283 = v_282 >> 2u;
        UY.data[v_283] = word;
        break;
    }
    return;
}

