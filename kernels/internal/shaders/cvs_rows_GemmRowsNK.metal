// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct GemmParams_mem {
    uint ty;
    uint m;
    uint n;
    uint k;
    uint batch;
    uint flags;
    float alpha;
    float beta;
    uint lda;
    uint ldb;
    uint ldc;
    uint oa;
    uint ob;
    uint oc;
    uint sa;
    uint sb;
    uint sc;
    uint hasBias;
    uint biasOff;
    uint biasRow;
    uint act;
    float p0;
    float p1;
    uint gridX;
    uint tilesM;
    uint tilesN;
    uint split;
    uint range;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(GemmParams_mem) == 112, "GemmParams_mem size");
static_assert(__builtin_offsetof(GemmParams_mem, ty) == 0, "GemmParams_mem.ty offset");
static_assert(__builtin_offsetof(GemmParams_mem, m) == 4, "GemmParams_mem.m offset");
static_assert(__builtin_offsetof(GemmParams_mem, n) == 8, "GemmParams_mem.n offset");
static_assert(__builtin_offsetof(GemmParams_mem, k) == 12, "GemmParams_mem.k offset");
static_assert(__builtin_offsetof(GemmParams_mem, batch) == 16, "GemmParams_mem.batch offset");
static_assert(__builtin_offsetof(GemmParams_mem, flags) == 20, "GemmParams_mem.flags offset");
static_assert(__builtin_offsetof(GemmParams_mem, alpha) == 24, "GemmParams_mem.alpha offset");
static_assert(__builtin_offsetof(GemmParams_mem, beta) == 28, "GemmParams_mem.beta offset");
static_assert(__builtin_offsetof(GemmParams_mem, lda) == 32, "GemmParams_mem.lda offset");
static_assert(__builtin_offsetof(GemmParams_mem, ldb) == 36, "GemmParams_mem.ldb offset");
static_assert(__builtin_offsetof(GemmParams_mem, ldc) == 40, "GemmParams_mem.ldc offset");
static_assert(__builtin_offsetof(GemmParams_mem, oa) == 44, "GemmParams_mem.oa offset");
static_assert(__builtin_offsetof(GemmParams_mem, ob) == 48, "GemmParams_mem.ob offset");
static_assert(__builtin_offsetof(GemmParams_mem, oc) == 52, "GemmParams_mem.oc offset");
static_assert(__builtin_offsetof(GemmParams_mem, sa) == 56, "GemmParams_mem.sa offset");
static_assert(__builtin_offsetof(GemmParams_mem, sb) == 60, "GemmParams_mem.sb offset");
static_assert(__builtin_offsetof(GemmParams_mem, sc) == 64, "GemmParams_mem.sc offset");
static_assert(__builtin_offsetof(GemmParams_mem, hasBias) == 68, "GemmParams_mem.hasBias offset");
static_assert(__builtin_offsetof(GemmParams_mem, biasOff) == 72, "GemmParams_mem.biasOff offset");
static_assert(__builtin_offsetof(GemmParams_mem, biasRow) == 76, "GemmParams_mem.biasRow offset");
static_assert(__builtin_offsetof(GemmParams_mem, act) == 80, "GemmParams_mem.act offset");
static_assert(__builtin_offsetof(GemmParams_mem, p0) == 84, "GemmParams_mem.p0 offset");
static_assert(__builtin_offsetof(GemmParams_mem, p1) == 88, "GemmParams_mem.p1 offset");
static_assert(__builtin_offsetof(GemmParams_mem, gridX) == 92, "GemmParams_mem.gridX offset");
static_assert(__builtin_offsetof(GemmParams_mem, tilesM) == 96, "GemmParams_mem.tilesM offset");
static_assert(__builtin_offsetof(GemmParams_mem, tilesN) == 100, "GemmParams_mem.tilesN offset");
static_assert(__builtin_offsetof(GemmParams_mem, split) == 104, "GemmParams_mem.split offset");
static_assert(__builtin_offsetof(GemmParams_mem, range) == 108, "GemmParams_mem.range offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void GemmRowsNK(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(4)]],
    uint3 GemmRowsNK_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmRowsNK_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1024> Ps;
    thread uint3 GemmRowsNK_gid = uint3(GemmRowsNK_gid_in);
    thread uint3 GemmRowsNK_tid = uint3(GemmRowsNK_tid_in);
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
    bool v_12;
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
    uint v_25;
    uint v_26;
    bool v_27;
    float acc0;
    float acc1;
    float acc2;
    float acc3;
    uint k;
    uint v_28;
    bool v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    float v_40;
    bool v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    float v_46;
    float cond;
    bool v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    float v_52;
    float cond_1;
    bool v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    float v_58;
    float cond_2;
    uint v_59;
    bool v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    float v_65;
    float cond_3;
    float v_66;
    float v_67;
    bool v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    float v_75;
    float cond_4;
    float v_76;
    float v_77;
    bool v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    float v_86;
    float cond_5;
    float v_87;
    float v_88;
    bool v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    float v_97;
    float cond_6;
    float v_98;
    float v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    float v_104;
    float cond_7;
    float v_105;
    float v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    float v_113;
    float cond_8;
    float v_114;
    float v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    float v_123;
    float cond_9;
    float v_124;
    float v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    float v_133;
    float cond_10;
    float v_134;
    float v_135;
    float acc0_1;
    float acc1_1;
    float acc2_1;
    float acc3_1;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    float v_140;
    float cond_11;
    float v_141;
    float v_142;
    uint v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    float v_149;
    float cond_12;
    float v_150;
    float v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    float v_159;
    float cond_13;
    float v_160;
    float v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    float v_169;
    float cond_14;
    float v_170;
    float v_171;
    float acc0_2;
    float acc1_2;
    float acc2_2;
    float acc3_2;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    float v_176;
    float cond_15;
    float v_177;
    float v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    float v_185;
    float cond_16;
    float v_186;
    float v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    float v_195;
    float cond_17;
    float v_196;
    float v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    float v_205;
    float cond_18;
    float v_206;
    float v_207;
    float acc0_3;
    float acc1_3;
    float acc2_3;
    float acc3_3;
    uint v_208;
    float acc0_4;
    float acc1_4;
    float acc2_4;
    float acc3_4;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    bool v_221;
    bool v_222;
    bool sc;
    uint v_223;
    uint v_224;
    uint v_225;
    float v_226;
    float s;
    uint i;
    bool v_227;
    uint v_228;
    float v_229;
    float v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    float v_240;
    float v_241;
    float v_242;
    bool v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    float v_247;
    float v_248;
    float v_249;
    float v_250;
    uint v_251;
    bool v_252;
    uint v_253;
    uint v_254;
    bool v_255;
    uint cond_19;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    float v_260;
    float v_261;
    float v_262;
    uint v_263;
    bool v_264;
    float v_265;
    float v_266;
    float ApplyUnary_ret;
    bool ApplyUnary_returned;
    uint v_267;
    uint v_268;
    float v_269;
    uint v_270;
    uint v_271;
    float v_272;
    float v_273;
    float v_274;
    float v_275;
    float v_276;
    float v_277;
    float v_278;
    float v_279;
    float v_280;
    float v_281;
    float v_282;
    float v_283;
    bool v_284;
    float v_285;
    float cond_20;
    uint v_286;
    uint v_287;
    bool v_288;
    uint v_289;
    bool v_290;
    bool sc_1;
    float cond_21;
    float v_291;
    bool v_292;
    bool v_293;
    float cond_22;
    float ErfF_ret;
    float v_294;
    float v_295;
    float t;
    float s_1;
    uint n;
    bool v_296;
    float s_2;
    float v_297;
    uint t_1;
    float v_298;
    float v_299;
    float v_300;
    float v_301;
    bool v_302;
    uint v_303;
    float v_304;
    float v_305;
    float v_306;
    float v_307;
    bool v_308;
    float v_309;
    float cond_23;
    float v_310;
    float v_311;
    float v_312;
    float v_313;
    uint v_314;
    uint v_315;
    bool v_316;
    uint v_317;
    bool v_318;
    bool sc_2;
    float cond_24;
    float v_319;
    float v_320;
    float v_321;
    bool v_322;
    bool v_323;
    float cond_25;
    float ErfF_ret_1;
    float v_324;
    float v_325;
    float t_2;
    float s_3;
    uint n_1;
    bool v_326;
    float s_4;
    float v_327;
    uint t_3;
    float v_328;
    float v_329;
    float v_330;
    float v_331;
    bool v_332;
    uint v_333;
    float v_334;
    float v_335;
    float v_336;
    float v_337;
    bool v_338;
    float v_339;
    float cond_26;
    float v_340;
    float v_341;
    float v_342;
    float v_343;
    float v_344;
    float v_345;
    float v_346;
    float v_347;
    float v_348;
    float v_349;
    float v_350;
    float v_351;
    float v_352;
    float v_353;
    float v_354;
    bool v_355;
    float v_356;
    float cond_27;
    uint v_357;
    uint v_358;
    bool v_359;
    uint v_360;
    bool v_361;
    bool sc_3;
    float cond_28;
    float v_362;
    float v_363;
    float v_364;
    float v_365;
    float v_366;
    float v_367;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    float v_372;
    float v_373;
    float v_374;
    float v_375;
    float v_376;
    float v_377;
    float v_378;
    float v_379;
    bool v_380;
    float cond_29;
    float v_381;
    float ApplyUnary_ret_1;
    float v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmRowsNK_gid;
    v_2 = GemmRowsNK_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = gp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = gp.tilesN;
        v_9 = v_7 / v_8;
        v_10 = v_7 % v_8;
        v_11 = gp.batch;
        v_12 = v_9 >= v_11;
        if (v_12) {
            break;
        }
        v_13 = v_2.x;
        v_14 = v_13 % 32u;
        v_15 = v_13 / 32u;
        v_16 = v_10 * 8u;
        v_17 = v_16 + v_15;
        v_18 = gp.oa;
        v_19 = gp.sa;
        v_20 = v_9 * v_19;
        v_21 = v_18 + v_20;
        v_22 = gp.ob;
        v_23 = gp.sb;
        v_24 = v_9 * v_23;
        v_25 = v_22 + v_24;
        v_26 = gp.n;
        v_27 = v_17 < v_26;
        if (v_27) {
            acc0 = 0.0f;
            acc1 = 0.0f;
            acc2 = 0.0f;
            acc3 = 0.0f;
            k = v_14;
            while (true) {
                v_28 = gp.k;
                v_29 = k < v_28;
                if (!(v_29)) {
                    break;
                }
                v_30 = k + 32u;
                v_31 = k + 64u;
                v_32 = k + 96u;
                v_33 = gp.ldb;
                v_34 = v_17 * v_33;
                v_35 = v_25 + v_34;
                v_36 = v_35 + k;
                v_37 = v_36 * 4u;
                v_38 = v_37 >> 2u;
                v_39 = GB.data[v_38];
                v_40 = as_type<float>(v_39);
                v_41 = v_30 < v_28;
                if (v_41) {
                    v_42 = v_35 + v_30;
                    v_43 = v_42 * 4u;
                    v_44 = v_43 >> 2u;
                    v_45 = GB.data[v_44];
                    v_46 = as_type<float>(v_45);
                    cond = v_46;
                } else {
                    cond = 0.0f;
                }
                v_47 = v_31 < v_28;
                if (v_47) {
                    v_48 = v_35 + v_31;
                    v_49 = v_48 * 4u;
                    v_50 = v_49 >> 2u;
                    v_51 = GB.data[v_50];
                    v_52 = as_type<float>(v_51);
                    cond_1 = v_52;
                } else {
                    cond_1 = 0.0f;
                }
                v_53 = v_32 < v_28;
                if (v_53) {
                    v_54 = v_35 + v_32;
                    v_55 = v_54 * 4u;
                    v_56 = v_55 >> 2u;
                    v_57 = GB.data[v_56];
                    v_58 = as_type<float>(v_57);
                    cond_2 = v_58;
                } else {
                    cond_2 = 0.0f;
                }
                v_59 = gp.m;
                v_60 = 0u < v_59;
                if (v_60) {
                    v_61 = v_21 + k;
                    v_62 = v_61 * 4u;
                    v_63 = v_62 >> 2u;
                    v_64 = GA.data[v_63];
                    v_65 = as_type<float>(v_64);
                    cond_3 = v_65;
                } else {
                    cond_3 = 0.0f;
                }
                v_66 = cond_3 * v_40;
                v_67 = acc0 + v_66;
                v_68 = 1u < v_59;
                if (v_68) {
                    v_69 = gp.lda;
                    v_70 = v_21 + v_69;
                    v_71 = v_70 + k;
                    v_72 = v_71 * 4u;
                    v_73 = v_72 >> 2u;
                    v_74 = GA.data[v_73];
                    v_75 = as_type<float>(v_74);
                    cond_4 = v_75;
                } else {
                    cond_4 = 0.0f;
                }
                v_76 = cond_4 * v_40;
                v_77 = acc1 + v_76;
                v_78 = 2u < v_59;
                if (v_78) {
                    v_79 = gp.lda;
                    v_80 = 2u * v_79;
                    v_81 = v_21 + v_80;
                    v_82 = v_81 + k;
                    v_83 = v_82 * 4u;
                    v_84 = v_83 >> 2u;
                    v_85 = GA.data[v_84];
                    v_86 = as_type<float>(v_85);
                    cond_5 = v_86;
                } else {
                    cond_5 = 0.0f;
                }
                v_87 = cond_5 * v_40;
                v_88 = acc2 + v_87;
                v_89 = 3u < v_59;
                if (v_89) {
                    v_90 = gp.lda;
                    v_91 = 3u * v_90;
                    v_92 = v_21 + v_91;
                    v_93 = v_92 + k;
                    v_94 = v_93 * 4u;
                    v_95 = v_94 >> 2u;
                    v_96 = GA.data[v_95];
                    v_97 = as_type<float>(v_96);
                    cond_6 = v_97;
                } else {
                    cond_6 = 0.0f;
                }
                v_98 = cond_6 * v_40;
                v_99 = acc3 + v_98;
                if (v_41) {
                    if (v_60) {
                        v_100 = v_21 + v_30;
                        v_101 = v_100 * 4u;
                        v_102 = v_101 >> 2u;
                        v_103 = GA.data[v_102];
                        v_104 = as_type<float>(v_103);
                        cond_7 = v_104;
                    } else {
                        cond_7 = 0.0f;
                    }
                    v_105 = cond_7 * cond;
                    v_106 = v_67 + v_105;
                    if (v_68) {
                        v_107 = gp.lda;
                        v_108 = v_21 + v_107;
                        v_109 = v_108 + v_30;
                        v_110 = v_109 * 4u;
                        v_111 = v_110 >> 2u;
                        v_112 = GA.data[v_111];
                        v_113 = as_type<float>(v_112);
                        cond_8 = v_113;
                    } else {
                        cond_8 = 0.0f;
                    }
                    v_114 = cond_8 * cond;
                    v_115 = v_77 + v_114;
                    if (v_78) {
                        v_116 = gp.lda;
                        v_117 = 2u * v_116;
                        v_118 = v_21 + v_117;
                        v_119 = v_118 + v_30;
                        v_120 = v_119 * 4u;
                        v_121 = v_120 >> 2u;
                        v_122 = GA.data[v_121];
                        v_123 = as_type<float>(v_122);
                        cond_9 = v_123;
                    } else {
                        cond_9 = 0.0f;
                    }
                    v_124 = cond_9 * cond;
                    v_125 = v_88 + v_124;
                    if (v_89) {
                        v_126 = gp.lda;
                        v_127 = 3u * v_126;
                        v_128 = v_21 + v_127;
                        v_129 = v_128 + v_30;
                        v_130 = v_129 * 4u;
                        v_131 = v_130 >> 2u;
                        v_132 = GA.data[v_131];
                        v_133 = as_type<float>(v_132);
                        cond_10 = v_133;
                    } else {
                        cond_10 = 0.0f;
                    }
                    v_134 = cond_10 * cond;
                    v_135 = v_99 + v_134;
                    acc0_1 = v_106;
                    acc1_1 = v_115;
                    acc2_1 = v_125;
                    acc3_1 = v_135;
                } else {
                    acc0_1 = v_67;
                    acc1_1 = v_77;
                    acc2_1 = v_88;
                    acc3_1 = v_99;
                }
                if (v_47) {
                    if (v_60) {
                        v_136 = v_21 + v_31;
                        v_137 = v_136 * 4u;
                        v_138 = v_137 >> 2u;
                        v_139 = GA.data[v_138];
                        v_140 = as_type<float>(v_139);
                        cond_11 = v_140;
                    } else {
                        cond_11 = 0.0f;
                    }
                    v_141 = cond_11 * cond_1;
                    v_142 = acc0_1 + v_141;
                    if (v_68) {
                        v_143 = gp.lda;
                        v_144 = v_21 + v_143;
                        v_145 = v_144 + v_31;
                        v_146 = v_145 * 4u;
                        v_147 = v_146 >> 2u;
                        v_148 = GA.data[v_147];
                        v_149 = as_type<float>(v_148);
                        cond_12 = v_149;
                    } else {
                        cond_12 = 0.0f;
                    }
                    v_150 = cond_12 * cond_1;
                    v_151 = acc1_1 + v_150;
                    if (v_78) {
                        v_152 = gp.lda;
                        v_153 = 2u * v_152;
                        v_154 = v_21 + v_153;
                        v_155 = v_154 + v_31;
                        v_156 = v_155 * 4u;
                        v_157 = v_156 >> 2u;
                        v_158 = GA.data[v_157];
                        v_159 = as_type<float>(v_158);
                        cond_13 = v_159;
                    } else {
                        cond_13 = 0.0f;
                    }
                    v_160 = cond_13 * cond_1;
                    v_161 = acc2_1 + v_160;
                    if (v_89) {
                        v_162 = gp.lda;
                        v_163 = 3u * v_162;
                        v_164 = v_21 + v_163;
                        v_165 = v_164 + v_31;
                        v_166 = v_165 * 4u;
                        v_167 = v_166 >> 2u;
                        v_168 = GA.data[v_167];
                        v_169 = as_type<float>(v_168);
                        cond_14 = v_169;
                    } else {
                        cond_14 = 0.0f;
                    }
                    v_170 = cond_14 * cond_1;
                    v_171 = acc3_1 + v_170;
                    acc0_2 = v_142;
                    acc1_2 = v_151;
                    acc2_2 = v_161;
                    acc3_2 = v_171;
                } else {
                    acc0_2 = acc0_1;
                    acc1_2 = acc1_1;
                    acc2_2 = acc2_1;
                    acc3_2 = acc3_1;
                }
                if (v_53) {
                    if (v_60) {
                        v_172 = v_21 + v_32;
                        v_173 = v_172 * 4u;
                        v_174 = v_173 >> 2u;
                        v_175 = GA.data[v_174];
                        v_176 = as_type<float>(v_175);
                        cond_15 = v_176;
                    } else {
                        cond_15 = 0.0f;
                    }
                    v_177 = cond_15 * cond_2;
                    v_178 = acc0_2 + v_177;
                    if (v_68) {
                        v_179 = gp.lda;
                        v_180 = v_21 + v_179;
                        v_181 = v_180 + v_32;
                        v_182 = v_181 * 4u;
                        v_183 = v_182 >> 2u;
                        v_184 = GA.data[v_183];
                        v_185 = as_type<float>(v_184);
                        cond_16 = v_185;
                    } else {
                        cond_16 = 0.0f;
                    }
                    v_186 = cond_16 * cond_2;
                    v_187 = acc1_2 + v_186;
                    if (v_78) {
                        v_188 = gp.lda;
                        v_189 = 2u * v_188;
                        v_190 = v_21 + v_189;
                        v_191 = v_190 + v_32;
                        v_192 = v_191 * 4u;
                        v_193 = v_192 >> 2u;
                        v_194 = GA.data[v_193];
                        v_195 = as_type<float>(v_194);
                        cond_17 = v_195;
                    } else {
                        cond_17 = 0.0f;
                    }
                    v_196 = cond_17 * cond_2;
                    v_197 = acc2_2 + v_196;
                    if (v_89) {
                        v_198 = gp.lda;
                        v_199 = 3u * v_198;
                        v_200 = v_21 + v_199;
                        v_201 = v_200 + v_32;
                        v_202 = v_201 * 4u;
                        v_203 = v_202 >> 2u;
                        v_204 = GA.data[v_203];
                        v_205 = as_type<float>(v_204);
                        cond_18 = v_205;
                    } else {
                        cond_18 = 0.0f;
                    }
                    v_206 = cond_18 * cond_2;
                    v_207 = acc3_2 + v_206;
                    acc0_3 = v_178;
                    acc1_3 = v_187;
                    acc2_3 = v_197;
                    acc3_3 = v_207;
                } else {
                    acc0_3 = acc0_2;
                    acc1_3 = acc1_2;
                    acc2_3 = acc2_2;
                    acc3_3 = acc3_2;
                }
                v_208 = k + 128u;
                acc0 = acc0_3;
                acc1 = acc1_3;
                acc2 = acc2_3;
                acc3 = acc3_3;
                k = v_208;
            }
            acc0_4 = acc0;
            acc1_4 = acc1;
            acc2_4 = acc2;
            acc3_4 = acc3;
        } else {
            acc0_4 = 0.0f;
            acc1_4 = 0.0f;
            acc2_4 = 0.0f;
            acc3_4 = 0.0f;
        }
        v_209 = v_15 * 32u;
        v_210 = v_209 + v_14;
        Ps[v_210] = acc0_4;
        v_211 = 256u + v_209;
        v_212 = v_211 + v_14;
        Ps[v_212] = acc1_4;
        v_213 = 512u + v_209;
        v_214 = v_213 + v_14;
        Ps[v_214] = acc2_4;
        v_215 = 768u + v_209;
        v_216 = v_215 + v_14;
        Ps[v_216] = acc3_4;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_217 = v_13 / 8u;
        v_218 = v_13 % 8u;
        v_219 = v_16 + v_218;
        v_220 = gp.m;
        v_221 = v_217 < v_220;
        if (v_221) {
            v_222 = v_219 < v_26;
            sc = v_222;
        } else {
            sc = v_221;
        }
        if (sc) {
            v_223 = v_217 * 256u;
            v_224 = v_218 * 32u;
            v_225 = v_223 + v_224;
            v_226 = Ps[v_225];
            s = v_226;
            i = 1u;
            while (true) {
                v_227 = i < 32u;
                if (!(v_227)) {
                    break;
                }
                v_228 = v_225 + i;
                v_229 = Ps[v_228];
                v_230 = s + v_229;
                v_231 = i + 1u;
                s = v_230;
                i = v_231;
            }
            v_232 = gp.oc;
            v_233 = gp.sc;
            v_234 = v_9 * v_233;
            v_235 = v_232 + v_234;
            v_236 = gp.ldc;
            v_237 = v_217 * v_236;
            v_238 = v_235 + v_237;
            v_239 = v_238 + v_219;
            v_240 = gp.alpha;
            v_241 = v_240 * s;
            v_242 = gp.beta;
            v_243 = v_242 != 0.0f;
            if (v_243) {
                v_244 = v_239 * 4u;
                v_245 = v_244 >> 2u;
                v_246 = GC.data[v_245];
                v_247 = as_type<float>(v_246);
                v_248 = v_242 * v_247;
                v_249 = v_241 + v_248;
                v_250 = v_249;
            } else {
                v_250 = v_241;
            }
            v_251 = gp.hasBias;
            v_252 = v_251 != 0u;
            if (v_252) {
                v_253 = gp.biasOff;
                v_254 = gp.biasRow;
                v_255 = v_254 != 0u;
                if (v_255) {
                    cond_19 = v_217;
                } else {
                    cond_19 = v_219;
                }
                v_256 = v_253 + cond_19;
                v_257 = v_256 * 4u;
                v_258 = v_257 >> 2u;
                v_259 = GBias.data[v_258];
                v_260 = as_type<float>(v_259);
                v_261 = v_250 + v_260;
                v_262 = v_261;
            } else {
                v_262 = v_250;
            }
            v_263 = gp.act;
            v_264 = v_263 != 255u;
            if (v_264) {
                v_265 = gp.p0;
                v_266 = gp.p1;
                while (true) {
                    switch (v_263) {
                    default:
                    {
                        ApplyUnary_ret = 0.0f;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_267 = as_type<uint>(v_262);
                        v_268 = v_267 ^ 2147483648u;
                        v_269 = as_type<float>(v_268);
                        ApplyUnary_ret = v_269;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_270 = as_type<uint>(v_262);
                        v_271 = v_270 & 2147483647u;
                        v_272 = as_type<float>(v_271);
                        ApplyUnary_ret = v_272;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_273 = sqrt(v_262);
                        ApplyUnary_ret = v_273;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_274 = 1.0f / v_262;
                        ApplyUnary_ret = v_274;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_275 = exp(v_262);
                        ApplyUnary_ret = v_275;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_276 = log(v_262);
                        ApplyUnary_ret = v_276;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_277 = abs(v_262);
                        v_278 = min(v_277, 20.0f);
                        v_279 = ((-2.0f)) * v_278;
                        v_280 = exp(v_279);
                        v_281 = 1.0f - v_280;
                        v_282 = 1.0f + v_280;
                        v_283 = v_281 / v_282;
                        v_284 = v_262 < 0.0f;
                        if (v_284) {
                            v_285 = -v_283;
                            cond_20 = v_285;
                        } else {
                            v_286 = as_type<uint>(v_262);
                            v_287 = v_286 & 2139095040u;
                            v_288 = v_287 == 2139095040u;
                            if (v_288) {
                                v_289 = v_286 & 8388607u;
                                v_290 = v_289 != 0u;
                                sc_1 = v_290;
                            } else {
                                sc_1 = v_288;
                            }
                            if (sc_1) {
                                cond_21 = v_262;
                            } else {
                                cond_21 = v_283;
                            }
                            cond_20 = cond_21;
                        }
                        ApplyUnary_ret = cond_20;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_291 = abs(v_262);
                            v_292 = v_291 >= 3.9f;
                            if (v_292) {
                                v_293 = v_262 < 0.0f;
                                if (v_293) {
                                    cond_22 = (-1.0f);
                                } else {
                                    cond_22 = 1.0f;
                                }
                                ErfF_ret = cond_22;
                                break;
                            }
                            v_294 = v_291 * v_291;
                            v_295 = 2.0f * v_294;
                            t = v_291;
                            s_1 = v_291;
                            n = 0u;
                            while (true) {
                                v_296 = n < 80u;
                                if (!(v_296)) {
                                    s_2 = s_1;
                                    break;
                                }
                                v_297 = t * v_295;
                                t_1 = n;
                                v_298 = kErfInv[t_1];
                                v_299 = v_297 * v_298;
                                v_300 = s_1 + v_299;
                                v_301 = v_300 * (1e-08f);
                                v_302 = v_299 < v_301;
                                if (v_302) {
                                    s_2 = v_300;
                                    break;
                                }
                                v_303 = n + 1u;
                                t = v_299;
                                s_1 = v_300;
                                n = v_303;
                            }
                            v_304 = -v_294;
                            v_305 = exp(v_304);
                            v_306 = 1.1283792f * v_305;
                            v_307 = v_306 * s_2;
                            v_308 = v_262 < 0.0f;
                            if (v_308) {
                                v_309 = -v_307;
                                cond_23 = v_309;
                            } else {
                                cond_23 = v_307;
                            }
                            ErfF_ret = cond_23;
                            break;
                        }
                        ApplyUnary_ret = ErfF_ret;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 9u:
                    {
                        v_310 = -v_262;
                        v_311 = exp(v_310);
                        v_312 = 1.0f + v_311;
                        v_313 = 1.0f / v_312;
                        ApplyUnary_ret = v_313;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_314 = as_type<uint>(v_262);
                        v_315 = v_314 & 2139095040u;
                        v_316 = v_315 == 2139095040u;
                        if (v_316) {
                            v_317 = v_314 & 8388607u;
                            v_318 = v_317 != 0u;
                            sc_2 = v_318;
                        } else {
                            sc_2 = v_316;
                        }
                        if (sc_2) {
                            cond_24 = v_262;
                        } else {
                            v_319 = max(v_262, 0.0f);
                            cond_24 = v_319;
                        }
                        ApplyUnary_ret = cond_24;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_320 = v_262 * 0.70710677f;
                        while (true) {
                            v_321 = abs(v_320);
                            v_322 = v_321 >= 3.9f;
                            if (v_322) {
                                v_323 = v_320 < 0.0f;
                                if (v_323) {
                                    cond_25 = (-1.0f);
                                } else {
                                    cond_25 = 1.0f;
                                }
                                ErfF_ret_1 = cond_25;
                                break;
                            }
                            v_324 = v_321 * v_321;
                            v_325 = 2.0f * v_324;
                            t_2 = v_321;
                            s_3 = v_321;
                            n_1 = 0u;
                            while (true) {
                                v_326 = n_1 < 80u;
                                if (!(v_326)) {
                                    s_4 = s_3;
                                    break;
                                }
                                v_327 = t_2 * v_325;
                                t_3 = n_1;
                                v_328 = kErfInv[t_3];
                                v_329 = v_327 * v_328;
                                v_330 = s_3 + v_329;
                                v_331 = v_330 * (1e-08f);
                                v_332 = v_329 < v_331;
                                if (v_332) {
                                    s_4 = v_330;
                                    break;
                                }
                                v_333 = n_1 + 1u;
                                t_2 = v_329;
                                s_3 = v_330;
                                n_1 = v_333;
                            }
                            v_334 = -v_324;
                            v_335 = exp(v_334);
                            v_336 = 1.1283792f * v_335;
                            v_337 = v_336 * s_4;
                            v_338 = v_320 < 0.0f;
                            if (v_338) {
                                v_339 = -v_337;
                                cond_26 = v_339;
                            } else {
                                cond_26 = v_337;
                            }
                            ErfF_ret_1 = cond_26;
                            break;
                        }
                        v_340 = 1.0f + ErfF_ret_1;
                        v_341 = v_262 * 0.5f;
                        v_342 = v_341 * v_340;
                        ApplyUnary_ret = v_342;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_343 = v_262 * v_262;
                        v_344 = v_343 * v_262;
                        v_345 = 0.044715f * v_344;
                        v_346 = v_262 + v_345;
                        v_347 = 0.7978846f * v_346;
                        v_348 = abs(v_347);
                        v_349 = min(v_348, 20.0f);
                        v_350 = ((-2.0f)) * v_349;
                        v_351 = exp(v_350);
                        v_352 = 1.0f - v_351;
                        v_353 = 1.0f + v_351;
                        v_354 = v_352 / v_353;
                        v_355 = v_347 < 0.0f;
                        if (v_355) {
                            v_356 = -v_354;
                            cond_27 = v_356;
                        } else {
                            v_357 = as_type<uint>(v_347);
                            v_358 = v_357 & 2139095040u;
                            v_359 = v_358 == 2139095040u;
                            if (v_359) {
                                v_360 = v_357 & 8388607u;
                                v_361 = v_360 != 0u;
                                sc_3 = v_361;
                            } else {
                                sc_3 = v_359;
                            }
                            if (sc_3) {
                                cond_28 = v_347;
                            } else {
                                cond_28 = v_354;
                            }
                            cond_27 = cond_28;
                        }
                        v_362 = 1.0f + cond_27;
                        v_363 = 0.5f * v_262;
                        v_364 = v_363 * v_362;
                        ApplyUnary_ret = v_364;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_365 = -v_262;
                        v_366 = exp(v_365);
                        v_367 = 1.0f + v_366;
                        v_368 = v_262 / v_367;
                        ApplyUnary_ret = v_368;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_369 = v_265 * v_262;
                        v_370 = v_369 + v_266;
                        v_371 = min(1.0f, v_370);
                        v_372 = max(0.0f, v_371);
                        ApplyUnary_ret = v_372;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_373 = precise::divide(v_262, 6.0f);
                        v_374 = v_373 + 0.5f;
                        v_375 = min(1.0f, v_374);
                        v_376 = max(0.0f, v_375);
                        v_377 = v_262 * v_376;
                        ApplyUnary_ret = v_377;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_378 = max(v_262, v_265);
                        v_379 = min(v_378, v_266);
                        ApplyUnary_ret = v_379;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_380 = v_262 >= 0.0f;
                        if (v_380) {
                            cond_29 = v_262;
                        } else {
                            v_381 = v_265 * v_262;
                            cond_29 = v_381;
                        }
                        ApplyUnary_ret = cond_29;
                        ApplyUnary_returned = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned) {
                        ApplyUnary_ret_1 = ApplyUnary_ret;
                        break;
                    }
                    ApplyUnary_ret_1 = v_262;
                    break;
                }
                v_382 = ApplyUnary_ret_1;
            } else {
                v_382 = v_262;
            }
            v_383 = v_239 * 4u;
            v_384 = v_383 >> 2u;
            v_385 = as_type<uint>(v_382);
            GC.data[v_384] = v_385;
        }
        break;
    }
    return;
}

