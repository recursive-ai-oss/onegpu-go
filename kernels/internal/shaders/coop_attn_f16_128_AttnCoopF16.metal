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
    threadgroup array<half, 8704> Qs;
    threadgroup array<half, 2176> Ks;
    threadgroup array<half, 2176> Vs;
    threadgroup array<float, 1536> Ss;
    threadgroup array<half, 1536> Ps;
    threadgroup array<float, 1024> Os;
    thread uint3 AttnCoopF16_gid = uint3(AttnCoopF16_gid_in);
    thread uint3 AttnCoopF16_tid = uint3(AttnCoopF16_tid_in);
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
    CoopMatrix_float_16x16_Acc o2;
    CoopMatrix_float_16x16_Acc o3;
    CoopMatrix_float_16x16_Acc o4;
    CoopMatrix_float_16x16_Acc o5;
    CoopMatrix_float_16x16_Acc o6;
    CoopMatrix_float_16x16_Acc o7;
    CoopMatrix_float_16x16_Acc s0;
    CoopMatrix_half_16x16_A qa;
    CoopMatrix_half_16x16_B kb0;
    CoopMatrix_half_16x16_A pa;
    CoopMatrix_half_16x16_B v0;
    CoopMatrix_half_16x16_B v1;
    CoopMatrix_half_16x16_B v2;
    CoopMatrix_half_16x16_B v3;
    CoopMatrix_half_16x16_B v4;
    CoopMatrix_half_16x16_B v5;
    CoopMatrix_half_16x16_B v6;
    CoopMatrix_half_16x16_B v7;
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
    uint v_181;
    CoopMatrix_float_16x16_Acc v_182;
    float rowMax_2;
    bool bad_2;
    float lsum_2;
    uint j;
    bool v_183;
    uint v_184;
    bool v_185;
    uint v_186;
    uint v_187;
    float v_188;
    float v_189;
    float v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    float v_195;
    float v_196;
    float s;
    uint v_197;
    uint v_198;
    bool v_199;
    uint v_200;
    bool v_201;
    bool sc_2;
    bool sc_3;
    bool v_202;
    float rowMax_3;
    bool bad_3;
    float p;
    bool v_203;
    bool v_204;
    float v_205;
    float rowMax_4;
    float p_1;
    float v_206;
    float v_207;
    float rowMax_5;
    float p_2;
    float rowMax_6;
    bool bad_4;
    float p_3;
    bool v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    bool v_213;
    uint v_214;
    uint FloatToHalf_ret;
    bool v_215;
    uint v_216;
    bool v_217;
    uint v_218;
    bool v_219;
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
    bool v_231;
    bool sc_4;
    bool v_232;
    uint v_233;
    bool v_234;
    bool sc_5;
    uint v_235;
    uint q;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    bool v_243;
    bool sc_6;
    bool v_244;
    uint v_245;
    bool v_246;
    bool sc_7;
    uint v_247;
    uint q_1;
    uint v_248;
    float2 v_249;
    float v_250;
    half v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    bool v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    float v_263;
    float HalfToFloat_ret;
    bool v_264;
    bool v_265;
    float v_266;
    float v_267;
    float v_268;
    uint v_269;
    uint v_270;
    float v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    float v_277;
    float v_278;
    float lsum_3;
    uint v_279;
    bool v_280;
    uint kk_1;
    bool v_281;
    uint v_282;
    uint v_283;
    CoopMatrix_half_16x16_A v_284;
    uint v_285;
    CoopMatrix_half_16x16_B v_286;
    CoopMatrix_half_16x16_A v_287;
    CoopMatrix_half_16x16_B v_288;
    CoopMatrix_float_16x16_Acc v_289;
    CoopMatrix_float_16x16_Acc v_290;
    uint v_291;
    CoopMatrix_half_16x16_B v_292;
    CoopMatrix_half_16x16_A v_293;
    CoopMatrix_half_16x16_B v_294;
    CoopMatrix_float_16x16_Acc v_295;
    CoopMatrix_float_16x16_Acc v_296;
    uint v_297;
    CoopMatrix_half_16x16_B v_298;
    CoopMatrix_half_16x16_A v_299;
    CoopMatrix_half_16x16_B v_300;
    CoopMatrix_float_16x16_Acc v_301;
    CoopMatrix_float_16x16_Acc v_302;
    uint v_303;
    CoopMatrix_half_16x16_B v_304;
    CoopMatrix_half_16x16_A v_305;
    CoopMatrix_half_16x16_B v_306;
    CoopMatrix_float_16x16_Acc v_307;
    CoopMatrix_float_16x16_Acc v_308;
    uint v_309;
    CoopMatrix_half_16x16_B v_310;
    CoopMatrix_half_16x16_A v_311;
    CoopMatrix_half_16x16_B v_312;
    CoopMatrix_float_16x16_Acc v_313;
    CoopMatrix_float_16x16_Acc v_314;
    uint v_315;
    CoopMatrix_half_16x16_B v_316;
    CoopMatrix_half_16x16_A v_317;
    CoopMatrix_half_16x16_B v_318;
    CoopMatrix_float_16x16_Acc v_319;
    CoopMatrix_float_16x16_Acc v_320;
    uint v_321;
    CoopMatrix_half_16x16_B v_322;
    CoopMatrix_half_16x16_A v_323;
    CoopMatrix_half_16x16_B v_324;
    CoopMatrix_float_16x16_Acc v_325;
    CoopMatrix_float_16x16_Acc v_326;
    uint v_327;
    CoopMatrix_half_16x16_B v_328;
    CoopMatrix_half_16x16_A v_329;
    CoopMatrix_half_16x16_B v_330;
    CoopMatrix_float_16x16_Acc v_331;
    CoopMatrix_float_16x16_Acc v_332;
    uint v_333;
    uint v_334;
    bool v_335;
    uint v_336;
    float v_337;
    float v_338;
    uint cond;
    uint v_339;
    bool sc_8;
    bool v_340;
    uint v_341;
    bool v_342;
    bool sc_9;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_343;
    uint v_344;
    float v_345;
    float v_346;
    bool v_347;
    uint v_348;
    bool v_349;
    bool sc_10;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    bool v_370;
    bool sc_11;
    bool v_371;
    bool sc_12;
    float cond_1;
    bool v_372;
    float cond_2;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint n;
    bool v_380;
    bool v_381;
    uint v_382;
    CoopMatrix_float_16x16_Acc v_383;
    bool v_384;
    uint v_385;
    CoopMatrix_float_16x16_Acc v_386;
    bool v_387;
    uint v_388;
    CoopMatrix_float_16x16_Acc v_389;
    bool v_390;
    uint v_391;
    CoopMatrix_float_16x16_Acc v_392;
    bool v_393;
    uint v_394;
    CoopMatrix_float_16x16_Acc v_395;
    bool v_396;
    uint v_397;
    CoopMatrix_float_16x16_Acc v_398;
    bool v_399;
    uint v_400;
    CoopMatrix_float_16x16_Acc v_401;
    bool v_402;
    uint v_403;
    CoopMatrix_float_16x16_Acc v_404;
    uint e;
    bool v_405;
    uint v_406;
    uint v_407;
    uint v_408;
    uint v_409;
    bool v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    float v_416;
    uint v_417;
    float v_418;
    uint v_419;
    uint v_420;
    uint v_421;
    uint v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    uint v_426;
    uint v_427;
    float cond_3;
    bool v_428;
    float cond_4;
    float cond_5;
    float v_429;
    float cond_6;
    bool v_430;
    float cond_7;
    float cond_8;
    float v_431;
    uint v_432;
    uint v_433;
    uint v_434;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    bool v_440;
    uint v_441;
    uint FloatToHalf_ret_1;
    bool v_442;
    uint v_443;
    bool v_444;
    uint v_445;
    bool v_446;
    uint v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    uint v_456;
    uint v_457;
    bool v_458;
    bool sc_13;
    bool v_459;
    uint v_460;
    bool v_461;
    bool sc_14;
    uint v_462;
    uint q_2;
    uint v_463;
    uint v_464;
    uint v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    uint v_469;
    bool v_470;
    bool sc_15;
    bool v_471;
    uint v_472;
    bool v_473;
    bool sc_16;
    uint v_474;
    uint q_3;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    uint v_479;
    bool v_480;
    uint v_481;
    uint FloatToHalf_ret_2;
    bool v_482;
    uint v_483;
    bool v_484;
    uint v_485;
    bool v_486;
    uint v_487;
    uint v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    uint v_493;
    uint v_494;
    uint v_495;
    uint v_496;
    uint v_497;
    bool v_498;
    bool sc_17;
    bool v_499;
    uint v_500;
    bool v_501;
    bool sc_18;
    uint v_502;
    uint q_4;
    uint v_503;
    uint v_504;
    uint v_505;
    uint v_506;
    uint v_507;
    uint v_508;
    uint v_509;
    bool v_510;
    bool sc_19;
    bool v_511;
    uint v_512;
    bool v_513;
    bool sc_20;
    uint v_514;
    uint q_5;
    uint v_515;
    uint v_516;
    uint v_517;
    uint v_518;
    uint v_519;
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
            v_45 = i < 8192u;
            if (!(v_45)) {
                break;
            }
            v_46 = i / 128u;
            v_47 = i % 128u;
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
            v_75 = v_46 * 136u;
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
        o4 = coopZero_CoopMatrix_float_16x16_Acc();
        o5 = coopZero_CoopMatrix_float_16x16_Acc();
        o6 = coopZero_CoopMatrix_float_16x16_Acc();
        o7 = coopZero_CoopMatrix_float_16x16_Acc();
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
                    v_114 = i_1 / 128u;
                    v_115 = i_1 % 128u;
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
                    v_164 = v_114 * 136u;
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
                kk = 0u;
                while (true) {
                    v_170 = kk < 8u;
                    if (!(v_170)) {
                        break;
                    }
                    qa = coopZero_CoopMatrix_half_16x16_A();
                    v_171 = v_37 * 136u;
                    v_172 = kk * 16u;
                    v_173 = v_171 + v_172;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_174.t[i1 * 2 + j2], &(Qs[v_173]) + (i1 * 8) * 136u + j2 * 8, ulong(136u));
                        }
                    }
                    qa = v_174;
                    kb0 = coopZero_CoopMatrix_half_16x16_B();
                    for (uint i3 = 0; i3 < 2; i3++) {
                        for (uint j4 = 0; j4 < 2; j4++) {
                            simdgroup_load(v_175.t[i3 * 2 + j4], &(Ks[v_172]) + (j4 * 8) * 136u + i3 * 8, ulong(136u), ulong2(0, 0), true);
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
                    v_180 = kk + 1u;
                    kk = v_180;
                }
                v_181 = v_37 * 24u;
                v_182 = s0;
                for (uint i8 = 0; i8 < 2; i8++) {
                    for (uint j9 = 0; j9 < 2; j9++) {
                        simdgroup_store(v_182.t[i8 * 2 + j9], &(Ss[v_181]) + (i8 * 8) * 24u + j9 * 8, ulong(24u));
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                rowMax_2 = rowMax_1;
                bad_2 = bad_1;
                lsum_2 = lsum_1;
                j = v_36;
                while (true) {
                    v_183 = j < 16u;
                    if (!(v_183)) {
                        break;
                    }
                    v_184 = kt + j;
                    v_185 = v_184 < lim_2;
                    if (v_185) {
                        v_186 = v_38 * 24u;
                        v_187 = v_186 + j;
                        v_188 = Ss[v_187];
                        v_189 = ap.scale;
                        v_190 = v_188 * v_189;
                        if (v_26) {
                            v_191 = v_110 + v_184;
                            v_192 = v_191 * 4u;
                            v_193 = v_192 >> 2u;
                            v_194 = AM.data[v_193];
                            v_195 = as_type<float>(v_194);
                            v_196 = v_190 + v_195;
                            s = v_196;
                        } else {
                            s = v_190;
                        }
                        v_197 = as_type<uint>(s);
                        v_198 = v_197 & 2139095040u;
                        v_199 = v_198 == 2139095040u;
                        if (v_199) {
                            v_200 = v_197 & 8388607u;
                            v_201 = v_200 != 0u;
                            sc_2 = v_201;
                        } else {
                            sc_2 = v_199;
                        }
                        if (sc_2) {
                            sc_3 = sc_2;
                        } else {
                            v_202 = v_197 == 2139095040u;
                            sc_3 = v_202;
                        }
                        if (sc_3) {
                            rowMax_3 = rowMax_2;
                            bad_3 = true;
                            p = 0.0f;
                        } else {
                            v_203 = v_197 != 4286578688u;
                            if (v_203) {
                                v_204 = pass == 0u;
                                if (v_204) {
                                    v_205 = max(rowMax_2, s);
                                    rowMax_4 = v_205;
                                    p_1 = 0.0f;
                                } else {
                                    v_206 = s - rowMax_2;
                                    v_207 = exp(v_206);
                                    rowMax_4 = rowMax_2;
                                    p_1 = v_207;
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
                    v_208 = pass == 1u;
                    if (v_208) {
                        while (true) {
                            while (true) {
                                v_209 = as_type<uint>(p_3);
                                v_210 = v_209 >> 16u;
                                v_211 = v_210 & 32768u;
                                v_212 = v_209 & 2147483647u;
                                v_213 = v_212 > 2139095040u;
                                if (v_213) {
                                    v_214 = v_211 | 32256u;
                                    FloatToHalf_ret = v_214;
                                    break;
                                }
                                v_215 = v_212 >= 1199566848u;
                                if (v_215) {
                                    v_216 = v_211 | 31744u;
                                    FloatToHalf_ret = v_216;
                                    break;
                                }
                                v_217 = v_212 < 855638017u;
                                if (v_217) {
                                    FloatToHalf_ret = v_211;
                                    break;
                                }
                                v_218 = v_212 >> 23u;
                                v_219 = v_218 < 113u;
                                if (v_219) {
                                    v_220 = v_212 & 8388607u;
                                    v_221 = v_220 | 8388608u;
                                    v_222 = 126u - v_218;
                                    v_223 = v_222 & 31u;
                                    v_224 = v_221 >> ((v_223 & 31u));
                                    v_225 = 1u << ((v_223 & 31u));
                                    v_226 = v_225 - 1u;
                                    v_227 = v_221 & v_226;
                                    v_228 = v_222 - 1u;
                                    v_229 = v_228 & 31u;
                                    v_230 = 1u << ((v_229 & 31u));
                                    v_231 = v_227 > v_230;
                                    if (v_231) {
                                        sc_4 = v_231;
                                    } else {
                                        v_232 = v_227 == v_230;
                                        if (v_232) {
                                            v_233 = v_224 & 1u;
                                            v_234 = v_233 != 0u;
                                            sc_5 = v_234;
                                        } else {
                                            sc_5 = v_232;
                                        }
                                        sc_4 = sc_5;
                                    }
                                    if (sc_4) {
                                        v_235 = v_224 + 1u;
                                        q = v_235;
                                    } else {
                                        q = v_224;
                                    }
                                    v_236 = v_211 | q;
                                    FloatToHalf_ret = v_236;
                                    break;
                                }
                                v_237 = v_212 & 8388607u;
                                v_238 = v_218 - 112u;
                                v_239 = v_238 << 10u;
                                v_240 = v_237 >> 13u;
                                v_241 = v_239 | v_240;
                                v_242 = v_237 & 8191u;
                                v_243 = v_242 > 4096u;
                                if (v_243) {
                                    sc_6 = v_243;
                                } else {
                                    v_244 = v_242 == 4096u;
                                    if (v_244) {
                                        v_245 = v_241 & 1u;
                                        v_246 = v_245 != 0u;
                                        sc_7 = v_246;
                                    } else {
                                        sc_7 = v_244;
                                    }
                                    sc_6 = sc_7;
                                }
                                if (sc_6) {
                                    v_247 = v_241 + 1u;
                                    q_1 = v_247;
                                } else {
                                    q_1 = v_241;
                                }
                                v_248 = v_211 | q_1;
                                FloatToHalf_ret = v_248;
                                break;
                            }
                            break;
                        }
                        v_249 = float2(as_type<half2>(FloatToHalf_ret));
                        v_250 = v_249.x;
                        v_251 = half(v_250);
                        v_252 = v_38 * 24u;
                        v_253 = v_252 + j;
                        Ps[v_253] = v_251;
                        while (true) {
                            while (true) {
                                v_254 = FloatToHalf_ret & 32768u;
                                v_255 = v_254 << 16u;
                                v_256 = FloatToHalf_ret >> 10u;
                                v_257 = v_256 & 31u;
                                v_258 = FloatToHalf_ret & 1023u;
                                v_259 = v_257 == 31u;
                                if (v_259) {
                                    v_260 = v_255 | 2139095040u;
                                    v_261 = v_258 << 13u;
                                    v_262 = v_260 | v_261;
                                    v_263 = as_type<float>(v_262);
                                    HalfToFloat_ret = v_263;
                                    break;
                                }
                                v_264 = v_257 == 0u;
                                if (v_264) {
                                    v_265 = v_258 == 0u;
                                    if (v_265) {
                                        v_266 = as_type<float>(v_255);
                                        HalfToFloat_ret = v_266;
                                        break;
                                    }
                                    v_267 = float(v_258);
                                    v_268 = v_267 * (5.9604645e-08f);
                                    v_269 = as_type<uint>(v_268);
                                    v_270 = v_269 | v_255;
                                    v_271 = as_type<float>(v_270);
                                    HalfToFloat_ret = v_271;
                                    break;
                                }
                                v_272 = v_257 + 112u;
                                v_273 = v_272 << 23u;
                                v_274 = v_255 | v_273;
                                v_275 = v_258 << 13u;
                                v_276 = v_274 | v_275;
                                v_277 = as_type<float>(v_276);
                                HalfToFloat_ret = v_277;
                                break;
                            }
                            break;
                        }
                        v_278 = lsum_2 + HalfToFloat_ret;
                        lsum_3 = v_278;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_279 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_279;
                }
                v_280 = pass == 1u;
                if (v_280) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    kk_1 = 0u;
                    while (true) {
                        v_281 = kk_1 < 1u;
                        if (!(v_281)) {
                            break;
                        }
                        pa = coopZero_CoopMatrix_half_16x16_A();
                        v_282 = kk_1 * 16u;
                        v_283 = v_181 + v_282;
                        for (uint i10 = 0; i10 < 2; i10++) {
                            for (uint j11 = 0; j11 < 2; j11++) {
                                simdgroup_load(v_284.t[i10 * 2 + j11], &(Ps[v_283]) + (i10 * 8) * 24u + j11 * 8, ulong(24u));
                            }
                        }
                        pa = v_284;
                        v0 = coopZero_CoopMatrix_half_16x16_B();
                        v_285 = v_282 * 136u;
                        for (uint i12 = 0; i12 < 2; i12++) {
                            for (uint j13 = 0; j13 < 2; j13++) {
                                simdgroup_load(v_286.t[i12 * 2 + j13], &(Vs[v_285]) + (i12 * 8) * 136u + j13 * 8, ulong(136u));
                            }
                        }
                        v0 = v_286;
                        v_287 = pa;
                        v_288 = v0;
                        v_289 = o0;
                        for (uint i14 = 0; i14 < 2; i14++) {
                            for (uint j15 = 0; j15 < 2; j15++) {
                                auto acc = v_289.t[i14 * 2 + j15];
                                for (uint k16 = 0; k16 < 2; k16++) simdgroup_multiply_accumulate(acc, v_287.t[i14 * 2 + k16], v_288.t[k16 * 2 + j15], acc);
                                v_290.t[i14 * 2 + j15] = acc;
                            }
                        }
                        o0 = v_290;
                        v1 = coopZero_CoopMatrix_half_16x16_B();
                        v_291 = v_285 + 16u;
                        for (uint i17 = 0; i17 < 2; i17++) {
                            for (uint j18 = 0; j18 < 2; j18++) {
                                simdgroup_load(v_292.t[i17 * 2 + j18], &(Vs[v_291]) + (i17 * 8) * 136u + j18 * 8, ulong(136u));
                            }
                        }
                        v1 = v_292;
                        v_293 = pa;
                        v_294 = v1;
                        v_295 = o1;
                        for (uint i19 = 0; i19 < 2; i19++) {
                            for (uint j20 = 0; j20 < 2; j20++) {
                                auto acc = v_295.t[i19 * 2 + j20];
                                for (uint k21 = 0; k21 < 2; k21++) simdgroup_multiply_accumulate(acc, v_293.t[i19 * 2 + k21], v_294.t[k21 * 2 + j20], acc);
                                v_296.t[i19 * 2 + j20] = acc;
                            }
                        }
                        o1 = v_296;
                        v2 = coopZero_CoopMatrix_half_16x16_B();
                        v_297 = v_285 + 32u;
                        for (uint i22 = 0; i22 < 2; i22++) {
                            for (uint j23 = 0; j23 < 2; j23++) {
                                simdgroup_load(v_298.t[i22 * 2 + j23], &(Vs[v_297]) + (i22 * 8) * 136u + j23 * 8, ulong(136u));
                            }
                        }
                        v2 = v_298;
                        v_299 = pa;
                        v_300 = v2;
                        v_301 = o2;
                        for (uint i24 = 0; i24 < 2; i24++) {
                            for (uint j25 = 0; j25 < 2; j25++) {
                                auto acc = v_301.t[i24 * 2 + j25];
                                for (uint k26 = 0; k26 < 2; k26++) simdgroup_multiply_accumulate(acc, v_299.t[i24 * 2 + k26], v_300.t[k26 * 2 + j25], acc);
                                v_302.t[i24 * 2 + j25] = acc;
                            }
                        }
                        o2 = v_302;
                        v3 = coopZero_CoopMatrix_half_16x16_B();
                        v_303 = v_285 + 48u;
                        for (uint i27 = 0; i27 < 2; i27++) {
                            for (uint j28 = 0; j28 < 2; j28++) {
                                simdgroup_load(v_304.t[i27 * 2 + j28], &(Vs[v_303]) + (i27 * 8) * 136u + j28 * 8, ulong(136u));
                            }
                        }
                        v3 = v_304;
                        v_305 = pa;
                        v_306 = v3;
                        v_307 = o3;
                        for (uint i29 = 0; i29 < 2; i29++) {
                            for (uint j30 = 0; j30 < 2; j30++) {
                                auto acc = v_307.t[i29 * 2 + j30];
                                for (uint k31 = 0; k31 < 2; k31++) simdgroup_multiply_accumulate(acc, v_305.t[i29 * 2 + k31], v_306.t[k31 * 2 + j30], acc);
                                v_308.t[i29 * 2 + j30] = acc;
                            }
                        }
                        o3 = v_308;
                        v4 = coopZero_CoopMatrix_half_16x16_B();
                        v_309 = v_285 + 64u;
                        for (uint i32 = 0; i32 < 2; i32++) {
                            for (uint j33 = 0; j33 < 2; j33++) {
                                simdgroup_load(v_310.t[i32 * 2 + j33], &(Vs[v_309]) + (i32 * 8) * 136u + j33 * 8, ulong(136u));
                            }
                        }
                        v4 = v_310;
                        v_311 = pa;
                        v_312 = v4;
                        v_313 = o4;
                        for (uint i34 = 0; i34 < 2; i34++) {
                            for (uint j35 = 0; j35 < 2; j35++) {
                                auto acc = v_313.t[i34 * 2 + j35];
                                for (uint k36 = 0; k36 < 2; k36++) simdgroup_multiply_accumulate(acc, v_311.t[i34 * 2 + k36], v_312.t[k36 * 2 + j35], acc);
                                v_314.t[i34 * 2 + j35] = acc;
                            }
                        }
                        o4 = v_314;
                        v5 = coopZero_CoopMatrix_half_16x16_B();
                        v_315 = v_285 + 80u;
                        for (uint i37 = 0; i37 < 2; i37++) {
                            for (uint j38 = 0; j38 < 2; j38++) {
                                simdgroup_load(v_316.t[i37 * 2 + j38], &(Vs[v_315]) + (i37 * 8) * 136u + j38 * 8, ulong(136u));
                            }
                        }
                        v5 = v_316;
                        v_317 = pa;
                        v_318 = v5;
                        v_319 = o5;
                        for (uint i39 = 0; i39 < 2; i39++) {
                            for (uint j40 = 0; j40 < 2; j40++) {
                                auto acc = v_319.t[i39 * 2 + j40];
                                for (uint k41 = 0; k41 < 2; k41++) simdgroup_multiply_accumulate(acc, v_317.t[i39 * 2 + k41], v_318.t[k41 * 2 + j40], acc);
                                v_320.t[i39 * 2 + j40] = acc;
                            }
                        }
                        o5 = v_320;
                        v6 = coopZero_CoopMatrix_half_16x16_B();
                        v_321 = v_285 + 96u;
                        for (uint i42 = 0; i42 < 2; i42++) {
                            for (uint j43 = 0; j43 < 2; j43++) {
                                simdgroup_load(v_322.t[i42 * 2 + j43], &(Vs[v_321]) + (i42 * 8) * 136u + j43 * 8, ulong(136u));
                            }
                        }
                        v6 = v_322;
                        v_323 = pa;
                        v_324 = v6;
                        v_325 = o6;
                        for (uint i44 = 0; i44 < 2; i44++) {
                            for (uint j45 = 0; j45 < 2; j45++) {
                                auto acc = v_325.t[i44 * 2 + j45];
                                for (uint k46 = 0; k46 < 2; k46++) simdgroup_multiply_accumulate(acc, v_323.t[i44 * 2 + k46], v_324.t[k46 * 2 + j45], acc);
                                v_326.t[i44 * 2 + j45] = acc;
                            }
                        }
                        o6 = v_326;
                        v7 = coopZero_CoopMatrix_half_16x16_B();
                        v_327 = v_285 + 112u;
                        for (uint i47 = 0; i47 < 2; i47++) {
                            for (uint j48 = 0; j48 < 2; j48++) {
                                simdgroup_load(v_328.t[i47 * 2 + j48], &(Vs[v_327]) + (i47 * 8) * 136u + j48 * 8, ulong(136u));
                            }
                        }
                        v7 = v_328;
                        v_329 = pa;
                        v_330 = v7;
                        v_331 = o7;
                        for (uint i49 = 0; i49 < 2; i49++) {
                            for (uint j50 = 0; j50 < 2; j50++) {
                                auto acc = v_331.t[i49 * 2 + j50];
                                for (uint k51 = 0; k51 < 2; k51++) simdgroup_multiply_accumulate(acc, v_329.t[i49 * 2 + k51], v_330.t[k51 * 2 + j50], acc);
                                v_332.t[i49 * 2 + j50] = acc;
                            }
                        }
                        o7 = v_332;
                        v_333 = kk_1 + 1u;
                        kk_1 = v_333;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_334 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_334;
            }
            v_335 = pass == 0u;
            if (v_335) {
                v_336 = v_34 ^ 16u;
                v_337 = simd_shuffle(rowMax_1, ushort(v_336));
                v_338 = max(rowMax_1, v_337);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_339 = simd_shuffle(cond, ushort(v_336));
                if (bad_1) {
                    sc_8 = bad_1;
                } else {
                    v_340 = v_339 != 0u;
                    sc_8 = v_340;
                }
                v_341 = as_type<uint>(v_338);
                v_342 = v_341 == 4286578688u;
                if (v_342) {
                    sc_9 = v_342;
                } else {
                    sc_9 = sc_8;
                }
                if (sc_9) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_338;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_8;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_343 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_343;
        }
        v_344 = v_34 ^ 16u;
        v_345 = simd_shuffle(lsum, ushort(v_344));
        v_346 = lsum + v_345;
        v_347 = !bad;
        if (v_347) {
            v_348 = as_type<uint>(rowMax);
            v_349 = v_348 != 4286578688u;
            sc_10 = v_349;
        } else {
            sc_10 = v_347;
        }
        v_350 = ap.oo;
        v_351 = ap.obs;
        v_352 = v_19 * v_351;
        v_353 = v_350 + v_352;
        v_354 = ap.ohs;
        v_355 = v_16 * v_354;
        v_356 = v_353 + v_355;
        v_357 = ap.ors;
        v_358 = v_40 * v_357;
        v_359 = v_356 + v_358;
        v_360 = v_20 * v_18;
        v_361 = v_360 * v_15;
        v_362 = v_19 * v_15;
        v_363 = v_361 + v_362;
        v_364 = v_363 + v_16;
        v_365 = v_364 * v_9;
        v_366 = v_365 + v_40;
        v_367 = ap.hd;
        v_368 = v_367 + 2u;
        v_369 = v_366 * v_368;
        v_370 = v_23 > 1u;
        if (v_370) {
            sc_11 = v_41;
        } else {
            sc_11 = v_370;
        }
        if (sc_11) {
            v_371 = v_36 == 0u;
            sc_12 = v_371;
        } else {
            sc_12 = sc_11;
        }
        if (sc_12) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_372 = v_346 == 0.0f;
                if (v_372) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_373 = v_369 * 4u;
            v_374 = v_373 >> 2u;
            v_375 = as_type<uint>(cond_1);
            AS.data[v_374] = v_375;
            v_376 = v_369 + 1u;
            v_377 = v_376 * 4u;
            v_378 = v_377 >> 2u;
            v_379 = as_type<uint>(v_346);
            AS.data[v_378] = v_379;
        }
        n = 0u;
        while (true) {
            v_380 = n < 8u;
            if (!(v_380)) {
                break;
            }
            v_381 = n == 0u;
            if (v_381) {
                v_382 = v_33 * 256u;
                v_383 = o0;
                for (uint i52 = 0; i52 < 2; i52++) {
                    for (uint j53 = 0; j53 < 2; j53++) {
                        simdgroup_store(v_383.t[i52 * 2 + j53], &(Os[v_382]) + (i52 * 8) * 16u + j53 * 8, ulong(16u));
                    }
                }
            }
            v_384 = n == 1u;
            if (v_384) {
                v_385 = v_33 * 256u;
                v_386 = o1;
                for (uint i54 = 0; i54 < 2; i54++) {
                    for (uint j55 = 0; j55 < 2; j55++) {
                        simdgroup_store(v_386.t[i54 * 2 + j55], &(Os[v_385]) + (i54 * 8) * 16u + j55 * 8, ulong(16u));
                    }
                }
            }
            v_387 = n == 2u;
            if (v_387) {
                v_388 = v_33 * 256u;
                v_389 = o2;
                for (uint i56 = 0; i56 < 2; i56++) {
                    for (uint j57 = 0; j57 < 2; j57++) {
                        simdgroup_store(v_389.t[i56 * 2 + j57], &(Os[v_388]) + (i56 * 8) * 16u + j57 * 8, ulong(16u));
                    }
                }
            }
            v_390 = n == 3u;
            if (v_390) {
                v_391 = v_33 * 256u;
                v_392 = o3;
                for (uint i58 = 0; i58 < 2; i58++) {
                    for (uint j59 = 0; j59 < 2; j59++) {
                        simdgroup_store(v_392.t[i58 * 2 + j59], &(Os[v_391]) + (i58 * 8) * 16u + j59 * 8, ulong(16u));
                    }
                }
            }
            v_393 = n == 4u;
            if (v_393) {
                v_394 = v_33 * 256u;
                v_395 = o4;
                for (uint i60 = 0; i60 < 2; i60++) {
                    for (uint j61 = 0; j61 < 2; j61++) {
                        simdgroup_store(v_395.t[i60 * 2 + j61], &(Os[v_394]) + (i60 * 8) * 16u + j61 * 8, ulong(16u));
                    }
                }
            }
            v_396 = n == 5u;
            if (v_396) {
                v_397 = v_33 * 256u;
                v_398 = o5;
                for (uint i62 = 0; i62 < 2; i62++) {
                    for (uint j63 = 0; j63 < 2; j63++) {
                        simdgroup_store(v_398.t[i62 * 2 + j63], &(Os[v_397]) + (i62 * 8) * 16u + j63 * 8, ulong(16u));
                    }
                }
            }
            v_399 = n == 6u;
            if (v_399) {
                v_400 = v_33 * 256u;
                v_401 = o6;
                for (uint i64 = 0; i64 < 2; i64++) {
                    for (uint j65 = 0; j65 < 2; j65++) {
                        simdgroup_store(v_401.t[i64 * 2 + j65], &(Os[v_400]) + (i64 * 8) * 16u + j65 * 8, ulong(16u));
                    }
                }
            }
            v_402 = n == 7u;
            if (v_402) {
                v_403 = v_33 * 256u;
                v_404 = o7;
                for (uint i66 = 0; i66 < 2; i66++) {
                    for (uint j67 = 0; j67 < 2; j67++) {
                        simdgroup_store(v_404.t[i66 * 2 + j67], &(Os[v_403]) + (i66 * 8) * 16u + j67 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_41) {
                e = 0u;
                while (true) {
                    v_405 = e < 8u;
                    if (!(v_405)) {
                        break;
                    }
                    v_406 = n * 16u;
                    v_407 = v_36 * 8u;
                    v_408 = v_406 + v_407;
                    v_409 = v_408 + e;
                    v_410 = v_409 >= v_367;
                    if (v_410) {
                        break;
                    }
                    v_411 = v_33 * 256u;
                    v_412 = v_35 * 16u;
                    v_413 = v_411 + v_412;
                    v_414 = v_413 + v_407;
                    v_415 = v_414 + e;
                    v_416 = Os[v_415];
                    v_417 = v_415 + 1u;
                    v_418 = Os[v_417];
                    if (v_370) {
                        v_419 = v_369 + 2u;
                        v_420 = v_419 + v_409;
                        v_421 = v_420 * 4u;
                        v_422 = v_421 >> 2u;
                        v_423 = as_type<uint>(v_416);
                        AS.data[v_422] = v_423;
                        v_424 = v_420 + 1u;
                        v_425 = v_424 * 4u;
                        v_426 = v_425 >> 2u;
                        v_427 = as_type<uint>(v_418);
                        AS.data[v_426] = v_427;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_428 = v_346 == 0.0f;
                            if (v_428) {
                                if (v_32) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_429 = v_416 / v_346;
                                cond_5 = v_429;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_430 = v_346 == 0.0f;
                            if (v_430) {
                                if (v_32) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_431 = v_418 / v_346;
                                cond_8 = v_431;
                            }
                            cond_6 = cond_8;
                        }
                        v_432 = v_359 + v_409;
                        v_433 = v_432 >> 1u;
                        v_434 = v_433 * 4u;
                        v_435 = v_434 >> 2u;
                        while (true) {
                            while (true) {
                                v_436 = as_type<uint>(cond_3);
                                v_437 = v_436 >> 16u;
                                v_438 = v_437 & 32768u;
                                v_439 = v_436 & 2147483647u;
                                v_440 = v_439 > 2139095040u;
                                if (v_440) {
                                    v_441 = v_438 | 32256u;
                                    FloatToHalf_ret_1 = v_441;
                                    break;
                                }
                                v_442 = v_439 >= 1199566848u;
                                if (v_442) {
                                    v_443 = v_438 | 31744u;
                                    FloatToHalf_ret_1 = v_443;
                                    break;
                                }
                                v_444 = v_439 < 855638017u;
                                if (v_444) {
                                    FloatToHalf_ret_1 = v_438;
                                    break;
                                }
                                v_445 = v_439 >> 23u;
                                v_446 = v_445 < 113u;
                                if (v_446) {
                                    v_447 = v_439 & 8388607u;
                                    v_448 = v_447 | 8388608u;
                                    v_449 = 126u - v_445;
                                    v_450 = v_449 & 31u;
                                    v_451 = v_448 >> ((v_450 & 31u));
                                    v_452 = 1u << ((v_450 & 31u));
                                    v_453 = v_452 - 1u;
                                    v_454 = v_448 & v_453;
                                    v_455 = v_449 - 1u;
                                    v_456 = v_455 & 31u;
                                    v_457 = 1u << ((v_456 & 31u));
                                    v_458 = v_454 > v_457;
                                    if (v_458) {
                                        sc_13 = v_458;
                                    } else {
                                        v_459 = v_454 == v_457;
                                        if (v_459) {
                                            v_460 = v_451 & 1u;
                                            v_461 = v_460 != 0u;
                                            sc_14 = v_461;
                                        } else {
                                            sc_14 = v_459;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_462 = v_451 + 1u;
                                        q_2 = v_462;
                                    } else {
                                        q_2 = v_451;
                                    }
                                    v_463 = v_438 | q_2;
                                    FloatToHalf_ret_1 = v_463;
                                    break;
                                }
                                v_464 = v_439 & 8388607u;
                                v_465 = v_445 - 112u;
                                v_466 = v_465 << 10u;
                                v_467 = v_464 >> 13u;
                                v_468 = v_466 | v_467;
                                v_469 = v_464 & 8191u;
                                v_470 = v_469 > 4096u;
                                if (v_470) {
                                    sc_15 = v_470;
                                } else {
                                    v_471 = v_469 == 4096u;
                                    if (v_471) {
                                        v_472 = v_468 & 1u;
                                        v_473 = v_472 != 0u;
                                        sc_16 = v_473;
                                    } else {
                                        sc_16 = v_471;
                                    }
                                    sc_15 = sc_16;
                                }
                                if (sc_15) {
                                    v_474 = v_468 + 1u;
                                    q_3 = v_474;
                                } else {
                                    q_3 = v_468;
                                }
                                v_475 = v_438 | q_3;
                                FloatToHalf_ret_1 = v_475;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_476 = as_type<uint>(cond_6);
                                v_477 = v_476 >> 16u;
                                v_478 = v_477 & 32768u;
                                v_479 = v_476 & 2147483647u;
                                v_480 = v_479 > 2139095040u;
                                if (v_480) {
                                    v_481 = v_478 | 32256u;
                                    FloatToHalf_ret_2 = v_481;
                                    break;
                                }
                                v_482 = v_479 >= 1199566848u;
                                if (v_482) {
                                    v_483 = v_478 | 31744u;
                                    FloatToHalf_ret_2 = v_483;
                                    break;
                                }
                                v_484 = v_479 < 855638017u;
                                if (v_484) {
                                    FloatToHalf_ret_2 = v_478;
                                    break;
                                }
                                v_485 = v_479 >> 23u;
                                v_486 = v_485 < 113u;
                                if (v_486) {
                                    v_487 = v_479 & 8388607u;
                                    v_488 = v_487 | 8388608u;
                                    v_489 = 126u - v_485;
                                    v_490 = v_489 & 31u;
                                    v_491 = v_488 >> ((v_490 & 31u));
                                    v_492 = 1u << ((v_490 & 31u));
                                    v_493 = v_492 - 1u;
                                    v_494 = v_488 & v_493;
                                    v_495 = v_489 - 1u;
                                    v_496 = v_495 & 31u;
                                    v_497 = 1u << ((v_496 & 31u));
                                    v_498 = v_494 > v_497;
                                    if (v_498) {
                                        sc_17 = v_498;
                                    } else {
                                        v_499 = v_494 == v_497;
                                        if (v_499) {
                                            v_500 = v_491 & 1u;
                                            v_501 = v_500 != 0u;
                                            sc_18 = v_501;
                                        } else {
                                            sc_18 = v_499;
                                        }
                                        sc_17 = sc_18;
                                    }
                                    if (sc_17) {
                                        v_502 = v_491 + 1u;
                                        q_4 = v_502;
                                    } else {
                                        q_4 = v_491;
                                    }
                                    v_503 = v_478 | q_4;
                                    FloatToHalf_ret_2 = v_503;
                                    break;
                                }
                                v_504 = v_479 & 8388607u;
                                v_505 = v_485 - 112u;
                                v_506 = v_505 << 10u;
                                v_507 = v_504 >> 13u;
                                v_508 = v_506 | v_507;
                                v_509 = v_504 & 8191u;
                                v_510 = v_509 > 4096u;
                                if (v_510) {
                                    sc_19 = v_510;
                                } else {
                                    v_511 = v_509 == 4096u;
                                    if (v_511) {
                                        v_512 = v_508 & 1u;
                                        v_513 = v_512 != 0u;
                                        sc_20 = v_513;
                                    } else {
                                        sc_20 = v_511;
                                    }
                                    sc_19 = sc_20;
                                }
                                if (sc_19) {
                                    v_514 = v_508 + 1u;
                                    q_5 = v_514;
                                } else {
                                    q_5 = v_508;
                                }
                                v_515 = v_478 | q_5;
                                FloatToHalf_ret_2 = v_515;
                                break;
                            }
                            break;
                        }
                        v_516 = FloatToHalf_ret_2 << 16u;
                        v_517 = FloatToHalf_ret_1 | v_516;
                        AO.data[v_435] = v_517;
                    }
                    v_518 = e + 2u;
                    e = v_518;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_519 = n + 1u;
            n = v_519;
        }
        break;
    }
    return;
}

