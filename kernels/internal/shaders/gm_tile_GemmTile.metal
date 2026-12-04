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
    uint pad0;
    uint pad1;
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
static_assert(__builtin_offsetof(GemmParams_mem, pad0) == 104, "GemmParams_mem.pad0 offset");
static_assert(__builtin_offsetof(GemmParams_mem, pad1) == 108, "GemmParams_mem.pad1 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void GemmTile(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(4)]],
    uint3 GemmTile_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmTile_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    threadgroup array<float, 1024> As;
    threadgroup array<float, 1024> Bs;
    thread uint3 GemmTile_gid = uint3(GemmTile_gid_in);
    thread uint3 GemmTile_tid = uint3(GemmTile_tid_in);
    array<float, 16> acc;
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
    uint v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    bool v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    bool v_21;
    uint v_22;
    bool v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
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
    uint v_36;
    bool v_37;
    uint i;
    bool v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    bool v_47;
    bool v_48;
    bool sc;
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint cond;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    bool v_57;
    bool sc_1;
    bool v_58;
    uint TSize_ret;
    bool v_59;
    bool sc_2;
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
    float v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    bool v_121;
    uint v_122;
    bool v_123;
    bool sc_3;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint cond_1;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    bool v_132;
    bool sc_4;
    bool v_133;
    uint TSize_ret_1;
    bool v_134;
    bool sc_5;
    bool v_135;
    bool v_136;
    bool v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint LoadBits_ret_1;
    bool v_141;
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
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    bool v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    float v_169;
    float HalfToFloat_ret_1;
    bool v_170;
    bool v_171;
    float v_172;
    float v_173;
    float v_174;
    uint v_175;
    uint v_176;
    float v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    float v_183;
    float BitsToFloat_ret_1;
    bool v_184;
    uint v_185;
    float v_186;
    float v_187;
    float w;
    uint v_188;
    uint v_189;
    uint v_190;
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
    bool v_191;
    uint v_192;
    uint v_193;
    float v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    float v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    float v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    float v_206;
    uint v_207;
    uint v_208;
    float v_209;
    uint v_210;
    float v_211;
    uint v_212;
    float v_213;
    uint v_214;
    float v_215;
    float v_216;
    float v_217;
    float v_218;
    float v_219;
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
    uint v_248;
    uint v_249;
    array<float, 16> v_250;
    float ApplyUnary_ret;
    uint i_1;
    bool v_251;
    float ApplyUnary_ret_1;
    uint j;
    bool v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    bool v_262;
    uint v_263;
    bool v_264;
    bool sc_6;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    float v_269;
    uint v_270;
    uint v_271;
    float v_272;
    float v_273;
    float v_274;
    bool v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    float v_279;
    float v_280;
    float v_281;
    float v_282;
    uint v_283;
    bool v_284;
    uint v_285;
    uint v_286;
    bool v_287;
    uint cond_2;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    float v_292;
    float v_293;
    float v_294;
    uint v_295;
    bool v_296;
    float v_297;
    float v_298;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_299;
    uint v_300;
    float v_301;
    uint v_302;
    uint v_303;
    float v_304;
    float v_305;
    float v_306;
    float v_307;
    float v_308;
    float v_309;
    float v_310;
    float v_311;
    float v_312;
    float v_313;
    float v_314;
    float v_315;
    bool v_316;
    float v_317;
    float cond_3;
    uint v_318;
    uint v_319;
    bool v_320;
    uint v_321;
    bool v_322;
    bool sc_7;
    float cond_4;
    float v_323;
    bool v_324;
    bool v_325;
    float cond_5;
    float ErfF_ret;
    float v_326;
    float t;
    float s;
    uint n;
    bool v_327;
    float s_1;
    float v_328;
    float v_329;
    uint v_330;
    uint v_331;
    float v_332;
    float v_333;
    float v_334;
    float v_335;
    bool v_336;
    uint v_337;
    float v_338;
    float v_339;
    float v_340;
    float v_341;
    bool v_342;
    float v_343;
    float cond_6;
    float v_344;
    float v_345;
    float v_346;
    float v_347;
    uint v_348;
    uint v_349;
    bool v_350;
    uint v_351;
    bool v_352;
    bool sc_8;
    float cond_7;
    float v_353;
    float v_354;
    float v_355;
    bool v_356;
    bool v_357;
    float cond_8;
    float ErfF_ret_1;
    float v_358;
    float t_1;
    float s_2;
    uint n_1;
    bool v_359;
    float s_3;
    float v_360;
    float v_361;
    uint v_362;
    uint v_363;
    float v_364;
    float v_365;
    float v_366;
    float v_367;
    bool v_368;
    uint v_369;
    float v_370;
    float v_371;
    float v_372;
    float v_373;
    bool v_374;
    float v_375;
    float cond_9;
    float v_376;
    float v_377;
    float v_378;
    float v_379;
    float v_380;
    float v_381;
    float v_382;
    float v_383;
    float v_384;
    float v_385;
    float v_386;
    float v_387;
    float v_388;
    float v_389;
    float v_390;
    bool v_391;
    float v_392;
    float cond_10;
    uint v_393;
    uint v_394;
    bool v_395;
    uint v_396;
    bool v_397;
    bool sc_9;
    float cond_11;
    float v_398;
    float v_399;
    float v_400;
    float v_401;
    float v_402;
    float v_403;
    float v_404;
    float v_405;
    float v_406;
    float v_407;
    float v_408;
    float v_409;
    float v_410;
    float v_411;
    float v_412;
    float v_413;
    float v_414;
    float v_415;
    bool v_416;
    float cond_12;
    float v_417;
    float ApplyUnary_ret_3;
    float ApplyUnary_ret_4;
    float v_418;
    uint v_419;
    uint v_420;
    uint v_421;
    float ApplyUnary_ret_5;
    uint v_422;
    uint v_423;
    v = GemmTile_gid;
    v_1 = GemmTile_tid;
    while (true) {
        v_2 = v.y;
        v_3 = gp.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = gp.tilesM;
        v_8 = gp.tilesN;
        v_9 = v_7 * v_8;
        v_10 = v_6 / v_9;
        v_11 = v_6 % v_9;
        v_12 = v_11 / v_8;
        v_13 = v_11 % v_8;
        v_14 = gp.batch;
        v_15 = v_10 >= v_14;
        if (v_15) {
            break;
        }
        v_16 = v_1.x;
        v_17 = v_16 % 16u;
        v_18 = v_16 / 16u;
        v_19 = gp.flags;
        v_20 = v_19 & 1u;
        v_21 = v_20 != 0u;
        v_22 = v_19 & 2u;
        v_23 = v_22 != 0u;
        v_24 = gp.oa;
        v_25 = gp.sa;
        v_26 = v_10 * v_25;
        v_27 = v_24 + v_26;
        v_28 = gp.ob;
        v_29 = gp.sb;
        v_30 = v_10 * v_29;
        v_31 = v_28 + v_30;
        v_32 = gp.oc;
        v_33 = gp.sc;
        v_34 = v_10 * v_33;
        v_35 = v_32 + v_34;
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
        k0 = 0u;
        while (true) {
            v_36 = gp.k;
            v_37 = k0 < v_36;
            if (!(v_37)) {
                break;
            }
            i = 0u;
            while (true) {
                v_38 = i < 4u;
                if (!(v_38)) {
                    break;
                }
                v_39 = i * 256u;
                v_40 = v_16 + v_39;
                v_41 = v_40 / 16u;
                v_42 = v_40 % 16u;
                v_43 = v_12 * 64u;
                v_44 = v_43 + v_41;
                v_45 = k0 + v_42;
                v_46 = gp.m;
                v_47 = v_44 < v_46;
                if (v_47) {
                    v_48 = v_45 < v_36;
                    sc = v_48;
                } else {
                    sc = v_47;
                }
                if (sc) {
                    v_49 = gp.ty;
                    if (v_21) {
                        v_50 = gp.lda;
                        v_51 = v_45 * v_50;
                        v_52 = v_51 + v_44;
                        cond = v_52;
                    } else {
                        v_53 = gp.lda;
                        v_54 = v_44 * v_53;
                        v_55 = v_54 + v_45;
                        cond = v_55;
                    }
                    v_56 = v_27 + cond;
                    while (true) {
                        v_57 = v_49 == 1u;
                        if (v_57) {
                            sc_1 = v_57;
                        } else {
                            v_58 = v_49 == 2u;
                            sc_1 = v_58;
                        }
                        if (sc_1) {
                            TSize_ret = 2u;
                            break;
                        }
                        v_59 = v_49 == 6u;
                        if (v_59) {
                            sc_2 = v_59;
                        } else {
                            v_60 = v_49 == 7u;
                            sc_2 = v_60;
                        }
                        if (sc_2) {
                            TSize_ret = 1u;
                            break;
                        }
                        v_61 = v_49 == 5u;
                        if (v_61) {
                            TSize_ret = 8u;
                            break;
                        }
                        TSize_ret = 4u;
                        break;
                    }
                    while (true) {
                        v_62 = TSize_ret == 4u;
                        if (v_62) {
                            v_63 = v_56 * 4u;
                            v_64 = v_63 >> 2u;
                            v_65 = GA.data[v_64];
                            LoadBits_ret = v_65;
                            break;
                        }
                        v_66 = TSize_ret == 2u;
                        if (v_66) {
                            v_67 = v_56 >> 1u;
                            v_68 = v_67 * 4u;
                            v_69 = v_68 >> 2u;
                            v_70 = GA.data[v_69];
                            v_71 = v_56 & 1u;
                            v_72 = v_71 * 16u;
                            v_73 = v_72 & 31u;
                            v_74 = v_70 >> ((v_73 & 31u));
                            v_75 = v_74 & 65535u;
                            LoadBits_ret = v_75;
                            break;
                        }
                        v_76 = v_56 >> 2u;
                        v_77 = v_76 * 4u;
                        v_78 = v_77 >> 2u;
                        v_79 = GA.data[v_78];
                        v_80 = v_56 & 3u;
                        v_81 = v_80 * 8u;
                        v_82 = v_81 & 31u;
                        v_83 = v_79 >> ((v_82 & 31u));
                        v_84 = v_83 & 255u;
                        LoadBits_ret = v_84;
                        break;
                    }
                    while (true) {
                        if (v_57) {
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
                        v_109 = v_49 == 2u;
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
                    v_113 = BitsToFloat_ret;
                } else {
                    v_113 = 0.0f;
                }
                v_114 = v_41 * 16u;
                v_115 = v_114 + v_42;
                As[v_115] = v_113;
                v_116 = v_40 / 64u;
                v_117 = v_40 % 64u;
                v_118 = k0 + v_116;
                v_119 = v_13 * 64u;
                v_120 = v_119 + v_117;
                v_121 = v_118 < v_36;
                if (v_121) {
                    v_122 = gp.n;
                    v_123 = v_120 < v_122;
                    sc_3 = v_123;
                } else {
                    sc_3 = v_121;
                }
                if (sc_3) {
                    v_124 = gp.ty;
                    if (v_23) {
                        v_125 = gp.ldb;
                        v_126 = v_120 * v_125;
                        v_127 = v_126 + v_118;
                        cond_1 = v_127;
                    } else {
                        v_128 = gp.ldb;
                        v_129 = v_118 * v_128;
                        v_130 = v_129 + v_120;
                        cond_1 = v_130;
                    }
                    v_131 = v_31 + cond_1;
                    while (true) {
                        v_132 = v_124 == 1u;
                        if (v_132) {
                            sc_4 = v_132;
                        } else {
                            v_133 = v_124 == 2u;
                            sc_4 = v_133;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_134 = v_124 == 6u;
                        if (v_134) {
                            sc_5 = v_134;
                        } else {
                            v_135 = v_124 == 7u;
                            sc_5 = v_135;
                        }
                        if (sc_5) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_136 = v_124 == 5u;
                        if (v_136) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    while (true) {
                        v_137 = TSize_ret_1 == 4u;
                        if (v_137) {
                            v_138 = v_131 * 4u;
                            v_139 = v_138 >> 2u;
                            v_140 = GB.data[v_139];
                            LoadBits_ret_1 = v_140;
                            break;
                        }
                        v_141 = TSize_ret_1 == 2u;
                        if (v_141) {
                            v_142 = v_131 >> 1u;
                            v_143 = v_142 * 4u;
                            v_144 = v_143 >> 2u;
                            v_145 = GB.data[v_144];
                            v_146 = v_131 & 1u;
                            v_147 = v_146 * 16u;
                            v_148 = v_147 & 31u;
                            v_149 = v_145 >> ((v_148 & 31u));
                            v_150 = v_149 & 65535u;
                            LoadBits_ret_1 = v_150;
                            break;
                        }
                        v_151 = v_131 >> 2u;
                        v_152 = v_151 * 4u;
                        v_153 = v_152 >> 2u;
                        v_154 = GB.data[v_153];
                        v_155 = v_131 & 3u;
                        v_156 = v_155 * 8u;
                        v_157 = v_156 & 31u;
                        v_158 = v_154 >> ((v_157 & 31u));
                        v_159 = v_158 & 255u;
                        LoadBits_ret_1 = v_159;
                        break;
                    }
                    while (true) {
                        if (v_132) {
                            while (true) {
                                v_160 = LoadBits_ret_1 & 32768u;
                                v_161 = v_160 << 16u;
                                v_162 = LoadBits_ret_1 >> 10u;
                                v_163 = v_162 & 31u;
                                v_164 = LoadBits_ret_1 & 1023u;
                                v_165 = v_163 == 31u;
                                if (v_165) {
                                    v_166 = v_161 | 2139095040u;
                                    v_167 = v_164 << 13u;
                                    v_168 = v_166 | v_167;
                                    v_169 = as_type<float>(v_168);
                                    HalfToFloat_ret_1 = v_169;
                                    break;
                                }
                                v_170 = v_163 == 0u;
                                if (v_170) {
                                    v_171 = v_164 == 0u;
                                    if (v_171) {
                                        v_172 = as_type<float>(v_161);
                                        HalfToFloat_ret_1 = v_172;
                                        break;
                                    }
                                    v_173 = float(v_164);
                                    v_174 = v_173 * (5.9604645e-08f);
                                    v_175 = as_type<uint>(v_174);
                                    v_176 = v_175 | v_161;
                                    v_177 = as_type<float>(v_176);
                                    HalfToFloat_ret_1 = v_177;
                                    break;
                                }
                                v_178 = v_163 + 112u;
                                v_179 = v_178 << 23u;
                                v_180 = v_161 | v_179;
                                v_181 = v_164 << 13u;
                                v_182 = v_180 | v_181;
                                v_183 = as_type<float>(v_182);
                                HalfToFloat_ret_1 = v_183;
                                break;
                            }
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_184 = v_124 == 2u;
                        if (v_184) {
                            v_185 = LoadBits_ret_1 << 16u;
                            v_186 = as_type<float>(v_185);
                            BitsToFloat_ret_1 = v_186;
                            break;
                        }
                        v_187 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret_1 = v_187;
                        break;
                    }
                    w = BitsToFloat_ret_1;
                } else {
                    w = 0.0f;
                }
                v_188 = v_116 * 64u;
                v_189 = v_188 + v_117;
                Bs[v_189] = w;
                v_190 = i + 1u;
                i = v_190;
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
                v_191 = kk < 16u;
                if (!(v_191)) {
                    break;
                }
                v_192 = v_18 * 16u;
                v_193 = v_192 + kk;
                v_194 = As[v_193];
                v_195 = v_18 + 16u;
                v_196 = v_195 * 16u;
                v_197 = v_196 + kk;
                v_198 = As[v_197];
                v_199 = v_18 + 32u;
                v_200 = v_199 * 16u;
                v_201 = v_200 + kk;
                v_202 = As[v_201];
                v_203 = v_18 + 48u;
                v_204 = v_203 * 16u;
                v_205 = v_204 + kk;
                v_206 = As[v_205];
                v_207 = kk * 64u;
                v_208 = v_207 + v_17;
                v_209 = Bs[v_208];
                v_210 = v_208 + 16u;
                v_211 = Bs[v_210];
                v_212 = v_208 + 32u;
                v_213 = Bs[v_212];
                v_214 = v_208 + 48u;
                v_215 = Bs[v_214];
                v_216 = v_194 * v_209;
                v_217 = acc0_1 + v_216;
                v_218 = v_194 * v_211;
                v_219 = acc1_1 + v_218;
                v_220 = v_194 * v_213;
                v_221 = acc2_1 + v_220;
                v_222 = v_194 * v_215;
                v_223 = acc3_1 + v_222;
                v_224 = v_198 * v_209;
                v_225 = acc4_1 + v_224;
                v_226 = v_198 * v_211;
                v_227 = acc5_1 + v_226;
                v_228 = v_198 * v_213;
                v_229 = acc6_1 + v_228;
                v_230 = v_198 * v_215;
                v_231 = acc7_1 + v_230;
                v_232 = v_202 * v_209;
                v_233 = acc8_1 + v_232;
                v_234 = v_202 * v_211;
                v_235 = acc9_1 + v_234;
                v_236 = v_202 * v_213;
                v_237 = acc10_1 + v_236;
                v_238 = v_202 * v_215;
                v_239 = acc11_1 + v_238;
                v_240 = v_206 * v_209;
                v_241 = acc12_1 + v_240;
                v_242 = v_206 * v_211;
                v_243 = acc13_1 + v_242;
                v_244 = v_206 * v_213;
                v_245 = acc14_1 + v_244;
                v_246 = v_206 * v_215;
                v_247 = acc15_1 + v_246;
                v_248 = kk + 1u;
                acc0_1 = v_217;
                acc1_1 = v_219;
                acc2_1 = v_221;
                acc3_1 = v_223;
                acc4_1 = v_225;
                acc5_1 = v_227;
                acc6_1 = v_229;
                acc7_1 = v_231;
                acc8_1 = v_233;
                acc9_1 = v_235;
                acc10_1 = v_237;
                acc11_1 = v_239;
                acc12_1 = v_241;
                acc13_1 = v_243;
                acc14_1 = v_245;
                acc15_1 = v_247;
                kk = v_248;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_249 = k0 + 16u;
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
            k0 = v_249;
        }
        v_250 = array<float, 16>{acc0, acc1, acc2, acc3, acc4, acc5, acc6, acc7, acc8, acc9, acc10, acc11, acc12, acc13, acc14, acc15};
        acc = v_250;
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_251 = i_1 < 4u;
            if (!(v_251)) {
                break;
            }
            ApplyUnary_ret_1 = ApplyUnary_ret;
            j = 0u;
            while (true) {
                v_252 = j < 4u;
                if (!(v_252)) {
                    break;
                }
                v_253 = v_12 * 64u;
                v_254 = v_253 + v_18;
                v_255 = 16u * i_1;
                v_256 = v_254 + v_255;
                v_257 = v_13 * 64u;
                v_258 = v_257 + v_17;
                v_259 = 16u * j;
                v_260 = v_258 + v_259;
                v_261 = gp.m;
                v_262 = v_256 < v_261;
                if (v_262) {
                    v_263 = gp.n;
                    v_264 = v_260 < v_263;
                    sc_6 = v_264;
                } else {
                    sc_6 = v_262;
                }
                if (sc_6) {
                    v_265 = gp.ldc;
                    v_266 = v_256 * v_265;
                    v_267 = v_35 + v_266;
                    v_268 = v_267 + v_260;
                    v_269 = gp.alpha;
                    v_270 = i_1 * 4u;
                    v_271 = v_270 + j;
                    v_272 = acc[v_271];
                    v_273 = v_269 * v_272;
                    v_274 = gp.beta;
                    v_275 = v_274 != 0.0f;
                    if (v_275) {
                        v_276 = v_268 * 4u;
                        v_277 = v_276 >> 2u;
                        v_278 = GC.data[v_277];
                        v_279 = as_type<float>(v_278);
                        v_280 = v_274 * v_279;
                        v_281 = v_273 + v_280;
                        v_282 = v_281;
                    } else {
                        v_282 = v_273;
                    }
                    v_283 = gp.hasBias;
                    v_284 = v_283 != 0u;
                    if (v_284) {
                        v_285 = gp.biasOff;
                        v_286 = gp.biasRow;
                        v_287 = v_286 != 0u;
                        if (v_287) {
                            cond_2 = v_256;
                        } else {
                            cond_2 = v_260;
                        }
                        v_288 = v_285 + cond_2;
                        v_289 = v_288 * 4u;
                        v_290 = v_289 >> 2u;
                        v_291 = GBias.data[v_290];
                        v_292 = as_type<float>(v_291);
                        v_293 = v_282 + v_292;
                        v_294 = v_293;
                    } else {
                        v_294 = v_282;
                    }
                    v_295 = gp.act;
                    v_296 = v_295 != 255u;
                    if (v_296) {
                        v_297 = gp.p0;
                        v_298 = gp.p1;
                        while (true) {
                            switch (v_295) {
                            default:
                            {
                                ApplyUnary_ret_2 = ApplyUnary_ret_1;
                                ApplyUnary_returned = false;
                                break;
                            }
                            case 1u:
                            {
                                v_299 = as_type<uint>(v_294);
                                v_300 = v_299 ^ 2147483648u;
                                v_301 = as_type<float>(v_300);
                                ApplyUnary_ret_2 = v_301;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 2u:
                            {
                                v_302 = as_type<uint>(v_294);
                                v_303 = v_302 & 2147483647u;
                                v_304 = as_type<float>(v_303);
                                ApplyUnary_ret_2 = v_304;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 3u:
                            {
                                v_305 = sqrt(v_294);
                                ApplyUnary_ret_2 = v_305;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 4u:
                            {
                                v_306 = 1.0f / v_294;
                                ApplyUnary_ret_2 = v_306;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 5u:
                            {
                                v_307 = exp(v_294);
                                ApplyUnary_ret_2 = v_307;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 6u:
                            {
                                v_308 = log(v_294);
                                ApplyUnary_ret_2 = v_308;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 7u:
                            {
                                v_309 = abs(v_294);
                                v_310 = min(v_309, 20.0f);
                                v_311 = ((-2.0f)) * v_310;
                                v_312 = exp(v_311);
                                v_313 = 1.0f - v_312;
                                v_314 = 1.0f + v_312;
                                v_315 = v_313 / v_314;
                                v_316 = v_294 < 0.0f;
                                if (v_316) {
                                    v_317 = -v_315;
                                    cond_3 = v_317;
                                } else {
                                    v_318 = as_type<uint>(v_294);
                                    v_319 = v_318 & 2139095040u;
                                    v_320 = v_319 == 2139095040u;
                                    if (v_320) {
                                        v_321 = v_318 & 8388607u;
                                        v_322 = v_321 != 0u;
                                        sc_7 = v_322;
                                    } else {
                                        sc_7 = v_320;
                                    }
                                    if (sc_7) {
                                        cond_4 = v_294;
                                    } else {
                                        cond_4 = v_315;
                                    }
                                    cond_3 = cond_4;
                                }
                                ApplyUnary_ret_2 = cond_3;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 8u:
                            {
                                while (true) {
                                    v_323 = abs(v_294);
                                    v_324 = v_323 >= 3.9f;
                                    if (v_324) {
                                        v_325 = v_294 < 0.0f;
                                        if (v_325) {
                                            cond_5 = (-1.0f);
                                        } else {
                                            cond_5 = 1.0f;
                                        }
                                        ErfF_ret = cond_5;
                                        break;
                                    }
                                    v_326 = v_323 * v_323;
                                    t = v_323;
                                    s = v_323;
                                    n = 0u;
                                    while (true) {
                                        v_327 = n < 80u;
                                        if (!(v_327)) {
                                            s_1 = s;
                                            break;
                                        }
                                        v_328 = 2.0f * v_326;
                                        v_329 = t * v_328;
                                        v_330 = 2u * n;
                                        v_331 = v_330 + 3u;
                                        v_332 = float(v_331);
                                        v_333 = v_329 / v_332;
                                        v_334 = s + v_333;
                                        v_335 = v_334 * (1e-08f);
                                        v_336 = v_333 < v_335;
                                        if (v_336) {
                                            s_1 = v_334;
                                            break;
                                        }
                                        v_337 = n + 1u;
                                        t = v_333;
                                        s = v_334;
                                        n = v_337;
                                    }
                                    v_338 = -v_326;
                                    v_339 = exp(v_338);
                                    v_340 = 1.1283792f * v_339;
                                    v_341 = v_340 * s_1;
                                    v_342 = v_294 < 0.0f;
                                    if (v_342) {
                                        v_343 = -v_341;
                                        cond_6 = v_343;
                                    } else {
                                        cond_6 = v_341;
                                    }
                                    ErfF_ret = cond_6;
                                    break;
                                }
                                ApplyUnary_ret_2 = ErfF_ret;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 9u:
                            {
                                v_344 = -v_294;
                                v_345 = exp(v_344);
                                v_346 = 1.0f + v_345;
                                v_347 = 1.0f / v_346;
                                ApplyUnary_ret_2 = v_347;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 10u:
                            {
                                v_348 = as_type<uint>(v_294);
                                v_349 = v_348 & 2139095040u;
                                v_350 = v_349 == 2139095040u;
                                if (v_350) {
                                    v_351 = v_348 & 8388607u;
                                    v_352 = v_351 != 0u;
                                    sc_8 = v_352;
                                } else {
                                    sc_8 = v_350;
                                }
                                if (sc_8) {
                                    cond_7 = v_294;
                                } else {
                                    v_353 = max(v_294, 0.0f);
                                    cond_7 = v_353;
                                }
                                ApplyUnary_ret_2 = cond_7;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 11u:
                            {
                                v_354 = v_294 * 0.70710677f;
                                while (true) {
                                    v_355 = abs(v_354);
                                    v_356 = v_355 >= 3.9f;
                                    if (v_356) {
                                        v_357 = v_354 < 0.0f;
                                        if (v_357) {
                                            cond_8 = (-1.0f);
                                        } else {
                                            cond_8 = 1.0f;
                                        }
                                        ErfF_ret_1 = cond_8;
                                        break;
                                    }
                                    v_358 = v_355 * v_355;
                                    t_1 = v_355;
                                    s_2 = v_355;
                                    n_1 = 0u;
                                    while (true) {
                                        v_359 = n_1 < 80u;
                                        if (!(v_359)) {
                                            s_3 = s_2;
                                            break;
                                        }
                                        v_360 = 2.0f * v_358;
                                        v_361 = t_1 * v_360;
                                        v_362 = 2u * n_1;
                                        v_363 = v_362 + 3u;
                                        v_364 = float(v_363);
                                        v_365 = v_361 / v_364;
                                        v_366 = s_2 + v_365;
                                        v_367 = v_366 * (1e-08f);
                                        v_368 = v_365 < v_367;
                                        if (v_368) {
                                            s_3 = v_366;
                                            break;
                                        }
                                        v_369 = n_1 + 1u;
                                        t_1 = v_365;
                                        s_2 = v_366;
                                        n_1 = v_369;
                                    }
                                    v_370 = -v_358;
                                    v_371 = exp(v_370);
                                    v_372 = 1.1283792f * v_371;
                                    v_373 = v_372 * s_3;
                                    v_374 = v_354 < 0.0f;
                                    if (v_374) {
                                        v_375 = -v_373;
                                        cond_9 = v_375;
                                    } else {
                                        cond_9 = v_373;
                                    }
                                    ErfF_ret_1 = cond_9;
                                    break;
                                }
                                v_376 = 1.0f + ErfF_ret_1;
                                v_377 = v_294 * 0.5f;
                                v_378 = v_377 * v_376;
                                ApplyUnary_ret_2 = v_378;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 12u:
                            {
                                v_379 = v_294 * v_294;
                                v_380 = v_379 * v_294;
                                v_381 = 0.044715f * v_380;
                                v_382 = v_294 + v_381;
                                v_383 = 0.7978846f * v_382;
                                v_384 = abs(v_383);
                                v_385 = min(v_384, 20.0f);
                                v_386 = ((-2.0f)) * v_385;
                                v_387 = exp(v_386);
                                v_388 = 1.0f - v_387;
                                v_389 = 1.0f + v_387;
                                v_390 = v_388 / v_389;
                                v_391 = v_383 < 0.0f;
                                if (v_391) {
                                    v_392 = -v_390;
                                    cond_10 = v_392;
                                } else {
                                    v_393 = as_type<uint>(v_383);
                                    v_394 = v_393 & 2139095040u;
                                    v_395 = v_394 == 2139095040u;
                                    if (v_395) {
                                        v_396 = v_393 & 8388607u;
                                        v_397 = v_396 != 0u;
                                        sc_9 = v_397;
                                    } else {
                                        sc_9 = v_395;
                                    }
                                    if (sc_9) {
                                        cond_11 = v_383;
                                    } else {
                                        cond_11 = v_390;
                                    }
                                    cond_10 = cond_11;
                                }
                                v_398 = 1.0f + cond_10;
                                v_399 = 0.5f * v_294;
                                v_400 = v_399 * v_398;
                                ApplyUnary_ret_2 = v_400;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 13u:
                            {
                                v_401 = -v_294;
                                v_402 = exp(v_401);
                                v_403 = 1.0f + v_402;
                                v_404 = v_294 / v_403;
                                ApplyUnary_ret_2 = v_404;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 14u:
                            {
                                v_405 = v_297 * v_294;
                                v_406 = v_405 + v_298;
                                v_407 = min(1.0f, v_406);
                                v_408 = max(0.0f, v_407);
                                ApplyUnary_ret_2 = v_408;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 15u:
                            {
                                v_409 = precise::divide(v_294, 6.0f);
                                v_410 = v_409 + 0.5f;
                                v_411 = min(1.0f, v_410);
                                v_412 = max(0.0f, v_411);
                                v_413 = v_294 * v_412;
                                ApplyUnary_ret_2 = v_413;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 16u:
                            {
                                v_414 = max(v_294, v_297);
                                v_415 = min(v_414, v_298);
                                ApplyUnary_ret_2 = v_415;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 17u:
                            {
                                v_416 = v_294 >= 0.0f;
                                if (v_416) {
                                    cond_12 = v_294;
                                } else {
                                    v_417 = v_297 * v_294;
                                    cond_12 = v_417;
                                }
                                ApplyUnary_ret_2 = cond_12;
                                ApplyUnary_returned = true;
                                break;
                            }
                            }
                            if (ApplyUnary_returned) {
                                ApplyUnary_ret_3 = ApplyUnary_ret_2;
                                break;
                            }
                            ApplyUnary_ret_3 = v_294;
                            break;
                        }
                        ApplyUnary_ret_4 = ApplyUnary_ret_3;
                        v_418 = ApplyUnary_ret_3;
                    } else {
                        ApplyUnary_ret_4 = ApplyUnary_ret_1;
                        v_418 = v_294;
                    }
                    v_419 = v_268 * 4u;
                    v_420 = v_419 >> 2u;
                    v_421 = as_type<uint>(v_418);
                    GC.data[v_420] = v_421;
                    ApplyUnary_ret_5 = ApplyUnary_ret_4;
                } else {
                    ApplyUnary_ret_5 = ApplyUnary_ret_1;
                }
                v_422 = j + 1u;
                ApplyUnary_ret_1 = ApplyUnary_ret_5;
                j = v_422;
            }
            v_423 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_1;
            i_1 = v_423;
        }
        break;
    }
    return;
}

