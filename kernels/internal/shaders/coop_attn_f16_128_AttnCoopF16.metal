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
    uint v_180;
    CoopMatrix_float_16x16_Acc v_181;
    float rowMax_2;
    bool bad_2;
    float lsum_2;
    uint j;
    bool v_182;
    uint v_183;
    bool v_184;
    uint v_185;
    uint v_186;
    float v_187;
    float v_188;
    float v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    float v_194;
    float v_195;
    float s;
    uint v_196;
    uint v_197;
    bool v_198;
    uint v_199;
    bool v_200;
    bool sc_2;
    bool sc_3;
    bool v_201;
    float rowMax_3;
    bool bad_3;
    float p;
    bool v_202;
    bool v_203;
    float v_204;
    float rowMax_4;
    float p_1;
    float v_205;
    float v_206;
    float rowMax_5;
    float p_2;
    float rowMax_6;
    bool bad_4;
    float p_3;
    bool v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    bool v_212;
    uint v_213;
    uint FloatToHalf_ret;
    bool v_214;
    uint v_215;
    bool v_216;
    uint v_217;
    bool v_218;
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
    bool v_230;
    bool sc_4;
    bool v_231;
    uint v_232;
    bool v_233;
    bool sc_5;
    uint v_234;
    uint q;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    bool v_242;
    bool sc_6;
    bool v_243;
    uint v_244;
    bool v_245;
    bool sc_7;
    uint v_246;
    uint q_1;
    uint v_247;
    float2 v_248;
    float v_249;
    half v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    bool v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    float v_262;
    float HalfToFloat_ret;
    bool v_263;
    bool v_264;
    float v_265;
    float v_266;
    float v_267;
    uint v_268;
    uint v_269;
    float v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    float v_276;
    float v_277;
    float lsum_3;
    uint v_278;
    bool v_279;
    uint kk_1;
    bool v_280;
    uint v_281;
    uint v_282;
    CoopMatrix_half_16x16_A v_283;
    uint v_284;
    CoopMatrix_half_16x16_B v_285;
    CoopMatrix_half_16x16_A v_286;
    CoopMatrix_half_16x16_B v_287;
    CoopMatrix_float_16x16_Acc v_288;
    CoopMatrix_float_16x16_Acc v_289;
    uint v_290;
    CoopMatrix_half_16x16_B v_291;
    CoopMatrix_half_16x16_A v_292;
    CoopMatrix_half_16x16_B v_293;
    CoopMatrix_float_16x16_Acc v_294;
    CoopMatrix_float_16x16_Acc v_295;
    uint v_296;
    CoopMatrix_half_16x16_B v_297;
    CoopMatrix_half_16x16_A v_298;
    CoopMatrix_half_16x16_B v_299;
    CoopMatrix_float_16x16_Acc v_300;
    CoopMatrix_float_16x16_Acc v_301;
    uint v_302;
    CoopMatrix_half_16x16_B v_303;
    CoopMatrix_half_16x16_A v_304;
    CoopMatrix_half_16x16_B v_305;
    CoopMatrix_float_16x16_Acc v_306;
    CoopMatrix_float_16x16_Acc v_307;
    uint v_308;
    CoopMatrix_half_16x16_B v_309;
    CoopMatrix_half_16x16_A v_310;
    CoopMatrix_half_16x16_B v_311;
    CoopMatrix_float_16x16_Acc v_312;
    CoopMatrix_float_16x16_Acc v_313;
    uint v_314;
    CoopMatrix_half_16x16_B v_315;
    CoopMatrix_half_16x16_A v_316;
    CoopMatrix_half_16x16_B v_317;
    CoopMatrix_float_16x16_Acc v_318;
    CoopMatrix_float_16x16_Acc v_319;
    uint v_320;
    CoopMatrix_half_16x16_B v_321;
    CoopMatrix_half_16x16_A v_322;
    CoopMatrix_half_16x16_B v_323;
    CoopMatrix_float_16x16_Acc v_324;
    CoopMatrix_float_16x16_Acc v_325;
    uint v_326;
    CoopMatrix_half_16x16_B v_327;
    CoopMatrix_half_16x16_A v_328;
    CoopMatrix_half_16x16_B v_329;
    CoopMatrix_float_16x16_Acc v_330;
    CoopMatrix_float_16x16_Acc v_331;
    uint v_332;
    uint v_333;
    bool v_334;
    uint v_335;
    float v_336;
    float v_337;
    uint cond;
    uint v_338;
    bool sc_8;
    bool v_339;
    uint v_340;
    bool v_341;
    bool sc_9;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_342;
    uint v_343;
    float v_344;
    float v_345;
    bool v_346;
    uint v_347;
    bool v_348;
    bool sc_10;
    uint v_349;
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
    bool v_369;
    bool sc_11;
    bool v_370;
    bool sc_12;
    float cond_1;
    bool v_371;
    float cond_2;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint n;
    bool v_379;
    bool v_380;
    uint v_381;
    CoopMatrix_float_16x16_Acc v_382;
    bool v_383;
    uint v_384;
    CoopMatrix_float_16x16_Acc v_385;
    bool v_386;
    uint v_387;
    CoopMatrix_float_16x16_Acc v_388;
    bool v_389;
    uint v_390;
    CoopMatrix_float_16x16_Acc v_391;
    bool v_392;
    uint v_393;
    CoopMatrix_float_16x16_Acc v_394;
    bool v_395;
    uint v_396;
    CoopMatrix_float_16x16_Acc v_397;
    bool v_398;
    uint v_399;
    CoopMatrix_float_16x16_Acc v_400;
    bool v_401;
    uint v_402;
    CoopMatrix_float_16x16_Acc v_403;
    uint e;
    bool v_404;
    uint v_405;
    uint v_406;
    uint v_407;
    uint v_408;
    bool v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    float v_415;
    uint v_416;
    float v_417;
    uint v_418;
    uint v_419;
    uint v_420;
    uint v_421;
    uint v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    uint v_426;
    float cond_3;
    bool v_427;
    float cond_4;
    float cond_5;
    float v_428;
    float cond_6;
    bool v_429;
    float cond_7;
    float cond_8;
    float v_430;
    uint v_431;
    uint v_432;
    uint v_433;
    uint v_434;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    bool v_439;
    uint v_440;
    uint FloatToHalf_ret_1;
    bool v_441;
    uint v_442;
    bool v_443;
    uint v_444;
    bool v_445;
    uint v_446;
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
    bool v_457;
    bool sc_13;
    bool v_458;
    uint v_459;
    bool v_460;
    bool sc_14;
    uint v_461;
    uint q_2;
    uint v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    bool v_469;
    bool sc_15;
    bool v_470;
    uint v_471;
    bool v_472;
    bool sc_16;
    uint v_473;
    uint q_3;
    uint v_474;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    bool v_479;
    uint v_480;
    uint FloatToHalf_ret_2;
    bool v_481;
    uint v_482;
    bool v_483;
    uint v_484;
    bool v_485;
    uint v_486;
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
    bool v_497;
    bool sc_17;
    bool v_498;
    uint v_499;
    bool v_500;
    bool sc_18;
    uint v_501;
    uint q_4;
    uint v_502;
    uint v_503;
    uint v_504;
    uint v_505;
    uint v_506;
    uint v_507;
    uint v_508;
    bool v_509;
    bool sc_19;
    bool v_510;
    uint v_511;
    bool v_512;
    bool sc_20;
    uint v_513;
    uint q_5;
    uint v_514;
    uint v_515;
    uint v_516;
    uint v_517;
    uint v_518;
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
            v_44 = i < 8192u;
            if (!(v_44)) {
                break;
            }
            v_45 = i / 128u;
            v_46 = i % 128u;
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
            v_74 = v_45 * 136u;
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
        o4 = coopZero_CoopMatrix_float_16x16_Acc();
        o5 = coopZero_CoopMatrix_float_16x16_Acc();
        o6 = coopZero_CoopMatrix_float_16x16_Acc();
        o7 = coopZero_CoopMatrix_float_16x16_Acc();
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
                    v_113 = i_1 / 128u;
                    v_114 = i_1 % 128u;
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
                    v_163 = v_113 * 136u;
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
                kk = 0u;
                while (true) {
                    v_169 = kk < 8u;
                    if (!(v_169)) {
                        break;
                    }
                    qa = coopZero_CoopMatrix_half_16x16_A();
                    v_170 = v_36 * 136u;
                    v_171 = kk * 16u;
                    v_172 = v_170 + v_171;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_173.t[i1 * 2 + j2], &(Qs[v_172]) + (i1 * 8) * 136u + j2 * 8, ulong(136u));
                        }
                    }
                    qa = v_173;
                    kb0 = coopZero_CoopMatrix_half_16x16_B();
                    for (uint i3 = 0; i3 < 2; i3++) {
                        for (uint j4 = 0; j4 < 2; j4++) {
                            simdgroup_load(v_174.t[i3 * 2 + j4], &(Ks[v_171]) + (j4 * 8) * 136u + i3 * 8, ulong(136u), ulong2(0, 0), true);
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
                    v_179 = kk + 1u;
                    kk = v_179;
                }
                v_180 = v_36 * 24u;
                v_181 = s0;
                for (uint i8 = 0; i8 < 2; i8++) {
                    for (uint j9 = 0; j9 < 2; j9++) {
                        simdgroup_store(v_181.t[i8 * 2 + j9], &(Ss[v_180]) + (i8 * 8) * 24u + j9 * 8, ulong(24u));
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                rowMax_2 = rowMax_1;
                bad_2 = bad_1;
                lsum_2 = lsum_1;
                j = v_35;
                while (true) {
                    v_182 = j < 16u;
                    if (!(v_182)) {
                        break;
                    }
                    v_183 = kt + j;
                    v_184 = v_183 < lim_2;
                    if (v_184) {
                        v_185 = v_37 * 24u;
                        v_186 = v_185 + j;
                        v_187 = Ss[v_186];
                        v_188 = ap.scale;
                        v_189 = v_187 * v_188;
                        if (v_25) {
                            v_190 = v_109 + v_183;
                            v_191 = v_190 * 4u;
                            v_192 = v_191 >> 2u;
                            v_193 = AM.data[v_192];
                            v_194 = as_type<float>(v_193);
                            v_195 = v_189 + v_194;
                            s = v_195;
                        } else {
                            s = v_189;
                        }
                        v_196 = as_type<uint>(s);
                        v_197 = v_196 & 2139095040u;
                        v_198 = v_197 == 2139095040u;
                        if (v_198) {
                            v_199 = v_196 & 8388607u;
                            v_200 = v_199 != 0u;
                            sc_2 = v_200;
                        } else {
                            sc_2 = v_198;
                        }
                        if (sc_2) {
                            sc_3 = sc_2;
                        } else {
                            v_201 = v_196 == 2139095040u;
                            sc_3 = v_201;
                        }
                        if (sc_3) {
                            rowMax_3 = rowMax_2;
                            bad_3 = true;
                            p = 0.0f;
                        } else {
                            v_202 = v_196 != 4286578688u;
                            if (v_202) {
                                v_203 = pass == 0u;
                                if (v_203) {
                                    v_204 = max(rowMax_2, s);
                                    rowMax_4 = v_204;
                                    p_1 = 0.0f;
                                } else {
                                    v_205 = s - rowMax_2;
                                    v_206 = exp(v_205);
                                    rowMax_4 = rowMax_2;
                                    p_1 = v_206;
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
                    v_207 = pass == 1u;
                    if (v_207) {
                        while (true) {
                            while (true) {
                                v_208 = as_type<uint>(p_3);
                                v_209 = v_208 >> 16u;
                                v_210 = v_209 & 32768u;
                                v_211 = v_208 & 2147483647u;
                                v_212 = v_211 > 2139095040u;
                                if (v_212) {
                                    v_213 = v_210 | 32256u;
                                    FloatToHalf_ret = v_213;
                                    break;
                                }
                                v_214 = v_211 >= 1199566848u;
                                if (v_214) {
                                    v_215 = v_210 | 31744u;
                                    FloatToHalf_ret = v_215;
                                    break;
                                }
                                v_216 = v_211 < 855638017u;
                                if (v_216) {
                                    FloatToHalf_ret = v_210;
                                    break;
                                }
                                v_217 = v_211 >> 23u;
                                v_218 = v_217 < 113u;
                                if (v_218) {
                                    v_219 = v_211 & 8388607u;
                                    v_220 = v_219 | 8388608u;
                                    v_221 = 126u - v_217;
                                    v_222 = v_221 & 31u;
                                    v_223 = v_220 >> ((v_222 & 31u));
                                    v_224 = 1u << ((v_222 & 31u));
                                    v_225 = v_224 - 1u;
                                    v_226 = v_220 & v_225;
                                    v_227 = v_221 - 1u;
                                    v_228 = v_227 & 31u;
                                    v_229 = 1u << ((v_228 & 31u));
                                    v_230 = v_226 > v_229;
                                    if (v_230) {
                                        sc_4 = v_230;
                                    } else {
                                        v_231 = v_226 == v_229;
                                        if (v_231) {
                                            v_232 = v_223 & 1u;
                                            v_233 = v_232 != 0u;
                                            sc_5 = v_233;
                                        } else {
                                            sc_5 = v_231;
                                        }
                                        sc_4 = sc_5;
                                    }
                                    if (sc_4) {
                                        v_234 = v_223 + 1u;
                                        q = v_234;
                                    } else {
                                        q = v_223;
                                    }
                                    v_235 = v_210 | q;
                                    FloatToHalf_ret = v_235;
                                    break;
                                }
                                v_236 = v_211 & 8388607u;
                                v_237 = v_217 - 112u;
                                v_238 = v_237 << 10u;
                                v_239 = v_236 >> 13u;
                                v_240 = v_238 | v_239;
                                v_241 = v_236 & 8191u;
                                v_242 = v_241 > 4096u;
                                if (v_242) {
                                    sc_6 = v_242;
                                } else {
                                    v_243 = v_241 == 4096u;
                                    if (v_243) {
                                        v_244 = v_240 & 1u;
                                        v_245 = v_244 != 0u;
                                        sc_7 = v_245;
                                    } else {
                                        sc_7 = v_243;
                                    }
                                    sc_6 = sc_7;
                                }
                                if (sc_6) {
                                    v_246 = v_240 + 1u;
                                    q_1 = v_246;
                                } else {
                                    q_1 = v_240;
                                }
                                v_247 = v_210 | q_1;
                                FloatToHalf_ret = v_247;
                                break;
                            }
                            break;
                        }
                        v_248 = float2(as_type<half2>(FloatToHalf_ret));
                        v_249 = v_248.x;
                        v_250 = half(v_249);
                        v_251 = v_37 * 24u;
                        v_252 = v_251 + j;
                        Ps[v_252] = v_250;
                        while (true) {
                            while (true) {
                                v_253 = FloatToHalf_ret & 32768u;
                                v_254 = v_253 << 16u;
                                v_255 = FloatToHalf_ret >> 10u;
                                v_256 = v_255 & 31u;
                                v_257 = FloatToHalf_ret & 1023u;
                                v_258 = v_256 == 31u;
                                if (v_258) {
                                    v_259 = v_254 | 2139095040u;
                                    v_260 = v_257 << 13u;
                                    v_261 = v_259 | v_260;
                                    v_262 = as_type<float>(v_261);
                                    HalfToFloat_ret = v_262;
                                    break;
                                }
                                v_263 = v_256 == 0u;
                                if (v_263) {
                                    v_264 = v_257 == 0u;
                                    if (v_264) {
                                        v_265 = as_type<float>(v_254);
                                        HalfToFloat_ret = v_265;
                                        break;
                                    }
                                    v_266 = float(v_257);
                                    v_267 = v_266 * (5.9604645e-08f);
                                    v_268 = as_type<uint>(v_267);
                                    v_269 = v_268 | v_254;
                                    v_270 = as_type<float>(v_269);
                                    HalfToFloat_ret = v_270;
                                    break;
                                }
                                v_271 = v_256 + 112u;
                                v_272 = v_271 << 23u;
                                v_273 = v_254 | v_272;
                                v_274 = v_257 << 13u;
                                v_275 = v_273 | v_274;
                                v_276 = as_type<float>(v_275);
                                HalfToFloat_ret = v_276;
                                break;
                            }
                            break;
                        }
                        v_277 = lsum_2 + HalfToFloat_ret;
                        lsum_3 = v_277;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_278 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_278;
                }
                v_279 = pass == 1u;
                if (v_279) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    kk_1 = 0u;
                    while (true) {
                        v_280 = kk_1 < 1u;
                        if (!(v_280)) {
                            break;
                        }
                        pa = coopZero_CoopMatrix_half_16x16_A();
                        v_281 = kk_1 * 16u;
                        v_282 = v_180 + v_281;
                        for (uint i10 = 0; i10 < 2; i10++) {
                            for (uint j11 = 0; j11 < 2; j11++) {
                                simdgroup_load(v_283.t[i10 * 2 + j11], &(Ps[v_282]) + (i10 * 8) * 24u + j11 * 8, ulong(24u));
                            }
                        }
                        pa = v_283;
                        v0 = coopZero_CoopMatrix_half_16x16_B();
                        v_284 = v_281 * 136u;
                        for (uint i12 = 0; i12 < 2; i12++) {
                            for (uint j13 = 0; j13 < 2; j13++) {
                                simdgroup_load(v_285.t[i12 * 2 + j13], &(Vs[v_284]) + (i12 * 8) * 136u + j13 * 8, ulong(136u));
                            }
                        }
                        v0 = v_285;
                        v_286 = pa;
                        v_287 = v0;
                        v_288 = o0;
                        for (uint i14 = 0; i14 < 2; i14++) {
                            for (uint j15 = 0; j15 < 2; j15++) {
                                auto acc = v_288.t[i14 * 2 + j15];
                                for (uint k16 = 0; k16 < 2; k16++) simdgroup_multiply_accumulate(acc, v_286.t[i14 * 2 + k16], v_287.t[k16 * 2 + j15], acc);
                                v_289.t[i14 * 2 + j15] = acc;
                            }
                        }
                        o0 = v_289;
                        v1 = coopZero_CoopMatrix_half_16x16_B();
                        v_290 = v_284 + 16u;
                        for (uint i17 = 0; i17 < 2; i17++) {
                            for (uint j18 = 0; j18 < 2; j18++) {
                                simdgroup_load(v_291.t[i17 * 2 + j18], &(Vs[v_290]) + (i17 * 8) * 136u + j18 * 8, ulong(136u));
                            }
                        }
                        v1 = v_291;
                        v_292 = pa;
                        v_293 = v1;
                        v_294 = o1;
                        for (uint i19 = 0; i19 < 2; i19++) {
                            for (uint j20 = 0; j20 < 2; j20++) {
                                auto acc = v_294.t[i19 * 2 + j20];
                                for (uint k21 = 0; k21 < 2; k21++) simdgroup_multiply_accumulate(acc, v_292.t[i19 * 2 + k21], v_293.t[k21 * 2 + j20], acc);
                                v_295.t[i19 * 2 + j20] = acc;
                            }
                        }
                        o1 = v_295;
                        v2 = coopZero_CoopMatrix_half_16x16_B();
                        v_296 = v_284 + 32u;
                        for (uint i22 = 0; i22 < 2; i22++) {
                            for (uint j23 = 0; j23 < 2; j23++) {
                                simdgroup_load(v_297.t[i22 * 2 + j23], &(Vs[v_296]) + (i22 * 8) * 136u + j23 * 8, ulong(136u));
                            }
                        }
                        v2 = v_297;
                        v_298 = pa;
                        v_299 = v2;
                        v_300 = o2;
                        for (uint i24 = 0; i24 < 2; i24++) {
                            for (uint j25 = 0; j25 < 2; j25++) {
                                auto acc = v_300.t[i24 * 2 + j25];
                                for (uint k26 = 0; k26 < 2; k26++) simdgroup_multiply_accumulate(acc, v_298.t[i24 * 2 + k26], v_299.t[k26 * 2 + j25], acc);
                                v_301.t[i24 * 2 + j25] = acc;
                            }
                        }
                        o2 = v_301;
                        v3 = coopZero_CoopMatrix_half_16x16_B();
                        v_302 = v_284 + 48u;
                        for (uint i27 = 0; i27 < 2; i27++) {
                            for (uint j28 = 0; j28 < 2; j28++) {
                                simdgroup_load(v_303.t[i27 * 2 + j28], &(Vs[v_302]) + (i27 * 8) * 136u + j28 * 8, ulong(136u));
                            }
                        }
                        v3 = v_303;
                        v_304 = pa;
                        v_305 = v3;
                        v_306 = o3;
                        for (uint i29 = 0; i29 < 2; i29++) {
                            for (uint j30 = 0; j30 < 2; j30++) {
                                auto acc = v_306.t[i29 * 2 + j30];
                                for (uint k31 = 0; k31 < 2; k31++) simdgroup_multiply_accumulate(acc, v_304.t[i29 * 2 + k31], v_305.t[k31 * 2 + j30], acc);
                                v_307.t[i29 * 2 + j30] = acc;
                            }
                        }
                        o3 = v_307;
                        v4 = coopZero_CoopMatrix_half_16x16_B();
                        v_308 = v_284 + 64u;
                        for (uint i32 = 0; i32 < 2; i32++) {
                            for (uint j33 = 0; j33 < 2; j33++) {
                                simdgroup_load(v_309.t[i32 * 2 + j33], &(Vs[v_308]) + (i32 * 8) * 136u + j33 * 8, ulong(136u));
                            }
                        }
                        v4 = v_309;
                        v_310 = pa;
                        v_311 = v4;
                        v_312 = o4;
                        for (uint i34 = 0; i34 < 2; i34++) {
                            for (uint j35 = 0; j35 < 2; j35++) {
                                auto acc = v_312.t[i34 * 2 + j35];
                                for (uint k36 = 0; k36 < 2; k36++) simdgroup_multiply_accumulate(acc, v_310.t[i34 * 2 + k36], v_311.t[k36 * 2 + j35], acc);
                                v_313.t[i34 * 2 + j35] = acc;
                            }
                        }
                        o4 = v_313;
                        v5 = coopZero_CoopMatrix_half_16x16_B();
                        v_314 = v_284 + 80u;
                        for (uint i37 = 0; i37 < 2; i37++) {
                            for (uint j38 = 0; j38 < 2; j38++) {
                                simdgroup_load(v_315.t[i37 * 2 + j38], &(Vs[v_314]) + (i37 * 8) * 136u + j38 * 8, ulong(136u));
                            }
                        }
                        v5 = v_315;
                        v_316 = pa;
                        v_317 = v5;
                        v_318 = o5;
                        for (uint i39 = 0; i39 < 2; i39++) {
                            for (uint j40 = 0; j40 < 2; j40++) {
                                auto acc = v_318.t[i39 * 2 + j40];
                                for (uint k41 = 0; k41 < 2; k41++) simdgroup_multiply_accumulate(acc, v_316.t[i39 * 2 + k41], v_317.t[k41 * 2 + j40], acc);
                                v_319.t[i39 * 2 + j40] = acc;
                            }
                        }
                        o5 = v_319;
                        v6 = coopZero_CoopMatrix_half_16x16_B();
                        v_320 = v_284 + 96u;
                        for (uint i42 = 0; i42 < 2; i42++) {
                            for (uint j43 = 0; j43 < 2; j43++) {
                                simdgroup_load(v_321.t[i42 * 2 + j43], &(Vs[v_320]) + (i42 * 8) * 136u + j43 * 8, ulong(136u));
                            }
                        }
                        v6 = v_321;
                        v_322 = pa;
                        v_323 = v6;
                        v_324 = o6;
                        for (uint i44 = 0; i44 < 2; i44++) {
                            for (uint j45 = 0; j45 < 2; j45++) {
                                auto acc = v_324.t[i44 * 2 + j45];
                                for (uint k46 = 0; k46 < 2; k46++) simdgroup_multiply_accumulate(acc, v_322.t[i44 * 2 + k46], v_323.t[k46 * 2 + j45], acc);
                                v_325.t[i44 * 2 + j45] = acc;
                            }
                        }
                        o6 = v_325;
                        v7 = coopZero_CoopMatrix_half_16x16_B();
                        v_326 = v_284 + 112u;
                        for (uint i47 = 0; i47 < 2; i47++) {
                            for (uint j48 = 0; j48 < 2; j48++) {
                                simdgroup_load(v_327.t[i47 * 2 + j48], &(Vs[v_326]) + (i47 * 8) * 136u + j48 * 8, ulong(136u));
                            }
                        }
                        v7 = v_327;
                        v_328 = pa;
                        v_329 = v7;
                        v_330 = o7;
                        for (uint i49 = 0; i49 < 2; i49++) {
                            for (uint j50 = 0; j50 < 2; j50++) {
                                auto acc = v_330.t[i49 * 2 + j50];
                                for (uint k51 = 0; k51 < 2; k51++) simdgroup_multiply_accumulate(acc, v_328.t[i49 * 2 + k51], v_329.t[k51 * 2 + j50], acc);
                                v_331.t[i49 * 2 + j50] = acc;
                            }
                        }
                        o7 = v_331;
                        v_332 = kk_1 + 1u;
                        kk_1 = v_332;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_333 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_333;
            }
            v_334 = pass == 0u;
            if (v_334) {
                v_335 = v_33 ^ 16u;
                v_336 = simd_shuffle(rowMax_1, ushort(v_335));
                v_337 = max(rowMax_1, v_336);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_338 = simd_shuffle(cond, ushort(v_335));
                if (bad_1) {
                    sc_8 = bad_1;
                } else {
                    v_339 = v_338 != 0u;
                    sc_8 = v_339;
                }
                v_340 = as_type<uint>(v_337);
                v_341 = v_340 == 4286578688u;
                if (v_341) {
                    sc_9 = v_341;
                } else {
                    sc_9 = sc_8;
                }
                if (sc_9) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_337;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_8;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_342 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_342;
        }
        v_343 = v_33 ^ 16u;
        v_344 = simd_shuffle(lsum, ushort(v_343));
        v_345 = lsum + v_344;
        v_346 = !bad;
        if (v_346) {
            v_347 = as_type<uint>(rowMax);
            v_348 = v_347 != 4286578688u;
            sc_10 = v_348;
        } else {
            sc_10 = v_346;
        }
        v_349 = ap.oo;
        v_350 = ap.obs;
        v_351 = v_18 * v_350;
        v_352 = v_349 + v_351;
        v_353 = ap.ohs;
        v_354 = v_15 * v_353;
        v_355 = v_352 + v_354;
        v_356 = ap.ors;
        v_357 = v_39 * v_356;
        v_358 = v_355 + v_357;
        v_359 = v_19 * v_17;
        v_360 = v_359 * v_14;
        v_361 = v_18 * v_14;
        v_362 = v_360 + v_361;
        v_363 = v_362 + v_15;
        v_364 = v_363 * v_9;
        v_365 = v_364 + v_39;
        v_366 = ap.hd;
        v_367 = v_366 + 2u;
        v_368 = v_365 * v_367;
        v_369 = v_22 > 1u;
        if (v_369) {
            sc_11 = v_40;
        } else {
            sc_11 = v_369;
        }
        if (sc_11) {
            v_370 = v_35 == 0u;
            sc_12 = v_370;
        } else {
            sc_12 = sc_11;
        }
        if (sc_12) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_371 = v_345 == 0.0f;
                if (v_371) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_372 = v_368 * 4u;
            v_373 = v_372 >> 2u;
            v_374 = as_type<uint>(cond_1);
            AS.data[v_373] = v_374;
            v_375 = v_368 + 1u;
            v_376 = v_375 * 4u;
            v_377 = v_376 >> 2u;
            v_378 = as_type<uint>(v_345);
            AS.data[v_377] = v_378;
        }
        n = 0u;
        while (true) {
            v_379 = n < 8u;
            if (!(v_379)) {
                break;
            }
            v_380 = n == 0u;
            if (v_380) {
                v_381 = v_32 * 256u;
                v_382 = o0;
                for (uint i52 = 0; i52 < 2; i52++) {
                    for (uint j53 = 0; j53 < 2; j53++) {
                        simdgroup_store(v_382.t[i52 * 2 + j53], &(Os[v_381]) + (i52 * 8) * 16u + j53 * 8, ulong(16u));
                    }
                }
            }
            v_383 = n == 1u;
            if (v_383) {
                v_384 = v_32 * 256u;
                v_385 = o1;
                for (uint i54 = 0; i54 < 2; i54++) {
                    for (uint j55 = 0; j55 < 2; j55++) {
                        simdgroup_store(v_385.t[i54 * 2 + j55], &(Os[v_384]) + (i54 * 8) * 16u + j55 * 8, ulong(16u));
                    }
                }
            }
            v_386 = n == 2u;
            if (v_386) {
                v_387 = v_32 * 256u;
                v_388 = o2;
                for (uint i56 = 0; i56 < 2; i56++) {
                    for (uint j57 = 0; j57 < 2; j57++) {
                        simdgroup_store(v_388.t[i56 * 2 + j57], &(Os[v_387]) + (i56 * 8) * 16u + j57 * 8, ulong(16u));
                    }
                }
            }
            v_389 = n == 3u;
            if (v_389) {
                v_390 = v_32 * 256u;
                v_391 = o3;
                for (uint i58 = 0; i58 < 2; i58++) {
                    for (uint j59 = 0; j59 < 2; j59++) {
                        simdgroup_store(v_391.t[i58 * 2 + j59], &(Os[v_390]) + (i58 * 8) * 16u + j59 * 8, ulong(16u));
                    }
                }
            }
            v_392 = n == 4u;
            if (v_392) {
                v_393 = v_32 * 256u;
                v_394 = o4;
                for (uint i60 = 0; i60 < 2; i60++) {
                    for (uint j61 = 0; j61 < 2; j61++) {
                        simdgroup_store(v_394.t[i60 * 2 + j61], &(Os[v_393]) + (i60 * 8) * 16u + j61 * 8, ulong(16u));
                    }
                }
            }
            v_395 = n == 5u;
            if (v_395) {
                v_396 = v_32 * 256u;
                v_397 = o5;
                for (uint i62 = 0; i62 < 2; i62++) {
                    for (uint j63 = 0; j63 < 2; j63++) {
                        simdgroup_store(v_397.t[i62 * 2 + j63], &(Os[v_396]) + (i62 * 8) * 16u + j63 * 8, ulong(16u));
                    }
                }
            }
            v_398 = n == 6u;
            if (v_398) {
                v_399 = v_32 * 256u;
                v_400 = o6;
                for (uint i64 = 0; i64 < 2; i64++) {
                    for (uint j65 = 0; j65 < 2; j65++) {
                        simdgroup_store(v_400.t[i64 * 2 + j65], &(Os[v_399]) + (i64 * 8) * 16u + j65 * 8, ulong(16u));
                    }
                }
            }
            v_401 = n == 7u;
            if (v_401) {
                v_402 = v_32 * 256u;
                v_403 = o7;
                for (uint i66 = 0; i66 < 2; i66++) {
                    for (uint j67 = 0; j67 < 2; j67++) {
                        simdgroup_store(v_403.t[i66 * 2 + j67], &(Os[v_402]) + (i66 * 8) * 16u + j67 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_40) {
                e = 0u;
                while (true) {
                    v_404 = e < 8u;
                    if (!(v_404)) {
                        break;
                    }
                    v_405 = n * 16u;
                    v_406 = v_35 * 8u;
                    v_407 = v_405 + v_406;
                    v_408 = v_407 + e;
                    v_409 = v_408 >= v_366;
                    if (v_409) {
                        break;
                    }
                    v_410 = v_32 * 256u;
                    v_411 = v_34 * 16u;
                    v_412 = v_410 + v_411;
                    v_413 = v_412 + v_406;
                    v_414 = v_413 + e;
                    v_415 = Os[v_414];
                    v_416 = v_414 + 1u;
                    v_417 = Os[v_416];
                    if (v_369) {
                        v_418 = v_368 + 2u;
                        v_419 = v_418 + v_408;
                        v_420 = v_419 * 4u;
                        v_421 = v_420 >> 2u;
                        v_422 = as_type<uint>(v_415);
                        AS.data[v_421] = v_422;
                        v_423 = v_419 + 1u;
                        v_424 = v_423 * 4u;
                        v_425 = v_424 >> 2u;
                        v_426 = as_type<uint>(v_417);
                        AS.data[v_425] = v_426;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_427 = v_345 == 0.0f;
                            if (v_427) {
                                if (v_31) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_428 = v_415 / v_345;
                                cond_5 = v_428;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_429 = v_345 == 0.0f;
                            if (v_429) {
                                if (v_31) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_430 = v_417 / v_345;
                                cond_8 = v_430;
                            }
                            cond_6 = cond_8;
                        }
                        v_431 = v_358 + v_408;
                        v_432 = v_431 >> 1u;
                        v_433 = v_432 * 4u;
                        v_434 = v_433 >> 2u;
                        while (true) {
                            while (true) {
                                v_435 = as_type<uint>(cond_3);
                                v_436 = v_435 >> 16u;
                                v_437 = v_436 & 32768u;
                                v_438 = v_435 & 2147483647u;
                                v_439 = v_438 > 2139095040u;
                                if (v_439) {
                                    v_440 = v_437 | 32256u;
                                    FloatToHalf_ret_1 = v_440;
                                    break;
                                }
                                v_441 = v_438 >= 1199566848u;
                                if (v_441) {
                                    v_442 = v_437 | 31744u;
                                    FloatToHalf_ret_1 = v_442;
                                    break;
                                }
                                v_443 = v_438 < 855638017u;
                                if (v_443) {
                                    FloatToHalf_ret_1 = v_437;
                                    break;
                                }
                                v_444 = v_438 >> 23u;
                                v_445 = v_444 < 113u;
                                if (v_445) {
                                    v_446 = v_438 & 8388607u;
                                    v_447 = v_446 | 8388608u;
                                    v_448 = 126u - v_444;
                                    v_449 = v_448 & 31u;
                                    v_450 = v_447 >> ((v_449 & 31u));
                                    v_451 = 1u << ((v_449 & 31u));
                                    v_452 = v_451 - 1u;
                                    v_453 = v_447 & v_452;
                                    v_454 = v_448 - 1u;
                                    v_455 = v_454 & 31u;
                                    v_456 = 1u << ((v_455 & 31u));
                                    v_457 = v_453 > v_456;
                                    if (v_457) {
                                        sc_13 = v_457;
                                    } else {
                                        v_458 = v_453 == v_456;
                                        if (v_458) {
                                            v_459 = v_450 & 1u;
                                            v_460 = v_459 != 0u;
                                            sc_14 = v_460;
                                        } else {
                                            sc_14 = v_458;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_461 = v_450 + 1u;
                                        q_2 = v_461;
                                    } else {
                                        q_2 = v_450;
                                    }
                                    v_462 = v_437 | q_2;
                                    FloatToHalf_ret_1 = v_462;
                                    break;
                                }
                                v_463 = v_438 & 8388607u;
                                v_464 = v_444 - 112u;
                                v_465 = v_464 << 10u;
                                v_466 = v_463 >> 13u;
                                v_467 = v_465 | v_466;
                                v_468 = v_463 & 8191u;
                                v_469 = v_468 > 4096u;
                                if (v_469) {
                                    sc_15 = v_469;
                                } else {
                                    v_470 = v_468 == 4096u;
                                    if (v_470) {
                                        v_471 = v_467 & 1u;
                                        v_472 = v_471 != 0u;
                                        sc_16 = v_472;
                                    } else {
                                        sc_16 = v_470;
                                    }
                                    sc_15 = sc_16;
                                }
                                if (sc_15) {
                                    v_473 = v_467 + 1u;
                                    q_3 = v_473;
                                } else {
                                    q_3 = v_467;
                                }
                                v_474 = v_437 | q_3;
                                FloatToHalf_ret_1 = v_474;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_475 = as_type<uint>(cond_6);
                                v_476 = v_475 >> 16u;
                                v_477 = v_476 & 32768u;
                                v_478 = v_475 & 2147483647u;
                                v_479 = v_478 > 2139095040u;
                                if (v_479) {
                                    v_480 = v_477 | 32256u;
                                    FloatToHalf_ret_2 = v_480;
                                    break;
                                }
                                v_481 = v_478 >= 1199566848u;
                                if (v_481) {
                                    v_482 = v_477 | 31744u;
                                    FloatToHalf_ret_2 = v_482;
                                    break;
                                }
                                v_483 = v_478 < 855638017u;
                                if (v_483) {
                                    FloatToHalf_ret_2 = v_477;
                                    break;
                                }
                                v_484 = v_478 >> 23u;
                                v_485 = v_484 < 113u;
                                if (v_485) {
                                    v_486 = v_478 & 8388607u;
                                    v_487 = v_486 | 8388608u;
                                    v_488 = 126u - v_484;
                                    v_489 = v_488 & 31u;
                                    v_490 = v_487 >> ((v_489 & 31u));
                                    v_491 = 1u << ((v_489 & 31u));
                                    v_492 = v_491 - 1u;
                                    v_493 = v_487 & v_492;
                                    v_494 = v_488 - 1u;
                                    v_495 = v_494 & 31u;
                                    v_496 = 1u << ((v_495 & 31u));
                                    v_497 = v_493 > v_496;
                                    if (v_497) {
                                        sc_17 = v_497;
                                    } else {
                                        v_498 = v_493 == v_496;
                                        if (v_498) {
                                            v_499 = v_490 & 1u;
                                            v_500 = v_499 != 0u;
                                            sc_18 = v_500;
                                        } else {
                                            sc_18 = v_498;
                                        }
                                        sc_17 = sc_18;
                                    }
                                    if (sc_17) {
                                        v_501 = v_490 + 1u;
                                        q_4 = v_501;
                                    } else {
                                        q_4 = v_490;
                                    }
                                    v_502 = v_477 | q_4;
                                    FloatToHalf_ret_2 = v_502;
                                    break;
                                }
                                v_503 = v_478 & 8388607u;
                                v_504 = v_484 - 112u;
                                v_505 = v_504 << 10u;
                                v_506 = v_503 >> 13u;
                                v_507 = v_505 | v_506;
                                v_508 = v_503 & 8191u;
                                v_509 = v_508 > 4096u;
                                if (v_509) {
                                    sc_19 = v_509;
                                } else {
                                    v_510 = v_508 == 4096u;
                                    if (v_510) {
                                        v_511 = v_507 & 1u;
                                        v_512 = v_511 != 0u;
                                        sc_20 = v_512;
                                    } else {
                                        sc_20 = v_510;
                                    }
                                    sc_19 = sc_20;
                                }
                                if (sc_19) {
                                    v_513 = v_507 + 1u;
                                    q_5 = v_513;
                                } else {
                                    q_5 = v_507;
                                }
                                v_514 = v_477 | q_5;
                                FloatToHalf_ret_2 = v_514;
                                break;
                            }
                            break;
                        }
                        v_515 = FloatToHalf_ret_2 << 16u;
                        v_516 = FloatToHalf_ret_1 | v_515;
                        AO.data[v_434] = v_516;
                    }
                    v_517 = e + 2u;
                    e = v_517;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_518 = n + 1u;
            n = v_518;
        }
        break;
    }
    return;
}

