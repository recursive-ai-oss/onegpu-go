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

kernel void GemmSplitK(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GS [[buffer(3)]],
    uint3 GemmSplitK_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmSplitK_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1024> As;
    threadgroup array<float, 1024> Bs;
    thread uint3 GemmSplitK_gid = uint3(GemmSplitK_gid_in);
    thread uint3 GemmSplitK_tid = uint3(GemmSplitK_tid_in);
    array<float, 16> acc;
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
    uint v_17;
    uint v_18;
    uint v_19;
    bool v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    bool v_26;
    uint v_27;
    bool v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    float acc0;
    float acc1;
    float acc2;
    float acc3;
    float acc4;
    float acc5;
    float acc6;
    float acc7;
    float acc8;
    float acc9;
    float acc10;
    float acc11;
    float acc12;
    float acc13;
    float acc14;
    float acc15;
    uint k0;
    bool v_42;
    uint i;
    bool v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    bool v_52;
    bool v_53;
    bool sc;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint cond;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    bool v_62;
    bool sc_1;
    bool v_63;
    uint TSize_ret;
    bool v_64;
    bool sc_2;
    bool v_65;
    bool v_66;
    bool v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint LoadBits_ret;
    bool v_71;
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
    uint v_92;
    uint v_93;
    uint v_94;
    bool v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    float v_99;
    float HalfToFloat_ret;
    bool v_100;
    bool v_101;
    float v_102;
    float v_103;
    float v_104;
    uint v_105;
    uint v_106;
    float v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    float v_113;
    float BitsToFloat_ret;
    bool v_114;
    uint v_115;
    float v_116;
    float v_117;
    float v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    bool v_126;
    uint v_127;
    bool v_128;
    bool sc_3;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint cond_1;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    bool v_137;
    bool sc_4;
    bool v_138;
    uint TSize_ret_1;
    bool v_139;
    bool sc_5;
    bool v_140;
    bool v_141;
    bool v_142;
    uint v_143;
    uint v_144;
    uint v_145;
    uint LoadBits_ret_1;
    bool v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    bool v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    float v_174;
    float HalfToFloat_ret_1;
    bool v_175;
    bool v_176;
    float v_177;
    float v_178;
    float v_179;
    uint v_180;
    uint v_181;
    float v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    float v_188;
    float BitsToFloat_ret_1;
    bool v_189;
    uint v_190;
    float v_191;
    float v_192;
    float w;
    uint v_193;
    uint v_194;
    uint v_195;
    float acc0_1;
    float acc1_1;
    float acc2_1;
    float acc3_1;
    float acc4_1;
    float acc5_1;
    float acc6_1;
    float acc7_1;
    float acc8_1;
    float acc9_1;
    float acc10_1;
    float acc11_1;
    float acc12_1;
    float acc13_1;
    float acc14_1;
    float acc15_1;
    uint kk;
    bool v_196;
    uint v_197;
    uint v_198;
    float v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    float v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    float v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    float v_211;
    uint v_212;
    uint v_213;
    float v_214;
    uint v_215;
    float v_216;
    uint v_217;
    float v_218;
    uint v_219;
    float v_220;
    float v_221;
    float v_222;
    float v_223;
    float v_224;
    float v_225;
    float v_226;
    float v_227;
    float v_228;
    float v_229;
    float v_230;
    float v_231;
    float v_232;
    float v_233;
    float v_234;
    float v_235;
    float v_236;
    float v_237;
    float v_238;
    float v_239;
    float v_240;
    float v_241;
    float v_242;
    float v_243;
    float v_244;
    float v_245;
    float v_246;
    float v_247;
    float v_248;
    float v_249;
    float v_250;
    float v_251;
    float v_252;
    uint v_253;
    uint v_254;
    array<float, 16> v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint i_1;
    bool v_260;
    uint j;
    bool v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    bool v_270;
    bool v_271;
    bool sc_6;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    float v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmSplitK_gid;
    v_2 = GemmSplitK_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = gp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = gp.tilesM;
        v_9 = gp.tilesN;
        v_10 = v_8 * v_9;
        v_11 = gp.batch;
        v_12 = v_10 * v_11;
        v_13 = v_7 / v_12;
        v_14 = v_7 % v_12;
        v_15 = v_14 / v_10;
        v_16 = v_14 % v_10;
        v_17 = v_16 / v_9;
        v_18 = v_16 % v_9;
        v_19 = gp.split;
        v_20 = v_13 >= v_19;
        if (v_20) {
            break;
        }
        v_21 = v_2.x;
        v_22 = v_21 % 16u;
        v_23 = v_21 / 16u;
        v_24 = gp.flags;
        v_25 = v_24 & 1u;
        v_26 = v_25 != 0u;
        v_27 = v_24 & 2u;
        v_28 = v_27 != 0u;
        v_29 = gp.oa;
        v_30 = gp.sa;
        v_31 = v_15 * v_30;
        v_32 = v_29 + v_31;
        v_33 = gp.ob;
        v_34 = gp.sb;
        v_35 = v_15 * v_34;
        v_36 = v_33 + v_35;
        v_37 = gp.range;
        v_38 = v_13 * v_37;
        v_39 = gp.k;
        v_40 = v_38 + v_37;
        v_41 = min(v_39, v_40);
        acc0 = 0.0f;
        acc1 = 0.0f;
        acc2 = 0.0f;
        acc3 = 0.0f;
        acc4 = 0.0f;
        acc5 = 0.0f;
        acc6 = 0.0f;
        acc7 = 0.0f;
        acc8 = 0.0f;
        acc9 = 0.0f;
        acc10 = 0.0f;
        acc11 = 0.0f;
        acc12 = 0.0f;
        acc13 = 0.0f;
        acc14 = 0.0f;
        acc15 = 0.0f;
        k0 = v_38;
        while (true) {
            v_42 = k0 < v_41;
            if (!(v_42)) {
                break;
            }
            i = 0u;
            while (true) {
                v_43 = i < 4u;
                if (!(v_43)) {
                    break;
                }
                v_44 = i * 256u;
                v_45 = v_21 + v_44;
                v_46 = v_45 / 16u;
                v_47 = v_45 % 16u;
                v_48 = v_17 * 64u;
                v_49 = v_48 + v_46;
                v_50 = k0 + v_47;
                v_51 = gp.m;
                v_52 = v_49 < v_51;
                if (v_52) {
                    v_53 = v_50 < v_41;
                    sc = v_53;
                } else {
                    sc = v_52;
                }
                if (sc) {
                    v_54 = gp.ty;
                    if (v_26) {
                        v_55 = gp.lda;
                        v_56 = v_50 * v_55;
                        v_57 = v_56 + v_49;
                        cond = v_57;
                    } else {
                        v_58 = gp.lda;
                        v_59 = v_49 * v_58;
                        v_60 = v_59 + v_50;
                        cond = v_60;
                    }
                    v_61 = v_32 + cond;
                    while (true) {
                        v_62 = v_54 == 1u;
                        if (v_62) {
                            sc_1 = v_62;
                        } else {
                            v_63 = v_54 == 2u;
                            sc_1 = v_63;
                        }
                        if (sc_1) {
                            TSize_ret = 2u;
                            break;
                        }
                        v_64 = v_54 == 6u;
                        if (v_64) {
                            sc_2 = v_64;
                        } else {
                            v_65 = v_54 == 7u;
                            sc_2 = v_65;
                        }
                        if (sc_2) {
                            TSize_ret = 1u;
                            break;
                        }
                        v_66 = v_54 == 5u;
                        if (v_66) {
                            TSize_ret = 8u;
                            break;
                        }
                        TSize_ret = 4u;
                        break;
                    }
                    while (true) {
                        v_67 = TSize_ret == 4u;
                        if (v_67) {
                            v_68 = v_61 * 4u;
                            v_69 = v_68 >> 2u;
                            v_70 = GA.data[v_69];
                            LoadBits_ret = v_70;
                            break;
                        }
                        v_71 = TSize_ret == 2u;
                        if (v_71) {
                            v_72 = v_61 >> 1u;
                            v_73 = v_72 * 4u;
                            v_74 = v_73 >> 2u;
                            v_75 = GA.data[v_74];
                            v_76 = v_61 & 1u;
                            v_77 = v_76 * 16u;
                            v_78 = v_77 & 31u;
                            v_79 = v_75 >> ((v_78 & 31u));
                            v_80 = v_79 & 65535u;
                            LoadBits_ret = v_80;
                            break;
                        }
                        v_81 = v_61 >> 2u;
                        v_82 = v_81 * 4u;
                        v_83 = v_82 >> 2u;
                        v_84 = GA.data[v_83];
                        v_85 = v_61 & 3u;
                        v_86 = v_85 * 8u;
                        v_87 = v_86 & 31u;
                        v_88 = v_84 >> ((v_87 & 31u));
                        v_89 = v_88 & 255u;
                        LoadBits_ret = v_89;
                        break;
                    }
                    while (true) {
                        if (v_62) {
                            while (true) {
                                v_90 = LoadBits_ret & 32768u;
                                v_91 = v_90 << 16u;
                                v_92 = LoadBits_ret >> 10u;
                                v_93 = v_92 & 31u;
                                v_94 = LoadBits_ret & 1023u;
                                v_95 = v_93 == 31u;
                                if (v_95) {
                                    v_96 = v_91 | 2139095040u;
                                    v_97 = v_94 << 13u;
                                    v_98 = v_96 | v_97;
                                    v_99 = as_type<float>(v_98);
                                    HalfToFloat_ret = v_99;
                                    break;
                                }
                                v_100 = v_93 == 0u;
                                if (v_100) {
                                    v_101 = v_94 == 0u;
                                    if (v_101) {
                                        v_102 = as_type<float>(v_91);
                                        HalfToFloat_ret = v_102;
                                        break;
                                    }
                                    v_103 = float(v_94);
                                    v_104 = v_103 * (5.9604645e-08f);
                                    v_105 = as_type<uint>(v_104);
                                    v_106 = v_105 | v_91;
                                    v_107 = as_type<float>(v_106);
                                    HalfToFloat_ret = v_107;
                                    break;
                                }
                                v_108 = v_93 + 112u;
                                v_109 = v_108 << 23u;
                                v_110 = v_91 | v_109;
                                v_111 = v_94 << 13u;
                                v_112 = v_110 | v_111;
                                v_113 = as_type<float>(v_112);
                                HalfToFloat_ret = v_113;
                                break;
                            }
                            BitsToFloat_ret = HalfToFloat_ret;
                            break;
                        }
                        v_114 = v_54 == 2u;
                        if (v_114) {
                            v_115 = LoadBits_ret << 16u;
                            v_116 = as_type<float>(v_115);
                            BitsToFloat_ret = v_116;
                            break;
                        }
                        v_117 = as_type<float>(LoadBits_ret);
                        BitsToFloat_ret = v_117;
                        break;
                    }
                    v_118 = BitsToFloat_ret;
                } else {
                    v_118 = 0.0f;
                }
                v_119 = v_46 * 16u;
                v_120 = v_119 + v_47;
                As[v_120] = v_118;
                v_121 = v_45 / 64u;
                v_122 = v_45 % 64u;
                v_123 = k0 + v_121;
                v_124 = v_18 * 64u;
                v_125 = v_124 + v_122;
                v_126 = v_123 < v_41;
                if (v_126) {
                    v_127 = gp.n;
                    v_128 = v_125 < v_127;
                    sc_3 = v_128;
                } else {
                    sc_3 = v_126;
                }
                if (sc_3) {
                    v_129 = gp.ty;
                    if (v_28) {
                        v_130 = gp.ldb;
                        v_131 = v_125 * v_130;
                        v_132 = v_131 + v_123;
                        cond_1 = v_132;
                    } else {
                        v_133 = gp.ldb;
                        v_134 = v_123 * v_133;
                        v_135 = v_134 + v_125;
                        cond_1 = v_135;
                    }
                    v_136 = v_36 + cond_1;
                    while (true) {
                        v_137 = v_129 == 1u;
                        if (v_137) {
                            sc_4 = v_137;
                        } else {
                            v_138 = v_129 == 2u;
                            sc_4 = v_138;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_139 = v_129 == 6u;
                        if (v_139) {
                            sc_5 = v_139;
                        } else {
                            v_140 = v_129 == 7u;
                            sc_5 = v_140;
                        }
                        if (sc_5) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_141 = v_129 == 5u;
                        if (v_141) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    while (true) {
                        v_142 = TSize_ret_1 == 4u;
                        if (v_142) {
                            v_143 = v_136 * 4u;
                            v_144 = v_143 >> 2u;
                            v_145 = GB.data[v_144];
                            LoadBits_ret_1 = v_145;
                            break;
                        }
                        v_146 = TSize_ret_1 == 2u;
                        if (v_146) {
                            v_147 = v_136 >> 1u;
                            v_148 = v_147 * 4u;
                            v_149 = v_148 >> 2u;
                            v_150 = GB.data[v_149];
                            v_151 = v_136 & 1u;
                            v_152 = v_151 * 16u;
                            v_153 = v_152 & 31u;
                            v_154 = v_150 >> ((v_153 & 31u));
                            v_155 = v_154 & 65535u;
                            LoadBits_ret_1 = v_155;
                            break;
                        }
                        v_156 = v_136 >> 2u;
                        v_157 = v_156 * 4u;
                        v_158 = v_157 >> 2u;
                        v_159 = GB.data[v_158];
                        v_160 = v_136 & 3u;
                        v_161 = v_160 * 8u;
                        v_162 = v_161 & 31u;
                        v_163 = v_159 >> ((v_162 & 31u));
                        v_164 = v_163 & 255u;
                        LoadBits_ret_1 = v_164;
                        break;
                    }
                    while (true) {
                        if (v_137) {
                            while (true) {
                                v_165 = LoadBits_ret_1 & 32768u;
                                v_166 = v_165 << 16u;
                                v_167 = LoadBits_ret_1 >> 10u;
                                v_168 = v_167 & 31u;
                                v_169 = LoadBits_ret_1 & 1023u;
                                v_170 = v_168 == 31u;
                                if (v_170) {
                                    v_171 = v_166 | 2139095040u;
                                    v_172 = v_169 << 13u;
                                    v_173 = v_171 | v_172;
                                    v_174 = as_type<float>(v_173);
                                    HalfToFloat_ret_1 = v_174;
                                    break;
                                }
                                v_175 = v_168 == 0u;
                                if (v_175) {
                                    v_176 = v_169 == 0u;
                                    if (v_176) {
                                        v_177 = as_type<float>(v_166);
                                        HalfToFloat_ret_1 = v_177;
                                        break;
                                    }
                                    v_178 = float(v_169);
                                    v_179 = v_178 * (5.9604645e-08f);
                                    v_180 = as_type<uint>(v_179);
                                    v_181 = v_180 | v_166;
                                    v_182 = as_type<float>(v_181);
                                    HalfToFloat_ret_1 = v_182;
                                    break;
                                }
                                v_183 = v_168 + 112u;
                                v_184 = v_183 << 23u;
                                v_185 = v_166 | v_184;
                                v_186 = v_169 << 13u;
                                v_187 = v_185 | v_186;
                                v_188 = as_type<float>(v_187);
                                HalfToFloat_ret_1 = v_188;
                                break;
                            }
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_189 = v_129 == 2u;
                        if (v_189) {
                            v_190 = LoadBits_ret_1 << 16u;
                            v_191 = as_type<float>(v_190);
                            BitsToFloat_ret_1 = v_191;
                            break;
                        }
                        v_192 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret_1 = v_192;
                        break;
                    }
                    w = BitsToFloat_ret_1;
                } else {
                    w = 0.0f;
                }
                v_193 = v_121 * 64u;
                v_194 = v_193 + v_122;
                Bs[v_194] = w;
                v_195 = i + 1u;
                i = v_195;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            acc0_1 = acc0;
            acc1_1 = acc1;
            acc2_1 = acc2;
            acc3_1 = acc3;
            acc4_1 = acc4;
            acc5_1 = acc5;
            acc6_1 = acc6;
            acc7_1 = acc7;
            acc8_1 = acc8;
            acc9_1 = acc9;
            acc10_1 = acc10;
            acc11_1 = acc11;
            acc12_1 = acc12;
            acc13_1 = acc13;
            acc14_1 = acc14;
            acc15_1 = acc15;
            kk = 0u;
            while (true) {
                v_196 = kk < 16u;
                if (!(v_196)) {
                    break;
                }
                v_197 = v_23 * 16u;
                v_198 = v_197 + kk;
                v_199 = As[v_198];
                v_200 = v_23 + 16u;
                v_201 = v_200 * 16u;
                v_202 = v_201 + kk;
                v_203 = As[v_202];
                v_204 = v_23 + 32u;
                v_205 = v_204 * 16u;
                v_206 = v_205 + kk;
                v_207 = As[v_206];
                v_208 = v_23 + 48u;
                v_209 = v_208 * 16u;
                v_210 = v_209 + kk;
                v_211 = As[v_210];
                v_212 = kk * 64u;
                v_213 = v_212 + v_22;
                v_214 = Bs[v_213];
                v_215 = v_213 + 16u;
                v_216 = Bs[v_215];
                v_217 = v_213 + 32u;
                v_218 = Bs[v_217];
                v_219 = v_213 + 48u;
                v_220 = Bs[v_219];
                v_221 = v_199 * v_214;
                v_222 = acc0_1 + v_221;
                v_223 = v_199 * v_216;
                v_224 = acc1_1 + v_223;
                v_225 = v_199 * v_218;
                v_226 = acc2_1 + v_225;
                v_227 = v_199 * v_220;
                v_228 = acc3_1 + v_227;
                v_229 = v_203 * v_214;
                v_230 = acc4_1 + v_229;
                v_231 = v_203 * v_216;
                v_232 = acc5_1 + v_231;
                v_233 = v_203 * v_218;
                v_234 = acc6_1 + v_233;
                v_235 = v_203 * v_220;
                v_236 = acc7_1 + v_235;
                v_237 = v_207 * v_214;
                v_238 = acc8_1 + v_237;
                v_239 = v_207 * v_216;
                v_240 = acc9_1 + v_239;
                v_241 = v_207 * v_218;
                v_242 = acc10_1 + v_241;
                v_243 = v_207 * v_220;
                v_244 = acc11_1 + v_243;
                v_245 = v_211 * v_214;
                v_246 = acc12_1 + v_245;
                v_247 = v_211 * v_216;
                v_248 = acc13_1 + v_247;
                v_249 = v_211 * v_218;
                v_250 = acc14_1 + v_249;
                v_251 = v_211 * v_220;
                v_252 = acc15_1 + v_251;
                v_253 = kk + 1u;
                acc0_1 = v_222;
                acc1_1 = v_224;
                acc2_1 = v_226;
                acc3_1 = v_228;
                acc4_1 = v_230;
                acc5_1 = v_232;
                acc6_1 = v_234;
                acc7_1 = v_236;
                acc8_1 = v_238;
                acc9_1 = v_240;
                acc10_1 = v_242;
                acc11_1 = v_244;
                acc12_1 = v_246;
                acc13_1 = v_248;
                acc14_1 = v_250;
                acc15_1 = v_252;
                kk = v_253;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_254 = k0 + 16u;
            acc0 = acc0_1;
            acc1 = acc1_1;
            acc2 = acc2_1;
            acc3 = acc3_1;
            acc4 = acc4_1;
            acc5 = acc5_1;
            acc6 = acc6_1;
            acc7 = acc7_1;
            acc8 = acc8_1;
            acc9 = acc9_1;
            acc10 = acc10_1;
            acc11 = acc11_1;
            acc12 = acc12_1;
            acc13 = acc13_1;
            acc14 = acc14_1;
            acc15 = acc15_1;
            k0 = v_254;
        }
        v_255 = array<float, 16>{acc0, acc1, acc2, acc3, acc4, acc5, acc6, acc7, acc8, acc9, acc10, acc11, acc12, acc13, acc14, acc15};
        acc = v_255;
        v_256 = gp.m;
        v_257 = v_11 * v_256;
        v_258 = gp.n;
        v_259 = v_257 * v_258;
        i_1 = 0u;
        while (true) {
            v_260 = i_1 < 4u;
            if (!(v_260)) {
                break;
            }
            j = 0u;
            while (true) {
                v_261 = j < 4u;
                if (!(v_261)) {
                    break;
                }
                v_262 = v_17 * 64u;
                v_263 = v_262 + v_23;
                v_264 = 16u * i_1;
                v_265 = v_263 + v_264;
                v_266 = v_18 * 64u;
                v_267 = v_266 + v_22;
                v_268 = 16u * j;
                v_269 = v_267 + v_268;
                v_270 = v_265 < v_256;
                if (v_270) {
                    v_271 = v_269 < v_258;
                    sc_6 = v_271;
                } else {
                    sc_6 = v_270;
                }
                if (sc_6) {
                    v_272 = v_13 * v_259;
                    v_273 = v_15 * v_256;
                    v_274 = v_273 + v_265;
                    v_275 = v_274 * v_258;
                    v_276 = v_272 + v_275;
                    v_277 = v_276 + v_269;
                    v_278 = v_277 * 4u;
                    v_279 = v_278 >> 2u;
                    v_280 = i_1 * 4u;
                    v_281 = v_280 + j;
                    v_282 = acc[v_281];
                    v_283 = as_type<uint>(v_282);
                    GS.data[v_279] = v_283;
                }
                v_284 = j + 1u;
                j = v_284;
            }
            v_285 = i_1 + 1u;
            i_1 = v_285;
        }
        break;
    }
    return;
}

