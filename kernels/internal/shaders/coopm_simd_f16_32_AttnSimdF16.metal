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
    CoopMatrix_float_16x16_Acc o0;
    CoopMatrix_float_16x16_Acc o1;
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
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    int v_85;
    int v_86;
    int v_87;
    uint v_88;
    uint v_89;
    uint lim;
    int v_90;
    int v_91;
    int v_92;
    int v_93;
    int v_94;
    uint v_95;
    uint v_96;
    uint lim_1;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    float rowMax;
    bool bad;
    float lsum;
    uint pass;
    bool v_107;
    float rowMax_1;
    bool bad_1;
    float lsum_1;
    uint kt;
    bool v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    CoopMatrix_half_16x16_A v_114;
    CoopMatrix_half_16x16_A v_115;
    CoopMatrix_half_16x16_B v_116;
    CoopMatrix_float_16x16_Acc v_117;
    CoopMatrix_float_16x16_Acc v_118;
    uint v_119;
    CoopMatrix_half_16x16_A v_120;
    CoopMatrix_half_16x16_A v_121;
    CoopMatrix_half_16x16_B v_122;
    CoopMatrix_float_16x16_Acc v_123;
    CoopMatrix_float_16x16_Acc v_124;
    uint v_125;
    CoopMatrix_float_16x16_Acc v_126;
    float rowMax_2;
    bool bad_2;
    float lsum_2;
    uint j;
    bool v_127;
    uint v_128;
    bool v_129;
    bool v_130;
    bool sc;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    float v_135;
    float v_136;
    float v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    float v_142;
    float v_143;
    float s;
    uint v_144;
    uint v_145;
    bool v_146;
    uint v_147;
    bool v_148;
    bool sc_1;
    bool sc_2;
    bool v_149;
    float rowMax_3;
    bool bad_3;
    float p;
    bool v_150;
    bool v_151;
    float v_152;
    float rowMax_4;
    float p_1;
    float v_153;
    float v_154;
    float rowMax_5;
    float p_2;
    float rowMax_6;
    bool bad_4;
    float p_3;
    bool v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    bool v_160;
    uint v_161;
    uint FloatToHalf_ret;
    bool v_162;
    uint v_163;
    bool v_164;
    uint v_165;
    bool v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    bool v_178;
    bool sc_3;
    bool v_179;
    uint v_180;
    bool v_181;
    bool sc_4;
    uint v_182;
    uint q;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    bool v_190;
    bool sc_5;
    bool v_191;
    uint v_192;
    bool v_193;
    bool sc_6;
    uint v_194;
    uint q_1;
    uint v_195;
    float2 v_196;
    float v_197;
    half v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    bool v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    float v_210;
    float HalfToFloat_ret;
    bool v_211;
    bool v_212;
    float v_213;
    float v_214;
    float v_215;
    uint v_216;
    uint v_217;
    float v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    float v_224;
    float v_225;
    float lsum_3;
    uint v_226;
    bool v_227;
    CoopMatrix_half_16x16_A v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    CoopMatrix_half_16x16_B v_232;
    CoopMatrix_half_16x16_A v_233;
    CoopMatrix_half_16x16_B v_234;
    CoopMatrix_float_16x16_Acc v_235;
    CoopMatrix_float_16x16_Acc v_236;
    uint v_237;
    CoopMatrix_half_16x16_B v_238;
    CoopMatrix_half_16x16_A v_239;
    CoopMatrix_half_16x16_B v_240;
    CoopMatrix_float_16x16_Acc v_241;
    CoopMatrix_float_16x16_Acc v_242;
    uint v_243;
    bool v_244;
    uint v_245;
    float v_246;
    float v_247;
    uint cond;
    uint v_248;
    bool sc_7;
    bool v_249;
    uint v_250;
    bool v_251;
    bool sc_8;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_252;
    uint v_253;
    float v_254;
    float v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    bool v_276;
    bool v_277;
    bool sc_9;
    float cond_1;
    bool v_278;
    float cond_2;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint n;
    bool v_286;
    bool v_287;
    uint v_288;
    CoopMatrix_float_16x16_Acc v_289;
    bool v_290;
    uint v_291;
    CoopMatrix_float_16x16_Acc v_292;
    uint e;
    bool v_293;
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
    float v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    float cond_3;
    bool v_315;
    float cond_4;
    float cond_5;
    float v_316;
    float cond_6;
    bool v_317;
    float cond_7;
    float cond_8;
    float v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    bool v_327;
    uint v_328;
    uint FloatToHalf_ret_1;
    bool v_329;
    uint v_330;
    bool v_331;
    uint v_332;
    bool v_333;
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
    bool v_345;
    bool sc_10;
    bool v_346;
    uint v_347;
    bool v_348;
    bool sc_11;
    uint v_349;
    uint q_2;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    bool v_357;
    bool sc_12;
    bool v_358;
    uint v_359;
    bool v_360;
    bool sc_13;
    uint v_361;
    uint q_3;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    bool v_367;
    uint v_368;
    uint FloatToHalf_ret_2;
    bool v_369;
    uint v_370;
    bool v_371;
    uint v_372;
    bool v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    bool v_385;
    bool sc_14;
    bool v_386;
    uint v_387;
    bool v_388;
    bool sc_15;
    uint v_389;
    uint q_4;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    bool v_397;
    bool sc_16;
    bool v_398;
    uint v_399;
    bool v_400;
    bool sc_17;
    uint v_401;
    uint q_5;
    uint v_402;
    uint v_403;
    uint v_404;
    uint v_405;
    uint v_406;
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
        v_75 = ap.rangeKeys;
        v_76 = v_21 * v_75;
        v_77 = ap.klen;
        v_78 = v_76 + v_75;
        v_79 = min(v_77, v_78);
        if (v_29) {
            v_80 = ap.klOff;
            v_81 = v_80 + v_20;
            v_82 = v_81 * 4u;
            v_83 = v_82 >> 2u;
            v_84 = AKL.data[v_83];
            v_85 = as_type<int>(v_84);
            v_86 = int(v_77);
            v_87 = clamp(v_85, 0, v_86);
            v_88 = uint(v_87);
            v_89 = min(v_79, v_88);
            lim = v_89;
        } else {
            lim = v_79;
        }
        if (v_31) {
            v_90 = int(v_44);
            v_91 = ap.causalOff;
            v_92 = v_90 + v_91;
            v_93 = v_92 + 1;
            v_94 = max(v_93, 0);
            v_95 = uint(v_94);
            v_96 = min(lim, v_95);
            lim_1 = v_96;
        } else {
            lim_1 = lim;
        }
        v_97 = ap.mo;
        v_98 = ap.mbs;
        v_99 = v_20 * v_98;
        v_100 = v_97 + v_99;
        v_101 = ap.mhs;
        v_102 = v_17 * v_101;
        v_103 = v_100 + v_102;
        v_104 = ap.mrs;
        v_105 = v_44 * v_104;
        v_106 = v_103 + v_105;
        o0 = coopZero_CoopMatrix_float_16x16_Acc();
        o1 = coopZero_CoopMatrix_float_16x16_Acc();
        rowMax = as_type<float>(4286578688u);
        bad = false;
        lsum = 0.0f;
        pass = 0u;
        while (true) {
            v_107 = pass < 2u;
            if (!(v_107)) {
                break;
            }
            rowMax_1 = rowMax;
            bad_1 = bad;
            lsum_1 = lsum;
            kt = v_76;
            while (true) {
                v_108 = kt < v_79;
                if (!(v_108)) {
                    break;
                }
                v_109 = v_77 - 16u;
                v_110 = min(kt, v_109);
                s0 = coopZero_CoopMatrix_float_16x16_Acc();
                ka = coopZero_CoopMatrix_half_16x16_A();
                v_111 = ap.krs;
                v_112 = v_110 * v_111;
                v_113 = v_64 + v_112;
                for (uint i5 = 0; i5 < 2; i5++) {
                    for (uint j6 = 0; j6 < 2; j6++) {
                        simdgroup_load(v_114.t[i5 * 2 + j6], &(AK.data[v_113]) + (i5 * 8) * v_111 + j6 * 8, ulong(v_111));
                    }
                }
                ka = v_114;
                v_115 = ka;
                v_116 = q0;
                v_117 = s0;
                for (uint i7 = 0; i7 < 2; i7++) {
                    for (uint j8 = 0; j8 < 2; j8++) {
                        auto acc = v_117.t[i7 * 2 + j8];
                        for (uint k9 = 0; k9 < 2; k9++) simdgroup_multiply_accumulate(acc, v_115.t[i7 * 2 + k9], v_116.t[k9 * 2 + j8], acc);
                        v_118.t[i7 * 2 + j8] = acc;
                    }
                }
                s0 = v_118;
                v_119 = v_113 + 16u;
                for (uint i10 = 0; i10 < 2; i10++) {
                    for (uint j11 = 0; j11 < 2; j11++) {
                        simdgroup_load(v_120.t[i10 * 2 + j11], &(AK.data[v_119]) + (i10 * 8) * v_111 + j11 * 8, ulong(v_111));
                    }
                }
                ka = v_120;
                v_121 = ka;
                v_122 = q1;
                v_123 = s0;
                for (uint i12 = 0; i12 < 2; i12++) {
                    for (uint j13 = 0; j13 < 2; j13++) {
                        auto acc = v_123.t[i12 * 2 + j13];
                        for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_121.t[i12 * 2 + k14], v_122.t[k14 * 2 + j13], acc);
                        v_124.t[i12 * 2 + j13] = acc;
                    }
                }
                s0 = v_124;
                v_125 = v_38 * 24u;
                v_126 = s0;
                for (uint i15 = 0; i15 < 2; i15++) {
                    for (uint j16 = 0; j16 < 2; j16++) {
                        simdgroup_store(v_126.t[i15 * 2 + j16], &(Ss[v_125]) + (i15 * 8) * 24u + j16 * 8, ulong(24u));
                    }
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                rowMax_2 = rowMax_1;
                bad_2 = bad_1;
                lsum_2 = lsum_1;
                j = v_37;
                while (true) {
                    v_127 = j < 16u;
                    if (!(v_127)) {
                        break;
                    }
                    v_128 = v_110 + j;
                    v_129 = v_128 >= kt;
                    if (v_129) {
                        v_130 = v_128 < lim_1;
                        sc = v_130;
                    } else {
                        sc = v_129;
                    }
                    if (sc) {
                        v_131 = v_34 * 16u;
                        v_132 = v_131 + j;
                        v_133 = v_132 * 24u;
                        v_134 = v_133 + v_36;
                        v_135 = Ss[v_134];
                        v_136 = ap.scale;
                        v_137 = v_135 * v_136;
                        if (v_27) {
                            v_138 = v_106 + v_128;
                            v_139 = v_138 * 4u;
                            v_140 = v_139 >> 2u;
                            v_141 = AM.data[v_140];
                            v_142 = as_type<float>(v_141);
                            v_143 = v_137 + v_142;
                            s = v_143;
                        } else {
                            s = v_137;
                        }
                        v_144 = as_type<uint>(s);
                        v_145 = v_144 & 2139095040u;
                        v_146 = v_145 == 2139095040u;
                        if (v_146) {
                            v_147 = v_144 & 8388607u;
                            v_148 = v_147 != 0u;
                            sc_1 = v_148;
                        } else {
                            sc_1 = v_146;
                        }
                        if (sc_1) {
                            sc_2 = sc_1;
                        } else {
                            v_149 = v_144 == 2139095040u;
                            sc_2 = v_149;
                        }
                        if (sc_2) {
                            rowMax_3 = rowMax_2;
                            bad_3 = true;
                            p = 0.0f;
                        } else {
                            v_150 = v_144 != 4286578688u;
                            if (v_150) {
                                v_151 = pass == 0u;
                                if (v_151) {
                                    v_152 = max(rowMax_2, s);
                                    rowMax_4 = v_152;
                                    p_1 = 0.0f;
                                } else {
                                    v_153 = s - rowMax_2;
                                    v_154 = exp(v_153);
                                    rowMax_4 = rowMax_2;
                                    p_1 = v_154;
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
                    v_155 = pass == 1u;
                    if (v_155) {
                        while (true) {
                            while (true) {
                                v_156 = as_type<uint>(p_3);
                                v_157 = v_156 >> 16u;
                                v_158 = v_157 & 32768u;
                                v_159 = v_156 & 2147483647u;
                                v_160 = v_159 > 2139095040u;
                                if (v_160) {
                                    v_161 = v_158 | 32256u;
                                    FloatToHalf_ret = v_161;
                                    break;
                                }
                                v_162 = v_159 >= 1199566848u;
                                if (v_162) {
                                    v_163 = v_158 | 31744u;
                                    FloatToHalf_ret = v_163;
                                    break;
                                }
                                v_164 = v_159 < 855638017u;
                                if (v_164) {
                                    FloatToHalf_ret = v_158;
                                    break;
                                }
                                v_165 = v_159 >> 23u;
                                v_166 = v_165 < 113u;
                                if (v_166) {
                                    v_167 = v_159 & 8388607u;
                                    v_168 = v_167 | 8388608u;
                                    v_169 = 126u - v_165;
                                    v_170 = v_169 & 31u;
                                    v_171 = v_168 >> ((v_170 & 31u));
                                    v_172 = 1u << ((v_170 & 31u));
                                    v_173 = v_172 - 1u;
                                    v_174 = v_168 & v_173;
                                    v_175 = v_169 - 1u;
                                    v_176 = v_175 & 31u;
                                    v_177 = 1u << ((v_176 & 31u));
                                    v_178 = v_174 > v_177;
                                    if (v_178) {
                                        sc_3 = v_178;
                                    } else {
                                        v_179 = v_174 == v_177;
                                        if (v_179) {
                                            v_180 = v_171 & 1u;
                                            v_181 = v_180 != 0u;
                                            sc_4 = v_181;
                                        } else {
                                            sc_4 = v_179;
                                        }
                                        sc_3 = sc_4;
                                    }
                                    if (sc_3) {
                                        v_182 = v_171 + 1u;
                                        q = v_182;
                                    } else {
                                        q = v_171;
                                    }
                                    v_183 = v_158 | q;
                                    FloatToHalf_ret = v_183;
                                    break;
                                }
                                v_184 = v_159 & 8388607u;
                                v_185 = v_165 - 112u;
                                v_186 = v_185 << 10u;
                                v_187 = v_184 >> 13u;
                                v_188 = v_186 | v_187;
                                v_189 = v_184 & 8191u;
                                v_190 = v_189 > 4096u;
                                if (v_190) {
                                    sc_5 = v_190;
                                } else {
                                    v_191 = v_189 == 4096u;
                                    if (v_191) {
                                        v_192 = v_188 & 1u;
                                        v_193 = v_192 != 0u;
                                        sc_6 = v_193;
                                    } else {
                                        sc_6 = v_191;
                                    }
                                    sc_5 = sc_6;
                                }
                                if (sc_5) {
                                    v_194 = v_188 + 1u;
                                    q_1 = v_194;
                                } else {
                                    q_1 = v_188;
                                }
                                v_195 = v_158 | q_1;
                                FloatToHalf_ret = v_195;
                                break;
                            }
                            break;
                        }
                        v_196 = float2(as_type<half2>(FloatToHalf_ret));
                        v_197 = v_196.x;
                        v_198 = half(v_197);
                        v_199 = v_39 * 24u;
                        v_200 = v_199 + j;
                        Ps[v_200] = v_198;
                        while (true) {
                            while (true) {
                                v_201 = FloatToHalf_ret & 32768u;
                                v_202 = v_201 << 16u;
                                v_203 = FloatToHalf_ret >> 10u;
                                v_204 = v_203 & 31u;
                                v_205 = FloatToHalf_ret & 1023u;
                                v_206 = v_204 == 31u;
                                if (v_206) {
                                    v_207 = v_202 | 2139095040u;
                                    v_208 = v_205 << 13u;
                                    v_209 = v_207 | v_208;
                                    v_210 = as_type<float>(v_209);
                                    HalfToFloat_ret = v_210;
                                    break;
                                }
                                v_211 = v_204 == 0u;
                                if (v_211) {
                                    v_212 = v_205 == 0u;
                                    if (v_212) {
                                        v_213 = as_type<float>(v_202);
                                        HalfToFloat_ret = v_213;
                                        break;
                                    }
                                    v_214 = float(v_205);
                                    v_215 = v_214 * (5.9604645e-08f);
                                    v_216 = as_type<uint>(v_215);
                                    v_217 = v_216 | v_202;
                                    v_218 = as_type<float>(v_217);
                                    HalfToFloat_ret = v_218;
                                    break;
                                }
                                v_219 = v_204 + 112u;
                                v_220 = v_219 << 23u;
                                v_221 = v_202 | v_220;
                                v_222 = v_205 << 13u;
                                v_223 = v_221 | v_222;
                                v_224 = as_type<float>(v_223);
                                HalfToFloat_ret = v_224;
                                break;
                            }
                            break;
                        }
                        v_225 = lsum_2 + HalfToFloat_ret;
                        lsum_3 = v_225;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_226 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_226;
                }
                v_227 = pass == 1u;
                if (v_227) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    pa = coopZero_CoopMatrix_half_16x16_A();
                    for (uint i17 = 0; i17 < 2; i17++) {
                        for (uint j18 = 0; j18 < 2; j18++) {
                            simdgroup_load(v_228.t[i17 * 2 + j18], &(Ps[v_125]) + (i17 * 8) * 24u + j18 * 8, ulong(24u));
                        }
                    }
                    pa = v_228;
                    v = coopZero_CoopMatrix_half_16x16_B();
                    v_229 = ap.vrs;
                    v_230 = v_110 * v_229;
                    v_231 = v_71 + v_230;
                    for (uint i19 = 0; i19 < 2; i19++) {
                        for (uint j20 = 0; j20 < 2; j20++) {
                            simdgroup_load(v_232.t[i19 * 2 + j20], &(AV.data[v_231]) + (i19 * 8) * v_229 + j20 * 8, ulong(v_229));
                        }
                    }
                    v = v_232;
                    v_233 = pa;
                    v_234 = v;
                    v_235 = o0;
                    for (uint i21 = 0; i21 < 2; i21++) {
                        for (uint j22 = 0; j22 < 2; j22++) {
                            auto acc = v_235.t[i21 * 2 + j22];
                            for (uint k23 = 0; k23 < 2; k23++) simdgroup_multiply_accumulate(acc, v_233.t[i21 * 2 + k23], v_234.t[k23 * 2 + j22], acc);
                            v_236.t[i21 * 2 + j22] = acc;
                        }
                    }
                    o0 = v_236;
                    v_237 = v_231 + 16u;
                    for (uint i24 = 0; i24 < 2; i24++) {
                        for (uint j25 = 0; j25 < 2; j25++) {
                            simdgroup_load(v_238.t[i24 * 2 + j25], &(AV.data[v_237]) + (i24 * 8) * v_229 + j25 * 8, ulong(v_229));
                        }
                    }
                    v = v_238;
                    v_239 = pa;
                    v_240 = v;
                    v_241 = o1;
                    for (uint i26 = 0; i26 < 2; i26++) {
                        for (uint j27 = 0; j27 < 2; j27++) {
                            auto acc = v_241.t[i26 * 2 + j27];
                            for (uint k28 = 0; k28 < 2; k28++) simdgroup_multiply_accumulate(acc, v_239.t[i26 * 2 + k28], v_240.t[k28 * 2 + j27], acc);
                            v_242.t[i26 * 2 + j27] = acc;
                        }
                    }
                    o1 = v_242;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_243 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_243;
            }
            v_244 = pass == 0u;
            if (v_244) {
                v_245 = v_35 ^ 16u;
                v_246 = simd_shuffle(rowMax_1, ushort(v_245));
                v_247 = max(rowMax_1, v_246);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_248 = simd_shuffle(cond, ushort(v_245));
                if (bad_1) {
                    sc_7 = bad_1;
                } else {
                    v_249 = v_248 != 0u;
                    sc_7 = v_249;
                }
                v_250 = as_type<uint>(v_247);
                v_251 = v_250 == 4286578688u;
                if (v_251) {
                    sc_8 = v_251;
                } else {
                    sc_8 = sc_7;
                }
                if (sc_8) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_247;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_7;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_252 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_252;
        }
        v_253 = v_35 ^ 16u;
        v_254 = simd_shuffle(lsum, ushort(v_253));
        v_255 = lsum + v_254;
        v_256 = ap.oo;
        v_257 = ap.obs;
        v_258 = v_20 * v_257;
        v_259 = v_256 + v_258;
        v_260 = ap.ohs;
        v_261 = v_17 * v_260;
        v_262 = v_259 + v_261;
        v_263 = ap.ors;
        v_264 = v_44 * v_263;
        v_265 = v_262 + v_264;
        v_266 = v_21 * v_19;
        v_267 = v_266 * v_16;
        v_268 = v_20 * v_16;
        v_269 = v_267 + v_268;
        v_270 = v_269 + v_17;
        v_271 = v_270 * v_10;
        v_272 = v_271 + v_44;
        v_273 = ap.hd;
        v_274 = v_273 + 2u;
        v_275 = v_272 * v_274;
        v_276 = v_24 > 1u;
        if (v_276) {
            v_277 = v_37 == 0u;
            sc_9 = v_277;
        } else {
            sc_9 = v_276;
        }
        if (sc_9) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_278 = v_255 == 0.0f;
                if (v_278) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_279 = v_275 * 4u;
            v_280 = v_279 >> 2u;
            v_281 = as_type<uint>(cond_1);
            AS.data[v_280] = v_281;
            v_282 = v_275 + 1u;
            v_283 = v_282 * 4u;
            v_284 = v_283 >> 2u;
            v_285 = as_type<uint>(v_255);
            AS.data[v_284] = v_285;
        }
        n = 0u;
        while (true) {
            v_286 = n < 2u;
            if (!(v_286)) {
                break;
            }
            v_287 = n == 0u;
            if (v_287) {
                v_288 = v_34 * 256u;
                v_289 = o0;
                for (uint i29 = 0; i29 < 2; i29++) {
                    for (uint j30 = 0; j30 < 2; j30++) {
                        simdgroup_store(v_289.t[i29 * 2 + j30], &(Os[v_288]) + (i29 * 8) * 16u + j30 * 8, ulong(16u));
                    }
                }
            }
            v_290 = n == 1u;
            if (v_290) {
                v_291 = v_34 * 256u;
                v_292 = o1;
                for (uint i31 = 0; i31 < 2; i31++) {
                    for (uint j32 = 0; j32 < 2; j32++) {
                        simdgroup_store(v_292.t[i31 * 2 + j32], &(Os[v_291]) + (i31 * 8) * 16u + j32 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            e = 0u;
            while (true) {
                v_293 = e < 8u;
                if (!(v_293)) {
                    break;
                }
                v_294 = n * 16u;
                v_295 = v_37 * 8u;
                v_296 = v_294 + v_295;
                v_297 = v_296 + e;
                v_298 = v_34 * 256u;
                v_299 = v_36 * 16u;
                v_300 = v_298 + v_299;
                v_301 = v_300 + v_295;
                v_302 = v_301 + e;
                v_303 = Os[v_302];
                v_304 = v_302 + 1u;
                v_305 = Os[v_304];
                if (v_276) {
                    v_306 = v_275 + 2u;
                    v_307 = v_306 + v_297;
                    v_308 = v_307 * 4u;
                    v_309 = v_308 >> 2u;
                    v_310 = as_type<uint>(v_303);
                    AS.data[v_309] = v_310;
                    v_311 = v_307 + 1u;
                    v_312 = v_311 * 4u;
                    v_313 = v_312 >> 2u;
                    v_314 = as_type<uint>(v_305);
                    AS.data[v_313] = v_314;
                } else {
                    if (bad) {
                        cond_3 = as_type<float>(2143289344u);
                    } else {
                        v_315 = v_255 == 0.0f;
                        if (v_315) {
                            if (v_33) {
                                cond_4 = 0.0f;
                            } else {
                                cond_4 = as_type<float>(2143289344u);
                            }
                            cond_5 = cond_4;
                        } else {
                            v_316 = v_303 / v_255;
                            cond_5 = v_316;
                        }
                        cond_3 = cond_5;
                    }
                    if (bad) {
                        cond_6 = as_type<float>(2143289344u);
                    } else {
                        v_317 = v_255 == 0.0f;
                        if (v_317) {
                            if (v_33) {
                                cond_7 = 0.0f;
                            } else {
                                cond_7 = as_type<float>(2143289344u);
                            }
                            cond_8 = cond_7;
                        } else {
                            v_318 = v_305 / v_255;
                            cond_8 = v_318;
                        }
                        cond_6 = cond_8;
                    }
                    v_319 = v_265 + v_297;
                    v_320 = v_319 >> 1u;
                    v_321 = v_320 * 4u;
                    v_322 = v_321 >> 2u;
                    while (true) {
                        while (true) {
                            v_323 = as_type<uint>(cond_3);
                            v_324 = v_323 >> 16u;
                            v_325 = v_324 & 32768u;
                            v_326 = v_323 & 2147483647u;
                            v_327 = v_326 > 2139095040u;
                            if (v_327) {
                                v_328 = v_325 | 32256u;
                                FloatToHalf_ret_1 = v_328;
                                break;
                            }
                            v_329 = v_326 >= 1199566848u;
                            if (v_329) {
                                v_330 = v_325 | 31744u;
                                FloatToHalf_ret_1 = v_330;
                                break;
                            }
                            v_331 = v_326 < 855638017u;
                            if (v_331) {
                                FloatToHalf_ret_1 = v_325;
                                break;
                            }
                            v_332 = v_326 >> 23u;
                            v_333 = v_332 < 113u;
                            if (v_333) {
                                v_334 = v_326 & 8388607u;
                                v_335 = v_334 | 8388608u;
                                v_336 = 126u - v_332;
                                v_337 = v_336 & 31u;
                                v_338 = v_335 >> ((v_337 & 31u));
                                v_339 = 1u << ((v_337 & 31u));
                                v_340 = v_339 - 1u;
                                v_341 = v_335 & v_340;
                                v_342 = v_336 - 1u;
                                v_343 = v_342 & 31u;
                                v_344 = 1u << ((v_343 & 31u));
                                v_345 = v_341 > v_344;
                                if (v_345) {
                                    sc_10 = v_345;
                                } else {
                                    v_346 = v_341 == v_344;
                                    if (v_346) {
                                        v_347 = v_338 & 1u;
                                        v_348 = v_347 != 0u;
                                        sc_11 = v_348;
                                    } else {
                                        sc_11 = v_346;
                                    }
                                    sc_10 = sc_11;
                                }
                                if (sc_10) {
                                    v_349 = v_338 + 1u;
                                    q_2 = v_349;
                                } else {
                                    q_2 = v_338;
                                }
                                v_350 = v_325 | q_2;
                                FloatToHalf_ret_1 = v_350;
                                break;
                            }
                            v_351 = v_326 & 8388607u;
                            v_352 = v_332 - 112u;
                            v_353 = v_352 << 10u;
                            v_354 = v_351 >> 13u;
                            v_355 = v_353 | v_354;
                            v_356 = v_351 & 8191u;
                            v_357 = v_356 > 4096u;
                            if (v_357) {
                                sc_12 = v_357;
                            } else {
                                v_358 = v_356 == 4096u;
                                if (v_358) {
                                    v_359 = v_355 & 1u;
                                    v_360 = v_359 != 0u;
                                    sc_13 = v_360;
                                } else {
                                    sc_13 = v_358;
                                }
                                sc_12 = sc_13;
                            }
                            if (sc_12) {
                                v_361 = v_355 + 1u;
                                q_3 = v_361;
                            } else {
                                q_3 = v_355;
                            }
                            v_362 = v_325 | q_3;
                            FloatToHalf_ret_1 = v_362;
                            break;
                        }
                        break;
                    }
                    while (true) {
                        while (true) {
                            v_363 = as_type<uint>(cond_6);
                            v_364 = v_363 >> 16u;
                            v_365 = v_364 & 32768u;
                            v_366 = v_363 & 2147483647u;
                            v_367 = v_366 > 2139095040u;
                            if (v_367) {
                                v_368 = v_365 | 32256u;
                                FloatToHalf_ret_2 = v_368;
                                break;
                            }
                            v_369 = v_366 >= 1199566848u;
                            if (v_369) {
                                v_370 = v_365 | 31744u;
                                FloatToHalf_ret_2 = v_370;
                                break;
                            }
                            v_371 = v_366 < 855638017u;
                            if (v_371) {
                                FloatToHalf_ret_2 = v_365;
                                break;
                            }
                            v_372 = v_366 >> 23u;
                            v_373 = v_372 < 113u;
                            if (v_373) {
                                v_374 = v_366 & 8388607u;
                                v_375 = v_374 | 8388608u;
                                v_376 = 126u - v_372;
                                v_377 = v_376 & 31u;
                                v_378 = v_375 >> ((v_377 & 31u));
                                v_379 = 1u << ((v_377 & 31u));
                                v_380 = v_379 - 1u;
                                v_381 = v_375 & v_380;
                                v_382 = v_376 - 1u;
                                v_383 = v_382 & 31u;
                                v_384 = 1u << ((v_383 & 31u));
                                v_385 = v_381 > v_384;
                                if (v_385) {
                                    sc_14 = v_385;
                                } else {
                                    v_386 = v_381 == v_384;
                                    if (v_386) {
                                        v_387 = v_378 & 1u;
                                        v_388 = v_387 != 0u;
                                        sc_15 = v_388;
                                    } else {
                                        sc_15 = v_386;
                                    }
                                    sc_14 = sc_15;
                                }
                                if (sc_14) {
                                    v_389 = v_378 + 1u;
                                    q_4 = v_389;
                                } else {
                                    q_4 = v_378;
                                }
                                v_390 = v_365 | q_4;
                                FloatToHalf_ret_2 = v_390;
                                break;
                            }
                            v_391 = v_366 & 8388607u;
                            v_392 = v_372 - 112u;
                            v_393 = v_392 << 10u;
                            v_394 = v_391 >> 13u;
                            v_395 = v_393 | v_394;
                            v_396 = v_391 & 8191u;
                            v_397 = v_396 > 4096u;
                            if (v_397) {
                                sc_16 = v_397;
                            } else {
                                v_398 = v_396 == 4096u;
                                if (v_398) {
                                    v_399 = v_395 & 1u;
                                    v_400 = v_399 != 0u;
                                    sc_17 = v_400;
                                } else {
                                    sc_17 = v_398;
                                }
                                sc_16 = sc_17;
                            }
                            if (sc_16) {
                                v_401 = v_395 + 1u;
                                q_5 = v_401;
                            } else {
                                q_5 = v_395;
                            }
                            v_402 = v_365 | q_5;
                            FloatToHalf_ret_2 = v_402;
                            break;
                        }
                        break;
                    }
                    v_403 = FloatToHalf_ret_2 << 16u;
                    v_404 = FloatToHalf_ret_1 | v_403;
                    AO.data[v_322] = v_404;
                }
                v_405 = e + 2u;
                e = v_405;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_406 = n + 1u;
            n = v_406;
        }
        break;
    }
    return;
}

