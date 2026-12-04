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
    thread uint3 EWCast_gid = uint3(EWCast_gid_in);
    thread uint3 EWCast_tid = uint3(EWCast_tid_in);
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
    bool v_9;
    bool sc_2;
    bool v_10;
    bool v_11;
    bool sc_3;
    bool v_12;
    bool v_13;
    bool v_14;
    uint cond;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint cond_1;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    bool v_28;
    bool v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    bool v_34;
    bool sc_4;
    bool v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint cond_2;
    uint word;
    uint l;
    bool v_39;
    bool EWCast_returned;
    int v_40;
    int cond_3;
    uint v_41;
    uint v_42;
    int v_43;
    uint v_44;
    int v_45;
    int v_46;
    bool v_47;
    bool sc_5;
    uint v_48;
    int v_49;
    bool v_50;
    uint word_1;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    bool v_55;
    bool sc_6;
    bool sc_7;
    bool v_56;
    bool sc_8;
    bool v_57;
    uint TSize_ret_1;
    bool v_58;
    bool sc_9;
    bool v_59;
    bool v_60;
    bool v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint LoadBits_ret;
    bool v_65;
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
    bool v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    float v_93;
    float HalfToFloat_ret;
    bool v_94;
    bool v_95;
    float v_96;
    float v_97;
    float v_98;
    uint v_99;
    uint v_100;
    float v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    float v_107;
    float BitsToFloat_ret;
    bool v_108;
    uint v_109;
    float v_110;
    float v_111;
    uint v_112;
    uint v_113;
    bool v_114;
    uint v_115;
    bool v_116;
    bool sc_10;
    bool sc_11;
    uint v_117;
    bool v_118;
    float fv;
    uint iv_lo;
    uint iv_hi;
    bool nz;
    bool v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    bool v_127;
    float fv_1;
    uint iv_lo_1;
    uint iv_hi_1;
    bool nz_1;
    bool v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    bool v_138;
    uint cond_4;
    float cond_5;
    float fv_2;
    uint iv_lo_2;
    uint iv_hi_2;
    bool nz_2;
    uint v_139;
    uint v_140;
    uint v_141;
    bool v_142;
    uint cond_hi;
    uint v_143;
    bool v_144;
    uint cond_6;
    bool v_145;
    bool v_146;
    uint cond_7;
    uint lo;
    uint hi;
    bool v_147;
    bool sc_12;
    bool sc_13;
    bool v_148;
    bool sc_14;
    bool v_149;
    float r;
    bool v_150;
    uint v_151;
    bool v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    bool v_156;
    uint cond_8;
    uint v_157;
    bool v_158;
    bool sc_15;
    float U64ToF32_ret;
    bool v_159;
    uint v_160;
    uint v_161;
    uint cond_9;
    uint v_162;
    uint v_163;
    uint v_164;
    bool v_165;
    float v_166;
    uint v_167;
    bool v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    bool v_172;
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
    bool v_236;
    uint v_237;
    bool v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    bool v_243;
    bool cond_17;
    uint v_244;
    uint v_245;
    uint v_246;
    bool v_247;
    bool v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint cond_18;
    uint cond_19;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    bool v_259;
    uint qv_2;
    bool half_set_1;
    bool rest_nonzero_1;
    uint v_260;
    uint v_261;
    bool v_262;
    uint cond_20;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    bool v_271;
    bool v_272;
    uint cond_21;
    uint v_273;
    uint v_274;
    uint v_275;
    bool v_276;
    bool sc_19;
    uint v_277;
    bool v_278;
    bool sc_20;
    uint v_279;
    uint qv_3;
    float v_280;
    float v_281;
    float v_282;
    float v_283;
    float r_1;
    bool v_284;
    float v_285;
    float cond_22;
    int v_286;
    float v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    bool v_292;
    uint v_293;
    uint FloatToHalf_ret;
    bool v_294;
    uint v_295;
    bool v_296;
    uint v_297;
    bool v_298;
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
    uint v_309;
    bool v_310;
    bool sc_21;
    bool v_311;
    uint v_312;
    bool v_313;
    bool sc_22;
    uint v_314;
    uint q;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    bool v_322;
    bool sc_23;
    bool v_323;
    uint v_324;
    bool v_325;
    bool sc_24;
    uint v_326;
    uint q_1;
    uint v_327;
    uint FloatToBits_ret;
    bool v_328;
    uint v_329;
    uint v_330;
    bool v_331;
    uint v_332;
    bool v_333;
    bool sc_25;
    uint v_334;
    uint v_335;
    uint v_336;
    uint FloatToBF16_ret;
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint lo_1;
    uint hi_1;
    bool v_343;
    float v_344;
    uint v_345;
    uint v_346;
    bool v_347;
    uint v_348;
    bool v_349;
    bool sc_26;
    uint lo_2;
    bool v_350;
    uint lo_3;
    bool v_351;
    uint lo_4;
    int v_352;
    uint v_353;
    uint lo_5;
    uint lo_6;
    uint hi_2;
    bool v_354;
    uint v_355;
    uint v_356;
    bool v_357;
    uint v_358;
    bool v_359;
    bool sc_27;
    uint F32ToI64_ret_lo;
    uint F32ToI64_ret_hi;
    bool v_360;
    bool v_361;
    float v_362;
    float v_363;
    float v_364;
    float v_365;
    uint v_366;
    float v_367;
    float v_368;
    float v_369;
    uint v_370;
    bool v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    bool v_375;
    uint cond_23;
    uint v_376;
    uint cond_lo;
    uint cond_hi_1;
    uint cond_lo_1;
    uint cond_hi_2;
    uint lo_7;
    uint hi_3;
    float v_377;
    float v_378;
    int v_379;
    uint v_380;
    uint cond_24;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    bool v_389;
    uint cond_25;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint cond_26;
    uint v_397;
    uint v_398;
    v = EWCast_gid;
    v_1 = EWCast_tid;
    while (true) {
        v_2 = cpar.dt;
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
        v_8 = cpar.st;
        while (true) {
            v_9 = v_8 == 1u;
            if (v_9) {
                sc_2 = v_9;
            } else {
                v_10 = v_8 == 2u;
                sc_2 = v_10;
            }
            if (sc_2) {
                break;
            }
            v_11 = v_8 == 6u;
            if (v_11) {
                sc_3 = v_11;
            } else {
                v_12 = v_8 == 7u;
                sc_3 = v_12;
            }
            if (sc_3) {
                break;
            }
            v_13 = v_8 == 5u;
            if (v_13) {
                break;
            }
            break;
        }
        v_14 = TSize_ret == 8u;
        if (v_14) {
            cond = 1u;
        } else {
            v_15 = 4u / TSize_ret;
            cond = v_15;
        }
        v_16 = cpar.gridX;
        v_17 = v.y;
        v_18 = v_17 * v_16;
        v_19 = v.x;
        v_20 = v_18 + v_19;
        v_21 = v_20 * 256u;
        v_22 = v_1.x;
        v_23 = v_21 + v_22;
        if (v_14) {
            cond_1 = 0u;
        } else {
            v_24 = cpar.doff;
            v_25 = v_24 / cond;
            cond_1 = v_25;
        }
        v_26 = v_23 + cond_1;
        if (v_14) {
            v_27 = cpar.n;
            v_28 = v_26 >= v_27;
            if (v_28) {
                break;
            }
        }
        v_29 = TSize_ret != 8u;
        if (v_29) {
            v_30 = v_26 * cond;
            v_31 = cpar.doff;
            v_32 = cpar.n;
            v_33 = v_31 + v_32;
            v_34 = v_30 >= v_33;
            sc_4 = v_34;
        } else {
            sc_4 = v_29;
        }
        if (sc_4) {
            break;
        }
        v_35 = cond > 1u;
        if (v_35) {
            v_36 = v_26 * 4u;
            v_37 = v_36 >> 2u;
            v_38 = CD.data[v_37];
            cond_2 = v_38;
        } else {
            cond_2 = 0u;
        }
        word = cond_2;
        l = 0u;
        while (true) {
            v_39 = l < cond;
            if (!(v_39)) {
                EWCast_returned = false;
                break;
            }
            if (v_14) {
                v_40 = int(v_26);
                cond_3 = v_40;
            } else {
                v_41 = v_26 * cond;
                v_42 = v_41 + l;
                v_43 = int(v_42);
                v_44 = cpar.doff;
                v_45 = int(v_44);
                v_46 = v_43 - v_45;
                cond_3 = v_46;
            }
            v_47 = cond_3 < 0;
            if (v_47) {
                sc_5 = v_47;
            } else {
                v_48 = cpar.n;
                v_49 = int(v_48);
                v_50 = cond_3 >= v_49;
                sc_5 = v_50;
            }
            if (sc_5) {
                word_1 = word;
                v_51 = l + 1u;
                word = word_1;
                l = v_51;
                continue;
            }
            v_52 = cpar.soff;
            v_53 = uint(cond_3);
            v_54 = v_52 + v_53;
            v_55 = v_8 == 0u;
            if (v_55) {
                sc_6 = v_55;
            } else {
                sc_6 = v_9;
            }
            if (sc_6) {
                sc_7 = sc_6;
            } else {
                v_56 = v_8 == 2u;
                sc_7 = v_56;
            }
            if (sc_7) {
                while (true) {
                    if (v_9) {
                        sc_8 = v_9;
                    } else {
                        v_57 = v_8 == 2u;
                        sc_8 = v_57;
                    }
                    if (sc_8) {
                        TSize_ret_1 = 2u;
                        break;
                    }
                    v_58 = v_8 == 6u;
                    if (v_58) {
                        sc_9 = v_58;
                    } else {
                        v_59 = v_8 == 7u;
                        sc_9 = v_59;
                    }
                    if (sc_9) {
                        TSize_ret_1 = 1u;
                        break;
                    }
                    v_60 = v_8 == 5u;
                    if (v_60) {
                        TSize_ret_1 = 8u;
                        break;
                    }
                    TSize_ret_1 = 4u;
                    break;
                }
                while (true) {
                    v_61 = TSize_ret_1 == 4u;
                    if (v_61) {
                        v_62 = v_54 * 4u;
                        v_63 = v_62 >> 2u;
                        v_64 = CS.data[v_63];
                        LoadBits_ret = v_64;
                        break;
                    }
                    v_65 = TSize_ret_1 == 2u;
                    if (v_65) {
                        v_66 = v_54 >> 1u;
                        v_67 = v_66 * 4u;
                        v_68 = v_67 >> 2u;
                        v_69 = CS.data[v_68];
                        v_70 = v_54 & 1u;
                        v_71 = v_70 * 16u;
                        v_72 = v_71 & 31u;
                        v_73 = v_69 >> ((v_72 & 31u));
                        v_74 = v_73 & 65535u;
                        LoadBits_ret = v_74;
                        break;
                    }
                    v_75 = v_54 >> 2u;
                    v_76 = v_75 * 4u;
                    v_77 = v_76 >> 2u;
                    v_78 = CS.data[v_77];
                    v_79 = v_54 & 3u;
                    v_80 = v_79 * 8u;
                    v_81 = v_80 & 31u;
                    v_82 = v_78 >> ((v_81 & 31u));
                    v_83 = v_82 & 255u;
                    LoadBits_ret = v_83;
                    break;
                }
                while (true) {
                    if (v_9) {
                        while (true) {
                            v_84 = LoadBits_ret & 32768u;
                            v_85 = v_84 << 16u;
                            v_86 = LoadBits_ret >> 10u;
                            v_87 = v_86 & 31u;
                            v_88 = LoadBits_ret & 1023u;
                            v_89 = v_87 == 31u;
                            if (v_89) {
                                v_90 = v_85 | 2139095040u;
                                v_91 = v_88 << 13u;
                                v_92 = v_90 | v_91;
                                v_93 = as_type<float>(v_92);
                                HalfToFloat_ret = v_93;
                                break;
                            }
                            v_94 = v_87 == 0u;
                            if (v_94) {
                                v_95 = v_88 == 0u;
                                if (v_95) {
                                    v_96 = as_type<float>(v_85);
                                    HalfToFloat_ret = v_96;
                                    break;
                                }
                                v_97 = float(v_88);
                                v_98 = v_97 * (5.9604645e-08f);
                                v_99 = as_type<uint>(v_98);
                                v_100 = v_99 | v_85;
                                v_101 = as_type<float>(v_100);
                                HalfToFloat_ret = v_101;
                                break;
                            }
                            v_102 = v_87 + 112u;
                            v_103 = v_102 << 23u;
                            v_104 = v_85 | v_103;
                            v_105 = v_88 << 13u;
                            v_106 = v_104 | v_105;
                            v_107 = as_type<float>(v_106);
                            HalfToFloat_ret = v_107;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_108 = v_8 == 2u;
                    if (v_108) {
                        v_109 = LoadBits_ret << 16u;
                        v_110 = as_type<float>(v_109);
                        BitsToFloat_ret = v_110;
                        break;
                    }
                    v_111 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_111;
                    break;
                }
                v_112 = as_type<uint>(BitsToFloat_ret);
                v_113 = v_112 & 2139095040u;
                v_114 = v_113 == 2139095040u;
                if (v_114) {
                    v_115 = v_112 & 8388607u;
                    v_116 = v_115 != 0u;
                    sc_10 = v_116;
                } else {
                    sc_10 = v_114;
                }
                if (sc_10) {
                    sc_11 = sc_10;
                } else {
                    v_117 = v_112 & 2147483647u;
                    v_118 = v_117 != 0u;
                    sc_11 = v_118;
                }
                fv = BitsToFloat_ret;
                iv_lo = 0u;
                iv_hi = 0u;
                nz = sc_11;
            } else {
                v_119 = v_8 == 5u;
                if (v_119) {
                    v_120 = v_54 * 8u;
                    v_121 = v_120 >> 2u;
                    v_122 = CS.data[v_121];
                    v_123 = v_120 + 4u;
                    v_124 = v_123 >> 2u;
                    v_125 = CS.data[v_124];
                    v_126 = v_122 | v_125;
                    v_127 = v_126 != 0u;
                    fv_1 = 0.0f;
                    iv_lo_1 = v_122;
                    iv_hi_1 = v_125;
                    nz_1 = v_127;
                } else {
                    v_128 = v_8 == 6u;
                    if (v_128) {
                        while (true) {
                            v_129 = v_54 >> 2u;
                            v_130 = v_129 * 4u;
                            v_131 = v_130 >> 2u;
                            v_132 = CS.data[v_131];
                            v_133 = v_54 & 3u;
                            v_134 = v_133 * 8u;
                            v_135 = v_134 & 31u;
                            v_136 = v_132 >> ((v_135 & 31u));
                            v_137 = v_136 & 255u;
                            break;
                        }
                        v_138 = v_137 != 0u;
                        if (v_138) {
                            cond_4 = 1u;
                        } else {
                            cond_4 = 0u;
                        }
                        if (v_138) {
                            cond_5 = 1.0f;
                        } else {
                            cond_5 = 0.0f;
                        }
                        fv_2 = cond_5;
                        iv_lo_2 = cond_4;
                        iv_hi_2 = 0u;
                        nz_2 = v_138;
                    } else {
                        while (true) {
                            v_139 = v_54 * 4u;
                            v_140 = v_139 >> 2u;
                            v_141 = CS.data[v_140];
                            break;
                        }
                        v_142 = v_8 == 4u;
                        if (v_142) {
                            cond_hi = 0u;
                        } else {
                            v_143 = v_141 & 2147483648u;
                            v_144 = v_143 != 0u;
                            if (v_144) {
                                cond_6 = 4294967295u;
                            } else {
                                cond_6 = 0u;
                            }
                            cond_hi = cond_6;
                        }
                        v_145 = v_141 != 0u;
                        fv_2 = 0.0f;
                        iv_lo_2 = v_141;
                        iv_hi_2 = cond_hi;
                        nz_2 = v_145;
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
            v_146 = v_2 == 6u;
            if (v_146) {
                if (nz) {
                    cond_7 = 1u;
                } else {
                    cond_7 = 0u;
                }
                lo = cond_7;
                hi = 0u;
            } else {
                v_147 = v_2 == 0u;
                if (v_147) {
                    sc_12 = v_147;
                } else {
                    sc_12 = v_3;
                }
                if (sc_12) {
                    sc_13 = sc_12;
                } else {
                    v_148 = v_2 == 2u;
                    sc_13 = v_148;
                }
                if (sc_13) {
                    if (sc_7) {
                        sc_14 = sc_7;
                    } else {
                        v_149 = v_8 == 6u;
                        sc_14 = v_149;
                    }
                    if (sc_14) {
                        r = fv;
                    } else {
                        v_150 = v_8 == 5u;
                        if (v_150) {
                            v_151 = iv_hi & 2147483648u;
                            v_152 = v_151 != 0u;
                            if (v_152) {
                                v_153 = ~iv_lo;
                                v_154 = v_153 + 1u;
                                v_155 = ~iv_hi;
                                v_156 = v_154 == 0u;
                                if (v_156) {
                                    cond_8 = 1u;
                                } else {
                                    cond_8 = 0u;
                                }
                                v_157 = v_155 + cond_8;
                                while (true) {
                                    v_158 = v_157 == 0u;
                                    if (v_158) {
                                        sc_15 = v_156;
                                    } else {
                                        sc_15 = v_158;
                                    }
                                    if (sc_15) {
                                        U64ToF32_ret = 0.0f;
                                        break;
                                    }
                                    v_159 = v_157 != 0u;
                                    if (v_159) {
                                        v_160 = uint(31) - uint(clz(v_157));
                                        v_161 = 31u - v_160;
                                        cond_9 = v_161;
                                    } else {
                                        v_162 = uint(31) - uint(clz(v_154));
                                        v_163 = 63u - v_162;
                                        cond_9 = v_163;
                                    }
                                    v_164 = 63u - cond_9;
                                    v_165 = v_164 < 24u;
                                    if (v_165) {
                                        v_166 = float(v_154);
                                        U64ToF32_ret = v_166;
                                        break;
                                    }
                                    v_167 = v_164 - 23u;
                                    v_168 = v_167 >= 32u;
                                    if (v_168) {
                                        v_169 = v_167 - 32u;
                                        v_170 = v_169 & 31u;
                                        v_171 = v_157 >> ((v_170 & 31u));
                                        v_172 = v_169 == 0u;
                                        v_173 = v_167 - 1u;
                                        v_174 = v_173 >= 32u;
                                        if (v_174) {
                                            v_175 = v_173 - 32u;
                                            v_176 = v_175 & 31u;
                                            v_177 = v_157 >> ((v_176 & 31u));
                                            v_178 = v_177 & 1u;
                                            v_179 = v_178 != 0u;
                                            cond_10 = v_179;
                                        } else {
                                            v_180 = v_173 & 31u;
                                            v_181 = v_154 >> ((v_180 & 31u));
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
                                            v_189 = v_157 & v_188;
                                            cond_11 = v_189;
                                        } else {
                                            cond_11 = 0u;
                                        }
                                        if (v_174) {
                                            cond_12 = v_154;
                                        } else {
                                            v_190 = v_173 & 31u;
                                            v_191 = 1u << ((v_190 & 31u));
                                            v_192 = v_191 - 1u;
                                            v_193 = v_154 & v_192;
                                            cond_12 = v_193;
                                        }
                                        v_194 = cond_11 | cond_12;
                                        v_195 = v_194 != 0u;
                                        qv = v_171;
                                        half_set = cond_10;
                                        rest_nonzero = v_195;
                                    } else {
                                        v_196 = v_167 & 31u;
                                        v_197 = v_154 >> ((v_196 & 31u));
                                        v_198 = v_167 == 0u;
                                        if (v_198) {
                                            cond_13 = 0u;
                                        } else {
                                            v_199 = 32u - v_167;
                                            v_200 = v_199 & 31u;
                                            v_201 = v_157 << ((v_200 & 31u));
                                            cond_13 = v_201;
                                        }
                                        v_202 = v_197 | cond_13;
                                        v_203 = v_167 - 1u;
                                        v_204 = v_203 & 31u;
                                        v_205 = v_154 >> ((v_204 & 31u));
                                        v_206 = v_205 & 1u;
                                        v_207 = v_206 != 0u;
                                        v_208 = v_203 == 0u;
                                        if (v_208) {
                                            cond_14 = 0u;
                                        } else {
                                            v_209 = 1u << ((v_204 & 31u));
                                            v_210 = v_209 - 1u;
                                            v_211 = v_154 & v_210;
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
                                    v_217 = float(v_167);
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
                                        v_236 = v_233 == 0u;
                                        v_237 = v_231 - 1u;
                                        v_238 = v_237 >= 32u;
                                        if (v_238) {
                                            v_239 = v_237 - 32u;
                                            v_240 = v_239 & 31u;
                                            v_241 = iv_hi >> ((v_240 & 31u));
                                            v_242 = v_241 & 1u;
                                            v_243 = v_242 != 0u;
                                            cond_17 = v_243;
                                        } else {
                                            v_244 = v_237 & 31u;
                                            v_245 = iv_lo >> ((v_244 & 31u));
                                            v_246 = v_245 & 1u;
                                            v_247 = v_246 != 0u;
                                            cond_17 = v_247;
                                        }
                                        v_248 = v_237 > 32u;
                                        if (v_248) {
                                            v_249 = v_237 - 32u;
                                            v_250 = v_249 & 31u;
                                            v_251 = 1u << ((v_250 & 31u));
                                            v_252 = v_251 - 1u;
                                            v_253 = iv_hi & v_252;
                                            cond_18 = v_253;
                                        } else {
                                            cond_18 = 0u;
                                        }
                                        if (v_238) {
                                            cond_19 = iv_lo;
                                        } else {
                                            v_254 = v_237 & 31u;
                                            v_255 = 1u << ((v_254 & 31u));
                                            v_256 = v_255 - 1u;
                                            v_257 = iv_lo & v_256;
                                            cond_19 = v_257;
                                        }
                                        v_258 = cond_18 | cond_19;
                                        v_259 = v_258 != 0u;
                                        qv_2 = v_235;
                                        half_set_1 = cond_17;
                                        rest_nonzero_1 = v_259;
                                    } else {
                                        v_260 = v_231 & 31u;
                                        v_261 = iv_lo >> ((v_260 & 31u));
                                        v_262 = v_231 == 0u;
                                        if (v_262) {
                                            cond_20 = 0u;
                                        } else {
                                            v_263 = 32u - v_231;
                                            v_264 = v_263 & 31u;
                                            v_265 = iv_hi << ((v_264 & 31u));
                                            cond_20 = v_265;
                                        }
                                        v_266 = v_261 | cond_20;
                                        v_267 = v_231 - 1u;
                                        v_268 = v_267 & 31u;
                                        v_269 = iv_lo >> ((v_268 & 31u));
                                        v_270 = v_269 & 1u;
                                        v_271 = v_270 != 0u;
                                        v_272 = v_267 == 0u;
                                        if (v_272) {
                                            cond_21 = 0u;
                                        } else {
                                            v_273 = 1u << ((v_268 & 31u));
                                            v_274 = v_273 - 1u;
                                            v_275 = iv_lo & v_274;
                                            cond_21 = v_275;
                                        }
                                        v_276 = cond_21 != 0u;
                                        qv_2 = v_266;
                                        half_set_1 = v_271;
                                        rest_nonzero_1 = v_276;
                                    }
                                    if (half_set_1) {
                                        if (rest_nonzero_1) {
                                            sc_19 = rest_nonzero_1;
                                        } else {
                                            v_277 = qv_2 & 1u;
                                            v_278 = v_277 != 0u;
                                            sc_19 = v_278;
                                        }
                                        sc_20 = sc_19;
                                    } else {
                                        sc_20 = half_set_1;
                                    }
                                    if (sc_20) {
                                        v_279 = qv_2 + 1u;
                                        qv_3 = v_279;
                                    } else {
                                        qv_3 = qv_2;
                                    }
                                    v_280 = float(qv_3);
                                    v_281 = float(v_231);
                                    v_282 = exp2(v_281);
                                    v_283 = v_280 * v_282;
                                    U64ToF32_ret_1 = v_283;
                                    break;
                                }
                                cond_15 = U64ToF32_ret_1;
                            }
                            r_1 = cond_15;
                        } else {
                            v_284 = v_8 == 4u;
                            if (v_284) {
                                v_285 = float(iv_lo);
                                cond_22 = v_285;
                            } else {
                                v_286 = int(iv_lo);
                                v_287 = float(v_286);
                                cond_22 = v_287;
                            }
                            r_1 = cond_22;
                        }
                        r = r_1;
                    }
                    while (true) {
                        if (v_3) {
                            while (true) {
                                v_288 = as_type<uint>(r);
                                v_289 = v_288 >> 16u;
                                v_290 = v_289 & 32768u;
                                v_291 = v_288 & 2147483647u;
                                v_292 = v_291 > 2139095040u;
                                if (v_292) {
                                    v_293 = v_290 | 32256u;
                                    FloatToHalf_ret = v_293;
                                    break;
                                }
                                v_294 = v_291 >= 1199566848u;
                                if (v_294) {
                                    v_295 = v_290 | 31744u;
                                    FloatToHalf_ret = v_295;
                                    break;
                                }
                                v_296 = v_291 < 855638017u;
                                if (v_296) {
                                    FloatToHalf_ret = v_290;
                                    break;
                                }
                                v_297 = v_291 >> 23u;
                                v_298 = v_297 < 113u;
                                if (v_298) {
                                    v_299 = v_291 & 8388607u;
                                    v_300 = v_299 | 8388608u;
                                    v_301 = 126u - v_297;
                                    v_302 = v_301 & 31u;
                                    v_303 = v_300 >> ((v_302 & 31u));
                                    v_304 = 1u << ((v_302 & 31u));
                                    v_305 = v_304 - 1u;
                                    v_306 = v_300 & v_305;
                                    v_307 = v_301 - 1u;
                                    v_308 = v_307 & 31u;
                                    v_309 = 1u << ((v_308 & 31u));
                                    v_310 = v_306 > v_309;
                                    if (v_310) {
                                        sc_21 = v_310;
                                    } else {
                                        v_311 = v_306 == v_309;
                                        if (v_311) {
                                            v_312 = v_303 & 1u;
                                            v_313 = v_312 != 0u;
                                            sc_22 = v_313;
                                        } else {
                                            sc_22 = v_311;
                                        }
                                        sc_21 = sc_22;
                                    }
                                    if (sc_21) {
                                        v_314 = v_303 + 1u;
                                        q = v_314;
                                    } else {
                                        q = v_303;
                                    }
                                    v_315 = v_290 | q;
                                    FloatToHalf_ret = v_315;
                                    break;
                                }
                                v_316 = v_291 & 8388607u;
                                v_317 = v_297 - 112u;
                                v_318 = v_317 << 10u;
                                v_319 = v_316 >> 13u;
                                v_320 = v_318 | v_319;
                                v_321 = v_316 & 8191u;
                                v_322 = v_321 > 4096u;
                                if (v_322) {
                                    sc_23 = v_322;
                                } else {
                                    v_323 = v_321 == 4096u;
                                    if (v_323) {
                                        v_324 = v_320 & 1u;
                                        v_325 = v_324 != 0u;
                                        sc_24 = v_325;
                                    } else {
                                        sc_24 = v_323;
                                    }
                                    sc_23 = sc_24;
                                }
                                if (sc_23) {
                                    v_326 = v_320 + 1u;
                                    q_1 = v_326;
                                } else {
                                    q_1 = v_320;
                                }
                                v_327 = v_290 | q_1;
                                FloatToHalf_ret = v_327;
                                break;
                            }
                            FloatToBits_ret = FloatToHalf_ret;
                            break;
                        }
                        v_328 = v_2 == 2u;
                        if (v_328) {
                            while (true) {
                                v_329 = as_type<uint>(r);
                                v_330 = v_329 & 2139095040u;
                                v_331 = v_330 == 2139095040u;
                                if (v_331) {
                                    v_332 = v_329 & 8388607u;
                                    v_333 = v_332 != 0u;
                                    sc_25 = v_333;
                                } else {
                                    sc_25 = v_331;
                                }
                                if (sc_25) {
                                    v_334 = v_329 >> 16u;
                                    v_335 = v_334 | 64u;
                                    v_336 = v_335 & 65535u;
                                    FloatToBF16_ret = v_336;
                                    break;
                                }
                                v_337 = v_329 + 32767u;
                                v_338 = v_329 >> 16u;
                                v_339 = v_338 & 1u;
                                v_340 = v_337 + v_339;
                                v_341 = v_340 >> 16u;
                                FloatToBF16_ret = v_341;
                                break;
                            }
                            FloatToBits_ret = FloatToBF16_ret;
                            break;
                        }
                        v_342 = as_type<uint>(r);
                        FloatToBits_ret = v_342;
                        break;
                    }
                    lo_1 = FloatToBits_ret;
                    hi_1 = 0u;
                } else {
                    v_343 = v_2 == 3u;
                    if (v_343) {
                        if (sc_7) {
                            v_344 = trunc(fv);
                            v_345 = as_type<uint>(fv);
                            v_346 = v_345 & 2139095040u;
                            v_347 = v_346 == 2139095040u;
                            if (v_347) {
                                v_348 = v_345 & 8388607u;
                                v_349 = v_348 != 0u;
                                sc_26 = v_349;
                            } else {
                                sc_26 = v_347;
                            }
                            if (sc_26) {
                                lo_2 = 0u;
                            } else {
                                v_350 = v_344 >= (2.1474836e+09f);
                                if (v_350) {
                                    lo_3 = 2147483647u;
                                } else {
                                    v_351 = v_344 <= ((-2.1474836e+09f));
                                    if (v_351) {
                                        lo_4 = 2147483648u;
                                    } else {
                                        v_352 = int(v_344);
                                        v_353 = uint(v_352);
                                        lo_4 = v_353;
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
                        v_354 = v_2 == 5u;
                        if (v_354) {
                            if (sc_7) {
                                while (true) {
                                    v_355 = as_type<uint>(fv);
                                    v_356 = v_355 & 2139095040u;
                                    v_357 = v_356 == 2139095040u;
                                    if (v_357) {
                                        v_358 = v_355 & 8388607u;
                                        v_359 = v_358 != 0u;
                                        sc_27 = v_359;
                                    } else {
                                        sc_27 = v_357;
                                    }
                                    if (sc_27) {
                                        F32ToI64_ret_lo = 0u;
                                        F32ToI64_ret_hi = 0u;
                                        break;
                                    }
                                    v_360 = fv >= (9.223372e+18f);
                                    if (v_360) {
                                        F32ToI64_ret_lo = 4294967295u;
                                        F32ToI64_ret_hi = 2147483647u;
                                        break;
                                    }
                                    v_361 = fv <= ((-9.223372e+18f));
                                    if (v_361) {
                                        F32ToI64_ret_lo = 0u;
                                        F32ToI64_ret_hi = 2147483648u;
                                        break;
                                    }
                                    v_362 = trunc(fv);
                                    v_363 = abs(v_362);
                                    v_364 = v_363 / (4.2949673e+09f);
                                    v_365 = floor(v_364);
                                    v_366 = uint(v_365);
                                    v_367 = float(v_366);
                                    v_368 = v_367 * (4.2949673e+09f);
                                    v_369 = v_363 - v_368;
                                    v_370 = uint(v_369);
                                    v_371 = fv < 0.0f;
                                    if (v_371) {
                                        v_372 = ~v_370;
                                        v_373 = v_372 + 1u;
                                        v_374 = ~v_366;
                                        v_375 = v_373 == 0u;
                                        if (v_375) {
                                            cond_23 = 1u;
                                        } else {
                                            cond_23 = 0u;
                                        }
                                        v_376 = v_374 + cond_23;
                                        cond_lo = v_373;
                                        cond_hi_1 = v_376;
                                    } else {
                                        cond_lo = v_370;
                                        cond_hi_1 = v_366;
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
                                v_377 = trunc(fv);
                                v_378 = clamp(v_377, 0.0f, 4.294967e+09f);
                                v_379 = int(v_378);
                                v_380 = uint(v_379);
                                cond_24 = v_380;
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
            if (v_14) {
                v_381 = cpar.doff;
                v_382 = v_381 + v_53;
                v_383 = v_382 * 8u;
                v_384 = v_383 >> 2u;
                CD.data[v_384] = lo;
                v_385 = v_383 + 4u;
                v_386 = v_385 >> 2u;
                CD.data[v_386] = hi;
                EWCast_returned = true;
                break;
            }
            if (v_35) {
                v_387 = TSize_ret * 8u;
                v_388 = l * v_387;
                v_389 = TSize_ret == 2u;
                if (v_389) {
                    cond_25 = 65535u;
                } else {
                    cond_25 = 255u;
                }
                v_390 = v_388 & 31u;
                v_391 = cond_25 << ((v_390 & 31u));
                v_392 = ~v_391;
                v_393 = word & v_392;
                v_394 = lo << ((v_390 & 31u));
                v_395 = v_394 & v_391;
                v_396 = v_393 | v_395;
                cond_26 = v_396;
            } else {
                cond_26 = lo;
            }
            word_1 = cond_26;
            v_51 = l + 1u;
            word = word_1;
            l = v_51;
        }
        if (EWCast_returned) {
            break;
        }
        v_397 = v_26 * 4u;
        v_398 = v_397 >> 2u;
        CD.data[v_398] = word;
        break;
    }
    return;
}

