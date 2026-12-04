// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct AttnParams_mem {
    uint flags;
    uint batch;
    uint heads;
    uint kvHeads;
    uint qlen;
    uint klen;
    uint hd;
    float scale;
    int causalOff;
    uint klOff;
    uint qo;
    uint qbs;
    uint qhs;
    uint qrs;
    uint ko;
    uint kbs;
    uint khs;
    uint krs;
    uint vo;
    uint vbs;
    uint vhs;
    uint vrs;
    uint oo;
    uint obs;
    uint ohs;
    uint ors;
    uint mo;
    uint mbs;
    uint mhs;
    uint mrs;
    uint rangeKeys;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};
struct CoopMatrix_float_16x16_Acc {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_half_16x16_A {
    simdgroup_matrix<half, 8, 8> t[4];
};
struct CoopMatrix_half_16x16_B {
    simdgroup_matrix<half, 8, 8> t[4];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(AttnParams_mem) == 128, "AttnParams_mem size");
static_assert(__builtin_offsetof(AttnParams_mem, flags) == 0, "AttnParams_mem.flags offset");
static_assert(__builtin_offsetof(AttnParams_mem, batch) == 4, "AttnParams_mem.batch offset");
static_assert(__builtin_offsetof(AttnParams_mem, heads) == 8, "AttnParams_mem.heads offset");
static_assert(__builtin_offsetof(AttnParams_mem, kvHeads) == 12, "AttnParams_mem.kvHeads offset");
static_assert(__builtin_offsetof(AttnParams_mem, qlen) == 16, "AttnParams_mem.qlen offset");
static_assert(__builtin_offsetof(AttnParams_mem, klen) == 20, "AttnParams_mem.klen offset");
static_assert(__builtin_offsetof(AttnParams_mem, hd) == 24, "AttnParams_mem.hd offset");
static_assert(__builtin_offsetof(AttnParams_mem, scale) == 28, "AttnParams_mem.scale offset");
static_assert(__builtin_offsetof(AttnParams_mem, causalOff) == 32, "AttnParams_mem.causalOff offset");
static_assert(__builtin_offsetof(AttnParams_mem, klOff) == 36, "AttnParams_mem.klOff offset");
static_assert(__builtin_offsetof(AttnParams_mem, qo) == 40, "AttnParams_mem.qo offset");
static_assert(__builtin_offsetof(AttnParams_mem, qbs) == 44, "AttnParams_mem.qbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, qhs) == 48, "AttnParams_mem.qhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, qrs) == 52, "AttnParams_mem.qrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ko) == 56, "AttnParams_mem.ko offset");
static_assert(__builtin_offsetof(AttnParams_mem, kbs) == 60, "AttnParams_mem.kbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, khs) == 64, "AttnParams_mem.khs offset");
static_assert(__builtin_offsetof(AttnParams_mem, krs) == 68, "AttnParams_mem.krs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vo) == 72, "AttnParams_mem.vo offset");
static_assert(__builtin_offsetof(AttnParams_mem, vbs) == 76, "AttnParams_mem.vbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vhs) == 80, "AttnParams_mem.vhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vrs) == 84, "AttnParams_mem.vrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, oo) == 88, "AttnParams_mem.oo offset");
static_assert(__builtin_offsetof(AttnParams_mem, obs) == 92, "AttnParams_mem.obs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ohs) == 96, "AttnParams_mem.ohs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ors) == 100, "AttnParams_mem.ors offset");
static_assert(__builtin_offsetof(AttnParams_mem, mo) == 104, "AttnParams_mem.mo offset");
static_assert(__builtin_offsetof(AttnParams_mem, mbs) == 108, "AttnParams_mem.mbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, mhs) == 112, "AttnParams_mem.mhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, mrs) == 116, "AttnParams_mem.mrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, rangeKeys) == 120, "AttnParams_mem.rangeKeys offset");
static_assert(__builtin_offsetof(AttnParams_mem, gridX) == 124, "AttnParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

CoopMatrix_float_16x16_Acc coopZero_CoopMatrix_float_16x16_Acc()
{
    CoopMatrix_float_16x16_Acc r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    return r;
}

CoopMatrix_half_16x16_A coopZero_CoopMatrix_half_16x16_A()
{
    CoopMatrix_half_16x16_A r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<half, 8, 8>(half(0.0f));
    return r;
}

CoopMatrix_half_16x16_B coopZero_CoopMatrix_half_16x16_B()
{
    CoopMatrix_half_16x16_B r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<half, 8, 8>(half(0.0f));
    return r;
}

kernel void AttnCoopF16(
    constant AttnParams_mem& ap [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AQ [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AK [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AV [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& AM [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& AKL [[buffer(6)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(7)]],
    uint3 AttnCoopF16_gid_in [[threadgroup_position_in_grid]],
    uint3 AttnCoopF16_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<half, 4608> Qs;
    threadgroup array<half, 2304> Ks;
    threadgroup array<half, 2304> Vs;
    threadgroup array<float, 2560> Ss;
    threadgroup array<half, 2560> Ps;
    threadgroup array<float, 1024> Os;
    thread uint3 AttnCoopF16_gid = uint3(AttnCoopF16_gid_in);
    thread uint3 AttnCoopF16_tid = uint3(AttnCoopF16_tid_in);
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
    CoopMatrix_float_16x16_Acc o2;
    CoopMatrix_float_16x16_Acc o3;
    CoopMatrix_float_16x16_Acc s0;
    CoopMatrix_float_16x16_Acc s1;
    CoopMatrix_half_16x16_A qa;
    CoopMatrix_half_16x16_B kb0;
    CoopMatrix_half_16x16_B kb1;
    CoopMatrix_half_16x16_A pa;
    CoopMatrix_half_16x16_B v0;
    CoopMatrix_half_16x16_B v1;
    CoopMatrix_half_16x16_B v2;
    CoopMatrix_half_16x16_B v3;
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
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    uint v_25;
    bool v_26;
    uint v_27;
    bool v_28;
    uint v_29;
    bool v_30;
    uint v_31;
    bool v_32;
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
    uint i;
    bool v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    bool v_49;
    uint v_50;
    bool v_51;
    bool sc;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint bits;
    float2 v_72;
    float v_73;
    half v_74;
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
    int v_88;
    int v_89;
    int v_90;
    uint v_91;
    uint v_92;
    uint lim;
    int v_93;
    int v_94;
    int v_95;
    int v_96;
    int v_97;
    uint v_98;
    uint v_99;
    uint lim_1;
    bool v_100;
    uint lim_2;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    float rowMax;
    bool bad;
    float lsum;
    uint pass;
    bool v_111;
    float rowMax_1;
    bool bad_1;
    float lsum_1;
    uint kt;
    bool v_112;
    uint i_1;
    bool v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    bool v_117;
    uint v_118;
    bool v_119;
    bool sc_1;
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
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    bool v_140;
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
    uint vbits;
    uint kbits;
    uint vbits_1;
    float2 v_161;
    float v_162;
    half v_163;
    uint v_164;
    uint v_165;
    float2 v_166;
    float v_167;
    half v_168;
    uint v_169;
    uint kk;
    bool v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    CoopMatrix_half_16x16_A v_174;
    CoopMatrix_half_16x16_B v_175;
    CoopMatrix_half_16x16_A v_176;
    CoopMatrix_half_16x16_B v_177;
    CoopMatrix_float_16x16_Acc v_178;
    CoopMatrix_float_16x16_Acc v_179;
    uint v_180;
    CoopMatrix_half_16x16_B v_181;
    CoopMatrix_half_16x16_A v_182;
    CoopMatrix_half_16x16_B v_183;
    CoopMatrix_float_16x16_Acc v_184;
    CoopMatrix_float_16x16_Acc v_185;
    uint v_186;
    uint v_187;
    CoopMatrix_float_16x16_Acc v_188;
    uint v_189;
    CoopMatrix_float_16x16_Acc v_190;
    float rowMax_2;
    bool bad_2;
    float lsum_2;
    uint j;
    bool v_191;
    uint v_192;
    bool v_193;
    uint v_194;
    uint v_195;
    float v_196;
    float v_197;
    float v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    float v_203;
    float v_204;
    float s;
    uint v_205;
    uint v_206;
    bool v_207;
    uint v_208;
    bool v_209;
    bool sc_2;
    bool sc_3;
    bool v_210;
    float rowMax_3;
    bool bad_3;
    float p;
    bool v_211;
    bool v_212;
    float v_213;
    float rowMax_4;
    float p_1;
    float v_214;
    float v_215;
    float rowMax_5;
    float p_2;
    float rowMax_6;
    bool bad_4;
    float p_3;
    bool v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    bool v_221;
    uint v_222;
    uint FloatToHalf_ret;
    bool v_223;
    uint v_224;
    bool v_225;
    uint v_226;
    bool v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    bool v_239;
    bool sc_4;
    bool v_240;
    uint v_241;
    bool v_242;
    bool sc_5;
    uint v_243;
    uint q;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    bool v_251;
    bool sc_6;
    bool v_252;
    uint v_253;
    bool v_254;
    bool sc_7;
    uint v_255;
    uint q_1;
    uint v_256;
    float2 v_257;
    float v_258;
    half v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    bool v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    float v_271;
    float HalfToFloat_ret;
    bool v_272;
    bool v_273;
    float v_274;
    float v_275;
    float v_276;
    uint v_277;
    uint v_278;
    float v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    float v_285;
    float v_286;
    float lsum_3;
    uint v_287;
    bool v_288;
    uint kk_1;
    bool v_289;
    uint v_290;
    uint v_291;
    CoopMatrix_half_16x16_A v_292;
    uint v_293;
    CoopMatrix_half_16x16_B v_294;
    CoopMatrix_half_16x16_A v_295;
    CoopMatrix_half_16x16_B v_296;
    CoopMatrix_float_16x16_Acc v_297;
    CoopMatrix_float_16x16_Acc v_298;
    uint v_299;
    CoopMatrix_half_16x16_B v_300;
    CoopMatrix_half_16x16_A v_301;
    CoopMatrix_half_16x16_B v_302;
    CoopMatrix_float_16x16_Acc v_303;
    CoopMatrix_float_16x16_Acc v_304;
    uint v_305;
    CoopMatrix_half_16x16_B v_306;
    CoopMatrix_half_16x16_A v_307;
    CoopMatrix_half_16x16_B v_308;
    CoopMatrix_float_16x16_Acc v_309;
    CoopMatrix_float_16x16_Acc v_310;
    uint v_311;
    CoopMatrix_half_16x16_B v_312;
    CoopMatrix_half_16x16_A v_313;
    CoopMatrix_half_16x16_B v_314;
    CoopMatrix_float_16x16_Acc v_315;
    CoopMatrix_float_16x16_Acc v_316;
    uint v_317;
    uint v_318;
    bool v_319;
    uint v_320;
    float v_321;
    float v_322;
    uint cond;
    uint v_323;
    bool sc_8;
    bool v_324;
    uint v_325;
    bool v_326;
    bool sc_9;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_327;
    uint v_328;
    float v_329;
    float v_330;
    bool v_331;
    uint v_332;
    bool v_333;
    bool sc_10;
    uint v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    bool v_354;
    bool sc_11;
    bool v_355;
    bool sc_12;
    float cond_1;
    bool v_356;
    float cond_2;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint n;
    bool v_364;
    bool v_365;
    uint v_366;
    CoopMatrix_float_16x16_Acc v_367;
    bool v_368;
    uint v_369;
    CoopMatrix_float_16x16_Acc v_370;
    bool v_371;
    uint v_372;
    CoopMatrix_float_16x16_Acc v_373;
    bool v_374;
    uint v_375;
    CoopMatrix_float_16x16_Acc v_376;
    uint e;
    bool v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    bool v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    float v_388;
    uint v_389;
    float v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    float cond_3;
    bool v_400;
    float cond_4;
    float cond_5;
    float v_401;
    float cond_6;
    bool v_402;
    float cond_7;
    float cond_8;
    float v_403;
    uint v_404;
    uint v_405;
    uint v_406;
    uint v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    bool v_412;
    uint v_413;
    uint FloatToHalf_ret_1;
    bool v_414;
    uint v_415;
    bool v_416;
    uint v_417;
    bool v_418;
    uint v_419;
    uint v_420;
    uint v_421;
    uint v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    uint v_426;
    uint v_427;
    uint v_428;
    uint v_429;
    bool v_430;
    bool sc_13;
    bool v_431;
    uint v_432;
    bool v_433;
    bool sc_14;
    uint v_434;
    uint q_2;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    bool v_442;
    bool sc_15;
    bool v_443;
    uint v_444;
    bool v_445;
    bool sc_16;
    uint v_446;
    uint q_3;
    uint v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    uint v_451;
    bool v_452;
    uint v_453;
    uint FloatToHalf_ret_2;
    bool v_454;
    uint v_455;
    bool v_456;
    uint v_457;
    bool v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    uint v_469;
    bool v_470;
    bool sc_17;
    bool v_471;
    uint v_472;
    bool v_473;
    bool sc_18;
    uint v_474;
    uint q_4;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    uint v_479;
    uint v_480;
    uint v_481;
    bool v_482;
    bool sc_19;
    bool v_483;
    uint v_484;
    bool v_485;
    bool sc_20;
    uint v_486;
    uint q_5;
    uint v_487;
    uint v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = AttnCoopF16_gid;
    v_2 = AttnCoopF16_tid;
    v_3 = v_2.x;
    while (true) {
        v_4 = v_1.y;
        v_5 = ap.gridX;
        v_6 = v_4 * v_5;
        v_7 = v_1.x;
        v_8 = v_6 + v_7;
        v_9 = ap.qlen;
        v_10 = v_9 + 64u;
        v_11 = v_10 - 1u;
        v_12 = v_11 / 64u;
        v_13 = v_8 % v_12;
        v_14 = v_8 / v_12;
        v_15 = ap.heads;
        v_16 = v_14 % v_15;
        v_17 = v_14 / v_15;
        v_18 = ap.batch;
        v_19 = v_17 % v_18;
        v_20 = v_17 / v_18;
        v_21 = ap.flags;
        v_22 = v_21 >> 8u;
        v_23 = v_22 & 255u;
        v_24 = v_20 >= v_23;
        if (v_24) {
            break;
        }
        v_25 = v_21 & 4u;
        v_26 = v_25 != 0u;
        v_27 = v_21 & 8u;
        v_28 = v_27 != 0u;
        v_29 = v_21 & 16u;
        v_30 = v_29 != 0u;
        v_31 = v_21 & 32u;
        v_32 = v_31 != 0u;
        v_33 = v_3 / 32u;
        v_34 = v_3 % 32u;
        v_35 = v_34 & 15u;
        v_36 = v_34 >> 4u;
        v_37 = v_33 * 16u;
        v_38 = v_37 + v_35;
        v_39 = v_13 * 64u;
        v_40 = v_39 + v_38;
        v_41 = v_40 < v_9;
        v_42 = ap.kvHeads;
        v_43 = v_15 / v_42;
        v_44 = v_16 / v_43;
        i = v_3;
        while (true) {
            v_45 = i < 4096u;
            if (!(v_45)) {
                break;
            }
            v_46 = i / 64u;
            v_47 = i % 64u;
            v_48 = v_39 + v_46;
            v_49 = v_48 < v_9;
            if (v_49) {
                v_50 = ap.hd;
                v_51 = v_47 < v_50;
                sc = v_51;
            } else {
                sc = v_49;
            }
            if (sc) {
                v_52 = ap.qo;
                v_53 = ap.qbs;
                v_54 = v_19 * v_53;
                v_55 = v_52 + v_54;
                v_56 = ap.qhs;
                v_57 = v_16 * v_56;
                v_58 = v_55 + v_57;
                v_59 = ap.qrs;
                v_60 = v_48 * v_59;
                v_61 = v_58 + v_60;
                v_62 = v_61 + v_47;
                while (true) {
                    v_63 = v_62 >> 1u;
                    v_64 = v_63 * 4u;
                    v_65 = v_64 >> 2u;
                    v_66 = AQ.data[v_65];
                    v_67 = v_62 & 1u;
                    v_68 = v_67 * 16u;
                    v_69 = v_68 & 31u;
                    v_70 = v_66 >> ((v_69 & 31u));
                    v_71 = v_70 & 65535u;
                    break;
                }
                bits = v_71;
            } else {
                bits = 0u;
            }
            v_72 = float2(as_type<half2>(bits));
            v_73 = v_72.x;
            v_74 = half(v_73);
            v_75 = v_46 * 72u;
            v_76 = v_75 + v_47;
            Qs[v_76] = v_74;
            v_77 = i + 128u;
            i = v_77;
        }
        v_78 = ap.rangeKeys;
        v_79 = v_20 * v_78;
        v_80 = ap.klen;
        v_81 = v_79 + v_78;
        v_82 = min(v_80, v_81);
        if (v_28) {
            v_83 = ap.klOff;
            v_84 = v_83 + v_19;
            v_85 = v_84 * 4u;
            v_86 = v_85 >> 2u;
            v_87 = AKL.data[v_86];
            v_88 = as_type<int>(v_87);
            v_89 = int(v_80);
            v_90 = clamp(v_88, 0, v_89);
            v_91 = uint(v_90);
            v_92 = min(v_82, v_91);
            lim = v_92;
        } else {
            lim = v_82;
        }
        if (v_30) {
            v_93 = int(v_40);
            v_94 = ap.causalOff;
            v_95 = v_93 + v_94;
            v_96 = v_95 + 1;
            v_97 = max(v_96, 0);
            v_98 = uint(v_97);
            v_99 = min(lim, v_98);
            lim_1 = v_99;
        } else {
            lim_1 = lim;
        }
        v_100 = !v_41;
        if (v_100) {
            lim_2 = 0u;
        } else {
            lim_2 = lim_1;
        }
        v_101 = ap.mo;
        v_102 = ap.mbs;
        v_103 = v_19 * v_102;
        v_104 = v_101 + v_103;
        v_105 = ap.mhs;
        v_106 = v_16 * v_105;
        v_107 = v_104 + v_106;
        v_108 = ap.mrs;
        v_109 = v_40 * v_108;
        v_110 = v_107 + v_109;
        o0 = coopZero_CoopMatrix_float_16x16_Acc();
        o1 = coopZero_CoopMatrix_float_16x16_Acc();
        o2 = coopZero_CoopMatrix_float_16x16_Acc();
        o3 = coopZero_CoopMatrix_float_16x16_Acc();
        rowMax = as_type<float>(4286578688u);
        bad = false;
        lsum = 0.0f;
        pass = 0u;
        while (true) {
            v_111 = pass < 2u;
            if (!(v_111)) {
                break;
            }
            rowMax_1 = rowMax;
            bad_1 = bad;
            lsum_1 = lsum;
            kt = v_79;
            while (true) {
                v_112 = kt < v_82;
                if (!(v_112)) {
                    break;
                }
                i_1 = v_3;
                while (true) {
                    v_113 = i_1 < 2048u;
                    if (!(v_113)) {
                        break;
                    }
                    v_114 = i_1 / 64u;
                    v_115 = i_1 % 64u;
                    v_116 = kt + v_114;
                    v_117 = v_116 < v_82;
                    if (v_117) {
                        v_118 = ap.hd;
                        v_119 = v_115 < v_118;
                        sc_1 = v_119;
                    } else {
                        sc_1 = v_117;
                    }
                    if (sc_1) {
                        v_120 = ap.ko;
                        v_121 = ap.kbs;
                        v_122 = v_19 * v_121;
                        v_123 = v_120 + v_122;
                        v_124 = ap.khs;
                        v_125 = v_44 * v_124;
                        v_126 = v_123 + v_125;
                        v_127 = ap.krs;
                        v_128 = v_116 * v_127;
                        v_129 = v_126 + v_128;
                        v_130 = v_129 + v_115;
                        while (true) {
                            v_131 = v_130 >> 1u;
                            v_132 = v_131 * 4u;
                            v_133 = v_132 >> 2u;
                            v_134 = AK.data[v_133];
                            v_135 = v_130 & 1u;
                            v_136 = v_135 * 16u;
                            v_137 = v_136 & 31u;
                            v_138 = v_134 >> ((v_137 & 31u));
                            v_139 = v_138 & 65535u;
                            break;
                        }
                        v_140 = pass == 1u;
                        if (v_140) {
                            v_141 = ap.vo;
                            v_142 = ap.vbs;
                            v_143 = v_19 * v_142;
                            v_144 = v_141 + v_143;
                            v_145 = ap.vhs;
                            v_146 = v_44 * v_145;
                            v_147 = v_144 + v_146;
                            v_148 = ap.vrs;
                            v_149 = v_116 * v_148;
                            v_150 = v_147 + v_149;
                            v_151 = v_150 + v_115;
                            while (true) {
                                v_152 = v_151 >> 1u;
                                v_153 = v_152 * 4u;
                                v_154 = v_153 >> 2u;
                                v_155 = AV.data[v_154];
                                v_156 = v_151 & 1u;
                                v_157 = v_156 * 16u;
                                v_158 = v_157 & 31u;
                                v_159 = v_155 >> ((v_158 & 31u));
                                v_160 = v_159 & 65535u;
                                break;
                            }
                            vbits = v_160;
                        } else {
                            vbits = 0u;
                        }
                        kbits = v_139;
                        vbits_1 = vbits;
                    } else {
                        kbits = 0u;
                        vbits_1 = 0u;
                    }
                    v_161 = float2(as_type<half2>(kbits));
                    v_162 = v_161.x;
                    v_163 = half(v_162);
                    v_164 = v_114 * 72u;
                    v_165 = v_164 + v_115;
                    Ks[v_165] = v_163;
                    v_166 = float2(as_type<half2>(vbits_1));
                    v_167 = v_166.x;
                    v_168 = half(v_167);
                    Vs[v_165] = v_168;
                    v_169 = i_1 + 128u;
                    i_1 = v_169;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                s0 = coopZero_CoopMatrix_float_16x16_Acc();
                s1 = coopZero_CoopMatrix_float_16x16_Acc();
                kk = 0u;
                while (true) {
                    v_170 = kk < 4u;
                    if (!(v_170)) {
                        break;
                    }
                    qa = coopZero_CoopMatrix_half_16x16_A();
                    v_171 = v_37 * 72u;
                    v_172 = kk * 16u;
                    v_173 = v_171 + v_172;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_174.t[i1 * 2 + j2], &(Qs[v_173]) + (i1 * 8) * 72u + j2 * 8, ulong(72u));
                        }
                    }
                    qa = v_174;
                    kb0 = coopZero_CoopMatrix_half_16x16_B();
                    for (uint i3 = 0; i3 < 2; i3++) {
                        for (uint j4 = 0; j4 < 2; j4++) {
                            simdgroup_load(v_175.t[i3 * 2 + j4], &(Ks[v_172]) + (j4 * 8) * 72u + i3 * 8, ulong(72u), ulong2(0, 0), true);
                        }
                    }
                    kb0 = v_175;
                    v_176 = qa;
                    v_177 = kb0;
                    v_178 = s0;
                    for (uint i5 = 0; i5 < 2; i5++) {
                        for (uint j6 = 0; j6 < 2; j6++) {
                            auto acc = v_178.t[i5 * 2 + j6];
                            for (uint k7 = 0; k7 < 2; k7++) simdgroup_multiply_accumulate(acc, v_176.t[i5 * 2 + k7], v_177.t[k7 * 2 + j6], acc);
                            v_179.t[i5 * 2 + j6] = acc;
                        }
                    }
                    s0 = v_179;
                    kb1 = coopZero_CoopMatrix_half_16x16_B();
                    v_180 = 1152u + v_172;
                    for (uint i8 = 0; i8 < 2; i8++) {
                        for (uint j9 = 0; j9 < 2; j9++) {
                            simdgroup_load(v_181.t[i8 * 2 + j9], &(Ks[v_180]) + (j9 * 8) * 72u + i8 * 8, ulong(72u), ulong2(0, 0), true);
                        }
                    }
                    kb1 = v_181;
                    v_182 = qa;
                    v_183 = kb1;
                    v_184 = s1;
                    for (uint i10 = 0; i10 < 2; i10++) {
                        for (uint j11 = 0; j11 < 2; j11++) {
                            auto acc = v_184.t[i10 * 2 + j11];
                            for (uint k12 = 0; k12 < 2; k12++) simdgroup_multiply_accumulate(acc, v_182.t[i10 * 2 + k12], v_183.t[k12 * 2 + j11], acc);
                            v_185.t[i10 * 2 + j11] = acc;
                        }
                    }
                    s1 = v_185;
                    v_186 = kk + 1u;
                    kk = v_186;
                }
                v_187 = v_37 * 40u;
                v_188 = s0;
                for (uint i13 = 0; i13 < 2; i13++) {
                    for (uint j14 = 0; j14 < 2; j14++) {
                        simdgroup_store(v_188.t[i13 * 2 + j14], &(Ss[v_187]) + (i13 * 8) * 40u + j14 * 8, ulong(40u));
                    }
                }
                v_189 = v_187 + 16u;
                v_190 = s1;
                for (uint i15 = 0; i15 < 2; i15++) {
                    for (uint j16 = 0; j16 < 2; j16++) {
                        simdgroup_store(v_190.t[i15 * 2 + j16], &(Ss[v_189]) + (i15 * 8) * 40u + j16 * 8, ulong(40u));
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                rowMax_2 = rowMax_1;
                bad_2 = bad_1;
                lsum_2 = lsum_1;
                j = v_36;
                while (true) {
                    v_191 = j < 32u;
                    if (!(v_191)) {
                        break;
                    }
                    v_192 = kt + j;
                    v_193 = v_192 < lim_2;
                    if (v_193) {
                        v_194 = v_38 * 40u;
                        v_195 = v_194 + j;
                        v_196 = Ss[v_195];
                        v_197 = ap.scale;
                        v_198 = v_196 * v_197;
                        if (v_26) {
                            v_199 = v_110 + v_192;
                            v_200 = v_199 * 4u;
                            v_201 = v_200 >> 2u;
                            v_202 = AM.data[v_201];
                            v_203 = as_type<float>(v_202);
                            v_204 = v_198 + v_203;
                            s = v_204;
                        } else {
                            s = v_198;
                        }
                        v_205 = as_type<uint>(s);
                        v_206 = v_205 & 2139095040u;
                        v_207 = v_206 == 2139095040u;
                        if (v_207) {
                            v_208 = v_205 & 8388607u;
                            v_209 = v_208 != 0u;
                            sc_2 = v_209;
                        } else {
                            sc_2 = v_207;
                        }
                        if (sc_2) {
                            sc_3 = sc_2;
                        } else {
                            v_210 = v_205 == 2139095040u;
                            sc_3 = v_210;
                        }
                        if (sc_3) {
                            rowMax_3 = rowMax_2;
                            bad_3 = true;
                            p = 0.0f;
                        } else {
                            v_211 = v_205 != 4286578688u;
                            if (v_211) {
                                v_212 = pass == 0u;
                                if (v_212) {
                                    v_213 = max(rowMax_2, s);
                                    rowMax_4 = v_213;
                                    p_1 = 0.0f;
                                } else {
                                    v_214 = s - rowMax_2;
                                    v_215 = exp(v_214);
                                    rowMax_4 = rowMax_2;
                                    p_1 = v_215;
                                }
                                rowMax_5 = rowMax_4;
                                p_2 = p_1;
                            } else {
                                rowMax_5 = rowMax_2;
                                p_2 = 0.0f;
                            }
                            rowMax_3 = rowMax_5;
                            bad_3 = bad_2;
                            p = p_2;
                        }
                        rowMax_6 = rowMax_3;
                        bad_4 = bad_3;
                        p_3 = p;
                    } else {
                        rowMax_6 = rowMax_2;
                        bad_4 = bad_2;
                        p_3 = 0.0f;
                    }
                    v_216 = pass == 1u;
                    if (v_216) {
                        while (true) {
                            while (true) {
                                v_217 = as_type<uint>(p_3);
                                v_218 = v_217 >> 16u;
                                v_219 = v_218 & 32768u;
                                v_220 = v_217 & 2147483647u;
                                v_221 = v_220 > 2139095040u;
                                if (v_221) {
                                    v_222 = v_219 | 32256u;
                                    FloatToHalf_ret = v_222;
                                    break;
                                }
                                v_223 = v_220 >= 1199566848u;
                                if (v_223) {
                                    v_224 = v_219 | 31744u;
                                    FloatToHalf_ret = v_224;
                                    break;
                                }
                                v_225 = v_220 < 855638017u;
                                if (v_225) {
                                    FloatToHalf_ret = v_219;
                                    break;
                                }
                                v_226 = v_220 >> 23u;
                                v_227 = v_226 < 113u;
                                if (v_227) {
                                    v_228 = v_220 & 8388607u;
                                    v_229 = v_228 | 8388608u;
                                    v_230 = 126u - v_226;
                                    v_231 = v_230 & 31u;
                                    v_232 = v_229 >> ((v_231 & 31u));
                                    v_233 = 1u << ((v_231 & 31u));
                                    v_234 = v_233 - 1u;
                                    v_235 = v_229 & v_234;
                                    v_236 = v_230 - 1u;
                                    v_237 = v_236 & 31u;
                                    v_238 = 1u << ((v_237 & 31u));
                                    v_239 = v_235 > v_238;
                                    if (v_239) {
                                        sc_4 = v_239;
                                    } else {
                                        v_240 = v_235 == v_238;
                                        if (v_240) {
                                            v_241 = v_232 & 1u;
                                            v_242 = v_241 != 0u;
                                            sc_5 = v_242;
                                        } else {
                                            sc_5 = v_240;
                                        }
                                        sc_4 = sc_5;
                                    }
                                    if (sc_4) {
                                        v_243 = v_232 + 1u;
                                        q = v_243;
                                    } else {
                                        q = v_232;
                                    }
                                    v_244 = v_219 | q;
                                    FloatToHalf_ret = v_244;
                                    break;
                                }
                                v_245 = v_220 & 8388607u;
                                v_246 = v_226 - 112u;
                                v_247 = v_246 << 10u;
                                v_248 = v_245 >> 13u;
                                v_249 = v_247 | v_248;
                                v_250 = v_245 & 8191u;
                                v_251 = v_250 > 4096u;
                                if (v_251) {
                                    sc_6 = v_251;
                                } else {
                                    v_252 = v_250 == 4096u;
                                    if (v_252) {
                                        v_253 = v_249 & 1u;
                                        v_254 = v_253 != 0u;
                                        sc_7 = v_254;
                                    } else {
                                        sc_7 = v_252;
                                    }
                                    sc_6 = sc_7;
                                }
                                if (sc_6) {
                                    v_255 = v_249 + 1u;
                                    q_1 = v_255;
                                } else {
                                    q_1 = v_249;
                                }
                                v_256 = v_219 | q_1;
                                FloatToHalf_ret = v_256;
                                break;
                            }
                            break;
                        }
                        v_257 = float2(as_type<half2>(FloatToHalf_ret));
                        v_258 = v_257.x;
                        v_259 = half(v_258);
                        v_260 = v_38 * 40u;
                        v_261 = v_260 + j;
                        Ps[v_261] = v_259;
                        while (true) {
                            while (true) {
                                v_262 = FloatToHalf_ret & 32768u;
                                v_263 = v_262 << 16u;
                                v_264 = FloatToHalf_ret >> 10u;
                                v_265 = v_264 & 31u;
                                v_266 = FloatToHalf_ret & 1023u;
                                v_267 = v_265 == 31u;
                                if (v_267) {
                                    v_268 = v_263 | 2139095040u;
                                    v_269 = v_266 << 13u;
                                    v_270 = v_268 | v_269;
                                    v_271 = as_type<float>(v_270);
                                    HalfToFloat_ret = v_271;
                                    break;
                                }
                                v_272 = v_265 == 0u;
                                if (v_272) {
                                    v_273 = v_266 == 0u;
                                    if (v_273) {
                                        v_274 = as_type<float>(v_263);
                                        HalfToFloat_ret = v_274;
                                        break;
                                    }
                                    v_275 = float(v_266);
                                    v_276 = v_275 * (5.9604645e-08f);
                                    v_277 = as_type<uint>(v_276);
                                    v_278 = v_277 | v_263;
                                    v_279 = as_type<float>(v_278);
                                    HalfToFloat_ret = v_279;
                                    break;
                                }
                                v_280 = v_265 + 112u;
                                v_281 = v_280 << 23u;
                                v_282 = v_263 | v_281;
                                v_283 = v_266 << 13u;
                                v_284 = v_282 | v_283;
                                v_285 = as_type<float>(v_284);
                                HalfToFloat_ret = v_285;
                                break;
                            }
                            break;
                        }
                        v_286 = lsum_2 + HalfToFloat_ret;
                        lsum_3 = v_286;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_287 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_287;
                }
                v_288 = pass == 1u;
                if (v_288) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    kk_1 = 0u;
                    while (true) {
                        v_289 = kk_1 < 2u;
                        if (!(v_289)) {
                            break;
                        }
                        pa = coopZero_CoopMatrix_half_16x16_A();
                        v_290 = kk_1 * 16u;
                        v_291 = v_187 + v_290;
                        for (uint i17 = 0; i17 < 2; i17++) {
                            for (uint j18 = 0; j18 < 2; j18++) {
                                simdgroup_load(v_292.t[i17 * 2 + j18], &(Ps[v_291]) + (i17 * 8) * 40u + j18 * 8, ulong(40u));
                            }
                        }
                        pa = v_292;
                        v0 = coopZero_CoopMatrix_half_16x16_B();
                        v_293 = v_290 * 72u;
                        for (uint i19 = 0; i19 < 2; i19++) {
                            for (uint j20 = 0; j20 < 2; j20++) {
                                simdgroup_load(v_294.t[i19 * 2 + j20], &(Vs[v_293]) + (i19 * 8) * 72u + j20 * 8, ulong(72u));
                            }
                        }
                        v0 = v_294;
                        v_295 = pa;
                        v_296 = v0;
                        v_297 = o0;
                        for (uint i21 = 0; i21 < 2; i21++) {
                            for (uint j22 = 0; j22 < 2; j22++) {
                                auto acc = v_297.t[i21 * 2 + j22];
                                for (uint k23 = 0; k23 < 2; k23++) simdgroup_multiply_accumulate(acc, v_295.t[i21 * 2 + k23], v_296.t[k23 * 2 + j22], acc);
                                v_298.t[i21 * 2 + j22] = acc;
                            }
                        }
                        o0 = v_298;
                        v1 = coopZero_CoopMatrix_half_16x16_B();
                        v_299 = v_293 + 16u;
                        for (uint i24 = 0; i24 < 2; i24++) {
                            for (uint j25 = 0; j25 < 2; j25++) {
                                simdgroup_load(v_300.t[i24 * 2 + j25], &(Vs[v_299]) + (i24 * 8) * 72u + j25 * 8, ulong(72u));
                            }
                        }
                        v1 = v_300;
                        v_301 = pa;
                        v_302 = v1;
                        v_303 = o1;
                        for (uint i26 = 0; i26 < 2; i26++) {
                            for (uint j27 = 0; j27 < 2; j27++) {
                                auto acc = v_303.t[i26 * 2 + j27];
                                for (uint k28 = 0; k28 < 2; k28++) simdgroup_multiply_accumulate(acc, v_301.t[i26 * 2 + k28], v_302.t[k28 * 2 + j27], acc);
                                v_304.t[i26 * 2 + j27] = acc;
                            }
                        }
                        o1 = v_304;
                        v2 = coopZero_CoopMatrix_half_16x16_B();
                        v_305 = v_293 + 32u;
                        for (uint i29 = 0; i29 < 2; i29++) {
                            for (uint j30 = 0; j30 < 2; j30++) {
                                simdgroup_load(v_306.t[i29 * 2 + j30], &(Vs[v_305]) + (i29 * 8) * 72u + j30 * 8, ulong(72u));
                            }
                        }
                        v2 = v_306;
                        v_307 = pa;
                        v_308 = v2;
                        v_309 = o2;
                        for (uint i31 = 0; i31 < 2; i31++) {
                            for (uint j32 = 0; j32 < 2; j32++) {
                                auto acc = v_309.t[i31 * 2 + j32];
                                for (uint k33 = 0; k33 < 2; k33++) simdgroup_multiply_accumulate(acc, v_307.t[i31 * 2 + k33], v_308.t[k33 * 2 + j32], acc);
                                v_310.t[i31 * 2 + j32] = acc;
                            }
                        }
                        o2 = v_310;
                        v3 = coopZero_CoopMatrix_half_16x16_B();
                        v_311 = v_293 + 48u;
                        for (uint i34 = 0; i34 < 2; i34++) {
                            for (uint j35 = 0; j35 < 2; j35++) {
                                simdgroup_load(v_312.t[i34 * 2 + j35], &(Vs[v_311]) + (i34 * 8) * 72u + j35 * 8, ulong(72u));
                            }
                        }
                        v3 = v_312;
                        v_313 = pa;
                        v_314 = v3;
                        v_315 = o3;
                        for (uint i36 = 0; i36 < 2; i36++) {
                            for (uint j37 = 0; j37 < 2; j37++) {
                                auto acc = v_315.t[i36 * 2 + j37];
                                for (uint k38 = 0; k38 < 2; k38++) simdgroup_multiply_accumulate(acc, v_313.t[i36 * 2 + k38], v_314.t[k38 * 2 + j37], acc);
                                v_316.t[i36 * 2 + j37] = acc;
                            }
                        }
                        o3 = v_316;
                        v_317 = kk_1 + 1u;
                        kk_1 = v_317;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_318 = kt + 32u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_318;
            }
            v_319 = pass == 0u;
            if (v_319) {
                v_320 = v_34 ^ 16u;
                v_321 = simd_shuffle(rowMax_1, ushort(v_320));
                v_322 = max(rowMax_1, v_321);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_323 = simd_shuffle(cond, ushort(v_320));
                if (bad_1) {
                    sc_8 = bad_1;
                } else {
                    v_324 = v_323 != 0u;
                    sc_8 = v_324;
                }
                v_325 = as_type<uint>(v_322);
                v_326 = v_325 == 4286578688u;
                if (v_326) {
                    sc_9 = v_326;
                } else {
                    sc_9 = sc_8;
                }
                if (sc_9) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_322;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_8;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_327 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_327;
        }
        v_328 = v_34 ^ 16u;
        v_329 = simd_shuffle(lsum, ushort(v_328));
        v_330 = lsum + v_329;
        v_331 = !bad;
        if (v_331) {
            v_332 = as_type<uint>(rowMax);
            v_333 = v_332 != 4286578688u;
            sc_10 = v_333;
        } else {
            sc_10 = v_331;
        }
        v_334 = ap.oo;
        v_335 = ap.obs;
        v_336 = v_19 * v_335;
        v_337 = v_334 + v_336;
        v_338 = ap.ohs;
        v_339 = v_16 * v_338;
        v_340 = v_337 + v_339;
        v_341 = ap.ors;
        v_342 = v_40 * v_341;
        v_343 = v_340 + v_342;
        v_344 = v_20 * v_18;
        v_345 = v_344 * v_15;
        v_346 = v_19 * v_15;
        v_347 = v_345 + v_346;
        v_348 = v_347 + v_16;
        v_349 = v_348 * v_9;
        v_350 = v_349 + v_40;
        v_351 = ap.hd;
        v_352 = v_351 + 2u;
        v_353 = v_350 * v_352;
        v_354 = v_23 > 1u;
        if (v_354) {
            sc_11 = v_41;
        } else {
            sc_11 = v_354;
        }
        if (sc_11) {
            v_355 = v_36 == 0u;
            sc_12 = v_355;
        } else {
            sc_12 = sc_11;
        }
        if (sc_12) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_356 = v_330 == 0.0f;
                if (v_356) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_357 = v_353 * 4u;
            v_358 = v_357 >> 2u;
            v_359 = as_type<uint>(cond_1);
            AS.data[v_358] = v_359;
            v_360 = v_353 + 1u;
            v_361 = v_360 * 4u;
            v_362 = v_361 >> 2u;
            v_363 = as_type<uint>(v_330);
            AS.data[v_362] = v_363;
        }
        n = 0u;
        while (true) {
            v_364 = n < 4u;
            if (!(v_364)) {
                break;
            }
            v_365 = n == 0u;
            if (v_365) {
                v_366 = v_33 * 256u;
                v_367 = o0;
                for (uint i39 = 0; i39 < 2; i39++) {
                    for (uint j40 = 0; j40 < 2; j40++) {
                        simdgroup_store(v_367.t[i39 * 2 + j40], &(Os[v_366]) + (i39 * 8) * 16u + j40 * 8, ulong(16u));
                    }
                }
            }
            v_368 = n == 1u;
            if (v_368) {
                v_369 = v_33 * 256u;
                v_370 = o1;
                for (uint i41 = 0; i41 < 2; i41++) {
                    for (uint j42 = 0; j42 < 2; j42++) {
                        simdgroup_store(v_370.t[i41 * 2 + j42], &(Os[v_369]) + (i41 * 8) * 16u + j42 * 8, ulong(16u));
                    }
                }
            }
            v_371 = n == 2u;
            if (v_371) {
                v_372 = v_33 * 256u;
                v_373 = o2;
                for (uint i43 = 0; i43 < 2; i43++) {
                    for (uint j44 = 0; j44 < 2; j44++) {
                        simdgroup_store(v_373.t[i43 * 2 + j44], &(Os[v_372]) + (i43 * 8) * 16u + j44 * 8, ulong(16u));
                    }
                }
            }
            v_374 = n == 3u;
            if (v_374) {
                v_375 = v_33 * 256u;
                v_376 = o3;
                for (uint i45 = 0; i45 < 2; i45++) {
                    for (uint j46 = 0; j46 < 2; j46++) {
                        simdgroup_store(v_376.t[i45 * 2 + j46], &(Os[v_375]) + (i45 * 8) * 16u + j46 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_41) {
                e = 0u;
                while (true) {
                    v_377 = e < 8u;
                    if (!(v_377)) {
                        break;
                    }
                    v_378 = n * 16u;
                    v_379 = v_36 * 8u;
                    v_380 = v_378 + v_379;
                    v_381 = v_380 + e;
                    v_382 = v_381 >= v_351;
                    if (v_382) {
                        break;
                    }
                    v_383 = v_33 * 256u;
                    v_384 = v_35 * 16u;
                    v_385 = v_383 + v_384;
                    v_386 = v_385 + v_379;
                    v_387 = v_386 + e;
                    v_388 = Os[v_387];
                    v_389 = v_387 + 1u;
                    v_390 = Os[v_389];
                    if (v_354) {
                        v_391 = v_353 + 2u;
                        v_392 = v_391 + v_381;
                        v_393 = v_392 * 4u;
                        v_394 = v_393 >> 2u;
                        v_395 = as_type<uint>(v_388);
                        AS.data[v_394] = v_395;
                        v_396 = v_392 + 1u;
                        v_397 = v_396 * 4u;
                        v_398 = v_397 >> 2u;
                        v_399 = as_type<uint>(v_390);
                        AS.data[v_398] = v_399;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_400 = v_330 == 0.0f;
                            if (v_400) {
                                if (v_32) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_401 = v_388 / v_330;
                                cond_5 = v_401;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_402 = v_330 == 0.0f;
                            if (v_402) {
                                if (v_32) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_403 = v_390 / v_330;
                                cond_8 = v_403;
                            }
                            cond_6 = cond_8;
                        }
                        v_404 = v_343 + v_381;
                        v_405 = v_404 >> 1u;
                        v_406 = v_405 * 4u;
                        v_407 = v_406 >> 2u;
                        while (true) {
                            while (true) {
                                v_408 = as_type<uint>(cond_3);
                                v_409 = v_408 >> 16u;
                                v_410 = v_409 & 32768u;
                                v_411 = v_408 & 2147483647u;
                                v_412 = v_411 > 2139095040u;
                                if (v_412) {
                                    v_413 = v_410 | 32256u;
                                    FloatToHalf_ret_1 = v_413;
                                    break;
                                }
                                v_414 = v_411 >= 1199566848u;
                                if (v_414) {
                                    v_415 = v_410 | 31744u;
                                    FloatToHalf_ret_1 = v_415;
                                    break;
                                }
                                v_416 = v_411 < 855638017u;
                                if (v_416) {
                                    FloatToHalf_ret_1 = v_410;
                                    break;
                                }
                                v_417 = v_411 >> 23u;
                                v_418 = v_417 < 113u;
                                if (v_418) {
                                    v_419 = v_411 & 8388607u;
                                    v_420 = v_419 | 8388608u;
                                    v_421 = 126u - v_417;
                                    v_422 = v_421 & 31u;
                                    v_423 = v_420 >> ((v_422 & 31u));
                                    v_424 = 1u << ((v_422 & 31u));
                                    v_425 = v_424 - 1u;
                                    v_426 = v_420 & v_425;
                                    v_427 = v_421 - 1u;
                                    v_428 = v_427 & 31u;
                                    v_429 = 1u << ((v_428 & 31u));
                                    v_430 = v_426 > v_429;
                                    if (v_430) {
                                        sc_13 = v_430;
                                    } else {
                                        v_431 = v_426 == v_429;
                                        if (v_431) {
                                            v_432 = v_423 & 1u;
                                            v_433 = v_432 != 0u;
                                            sc_14 = v_433;
                                        } else {
                                            sc_14 = v_431;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_434 = v_423 + 1u;
                                        q_2 = v_434;
                                    } else {
                                        q_2 = v_423;
                                    }
                                    v_435 = v_410 | q_2;
                                    FloatToHalf_ret_1 = v_435;
                                    break;
                                }
                                v_436 = v_411 & 8388607u;
                                v_437 = v_417 - 112u;
                                v_438 = v_437 << 10u;
                                v_439 = v_436 >> 13u;
                                v_440 = v_438 | v_439;
                                v_441 = v_436 & 8191u;
                                v_442 = v_441 > 4096u;
                                if (v_442) {
                                    sc_15 = v_442;
                                } else {
                                    v_443 = v_441 == 4096u;
                                    if (v_443) {
                                        v_444 = v_440 & 1u;
                                        v_445 = v_444 != 0u;
                                        sc_16 = v_445;
                                    } else {
                                        sc_16 = v_443;
                                    }
                                    sc_15 = sc_16;
                                }
                                if (sc_15) {
                                    v_446 = v_440 + 1u;
                                    q_3 = v_446;
                                } else {
                                    q_3 = v_440;
                                }
                                v_447 = v_410 | q_3;
                                FloatToHalf_ret_1 = v_447;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_448 = as_type<uint>(cond_6);
                                v_449 = v_448 >> 16u;
                                v_450 = v_449 & 32768u;
                                v_451 = v_448 & 2147483647u;
                                v_452 = v_451 > 2139095040u;
                                if (v_452) {
                                    v_453 = v_450 | 32256u;
                                    FloatToHalf_ret_2 = v_453;
                                    break;
                                }
                                v_454 = v_451 >= 1199566848u;
                                if (v_454) {
                                    v_455 = v_450 | 31744u;
                                    FloatToHalf_ret_2 = v_455;
                                    break;
                                }
                                v_456 = v_451 < 855638017u;
                                if (v_456) {
                                    FloatToHalf_ret_2 = v_450;
                                    break;
                                }
                                v_457 = v_451 >> 23u;
                                v_458 = v_457 < 113u;
                                if (v_458) {
                                    v_459 = v_451 & 8388607u;
                                    v_460 = v_459 | 8388608u;
                                    v_461 = 126u - v_457;
                                    v_462 = v_461 & 31u;
                                    v_463 = v_460 >> ((v_462 & 31u));
                                    v_464 = 1u << ((v_462 & 31u));
                                    v_465 = v_464 - 1u;
                                    v_466 = v_460 & v_465;
                                    v_467 = v_461 - 1u;
                                    v_468 = v_467 & 31u;
                                    v_469 = 1u << ((v_468 & 31u));
                                    v_470 = v_466 > v_469;
                                    if (v_470) {
                                        sc_17 = v_470;
                                    } else {
                                        v_471 = v_466 == v_469;
                                        if (v_471) {
                                            v_472 = v_463 & 1u;
                                            v_473 = v_472 != 0u;
                                            sc_18 = v_473;
                                        } else {
                                            sc_18 = v_471;
                                        }
                                        sc_17 = sc_18;
                                    }
                                    if (sc_17) {
                                        v_474 = v_463 + 1u;
                                        q_4 = v_474;
                                    } else {
                                        q_4 = v_463;
                                    }
                                    v_475 = v_450 | q_4;
                                    FloatToHalf_ret_2 = v_475;
                                    break;
                                }
                                v_476 = v_451 & 8388607u;
                                v_477 = v_457 - 112u;
                                v_478 = v_477 << 10u;
                                v_479 = v_476 >> 13u;
                                v_480 = v_478 | v_479;
                                v_481 = v_476 & 8191u;
                                v_482 = v_481 > 4096u;
                                if (v_482) {
                                    sc_19 = v_482;
                                } else {
                                    v_483 = v_481 == 4096u;
                                    if (v_483) {
                                        v_484 = v_480 & 1u;
                                        v_485 = v_484 != 0u;
                                        sc_20 = v_485;
                                    } else {
                                        sc_20 = v_483;
                                    }
                                    sc_19 = sc_20;
                                }
                                if (sc_19) {
                                    v_486 = v_480 + 1u;
                                    q_5 = v_486;
                                } else {
                                    q_5 = v_480;
                                }
                                v_487 = v_450 | q_5;
                                FloatToHalf_ret_2 = v_487;
                                break;
                            }
                            break;
                        }
                        v_488 = FloatToHalf_ret_2 << 16u;
                        v_489 = FloatToHalf_ret_1 | v_488;
                        AO.data[v_407] = v_489;
                    }
                    v_490 = e + 2u;
                    e = v_490;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_491 = n + 1u;
            n = v_491;
        }
        break;
    }
    return;
}

