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
struct AQ_buffer_mem {
    half data[1];
};
struct AK_buffer_mem {
    half data[1];
};
struct AV_buffer_mem {
    half data[1];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};
struct CoopMatrix_half_16x16_B {
    simdgroup_matrix<half, 8, 8> t[4];
};
struct CoopMatrix_float_16x16_Acc {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_half_16x16_A {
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
static_assert(__builtin_offsetof(AQ_buffer_mem, data) == 0, "AQ_buffer_mem.data offset");
static_assert(__builtin_offsetof(AK_buffer_mem, data) == 0, "AK_buffer_mem.data offset");
static_assert(__builtin_offsetof(AV_buffer_mem, data) == 0, "AV_buffer_mem.data offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

CoopMatrix_half_16x16_B coopZero_CoopMatrix_half_16x16_B()
{
    CoopMatrix_half_16x16_B r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<half, 8, 8>(half(0.0f));
    return r;
}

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

kernel void AttnSimdF16(
    constant AttnParams_mem& ap [[buffer(0)]],
    device AQ_buffer_mem& AQ [[buffer(1)]],
    device AK_buffer_mem& AK [[buffer(2)]],
    device AV_buffer_mem& AV [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& AM [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& AKL [[buffer(6)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(7)]],
    uint3 AttnSimdF16_gid_in [[threadgroup_position_in_grid]],
    uint3 AttnSimdF16_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 768> Ss;
    threadgroup array<half, 768> Ps;
    threadgroup array<float, 512> Os;
    thread uint3 AttnSimdF16_gid = uint3(AttnSimdF16_gid_in);
    thread uint3 AttnSimdF16_tid = uint3(AttnSimdF16_tid_in);
    CoopMatrix_half_16x16_B q0;
    CoopMatrix_half_16x16_B q1;
    CoopMatrix_half_16x16_B q2;
    CoopMatrix_half_16x16_B q3;
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
    CoopMatrix_float_16x16_Acc o2;
    CoopMatrix_float_16x16_Acc o3;
    CoopMatrix_float_16x16_Acc s0;
    CoopMatrix_half_16x16_A ka;
    CoopMatrix_half_16x16_A pa;
    CoopMatrix_half_16x16_B v;
    array<float, 80> v_1;
    uint3 v_2;
    uint3 v_3;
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
    uint v_24;
    bool v_25;
    uint v_26;
    bool v_27;
    uint v_28;
    bool v_29;
    uint v_30;
    bool v_31;
    uint v_32;
    bool v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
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
    uint v_71;
    CoopMatrix_half_16x16_B v_72;
    uint v_73;
    CoopMatrix_half_16x16_B v_74;
    uint v_75;
    CoopMatrix_half_16x16_B v_76;
    uint v_77;
    CoopMatrix_half_16x16_B v_78;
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
    int v_89;
    int v_90;
    int v_91;
    uint v_92;
    uint v_93;
    uint lim;
    int v_94;
    int v_95;
    int v_96;
    int v_97;
    int v_98;
    uint v_99;
    uint v_100;
    uint lim_1;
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
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    CoopMatrix_half_16x16_A v_118;
    CoopMatrix_half_16x16_A v_119;
    CoopMatrix_half_16x16_B v_120;
    CoopMatrix_float_16x16_Acc v_121;
    CoopMatrix_float_16x16_Acc v_122;
    uint v_123;
    CoopMatrix_half_16x16_A v_124;
    CoopMatrix_half_16x16_A v_125;
    CoopMatrix_half_16x16_B v_126;
    CoopMatrix_float_16x16_Acc v_127;
    CoopMatrix_float_16x16_Acc v_128;
    uint v_129;
    CoopMatrix_half_16x16_A v_130;
    CoopMatrix_half_16x16_A v_131;
    CoopMatrix_half_16x16_B v_132;
    CoopMatrix_float_16x16_Acc v_133;
    CoopMatrix_float_16x16_Acc v_134;
    uint v_135;
    CoopMatrix_half_16x16_A v_136;
    CoopMatrix_half_16x16_A v_137;
    CoopMatrix_half_16x16_B v_138;
    CoopMatrix_float_16x16_Acc v_139;
    CoopMatrix_float_16x16_Acc v_140;
    uint v_141;
    CoopMatrix_float_16x16_Acc v_142;
    float rowMax_2;
    bool bad_2;
    float lsum_2;
    uint j;
    bool v_143;
    uint v_144;
    bool v_145;
    bool v_146;
    bool sc;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    float v_151;
    float v_152;
    float v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    float v_158;
    float v_159;
    float s;
    uint v_160;
    uint v_161;
    bool v_162;
    uint v_163;
    bool v_164;
    bool sc_1;
    bool sc_2;
    bool v_165;
    float rowMax_3;
    bool bad_3;
    float p;
    bool v_166;
    bool v_167;
    float v_168;
    float rowMax_4;
    float p_1;
    float v_169;
    float v_170;
    float rowMax_5;
    float p_2;
    float rowMax_6;
    bool bad_4;
    float p_3;
    bool v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    bool v_176;
    uint v_177;
    uint FloatToHalf_ret;
    bool v_178;
    uint v_179;
    bool v_180;
    uint v_181;
    bool v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    bool v_194;
    bool sc_3;
    bool v_195;
    uint v_196;
    bool v_197;
    bool sc_4;
    uint v_198;
    uint q;
    uint v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    bool v_206;
    bool sc_5;
    bool v_207;
    uint v_208;
    bool v_209;
    bool sc_6;
    uint v_210;
    uint q_1;
    uint v_211;
    float2 v_212;
    float v_213;
    half v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    bool v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    float v_226;
    float HalfToFloat_ret;
    bool v_227;
    bool v_228;
    float v_229;
    float v_230;
    float v_231;
    uint v_232;
    uint v_233;
    float v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    float v_240;
    float v_241;
    float lsum_3;
    uint v_242;
    bool v_243;
    CoopMatrix_half_16x16_A v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    CoopMatrix_half_16x16_B v_248;
    CoopMatrix_half_16x16_A v_249;
    CoopMatrix_half_16x16_B v_250;
    CoopMatrix_float_16x16_Acc v_251;
    CoopMatrix_float_16x16_Acc v_252;
    uint v_253;
    CoopMatrix_half_16x16_B v_254;
    CoopMatrix_half_16x16_A v_255;
    CoopMatrix_half_16x16_B v_256;
    CoopMatrix_float_16x16_Acc v_257;
    CoopMatrix_float_16x16_Acc v_258;
    uint v_259;
    CoopMatrix_half_16x16_B v_260;
    CoopMatrix_half_16x16_A v_261;
    CoopMatrix_half_16x16_B v_262;
    CoopMatrix_float_16x16_Acc v_263;
    CoopMatrix_float_16x16_Acc v_264;
    uint v_265;
    CoopMatrix_half_16x16_B v_266;
    CoopMatrix_half_16x16_A v_267;
    CoopMatrix_half_16x16_B v_268;
    CoopMatrix_float_16x16_Acc v_269;
    CoopMatrix_float_16x16_Acc v_270;
    uint v_271;
    bool v_272;
    uint v_273;
    float v_274;
    float v_275;
    uint cond;
    uint v_276;
    bool sc_7;
    bool v_277;
    uint v_278;
    bool v_279;
    bool sc_8;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_280;
    uint v_281;
    float v_282;
    float v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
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
    uint v_302;
    uint v_303;
    bool v_304;
    bool v_305;
    bool sc_9;
    float cond_1;
    bool v_306;
    float cond_2;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint n;
    bool v_314;
    bool v_315;
    uint v_316;
    CoopMatrix_float_16x16_Acc v_317;
    bool v_318;
    uint v_319;
    CoopMatrix_float_16x16_Acc v_320;
    bool v_321;
    uint v_322;
    CoopMatrix_float_16x16_Acc v_323;
    bool v_324;
    uint v_325;
    CoopMatrix_float_16x16_Acc v_326;
    uint e;
    bool v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    float v_337;
    uint v_338;
    float v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    float cond_3;
    bool v_349;
    float cond_4;
    float cond_5;
    float v_350;
    float cond_6;
    bool v_351;
    float cond_7;
    float cond_8;
    float v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    bool v_361;
    uint v_362;
    uint FloatToHalf_ret_1;
    bool v_363;
    uint v_364;
    bool v_365;
    uint v_366;
    bool v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    bool v_379;
    bool sc_10;
    bool v_380;
    uint v_381;
    bool v_382;
    bool sc_11;
    uint v_383;
    uint q_2;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    bool v_391;
    bool sc_12;
    bool v_392;
    uint v_393;
    bool v_394;
    bool sc_13;
    uint v_395;
    uint q_3;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    bool v_401;
    uint v_402;
    uint FloatToHalf_ret_2;
    bool v_403;
    uint v_404;
    bool v_405;
    uint v_406;
    bool v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    uint v_417;
    uint v_418;
    bool v_419;
    bool sc_14;
    bool v_420;
    uint v_421;
    bool v_422;
    bool sc_15;
    uint v_423;
    uint q_4;
    uint v_424;
    uint v_425;
    uint v_426;
    uint v_427;
    uint v_428;
    uint v_429;
    uint v_430;
    bool v_431;
    bool sc_16;
    bool v_432;
    uint v_433;
    bool v_434;
    bool sc_17;
    uint v_435;
    uint q_5;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    v_1 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1;
    v_2 = AttnSimdF16_gid;
    v_3 = AttnSimdF16_tid;
    v_4 = v_3.x;
    while (true) {
        v_5 = v_2.y;
        v_6 = ap.gridX;
        v_7 = v_5 * v_6;
        v_8 = v_2.x;
        v_9 = v_7 + v_8;
        v_10 = ap.qlen;
        v_11 = v_10 + 32u;
        v_12 = v_11 - 1u;
        v_13 = v_12 / 32u;
        v_14 = v_9 % v_13;
        v_15 = v_9 / v_13;
        v_16 = ap.heads;
        v_17 = v_15 % v_16;
        v_18 = v_15 / v_16;
        v_19 = ap.batch;
        v_20 = v_18 % v_19;
        v_21 = v_18 / v_19;
        v_22 = ap.flags;
        v_23 = v_22 >> 8u;
        v_24 = v_23 & 255u;
        v_25 = v_21 >= v_24;
        if (v_25) {
            break;
        }
        v_26 = v_22 & 4u;
        v_27 = v_26 != 0u;
        v_28 = v_22 & 8u;
        v_29 = v_28 != 0u;
        v_30 = v_22 & 16u;
        v_31 = v_30 != 0u;
        v_32 = v_22 & 32u;
        v_33 = v_32 != 0u;
        v_34 = v_4 / 32u;
        v_35 = v_4 % 32u;
        v_36 = v_35 & 15u;
        v_37 = v_35 >> 4u;
        v_38 = v_34 * 16u;
        v_39 = v_38 + v_36;
        v_40 = v_14 * 32u;
        v_41 = v_40 + v_38;
        v_42 = v_10 - 16u;
        v_43 = min(v_41, v_42);
        v_44 = v_43 + v_36;
        v_45 = ap.kvHeads;
        v_46 = v_16 / v_45;
        v_47 = v_17 / v_46;
        v_48 = ap.qo;
        v_49 = ap.qbs;
        v_50 = v_20 * v_49;
        v_51 = v_48 + v_50;
        v_52 = ap.qhs;
        v_53 = v_17 * v_52;
        v_54 = v_51 + v_53;
        v_55 = ap.qrs;
        v_56 = v_43 * v_55;
        v_57 = v_54 + v_56;
        v_58 = ap.ko;
        v_59 = ap.kbs;
        v_60 = v_20 * v_59;
        v_61 = v_58 + v_60;
        v_62 = ap.khs;
        v_63 = v_47 * v_62;
        v_64 = v_61 + v_63;
        v_65 = ap.vo;
        v_66 = ap.vbs;
        v_67 = v_20 * v_66;
        v_68 = v_65 + v_67;
        v_69 = ap.vhs;
        v_70 = v_47 * v_69;
        v_71 = v_68 + v_70;
        q0 = coopZero_CoopMatrix_half_16x16_B();
        q1 = coopZero_CoopMatrix_half_16x16_B();
        for (uint i1 = 0; i1 < 2; i1++) {
            for (uint j2 = 0; j2 < 2; j2++) {
                simdgroup_load(v_72.t[i1 * 2 + j2], &(AQ.data[v_57]) + (j2 * 8) * v_55 + i1 * 8, ulong(v_55), ulong2(0, 0), true);
            }
        }
        q0 = v_72;
        v_73 = v_57 + 16u;
        for (uint i3 = 0; i3 < 2; i3++) {
            for (uint j4 = 0; j4 < 2; j4++) {
                simdgroup_load(v_74.t[i3 * 2 + j4], &(AQ.data[v_73]) + (j4 * 8) * v_55 + i3 * 8, ulong(v_55), ulong2(0, 0), true);
            }
        }
        q1 = v_74;
        q2 = coopZero_CoopMatrix_half_16x16_B();
        q3 = coopZero_CoopMatrix_half_16x16_B();
        v_75 = v_57 + 32u;
        for (uint i5 = 0; i5 < 2; i5++) {
            for (uint j6 = 0; j6 < 2; j6++) {
                simdgroup_load(v_76.t[i5 * 2 + j6], &(AQ.data[v_75]) + (j6 * 8) * v_55 + i5 * 8, ulong(v_55), ulong2(0, 0), true);
            }
        }
        q2 = v_76;
        v_77 = v_57 + 48u;
        for (uint i7 = 0; i7 < 2; i7++) {
            for (uint j8 = 0; j8 < 2; j8++) {
                simdgroup_load(v_78.t[i7 * 2 + j8], &(AQ.data[v_77]) + (j8 * 8) * v_55 + i7 * 8, ulong(v_55), ulong2(0, 0), true);
            }
        }
        q3 = v_78;
        v_79 = ap.rangeKeys;
        v_80 = v_21 * v_79;
        v_81 = ap.klen;
        v_82 = v_80 + v_79;
        v_83 = min(v_81, v_82);
        if (v_29) {
            v_84 = ap.klOff;
            v_85 = v_84 + v_20;
            v_86 = v_85 * 4u;
            v_87 = v_86 >> 2u;
            v_88 = AKL.data[v_87];
            v_89 = as_type<int>(v_88);
            v_90 = int(v_81);
            v_91 = clamp(v_89, 0, v_90);
            v_92 = uint(v_91);
            v_93 = min(v_83, v_92);
            lim = v_93;
        } else {
            lim = v_83;
        }
        if (v_31) {
            v_94 = int(v_44);
            v_95 = ap.causalOff;
            v_96 = v_94 + v_95;
            v_97 = v_96 + 1;
            v_98 = max(v_97, 0);
            v_99 = uint(v_98);
            v_100 = min(lim, v_99);
            lim_1 = v_100;
        } else {
            lim_1 = lim;
        }
        v_101 = ap.mo;
        v_102 = ap.mbs;
        v_103 = v_20 * v_102;
        v_104 = v_101 + v_103;
        v_105 = ap.mhs;
        v_106 = v_17 * v_105;
        v_107 = v_104 + v_106;
        v_108 = ap.mrs;
        v_109 = v_44 * v_108;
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
            kt = v_80;
            while (true) {
                v_112 = kt < v_83;
                if (!(v_112)) {
                    break;
                }
                v_113 = v_81 - 16u;
                v_114 = min(kt, v_113);
                s0 = coopZero_CoopMatrix_float_16x16_Acc();
                ka = coopZero_CoopMatrix_half_16x16_A();
                v_115 = ap.krs;
                v_116 = v_114 * v_115;
                v_117 = v_64 + v_116;
                for (uint i9 = 0; i9 < 2; i9++) {
                    for (uint j10 = 0; j10 < 2; j10++) {
                        simdgroup_load(v_118.t[i9 * 2 + j10], &(AK.data[v_117]) + (i9 * 8) * v_115 + j10 * 8, ulong(v_115));
                    }
                }
                ka = v_118;
                v_119 = ka;
                v_120 = q0;
                v_121 = s0;
                for (uint i11 = 0; i11 < 2; i11++) {
                    for (uint j12 = 0; j12 < 2; j12++) {
                        auto acc = v_121.t[i11 * 2 + j12];
                        for (uint k13 = 0; k13 < 2; k13++) simdgroup_multiply_accumulate(acc, v_119.t[i11 * 2 + k13], v_120.t[k13 * 2 + j12], acc);
                        v_122.t[i11 * 2 + j12] = acc;
                    }
                }
                s0 = v_122;
                v_123 = v_117 + 16u;
                for (uint i14 = 0; i14 < 2; i14++) {
                    for (uint j15 = 0; j15 < 2; j15++) {
                        simdgroup_load(v_124.t[i14 * 2 + j15], &(AK.data[v_123]) + (i14 * 8) * v_115 + j15 * 8, ulong(v_115));
                    }
                }
                ka = v_124;
                v_125 = ka;
                v_126 = q1;
                v_127 = s0;
                for (uint i16 = 0; i16 < 2; i16++) {
                    for (uint j17 = 0; j17 < 2; j17++) {
                        auto acc = v_127.t[i16 * 2 + j17];
                        for (uint k18 = 0; k18 < 2; k18++) simdgroup_multiply_accumulate(acc, v_125.t[i16 * 2 + k18], v_126.t[k18 * 2 + j17], acc);
                        v_128.t[i16 * 2 + j17] = acc;
                    }
                }
                s0 = v_128;
                v_129 = v_117 + 32u;
                for (uint i19 = 0; i19 < 2; i19++) {
                    for (uint j20 = 0; j20 < 2; j20++) {
                        simdgroup_load(v_130.t[i19 * 2 + j20], &(AK.data[v_129]) + (i19 * 8) * v_115 + j20 * 8, ulong(v_115));
                    }
                }
                ka = v_130;
                v_131 = ka;
                v_132 = q2;
                v_133 = s0;
                for (uint i21 = 0; i21 < 2; i21++) {
                    for (uint j22 = 0; j22 < 2; j22++) {
                        auto acc = v_133.t[i21 * 2 + j22];
                        for (uint k23 = 0; k23 < 2; k23++) simdgroup_multiply_accumulate(acc, v_131.t[i21 * 2 + k23], v_132.t[k23 * 2 + j22], acc);
                        v_134.t[i21 * 2 + j22] = acc;
                    }
                }
                s0 = v_134;
                v_135 = v_117 + 48u;
                for (uint i24 = 0; i24 < 2; i24++) {
                    for (uint j25 = 0; j25 < 2; j25++) {
                        simdgroup_load(v_136.t[i24 * 2 + j25], &(AK.data[v_135]) + (i24 * 8) * v_115 + j25 * 8, ulong(v_115));
                    }
                }
                ka = v_136;
                v_137 = ka;
                v_138 = q3;
                v_139 = s0;
                for (uint i26 = 0; i26 < 2; i26++) {
                    for (uint j27 = 0; j27 < 2; j27++) {
                        auto acc = v_139.t[i26 * 2 + j27];
                        for (uint k28 = 0; k28 < 2; k28++) simdgroup_multiply_accumulate(acc, v_137.t[i26 * 2 + k28], v_138.t[k28 * 2 + j27], acc);
                        v_140.t[i26 * 2 + j27] = acc;
                    }
                }
                s0 = v_140;
                v_141 = v_38 * 24u;
                v_142 = s0;
                for (uint i29 = 0; i29 < 2; i29++) {
                    for (uint j30 = 0; j30 < 2; j30++) {
                        simdgroup_store(v_142.t[i29 * 2 + j30], &(Ss[v_141]) + (i29 * 8) * 24u + j30 * 8, ulong(24u));
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                rowMax_2 = rowMax_1;
                bad_2 = bad_1;
                lsum_2 = lsum_1;
                j = v_37;
                while (true) {
                    v_143 = j < 16u;
                    if (!(v_143)) {
                        break;
                    }
                    v_144 = v_114 + j;
                    v_145 = v_144 >= kt;
                    if (v_145) {
                        v_146 = v_144 < lim_1;
                        sc = v_146;
                    } else {
                        sc = v_145;
                    }
                    if (sc) {
                        v_147 = v_34 * 16u;
                        v_148 = v_147 + j;
                        v_149 = v_148 * 24u;
                        v_150 = v_149 + v_36;
                        v_151 = Ss[v_150];
                        v_152 = ap.scale;
                        v_153 = v_151 * v_152;
                        if (v_27) {
                            v_154 = v_110 + v_144;
                            v_155 = v_154 * 4u;
                            v_156 = v_155 >> 2u;
                            v_157 = AM.data[v_156];
                            v_158 = as_type<float>(v_157);
                            v_159 = v_153 + v_158;
                            s = v_159;
                        } else {
                            s = v_153;
                        }
                        v_160 = as_type<uint>(s);
                        v_161 = v_160 & 2139095040u;
                        v_162 = v_161 == 2139095040u;
                        if (v_162) {
                            v_163 = v_160 & 8388607u;
                            v_164 = v_163 != 0u;
                            sc_1 = v_164;
                        } else {
                            sc_1 = v_162;
                        }
                        if (sc_1) {
                            sc_2 = sc_1;
                        } else {
                            v_165 = v_160 == 2139095040u;
                            sc_2 = v_165;
                        }
                        if (sc_2) {
                            rowMax_3 = rowMax_2;
                            bad_3 = true;
                            p = 0.0f;
                        } else {
                            v_166 = v_160 != 4286578688u;
                            if (v_166) {
                                v_167 = pass == 0u;
                                if (v_167) {
                                    v_168 = max(rowMax_2, s);
                                    rowMax_4 = v_168;
                                    p_1 = 0.0f;
                                } else {
                                    v_169 = s - rowMax_2;
                                    v_170 = exp(v_169);
                                    rowMax_4 = rowMax_2;
                                    p_1 = v_170;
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
                    v_171 = pass == 1u;
                    if (v_171) {
                        while (true) {
                            while (true) {
                                v_172 = as_type<uint>(p_3);
                                v_173 = v_172 >> 16u;
                                v_174 = v_173 & 32768u;
                                v_175 = v_172 & 2147483647u;
                                v_176 = v_175 > 2139095040u;
                                if (v_176) {
                                    v_177 = v_174 | 32256u;
                                    FloatToHalf_ret = v_177;
                                    break;
                                }
                                v_178 = v_175 >= 1199566848u;
                                if (v_178) {
                                    v_179 = v_174 | 31744u;
                                    FloatToHalf_ret = v_179;
                                    break;
                                }
                                v_180 = v_175 < 855638017u;
                                if (v_180) {
                                    FloatToHalf_ret = v_174;
                                    break;
                                }
                                v_181 = v_175 >> 23u;
                                v_182 = v_181 < 113u;
                                if (v_182) {
                                    v_183 = v_175 & 8388607u;
                                    v_184 = v_183 | 8388608u;
                                    v_185 = 126u - v_181;
                                    v_186 = v_185 & 31u;
                                    v_187 = v_184 >> ((v_186 & 31u));
                                    v_188 = 1u << ((v_186 & 31u));
                                    v_189 = v_188 - 1u;
                                    v_190 = v_184 & v_189;
                                    v_191 = v_185 - 1u;
                                    v_192 = v_191 & 31u;
                                    v_193 = 1u << ((v_192 & 31u));
                                    v_194 = v_190 > v_193;
                                    if (v_194) {
                                        sc_3 = v_194;
                                    } else {
                                        v_195 = v_190 == v_193;
                                        if (v_195) {
                                            v_196 = v_187 & 1u;
                                            v_197 = v_196 != 0u;
                                            sc_4 = v_197;
                                        } else {
                                            sc_4 = v_195;
                                        }
                                        sc_3 = sc_4;
                                    }
                                    if (sc_3) {
                                        v_198 = v_187 + 1u;
                                        q = v_198;
                                    } else {
                                        q = v_187;
                                    }
                                    v_199 = v_174 | q;
                                    FloatToHalf_ret = v_199;
                                    break;
                                }
                                v_200 = v_175 & 8388607u;
                                v_201 = v_181 - 112u;
                                v_202 = v_201 << 10u;
                                v_203 = v_200 >> 13u;
                                v_204 = v_202 | v_203;
                                v_205 = v_200 & 8191u;
                                v_206 = v_205 > 4096u;
                                if (v_206) {
                                    sc_5 = v_206;
                                } else {
                                    v_207 = v_205 == 4096u;
                                    if (v_207) {
                                        v_208 = v_204 & 1u;
                                        v_209 = v_208 != 0u;
                                        sc_6 = v_209;
                                    } else {
                                        sc_6 = v_207;
                                    }
                                    sc_5 = sc_6;
                                }
                                if (sc_5) {
                                    v_210 = v_204 + 1u;
                                    q_1 = v_210;
                                } else {
                                    q_1 = v_204;
                                }
                                v_211 = v_174 | q_1;
                                FloatToHalf_ret = v_211;
                                break;
                            }
                            break;
                        }
                        v_212 = float2(as_type<half2>(FloatToHalf_ret));
                        v_213 = v_212.x;
                        v_214 = half(v_213);
                        v_215 = v_39 * 24u;
                        v_216 = v_215 + j;
                        Ps[v_216] = v_214;
                        while (true) {
                            while (true) {
                                v_217 = FloatToHalf_ret & 32768u;
                                v_218 = v_217 << 16u;
                                v_219 = FloatToHalf_ret >> 10u;
                                v_220 = v_219 & 31u;
                                v_221 = FloatToHalf_ret & 1023u;
                                v_222 = v_220 == 31u;
                                if (v_222) {
                                    v_223 = v_218 | 2139095040u;
                                    v_224 = v_221 << 13u;
                                    v_225 = v_223 | v_224;
                                    v_226 = as_type<float>(v_225);
                                    HalfToFloat_ret = v_226;
                                    break;
                                }
                                v_227 = v_220 == 0u;
                                if (v_227) {
                                    v_228 = v_221 == 0u;
                                    if (v_228) {
                                        v_229 = as_type<float>(v_218);
                                        HalfToFloat_ret = v_229;
                                        break;
                                    }
                                    v_230 = float(v_221);
                                    v_231 = v_230 * (5.9604645e-08f);
                                    v_232 = as_type<uint>(v_231);
                                    v_233 = v_232 | v_218;
                                    v_234 = as_type<float>(v_233);
                                    HalfToFloat_ret = v_234;
                                    break;
                                }
                                v_235 = v_220 + 112u;
                                v_236 = v_235 << 23u;
                                v_237 = v_218 | v_236;
                                v_238 = v_221 << 13u;
                                v_239 = v_237 | v_238;
                                v_240 = as_type<float>(v_239);
                                HalfToFloat_ret = v_240;
                                break;
                            }
                            break;
                        }
                        v_241 = lsum_2 + HalfToFloat_ret;
                        lsum_3 = v_241;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_242 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_242;
                }
                v_243 = pass == 1u;
                if (v_243) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    pa = coopZero_CoopMatrix_half_16x16_A();
                    for (uint i31 = 0; i31 < 2; i31++) {
                        for (uint j32 = 0; j32 < 2; j32++) {
                            simdgroup_load(v_244.t[i31 * 2 + j32], &(Ps[v_141]) + (i31 * 8) * 24u + j32 * 8, ulong(24u));
                        }
                    }
                    pa = v_244;
                    v = coopZero_CoopMatrix_half_16x16_B();
                    v_245 = ap.vrs;
                    v_246 = v_114 * v_245;
                    v_247 = v_71 + v_246;
                    for (uint i33 = 0; i33 < 2; i33++) {
                        for (uint j34 = 0; j34 < 2; j34++) {
                            simdgroup_load(v_248.t[i33 * 2 + j34], &(AV.data[v_247]) + (i33 * 8) * v_245 + j34 * 8, ulong(v_245));
                        }
                    }
                    v = v_248;
                    v_249 = pa;
                    v_250 = v;
                    v_251 = o0;
                    for (uint i35 = 0; i35 < 2; i35++) {
                        for (uint j36 = 0; j36 < 2; j36++) {
                            auto acc = v_251.t[i35 * 2 + j36];
                            for (uint k37 = 0; k37 < 2; k37++) simdgroup_multiply_accumulate(acc, v_249.t[i35 * 2 + k37], v_250.t[k37 * 2 + j36], acc);
                            v_252.t[i35 * 2 + j36] = acc;
                        }
                    }
                    o0 = v_252;
                    v_253 = v_247 + 16u;
                    for (uint i38 = 0; i38 < 2; i38++) {
                        for (uint j39 = 0; j39 < 2; j39++) {
                            simdgroup_load(v_254.t[i38 * 2 + j39], &(AV.data[v_253]) + (i38 * 8) * v_245 + j39 * 8, ulong(v_245));
                        }
                    }
                    v = v_254;
                    v_255 = pa;
                    v_256 = v;
                    v_257 = o1;
                    for (uint i40 = 0; i40 < 2; i40++) {
                        for (uint j41 = 0; j41 < 2; j41++) {
                            auto acc = v_257.t[i40 * 2 + j41];
                            for (uint k42 = 0; k42 < 2; k42++) simdgroup_multiply_accumulate(acc, v_255.t[i40 * 2 + k42], v_256.t[k42 * 2 + j41], acc);
                            v_258.t[i40 * 2 + j41] = acc;
                        }
                    }
                    o1 = v_258;
                    v_259 = v_247 + 32u;
                    for (uint i43 = 0; i43 < 2; i43++) {
                        for (uint j44 = 0; j44 < 2; j44++) {
                            simdgroup_load(v_260.t[i43 * 2 + j44], &(AV.data[v_259]) + (i43 * 8) * v_245 + j44 * 8, ulong(v_245));
                        }
                    }
                    v = v_260;
                    v_261 = pa;
                    v_262 = v;
                    v_263 = o2;
                    for (uint i45 = 0; i45 < 2; i45++) {
                        for (uint j46 = 0; j46 < 2; j46++) {
                            auto acc = v_263.t[i45 * 2 + j46];
                            for (uint k47 = 0; k47 < 2; k47++) simdgroup_multiply_accumulate(acc, v_261.t[i45 * 2 + k47], v_262.t[k47 * 2 + j46], acc);
                            v_264.t[i45 * 2 + j46] = acc;
                        }
                    }
                    o2 = v_264;
                    v_265 = v_247 + 48u;
                    for (uint i48 = 0; i48 < 2; i48++) {
                        for (uint j49 = 0; j49 < 2; j49++) {
                            simdgroup_load(v_266.t[i48 * 2 + j49], &(AV.data[v_265]) + (i48 * 8) * v_245 + j49 * 8, ulong(v_245));
                        }
                    }
                    v = v_266;
                    v_267 = pa;
                    v_268 = v;
                    v_269 = o3;
                    for (uint i50 = 0; i50 < 2; i50++) {
                        for (uint j51 = 0; j51 < 2; j51++) {
                            auto acc = v_269.t[i50 * 2 + j51];
                            for (uint k52 = 0; k52 < 2; k52++) simdgroup_multiply_accumulate(acc, v_267.t[i50 * 2 + k52], v_268.t[k52 * 2 + j51], acc);
                            v_270.t[i50 * 2 + j51] = acc;
                        }
                    }
                    o3 = v_270;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_271 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_271;
            }
            v_272 = pass == 0u;
            if (v_272) {
                v_273 = v_35 ^ 16u;
                v_274 = simd_shuffle(rowMax_1, ushort(v_273));
                v_275 = max(rowMax_1, v_274);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_276 = simd_shuffle(cond, ushort(v_273));
                if (bad_1) {
                    sc_7 = bad_1;
                } else {
                    v_277 = v_276 != 0u;
                    sc_7 = v_277;
                }
                v_278 = as_type<uint>(v_275);
                v_279 = v_278 == 4286578688u;
                if (v_279) {
                    sc_8 = v_279;
                } else {
                    sc_8 = sc_7;
                }
                if (sc_8) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_275;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_7;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_280 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_280;
        }
        v_281 = v_35 ^ 16u;
        v_282 = simd_shuffle(lsum, ushort(v_281));
        v_283 = lsum + v_282;
        v_284 = ap.oo;
        v_285 = ap.obs;
        v_286 = v_20 * v_285;
        v_287 = v_284 + v_286;
        v_288 = ap.ohs;
        v_289 = v_17 * v_288;
        v_290 = v_287 + v_289;
        v_291 = ap.ors;
        v_292 = v_44 * v_291;
        v_293 = v_290 + v_292;
        v_294 = v_21 * v_19;
        v_295 = v_294 * v_16;
        v_296 = v_20 * v_16;
        v_297 = v_295 + v_296;
        v_298 = v_297 + v_17;
        v_299 = v_298 * v_10;
        v_300 = v_299 + v_44;
        v_301 = ap.hd;
        v_302 = v_301 + 2u;
        v_303 = v_300 * v_302;
        v_304 = v_24 > 1u;
        if (v_304) {
            v_305 = v_37 == 0u;
            sc_9 = v_305;
        } else {
            sc_9 = v_304;
        }
        if (sc_9) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_306 = v_283 == 0.0f;
                if (v_306) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_307 = v_303 * 4u;
            v_308 = v_307 >> 2u;
            v_309 = as_type<uint>(cond_1);
            AS.data[v_308] = v_309;
            v_310 = v_303 + 1u;
            v_311 = v_310 * 4u;
            v_312 = v_311 >> 2u;
            v_313 = as_type<uint>(v_283);
            AS.data[v_312] = v_313;
        }
        n = 0u;
        while (true) {
            v_314 = n < 4u;
            if (!(v_314)) {
                break;
            }
            v_315 = n == 0u;
            if (v_315) {
                v_316 = v_34 * 256u;
                v_317 = o0;
                for (uint i53 = 0; i53 < 2; i53++) {
                    for (uint j54 = 0; j54 < 2; j54++) {
                        simdgroup_store(v_317.t[i53 * 2 + j54], &(Os[v_316]) + (i53 * 8) * 16u + j54 * 8, ulong(16u));
                    }
                }
            }
            v_318 = n == 1u;
            if (v_318) {
                v_319 = v_34 * 256u;
                v_320 = o1;
                for (uint i55 = 0; i55 < 2; i55++) {
                    for (uint j56 = 0; j56 < 2; j56++) {
                        simdgroup_store(v_320.t[i55 * 2 + j56], &(Os[v_319]) + (i55 * 8) * 16u + j56 * 8, ulong(16u));
                    }
                }
            }
            v_321 = n == 2u;
            if (v_321) {
                v_322 = v_34 * 256u;
                v_323 = o2;
                for (uint i57 = 0; i57 < 2; i57++) {
                    for (uint j58 = 0; j58 < 2; j58++) {
                        simdgroup_store(v_323.t[i57 * 2 + j58], &(Os[v_322]) + (i57 * 8) * 16u + j58 * 8, ulong(16u));
                    }
                }
            }
            v_324 = n == 3u;
            if (v_324) {
                v_325 = v_34 * 256u;
                v_326 = o3;
                for (uint i59 = 0; i59 < 2; i59++) {
                    for (uint j60 = 0; j60 < 2; j60++) {
                        simdgroup_store(v_326.t[i59 * 2 + j60], &(Os[v_325]) + (i59 * 8) * 16u + j60 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            e = 0u;
            while (true) {
                v_327 = e < 8u;
                if (!(v_327)) {
                    break;
                }
                v_328 = n * 16u;
                v_329 = v_37 * 8u;
                v_330 = v_328 + v_329;
                v_331 = v_330 + e;
                v_332 = v_34 * 256u;
                v_333 = v_36 * 16u;
                v_334 = v_332 + v_333;
                v_335 = v_334 + v_329;
                v_336 = v_335 + e;
                v_337 = Os[v_336];
                v_338 = v_336 + 1u;
                v_339 = Os[v_338];
                if (v_304) {
                    v_340 = v_303 + 2u;
                    v_341 = v_340 + v_331;
                    v_342 = v_341 * 4u;
                    v_343 = v_342 >> 2u;
                    v_344 = as_type<uint>(v_337);
                    AS.data[v_343] = v_344;
                    v_345 = v_341 + 1u;
                    v_346 = v_345 * 4u;
                    v_347 = v_346 >> 2u;
                    v_348 = as_type<uint>(v_339);
                    AS.data[v_347] = v_348;
                } else {
                    if (bad) {
                        cond_3 = as_type<float>(2143289344u);
                    } else {
                        v_349 = v_283 == 0.0f;
                        if (v_349) {
                            if (v_33) {
                                cond_4 = 0.0f;
                            } else {
                                cond_4 = as_type<float>(2143289344u);
                            }
                            cond_5 = cond_4;
                        } else {
                            v_350 = v_337 / v_283;
                            cond_5 = v_350;
                        }
                        cond_3 = cond_5;
                    }
                    if (bad) {
                        cond_6 = as_type<float>(2143289344u);
                    } else {
                        v_351 = v_283 == 0.0f;
                        if (v_351) {
                            if (v_33) {
                                cond_7 = 0.0f;
                            } else {
                                cond_7 = as_type<float>(2143289344u);
                            }
                            cond_8 = cond_7;
                        } else {
                            v_352 = v_339 / v_283;
                            cond_8 = v_352;
                        }
                        cond_6 = cond_8;
                    }
                    v_353 = v_293 + v_331;
                    v_354 = v_353 >> 1u;
                    v_355 = v_354 * 4u;
                    v_356 = v_355 >> 2u;
                    while (true) {
                        while (true) {
                            v_357 = as_type<uint>(cond_3);
                            v_358 = v_357 >> 16u;
                            v_359 = v_358 & 32768u;
                            v_360 = v_357 & 2147483647u;
                            v_361 = v_360 > 2139095040u;
                            if (v_361) {
                                v_362 = v_359 | 32256u;
                                FloatToHalf_ret_1 = v_362;
                                break;
                            }
                            v_363 = v_360 >= 1199566848u;
                            if (v_363) {
                                v_364 = v_359 | 31744u;
                                FloatToHalf_ret_1 = v_364;
                                break;
                            }
                            v_365 = v_360 < 855638017u;
                            if (v_365) {
                                FloatToHalf_ret_1 = v_359;
                                break;
                            }
                            v_366 = v_360 >> 23u;
                            v_367 = v_366 < 113u;
                            if (v_367) {
                                v_368 = v_360 & 8388607u;
                                v_369 = v_368 | 8388608u;
                                v_370 = 126u - v_366;
                                v_371 = v_370 & 31u;
                                v_372 = v_369 >> ((v_371 & 31u));
                                v_373 = 1u << ((v_371 & 31u));
                                v_374 = v_373 - 1u;
                                v_375 = v_369 & v_374;
                                v_376 = v_370 - 1u;
                                v_377 = v_376 & 31u;
                                v_378 = 1u << ((v_377 & 31u));
                                v_379 = v_375 > v_378;
                                if (v_379) {
                                    sc_10 = v_379;
                                } else {
                                    v_380 = v_375 == v_378;
                                    if (v_380) {
                                        v_381 = v_372 & 1u;
                                        v_382 = v_381 != 0u;
                                        sc_11 = v_382;
                                    } else {
                                        sc_11 = v_380;
                                    }
                                    sc_10 = sc_11;
                                }
                                if (sc_10) {
                                    v_383 = v_372 + 1u;
                                    q_2 = v_383;
                                } else {
                                    q_2 = v_372;
                                }
                                v_384 = v_359 | q_2;
                                FloatToHalf_ret_1 = v_384;
                                break;
                            }
                            v_385 = v_360 & 8388607u;
                            v_386 = v_366 - 112u;
                            v_387 = v_386 << 10u;
                            v_388 = v_385 >> 13u;
                            v_389 = v_387 | v_388;
                            v_390 = v_385 & 8191u;
                            v_391 = v_390 > 4096u;
                            if (v_391) {
                                sc_12 = v_391;
                            } else {
                                v_392 = v_390 == 4096u;
                                if (v_392) {
                                    v_393 = v_389 & 1u;
                                    v_394 = v_393 != 0u;
                                    sc_13 = v_394;
                                } else {
                                    sc_13 = v_392;
                                }
                                sc_12 = sc_13;
                            }
                            if (sc_12) {
                                v_395 = v_389 + 1u;
                                q_3 = v_395;
                            } else {
                                q_3 = v_389;
                            }
                            v_396 = v_359 | q_3;
                            FloatToHalf_ret_1 = v_396;
                            break;
                        }
                        break;
                    }
                    while (true) {
                        while (true) {
                            v_397 = as_type<uint>(cond_6);
                            v_398 = v_397 >> 16u;
                            v_399 = v_398 & 32768u;
                            v_400 = v_397 & 2147483647u;
                            v_401 = v_400 > 2139095040u;
                            if (v_401) {
                                v_402 = v_399 | 32256u;
                                FloatToHalf_ret_2 = v_402;
                                break;
                            }
                            v_403 = v_400 >= 1199566848u;
                            if (v_403) {
                                v_404 = v_399 | 31744u;
                                FloatToHalf_ret_2 = v_404;
                                break;
                            }
                            v_405 = v_400 < 855638017u;
                            if (v_405) {
                                FloatToHalf_ret_2 = v_399;
                                break;
                            }
                            v_406 = v_400 >> 23u;
                            v_407 = v_406 < 113u;
                            if (v_407) {
                                v_408 = v_400 & 8388607u;
                                v_409 = v_408 | 8388608u;
                                v_410 = 126u - v_406;
                                v_411 = v_410 & 31u;
                                v_412 = v_409 >> ((v_411 & 31u));
                                v_413 = 1u << ((v_411 & 31u));
                                v_414 = v_413 - 1u;
                                v_415 = v_409 & v_414;
                                v_416 = v_410 - 1u;
                                v_417 = v_416 & 31u;
                                v_418 = 1u << ((v_417 & 31u));
                                v_419 = v_415 > v_418;
                                if (v_419) {
                                    sc_14 = v_419;
                                } else {
                                    v_420 = v_415 == v_418;
                                    if (v_420) {
                                        v_421 = v_412 & 1u;
                                        v_422 = v_421 != 0u;
                                        sc_15 = v_422;
                                    } else {
                                        sc_15 = v_420;
                                    }
                                    sc_14 = sc_15;
                                }
                                if (sc_14) {
                                    v_423 = v_412 + 1u;
                                    q_4 = v_423;
                                } else {
                                    q_4 = v_412;
                                }
                                v_424 = v_399 | q_4;
                                FloatToHalf_ret_2 = v_424;
                                break;
                            }
                            v_425 = v_400 & 8388607u;
                            v_426 = v_406 - 112u;
                            v_427 = v_426 << 10u;
                            v_428 = v_425 >> 13u;
                            v_429 = v_427 | v_428;
                            v_430 = v_425 & 8191u;
                            v_431 = v_430 > 4096u;
                            if (v_431) {
                                sc_16 = v_431;
                            } else {
                                v_432 = v_430 == 4096u;
                                if (v_432) {
                                    v_433 = v_429 & 1u;
                                    v_434 = v_433 != 0u;
                                    sc_17 = v_434;
                                } else {
                                    sc_17 = v_432;
                                }
                                sc_16 = sc_17;
                            }
                            if (sc_16) {
                                v_435 = v_429 + 1u;
                                q_5 = v_435;
                            } else {
                                q_5 = v_429;
                            }
                            v_436 = v_399 | q_5;
                            FloatToHalf_ret_2 = v_436;
                            break;
                        }
                        break;
                    }
                    v_437 = FloatToHalf_ret_2 << 16u;
                    v_438 = FloatToHalf_ret_1 | v_437;
                    AO.data[v_356] = v_438;
                }
                v_439 = e + 2u;
                e = v_439;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_440 = n + 1u;
            n = v_440;
        }
        break;
    }
    return;
}

