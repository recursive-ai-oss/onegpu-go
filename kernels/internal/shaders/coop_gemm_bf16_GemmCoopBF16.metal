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
    thread array<float, 80> kErfInv = array<float, 80>{};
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
    uint v_16;
    bool v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    uint v_24;
    bool v_25;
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
    uint v_40;
    bool v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    bool v_45;
    uint k0;
    uint v_46;
    bool v_47;
    uint i;
    bool v_48;
    uint v_49;
    uint v_50;
    bool v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    bool v_59;
    bool v_60;
    bool sc;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    bool v_69;
    uint v_70;
    uint cond;
    uint lo;
    uint hi;
    uint v_71;
    float v_72;
    bfloat v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    float v_77;
    bfloat v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    bool v_86;
    uint v_87;
    bool v_88;
    bool sc_1;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    bool v_98;
    uint v_99;
    uint cond_1;
    uint lo_1;
    uint hi_1;
    uint v_100;
    float v_101;
    bfloat v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    float v_106;
    bfloat v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint h;
    bool v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    bool v_122;
    bool v_123;
    bool sc_2;
    uint v_124;
    uint v_125;
    uint cond_2;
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
    uint v_137;
    uint bits;
    uint v_138;
    float v_139;
    bfloat v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    bool v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    bool v_151;
    uint v_152;
    bool v_153;
    bool sc_3;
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
    uint cond_3;
    uint lo_2;
    uint hi_2;
    uint v_165;
    float v_166;
    bfloat v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    float v_171;
    bfloat v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    bool v_181;
    bool v_182;
    bool sc_4;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    bool v_191;
    uint v_192;
    uint cond_4;
    uint lo_3;
    uint hi_3;
    uint v_193;
    float v_194;
    bfloat v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    float v_199;
    bfloat v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint h_1;
    bool v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    bool v_214;
    uint v_215;
    bool v_216;
    bool sc_5;
    uint v_217;
    uint v_218;
    uint cond_5;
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
    uint bits_1;
    uint v_231;
    float v_232;
    bfloat v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint s;
    bool v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    CoopMatrix_bfloat_16x16_A v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    CoopMatrix_bfloat_16x16_A v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    CoopMatrix_bfloat_16x16_B v_251;
    uint v_252;
    CoopMatrix_bfloat_16x16_B v_253;
    CoopMatrix_bfloat_16x16_A v_254;
    CoopMatrix_bfloat_16x16_B v_255;
    CoopMatrix_float_16x16_Acc v_256;
    CoopMatrix_float_16x16_Acc v_257;
    CoopMatrix_bfloat_16x16_A v_258;
    CoopMatrix_bfloat_16x16_B v_259;
    CoopMatrix_float_16x16_Acc v_260;
    CoopMatrix_float_16x16_Acc v_261;
    CoopMatrix_bfloat_16x16_A v_262;
    CoopMatrix_bfloat_16x16_B v_263;
    CoopMatrix_float_16x16_Acc v_264;
    CoopMatrix_float_16x16_Acc v_265;
    CoopMatrix_bfloat_16x16_A v_266;
    CoopMatrix_bfloat_16x16_B v_267;
    CoopMatrix_float_16x16_Acc v_268;
    CoopMatrix_float_16x16_Acc v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    CoopMatrix_float_16x16_Acc v_273;
    uint v_274;
    CoopMatrix_float_16x16_Acc v_275;
    uint v_276;
    CoopMatrix_float_16x16_Acc v_277;
    uint v_278;
    CoopMatrix_float_16x16_Acc v_279;
    float ApplyUnary_ret;
    uint i_1;
    bool v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    bool v_290;
    uint v_291;
    bool v_292;
    bool sc_6;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    uint v_301;
    uint v_302;
    float v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    float v_308;
    float v_309;
    float v_310;
    bool v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    float v_315;
    float v_316;
    float v_317;
    float v_318;
    uint v_319;
    bool v_320;
    uint v_321;
    uint v_322;
    bool v_323;
    uint cond_6;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    float v_328;
    float v_329;
    float v_330;
    uint v_331;
    bool v_332;
    float v_333;
    float v_334;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_335;
    uint v_336;
    float v_337;
    uint v_338;
    uint v_339;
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
    float v_351;
    bool v_352;
    float v_353;
    float cond_7;
    uint v_354;
    uint v_355;
    bool v_356;
    uint v_357;
    bool v_358;
    bool sc_7;
    float cond_8;
    float v_359;
    bool v_360;
    bool v_361;
    float cond_9;
    float ErfF_ret;
    float v_362;
    float v_363;
    float t;
    float s_1;
    uint n;
    bool v_364;
    float s_2;
    float v_365;
    uint t_1;
    float v_366;
    float v_367;
    float v_368;
    float v_369;
    bool v_370;
    uint v_371;
    float v_372;
    float v_373;
    float v_374;
    float v_375;
    bool v_376;
    float v_377;
    float cond_10;
    float v_378;
    float v_379;
    float v_380;
    float v_381;
    uint v_382;
    uint v_383;
    bool v_384;
    uint v_385;
    bool v_386;
    bool sc_8;
    float cond_11;
    float v_387;
    float v_388;
    float v_389;
    bool v_390;
    bool v_391;
    float cond_12;
    float ErfF_ret_1;
    float v_392;
    float v_393;
    float t_2;
    float s_3;
    uint n_1;
    bool v_394;
    float s_4;
    float v_395;
    uint t_3;
    float v_396;
    float v_397;
    float v_398;
    float v_399;
    bool v_400;
    uint v_401;
    float v_402;
    float v_403;
    float v_404;
    float v_405;
    bool v_406;
    float v_407;
    float cond_13;
    float v_408;
    float v_409;
    float v_410;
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
    bool v_423;
    float v_424;
    float cond_14;
    uint v_425;
    uint v_426;
    bool v_427;
    uint v_428;
    bool v_429;
    bool sc_9;
    float cond_15;
    float v_430;
    float v_431;
    float v_432;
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
    bool v_448;
    float cond_16;
    float v_449;
    float ApplyUnary_ret_2;
    float ApplyUnary_ret_3;
    float v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    float ApplyUnary_ret_4;
    uint v_454;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmCoopBF16_gid;
    v_2 = GemmCoopBF16_tid;
    v_3 = v_2.x;
    while (true) {
        v_4 = v_1.y;
        v_5 = gp.gridX;
        v_6 = v_4 * v_5;
        v_7 = v_1.x;
        v_8 = v_6 + v_7;
        v_9 = gp.tilesM;
        v_10 = gp.tilesN;
        v_11 = v_9 * v_10;
        v_12 = v_8 / v_11;
        v_13 = v_8 % v_11;
        v_14 = v_13 / v_10;
        v_15 = v_13 % v_10;
        v_16 = gp.batch;
        v_17 = v_12 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_3 / 32u;
        v_19 = v_18 / 2u;
        v_20 = v_18 % 2u;
        v_21 = gp.flags;
        v_22 = v_21 & 1u;
        v_23 = v_22 != 0u;
        v_24 = v_21 & 2u;
        v_25 = v_24 != 0u;
        v_26 = gp.oa;
        v_27 = gp.sa;
        v_28 = v_12 * v_27;
        v_29 = v_26 + v_28;
        v_30 = gp.ob;
        v_31 = gp.sb;
        v_32 = v_12 * v_31;
        v_33 = v_30 + v_32;
        v_34 = gp.oc;
        v_35 = gp.sc;
        v_36 = v_12 * v_35;
        v_37 = v_34 + v_36;
        acc00 = coopZero_CoopMatrix_float_16x16_Acc();
        acc01 = coopZero_CoopMatrix_float_16x16_Acc();
        acc10 = coopZero_CoopMatrix_float_16x16_Acc();
        acc11 = coopZero_CoopMatrix_float_16x16_Acc();
        v_38 = gp.lda;
        v_39 = v_38 | v_29;
        v_40 = v_39 & 1u;
        v_41 = v_40 == 0u;
        v_42 = gp.ldb;
        v_43 = v_42 | v_33;
        v_44 = v_43 & 1u;
        v_45 = v_44 == 0u;
        k0 = 0u;
        while (true) {
            v_46 = gp.k;
            v_47 = k0 < v_46;
            if (!(v_47)) {
                break;
            }
            i = 0u;
            while (true) {
                v_48 = i < 8u;
                if (!(v_48)) {
                    break;
                }
                v_49 = i * 128u;
                v_50 = v_3 + v_49;
                if (v_41) {
                    v_51 = !v_23;
                    if (v_51) {
                        v_52 = v_50 / 16u;
                        v_53 = v_50 % 16u;
                        v_54 = v_53 * 2u;
                        v_55 = v_14 * 64u;
                        v_56 = v_55 + v_52;
                        v_57 = k0 + v_54;
                        v_58 = gp.m;
                        v_59 = v_56 < v_58;
                        if (v_59) {
                            v_60 = v_57 < v_46;
                            sc = v_60;
                        } else {
                            sc = v_59;
                        }
                        if (sc) {
                            v_61 = v_56 * v_38;
                            v_62 = v_29 + v_61;
                            v_63 = v_62 + v_57;
                            v_64 = v_63 * 2u;
                            v_65 = v_64 >> 2u;
                            v_66 = GA.data[v_65];
                            v_67 = v_66 & 65535u;
                            v_68 = v_57 + 1u;
                            v_69 = v_68 < v_46;
                            if (v_69) {
                                v_70 = v_66 >> 16u;
                                cond = v_70;
                            } else {
                                cond = 0u;
                            }
                            lo = v_67;
                            hi = cond;
                        } else {
                            lo = 0u;
                            hi = 0u;
                        }
                        v_71 = lo << 16u;
                        v_72 = as_type<float>(v_71);
                        v_73 = bfloat(v_72);
                        v_74 = v_52 * 40u;
                        v_75 = v_74 + v_54;
                        As[v_75] = v_73;
                        v_76 = hi << 16u;
                        v_77 = as_type<float>(v_76);
                        v_78 = bfloat(v_77);
                        v_79 = v_75 + 1u;
                        As[v_79] = v_78;
                    } else {
                        v_80 = v_50 / 32u;
                        v_81 = v_50 % 32u;
                        v_82 = v_81 * 2u;
                        v_83 = k0 + v_80;
                        v_84 = v_14 * 64u;
                        v_85 = v_84 + v_82;
                        v_86 = v_83 < v_46;
                        if (v_86) {
                            v_87 = gp.m;
                            v_88 = v_85 < v_87;
                            sc_1 = v_88;
                        } else {
                            sc_1 = v_86;
                        }
                        if (sc_1) {
                            v_89 = v_83 * v_38;
                            v_90 = v_29 + v_89;
                            v_91 = v_90 + v_85;
                            v_92 = v_91 * 2u;
                            v_93 = v_92 >> 2u;
                            v_94 = GA.data[v_93];
                            v_95 = v_94 & 65535u;
                            v_96 = v_85 + 1u;
                            v_97 = gp.m;
                            v_98 = v_96 < v_97;
                            if (v_98) {
                                v_99 = v_94 >> 16u;
                                cond_1 = v_99;
                            } else {
                                cond_1 = 0u;
                            }
                            lo_1 = v_95;
                            hi_1 = cond_1;
                        } else {
                            lo_1 = 0u;
                            hi_1 = 0u;
                        }
                        v_100 = lo_1 << 16u;
                        v_101 = as_type<float>(v_100);
                        v_102 = bfloat(v_101);
                        v_103 = v_82 * 40u;
                        v_104 = v_103 + v_80;
                        As[v_104] = v_102;
                        v_105 = hi_1 << 16u;
                        v_106 = as_type<float>(v_105);
                        v_107 = bfloat(v_106);
                        v_108 = v_82 + 1u;
                        v_109 = v_108 * 40u;
                        v_110 = v_109 + v_80;
                        As[v_110] = v_107;
                    }
                } else {
                    h = 0u;
                    while (true) {
                        v_111 = h < 2u;
                        if (!(v_111)) {
                            break;
                        }
                        v_112 = i * 2u;
                        v_113 = v_112 + h;
                        v_114 = v_113 * 128u;
                        v_115 = v_3 + v_114;
                        v_116 = v_115 / 32u;
                        v_117 = v_115 % 32u;
                        v_118 = v_14 * 64u;
                        v_119 = v_118 + v_116;
                        v_120 = k0 + v_117;
                        v_121 = gp.m;
                        v_122 = v_119 < v_121;
                        if (v_122) {
                            v_123 = v_120 < v_46;
                            sc_2 = v_123;
                        } else {
                            sc_2 = v_122;
                        }
                        if (sc_2) {
                            if (v_23) {
                                v_124 = v_120 * v_38;
                                v_125 = v_124 + v_119;
                                cond_2 = v_125;
                            } else {
                                v_126 = v_119 * v_38;
                                v_127 = v_126 + v_120;
                                cond_2 = v_127;
                            }
                            v_128 = v_29 + cond_2;
                            while (true) {
                                v_129 = v_128 >> 1u;
                                v_130 = v_129 * 4u;
                                v_131 = v_130 >> 2u;
                                v_132 = GA.data[v_131];
                                v_133 = v_128 & 1u;
                                v_134 = v_133 * 16u;
                                v_135 = v_134 & 31u;
                                v_136 = v_132 >> ((v_135 & 31u));
                                v_137 = v_136 & 65535u;
                                break;
                            }
                            bits = v_137;
                        } else {
                            bits = 0u;
                        }
                        v_138 = bits << 16u;
                        v_139 = as_type<float>(v_138);
                        v_140 = bfloat(v_139);
                        v_141 = v_116 * 40u;
                        v_142 = v_141 + v_117;
                        As[v_142] = v_140;
                        v_143 = h + 1u;
                        h = v_143;
                    }
                }
                if (v_45) {
                    v_144 = !v_25;
                    if (v_144) {
                        v_145 = v_50 / 32u;
                        v_146 = v_50 % 32u;
                        v_147 = v_146 * 2u;
                        v_148 = k0 + v_145;
                        v_149 = v_15 * 64u;
                        v_150 = v_149 + v_147;
                        v_151 = v_148 < v_46;
                        if (v_151) {
                            v_152 = gp.n;
                            v_153 = v_150 < v_152;
                            sc_3 = v_153;
                        } else {
                            sc_3 = v_151;
                        }
                        if (sc_3) {
                            v_154 = v_148 * v_42;
                            v_155 = v_33 + v_154;
                            v_156 = v_155 + v_150;
                            v_157 = v_156 * 2u;
                            v_158 = v_157 >> 2u;
                            v_159 = GB.data[v_158];
                            v_160 = v_159 & 65535u;
                            v_161 = v_150 + 1u;
                            v_162 = gp.n;
                            v_163 = v_161 < v_162;
                            if (v_163) {
                                v_164 = v_159 >> 16u;
                                cond_3 = v_164;
                            } else {
                                cond_3 = 0u;
                            }
                            lo_2 = v_160;
                            hi_2 = cond_3;
                        } else {
                            lo_2 = 0u;
                            hi_2 = 0u;
                        }
                        v_165 = lo_2 << 16u;
                        v_166 = as_type<float>(v_165);
                        v_167 = bfloat(v_166);
                        v_168 = v_145 * 72u;
                        v_169 = v_168 + v_147;
                        Bs[v_169] = v_167;
                        v_170 = hi_2 << 16u;
                        v_171 = as_type<float>(v_170);
                        v_172 = bfloat(v_171);
                        v_173 = v_169 + 1u;
                        Bs[v_173] = v_172;
                    } else {
                        v_174 = v_50 / 16u;
                        v_175 = v_50 % 16u;
                        v_176 = v_175 * 2u;
                        v_177 = v_15 * 64u;
                        v_178 = v_177 + v_174;
                        v_179 = k0 + v_176;
                        v_180 = gp.n;
                        v_181 = v_178 < v_180;
                        if (v_181) {
                            v_182 = v_179 < v_46;
                            sc_4 = v_182;
                        } else {
                            sc_4 = v_181;
                        }
                        if (sc_4) {
                            v_183 = v_178 * v_42;
                            v_184 = v_33 + v_183;
                            v_185 = v_184 + v_179;
                            v_186 = v_185 * 2u;
                            v_187 = v_186 >> 2u;
                            v_188 = GB.data[v_187];
                            v_189 = v_188 & 65535u;
                            v_190 = v_179 + 1u;
                            v_191 = v_190 < v_46;
                            if (v_191) {
                                v_192 = v_188 >> 16u;
                                cond_4 = v_192;
                            } else {
                                cond_4 = 0u;
                            }
                            lo_3 = v_189;
                            hi_3 = cond_4;
                        } else {
                            lo_3 = 0u;
                            hi_3 = 0u;
                        }
                        v_193 = lo_3 << 16u;
                        v_194 = as_type<float>(v_193);
                        v_195 = bfloat(v_194);
                        v_196 = v_176 * 72u;
                        v_197 = v_196 + v_174;
                        Bs[v_197] = v_195;
                        v_198 = hi_3 << 16u;
                        v_199 = as_type<float>(v_198);
                        v_200 = bfloat(v_199);
                        v_201 = v_176 + 1u;
                        v_202 = v_201 * 72u;
                        v_203 = v_202 + v_174;
                        Bs[v_203] = v_200;
                    }
                } else {
                    h_1 = 0u;
                    while (true) {
                        v_204 = h_1 < 2u;
                        if (!(v_204)) {
                            break;
                        }
                        v_205 = i * 2u;
                        v_206 = v_205 + h_1;
                        v_207 = v_206 * 128u;
                        v_208 = v_3 + v_207;
                        v_209 = v_208 / 64u;
                        v_210 = v_208 % 64u;
                        v_211 = k0 + v_209;
                        v_212 = v_15 * 64u;
                        v_213 = v_212 + v_210;
                        v_214 = v_211 < v_46;
                        if (v_214) {
                            v_215 = gp.n;
                            v_216 = v_213 < v_215;
                            sc_5 = v_216;
                        } else {
                            sc_5 = v_214;
                        }
                        if (sc_5) {
                            if (v_25) {
                                v_217 = v_213 * v_42;
                                v_218 = v_217 + v_211;
                                cond_5 = v_218;
                            } else {
                                v_219 = v_211 * v_42;
                                v_220 = v_219 + v_213;
                                cond_5 = v_220;
                            }
                            v_221 = v_33 + cond_5;
                            while (true) {
                                v_222 = v_221 >> 1u;
                                v_223 = v_222 * 4u;
                                v_224 = v_223 >> 2u;
                                v_225 = GB.data[v_224];
                                v_226 = v_221 & 1u;
                                v_227 = v_226 * 16u;
                                v_228 = v_227 & 31u;
                                v_229 = v_225 >> ((v_228 & 31u));
                                v_230 = v_229 & 65535u;
                                break;
                            }
                            bits_1 = v_230;
                        } else {
                            bits_1 = 0u;
                        }
                        v_231 = bits_1 << 16u;
                        v_232 = as_type<float>(v_231);
                        v_233 = bfloat(v_232);
                        v_234 = v_209 * 72u;
                        v_235 = v_234 + v_210;
                        Bs[v_235] = v_233;
                        v_236 = h_1 + 1u;
                        h_1 = v_236;
                    }
                }
                v_237 = i + 1u;
                i = v_237;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s = 0u;
            while (true) {
                v_238 = s < 2u;
                if (!(v_238)) {
                    break;
                }
                a0 = coopZero_CoopMatrix_bfloat_16x16_A();
                a1 = coopZero_CoopMatrix_bfloat_16x16_A();
                b0 = coopZero_CoopMatrix_bfloat_16x16_B();
                b1 = coopZero_CoopMatrix_bfloat_16x16_B();
                v_239 = v_19 * 32u;
                v_240 = v_239 * 40u;
                v_241 = s * 16u;
                v_242 = v_240 + v_241;
                for (uint i1 = 0; i1 < 2; i1++) {
                    for (uint j2 = 0; j2 < 2; j2++) {
                        simdgroup_load(v_243.t[i1 * 2 + j2], &(As[v_242]) + (i1 * 8) * 40u + j2 * 8, ulong(40u));
                    }
                }
                a0 = v_243;
                v_244 = v_239 + 16u;
                v_245 = v_244 * 40u;
                v_246 = v_245 + v_241;
                for (uint i3 = 0; i3 < 2; i3++) {
                    for (uint j4 = 0; j4 < 2; j4++) {
                        simdgroup_load(v_247.t[i3 * 2 + j4], &(As[v_246]) + (i3 * 8) * 40u + j4 * 8, ulong(40u));
                    }
                }
                a1 = v_247;
                v_248 = v_241 * 72u;
                v_249 = v_20 * 32u;
                v_250 = v_248 + v_249;
                for (uint i5 = 0; i5 < 2; i5++) {
                    for (uint j6 = 0; j6 < 2; j6++) {
                        simdgroup_load(v_251.t[i5 * 2 + j6], &(Bs[v_250]) + (i5 * 8) * 72u + j6 * 8, ulong(72u));
                    }
                }
                b0 = v_251;
                v_252 = v_250 + 16u;
                for (uint i7 = 0; i7 < 2; i7++) {
                    for (uint j8 = 0; j8 < 2; j8++) {
                        simdgroup_load(v_253.t[i7 * 2 + j8], &(Bs[v_252]) + (i7 * 8) * 72u + j8 * 8, ulong(72u));
                    }
                }
                b1 = v_253;
                v_254 = a0;
                v_255 = b0;
                v_256 = acc00;
                for (uint i9 = 0; i9 < 2; i9++) {
                    for (uint j10 = 0; j10 < 2; j10++) {
                        auto acc = v_256.t[i9 * 2 + j10];
                        for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_254.t[i9 * 2 + k11], v_255.t[k11 * 2 + j10], acc);
                        v_257.t[i9 * 2 + j10] = acc;
                    }
                }
                acc00 = v_257;
                v_258 = a0;
                v_259 = b1;
                v_260 = acc01;
                for (uint i12 = 0; i12 < 2; i12++) {
                    for (uint j13 = 0; j13 < 2; j13++) {
                        auto acc = v_260.t[i12 * 2 + j13];
                        for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_258.t[i12 * 2 + k14], v_259.t[k14 * 2 + j13], acc);
                        v_261.t[i12 * 2 + j13] = acc;
                    }
                }
                acc01 = v_261;
                v_262 = a1;
                v_263 = b0;
                v_264 = acc10;
                for (uint i15 = 0; i15 < 2; i15++) {
                    for (uint j16 = 0; j16 < 2; j16++) {
                        auto acc = v_264.t[i15 * 2 + j16];
                        for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_262.t[i15 * 2 + k17], v_263.t[k17 * 2 + j16], acc);
                        v_265.t[i15 * 2 + j16] = acc;
                    }
                }
                acc10 = v_265;
                v_266 = a1;
                v_267 = b1;
                v_268 = acc11;
                for (uint i18 = 0; i18 < 2; i18++) {
                    for (uint j19 = 0; j19 < 2; j19++) {
                        auto acc = v_268.t[i18 * 2 + j19];
                        for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_266.t[i18 * 2 + k20], v_267.t[k20 * 2 + j19], acc);
                        v_269.t[i18 * 2 + j19] = acc;
                    }
                }
                acc11 = v_269;
                v_270 = s + 1u;
                s = v_270;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_271 = k0 + 32u;
            k0 = v_271;
        }
        v_272 = v_18 * 1024u;
        v_273 = acc00;
        for (uint i21 = 0; i21 < 2; i21++) {
            for (uint j22 = 0; j22 < 2; j22++) {
                simdgroup_store(v_273.t[i21 * 2 + j22], &(Cs[v_272]) + (i21 * 8) * 32u + j22 * 8, ulong(32u));
            }
        }
        v_274 = v_272 + 16u;
        v_275 = acc01;
        for (uint i23 = 0; i23 < 2; i23++) {
            for (uint j24 = 0; j24 < 2; j24++) {
                simdgroup_store(v_275.t[i23 * 2 + j24], &(Cs[v_274]) + (i23 * 8) * 32u + j24 * 8, ulong(32u));
            }
        }
        v_276 = v_272 + 512u;
        v_277 = acc10;
        for (uint i25 = 0; i25 < 2; i25++) {
            for (uint j26 = 0; j26 < 2; j26++) {
                simdgroup_store(v_277.t[i25 * 2 + j26], &(Cs[v_276]) + (i25 * 8) * 32u + j26 * 8, ulong(32u));
            }
        }
        v_278 = v_276 + 16u;
        v_279 = acc11;
        for (uint i27 = 0; i27 < 2; i27++) {
            for (uint j28 = 0; j28 < 2; j28++) {
                simdgroup_store(v_279.t[i27 * 2 + j28], &(Cs[v_278]) + (i27 * 8) * 32u + j28 * 8, ulong(32u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_280 = i_1 < 32u;
            if (!(v_280)) {
                break;
            }
            v_281 = i_1 * 128u;
            v_282 = v_3 + v_281;
            v_283 = v_282 / 64u;
            v_284 = v_282 % 64u;
            v_285 = v_14 * 64u;
            v_286 = v_285 + v_283;
            v_287 = v_15 * 64u;
            v_288 = v_287 + v_284;
            v_289 = gp.m;
            v_290 = v_286 < v_289;
            if (v_290) {
                v_291 = gp.n;
                v_292 = v_288 < v_291;
                sc_6 = v_292;
            } else {
                sc_6 = v_290;
            }
            if (sc_6) {
                v_293 = v_283 / 32u;
                v_294 = v_293 * 2u;
                v_295 = v_284 / 32u;
                v_296 = v_294 + v_295;
                v_297 = v_296 * 1024u;
                v_298 = v_283 % 32u;
                v_299 = v_298 * 32u;
                v_300 = v_297 + v_299;
                v_301 = v_284 % 32u;
                v_302 = v_300 + v_301;
                v_303 = Cs[v_302];
                v_304 = gp.ldc;
                v_305 = v_286 * v_304;
                v_306 = v_37 + v_305;
                v_307 = v_306 + v_288;
                v_308 = gp.alpha;
                v_309 = v_308 * v_303;
                v_310 = gp.beta;
                v_311 = v_310 != 0.0f;
                if (v_311) {
                    v_312 = v_307 * 4u;
                    v_313 = v_312 >> 2u;
                    v_314 = GC.data[v_313];
                    v_315 = as_type<float>(v_314);
                    v_316 = v_310 * v_315;
                    v_317 = v_309 + v_316;
                    v_318 = v_317;
                } else {
                    v_318 = v_309;
                }
                v_319 = gp.hasBias;
                v_320 = v_319 != 0u;
                if (v_320) {
                    v_321 = gp.biasOff;
                    v_322 = gp.biasRow;
                    v_323 = v_322 != 0u;
                    if (v_323) {
                        cond_6 = v_286;
                    } else {
                        cond_6 = v_288;
                    }
                    v_324 = v_321 + cond_6;
                    v_325 = v_324 * 4u;
                    v_326 = v_325 >> 2u;
                    v_327 = GBias.data[v_326];
                    v_328 = as_type<float>(v_327);
                    v_329 = v_318 + v_328;
                    v_330 = v_329;
                } else {
                    v_330 = v_318;
                }
                v_331 = gp.act;
                v_332 = v_331 != 255u;
                if (v_332) {
                    v_333 = gp.p0;
                    v_334 = gp.p1;
                    while (true) {
                        switch (v_331) {
                        default:
                        {
                            ApplyUnary_ret_1 = ApplyUnary_ret;
                            ApplyUnary_returned = false;
                            break;
                        }
                        case 1u:
                        {
                            v_335 = as_type<uint>(v_330);
                            v_336 = v_335 ^ 2147483648u;
                            v_337 = as_type<float>(v_336);
                            ApplyUnary_ret_1 = v_337;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 2u:
                        {
                            v_338 = as_type<uint>(v_330);
                            v_339 = v_338 & 2147483647u;
                            v_340 = as_type<float>(v_339);
                            ApplyUnary_ret_1 = v_340;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 3u:
                        {
                            v_341 = sqrt(v_330);
                            ApplyUnary_ret_1 = v_341;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 4u:
                        {
                            v_342 = 1.0f / v_330;
                            ApplyUnary_ret_1 = v_342;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 5u:
                        {
                            v_343 = exp(v_330);
                            ApplyUnary_ret_1 = v_343;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 6u:
                        {
                            v_344 = log(v_330);
                            ApplyUnary_ret_1 = v_344;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 7u:
                        {
                            v_345 = abs(v_330);
                            v_346 = min(v_345, 20.0f);
                            v_347 = ((-2.0f)) * v_346;
                            v_348 = exp(v_347);
                            v_349 = 1.0f - v_348;
                            v_350 = 1.0f + v_348;
                            v_351 = v_349 / v_350;
                            v_352 = v_330 < 0.0f;
                            if (v_352) {
                                v_353 = -v_351;
                                cond_7 = v_353;
                            } else {
                                v_354 = as_type<uint>(v_330);
                                v_355 = v_354 & 2139095040u;
                                v_356 = v_355 == 2139095040u;
                                if (v_356) {
                                    v_357 = v_354 & 8388607u;
                                    v_358 = v_357 != 0u;
                                    sc_7 = v_358;
                                } else {
                                    sc_7 = v_356;
                                }
                                if (sc_7) {
                                    cond_8 = v_330;
                                } else {
                                    cond_8 = v_351;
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
                                v_359 = abs(v_330);
                                v_360 = v_359 >= 3.9f;
                                if (v_360) {
                                    v_361 = v_330 < 0.0f;
                                    if (v_361) {
                                        cond_9 = (-1.0f);
                                    } else {
                                        cond_9 = 1.0f;
                                    }
                                    ErfF_ret = cond_9;
                                    break;
                                }
                                v_362 = v_359 * v_359;
                                v_363 = 2.0f * v_362;
                                t = v_359;
                                s_1 = v_359;
                                n = 0u;
                                while (true) {
                                    v_364 = n < 80u;
                                    if (!(v_364)) {
                                        s_2 = s_1;
                                        break;
                                    }
                                    v_365 = t * v_363;
                                    t_1 = n;
                                    v_366 = kErfInv[t_1];
                                    v_367 = v_365 * v_366;
                                    v_368 = s_1 + v_367;
                                    v_369 = v_368 * (1e-08f);
                                    v_370 = v_367 < v_369;
                                    if (v_370) {
                                        s_2 = v_368;
                                        break;
                                    }
                                    v_371 = n + 1u;
                                    t = v_367;
                                    s_1 = v_368;
                                    n = v_371;
                                }
                                v_372 = -v_362;
                                v_373 = exp(v_372);
                                v_374 = 1.1283792f * v_373;
                                v_375 = v_374 * s_2;
                                v_376 = v_330 < 0.0f;
                                if (v_376) {
                                    v_377 = -v_375;
                                    cond_10 = v_377;
                                } else {
                                    cond_10 = v_375;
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
                            v_378 = -v_330;
                            v_379 = exp(v_378);
                            v_380 = 1.0f + v_379;
                            v_381 = 1.0f / v_380;
                            ApplyUnary_ret_1 = v_381;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 10u:
                        {
                            v_382 = as_type<uint>(v_330);
                            v_383 = v_382 & 2139095040u;
                            v_384 = v_383 == 2139095040u;
                            if (v_384) {
                                v_385 = v_382 & 8388607u;
                                v_386 = v_385 != 0u;
                                sc_8 = v_386;
                            } else {
                                sc_8 = v_384;
                            }
                            if (sc_8) {
                                cond_11 = v_330;
                            } else {
                                v_387 = max(v_330, 0.0f);
                                cond_11 = v_387;
                            }
                            ApplyUnary_ret_1 = cond_11;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 11u:
                        {
                            v_388 = v_330 * 0.70710677f;
                            while (true) {
                                v_389 = abs(v_388);
                                v_390 = v_389 >= 3.9f;
                                if (v_390) {
                                    v_391 = v_388 < 0.0f;
                                    if (v_391) {
                                        cond_12 = (-1.0f);
                                    } else {
                                        cond_12 = 1.0f;
                                    }
                                    ErfF_ret_1 = cond_12;
                                    break;
                                }
                                v_392 = v_389 * v_389;
                                v_393 = 2.0f * v_392;
                                t_2 = v_389;
                                s_3 = v_389;
                                n_1 = 0u;
                                while (true) {
                                    v_394 = n_1 < 80u;
                                    if (!(v_394)) {
                                        s_4 = s_3;
                                        break;
                                    }
                                    v_395 = t_2 * v_393;
                                    t_3 = n_1;
                                    v_396 = kErfInv[t_3];
                                    v_397 = v_395 * v_396;
                                    v_398 = s_3 + v_397;
                                    v_399 = v_398 * (1e-08f);
                                    v_400 = v_397 < v_399;
                                    if (v_400) {
                                        s_4 = v_398;
                                        break;
                                    }
                                    v_401 = n_1 + 1u;
                                    t_2 = v_397;
                                    s_3 = v_398;
                                    n_1 = v_401;
                                }
                                v_402 = -v_392;
                                v_403 = exp(v_402);
                                v_404 = 1.1283792f * v_403;
                                v_405 = v_404 * s_4;
                                v_406 = v_388 < 0.0f;
                                if (v_406) {
                                    v_407 = -v_405;
                                    cond_13 = v_407;
                                } else {
                                    cond_13 = v_405;
                                }
                                ErfF_ret_1 = cond_13;
                                break;
                            }
                            v_408 = 1.0f + ErfF_ret_1;
                            v_409 = v_330 * 0.5f;
                            v_410 = v_409 * v_408;
                            ApplyUnary_ret_1 = v_410;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 12u:
                        {
                            v_411 = v_330 * v_330;
                            v_412 = v_411 * v_330;
                            v_413 = 0.044715f * v_412;
                            v_414 = v_330 + v_413;
                            v_415 = 0.7978846f * v_414;
                            v_416 = abs(v_415);
                            v_417 = min(v_416, 20.0f);
                            v_418 = ((-2.0f)) * v_417;
                            v_419 = exp(v_418);
                            v_420 = 1.0f - v_419;
                            v_421 = 1.0f + v_419;
                            v_422 = v_420 / v_421;
                            v_423 = v_415 < 0.0f;
                            if (v_423) {
                                v_424 = -v_422;
                                cond_14 = v_424;
                            } else {
                                v_425 = as_type<uint>(v_415);
                                v_426 = v_425 & 2139095040u;
                                v_427 = v_426 == 2139095040u;
                                if (v_427) {
                                    v_428 = v_425 & 8388607u;
                                    v_429 = v_428 != 0u;
                                    sc_9 = v_429;
                                } else {
                                    sc_9 = v_427;
                                }
                                if (sc_9) {
                                    cond_15 = v_415;
                                } else {
                                    cond_15 = v_422;
                                }
                                cond_14 = cond_15;
                            }
                            v_430 = 1.0f + cond_14;
                            v_431 = 0.5f * v_330;
                            v_432 = v_431 * v_430;
                            ApplyUnary_ret_1 = v_432;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 13u:
                        {
                            v_433 = -v_330;
                            v_434 = exp(v_433);
                            v_435 = 1.0f + v_434;
                            v_436 = v_330 / v_435;
                            ApplyUnary_ret_1 = v_436;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 14u:
                        {
                            v_437 = v_333 * v_330;
                            v_438 = v_437 + v_334;
                            v_439 = min(1.0f, v_438);
                            v_440 = max(0.0f, v_439);
                            ApplyUnary_ret_1 = v_440;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 15u:
                        {
                            v_441 = precise::divide(v_330, 6.0f);
                            v_442 = v_441 + 0.5f;
                            v_443 = min(1.0f, v_442);
                            v_444 = max(0.0f, v_443);
                            v_445 = v_330 * v_444;
                            ApplyUnary_ret_1 = v_445;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 16u:
                        {
                            v_446 = max(v_330, v_333);
                            v_447 = min(v_446, v_334);
                            ApplyUnary_ret_1 = v_447;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 17u:
                        {
                            v_448 = v_330 >= 0.0f;
                            if (v_448) {
                                cond_16 = v_330;
                            } else {
                                v_449 = v_333 * v_330;
                                cond_16 = v_449;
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
                        ApplyUnary_ret_2 = v_330;
                        break;
                    }
                    ApplyUnary_ret_3 = ApplyUnary_ret_2;
                    v_450 = ApplyUnary_ret_2;
                } else {
                    ApplyUnary_ret_3 = ApplyUnary_ret;
                    v_450 = v_330;
                }
                v_451 = v_307 * 4u;
                v_452 = v_451 >> 2u;
                v_453 = as_type<uint>(v_450);
                GC.data[v_452] = v_453;
                ApplyUnary_ret_4 = ApplyUnary_ret_3;
            } else {
                ApplyUnary_ret_4 = ApplyUnary_ret;
            }
            v_454 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_4;
            i_1 = v_454;
        }
        break;
    }
    return;
}

