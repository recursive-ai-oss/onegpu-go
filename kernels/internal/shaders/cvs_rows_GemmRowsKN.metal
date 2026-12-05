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

kernel void GemmRowsKN(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(4)]],
    uint3 GemmRowsKN_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmRowsKN_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1024> Ps;
    thread uint3 GemmRowsKN_gid = uint3(GemmRowsKN_gid_in);
    thread uint3 GemmRowsKN_tid = uint3(GemmRowsKN_tid_in);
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
    uint v_27;
    uint v_28;
    bool v_29;
    float acc0;
    float acc1;
    float acc2;
    float acc3;
    uint k;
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
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    float v_44;
    bool v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    float v_52;
    float cond;
    bool v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    float v_60;
    float cond_1;
    bool v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    float v_68;
    float cond_2;
    uint v_69;
    bool v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    float v_75;
    float cond_3;
    float v_76;
    float v_77;
    bool v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    float v_85;
    float cond_4;
    float v_86;
    float v_87;
    bool v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    float v_96;
    float cond_5;
    float v_97;
    float v_98;
    bool v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    float v_107;
    float cond_6;
    float v_108;
    float v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    float v_114;
    float cond_7;
    float v_115;
    float v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    float v_123;
    float cond_8;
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
    float cond_9;
    float v_134;
    float v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    float v_143;
    float cond_10;
    float v_144;
    float v_145;
    float acc0_1;
    float acc1_1;
    float acc2_1;
    float acc3_1;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    float v_150;
    float cond_11;
    float v_151;
    float v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    float v_159;
    float cond_12;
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
    float cond_13;
    float v_170;
    float v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    float v_179;
    float cond_14;
    float v_180;
    float v_181;
    float acc0_2;
    float acc1_2;
    float acc2_2;
    float acc3_2;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    float v_186;
    float cond_15;
    float v_187;
    float v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    float v_195;
    float cond_16;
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
    float cond_17;
    float v_206;
    float v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    float v_215;
    float cond_18;
    float v_216;
    float v_217;
    float acc0_3;
    float acc1_3;
    float acc2_3;
    float acc3_3;
    uint v_218;
    uint v_219;
    float acc0_4;
    float acc1_4;
    float acc2_4;
    float acc3_4;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    bool v_229;
    bool sc;
    uint v_230;
    uint v_231;
    float v_232;
    float s;
    uint i;
    bool v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    float v_237;
    float v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    float v_248;
    float v_249;
    float v_250;
    bool v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    float v_255;
    float v_256;
    float v_257;
    float v_258;
    uint v_259;
    bool v_260;
    uint v_261;
    uint v_262;
    bool v_263;
    uint cond_19;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    float v_268;
    float v_269;
    float v_270;
    uint v_271;
    bool v_272;
    float v_273;
    float v_274;
    float ApplyUnary_ret;
    bool ApplyUnary_returned;
    uint v_275;
    uint v_276;
    float v_277;
    uint v_278;
    uint v_279;
    float v_280;
    float v_281;
    float v_282;
    float v_283;
    float v_284;
    float v_285;
    float v_286;
    float v_287;
    float v_288;
    float v_289;
    float v_290;
    float v_291;
    bool v_292;
    float v_293;
    float cond_20;
    uint v_294;
    uint v_295;
    bool v_296;
    uint v_297;
    bool v_298;
    bool sc_1;
    float cond_21;
    float v_299;
    bool v_300;
    bool v_301;
    float cond_22;
    float ErfF_ret;
    float v_302;
    float v_303;
    float t;
    float s_1;
    uint n;
    bool v_304;
    float s_2;
    float v_305;
    uint t_1;
    float v_306;
    float v_307;
    float v_308;
    float v_309;
    bool v_310;
    uint v_311;
    float v_312;
    float v_313;
    float v_314;
    float v_315;
    bool v_316;
    float v_317;
    float cond_23;
    float v_318;
    float v_319;
    float v_320;
    float v_321;
    uint v_322;
    uint v_323;
    bool v_324;
    uint v_325;
    bool v_326;
    bool sc_2;
    float cond_24;
    float v_327;
    float v_328;
    float v_329;
    bool v_330;
    bool v_331;
    float cond_25;
    float ErfF_ret_1;
    float v_332;
    float v_333;
    float t_2;
    float s_3;
    uint n_1;
    bool v_334;
    float s_4;
    float v_335;
    uint t_3;
    float v_336;
    float v_337;
    float v_338;
    float v_339;
    bool v_340;
    uint v_341;
    float v_342;
    float v_343;
    float v_344;
    float v_345;
    bool v_346;
    float v_347;
    float cond_26;
    float v_348;
    float v_349;
    float v_350;
    float v_351;
    float v_352;
    float v_353;
    float v_354;
    float v_355;
    float v_356;
    float v_357;
    float v_358;
    float v_359;
    float v_360;
    float v_361;
    float v_362;
    bool v_363;
    float v_364;
    float cond_27;
    uint v_365;
    uint v_366;
    bool v_367;
    uint v_368;
    bool v_369;
    bool sc_3;
    float cond_28;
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
    float v_380;
    float v_381;
    float v_382;
    float v_383;
    float v_384;
    float v_385;
    float v_386;
    float v_387;
    bool v_388;
    float cond_29;
    float v_389;
    float ApplyUnary_ret_1;
    float v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmRowsKN_gid;
    v_2 = GemmRowsKN_tid;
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
        v_13 = gp.split;
        v_14 = 256u / v_13;
        v_15 = v_2.x;
        v_16 = v_15 % v_13;
        v_17 = v_15 / v_13;
        v_18 = v_10 * v_13;
        v_19 = v_18 + v_16;
        v_20 = gp.oa;
        v_21 = gp.sa;
        v_22 = v_9 * v_21;
        v_23 = v_20 + v_22;
        v_24 = gp.ob;
        v_25 = gp.sb;
        v_26 = v_9 * v_25;
        v_27 = v_24 + v_26;
        v_28 = gp.n;
        v_29 = v_19 < v_28;
        if (v_29) {
            acc0 = 0.0f;
            acc1 = 0.0f;
            acc2 = 0.0f;
            acc3 = 0.0f;
            k = v_17;
            while (true) {
                v_30 = gp.k;
                v_31 = k < v_30;
                if (!(v_31)) {
                    break;
                }
                v_32 = k + v_14;
                v_33 = 2u * v_14;
                v_34 = k + v_33;
                v_35 = 3u * v_14;
                v_36 = k + v_35;
                v_37 = gp.ldb;
                v_38 = k * v_37;
                v_39 = v_27 + v_38;
                v_40 = v_39 + v_19;
                v_41 = v_40 * 4u;
                v_42 = v_41 >> 2u;
                v_43 = GB.data[v_42];
                v_44 = as_type<float>(v_43);
                v_45 = v_32 < v_30;
                if (v_45) {
                    v_46 = v_32 * v_37;
                    v_47 = v_27 + v_46;
                    v_48 = v_47 + v_19;
                    v_49 = v_48 * 4u;
                    v_50 = v_49 >> 2u;
                    v_51 = GB.data[v_50];
                    v_52 = as_type<float>(v_51);
                    cond = v_52;
                } else {
                    cond = 0.0f;
                }
                v_53 = v_34 < v_30;
                if (v_53) {
                    v_54 = v_34 * v_37;
                    v_55 = v_27 + v_54;
                    v_56 = v_55 + v_19;
                    v_57 = v_56 * 4u;
                    v_58 = v_57 >> 2u;
                    v_59 = GB.data[v_58];
                    v_60 = as_type<float>(v_59);
                    cond_1 = v_60;
                } else {
                    cond_1 = 0.0f;
                }
                v_61 = v_36 < v_30;
                if (v_61) {
                    v_62 = v_36 * v_37;
                    v_63 = v_27 + v_62;
                    v_64 = v_63 + v_19;
                    v_65 = v_64 * 4u;
                    v_66 = v_65 >> 2u;
                    v_67 = GB.data[v_66];
                    v_68 = as_type<float>(v_67);
                    cond_2 = v_68;
                } else {
                    cond_2 = 0.0f;
                }
                v_69 = gp.m;
                v_70 = 0u < v_69;
                if (v_70) {
                    v_71 = v_23 + k;
                    v_72 = v_71 * 4u;
                    v_73 = v_72 >> 2u;
                    v_74 = GA.data[v_73];
                    v_75 = as_type<float>(v_74);
                    cond_3 = v_75;
                } else {
                    cond_3 = 0.0f;
                }
                v_76 = cond_3 * v_44;
                v_77 = acc0 + v_76;
                v_78 = 1u < v_69;
                if (v_78) {
                    v_79 = gp.lda;
                    v_80 = v_23 + v_79;
                    v_81 = v_80 + k;
                    v_82 = v_81 * 4u;
                    v_83 = v_82 >> 2u;
                    v_84 = GA.data[v_83];
                    v_85 = as_type<float>(v_84);
                    cond_4 = v_85;
                } else {
                    cond_4 = 0.0f;
                }
                v_86 = cond_4 * v_44;
                v_87 = acc1 + v_86;
                v_88 = 2u < v_69;
                if (v_88) {
                    v_89 = gp.lda;
                    v_90 = 2u * v_89;
                    v_91 = v_23 + v_90;
                    v_92 = v_91 + k;
                    v_93 = v_92 * 4u;
                    v_94 = v_93 >> 2u;
                    v_95 = GA.data[v_94];
                    v_96 = as_type<float>(v_95);
                    cond_5 = v_96;
                } else {
                    cond_5 = 0.0f;
                }
                v_97 = cond_5 * v_44;
                v_98 = acc2 + v_97;
                v_99 = 3u < v_69;
                if (v_99) {
                    v_100 = gp.lda;
                    v_101 = 3u * v_100;
                    v_102 = v_23 + v_101;
                    v_103 = v_102 + k;
                    v_104 = v_103 * 4u;
                    v_105 = v_104 >> 2u;
                    v_106 = GA.data[v_105];
                    v_107 = as_type<float>(v_106);
                    cond_6 = v_107;
                } else {
                    cond_6 = 0.0f;
                }
                v_108 = cond_6 * v_44;
                v_109 = acc3 + v_108;
                if (v_45) {
                    if (v_70) {
                        v_110 = v_23 + v_32;
                        v_111 = v_110 * 4u;
                        v_112 = v_111 >> 2u;
                        v_113 = GA.data[v_112];
                        v_114 = as_type<float>(v_113);
                        cond_7 = v_114;
                    } else {
                        cond_7 = 0.0f;
                    }
                    v_115 = cond_7 * cond;
                    v_116 = v_77 + v_115;
                    if (v_78) {
                        v_117 = gp.lda;
                        v_118 = v_23 + v_117;
                        v_119 = v_118 + v_32;
                        v_120 = v_119 * 4u;
                        v_121 = v_120 >> 2u;
                        v_122 = GA.data[v_121];
                        v_123 = as_type<float>(v_122);
                        cond_8 = v_123;
                    } else {
                        cond_8 = 0.0f;
                    }
                    v_124 = cond_8 * cond;
                    v_125 = v_87 + v_124;
                    if (v_88) {
                        v_126 = gp.lda;
                        v_127 = 2u * v_126;
                        v_128 = v_23 + v_127;
                        v_129 = v_128 + v_32;
                        v_130 = v_129 * 4u;
                        v_131 = v_130 >> 2u;
                        v_132 = GA.data[v_131];
                        v_133 = as_type<float>(v_132);
                        cond_9 = v_133;
                    } else {
                        cond_9 = 0.0f;
                    }
                    v_134 = cond_9 * cond;
                    v_135 = v_98 + v_134;
                    if (v_99) {
                        v_136 = gp.lda;
                        v_137 = 3u * v_136;
                        v_138 = v_23 + v_137;
                        v_139 = v_138 + v_32;
                        v_140 = v_139 * 4u;
                        v_141 = v_140 >> 2u;
                        v_142 = GA.data[v_141];
                        v_143 = as_type<float>(v_142);
                        cond_10 = v_143;
                    } else {
                        cond_10 = 0.0f;
                    }
                    v_144 = cond_10 * cond;
                    v_145 = v_109 + v_144;
                    acc0_1 = v_116;
                    acc1_1 = v_125;
                    acc2_1 = v_135;
                    acc3_1 = v_145;
                } else {
                    acc0_1 = v_77;
                    acc1_1 = v_87;
                    acc2_1 = v_98;
                    acc3_1 = v_109;
                }
                if (v_53) {
                    if (v_70) {
                        v_146 = v_23 + v_34;
                        v_147 = v_146 * 4u;
                        v_148 = v_147 >> 2u;
                        v_149 = GA.data[v_148];
                        v_150 = as_type<float>(v_149);
                        cond_11 = v_150;
                    } else {
                        cond_11 = 0.0f;
                    }
                    v_151 = cond_11 * cond_1;
                    v_152 = acc0_1 + v_151;
                    if (v_78) {
                        v_153 = gp.lda;
                        v_154 = v_23 + v_153;
                        v_155 = v_154 + v_34;
                        v_156 = v_155 * 4u;
                        v_157 = v_156 >> 2u;
                        v_158 = GA.data[v_157];
                        v_159 = as_type<float>(v_158);
                        cond_12 = v_159;
                    } else {
                        cond_12 = 0.0f;
                    }
                    v_160 = cond_12 * cond_1;
                    v_161 = acc1_1 + v_160;
                    if (v_88) {
                        v_162 = gp.lda;
                        v_163 = 2u * v_162;
                        v_164 = v_23 + v_163;
                        v_165 = v_164 + v_34;
                        v_166 = v_165 * 4u;
                        v_167 = v_166 >> 2u;
                        v_168 = GA.data[v_167];
                        v_169 = as_type<float>(v_168);
                        cond_13 = v_169;
                    } else {
                        cond_13 = 0.0f;
                    }
                    v_170 = cond_13 * cond_1;
                    v_171 = acc2_1 + v_170;
                    if (v_99) {
                        v_172 = gp.lda;
                        v_173 = 3u * v_172;
                        v_174 = v_23 + v_173;
                        v_175 = v_174 + v_34;
                        v_176 = v_175 * 4u;
                        v_177 = v_176 >> 2u;
                        v_178 = GA.data[v_177];
                        v_179 = as_type<float>(v_178);
                        cond_14 = v_179;
                    } else {
                        cond_14 = 0.0f;
                    }
                    v_180 = cond_14 * cond_1;
                    v_181 = acc3_1 + v_180;
                    acc0_2 = v_152;
                    acc1_2 = v_161;
                    acc2_2 = v_171;
                    acc3_2 = v_181;
                } else {
                    acc0_2 = acc0_1;
                    acc1_2 = acc1_1;
                    acc2_2 = acc2_1;
                    acc3_2 = acc3_1;
                }
                if (v_61) {
                    if (v_70) {
                        v_182 = v_23 + v_36;
                        v_183 = v_182 * 4u;
                        v_184 = v_183 >> 2u;
                        v_185 = GA.data[v_184];
                        v_186 = as_type<float>(v_185);
                        cond_15 = v_186;
                    } else {
                        cond_15 = 0.0f;
                    }
                    v_187 = cond_15 * cond_2;
                    v_188 = acc0_2 + v_187;
                    if (v_78) {
                        v_189 = gp.lda;
                        v_190 = v_23 + v_189;
                        v_191 = v_190 + v_36;
                        v_192 = v_191 * 4u;
                        v_193 = v_192 >> 2u;
                        v_194 = GA.data[v_193];
                        v_195 = as_type<float>(v_194);
                        cond_16 = v_195;
                    } else {
                        cond_16 = 0.0f;
                    }
                    v_196 = cond_16 * cond_2;
                    v_197 = acc1_2 + v_196;
                    if (v_88) {
                        v_198 = gp.lda;
                        v_199 = 2u * v_198;
                        v_200 = v_23 + v_199;
                        v_201 = v_200 + v_36;
                        v_202 = v_201 * 4u;
                        v_203 = v_202 >> 2u;
                        v_204 = GA.data[v_203];
                        v_205 = as_type<float>(v_204);
                        cond_17 = v_205;
                    } else {
                        cond_17 = 0.0f;
                    }
                    v_206 = cond_17 * cond_2;
                    v_207 = acc2_2 + v_206;
                    if (v_99) {
                        v_208 = gp.lda;
                        v_209 = 3u * v_208;
                        v_210 = v_23 + v_209;
                        v_211 = v_210 + v_36;
                        v_212 = v_211 * 4u;
                        v_213 = v_212 >> 2u;
                        v_214 = GA.data[v_213];
                        v_215 = as_type<float>(v_214);
                        cond_18 = v_215;
                    } else {
                        cond_18 = 0.0f;
                    }
                    v_216 = cond_18 * cond_2;
                    v_217 = acc3_2 + v_216;
                    acc0_3 = v_188;
                    acc1_3 = v_197;
                    acc2_3 = v_207;
                    acc3_3 = v_217;
                } else {
                    acc0_3 = acc0_2;
                    acc1_3 = acc1_2;
                    acc2_3 = acc2_2;
                    acc3_3 = acc3_2;
                }
                v_218 = 4u * v_14;
                v_219 = k + v_218;
                acc0 = acc0_3;
                acc1 = acc1_3;
                acc2 = acc2_3;
                acc3 = acc3_3;
                k = v_219;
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
        v_220 = v_17 * v_13;
        v_221 = v_220 + v_16;
        Ps[v_221] = acc0_4;
        v_222 = 256u + v_220;
        v_223 = v_222 + v_16;
        Ps[v_223] = acc1_4;
        v_224 = 512u + v_220;
        v_225 = v_224 + v_16;
        Ps[v_225] = acc2_4;
        v_226 = 768u + v_220;
        v_227 = v_226 + v_16;
        Ps[v_227] = acc3_4;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_228 = gp.m;
        v_229 = v_17 < v_228;
        if (v_229) {
            sc = v_29;
        } else {
            sc = v_229;
        }
        if (sc) {
            v_230 = v_17 * 256u;
            v_231 = v_230 + v_16;
            v_232 = Ps[v_231];
            s = v_232;
            i = 1u;
            while (true) {
                v_233 = i < v_14;
                if (!(v_233)) {
                    break;
                }
                v_234 = i * v_13;
                v_235 = v_230 + v_234;
                v_236 = v_235 + v_16;
                v_237 = Ps[v_236];
                v_238 = s + v_237;
                v_239 = i + 1u;
                s = v_238;
                i = v_239;
            }
            v_240 = gp.oc;
            v_241 = gp.sc;
            v_242 = v_9 * v_241;
            v_243 = v_240 + v_242;
            v_244 = gp.ldc;
            v_245 = v_17 * v_244;
            v_246 = v_243 + v_245;
            v_247 = v_246 + v_19;
            v_248 = gp.alpha;
            v_249 = v_248 * s;
            v_250 = gp.beta;
            v_251 = v_250 != 0.0f;
            if (v_251) {
                v_252 = v_247 * 4u;
                v_253 = v_252 >> 2u;
                v_254 = GC.data[v_253];
                v_255 = as_type<float>(v_254);
                v_256 = v_250 * v_255;
                v_257 = v_249 + v_256;
                v_258 = v_257;
            } else {
                v_258 = v_249;
            }
            v_259 = gp.hasBias;
            v_260 = v_259 != 0u;
            if (v_260) {
                v_261 = gp.biasOff;
                v_262 = gp.biasRow;
                v_263 = v_262 != 0u;
                if (v_263) {
                    cond_19 = v_17;
                } else {
                    cond_19 = v_19;
                }
                v_264 = v_261 + cond_19;
                v_265 = v_264 * 4u;
                v_266 = v_265 >> 2u;
                v_267 = GBias.data[v_266];
                v_268 = as_type<float>(v_267);
                v_269 = v_258 + v_268;
                v_270 = v_269;
            } else {
                v_270 = v_258;
            }
            v_271 = gp.act;
            v_272 = v_271 != 255u;
            if (v_272) {
                v_273 = gp.p0;
                v_274 = gp.p1;
                while (true) {
                    switch (v_271) {
                    default:
                    {
                        ApplyUnary_ret = 0.0f;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_275 = as_type<uint>(v_270);
                        v_276 = v_275 ^ 2147483648u;
                        v_277 = as_type<float>(v_276);
                        ApplyUnary_ret = v_277;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_278 = as_type<uint>(v_270);
                        v_279 = v_278 & 2147483647u;
                        v_280 = as_type<float>(v_279);
                        ApplyUnary_ret = v_280;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_281 = sqrt(v_270);
                        ApplyUnary_ret = v_281;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_282 = 1.0f / v_270;
                        ApplyUnary_ret = v_282;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_283 = exp(v_270);
                        ApplyUnary_ret = v_283;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_284 = log(v_270);
                        ApplyUnary_ret = v_284;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_285 = abs(v_270);
                        v_286 = min(v_285, 20.0f);
                        v_287 = ((-2.0f)) * v_286;
                        v_288 = exp(v_287);
                        v_289 = 1.0f - v_288;
                        v_290 = 1.0f + v_288;
                        v_291 = v_289 / v_290;
                        v_292 = v_270 < 0.0f;
                        if (v_292) {
                            v_293 = -v_291;
                            cond_20 = v_293;
                        } else {
                            v_294 = as_type<uint>(v_270);
                            v_295 = v_294 & 2139095040u;
                            v_296 = v_295 == 2139095040u;
                            if (v_296) {
                                v_297 = v_294 & 8388607u;
                                v_298 = v_297 != 0u;
                                sc_1 = v_298;
                            } else {
                                sc_1 = v_296;
                            }
                            if (sc_1) {
                                cond_21 = v_270;
                            } else {
                                cond_21 = v_291;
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
                            v_299 = abs(v_270);
                            v_300 = v_299 >= 3.9f;
                            if (v_300) {
                                v_301 = v_270 < 0.0f;
                                if (v_301) {
                                    cond_22 = (-1.0f);
                                } else {
                                    cond_22 = 1.0f;
                                }
                                ErfF_ret = cond_22;
                                break;
                            }
                            v_302 = v_299 * v_299;
                            v_303 = 2.0f * v_302;
                            t = v_299;
                            s_1 = v_299;
                            n = 0u;
                            while (true) {
                                v_304 = n < 80u;
                                if (!(v_304)) {
                                    s_2 = s_1;
                                    break;
                                }
                                v_305 = t * v_303;
                                t_1 = n;
                                v_306 = kErfInv[t_1];
                                v_307 = v_305 * v_306;
                                v_308 = s_1 + v_307;
                                v_309 = v_308 * (1e-08f);
                                v_310 = v_307 < v_309;
                                if (v_310) {
                                    s_2 = v_308;
                                    break;
                                }
                                v_311 = n + 1u;
                                t = v_307;
                                s_1 = v_308;
                                n = v_311;
                            }
                            v_312 = -v_302;
                            v_313 = exp(v_312);
                            v_314 = 1.1283792f * v_313;
                            v_315 = v_314 * s_2;
                            v_316 = v_270 < 0.0f;
                            if (v_316) {
                                v_317 = -v_315;
                                cond_23 = v_317;
                            } else {
                                cond_23 = v_315;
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
                        v_318 = -v_270;
                        v_319 = exp(v_318);
                        v_320 = 1.0f + v_319;
                        v_321 = 1.0f / v_320;
                        ApplyUnary_ret = v_321;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_322 = as_type<uint>(v_270);
                        v_323 = v_322 & 2139095040u;
                        v_324 = v_323 == 2139095040u;
                        if (v_324) {
                            v_325 = v_322 & 8388607u;
                            v_326 = v_325 != 0u;
                            sc_2 = v_326;
                        } else {
                            sc_2 = v_324;
                        }
                        if (sc_2) {
                            cond_24 = v_270;
                        } else {
                            v_327 = max(v_270, 0.0f);
                            cond_24 = v_327;
                        }
                        ApplyUnary_ret = cond_24;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_328 = v_270 * 0.70710677f;
                        while (true) {
                            v_329 = abs(v_328);
                            v_330 = v_329 >= 3.9f;
                            if (v_330) {
                                v_331 = v_328 < 0.0f;
                                if (v_331) {
                                    cond_25 = (-1.0f);
                                } else {
                                    cond_25 = 1.0f;
                                }
                                ErfF_ret_1 = cond_25;
                                break;
                            }
                            v_332 = v_329 * v_329;
                            v_333 = 2.0f * v_332;
                            t_2 = v_329;
                            s_3 = v_329;
                            n_1 = 0u;
                            while (true) {
                                v_334 = n_1 < 80u;
                                if (!(v_334)) {
                                    s_4 = s_3;
                                    break;
                                }
                                v_335 = t_2 * v_333;
                                t_3 = n_1;
                                v_336 = kErfInv[t_3];
                                v_337 = v_335 * v_336;
                                v_338 = s_3 + v_337;
                                v_339 = v_338 * (1e-08f);
                                v_340 = v_337 < v_339;
                                if (v_340) {
                                    s_4 = v_338;
                                    break;
                                }
                                v_341 = n_1 + 1u;
                                t_2 = v_337;
                                s_3 = v_338;
                                n_1 = v_341;
                            }
                            v_342 = -v_332;
                            v_343 = exp(v_342);
                            v_344 = 1.1283792f * v_343;
                            v_345 = v_344 * s_4;
                            v_346 = v_328 < 0.0f;
                            if (v_346) {
                                v_347 = -v_345;
                                cond_26 = v_347;
                            } else {
                                cond_26 = v_345;
                            }
                            ErfF_ret_1 = cond_26;
                            break;
                        }
                        v_348 = 1.0f + ErfF_ret_1;
                        v_349 = v_270 * 0.5f;
                        v_350 = v_349 * v_348;
                        ApplyUnary_ret = v_350;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_351 = v_270 * v_270;
                        v_352 = v_351 * v_270;
                        v_353 = 0.044715f * v_352;
                        v_354 = v_270 + v_353;
                        v_355 = 0.7978846f * v_354;
                        v_356 = abs(v_355);
                        v_357 = min(v_356, 20.0f);
                        v_358 = ((-2.0f)) * v_357;
                        v_359 = exp(v_358);
                        v_360 = 1.0f - v_359;
                        v_361 = 1.0f + v_359;
                        v_362 = v_360 / v_361;
                        v_363 = v_355 < 0.0f;
                        if (v_363) {
                            v_364 = -v_362;
                            cond_27 = v_364;
                        } else {
                            v_365 = as_type<uint>(v_355);
                            v_366 = v_365 & 2139095040u;
                            v_367 = v_366 == 2139095040u;
                            if (v_367) {
                                v_368 = v_365 & 8388607u;
                                v_369 = v_368 != 0u;
                                sc_3 = v_369;
                            } else {
                                sc_3 = v_367;
                            }
                            if (sc_3) {
                                cond_28 = v_355;
                            } else {
                                cond_28 = v_362;
                            }
                            cond_27 = cond_28;
                        }
                        v_370 = 1.0f + cond_27;
                        v_371 = 0.5f * v_270;
                        v_372 = v_371 * v_370;
                        ApplyUnary_ret = v_372;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_373 = -v_270;
                        v_374 = exp(v_373);
                        v_375 = 1.0f + v_374;
                        v_376 = v_270 / v_375;
                        ApplyUnary_ret = v_376;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_377 = v_273 * v_270;
                        v_378 = v_377 + v_274;
                        v_379 = min(1.0f, v_378);
                        v_380 = max(0.0f, v_379);
                        ApplyUnary_ret = v_380;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_381 = precise::divide(v_270, 6.0f);
                        v_382 = v_381 + 0.5f;
                        v_383 = min(1.0f, v_382);
                        v_384 = max(0.0f, v_383);
                        v_385 = v_270 * v_384;
                        ApplyUnary_ret = v_385;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_386 = max(v_270, v_273);
                        v_387 = min(v_386, v_274);
                        ApplyUnary_ret = v_387;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_388 = v_270 >= 0.0f;
                        if (v_388) {
                            cond_29 = v_270;
                        } else {
                            v_389 = v_273 * v_270;
                            cond_29 = v_389;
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
                    ApplyUnary_ret_1 = v_270;
                    break;
                }
                v_390 = ApplyUnary_ret_1;
            } else {
                v_390 = v_270;
            }
            v_391 = v_247 * 4u;
            v_392 = v_391 >> 2u;
            v_393 = as_type<uint>(v_390);
            GC.data[v_392] = v_393;
        }
        break;
    }
    return;
}

