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
    uint v_37;
    uint v_38;
    uint v_39;
    bool v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    bool v_44;
    uint k0;
    uint v_45;
    bool v_46;
    uint i;
    bool v_47;
    uint v_48;
    uint v_49;
    bool v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    bool v_58;
    bool v_59;
    bool sc;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    bool v_68;
    uint v_69;
    uint cond;
    uint lo;
    uint hi;
    uint v_70;
    float v_71;
    bfloat v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    float v_76;
    bfloat v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    bool v_85;
    uint v_86;
    bool v_87;
    bool sc_1;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    bool v_97;
    uint v_98;
    uint cond_1;
    uint lo_1;
    uint hi_1;
    uint v_99;
    float v_100;
    bfloat v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    float v_105;
    bfloat v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint h;
    bool v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    bool v_121;
    bool v_122;
    bool sc_2;
    uint v_123;
    uint v_124;
    uint cond_2;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint bits;
    uint v_137;
    float v_138;
    bfloat v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    bool v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    bool v_150;
    uint v_151;
    bool v_152;
    bool sc_3;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    bool v_162;
    uint v_163;
    uint cond_3;
    uint lo_2;
    uint hi_2;
    uint v_164;
    float v_165;
    bfloat v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    float v_170;
    bfloat v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    bool v_180;
    bool v_181;
    bool sc_4;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    bool v_190;
    uint v_191;
    uint cond_4;
    uint lo_3;
    uint hi_3;
    uint v_192;
    float v_193;
    bfloat v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    float v_198;
    bfloat v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    uint h_1;
    bool v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    bool v_213;
    uint v_214;
    bool v_215;
    bool sc_5;
    uint v_216;
    uint v_217;
    uint cond_5;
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
    uint bits_1;
    uint v_230;
    float v_231;
    bfloat v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint s;
    bool v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    CoopMatrix_bfloat_16x16_A v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    CoopMatrix_bfloat_16x16_A v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    CoopMatrix_bfloat_16x16_B v_250;
    uint v_251;
    CoopMatrix_bfloat_16x16_B v_252;
    CoopMatrix_bfloat_16x16_A v_253;
    CoopMatrix_bfloat_16x16_B v_254;
    CoopMatrix_float_16x16_Acc v_255;
    CoopMatrix_float_16x16_Acc v_256;
    CoopMatrix_bfloat_16x16_A v_257;
    CoopMatrix_bfloat_16x16_B v_258;
    CoopMatrix_float_16x16_Acc v_259;
    CoopMatrix_float_16x16_Acc v_260;
    CoopMatrix_bfloat_16x16_A v_261;
    CoopMatrix_bfloat_16x16_B v_262;
    CoopMatrix_float_16x16_Acc v_263;
    CoopMatrix_float_16x16_Acc v_264;
    CoopMatrix_bfloat_16x16_A v_265;
    CoopMatrix_bfloat_16x16_B v_266;
    CoopMatrix_float_16x16_Acc v_267;
    CoopMatrix_float_16x16_Acc v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    CoopMatrix_float_16x16_Acc v_272;
    uint v_273;
    CoopMatrix_float_16x16_Acc v_274;
    uint v_275;
    CoopMatrix_float_16x16_Acc v_276;
    uint v_277;
    CoopMatrix_float_16x16_Acc v_278;
    float ApplyUnary_ret;
    uint i_1;
    bool v_279;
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
    uint v_290;
    bool v_291;
    bool sc_6;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    uint v_301;
    float v_302;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    float v_307;
    float v_308;
    float v_309;
    bool v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    float v_314;
    float v_315;
    float v_316;
    float v_317;
    uint v_318;
    bool v_319;
    uint v_320;
    uint v_321;
    bool v_322;
    uint cond_6;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    float v_327;
    float v_328;
    float v_329;
    uint v_330;
    bool v_331;
    float v_332;
    float v_333;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_334;
    uint v_335;
    float v_336;
    uint v_337;
    uint v_338;
    float v_339;
    float v_340;
    float v_341;
    float v_342;
    float v_343;
    float v_344;
    float v_345;
    float v_346;
    float v_347;
    float v_348;
    float v_349;
    float v_350;
    bool v_351;
    float v_352;
    float cond_7;
    uint v_353;
    uint v_354;
    bool v_355;
    uint v_356;
    bool v_357;
    bool sc_7;
    float cond_8;
    float v_358;
    bool v_359;
    bool v_360;
    float cond_9;
    float ErfF_ret;
    float v_361;
    float t;
    float s_1;
    uint n;
    bool v_362;
    float s_2;
    float v_363;
    float v_364;
    uint v_365;
    uint v_366;
    float v_367;
    float v_368;
    float v_369;
    float v_370;
    bool v_371;
    uint v_372;
    float v_373;
    float v_374;
    float v_375;
    float v_376;
    bool v_377;
    float v_378;
    float cond_10;
    float v_379;
    float v_380;
    float v_381;
    float v_382;
    uint v_383;
    uint v_384;
    bool v_385;
    uint v_386;
    bool v_387;
    bool sc_8;
    float cond_11;
    float v_388;
    float v_389;
    float v_390;
    bool v_391;
    bool v_392;
    float cond_12;
    float ErfF_ret_1;
    float v_393;
    float t_1;
    float s_3;
    uint n_1;
    bool v_394;
    float s_4;
    float v_395;
    float v_396;
    uint v_397;
    uint v_398;
    float v_399;
    float v_400;
    float v_401;
    float v_402;
    bool v_403;
    uint v_404;
    float v_405;
    float v_406;
    float v_407;
    float v_408;
    bool v_409;
    float v_410;
    float cond_13;
    float v_411;
    float v_412;
    float v_413;
    float v_414;
    float v_415;
    float v_416;
    float v_417;
    float v_418;
    float v_419;
    float v_420;
    float v_421;
    float v_422;
    float v_423;
    float v_424;
    float v_425;
    bool v_426;
    float v_427;
    float cond_14;
    uint v_428;
    uint v_429;
    bool v_430;
    uint v_431;
    bool v_432;
    bool sc_9;
    float cond_15;
    float v_433;
    float v_434;
    float v_435;
    float v_436;
    float v_437;
    float v_438;
    float v_439;
    float v_440;
    float v_441;
    float v_442;
    float v_443;
    float v_444;
    float v_445;
    float v_446;
    float v_447;
    float v_448;
    float v_449;
    float v_450;
    bool v_451;
    float cond_16;
    float v_452;
    float ApplyUnary_ret_2;
    float ApplyUnary_ret_3;
    float v_453;
    uint v_454;
    uint v_455;
    uint v_456;
    float ApplyUnary_ret_4;
    uint v_457;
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
        v_37 = gp.lda;
        v_38 = v_37 | v_28;
        v_39 = v_38 & 1u;
        v_40 = v_39 == 0u;
        v_41 = gp.ldb;
        v_42 = v_41 | v_32;
        v_43 = v_42 & 1u;
        v_44 = v_43 == 0u;
        k0 = 0u;
        while (true) {
            v_45 = gp.k;
            v_46 = k0 < v_45;
            if (!(v_46)) {
                break;
            }
            i = 0u;
            while (true) {
                v_47 = i < 8u;
                if (!(v_47)) {
                    break;
                }
                v_48 = i * 128u;
                v_49 = v_2 + v_48;
                if (v_40) {
                    v_50 = !v_22;
                    if (v_50) {
                        v_51 = v_49 / 16u;
                        v_52 = v_49 % 16u;
                        v_53 = v_52 * 2u;
                        v_54 = v_13 * 64u;
                        v_55 = v_54 + v_51;
                        v_56 = k0 + v_53;
                        v_57 = gp.m;
                        v_58 = v_55 < v_57;
                        if (v_58) {
                            v_59 = v_56 < v_45;
                            sc = v_59;
                        } else {
                            sc = v_58;
                        }
                        if (sc) {
                            v_60 = v_55 * v_37;
                            v_61 = v_28 + v_60;
                            v_62 = v_61 + v_56;
                            v_63 = v_62 * 2u;
                            v_64 = v_63 >> 2u;
                            v_65 = GA.data[v_64];
                            v_66 = v_65 & 65535u;
                            v_67 = v_56 + 1u;
                            v_68 = v_67 < v_45;
                            if (v_68) {
                                v_69 = v_65 >> 16u;
                                cond = v_69;
                            } else {
                                cond = 0u;
                            }
                            lo = v_66;
                            hi = cond;
                        } else {
                            lo = 0u;
                            hi = 0u;
                        }
                        v_70 = lo << 16u;
                        v_71 = as_type<float>(v_70);
                        v_72 = bfloat(v_71);
                        v_73 = v_51 * 40u;
                        v_74 = v_73 + v_53;
                        As[v_74] = v_72;
                        v_75 = hi << 16u;
                        v_76 = as_type<float>(v_75);
                        v_77 = bfloat(v_76);
                        v_78 = v_74 + 1u;
                        As[v_78] = v_77;
                    } else {
                        v_79 = v_49 / 32u;
                        v_80 = v_49 % 32u;
                        v_81 = v_80 * 2u;
                        v_82 = k0 + v_79;
                        v_83 = v_13 * 64u;
                        v_84 = v_83 + v_81;
                        v_85 = v_82 < v_45;
                        if (v_85) {
                            v_86 = gp.m;
                            v_87 = v_84 < v_86;
                            sc_1 = v_87;
                        } else {
                            sc_1 = v_85;
                        }
                        if (sc_1) {
                            v_88 = v_82 * v_37;
                            v_89 = v_28 + v_88;
                            v_90 = v_89 + v_84;
                            v_91 = v_90 * 2u;
                            v_92 = v_91 >> 2u;
                            v_93 = GA.data[v_92];
                            v_94 = v_93 & 65535u;
                            v_95 = v_84 + 1u;
                            v_96 = gp.m;
                            v_97 = v_95 < v_96;
                            if (v_97) {
                                v_98 = v_93 >> 16u;
                                cond_1 = v_98;
                            } else {
                                cond_1 = 0u;
                            }
                            lo_1 = v_94;
                            hi_1 = cond_1;
                        } else {
                            lo_1 = 0u;
                            hi_1 = 0u;
                        }
                        v_99 = lo_1 << 16u;
                        v_100 = as_type<float>(v_99);
                        v_101 = bfloat(v_100);
                        v_102 = v_81 * 40u;
                        v_103 = v_102 + v_79;
                        As[v_103] = v_101;
                        v_104 = hi_1 << 16u;
                        v_105 = as_type<float>(v_104);
                        v_106 = bfloat(v_105);
                        v_107 = v_81 + 1u;
                        v_108 = v_107 * 40u;
                        v_109 = v_108 + v_79;
                        As[v_109] = v_106;
                    }
                } else {
                    h = 0u;
                    while (true) {
                        v_110 = h < 2u;
                        if (!(v_110)) {
                            break;
                        }
                        v_111 = i * 2u;
                        v_112 = v_111 + h;
                        v_113 = v_112 * 128u;
                        v_114 = v_2 + v_113;
                        v_115 = v_114 / 32u;
                        v_116 = v_114 % 32u;
                        v_117 = v_13 * 64u;
                        v_118 = v_117 + v_115;
                        v_119 = k0 + v_116;
                        v_120 = gp.m;
                        v_121 = v_118 < v_120;
                        if (v_121) {
                            v_122 = v_119 < v_45;
                            sc_2 = v_122;
                        } else {
                            sc_2 = v_121;
                        }
                        if (sc_2) {
                            if (v_22) {
                                v_123 = v_119 * v_37;
                                v_124 = v_123 + v_118;
                                cond_2 = v_124;
                            } else {
                                v_125 = v_118 * v_37;
                                v_126 = v_125 + v_119;
                                cond_2 = v_126;
                            }
                            v_127 = v_28 + cond_2;
                            while (true) {
                                v_128 = v_127 >> 1u;
                                v_129 = v_128 * 4u;
                                v_130 = v_129 >> 2u;
                                v_131 = GA.data[v_130];
                                v_132 = v_127 & 1u;
                                v_133 = v_132 * 16u;
                                v_134 = v_133 & 31u;
                                v_135 = v_131 >> ((v_134 & 31u));
                                v_136 = v_135 & 65535u;
                                break;
                            }
                            bits = v_136;
                        } else {
                            bits = 0u;
                        }
                        v_137 = bits << 16u;
                        v_138 = as_type<float>(v_137);
                        v_139 = bfloat(v_138);
                        v_140 = v_115 * 40u;
                        v_141 = v_140 + v_116;
                        As[v_141] = v_139;
                        v_142 = h + 1u;
                        h = v_142;
                    }
                }
                if (v_44) {
                    v_143 = !v_24;
                    if (v_143) {
                        v_144 = v_49 / 32u;
                        v_145 = v_49 % 32u;
                        v_146 = v_145 * 2u;
                        v_147 = k0 + v_144;
                        v_148 = v_14 * 64u;
                        v_149 = v_148 + v_146;
                        v_150 = v_147 < v_45;
                        if (v_150) {
                            v_151 = gp.n;
                            v_152 = v_149 < v_151;
                            sc_3 = v_152;
                        } else {
                            sc_3 = v_150;
                        }
                        if (sc_3) {
                            v_153 = v_147 * v_41;
                            v_154 = v_32 + v_153;
                            v_155 = v_154 + v_149;
                            v_156 = v_155 * 2u;
                            v_157 = v_156 >> 2u;
                            v_158 = GB.data[v_157];
                            v_159 = v_158 & 65535u;
                            v_160 = v_149 + 1u;
                            v_161 = gp.n;
                            v_162 = v_160 < v_161;
                            if (v_162) {
                                v_163 = v_158 >> 16u;
                                cond_3 = v_163;
                            } else {
                                cond_3 = 0u;
                            }
                            lo_2 = v_159;
                            hi_2 = cond_3;
                        } else {
                            lo_2 = 0u;
                            hi_2 = 0u;
                        }
                        v_164 = lo_2 << 16u;
                        v_165 = as_type<float>(v_164);
                        v_166 = bfloat(v_165);
                        v_167 = v_144 * 72u;
                        v_168 = v_167 + v_146;
                        Bs[v_168] = v_166;
                        v_169 = hi_2 << 16u;
                        v_170 = as_type<float>(v_169);
                        v_171 = bfloat(v_170);
                        v_172 = v_168 + 1u;
                        Bs[v_172] = v_171;
                    } else {
                        v_173 = v_49 / 16u;
                        v_174 = v_49 % 16u;
                        v_175 = v_174 * 2u;
                        v_176 = v_14 * 64u;
                        v_177 = v_176 + v_173;
                        v_178 = k0 + v_175;
                        v_179 = gp.n;
                        v_180 = v_177 < v_179;
                        if (v_180) {
                            v_181 = v_178 < v_45;
                            sc_4 = v_181;
                        } else {
                            sc_4 = v_180;
                        }
                        if (sc_4) {
                            v_182 = v_177 * v_41;
                            v_183 = v_32 + v_182;
                            v_184 = v_183 + v_178;
                            v_185 = v_184 * 2u;
                            v_186 = v_185 >> 2u;
                            v_187 = GB.data[v_186];
                            v_188 = v_187 & 65535u;
                            v_189 = v_178 + 1u;
                            v_190 = v_189 < v_45;
                            if (v_190) {
                                v_191 = v_187 >> 16u;
                                cond_4 = v_191;
                            } else {
                                cond_4 = 0u;
                            }
                            lo_3 = v_188;
                            hi_3 = cond_4;
                        } else {
                            lo_3 = 0u;
                            hi_3 = 0u;
                        }
                        v_192 = lo_3 << 16u;
                        v_193 = as_type<float>(v_192);
                        v_194 = bfloat(v_193);
                        v_195 = v_175 * 72u;
                        v_196 = v_195 + v_173;
                        Bs[v_196] = v_194;
                        v_197 = hi_3 << 16u;
                        v_198 = as_type<float>(v_197);
                        v_199 = bfloat(v_198);
                        v_200 = v_175 + 1u;
                        v_201 = v_200 * 72u;
                        v_202 = v_201 + v_173;
                        Bs[v_202] = v_199;
                    }
                } else {
                    h_1 = 0u;
                    while (true) {
                        v_203 = h_1 < 2u;
                        if (!(v_203)) {
                            break;
                        }
                        v_204 = i * 2u;
                        v_205 = v_204 + h_1;
                        v_206 = v_205 * 128u;
                        v_207 = v_2 + v_206;
                        v_208 = v_207 / 64u;
                        v_209 = v_207 % 64u;
                        v_210 = k0 + v_208;
                        v_211 = v_14 * 64u;
                        v_212 = v_211 + v_209;
                        v_213 = v_210 < v_45;
                        if (v_213) {
                            v_214 = gp.n;
                            v_215 = v_212 < v_214;
                            sc_5 = v_215;
                        } else {
                            sc_5 = v_213;
                        }
                        if (sc_5) {
                            if (v_24) {
                                v_216 = v_212 * v_41;
                                v_217 = v_216 + v_210;
                                cond_5 = v_217;
                            } else {
                                v_218 = v_210 * v_41;
                                v_219 = v_218 + v_212;
                                cond_5 = v_219;
                            }
                            v_220 = v_32 + cond_5;
                            while (true) {
                                v_221 = v_220 >> 1u;
                                v_222 = v_221 * 4u;
                                v_223 = v_222 >> 2u;
                                v_224 = GB.data[v_223];
                                v_225 = v_220 & 1u;
                                v_226 = v_225 * 16u;
                                v_227 = v_226 & 31u;
                                v_228 = v_224 >> ((v_227 & 31u));
                                v_229 = v_228 & 65535u;
                                break;
                            }
                            bits_1 = v_229;
                        } else {
                            bits_1 = 0u;
                        }
                        v_230 = bits_1 << 16u;
                        v_231 = as_type<float>(v_230);
                        v_232 = bfloat(v_231);
                        v_233 = v_208 * 72u;
                        v_234 = v_233 + v_209;
                        Bs[v_234] = v_232;
                        v_235 = h_1 + 1u;
                        h_1 = v_235;
                    }
                }
                v_236 = i + 1u;
                i = v_236;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s = 0u;
            while (true) {
                v_237 = s < 2u;
                if (!(v_237)) {
                    break;
                }
                a0 = coopZero_CoopMatrix_bfloat_16x16_A();
                a1 = coopZero_CoopMatrix_bfloat_16x16_A();
                b0 = coopZero_CoopMatrix_bfloat_16x16_B();
                b1 = coopZero_CoopMatrix_bfloat_16x16_B();
                v_238 = v_18 * 32u;
                v_239 = v_238 * 40u;
                v_240 = s * 16u;
                v_241 = v_239 + v_240;
                for (uint i1 = 0; i1 < 2; i1++) {
                    for (uint j2 = 0; j2 < 2; j2++) {
                        simdgroup_load(v_242.t[i1 * 2 + j2], &(As[v_241]) + (i1 * 8) * 40u + j2 * 8, ulong(40u));
                    }
                }
                a0 = v_242;
                v_243 = v_238 + 16u;
                v_244 = v_243 * 40u;
                v_245 = v_244 + v_240;
                for (uint i3 = 0; i3 < 2; i3++) {
                    for (uint j4 = 0; j4 < 2; j4++) {
                        simdgroup_load(v_246.t[i3 * 2 + j4], &(As[v_245]) + (i3 * 8) * 40u + j4 * 8, ulong(40u));
                    }
                }
                a1 = v_246;
                v_247 = v_240 * 72u;
                v_248 = v_19 * 32u;
                v_249 = v_247 + v_248;
                for (uint i5 = 0; i5 < 2; i5++) {
                    for (uint j6 = 0; j6 < 2; j6++) {
                        simdgroup_load(v_250.t[i5 * 2 + j6], &(Bs[v_249]) + (i5 * 8) * 72u + j6 * 8, ulong(72u));
                    }
                }
                b0 = v_250;
                v_251 = v_249 + 16u;
                for (uint i7 = 0; i7 < 2; i7++) {
                    for (uint j8 = 0; j8 < 2; j8++) {
                        simdgroup_load(v_252.t[i7 * 2 + j8], &(Bs[v_251]) + (i7 * 8) * 72u + j8 * 8, ulong(72u));
                    }
                }
                b1 = v_252;
                v_253 = a0;
                v_254 = b0;
                v_255 = acc00;
                for (uint i9 = 0; i9 < 2; i9++) {
                    for (uint j10 = 0; j10 < 2; j10++) {
                        auto acc = v_255.t[i9 * 2 + j10];
                        for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_253.t[i9 * 2 + k11], v_254.t[k11 * 2 + j10], acc);
                        v_256.t[i9 * 2 + j10] = acc;
                    }
                }
                acc00 = v_256;
                v_257 = a0;
                v_258 = b1;
                v_259 = acc01;
                for (uint i12 = 0; i12 < 2; i12++) {
                    for (uint j13 = 0; j13 < 2; j13++) {
                        auto acc = v_259.t[i12 * 2 + j13];
                        for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_257.t[i12 * 2 + k14], v_258.t[k14 * 2 + j13], acc);
                        v_260.t[i12 * 2 + j13] = acc;
                    }
                }
                acc01 = v_260;
                v_261 = a1;
                v_262 = b0;
                v_263 = acc10;
                for (uint i15 = 0; i15 < 2; i15++) {
                    for (uint j16 = 0; j16 < 2; j16++) {
                        auto acc = v_263.t[i15 * 2 + j16];
                        for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_261.t[i15 * 2 + k17], v_262.t[k17 * 2 + j16], acc);
                        v_264.t[i15 * 2 + j16] = acc;
                    }
                }
                acc10 = v_264;
                v_265 = a1;
                v_266 = b1;
                v_267 = acc11;
                for (uint i18 = 0; i18 < 2; i18++) {
                    for (uint j19 = 0; j19 < 2; j19++) {
                        auto acc = v_267.t[i18 * 2 + j19];
                        for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_265.t[i18 * 2 + k20], v_266.t[k20 * 2 + j19], acc);
                        v_268.t[i18 * 2 + j19] = acc;
                    }
                }
                acc11 = v_268;
                v_269 = s + 1u;
                s = v_269;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_270 = k0 + 32u;
            k0 = v_270;
        }
        v_271 = v_17 * 1024u;
        v_272 = acc00;
        for (uint i21 = 0; i21 < 2; i21++) {
            for (uint j22 = 0; j22 < 2; j22++) {
                simdgroup_store(v_272.t[i21 * 2 + j22], &(Cs[v_271]) + (i21 * 8) * 32u + j22 * 8, ulong(32u));
            }
        }
        v_273 = v_271 + 16u;
        v_274 = acc01;
        for (uint i23 = 0; i23 < 2; i23++) {
            for (uint j24 = 0; j24 < 2; j24++) {
                simdgroup_store(v_274.t[i23 * 2 + j24], &(Cs[v_273]) + (i23 * 8) * 32u + j24 * 8, ulong(32u));
            }
        }
        v_275 = v_271 + 512u;
        v_276 = acc10;
        for (uint i25 = 0; i25 < 2; i25++) {
            for (uint j26 = 0; j26 < 2; j26++) {
                simdgroup_store(v_276.t[i25 * 2 + j26], &(Cs[v_275]) + (i25 * 8) * 32u + j26 * 8, ulong(32u));
            }
        }
        v_277 = v_275 + 16u;
        v_278 = acc11;
        for (uint i27 = 0; i27 < 2; i27++) {
            for (uint j28 = 0; j28 < 2; j28++) {
                simdgroup_store(v_278.t[i27 * 2 + j28], &(Cs[v_277]) + (i27 * 8) * 32u + j28 * 8, ulong(32u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_279 = i_1 < 32u;
            if (!(v_279)) {
                break;
            }
            v_280 = i_1 * 128u;
            v_281 = v_2 + v_280;
            v_282 = v_281 / 64u;
            v_283 = v_281 % 64u;
            v_284 = v_13 * 64u;
            v_285 = v_284 + v_282;
            v_286 = v_14 * 64u;
            v_287 = v_286 + v_283;
            v_288 = gp.m;
            v_289 = v_285 < v_288;
            if (v_289) {
                v_290 = gp.n;
                v_291 = v_287 < v_290;
                sc_6 = v_291;
            } else {
                sc_6 = v_289;
            }
            if (sc_6) {
                v_292 = v_282 / 32u;
                v_293 = v_292 * 2u;
                v_294 = v_283 / 32u;
                v_295 = v_293 + v_294;
                v_296 = v_295 * 1024u;
                v_297 = v_282 % 32u;
                v_298 = v_297 * 32u;
                v_299 = v_296 + v_298;
                v_300 = v_283 % 32u;
                v_301 = v_299 + v_300;
                v_302 = Cs[v_301];
                v_303 = gp.ldc;
                v_304 = v_285 * v_303;
                v_305 = v_36 + v_304;
                v_306 = v_305 + v_287;
                v_307 = gp.alpha;
                v_308 = v_307 * v_302;
                v_309 = gp.beta;
                v_310 = v_309 != 0.0f;
                if (v_310) {
                    v_311 = v_306 * 4u;
                    v_312 = v_311 >> 2u;
                    v_313 = GC.data[v_312];
                    v_314 = as_type<float>(v_313);
                    v_315 = v_309 * v_314;
                    v_316 = v_308 + v_315;
                    v_317 = v_316;
                } else {
                    v_317 = v_308;
                }
                v_318 = gp.hasBias;
                v_319 = v_318 != 0u;
                if (v_319) {
                    v_320 = gp.biasOff;
                    v_321 = gp.biasRow;
                    v_322 = v_321 != 0u;
                    if (v_322) {
                        cond_6 = v_285;
                    } else {
                        cond_6 = v_287;
                    }
                    v_323 = v_320 + cond_6;
                    v_324 = v_323 * 4u;
                    v_325 = v_324 >> 2u;
                    v_326 = GBias.data[v_325];
                    v_327 = as_type<float>(v_326);
                    v_328 = v_317 + v_327;
                    v_329 = v_328;
                } else {
                    v_329 = v_317;
                }
                v_330 = gp.act;
                v_331 = v_330 != 255u;
                if (v_331) {
                    v_332 = gp.p0;
                    v_333 = gp.p1;
                    while (true) {
                        switch (v_330) {
                        default:
                        {
                            ApplyUnary_ret_1 = ApplyUnary_ret;
                            ApplyUnary_returned = false;
                            break;
                        }
                        case 1u:
                        {
                            v_334 = as_type<uint>(v_329);
                            v_335 = v_334 ^ 2147483648u;
                            v_336 = as_type<float>(v_335);
                            ApplyUnary_ret_1 = v_336;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 2u:
                        {
                            v_337 = as_type<uint>(v_329);
                            v_338 = v_337 & 2147483647u;
                            v_339 = as_type<float>(v_338);
                            ApplyUnary_ret_1 = v_339;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 3u:
                        {
                            v_340 = sqrt(v_329);
                            ApplyUnary_ret_1 = v_340;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 4u:
                        {
                            v_341 = 1.0f / v_329;
                            ApplyUnary_ret_1 = v_341;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 5u:
                        {
                            v_342 = exp(v_329);
                            ApplyUnary_ret_1 = v_342;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 6u:
                        {
                            v_343 = log(v_329);
                            ApplyUnary_ret_1 = v_343;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 7u:
                        {
                            v_344 = abs(v_329);
                            v_345 = min(v_344, 20.0f);
                            v_346 = ((-2.0f)) * v_345;
                            v_347 = exp(v_346);
                            v_348 = 1.0f - v_347;
                            v_349 = 1.0f + v_347;
                            v_350 = v_348 / v_349;
                            v_351 = v_329 < 0.0f;
                            if (v_351) {
                                v_352 = -v_350;
                                cond_7 = v_352;
                            } else {
                                v_353 = as_type<uint>(v_329);
                                v_354 = v_353 & 2139095040u;
                                v_355 = v_354 == 2139095040u;
                                if (v_355) {
                                    v_356 = v_353 & 8388607u;
                                    v_357 = v_356 != 0u;
                                    sc_7 = v_357;
                                } else {
                                    sc_7 = v_355;
                                }
                                if (sc_7) {
                                    cond_8 = v_329;
                                } else {
                                    cond_8 = v_350;
                                }
                                cond_7 = cond_8;
                            }
                            ApplyUnary_ret_1 = cond_7;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 8u:
                        {
                            while (true) {
                                v_358 = abs(v_329);
                                v_359 = v_358 >= 3.9f;
                                if (v_359) {
                                    v_360 = v_329 < 0.0f;
                                    if (v_360) {
                                        cond_9 = (-1.0f);
                                    } else {
                                        cond_9 = 1.0f;
                                    }
                                    ErfF_ret = cond_9;
                                    break;
                                }
                                v_361 = v_358 * v_358;
                                t = v_358;
                                s_1 = v_358;
                                n = 0u;
                                while (true) {
                                    v_362 = n < 80u;
                                    if (!(v_362)) {
                                        s_2 = s_1;
                                        break;
                                    }
                                    v_363 = 2.0f * v_361;
                                    v_364 = t * v_363;
                                    v_365 = 2u * n;
                                    v_366 = v_365 + 3u;
                                    v_367 = float(v_366);
                                    v_368 = v_364 / v_367;
                                    v_369 = s_1 + v_368;
                                    v_370 = v_369 * (1e-08f);
                                    v_371 = v_368 < v_370;
                                    if (v_371) {
                                        s_2 = v_369;
                                        break;
                                    }
                                    v_372 = n + 1u;
                                    t = v_368;
                                    s_1 = v_369;
                                    n = v_372;
                                }
                                v_373 = -v_361;
                                v_374 = exp(v_373);
                                v_375 = 1.1283792f * v_374;
                                v_376 = v_375 * s_2;
                                v_377 = v_329 < 0.0f;
                                if (v_377) {
                                    v_378 = -v_376;
                                    cond_10 = v_378;
                                } else {
                                    cond_10 = v_376;
                                }
                                ErfF_ret = cond_10;
                                break;
                            }
                            ApplyUnary_ret_1 = ErfF_ret;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 9u:
                        {
                            v_379 = -v_329;
                            v_380 = exp(v_379);
                            v_381 = 1.0f + v_380;
                            v_382 = 1.0f / v_381;
                            ApplyUnary_ret_1 = v_382;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 10u:
                        {
                            v_383 = as_type<uint>(v_329);
                            v_384 = v_383 & 2139095040u;
                            v_385 = v_384 == 2139095040u;
                            if (v_385) {
                                v_386 = v_383 & 8388607u;
                                v_387 = v_386 != 0u;
                                sc_8 = v_387;
                            } else {
                                sc_8 = v_385;
                            }
                            if (sc_8) {
                                cond_11 = v_329;
                            } else {
                                v_388 = max(v_329, 0.0f);
                                cond_11 = v_388;
                            }
                            ApplyUnary_ret_1 = cond_11;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 11u:
                        {
                            v_389 = v_329 * 0.70710677f;
                            while (true) {
                                v_390 = abs(v_389);
                                v_391 = v_390 >= 3.9f;
                                if (v_391) {
                                    v_392 = v_389 < 0.0f;
                                    if (v_392) {
                                        cond_12 = (-1.0f);
                                    } else {
                                        cond_12 = 1.0f;
                                    }
                                    ErfF_ret_1 = cond_12;
                                    break;
                                }
                                v_393 = v_390 * v_390;
                                t_1 = v_390;
                                s_3 = v_390;
                                n_1 = 0u;
                                while (true) {
                                    v_394 = n_1 < 80u;
                                    if (!(v_394)) {
                                        s_4 = s_3;
                                        break;
                                    }
                                    v_395 = 2.0f * v_393;
                                    v_396 = t_1 * v_395;
                                    v_397 = 2u * n_1;
                                    v_398 = v_397 + 3u;
                                    v_399 = float(v_398);
                                    v_400 = v_396 / v_399;
                                    v_401 = s_3 + v_400;
                                    v_402 = v_401 * (1e-08f);
                                    v_403 = v_400 < v_402;
                                    if (v_403) {
                                        s_4 = v_401;
                                        break;
                                    }
                                    v_404 = n_1 + 1u;
                                    t_1 = v_400;
                                    s_3 = v_401;
                                    n_1 = v_404;
                                }
                                v_405 = -v_393;
                                v_406 = exp(v_405);
                                v_407 = 1.1283792f * v_406;
                                v_408 = v_407 * s_4;
                                v_409 = v_389 < 0.0f;
                                if (v_409) {
                                    v_410 = -v_408;
                                    cond_13 = v_410;
                                } else {
                                    cond_13 = v_408;
                                }
                                ErfF_ret_1 = cond_13;
                                break;
                            }
                            v_411 = 1.0f + ErfF_ret_1;
                            v_412 = v_329 * 0.5f;
                            v_413 = v_412 * v_411;
                            ApplyUnary_ret_1 = v_413;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 12u:
                        {
                            v_414 = v_329 * v_329;
                            v_415 = v_414 * v_329;
                            v_416 = 0.044715f * v_415;
                            v_417 = v_329 + v_416;
                            v_418 = 0.7978846f * v_417;
                            v_419 = abs(v_418);
                            v_420 = min(v_419, 20.0f);
                            v_421 = ((-2.0f)) * v_420;
                            v_422 = exp(v_421);
                            v_423 = 1.0f - v_422;
                            v_424 = 1.0f + v_422;
                            v_425 = v_423 / v_424;
                            v_426 = v_418 < 0.0f;
                            if (v_426) {
                                v_427 = -v_425;
                                cond_14 = v_427;
                            } else {
                                v_428 = as_type<uint>(v_418);
                                v_429 = v_428 & 2139095040u;
                                v_430 = v_429 == 2139095040u;
                                if (v_430) {
                                    v_431 = v_428 & 8388607u;
                                    v_432 = v_431 != 0u;
                                    sc_9 = v_432;
                                } else {
                                    sc_9 = v_430;
                                }
                                if (sc_9) {
                                    cond_15 = v_418;
                                } else {
                                    cond_15 = v_425;
                                }
                                cond_14 = cond_15;
                            }
                            v_433 = 1.0f + cond_14;
                            v_434 = 0.5f * v_329;
                            v_435 = v_434 * v_433;
                            ApplyUnary_ret_1 = v_435;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 13u:
                        {
                            v_436 = -v_329;
                            v_437 = exp(v_436);
                            v_438 = 1.0f + v_437;
                            v_439 = v_329 / v_438;
                            ApplyUnary_ret_1 = v_439;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 14u:
                        {
                            v_440 = v_332 * v_329;
                            v_441 = v_440 + v_333;
                            v_442 = min(1.0f, v_441);
                            v_443 = max(0.0f, v_442);
                            ApplyUnary_ret_1 = v_443;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 15u:
                        {
                            v_444 = precise::divide(v_329, 6.0f);
                            v_445 = v_444 + 0.5f;
                            v_446 = min(1.0f, v_445);
                            v_447 = max(0.0f, v_446);
                            v_448 = v_329 * v_447;
                            ApplyUnary_ret_1 = v_448;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 16u:
                        {
                            v_449 = max(v_329, v_332);
                            v_450 = min(v_449, v_333);
                            ApplyUnary_ret_1 = v_450;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 17u:
                        {
                            v_451 = v_329 >= 0.0f;
                            if (v_451) {
                                cond_16 = v_329;
                            } else {
                                v_452 = v_332 * v_329;
                                cond_16 = v_452;
                            }
                            ApplyUnary_ret_1 = cond_16;
                            ApplyUnary_returned = true;
                            break;
                        }
                        }
                        if (ApplyUnary_returned) {
                            ApplyUnary_ret_2 = ApplyUnary_ret_1;
                            break;
                        }
                        ApplyUnary_ret_2 = v_329;
                        break;
                    }
                    ApplyUnary_ret_3 = ApplyUnary_ret_2;
                    v_453 = ApplyUnary_ret_2;
                } else {
                    ApplyUnary_ret_3 = ApplyUnary_ret;
                    v_453 = v_329;
                }
                v_454 = v_306 * 4u;
                v_455 = v_454 >> 2u;
                v_456 = as_type<uint>(v_453);
                GC.data[v_455] = v_456;
                ApplyUnary_ret_4 = ApplyUnary_ret_3;
            } else {
                ApplyUnary_ret_4 = ApplyUnary_ret;
            }
            v_457 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_4;
            i_1 = v_457;
        }
        break;
    }
    return;
}

