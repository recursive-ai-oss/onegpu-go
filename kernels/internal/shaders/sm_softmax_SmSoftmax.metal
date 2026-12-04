// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct SoftmaxParams_mem {
    uint ty;
    uint xoff;
    uint ooff;
    uint rows;
    uint len;
    uint inner;
    uint isLog;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(SoftmaxParams_mem) == 32, "SoftmaxParams_mem size");
static_assert(__builtin_offsetof(SoftmaxParams_mem, ty) == 0, "SoftmaxParams_mem.ty offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, xoff) == 4, "SoftmaxParams_mem.xoff offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, ooff) == 8, "SoftmaxParams_mem.ooff offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, rows) == 12, "SoftmaxParams_mem.rows offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, len) == 16, "SoftmaxParams_mem.len offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, inner) == 20, "SoftmaxParams_mem.inner offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, isLog) == 24, "SoftmaxParams_mem.isLog offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, gridX) == 28, "SoftmaxParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void SmSoftmax(
    constant SoftmaxParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& SX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& SO [[buffer(2)]],
    uint3 SmSoftmax_gid_in [[threadgroup_position_in_grid]],
    uint3 SmSoftmax_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 256> ssh;
    thread uint3 SmSoftmax_gid = uint3(SmSoftmax_gid_in);
    thread uint3 SmSoftmax_tid = uint3(SmSoftmax_tid_in);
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
    bool v_10;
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
    float m;
    uint k;
    bool v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    bool v_27;
    bool sc;
    bool v_28;
    uint TSize_ret;
    bool v_29;
    bool sc_1;
    bool v_30;
    bool v_31;
    bool v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint LoadBits_ret;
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
    bool v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    float v_64;
    float HalfToFloat_ret;
    bool v_65;
    bool v_66;
    float v_67;
    float v_68;
    float v_69;
    uint v_70;
    uint v_71;
    float v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    float v_78;
    float BitsToFloat_ret;
    bool v_79;
    uint v_80;
    float v_81;
    float v_82;
    uint v_83;
    uint v_84;
    bool v_85;
    uint v_86;
    bool v_87;
    bool sc_2;
    float cond;
    uint v_88;
    uint v_89;
    bool v_90;
    uint v_91;
    bool v_92;
    bool sc_3;
    float cond_1;
    float v_93;
    uint v_94;
    uint s;
    bool v_95;
    bool v_96;
    float v_97;
    uint v_98;
    float v_99;
    uint v_100;
    uint v_101;
    bool v_102;
    uint v_103;
    bool v_104;
    bool sc_4;
    float cond_2;
    uint v_105;
    uint v_106;
    bool v_107;
    uint v_108;
    bool v_109;
    bool sc_5;
    float cond_3;
    float v_110;
    uint v_111;
    float v_112;
    uint v_113;
    uint v_114;
    bool v_115;
    uint v_116;
    bool v_117;
    bool sc_6;
    bool sc_7;
    uint v_118;
    bool v_119;
    float cond_4;
    float s_1;
    uint k_1;
    bool v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    bool v_124;
    bool sc_8;
    bool v_125;
    uint TSize_ret_1;
    bool v_126;
    bool sc_9;
    bool v_127;
    bool v_128;
    bool v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint LoadBits_ret_1;
    bool v_133;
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
    uint v_144;
    uint v_145;
    uint v_146;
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
    bool v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    float v_161;
    float HalfToFloat_ret_1;
    bool v_162;
    bool v_163;
    float v_164;
    float v_165;
    float v_166;
    uint v_167;
    uint v_168;
    float v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    float v_175;
    float BitsToFloat_ret_1;
    bool v_176;
    uint v_177;
    float v_178;
    float v_179;
    float v_180;
    float v_181;
    float v_182;
    uint v_183;
    uint s_2;
    bool v_184;
    bool v_185;
    float v_186;
    uint v_187;
    float v_188;
    float v_189;
    uint v_190;
    float v_191;
    float v_192;
    uint v_193;
    bool v_194;
    bool sc_10;
    bool v_195;
    uint TSize_ret_2;
    bool v_196;
    bool sc_11;
    bool v_197;
    bool v_198;
    bool v_199;
    uint v_200;
    uint k_2;
    bool v_201;
    uint word;
    uint l;
    bool v_202;
    bool v_203;
    uint v_204;
    uint v_205;
    bool sc_12;
    bool v_206;
    uint TSize_ret_3;
    bool v_207;
    bool sc_13;
    bool v_208;
    bool v_209;
    bool v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint LoadBits_ret_2;
    bool v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint v_224;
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
    uint v_236;
    uint v_237;
    bool v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    float v_242;
    float HalfToFloat_ret_2;
    bool v_243;
    bool v_244;
    float v_245;
    float v_246;
    float v_247;
    uint v_248;
    uint v_249;
    float v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    float v_256;
    float BitsToFloat_ret_2;
    bool v_257;
    uint v_258;
    float v_259;
    float v_260;
    float v_261;
    uint v_262;
    bool v_263;
    float v_264;
    float cond_5;
    float v_265;
    float v_266;
    float r;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    bool v_271;
    uint v_272;
    uint FloatToHalf_ret;
    bool v_273;
    uint v_274;
    bool v_275;
    uint v_276;
    bool v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    bool v_289;
    bool sc_14;
    bool v_290;
    uint v_291;
    bool v_292;
    bool sc_15;
    uint v_293;
    uint q;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    bool v_301;
    bool sc_16;
    bool v_302;
    uint v_303;
    bool v_304;
    bool sc_17;
    uint v_305;
    uint q_1;
    uint v_306;
    uint FloatToBits_ret;
    bool v_307;
    uint v_308;
    uint v_309;
    bool v_310;
    uint v_311;
    bool v_312;
    bool sc_18;
    uint v_313;
    uint v_314;
    uint v_315;
    uint FloatToBF16_ret;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint k_3;
    bool v_331;
    bool v_332;
    uint v_333;
    uint v_334;
    bool sc_19;
    bool v_335;
    uint TSize_ret_4;
    bool v_336;
    bool sc_20;
    bool v_337;
    bool v_338;
    bool v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint LoadBits_ret_3;
    bool v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    bool v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    float v_371;
    float HalfToFloat_ret_3;
    bool v_372;
    bool v_373;
    float v_374;
    float v_375;
    float v_376;
    uint v_377;
    uint v_378;
    float v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    float v_385;
    float BitsToFloat_ret_3;
    bool v_386;
    uint v_387;
    float v_388;
    float v_389;
    float v_390;
    uint v_391;
    bool v_392;
    float v_393;
    float cond_6;
    float v_394;
    float v_395;
    float r_1;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    uint v_401;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = SmSoftmax_gid;
    v_2 = SmSoftmax_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = sp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_2.x;
        v_9 = sp.rows;
        v_10 = v_7 >= v_9;
        if (v_10) {
            break;
        }
        v_11 = sp.xoff;
        v_12 = sp.inner;
        v_13 = v_7 / v_12;
        v_14 = sp.len;
        v_15 = v_13 * v_14;
        v_16 = v_15 * v_12;
        v_17 = v_11 + v_16;
        v_18 = v_7 % v_12;
        v_19 = v_17 + v_18;
        v_20 = sp.ooff;
        v_21 = v_20 + v_16;
        v_22 = v_21 + v_18;
        m = as_type<float>(4286578688u);
        k = v_8;
        while (true) {
            v_23 = k < v_14;
            if (!(v_23)) {
                break;
            }
            v_24 = sp.ty;
            v_25 = k * v_12;
            v_26 = v_19 + v_25;
            while (true) {
                v_27 = v_24 == 1u;
                if (v_27) {
                    sc = v_27;
                } else {
                    v_28 = v_24 == 2u;
                    sc = v_28;
                }
                if (sc) {
                    TSize_ret = 2u;
                    break;
                }
                v_29 = v_24 == 6u;
                if (v_29) {
                    sc_1 = v_29;
                } else {
                    v_30 = v_24 == 7u;
                    sc_1 = v_30;
                }
                if (sc_1) {
                    TSize_ret = 1u;
                    break;
                }
                v_31 = v_24 == 5u;
                if (v_31) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_32 = TSize_ret == 4u;
                if (v_32) {
                    v_33 = v_26 * 4u;
                    v_34 = v_33 >> 2u;
                    v_35 = SX.data[v_34];
                    LoadBits_ret = v_35;
                    break;
                }
                v_36 = TSize_ret == 2u;
                if (v_36) {
                    v_37 = v_26 >> 1u;
                    v_38 = v_37 * 4u;
                    v_39 = v_38 >> 2u;
                    v_40 = SX.data[v_39];
                    v_41 = v_26 & 1u;
                    v_42 = v_41 * 16u;
                    v_43 = v_42 & 31u;
                    v_44 = v_40 >> ((v_43 & 31u));
                    v_45 = v_44 & 65535u;
                    LoadBits_ret = v_45;
                    break;
                }
                v_46 = v_26 >> 2u;
                v_47 = v_46 * 4u;
                v_48 = v_47 >> 2u;
                v_49 = SX.data[v_48];
                v_50 = v_26 & 3u;
                v_51 = v_50 * 8u;
                v_52 = v_51 & 31u;
                v_53 = v_49 >> ((v_52 & 31u));
                v_54 = v_53 & 255u;
                LoadBits_ret = v_54;
                break;
            }
            while (true) {
                if (v_27) {
                    while (true) {
                        v_55 = LoadBits_ret & 32768u;
                        v_56 = v_55 << 16u;
                        v_57 = LoadBits_ret >> 10u;
                        v_58 = v_57 & 31u;
                        v_59 = LoadBits_ret & 1023u;
                        v_60 = v_58 == 31u;
                        if (v_60) {
                            v_61 = v_56 | 2139095040u;
                            v_62 = v_59 << 13u;
                            v_63 = v_61 | v_62;
                            v_64 = as_type<float>(v_63);
                            HalfToFloat_ret = v_64;
                            break;
                        }
                        v_65 = v_58 == 0u;
                        if (v_65) {
                            v_66 = v_59 == 0u;
                            if (v_66) {
                                v_67 = as_type<float>(v_56);
                                HalfToFloat_ret = v_67;
                                break;
                            }
                            v_68 = float(v_59);
                            v_69 = v_68 * (5.9604645e-08f);
                            v_70 = as_type<uint>(v_69);
                            v_71 = v_70 | v_56;
                            v_72 = as_type<float>(v_71);
                            HalfToFloat_ret = v_72;
                            break;
                        }
                        v_73 = v_58 + 112u;
                        v_74 = v_73 << 23u;
                        v_75 = v_56 | v_74;
                        v_76 = v_59 << 13u;
                        v_77 = v_75 | v_76;
                        v_78 = as_type<float>(v_77);
                        HalfToFloat_ret = v_78;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_79 = v_24 == 2u;
                if (v_79) {
                    v_80 = LoadBits_ret << 16u;
                    v_81 = as_type<float>(v_80);
                    BitsToFloat_ret = v_81;
                    break;
                }
                v_82 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_82;
                break;
            }
            v_83 = as_type<uint>(m);
            v_84 = v_83 & 2139095040u;
            v_85 = v_84 == 2139095040u;
            if (v_85) {
                v_86 = v_83 & 8388607u;
                v_87 = v_86 != 0u;
                sc_2 = v_87;
            } else {
                sc_2 = v_85;
            }
            if (sc_2) {
                cond = m;
            } else {
                v_88 = as_type<uint>(BitsToFloat_ret);
                v_89 = v_88 & 2139095040u;
                v_90 = v_89 == 2139095040u;
                if (v_90) {
                    v_91 = v_88 & 8388607u;
                    v_92 = v_91 != 0u;
                    sc_3 = v_92;
                } else {
                    sc_3 = v_90;
                }
                if (sc_3) {
                    cond_1 = BitsToFloat_ret;
                } else {
                    v_93 = max(m, BitsToFloat_ret);
                    cond_1 = v_93;
                }
                cond = cond_1;
            }
            v_94 = k + 256u;
            m = cond;
            k = v_94;
        }
        ssh[v_8] = m;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_95 = s > 0u;
            if (!(v_95)) {
                break;
            }
            v_96 = v_8 < s;
            if (v_96) {
                v_97 = ssh[v_8];
                v_98 = v_8 + s;
                v_99 = ssh[v_98];
                v_100 = as_type<uint>(v_97);
                v_101 = v_100 & 2139095040u;
                v_102 = v_101 == 2139095040u;
                if (v_102) {
                    v_103 = v_100 & 8388607u;
                    v_104 = v_103 != 0u;
                    sc_4 = v_104;
                } else {
                    sc_4 = v_102;
                }
                if (sc_4) {
                    cond_2 = v_97;
                } else {
                    v_105 = as_type<uint>(v_99);
                    v_106 = v_105 & 2139095040u;
                    v_107 = v_106 == 2139095040u;
                    if (v_107) {
                        v_108 = v_105 & 8388607u;
                        v_109 = v_108 != 0u;
                        sc_5 = v_109;
                    } else {
                        sc_5 = v_107;
                    }
                    if (sc_5) {
                        cond_3 = v_99;
                    } else {
                        v_110 = max(v_97, v_99);
                        cond_3 = v_110;
                    }
                    cond_2 = cond_3;
                }
                ssh[v_8] = cond_2;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_111 = s >> 1u;
            s = v_111;
        }
        v_112 = ssh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_113 = as_type<uint>(v_112);
        v_114 = v_113 & 2139095040u;
        v_115 = v_114 == 2139095040u;
        if (v_115) {
            v_116 = v_113 & 8388607u;
            v_117 = v_116 != 0u;
            sc_6 = v_117;
        } else {
            sc_6 = v_115;
        }
        if (sc_6) {
            sc_7 = sc_6;
        } else {
            v_118 = v_113 & 2147483647u;
            v_119 = v_118 == 2139095040u;
            sc_7 = v_119;
        }
        if (sc_7) {
            cond_4 = 0.0f;
        } else {
            cond_4 = v_112;
        }
        s_1 = 0.0f;
        k_1 = v_8;
        while (true) {
            v_120 = k_1 < v_14;
            if (!(v_120)) {
                break;
            }
            v_121 = sp.ty;
            v_122 = k_1 * v_12;
            v_123 = v_19 + v_122;
            while (true) {
                v_124 = v_121 == 1u;
                if (v_124) {
                    sc_8 = v_124;
                } else {
                    v_125 = v_121 == 2u;
                    sc_8 = v_125;
                }
                if (sc_8) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_126 = v_121 == 6u;
                if (v_126) {
                    sc_9 = v_126;
                } else {
                    v_127 = v_121 == 7u;
                    sc_9 = v_127;
                }
                if (sc_9) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_128 = v_121 == 5u;
                if (v_128) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_129 = TSize_ret_1 == 4u;
                if (v_129) {
                    v_130 = v_123 * 4u;
                    v_131 = v_130 >> 2u;
                    v_132 = SX.data[v_131];
                    LoadBits_ret_1 = v_132;
                    break;
                }
                v_133 = TSize_ret_1 == 2u;
                if (v_133) {
                    v_134 = v_123 >> 1u;
                    v_135 = v_134 * 4u;
                    v_136 = v_135 >> 2u;
                    v_137 = SX.data[v_136];
                    v_138 = v_123 & 1u;
                    v_139 = v_138 * 16u;
                    v_140 = v_139 & 31u;
                    v_141 = v_137 >> ((v_140 & 31u));
                    v_142 = v_141 & 65535u;
                    LoadBits_ret_1 = v_142;
                    break;
                }
                v_143 = v_123 >> 2u;
                v_144 = v_143 * 4u;
                v_145 = v_144 >> 2u;
                v_146 = SX.data[v_145];
                v_147 = v_123 & 3u;
                v_148 = v_147 * 8u;
                v_149 = v_148 & 31u;
                v_150 = v_146 >> ((v_149 & 31u));
                v_151 = v_150 & 255u;
                LoadBits_ret_1 = v_151;
                break;
            }
            while (true) {
                if (v_124) {
                    while (true) {
                        v_152 = LoadBits_ret_1 & 32768u;
                        v_153 = v_152 << 16u;
                        v_154 = LoadBits_ret_1 >> 10u;
                        v_155 = v_154 & 31u;
                        v_156 = LoadBits_ret_1 & 1023u;
                        v_157 = v_155 == 31u;
                        if (v_157) {
                            v_158 = v_153 | 2139095040u;
                            v_159 = v_156 << 13u;
                            v_160 = v_158 | v_159;
                            v_161 = as_type<float>(v_160);
                            HalfToFloat_ret_1 = v_161;
                            break;
                        }
                        v_162 = v_155 == 0u;
                        if (v_162) {
                            v_163 = v_156 == 0u;
                            if (v_163) {
                                v_164 = as_type<float>(v_153);
                                HalfToFloat_ret_1 = v_164;
                                break;
                            }
                            v_165 = float(v_156);
                            v_166 = v_165 * (5.9604645e-08f);
                            v_167 = as_type<uint>(v_166);
                            v_168 = v_167 | v_153;
                            v_169 = as_type<float>(v_168);
                            HalfToFloat_ret_1 = v_169;
                            break;
                        }
                        v_170 = v_155 + 112u;
                        v_171 = v_170 << 23u;
                        v_172 = v_153 | v_171;
                        v_173 = v_156 << 13u;
                        v_174 = v_172 | v_173;
                        v_175 = as_type<float>(v_174);
                        HalfToFloat_ret_1 = v_175;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_176 = v_121 == 2u;
                if (v_176) {
                    v_177 = LoadBits_ret_1 << 16u;
                    v_178 = as_type<float>(v_177);
                    BitsToFloat_ret_1 = v_178;
                    break;
                }
                v_179 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_179;
                break;
            }
            v_180 = BitsToFloat_ret_1 - cond_4;
            v_181 = exp(v_180);
            v_182 = s_1 + v_181;
            v_183 = k_1 + 256u;
            s_1 = v_182;
            k_1 = v_183;
        }
        ssh[v_8] = s_1;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s_2 = 128u;
        while (true) {
            v_184 = s_2 > 0u;
            if (!(v_184)) {
                break;
            }
            v_185 = v_8 < s_2;
            if (v_185) {
                v_186 = ssh[v_8];
                v_187 = v_8 + s_2;
                v_188 = ssh[v_187];
                v_189 = v_186 + v_188;
                ssh[v_8] = v_189;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_190 = s_2 >> 1u;
            s_2 = v_190;
        }
        v_191 = ssh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_192 = log(v_191);
        v_193 = sp.ty;
        while (true) {
            v_194 = v_193 == 1u;
            if (v_194) {
                sc_10 = v_194;
            } else {
                v_195 = v_193 == 2u;
                sc_10 = v_195;
            }
            if (sc_10) {
                TSize_ret_2 = 2u;
                break;
            }
            v_196 = v_193 == 6u;
            if (v_196) {
                sc_11 = v_196;
            } else {
                v_197 = v_193 == 7u;
                sc_11 = v_197;
            }
            if (sc_11) {
                TSize_ret_2 = 1u;
                break;
            }
            v_198 = v_193 == 5u;
            if (v_198) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        v_199 = TSize_ret_2 == 2u;
        if (v_199) {
            v_200 = 2u * v_8;
            k_2 = v_200;
            while (true) {
                v_201 = k_2 < v_14;
                if (!(v_201)) {
                    break;
                }
                word = 0u;
                l = 0u;
                while (true) {
                    v_202 = l < 2u;
                    if (!(v_202)) {
                        break;
                    }
                    v_203 = !sc_7;
                    if (v_203) {
                        v_204 = v_19 + k_2;
                        v_205 = v_204 + l;
                        while (true) {
                            if (v_194) {
                                sc_12 = v_194;
                            } else {
                                v_206 = v_193 == 2u;
                                sc_12 = v_206;
                            }
                            if (sc_12) {
                                TSize_ret_3 = 2u;
                                break;
                            }
                            v_207 = v_193 == 6u;
                            if (v_207) {
                                sc_13 = v_207;
                            } else {
                                v_208 = v_193 == 7u;
                                sc_13 = v_208;
                            }
                            if (sc_13) {
                                TSize_ret_3 = 1u;
                                break;
                            }
                            v_209 = v_193 == 5u;
                            if (v_209) {
                                TSize_ret_3 = 8u;
                                break;
                            }
                            TSize_ret_3 = 4u;
                            break;
                        }
                        while (true) {
                            v_210 = TSize_ret_3 == 4u;
                            if (v_210) {
                                v_211 = v_205 * 4u;
                                v_212 = v_211 >> 2u;
                                v_213 = SX.data[v_212];
                                LoadBits_ret_2 = v_213;
                                break;
                            }
                            v_214 = TSize_ret_3 == 2u;
                            if (v_214) {
                                v_215 = v_205 >> 1u;
                                v_216 = v_215 * 4u;
                                v_217 = v_216 >> 2u;
                                v_218 = SX.data[v_217];
                                v_219 = v_205 & 1u;
                                v_220 = v_219 * 16u;
                                v_221 = v_220 & 31u;
                                v_222 = v_218 >> ((v_221 & 31u));
                                v_223 = v_222 & 65535u;
                                LoadBits_ret_2 = v_223;
                                break;
                            }
                            v_224 = v_205 >> 2u;
                            v_225 = v_224 * 4u;
                            v_226 = v_225 >> 2u;
                            v_227 = SX.data[v_226];
                            v_228 = v_205 & 3u;
                            v_229 = v_228 * 8u;
                            v_230 = v_229 & 31u;
                            v_231 = v_227 >> ((v_230 & 31u));
                            v_232 = v_231 & 255u;
                            LoadBits_ret_2 = v_232;
                            break;
                        }
                        while (true) {
                            if (v_194) {
                                while (true) {
                                    v_233 = LoadBits_ret_2 & 32768u;
                                    v_234 = v_233 << 16u;
                                    v_235 = LoadBits_ret_2 >> 10u;
                                    v_236 = v_235 & 31u;
                                    v_237 = LoadBits_ret_2 & 1023u;
                                    v_238 = v_236 == 31u;
                                    if (v_238) {
                                        v_239 = v_234 | 2139095040u;
                                        v_240 = v_237 << 13u;
                                        v_241 = v_239 | v_240;
                                        v_242 = as_type<float>(v_241);
                                        HalfToFloat_ret_2 = v_242;
                                        break;
                                    }
                                    v_243 = v_236 == 0u;
                                    if (v_243) {
                                        v_244 = v_237 == 0u;
                                        if (v_244) {
                                            v_245 = as_type<float>(v_234);
                                            HalfToFloat_ret_2 = v_245;
                                            break;
                                        }
                                        v_246 = float(v_237);
                                        v_247 = v_246 * (5.9604645e-08f);
                                        v_248 = as_type<uint>(v_247);
                                        v_249 = v_248 | v_234;
                                        v_250 = as_type<float>(v_249);
                                        HalfToFloat_ret_2 = v_250;
                                        break;
                                    }
                                    v_251 = v_236 + 112u;
                                    v_252 = v_251 << 23u;
                                    v_253 = v_234 | v_252;
                                    v_254 = v_237 << 13u;
                                    v_255 = v_253 | v_254;
                                    v_256 = as_type<float>(v_255);
                                    HalfToFloat_ret_2 = v_256;
                                    break;
                                }
                                BitsToFloat_ret_2 = HalfToFloat_ret_2;
                                break;
                            }
                            v_257 = v_193 == 2u;
                            if (v_257) {
                                v_258 = LoadBits_ret_2 << 16u;
                                v_259 = as_type<float>(v_258);
                                BitsToFloat_ret_2 = v_259;
                                break;
                            }
                            v_260 = as_type<float>(LoadBits_ret_2);
                            BitsToFloat_ret_2 = v_260;
                            break;
                        }
                        v_261 = BitsToFloat_ret_2 - cond_4;
                        v_262 = sp.isLog;
                        v_263 = v_262 != 0u;
                        if (v_263) {
                            v_264 = v_261 - v_192;
                            cond_5 = v_264;
                        } else {
                            v_265 = exp(v_261);
                            v_266 = v_265 / v_191;
                            cond_5 = v_266;
                        }
                        r = cond_5;
                    } else {
                        r = as_type<float>(2143289344u);
                    }
                    while (true) {
                        if (v_194) {
                            while (true) {
                                v_267 = as_type<uint>(r);
                                v_268 = v_267 >> 16u;
                                v_269 = v_268 & 32768u;
                                v_270 = v_267 & 2147483647u;
                                v_271 = v_270 > 2139095040u;
                                if (v_271) {
                                    v_272 = v_269 | 32256u;
                                    FloatToHalf_ret = v_272;
                                    break;
                                }
                                v_273 = v_270 >= 1199566848u;
                                if (v_273) {
                                    v_274 = v_269 | 31744u;
                                    FloatToHalf_ret = v_274;
                                    break;
                                }
                                v_275 = v_270 < 855638017u;
                                if (v_275) {
                                    FloatToHalf_ret = v_269;
                                    break;
                                }
                                v_276 = v_270 >> 23u;
                                v_277 = v_276 < 113u;
                                if (v_277) {
                                    v_278 = v_270 & 8388607u;
                                    v_279 = v_278 | 8388608u;
                                    v_280 = 126u - v_276;
                                    v_281 = v_280 & 31u;
                                    v_282 = v_279 >> ((v_281 & 31u));
                                    v_283 = 1u << ((v_281 & 31u));
                                    v_284 = v_283 - 1u;
                                    v_285 = v_279 & v_284;
                                    v_286 = v_280 - 1u;
                                    v_287 = v_286 & 31u;
                                    v_288 = 1u << ((v_287 & 31u));
                                    v_289 = v_285 > v_288;
                                    if (v_289) {
                                        sc_14 = v_289;
                                    } else {
                                        v_290 = v_285 == v_288;
                                        if (v_290) {
                                            v_291 = v_282 & 1u;
                                            v_292 = v_291 != 0u;
                                            sc_15 = v_292;
                                        } else {
                                            sc_15 = v_290;
                                        }
                                        sc_14 = sc_15;
                                    }
                                    if (sc_14) {
                                        v_293 = v_282 + 1u;
                                        q = v_293;
                                    } else {
                                        q = v_282;
                                    }
                                    v_294 = v_269 | q;
                                    FloatToHalf_ret = v_294;
                                    break;
                                }
                                v_295 = v_270 & 8388607u;
                                v_296 = v_276 - 112u;
                                v_297 = v_296 << 10u;
                                v_298 = v_295 >> 13u;
                                v_299 = v_297 | v_298;
                                v_300 = v_295 & 8191u;
                                v_301 = v_300 > 4096u;
                                if (v_301) {
                                    sc_16 = v_301;
                                } else {
                                    v_302 = v_300 == 4096u;
                                    if (v_302) {
                                        v_303 = v_299 & 1u;
                                        v_304 = v_303 != 0u;
                                        sc_17 = v_304;
                                    } else {
                                        sc_17 = v_302;
                                    }
                                    sc_16 = sc_17;
                                }
                                if (sc_16) {
                                    v_305 = v_299 + 1u;
                                    q_1 = v_305;
                                } else {
                                    q_1 = v_299;
                                }
                                v_306 = v_269 | q_1;
                                FloatToHalf_ret = v_306;
                                break;
                            }
                            FloatToBits_ret = FloatToHalf_ret;
                            break;
                        }
                        v_307 = v_193 == 2u;
                        if (v_307) {
                            while (true) {
                                v_308 = as_type<uint>(r);
                                v_309 = v_308 & 2139095040u;
                                v_310 = v_309 == 2139095040u;
                                if (v_310) {
                                    v_311 = v_308 & 8388607u;
                                    v_312 = v_311 != 0u;
                                    sc_18 = v_312;
                                } else {
                                    sc_18 = v_310;
                                }
                                if (sc_18) {
                                    v_313 = v_308 >> 16u;
                                    v_314 = v_313 | 64u;
                                    v_315 = v_314 & 65535u;
                                    FloatToBF16_ret = v_315;
                                    break;
                                }
                                v_316 = v_308 + 32767u;
                                v_317 = v_308 >> 16u;
                                v_318 = v_317 & 1u;
                                v_319 = v_316 + v_318;
                                v_320 = v_319 >> 16u;
                                FloatToBF16_ret = v_320;
                                break;
                            }
                            FloatToBits_ret = FloatToBF16_ret;
                            break;
                        }
                        v_321 = as_type<uint>(r);
                        FloatToBits_ret = v_321;
                        break;
                    }
                    v_322 = 16u * l;
                    v_323 = v_322 & 31u;
                    v_324 = FloatToBits_ret << ((v_323 & 31u));
                    v_325 = word | v_324;
                    v_326 = l + 1u;
                    word = v_325;
                    l = v_326;
                }
                v_327 = v_22 + k_2;
                v_328 = v_327 * 2u;
                v_329 = v_328 >> 2u;
                SO.data[v_329] = word;
                v_330 = k_2 + 512u;
                k_2 = v_330;
            }
            break;
        }
        k_3 = v_8;
        while (true) {
            v_331 = k_3 < v_14;
            if (!(v_331)) {
                break;
            }
            v_332 = !sc_7;
            if (v_332) {
                v_333 = k_3 * v_12;
                v_334 = v_19 + v_333;
                while (true) {
                    if (v_194) {
                        sc_19 = v_194;
                    } else {
                        v_335 = v_193 == 2u;
                        sc_19 = v_335;
                    }
                    if (sc_19) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_336 = v_193 == 6u;
                    if (v_336) {
                        sc_20 = v_336;
                    } else {
                        v_337 = v_193 == 7u;
                        sc_20 = v_337;
                    }
                    if (sc_20) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_338 = v_193 == 5u;
                    if (v_338) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_339 = TSize_ret_4 == 4u;
                    if (v_339) {
                        v_340 = v_334 * 4u;
                        v_341 = v_340 >> 2u;
                        v_342 = SX.data[v_341];
                        LoadBits_ret_3 = v_342;
                        break;
                    }
                    v_343 = TSize_ret_4 == 2u;
                    if (v_343) {
                        v_344 = v_334 >> 1u;
                        v_345 = v_344 * 4u;
                        v_346 = v_345 >> 2u;
                        v_347 = SX.data[v_346];
                        v_348 = v_334 & 1u;
                        v_349 = v_348 * 16u;
                        v_350 = v_349 & 31u;
                        v_351 = v_347 >> ((v_350 & 31u));
                        v_352 = v_351 & 65535u;
                        LoadBits_ret_3 = v_352;
                        break;
                    }
                    v_353 = v_334 >> 2u;
                    v_354 = v_353 * 4u;
                    v_355 = v_354 >> 2u;
                    v_356 = SX.data[v_355];
                    v_357 = v_334 & 3u;
                    v_358 = v_357 * 8u;
                    v_359 = v_358 & 31u;
                    v_360 = v_356 >> ((v_359 & 31u));
                    v_361 = v_360 & 255u;
                    LoadBits_ret_3 = v_361;
                    break;
                }
                while (true) {
                    if (v_194) {
                        while (true) {
                            v_362 = LoadBits_ret_3 & 32768u;
                            v_363 = v_362 << 16u;
                            v_364 = LoadBits_ret_3 >> 10u;
                            v_365 = v_364 & 31u;
                            v_366 = LoadBits_ret_3 & 1023u;
                            v_367 = v_365 == 31u;
                            if (v_367) {
                                v_368 = v_363 | 2139095040u;
                                v_369 = v_366 << 13u;
                                v_370 = v_368 | v_369;
                                v_371 = as_type<float>(v_370);
                                HalfToFloat_ret_3 = v_371;
                                break;
                            }
                            v_372 = v_365 == 0u;
                            if (v_372) {
                                v_373 = v_366 == 0u;
                                if (v_373) {
                                    v_374 = as_type<float>(v_363);
                                    HalfToFloat_ret_3 = v_374;
                                    break;
                                }
                                v_375 = float(v_366);
                                v_376 = v_375 * (5.9604645e-08f);
                                v_377 = as_type<uint>(v_376);
                                v_378 = v_377 | v_363;
                                v_379 = as_type<float>(v_378);
                                HalfToFloat_ret_3 = v_379;
                                break;
                            }
                            v_380 = v_365 + 112u;
                            v_381 = v_380 << 23u;
                            v_382 = v_363 | v_381;
                            v_383 = v_366 << 13u;
                            v_384 = v_382 | v_383;
                            v_385 = as_type<float>(v_384);
                            HalfToFloat_ret_3 = v_385;
                            break;
                        }
                        BitsToFloat_ret_3 = HalfToFloat_ret_3;
                        break;
                    }
                    v_386 = v_193 == 2u;
                    if (v_386) {
                        v_387 = LoadBits_ret_3 << 16u;
                        v_388 = as_type<float>(v_387);
                        BitsToFloat_ret_3 = v_388;
                        break;
                    }
                    v_389 = as_type<float>(LoadBits_ret_3);
                    BitsToFloat_ret_3 = v_389;
                    break;
                }
                v_390 = BitsToFloat_ret_3 - cond_4;
                v_391 = sp.isLog;
                v_392 = v_391 != 0u;
                if (v_392) {
                    v_393 = v_390 - v_192;
                    cond_6 = v_393;
                } else {
                    v_394 = exp(v_390);
                    v_395 = v_394 / v_191;
                    cond_6 = v_395;
                }
                r_1 = cond_6;
            } else {
                r_1 = as_type<float>(2143289344u);
            }
            v_396 = k_3 * v_12;
            v_397 = v_22 + v_396;
            v_398 = v_397 * 4u;
            v_399 = v_398 >> 2u;
            v_400 = as_type<uint>(r_1);
            SO.data[v_399] = v_400;
            v_401 = k_3 + 256u;
            k_3 = v_401;
        }
        break;
    }
    return;
}

