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
    threadgroup array<half, 2304> Qs;
    threadgroup array<half, 1152> Ks;
    threadgroup array<half, 1152> Vs;
    threadgroup array<float, 768> Ss;
    threadgroup array<half, 768> Ps;
    threadgroup array<float, 512> Os;
    thread uint3 AttnCoopF16_gid = uint3(AttnCoopF16_gid_in);
    thread uint3 AttnCoopF16_tid = uint3(AttnCoopF16_tid_in);
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
    CoopMatrix_float_16x16_Acc o2;
    CoopMatrix_float_16x16_Acc o3;
    CoopMatrix_float_16x16_Acc s0;
    CoopMatrix_half_16x16_A qa;
    CoopMatrix_half_16x16_B kb0;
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
    uint v_310;
    bool v_311;
    uint v_312;
    float v_313;
    float v_314;
    uint cond;
    uint v_315;
    bool sc_8;
    bool v_316;
    uint v_317;
    bool v_318;
    bool sc_9;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_319;
    uint v_320;
    float v_321;
    float v_322;
    bool v_323;
    uint v_324;
    bool v_325;
    bool sc_10;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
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
    bool v_346;
    bool sc_11;
    bool v_347;
    bool sc_12;
    float cond_1;
    bool v_348;
    float cond_2;
    uint v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint n;
    bool v_356;
    bool v_357;
    uint v_358;
    CoopMatrix_float_16x16_Acc v_359;
    bool v_360;
    uint v_361;
    CoopMatrix_float_16x16_Acc v_362;
    bool v_363;
    uint v_364;
    CoopMatrix_float_16x16_Acc v_365;
    bool v_366;
    uint v_367;
    CoopMatrix_float_16x16_Acc v_368;
    uint e;
    bool v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    bool v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    float v_380;
    uint v_381;
    float v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    float cond_3;
    bool v_392;
    float cond_4;
    float cond_5;
    float v_393;
    float cond_6;
    bool v_394;
    float cond_7;
    float cond_8;
    float v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    bool v_404;
    uint v_405;
    uint FloatToHalf_ret_1;
    bool v_406;
    uint v_407;
    bool v_408;
    uint v_409;
    bool v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    uint v_417;
    uint v_418;
    uint v_419;
    uint v_420;
    uint v_421;
    bool v_422;
    bool sc_13;
    bool v_423;
    uint v_424;
    bool v_425;
    bool sc_14;
    uint v_426;
    uint q_2;
    uint v_427;
    uint v_428;
    uint v_429;
    uint v_430;
    uint v_431;
    uint v_432;
    uint v_433;
    bool v_434;
    bool sc_15;
    bool v_435;
    uint v_436;
    bool v_437;
    bool sc_16;
    uint v_438;
    uint q_3;
    uint v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    bool v_444;
    uint v_445;
    uint FloatToHalf_ret_2;
    bool v_446;
    uint v_447;
    bool v_448;
    uint v_449;
    bool v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    uint v_456;
    uint v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    bool v_462;
    bool sc_17;
    bool v_463;
    uint v_464;
    bool v_465;
    bool sc_18;
    uint v_466;
    uint q_4;
    uint v_467;
    uint v_468;
    uint v_469;
    uint v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    bool v_474;
    bool sc_19;
    bool v_475;
    uint v_476;
    bool v_477;
    bool sc_20;
    uint v_478;
    uint q_5;
    uint v_479;
    uint v_480;
    uint v_481;
    uint v_482;
    uint v_483;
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
        v_10 = v_9 + 32u;
        v_11 = v_10 - 1u;
        v_12 = v_11 / 32u;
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
        v_39 = v_13 * 32u;
        v_40 = v_39 + v_38;
        v_41 = v_40 < v_9;
        v_42 = ap.kvHeads;
        v_43 = v_15 / v_42;
        v_44 = v_16 / v_43;
        i = v_3;
        while (true) {
            v_45 = i < 2048u;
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
            v_77 = i + 64u;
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
                    v_113 = i_1 < 1024u;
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
                    v_169 = i_1 + 64u;
                    i_1 = v_169;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                s0 = coopZero_CoopMatrix_float_16x16_Acc();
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
                        v_285 = v_282 * 72u;
                        for (uint i12 = 0; i12 < 2; i12++) {
                            for (uint j13 = 0; j13 < 2; j13++) {
                                simdgroup_load(v_286.t[i12 * 2 + j13], &(Vs[v_285]) + (i12 * 8) * 72u + j13 * 8, ulong(72u));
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
                                simdgroup_load(v_292.t[i17 * 2 + j18], &(Vs[v_291]) + (i17 * 8) * 72u + j18 * 8, ulong(72u));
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
                                simdgroup_load(v_298.t[i22 * 2 + j23], &(Vs[v_297]) + (i22 * 8) * 72u + j23 * 8, ulong(72u));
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
                                simdgroup_load(v_304.t[i27 * 2 + j28], &(Vs[v_303]) + (i27 * 8) * 72u + j28 * 8, ulong(72u));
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
                        v_309 = kk_1 + 1u;
                        kk_1 = v_309;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_310 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_310;
            }
            v_311 = pass == 0u;
            if (v_311) {
                v_312 = v_34 ^ 16u;
                v_313 = simd_shuffle(rowMax_1, ushort(v_312));
                v_314 = max(rowMax_1, v_313);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_315 = simd_shuffle(cond, ushort(v_312));
                if (bad_1) {
                    sc_8 = bad_1;
                } else {
                    v_316 = v_315 != 0u;
                    sc_8 = v_316;
                }
                v_317 = as_type<uint>(v_314);
                v_318 = v_317 == 4286578688u;
                if (v_318) {
                    sc_9 = v_318;
                } else {
                    sc_9 = sc_8;
                }
                if (sc_9) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_314;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_8;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_319 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_319;
        }
        v_320 = v_34 ^ 16u;
        v_321 = simd_shuffle(lsum, ushort(v_320));
        v_322 = lsum + v_321;
        v_323 = !bad;
        if (v_323) {
            v_324 = as_type<uint>(rowMax);
            v_325 = v_324 != 4286578688u;
            sc_10 = v_325;
        } else {
            sc_10 = v_323;
        }
        v_326 = ap.oo;
        v_327 = ap.obs;
        v_328 = v_19 * v_327;
        v_329 = v_326 + v_328;
        v_330 = ap.ohs;
        v_331 = v_16 * v_330;
        v_332 = v_329 + v_331;
        v_333 = ap.ors;
        v_334 = v_40 * v_333;
        v_335 = v_332 + v_334;
        v_336 = v_20 * v_18;
        v_337 = v_336 * v_15;
        v_338 = v_19 * v_15;
        v_339 = v_337 + v_338;
        v_340 = v_339 + v_16;
        v_341 = v_340 * v_9;
        v_342 = v_341 + v_40;
        v_343 = ap.hd;
        v_344 = v_343 + 2u;
        v_345 = v_342 * v_344;
        v_346 = v_23 > 1u;
        if (v_346) {
            sc_11 = v_41;
        } else {
            sc_11 = v_346;
        }
        if (sc_11) {
            v_347 = v_36 == 0u;
            sc_12 = v_347;
        } else {
            sc_12 = sc_11;
        }
        if (sc_12) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_348 = v_322 == 0.0f;
                if (v_348) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_349 = v_345 * 4u;
            v_350 = v_349 >> 2u;
            v_351 = as_type<uint>(cond_1);
            AS.data[v_350] = v_351;
            v_352 = v_345 + 1u;
            v_353 = v_352 * 4u;
            v_354 = v_353 >> 2u;
            v_355 = as_type<uint>(v_322);
            AS.data[v_354] = v_355;
        }
        n = 0u;
        while (true) {
            v_356 = n < 4u;
            if (!(v_356)) {
                break;
            }
            v_357 = n == 0u;
            if (v_357) {
                v_358 = v_33 * 256u;
                v_359 = o0;
                for (uint i32 = 0; i32 < 2; i32++) {
                    for (uint j33 = 0; j33 < 2; j33++) {
                        simdgroup_store(v_359.t[i32 * 2 + j33], &(Os[v_358]) + (i32 * 8) * 16u + j33 * 8, ulong(16u));
                    }
                }
            }
            v_360 = n == 1u;
            if (v_360) {
                v_361 = v_33 * 256u;
                v_362 = o1;
                for (uint i34 = 0; i34 < 2; i34++) {
                    for (uint j35 = 0; j35 < 2; j35++) {
                        simdgroup_store(v_362.t[i34 * 2 + j35], &(Os[v_361]) + (i34 * 8) * 16u + j35 * 8, ulong(16u));
                    }
                }
            }
            v_363 = n == 2u;
            if (v_363) {
                v_364 = v_33 * 256u;
                v_365 = o2;
                for (uint i36 = 0; i36 < 2; i36++) {
                    for (uint j37 = 0; j37 < 2; j37++) {
                        simdgroup_store(v_365.t[i36 * 2 + j37], &(Os[v_364]) + (i36 * 8) * 16u + j37 * 8, ulong(16u));
                    }
                }
            }
            v_366 = n == 3u;
            if (v_366) {
                v_367 = v_33 * 256u;
                v_368 = o3;
                for (uint i38 = 0; i38 < 2; i38++) {
                    for (uint j39 = 0; j39 < 2; j39++) {
                        simdgroup_store(v_368.t[i38 * 2 + j39], &(Os[v_367]) + (i38 * 8) * 16u + j39 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_41) {
                e = 0u;
                while (true) {
                    v_369 = e < 8u;
                    if (!(v_369)) {
                        break;
                    }
                    v_370 = n * 16u;
                    v_371 = v_36 * 8u;
                    v_372 = v_370 + v_371;
                    v_373 = v_372 + e;
                    v_374 = v_373 >= v_343;
                    if (v_374) {
                        break;
                    }
                    v_375 = v_33 * 256u;
                    v_376 = v_35 * 16u;
                    v_377 = v_375 + v_376;
                    v_378 = v_377 + v_371;
                    v_379 = v_378 + e;
                    v_380 = Os[v_379];
                    v_381 = v_379 + 1u;
                    v_382 = Os[v_381];
                    if (v_346) {
                        v_383 = v_345 + 2u;
                        v_384 = v_383 + v_373;
                        v_385 = v_384 * 4u;
                        v_386 = v_385 >> 2u;
                        v_387 = as_type<uint>(v_380);
                        AS.data[v_386] = v_387;
                        v_388 = v_384 + 1u;
                        v_389 = v_388 * 4u;
                        v_390 = v_389 >> 2u;
                        v_391 = as_type<uint>(v_382);
                        AS.data[v_390] = v_391;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_392 = v_322 == 0.0f;
                            if (v_392) {
                                if (v_32) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_393 = v_380 / v_322;
                                cond_5 = v_393;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_394 = v_322 == 0.0f;
                            if (v_394) {
                                if (v_32) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_395 = v_382 / v_322;
                                cond_8 = v_395;
                            }
                            cond_6 = cond_8;
                        }
                        v_396 = v_335 + v_373;
                        v_397 = v_396 >> 1u;
                        v_398 = v_397 * 4u;
                        v_399 = v_398 >> 2u;
                        while (true) {
                            while (true) {
                                v_400 = as_type<uint>(cond_3);
                                v_401 = v_400 >> 16u;
                                v_402 = v_401 & 32768u;
                                v_403 = v_400 & 2147483647u;
                                v_404 = v_403 > 2139095040u;
                                if (v_404) {
                                    v_405 = v_402 | 32256u;
                                    FloatToHalf_ret_1 = v_405;
                                    break;
                                }
                                v_406 = v_403 >= 1199566848u;
                                if (v_406) {
                                    v_407 = v_402 | 31744u;
                                    FloatToHalf_ret_1 = v_407;
                                    break;
                                }
                                v_408 = v_403 < 855638017u;
                                if (v_408) {
                                    FloatToHalf_ret_1 = v_402;
                                    break;
                                }
                                v_409 = v_403 >> 23u;
                                v_410 = v_409 < 113u;
                                if (v_410) {
                                    v_411 = v_403 & 8388607u;
                                    v_412 = v_411 | 8388608u;
                                    v_413 = 126u - v_409;
                                    v_414 = v_413 & 31u;
                                    v_415 = v_412 >> ((v_414 & 31u));
                                    v_416 = 1u << ((v_414 & 31u));
                                    v_417 = v_416 - 1u;
                                    v_418 = v_412 & v_417;
                                    v_419 = v_413 - 1u;
                                    v_420 = v_419 & 31u;
                                    v_421 = 1u << ((v_420 & 31u));
                                    v_422 = v_418 > v_421;
                                    if (v_422) {
                                        sc_13 = v_422;
                                    } else {
                                        v_423 = v_418 == v_421;
                                        if (v_423) {
                                            v_424 = v_415 & 1u;
                                            v_425 = v_424 != 0u;
                                            sc_14 = v_425;
                                        } else {
                                            sc_14 = v_423;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_426 = v_415 + 1u;
                                        q_2 = v_426;
                                    } else {
                                        q_2 = v_415;
                                    }
                                    v_427 = v_402 | q_2;
                                    FloatToHalf_ret_1 = v_427;
                                    break;
                                }
                                v_428 = v_403 & 8388607u;
                                v_429 = v_409 - 112u;
                                v_430 = v_429 << 10u;
                                v_431 = v_428 >> 13u;
                                v_432 = v_430 | v_431;
                                v_433 = v_428 & 8191u;
                                v_434 = v_433 > 4096u;
                                if (v_434) {
                                    sc_15 = v_434;
                                } else {
                                    v_435 = v_433 == 4096u;
                                    if (v_435) {
                                        v_436 = v_432 & 1u;
                                        v_437 = v_436 != 0u;
                                        sc_16 = v_437;
                                    } else {
                                        sc_16 = v_435;
                                    }
                                    sc_15 = sc_16;
                                }
                                if (sc_15) {
                                    v_438 = v_432 + 1u;
                                    q_3 = v_438;
                                } else {
                                    q_3 = v_432;
                                }
                                v_439 = v_402 | q_3;
                                FloatToHalf_ret_1 = v_439;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_440 = as_type<uint>(cond_6);
                                v_441 = v_440 >> 16u;
                                v_442 = v_441 & 32768u;
                                v_443 = v_440 & 2147483647u;
                                v_444 = v_443 > 2139095040u;
                                if (v_444) {
                                    v_445 = v_442 | 32256u;
                                    FloatToHalf_ret_2 = v_445;
                                    break;
                                }
                                v_446 = v_443 >= 1199566848u;
                                if (v_446) {
                                    v_447 = v_442 | 31744u;
                                    FloatToHalf_ret_2 = v_447;
                                    break;
                                }
                                v_448 = v_443 < 855638017u;
                                if (v_448) {
                                    FloatToHalf_ret_2 = v_442;
                                    break;
                                }
                                v_449 = v_443 >> 23u;
                                v_450 = v_449 < 113u;
                                if (v_450) {
                                    v_451 = v_443 & 8388607u;
                                    v_452 = v_451 | 8388608u;
                                    v_453 = 126u - v_449;
                                    v_454 = v_453 & 31u;
                                    v_455 = v_452 >> ((v_454 & 31u));
                                    v_456 = 1u << ((v_454 & 31u));
                                    v_457 = v_456 - 1u;
                                    v_458 = v_452 & v_457;
                                    v_459 = v_453 - 1u;
                                    v_460 = v_459 & 31u;
                                    v_461 = 1u << ((v_460 & 31u));
                                    v_462 = v_458 > v_461;
                                    if (v_462) {
                                        sc_17 = v_462;
                                    } else {
                                        v_463 = v_458 == v_461;
                                        if (v_463) {
                                            v_464 = v_455 & 1u;
                                            v_465 = v_464 != 0u;
                                            sc_18 = v_465;
                                        } else {
                                            sc_18 = v_463;
                                        }
                                        sc_17 = sc_18;
                                    }
                                    if (sc_17) {
                                        v_466 = v_455 + 1u;
                                        q_4 = v_466;
                                    } else {
                                        q_4 = v_455;
                                    }
                                    v_467 = v_442 | q_4;
                                    FloatToHalf_ret_2 = v_467;
                                    break;
                                }
                                v_468 = v_443 & 8388607u;
                                v_469 = v_449 - 112u;
                                v_470 = v_469 << 10u;
                                v_471 = v_468 >> 13u;
                                v_472 = v_470 | v_471;
                                v_473 = v_468 & 8191u;
                                v_474 = v_473 > 4096u;
                                if (v_474) {
                                    sc_19 = v_474;
                                } else {
                                    v_475 = v_473 == 4096u;
                                    if (v_475) {
                                        v_476 = v_472 & 1u;
                                        v_477 = v_476 != 0u;
                                        sc_20 = v_477;
                                    } else {
                                        sc_20 = v_475;
                                    }
                                    sc_19 = sc_20;
                                }
                                if (sc_19) {
                                    v_478 = v_472 + 1u;
                                    q_5 = v_478;
                                } else {
                                    q_5 = v_472;
                                }
                                v_479 = v_442 | q_5;
                                FloatToHalf_ret_2 = v_479;
                                break;
                            }
                            break;
                        }
                        v_480 = FloatToHalf_ret_2 << 16u;
                        v_481 = FloatToHalf_ret_1 | v_480;
                        AO.data[v_399] = v_481;
                    }
                    v_482 = e + 2u;
                    e = v_482;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_483 = n + 1u;
            n = v_483;
        }
        break;
    }
    return;
}

