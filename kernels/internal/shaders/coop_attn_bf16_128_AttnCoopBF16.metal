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
    uint v_71;
    float v_72;
    bfloat v_73;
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
    uint v_160;
    float v_161;
    bfloat v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    float v_166;
    bfloat v_167;
    uint v_168;
    uint kk;
    bool v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    CoopMatrix_bfloat_16x16_A v_173;
    CoopMatrix_bfloat_16x16_B v_174;
    CoopMatrix_bfloat_16x16_A v_175;
    CoopMatrix_bfloat_16x16_B v_176;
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
    bool v_210;
    uint v_211;
    bool v_212;
    bool sc_4;
    uint v_213;
    uint v_214;
    uint v_215;
    uint FloatToBF16_ret;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    float v_222;
    bfloat v_223;
    uint v_224;
    uint v_225;
    float v_226;
    float lsum_3;
    uint v_227;
    bool v_228;
    uint kk_1;
    bool v_229;
    uint v_230;
    uint v_231;
    CoopMatrix_bfloat_16x16_A v_232;
    uint v_233;
    CoopMatrix_bfloat_16x16_B v_234;
    CoopMatrix_bfloat_16x16_A v_235;
    CoopMatrix_bfloat_16x16_B v_236;
    CoopMatrix_float_16x16_Acc v_237;
    CoopMatrix_float_16x16_Acc v_238;
    uint v_239;
    CoopMatrix_bfloat_16x16_B v_240;
    CoopMatrix_bfloat_16x16_A v_241;
    CoopMatrix_bfloat_16x16_B v_242;
    CoopMatrix_float_16x16_Acc v_243;
    CoopMatrix_float_16x16_Acc v_244;
    uint v_245;
    CoopMatrix_bfloat_16x16_B v_246;
    CoopMatrix_bfloat_16x16_A v_247;
    CoopMatrix_bfloat_16x16_B v_248;
    CoopMatrix_float_16x16_Acc v_249;
    CoopMatrix_float_16x16_Acc v_250;
    uint v_251;
    CoopMatrix_bfloat_16x16_B v_252;
    CoopMatrix_bfloat_16x16_A v_253;
    CoopMatrix_bfloat_16x16_B v_254;
    CoopMatrix_float_16x16_Acc v_255;
    CoopMatrix_float_16x16_Acc v_256;
    uint v_257;
    CoopMatrix_bfloat_16x16_B v_258;
    CoopMatrix_bfloat_16x16_A v_259;
    CoopMatrix_bfloat_16x16_B v_260;
    CoopMatrix_float_16x16_Acc v_261;
    CoopMatrix_float_16x16_Acc v_262;
    uint v_263;
    CoopMatrix_bfloat_16x16_B v_264;
    CoopMatrix_bfloat_16x16_A v_265;
    CoopMatrix_bfloat_16x16_B v_266;
    CoopMatrix_float_16x16_Acc v_267;
    CoopMatrix_float_16x16_Acc v_268;
    uint v_269;
    CoopMatrix_bfloat_16x16_B v_270;
    CoopMatrix_bfloat_16x16_A v_271;
    CoopMatrix_bfloat_16x16_B v_272;
    CoopMatrix_float_16x16_Acc v_273;
    CoopMatrix_float_16x16_Acc v_274;
    uint v_275;
    CoopMatrix_bfloat_16x16_B v_276;
    CoopMatrix_bfloat_16x16_A v_277;
    CoopMatrix_bfloat_16x16_B v_278;
    CoopMatrix_float_16x16_Acc v_279;
    CoopMatrix_float_16x16_Acc v_280;
    uint v_281;
    uint v_282;
    bool v_283;
    uint v_284;
    float v_285;
    float v_286;
    uint cond;
    uint v_287;
    bool sc_5;
    bool v_288;
    uint v_289;
    bool v_290;
    bool sc_6;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_291;
    uint v_292;
    float v_293;
    float v_294;
    bool v_295;
    uint v_296;
    bool v_297;
    bool sc_7;
    uint v_298;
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
    bool v_318;
    bool sc_8;
    bool v_319;
    bool sc_9;
    float cond_1;
    bool v_320;
    float cond_2;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint n;
    bool v_328;
    bool v_329;
    uint v_330;
    CoopMatrix_float_16x16_Acc v_331;
    bool v_332;
    uint v_333;
    CoopMatrix_float_16x16_Acc v_334;
    bool v_335;
    uint v_336;
    CoopMatrix_float_16x16_Acc v_337;
    bool v_338;
    uint v_339;
    CoopMatrix_float_16x16_Acc v_340;
    bool v_341;
    uint v_342;
    CoopMatrix_float_16x16_Acc v_343;
    bool v_344;
    uint v_345;
    CoopMatrix_float_16x16_Acc v_346;
    bool v_347;
    uint v_348;
    CoopMatrix_float_16x16_Acc v_349;
    bool v_350;
    uint v_351;
    CoopMatrix_float_16x16_Acc v_352;
    uint e;
    bool v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    bool v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    float v_364;
    uint v_365;
    float v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    float cond_3;
    bool v_376;
    float cond_4;
    float cond_5;
    float v_377;
    float cond_6;
    bool v_378;
    float cond_7;
    float cond_8;
    float v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    bool v_386;
    uint v_387;
    bool v_388;
    bool sc_10;
    uint v_389;
    uint v_390;
    uint v_391;
    uint FloatToBF16_ret_1;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    bool v_399;
    uint v_400;
    bool v_401;
    bool sc_11;
    uint v_402;
    uint v_403;
    uint v_404;
    uint FloatToBF16_ret_2;
    uint v_405;
    uint v_406;
    uint v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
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
            v_71 = bits << 16u;
            v_72 = as_type<float>(v_71);
            v_73 = bfloat(v_72);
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
                    v_160 = kbits << 16u;
                    v_161 = as_type<float>(v_160);
                    v_162 = bfloat(v_161);
                    v_163 = v_113 * 136u;
                    v_164 = v_163 + v_114;
                    Ks[v_164] = v_162;
                    v_165 = vbits_1 << 16u;
                    v_166 = as_type<float>(v_165);
                    v_167 = bfloat(v_166);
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
                    qa = coopZero_CoopMatrix_bfloat_16x16_A();
                    v_170 = v_36 * 136u;
                    v_171 = kk * 16u;
                    v_172 = v_170 + v_171;
                    for (uint i1 = 0; i1 < 2; i1++) {
                        for (uint j2 = 0; j2 < 2; j2++) {
                            simdgroup_load(v_173.t[i1 * 2 + j2], &(Qs[v_172]) + (i1 * 8) * 136u + j2 * 8, ulong(136u));
                        }
                    }
                    qa = v_173;
                    kb0 = coopZero_CoopMatrix_bfloat_16x16_B();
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
                                v_209 = v_208 & 2139095040u;
                                v_210 = v_209 == 2139095040u;
                                if (v_210) {
                                    v_211 = v_208 & 8388607u;
                                    v_212 = v_211 != 0u;
                                    sc_4 = v_212;
                                } else {
                                    sc_4 = v_210;
                                }
                                if (sc_4) {
                                    v_213 = v_208 >> 16u;
                                    v_214 = v_213 | 64u;
                                    v_215 = v_214 & 65535u;
                                    FloatToBF16_ret = v_215;
                                    break;
                                }
                                v_216 = v_208 + 32767u;
                                v_217 = v_208 >> 16u;
                                v_218 = v_217 & 1u;
                                v_219 = v_216 + v_218;
                                v_220 = v_219 >> 16u;
                                FloatToBF16_ret = v_220;
                                break;
                            }
                            break;
                        }
                        v_221 = FloatToBF16_ret << 16u;
                        v_222 = as_type<float>(v_221);
                        v_223 = bfloat(v_222);
                        v_224 = v_37 * 24u;
                        v_225 = v_224 + j;
                        Ps[v_225] = v_223;
                        while (true) {
                            break;
                        }
                        v_226 = lsum_2 + v_222;
                        lsum_3 = v_226;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_227 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_227;
                }
                v_228 = pass == 1u;
                if (v_228) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    kk_1 = 0u;
                    while (true) {
                        v_229 = kk_1 < 1u;
                        if (!(v_229)) {
                            break;
                        }
                        pa = coopZero_CoopMatrix_bfloat_16x16_A();
                        v_230 = kk_1 * 16u;
                        v_231 = v_180 + v_230;
                        for (uint i10 = 0; i10 < 2; i10++) {
                            for (uint j11 = 0; j11 < 2; j11++) {
                                simdgroup_load(v_232.t[i10 * 2 + j11], &(Ps[v_231]) + (i10 * 8) * 24u + j11 * 8, ulong(24u));
                            }
                        }
                        pa = v_232;
                        v0 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_233 = v_230 * 136u;
                        for (uint i12 = 0; i12 < 2; i12++) {
                            for (uint j13 = 0; j13 < 2; j13++) {
                                simdgroup_load(v_234.t[i12 * 2 + j13], &(Vs[v_233]) + (i12 * 8) * 136u + j13 * 8, ulong(136u));
                            }
                        }
                        v0 = v_234;
                        v_235 = pa;
                        v_236 = v0;
                        v_237 = o0;
                        for (uint i14 = 0; i14 < 2; i14++) {
                            for (uint j15 = 0; j15 < 2; j15++) {
                                auto acc = v_237.t[i14 * 2 + j15];
                                for (uint k16 = 0; k16 < 2; k16++) simdgroup_multiply_accumulate(acc, v_235.t[i14 * 2 + k16], v_236.t[k16 * 2 + j15], acc);
                                v_238.t[i14 * 2 + j15] = acc;
                            }
                        }
                        o0 = v_238;
                        v1 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_239 = v_233 + 16u;
                        for (uint i17 = 0; i17 < 2; i17++) {
                            for (uint j18 = 0; j18 < 2; j18++) {
                                simdgroup_load(v_240.t[i17 * 2 + j18], &(Vs[v_239]) + (i17 * 8) * 136u + j18 * 8, ulong(136u));
                            }
                        }
                        v1 = v_240;
                        v_241 = pa;
                        v_242 = v1;
                        v_243 = o1;
                        for (uint i19 = 0; i19 < 2; i19++) {
                            for (uint j20 = 0; j20 < 2; j20++) {
                                auto acc = v_243.t[i19 * 2 + j20];
                                for (uint k21 = 0; k21 < 2; k21++) simdgroup_multiply_accumulate(acc, v_241.t[i19 * 2 + k21], v_242.t[k21 * 2 + j20], acc);
                                v_244.t[i19 * 2 + j20] = acc;
                            }
                        }
                        o1 = v_244;
                        v2 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_245 = v_233 + 32u;
                        for (uint i22 = 0; i22 < 2; i22++) {
                            for (uint j23 = 0; j23 < 2; j23++) {
                                simdgroup_load(v_246.t[i22 * 2 + j23], &(Vs[v_245]) + (i22 * 8) * 136u + j23 * 8, ulong(136u));
                            }
                        }
                        v2 = v_246;
                        v_247 = pa;
                        v_248 = v2;
                        v_249 = o2;
                        for (uint i24 = 0; i24 < 2; i24++) {
                            for (uint j25 = 0; j25 < 2; j25++) {
                                auto acc = v_249.t[i24 * 2 + j25];
                                for (uint k26 = 0; k26 < 2; k26++) simdgroup_multiply_accumulate(acc, v_247.t[i24 * 2 + k26], v_248.t[k26 * 2 + j25], acc);
                                v_250.t[i24 * 2 + j25] = acc;
                            }
                        }
                        o2 = v_250;
                        v3 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_251 = v_233 + 48u;
                        for (uint i27 = 0; i27 < 2; i27++) {
                            for (uint j28 = 0; j28 < 2; j28++) {
                                simdgroup_load(v_252.t[i27 * 2 + j28], &(Vs[v_251]) + (i27 * 8) * 136u + j28 * 8, ulong(136u));
                            }
                        }
                        v3 = v_252;
                        v_253 = pa;
                        v_254 = v3;
                        v_255 = o3;
                        for (uint i29 = 0; i29 < 2; i29++) {
                            for (uint j30 = 0; j30 < 2; j30++) {
                                auto acc = v_255.t[i29 * 2 + j30];
                                for (uint k31 = 0; k31 < 2; k31++) simdgroup_multiply_accumulate(acc, v_253.t[i29 * 2 + k31], v_254.t[k31 * 2 + j30], acc);
                                v_256.t[i29 * 2 + j30] = acc;
                            }
                        }
                        o3 = v_256;
                        v4 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_257 = v_233 + 64u;
                        for (uint i32 = 0; i32 < 2; i32++) {
                            for (uint j33 = 0; j33 < 2; j33++) {
                                simdgroup_load(v_258.t[i32 * 2 + j33], &(Vs[v_257]) + (i32 * 8) * 136u + j33 * 8, ulong(136u));
                            }
                        }
                        v4 = v_258;
                        v_259 = pa;
                        v_260 = v4;
                        v_261 = o4;
                        for (uint i34 = 0; i34 < 2; i34++) {
                            for (uint j35 = 0; j35 < 2; j35++) {
                                auto acc = v_261.t[i34 * 2 + j35];
                                for (uint k36 = 0; k36 < 2; k36++) simdgroup_multiply_accumulate(acc, v_259.t[i34 * 2 + k36], v_260.t[k36 * 2 + j35], acc);
                                v_262.t[i34 * 2 + j35] = acc;
                            }
                        }
                        o4 = v_262;
                        v5 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_263 = v_233 + 80u;
                        for (uint i37 = 0; i37 < 2; i37++) {
                            for (uint j38 = 0; j38 < 2; j38++) {
                                simdgroup_load(v_264.t[i37 * 2 + j38], &(Vs[v_263]) + (i37 * 8) * 136u + j38 * 8, ulong(136u));
                            }
                        }
                        v5 = v_264;
                        v_265 = pa;
                        v_266 = v5;
                        v_267 = o5;
                        for (uint i39 = 0; i39 < 2; i39++) {
                            for (uint j40 = 0; j40 < 2; j40++) {
                                auto acc = v_267.t[i39 * 2 + j40];
                                for (uint k41 = 0; k41 < 2; k41++) simdgroup_multiply_accumulate(acc, v_265.t[i39 * 2 + k41], v_266.t[k41 * 2 + j40], acc);
                                v_268.t[i39 * 2 + j40] = acc;
                            }
                        }
                        o5 = v_268;
                        v6 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_269 = v_233 + 96u;
                        for (uint i42 = 0; i42 < 2; i42++) {
                            for (uint j43 = 0; j43 < 2; j43++) {
                                simdgroup_load(v_270.t[i42 * 2 + j43], &(Vs[v_269]) + (i42 * 8) * 136u + j43 * 8, ulong(136u));
                            }
                        }
                        v6 = v_270;
                        v_271 = pa;
                        v_272 = v6;
                        v_273 = o6;
                        for (uint i44 = 0; i44 < 2; i44++) {
                            for (uint j45 = 0; j45 < 2; j45++) {
                                auto acc = v_273.t[i44 * 2 + j45];
                                for (uint k46 = 0; k46 < 2; k46++) simdgroup_multiply_accumulate(acc, v_271.t[i44 * 2 + k46], v_272.t[k46 * 2 + j45], acc);
                                v_274.t[i44 * 2 + j45] = acc;
                            }
                        }
                        o6 = v_274;
                        v7 = coopZero_CoopMatrix_bfloat_16x16_B();
                        v_275 = v_233 + 112u;
                        for (uint i47 = 0; i47 < 2; i47++) {
                            for (uint j48 = 0; j48 < 2; j48++) {
                                simdgroup_load(v_276.t[i47 * 2 + j48], &(Vs[v_275]) + (i47 * 8) * 136u + j48 * 8, ulong(136u));
                            }
                        }
                        v7 = v_276;
                        v_277 = pa;
                        v_278 = v7;
                        v_279 = o7;
                        for (uint i49 = 0; i49 < 2; i49++) {
                            for (uint j50 = 0; j50 < 2; j50++) {
                                auto acc = v_279.t[i49 * 2 + j50];
                                for (uint k51 = 0; k51 < 2; k51++) simdgroup_multiply_accumulate(acc, v_277.t[i49 * 2 + k51], v_278.t[k51 * 2 + j50], acc);
                                v_280.t[i49 * 2 + j50] = acc;
                            }
                        }
                        o7 = v_280;
                        v_281 = kk_1 + 1u;
                        kk_1 = v_281;
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_282 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_282;
            }
            v_283 = pass == 0u;
            if (v_283) {
                v_284 = v_33 ^ 16u;
                v_285 = simd_shuffle(rowMax_1, ushort(v_284));
                v_286 = max(rowMax_1, v_285);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_287 = simd_shuffle(cond, ushort(v_284));
                if (bad_1) {
                    sc_5 = bad_1;
                } else {
                    v_288 = v_287 != 0u;
                    sc_5 = v_288;
                }
                v_289 = as_type<uint>(v_286);
                v_290 = v_289 == 4286578688u;
                if (v_290) {
                    sc_6 = v_290;
                } else {
                    sc_6 = sc_5;
                }
                if (sc_6) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_286;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_5;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_291 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_291;
        }
        v_292 = v_33 ^ 16u;
        v_293 = simd_shuffle(lsum, ushort(v_292));
        v_294 = lsum + v_293;
        v_295 = !bad;
        if (v_295) {
            v_296 = as_type<uint>(rowMax);
            v_297 = v_296 != 4286578688u;
            sc_7 = v_297;
        } else {
            sc_7 = v_295;
        }
        v_298 = ap.oo;
        v_299 = ap.obs;
        v_300 = v_18 * v_299;
        v_301 = v_298 + v_300;
        v_302 = ap.ohs;
        v_303 = v_15 * v_302;
        v_304 = v_301 + v_303;
        v_305 = ap.ors;
        v_306 = v_39 * v_305;
        v_307 = v_304 + v_306;
        v_308 = v_19 * v_17;
        v_309 = v_308 * v_14;
        v_310 = v_18 * v_14;
        v_311 = v_309 + v_310;
        v_312 = v_311 + v_15;
        v_313 = v_312 * v_9;
        v_314 = v_313 + v_39;
        v_315 = ap.hd;
        v_316 = v_315 + 2u;
        v_317 = v_314 * v_316;
        v_318 = v_22 > 1u;
        if (v_318) {
            sc_8 = v_40;
        } else {
            sc_8 = v_318;
        }
        if (sc_8) {
            v_319 = v_35 == 0u;
            sc_9 = v_319;
        } else {
            sc_9 = sc_8;
        }
        if (sc_9) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_320 = v_294 == 0.0f;
                if (v_320) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_321 = v_317 * 4u;
            v_322 = v_321 >> 2u;
            v_323 = as_type<uint>(cond_1);
            AS.data[v_322] = v_323;
            v_324 = v_317 + 1u;
            v_325 = v_324 * 4u;
            v_326 = v_325 >> 2u;
            v_327 = as_type<uint>(v_294);
            AS.data[v_326] = v_327;
        }
        n = 0u;
        while (true) {
            v_328 = n < 8u;
            if (!(v_328)) {
                break;
            }
            v_329 = n == 0u;
            if (v_329) {
                v_330 = v_32 * 256u;
                v_331 = o0;
                for (uint i52 = 0; i52 < 2; i52++) {
                    for (uint j53 = 0; j53 < 2; j53++) {
                        simdgroup_store(v_331.t[i52 * 2 + j53], &(Os[v_330]) + (i52 * 8) * 16u + j53 * 8, ulong(16u));
                    }
                }
            }
            v_332 = n == 1u;
            if (v_332) {
                v_333 = v_32 * 256u;
                v_334 = o1;
                for (uint i54 = 0; i54 < 2; i54++) {
                    for (uint j55 = 0; j55 < 2; j55++) {
                        simdgroup_store(v_334.t[i54 * 2 + j55], &(Os[v_333]) + (i54 * 8) * 16u + j55 * 8, ulong(16u));
                    }
                }
            }
            v_335 = n == 2u;
            if (v_335) {
                v_336 = v_32 * 256u;
                v_337 = o2;
                for (uint i56 = 0; i56 < 2; i56++) {
                    for (uint j57 = 0; j57 < 2; j57++) {
                        simdgroup_store(v_337.t[i56 * 2 + j57], &(Os[v_336]) + (i56 * 8) * 16u + j57 * 8, ulong(16u));
                    }
                }
            }
            v_338 = n == 3u;
            if (v_338) {
                v_339 = v_32 * 256u;
                v_340 = o3;
                for (uint i58 = 0; i58 < 2; i58++) {
                    for (uint j59 = 0; j59 < 2; j59++) {
                        simdgroup_store(v_340.t[i58 * 2 + j59], &(Os[v_339]) + (i58 * 8) * 16u + j59 * 8, ulong(16u));
                    }
                }
            }
            v_341 = n == 4u;
            if (v_341) {
                v_342 = v_32 * 256u;
                v_343 = o4;
                for (uint i60 = 0; i60 < 2; i60++) {
                    for (uint j61 = 0; j61 < 2; j61++) {
                        simdgroup_store(v_343.t[i60 * 2 + j61], &(Os[v_342]) + (i60 * 8) * 16u + j61 * 8, ulong(16u));
                    }
                }
            }
            v_344 = n == 5u;
            if (v_344) {
                v_345 = v_32 * 256u;
                v_346 = o5;
                for (uint i62 = 0; i62 < 2; i62++) {
                    for (uint j63 = 0; j63 < 2; j63++) {
                        simdgroup_store(v_346.t[i62 * 2 + j63], &(Os[v_345]) + (i62 * 8) * 16u + j63 * 8, ulong(16u));
                    }
                }
            }
            v_347 = n == 6u;
            if (v_347) {
                v_348 = v_32 * 256u;
                v_349 = o6;
                for (uint i64 = 0; i64 < 2; i64++) {
                    for (uint j65 = 0; j65 < 2; j65++) {
                        simdgroup_store(v_349.t[i64 * 2 + j65], &(Os[v_348]) + (i64 * 8) * 16u + j65 * 8, ulong(16u));
                    }
                }
            }
            v_350 = n == 7u;
            if (v_350) {
                v_351 = v_32 * 256u;
                v_352 = o7;
                for (uint i66 = 0; i66 < 2; i66++) {
                    for (uint j67 = 0; j67 < 2; j67++) {
                        simdgroup_store(v_352.t[i66 * 2 + j67], &(Os[v_351]) + (i66 * 8) * 16u + j67 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (v_40) {
                e = 0u;
                while (true) {
                    v_353 = e < 8u;
                    if (!(v_353)) {
                        break;
                    }
                    v_354 = n * 16u;
                    v_355 = v_35 * 8u;
                    v_356 = v_354 + v_355;
                    v_357 = v_356 + e;
                    v_358 = v_357 >= v_315;
                    if (v_358) {
                        break;
                    }
                    v_359 = v_32 * 256u;
                    v_360 = v_34 * 16u;
                    v_361 = v_359 + v_360;
                    v_362 = v_361 + v_355;
                    v_363 = v_362 + e;
                    v_364 = Os[v_363];
                    v_365 = v_363 + 1u;
                    v_366 = Os[v_365];
                    if (v_318) {
                        v_367 = v_317 + 2u;
                        v_368 = v_367 + v_357;
                        v_369 = v_368 * 4u;
                        v_370 = v_369 >> 2u;
                        v_371 = as_type<uint>(v_364);
                        AS.data[v_370] = v_371;
                        v_372 = v_368 + 1u;
                        v_373 = v_372 * 4u;
                        v_374 = v_373 >> 2u;
                        v_375 = as_type<uint>(v_366);
                        AS.data[v_374] = v_375;
                    } else {
                        if (bad) {
                            cond_3 = as_type<float>(2143289344u);
                        } else {
                            v_376 = v_294 == 0.0f;
                            if (v_376) {
                                if (v_31) {
                                    cond_4 = 0.0f;
                                } else {
                                    cond_4 = as_type<float>(2143289344u);
                                }
                                cond_5 = cond_4;
                            } else {
                                v_377 = v_364 / v_294;
                                cond_5 = v_377;
                            }
                            cond_3 = cond_5;
                        }
                        if (bad) {
                            cond_6 = as_type<float>(2143289344u);
                        } else {
                            v_378 = v_294 == 0.0f;
                            if (v_378) {
                                if (v_31) {
                                    cond_7 = 0.0f;
                                } else {
                                    cond_7 = as_type<float>(2143289344u);
                                }
                                cond_8 = cond_7;
                            } else {
                                v_379 = v_366 / v_294;
                                cond_8 = v_379;
                            }
                            cond_6 = cond_8;
                        }
                        v_380 = v_307 + v_357;
                        v_381 = v_380 >> 1u;
                        v_382 = v_381 * 4u;
                        v_383 = v_382 >> 2u;
                        while (true) {
                            while (true) {
                                v_384 = as_type<uint>(cond_3);
                                v_385 = v_384 & 2139095040u;
                                v_386 = v_385 == 2139095040u;
                                if (v_386) {
                                    v_387 = v_384 & 8388607u;
                                    v_388 = v_387 != 0u;
                                    sc_10 = v_388;
                                } else {
                                    sc_10 = v_386;
                                }
                                if (sc_10) {
                                    v_389 = v_384 >> 16u;
                                    v_390 = v_389 | 64u;
                                    v_391 = v_390 & 65535u;
                                    FloatToBF16_ret_1 = v_391;
                                    break;
                                }
                                v_392 = v_384 + 32767u;
                                v_393 = v_384 >> 16u;
                                v_394 = v_393 & 1u;
                                v_395 = v_392 + v_394;
                                v_396 = v_395 >> 16u;
                                FloatToBF16_ret_1 = v_396;
                                break;
                            }
                            break;
                        }
                        while (true) {
                            while (true) {
                                v_397 = as_type<uint>(cond_6);
                                v_398 = v_397 & 2139095040u;
                                v_399 = v_398 == 2139095040u;
                                if (v_399) {
                                    v_400 = v_397 & 8388607u;
                                    v_401 = v_400 != 0u;
                                    sc_11 = v_401;
                                } else {
                                    sc_11 = v_399;
                                }
                                if (sc_11) {
                                    v_402 = v_397 >> 16u;
                                    v_403 = v_402 | 64u;
                                    v_404 = v_403 & 65535u;
                                    FloatToBF16_ret_2 = v_404;
                                    break;
                                }
                                v_405 = v_397 + 32767u;
                                v_406 = v_397 >> 16u;
                                v_407 = v_406 & 1u;
                                v_408 = v_405 + v_407;
                                v_409 = v_408 >> 16u;
                                FloatToBF16_ret_2 = v_409;
                                break;
                            }
                            break;
                        }
                        v_410 = FloatToBF16_ret_2 << 16u;
                        v_411 = FloatToBF16_ret_1 | v_410;
                        AO.data[v_383] = v_411;
                    }
                    v_412 = e + 2u;
                    e = v_412;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_413 = n + 1u;
            n = v_413;
        }
        break;
    }
    return;
}

