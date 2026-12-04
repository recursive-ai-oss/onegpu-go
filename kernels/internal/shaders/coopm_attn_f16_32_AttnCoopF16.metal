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
    threadgroup array<half, 1280> Qs;
    threadgroup array<half, 640> Ks;
    threadgroup array<half, 640> Vs;
    threadgroup array<float, 768> Ss;
    threadgroup array<half, 768> Ps;
    threadgroup array<float, 512> Os;
    thread uint3 AttnCoopF16_gid = uint3(AttnCoopF16_gid_in);
    thread uint3 AttnCoopF16_tid = uint3(AttnCoopF16_tid_in);
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
    CoopMatrix_float_16x16_Acc s0;
    CoopMatrix_half_16x16_A qa;
    CoopMatrix_half_16x16_B kb0;
    CoopMatrix_half_16x16_A pa;
    CoopMatrix_half_16x16_B v0;
    CoopMatrix_half_16x16_B v1;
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
    uint v_298;
    bool v_299;
    uint v_300;
    float v_301;
    float v_302;
    uint cond;
    uint v_303;
    bool sc_8;
    bool v_304;
    uint v_305;
    bool v_306;
    bool sc_9;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_307;
    uint v_308;
    float v_309;
    float v_310;
    bool v_311;
    uint v_312;
    bool v_313;
    bool sc_10;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
    uint v_333;
    bool v_334;
    bool sc_11;
    bool v_335;
    bool sc_12;
    float cond_1;
    bool v_336;
    float cond_2;
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    uint n;
    bool v_344;
    bool v_345;
    uint v_346;
    CoopMatrix_float_16x16_Acc v_347;
    bool v_348;
    uint v_349;
    CoopMatrix_float_16x16_Acc v_350;
    uint e;
    bool v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    bool v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    float v_362;
    uint v_363;
    float v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    float cond_3;
    bool v_374;
    float cond_4;
    float cond_5;
    float v_375;
    float cond_6;
    bool v_376;
    float cond_7;
    float cond_8;
    float v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    bool v_386;
    uint v_387;
    uint FloatToHalf_ret_1;
    bool v_388;
    uint v_389;
    bool v_390;
    uint v_391;
    bool v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    bool v_404;
    bool sc_13;
    bool v_405;
    uint v_406;
    bool v_407;
    bool sc_14;
    uint v_408;
    uint q_2;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    bool v_416;
    bool sc_15;
    bool v_417;
    uint v_418;
    bool v_419;
    bool sc_16;
    uint v_420;
    uint q_3;
    uint v_421;
    uint v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    bool v_426;
    uint v_427;
    uint FloatToHalf_ret_2;
    bool v_428;
    uint v_429;
    bool v_430;
    uint v_431;
    bool v_432;
    uint v_433;
    uint v_434;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    bool v_444;
    bool sc_17;
    bool v_445;
    uint v_446;
    bool v_447;
    bool sc_18;
    uint v_448;
    uint q_4;
    uint v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    bool v_456;
    bool sc_19;
    bool v_457;
    uint v_458;
    bool v_459;
    bool sc_20;
    uint v_460;
    uint q_5;
    uint v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    uint v_465;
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
            v_45 = i < 1024u;
            if (!(v_45)) {
                break;
            }
            v_46 = i / 32u;
            v_47 = i % 32u;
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
            v_75 = v_46 * 40u;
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
                    v_113 = i_1 < 512u;
                    if (!(v_113)) {
                        break;
                    }
                    v_114 = i_1 / 32u;
                    v_115 = i_1 % 32u;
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
                    v_164 = v_114 * 40u;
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
                    v_170 = kk < 2u;
                    if (!(v_170)) {
                        break;
                    }
                    qa = coopZero_CoopMatrix_half_16x16_A();
                    v_171 = v_37 * 40u;
                    v_172 = kk * 16u;
                    v_173 = v_171 + v_172;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_174.t[i1 * 2 + j2], &(Qs[v_173]) + (i1 * 8) * 40u + j2 * 8, ulong(40u));
                        }
                    }
                    qa = v_174;
                    kb0 = coopZero_CoopMatrix_half_16x16_B();
                    for (uint i3 = 0; i3 < 2; i3++) {
                        for (uint j4 = 0; j4 < 2; j4++) {
                            simdgroup_load(v_175.t[i3 * 2 + j4], &(Ks[v_172]) + (j4 * 8) * 40u + i3 * 8, ulong(40u), ulong2(0, 0), true);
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
                        v_285 = v_282 * 40u;
                        for (uint i12 = 0; i12 < 2; i12++) {
                            for (uint j13 = 0; j13 < 2; j13++) {
                                simdgroup_load(v_286.t[i12 * 2 + j13], &(Vs[v_285]) + (i12 * 8) * 40u + j13 * 8, ulong(40u));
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
                                simdgroup_load(v_292.t[i17 * 2 + j18], &(Vs[v_291]) + (i17 * 8) * 40u + j18 * 8, ulong(40u));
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
                        v_297 = kk_1 + 1u;
                        kk_1 = v_297;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_298 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_298;
            }
            v_299 = pass == 0u;
            if (v_299) {
                v_300 = v_34 ^ 16u;
                v_301 = simd_shuffle(rowMax_1, ushort(v_300));
                v_302 = max(rowMax_1, v_301);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_303 = simd_shuffle(cond, ushort(v_300));
                if (bad_1) {
                    sc_8 = bad_1;
                } else {
                    v_304 = v_303 != 0u;
                    sc_8 = v_304;
                }
                v_305 = as_type<uint>(v_302);
                v_306 = v_305 == 4286578688u;
                if (v_306) {
                    sc_9 = v_306;
                } else {
                    sc_9 = sc_8;
                }
                if (sc_9) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_302;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_8;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_307 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_307;
        }
        v_308 = v_34 ^ 16u;
        v_309 = simd_shuffle(lsum, ushort(v_308));
        v_310 = lsum + v_309;
        v_311 = !bad;
        if (v_311) {
            v_312 = as_type<uint>(rowMax);
            v_313 = v_312 != 4286578688u;
            sc_10 = v_313;
        } else {
            sc_10 = v_311;
        }
        v_314 = ap.oo;
        v_315 = ap.obs;
        v_316 = v_19 * v_315;
        v_317 = v_314 + v_316;
        v_318 = ap.ohs;
        v_319 = v_16 * v_318;
        v_320 = v_317 + v_319;
        v_321 = ap.ors;
        v_322 = v_40 * v_321;
        v_323 = v_320 + v_322;
        v_324 = v_20 * v_18;
        v_325 = v_324 * v_15;
        v_326 = v_19 * v_15;
        v_327 = v_325 + v_326;
        v_328 = v_327 + v_16;
        v_329 = v_328 * v_9;
        v_330 = v_329 + v_40;
        v_331 = ap.hd;
        v_332 = v_331 + 2u;
        v_333 = v_330 * v_332;
        v_334 = v_23 > 1u;
        if (v_334) {
            sc_11 = v_41;
        } else {
            sc_11 = v_334;
        }
        if (sc_11) {
            v_335 = v_36 == 0u;
            sc_12 = v_335;
        } else {
            sc_12 = sc_11;
        }
        if (sc_12) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_336 = v_310 == 0.0f;
                if (v_336) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_337 = v_333 * 4u;
            v_338 = v_337 >> 2u;
            v_339 = as_type<uint>(cond_1);
            AS.data[v_338] = v_339;
            v_340 = v_333 + 1u;
            v_341 = v_340 * 4u;
            v_342 = v_341 >> 2u;
            v_343 = as_type<uint>(v_310);
            AS.data[v_342] = v_343;
        }
        n = 0u;
        while (true) {
            v_344 = n < 2u;
            if (!(v_344)) {
                break;
            }
            v_345 = n == 0u;
            if (v_345) {
                v_346 = v_33 * 256u;
                v_347 = o0;
                for (uint i22 = 0; i22 < 2; i22++) {
                    for (uint j23 = 0; j23 < 2; j23++) {
                        simdgroup_store(v_347.t[i22 * 2 + j23], &(Os[v_346]) + (i22 * 8) * 16u + j23 * 8, ulong(16u));
                    }
                }
            }
            v_348 = n == 1u;
            if (v_348) {
                v_349 = v_33 * 256u;
                v_350 = o1;
                for (uint i24 = 0; i24 < 2; i24++) {
                    for (uint j25 = 0; j25 < 2; j25++) {
                        simdgroup_store(v_350.t[i24 * 2 + j25], &(Os[v_349]) + (i24 * 8) * 16u + j25 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_41) {
                e = 0u;
                while (true) {
                    v_351 = e < 8u;
                    if (!(v_351)) {
                        break;
                    }
                    v_352 = n * 16u;
                    v_353 = v_36 * 8u;
                    v_354 = v_352 + v_353;
                    v_355 = v_354 + e;
                    v_356 = v_355 >= v_331;
                    if (v_356) {
                        break;
                    }
                    v_357 = v_33 * 256u;
                    v_358 = v_35 * 16u;
                    v_359 = v_357 + v_358;
                    v_360 = v_359 + v_353;
                    v_361 = v_360 + e;
                    v_362 = Os[v_361];
                    v_363 = v_361 + 1u;
                    v_364 = Os[v_363];
                    if (v_334) {
                        v_365 = v_333 + 2u;
                        v_366 = v_365 + v_355;
                        v_367 = v_366 * 4u;
                        v_368 = v_367 >> 2u;
                        v_369 = as_type<uint>(v_362);
                        AS.data[v_368] = v_369;
                        v_370 = v_366 + 1u;
                        v_371 = v_370 * 4u;
                        v_372 = v_371 >> 2u;
                        v_373 = as_type<uint>(v_364);
                        AS.data[v_372] = v_373;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_374 = v_310 == 0.0f;
                            if (v_374) {
                                if (v_32) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_375 = v_362 / v_310;
                                cond_5 = v_375;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_376 = v_310 == 0.0f;
                            if (v_376) {
                                if (v_32) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_377 = v_364 / v_310;
                                cond_8 = v_377;
                            }
                            cond_6 = cond_8;
                        }
                        v_378 = v_323 + v_355;
                        v_379 = v_378 >> 1u;
                        v_380 = v_379 * 4u;
                        v_381 = v_380 >> 2u;
                        while (true) {
                            while (true) {
                                v_382 = as_type<uint>(cond_3);
                                v_383 = v_382 >> 16u;
                                v_384 = v_383 & 32768u;
                                v_385 = v_382 & 2147483647u;
                                v_386 = v_385 > 2139095040u;
                                if (v_386) {
                                    v_387 = v_384 | 32256u;
                                    FloatToHalf_ret_1 = v_387;
                                    break;
                                }
                                v_388 = v_385 >= 1199566848u;
                                if (v_388) {
                                    v_389 = v_384 | 31744u;
                                    FloatToHalf_ret_1 = v_389;
                                    break;
                                }
                                v_390 = v_385 < 855638017u;
                                if (v_390) {
                                    FloatToHalf_ret_1 = v_384;
                                    break;
                                }
                                v_391 = v_385 >> 23u;
                                v_392 = v_391 < 113u;
                                if (v_392) {
                                    v_393 = v_385 & 8388607u;
                                    v_394 = v_393 | 8388608u;
                                    v_395 = 126u - v_391;
                                    v_396 = v_395 & 31u;
                                    v_397 = v_394 >> ((v_396 & 31u));
                                    v_398 = 1u << ((v_396 & 31u));
                                    v_399 = v_398 - 1u;
                                    v_400 = v_394 & v_399;
                                    v_401 = v_395 - 1u;
                                    v_402 = v_401 & 31u;
                                    v_403 = 1u << ((v_402 & 31u));
                                    v_404 = v_400 > v_403;
                                    if (v_404) {
                                        sc_13 = v_404;
                                    } else {
                                        v_405 = v_400 == v_403;
                                        if (v_405) {
                                            v_406 = v_397 & 1u;
                                            v_407 = v_406 != 0u;
                                            sc_14 = v_407;
                                        } else {
                                            sc_14 = v_405;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_408 = v_397 + 1u;
                                        q_2 = v_408;
                                    } else {
                                        q_2 = v_397;
                                    }
                                    v_409 = v_384 | q_2;
                                    FloatToHalf_ret_1 = v_409;
                                    break;
                                }
                                v_410 = v_385 & 8388607u;
                                v_411 = v_391 - 112u;
                                v_412 = v_411 << 10u;
                                v_413 = v_410 >> 13u;
                                v_414 = v_412 | v_413;
                                v_415 = v_410 & 8191u;
                                v_416 = v_415 > 4096u;
                                if (v_416) {
                                    sc_15 = v_416;
                                } else {
                                    v_417 = v_415 == 4096u;
                                    if (v_417) {
                                        v_418 = v_414 & 1u;
                                        v_419 = v_418 != 0u;
                                        sc_16 = v_419;
                                    } else {
                                        sc_16 = v_417;
                                    }
                                    sc_15 = sc_16;
                                }
                                if (sc_15) {
                                    v_420 = v_414 + 1u;
                                    q_3 = v_420;
                                } else {
                                    q_3 = v_414;
                                }
                                v_421 = v_384 | q_3;
                                FloatToHalf_ret_1 = v_421;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_422 = as_type<uint>(cond_6);
                                v_423 = v_422 >> 16u;
                                v_424 = v_423 & 32768u;
                                v_425 = v_422 & 2147483647u;
                                v_426 = v_425 > 2139095040u;
                                if (v_426) {
                                    v_427 = v_424 | 32256u;
                                    FloatToHalf_ret_2 = v_427;
                                    break;
                                }
                                v_428 = v_425 >= 1199566848u;
                                if (v_428) {
                                    v_429 = v_424 | 31744u;
                                    FloatToHalf_ret_2 = v_429;
                                    break;
                                }
                                v_430 = v_425 < 855638017u;
                                if (v_430) {
                                    FloatToHalf_ret_2 = v_424;
                                    break;
                                }
                                v_431 = v_425 >> 23u;
                                v_432 = v_431 < 113u;
                                if (v_432) {
                                    v_433 = v_425 & 8388607u;
                                    v_434 = v_433 | 8388608u;
                                    v_435 = 126u - v_431;
                                    v_436 = v_435 & 31u;
                                    v_437 = v_434 >> ((v_436 & 31u));
                                    v_438 = 1u << ((v_436 & 31u));
                                    v_439 = v_438 - 1u;
                                    v_440 = v_434 & v_439;
                                    v_441 = v_435 - 1u;
                                    v_442 = v_441 & 31u;
                                    v_443 = 1u << ((v_442 & 31u));
                                    v_444 = v_440 > v_443;
                                    if (v_444) {
                                        sc_17 = v_444;
                                    } else {
                                        v_445 = v_440 == v_443;
                                        if (v_445) {
                                            v_446 = v_437 & 1u;
                                            v_447 = v_446 != 0u;
                                            sc_18 = v_447;
                                        } else {
                                            sc_18 = v_445;
                                        }
                                        sc_17 = sc_18;
                                    }
                                    if (sc_17) {
                                        v_448 = v_437 + 1u;
                                        q_4 = v_448;
                                    } else {
                                        q_4 = v_437;
                                    }
                                    v_449 = v_424 | q_4;
                                    FloatToHalf_ret_2 = v_449;
                                    break;
                                }
                                v_450 = v_425 & 8388607u;
                                v_451 = v_431 - 112u;
                                v_452 = v_451 << 10u;
                                v_453 = v_450 >> 13u;
                                v_454 = v_452 | v_453;
                                v_455 = v_450 & 8191u;
                                v_456 = v_455 > 4096u;
                                if (v_456) {
                                    sc_19 = v_456;
                                } else {
                                    v_457 = v_455 == 4096u;
                                    if (v_457) {
                                        v_458 = v_454 & 1u;
                                        v_459 = v_458 != 0u;
                                        sc_20 = v_459;
                                    } else {
                                        sc_20 = v_457;
                                    }
                                    sc_19 = sc_20;
                                }
                                if (sc_19) {
                                    v_460 = v_454 + 1u;
                                    q_5 = v_460;
                                } else {
                                    q_5 = v_454;
                                }
                                v_461 = v_424 | q_5;
                                FloatToHalf_ret_2 = v_461;
                                break;
                            }
                            break;
                        }
                        v_462 = FloatToHalf_ret_2 << 16u;
                        v_463 = FloatToHalf_ret_1 | v_462;
                        AO.data[v_381] = v_463;
                    }
                    v_464 = e + 2u;
                    e = v_464;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_465 = n + 1u;
            n = v_465;
        }
        break;
    }
    return;
}

