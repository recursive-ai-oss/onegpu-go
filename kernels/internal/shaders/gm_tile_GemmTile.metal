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
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    bool v_19;
    uint v_20;
    bool v_21;
    uint v_22;
    uint v_23;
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
    uint v_34;
    bool v_35;
    uint i;
    bool v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    bool v_45;
    bool v_46;
    bool sc;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint cond;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    bool v_55;
    bool sc_1;
    bool v_56;
    uint TSize_ret;
    bool v_57;
    bool sc_2;
    bool v_58;
    bool v_59;
    bool v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint LoadBits_ret;
    bool v_64;
    uint v_65;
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
    bool v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    float v_92;
    float HalfToFloat_ret;
    bool v_93;
    bool v_94;
    float v_95;
    float v_96;
    float v_97;
    uint v_98;
    uint v_99;
    float v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    float v_106;
    float BitsToFloat_ret;
    bool v_107;
    uint v_108;
    float v_109;
    float v_110;
    float v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    bool v_119;
    uint v_120;
    bool v_121;
    bool sc_3;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint cond_1;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    bool v_130;
    bool sc_4;
    bool v_131;
    uint TSize_ret_1;
    bool v_132;
    bool sc_5;
    bool v_133;
    bool v_134;
    bool v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint LoadBits_ret_1;
    bool v_139;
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
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    bool v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    float v_167;
    float HalfToFloat_ret_1;
    bool v_168;
    bool v_169;
    float v_170;
    float v_171;
    float v_172;
    uint v_173;
    uint v_174;
    float v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    float v_181;
    float BitsToFloat_ret_1;
    bool v_182;
    uint v_183;
    float v_184;
    float v_185;
    float w;
    uint v_186;
    uint v_187;
    uint v_188;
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
    bool v_189;
    uint v_190;
    uint v_191;
    float v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    float v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    float v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    float v_204;
    uint v_205;
    uint v_206;
    float v_207;
    uint v_208;
    float v_209;
    uint v_210;
    float v_211;
    uint v_212;
    float v_213;
    float v_214;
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
    uint v_246;
    uint v_247;
    array<float, 16> v_248;
    float ApplyUnary_ret;
    uint i_1;
    bool v_249;
    float ApplyUnary_ret_1;
    uint j;
    bool v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    bool v_260;
    uint v_261;
    bool v_262;
    bool sc_6;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    float v_267;
    uint v_268;
    uint v_269;
    float v_270;
    float v_271;
    float v_272;
    bool v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    float v_277;
    float v_278;
    float v_279;
    float v_280;
    uint v_281;
    bool v_282;
    uint v_283;
    uint v_284;
    bool v_285;
    uint cond_2;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    float v_290;
    float v_291;
    float v_292;
    uint v_293;
    bool v_294;
    float v_295;
    float v_296;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_297;
    uint v_298;
    float v_299;
    uint v_300;
    uint v_301;
    float v_302;
    float v_303;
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
    bool v_314;
    float v_315;
    float cond_3;
    uint v_316;
    uint v_317;
    bool v_318;
    uint v_319;
    bool v_320;
    bool sc_7;
    float cond_4;
    float v_321;
    bool v_322;
    bool v_323;
    float cond_5;
    float ErfF_ret;
    float v_324;
    float t;
    float s;
    uint n;
    bool v_325;
    float s_1;
    float v_326;
    float v_327;
    uint v_328;
    uint v_329;
    float v_330;
    float v_331;
    float v_332;
    float v_333;
    bool v_334;
    uint v_335;
    float v_336;
    float v_337;
    float v_338;
    float v_339;
    bool v_340;
    float v_341;
    float cond_6;
    float v_342;
    float v_343;
    float v_344;
    float v_345;
    uint v_346;
    uint v_347;
    bool v_348;
    uint v_349;
    bool v_350;
    bool sc_8;
    float cond_7;
    float v_351;
    float v_352;
    float v_353;
    bool v_354;
    bool v_355;
    float cond_8;
    float ErfF_ret_1;
    float v_356;
    float t_1;
    float s_2;
    uint n_1;
    bool v_357;
    float s_3;
    float v_358;
    float v_359;
    uint v_360;
    uint v_361;
    float v_362;
    float v_363;
    float v_364;
    float v_365;
    bool v_366;
    uint v_367;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    bool v_372;
    float v_373;
    float cond_9;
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
    float v_388;
    bool v_389;
    float v_390;
    float cond_10;
    uint v_391;
    uint v_392;
    bool v_393;
    uint v_394;
    bool v_395;
    bool sc_9;
    float cond_11;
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
    float v_413;
    bool v_414;
    float cond_12;
    float v_415;
    float ApplyUnary_ret_3;
    float ApplyUnary_ret_4;
    float v_416;
    uint v_417;
    uint v_418;
    uint v_419;
    float ApplyUnary_ret_5;
    uint v_420;
    uint v_421;
    v = GemmTile_gid;
    v_1 = GemmTile_tid;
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
    v_14 = v_1.x;
    v_15 = v_14 % 16u;
    v_16 = v_14 / 16u;
    v_17 = gp.flags;
    v_18 = v_17 & 1u;
    v_19 = v_18 != 0u;
    v_20 = v_17 & 2u;
    v_21 = v_20 != 0u;
    v_22 = gp.oa;
    v_23 = gp.sa;
    v_24 = v_10 * v_23;
    v_25 = v_22 + v_24;
    v_26 = gp.ob;
    v_27 = gp.sb;
    v_28 = v_10 * v_27;
    v_29 = v_26 + v_28;
    v_30 = gp.oc;
    v_31 = gp.sc;
    v_32 = v_10 * v_31;
    v_33 = v_30 + v_32;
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
        v_34 = gp.k;
        v_35 = k0 < v_34;
        if (!(v_35)) {
            break;
        }
        i = 0u;
        while (true) {
            v_36 = i < 4u;
            if (!(v_36)) {
                break;
            }
            v_37 = i * 256u;
            v_38 = v_14 + v_37;
            v_39 = v_38 / 16u;
            v_40 = v_38 % 16u;
            v_41 = v_12 * 64u;
            v_42 = v_41 + v_39;
            v_43 = k0 + v_40;
            v_44 = gp.m;
            v_45 = v_42 < v_44;
            if (v_45) {
                v_46 = v_43 < v_34;
                sc = v_46;
            } else {
                sc = v_45;
            }
            if (sc) {
                v_47 = gp.ty;
                if (v_19) {
                    v_48 = gp.lda;
                    v_49 = v_43 * v_48;
                    v_50 = v_49 + v_42;
                    cond = v_50;
                } else {
                    v_51 = gp.lda;
                    v_52 = v_42 * v_51;
                    v_53 = v_52 + v_43;
                    cond = v_53;
                }
                v_54 = v_25 + cond;
                while (true) {
                    v_55 = v_47 == 1u;
                    if (v_55) {
                        sc_1 = v_55;
                    } else {
                        v_56 = v_47 == 2u;
                        sc_1 = v_56;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_57 = v_47 == 6u;
                    if (v_57) {
                        sc_2 = v_57;
                    } else {
                        v_58 = v_47 == 7u;
                        sc_2 = v_58;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_59 = v_47 == 5u;
                    if (v_59) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_60 = TSize_ret == 4u;
                    if (v_60) {
                        v_61 = v_54 * 4u;
                        v_62 = v_61 >> 2u;
                        v_63 = GA.data[v_62];
                        LoadBits_ret = v_63;
                        break;
                    }
                    v_64 = TSize_ret == 2u;
                    if (v_64) {
                        v_65 = v_54 >> 1u;
                        v_66 = v_65 * 4u;
                        v_67 = v_66 >> 2u;
                        v_68 = GA.data[v_67];
                        v_69 = v_54 & 1u;
                        v_70 = v_69 * 16u;
                        v_71 = v_70 & 31u;
                        v_72 = v_68 >> ((v_71 & 31u));
                        v_73 = v_72 & 65535u;
                        LoadBits_ret = v_73;
                        break;
                    }
                    v_74 = v_54 >> 2u;
                    v_75 = v_74 * 4u;
                    v_76 = v_75 >> 2u;
                    v_77 = GA.data[v_76];
                    v_78 = v_54 & 3u;
                    v_79 = v_78 * 8u;
                    v_80 = v_79 & 31u;
                    v_81 = v_77 >> ((v_80 & 31u));
                    v_82 = v_81 & 255u;
                    LoadBits_ret = v_82;
                    break;
                }
                while (true) {
                    if (v_55) {
                        while (true) {
                            v_83 = LoadBits_ret & 32768u;
                            v_84 = v_83 << 16u;
                            v_85 = LoadBits_ret >> 10u;
                            v_86 = v_85 & 31u;
                            v_87 = LoadBits_ret & 1023u;
                            v_88 = v_86 == 31u;
                            if (v_88) {
                                v_89 = v_84 | 2139095040u;
                                v_90 = v_87 << 13u;
                                v_91 = v_89 | v_90;
                                v_92 = as_type<float>(v_91);
                                HalfToFloat_ret = v_92;
                                break;
                            }
                            v_93 = v_86 == 0u;
                            if (v_93) {
                                v_94 = v_87 == 0u;
                                if (v_94) {
                                    v_95 = as_type<float>(v_84);
                                    HalfToFloat_ret = v_95;
                                    break;
                                }
                                v_96 = float(v_87);
                                v_97 = v_96 * (5.9604645e-08f);
                                v_98 = as_type<uint>(v_97);
                                v_99 = v_98 | v_84;
                                v_100 = as_type<float>(v_99);
                                HalfToFloat_ret = v_100;
                                break;
                            }
                            v_101 = v_86 + 112u;
                            v_102 = v_101 << 23u;
                            v_103 = v_84 | v_102;
                            v_104 = v_87 << 13u;
                            v_105 = v_103 | v_104;
                            v_106 = as_type<float>(v_105);
                            HalfToFloat_ret = v_106;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_107 = v_47 == 2u;
                    if (v_107) {
                        v_108 = LoadBits_ret << 16u;
                        v_109 = as_type<float>(v_108);
                        BitsToFloat_ret = v_109;
                        break;
                    }
                    v_110 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_110;
                    break;
                }
                v_111 = BitsToFloat_ret;
            } else {
                v_111 = 0.0f;
            }
            v_112 = v_39 * 16u;
            v_113 = v_112 + v_40;
            As[v_113] = v_111;
            v_114 = v_38 / 64u;
            v_115 = v_38 % 64u;
            v_116 = k0 + v_114;
            v_117 = v_13 * 64u;
            v_118 = v_117 + v_115;
            v_119 = v_116 < v_34;
            if (v_119) {
                v_120 = gp.n;
                v_121 = v_118 < v_120;
                sc_3 = v_121;
            } else {
                sc_3 = v_119;
            }
            if (sc_3) {
                v_122 = gp.ty;
                if (v_21) {
                    v_123 = gp.ldb;
                    v_124 = v_118 * v_123;
                    v_125 = v_124 + v_116;
                    cond_1 = v_125;
                } else {
                    v_126 = gp.ldb;
                    v_127 = v_116 * v_126;
                    v_128 = v_127 + v_118;
                    cond_1 = v_128;
                }
                v_129 = v_29 + cond_1;
                while (true) {
                    v_130 = v_122 == 1u;
                    if (v_130) {
                        sc_4 = v_130;
                    } else {
                        v_131 = v_122 == 2u;
                        sc_4 = v_131;
                    }
                    if (sc_4) {
                        TSize_ret_1 = 2u;
                        break;
                    }
                    v_132 = v_122 == 6u;
                    if (v_132) {
                        sc_5 = v_132;
                    } else {
                        v_133 = v_122 == 7u;
                        sc_5 = v_133;
                    }
                    if (sc_5) {
                        TSize_ret_1 = 1u;
                        break;
                    }
                    v_134 = v_122 == 5u;
                    if (v_134) {
                        TSize_ret_1 = 8u;
                        break;
                    }
                    TSize_ret_1 = 4u;
                    break;
                }
                while (true) {
                    v_135 = TSize_ret_1 == 4u;
                    if (v_135) {
                        v_136 = v_129 * 4u;
                        v_137 = v_136 >> 2u;
                        v_138 = GB.data[v_137];
                        LoadBits_ret_1 = v_138;
                        break;
                    }
                    v_139 = TSize_ret_1 == 2u;
                    if (v_139) {
                        v_140 = v_129 >> 1u;
                        v_141 = v_140 * 4u;
                        v_142 = v_141 >> 2u;
                        v_143 = GB.data[v_142];
                        v_144 = v_129 & 1u;
                        v_145 = v_144 * 16u;
                        v_146 = v_145 & 31u;
                        v_147 = v_143 >> ((v_146 & 31u));
                        v_148 = v_147 & 65535u;
                        LoadBits_ret_1 = v_148;
                        break;
                    }
                    v_149 = v_129 >> 2u;
                    v_150 = v_149 * 4u;
                    v_151 = v_150 >> 2u;
                    v_152 = GB.data[v_151];
                    v_153 = v_129 & 3u;
                    v_154 = v_153 * 8u;
                    v_155 = v_154 & 31u;
                    v_156 = v_152 >> ((v_155 & 31u));
                    v_157 = v_156 & 255u;
                    LoadBits_ret_1 = v_157;
                    break;
                }
                while (true) {
                    if (v_130) {
                        while (true) {
                            v_158 = LoadBits_ret_1 & 32768u;
                            v_159 = v_158 << 16u;
                            v_160 = LoadBits_ret_1 >> 10u;
                            v_161 = v_160 & 31u;
                            v_162 = LoadBits_ret_1 & 1023u;
                            v_163 = v_161 == 31u;
                            if (v_163) {
                                v_164 = v_159 | 2139095040u;
                                v_165 = v_162 << 13u;
                                v_166 = v_164 | v_165;
                                v_167 = as_type<float>(v_166);
                                HalfToFloat_ret_1 = v_167;
                                break;
                            }
                            v_168 = v_161 == 0u;
                            if (v_168) {
                                v_169 = v_162 == 0u;
                                if (v_169) {
                                    v_170 = as_type<float>(v_159);
                                    HalfToFloat_ret_1 = v_170;
                                    break;
                                }
                                v_171 = float(v_162);
                                v_172 = v_171 * (5.9604645e-08f);
                                v_173 = as_type<uint>(v_172);
                                v_174 = v_173 | v_159;
                                v_175 = as_type<float>(v_174);
                                HalfToFloat_ret_1 = v_175;
                                break;
                            }
                            v_176 = v_161 + 112u;
                            v_177 = v_176 << 23u;
                            v_178 = v_159 | v_177;
                            v_179 = v_162 << 13u;
                            v_180 = v_178 | v_179;
                            v_181 = as_type<float>(v_180);
                            HalfToFloat_ret_1 = v_181;
                            break;
                        }
                        BitsToFloat_ret_1 = HalfToFloat_ret_1;
                        break;
                    }
                    v_182 = v_122 == 2u;
                    if (v_182) {
                        v_183 = LoadBits_ret_1 << 16u;
                        v_184 = as_type<float>(v_183);
                        BitsToFloat_ret_1 = v_184;
                        break;
                    }
                    v_185 = as_type<float>(LoadBits_ret_1);
                    BitsToFloat_ret_1 = v_185;
                    break;
                }
                w = BitsToFloat_ret_1;
            } else {
                w = 0.0f;
            }
            v_186 = v_114 * 64u;
            v_187 = v_186 + v_115;
            Bs[v_187] = w;
            v_188 = i + 1u;
            i = v_188;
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
            v_189 = kk < 16u;
            if (!(v_189)) {
                break;
            }
            v_190 = v_16 * 16u;
            v_191 = v_190 + kk;
            v_192 = As[v_191];
            v_193 = v_16 + 16u;
            v_194 = v_193 * 16u;
            v_195 = v_194 + kk;
            v_196 = As[v_195];
            v_197 = v_16 + 32u;
            v_198 = v_197 * 16u;
            v_199 = v_198 + kk;
            v_200 = As[v_199];
            v_201 = v_16 + 48u;
            v_202 = v_201 * 16u;
            v_203 = v_202 + kk;
            v_204 = As[v_203];
            v_205 = kk * 64u;
            v_206 = v_205 + v_15;
            v_207 = Bs[v_206];
            v_208 = v_206 + 16u;
            v_209 = Bs[v_208];
            v_210 = v_206 + 32u;
            v_211 = Bs[v_210];
            v_212 = v_206 + 48u;
            v_213 = Bs[v_212];
            v_214 = v_192 * v_207;
            v_215 = acc0_1 + v_214;
            v_216 = v_192 * v_209;
            v_217 = acc1_1 + v_216;
            v_218 = v_192 * v_211;
            v_219 = acc2_1 + v_218;
            v_220 = v_192 * v_213;
            v_221 = acc3_1 + v_220;
            v_222 = v_196 * v_207;
            v_223 = acc4_1 + v_222;
            v_224 = v_196 * v_209;
            v_225 = acc5_1 + v_224;
            v_226 = v_196 * v_211;
            v_227 = acc6_1 + v_226;
            v_228 = v_196 * v_213;
            v_229 = acc7_1 + v_228;
            v_230 = v_200 * v_207;
            v_231 = acc8_1 + v_230;
            v_232 = v_200 * v_209;
            v_233 = acc9_1 + v_232;
            v_234 = v_200 * v_211;
            v_235 = acc10_1 + v_234;
            v_236 = v_200 * v_213;
            v_237 = acc11_1 + v_236;
            v_238 = v_204 * v_207;
            v_239 = acc12_1 + v_238;
            v_240 = v_204 * v_209;
            v_241 = acc13_1 + v_240;
            v_242 = v_204 * v_211;
            v_243 = acc14_1 + v_242;
            v_244 = v_204 * v_213;
            v_245 = acc15_1 + v_244;
            v_246 = kk + 1u;
            acc0_1 = v_215;
            acc1_1 = v_217;
            acc2_1 = v_219;
            acc3_1 = v_221;
            acc4_1 = v_223;
            acc5_1 = v_225;
            acc6_1 = v_227;
            acc7_1 = v_229;
            acc8_1 = v_231;
            acc9_1 = v_233;
            acc10_1 = v_235;
            acc11_1 = v_237;
            acc12_1 = v_239;
            acc13_1 = v_241;
            acc14_1 = v_243;
            acc15_1 = v_245;
            kk = v_246;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_247 = k0 + 16u;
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
        k0 = v_247;
    }
    v_248 = array<float, 16>{acc0, acc1, acc2, acc3, acc4, acc5, acc6, acc7, acc8, acc9, acc10, acc11, acc12, acc13, acc14, acc15};
    acc = v_248;
    ApplyUnary_ret = 0.0f;
    i_1 = 0u;
    while (true) {
        v_249 = i_1 < 4u;
        if (!(v_249)) {
            break;
        }
        ApplyUnary_ret_1 = ApplyUnary_ret;
        j = 0u;
        while (true) {
            v_250 = j < 4u;
            if (!(v_250)) {
                break;
            }
            v_251 = v_12 * 64u;
            v_252 = v_251 + v_16;
            v_253 = 16u * i_1;
            v_254 = v_252 + v_253;
            v_255 = v_13 * 64u;
            v_256 = v_255 + v_15;
            v_257 = 16u * j;
            v_258 = v_256 + v_257;
            v_259 = gp.m;
            v_260 = v_254 < v_259;
            if (v_260) {
                v_261 = gp.n;
                v_262 = v_258 < v_261;
                sc_6 = v_262;
            } else {
                sc_6 = v_260;
            }
            if (sc_6) {
                v_263 = gp.ldc;
                v_264 = v_254 * v_263;
                v_265 = v_33 + v_264;
                v_266 = v_265 + v_258;
                v_267 = gp.alpha;
                v_268 = i_1 * 4u;
                v_269 = v_268 + j;
                v_270 = acc[v_269];
                v_271 = v_267 * v_270;
                v_272 = gp.beta;
                v_273 = v_272 != 0.0f;
                if (v_273) {
                    v_274 = v_266 * 4u;
                    v_275 = v_274 >> 2u;
                    v_276 = GC.data[v_275];
                    v_277 = as_type<float>(v_276);
                    v_278 = v_272 * v_277;
                    v_279 = v_271 + v_278;
                    v_280 = v_279;
                } else {
                    v_280 = v_271;
                }
                v_281 = gp.hasBias;
                v_282 = v_281 != 0u;
                if (v_282) {
                    v_283 = gp.biasOff;
                    v_284 = gp.biasRow;
                    v_285 = v_284 != 0u;
                    if (v_285) {
                        cond_2 = v_254;
                    } else {
                        cond_2 = v_258;
                    }
                    v_286 = v_283 + cond_2;
                    v_287 = v_286 * 4u;
                    v_288 = v_287 >> 2u;
                    v_289 = GBias.data[v_288];
                    v_290 = as_type<float>(v_289);
                    v_291 = v_280 + v_290;
                    v_292 = v_291;
                } else {
                    v_292 = v_280;
                }
                v_293 = gp.act;
                v_294 = v_293 != 255u;
                if (v_294) {
                    v_295 = gp.p0;
                    v_296 = gp.p1;
                    while (true) {
                        switch (v_293) {
                        default:
                        {
                            ApplyUnary_ret_2 = ApplyUnary_ret_1;
                            ApplyUnary_returned = false;
                            break;
                        }
                        case 1u:
                        {
                            v_297 = as_type<uint>(v_292);
                            v_298 = v_297 ^ 2147483648u;
                            v_299 = as_type<float>(v_298);
                            ApplyUnary_ret_2 = v_299;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 2u:
                        {
                            v_300 = as_type<uint>(v_292);
                            v_301 = v_300 & 2147483647u;
                            v_302 = as_type<float>(v_301);
                            ApplyUnary_ret_2 = v_302;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 3u:
                        {
                            v_303 = sqrt(v_292);
                            ApplyUnary_ret_2 = v_303;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 4u:
                        {
                            v_304 = 1.0f / v_292;
                            ApplyUnary_ret_2 = v_304;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 5u:
                        {
                            v_305 = exp(v_292);
                            ApplyUnary_ret_2 = v_305;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 6u:
                        {
                            v_306 = log(v_292);
                            ApplyUnary_ret_2 = v_306;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 7u:
                        {
                            v_307 = abs(v_292);
                            v_308 = min(v_307, 20.0f);
                            v_309 = ((-2.0f)) * v_308;
                            v_310 = exp(v_309);
                            v_311 = 1.0f - v_310;
                            v_312 = 1.0f + v_310;
                            v_313 = v_311 / v_312;
                            v_314 = v_292 < 0.0f;
                            if (v_314) {
                                v_315 = -v_313;
                                cond_3 = v_315;
                            } else {
                                v_316 = as_type<uint>(v_292);
                                v_317 = v_316 & 2139095040u;
                                v_318 = v_317 == 2139095040u;
                                if (v_318) {
                                    v_319 = v_316 & 8388607u;
                                    v_320 = v_319 != 0u;
                                    sc_7 = v_320;
                                } else {
                                    sc_7 = v_318;
                                }
                                if (sc_7) {
                                    cond_4 = v_292;
                                } else {
                                    cond_4 = v_313;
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
                                v_321 = abs(v_292);
                                v_322 = v_321 >= 3.9f;
                                if (v_322) {
                                    v_323 = v_292 < 0.0f;
                                    if (v_323) {
                                        cond_5 = (-1.0f);
                                    } else {
                                        cond_5 = 1.0f;
                                    }
                                    ErfF_ret = cond_5;
                                    break;
                                }
                                v_324 = v_321 * v_321;
                                t = v_321;
                                s = v_321;
                                n = 0u;
                                while (true) {
                                    v_325 = n < 80u;
                                    if (!(v_325)) {
                                        s_1 = s;
                                        break;
                                    }
                                    v_326 = 2.0f * v_324;
                                    v_327 = t * v_326;
                                    v_328 = 2u * n;
                                    v_329 = v_328 + 3u;
                                    v_330 = float(v_329);
                                    v_331 = v_327 / v_330;
                                    v_332 = s + v_331;
                                    v_333 = v_332 * (1e-08f);
                                    v_334 = v_331 < v_333;
                                    if (v_334) {
                                        s_1 = v_332;
                                        break;
                                    }
                                    v_335 = n + 1u;
                                    t = v_331;
                                    s = v_332;
                                    n = v_335;
                                }
                                v_336 = -v_324;
                                v_337 = exp(v_336);
                                v_338 = 1.1283792f * v_337;
                                v_339 = v_338 * s_1;
                                v_340 = v_292 < 0.0f;
                                if (v_340) {
                                    v_341 = -v_339;
                                    cond_6 = v_341;
                                } else {
                                    cond_6 = v_339;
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
                            v_342 = -v_292;
                            v_343 = exp(v_342);
                            v_344 = 1.0f + v_343;
                            v_345 = 1.0f / v_344;
                            ApplyUnary_ret_2 = v_345;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 10u:
                        {
                            v_346 = as_type<uint>(v_292);
                            v_347 = v_346 & 2139095040u;
                            v_348 = v_347 == 2139095040u;
                            if (v_348) {
                                v_349 = v_346 & 8388607u;
                                v_350 = v_349 != 0u;
                                sc_8 = v_350;
                            } else {
                                sc_8 = v_348;
                            }
                            if (sc_8) {
                                cond_7 = v_292;
                            } else {
                                v_351 = max(v_292, 0.0f);
                                cond_7 = v_351;
                            }
                            ApplyUnary_ret_2 = cond_7;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 11u:
                        {
                            v_352 = v_292 * 0.70710677f;
                            while (true) {
                                v_353 = abs(v_352);
                                v_354 = v_353 >= 3.9f;
                                if (v_354) {
                                    v_355 = v_352 < 0.0f;
                                    if (v_355) {
                                        cond_8 = (-1.0f);
                                    } else {
                                        cond_8 = 1.0f;
                                    }
                                    ErfF_ret_1 = cond_8;
                                    break;
                                }
                                v_356 = v_353 * v_353;
                                t_1 = v_353;
                                s_2 = v_353;
                                n_1 = 0u;
                                while (true) {
                                    v_357 = n_1 < 80u;
                                    if (!(v_357)) {
                                        s_3 = s_2;
                                        break;
                                    }
                                    v_358 = 2.0f * v_356;
                                    v_359 = t_1 * v_358;
                                    v_360 = 2u * n_1;
                                    v_361 = v_360 + 3u;
                                    v_362 = float(v_361);
                                    v_363 = v_359 / v_362;
                                    v_364 = s_2 + v_363;
                                    v_365 = v_364 * (1e-08f);
                                    v_366 = v_363 < v_365;
                                    if (v_366) {
                                        s_3 = v_364;
                                        break;
                                    }
                                    v_367 = n_1 + 1u;
                                    t_1 = v_363;
                                    s_2 = v_364;
                                    n_1 = v_367;
                                }
                                v_368 = -v_356;
                                v_369 = exp(v_368);
                                v_370 = 1.1283792f * v_369;
                                v_371 = v_370 * s_3;
                                v_372 = v_352 < 0.0f;
                                if (v_372) {
                                    v_373 = -v_371;
                                    cond_9 = v_373;
                                } else {
                                    cond_9 = v_371;
                                }
                                ErfF_ret_1 = cond_9;
                                break;
                            }
                            v_374 = 1.0f + ErfF_ret_1;
                            v_375 = v_292 * 0.5f;
                            v_376 = v_375 * v_374;
                            ApplyUnary_ret_2 = v_376;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 12u:
                        {
                            v_377 = v_292 * v_292;
                            v_378 = v_377 * v_292;
                            v_379 = 0.044715f * v_378;
                            v_380 = v_292 + v_379;
                            v_381 = 0.7978846f * v_380;
                            v_382 = abs(v_381);
                            v_383 = min(v_382, 20.0f);
                            v_384 = ((-2.0f)) * v_383;
                            v_385 = exp(v_384);
                            v_386 = 1.0f - v_385;
                            v_387 = 1.0f + v_385;
                            v_388 = v_386 / v_387;
                            v_389 = v_381 < 0.0f;
                            if (v_389) {
                                v_390 = -v_388;
                                cond_10 = v_390;
                            } else {
                                v_391 = as_type<uint>(v_381);
                                v_392 = v_391 & 2139095040u;
                                v_393 = v_392 == 2139095040u;
                                if (v_393) {
                                    v_394 = v_391 & 8388607u;
                                    v_395 = v_394 != 0u;
                                    sc_9 = v_395;
                                } else {
                                    sc_9 = v_393;
                                }
                                if (sc_9) {
                                    cond_11 = v_381;
                                } else {
                                    cond_11 = v_388;
                                }
                                cond_10 = cond_11;
                            }
                            v_396 = 1.0f + cond_10;
                            v_397 = 0.5f * v_292;
                            v_398 = v_397 * v_396;
                            ApplyUnary_ret_2 = v_398;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 13u:
                        {
                            v_399 = -v_292;
                            v_400 = exp(v_399);
                            v_401 = 1.0f + v_400;
                            v_402 = v_292 / v_401;
                            ApplyUnary_ret_2 = v_402;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 14u:
                        {
                            v_403 = v_295 * v_292;
                            v_404 = v_403 + v_296;
                            v_405 = min(1.0f, v_404);
                            v_406 = max(0.0f, v_405);
                            ApplyUnary_ret_2 = v_406;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 15u:
                        {
                            v_407 = precise::divide(v_292, 6.0f);
                            v_408 = v_407 + 0.5f;
                            v_409 = min(1.0f, v_408);
                            v_410 = max(0.0f, v_409);
                            v_411 = v_292 * v_410;
                            ApplyUnary_ret_2 = v_411;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 16u:
                        {
                            v_412 = max(v_292, v_295);
                            v_413 = min(v_412, v_296);
                            ApplyUnary_ret_2 = v_413;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 17u:
                        {
                            v_414 = v_292 >= 0.0f;
                            if (v_414) {
                                cond_12 = v_292;
                            } else {
                                v_415 = v_295 * v_292;
                                cond_12 = v_415;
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
                        ApplyUnary_ret_3 = v_292;
                        break;
                    }
                    ApplyUnary_ret_4 = ApplyUnary_ret_3;
                    v_416 = ApplyUnary_ret_3;
                } else {
                    ApplyUnary_ret_4 = ApplyUnary_ret_1;
                    v_416 = v_292;
                }
                v_417 = v_266 * 4u;
                v_418 = v_417 >> 2u;
                v_419 = as_type<uint>(v_416);
                GC.data[v_418] = v_419;
                ApplyUnary_ret_5 = ApplyUnary_ret_4;
            } else {
                ApplyUnary_ret_5 = ApplyUnary_ret_1;
            }
            v_420 = j + 1u;
            ApplyUnary_ret_1 = ApplyUnary_ret_5;
            j = v_420;
        }
        v_421 = i_1 + 1u;
        ApplyUnary_ret = ApplyUnary_ret_1;
        i_1 = v_421;
    }
    return;
}

