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
    bool v_23;
    uint v_24;
    bool v_25;
    uint v_26;
    bool v_27;
    uint v_28;
    bool v_29;
    uint v_30;
    bool v_31;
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
    uint i;
    bool v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    bool v_48;
    uint v_49;
    bool v_50;
    bool sc;
    uint v_51;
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
    uint bits;
    float2 v_71;
    float v_72;
    half v_73;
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
    int v_87;
    int v_88;
    int v_89;
    uint v_90;
    uint v_91;
    uint lim;
    int v_92;
    int v_93;
    int v_94;
    int v_95;
    int v_96;
    uint v_97;
    uint v_98;
    uint lim_1;
    bool v_99;
    uint lim_2;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    float rowMax;
    bool bad;
    float lsum;
    uint pass;
    bool v_110;
    float rowMax_1;
    bool bad_1;
    float lsum_1;
    uint kt;
    bool v_111;
    uint i_1;
    bool v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    bool v_116;
    uint v_117;
    bool v_118;
    bool sc_1;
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
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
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
    uint vbits;
    uint kbits;
    uint vbits_1;
    float2 v_160;
    float v_161;
    half v_162;
    uint v_163;
    uint v_164;
    float2 v_165;
    float v_166;
    half v_167;
    uint v_168;
    uint kk;
    bool v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    CoopMatrix_half_16x16_A v_173;
    CoopMatrix_half_16x16_B v_174;
    CoopMatrix_half_16x16_A v_175;
    CoopMatrix_half_16x16_B v_176;
    CoopMatrix_float_16x16_Acc v_177;
    CoopMatrix_float_16x16_Acc v_178;
    uint v_179;
    CoopMatrix_half_16x16_B v_180;
    CoopMatrix_half_16x16_A v_181;
    CoopMatrix_half_16x16_B v_182;
    CoopMatrix_float_16x16_Acc v_183;
    CoopMatrix_float_16x16_Acc v_184;
    uint v_185;
    uint v_186;
    CoopMatrix_float_16x16_Acc v_187;
    uint v_188;
    CoopMatrix_float_16x16_Acc v_189;
    float rowMax_2;
    bool bad_2;
    float lsum_2;
    uint j;
    bool v_190;
    uint v_191;
    bool v_192;
    uint v_193;
    uint v_194;
    float v_195;
    float v_196;
    float v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    float v_202;
    float v_203;
    float s;
    uint v_204;
    uint v_205;
    bool v_206;
    uint v_207;
    bool v_208;
    bool sc_2;
    bool sc_3;
    bool v_209;
    float rowMax_3;
    bool bad_3;
    float p;
    bool v_210;
    bool v_211;
    float v_212;
    float rowMax_4;
    float p_1;
    float v_213;
    float v_214;
    float rowMax_5;
    float p_2;
    float rowMax_6;
    bool bad_4;
    float p_3;
    bool v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    bool v_220;
    uint v_221;
    uint FloatToHalf_ret;
    bool v_222;
    uint v_223;
    bool v_224;
    uint v_225;
    bool v_226;
    uint v_227;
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
    bool v_238;
    bool sc_4;
    bool v_239;
    uint v_240;
    bool v_241;
    bool sc_5;
    uint v_242;
    uint q;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    bool v_250;
    bool sc_6;
    bool v_251;
    uint v_252;
    bool v_253;
    bool sc_7;
    uint v_254;
    uint q_1;
    uint v_255;
    float2 v_256;
    float v_257;
    half v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    bool v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    float v_270;
    float HalfToFloat_ret;
    bool v_271;
    bool v_272;
    float v_273;
    float v_274;
    float v_275;
    uint v_276;
    uint v_277;
    float v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    float v_284;
    float v_285;
    float lsum_3;
    uint v_286;
    bool v_287;
    uint kk_1;
    bool v_288;
    uint v_289;
    uint v_290;
    CoopMatrix_half_16x16_A v_291;
    uint v_292;
    CoopMatrix_half_16x16_B v_293;
    CoopMatrix_half_16x16_A v_294;
    CoopMatrix_half_16x16_B v_295;
    CoopMatrix_float_16x16_Acc v_296;
    CoopMatrix_float_16x16_Acc v_297;
    uint v_298;
    CoopMatrix_half_16x16_B v_299;
    CoopMatrix_half_16x16_A v_300;
    CoopMatrix_half_16x16_B v_301;
    CoopMatrix_float_16x16_Acc v_302;
    CoopMatrix_float_16x16_Acc v_303;
    uint v_304;
    CoopMatrix_half_16x16_B v_305;
    CoopMatrix_half_16x16_A v_306;
    CoopMatrix_half_16x16_B v_307;
    CoopMatrix_float_16x16_Acc v_308;
    CoopMatrix_float_16x16_Acc v_309;
    uint v_310;
    CoopMatrix_half_16x16_B v_311;
    CoopMatrix_half_16x16_A v_312;
    CoopMatrix_half_16x16_B v_313;
    CoopMatrix_float_16x16_Acc v_314;
    CoopMatrix_float_16x16_Acc v_315;
    uint v_316;
    uint v_317;
    bool v_318;
    uint v_319;
    float v_320;
    float v_321;
    uint cond;
    uint v_322;
    bool sc_8;
    bool v_323;
    uint v_324;
    bool v_325;
    bool sc_9;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_326;
    uint v_327;
    float v_328;
    float v_329;
    bool v_330;
    uint v_331;
    bool v_332;
    bool sc_10;
    uint v_333;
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
    bool v_353;
    bool sc_11;
    bool v_354;
    bool sc_12;
    float cond_1;
    bool v_355;
    float cond_2;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint n;
    bool v_363;
    bool v_364;
    uint v_365;
    CoopMatrix_float_16x16_Acc v_366;
    bool v_367;
    uint v_368;
    CoopMatrix_float_16x16_Acc v_369;
    bool v_370;
    uint v_371;
    CoopMatrix_float_16x16_Acc v_372;
    bool v_373;
    uint v_374;
    CoopMatrix_float_16x16_Acc v_375;
    uint e;
    bool v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    bool v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    float v_387;
    uint v_388;
    float v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    float cond_3;
    bool v_399;
    float cond_4;
    float cond_5;
    float v_400;
    float cond_6;
    bool v_401;
    float cond_7;
    float cond_8;
    float v_402;
    uint v_403;
    uint v_404;
    uint v_405;
    uint v_406;
    uint v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    bool v_411;
    uint v_412;
    uint FloatToHalf_ret_1;
    bool v_413;
    uint v_414;
    bool v_415;
    uint v_416;
    bool v_417;
    uint v_418;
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
    bool v_429;
    bool sc_13;
    bool v_430;
    uint v_431;
    bool v_432;
    bool sc_14;
    uint v_433;
    uint q_2;
    uint v_434;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    bool v_441;
    bool sc_15;
    bool v_442;
    uint v_443;
    bool v_444;
    bool sc_16;
    uint v_445;
    uint q_3;
    uint v_446;
    uint v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    bool v_451;
    uint v_452;
    uint FloatToHalf_ret_2;
    bool v_453;
    uint v_454;
    bool v_455;
    uint v_456;
    bool v_457;
    uint v_458;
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
    bool v_469;
    bool sc_17;
    bool v_470;
    uint v_471;
    bool v_472;
    bool sc_18;
    uint v_473;
    uint q_4;
    uint v_474;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    uint v_479;
    uint v_480;
    bool v_481;
    bool sc_19;
    bool v_482;
    uint v_483;
    bool v_484;
    bool sc_20;
    uint v_485;
    uint q_5;
    uint v_486;
    uint v_487;
    uint v_488;
    uint v_489;
    uint v_490;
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
        v_10 = v_9 + 63u;
        v_11 = v_10 / 64u;
        v_12 = v_8 % v_11;
        v_13 = v_8 / v_11;
        v_14 = ap.heads;
        v_15 = v_13 % v_14;
        v_16 = v_13 / v_14;
        v_17 = ap.batch;
        v_18 = v_16 % v_17;
        v_19 = v_16 / v_17;
        v_20 = ap.flags;
        v_21 = v_20 >> 8u;
        v_22 = v_21 & 255u;
        v_23 = v_19 >= v_22;
        if (v_23) {
            break;
        }
        v_24 = v_20 & 4u;
        v_25 = v_24 != 0u;
        v_26 = v_20 & 8u;
        v_27 = v_26 != 0u;
        v_28 = v_20 & 16u;
        v_29 = v_28 != 0u;
        v_30 = v_20 & 32u;
        v_31 = v_30 != 0u;
        v_32 = v_3 / 32u;
        v_33 = v_3 % 32u;
        v_34 = v_33 & 15u;
        v_35 = v_33 >> 4u;
        v_36 = v_32 * 16u;
        v_37 = v_36 + v_34;
        v_38 = v_12 * 64u;
        v_39 = v_38 + v_37;
        v_40 = v_39 < v_9;
        v_41 = ap.kvHeads;
        v_42 = v_14 / v_41;
        v_43 = v_15 / v_42;
        i = v_3;
        while (true) {
            v_44 = i < 4096u;
            if (!(v_44)) {
                break;
            }
            v_45 = i / 64u;
            v_46 = i % 64u;
            v_47 = v_38 + v_45;
            v_48 = v_47 < v_9;
            if (v_48) {
                v_49 = ap.hd;
                v_50 = v_46 < v_49;
                sc = v_50;
            } else {
                sc = v_48;
            }
            if (sc) {
                v_51 = ap.qo;
                v_52 = ap.qbs;
                v_53 = v_18 * v_52;
                v_54 = v_51 + v_53;
                v_55 = ap.qhs;
                v_56 = v_15 * v_55;
                v_57 = v_54 + v_56;
                v_58 = ap.qrs;
                v_59 = v_47 * v_58;
                v_60 = v_57 + v_59;
                v_61 = v_60 + v_46;
                while (true) {
                    v_62 = v_61 >> 1u;
                    v_63 = v_62 * 4u;
                    v_64 = v_63 >> 2u;
                    v_65 = AQ.data[v_64];
                    v_66 = v_61 & 1u;
                    v_67 = v_66 * 16u;
                    v_68 = v_67 & 31u;
                    v_69 = v_65 >> ((v_68 & 31u));
                    v_70 = v_69 & 65535u;
                    break;
                }
                bits = v_70;
            } else {
                bits = 0u;
            }
            v_71 = float2(as_type<half2>(bits));
            v_72 = v_71.x;
            v_73 = half(v_72);
            v_74 = v_45 * 72u;
            v_75 = v_74 + v_46;
            Qs[v_75] = v_73;
            v_76 = i + 128u;
            i = v_76;
        }
        v_77 = ap.rangeKeys;
        v_78 = v_19 * v_77;
        v_79 = ap.klen;
        v_80 = v_78 + v_77;
        v_81 = min(v_79, v_80);
        if (v_27) {
            v_82 = ap.klOff;
            v_83 = v_82 + v_18;
            v_84 = v_83 * 4u;
            v_85 = v_84 >> 2u;
            v_86 = AKL.data[v_85];
            v_87 = as_type<int>(v_86);
            v_88 = int(v_79);
            v_89 = clamp(v_87, 0, v_88);
            v_90 = uint(v_89);
            v_91 = min(v_81, v_90);
            lim = v_91;
        } else {
            lim = v_81;
        }
        if (v_29) {
            v_92 = int(v_39);
            v_93 = ap.causalOff;
            v_94 = v_92 + v_93;
            v_95 = v_94 + 1;
            v_96 = max(v_95, 0);
            v_97 = uint(v_96);
            v_98 = min(lim, v_97);
            lim_1 = v_98;
        } else {
            lim_1 = lim;
        }
        v_99 = !v_40;
        if (v_99) {
            lim_2 = 0u;
        } else {
            lim_2 = lim_1;
        }
        v_100 = ap.mo;
        v_101 = ap.mbs;
        v_102 = v_18 * v_101;
        v_103 = v_100 + v_102;
        v_104 = ap.mhs;
        v_105 = v_15 * v_104;
        v_106 = v_103 + v_105;
        v_107 = ap.mrs;
        v_108 = v_39 * v_107;
        v_109 = v_106 + v_108;
        o0 = coopZero_CoopMatrix_float_16x16_Acc();
        o1 = coopZero_CoopMatrix_float_16x16_Acc();
        o2 = coopZero_CoopMatrix_float_16x16_Acc();
        o3 = coopZero_CoopMatrix_float_16x16_Acc();
        rowMax = as_type<float>(4286578688u);
        bad = false;
        lsum = 0.0f;
        pass = 0u;
        while (true) {
            v_110 = pass < 2u;
            if (!(v_110)) {
                break;
            }
            rowMax_1 = rowMax;
            bad_1 = bad;
            lsum_1 = lsum;
            kt = v_78;
            while (true) {
                v_111 = kt < v_81;
                if (!(v_111)) {
                    break;
                }
                i_1 = v_3;
                while (true) {
                    v_112 = i_1 < 2048u;
                    if (!(v_112)) {
                        break;
                    }
                    v_113 = i_1 / 64u;
                    v_114 = i_1 % 64u;
                    v_115 = kt + v_113;
                    v_116 = v_115 < v_81;
                    if (v_116) {
                        v_117 = ap.hd;
                        v_118 = v_114 < v_117;
                        sc_1 = v_118;
                    } else {
                        sc_1 = v_116;
                    }
                    if (sc_1) {
                        v_119 = ap.ko;
                        v_120 = ap.kbs;
                        v_121 = v_18 * v_120;
                        v_122 = v_119 + v_121;
                        v_123 = ap.khs;
                        v_124 = v_43 * v_123;
                        v_125 = v_122 + v_124;
                        v_126 = ap.krs;
                        v_127 = v_115 * v_126;
                        v_128 = v_125 + v_127;
                        v_129 = v_128 + v_114;
                        while (true) {
                            v_130 = v_129 >> 1u;
                            v_131 = v_130 * 4u;
                            v_132 = v_131 >> 2u;
                            v_133 = AK.data[v_132];
                            v_134 = v_129 & 1u;
                            v_135 = v_134 * 16u;
                            v_136 = v_135 & 31u;
                            v_137 = v_133 >> ((v_136 & 31u));
                            v_138 = v_137 & 65535u;
                            break;
                        }
                        v_139 = pass == 1u;
                        if (v_139) {
                            v_140 = ap.vo;
                            v_141 = ap.vbs;
                            v_142 = v_18 * v_141;
                            v_143 = v_140 + v_142;
                            v_144 = ap.vhs;
                            v_145 = v_43 * v_144;
                            v_146 = v_143 + v_145;
                            v_147 = ap.vrs;
                            v_148 = v_115 * v_147;
                            v_149 = v_146 + v_148;
                            v_150 = v_149 + v_114;
                            while (true) {
                                v_151 = v_150 >> 1u;
                                v_152 = v_151 * 4u;
                                v_153 = v_152 >> 2u;
                                v_154 = AV.data[v_153];
                                v_155 = v_150 & 1u;
                                v_156 = v_155 * 16u;
                                v_157 = v_156 & 31u;
                                v_158 = v_154 >> ((v_157 & 31u));
                                v_159 = v_158 & 65535u;
                                break;
                            }
                            vbits = v_159;
                        } else {
                            vbits = 0u;
                        }
                        kbits = v_138;
                        vbits_1 = vbits;
                    } else {
                        kbits = 0u;
                        vbits_1 = 0u;
                    }
                    v_160 = float2(as_type<half2>(kbits));
                    v_161 = v_160.x;
                    v_162 = half(v_161);
                    v_163 = v_113 * 72u;
                    v_164 = v_163 + v_114;
                    Ks[v_164] = v_162;
                    v_165 = float2(as_type<half2>(vbits_1));
                    v_166 = v_165.x;
                    v_167 = half(v_166);
                    Vs[v_164] = v_167;
                    v_168 = i_1 + 128u;
                    i_1 = v_168;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                s0 = coopZero_CoopMatrix_float_16x16_Acc();
                s1 = coopZero_CoopMatrix_float_16x16_Acc();
                kk = 0u;
                while (true) {
                    v_169 = kk < 4u;
                    if (!(v_169)) {
                        break;
                    }
                    qa = coopZero_CoopMatrix_half_16x16_A();
                    v_170 = v_36 * 72u;
                    v_171 = kk * 16u;
                    v_172 = v_170 + v_171;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_173.t[i1 * 2 + j2], &(Qs[v_172]) + (i1 * 8) * 72u + j2 * 8, ulong(72u));
                        }
                    }
                    qa = v_173;
                    kb0 = coopZero_CoopMatrix_half_16x16_B();
                    for (uint i3 = 0; i3 < 2; i3++) {
                        for (uint j4 = 0; j4 < 2; j4++) {
                            simdgroup_load(v_174.t[i3 * 2 + j4], &(Ks[v_171]) + (j4 * 8) * 72u + i3 * 8, ulong(72u), ulong2(0, 0), true);
                        }
                    }
                    kb0 = v_174;
                    v_175 = qa;
                    v_176 = kb0;
                    v_177 = s0;
                    for (uint i5 = 0; i5 < 2; i5++) {
                        for (uint j6 = 0; j6 < 2; j6++) {
                            auto acc = v_177.t[i5 * 2 + j6];
                            for (uint k7 = 0; k7 < 2; k7++) simdgroup_multiply_accumulate(acc, v_175.t[i5 * 2 + k7], v_176.t[k7 * 2 + j6], acc);
                            v_178.t[i5 * 2 + j6] = acc;
                        }
                    }
                    s0 = v_178;
                    kb1 = coopZero_CoopMatrix_half_16x16_B();
                    v_179 = 1152u + v_171;
                    for (uint i8 = 0; i8 < 2; i8++) {
                        for (uint j9 = 0; j9 < 2; j9++) {
                            simdgroup_load(v_180.t[i8 * 2 + j9], &(Ks[v_179]) + (j9 * 8) * 72u + i8 * 8, ulong(72u), ulong2(0, 0), true);
                        }
                    }
                    kb1 = v_180;
                    v_181 = qa;
                    v_182 = kb1;
                    v_183 = s1;
                    for (uint i10 = 0; i10 < 2; i10++) {
                        for (uint j11 = 0; j11 < 2; j11++) {
                            auto acc = v_183.t[i10 * 2 + j11];
                            for (uint k12 = 0; k12 < 2; k12++) simdgroup_multiply_accumulate(acc, v_181.t[i10 * 2 + k12], v_182.t[k12 * 2 + j11], acc);
                            v_184.t[i10 * 2 + j11] = acc;
                        }
                    }
                    s1 = v_184;
                    v_185 = kk + 1u;
                    kk = v_185;
                }
                v_186 = v_36 * 40u;
                v_187 = s0;
                for (uint i13 = 0; i13 < 2; i13++) {
                    for (uint j14 = 0; j14 < 2; j14++) {
                        simdgroup_store(v_187.t[i13 * 2 + j14], &(Ss[v_186]) + (i13 * 8) * 40u + j14 * 8, ulong(40u));
                    }
                }
                v_188 = v_186 + 16u;
                v_189 = s1;
                for (uint i15 = 0; i15 < 2; i15++) {
                    for (uint j16 = 0; j16 < 2; j16++) {
                        simdgroup_store(v_189.t[i15 * 2 + j16], &(Ss[v_188]) + (i15 * 8) * 40u + j16 * 8, ulong(40u));
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                rowMax_2 = rowMax_1;
                bad_2 = bad_1;
                lsum_2 = lsum_1;
                j = v_35;
                while (true) {
                    v_190 = j < 32u;
                    if (!(v_190)) {
                        break;
                    }
                    v_191 = kt + j;
                    v_192 = v_191 < lim_2;
                    if (v_192) {
                        v_193 = v_37 * 40u;
                        v_194 = v_193 + j;
                        v_195 = Ss[v_194];
                        v_196 = ap.scale;
                        v_197 = v_195 * v_196;
                        if (v_25) {
                            v_198 = v_109 + v_191;
                            v_199 = v_198 * 4u;
                            v_200 = v_199 >> 2u;
                            v_201 = AM.data[v_200];
                            v_202 = as_type<float>(v_201);
                            v_203 = v_197 + v_202;
                            s = v_203;
                        } else {
                            s = v_197;
                        }
                        v_204 = as_type<uint>(s);
                        v_205 = v_204 & 2139095040u;
                        v_206 = v_205 == 2139095040u;
                        if (v_206) {
                            v_207 = v_204 & 8388607u;
                            v_208 = v_207 != 0u;
                            sc_2 = v_208;
                        } else {
                            sc_2 = v_206;
                        }
                        if (sc_2) {
                            sc_3 = sc_2;
                        } else {
                            v_209 = v_204 == 2139095040u;
                            sc_3 = v_209;
                        }
                        if (sc_3) {
                            rowMax_3 = rowMax_2;
                            bad_3 = true;
                            p = 0.0f;
                        } else {
                            v_210 = v_204 != 4286578688u;
                            if (v_210) {
                                v_211 = pass == 0u;
                                if (v_211) {
                                    v_212 = max(rowMax_2, s);
                                    rowMax_4 = v_212;
                                    p_1 = 0.0f;
                                } else {
                                    v_213 = s - rowMax_2;
                                    v_214 = exp(v_213);
                                    rowMax_4 = rowMax_2;
                                    p_1 = v_214;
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
                    v_215 = pass == 1u;
                    if (v_215) {
                        while (true) {
                            while (true) {
                                v_216 = as_type<uint>(p_3);
                                v_217 = v_216 >> 16u;
                                v_218 = v_217 & 32768u;
                                v_219 = v_216 & 2147483647u;
                                v_220 = v_219 > 2139095040u;
                                if (v_220) {
                                    v_221 = v_218 | 32256u;
                                    FloatToHalf_ret = v_221;
                                    break;
                                }
                                v_222 = v_219 >= 1199566848u;
                                if (v_222) {
                                    v_223 = v_218 | 31744u;
                                    FloatToHalf_ret = v_223;
                                    break;
                                }
                                v_224 = v_219 < 855638017u;
                                if (v_224) {
                                    FloatToHalf_ret = v_218;
                                    break;
                                }
                                v_225 = v_219 >> 23u;
                                v_226 = v_225 < 113u;
                                if (v_226) {
                                    v_227 = v_219 & 8388607u;
                                    v_228 = v_227 | 8388608u;
                                    v_229 = 126u - v_225;
                                    v_230 = v_229 & 31u;
                                    v_231 = v_228 >> ((v_230 & 31u));
                                    v_232 = 1u << ((v_230 & 31u));
                                    v_233 = v_232 - 1u;
                                    v_234 = v_228 & v_233;
                                    v_235 = v_229 - 1u;
                                    v_236 = v_235 & 31u;
                                    v_237 = 1u << ((v_236 & 31u));
                                    v_238 = v_234 > v_237;
                                    if (v_238) {
                                        sc_4 = v_238;
                                    } else {
                                        v_239 = v_234 == v_237;
                                        if (v_239) {
                                            v_240 = v_231 & 1u;
                                            v_241 = v_240 != 0u;
                                            sc_5 = v_241;
                                        } else {
                                            sc_5 = v_239;
                                        }
                                        sc_4 = sc_5;
                                    }
                                    if (sc_4) {
                                        v_242 = v_231 + 1u;
                                        q = v_242;
                                    } else {
                                        q = v_231;
                                    }
                                    v_243 = v_218 | q;
                                    FloatToHalf_ret = v_243;
                                    break;
                                }
                                v_244 = v_219 & 8388607u;
                                v_245 = v_225 - 112u;
                                v_246 = v_245 << 10u;
                                v_247 = v_244 >> 13u;
                                v_248 = v_246 | v_247;
                                v_249 = v_244 & 8191u;
                                v_250 = v_249 > 4096u;
                                if (v_250) {
                                    sc_6 = v_250;
                                } else {
                                    v_251 = v_249 == 4096u;
                                    if (v_251) {
                                        v_252 = v_248 & 1u;
                                        v_253 = v_252 != 0u;
                                        sc_7 = v_253;
                                    } else {
                                        sc_7 = v_251;
                                    }
                                    sc_6 = sc_7;
                                }
                                if (sc_6) {
                                    v_254 = v_248 + 1u;
                                    q_1 = v_254;
                                } else {
                                    q_1 = v_248;
                                }
                                v_255 = v_218 | q_1;
                                FloatToHalf_ret = v_255;
                                break;
                            }
                            break;
                        }
                        v_256 = float2(as_type<half2>(FloatToHalf_ret));
                        v_257 = v_256.x;
                        v_258 = half(v_257);
                        v_259 = v_37 * 40u;
                        v_260 = v_259 + j;
                        Ps[v_260] = v_258;
                        while (true) {
                            while (true) {
                                v_261 = FloatToHalf_ret & 32768u;
                                v_262 = v_261 << 16u;
                                v_263 = FloatToHalf_ret >> 10u;
                                v_264 = v_263 & 31u;
                                v_265 = FloatToHalf_ret & 1023u;
                                v_266 = v_264 == 31u;
                                if (v_266) {
                                    v_267 = v_262 | 2139095040u;
                                    v_268 = v_265 << 13u;
                                    v_269 = v_267 | v_268;
                                    v_270 = as_type<float>(v_269);
                                    HalfToFloat_ret = v_270;
                                    break;
                                }
                                v_271 = v_264 == 0u;
                                if (v_271) {
                                    v_272 = v_265 == 0u;
                                    if (v_272) {
                                        v_273 = as_type<float>(v_262);
                                        HalfToFloat_ret = v_273;
                                        break;
                                    }
                                    v_274 = float(v_265);
                                    v_275 = v_274 * (5.9604645e-08f);
                                    v_276 = as_type<uint>(v_275);
                                    v_277 = v_276 | v_262;
                                    v_278 = as_type<float>(v_277);
                                    HalfToFloat_ret = v_278;
                                    break;
                                }
                                v_279 = v_264 + 112u;
                                v_280 = v_279 << 23u;
                                v_281 = v_262 | v_280;
                                v_282 = v_265 << 13u;
                                v_283 = v_281 | v_282;
                                v_284 = as_type<float>(v_283);
                                HalfToFloat_ret = v_284;
                                break;
                            }
                            break;
                        }
                        v_285 = lsum_2 + HalfToFloat_ret;
                        lsum_3 = v_285;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_286 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_286;
                }
                v_287 = pass == 1u;
                if (v_287) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    kk_1 = 0u;
                    while (true) {
                        v_288 = kk_1 < 2u;
                        if (!(v_288)) {
                            break;
                        }
                        pa = coopZero_CoopMatrix_half_16x16_A();
                        v_289 = kk_1 * 16u;
                        v_290 = v_186 + v_289;
                        for (uint i17 = 0; i17 < 2; i17++) {
                            for (uint j18 = 0; j18 < 2; j18++) {
                                simdgroup_load(v_291.t[i17 * 2 + j18], &(Ps[v_290]) + (i17 * 8) * 40u + j18 * 8, ulong(40u));
                            }
                        }
                        pa = v_291;
                        v0 = coopZero_CoopMatrix_half_16x16_B();
                        v_292 = v_289 * 72u;
                        for (uint i19 = 0; i19 < 2; i19++) {
                            for (uint j20 = 0; j20 < 2; j20++) {
                                simdgroup_load(v_293.t[i19 * 2 + j20], &(Vs[v_292]) + (i19 * 8) * 72u + j20 * 8, ulong(72u));
                            }
                        }
                        v0 = v_293;
                        v_294 = pa;
                        v_295 = v0;
                        v_296 = o0;
                        for (uint i21 = 0; i21 < 2; i21++) {
                            for (uint j22 = 0; j22 < 2; j22++) {
                                auto acc = v_296.t[i21 * 2 + j22];
                                for (uint k23 = 0; k23 < 2; k23++) simdgroup_multiply_accumulate(acc, v_294.t[i21 * 2 + k23], v_295.t[k23 * 2 + j22], acc);
                                v_297.t[i21 * 2 + j22] = acc;
                            }
                        }
                        o0 = v_297;
                        v1 = coopZero_CoopMatrix_half_16x16_B();
                        v_298 = v_292 + 16u;
                        for (uint i24 = 0; i24 < 2; i24++) {
                            for (uint j25 = 0; j25 < 2; j25++) {
                                simdgroup_load(v_299.t[i24 * 2 + j25], &(Vs[v_298]) + (i24 * 8) * 72u + j25 * 8, ulong(72u));
                            }
                        }
                        v1 = v_299;
                        v_300 = pa;
                        v_301 = v1;
                        v_302 = o1;
                        for (uint i26 = 0; i26 < 2; i26++) {
                            for (uint j27 = 0; j27 < 2; j27++) {
                                auto acc = v_302.t[i26 * 2 + j27];
                                for (uint k28 = 0; k28 < 2; k28++) simdgroup_multiply_accumulate(acc, v_300.t[i26 * 2 + k28], v_301.t[k28 * 2 + j27], acc);
                                v_303.t[i26 * 2 + j27] = acc;
                            }
                        }
                        o1 = v_303;
                        v2 = coopZero_CoopMatrix_half_16x16_B();
                        v_304 = v_292 + 32u;
                        for (uint i29 = 0; i29 < 2; i29++) {
                            for (uint j30 = 0; j30 < 2; j30++) {
                                simdgroup_load(v_305.t[i29 * 2 + j30], &(Vs[v_304]) + (i29 * 8) * 72u + j30 * 8, ulong(72u));
                            }
                        }
                        v2 = v_305;
                        v_306 = pa;
                        v_307 = v2;
                        v_308 = o2;
                        for (uint i31 = 0; i31 < 2; i31++) {
                            for (uint j32 = 0; j32 < 2; j32++) {
                                auto acc = v_308.t[i31 * 2 + j32];
                                for (uint k33 = 0; k33 < 2; k33++) simdgroup_multiply_accumulate(acc, v_306.t[i31 * 2 + k33], v_307.t[k33 * 2 + j32], acc);
                                v_309.t[i31 * 2 + j32] = acc;
                            }
                        }
                        o2 = v_309;
                        v3 = coopZero_CoopMatrix_half_16x16_B();
                        v_310 = v_292 + 48u;
                        for (uint i34 = 0; i34 < 2; i34++) {
                            for (uint j35 = 0; j35 < 2; j35++) {
                                simdgroup_load(v_311.t[i34 * 2 + j35], &(Vs[v_310]) + (i34 * 8) * 72u + j35 * 8, ulong(72u));
                            }
                        }
                        v3 = v_311;
                        v_312 = pa;
                        v_313 = v3;
                        v_314 = o3;
                        for (uint i36 = 0; i36 < 2; i36++) {
                            for (uint j37 = 0; j37 < 2; j37++) {
                                auto acc = v_314.t[i36 * 2 + j37];
                                for (uint k38 = 0; k38 < 2; k38++) simdgroup_multiply_accumulate(acc, v_312.t[i36 * 2 + k38], v_313.t[k38 * 2 + j37], acc);
                                v_315.t[i36 * 2 + j37] = acc;
                            }
                        }
                        o3 = v_315;
                        v_316 = kk_1 + 1u;
                        kk_1 = v_316;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_317 = kt + 32u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_317;
            }
            v_318 = pass == 0u;
            if (v_318) {
                v_319 = v_33 ^ 16u;
                v_320 = simd_shuffle(rowMax_1, ushort(v_319));
                v_321 = max(rowMax_1, v_320);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_322 = simd_shuffle(cond, ushort(v_319));
                if (bad_1) {
                    sc_8 = bad_1;
                } else {
                    v_323 = v_322 != 0u;
                    sc_8 = v_323;
                }
                v_324 = as_type<uint>(v_321);
                v_325 = v_324 == 4286578688u;
                if (v_325) {
                    sc_9 = v_325;
                } else {
                    sc_9 = sc_8;
                }
                if (sc_9) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_321;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_8;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_326 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_326;
        }
        v_327 = v_33 ^ 16u;
        v_328 = simd_shuffle(lsum, ushort(v_327));
        v_329 = lsum + v_328;
        v_330 = !bad;
        if (v_330) {
            v_331 = as_type<uint>(rowMax);
            v_332 = v_331 != 4286578688u;
            sc_10 = v_332;
        } else {
            sc_10 = v_330;
        }
        v_333 = ap.oo;
        v_334 = ap.obs;
        v_335 = v_18 * v_334;
        v_336 = v_333 + v_335;
        v_337 = ap.ohs;
        v_338 = v_15 * v_337;
        v_339 = v_336 + v_338;
        v_340 = ap.ors;
        v_341 = v_39 * v_340;
        v_342 = v_339 + v_341;
        v_343 = v_19 * v_17;
        v_344 = v_343 * v_14;
        v_345 = v_18 * v_14;
        v_346 = v_344 + v_345;
        v_347 = v_346 + v_15;
        v_348 = v_347 * v_9;
        v_349 = v_348 + v_39;
        v_350 = ap.hd;
        v_351 = v_350 + 2u;
        v_352 = v_349 * v_351;
        v_353 = v_22 > 1u;
        if (v_353) {
            sc_11 = v_40;
        } else {
            sc_11 = v_353;
        }
        if (sc_11) {
            v_354 = v_35 == 0u;
            sc_12 = v_354;
        } else {
            sc_12 = sc_11;
        }
        if (sc_12) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_355 = v_329 == 0.0f;
                if (v_355) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_356 = v_352 * 4u;
            v_357 = v_356 >> 2u;
            v_358 = as_type<uint>(cond_1);
            AS.data[v_357] = v_358;
            v_359 = v_352 + 1u;
            v_360 = v_359 * 4u;
            v_361 = v_360 >> 2u;
            v_362 = as_type<uint>(v_329);
            AS.data[v_361] = v_362;
        }
        n = 0u;
        while (true) {
            v_363 = n < 4u;
            if (!(v_363)) {
                break;
            }
            v_364 = n == 0u;
            if (v_364) {
                v_365 = v_32 * 256u;
                v_366 = o0;
                for (uint i39 = 0; i39 < 2; i39++) {
                    for (uint j40 = 0; j40 < 2; j40++) {
                        simdgroup_store(v_366.t[i39 * 2 + j40], &(Os[v_365]) + (i39 * 8) * 16u + j40 * 8, ulong(16u));
                    }
                }
            }
            v_367 = n == 1u;
            if (v_367) {
                v_368 = v_32 * 256u;
                v_369 = o1;
                for (uint i41 = 0; i41 < 2; i41++) {
                    for (uint j42 = 0; j42 < 2; j42++) {
                        simdgroup_store(v_369.t[i41 * 2 + j42], &(Os[v_368]) + (i41 * 8) * 16u + j42 * 8, ulong(16u));
                    }
                }
            }
            v_370 = n == 2u;
            if (v_370) {
                v_371 = v_32 * 256u;
                v_372 = o2;
                for (uint i43 = 0; i43 < 2; i43++) {
                    for (uint j44 = 0; j44 < 2; j44++) {
                        simdgroup_store(v_372.t[i43 * 2 + j44], &(Os[v_371]) + (i43 * 8) * 16u + j44 * 8, ulong(16u));
                    }
                }
            }
            v_373 = n == 3u;
            if (v_373) {
                v_374 = v_32 * 256u;
                v_375 = o3;
                for (uint i45 = 0; i45 < 2; i45++) {
                    for (uint j46 = 0; j46 < 2; j46++) {
                        simdgroup_store(v_375.t[i45 * 2 + j46], &(Os[v_374]) + (i45 * 8) * 16u + j46 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_40) {
                e = 0u;
                while (true) {
                    v_376 = e < 8u;
                    if (!(v_376)) {
                        break;
                    }
                    v_377 = n * 16u;
                    v_378 = v_35 * 8u;
                    v_379 = v_377 + v_378;
                    v_380 = v_379 + e;
                    v_381 = v_380 >= v_350;
                    if (v_381) {
                        break;
                    }
                    v_382 = v_32 * 256u;
                    v_383 = v_34 * 16u;
                    v_384 = v_382 + v_383;
                    v_385 = v_384 + v_378;
                    v_386 = v_385 + e;
                    v_387 = Os[v_386];
                    v_388 = v_386 + 1u;
                    v_389 = Os[v_388];
                    if (v_353) {
                        v_390 = v_352 + 2u;
                        v_391 = v_390 + v_380;
                        v_392 = v_391 * 4u;
                        v_393 = v_392 >> 2u;
                        v_394 = as_type<uint>(v_387);
                        AS.data[v_393] = v_394;
                        v_395 = v_391 + 1u;
                        v_396 = v_395 * 4u;
                        v_397 = v_396 >> 2u;
                        v_398 = as_type<uint>(v_389);
                        AS.data[v_397] = v_398;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_399 = v_329 == 0.0f;
                            if (v_399) {
                                if (v_31) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_400 = v_387 / v_329;
                                cond_5 = v_400;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_401 = v_329 == 0.0f;
                            if (v_401) {
                                if (v_31) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_402 = v_389 / v_329;
                                cond_8 = v_402;
                            }
                            cond_6 = cond_8;
                        }
                        v_403 = v_342 + v_380;
                        v_404 = v_403 >> 1u;
                        v_405 = v_404 * 4u;
                        v_406 = v_405 >> 2u;
                        while (true) {
                            while (true) {
                                v_407 = as_type<uint>(cond_3);
                                v_408 = v_407 >> 16u;
                                v_409 = v_408 & 32768u;
                                v_410 = v_407 & 2147483647u;
                                v_411 = v_410 > 2139095040u;
                                if (v_411) {
                                    v_412 = v_409 | 32256u;
                                    FloatToHalf_ret_1 = v_412;
                                    break;
                                }
                                v_413 = v_410 >= 1199566848u;
                                if (v_413) {
                                    v_414 = v_409 | 31744u;
                                    FloatToHalf_ret_1 = v_414;
                                    break;
                                }
                                v_415 = v_410 < 855638017u;
                                if (v_415) {
                                    FloatToHalf_ret_1 = v_409;
                                    break;
                                }
                                v_416 = v_410 >> 23u;
                                v_417 = v_416 < 113u;
                                if (v_417) {
                                    v_418 = v_410 & 8388607u;
                                    v_419 = v_418 | 8388608u;
                                    v_420 = 126u - v_416;
                                    v_421 = v_420 & 31u;
                                    v_422 = v_419 >> ((v_421 & 31u));
                                    v_423 = 1u << ((v_421 & 31u));
                                    v_424 = v_423 - 1u;
                                    v_425 = v_419 & v_424;
                                    v_426 = v_420 - 1u;
                                    v_427 = v_426 & 31u;
                                    v_428 = 1u << ((v_427 & 31u));
                                    v_429 = v_425 > v_428;
                                    if (v_429) {
                                        sc_13 = v_429;
                                    } else {
                                        v_430 = v_425 == v_428;
                                        if (v_430) {
                                            v_431 = v_422 & 1u;
                                            v_432 = v_431 != 0u;
                                            sc_14 = v_432;
                                        } else {
                                            sc_14 = v_430;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_433 = v_422 + 1u;
                                        q_2 = v_433;
                                    } else {
                                        q_2 = v_422;
                                    }
                                    v_434 = v_409 | q_2;
                                    FloatToHalf_ret_1 = v_434;
                                    break;
                                }
                                v_435 = v_410 & 8388607u;
                                v_436 = v_416 - 112u;
                                v_437 = v_436 << 10u;
                                v_438 = v_435 >> 13u;
                                v_439 = v_437 | v_438;
                                v_440 = v_435 & 8191u;
                                v_441 = v_440 > 4096u;
                                if (v_441) {
                                    sc_15 = v_441;
                                } else {
                                    v_442 = v_440 == 4096u;
                                    if (v_442) {
                                        v_443 = v_439 & 1u;
                                        v_444 = v_443 != 0u;
                                        sc_16 = v_444;
                                    } else {
                                        sc_16 = v_442;
                                    }
                                    sc_15 = sc_16;
                                }
                                if (sc_15) {
                                    v_445 = v_439 + 1u;
                                    q_3 = v_445;
                                } else {
                                    q_3 = v_439;
                                }
                                v_446 = v_409 | q_3;
                                FloatToHalf_ret_1 = v_446;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_447 = as_type<uint>(cond_6);
                                v_448 = v_447 >> 16u;
                                v_449 = v_448 & 32768u;
                                v_450 = v_447 & 2147483647u;
                                v_451 = v_450 > 2139095040u;
                                if (v_451) {
                                    v_452 = v_449 | 32256u;
                                    FloatToHalf_ret_2 = v_452;
                                    break;
                                }
                                v_453 = v_450 >= 1199566848u;
                                if (v_453) {
                                    v_454 = v_449 | 31744u;
                                    FloatToHalf_ret_2 = v_454;
                                    break;
                                }
                                v_455 = v_450 < 855638017u;
                                if (v_455) {
                                    FloatToHalf_ret_2 = v_449;
                                    break;
                                }
                                v_456 = v_450 >> 23u;
                                v_457 = v_456 < 113u;
                                if (v_457) {
                                    v_458 = v_450 & 8388607u;
                                    v_459 = v_458 | 8388608u;
                                    v_460 = 126u - v_456;
                                    v_461 = v_460 & 31u;
                                    v_462 = v_459 >> ((v_461 & 31u));
                                    v_463 = 1u << ((v_461 & 31u));
                                    v_464 = v_463 - 1u;
                                    v_465 = v_459 & v_464;
                                    v_466 = v_460 - 1u;
                                    v_467 = v_466 & 31u;
                                    v_468 = 1u << ((v_467 & 31u));
                                    v_469 = v_465 > v_468;
                                    if (v_469) {
                                        sc_17 = v_469;
                                    } else {
                                        v_470 = v_465 == v_468;
                                        if (v_470) {
                                            v_471 = v_462 & 1u;
                                            v_472 = v_471 != 0u;
                                            sc_18 = v_472;
                                        } else {
                                            sc_18 = v_470;
                                        }
                                        sc_17 = sc_18;
                                    }
                                    if (sc_17) {
                                        v_473 = v_462 + 1u;
                                        q_4 = v_473;
                                    } else {
                                        q_4 = v_462;
                                    }
                                    v_474 = v_449 | q_4;
                                    FloatToHalf_ret_2 = v_474;
                                    break;
                                }
                                v_475 = v_450 & 8388607u;
                                v_476 = v_456 - 112u;
                                v_477 = v_476 << 10u;
                                v_478 = v_475 >> 13u;
                                v_479 = v_477 | v_478;
                                v_480 = v_475 & 8191u;
                                v_481 = v_480 > 4096u;
                                if (v_481) {
                                    sc_19 = v_481;
                                } else {
                                    v_482 = v_480 == 4096u;
                                    if (v_482) {
                                        v_483 = v_479 & 1u;
                                        v_484 = v_483 != 0u;
                                        sc_20 = v_484;
                                    } else {
                                        sc_20 = v_482;
                                    }
                                    sc_19 = sc_20;
                                }
                                if (sc_19) {
                                    v_485 = v_479 + 1u;
                                    q_5 = v_485;
                                } else {
                                    q_5 = v_479;
                                }
                                v_486 = v_449 | q_5;
                                FloatToHalf_ret_2 = v_486;
                                break;
                            }
                            break;
                        }
                        v_487 = FloatToHalf_ret_2 << 16u;
                        v_488 = FloatToHalf_ret_1 | v_487;
                        AO.data[v_406] = v_488;
                    }
                    v_489 = e + 2u;
                    e = v_489;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_490 = n + 1u;
            n = v_490;
        }
        break;
    }
    return;
}

