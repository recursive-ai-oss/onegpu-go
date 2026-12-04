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
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1024> As;
    threadgroup array<float, 1024> Bs;
    thread uint3 GemmTile_gid = uint3(GemmTile_gid_in);
    thread uint3 GemmTile_tid = uint3(GemmTile_tid_in);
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
    bool v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    bool v_22;
    uint v_23;
    bool v_24;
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
    uint v_36;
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
    uint v_37;
    bool v_38;
    uint i;
    bool v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    bool v_48;
    bool v_49;
    bool sc;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint cond;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    bool v_58;
    bool sc_1;
    bool v_59;
    uint TSize_ret;
    bool v_60;
    bool sc_2;
    bool v_61;
    bool v_62;
    bool v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint LoadBits_ret;
    bool v_67;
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
    uint v_90;
    bool v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    float v_95;
    float HalfToFloat_ret;
    bool v_96;
    bool v_97;
    float v_98;
    float v_99;
    float v_100;
    uint v_101;
    uint v_102;
    float v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    float v_109;
    float BitsToFloat_ret;
    bool v_110;
    uint v_111;
    float v_112;
    float v_113;
    float v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    bool v_122;
    uint v_123;
    bool v_124;
    bool sc_3;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint cond_1;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    bool v_133;
    bool sc_4;
    bool v_134;
    uint TSize_ret_1;
    bool v_135;
    bool sc_5;
    bool v_136;
    bool v_137;
    bool v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint LoadBits_ret_1;
    bool v_142;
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
    uint v_165;
    bool v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    float v_170;
    float HalfToFloat_ret_1;
    bool v_171;
    bool v_172;
    float v_173;
    float v_174;
    float v_175;
    uint v_176;
    uint v_177;
    float v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    float v_184;
    float BitsToFloat_ret_1;
    bool v_185;
    uint v_186;
    float v_187;
    float v_188;
    float w;
    uint v_189;
    uint v_190;
    uint v_191;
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
    bool v_192;
    uint v_193;
    uint v_194;
    float v_195;
    uint v_196;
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
    float v_210;
    uint v_211;
    float v_212;
    uint v_213;
    float v_214;
    uint v_215;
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
    float v_248;
    uint v_249;
    uint v_250;
    array<float, 16> v_251;
    float ApplyUnary_ret;
    uint i_1;
    bool v_252;
    float ApplyUnary_ret_1;
    uint j;
    bool v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    bool v_263;
    uint v_264;
    bool v_265;
    bool sc_6;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    float v_270;
    uint v_271;
    uint v_272;
    float v_273;
    float v_274;
    float v_275;
    bool v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    float v_280;
    float v_281;
    float v_282;
    float v_283;
    uint v_284;
    bool v_285;
    uint v_286;
    uint v_287;
    bool v_288;
    uint cond_2;
    uint v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    float v_293;
    float v_294;
    float v_295;
    uint v_296;
    bool v_297;
    float v_298;
    float v_299;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_300;
    uint v_301;
    float v_302;
    uint v_303;
    uint v_304;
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
    float v_316;
    bool v_317;
    float v_318;
    float cond_3;
    uint v_319;
    uint v_320;
    bool v_321;
    uint v_322;
    bool v_323;
    bool sc_7;
    float cond_4;
    float v_324;
    bool v_325;
    bool v_326;
    float cond_5;
    float ErfF_ret;
    float v_327;
    float v_328;
    float t;
    float s;
    uint n;
    bool v_329;
    float s_1;
    float v_330;
    uint t_1;
    float v_331;
    float v_332;
    float v_333;
    float v_334;
    bool v_335;
    uint v_336;
    float v_337;
    float v_338;
    float v_339;
    float v_340;
    bool v_341;
    float v_342;
    float cond_6;
    float v_343;
    float v_344;
    float v_345;
    float v_346;
    uint v_347;
    uint v_348;
    bool v_349;
    uint v_350;
    bool v_351;
    bool sc_8;
    float cond_7;
    float v_352;
    float v_353;
    float v_354;
    bool v_355;
    bool v_356;
    float cond_8;
    float ErfF_ret_1;
    float v_357;
    float v_358;
    float t_2;
    float s_2;
    uint n_1;
    bool v_359;
    float s_3;
    float v_360;
    uint t_3;
    float v_361;
    float v_362;
    float v_363;
    float v_364;
    bool v_365;
    uint v_366;
    float v_367;
    float v_368;
    float v_369;
    float v_370;
    bool v_371;
    float v_372;
    float cond_9;
    float v_373;
    float v_374;
    float v_375;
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
    bool v_388;
    float v_389;
    float cond_10;
    uint v_390;
    uint v_391;
    bool v_392;
    uint v_393;
    bool v_394;
    bool sc_9;
    float cond_11;
    float v_395;
    float v_396;
    float v_397;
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
    bool v_413;
    float cond_12;
    float v_414;
    float ApplyUnary_ret_3;
    float ApplyUnary_ret_4;
    float v_415;
    uint v_416;
    uint v_417;
    uint v_418;
    float ApplyUnary_ret_5;
    uint v_419;
    uint v_420;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmTile_gid;
    v_2 = GemmTile_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = gp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = gp.tilesM;
        v_9 = gp.tilesN;
        v_10 = v_8 * v_9;
        v_11 = v_7 / v_10;
        v_12 = v_7 % v_10;
        v_13 = v_12 / v_9;
        v_14 = v_12 % v_9;
        v_15 = gp.batch;
        v_16 = v_11 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_2.x;
        v_18 = v_17 % 16u;
        v_19 = v_17 / 16u;
        v_20 = gp.flags;
        v_21 = v_20 & 1u;
        v_22 = v_21 != 0u;
        v_23 = v_20 & 2u;
        v_24 = v_23 != 0u;
        v_25 = gp.oa;
        v_26 = gp.sa;
        v_27 = v_11 * v_26;
        v_28 = v_25 + v_27;
        v_29 = gp.ob;
        v_30 = gp.sb;
        v_31 = v_11 * v_30;
        v_32 = v_29 + v_31;
        v_33 = gp.oc;
        v_34 = gp.sc;
        v_35 = v_11 * v_34;
        v_36 = v_33 + v_35;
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
            v_37 = gp.k;
            v_38 = k0 < v_37;
            if (!(v_38)) {
                break;
            }
            i = 0u;
            while (true) {
                v_39 = i < 4u;
                if (!(v_39)) {
                    break;
                }
                v_40 = i * 256u;
                v_41 = v_17 + v_40;
                v_42 = v_41 / 16u;
                v_43 = v_41 % 16u;
                v_44 = v_13 * 64u;
                v_45 = v_44 + v_42;
                v_46 = k0 + v_43;
                v_47 = gp.m;
                v_48 = v_45 < v_47;
                if (v_48) {
                    v_49 = v_46 < v_37;
                    sc = v_49;
                } else {
                    sc = v_48;
                }
                if (sc) {
                    v_50 = gp.ty;
                    if (v_22) {
                        v_51 = gp.lda;
                        v_52 = v_46 * v_51;
                        v_53 = v_52 + v_45;
                        cond = v_53;
                    } else {
                        v_54 = gp.lda;
                        v_55 = v_45 * v_54;
                        v_56 = v_55 + v_46;
                        cond = v_56;
                    }
                    v_57 = v_28 + cond;
                    while (true) {
                        v_58 = v_50 == 1u;
                        if (v_58) {
                            sc_1 = v_58;
                        } else {
                            v_59 = v_50 == 2u;
                            sc_1 = v_59;
                        }
                        if (sc_1) {
                            TSize_ret = 2u;
                            break;
                        }
                        v_60 = v_50 == 6u;
                        if (v_60) {
                            sc_2 = v_60;
                        } else {
                            v_61 = v_50 == 7u;
                            sc_2 = v_61;
                        }
                        if (sc_2) {
                            TSize_ret = 1u;
                            break;
                        }
                        v_62 = v_50 == 5u;
                        if (v_62) {
                            TSize_ret = 8u;
                            break;
                        }
                        TSize_ret = 4u;
                        break;
                    }
                    while (true) {
                        v_63 = TSize_ret == 4u;
                        if (v_63) {
                            v_64 = v_57 * 4u;
                            v_65 = v_64 >> 2u;
                            v_66 = GA.data[v_65];
                            LoadBits_ret = v_66;
                            break;
                        }
                        v_67 = TSize_ret == 2u;
                        if (v_67) {
                            v_68 = v_57 >> 1u;
                            v_69 = v_68 * 4u;
                            v_70 = v_69 >> 2u;
                            v_71 = GA.data[v_70];
                            v_72 = v_57 & 1u;
                            v_73 = v_72 * 16u;
                            v_74 = v_73 & 31u;
                            v_75 = v_71 >> ((v_74 & 31u));
                            v_76 = v_75 & 65535u;
                            LoadBits_ret = v_76;
                            break;
                        }
                        v_77 = v_57 >> 2u;
                        v_78 = v_77 * 4u;
                        v_79 = v_78 >> 2u;
                        v_80 = GA.data[v_79];
                        v_81 = v_57 & 3u;
                        v_82 = v_81 * 8u;
                        v_83 = v_82 & 31u;
                        v_84 = v_80 >> ((v_83 & 31u));
                        v_85 = v_84 & 255u;
                        LoadBits_ret = v_85;
                        break;
                    }
                    while (true) {
                        if (v_58) {
                            while (true) {
                                v_86 = LoadBits_ret & 32768u;
                                v_87 = v_86 << 16u;
                                v_88 = LoadBits_ret >> 10u;
                                v_89 = v_88 & 31u;
                                v_90 = LoadBits_ret & 1023u;
                                v_91 = v_89 == 31u;
                                if (v_91) {
                                    v_92 = v_87 | 2139095040u;
                                    v_93 = v_90 << 13u;
                                    v_94 = v_92 | v_93;
                                    v_95 = as_type<float>(v_94);
                                    HalfToFloat_ret = v_95;
                                    break;
                                }
                                v_96 = v_89 == 0u;
                                if (v_96) {
                                    v_97 = v_90 == 0u;
                                    if (v_97) {
                                        v_98 = as_type<float>(v_87);
                                        HalfToFloat_ret = v_98;
                                        break;
                                    }
                                    v_99 = float(v_90);
                                    v_100 = v_99 * (5.9604645e-08f);
                                    v_101 = as_type<uint>(v_100);
                                    v_102 = v_101 | v_87;
                                    v_103 = as_type<float>(v_102);
                                    HalfToFloat_ret = v_103;
                                    break;
                                }
                                v_104 = v_89 + 112u;
                                v_105 = v_104 << 23u;
                                v_106 = v_87 | v_105;
                                v_107 = v_90 << 13u;
                                v_108 = v_106 | v_107;
                                v_109 = as_type<float>(v_108);
                                HalfToFloat_ret = v_109;
                                break;
                            }
                            BitsToFloat_ret = HalfToFloat_ret;
                            break;
                        }
                        v_110 = v_50 == 2u;
                        if (v_110) {
                            v_111 = LoadBits_ret << 16u;
                            v_112 = as_type<float>(v_111);
                            BitsToFloat_ret = v_112;
                            break;
                        }
                        v_113 = as_type<float>(LoadBits_ret);
                        BitsToFloat_ret = v_113;
                        break;
                    }
                    v_114 = BitsToFloat_ret;
                } else {
                    v_114 = 0.0f;
                }
                v_115 = v_42 * 16u;
                v_116 = v_115 + v_43;
                As[v_116] = v_114;
                v_117 = v_41 / 64u;
                v_118 = v_41 % 64u;
                v_119 = k0 + v_117;
                v_120 = v_14 * 64u;
                v_121 = v_120 + v_118;
                v_122 = v_119 < v_37;
                if (v_122) {
                    v_123 = gp.n;
                    v_124 = v_121 < v_123;
                    sc_3 = v_124;
                } else {
                    sc_3 = v_122;
                }
                if (sc_3) {
                    v_125 = gp.ty;
                    if (v_24) {
                        v_126 = gp.ldb;
                        v_127 = v_121 * v_126;
                        v_128 = v_127 + v_119;
                        cond_1 = v_128;
                    } else {
                        v_129 = gp.ldb;
                        v_130 = v_119 * v_129;
                        v_131 = v_130 + v_121;
                        cond_1 = v_131;
                    }
                    v_132 = v_32 + cond_1;
                    while (true) {
                        v_133 = v_125 == 1u;
                        if (v_133) {
                            sc_4 = v_133;
                        } else {
                            v_134 = v_125 == 2u;
                            sc_4 = v_134;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_135 = v_125 == 6u;
                        if (v_135) {
                            sc_5 = v_135;
                        } else {
                            v_136 = v_125 == 7u;
                            sc_5 = v_136;
                        }
                        if (sc_5) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_137 = v_125 == 5u;
                        if (v_137) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    while (true) {
                        v_138 = TSize_ret_1 == 4u;
                        if (v_138) {
                            v_139 = v_132 * 4u;
                            v_140 = v_139 >> 2u;
                            v_141 = GB.data[v_140];
                            LoadBits_ret_1 = v_141;
                            break;
                        }
                        v_142 = TSize_ret_1 == 2u;
                        if (v_142) {
                            v_143 = v_132 >> 1u;
                            v_144 = v_143 * 4u;
                            v_145 = v_144 >> 2u;
                            v_146 = GB.data[v_145];
                            v_147 = v_132 & 1u;
                            v_148 = v_147 * 16u;
                            v_149 = v_148 & 31u;
                            v_150 = v_146 >> ((v_149 & 31u));
                            v_151 = v_150 & 65535u;
                            LoadBits_ret_1 = v_151;
                            break;
                        }
                        v_152 = v_132 >> 2u;
                        v_153 = v_152 * 4u;
                        v_154 = v_153 >> 2u;
                        v_155 = GB.data[v_154];
                        v_156 = v_132 & 3u;
                        v_157 = v_156 * 8u;
                        v_158 = v_157 & 31u;
                        v_159 = v_155 >> ((v_158 & 31u));
                        v_160 = v_159 & 255u;
                        LoadBits_ret_1 = v_160;
                        break;
                    }
                    while (true) {
                        if (v_133) {
                            while (true) {
                                v_161 = LoadBits_ret_1 & 32768u;
                                v_162 = v_161 << 16u;
                                v_163 = LoadBits_ret_1 >> 10u;
                                v_164 = v_163 & 31u;
                                v_165 = LoadBits_ret_1 & 1023u;
                                v_166 = v_164 == 31u;
                                if (v_166) {
                                    v_167 = v_162 | 2139095040u;
                                    v_168 = v_165 << 13u;
                                    v_169 = v_167 | v_168;
                                    v_170 = as_type<float>(v_169);
                                    HalfToFloat_ret_1 = v_170;
                                    break;
                                }
                                v_171 = v_164 == 0u;
                                if (v_171) {
                                    v_172 = v_165 == 0u;
                                    if (v_172) {
                                        v_173 = as_type<float>(v_162);
                                        HalfToFloat_ret_1 = v_173;
                                        break;
                                    }
                                    v_174 = float(v_165);
                                    v_175 = v_174 * (5.9604645e-08f);
                                    v_176 = as_type<uint>(v_175);
                                    v_177 = v_176 | v_162;
                                    v_178 = as_type<float>(v_177);
                                    HalfToFloat_ret_1 = v_178;
                                    break;
                                }
                                v_179 = v_164 + 112u;
                                v_180 = v_179 << 23u;
                                v_181 = v_162 | v_180;
                                v_182 = v_165 << 13u;
                                v_183 = v_181 | v_182;
                                v_184 = as_type<float>(v_183);
                                HalfToFloat_ret_1 = v_184;
                                break;
                            }
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_185 = v_125 == 2u;
                        if (v_185) {
                            v_186 = LoadBits_ret_1 << 16u;
                            v_187 = as_type<float>(v_186);
                            BitsToFloat_ret_1 = v_187;
                            break;
                        }
                        v_188 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret_1 = v_188;
                        break;
                    }
                    w = BitsToFloat_ret_1;
                } else {
                    w = 0.0f;
                }
                v_189 = v_117 * 64u;
                v_190 = v_189 + v_118;
                Bs[v_190] = w;
                v_191 = i + 1u;
                i = v_191;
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
                v_192 = kk < 16u;
                if (!(v_192)) {
                    break;
                }
                v_193 = v_19 * 16u;
                v_194 = v_193 + kk;
                v_195 = As[v_194];
                v_196 = v_19 + 16u;
                v_197 = v_196 * 16u;
                v_198 = v_197 + kk;
                v_199 = As[v_198];
                v_200 = v_19 + 32u;
                v_201 = v_200 * 16u;
                v_202 = v_201 + kk;
                v_203 = As[v_202];
                v_204 = v_19 + 48u;
                v_205 = v_204 * 16u;
                v_206 = v_205 + kk;
                v_207 = As[v_206];
                v_208 = kk * 64u;
                v_209 = v_208 + v_18;
                v_210 = Bs[v_209];
                v_211 = v_209 + 16u;
                v_212 = Bs[v_211];
                v_213 = v_209 + 32u;
                v_214 = Bs[v_213];
                v_215 = v_209 + 48u;
                v_216 = Bs[v_215];
                v_217 = v_195 * v_210;
                v_218 = acc0_1 + v_217;
                v_219 = v_195 * v_212;
                v_220 = acc1_1 + v_219;
                v_221 = v_195 * v_214;
                v_222 = acc2_1 + v_221;
                v_223 = v_195 * v_216;
                v_224 = acc3_1 + v_223;
                v_225 = v_199 * v_210;
                v_226 = acc4_1 + v_225;
                v_227 = v_199 * v_212;
                v_228 = acc5_1 + v_227;
                v_229 = v_199 * v_214;
                v_230 = acc6_1 + v_229;
                v_231 = v_199 * v_216;
                v_232 = acc7_1 + v_231;
                v_233 = v_203 * v_210;
                v_234 = acc8_1 + v_233;
                v_235 = v_203 * v_212;
                v_236 = acc9_1 + v_235;
                v_237 = v_203 * v_214;
                v_238 = acc10_1 + v_237;
                v_239 = v_203 * v_216;
                v_240 = acc11_1 + v_239;
                v_241 = v_207 * v_210;
                v_242 = acc12_1 + v_241;
                v_243 = v_207 * v_212;
                v_244 = acc13_1 + v_243;
                v_245 = v_207 * v_214;
                v_246 = acc14_1 + v_245;
                v_247 = v_207 * v_216;
                v_248 = acc15_1 + v_247;
                v_249 = kk + 1u;
                acc0_1 = v_218;
                acc1_1 = v_220;
                acc2_1 = v_222;
                acc3_1 = v_224;
                acc4_1 = v_226;
                acc5_1 = v_228;
                acc6_1 = v_230;
                acc7_1 = v_232;
                acc8_1 = v_234;
                acc9_1 = v_236;
                acc10_1 = v_238;
                acc11_1 = v_240;
                acc12_1 = v_242;
                acc13_1 = v_244;
                acc14_1 = v_246;
                acc15_1 = v_248;
                kk = v_249;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_250 = k0 + 16u;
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
            k0 = v_250;
        }
        v_251 = array<float, 16>{acc0, acc1, acc2, acc3, acc4, acc5, acc6, acc7, acc8, acc9, acc10, acc11, acc12, acc13, acc14, acc15};
        acc = v_251;
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_252 = i_1 < 4u;
            if (!(v_252)) {
                break;
            }
            ApplyUnary_ret_1 = ApplyUnary_ret;
            j = 0u;
            while (true) {
                v_253 = j < 4u;
                if (!(v_253)) {
                    break;
                }
                v_254 = v_13 * 64u;
                v_255 = v_254 + v_19;
                v_256 = 16u * i_1;
                v_257 = v_255 + v_256;
                v_258 = v_14 * 64u;
                v_259 = v_258 + v_18;
                v_260 = 16u * j;
                v_261 = v_259 + v_260;
                v_262 = gp.m;
                v_263 = v_257 < v_262;
                if (v_263) {
                    v_264 = gp.n;
                    v_265 = v_261 < v_264;
                    sc_6 = v_265;
                } else {
                    sc_6 = v_263;
                }
                if (sc_6) {
                    v_266 = gp.ldc;
                    v_267 = v_257 * v_266;
                    v_268 = v_36 + v_267;
                    v_269 = v_268 + v_261;
                    v_270 = gp.alpha;
                    v_271 = i_1 * 4u;
                    v_272 = v_271 + j;
                    v_273 = acc[v_272];
                    v_274 = v_270 * v_273;
                    v_275 = gp.beta;
                    v_276 = v_275 != 0.0f;
                    if (v_276) {
                        v_277 = v_269 * 4u;
                        v_278 = v_277 >> 2u;
                        v_279 = GC.data[v_278];
                        v_280 = as_type<float>(v_279);
                        v_281 = v_275 * v_280;
                        v_282 = v_274 + v_281;
                        v_283 = v_282;
                    } else {
                        v_283 = v_274;
                    }
                    v_284 = gp.hasBias;
                    v_285 = v_284 != 0u;
                    if (v_285) {
                        v_286 = gp.biasOff;
                        v_287 = gp.biasRow;
                        v_288 = v_287 != 0u;
                        if (v_288) {
                            cond_2 = v_257;
                        } else {
                            cond_2 = v_261;
                        }
                        v_289 = v_286 + cond_2;
                        v_290 = v_289 * 4u;
                        v_291 = v_290 >> 2u;
                        v_292 = GBias.data[v_291];
                        v_293 = as_type<float>(v_292);
                        v_294 = v_283 + v_293;
                        v_295 = v_294;
                    } else {
                        v_295 = v_283;
                    }
                    v_296 = gp.act;
                    v_297 = v_296 != 255u;
                    if (v_297) {
                        v_298 = gp.p0;
                        v_299 = gp.p1;
                        while (true) {
                            switch (v_296) {
                            default:
                            {
                                ApplyUnary_ret_2 = ApplyUnary_ret_1;
                                ApplyUnary_returned = false;
                                break;
                            }
                            case 1u:
                            {
                                v_300 = as_type<uint>(v_295);
                                v_301 = v_300 ^ 2147483648u;
                                v_302 = as_type<float>(v_301);
                                ApplyUnary_ret_2 = v_302;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 2u:
                            {
                                v_303 = as_type<uint>(v_295);
                                v_304 = v_303 & 2147483647u;
                                v_305 = as_type<float>(v_304);
                                ApplyUnary_ret_2 = v_305;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 3u:
                            {
                                v_306 = sqrt(v_295);
                                ApplyUnary_ret_2 = v_306;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 4u:
                            {
                                v_307 = 1.0f / v_295;
                                ApplyUnary_ret_2 = v_307;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 5u:
                            {
                                v_308 = exp(v_295);
                                ApplyUnary_ret_2 = v_308;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 6u:
                            {
                                v_309 = log(v_295);
                                ApplyUnary_ret_2 = v_309;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 7u:
                            {
                                v_310 = abs(v_295);
                                v_311 = min(v_310, 20.0f);
                                v_312 = ((-2.0f)) * v_311;
                                v_313 = exp(v_312);
                                v_314 = 1.0f - v_313;
                                v_315 = 1.0f + v_313;
                                v_316 = v_314 / v_315;
                                v_317 = v_295 < 0.0f;
                                if (v_317) {
                                    v_318 = -v_316;
                                    cond_3 = v_318;
                                } else {
                                    v_319 = as_type<uint>(v_295);
                                    v_320 = v_319 & 2139095040u;
                                    v_321 = v_320 == 2139095040u;
                                    if (v_321) {
                                        v_322 = v_319 & 8388607u;
                                        v_323 = v_322 != 0u;
                                        sc_7 = v_323;
                                    } else {
                                        sc_7 = v_321;
                                    }
                                    if (sc_7) {
                                        cond_4 = v_295;
                                    } else {
                                        cond_4 = v_316;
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
                                    v_324 = abs(v_295);
                                    v_325 = v_324 >= 3.9f;
                                    if (v_325) {
                                        v_326 = v_295 < 0.0f;
                                        if (v_326) {
                                            cond_5 = (-1.0f);
                                        } else {
                                            cond_5 = 1.0f;
                                        }
                                        ErfF_ret = cond_5;
                                        break;
                                    }
                                    v_327 = v_324 * v_324;
                                    v_328 = 2.0f * v_327;
                                    t = v_324;
                                    s = v_324;
                                    n = 0u;
                                    while (true) {
                                        v_329 = n < 80u;
                                        if (!(v_329)) {
                                            s_1 = s;
                                            break;
                                        }
                                        v_330 = t * v_328;
                                        t_1 = n;
                                        v_331 = kErfInv[t_1];
                                        v_332 = v_330 * v_331;
                                        v_333 = s + v_332;
                                        v_334 = v_333 * (1e-08f);
                                        v_335 = v_332 < v_334;
                                        if (v_335) {
                                            s_1 = v_333;
                                            break;
                                        }
                                        v_336 = n + 1u;
                                        t = v_332;
                                        s = v_333;
                                        n = v_336;
                                    }
                                    v_337 = -v_327;
                                    v_338 = exp(v_337);
                                    v_339 = 1.1283792f * v_338;
                                    v_340 = v_339 * s_1;
                                    v_341 = v_295 < 0.0f;
                                    if (v_341) {
                                        v_342 = -v_340;
                                        cond_6 = v_342;
                                    } else {
                                        cond_6 = v_340;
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
                                v_343 = -v_295;
                                v_344 = exp(v_343);
                                v_345 = 1.0f + v_344;
                                v_346 = 1.0f / v_345;
                                ApplyUnary_ret_2 = v_346;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 10u:
                            {
                                v_347 = as_type<uint>(v_295);
                                v_348 = v_347 & 2139095040u;
                                v_349 = v_348 == 2139095040u;
                                if (v_349) {
                                    v_350 = v_347 & 8388607u;
                                    v_351 = v_350 != 0u;
                                    sc_8 = v_351;
                                } else {
                                    sc_8 = v_349;
                                }
                                if (sc_8) {
                                    cond_7 = v_295;
                                } else {
                                    v_352 = max(v_295, 0.0f);
                                    cond_7 = v_352;
                                }
                                ApplyUnary_ret_2 = cond_7;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 11u:
                            {
                                v_353 = v_295 * 0.70710677f;
                                while (true) {
                                    v_354 = abs(v_353);
                                    v_355 = v_354 >= 3.9f;
                                    if (v_355) {
                                        v_356 = v_353 < 0.0f;
                                        if (v_356) {
                                            cond_8 = (-1.0f);
                                        } else {
                                            cond_8 = 1.0f;
                                        }
                                        ErfF_ret_1 = cond_8;
                                        break;
                                    }
                                    v_357 = v_354 * v_354;
                                    v_358 = 2.0f * v_357;
                                    t_2 = v_354;
                                    s_2 = v_354;
                                    n_1 = 0u;
                                    while (true) {
                                        v_359 = n_1 < 80u;
                                        if (!(v_359)) {
                                            s_3 = s_2;
                                            break;
                                        }
                                        v_360 = t_2 * v_358;
                                        t_3 = n_1;
                                        v_361 = kErfInv[t_3];
                                        v_362 = v_360 * v_361;
                                        v_363 = s_2 + v_362;
                                        v_364 = v_363 * (1e-08f);
                                        v_365 = v_362 < v_364;
                                        if (v_365) {
                                            s_3 = v_363;
                                            break;
                                        }
                                        v_366 = n_1 + 1u;
                                        t_2 = v_362;
                                        s_2 = v_363;
                                        n_1 = v_366;
                                    }
                                    v_367 = -v_357;
                                    v_368 = exp(v_367);
                                    v_369 = 1.1283792f * v_368;
                                    v_370 = v_369 * s_3;
                                    v_371 = v_353 < 0.0f;
                                    if (v_371) {
                                        v_372 = -v_370;
                                        cond_9 = v_372;
                                    } else {
                                        cond_9 = v_370;
                                    }
                                    ErfF_ret_1 = cond_9;
                                    break;
                                }
                                v_373 = 1.0f + ErfF_ret_1;
                                v_374 = v_295 * 0.5f;
                                v_375 = v_374 * v_373;
                                ApplyUnary_ret_2 = v_375;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 12u:
                            {
                                v_376 = v_295 * v_295;
                                v_377 = v_376 * v_295;
                                v_378 = 0.044715f * v_377;
                                v_379 = v_295 + v_378;
                                v_380 = 0.7978846f * v_379;
                                v_381 = abs(v_380);
                                v_382 = min(v_381, 20.0f);
                                v_383 = ((-2.0f)) * v_382;
                                v_384 = exp(v_383);
                                v_385 = 1.0f - v_384;
                                v_386 = 1.0f + v_384;
                                v_387 = v_385 / v_386;
                                v_388 = v_380 < 0.0f;
                                if (v_388) {
                                    v_389 = -v_387;
                                    cond_10 = v_389;
                                } else {
                                    v_390 = as_type<uint>(v_380);
                                    v_391 = v_390 & 2139095040u;
                                    v_392 = v_391 == 2139095040u;
                                    if (v_392) {
                                        v_393 = v_390 & 8388607u;
                                        v_394 = v_393 != 0u;
                                        sc_9 = v_394;
                                    } else {
                                        sc_9 = v_392;
                                    }
                                    if (sc_9) {
                                        cond_11 = v_380;
                                    } else {
                                        cond_11 = v_387;
                                    }
                                    cond_10 = cond_11;
                                }
                                v_395 = 1.0f + cond_10;
                                v_396 = 0.5f * v_295;
                                v_397 = v_396 * v_395;
                                ApplyUnary_ret_2 = v_397;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 13u:
                            {
                                v_398 = -v_295;
                                v_399 = exp(v_398);
                                v_400 = 1.0f + v_399;
                                v_401 = v_295 / v_400;
                                ApplyUnary_ret_2 = v_401;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 14u:
                            {
                                v_402 = v_298 * v_295;
                                v_403 = v_402 + v_299;
                                v_404 = min(1.0f, v_403);
                                v_405 = max(0.0f, v_404);
                                ApplyUnary_ret_2 = v_405;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 15u:
                            {
                                v_406 = precise::divide(v_295, 6.0f);
                                v_407 = v_406 + 0.5f;
                                v_408 = min(1.0f, v_407);
                                v_409 = max(0.0f, v_408);
                                v_410 = v_295 * v_409;
                                ApplyUnary_ret_2 = v_410;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 16u:
                            {
                                v_411 = max(v_295, v_298);
                                v_412 = min(v_411, v_299);
                                ApplyUnary_ret_2 = v_412;
                                ApplyUnary_returned = true;
                                break;
                            }
                            case 17u:
                            {
                                v_413 = v_295 >= 0.0f;
                                if (v_413) {
                                    cond_12 = v_295;
                                } else {
                                    v_414 = v_298 * v_295;
                                    cond_12 = v_414;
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
                            ApplyUnary_ret_3 = v_295;
                            break;
                        }
                        ApplyUnary_ret_4 = ApplyUnary_ret_3;
                        v_415 = ApplyUnary_ret_3;
                    } else {
                        ApplyUnary_ret_4 = ApplyUnary_ret_1;
                        v_415 = v_295;
                    }
                    v_416 = v_269 * 4u;
                    v_417 = v_416 >> 2u;
                    v_418 = as_type<uint>(v_415);
                    GC.data[v_417] = v_418;
                    ApplyUnary_ret_5 = ApplyUnary_ret_4;
                } else {
                    ApplyUnary_ret_5 = ApplyUnary_ret_1;
                }
                v_419 = j + 1u;
                ApplyUnary_ret_1 = ApplyUnary_ret_5;
                j = v_419;
            }
            v_420 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_1;
            i_1 = v_420;
        }
        break;
    }
    return;
}

