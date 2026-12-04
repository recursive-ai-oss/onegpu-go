// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct GatherParams_mem {
    uint mode;
    uint n;
    uint sz;
    uint isz;
    uint doff;
    uint ioff;
    uint ooff;
    uint gridX;
    uint opcode;
    uint pad0;
    uint u[16];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(GatherParams_mem) == 104, "GatherParams_mem size");
static_assert(__builtin_offsetof(GatherParams_mem, mode) == 0, "GatherParams_mem.mode offset");
static_assert(__builtin_offsetof(GatherParams_mem, n) == 4, "GatherParams_mem.n offset");
static_assert(__builtin_offsetof(GatherParams_mem, sz) == 8, "GatherParams_mem.sz offset");
static_assert(__builtin_offsetof(GatherParams_mem, isz) == 12, "GatherParams_mem.isz offset");
static_assert(__builtin_offsetof(GatherParams_mem, doff) == 16, "GatherParams_mem.doff offset");
static_assert(__builtin_offsetof(GatherParams_mem, ioff) == 20, "GatherParams_mem.ioff offset");
static_assert(__builtin_offsetof(GatherParams_mem, ooff) == 24, "GatherParams_mem.ooff offset");
static_assert(__builtin_offsetof(GatherParams_mem, gridX) == 28, "GatherParams_mem.gridX offset");
static_assert(__builtin_offsetof(GatherParams_mem, opcode) == 32, "GatherParams_mem.opcode offset");
static_assert(__builtin_offsetof(GatherParams_mem, pad0) == 36, "GatherParams_mem.pad0 offset");
static_assert(__builtin_offsetof(GatherParams_mem, u) == 40, "GatherParams_mem.u offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void GtGather(
    constant GatherParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GD [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GI [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GO [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GS [[buffer(4)]],
    uint3 GtGather_gid_in [[threadgroup_position_in_grid]],
    uint3 GtGather_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 GtGather_gid = uint3(GtGather_gid_in);
    thread uint3 GtGather_tid = uint3(GtGather_tid_in);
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
    bool v_11;
    uint v_12;
    bool v_13;
    bool sc;
    uint v_14;
    uint v_15;
    bool v_16;
    uint v_17;
    bool v_18;
    uint v_19;
    bool v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    bool v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    int v_38;
    uint v_39;
    bool v_40;
    uint cond;
    bool v_41;
    bool LoadIndex_ret;
    int v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    int v_46;
    bool v_47;
    uint jj;
    bool sc_1;
    int v_48;
    bool v_49;
    int v_50;
    bool v_51;
    bool NormIndex_ret;
    uint jj_1;
    int v_52;
    uint v_53;
    bool v_54;
    uint v_55;
    bool v_56;
    uint v_57;
    bool v_58;
    uint v_59;
    bool Source_ret;
    uint src;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    bool v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint rem;
    uint base;
    int d;
    bool v_70;
    uint v_71;
    bool v_72;
    int v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    bool v_77;
    int v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint base_1;
    uint rem_1;
    uint base_2;
    int v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    bool v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    int v_93;
    uint v_94;
    bool v_95;
    uint cond_1;
    bool v_96;
    bool LoadIndex_ret_1;
    int v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    int v_101;
    bool v_102;
    uint jj_2;
    bool sc_2;
    uint v_103;
    int v_104;
    bool v_105;
    int v_106;
    bool v_107;
    bool NormIndex_ret_1;
    uint jj_3;
    int v_108;
    uint v_109;
    bool v_110;
    uint v_111;
    bool v_112;
    uint v_113;
    bool v_114;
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
    uint base_3;
    uint j;
    bool v_130;
    bool Source_ret_1;
    bool Source_returned;
    bool v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    bool v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    int v_144;
    uint v_145;
    bool v_146;
    uint cond_2;
    bool v_147;
    bool LoadIndex_ret_2;
    int v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    int v_152;
    bool v_153;
    uint jj_4;
    bool sc_3;
    uint v_154;
    uint v_155;
    int v_156;
    bool v_157;
    int v_158;
    bool v_159;
    bool NormIndex_ret_2;
    uint jj_5;
    int v_160;
    uint v_161;
    bool v_162;
    uint v_163;
    bool v_164;
    uint v_165;
    uint v_166;
    bool v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint base_4;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_lo;
    uint v_hi;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    bool v_193;
    bool v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint cond_3;
    bool Source_ret_2;
    uint word;
    uint l;
    bool v_198;
    uint v_199;
    int v_200;
    int v_201;
    int v_202;
    bool v_203;
    bool sc_4;
    int v_204;
    bool v_205;
    bool Source_ret_3;
    uint word_1;
    uint v_206;
    uint v_207;
    uint v_208;
    bool v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    bool v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    int v_227;
    uint v_228;
    bool v_229;
    uint cond_4;
    bool v_230;
    bool LoadIndex_ret_3;
    int v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    int v_235;
    bool v_236;
    uint jj_6;
    bool sc_5;
    int v_237;
    bool v_238;
    int v_239;
    bool v_240;
    bool NormIndex_ret_3;
    uint jj_7;
    int v_241;
    uint v_242;
    bool v_243;
    uint v_244;
    bool v_245;
    uint v_246;
    bool v_247;
    uint v_248;
    bool Source_ret_4;
    uint src_1;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    bool v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint rem_2;
    uint base_5;
    int d_1;
    bool v_259;
    uint v_260;
    bool v_261;
    int v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    bool v_266;
    int v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint base_6;
    uint rem_3;
    uint base_7;
    int v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    bool v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    int v_282;
    uint v_283;
    bool v_284;
    uint cond_5;
    bool v_285;
    bool LoadIndex_ret_4;
    int v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    int v_290;
    bool v_291;
    uint jj_8;
    bool sc_6;
    uint v_292;
    int v_293;
    bool v_294;
    int v_295;
    bool v_296;
    bool NormIndex_ret_4;
    uint jj_9;
    int v_297;
    uint v_298;
    bool v_299;
    uint v_300;
    bool v_301;
    uint v_302;
    bool v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint base_8;
    uint j_1;
    bool v_319;
    bool Source_ret_5;
    bool Source_returned_1;
    bool v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    bool v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
    int v_333;
    uint v_334;
    bool v_335;
    uint cond_6;
    bool v_336;
    bool LoadIndex_ret_5;
    int v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    int v_341;
    bool v_342;
    uint jj_10;
    bool sc_7;
    uint v_343;
    uint v_344;
    int v_345;
    bool v_346;
    int v_347;
    bool v_348;
    bool NormIndex_ret_5;
    uint jj_11;
    int v_349;
    uint v_350;
    bool v_351;
    uint v_352;
    bool v_353;
    uint v_354;
    uint v_355;
    bool v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint base_9;
    uint v_362;
    bool v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    uint LoadBits_ret;
    bool v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint bits;
    uint v_386;
    uint v_387;
    bool v_388;
    uint cond_7;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint cond_8;
    uint v_396;
    uint v_397;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GtGather_gid;
    v_2 = GtGather_tid;
    while (true) {
        v_3 = gp.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = v_10 == 0u;
        if (v_11) {
            v_12 = gp.opcode;
            v_13 = v_12 != 0u;
            sc = v_13;
        } else {
            sc = v_11;
        }
        if (sc) {
            v_14 = gp.opcode;
            GS.data[1u] = v_14;
        }
        v_15 = gp.sz;
        v_16 = v_15 == 8u;
        if (v_16) {
            v_17 = gp.n;
            v_18 = v_10 >= v_17;
            if (v_18) {
                break;
            }
            while (true) {
                v_19 = gp.mode;
                v_20 = v_19 == 0u;
                if (v_20) {
                    v_21 = gp.u[1];
                    v_22 = gp.u[2];
                    v_23 = gp.u[3];
                    v_24 = v_10 % v_22;
                    v_25 = v_10 / v_22;
                    v_26 = v_25 % v_23;
                    v_27 = v_25 / v_23;
                    v_28 = gp.isz;
                    v_29 = gp.ioff;
                    v_30 = v_29 + v_26;
                    while (true) {
                        v_31 = v_28 == 8u;
                        if (v_31) {
                            v_32 = v_30 * 8u;
                            v_33 = v_32 >> 2u;
                            v_34 = GI.data[v_33];
                            v_35 = v_32 + 4u;
                            v_36 = v_35 >> 2u;
                            v_37 = GI.data[v_36];
                            v_38 = int(v_34);
                            v_39 = v_34 & 2147483648u;
                            v_40 = v_39 != 0u;
                            if (v_40) {
                                cond = 4294967295u;
                            } else {
                                cond = 0u;
                            }
                            v_41 = v_37 == cond;
                            LoadIndex_ret = v_41;
                            v_42 = v_38;
                            break;
                        }
                        v_43 = v_30 * 4u;
                        v_44 = v_43 >> 2u;
                        v_45 = GI.data[v_44];
                        v_46 = int(v_45);
                        LoadIndex_ret = true;
                        v_42 = v_46;
                        break;
                    }
                    v_47 = !LoadIndex_ret;
                    if (v_47) {
                        jj = 0u;
                        sc_1 = v_47;
                    } else {
                        while (true) {
                            v_48 = int(v_21);
                            v_49 = v_42 < 0;
                            if (v_49) {
                                v_50 = -v_48;
                                v_51 = v_42 < v_50;
                                if (v_51) {
                                    NormIndex_ret = false;
                                    jj_1 = 0u;
                                    break;
                                }
                                v_52 = v_42 + v_48;
                                v_53 = uint(v_52);
                                NormIndex_ret = true;
                                jj_1 = v_53;
                                break;
                            }
                            v_54 = v_42 >= v_48;
                            if (v_54) {
                                NormIndex_ret = false;
                                jj_1 = 0u;
                                break;
                            }
                            v_55 = uint(v_42);
                            NormIndex_ret = true;
                            jj_1 = v_55;
                            break;
                        }
                        v_56 = !NormIndex_ret;
                        jj = jj_1;
                        sc_1 = v_56;
                    }
                    if (sc_1) {
                        v_57 = gp.opcode;
                        v_58 = v_57 != 0u;
                        if (v_58) {
                            v_59 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_26, memory_order_relaxed);
                        }
                        Source_ret = false;
                        src = 0u;
                        break;
                    }
                    v_60 = gp.doff;
                    v_61 = v_27 * v_21;
                    v_62 = v_61 + jj;
                    v_63 = v_62 * v_22;
                    v_64 = v_60 + v_63;
                    v_65 = v_64 + v_24;
                    Source_ret = true;
                    src = v_65;
                    break;
                }
                v_66 = v_19 == 1u;
                if (v_66) {
                    v_67 = gp.u[0];
                    v_68 = gp.u[1];
                    v_69 = gp.doff;
                    rem = v_10;
                    base = v_69;
                    d = 5;
                    while (true) {
                        v_70 = d >= 0;
                        if (!(v_70)) {
                            break;
                        }
                        v_71 = uint(d);
                        v_72 = v_71 < v_67;
                        if (v_72) {
                            v_73 = 4 + d;
                            v_74 = gp.u[v_73];
                            v_75 = rem % v_74;
                            v_76 = rem / v_74;
                            v_77 = v_71 != v_68;
                            if (v_77) {
                                v_78 = 10 + d;
                                v_79 = gp.u[v_78];
                                v_80 = v_75 * v_79;
                                v_81 = base + v_80;
                                base_1 = v_81;
                            } else {
                                base_1 = base;
                            }
                            rem_1 = v_76;
                            base_2 = base_1;
                        } else {
                            rem_1 = rem;
                            base_2 = base;
                        }
                        v_82 = d - 1;
                        rem = rem_1;
                        base = base_2;
                        d = v_82;
                    }
                    v_83 = gp.isz;
                    v_84 = gp.ioff;
                    v_85 = v_84 + v_10;
                    while (true) {
                        v_86 = v_83 == 8u;
                        if (v_86) {
                            v_87 = v_85 * 8u;
                            v_88 = v_87 >> 2u;
                            v_89 = GI.data[v_88];
                            v_90 = v_87 + 4u;
                            v_91 = v_90 >> 2u;
                            v_92 = GI.data[v_91];
                            v_93 = int(v_89);
                            v_94 = v_89 & 2147483648u;
                            v_95 = v_94 != 0u;
                            if (v_95) {
                                cond_1 = 4294967295u;
                            } else {
                                cond_1 = 0u;
                            }
                            v_96 = v_92 == cond_1;
                            LoadIndex_ret_1 = v_96;
                            v_97 = v_93;
                            break;
                        }
                        v_98 = v_85 * 4u;
                        v_99 = v_98 >> 2u;
                        v_100 = GI.data[v_99];
                        v_101 = int(v_100);
                        LoadIndex_ret_1 = true;
                        v_97 = v_101;
                        break;
                    }
                    v_102 = !LoadIndex_ret_1;
                    if (v_102) {
                        jj_2 = 0u;
                        sc_2 = v_102;
                    } else {
                        v_103 = gp.u[2];
                        while (true) {
                            v_104 = int(v_103);
                            v_105 = v_97 < 0;
                            if (v_105) {
                                v_106 = -v_104;
                                v_107 = v_97 < v_106;
                                if (v_107) {
                                    NormIndex_ret_1 = false;
                                    jj_3 = 0u;
                                    break;
                                }
                                v_108 = v_97 + v_104;
                                v_109 = uint(v_108);
                                NormIndex_ret_1 = true;
                                jj_3 = v_109;
                                break;
                            }
                            v_110 = v_97 >= v_104;
                            if (v_110) {
                                NormIndex_ret_1 = false;
                                jj_3 = 0u;
                                break;
                            }
                            v_111 = uint(v_97);
                            NormIndex_ret_1 = true;
                            jj_3 = v_111;
                            break;
                        }
                        v_112 = !NormIndex_ret_1;
                        jj_2 = jj_3;
                        sc_2 = v_112;
                    }
                    if (sc_2) {
                        v_113 = gp.opcode;
                        v_114 = v_113 != 0u;
                        if (v_114) {
                            v_115 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_10, memory_order_relaxed);
                        }
                        Source_ret = false;
                        src = 0u;
                        break;
                    }
                    v_116 = gp.u[3];
                    v_117 = jj_2 * v_116;
                    v_118 = base + v_117;
                    Source_ret = true;
                    src = v_118;
                    break;
                }
                v_119 = gp.u[0];
                v_120 = gp.u[2];
                v_121 = v_10 / v_120;
                v_122 = v_10 % v_120;
                v_123 = gp.doff;
                v_124 = gp.u[1];
                v_125 = v_121 / v_124;
                v_126 = gp.u[3];
                v_127 = v_125 * v_126;
                v_128 = v_123 + v_127;
                v_129 = v_128 + v_122;
                base_3 = v_129;
                j = 0u;
                while (true) {
                    v_130 = j < 6u;
                    if (!(v_130)) {
                        Source_ret_1 = false;
                        Source_returned = false;
                        break;
                    }
                    v_131 = j < v_119;
                    if (v_131) {
                        v_132 = gp.isz;
                        v_133 = gp.ioff;
                        v_134 = v_121 * v_119;
                        v_135 = v_133 + v_134;
                        v_136 = v_135 + j;
                        while (true) {
                            v_137 = v_132 == 8u;
                            if (v_137) {
                                v_138 = v_136 * 8u;
                                v_139 = v_138 >> 2u;
                                v_140 = GI.data[v_139];
                                v_141 = v_138 + 4u;
                                v_142 = v_141 >> 2u;
                                v_143 = GI.data[v_142];
                                v_144 = int(v_140);
                                v_145 = v_140 & 2147483648u;
                                v_146 = v_145 != 0u;
                                if (v_146) {
                                    cond_2 = 4294967295u;
                                } else {
                                    cond_2 = 0u;
                                }
                                v_147 = v_143 == cond_2;
                                LoadIndex_ret_2 = v_147;
                                v_148 = v_144;
                                break;
                            }
                            v_149 = v_136 * 4u;
                            v_150 = v_149 >> 2u;
                            v_151 = GI.data[v_150];
                            v_152 = int(v_151);
                            LoadIndex_ret_2 = true;
                            v_148 = v_152;
                            break;
                        }
                        v_153 = !LoadIndex_ret_2;
                        if (v_153) {
                            jj_4 = 0u;
                            sc_3 = v_153;
                        } else {
                            v_154 = 4u + j;
                            v_155 = gp.u[v_154];
                            while (true) {
                                v_156 = int(v_155);
                                v_157 = v_148 < 0;
                                if (v_157) {
                                    v_158 = -v_156;
                                    v_159 = v_148 < v_158;
                                    if (v_159) {
                                        NormIndex_ret_2 = false;
                                        jj_5 = 0u;
                                        break;
                                    }
                                    v_160 = v_148 + v_156;
                                    v_161 = uint(v_160);
                                    NormIndex_ret_2 = true;
                                    jj_5 = v_161;
                                    break;
                                }
                                v_162 = v_148 >= v_156;
                                if (v_162) {
                                    NormIndex_ret_2 = false;
                                    jj_5 = 0u;
                                    break;
                                }
                                v_163 = uint(v_148);
                                NormIndex_ret_2 = true;
                                jj_5 = v_163;
                                break;
                            }
                            v_164 = !NormIndex_ret_2;
                            jj_4 = jj_5;
                            sc_3 = v_164;
                        }
                        if (sc_3) {
                            v_165 = v_134 + j;
                            v_166 = gp.opcode;
                            v_167 = v_166 != 0u;
                            if (v_167) {
                                v_168 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_165, memory_order_relaxed);
                            }
                            Source_ret_1 = false;
                            Source_returned = true;
                            break;
                        }
                        v_169 = 10u + j;
                        v_170 = gp.u[v_169];
                        v_171 = jj_4 * v_170;
                        v_172 = base_3 + v_171;
                        base_4 = v_172;
                    } else {
                        base_4 = base_3;
                    }
                    v_173 = j + 1u;
                    base_3 = base_4;
                    j = v_173;
                }
                if (Source_returned) {
                    Source_ret = Source_ret_1;
                    src = 0u;
                    break;
                }
                Source_ret = true;
                src = base_3;
                break;
            }
            if (Source_ret) {
                v_174 = src * 8u;
                v_175 = v_174 >> 2u;
                v_176 = GD.data[v_175];
                v_177 = v_174 + 4u;
                v_178 = v_177 >> 2u;
                v_179 = GD.data[v_178];
                v_lo = v_176;
                v_hi = v_179;
            } else {
                v_lo = 0u;
                v_hi = 0u;
            }
            v_180 = gp.ooff;
            v_181 = v_180 + v_10;
            v_182 = v_181 * 8u;
            v_183 = v_182 >> 2u;
            GO.data[v_183] = v_lo;
            v_184 = v_182 + 4u;
            v_185 = v_184 >> 2u;
            GO.data[v_185] = v_hi;
            break;
        }
        v_186 = 4u / v_15;
        v_187 = gp.ooff;
        v_188 = v_187 / v_186;
        v_189 = v_10 + v_188;
        v_190 = v_189 * v_186;
        v_191 = gp.n;
        v_192 = v_187 + v_191;
        v_193 = v_190 >= v_192;
        if (v_193) {
            break;
        }
        v_194 = v_186 > 1u;
        if (v_194) {
            v_195 = v_189 * 4u;
            v_196 = v_195 >> 2u;
            v_197 = GO.data[v_196];
            cond_3 = v_197;
        } else {
            cond_3 = 0u;
        }
        Source_ret_2 = false;
        word = cond_3;
        l = 0u;
        while (true) {
            v_198 = l < v_186;
            if (!(v_198)) {
                break;
            }
            v_199 = v_190 + l;
            v_200 = int(v_199);
            v_201 = int(v_187);
            v_202 = v_200 - v_201;
            v_203 = v_202 < 0;
            if (v_203) {
                sc_4 = v_203;
            } else {
                v_204 = int(v_191);
                v_205 = v_202 >= v_204;
                sc_4 = v_205;
            }
            if (sc_4) {
                Source_ret_3 = Source_ret_2;
                word_1 = word;
                v_206 = l + 1u;
                Source_ret_2 = Source_ret_3;
                word = word_1;
                l = v_206;
                continue;
            }
            v_207 = uint(v_202);
            while (true) {
                v_208 = gp.mode;
                v_209 = v_208 == 0u;
                if (v_209) {
                    v_210 = gp.u[1];
                    v_211 = gp.u[2];
                    v_212 = gp.u[3];
                    v_213 = v_207 % v_211;
                    v_214 = v_207 / v_211;
                    v_215 = v_214 % v_212;
                    v_216 = v_214 / v_212;
                    v_217 = gp.isz;
                    v_218 = gp.ioff;
                    v_219 = v_218 + v_215;
                    while (true) {
                        v_220 = v_217 == 8u;
                        if (v_220) {
                            v_221 = v_219 * 8u;
                            v_222 = v_221 >> 2u;
                            v_223 = GI.data[v_222];
                            v_224 = v_221 + 4u;
                            v_225 = v_224 >> 2u;
                            v_226 = GI.data[v_225];
                            v_227 = int(v_223);
                            v_228 = v_223 & 2147483648u;
                            v_229 = v_228 != 0u;
                            if (v_229) {
                                cond_4 = 4294967295u;
                            } else {
                                cond_4 = 0u;
                            }
                            v_230 = v_226 == cond_4;
                            LoadIndex_ret_3 = v_230;
                            v_231 = v_227;
                            break;
                        }
                        v_232 = v_219 * 4u;
                        v_233 = v_232 >> 2u;
                        v_234 = GI.data[v_233];
                        v_235 = int(v_234);
                        LoadIndex_ret_3 = true;
                        v_231 = v_235;
                        break;
                    }
                    v_236 = !LoadIndex_ret_3;
                    if (v_236) {
                        jj_6 = 0u;
                        sc_5 = v_236;
                    } else {
                        while (true) {
                            v_237 = int(v_210);
                            v_238 = v_231 < 0;
                            if (v_238) {
                                v_239 = -v_237;
                                v_240 = v_231 < v_239;
                                if (v_240) {
                                    NormIndex_ret_3 = false;
                                    jj_7 = 0u;
                                    break;
                                }
                                v_241 = v_231 + v_237;
                                v_242 = uint(v_241);
                                NormIndex_ret_3 = true;
                                jj_7 = v_242;
                                break;
                            }
                            v_243 = v_231 >= v_237;
                            if (v_243) {
                                NormIndex_ret_3 = false;
                                jj_7 = 0u;
                                break;
                            }
                            v_244 = uint(v_231);
                            NormIndex_ret_3 = true;
                            jj_7 = v_244;
                            break;
                        }
                        v_245 = !NormIndex_ret_3;
                        jj_6 = jj_7;
                        sc_5 = v_245;
                    }
                    if (sc_5) {
                        v_246 = gp.opcode;
                        v_247 = v_246 != 0u;
                        if (v_247) {
                            v_248 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_215, memory_order_relaxed);
                        }
                        Source_ret_4 = false;
                        src_1 = 0u;
                        break;
                    }
                    v_249 = gp.doff;
                    v_250 = v_216 * v_210;
                    v_251 = v_250 + jj_6;
                    v_252 = v_251 * v_211;
                    v_253 = v_249 + v_252;
                    v_254 = v_253 + v_213;
                    Source_ret_4 = true;
                    src_1 = v_254;
                    break;
                }
                v_255 = v_208 == 1u;
                if (v_255) {
                    v_256 = gp.u[0];
                    v_257 = gp.u[1];
                    v_258 = gp.doff;
                    rem_2 = v_207;
                    base_5 = v_258;
                    d_1 = 5;
                    while (true) {
                        v_259 = d_1 >= 0;
                        if (!(v_259)) {
                            break;
                        }
                        v_260 = uint(d_1);
                        v_261 = v_260 < v_256;
                        if (v_261) {
                            v_262 = 4 + d_1;
                            v_263 = gp.u[v_262];
                            v_264 = rem_2 % v_263;
                            v_265 = rem_2 / v_263;
                            v_266 = v_260 != v_257;
                            if (v_266) {
                                v_267 = 10 + d_1;
                                v_268 = gp.u[v_267];
                                v_269 = v_264 * v_268;
                                v_270 = base_5 + v_269;
                                base_6 = v_270;
                            } else {
                                base_6 = base_5;
                            }
                            rem_3 = v_265;
                            base_7 = base_6;
                        } else {
                            rem_3 = rem_2;
                            base_7 = base_5;
                        }
                        v_271 = d_1 - 1;
                        rem_2 = rem_3;
                        base_5 = base_7;
                        d_1 = v_271;
                    }
                    v_272 = gp.isz;
                    v_273 = gp.ioff;
                    v_274 = v_273 + v_207;
                    while (true) {
                        v_275 = v_272 == 8u;
                        if (v_275) {
                            v_276 = v_274 * 8u;
                            v_277 = v_276 >> 2u;
                            v_278 = GI.data[v_277];
                            v_279 = v_276 + 4u;
                            v_280 = v_279 >> 2u;
                            v_281 = GI.data[v_280];
                            v_282 = int(v_278);
                            v_283 = v_278 & 2147483648u;
                            v_284 = v_283 != 0u;
                            if (v_284) {
                                cond_5 = 4294967295u;
                            } else {
                                cond_5 = 0u;
                            }
                            v_285 = v_281 == cond_5;
                            LoadIndex_ret_4 = v_285;
                            v_286 = v_282;
                            break;
                        }
                        v_287 = v_274 * 4u;
                        v_288 = v_287 >> 2u;
                        v_289 = GI.data[v_288];
                        v_290 = int(v_289);
                        LoadIndex_ret_4 = true;
                        v_286 = v_290;
                        break;
                    }
                    v_291 = !LoadIndex_ret_4;
                    if (v_291) {
                        jj_8 = 0u;
                        sc_6 = v_291;
                    } else {
                        v_292 = gp.u[2];
                        while (true) {
                            v_293 = int(v_292);
                            v_294 = v_286 < 0;
                            if (v_294) {
                                v_295 = -v_293;
                                v_296 = v_286 < v_295;
                                if (v_296) {
                                    NormIndex_ret_4 = false;
                                    jj_9 = 0u;
                                    break;
                                }
                                v_297 = v_286 + v_293;
                                v_298 = uint(v_297);
                                NormIndex_ret_4 = true;
                                jj_9 = v_298;
                                break;
                            }
                            v_299 = v_286 >= v_293;
                            if (v_299) {
                                NormIndex_ret_4 = false;
                                jj_9 = 0u;
                                break;
                            }
                            v_300 = uint(v_286);
                            NormIndex_ret_4 = true;
                            jj_9 = v_300;
                            break;
                        }
                        v_301 = !NormIndex_ret_4;
                        jj_8 = jj_9;
                        sc_6 = v_301;
                    }
                    if (sc_6) {
                        v_302 = gp.opcode;
                        v_303 = v_302 != 0u;
                        if (v_303) {
                            v_304 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_207, memory_order_relaxed);
                        }
                        Source_ret_4 = false;
                        src_1 = 0u;
                        break;
                    }
                    v_305 = gp.u[3];
                    v_306 = jj_8 * v_305;
                    v_307 = base_5 + v_306;
                    Source_ret_4 = true;
                    src_1 = v_307;
                    break;
                }
                v_308 = gp.u[0];
                v_309 = gp.u[2];
                v_310 = v_207 / v_309;
                v_311 = v_207 % v_309;
                v_312 = gp.doff;
                v_313 = gp.u[1];
                v_314 = v_310 / v_313;
                v_315 = gp.u[3];
                v_316 = v_314 * v_315;
                v_317 = v_312 + v_316;
                v_318 = v_317 + v_311;
                base_8 = v_318;
                j_1 = 0u;
                while (true) {
                    v_319 = j_1 < 6u;
                    if (!(v_319)) {
                        Source_ret_5 = Source_ret_2;
                        Source_returned_1 = false;
                        break;
                    }
                    v_320 = j_1 < v_308;
                    if (v_320) {
                        v_321 = gp.isz;
                        v_322 = gp.ioff;
                        v_323 = v_310 * v_308;
                        v_324 = v_322 + v_323;
                        v_325 = v_324 + j_1;
                        while (true) {
                            v_326 = v_321 == 8u;
                            if (v_326) {
                                v_327 = v_325 * 8u;
                                v_328 = v_327 >> 2u;
                                v_329 = GI.data[v_328];
                                v_330 = v_327 + 4u;
                                v_331 = v_330 >> 2u;
                                v_332 = GI.data[v_331];
                                v_333 = int(v_329);
                                v_334 = v_329 & 2147483648u;
                                v_335 = v_334 != 0u;
                                if (v_335) {
                                    cond_6 = 4294967295u;
                                } else {
                                    cond_6 = 0u;
                                }
                                v_336 = v_332 == cond_6;
                                LoadIndex_ret_5 = v_336;
                                v_337 = v_333;
                                break;
                            }
                            v_338 = v_325 * 4u;
                            v_339 = v_338 >> 2u;
                            v_340 = GI.data[v_339];
                            v_341 = int(v_340);
                            LoadIndex_ret_5 = true;
                            v_337 = v_341;
                            break;
                        }
                        v_342 = !LoadIndex_ret_5;
                        if (v_342) {
                            jj_10 = 0u;
                            sc_7 = v_342;
                        } else {
                            v_343 = 4u + j_1;
                            v_344 = gp.u[v_343];
                            while (true) {
                                v_345 = int(v_344);
                                v_346 = v_337 < 0;
                                if (v_346) {
                                    v_347 = -v_345;
                                    v_348 = v_337 < v_347;
                                    if (v_348) {
                                        NormIndex_ret_5 = false;
                                        jj_11 = 0u;
                                        break;
                                    }
                                    v_349 = v_337 + v_345;
                                    v_350 = uint(v_349);
                                    NormIndex_ret_5 = true;
                                    jj_11 = v_350;
                                    break;
                                }
                                v_351 = v_337 >= v_345;
                                if (v_351) {
                                    NormIndex_ret_5 = false;
                                    jj_11 = 0u;
                                    break;
                                }
                                v_352 = uint(v_337);
                                NormIndex_ret_5 = true;
                                jj_11 = v_352;
                                break;
                            }
                            v_353 = !NormIndex_ret_5;
                            jj_10 = jj_11;
                            sc_7 = v_353;
                        }
                        if (sc_7) {
                            v_354 = v_323 + j_1;
                            v_355 = gp.opcode;
                            v_356 = v_355 != 0u;
                            if (v_356) {
                                v_357 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_354, memory_order_relaxed);
                            }
                            Source_ret_5 = false;
                            Source_returned_1 = true;
                            break;
                        }
                        v_358 = 10u + j_1;
                        v_359 = gp.u[v_358];
                        v_360 = jj_10 * v_359;
                        v_361 = base_8 + v_360;
                        base_9 = v_361;
                    } else {
                        base_9 = base_8;
                    }
                    v_362 = j_1 + 1u;
                    base_8 = base_9;
                    j_1 = v_362;
                }
                if (Source_returned_1) {
                    Source_ret_4 = Source_ret_5;
                    src_1 = 0u;
                    break;
                }
                Source_ret_4 = true;
                src_1 = base_8;
                break;
            }
            if (Source_ret_4) {
                while (true) {
                    v_363 = v_15 == 4u;
                    if (v_363) {
                        v_364 = src_1 * 4u;
                        v_365 = v_364 >> 2u;
                        v_366 = GD.data[v_365];
                        LoadBits_ret = v_366;
                        break;
                    }
                    v_367 = v_15 == 2u;
                    if (v_367) {
                        v_368 = src_1 >> 1u;
                        v_369 = v_368 * 4u;
                        v_370 = v_369 >> 2u;
                        v_371 = GD.data[v_370];
                        v_372 = src_1 & 1u;
                        v_373 = v_372 * 16u;
                        v_374 = v_373 & 31u;
                        v_375 = v_371 >> ((v_374 & 31u));
                        v_376 = v_375 & 65535u;
                        LoadBits_ret = v_376;
                        break;
                    }
                    v_377 = src_1 >> 2u;
                    v_378 = v_377 * 4u;
                    v_379 = v_378 >> 2u;
                    v_380 = GD.data[v_379];
                    v_381 = src_1 & 3u;
                    v_382 = v_381 * 8u;
                    v_383 = v_382 & 31u;
                    v_384 = v_380 >> ((v_383 & 31u));
                    v_385 = v_384 & 255u;
                    LoadBits_ret = v_385;
                    break;
                }
                bits = LoadBits_ret;
            } else {
                bits = 0u;
            }
            if (v_194) {
                v_386 = v_15 * 8u;
                v_387 = l * v_386;
                v_388 = v_15 == 2u;
                if (v_388) {
                    cond_7 = 65535u;
                } else {
                    cond_7 = 255u;
                }
                v_389 = v_387 & 31u;
                v_390 = cond_7 << ((v_389 & 31u));
                v_391 = ~v_390;
                v_392 = word & v_391;
                v_393 = bits << ((v_389 & 31u));
                v_394 = v_393 & v_390;
                v_395 = v_392 | v_394;
                cond_8 = v_395;
            } else {
                cond_8 = bits;
            }
            Source_ret_3 = Source_ret_4;
            word_1 = cond_8;
            v_206 = l + 1u;
            Source_ret_2 = Source_ret_3;
            word = word_1;
            l = v_206;
        }
        v_396 = v_189 * 4u;
        v_397 = v_396 >> 2u;
        GO.data[v_397] = word;
        break;
    }
    return;
}

