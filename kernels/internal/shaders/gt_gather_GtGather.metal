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
    thread uint3 GtGather_gid = uint3(GtGather_gid_in);
    thread uint3 GtGather_tid = uint3(GtGather_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    uint v_9;
    bool v_10;
    uint v_11;
    bool v_12;
    bool sc;
    uint v_13;
    uint v_14;
    bool v_15;
    uint v_16;
    bool v_17;
    uint v_18;
    bool v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    bool v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    int v_37;
    uint v_38;
    bool v_39;
    uint cond;
    bool v_40;
    bool LoadIndex_ret;
    int v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    int v_45;
    bool v_46;
    uint jj;
    bool sc_1;
    int v_47;
    bool v_48;
    int v_49;
    bool v_50;
    bool NormIndex_ret;
    uint jj_1;
    int v_51;
    uint v_52;
    bool v_53;
    uint v_54;
    bool v_55;
    uint v_56;
    bool v_57;
    uint v_58;
    bool Source_ret;
    uint src;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    bool v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint rem;
    uint base;
    int d;
    bool v_69;
    uint v_70;
    bool v_71;
    int v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    bool v_76;
    int v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint base_1;
    uint rem_1;
    uint base_2;
    int v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    bool v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    int v_92;
    uint v_93;
    bool v_94;
    uint cond_1;
    bool v_95;
    bool LoadIndex_ret_1;
    int v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    int v_100;
    bool v_101;
    uint jj_2;
    bool sc_2;
    uint v_102;
    int v_103;
    bool v_104;
    int v_105;
    bool v_106;
    bool NormIndex_ret_1;
    uint jj_3;
    int v_107;
    uint v_108;
    bool v_109;
    uint v_110;
    bool v_111;
    uint v_112;
    bool v_113;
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
    uint base_3;
    uint j;
    bool v_129;
    bool Source_ret_1;
    bool Source_returned;
    bool v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    bool v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    int v_143;
    uint v_144;
    bool v_145;
    uint cond_2;
    bool v_146;
    bool LoadIndex_ret_2;
    int v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    int v_151;
    bool v_152;
    uint jj_4;
    bool sc_3;
    uint v_153;
    uint v_154;
    int v_155;
    bool v_156;
    int v_157;
    bool v_158;
    bool NormIndex_ret_2;
    uint jj_5;
    int v_159;
    uint v_160;
    bool v_161;
    uint v_162;
    bool v_163;
    uint v_164;
    uint v_165;
    bool v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint base_4;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_lo;
    uint v_hi;
    uint v_179;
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
    bool v_192;
    bool v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint cond_3;
    bool Source_ret_2;
    uint word;
    uint l;
    bool v_197;
    uint v_198;
    int v_199;
    int v_200;
    int v_201;
    bool v_202;
    bool sc_4;
    int v_203;
    bool v_204;
    bool Source_ret_3;
    uint word_1;
    uint v_205;
    uint v_206;
    uint v_207;
    bool v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    bool v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    int v_226;
    uint v_227;
    bool v_228;
    uint cond_4;
    bool v_229;
    bool LoadIndex_ret_3;
    int v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    int v_234;
    bool v_235;
    uint jj_6;
    bool sc_5;
    int v_236;
    bool v_237;
    int v_238;
    bool v_239;
    bool NormIndex_ret_3;
    uint jj_7;
    int v_240;
    uint v_241;
    bool v_242;
    uint v_243;
    bool v_244;
    uint v_245;
    bool v_246;
    uint v_247;
    bool Source_ret_4;
    uint src_1;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    bool v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint rem_2;
    uint base_5;
    int d_1;
    bool v_258;
    uint v_259;
    bool v_260;
    int v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    bool v_265;
    int v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint base_6;
    uint rem_3;
    uint base_7;
    int v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    bool v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    int v_281;
    uint v_282;
    bool v_283;
    uint cond_5;
    bool v_284;
    bool LoadIndex_ret_4;
    int v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    int v_289;
    bool v_290;
    uint jj_8;
    bool sc_6;
    uint v_291;
    int v_292;
    bool v_293;
    int v_294;
    bool v_295;
    bool NormIndex_ret_4;
    uint jj_9;
    int v_296;
    uint v_297;
    bool v_298;
    uint v_299;
    bool v_300;
    uint v_301;
    bool v_302;
    uint v_303;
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
    uint base_8;
    uint j_1;
    bool v_318;
    bool Source_ret_5;
    bool Source_returned_1;
    bool v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    bool v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    int v_332;
    uint v_333;
    bool v_334;
    uint cond_6;
    bool v_335;
    bool LoadIndex_ret_5;
    int v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    int v_340;
    bool v_341;
    uint jj_10;
    bool sc_7;
    uint v_342;
    uint v_343;
    int v_344;
    bool v_345;
    int v_346;
    bool v_347;
    bool NormIndex_ret_5;
    uint jj_11;
    int v_348;
    uint v_349;
    bool v_350;
    uint v_351;
    bool v_352;
    uint v_353;
    uint v_354;
    bool v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint base_9;
    uint v_361;
    bool v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint LoadBits_ret;
    bool v_366;
    uint v_367;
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
    uint bits;
    uint v_385;
    uint v_386;
    bool v_387;
    uint cond_7;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint cond_8;
    uint v_395;
    uint v_396;
    v = GtGather_gid;
    v_1 = GtGather_tid;
    while (true) {
        v_2 = gp.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = v_9 == 0u;
        if (v_10) {
            v_11 = gp.opcode;
            v_12 = v_11 != 0u;
            sc = v_12;
        } else {
            sc = v_10;
        }
        if (sc) {
            v_13 = gp.opcode;
            GS.data[1u] = v_13;
        }
        v_14 = gp.sz;
        v_15 = v_14 == 8u;
        if (v_15) {
            v_16 = gp.n;
            v_17 = v_9 >= v_16;
            if (v_17) {
                break;
            }
            while (true) {
                v_18 = gp.mode;
                v_19 = v_18 == 0u;
                if (v_19) {
                    v_20 = gp.u[1];
                    v_21 = gp.u[2];
                    v_22 = gp.u[3];
                    v_23 = v_9 % v_21;
                    v_24 = v_9 / v_21;
                    v_25 = v_24 % v_22;
                    v_26 = v_24 / v_22;
                    v_27 = gp.isz;
                    v_28 = gp.ioff;
                    v_29 = v_28 + v_25;
                    while (true) {
                        v_30 = v_27 == 8u;
                        if (v_30) {
                            v_31 = v_29 * 8u;
                            v_32 = v_31 >> 2u;
                            v_33 = GI.data[v_32];
                            v_34 = v_31 + 4u;
                            v_35 = v_34 >> 2u;
                            v_36 = GI.data[v_35];
                            v_37 = int(v_33);
                            v_38 = v_33 & 2147483648u;
                            v_39 = v_38 != 0u;
                            if (v_39) {
                                cond = 4294967295u;
                            } else {
                                cond = 0u;
                            }
                            v_40 = v_36 == cond;
                            LoadIndex_ret = v_40;
                            v_41 = v_37;
                            break;
                        }
                        v_42 = v_29 * 4u;
                        v_43 = v_42 >> 2u;
                        v_44 = GI.data[v_43];
                        v_45 = int(v_44);
                        LoadIndex_ret = true;
                        v_41 = v_45;
                        break;
                    }
                    v_46 = !LoadIndex_ret;
                    if (v_46) {
                        jj = 0u;
                        sc_1 = v_46;
                    } else {
                        while (true) {
                            v_47 = int(v_20);
                            v_48 = v_41 < 0;
                            if (v_48) {
                                v_49 = -v_47;
                                v_50 = v_41 < v_49;
                                if (v_50) {
                                    NormIndex_ret = false;
                                    jj_1 = 0u;
                                    break;
                                }
                                v_51 = v_41 + v_47;
                                v_52 = uint(v_51);
                                NormIndex_ret = true;
                                jj_1 = v_52;
                                break;
                            }
                            v_53 = v_41 >= v_47;
                            if (v_53) {
                                NormIndex_ret = false;
                                jj_1 = 0u;
                                break;
                            }
                            v_54 = uint(v_41);
                            NormIndex_ret = true;
                            jj_1 = v_54;
                            break;
                        }
                        v_55 = !NormIndex_ret;
                        jj = jj_1;
                        sc_1 = v_55;
                    }
                    if (sc_1) {
                        v_56 = gp.opcode;
                        v_57 = v_56 != 0u;
                        if (v_57) {
                            v_58 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_25, memory_order_relaxed);
                        }
                        Source_ret = false;
                        src = 0u;
                        break;
                    }
                    v_59 = gp.doff;
                    v_60 = v_26 * v_20;
                    v_61 = v_60 + jj;
                    v_62 = v_61 * v_21;
                    v_63 = v_59 + v_62;
                    v_64 = v_63 + v_23;
                    Source_ret = true;
                    src = v_64;
                    break;
                }
                v_65 = v_18 == 1u;
                if (v_65) {
                    v_66 = gp.u[0];
                    v_67 = gp.u[1];
                    v_68 = gp.doff;
                    rem = v_9;
                    base = v_68;
                    d = 5;
                    while (true) {
                        v_69 = d >= 0;
                        if (!(v_69)) {
                            break;
                        }
                        v_70 = uint(d);
                        v_71 = v_70 < v_66;
                        if (v_71) {
                            v_72 = 4 + d;
                            v_73 = gp.u[v_72];
                            v_74 = rem % v_73;
                            v_75 = rem / v_73;
                            v_76 = v_70 != v_67;
                            if (v_76) {
                                v_77 = 10 + d;
                                v_78 = gp.u[v_77];
                                v_79 = v_74 * v_78;
                                v_80 = base + v_79;
                                base_1 = v_80;
                            } else {
                                base_1 = base;
                            }
                            rem_1 = v_75;
                            base_2 = base_1;
                        } else {
                            rem_1 = rem;
                            base_2 = base;
                        }
                        v_81 = d - 1;
                        rem = rem_1;
                        base = base_2;
                        d = v_81;
                    }
                    v_82 = gp.isz;
                    v_83 = gp.ioff;
                    v_84 = v_83 + v_9;
                    while (true) {
                        v_85 = v_82 == 8u;
                        if (v_85) {
                            v_86 = v_84 * 8u;
                            v_87 = v_86 >> 2u;
                            v_88 = GI.data[v_87];
                            v_89 = v_86 + 4u;
                            v_90 = v_89 >> 2u;
                            v_91 = GI.data[v_90];
                            v_92 = int(v_88);
                            v_93 = v_88 & 2147483648u;
                            v_94 = v_93 != 0u;
                            if (v_94) {
                                cond_1 = 4294967295u;
                            } else {
                                cond_1 = 0u;
                            }
                            v_95 = v_91 == cond_1;
                            LoadIndex_ret_1 = v_95;
                            v_96 = v_92;
                            break;
                        }
                        v_97 = v_84 * 4u;
                        v_98 = v_97 >> 2u;
                        v_99 = GI.data[v_98];
                        v_100 = int(v_99);
                        LoadIndex_ret_1 = true;
                        v_96 = v_100;
                        break;
                    }
                    v_101 = !LoadIndex_ret_1;
                    if (v_101) {
                        jj_2 = 0u;
                        sc_2 = v_101;
                    } else {
                        v_102 = gp.u[2];
                        while (true) {
                            v_103 = int(v_102);
                            v_104 = v_96 < 0;
                            if (v_104) {
                                v_105 = -v_103;
                                v_106 = v_96 < v_105;
                                if (v_106) {
                                    NormIndex_ret_1 = false;
                                    jj_3 = 0u;
                                    break;
                                }
                                v_107 = v_96 + v_103;
                                v_108 = uint(v_107);
                                NormIndex_ret_1 = true;
                                jj_3 = v_108;
                                break;
                            }
                            v_109 = v_96 >= v_103;
                            if (v_109) {
                                NormIndex_ret_1 = false;
                                jj_3 = 0u;
                                break;
                            }
                            v_110 = uint(v_96);
                            NormIndex_ret_1 = true;
                            jj_3 = v_110;
                            break;
                        }
                        v_111 = !NormIndex_ret_1;
                        jj_2 = jj_3;
                        sc_2 = v_111;
                    }
                    if (sc_2) {
                        v_112 = gp.opcode;
                        v_113 = v_112 != 0u;
                        if (v_113) {
                            v_114 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_9, memory_order_relaxed);
                        }
                        Source_ret = false;
                        src = 0u;
                        break;
                    }
                    v_115 = gp.u[3];
                    v_116 = jj_2 * v_115;
                    v_117 = base + v_116;
                    Source_ret = true;
                    src = v_117;
                    break;
                }
                v_118 = gp.u[0];
                v_119 = gp.u[2];
                v_120 = v_9 / v_119;
                v_121 = v_9 % v_119;
                v_122 = gp.doff;
                v_123 = gp.u[1];
                v_124 = v_120 / v_123;
                v_125 = gp.u[3];
                v_126 = v_124 * v_125;
                v_127 = v_122 + v_126;
                v_128 = v_127 + v_121;
                base_3 = v_128;
                j = 0u;
                while (true) {
                    v_129 = j < 6u;
                    if (!(v_129)) {
                        Source_ret_1 = false;
                        Source_returned = false;
                        break;
                    }
                    v_130 = j < v_118;
                    if (v_130) {
                        v_131 = gp.isz;
                        v_132 = gp.ioff;
                        v_133 = v_120 * v_118;
                        v_134 = v_132 + v_133;
                        v_135 = v_134 + j;
                        while (true) {
                            v_136 = v_131 == 8u;
                            if (v_136) {
                                v_137 = v_135 * 8u;
                                v_138 = v_137 >> 2u;
                                v_139 = GI.data[v_138];
                                v_140 = v_137 + 4u;
                                v_141 = v_140 >> 2u;
                                v_142 = GI.data[v_141];
                                v_143 = int(v_139);
                                v_144 = v_139 & 2147483648u;
                                v_145 = v_144 != 0u;
                                if (v_145) {
                                    cond_2 = 4294967295u;
                                } else {
                                    cond_2 = 0u;
                                }
                                v_146 = v_142 == cond_2;
                                LoadIndex_ret_2 = v_146;
                                v_147 = v_143;
                                break;
                            }
                            v_148 = v_135 * 4u;
                            v_149 = v_148 >> 2u;
                            v_150 = GI.data[v_149];
                            v_151 = int(v_150);
                            LoadIndex_ret_2 = true;
                            v_147 = v_151;
                            break;
                        }
                        v_152 = !LoadIndex_ret_2;
                        if (v_152) {
                            jj_4 = 0u;
                            sc_3 = v_152;
                        } else {
                            v_153 = 4u + j;
                            v_154 = gp.u[v_153];
                            while (true) {
                                v_155 = int(v_154);
                                v_156 = v_147 < 0;
                                if (v_156) {
                                    v_157 = -v_155;
                                    v_158 = v_147 < v_157;
                                    if (v_158) {
                                        NormIndex_ret_2 = false;
                                        jj_5 = 0u;
                                        break;
                                    }
                                    v_159 = v_147 + v_155;
                                    v_160 = uint(v_159);
                                    NormIndex_ret_2 = true;
                                    jj_5 = v_160;
                                    break;
                                }
                                v_161 = v_147 >= v_155;
                                if (v_161) {
                                    NormIndex_ret_2 = false;
                                    jj_5 = 0u;
                                    break;
                                }
                                v_162 = uint(v_147);
                                NormIndex_ret_2 = true;
                                jj_5 = v_162;
                                break;
                            }
                            v_163 = !NormIndex_ret_2;
                            jj_4 = jj_5;
                            sc_3 = v_163;
                        }
                        if (sc_3) {
                            v_164 = v_133 + j;
                            v_165 = gp.opcode;
                            v_166 = v_165 != 0u;
                            if (v_166) {
                                v_167 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_164, memory_order_relaxed);
                            }
                            Source_ret_1 = false;
                            Source_returned = true;
                            break;
                        }
                        v_168 = 10u + j;
                        v_169 = gp.u[v_168];
                        v_170 = jj_4 * v_169;
                        v_171 = base_3 + v_170;
                        base_4 = v_171;
                    } else {
                        base_4 = base_3;
                    }
                    v_172 = j + 1u;
                    base_3 = base_4;
                    j = v_172;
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
                v_173 = src * 8u;
                v_174 = v_173 >> 2u;
                v_175 = GD.data[v_174];
                v_176 = v_173 + 4u;
                v_177 = v_176 >> 2u;
                v_178 = GD.data[v_177];
                v_lo = v_175;
                v_hi = v_178;
            } else {
                v_lo = 0u;
                v_hi = 0u;
            }
            v_179 = gp.ooff;
            v_180 = v_179 + v_9;
            v_181 = v_180 * 8u;
            v_182 = v_181 >> 2u;
            GO.data[v_182] = v_lo;
            v_183 = v_181 + 4u;
            v_184 = v_183 >> 2u;
            GO.data[v_184] = v_hi;
            break;
        }
        v_185 = 4u / v_14;
        v_186 = gp.ooff;
        v_187 = v_186 / v_185;
        v_188 = v_9 + v_187;
        v_189 = v_188 * v_185;
        v_190 = gp.n;
        v_191 = v_186 + v_190;
        v_192 = v_189 >= v_191;
        if (v_192) {
            break;
        }
        v_193 = v_185 > 1u;
        if (v_193) {
            v_194 = v_188 * 4u;
            v_195 = v_194 >> 2u;
            v_196 = GO.data[v_195];
            cond_3 = v_196;
        } else {
            cond_3 = 0u;
        }
        Source_ret_2 = false;
        word = cond_3;
        l = 0u;
        while (true) {
            v_197 = l < v_185;
            if (!(v_197)) {
                break;
            }
            v_198 = v_189 + l;
            v_199 = int(v_198);
            v_200 = int(v_186);
            v_201 = v_199 - v_200;
            v_202 = v_201 < 0;
            if (v_202) {
                sc_4 = v_202;
            } else {
                v_203 = int(v_190);
                v_204 = v_201 >= v_203;
                sc_4 = v_204;
            }
            if (sc_4) {
                Source_ret_3 = Source_ret_2;
                word_1 = word;
                v_205 = l + 1u;
                Source_ret_2 = Source_ret_3;
                word = word_1;
                l = v_205;
                continue;
            }
            v_206 = uint(v_201);
            while (true) {
                v_207 = gp.mode;
                v_208 = v_207 == 0u;
                if (v_208) {
                    v_209 = gp.u[1];
                    v_210 = gp.u[2];
                    v_211 = gp.u[3];
                    v_212 = v_206 % v_210;
                    v_213 = v_206 / v_210;
                    v_214 = v_213 % v_211;
                    v_215 = v_213 / v_211;
                    v_216 = gp.isz;
                    v_217 = gp.ioff;
                    v_218 = v_217 + v_214;
                    while (true) {
                        v_219 = v_216 == 8u;
                        if (v_219) {
                            v_220 = v_218 * 8u;
                            v_221 = v_220 >> 2u;
                            v_222 = GI.data[v_221];
                            v_223 = v_220 + 4u;
                            v_224 = v_223 >> 2u;
                            v_225 = GI.data[v_224];
                            v_226 = int(v_222);
                            v_227 = v_222 & 2147483648u;
                            v_228 = v_227 != 0u;
                            if (v_228) {
                                cond_4 = 4294967295u;
                            } else {
                                cond_4 = 0u;
                            }
                            v_229 = v_225 == cond_4;
                            LoadIndex_ret_3 = v_229;
                            v_230 = v_226;
                            break;
                        }
                        v_231 = v_218 * 4u;
                        v_232 = v_231 >> 2u;
                        v_233 = GI.data[v_232];
                        v_234 = int(v_233);
                        LoadIndex_ret_3 = true;
                        v_230 = v_234;
                        break;
                    }
                    v_235 = !LoadIndex_ret_3;
                    if (v_235) {
                        jj_6 = 0u;
                        sc_5 = v_235;
                    } else {
                        while (true) {
                            v_236 = int(v_209);
                            v_237 = v_230 < 0;
                            if (v_237) {
                                v_238 = -v_236;
                                v_239 = v_230 < v_238;
                                if (v_239) {
                                    NormIndex_ret_3 = false;
                                    jj_7 = 0u;
                                    break;
                                }
                                v_240 = v_230 + v_236;
                                v_241 = uint(v_240);
                                NormIndex_ret_3 = true;
                                jj_7 = v_241;
                                break;
                            }
                            v_242 = v_230 >= v_236;
                            if (v_242) {
                                NormIndex_ret_3 = false;
                                jj_7 = 0u;
                                break;
                            }
                            v_243 = uint(v_230);
                            NormIndex_ret_3 = true;
                            jj_7 = v_243;
                            break;
                        }
                        v_244 = !NormIndex_ret_3;
                        jj_6 = jj_7;
                        sc_5 = v_244;
                    }
                    if (sc_5) {
                        v_245 = gp.opcode;
                        v_246 = v_245 != 0u;
                        if (v_246) {
                            v_247 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_214, memory_order_relaxed);
                        }
                        Source_ret_4 = false;
                        src_1 = 0u;
                        break;
                    }
                    v_248 = gp.doff;
                    v_249 = v_215 * v_209;
                    v_250 = v_249 + jj_6;
                    v_251 = v_250 * v_210;
                    v_252 = v_248 + v_251;
                    v_253 = v_252 + v_212;
                    Source_ret_4 = true;
                    src_1 = v_253;
                    break;
                }
                v_254 = v_207 == 1u;
                if (v_254) {
                    v_255 = gp.u[0];
                    v_256 = gp.u[1];
                    v_257 = gp.doff;
                    rem_2 = v_206;
                    base_5 = v_257;
                    d_1 = 5;
                    while (true) {
                        v_258 = d_1 >= 0;
                        if (!(v_258)) {
                            break;
                        }
                        v_259 = uint(d_1);
                        v_260 = v_259 < v_255;
                        if (v_260) {
                            v_261 = 4 + d_1;
                            v_262 = gp.u[v_261];
                            v_263 = rem_2 % v_262;
                            v_264 = rem_2 / v_262;
                            v_265 = v_259 != v_256;
                            if (v_265) {
                                v_266 = 10 + d_1;
                                v_267 = gp.u[v_266];
                                v_268 = v_263 * v_267;
                                v_269 = base_5 + v_268;
                                base_6 = v_269;
                            } else {
                                base_6 = base_5;
                            }
                            rem_3 = v_264;
                            base_7 = base_6;
                        } else {
                            rem_3 = rem_2;
                            base_7 = base_5;
                        }
                        v_270 = d_1 - 1;
                        rem_2 = rem_3;
                        base_5 = base_7;
                        d_1 = v_270;
                    }
                    v_271 = gp.isz;
                    v_272 = gp.ioff;
                    v_273 = v_272 + v_206;
                    while (true) {
                        v_274 = v_271 == 8u;
                        if (v_274) {
                            v_275 = v_273 * 8u;
                            v_276 = v_275 >> 2u;
                            v_277 = GI.data[v_276];
                            v_278 = v_275 + 4u;
                            v_279 = v_278 >> 2u;
                            v_280 = GI.data[v_279];
                            v_281 = int(v_277);
                            v_282 = v_277 & 2147483648u;
                            v_283 = v_282 != 0u;
                            if (v_283) {
                                cond_5 = 4294967295u;
                            } else {
                                cond_5 = 0u;
                            }
                            v_284 = v_280 == cond_5;
                            LoadIndex_ret_4 = v_284;
                            v_285 = v_281;
                            break;
                        }
                        v_286 = v_273 * 4u;
                        v_287 = v_286 >> 2u;
                        v_288 = GI.data[v_287];
                        v_289 = int(v_288);
                        LoadIndex_ret_4 = true;
                        v_285 = v_289;
                        break;
                    }
                    v_290 = !LoadIndex_ret_4;
                    if (v_290) {
                        jj_8 = 0u;
                        sc_6 = v_290;
                    } else {
                        v_291 = gp.u[2];
                        while (true) {
                            v_292 = int(v_291);
                            v_293 = v_285 < 0;
                            if (v_293) {
                                v_294 = -v_292;
                                v_295 = v_285 < v_294;
                                if (v_295) {
                                    NormIndex_ret_4 = false;
                                    jj_9 = 0u;
                                    break;
                                }
                                v_296 = v_285 + v_292;
                                v_297 = uint(v_296);
                                NormIndex_ret_4 = true;
                                jj_9 = v_297;
                                break;
                            }
                            v_298 = v_285 >= v_292;
                            if (v_298) {
                                NormIndex_ret_4 = false;
                                jj_9 = 0u;
                                break;
                            }
                            v_299 = uint(v_285);
                            NormIndex_ret_4 = true;
                            jj_9 = v_299;
                            break;
                        }
                        v_300 = !NormIndex_ret_4;
                        jj_8 = jj_9;
                        sc_6 = v_300;
                    }
                    if (sc_6) {
                        v_301 = gp.opcode;
                        v_302 = v_301 != 0u;
                        if (v_302) {
                            v_303 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_206, memory_order_relaxed);
                        }
                        Source_ret_4 = false;
                        src_1 = 0u;
                        break;
                    }
                    v_304 = gp.u[3];
                    v_305 = jj_8 * v_304;
                    v_306 = base_5 + v_305;
                    Source_ret_4 = true;
                    src_1 = v_306;
                    break;
                }
                v_307 = gp.u[0];
                v_308 = gp.u[2];
                v_309 = v_206 / v_308;
                v_310 = v_206 % v_308;
                v_311 = gp.doff;
                v_312 = gp.u[1];
                v_313 = v_309 / v_312;
                v_314 = gp.u[3];
                v_315 = v_313 * v_314;
                v_316 = v_311 + v_315;
                v_317 = v_316 + v_310;
                base_8 = v_317;
                j_1 = 0u;
                while (true) {
                    v_318 = j_1 < 6u;
                    if (!(v_318)) {
                        Source_ret_5 = Source_ret_2;
                        Source_returned_1 = false;
                        break;
                    }
                    v_319 = j_1 < v_307;
                    if (v_319) {
                        v_320 = gp.isz;
                        v_321 = gp.ioff;
                        v_322 = v_309 * v_307;
                        v_323 = v_321 + v_322;
                        v_324 = v_323 + j_1;
                        while (true) {
                            v_325 = v_320 == 8u;
                            if (v_325) {
                                v_326 = v_324 * 8u;
                                v_327 = v_326 >> 2u;
                                v_328 = GI.data[v_327];
                                v_329 = v_326 + 4u;
                                v_330 = v_329 >> 2u;
                                v_331 = GI.data[v_330];
                                v_332 = int(v_328);
                                v_333 = v_328 & 2147483648u;
                                v_334 = v_333 != 0u;
                                if (v_334) {
                                    cond_6 = 4294967295u;
                                } else {
                                    cond_6 = 0u;
                                }
                                v_335 = v_331 == cond_6;
                                LoadIndex_ret_5 = v_335;
                                v_336 = v_332;
                                break;
                            }
                            v_337 = v_324 * 4u;
                            v_338 = v_337 >> 2u;
                            v_339 = GI.data[v_338];
                            v_340 = int(v_339);
                            LoadIndex_ret_5 = true;
                            v_336 = v_340;
                            break;
                        }
                        v_341 = !LoadIndex_ret_5;
                        if (v_341) {
                            jj_10 = 0u;
                            sc_7 = v_341;
                        } else {
                            v_342 = 4u + j_1;
                            v_343 = gp.u[v_342];
                            while (true) {
                                v_344 = int(v_343);
                                v_345 = v_336 < 0;
                                if (v_345) {
                                    v_346 = -v_344;
                                    v_347 = v_336 < v_346;
                                    if (v_347) {
                                        NormIndex_ret_5 = false;
                                        jj_11 = 0u;
                                        break;
                                    }
                                    v_348 = v_336 + v_344;
                                    v_349 = uint(v_348);
                                    NormIndex_ret_5 = true;
                                    jj_11 = v_349;
                                    break;
                                }
                                v_350 = v_336 >= v_344;
                                if (v_350) {
                                    NormIndex_ret_5 = false;
                                    jj_11 = 0u;
                                    break;
                                }
                                v_351 = uint(v_336);
                                NormIndex_ret_5 = true;
                                jj_11 = v_351;
                                break;
                            }
                            v_352 = !NormIndex_ret_5;
                            jj_10 = jj_11;
                            sc_7 = v_352;
                        }
                        if (sc_7) {
                            v_353 = v_322 + j_1;
                            v_354 = gp.opcode;
                            v_355 = v_354 != 0u;
                            if (v_355) {
                                v_356 = atomic_fetch_min_explicit((device atomic_uint*)&(GS.data[0u]), v_353, memory_order_relaxed);
                            }
                            Source_ret_5 = false;
                            Source_returned_1 = true;
                            break;
                        }
                        v_357 = 10u + j_1;
                        v_358 = gp.u[v_357];
                        v_359 = jj_10 * v_358;
                        v_360 = base_8 + v_359;
                        base_9 = v_360;
                    } else {
                        base_9 = base_8;
                    }
                    v_361 = j_1 + 1u;
                    base_8 = base_9;
                    j_1 = v_361;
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
                    v_362 = v_14 == 4u;
                    if (v_362) {
                        v_363 = src_1 * 4u;
                        v_364 = v_363 >> 2u;
                        v_365 = GD.data[v_364];
                        LoadBits_ret = v_365;
                        break;
                    }
                    v_366 = v_14 == 2u;
                    if (v_366) {
                        v_367 = src_1 >> 1u;
                        v_368 = v_367 * 4u;
                        v_369 = v_368 >> 2u;
                        v_370 = GD.data[v_369];
                        v_371 = src_1 & 1u;
                        v_372 = v_371 * 16u;
                        v_373 = v_372 & 31u;
                        v_374 = v_370 >> ((v_373 & 31u));
                        v_375 = v_374 & 65535u;
                        LoadBits_ret = v_375;
                        break;
                    }
                    v_376 = src_1 >> 2u;
                    v_377 = v_376 * 4u;
                    v_378 = v_377 >> 2u;
                    v_379 = GD.data[v_378];
                    v_380 = src_1 & 3u;
                    v_381 = v_380 * 8u;
                    v_382 = v_381 & 31u;
                    v_383 = v_379 >> ((v_382 & 31u));
                    v_384 = v_383 & 255u;
                    LoadBits_ret = v_384;
                    break;
                }
                bits = LoadBits_ret;
            } else {
                bits = 0u;
            }
            if (v_193) {
                v_385 = v_14 * 8u;
                v_386 = l * v_385;
                v_387 = v_14 == 2u;
                if (v_387) {
                    cond_7 = 65535u;
                } else {
                    cond_7 = 255u;
                }
                v_388 = v_386 & 31u;
                v_389 = cond_7 << ((v_388 & 31u));
                v_390 = ~v_389;
                v_391 = word & v_390;
                v_392 = bits << ((v_388 & 31u));
                v_393 = v_392 & v_389;
                v_394 = v_391 | v_393;
                cond_8 = v_394;
            } else {
                cond_8 = bits;
            }
            Source_ret_3 = Source_ret_4;
            word_1 = cond_8;
            v_205 = l + 1u;
            Source_ret_2 = Source_ret_3;
            word = word_1;
            l = v_205;
        }
        v_395 = v_188 * 4u;
        v_396 = v_395 >> 2u;
        GO.data[v_396] = word;
        break;
    }
    return;
}

