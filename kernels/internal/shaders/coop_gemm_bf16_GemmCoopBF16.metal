// OneShader: Metal Shading Language 3.1 or newer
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
struct CoopMatrix_float_16x16_Acc {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_bfloat_16x16_A {
    simdgroup_matrix<bfloat, 8, 8> t[4];
};
struct CoopMatrix_bfloat_16x16_B {
    simdgroup_matrix<bfloat, 8, 8> t[4];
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

CoopMatrix_float_16x16_Acc coopZero_CoopMatrix_float_16x16_Acc()
{
    CoopMatrix_float_16x16_Acc r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    return r;
}

CoopMatrix_bfloat_16x16_A coopZero_CoopMatrix_bfloat_16x16_A()
{
    CoopMatrix_bfloat_16x16_A r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<bfloat, 8, 8>(bfloat(0.0f));
    return r;
}

CoopMatrix_bfloat_16x16_B coopZero_CoopMatrix_bfloat_16x16_B()
{
    CoopMatrix_bfloat_16x16_B r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<bfloat, 8, 8>(bfloat(0.0f));
    return r;
}

kernel void GemmCoopBF16(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(4)]],
    uint3 GemmCoopBF16_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmCoopBF16_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    threadgroup array<bfloat, 2560> As;
    threadgroup array<bfloat, 2304> Bs;
    threadgroup array<float, 4096> Cs;
    thread uint3 GemmCoopBF16_gid = uint3(GemmCoopBF16_gid_in);
    thread uint3 GemmCoopBF16_tid = uint3(GemmCoopBF16_tid_in);
    CoopMatrix_float_16x16_Acc acc00;
    CoopMatrix_float_16x16_Acc acc01;
    CoopMatrix_float_16x16_Acc acc10;
    CoopMatrix_float_16x16_Acc acc11;
    CoopMatrix_bfloat_16x16_A a0;
    CoopMatrix_bfloat_16x16_A a1;
    CoopMatrix_bfloat_16x16_B b0;
    CoopMatrix_bfloat_16x16_B b1;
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
    bfloat v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    bool v_123;
    uint v_124;
    bool v_125;
    bool sc_3;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint cond_1;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    bool v_134;
    bool sc_4;
    bool v_135;
    uint TSize_ret_1;
    bool v_136;
    bool sc_5;
    bool v_137;
    bool v_138;
    bool v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint LoadBits_ret_1;
    bool v_143;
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
    uint v_166;
    bool v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    float v_171;
    float HalfToFloat_ret_1;
    bool v_172;
    bool v_173;
    float v_174;
    float v_175;
    float v_176;
    uint v_177;
    uint v_178;
    float v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    float v_185;
    float BitsToFloat_ret_1;
    bool v_186;
    uint v_187;
    float v_188;
    float v_189;
    float w;
    bfloat v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint s;
    bool v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    CoopMatrix_bfloat_16x16_A v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    CoopMatrix_bfloat_16x16_A v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    CoopMatrix_bfloat_16x16_B v_207;
    uint v_208;
    CoopMatrix_bfloat_16x16_B v_209;
    CoopMatrix_bfloat_16x16_A v_210;
    CoopMatrix_bfloat_16x16_B v_211;
    CoopMatrix_float_16x16_Acc v_212;
    CoopMatrix_float_16x16_Acc v_213;
    CoopMatrix_bfloat_16x16_A v_214;
    CoopMatrix_bfloat_16x16_B v_215;
    CoopMatrix_float_16x16_Acc v_216;
    CoopMatrix_float_16x16_Acc v_217;
    CoopMatrix_bfloat_16x16_A v_218;
    CoopMatrix_bfloat_16x16_B v_219;
    CoopMatrix_float_16x16_Acc v_220;
    CoopMatrix_float_16x16_Acc v_221;
    CoopMatrix_bfloat_16x16_A v_222;
    CoopMatrix_bfloat_16x16_B v_223;
    CoopMatrix_float_16x16_Acc v_224;
    CoopMatrix_float_16x16_Acc v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    CoopMatrix_float_16x16_Acc v_229;
    uint v_230;
    CoopMatrix_float_16x16_Acc v_231;
    uint v_232;
    CoopMatrix_float_16x16_Acc v_233;
    uint v_234;
    CoopMatrix_float_16x16_Acc v_235;
    float ApplyUnary_ret;
    uint i_1;
    bool v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    bool v_246;
    uint v_247;
    bool v_248;
    bool sc_6;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    float v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    float v_264;
    float v_265;
    float v_266;
    bool v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    float v_271;
    float v_272;
    float v_273;
    float v_274;
    uint v_275;
    bool v_276;
    uint v_277;
    uint v_278;
    bool v_279;
    uint cond_2;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    float v_284;
    float v_285;
    float v_286;
    uint v_287;
    bool v_288;
    float v_289;
    float v_290;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_291;
    uint v_292;
    float v_293;
    uint v_294;
    uint v_295;
    float v_296;
    float v_297;
    float v_298;
    float v_299;
    float v_300;
    float v_301;
    float v_302;
    float v_303;
    float v_304;
    float v_305;
    float v_306;
    float v_307;
    bool v_308;
    float v_309;
    float cond_3;
    uint v_310;
    uint v_311;
    bool v_312;
    uint v_313;
    bool v_314;
    bool sc_7;
    float cond_4;
    float v_315;
    bool v_316;
    bool v_317;
    float cond_5;
    float ErfF_ret;
    float v_318;
    float t;
    float s_1;
    uint n;
    bool v_319;
    float s_2;
    float v_320;
    float v_321;
    uint v_322;
    uint v_323;
    float v_324;
    float v_325;
    float v_326;
    float v_327;
    bool v_328;
    uint v_329;
    float v_330;
    float v_331;
    float v_332;
    float v_333;
    bool v_334;
    float v_335;
    float cond_6;
    float v_336;
    float v_337;
    float v_338;
    float v_339;
    uint v_340;
    uint v_341;
    bool v_342;
    uint v_343;
    bool v_344;
    bool sc_8;
    float cond_7;
    float v_345;
    float v_346;
    float v_347;
    bool v_348;
    bool v_349;
    float cond_8;
    float ErfF_ret_1;
    float v_350;
    float t_1;
    float s_3;
    uint n_1;
    bool v_351;
    float s_4;
    float v_352;
    float v_353;
    uint v_354;
    uint v_355;
    float v_356;
    float v_357;
    float v_358;
    float v_359;
    bool v_360;
    uint v_361;
    float v_362;
    float v_363;
    float v_364;
    float v_365;
    bool v_366;
    float v_367;
    float cond_9;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    float v_372;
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
    bool v_383;
    float v_384;
    float cond_10;
    uint v_385;
    uint v_386;
    bool v_387;
    uint v_388;
    bool v_389;
    bool sc_9;
    float cond_11;
    float v_390;
    float v_391;
    float v_392;
    float v_393;
    float v_394;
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
    bool v_408;
    float cond_12;
    float v_409;
    float ApplyUnary_ret_2;
    float ApplyUnary_ret_3;
    float v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    float ApplyUnary_ret_4;
    uint v_414;
    v = GemmCoopBF16_gid;
    v_1 = GemmCoopBF16_tid;
    v_2 = v_1.x;
    while (true) {
        v_3 = v.y;
        v_4 = gp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v.x;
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
        v_17 = v_2 / 32u;
        v_18 = v_17 / 2u;
        v_19 = v_17 % 2u;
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
        acc00 = coopZero_CoopMatrix_float_16x16_Acc();
        acc01 = coopZero_CoopMatrix_float_16x16_Acc();
        acc10 = coopZero_CoopMatrix_float_16x16_Acc();
        acc11 = coopZero_CoopMatrix_float_16x16_Acc();
        k0 = 0u;
        while (true) {
            v_37 = gp.k;
            v_38 = k0 < v_37;
            if (!(v_38)) {
                break;
            }
            i = 0u;
            while (true) {
                v_39 = i < 16u;
                if (!(v_39)) {
                    break;
                }
                v_40 = i * 128u;
                v_41 = v_2 + v_40;
                v_42 = v_41 / 32u;
                v_43 = v_41 % 32u;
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
                v_115 = bfloat(v_114);
                v_116 = v_42 * 40u;
                v_117 = v_116 + v_43;
                As[v_117] = v_115;
                v_118 = v_41 / 64u;
                v_119 = v_41 % 64u;
                v_120 = k0 + v_118;
                v_121 = v_14 * 64u;
                v_122 = v_121 + v_119;
                v_123 = v_120 < v_37;
                if (v_123) {
                    v_124 = gp.n;
                    v_125 = v_122 < v_124;
                    sc_3 = v_125;
                } else {
                    sc_3 = v_123;
                }
                if (sc_3) {
                    v_126 = gp.ty;
                    if (v_24) {
                        v_127 = gp.ldb;
                        v_128 = v_122 * v_127;
                        v_129 = v_128 + v_120;
                        cond_1 = v_129;
                    } else {
                        v_130 = gp.ldb;
                        v_131 = v_120 * v_130;
                        v_132 = v_131 + v_122;
                        cond_1 = v_132;
                    }
                    v_133 = v_32 + cond_1;
                    while (true) {
                        v_134 = v_126 == 1u;
                        if (v_134) {
                            sc_4 = v_134;
                        } else {
                            v_135 = v_126 == 2u;
                            sc_4 = v_135;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_136 = v_126 == 6u;
                        if (v_136) {
                            sc_5 = v_136;
                        } else {
                            v_137 = v_126 == 7u;
                            sc_5 = v_137;
                        }
                        if (sc_5) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_138 = v_126 == 5u;
                        if (v_138) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    while (true) {
                        v_139 = TSize_ret_1 == 4u;
                        if (v_139) {
                            v_140 = v_133 * 4u;
                            v_141 = v_140 >> 2u;
                            v_142 = GB.data[v_141];
                            LoadBits_ret_1 = v_142;
                            break;
                        }
                        v_143 = TSize_ret_1 == 2u;
                        if (v_143) {
                            v_144 = v_133 >> 1u;
                            v_145 = v_144 * 4u;
                            v_146 = v_145 >> 2u;
                            v_147 = GB.data[v_146];
                            v_148 = v_133 & 1u;
                            v_149 = v_148 * 16u;
                            v_150 = v_149 & 31u;
                            v_151 = v_147 >> ((v_150 & 31u));
                            v_152 = v_151 & 65535u;
                            LoadBits_ret_1 = v_152;
                            break;
                        }
                        v_153 = v_133 >> 2u;
                        v_154 = v_153 * 4u;
                        v_155 = v_154 >> 2u;
                        v_156 = GB.data[v_155];
                        v_157 = v_133 & 3u;
                        v_158 = v_157 * 8u;
                        v_159 = v_158 & 31u;
                        v_160 = v_156 >> ((v_159 & 31u));
                        v_161 = v_160 & 255u;
                        LoadBits_ret_1 = v_161;
                        break;
                    }
                    while (true) {
                        if (v_134) {
                            while (true) {
                                v_162 = LoadBits_ret_1 & 32768u;
                                v_163 = v_162 << 16u;
                                v_164 = LoadBits_ret_1 >> 10u;
                                v_165 = v_164 & 31u;
                                v_166 = LoadBits_ret_1 & 1023u;
                                v_167 = v_165 == 31u;
                                if (v_167) {
                                    v_168 = v_163 | 2139095040u;
                                    v_169 = v_166 << 13u;
                                    v_170 = v_168 | v_169;
                                    v_171 = as_type<float>(v_170);
                                    HalfToFloat_ret_1 = v_171;
                                    break;
                                }
                                v_172 = v_165 == 0u;
                                if (v_172) {
                                    v_173 = v_166 == 0u;
                                    if (v_173) {
                                        v_174 = as_type<float>(v_163);
                                        HalfToFloat_ret_1 = v_174;
                                        break;
                                    }
                                    v_175 = float(v_166);
                                    v_176 = v_175 * (5.9604645e-08f);
                                    v_177 = as_type<uint>(v_176);
                                    v_178 = v_177 | v_163;
                                    v_179 = as_type<float>(v_178);
                                    HalfToFloat_ret_1 = v_179;
                                    break;
                                }
                                v_180 = v_165 + 112u;
                                v_181 = v_180 << 23u;
                                v_182 = v_163 | v_181;
                                v_183 = v_166 << 13u;
                                v_184 = v_182 | v_183;
                                v_185 = as_type<float>(v_184);
                                HalfToFloat_ret_1 = v_185;
                                break;
                            }
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_186 = v_126 == 2u;
                        if (v_186) {
                            v_187 = LoadBits_ret_1 << 16u;
                            v_188 = as_type<float>(v_187);
                            BitsToFloat_ret_1 = v_188;
                            break;
                        }
                        v_189 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret_1 = v_189;
                        break;
                    }
                    w = BitsToFloat_ret_1;
                } else {
                    w = 0.0f;
                }
                v_190 = bfloat(w);
                v_191 = v_118 * 72u;
                v_192 = v_191 + v_119;
                Bs[v_192] = v_190;
                v_193 = i + 1u;
                i = v_193;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s = 0u;
            while (true) {
                v_194 = s < 2u;
                if (!(v_194)) {
                    break;
                }
                a0 = coopZero_CoopMatrix_bfloat_16x16_A();
                a1 = coopZero_CoopMatrix_bfloat_16x16_A();
                b0 = coopZero_CoopMatrix_bfloat_16x16_B();
                b1 = coopZero_CoopMatrix_bfloat_16x16_B();
                v_195 = v_18 * 32u;
                v_196 = v_195 * 40u;
                v_197 = s * 16u;
                v_198 = v_196 + v_197;
                for (uint i1 = 0; i1 < 2; i1++) {
                    for (uint j2 = 0; j2 < 2; j2++) {
                        simdgroup_load(v_199.t[i1 * 2 + j2], &(As[v_198]) + (i1 * 8) * 40u + j2 * 8, ulong(40u));
                    }
                }
                a0 = v_199;
                v_200 = v_195 + 16u;
                v_201 = v_200 * 40u;
                v_202 = v_201 + v_197;
                for (uint i3 = 0; i3 < 2; i3++) {
                    for (uint j4 = 0; j4 < 2; j4++) {
                        simdgroup_load(v_203.t[i3 * 2 + j4], &(As[v_202]) + (i3 * 8) * 40u + j4 * 8, ulong(40u));
                    }
                }
                a1 = v_203;
                v_204 = v_197 * 72u;
                v_205 = v_19 * 32u;
                v_206 = v_204 + v_205;
                for (uint i5 = 0; i5 < 2; i5++) {
                    for (uint j6 = 0; j6 < 2; j6++) {
                        simdgroup_load(v_207.t[i5 * 2 + j6], &(Bs[v_206]) + (i5 * 8) * 72u + j6 * 8, ulong(72u));
                    }
                }
                b0 = v_207;
                v_208 = v_206 + 16u;
                for (uint i7 = 0; i7 < 2; i7++) {
                    for (uint j8 = 0; j8 < 2; j8++) {
                        simdgroup_load(v_209.t[i7 * 2 + j8], &(Bs[v_208]) + (i7 * 8) * 72u + j8 * 8, ulong(72u));
                    }
                }
                b1 = v_209;
                v_210 = a0;
                v_211 = b0;
                v_212 = acc00;
                for (uint i9 = 0; i9 < 2; i9++) {
                    for (uint j10 = 0; j10 < 2; j10++) {
                        auto acc = v_212.t[i9 * 2 + j10];
                        for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_210.t[i9 * 2 + k11], v_211.t[k11 * 2 + j10], acc);
                        v_213.t[i9 * 2 + j10] = acc;
                    }
                }
                acc00 = v_213;
                v_214 = a0;
                v_215 = b1;
                v_216 = acc01;
                for (uint i12 = 0; i12 < 2; i12++) {
                    for (uint j13 = 0; j13 < 2; j13++) {
                        auto acc = v_216.t[i12 * 2 + j13];
                        for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_214.t[i12 * 2 + k14], v_215.t[k14 * 2 + j13], acc);
                        v_217.t[i12 * 2 + j13] = acc;
                    }
                }
                acc01 = v_217;
                v_218 = a1;
                v_219 = b0;
                v_220 = acc10;
                for (uint i15 = 0; i15 < 2; i15++) {
                    for (uint j16 = 0; j16 < 2; j16++) {
                        auto acc = v_220.t[i15 * 2 + j16];
                        for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_218.t[i15 * 2 + k17], v_219.t[k17 * 2 + j16], acc);
                        v_221.t[i15 * 2 + j16] = acc;
                    }
                }
                acc10 = v_221;
                v_222 = a1;
                v_223 = b1;
                v_224 = acc11;
                for (uint i18 = 0; i18 < 2; i18++) {
                    for (uint j19 = 0; j19 < 2; j19++) {
                        auto acc = v_224.t[i18 * 2 + j19];
                        for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_222.t[i18 * 2 + k20], v_223.t[k20 * 2 + j19], acc);
                        v_225.t[i18 * 2 + j19] = acc;
                    }
                }
                acc11 = v_225;
                v_226 = s + 1u;
                s = v_226;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_227 = k0 + 32u;
            k0 = v_227;
        }
        v_228 = v_17 * 1024u;
        v_229 = acc00;
        for (uint i21 = 0; i21 < 2; i21++) {
            for (uint j22 = 0; j22 < 2; j22++) {
                simdgroup_store(v_229.t[i21 * 2 + j22], &(Cs[v_228]) + (i21 * 8) * 32u + j22 * 8, ulong(32u));
            }
        }
        v_230 = v_228 + 16u;
        v_231 = acc01;
        for (uint i23 = 0; i23 < 2; i23++) {
            for (uint j24 = 0; j24 < 2; j24++) {
                simdgroup_store(v_231.t[i23 * 2 + j24], &(Cs[v_230]) + (i23 * 8) * 32u + j24 * 8, ulong(32u));
            }
        }
        v_232 = v_228 + 512u;
        v_233 = acc10;
        for (uint i25 = 0; i25 < 2; i25++) {
            for (uint j26 = 0; j26 < 2; j26++) {
                simdgroup_store(v_233.t[i25 * 2 + j26], &(Cs[v_232]) + (i25 * 8) * 32u + j26 * 8, ulong(32u));
            }
        }
        v_234 = v_232 + 16u;
        v_235 = acc11;
        for (uint i27 = 0; i27 < 2; i27++) {
            for (uint j28 = 0; j28 < 2; j28++) {
                simdgroup_store(v_235.t[i27 * 2 + j28], &(Cs[v_234]) + (i27 * 8) * 32u + j28 * 8, ulong(32u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_236 = i_1 < 32u;
            if (!(v_236)) {
                break;
            }
            v_237 = i_1 * 128u;
            v_238 = v_2 + v_237;
            v_239 = v_238 / 64u;
            v_240 = v_238 % 64u;
            v_241 = v_13 * 64u;
            v_242 = v_241 + v_239;
            v_243 = v_14 * 64u;
            v_244 = v_243 + v_240;
            v_245 = gp.m;
            v_246 = v_242 < v_245;
            if (v_246) {
                v_247 = gp.n;
                v_248 = v_244 < v_247;
                sc_6 = v_248;
            } else {
                sc_6 = v_246;
            }
            if (sc_6) {
                v_249 = v_239 / 32u;
                v_250 = v_249 * 2u;
                v_251 = v_240 / 32u;
                v_252 = v_250 + v_251;
                v_253 = v_252 * 1024u;
                v_254 = v_239 % 32u;
                v_255 = v_254 * 32u;
                v_256 = v_253 + v_255;
                v_257 = v_240 % 32u;
                v_258 = v_256 + v_257;
                v_259 = Cs[v_258];
                v_260 = gp.ldc;
                v_261 = v_242 * v_260;
                v_262 = v_36 + v_261;
                v_263 = v_262 + v_244;
                v_264 = gp.alpha;
                v_265 = v_264 * v_259;
                v_266 = gp.beta;
                v_267 = v_266 != 0.0f;
                if (v_267) {
                    v_268 = v_263 * 4u;
                    v_269 = v_268 >> 2u;
                    v_270 = GC.data[v_269];
                    v_271 = as_type<float>(v_270);
                    v_272 = v_266 * v_271;
                    v_273 = v_265 + v_272;
                    v_274 = v_273;
                } else {
                    v_274 = v_265;
                }
                v_275 = gp.hasBias;
                v_276 = v_275 != 0u;
                if (v_276) {
                    v_277 = gp.biasOff;
                    v_278 = gp.biasRow;
                    v_279 = v_278 != 0u;
                    if (v_279) {
                        cond_2 = v_242;
                    } else {
                        cond_2 = v_244;
                    }
                    v_280 = v_277 + cond_2;
                    v_281 = v_280 * 4u;
                    v_282 = v_281 >> 2u;
                    v_283 = GBias.data[v_282];
                    v_284 = as_type<float>(v_283);
                    v_285 = v_274 + v_284;
                    v_286 = v_285;
                } else {
                    v_286 = v_274;
                }
                v_287 = gp.act;
                v_288 = v_287 != 255u;
                if (v_288) {
                    v_289 = gp.p0;
                    v_290 = gp.p1;
                    while (true) {
                        switch (v_287) {
                        default:
                        {
                            ApplyUnary_ret_1 = ApplyUnary_ret;
                            ApplyUnary_returned = false;
                            break;
                        }
                        case 1u:
                        {
                            v_291 = as_type<uint>(v_286);
                            v_292 = v_291 ^ 2147483648u;
                            v_293 = as_type<float>(v_292);
                            ApplyUnary_ret_1 = v_293;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 2u:
                        {
                            v_294 = as_type<uint>(v_286);
                            v_295 = v_294 & 2147483647u;
                            v_296 = as_type<float>(v_295);
                            ApplyUnary_ret_1 = v_296;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 3u:
                        {
                            v_297 = sqrt(v_286);
                            ApplyUnary_ret_1 = v_297;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 4u:
                        {
                            v_298 = 1.0f / v_286;
                            ApplyUnary_ret_1 = v_298;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 5u:
                        {
                            v_299 = exp(v_286);
                            ApplyUnary_ret_1 = v_299;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 6u:
                        {
                            v_300 = log(v_286);
                            ApplyUnary_ret_1 = v_300;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 7u:
                        {
                            v_301 = abs(v_286);
                            v_302 = min(v_301, 20.0f);
                            v_303 = ((-2.0f)) * v_302;
                            v_304 = exp(v_303);
                            v_305 = 1.0f - v_304;
                            v_306 = 1.0f + v_304;
                            v_307 = v_305 / v_306;
                            v_308 = v_286 < 0.0f;
                            if (v_308) {
                                v_309 = -v_307;
                                cond_3 = v_309;
                            } else {
                                v_310 = as_type<uint>(v_286);
                                v_311 = v_310 & 2139095040u;
                                v_312 = v_311 == 2139095040u;
                                if (v_312) {
                                    v_313 = v_310 & 8388607u;
                                    v_314 = v_313 != 0u;
                                    sc_7 = v_314;
                                } else {
                                    sc_7 = v_312;
                                }
                                if (sc_7) {
                                    cond_4 = v_286;
                                } else {
                                    cond_4 = v_307;
                                }
                                cond_3 = cond_4;
                            }
                            ApplyUnary_ret_1 = cond_3;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 8u:
                        {
                            while (true) {
                                v_315 = abs(v_286);
                                v_316 = v_315 >= 3.9f;
                                if (v_316) {
                                    v_317 = v_286 < 0.0f;
                                    if (v_317) {
                                        cond_5 = (-1.0f);
                                    } else {
                                        cond_5 = 1.0f;
                                    }
                                    ErfF_ret = cond_5;
                                    break;
                                }
                                v_318 = v_315 * v_315;
                                t = v_315;
                                s_1 = v_315;
                                n = 0u;
                                while (true) {
                                    v_319 = n < 80u;
                                    if (!(v_319)) {
                                        s_2 = s_1;
                                        break;
                                    }
                                    v_320 = 2.0f * v_318;
                                    v_321 = t * v_320;
                                    v_322 = 2u * n;
                                    v_323 = v_322 + 3u;
                                    v_324 = float(v_323);
                                    v_325 = v_321 / v_324;
                                    v_326 = s_1 + v_325;
                                    v_327 = v_326 * (1e-08f);
                                    v_328 = v_325 < v_327;
                                    if (v_328) {
                                        s_2 = v_326;
                                        break;
                                    }
                                    v_329 = n + 1u;
                                    t = v_325;
                                    s_1 = v_326;
                                    n = v_329;
                                }
                                v_330 = -v_318;
                                v_331 = exp(v_330);
                                v_332 = 1.1283792f * v_331;
                                v_333 = v_332 * s_2;
                                v_334 = v_286 < 0.0f;
                                if (v_334) {
                                    v_335 = -v_333;
                                    cond_6 = v_335;
                                } else {
                                    cond_6 = v_333;
                                }
                                ErfF_ret = cond_6;
                                break;
                            }
                            ApplyUnary_ret_1 = ErfF_ret;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 9u:
                        {
                            v_336 = -v_286;
                            v_337 = exp(v_336);
                            v_338 = 1.0f + v_337;
                            v_339 = 1.0f / v_338;
                            ApplyUnary_ret_1 = v_339;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 10u:
                        {
                            v_340 = as_type<uint>(v_286);
                            v_341 = v_340 & 2139095040u;
                            v_342 = v_341 == 2139095040u;
                            if (v_342) {
                                v_343 = v_340 & 8388607u;
                                v_344 = v_343 != 0u;
                                sc_8 = v_344;
                            } else {
                                sc_8 = v_342;
                            }
                            if (sc_8) {
                                cond_7 = v_286;
                            } else {
                                v_345 = max(v_286, 0.0f);
                                cond_7 = v_345;
                            }
                            ApplyUnary_ret_1 = cond_7;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 11u:
                        {
                            v_346 = v_286 * 0.70710677f;
                            while (true) {
                                v_347 = abs(v_346);
                                v_348 = v_347 >= 3.9f;
                                if (v_348) {
                                    v_349 = v_346 < 0.0f;
                                    if (v_349) {
                                        cond_8 = (-1.0f);
                                    } else {
                                        cond_8 = 1.0f;
                                    }
                                    ErfF_ret_1 = cond_8;
                                    break;
                                }
                                v_350 = v_347 * v_347;
                                t_1 = v_347;
                                s_3 = v_347;
                                n_1 = 0u;
                                while (true) {
                                    v_351 = n_1 < 80u;
                                    if (!(v_351)) {
                                        s_4 = s_3;
                                        break;
                                    }
                                    v_352 = 2.0f * v_350;
                                    v_353 = t_1 * v_352;
                                    v_354 = 2u * n_1;
                                    v_355 = v_354 + 3u;
                                    v_356 = float(v_355);
                                    v_357 = v_353 / v_356;
                                    v_358 = s_3 + v_357;
                                    v_359 = v_358 * (1e-08f);
                                    v_360 = v_357 < v_359;
                                    if (v_360) {
                                        s_4 = v_358;
                                        break;
                                    }
                                    v_361 = n_1 + 1u;
                                    t_1 = v_357;
                                    s_3 = v_358;
                                    n_1 = v_361;
                                }
                                v_362 = -v_350;
                                v_363 = exp(v_362);
                                v_364 = 1.1283792f * v_363;
                                v_365 = v_364 * s_4;
                                v_366 = v_346 < 0.0f;
                                if (v_366) {
                                    v_367 = -v_365;
                                    cond_9 = v_367;
                                } else {
                                    cond_9 = v_365;
                                }
                                ErfF_ret_1 = cond_9;
                                break;
                            }
                            v_368 = 1.0f + ErfF_ret_1;
                            v_369 = v_286 * 0.5f;
                            v_370 = v_369 * v_368;
                            ApplyUnary_ret_1 = v_370;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 12u:
                        {
                            v_371 = v_286 * v_286;
                            v_372 = v_371 * v_286;
                            v_373 = 0.044715f * v_372;
                            v_374 = v_286 + v_373;
                            v_375 = 0.7978846f * v_374;
                            v_376 = abs(v_375);
                            v_377 = min(v_376, 20.0f);
                            v_378 = ((-2.0f)) * v_377;
                            v_379 = exp(v_378);
                            v_380 = 1.0f - v_379;
                            v_381 = 1.0f + v_379;
                            v_382 = v_380 / v_381;
                            v_383 = v_375 < 0.0f;
                            if (v_383) {
                                v_384 = -v_382;
                                cond_10 = v_384;
                            } else {
                                v_385 = as_type<uint>(v_375);
                                v_386 = v_385 & 2139095040u;
                                v_387 = v_386 == 2139095040u;
                                if (v_387) {
                                    v_388 = v_385 & 8388607u;
                                    v_389 = v_388 != 0u;
                                    sc_9 = v_389;
                                } else {
                                    sc_9 = v_387;
                                }
                                if (sc_9) {
                                    cond_11 = v_375;
                                } else {
                                    cond_11 = v_382;
                                }
                                cond_10 = cond_11;
                            }
                            v_390 = 1.0f + cond_10;
                            v_391 = 0.5f * v_286;
                            v_392 = v_391 * v_390;
                            ApplyUnary_ret_1 = v_392;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 13u:
                        {
                            v_393 = -v_286;
                            v_394 = exp(v_393);
                            v_395 = 1.0f + v_394;
                            v_396 = v_286 / v_395;
                            ApplyUnary_ret_1 = v_396;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 14u:
                        {
                            v_397 = v_289 * v_286;
                            v_398 = v_397 + v_290;
                            v_399 = min(1.0f, v_398);
                            v_400 = max(0.0f, v_399);
                            ApplyUnary_ret_1 = v_400;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 15u:
                        {
                            v_401 = precise::divide(v_286, 6.0f);
                            v_402 = v_401 + 0.5f;
                            v_403 = min(1.0f, v_402);
                            v_404 = max(0.0f, v_403);
                            v_405 = v_286 * v_404;
                            ApplyUnary_ret_1 = v_405;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 16u:
                        {
                            v_406 = max(v_286, v_289);
                            v_407 = min(v_406, v_290);
                            ApplyUnary_ret_1 = v_407;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 17u:
                        {
                            v_408 = v_286 >= 0.0f;
                            if (v_408) {
                                cond_12 = v_286;
                            } else {
                                v_409 = v_289 * v_286;
                                cond_12 = v_409;
                            }
                            ApplyUnary_ret_1 = cond_12;
                            ApplyUnary_returned = true;
                            break;
                        }
                        }
                        if (ApplyUnary_returned) {
                            ApplyUnary_ret_2 = ApplyUnary_ret_1;
                            break;
                        }
                        ApplyUnary_ret_2 = v_286;
                        break;
                    }
                    ApplyUnary_ret_3 = ApplyUnary_ret_2;
                    v_410 = ApplyUnary_ret_2;
                } else {
                    ApplyUnary_ret_3 = ApplyUnary_ret;
                    v_410 = v_286;
                }
                v_411 = v_263 * 4u;
                v_412 = v_411 >> 2u;
                v_413 = as_type<uint>(v_410);
                GC.data[v_412] = v_413;
                ApplyUnary_ret_4 = ApplyUnary_ret_3;
            } else {
                ApplyUnary_ret_4 = ApplyUnary_ret;
            }
            v_414 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_4;
            i_1 = v_414;
        }
        break;
    }
    return;
}

