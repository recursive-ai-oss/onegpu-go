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
    half v_172;
    uint v_173;
    uint v_174;
    float v_175;
    float v_176;
    float lsum_3;
    uint v_177;
    bool v_178;
    CoopMatrix_half_16x16_A v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    CoopMatrix_half_16x16_B v_183;
    CoopMatrix_half_16x16_A v_184;
    CoopMatrix_half_16x16_B v_185;
    CoopMatrix_float_16x16_Acc v_186;
    CoopMatrix_float_16x16_Acc v_187;
    uint v_188;
    CoopMatrix_half_16x16_B v_189;
    CoopMatrix_half_16x16_A v_190;
    CoopMatrix_half_16x16_B v_191;
    CoopMatrix_float_16x16_Acc v_192;
    CoopMatrix_float_16x16_Acc v_193;
    uint v_194;
    CoopMatrix_half_16x16_B v_195;
    CoopMatrix_half_16x16_A v_196;
    CoopMatrix_half_16x16_B v_197;
    CoopMatrix_float_16x16_Acc v_198;
    CoopMatrix_float_16x16_Acc v_199;
    uint v_200;
    CoopMatrix_half_16x16_B v_201;
    CoopMatrix_half_16x16_A v_202;
    CoopMatrix_half_16x16_B v_203;
    CoopMatrix_float_16x16_Acc v_204;
    CoopMatrix_float_16x16_Acc v_205;
    uint v_206;
    bool v_207;
    uint v_208;
    float v_209;
    float v_210;
    uint cond;
    uint v_211;
    bool sc_3;
    bool v_212;
    uint v_213;
    bool v_214;
    bool sc_4;
    float rowMax_7;
    float rowMax_8;
    bool bad_5;
    uint v_215;
    uint v_216;
    float v_217;
    float v_218;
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
    bool v_240;
    bool sc_5;
    float cond_1;
    bool v_241;
    float cond_2;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint n;
    bool v_249;
    bool v_250;
    uint v_251;
    CoopMatrix_float_16x16_Acc v_252;
    bool v_253;
    uint v_254;
    CoopMatrix_float_16x16_Acc v_255;
    bool v_256;
    uint v_257;
    CoopMatrix_float_16x16_Acc v_258;
    bool v_259;
    uint v_260;
    CoopMatrix_float_16x16_Acc v_261;
    uint e;
    bool v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    float v_272;
    uint v_273;
    float v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    float cond_3;
    bool v_284;
    float cond_4;
    float cond_5;
    float v_285;
    float cond_6;
    bool v_286;
    float cond_7;
    float cond_8;
    float v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    bool v_296;
    uint v_297;
    uint FloatToHalf_ret;
    bool v_298;
    uint v_299;
    bool v_300;
    uint v_301;
    bool v_302;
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
    bool v_314;
    bool sc_6;
    bool v_315;
    uint v_316;
    bool v_317;
    bool sc_7;
    uint v_318;
    uint q;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    bool v_326;
    bool sc_8;
    bool v_327;
    uint v_328;
    bool v_329;
    bool sc_9;
    uint v_330;
    uint q_1;
    uint v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    bool v_336;
    uint v_337;
    uint FloatToHalf_ret_1;
    bool v_338;
    uint v_339;
    bool v_340;
    uint v_341;
    bool v_342;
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
    bool sc_10;
    bool v_355;
    uint v_356;
    bool v_357;
    bool sc_11;
    uint v_358;
    uint q_2;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    bool v_366;
    bool sc_12;
    bool v_367;
    uint v_368;
    bool v_369;
    bool sc_13;
    uint v_370;
    uint q_3;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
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
                        v_172 = half(p_3);
                        v_173 = v_39 * 24u;
                        v_174 = v_173 + j;
                        Ps[v_174] = v_172;
                        v_175 = float(v_172);
                        v_176 = lsum_2 + v_175;
                        lsum_3 = v_176;
                    } else {
                        lsum_3 = lsum_2;
                    }
                    v_177 = j + 2u;
                    rowMax_2 = rowMax_6;
                    bad_2 = bad_4;
                    lsum_2 = lsum_3;
                    j = v_177;
                }
                v_178 = pass == 1u;
                if (v_178) {
                    threadgroup_barrier(mem_flags::mem_threadgroup);
                    pa = coopZero_CoopMatrix_half_16x16_A();
                    for (uint i31 = 0; i31 < 2; i31++) {
                        for (uint j32 = 0; j32 < 2; j32++) {
                            simdgroup_load(v_179.t[i31 * 2 + j32], &(Ps[v_141]) + (i31 * 8) * 24u + j32 * 8, ulong(24u));
                        }
                    }
                    pa = v_179;
                    v = coopZero_CoopMatrix_half_16x16_B();
                    v_180 = ap.vrs;
                    v_181 = v_114 * v_180;
                    v_182 = v_71 + v_181;
                    for (uint i33 = 0; i33 < 2; i33++) {
                        for (uint j34 = 0; j34 < 2; j34++) {
                            simdgroup_load(v_183.t[i33 * 2 + j34], &(AV.data[v_182]) + (i33 * 8) * v_180 + j34 * 8, ulong(v_180));
                        }
                    }
                    v = v_183;
                    v_184 = pa;
                    v_185 = v;
                    v_186 = o0;
                    for (uint i35 = 0; i35 < 2; i35++) {
                        for (uint j36 = 0; j36 < 2; j36++) {
                            auto acc = v_186.t[i35 * 2 + j36];
                            for (uint k37 = 0; k37 < 2; k37++) simdgroup_multiply_accumulate(acc, v_184.t[i35 * 2 + k37], v_185.t[k37 * 2 + j36], acc);
                            v_187.t[i35 * 2 + j36] = acc;
                        }
                    }
                    o0 = v_187;
                    v_188 = v_182 + 16u;
                    for (uint i38 = 0; i38 < 2; i38++) {
                        for (uint j39 = 0; j39 < 2; j39++) {
                            simdgroup_load(v_189.t[i38 * 2 + j39], &(AV.data[v_188]) + (i38 * 8) * v_180 + j39 * 8, ulong(v_180));
                        }
                    }
                    v = v_189;
                    v_190 = pa;
                    v_191 = v;
                    v_192 = o1;
                    for (uint i40 = 0; i40 < 2; i40++) {
                        for (uint j41 = 0; j41 < 2; j41++) {
                            auto acc = v_192.t[i40 * 2 + j41];
                            for (uint k42 = 0; k42 < 2; k42++) simdgroup_multiply_accumulate(acc, v_190.t[i40 * 2 + k42], v_191.t[k42 * 2 + j41], acc);
                            v_193.t[i40 * 2 + j41] = acc;
                        }
                    }
                    o1 = v_193;
                    v_194 = v_182 + 32u;
                    for (uint i43 = 0; i43 < 2; i43++) {
                        for (uint j44 = 0; j44 < 2; j44++) {
                            simdgroup_load(v_195.t[i43 * 2 + j44], &(AV.data[v_194]) + (i43 * 8) * v_180 + j44 * 8, ulong(v_180));
                        }
                    }
                    v = v_195;
                    v_196 = pa;
                    v_197 = v;
                    v_198 = o2;
                    for (uint i45 = 0; i45 < 2; i45++) {
                        for (uint j46 = 0; j46 < 2; j46++) {
                            auto acc = v_198.t[i45 * 2 + j46];
                            for (uint k47 = 0; k47 < 2; k47++) simdgroup_multiply_accumulate(acc, v_196.t[i45 * 2 + k47], v_197.t[k47 * 2 + j46], acc);
                            v_199.t[i45 * 2 + j46] = acc;
                        }
                    }
                    o2 = v_199;
                    v_200 = v_182 + 48u;
                    for (uint i48 = 0; i48 < 2; i48++) {
                        for (uint j49 = 0; j49 < 2; j49++) {
                            simdgroup_load(v_201.t[i48 * 2 + j49], &(AV.data[v_200]) + (i48 * 8) * v_180 + j49 * 8, ulong(v_180));
                        }
                    }
                    v = v_201;
                    v_202 = pa;
                    v_203 = v;
                    v_204 = o3;
                    for (uint i50 = 0; i50 < 2; i50++) {
                        for (uint j51 = 0; j51 < 2; j51++) {
                            auto acc = v_204.t[i50 * 2 + j51];
                            for (uint k52 = 0; k52 < 2; k52++) simdgroup_multiply_accumulate(acc, v_202.t[i50 * 2 + k52], v_203.t[k52 * 2 + j51], acc);
                            v_205.t[i50 * 2 + j51] = acc;
                        }
                    }
                    o3 = v_205;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_206 = kt + 16u;
                rowMax_1 = rowMax_2;
                bad_1 = bad_2;
                lsum_1 = lsum_2;
                kt = v_206;
            }
            v_207 = pass == 0u;
            if (v_207) {
                v_208 = v_35 ^ 16u;
                v_209 = simd_shuffle(rowMax_1, ushort(v_208));
                v_210 = max(rowMax_1, v_209);
                if (bad_1) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_211 = simd_shuffle(cond, ushort(v_208));
                if (bad_1) {
                    sc_3 = bad_1;
                } else {
                    v_212 = v_211 != 0u;
                    sc_3 = v_212;
                }
                v_213 = as_type<uint>(v_210);
                v_214 = v_213 == 4286578688u;
                if (v_214) {
                    sc_4 = v_214;
                } else {
                    sc_4 = sc_3;
                }
                if (sc_4) {
                    rowMax_7 = 0.0f;
                } else {
                    rowMax_7 = v_210;
                }
                rowMax_8 = rowMax_7;
                bad_5 = sc_3;
            } else {
                rowMax_8 = rowMax_1;
                bad_5 = bad_1;
            }
            v_215 = pass + 1u;
            rowMax = rowMax_8;
            bad = bad_5;
            lsum = lsum_1;
            pass = v_215;
        }
        v_216 = v_35 ^ 16u;
        v_217 = simd_shuffle(lsum, ushort(v_216));
        v_218 = lsum + v_217;
        v_219 = ap.oo;
        v_220 = ap.obs;
        v_221 = v_20 * v_220;
        v_222 = v_219 + v_221;
        v_223 = ap.ohs;
        v_224 = v_17 * v_223;
        v_225 = v_222 + v_224;
        v_226 = ap.ors;
        v_227 = v_44 * v_226;
        v_228 = v_225 + v_227;
        v_229 = v_21 * v_19;
        v_230 = v_229 * v_16;
        v_231 = v_20 * v_16;
        v_232 = v_230 + v_231;
        v_233 = v_232 + v_17;
        v_234 = v_233 * v_10;
        v_235 = v_234 + v_44;
        v_236 = ap.hd;
        v_237 = v_236 + 2u;
        v_238 = v_235 * v_237;
        v_239 = v_24 > 1u;
        if (v_239) {
            v_240 = v_37 == 0u;
            sc_5 = v_240;
        } else {
            sc_5 = v_239;
        }
        if (sc_5) {
            if (bad) {
                cond_1 = as_type<float>(2143289344u);
            } else {
                v_241 = v_218 == 0.0f;
                if (v_241) {
                    cond_2 = as_type<float>(4286578688u);
                } else {
                    cond_2 = rowMax;
                }
                cond_1 = cond_2;
            }
            v_242 = v_238 * 4u;
            v_243 = v_242 >> 2u;
            v_244 = as_type<uint>(cond_1);
            AS.data[v_243] = v_244;
            v_245 = v_238 + 1u;
            v_246 = v_245 * 4u;
            v_247 = v_246 >> 2u;
            v_248 = as_type<uint>(v_218);
            AS.data[v_247] = v_248;
        }
        n = 0u;
        while (true) {
            v_249 = n < 4u;
            if (!(v_249)) {
                break;
            }
            v_250 = n == 0u;
            if (v_250) {
                v_251 = v_34 * 256u;
                v_252 = o0;
                for (uint i53 = 0; i53 < 2; i53++) {
                    for (uint j54 = 0; j54 < 2; j54++) {
                        simdgroup_store(v_252.t[i53 * 2 + j54], &(Os[v_251]) + (i53 * 8) * 16u + j54 * 8, ulong(16u));
                    }
                }
            }
            v_253 = n == 1u;
            if (v_253) {
                v_254 = v_34 * 256u;
                v_255 = o1;
                for (uint i55 = 0; i55 < 2; i55++) {
                    for (uint j56 = 0; j56 < 2; j56++) {
                        simdgroup_store(v_255.t[i55 * 2 + j56], &(Os[v_254]) + (i55 * 8) * 16u + j56 * 8, ulong(16u));
                    }
                }
            }
            v_256 = n == 2u;
            if (v_256) {
                v_257 = v_34 * 256u;
                v_258 = o2;
                for (uint i57 = 0; i57 < 2; i57++) {
                    for (uint j58 = 0; j58 < 2; j58++) {
                        simdgroup_store(v_258.t[i57 * 2 + j58], &(Os[v_257]) + (i57 * 8) * 16u + j58 * 8, ulong(16u));
                    }
                }
            }
            v_259 = n == 3u;
            if (v_259) {
                v_260 = v_34 * 256u;
                v_261 = o3;
                for (uint i59 = 0; i59 < 2; i59++) {
                    for (uint j60 = 0; j60 < 2; j60++) {
                        simdgroup_store(v_261.t[i59 * 2 + j60], &(Os[v_260]) + (i59 * 8) * 16u + j60 * 8, ulong(16u));
                    }
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            e = 0u;
            while (true) {
                v_262 = e < 8u;
                if (!(v_262)) {
                    break;
                }
                v_263 = n * 16u;
                v_264 = v_37 * 8u;
                v_265 = v_263 + v_264;
                v_266 = v_265 + e;
                v_267 = v_34 * 256u;
                v_268 = v_36 * 16u;
                v_269 = v_267 + v_268;
                v_270 = v_269 + v_264;
                v_271 = v_270 + e;
                v_272 = Os[v_271];
                v_273 = v_271 + 1u;
                v_274 = Os[v_273];
                if (v_239) {
                    v_275 = v_238 + 2u;
                    v_276 = v_275 + v_266;
                    v_277 = v_276 * 4u;
                    v_278 = v_277 >> 2u;
                    v_279 = as_type<uint>(v_272);
                    AS.data[v_278] = v_279;
                    v_280 = v_276 + 1u;
                    v_281 = v_280 * 4u;
                    v_282 = v_281 >> 2u;
                    v_283 = as_type<uint>(v_274);
                    AS.data[v_282] = v_283;
                } else {
                    if (bad) {
                        cond_3 = as_type<float>(2143289344u);
                    } else {
                        v_284 = v_218 == 0.0f;
                        if (v_284) {
                            if (v_33) {
                                cond_4 = 0.0f;
                            } else {
                                cond_4 = as_type<float>(2143289344u);
                            }
                            cond_5 = cond_4;
                        } else {
                            v_285 = v_272 / v_218;
                            cond_5 = v_285;
                        }
                        cond_3 = cond_5;
                    }
                    if (bad) {
                        cond_6 = as_type<float>(2143289344u);
                    } else {
                        v_286 = v_218 == 0.0f;
                        if (v_286) {
                            if (v_33) {
                                cond_7 = 0.0f;
                            } else {
                                cond_7 = as_type<float>(2143289344u);
                            }
                            cond_8 = cond_7;
                        } else {
                            v_287 = v_274 / v_218;
                            cond_8 = v_287;
                        }
                        cond_6 = cond_8;
                    }
                    v_288 = v_228 + v_266;
                    v_289 = v_288 >> 1u;
                    v_290 = v_289 * 4u;
                    v_291 = v_290 >> 2u;
                    while (true) {
                        while (true) {
                            v_292 = as_type<uint>(cond_3);
                            v_293 = v_292 >> 16u;
                            v_294 = v_293 & 32768u;
                            v_295 = v_292 & 2147483647u;
                            v_296 = v_295 > 2139095040u;
                            if (v_296) {
                                v_297 = v_294 | 32256u;
                                FloatToHalf_ret = v_297;
                                break;
                            }
                            v_298 = v_295 >= 1199566848u;
                            if (v_298) {
                                v_299 = v_294 | 31744u;
                                FloatToHalf_ret = v_299;
                                break;
                            }
                            v_300 = v_295 < 855638017u;
                            if (v_300) {
                                FloatToHalf_ret = v_294;
                                break;
                            }
                            v_301 = v_295 >> 23u;
                            v_302 = v_301 < 113u;
                            if (v_302) {
                                v_303 = v_295 & 8388607u;
                                v_304 = v_303 | 8388608u;
                                v_305 = 126u - v_301;
                                v_306 = v_305 & 31u;
                                v_307 = v_304 >> ((v_306 & 31u));
                                v_308 = 1u << ((v_306 & 31u));
                                v_309 = v_308 - 1u;
                                v_310 = v_304 & v_309;
                                v_311 = v_305 - 1u;
                                v_312 = v_311 & 31u;
                                v_313 = 1u << ((v_312 & 31u));
                                v_314 = v_310 > v_313;
                                if (v_314) {
                                    sc_6 = v_314;
                                } else {
                                    v_315 = v_310 == v_313;
                                    if (v_315) {
                                        v_316 = v_307 & 1u;
                                        v_317 = v_316 != 0u;
                                        sc_7 = v_317;
                                    } else {
                                        sc_7 = v_315;
                                    }
                                    sc_6 = sc_7;
                                }
                                if (sc_6) {
                                    v_318 = v_307 + 1u;
                                    q = v_318;
                                } else {
                                    q = v_307;
                                }
                                v_319 = v_294 | q;
                                FloatToHalf_ret = v_319;
                                break;
                            }
                            v_320 = v_295 & 8388607u;
                            v_321 = v_301 - 112u;
                            v_322 = v_321 << 10u;
                            v_323 = v_320 >> 13u;
                            v_324 = v_322 | v_323;
                            v_325 = v_320 & 8191u;
                            v_326 = v_325 > 4096u;
                            if (v_326) {
                                sc_8 = v_326;
                            } else {
                                v_327 = v_325 == 4096u;
                                if (v_327) {
                                    v_328 = v_324 & 1u;
                                    v_329 = v_328 != 0u;
                                    sc_9 = v_329;
                                } else {
                                    sc_9 = v_327;
                                }
                                sc_8 = sc_9;
                            }
                            if (sc_8) {
                                v_330 = v_324 + 1u;
                                q_1 = v_330;
                            } else {
                                q_1 = v_324;
                            }
                            v_331 = v_294 | q_1;
                            FloatToHalf_ret = v_331;
                            break;
                        }
                        break;
                    }
                    while (true) {
                        while (true) {
                            v_332 = as_type<uint>(cond_6);
                            v_333 = v_332 >> 16u;
                            v_334 = v_333 & 32768u;
                            v_335 = v_332 & 2147483647u;
                            v_336 = v_335 > 2139095040u;
                            if (v_336) {
                                v_337 = v_334 | 32256u;
                                FloatToHalf_ret_1 = v_337;
                                break;
                            }
                            v_338 = v_335 >= 1199566848u;
                            if (v_338) {
                                v_339 = v_334 | 31744u;
                                FloatToHalf_ret_1 = v_339;
                                break;
                            }
                            v_340 = v_335 < 855638017u;
                            if (v_340) {
                                FloatToHalf_ret_1 = v_334;
                                break;
                            }
                            v_341 = v_335 >> 23u;
                            v_342 = v_341 < 113u;
                            if (v_342) {
                                v_343 = v_335 & 8388607u;
                                v_344 = v_343 | 8388608u;
                                v_345 = 126u - v_341;
                                v_346 = v_345 & 31u;
                                v_347 = v_344 >> ((v_346 & 31u));
                                v_348 = 1u << ((v_346 & 31u));
                                v_349 = v_348 - 1u;
                                v_350 = v_344 & v_349;
                                v_351 = v_345 - 1u;
                                v_352 = v_351 & 31u;
                                v_353 = 1u << ((v_352 & 31u));
                                v_354 = v_350 > v_353;
                                if (v_354) {
                                    sc_10 = v_354;
                                } else {
                                    v_355 = v_350 == v_353;
                                    if (v_355) {
                                        v_356 = v_347 & 1u;
                                        v_357 = v_356 != 0u;
                                        sc_11 = v_357;
                                    } else {
                                        sc_11 = v_355;
                                    }
                                    sc_10 = sc_11;
                                }
                                if (sc_10) {
                                    v_358 = v_347 + 1u;
                                    q_2 = v_358;
                                } else {
                                    q_2 = v_347;
                                }
                                v_359 = v_334 | q_2;
                                FloatToHalf_ret_1 = v_359;
                                break;
                            }
                            v_360 = v_335 & 8388607u;
                            v_361 = v_341 - 112u;
                            v_362 = v_361 << 10u;
                            v_363 = v_360 >> 13u;
                            v_364 = v_362 | v_363;
                            v_365 = v_360 & 8191u;
                            v_366 = v_365 > 4096u;
                            if (v_366) {
                                sc_12 = v_366;
                            } else {
                                v_367 = v_365 == 4096u;
                                if (v_367) {
                                    v_368 = v_364 & 1u;
                                    v_369 = v_368 != 0u;
                                    sc_13 = v_369;
                                } else {
                                    sc_13 = v_367;
                                }
                                sc_12 = sc_13;
                            }
                            if (sc_12) {
                                v_370 = v_364 + 1u;
                                q_3 = v_370;
                            } else {
                                q_3 = v_364;
                            }
                            v_371 = v_334 | q_3;
                            FloatToHalf_ret_1 = v_371;
                            break;
                        }
                        break;
                    }
                    v_372 = FloatToHalf_ret_1 << 16u;
                    v_373 = FloatToHalf_ret | v_372;
                    AO.data[v_291] = v_373;
                }
                v_374 = e + 2u;
                e = v_374;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_375 = n + 1u;
            n = v_375;
        }
        break;
    }
    return;
}

