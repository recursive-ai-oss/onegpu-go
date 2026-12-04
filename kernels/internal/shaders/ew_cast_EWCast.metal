// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct CastParams_mem {
    uint n;
    uint soff;
    uint doff;
    uint st;
    uint dt;
    uint gridX;
    uint pad0;
    uint pad1;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(CastParams_mem) == 32, "CastParams_mem size");
static_assert(__builtin_offsetof(CastParams_mem, n) == 0, "CastParams_mem.n offset");
static_assert(__builtin_offsetof(CastParams_mem, soff) == 4, "CastParams_mem.soff offset");
static_assert(__builtin_offsetof(CastParams_mem, doff) == 8, "CastParams_mem.doff offset");
static_assert(__builtin_offsetof(CastParams_mem, st) == 12, "CastParams_mem.st offset");
static_assert(__builtin_offsetof(CastParams_mem, dt) == 16, "CastParams_mem.dt offset");
static_assert(__builtin_offsetof(CastParams_mem, gridX) == 20, "CastParams_mem.gridX offset");
static_assert(__builtin_offsetof(CastParams_mem, pad0) == 24, "CastParams_mem.pad0 offset");
static_assert(__builtin_offsetof(CastParams_mem, pad1) == 28, "CastParams_mem.pad1 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void EWCast(
    constant CastParams_mem& cpar [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CS [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CD [[buffer(2)]],
    uint3 EWCast_gid_in [[threadgroup_position_in_grid]],
    uint3 EWCast_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 EWCast_gid = uint3(EWCast_gid_in);
    thread uint3 EWCast_tid = uint3(EWCast_tid_in);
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
    bool v_10;
    bool sc_2;
    bool v_11;
    bool v_12;
    bool sc_3;
    bool v_13;
    bool v_14;
    bool v_15;
    uint cond;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint cond_1;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    bool v_29;
    bool v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    bool v_35;
    bool sc_4;
    bool v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint cond_2;
    uint word;
    uint l;
    bool v_40;
    bool EWCast_returned;
    int v_41;
    int cond_3;
    uint v_42;
    uint v_43;
    int v_44;
    uint v_45;
    int v_46;
    int v_47;
    bool v_48;
    bool sc_5;
    uint v_49;
    int v_50;
    bool v_51;
    uint word_1;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    bool v_56;
    bool sc_6;
    bool sc_7;
    bool v_57;
    bool sc_8;
    bool v_58;
    uint TSize_ret_1;
    bool v_59;
    bool sc_9;
    bool v_60;
    bool v_61;
    bool v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint LoadBits_ret;
    bool v_66;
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
    bool v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    float v_94;
    float HalfToFloat_ret;
    bool v_95;
    bool v_96;
    float v_97;
    float v_98;
    float v_99;
    uint v_100;
    uint v_101;
    float v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    float v_108;
    float BitsToFloat_ret;
    bool v_109;
    uint v_110;
    float v_111;
    float v_112;
    uint v_113;
    uint v_114;
    bool v_115;
    uint v_116;
    bool v_117;
    bool sc_10;
    bool sc_11;
    uint v_118;
    bool v_119;
    float fv;
    uint iv_lo;
    uint iv_hi;
    bool nz;
    bool v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    bool v_128;
    float fv_1;
    uint iv_lo_1;
    uint iv_hi_1;
    bool nz_1;
    bool v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    bool v_139;
    uint cond_4;
    float cond_5;
    float fv_2;
    uint iv_lo_2;
    uint iv_hi_2;
    bool nz_2;
    uint v_140;
    uint v_141;
    uint v_142;
    bool v_143;
    uint cond_hi;
    uint v_144;
    bool v_145;
    uint cond_6;
    bool v_146;
    bool v_147;
    uint cond_7;
    uint lo;
    uint hi;
    bool v_148;
    bool sc_12;
    bool sc_13;
    bool v_149;
    bool sc_14;
    bool v_150;
    float r;
    bool v_151;
    uint v_152;
    bool v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    bool v_157;
    uint cond_8;
    uint v_158;
    bool v_159;
    bool sc_15;
    float U64ToF32_ret;
    bool v_160;
    uint v_161;
    uint v_162;
    uint cond_9;
    uint v_163;
    uint v_164;
    uint v_165;
    bool v_166;
    float v_167;
    uint v_168;
    bool v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    bool v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    bool v_179;
    bool cond_10;
    uint v_180;
    uint v_181;
    uint v_182;
    bool v_183;
    bool v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint cond_11;
    uint cond_12;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    bool v_195;
    uint qv;
    bool half_set;
    bool rest_nonzero;
    uint v_196;
    uint v_197;
    bool v_198;
    uint cond_13;
    uint v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    bool v_207;
    bool v_208;
    uint cond_14;
    uint v_209;
    uint v_210;
    uint v_211;
    bool v_212;
    bool sc_16;
    uint v_213;
    bool v_214;
    bool sc_17;
    uint v_215;
    uint qv_1;
    float v_216;
    float v_217;
    float v_218;
    float v_219;
    float v_220;
    float cond_15;
    bool v_221;
    bool v_222;
    bool sc_18;
    float U64ToF32_ret_1;
    bool v_223;
    uint v_224;
    uint v_225;
    uint cond_16;
    uint v_226;
    uint v_227;
    uint v_228;
    bool v_229;
    float v_230;
    uint v_231;
    bool v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    bool v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    bool v_242;
    bool cond_17;
    uint v_243;
    uint v_244;
    uint v_245;
    bool v_246;
    bool v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint cond_18;
    uint cond_19;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    bool v_258;
    uint qv_2;
    bool half_set_1;
    bool rest_nonzero_1;
    uint v_259;
    uint v_260;
    bool v_261;
    uint cond_20;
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
    uint cond_21;
    uint v_272;
    uint v_273;
    uint v_274;
    bool v_275;
    bool sc_19;
    uint v_276;
    bool v_277;
    bool sc_20;
    uint v_278;
    uint qv_3;
    float v_279;
    float v_280;
    float v_281;
    float v_282;
    float r_1;
    bool v_283;
    float v_284;
    float cond_22;
    int v_285;
    float v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    bool v_291;
    uint v_292;
    uint FloatToHalf_ret;
    bool v_293;
    uint v_294;
    bool v_295;
    uint v_296;
    bool v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    uint v_301;
    uint v_302;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    bool v_309;
    bool sc_21;
    bool v_310;
    uint v_311;
    bool v_312;
    bool sc_22;
    uint v_313;
    uint q;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    bool v_321;
    bool sc_23;
    bool v_322;
    uint v_323;
    bool v_324;
    bool sc_24;
    uint v_325;
    uint q_1;
    uint v_326;
    uint FloatToBits_ret;
    bool v_327;
    uint v_328;
    uint v_329;
    bool v_330;
    uint v_331;
    bool v_332;
    bool sc_25;
    uint v_333;
    uint v_334;
    uint v_335;
    uint FloatToBF16_ret;
    uint v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint lo_1;
    uint hi_1;
    bool v_342;
    float v_343;
    uint v_344;
    uint v_345;
    bool v_346;
    uint v_347;
    bool v_348;
    bool sc_26;
    uint lo_2;
    bool v_349;
    uint lo_3;
    bool v_350;
    uint lo_4;
    int v_351;
    uint v_352;
    uint lo_5;
    uint lo_6;
    uint hi_2;
    bool v_353;
    uint v_354;
    uint v_355;
    bool v_356;
    uint v_357;
    bool v_358;
    bool sc_27;
    uint F32ToI64_ret_lo;
    uint F32ToI64_ret_hi;
    bool v_359;
    bool v_360;
    float v_361;
    float v_362;
    float v_363;
    float v_364;
    uint v_365;
    float v_366;
    float v_367;
    float v_368;
    uint v_369;
    bool v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    bool v_374;
    uint cond_23;
    uint v_375;
    uint cond_lo;
    uint cond_hi_1;
    uint cond_lo_1;
    uint cond_hi_2;
    uint lo_7;
    uint hi_3;
    float v_376;
    float v_377;
    int v_378;
    uint v_379;
    uint cond_24;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    bool v_388;
    uint cond_25;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint cond_26;
    uint v_396;
    uint v_397;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = EWCast_gid;
    v_2 = EWCast_tid;
    while (true) {
        v_3 = cpar.dt;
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
        v_9 = cpar.st;
        while (true) {
            v_10 = v_9 == 1u;
            if (v_10) {
                sc_2 = v_10;
            } else {
                v_11 = v_9 == 2u;
                sc_2 = v_11;
            }
            if (sc_2) {
                break;
            }
            v_12 = v_9 == 6u;
            if (v_12) {
                sc_3 = v_12;
            } else {
                v_13 = v_9 == 7u;
                sc_3 = v_13;
            }
            if (sc_3) {
                break;
            }
            v_14 = v_9 == 5u;
            if (v_14) {
                break;
            }
            break;
        }
        v_15 = TSize_ret == 8u;
        if (v_15) {
            cond = 1u;
        } else {
            v_16 = 4u / TSize_ret;
            cond = v_16;
        }
        v_17 = cpar.gridX;
        v_18 = v_1.y;
        v_19 = v_18 * v_17;
        v_20 = v_1.x;
        v_21 = v_19 + v_20;
        v_22 = v_21 * 256u;
        v_23 = v_2.x;
        v_24 = v_22 + v_23;
        if (v_15) {
            cond_1 = 0u;
        } else {
            v_25 = cpar.doff;
            v_26 = v_25 / cond;
            cond_1 = v_26;
        }
        v_27 = v_24 + cond_1;
        if (v_15) {
            v_28 = cpar.n;
            v_29 = v_27 >= v_28;
            if (v_29) {
                break;
            }
        }
        v_30 = TSize_ret != 8u;
        if (v_30) {
            v_31 = v_27 * cond;
            v_32 = cpar.doff;
            v_33 = cpar.n;
            v_34 = v_32 + v_33;
            v_35 = v_31 >= v_34;
            sc_4 = v_35;
        } else {
            sc_4 = v_30;
        }
        if (sc_4) {
            break;
        }
        v_36 = cond > 1u;
        if (v_36) {
            v_37 = v_27 * 4u;
            v_38 = v_37 >> 2u;
            v_39 = CD.data[v_38];
            cond_2 = v_39;
        } else {
            cond_2 = 0u;
        }
        word = cond_2;
        l = 0u;
        while (true) {
            v_40 = l < cond;
            if (!(v_40)) {
                EWCast_returned = false;
                break;
            }
            if (v_15) {
                v_41 = int(v_27);
                cond_3 = v_41;
            } else {
                v_42 = v_27 * cond;
                v_43 = v_42 + l;
                v_44 = int(v_43);
                v_45 = cpar.doff;
                v_46 = int(v_45);
                v_47 = v_44 - v_46;
                cond_3 = v_47;
            }
            v_48 = cond_3 < 0;
            if (v_48) {
                sc_5 = v_48;
            } else {
                v_49 = cpar.n;
                v_50 = int(v_49);
                v_51 = cond_3 >= v_50;
                sc_5 = v_51;
            }
            if (sc_5) {
                word_1 = word;
                v_52 = l + 1u;
                word = word_1;
                l = v_52;
                continue;
            }
            v_53 = cpar.soff;
            v_54 = uint(cond_3);
            v_55 = v_53 + v_54;
            v_56 = v_9 == 0u;
            if (v_56) {
                sc_6 = v_56;
            } else {
                sc_6 = v_10;
            }
            if (sc_6) {
                sc_7 = sc_6;
            } else {
                v_57 = v_9 == 2u;
                sc_7 = v_57;
            }
            if (sc_7) {
                while (true) {
                    if (v_10) {
                        sc_8 = v_10;
                    } else {
                        v_58 = v_9 == 2u;
                        sc_8 = v_58;
                    }
                    if (sc_8) {
                        TSize_ret_1 = 2u;
                        break;
                    }
                    v_59 = v_9 == 6u;
                    if (v_59) {
                        sc_9 = v_59;
                    } else {
                        v_60 = v_9 == 7u;
                        sc_9 = v_60;
                    }
                    if (sc_9) {
                        TSize_ret_1 = 1u;
                        break;
                    }
                    v_61 = v_9 == 5u;
                    if (v_61) {
                        TSize_ret_1 = 8u;
                        break;
                    }
                    TSize_ret_1 = 4u;
                    break;
                }
                while (true) {
                    v_62 = TSize_ret_1 == 4u;
                    if (v_62) {
                        v_63 = v_55 * 4u;
                        v_64 = v_63 >> 2u;
                        v_65 = CS.data[v_64];
                        LoadBits_ret = v_65;
                        break;
                    }
                    v_66 = TSize_ret_1 == 2u;
                    if (v_66) {
                        v_67 = v_55 >> 1u;
                        v_68 = v_67 * 4u;
                        v_69 = v_68 >> 2u;
                        v_70 = CS.data[v_69];
                        v_71 = v_55 & 1u;
                        v_72 = v_71 * 16u;
                        v_73 = v_72 & 31u;
                        v_74 = v_70 >> ((v_73 & 31u));
                        v_75 = v_74 & 65535u;
                        LoadBits_ret = v_75;
                        break;
                    }
                    v_76 = v_55 >> 2u;
                    v_77 = v_76 * 4u;
                    v_78 = v_77 >> 2u;
                    v_79 = CS.data[v_78];
                    v_80 = v_55 & 3u;
                    v_81 = v_80 * 8u;
                    v_82 = v_81 & 31u;
                    v_83 = v_79 >> ((v_82 & 31u));
                    v_84 = v_83 & 255u;
                    LoadBits_ret = v_84;
                    break;
                }
                while (true) {
                    if (v_10) {
                        while (true) {
                            v_85 = LoadBits_ret & 32768u;
                            v_86 = v_85 << 16u;
                            v_87 = LoadBits_ret >> 10u;
                            v_88 = v_87 & 31u;
                            v_89 = LoadBits_ret & 1023u;
                            v_90 = v_88 == 31u;
                            if (v_90) {
                                v_91 = v_86 | 2139095040u;
                                v_92 = v_89 << 13u;
                                v_93 = v_91 | v_92;
                                v_94 = as_type<float>(v_93);
                                HalfToFloat_ret = v_94;
                                break;
                            }
                            v_95 = v_88 == 0u;
                            if (v_95) {
                                v_96 = v_89 == 0u;
                                if (v_96) {
                                    v_97 = as_type<float>(v_86);
                                    HalfToFloat_ret = v_97;
                                    break;
                                }
                                v_98 = float(v_89);
                                v_99 = v_98 * (5.9604645e-08f);
                                v_100 = as_type<uint>(v_99);
                                v_101 = v_100 | v_86;
                                v_102 = as_type<float>(v_101);
                                HalfToFloat_ret = v_102;
                                break;
                            }
                            v_103 = v_88 + 112u;
                            v_104 = v_103 << 23u;
                            v_105 = v_86 | v_104;
                            v_106 = v_89 << 13u;
                            v_107 = v_105 | v_106;
                            v_108 = as_type<float>(v_107);
                            HalfToFloat_ret = v_108;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_109 = v_9 == 2u;
                    if (v_109) {
                        v_110 = LoadBits_ret << 16u;
                        v_111 = as_type<float>(v_110);
                        BitsToFloat_ret = v_111;
                        break;
                    }
                    v_112 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_112;
                    break;
                }
                v_113 = as_type<uint>(BitsToFloat_ret);
                v_114 = v_113 & 2139095040u;
                v_115 = v_114 == 2139095040u;
                if (v_115) {
                    v_116 = v_113 & 8388607u;
                    v_117 = v_116 != 0u;
                    sc_10 = v_117;
                } else {
                    sc_10 = v_115;
                }
                if (sc_10) {
                    sc_11 = sc_10;
                } else {
                    v_118 = v_113 & 2147483647u;
                    v_119 = v_118 != 0u;
                    sc_11 = v_119;
                }
                fv = BitsToFloat_ret;
                iv_lo = 0u;
                iv_hi = 0u;
                nz = sc_11;
            } else {
                v_120 = v_9 == 5u;
                if (v_120) {
                    v_121 = v_55 * 8u;
                    v_122 = v_121 >> 2u;
                    v_123 = CS.data[v_122];
                    v_124 = v_121 + 4u;
                    v_125 = v_124 >> 2u;
                    v_126 = CS.data[v_125];
                    v_127 = v_123 | v_126;
                    v_128 = v_127 != 0u;
                    fv_1 = 0.0f;
                    iv_lo_1 = v_123;
                    iv_hi_1 = v_126;
                    nz_1 = v_128;
                } else {
                    v_129 = v_9 == 6u;
                    if (v_129) {
                        while (true) {
                            v_130 = v_55 >> 2u;
                            v_131 = v_130 * 4u;
                            v_132 = v_131 >> 2u;
                            v_133 = CS.data[v_132];
                            v_134 = v_55 & 3u;
                            v_135 = v_134 * 8u;
                            v_136 = v_135 & 31u;
                            v_137 = v_133 >> ((v_136 & 31u));
                            v_138 = v_137 & 255u;
                            break;
                        }
                        v_139 = v_138 != 0u;
                        if (v_139) {
                            cond_4 = 1u;
                        } else {
                            cond_4 = 0u;
                        }
                        if (v_139) {
                            cond_5 = 1.0f;
                        } else {
                            cond_5 = 0.0f;
                        }
                        fv_2 = cond_5;
                        iv_lo_2 = cond_4;
                        iv_hi_2 = 0u;
                        nz_2 = v_139;
                    } else {
                        while (true) {
                            v_140 = v_55 * 4u;
                            v_141 = v_140 >> 2u;
                            v_142 = CS.data[v_141];
                            break;
                        }
                        v_143 = v_9 == 4u;
                        if (v_143) {
                            cond_hi = 0u;
                        } else {
                            v_144 = v_142 & 2147483648u;
                            v_145 = v_144 != 0u;
                            if (v_145) {
                                cond_6 = 4294967295u;
                            } else {
                                cond_6 = 0u;
                            }
                            cond_hi = cond_6;
                        }
                        v_146 = v_142 != 0u;
                        fv_2 = 0.0f;
                        iv_lo_2 = v_142;
                        iv_hi_2 = cond_hi;
                        nz_2 = v_146;
                    }
                    fv_1 = fv_2;
                    iv_lo_1 = iv_lo_2;
                    iv_hi_1 = iv_hi_2;
                    nz_1 = nz_2;
                }
                fv = fv_1;
                iv_lo = iv_lo_1;
                iv_hi = iv_hi_1;
                nz = nz_1;
            }
            v_147 = v_3 == 6u;
            if (v_147) {
                if (nz) {
                    cond_7 = 1u;
                } else {
                    cond_7 = 0u;
                }
                lo = cond_7;
                hi = 0u;
            } else {
                v_148 = v_3 == 0u;
                if (v_148) {
                    sc_12 = v_148;
                } else {
                    sc_12 = v_4;
                }
                if (sc_12) {
                    sc_13 = sc_12;
                } else {
                    v_149 = v_3 == 2u;
                    sc_13 = v_149;
                }
                if (sc_13) {
                    if (sc_7) {
                        sc_14 = sc_7;
                    } else {
                        v_150 = v_9 == 6u;
                        sc_14 = v_150;
                    }
                    if (sc_14) {
                        r = fv;
                    } else {
                        v_151 = v_9 == 5u;
                        if (v_151) {
                            v_152 = iv_hi & 2147483648u;
                            v_153 = v_152 != 0u;
                            if (v_153) {
                                v_154 = ~iv_lo;
                                v_155 = v_154 + 1u;
                                v_156 = ~iv_hi;
                                v_157 = v_155 == 0u;
                                if (v_157) {
                                    cond_8 = 1u;
                                } else {
                                    cond_8 = 0u;
                                }
                                v_158 = v_156 + cond_8;
                                while (true) {
                                    v_159 = v_158 == 0u;
                                    if (v_159) {
                                        sc_15 = v_157;
                                    } else {
                                        sc_15 = v_159;
                                    }
                                    if (sc_15) {
                                        U64ToF32_ret = 0.0f;
                                        break;
                                    }
                                    v_160 = v_158 != 0u;
                                    if (v_160) {
                                        v_161 = uint(31) - uint(clz(v_158));
                                        v_162 = 31u - v_161;
                                        cond_9 = v_162;
                                    } else {
                                        v_163 = uint(31) - uint(clz(v_155));
                                        v_164 = 63u - v_163;
                                        cond_9 = v_164;
                                    }
                                    v_165 = 63u - cond_9;
                                    v_166 = v_165 < 24u;
                                    if (v_166) {
                                        v_167 = float(v_155);
                                        U64ToF32_ret = v_167;
                                        break;
                                    }
                                    v_168 = v_165 - 23u;
                                    v_169 = v_168 >= 32u;
                                    if (v_169) {
                                        v_170 = v_168 - 32u;
                                        v_171 = v_170 & 31u;
                                        v_172 = v_158 >> ((v_171 & 31u));
                                        v_173 = v_168 - 1u;
                                        v_174 = v_173 >= 32u;
                                        if (v_174) {
                                            v_175 = v_173 - 32u;
                                            v_176 = v_175 & 31u;
                                            v_177 = v_158 >> ((v_176 & 31u));
                                            v_178 = v_177 & 1u;
                                            v_179 = v_178 != 0u;
                                            cond_10 = v_179;
                                        } else {
                                            v_180 = v_173 & 31u;
                                            v_181 = v_155 >> ((v_180 & 31u));
                                            v_182 = v_181 & 1u;
                                            v_183 = v_182 != 0u;
                                            cond_10 = v_183;
                                        }
                                        v_184 = v_173 > 32u;
                                        if (v_184) {
                                            v_185 = v_173 - 32u;
                                            v_186 = v_185 & 31u;
                                            v_187 = 1u << ((v_186 & 31u));
                                            v_188 = v_187 - 1u;
                                            v_189 = v_158 & v_188;
                                            cond_11 = v_189;
                                        } else {
                                            cond_11 = 0u;
                                        }
                                        if (v_174) {
                                            cond_12 = v_155;
                                        } else {
                                            v_190 = v_173 & 31u;
                                            v_191 = 1u << ((v_190 & 31u));
                                            v_192 = v_191 - 1u;
                                            v_193 = v_155 & v_192;
                                            cond_12 = v_193;
                                        }
                                        v_194 = cond_11 | cond_12;
                                        v_195 = v_194 != 0u;
                                        qv = v_172;
                                        half_set = cond_10;
                                        rest_nonzero = v_195;
                                    } else {
                                        v_196 = v_168 & 31u;
                                        v_197 = v_155 >> ((v_196 & 31u));
                                        v_198 = v_168 == 0u;
                                        if (v_198) {
                                            cond_13 = 0u;
                                        } else {
                                            v_199 = 32u - v_168;
                                            v_200 = v_199 & 31u;
                                            v_201 = v_158 << ((v_200 & 31u));
                                            cond_13 = v_201;
                                        }
                                        v_202 = v_197 | cond_13;
                                        v_203 = v_168 - 1u;
                                        v_204 = v_203 & 31u;
                                        v_205 = v_155 >> ((v_204 & 31u));
                                        v_206 = v_205 & 1u;
                                        v_207 = v_206 != 0u;
                                        v_208 = v_203 == 0u;
                                        if (v_208) {
                                            cond_14 = 0u;
                                        } else {
                                            v_209 = 1u << ((v_204 & 31u));
                                            v_210 = v_209 - 1u;
                                            v_211 = v_155 & v_210;
                                            cond_14 = v_211;
                                        }
                                        v_212 = cond_14 != 0u;
                                        qv = v_202;
                                        half_set = v_207;
                                        rest_nonzero = v_212;
                                    }
                                    if (half_set) {
                                        if (rest_nonzero) {
                                            sc_16 = rest_nonzero;
                                        } else {
                                            v_213 = qv & 1u;
                                            v_214 = v_213 != 0u;
                                            sc_16 = v_214;
                                        }
                                        sc_17 = sc_16;
                                    } else {
                                        sc_17 = half_set;
                                    }
                                    if (sc_17) {
                                        v_215 = qv + 1u;
                                        qv_1 = v_215;
                                    } else {
                                        qv_1 = qv;
                                    }
                                    v_216 = float(qv_1);
                                    v_217 = float(v_168);
                                    v_218 = exp2(v_217);
                                    v_219 = v_216 * v_218;
                                    U64ToF32_ret = v_219;
                                    break;
                                }
                                v_220 = -U64ToF32_ret;
                                cond_15 = v_220;
                            } else {
                                while (true) {
                                    v_221 = iv_hi == 0u;
                                    if (v_221) {
                                        v_222 = iv_lo == 0u;
                                        sc_18 = v_222;
                                    } else {
                                        sc_18 = v_221;
                                    }
                                    if (sc_18) {
                                        U64ToF32_ret_1 = 0.0f;
                                        break;
                                    }
                                    v_223 = iv_hi != 0u;
                                    if (v_223) {
                                        v_224 = uint(31) - uint(clz(iv_hi));
                                        v_225 = 31u - v_224;
                                        cond_16 = v_225;
                                    } else {
                                        v_226 = uint(31) - uint(clz(iv_lo));
                                        v_227 = 63u - v_226;
                                        cond_16 = v_227;
                                    }
                                    v_228 = 63u - cond_16;
                                    v_229 = v_228 < 24u;
                                    if (v_229) {
                                        v_230 = float(iv_lo);
                                        U64ToF32_ret_1 = v_230;
                                        break;
                                    }
                                    v_231 = v_228 - 23u;
                                    v_232 = v_231 >= 32u;
                                    if (v_232) {
                                        v_233 = v_231 - 32u;
                                        v_234 = v_233 & 31u;
                                        v_235 = iv_hi >> ((v_234 & 31u));
                                        v_236 = v_231 - 1u;
                                        v_237 = v_236 >= 32u;
                                        if (v_237) {
                                            v_238 = v_236 - 32u;
                                            v_239 = v_238 & 31u;
                                            v_240 = iv_hi >> ((v_239 & 31u));
                                            v_241 = v_240 & 1u;
                                            v_242 = v_241 != 0u;
                                            cond_17 = v_242;
                                        } else {
                                            v_243 = v_236 & 31u;
                                            v_244 = iv_lo >> ((v_243 & 31u));
                                            v_245 = v_244 & 1u;
                                            v_246 = v_245 != 0u;
                                            cond_17 = v_246;
                                        }
                                        v_247 = v_236 > 32u;
                                        if (v_247) {
                                            v_248 = v_236 - 32u;
                                            v_249 = v_248 & 31u;
                                            v_250 = 1u << ((v_249 & 31u));
                                            v_251 = v_250 - 1u;
                                            v_252 = iv_hi & v_251;
                                            cond_18 = v_252;
                                        } else {
                                            cond_18 = 0u;
                                        }
                                        if (v_237) {
                                            cond_19 = iv_lo;
                                        } else {
                                            v_253 = v_236 & 31u;
                                            v_254 = 1u << ((v_253 & 31u));
                                            v_255 = v_254 - 1u;
                                            v_256 = iv_lo & v_255;
                                            cond_19 = v_256;
                                        }
                                        v_257 = cond_18 | cond_19;
                                        v_258 = v_257 != 0u;
                                        qv_2 = v_235;
                                        half_set_1 = cond_17;
                                        rest_nonzero_1 = v_258;
                                    } else {
                                        v_259 = v_231 & 31u;
                                        v_260 = iv_lo >> ((v_259 & 31u));
                                        v_261 = v_231 == 0u;
                                        if (v_261) {
                                            cond_20 = 0u;
                                        } else {
                                            v_262 = 32u - v_231;
                                            v_263 = v_262 & 31u;
                                            v_264 = iv_hi << ((v_263 & 31u));
                                            cond_20 = v_264;
                                        }
                                        v_265 = v_260 | cond_20;
                                        v_266 = v_231 - 1u;
                                        v_267 = v_266 & 31u;
                                        v_268 = iv_lo >> ((v_267 & 31u));
                                        v_269 = v_268 & 1u;
                                        v_270 = v_269 != 0u;
                                        v_271 = v_266 == 0u;
                                        if (v_271) {
                                            cond_21 = 0u;
                                        } else {
                                            v_272 = 1u << ((v_267 & 31u));
                                            v_273 = v_272 - 1u;
                                            v_274 = iv_lo & v_273;
                                            cond_21 = v_274;
                                        }
                                        v_275 = cond_21 != 0u;
                                        qv_2 = v_265;
                                        half_set_1 = v_270;
                                        rest_nonzero_1 = v_275;
                                    }
                                    if (half_set_1) {
                                        if (rest_nonzero_1) {
                                            sc_19 = rest_nonzero_1;
                                        } else {
                                            v_276 = qv_2 & 1u;
                                            v_277 = v_276 != 0u;
                                            sc_19 = v_277;
                                        }
                                        sc_20 = sc_19;
                                    } else {
                                        sc_20 = half_set_1;
                                    }
                                    if (sc_20) {
                                        v_278 = qv_2 + 1u;
                                        qv_3 = v_278;
                                    } else {
                                        qv_3 = qv_2;
                                    }
                                    v_279 = float(qv_3);
                                    v_280 = float(v_231);
                                    v_281 = exp2(v_280);
                                    v_282 = v_279 * v_281;
                                    U64ToF32_ret_1 = v_282;
                                    break;
                                }
                                cond_15 = U64ToF32_ret_1;
                            }
                            r_1 = cond_15;
                        } else {
                            v_283 = v_9 == 4u;
                            if (v_283) {
                                v_284 = float(iv_lo);
                                cond_22 = v_284;
                            } else {
                                v_285 = int(iv_lo);
                                v_286 = float(v_285);
                                cond_22 = v_286;
                            }
                            r_1 = cond_22;
                        }
                        r = r_1;
                    }
                    while (true) {
                        if (v_4) {
                            while (true) {
                                v_287 = as_type<uint>(r);
                                v_288 = v_287 >> 16u;
                                v_289 = v_288 & 32768u;
                                v_290 = v_287 & 2147483647u;
                                v_291 = v_290 > 2139095040u;
                                if (v_291) {
                                    v_292 = v_289 | 32256u;
                                    FloatToHalf_ret = v_292;
                                    break;
                                }
                                v_293 = v_290 >= 1199566848u;
                                if (v_293) {
                                    v_294 = v_289 | 31744u;
                                    FloatToHalf_ret = v_294;
                                    break;
                                }
                                v_295 = v_290 < 855638017u;
                                if (v_295) {
                                    FloatToHalf_ret = v_289;
                                    break;
                                }
                                v_296 = v_290 >> 23u;
                                v_297 = v_296 < 113u;
                                if (v_297) {
                                    v_298 = v_290 & 8388607u;
                                    v_299 = v_298 | 8388608u;
                                    v_300 = 126u - v_296;
                                    v_301 = v_300 & 31u;
                                    v_302 = v_299 >> ((v_301 & 31u));
                                    v_303 = 1u << ((v_301 & 31u));
                                    v_304 = v_303 - 1u;
                                    v_305 = v_299 & v_304;
                                    v_306 = v_300 - 1u;
                                    v_307 = v_306 & 31u;
                                    v_308 = 1u << ((v_307 & 31u));
                                    v_309 = v_305 > v_308;
                                    if (v_309) {
                                        sc_21 = v_309;
                                    } else {
                                        v_310 = v_305 == v_308;
                                        if (v_310) {
                                            v_311 = v_302 & 1u;
                                            v_312 = v_311 != 0u;
                                            sc_22 = v_312;
                                        } else {
                                            sc_22 = v_310;
                                        }
                                        sc_21 = sc_22;
                                    }
                                    if (sc_21) {
                                        v_313 = v_302 + 1u;
                                        q = v_313;
                                    } else {
                                        q = v_302;
                                    }
                                    v_314 = v_289 | q;
                                    FloatToHalf_ret = v_314;
                                    break;
                                }
                                v_315 = v_290 & 8388607u;
                                v_316 = v_296 - 112u;
                                v_317 = v_316 << 10u;
                                v_318 = v_315 >> 13u;
                                v_319 = v_317 | v_318;
                                v_320 = v_315 & 8191u;
                                v_321 = v_320 > 4096u;
                                if (v_321) {
                                    sc_23 = v_321;
                                } else {
                                    v_322 = v_320 == 4096u;
                                    if (v_322) {
                                        v_323 = v_319 & 1u;
                                        v_324 = v_323 != 0u;
                                        sc_24 = v_324;
                                    } else {
                                        sc_24 = v_322;
                                    }
                                    sc_23 = sc_24;
                                }
                                if (sc_23) {
                                    v_325 = v_319 + 1u;
                                    q_1 = v_325;
                                } else {
                                    q_1 = v_319;
                                }
                                v_326 = v_289 | q_1;
                                FloatToHalf_ret = v_326;
                                break;
                            }
                            FloatToBits_ret = FloatToHalf_ret;
                            break;
                        }
                        v_327 = v_3 == 2u;
                        if (v_327) {
                            while (true) {
                                v_328 = as_type<uint>(r);
                                v_329 = v_328 & 2139095040u;
                                v_330 = v_329 == 2139095040u;
                                if (v_330) {
                                    v_331 = v_328 & 8388607u;
                                    v_332 = v_331 != 0u;
                                    sc_25 = v_332;
                                } else {
                                    sc_25 = v_330;
                                }
                                if (sc_25) {
                                    v_333 = v_328 >> 16u;
                                    v_334 = v_333 | 64u;
                                    v_335 = v_334 & 65535u;
                                    FloatToBF16_ret = v_335;
                                    break;
                                }
                                v_336 = v_328 + 32767u;
                                v_337 = v_328 >> 16u;
                                v_338 = v_337 & 1u;
                                v_339 = v_336 + v_338;
                                v_340 = v_339 >> 16u;
                                FloatToBF16_ret = v_340;
                                break;
                            }
                            FloatToBits_ret = FloatToBF16_ret;
                            break;
                        }
                        v_341 = as_type<uint>(r);
                        FloatToBits_ret = v_341;
                        break;
                    }
                    lo_1 = FloatToBits_ret;
                    hi_1 = 0u;
                } else {
                    v_342 = v_3 == 3u;
                    if (v_342) {
                        if (sc_7) {
                            v_343 = trunc(fv);
                            v_344 = as_type<uint>(fv);
                            v_345 = v_344 & 2139095040u;
                            v_346 = v_345 == 2139095040u;
                            if (v_346) {
                                v_347 = v_344 & 8388607u;
                                v_348 = v_347 != 0u;
                                sc_26 = v_348;
                            } else {
                                sc_26 = v_346;
                            }
                            if (sc_26) {
                                lo_2 = 0u;
                            } else {
                                v_349 = v_343 >= (2.1474836e+09f);
                                if (v_349) {
                                    lo_3 = 2147483647u;
                                } else {
                                    v_350 = v_343 <= ((-2.1474836e+09f));
                                    if (v_350) {
                                        lo_4 = 2147483648u;
                                    } else {
                                        v_351 = int(v_343);
                                        v_352 = uint(v_351);
                                        lo_4 = v_352;
                                    }
                                    lo_3 = lo_4;
                                }
                                lo_2 = lo_3;
                            }
                            lo_5 = lo_2;
                        } else {
                            lo_5 = iv_lo;
                        }
                        lo_6 = lo_5;
                        hi_2 = 0u;
                    } else {
                        v_353 = v_3 == 5u;
                        if (v_353) {
                            if (sc_7) {
                                while (true) {
                                    v_354 = as_type<uint>(fv);
                                    v_355 = v_354 & 2139095040u;
                                    v_356 = v_355 == 2139095040u;
                                    if (v_356) {
                                        v_357 = v_354 & 8388607u;
                                        v_358 = v_357 != 0u;
                                        sc_27 = v_358;
                                    } else {
                                        sc_27 = v_356;
                                    }
                                    if (sc_27) {
                                        F32ToI64_ret_lo = 0u;
                                        F32ToI64_ret_hi = 0u;
                                        break;
                                    }
                                    v_359 = fv >= (9.223372e+18f);
                                    if (v_359) {
                                        F32ToI64_ret_lo = 4294967295u;
                                        F32ToI64_ret_hi = 2147483647u;
                                        break;
                                    }
                                    v_360 = fv <= ((-9.223372e+18f));
                                    if (v_360) {
                                        F32ToI64_ret_lo = 0u;
                                        F32ToI64_ret_hi = 2147483648u;
                                        break;
                                    }
                                    v_361 = trunc(fv);
                                    v_362 = abs(v_361);
                                    v_363 = v_362 / (4.2949673e+09f);
                                    v_364 = floor(v_363);
                                    v_365 = uint(v_364);
                                    v_366 = float(v_365);
                                    v_367 = v_366 * (4.2949673e+09f);
                                    v_368 = v_362 - v_367;
                                    v_369 = uint(v_368);
                                    v_370 = fv < 0.0f;
                                    if (v_370) {
                                        v_371 = ~v_369;
                                        v_372 = v_371 + 1u;
                                        v_373 = ~v_365;
                                        v_374 = v_372 == 0u;
                                        if (v_374) {
                                            cond_23 = 1u;
                                        } else {
                                            cond_23 = 0u;
                                        }
                                        v_375 = v_373 + cond_23;
                                        cond_lo = v_372;
                                        cond_hi_1 = v_375;
                                    } else {
                                        cond_lo = v_369;
                                        cond_hi_1 = v_365;
                                    }
                                    F32ToI64_ret_lo = cond_lo;
                                    F32ToI64_ret_hi = cond_hi_1;
                                    break;
                                }
                                cond_lo_1 = F32ToI64_ret_lo;
                                cond_hi_2 = F32ToI64_ret_hi;
                            } else {
                                cond_lo_1 = iv_lo;
                                cond_hi_2 = iv_hi;
                            }
                            lo_7 = cond_lo_1;
                            hi_3 = cond_hi_2;
                        } else {
                            if (sc_7) {
                                v_376 = trunc(fv);
                                v_377 = clamp(v_376, 0.0f, 4.294967e+09f);
                                v_378 = int(v_377);
                                v_379 = uint(v_378);
                                cond_24 = v_379;
                            } else {
                                cond_24 = iv_lo;
                            }
                            lo_7 = cond_24;
                            hi_3 = 0u;
                        }
                        lo_6 = lo_7;
                        hi_2 = hi_3;
                    }
                    lo_1 = lo_6;
                    hi_1 = hi_2;
                }
                lo = lo_1;
                hi = hi_1;
            }
            if (v_15) {
                v_380 = cpar.doff;
                v_381 = v_380 + v_54;
                v_382 = v_381 * 8u;
                v_383 = v_382 >> 2u;
                CD.data[v_383] = lo;
                v_384 = v_382 + 4u;
                v_385 = v_384 >> 2u;
                CD.data[v_385] = hi;
                EWCast_returned = true;
                break;
            }
            if (v_36) {
                v_386 = TSize_ret * 8u;
                v_387 = l * v_386;
                v_388 = TSize_ret == 2u;
                if (v_388) {
                    cond_25 = 65535u;
                } else {
                    cond_25 = 255u;
                }
                v_389 = v_387 & 31u;
                v_390 = cond_25 << ((v_389 & 31u));
                v_391 = ~v_390;
                v_392 = word & v_391;
                v_393 = lo << ((v_389 & 31u));
                v_394 = v_393 & v_390;
                v_395 = v_392 | v_394;
                cond_26 = v_395;
            } else {
                cond_26 = lo;
            }
            word_1 = cond_26;
            v_52 = l + 1u;
            word = word_1;
            l = v_52;
        }
        if (EWCast_returned) {
            break;
        }
        v_396 = v_27 * 4u;
        v_397 = v_396 >> 2u;
        CD.data[v_397] = word;
        break;
    }
    return;
}

