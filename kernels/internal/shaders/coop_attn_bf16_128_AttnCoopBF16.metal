// OneShader: Metal Shading Language 3.1 or newer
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
struct CoopMatrix_bfloat_16x16_A {
    simdgroup_matrix<bfloat, 8, 8> t[4];
};
struct CoopMatrix_bfloat_16x16_B {
    simdgroup_matrix<bfloat, 8, 8> t[4];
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

kernel void AttnCoopBF16(
    constant AttnParams_mem& ap [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AQ [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AK [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AV [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& AM [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& AKL [[buffer(6)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(7)]],
    uint3 AttnCoopBF16_gid_in [[threadgroup_position_in_grid]],
    uint3 AttnCoopBF16_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<bfloat, 8704> Qs;
    threadgroup array<bfloat, 2176> Ks;
    threadgroup array<bfloat, 2176> Vs;
    threadgroup array<float, 1536> Ss;
    threadgroup array<bfloat, 1536> Ps;
    threadgroup array<float, 1024> Os;
    thread uint3 AttnCoopBF16_gid = uint3(AttnCoopBF16_gid_in);
    thread uint3 AttnCoopBF16_tid = uint3(AttnCoopBF16_tid_in);
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
    CoopMatrix_float_16x16_Acc o2;
    CoopMatrix_float_16x16_Acc o3;
    CoopMatrix_float_16x16_Acc o4;
    CoopMatrix_float_16x16_Acc o5;
    CoopMatrix_float_16x16_Acc o6;
    CoopMatrix_float_16x16_Acc o7;
    CoopMatrix_float_16x16_Acc s0;
    CoopMatrix_bfloat_16x16_A qa;
    CoopMatrix_bfloat_16x16_B kb0;
    CoopMatrix_bfloat_16x16_A pa;
    CoopMatrix_bfloat_16x16_B v0;
    CoopMatrix_bfloat_16x16_B v1;
    CoopMatrix_bfloat_16x16_B v2;
    CoopMatrix_bfloat_16x16_B v3;
    CoopMatrix_bfloat_16x16_B v4;
    CoopMatrix_bfloat_16x16_B v5;
    CoopMatrix_bfloat_16x16_B v6;
    CoopMatrix_bfloat_16x16_B v7;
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
    uint v_72;
    float v_73;
    bfloat v_74;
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
    uint v_161;
    float v_162;
    bfloat v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    float v_167;
    bfloat v_168;
    uint v_169;
    uint kk;
    bool v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    CoopMatrix_bfloat_16x16_A v_174;
    CoopMatrix_bfloat_16x16_B v_175;
    CoopMatrix_bfloat_16x16_A v_176;
    CoopMatrix_bfloat_16x16_B v_177;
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
    bool v_211;
    uint v_212;
    bool v_213;
    bool sc_4;
    uint v_214;
    uint v_215;
    uint v_216;
    uint FloatToBF16_ret;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    float v_223;
    bfloat v_224;
    uint v_225;
    uint v_226;
    float v_227;
    float lsum_3;
    uint v_228;
    bool v_229;
    uint kk_1;
    bool v_230;
    uint v_231;
    uint v_232;
    CoopMatrix_bfloat_16x16_A v_233;
    uint v_234;
    CoopMatrix_bfloat_16x16_B v_235;
    CoopMatrix_bfloat_16x16_A v_236;
    CoopMatrix_bfloat_16x16_B v_237;
    CoopMatrix_float_16x16_Acc v_238;
    CoopMatrix_float_16x16_Acc v_239;
    uint v_240;
    CoopMatrix_bfloat_16x16_B v_241;
    CoopMatrix_bfloat_16x16_A v_242;
    CoopMatrix_bfloat_16x16_B v_243;
    CoopMatrix_float_16x16_Acc v_244;
    CoopMatrix_float_16x16_Acc v_245;
    uint v_246;
    CoopMatrix_bfloat_16x16_B v_247;
    CoopMatrix_bfloat_16x16_A v_248;
    CoopMatrix_bfloat_16x16_B v_249;
    CoopMatrix_float_16x16_Acc v_250;
    CoopMatrix_float_16x16_Acc v_251;
    uint v_252;
    CoopMatrix_bfloat_16x16_B v_253;
    CoopMatrix_bfloat_16x16_A v_254;
    CoopMatrix_bfloat_16x16_B v_255;
    CoopMatrix_float_16x16_Acc v_256;
    CoopMatrix_float_16x16_Acc v_257;
    uint v_258;
    CoopMatrix_bfloat_16x16_B v_259;
    CoopMatrix_bfloat_16x16_A v_260;
    CoopMatrix_bfloat_16x16_B v_261;
    CoopMatrix_float_16x16_Acc v_262;
    CoopMatrix_float_16x16_Acc v_263;
    uint v_264;
    CoopMatrix_bfloat_16x16_B v_265;
    CoopMatrix_bfloat_16x16_A v_266;
    CoopMatrix_bfloat_16x16_B v_267;
    CoopMatrix_float_16x16_Acc v_268;
    CoopMatrix_float_16x16_Acc v_269;
    uint v_270;
    CoopMatrix_bfloat_16x16_B v_271;
    CoopMatrix_bfloat_16x16_A v_272;
    CoopMatrix_bfloat_16x16_B v_273;
    CoopMatrix_float_16x16_Acc v_274;
    CoopMatrix_float_16x16_Acc v_275;
    uint v_276;
    CoopMatrix_bfloat_16x16_B v_277;
    CoopMatrix_bfloat_16x16_A v_278;
    CoopMatrix_bfloat_16x16_B v_279;
    CoopMatrix_float_16x16_Acc v_280;
    CoopMatrix_float_16x16_Acc v_281;
    uint v_282;
    uint v_283;
    bool v_284;
    uint v_285;
    float v_286;
    float v_287;
    uint cond;
    uint v_288;
    bool sc_5;
    bool v_289;
    uint v_290;
    bool v_291;
    bool sc_6;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_292;
    uint v_293;
    float v_294;
    float v_295;
    bool v_296;
    uint v_297;
    bool v_298;
    bool sc_7;
    uint v_299;
    uint v_300;
    uint v_301;
    uint v_302;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    bool v_319;
    bool sc_8;
    bool v_320;
    bool sc_9;
    float cond_1;
    bool v_321;
    float cond_2;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint n;
    bool v_329;
    bool v_330;
    uint v_331;
    CoopMatrix_float_16x16_Acc v_332;
    bool v_333;
    uint v_334;
    CoopMatrix_float_16x16_Acc v_335;
    bool v_336;
    uint v_337;
    CoopMatrix_float_16x16_Acc v_338;
    bool v_339;
    uint v_340;
    CoopMatrix_float_16x16_Acc v_341;
    bool v_342;
    uint v_343;
    CoopMatrix_float_16x16_Acc v_344;
    bool v_345;
    uint v_346;
    CoopMatrix_float_16x16_Acc v_347;
    bool v_348;
    uint v_349;
    CoopMatrix_float_16x16_Acc v_350;
    bool v_351;
    uint v_352;
    CoopMatrix_float_16x16_Acc v_353;
    uint e;
    bool v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    bool v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    float v_365;
    uint v_366;
    float v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    float cond_3;
    bool v_377;
    float cond_4;
    float cond_5;
    float v_378;
    float cond_6;
    bool v_379;
    float cond_7;
    float cond_8;
    float v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    bool v_387;
    uint v_388;
    bool v_389;
    bool sc_10;
    uint v_390;
    uint v_391;
    uint v_392;
    uint FloatToBF16_ret_1;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    bool v_400;
    uint v_401;
    bool v_402;
    bool sc_11;
    uint v_403;
    uint v_404;
    uint v_405;
    uint FloatToBF16_ret_2;
    uint v_406;
    uint v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = AttnCoopBF16_gid;
    v_2 = AttnCoopBF16_tid;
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
            v_72 = bits << 16u;
            v_73 = as_type<float>(v_72);
            v_74 = bfloat(v_73);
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
                    v_161 = kbits << 16u;
                    v_162 = as_type<float>(v_161);
                    v_163 = bfloat(v_162);
                    v_164 = v_114 * 136u;
                    v_165 = v_164 + v_115;
                    Ks[v_165] = v_163;
                    v_166 = vbits_1 << 16u;
                    v_167 = as_type<float>(v_166);
                    v_168 = bfloat(v_167);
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
                    qa = coopZero_CoopMatrix_bfloat_16x16_A();
                    v_171 = v_37 * 136u;
                    v_172 = kk * 16u;
                    v_173 = v_171 + v_172;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_174.t[i1 * 2 + j2], &(Qs[v_173]) + (i1 * 8) * 136u + j2 * 8, ulong(136u));
                        }
                    }
                    qa = v_174;
                    kb0 = coopZero_CoopMatrix_bfloat_16x16_B();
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
                                v_210 = v_209 & 2139095040u;
                                v_211 = v_210 == 2139095040u;
                                if (v_211) {
                                    v_212 = v_209 & 8388607u;
                                    v_213 = v_212 != 0u;
                                    sc_4 = v_213;
                                } else {
                                    sc_4 = v_211;
                                }
                                if (sc_4) {
                                    v_214 = v_209 >> 16u;
                                    v_215 = v_214 | 64u;
                                    v_216 = v_215 & 65535u;
                                    FloatToBF16_ret = v_216;
                                    break;
                                }
                                v_217 = v_209 + 32767u;
                                v_218 = v_209 >> 16u;
                                v_219 = v_218 & 1u;
                                v_220 = v_217 + v_219;
                                v_221 = v_220 >> 16u;
                                FloatToBF16_ret = v_221;
                                break;
                            }
                            break;
                        }
                        v_222 = FloatToBF16_ret << 16u;
                        v_223 = as_type<float>(v_222);
                        v_224 = bfloat(v_223);
                        v_225 = v_38 * 24u;
                        v_226 = v_225 + j;
                        Ps[v_226] = v_224;
                        while (true) {
                            break;
                        }
                        v_227 = lsum_2 + v_223;
                        lsum_3 = v_227;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_228 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_228;
                }
                v_229 = pass == 1u;
                if (v_229) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    kk_1 = 0u;
                    while (true) {
                        v_230 = kk_1 < 1u;
                        if (!(v_230)) {
                            break;
                        }
                        pa = coopZero_CoopMatrix_bfloat_16x16_A();
                        v_231 = kk_1 * 16u;
                        v_232 = v_181 + v_231;
                        for (uint i10 = 0; i10 < 2; i10++) {
                            for (uint j11 = 0; j11 < 2; j11++) {
                                simdgroup_load(v_233.t[i10 * 2 + j11], &(Ps[v_232]) + (i10 * 8) * 24u + j11 * 8, ulong(24u));
                            }
                        }
                        pa = v_233;
                        v0 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_234 = v_231 * 136u;
                        for (uint i12 = 0; i12 < 2; i12++) {
                            for (uint j13 = 0; j13 < 2; j13++) {
                                simdgroup_load(v_235.t[i12 * 2 + j13], &(Vs[v_234]) + (i12 * 8) * 136u + j13 * 8, ulong(136u));
                            }
                        }
                        v0 = v_235;
                        v_236 = pa;
                        v_237 = v0;
                        v_238 = o0;
                        for (uint i14 = 0; i14 < 2; i14++) {
                            for (uint j15 = 0; j15 < 2; j15++) {
                                auto acc = v_238.t[i14 * 2 + j15];
                                for (uint k16 = 0; k16 < 2; k16++) simdgroup_multiply_accumulate(acc, v_236.t[i14 * 2 + k16], v_237.t[k16 * 2 + j15], acc);
                                v_239.t[i14 * 2 + j15] = acc;
                            }
                        }
                        o0 = v_239;
                        v1 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_240 = v_234 + 16u;
                        for (uint i17 = 0; i17 < 2; i17++) {
                            for (uint j18 = 0; j18 < 2; j18++) {
                                simdgroup_load(v_241.t[i17 * 2 + j18], &(Vs[v_240]) + (i17 * 8) * 136u + j18 * 8, ulong(136u));
                            }
                        }
                        v1 = v_241;
                        v_242 = pa;
                        v_243 = v1;
                        v_244 = o1;
                        for (uint i19 = 0; i19 < 2; i19++) {
                            for (uint j20 = 0; j20 < 2; j20++) {
                                auto acc = v_244.t[i19 * 2 + j20];
                                for (uint k21 = 0; k21 < 2; k21++) simdgroup_multiply_accumulate(acc, v_242.t[i19 * 2 + k21], v_243.t[k21 * 2 + j20], acc);
                                v_245.t[i19 * 2 + j20] = acc;
                            }
                        }
                        o1 = v_245;
                        v2 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_246 = v_234 + 32u;
                        for (uint i22 = 0; i22 < 2; i22++) {
                            for (uint j23 = 0; j23 < 2; j23++) {
                                simdgroup_load(v_247.t[i22 * 2 + j23], &(Vs[v_246]) + (i22 * 8) * 136u + j23 * 8, ulong(136u));
                            }
                        }
                        v2 = v_247;
                        v_248 = pa;
                        v_249 = v2;
                        v_250 = o2;
                        for (uint i24 = 0; i24 < 2; i24++) {
                            for (uint j25 = 0; j25 < 2; j25++) {
                                auto acc = v_250.t[i24 * 2 + j25];
                                for (uint k26 = 0; k26 < 2; k26++) simdgroup_multiply_accumulate(acc, v_248.t[i24 * 2 + k26], v_249.t[k26 * 2 + j25], acc);
                                v_251.t[i24 * 2 + j25] = acc;
                            }
                        }
                        o2 = v_251;
                        v3 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_252 = v_234 + 48u;
                        for (uint i27 = 0; i27 < 2; i27++) {
                            for (uint j28 = 0; j28 < 2; j28++) {
                                simdgroup_load(v_253.t[i27 * 2 + j28], &(Vs[v_252]) + (i27 * 8) * 136u + j28 * 8, ulong(136u));
                            }
                        }
                        v3 = v_253;
                        v_254 = pa;
                        v_255 = v3;
                        v_256 = o3;
                        for (uint i29 = 0; i29 < 2; i29++) {
                            for (uint j30 = 0; j30 < 2; j30++) {
                                auto acc = v_256.t[i29 * 2 + j30];
                                for (uint k31 = 0; k31 < 2; k31++) simdgroup_multiply_accumulate(acc, v_254.t[i29 * 2 + k31], v_255.t[k31 * 2 + j30], acc);
                                v_257.t[i29 * 2 + j30] = acc;
                            }
                        }
                        o3 = v_257;
                        v4 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_258 = v_234 + 64u;
                        for (uint i32 = 0; i32 < 2; i32++) {
                            for (uint j33 = 0; j33 < 2; j33++) {
                                simdgroup_load(v_259.t[i32 * 2 + j33], &(Vs[v_258]) + (i32 * 8) * 136u + j33 * 8, ulong(136u));
                            }
                        }
                        v4 = v_259;
                        v_260 = pa;
                        v_261 = v4;
                        v_262 = o4;
                        for (uint i34 = 0; i34 < 2; i34++) {
                            for (uint j35 = 0; j35 < 2; j35++) {
                                auto acc = v_262.t[i34 * 2 + j35];
                                for (uint k36 = 0; k36 < 2; k36++) simdgroup_multiply_accumulate(acc, v_260.t[i34 * 2 + k36], v_261.t[k36 * 2 + j35], acc);
                                v_263.t[i34 * 2 + j35] = acc;
                            }
                        }
                        o4 = v_263;
                        v5 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_264 = v_234 + 80u;
                        for (uint i37 = 0; i37 < 2; i37++) {
                            for (uint j38 = 0; j38 < 2; j38++) {
                                simdgroup_load(v_265.t[i37 * 2 + j38], &(Vs[v_264]) + (i37 * 8) * 136u + j38 * 8, ulong(136u));
                            }
                        }
                        v5 = v_265;
                        v_266 = pa;
                        v_267 = v5;
                        v_268 = o5;
                        for (uint i39 = 0; i39 < 2; i39++) {
                            for (uint j40 = 0; j40 < 2; j40++) {
                                auto acc = v_268.t[i39 * 2 + j40];
                                for (uint k41 = 0; k41 < 2; k41++) simdgroup_multiply_accumulate(acc, v_266.t[i39 * 2 + k41], v_267.t[k41 * 2 + j40], acc);
                                v_269.t[i39 * 2 + j40] = acc;
                            }
                        }
                        o5 = v_269;
                        v6 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_270 = v_234 + 96u;
                        for (uint i42 = 0; i42 < 2; i42++) {
                            for (uint j43 = 0; j43 < 2; j43++) {
                                simdgroup_load(v_271.t[i42 * 2 + j43], &(Vs[v_270]) + (i42 * 8) * 136u + j43 * 8, ulong(136u));
                            }
                        }
                        v6 = v_271;
                        v_272 = pa;
                        v_273 = v6;
                        v_274 = o6;
                        for (uint i44 = 0; i44 < 2; i44++) {
                            for (uint j45 = 0; j45 < 2; j45++) {
                                auto acc = v_274.t[i44 * 2 + j45];
                                for (uint k46 = 0; k46 < 2; k46++) simdgroup_multiply_accumulate(acc, v_272.t[i44 * 2 + k46], v_273.t[k46 * 2 + j45], acc);
                                v_275.t[i44 * 2 + j45] = acc;
                            }
                        }
                        o6 = v_275;
                        v7 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_276 = v_234 + 112u;
                        for (uint i47 = 0; i47 < 2; i47++) {
                            for (uint j48 = 0; j48 < 2; j48++) {
                                simdgroup_load(v_277.t[i47 * 2 + j48], &(Vs[v_276]) + (i47 * 8) * 136u + j48 * 8, ulong(136u));
                            }
                        }
                        v7 = v_277;
                        v_278 = pa;
                        v_279 = v7;
                        v_280 = o7;
                        for (uint i49 = 0; i49 < 2; i49++) {
                            for (uint j50 = 0; j50 < 2; j50++) {
                                auto acc = v_280.t[i49 * 2 + j50];
                                for (uint k51 = 0; k51 < 2; k51++) simdgroup_multiply_accumulate(acc, v_278.t[i49 * 2 + k51], v_279.t[k51 * 2 + j50], acc);
                                v_281.t[i49 * 2 + j50] = acc;
                            }
                        }
                        o7 = v_281;
                        v_282 = kk_1 + 1u;
                        kk_1 = v_282;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_283 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_283;
            }
            v_284 = pass == 0u;
            if (v_284) {
                v_285 = v_34 ^ 16u;
                v_286 = simd_shuffle(rowMax_1, ushort(v_285));
                v_287 = max(rowMax_1, v_286);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_288 = simd_shuffle(cond, ushort(v_285));
                if (bad_1) {
                    sc_5 = bad_1;
                } else {
                    v_289 = v_288 != 0u;
                    sc_5 = v_289;
                }
                v_290 = as_type<uint>(v_287);
                v_291 = v_290 == 4286578688u;
                if (v_291) {
                    sc_6 = v_291;
                } else {
                    sc_6 = sc_5;
                }
                if (sc_6) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_287;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_5;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_292 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_292;
        }
        v_293 = v_34 ^ 16u;
        v_294 = simd_shuffle(lsum, ushort(v_293));
        v_295 = lsum + v_294;
        v_296 = !bad;
        if (v_296) {
            v_297 = as_type<uint>(rowMax);
            v_298 = v_297 != 4286578688u;
            sc_7 = v_298;
        } else {
            sc_7 = v_296;
        }
        v_299 = ap.oo;
        v_300 = ap.obs;
        v_301 = v_19 * v_300;
        v_302 = v_299 + v_301;
        v_303 = ap.ohs;
        v_304 = v_16 * v_303;
        v_305 = v_302 + v_304;
        v_306 = ap.ors;
        v_307 = v_40 * v_306;
        v_308 = v_305 + v_307;
        v_309 = v_20 * v_18;
        v_310 = v_309 * v_15;
        v_311 = v_19 * v_15;
        v_312 = v_310 + v_311;
        v_313 = v_312 + v_16;
        v_314 = v_313 * v_9;
        v_315 = v_314 + v_40;
        v_316 = ap.hd;
        v_317 = v_316 + 2u;
        v_318 = v_315 * v_317;
        v_319 = v_23 > 1u;
        if (v_319) {
            sc_8 = v_41;
        } else {
            sc_8 = v_319;
        }
        if (sc_8) {
            v_320 = v_36 == 0u;
            sc_9 = v_320;
        } else {
            sc_9 = sc_8;
        }
        if (sc_9) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_321 = v_295 == 0.0f;
                if (v_321) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_322 = v_318 * 4u;
            v_323 = v_322 >> 2u;
            v_324 = as_type<uint>(cond_1);
            AS.data[v_323] = v_324;
            v_325 = v_318 + 1u;
            v_326 = v_325 * 4u;
            v_327 = v_326 >> 2u;
            v_328 = as_type<uint>(v_295);
            AS.data[v_327] = v_328;
        }
        n = 0u;
        while (true) {
            v_329 = n < 8u;
            if (!(v_329)) {
                break;
            }
            v_330 = n == 0u;
            if (v_330) {
                v_331 = v_33 * 256u;
                v_332 = o0;
                for (uint i52 = 0; i52 < 2; i52++) {
                    for (uint j53 = 0; j53 < 2; j53++) {
                        simdgroup_store(v_332.t[i52 * 2 + j53], &(Os[v_331]) + (i52 * 8) * 16u + j53 * 8, ulong(16u));
                    }
                }
            }
            v_333 = n == 1u;
            if (v_333) {
                v_334 = v_33 * 256u;
                v_335 = o1;
                for (uint i54 = 0; i54 < 2; i54++) {
                    for (uint j55 = 0; j55 < 2; j55++) {
                        simdgroup_store(v_335.t[i54 * 2 + j55], &(Os[v_334]) + (i54 * 8) * 16u + j55 * 8, ulong(16u));
                    }
                }
            }
            v_336 = n == 2u;
            if (v_336) {
                v_337 = v_33 * 256u;
                v_338 = o2;
                for (uint i56 = 0; i56 < 2; i56++) {
                    for (uint j57 = 0; j57 < 2; j57++) {
                        simdgroup_store(v_338.t[i56 * 2 + j57], &(Os[v_337]) + (i56 * 8) * 16u + j57 * 8, ulong(16u));
                    }
                }
            }
            v_339 = n == 3u;
            if (v_339) {
                v_340 = v_33 * 256u;
                v_341 = o3;
                for (uint i58 = 0; i58 < 2; i58++) {
                    for (uint j59 = 0; j59 < 2; j59++) {
                        simdgroup_store(v_341.t[i58 * 2 + j59], &(Os[v_340]) + (i58 * 8) * 16u + j59 * 8, ulong(16u));
                    }
                }
            }
            v_342 = n == 4u;
            if (v_342) {
                v_343 = v_33 * 256u;
                v_344 = o4;
                for (uint i60 = 0; i60 < 2; i60++) {
                    for (uint j61 = 0; j61 < 2; j61++) {
                        simdgroup_store(v_344.t[i60 * 2 + j61], &(Os[v_343]) + (i60 * 8) * 16u + j61 * 8, ulong(16u));
                    }
                }
            }
            v_345 = n == 5u;
            if (v_345) {
                v_346 = v_33 * 256u;
                v_347 = o5;
                for (uint i62 = 0; i62 < 2; i62++) {
                    for (uint j63 = 0; j63 < 2; j63++) {
                        simdgroup_store(v_347.t[i62 * 2 + j63], &(Os[v_346]) + (i62 * 8) * 16u + j63 * 8, ulong(16u));
                    }
                }
            }
            v_348 = n == 6u;
            if (v_348) {
                v_349 = v_33 * 256u;
                v_350 = o6;
                for (uint i64 = 0; i64 < 2; i64++) {
                    for (uint j65 = 0; j65 < 2; j65++) {
                        simdgroup_store(v_350.t[i64 * 2 + j65], &(Os[v_349]) + (i64 * 8) * 16u + j65 * 8, ulong(16u));
                    }
                }
            }
            v_351 = n == 7u;
            if (v_351) {
                v_352 = v_33 * 256u;
                v_353 = o7;
                for (uint i66 = 0; i66 < 2; i66++) {
                    for (uint j67 = 0; j67 < 2; j67++) {
                        simdgroup_store(v_353.t[i66 * 2 + j67], &(Os[v_352]) + (i66 * 8) * 16u + j67 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_41) {
                e = 0u;
                while (true) {
                    v_354 = e < 8u;
                    if (!(v_354)) {
                        break;
                    }
                    v_355 = n * 16u;
                    v_356 = v_36 * 8u;
                    v_357 = v_355 + v_356;
                    v_358 = v_357 + e;
                    v_359 = v_358 >= v_316;
                    if (v_359) {
                        break;
                    }
                    v_360 = v_33 * 256u;
                    v_361 = v_35 * 16u;
                    v_362 = v_360 + v_361;
                    v_363 = v_362 + v_356;
                    v_364 = v_363 + e;
                    v_365 = Os[v_364];
                    v_366 = v_364 + 1u;
                    v_367 = Os[v_366];
                    if (v_319) {
                        v_368 = v_318 + 2u;
                        v_369 = v_368 + v_358;
                        v_370 = v_369 * 4u;
                        v_371 = v_370 >> 2u;
                        v_372 = as_type<uint>(v_365);
                        AS.data[v_371] = v_372;
                        v_373 = v_369 + 1u;
                        v_374 = v_373 * 4u;
                        v_375 = v_374 >> 2u;
                        v_376 = as_type<uint>(v_367);
                        AS.data[v_375] = v_376;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_377 = v_295 == 0.0f;
                            if (v_377) {
                                if (v_32) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_378 = v_365 / v_295;
                                cond_5 = v_378;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_379 = v_295 == 0.0f;
                            if (v_379) {
                                if (v_32) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_380 = v_367 / v_295;
                                cond_8 = v_380;
                            }
                            cond_6 = cond_8;
                        }
                        v_381 = v_308 + v_358;
                        v_382 = v_381 >> 1u;
                        v_383 = v_382 * 4u;
                        v_384 = v_383 >> 2u;
                        while (true) {
                            while (true) {
                                v_385 = as_type<uint>(cond_3);
                                v_386 = v_385 & 2139095040u;
                                v_387 = v_386 == 2139095040u;
                                if (v_387) {
                                    v_388 = v_385 & 8388607u;
                                    v_389 = v_388 != 0u;
                                    sc_10 = v_389;
                                } else {
                                    sc_10 = v_387;
                                }
                                if (sc_10) {
                                    v_390 = v_385 >> 16u;
                                    v_391 = v_390 | 64u;
                                    v_392 = v_391 & 65535u;
                                    FloatToBF16_ret_1 = v_392;
                                    break;
                                }
                                v_393 = v_385 + 32767u;
                                v_394 = v_385 >> 16u;
                                v_395 = v_394 & 1u;
                                v_396 = v_393 + v_395;
                                v_397 = v_396 >> 16u;
                                FloatToBF16_ret_1 = v_397;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_398 = as_type<uint>(cond_6);
                                v_399 = v_398 & 2139095040u;
                                v_400 = v_399 == 2139095040u;
                                if (v_400) {
                                    v_401 = v_398 & 8388607u;
                                    v_402 = v_401 != 0u;
                                    sc_11 = v_402;
                                } else {
                                    sc_11 = v_400;
                                }
                                if (sc_11) {
                                    v_403 = v_398 >> 16u;
                                    v_404 = v_403 | 64u;
                                    v_405 = v_404 & 65535u;
                                    FloatToBF16_ret_2 = v_405;
                                    break;
                                }
                                v_406 = v_398 + 32767u;
                                v_407 = v_398 >> 16u;
                                v_408 = v_407 & 1u;
                                v_409 = v_406 + v_408;
                                v_410 = v_409 >> 16u;
                                FloatToBF16_ret_2 = v_410;
                                break;
                            }
                            break;
                        }
                        v_411 = FloatToBF16_ret_2 << 16u;
                        v_412 = FloatToBF16_ret_1 | v_411;
                        AO.data[v_384] = v_412;
                    }
                    v_413 = e + 2u;
                    e = v_413;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_414 = n + 1u;
            n = v_414;
        }
        break;
    }
    return;
}

