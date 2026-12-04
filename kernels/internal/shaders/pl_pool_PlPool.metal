// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct PoolParams_mem {
    uint n;
    uint t;
    uint kind;
    uint gridX;
    uint c;
    uint h;
    uint w;
    uint kh;
    uint kw;
    uint sh;
    uint sw;
    uint dh;
    uint dw;
    uint pt;
    uint pl;
    uint pb;
    uint pr;
    uint oh;
    uint ow;
    uint xoff;
    uint ooff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(PoolParams_mem) == 84, "PoolParams_mem size");
static_assert(__builtin_offsetof(PoolParams_mem, n) == 0, "PoolParams_mem.n offset");
static_assert(__builtin_offsetof(PoolParams_mem, t) == 4, "PoolParams_mem.t offset");
static_assert(__builtin_offsetof(PoolParams_mem, kind) == 8, "PoolParams_mem.kind offset");
static_assert(__builtin_offsetof(PoolParams_mem, gridX) == 12, "PoolParams_mem.gridX offset");
static_assert(__builtin_offsetof(PoolParams_mem, c) == 16, "PoolParams_mem.c offset");
static_assert(__builtin_offsetof(PoolParams_mem, h) == 20, "PoolParams_mem.h offset");
static_assert(__builtin_offsetof(PoolParams_mem, w) == 24, "PoolParams_mem.w offset");
static_assert(__builtin_offsetof(PoolParams_mem, kh) == 28, "PoolParams_mem.kh offset");
static_assert(__builtin_offsetof(PoolParams_mem, kw) == 32, "PoolParams_mem.kw offset");
static_assert(__builtin_offsetof(PoolParams_mem, sh) == 36, "PoolParams_mem.sh offset");
static_assert(__builtin_offsetof(PoolParams_mem, sw) == 40, "PoolParams_mem.sw offset");
static_assert(__builtin_offsetof(PoolParams_mem, dh) == 44, "PoolParams_mem.dh offset");
static_assert(__builtin_offsetof(PoolParams_mem, dw) == 48, "PoolParams_mem.dw offset");
static_assert(__builtin_offsetof(PoolParams_mem, pt) == 52, "PoolParams_mem.pt offset");
static_assert(__builtin_offsetof(PoolParams_mem, pl) == 56, "PoolParams_mem.pl offset");
static_assert(__builtin_offsetof(PoolParams_mem, pb) == 60, "PoolParams_mem.pb offset");
static_assert(__builtin_offsetof(PoolParams_mem, pr) == 64, "PoolParams_mem.pr offset");
static_assert(__builtin_offsetof(PoolParams_mem, oh) == 68, "PoolParams_mem.oh offset");
static_assert(__builtin_offsetof(PoolParams_mem, ow) == 72, "PoolParams_mem.ow offset");
static_assert(__builtin_offsetof(PoolParams_mem, xoff) == 76, "PoolParams_mem.xoff offset");
static_assert(__builtin_offsetof(PoolParams_mem, ooff) == 80, "PoolParams_mem.ooff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void PlPool(
    constant PoolParams_mem& pp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& PX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& PO [[buffer(2)]],
    uint3 PlPool_gid_in [[threadgroup_position_in_grid]],
    uint3 PlPool_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 PlPool_gid = uint3(PlPool_gid_in);
    thread uint3 PlPool_tid = uint3(PlPool_tid_in);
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
    bool v_14;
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
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    int v_33;
    uint v_34;
    int v_35;
    int v_36;
    uint v_37;
    uint v_38;
    int v_39;
    uint v_40;
    int v_41;
    int v_42;
    float best;
    bool seen;
    bool allNaN;
    float sum;
    uint inside;
    uint padded;
    uint ky;
    uint v_43;
    bool v_44;
    uint v_45;
    uint v_46;
    int v_47;
    int v_48;
    int v_49;
    bool v_50;
    uint v_51;
    uint v_52;
    int v_53;
    bool v_54;
    bool sc;
    bool v_55;
    int v_56;
    bool v_57;
    bool sc_1;
    float best_1;
    bool seen_1;
    bool allNaN_1;
    float sum_1;
    uint inside_1;
    uint padded_1;
    uint kx;
    uint v_58;
    bool v_59;
    uint v_60;
    uint v_61;
    int v_62;
    int v_63;
    int v_64;
    bool v_65;
    bool sc_2;
    uint v_66;
    uint v_67;
    int v_68;
    bool v_69;
    bool sc_3;
    uint v_70;
    uint padded_2;
    bool v_71;
    bool sc_4;
    bool v_72;
    bool sc_5;
    int v_73;
    bool v_74;
    float best_2;
    bool seen_2;
    bool allNaN_2;
    float sum_2;
    uint inside_2;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    bool v_81;
    bool sc_6;
    bool v_82;
    uint TSize_ret;
    bool v_83;
    bool sc_7;
    bool v_84;
    bool v_85;
    bool v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint LoadBits_ret;
    bool v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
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
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    bool v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    float v_118;
    float HalfToFloat_ret;
    bool v_119;
    bool v_120;
    float v_121;
    float v_122;
    float v_123;
    uint v_124;
    uint v_125;
    float v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    float v_132;
    float BitsToFloat_ret;
    bool v_133;
    uint v_134;
    float v_135;
    float v_136;
    uint v_137;
    uint v_138;
    bool v_139;
    uint v_140;
    uint v_141;
    bool v_142;
    uint v_143;
    bool v_144;
    bool sc_8;
    bool v_145;
    bool v_146;
    bool sc_9;
    bool v_147;
    float best_3;
    float best_4;
    bool seen_3;
    bool allNaN_3;
    float best_5;
    bool seen_4;
    bool allNaN_4;
    float sum_3;
    float v_148;
    uint v_149;
    uint v_150;
    bool v_151;
    bool v_152;
    bool v_153;
    float cond;
    float OnePool_ret;
    bool v_154;
    uint cond_1;
    bool v_155;
    float v_156;
    float v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    bool v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint word;
    uint l;
    bool v_169;
    uint v_170;
    int v_171;
    int v_172;
    int v_173;
    bool v_174;
    bool sc_10;
    int v_175;
    bool v_176;
    uint word_1;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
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
    int v_193;
    uint v_194;
    int v_195;
    int v_196;
    uint v_197;
    uint v_198;
    int v_199;
    uint v_200;
    int v_201;
    int v_202;
    float best_6;
    bool seen_5;
    bool allNaN_5;
    float sum_4;
    uint inside_3;
    uint padded_3;
    uint ky_1;
    uint v_203;
    bool v_204;
    uint v_205;
    uint v_206;
    int v_207;
    int v_208;
    int v_209;
    bool v_210;
    uint v_211;
    uint v_212;
    int v_213;
    bool v_214;
    bool sc_11;
    bool v_215;
    int v_216;
    bool v_217;
    bool sc_12;
    float best_7;
    bool seen_6;
    bool allNaN_6;
    float sum_5;
    uint inside_4;
    uint padded_4;
    uint kx_1;
    uint v_218;
    bool v_219;
    uint v_220;
    uint v_221;
    int v_222;
    int v_223;
    int v_224;
    bool v_225;
    bool sc_13;
    uint v_226;
    uint v_227;
    int v_228;
    bool v_229;
    bool sc_14;
    uint v_230;
    uint padded_5;
    bool v_231;
    bool sc_15;
    bool v_232;
    bool sc_16;
    int v_233;
    bool v_234;
    float best_8;
    bool seen_7;
    bool allNaN_7;
    float sum_6;
    uint inside_5;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    bool v_241;
    bool sc_17;
    bool v_242;
    uint TSize_ret_1;
    bool v_243;
    bool sc_18;
    bool v_244;
    bool v_245;
    bool v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint LoadBits_ret_1;
    bool v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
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
    bool v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    float v_278;
    float HalfToFloat_ret_1;
    bool v_279;
    bool v_280;
    float v_281;
    float v_282;
    float v_283;
    uint v_284;
    uint v_285;
    float v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    float v_292;
    float BitsToFloat_ret_1;
    bool v_293;
    uint v_294;
    float v_295;
    float v_296;
    uint v_297;
    uint v_298;
    bool v_299;
    uint v_300;
    uint v_301;
    bool v_302;
    uint v_303;
    bool v_304;
    bool sc_19;
    bool v_305;
    bool v_306;
    bool sc_20;
    bool v_307;
    float best_9;
    float best_10;
    bool seen_8;
    bool allNaN_8;
    float best_11;
    bool seen_9;
    bool allNaN_9;
    float sum_7;
    float v_308;
    uint v_309;
    uint v_310;
    bool v_311;
    bool v_312;
    bool v_313;
    float cond_2;
    float OnePool_ret_1;
    bool v_314;
    uint cond_3;
    bool v_315;
    float v_316;
    float v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    bool v_322;
    uint v_323;
    uint FloatToHalf_ret;
    bool v_324;
    uint v_325;
    bool v_326;
    uint v_327;
    bool v_328;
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
    bool v_340;
    bool sc_21;
    bool v_341;
    uint v_342;
    bool v_343;
    bool sc_22;
    uint v_344;
    uint q;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    bool v_352;
    bool sc_23;
    bool v_353;
    uint v_354;
    bool v_355;
    bool sc_24;
    uint v_356;
    uint q_1;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = PlPool_gid;
    v_2 = PlPool_tid;
    while (true) {
        v_3 = pp.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = pp.t;
        v_12 = v_11 == 0u;
        if (v_12) {
            v_13 = pp.n;
            v_14 = v_10 >= v_13;
            if (v_14) {
                break;
            }
            v_15 = pp.ooff;
            v_16 = v_15 + v_10;
            v_17 = v_16 * 4u;
            v_18 = v_17 >> 2u;
            while (true) {
                v_19 = pp.ow;
                v_20 = v_10 % v_19;
                v_21 = v_10 / v_19;
                v_22 = pp.oh;
                v_23 = v_21 % v_22;
                v_24 = v_21 / v_22;
                v_25 = pp.xoff;
                v_26 = pp.h;
                v_27 = v_24 * v_26;
                v_28 = pp.w;
                v_29 = v_27 * v_28;
                v_30 = v_25 + v_29;
                v_31 = pp.sh;
                v_32 = v_23 * v_31;
                v_33 = int(v_32);
                v_34 = pp.pt;
                v_35 = int(v_34);
                v_36 = v_33 - v_35;
                v_37 = pp.sw;
                v_38 = v_20 * v_37;
                v_39 = int(v_38);
                v_40 = pp.pl;
                v_41 = int(v_40);
                v_42 = v_39 - v_41;
                best = (-3.4028235e+38f);
                seen = false;
                allNaN = true;
                sum = 0.0f;
                inside = 0u;
                padded = 0u;
                ky = 0u;
                while (true) {
                    v_43 = pp.kh;
                    v_44 = ky < v_43;
                    if (!(v_44)) {
                        break;
                    }
                    v_45 = pp.dh;
                    v_46 = ky * v_45;
                    v_47 = int(v_46);
                    v_48 = v_36 + v_47;
                    v_49 = -v_35;
                    v_50 = v_48 >= v_49;
                    if (v_50) {
                        v_51 = pp.pb;
                        v_52 = v_26 + v_51;
                        v_53 = int(v_52);
                        v_54 = v_48 < v_53;
                        sc = v_54;
                    } else {
                        sc = v_50;
                    }
                    v_55 = v_48 >= 0;
                    if (v_55) {
                        v_56 = int(v_26);
                        v_57 = v_48 < v_56;
                        sc_1 = v_57;
                    } else {
                        sc_1 = v_55;
                    }
                    best_1 = best;
                    seen_1 = seen;
                    allNaN_1 = allNaN;
                    sum_1 = sum;
                    inside_1 = inside;
                    padded_1 = padded;
                    kx = 0u;
                    while (true) {
                        v_58 = pp.kw;
                        v_59 = kx < v_58;
                        if (!(v_59)) {
                            break;
                        }
                        v_60 = pp.dw;
                        v_61 = kx * v_60;
                        v_62 = int(v_61);
                        v_63 = v_42 + v_62;
                        if (sc) {
                            v_64 = -v_41;
                            v_65 = v_63 >= v_64;
                            sc_2 = v_65;
                        } else {
                            sc_2 = sc;
                        }
                        if (sc_2) {
                            v_66 = pp.pr;
                            v_67 = v_28 + v_66;
                            v_68 = int(v_67);
                            v_69 = v_63 < v_68;
                            sc_3 = v_69;
                        } else {
                            sc_3 = sc_2;
                        }
                        if (sc_3) {
                            v_70 = padded_1 + 1u;
                            padded_2 = v_70;
                        } else {
                            padded_2 = padded_1;
                        }
                        v_71 = !sc_1;
                        if (v_71) {
                            sc_4 = v_71;
                        } else {
                            v_72 = v_63 < 0;
                            sc_4 = v_72;
                        }
                        if (sc_4) {
                            sc_5 = sc_4;
                        } else {
                            v_73 = int(v_28);
                            v_74 = v_63 >= v_73;
                            sc_5 = v_74;
                        }
                        if (sc_5) {
                            best_2 = best_1;
                            seen_2 = seen_1;
                            allNaN_2 = allNaN_1;
                            sum_2 = sum_1;
                            inside_2 = inside_1;
                            v_75 = kx + 1u;
                            best_1 = best_2;
                            seen_1 = seen_2;
                            allNaN_1 = allNaN_2;
                            sum_1 = sum_2;
                            inside_1 = inside_2;
                            padded_1 = padded_2;
                            kx = v_75;
                            continue;
                        }
                        v_76 = uint(v_48);
                        v_77 = v_76 * v_28;
                        v_78 = v_30 + v_77;
                        v_79 = uint(v_63);
                        v_80 = v_78 + v_79;
                        while (true) {
                            v_81 = v_11 == 1u;
                            if (v_81) {
                                sc_6 = v_81;
                            } else {
                                v_82 = v_11 == 2u;
                                sc_6 = v_82;
                            }
                            if (sc_6) {
                                TSize_ret = 2u;
                                break;
                            }
                            v_83 = v_11 == 6u;
                            if (v_83) {
                                sc_7 = v_83;
                            } else {
                                v_84 = v_11 == 7u;
                                sc_7 = v_84;
                            }
                            if (sc_7) {
                                TSize_ret = 1u;
                                break;
                            }
                            v_85 = v_11 == 5u;
                            if (v_85) {
                                TSize_ret = 8u;
                                break;
                            }
                            TSize_ret = 4u;
                            break;
                        }
                        while (true) {
                            v_86 = TSize_ret == 4u;
                            if (v_86) {
                                v_87 = v_80 * 4u;
                                v_88 = v_87 >> 2u;
                                v_89 = PX.data[v_88];
                                LoadBits_ret = v_89;
                                break;
                            }
                            v_90 = TSize_ret == 2u;
                            if (v_90) {
                                v_91 = v_80 >> 1u;
                                v_92 = v_91 * 4u;
                                v_93 = v_92 >> 2u;
                                v_94 = PX.data[v_93];
                                v_95 = v_80 & 1u;
                                v_96 = v_95 * 16u;
                                v_97 = v_96 & 31u;
                                v_98 = v_94 >> ((v_97 & 31u));
                                v_99 = v_98 & 65535u;
                                LoadBits_ret = v_99;
                                break;
                            }
                            v_100 = v_80 >> 2u;
                            v_101 = v_100 * 4u;
                            v_102 = v_101 >> 2u;
                            v_103 = PX.data[v_102];
                            v_104 = v_80 & 3u;
                            v_105 = v_104 * 8u;
                            v_106 = v_105 & 31u;
                            v_107 = v_103 >> ((v_106 & 31u));
                            v_108 = v_107 & 255u;
                            LoadBits_ret = v_108;
                            break;
                        }
                        while (true) {
                            if (v_81) {
                                while (true) {
                                    v_109 = LoadBits_ret & 32768u;
                                    v_110 = v_109 << 16u;
                                    v_111 = LoadBits_ret >> 10u;
                                    v_112 = v_111 & 31u;
                                    v_113 = LoadBits_ret & 1023u;
                                    v_114 = v_112 == 31u;
                                    if (v_114) {
                                        v_115 = v_110 | 2139095040u;
                                        v_116 = v_113 << 13u;
                                        v_117 = v_115 | v_116;
                                        v_118 = as_type<float>(v_117);
                                        HalfToFloat_ret = v_118;
                                        break;
                                    }
                                    v_119 = v_112 == 0u;
                                    if (v_119) {
                                        v_120 = v_113 == 0u;
                                        if (v_120) {
                                            v_121 = as_type<float>(v_110);
                                            HalfToFloat_ret = v_121;
                                            break;
                                        }
                                        v_122 = float(v_113);
                                        v_123 = v_122 * (5.9604645e-08f);
                                        v_124 = as_type<uint>(v_123);
                                        v_125 = v_124 | v_110;
                                        v_126 = as_type<float>(v_125);
                                        HalfToFloat_ret = v_126;
                                        break;
                                    }
                                    v_127 = v_112 + 112u;
                                    v_128 = v_127 << 23u;
                                    v_129 = v_110 | v_128;
                                    v_130 = v_113 << 13u;
                                    v_131 = v_129 | v_130;
                                    v_132 = as_type<float>(v_131);
                                    HalfToFloat_ret = v_132;
                                    break;
                                }
                                BitsToFloat_ret = HalfToFloat_ret;
                                break;
                            }
                            v_133 = v_11 == 2u;
                            if (v_133) {
                                v_134 = LoadBits_ret << 16u;
                                v_135 = as_type<float>(v_134);
                                BitsToFloat_ret = v_135;
                                break;
                            }
                            v_136 = as_type<float>(LoadBits_ret);
                            BitsToFloat_ret = v_136;
                            break;
                        }
                        v_137 = inside_1 + 1u;
                        v_138 = pp.kind;
                        v_139 = v_138 == 0u;
                        if (v_139) {
                            v_140 = as_type<uint>(BitsToFloat_ret);
                            v_141 = v_140 & 2139095040u;
                            v_142 = v_141 == 2139095040u;
                            if (v_142) {
                                v_143 = v_140 & 8388607u;
                                v_144 = v_143 != 0u;
                                sc_8 = v_144;
                            } else {
                                sc_8 = v_142;
                            }
                            v_145 = !sc_8;
                            if (v_145) {
                                v_146 = !seen_1;
                                if (v_146) {
                                    sc_9 = v_146;
                                } else {
                                    v_147 = BitsToFloat_ret > best_1;
                                    sc_9 = v_147;
                                }
                                if (sc_9) {
                                    best_3 = BitsToFloat_ret;
                                } else {
                                    best_3 = best_1;
                                }
                                best_4 = best_3;
                                seen_3 = true;
                                allNaN_3 = false;
                            } else {
                                best_4 = best_1;
                                seen_3 = seen_1;
                                allNaN_3 = allNaN_1;
                            }
                            best_5 = best_4;
                            seen_4 = seen_3;
                            allNaN_4 = allNaN_3;
                            sum_3 = sum_1;
                        } else {
                            v_148 = sum_1 + BitsToFloat_ret;
                            best_5 = best_1;
                            seen_4 = seen_1;
                            allNaN_4 = allNaN_1;
                            sum_3 = v_148;
                        }
                        best_2 = best_5;
                        seen_2 = seen_4;
                        allNaN_2 = allNaN_4;
                        sum_2 = sum_3;
                        inside_2 = v_137;
                        v_75 = kx + 1u;
                        best_1 = best_2;
                        seen_1 = seen_2;
                        allNaN_1 = allNaN_2;
                        sum_1 = sum_2;
                        inside_1 = inside_2;
                        padded_1 = padded_2;
                        kx = v_75;
                    }
                    v_149 = ky + 1u;
                    best = best_1;
                    seen = seen_1;
                    allNaN = allNaN_1;
                    sum = sum_1;
                    inside = inside_1;
                    padded = padded_1;
                    ky = v_149;
                }
                v_150 = pp.kind;
                v_151 = v_150 == 0u;
                if (v_151) {
                    v_152 = inside == 0u;
                    if (v_152) {
                        v_153 = v_11 == 1u;
                        if (v_153) {
                            cond = (-65504.0f);
                        } else {
                            cond = (-3.4028235e+38f);
                        }
                        OnePool_ret = cond;
                        break;
                    }
                    if (allNaN) {
                        OnePool_ret = as_type<float>(2143289344u);
                        break;
                    }
                    OnePool_ret = best;
                    break;
                }
                v_154 = v_150 == 2u;
                if (v_154) {
                    cond_1 = padded;
                } else {
                    cond_1 = inside;
                }
                v_155 = inside == 0u;
                if (v_155) {
                    OnePool_ret = as_type<float>(2143289344u);
                    break;
                }
                v_156 = float(cond_1);
                v_157 = sum / v_156;
                OnePool_ret = v_157;
                break;
            }
            v_158 = as_type<uint>(OnePool_ret);
            PO.data[v_18] = v_158;
            break;
        }
        v_159 = pp.ooff;
        v_160 = v_159 / 2u;
        v_161 = v_10 + v_160;
        v_162 = v_161 * 2u;
        v_163 = pp.n;
        v_164 = v_159 + v_163;
        v_165 = v_162 >= v_164;
        if (v_165) {
            break;
        }
        v_166 = v_161 * 4u;
        v_167 = v_166 >> 2u;
        v_168 = PO.data[v_167];
        word = v_168;
        l = 0u;
        while (true) {
            v_169 = l < 2u;
            if (!(v_169)) {
                break;
            }
            v_170 = v_162 + l;
            v_171 = int(v_170);
            v_172 = int(v_159);
            v_173 = v_171 - v_172;
            v_174 = v_173 < 0;
            if (v_174) {
                sc_10 = v_174;
            } else {
                v_175 = int(v_163);
                v_176 = v_173 >= v_175;
                sc_10 = v_176;
            }
            if (sc_10) {
                word_1 = word;
                v_177 = l + 1u;
                word = word_1;
                l = v_177;
                continue;
            }
            v_178 = uint(v_173);
            while (true) {
                v_179 = pp.ow;
                v_180 = v_178 % v_179;
                v_181 = v_178 / v_179;
                v_182 = pp.oh;
                v_183 = v_181 % v_182;
                v_184 = v_181 / v_182;
                v_185 = pp.xoff;
                v_186 = pp.h;
                v_187 = v_184 * v_186;
                v_188 = pp.w;
                v_189 = v_187 * v_188;
                v_190 = v_185 + v_189;
                v_191 = pp.sh;
                v_192 = v_183 * v_191;
                v_193 = int(v_192);
                v_194 = pp.pt;
                v_195 = int(v_194);
                v_196 = v_193 - v_195;
                v_197 = pp.sw;
                v_198 = v_180 * v_197;
                v_199 = int(v_198);
                v_200 = pp.pl;
                v_201 = int(v_200);
                v_202 = v_199 - v_201;
                best_6 = (-3.4028235e+38f);
                seen_5 = false;
                allNaN_5 = true;
                sum_4 = 0.0f;
                inside_3 = 0u;
                padded_3 = 0u;
                ky_1 = 0u;
                while (true) {
                    v_203 = pp.kh;
                    v_204 = ky_1 < v_203;
                    if (!(v_204)) {
                        break;
                    }
                    v_205 = pp.dh;
                    v_206 = ky_1 * v_205;
                    v_207 = int(v_206);
                    v_208 = v_196 + v_207;
                    v_209 = -v_195;
                    v_210 = v_208 >= v_209;
                    if (v_210) {
                        v_211 = pp.pb;
                        v_212 = v_186 + v_211;
                        v_213 = int(v_212);
                        v_214 = v_208 < v_213;
                        sc_11 = v_214;
                    } else {
                        sc_11 = v_210;
                    }
                    v_215 = v_208 >= 0;
                    if (v_215) {
                        v_216 = int(v_186);
                        v_217 = v_208 < v_216;
                        sc_12 = v_217;
                    } else {
                        sc_12 = v_215;
                    }
                    best_7 = best_6;
                    seen_6 = seen_5;
                    allNaN_6 = allNaN_5;
                    sum_5 = sum_4;
                    inside_4 = inside_3;
                    padded_4 = padded_3;
                    kx_1 = 0u;
                    while (true) {
                        v_218 = pp.kw;
                        v_219 = kx_1 < v_218;
                        if (!(v_219)) {
                            break;
                        }
                        v_220 = pp.dw;
                        v_221 = kx_1 * v_220;
                        v_222 = int(v_221);
                        v_223 = v_202 + v_222;
                        if (sc_11) {
                            v_224 = -v_201;
                            v_225 = v_223 >= v_224;
                            sc_13 = v_225;
                        } else {
                            sc_13 = sc_11;
                        }
                        if (sc_13) {
                            v_226 = pp.pr;
                            v_227 = v_188 + v_226;
                            v_228 = int(v_227);
                            v_229 = v_223 < v_228;
                            sc_14 = v_229;
                        } else {
                            sc_14 = sc_13;
                        }
                        if (sc_14) {
                            v_230 = padded_4 + 1u;
                            padded_5 = v_230;
                        } else {
                            padded_5 = padded_4;
                        }
                        v_231 = !sc_12;
                        if (v_231) {
                            sc_15 = v_231;
                        } else {
                            v_232 = v_223 < 0;
                            sc_15 = v_232;
                        }
                        if (sc_15) {
                            sc_16 = sc_15;
                        } else {
                            v_233 = int(v_188);
                            v_234 = v_223 >= v_233;
                            sc_16 = v_234;
                        }
                        if (sc_16) {
                            best_8 = best_7;
                            seen_7 = seen_6;
                            allNaN_7 = allNaN_6;
                            sum_6 = sum_5;
                            inside_5 = inside_4;
                            v_235 = kx_1 + 1u;
                            best_7 = best_8;
                            seen_6 = seen_7;
                            allNaN_6 = allNaN_7;
                            sum_5 = sum_6;
                            inside_4 = inside_5;
                            padded_4 = padded_5;
                            kx_1 = v_235;
                            continue;
                        }
                        v_236 = uint(v_208);
                        v_237 = v_236 * v_188;
                        v_238 = v_190 + v_237;
                        v_239 = uint(v_223);
                        v_240 = v_238 + v_239;
                        while (true) {
                            v_241 = v_11 == 1u;
                            if (v_241) {
                                sc_17 = v_241;
                            } else {
                                v_242 = v_11 == 2u;
                                sc_17 = v_242;
                            }
                            if (sc_17) {
                                TSize_ret_1 = 2u;
                                break;
                            }
                            v_243 = v_11 == 6u;
                            if (v_243) {
                                sc_18 = v_243;
                            } else {
                                v_244 = v_11 == 7u;
                                sc_18 = v_244;
                            }
                            if (sc_18) {
                                TSize_ret_1 = 1u;
                                break;
                            }
                            v_245 = v_11 == 5u;
                            if (v_245) {
                                TSize_ret_1 = 8u;
                                break;
                            }
                            TSize_ret_1 = 4u;
                            break;
                        }
                        while (true) {
                            v_246 = TSize_ret_1 == 4u;
                            if (v_246) {
                                v_247 = v_240 * 4u;
                                v_248 = v_247 >> 2u;
                                v_249 = PX.data[v_248];
                                LoadBits_ret_1 = v_249;
                                break;
                            }
                            v_250 = TSize_ret_1 == 2u;
                            if (v_250) {
                                v_251 = v_240 >> 1u;
                                v_252 = v_251 * 4u;
                                v_253 = v_252 >> 2u;
                                v_254 = PX.data[v_253];
                                v_255 = v_240 & 1u;
                                v_256 = v_255 * 16u;
                                v_257 = v_256 & 31u;
                                v_258 = v_254 >> ((v_257 & 31u));
                                v_259 = v_258 & 65535u;
                                LoadBits_ret_1 = v_259;
                                break;
                            }
                            v_260 = v_240 >> 2u;
                            v_261 = v_260 * 4u;
                            v_262 = v_261 >> 2u;
                            v_263 = PX.data[v_262];
                            v_264 = v_240 & 3u;
                            v_265 = v_264 * 8u;
                            v_266 = v_265 & 31u;
                            v_267 = v_263 >> ((v_266 & 31u));
                            v_268 = v_267 & 255u;
                            LoadBits_ret_1 = v_268;
                            break;
                        }
                        while (true) {
                            if (v_241) {
                                while (true) {
                                    v_269 = LoadBits_ret_1 & 32768u;
                                    v_270 = v_269 << 16u;
                                    v_271 = LoadBits_ret_1 >> 10u;
                                    v_272 = v_271 & 31u;
                                    v_273 = LoadBits_ret_1 & 1023u;
                                    v_274 = v_272 == 31u;
                                    if (v_274) {
                                        v_275 = v_270 | 2139095040u;
                                        v_276 = v_273 << 13u;
                                        v_277 = v_275 | v_276;
                                        v_278 = as_type<float>(v_277);
                                        HalfToFloat_ret_1 = v_278;
                                        break;
                                    }
                                    v_279 = v_272 == 0u;
                                    if (v_279) {
                                        v_280 = v_273 == 0u;
                                        if (v_280) {
                                            v_281 = as_type<float>(v_270);
                                            HalfToFloat_ret_1 = v_281;
                                            break;
                                        }
                                        v_282 = float(v_273);
                                        v_283 = v_282 * (5.9604645e-08f);
                                        v_284 = as_type<uint>(v_283);
                                        v_285 = v_284 | v_270;
                                        v_286 = as_type<float>(v_285);
                                        HalfToFloat_ret_1 = v_286;
                                        break;
                                    }
                                    v_287 = v_272 + 112u;
                                    v_288 = v_287 << 23u;
                                    v_289 = v_270 | v_288;
                                    v_290 = v_273 << 13u;
                                    v_291 = v_289 | v_290;
                                    v_292 = as_type<float>(v_291);
                                    HalfToFloat_ret_1 = v_292;
                                    break;
                                }
                                BitsToFloat_ret_1 = HalfToFloat_ret_1;
                                break;
                            }
                            v_293 = v_11 == 2u;
                            if (v_293) {
                                v_294 = LoadBits_ret_1 << 16u;
                                v_295 = as_type<float>(v_294);
                                BitsToFloat_ret_1 = v_295;
                                break;
                            }
                            v_296 = as_type<float>(LoadBits_ret_1);
                            BitsToFloat_ret_1 = v_296;
                            break;
                        }
                        v_297 = inside_4 + 1u;
                        v_298 = pp.kind;
                        v_299 = v_298 == 0u;
                        if (v_299) {
                            v_300 = as_type<uint>(BitsToFloat_ret_1);
                            v_301 = v_300 & 2139095040u;
                            v_302 = v_301 == 2139095040u;
                            if (v_302) {
                                v_303 = v_300 & 8388607u;
                                v_304 = v_303 != 0u;
                                sc_19 = v_304;
                            } else {
                                sc_19 = v_302;
                            }
                            v_305 = !sc_19;
                            if (v_305) {
                                v_306 = !seen_6;
                                if (v_306) {
                                    sc_20 = v_306;
                                } else {
                                    v_307 = BitsToFloat_ret_1 > best_7;
                                    sc_20 = v_307;
                                }
                                if (sc_20) {
                                    best_9 = BitsToFloat_ret_1;
                                } else {
                                    best_9 = best_7;
                                }
                                best_10 = best_9;
                                seen_8 = true;
                                allNaN_8 = false;
                            } else {
                                best_10 = best_7;
                                seen_8 = seen_6;
                                allNaN_8 = allNaN_6;
                            }
                            best_11 = best_10;
                            seen_9 = seen_8;
                            allNaN_9 = allNaN_8;
                            sum_7 = sum_5;
                        } else {
                            v_308 = sum_5 + BitsToFloat_ret_1;
                            best_11 = best_7;
                            seen_9 = seen_6;
                            allNaN_9 = allNaN_6;
                            sum_7 = v_308;
                        }
                        best_8 = best_11;
                        seen_7 = seen_9;
                        allNaN_7 = allNaN_9;
                        sum_6 = sum_7;
                        inside_5 = v_297;
                        v_235 = kx_1 + 1u;
                        best_7 = best_8;
                        seen_6 = seen_7;
                        allNaN_6 = allNaN_7;
                        sum_5 = sum_6;
                        inside_4 = inside_5;
                        padded_4 = padded_5;
                        kx_1 = v_235;
                    }
                    v_309 = ky_1 + 1u;
                    best_6 = best_7;
                    seen_5 = seen_6;
                    allNaN_5 = allNaN_6;
                    sum_4 = sum_5;
                    inside_3 = inside_4;
                    padded_3 = padded_4;
                    ky_1 = v_309;
                }
                v_310 = pp.kind;
                v_311 = v_310 == 0u;
                if (v_311) {
                    v_312 = inside_3 == 0u;
                    if (v_312) {
                        v_313 = v_11 == 1u;
                        if (v_313) {
                            cond_2 = (-65504.0f);
                        } else {
                            cond_2 = (-3.4028235e+38f);
                        }
                        OnePool_ret_1 = cond_2;
                        break;
                    }
                    if (allNaN_5) {
                        OnePool_ret_1 = as_type<float>(2143289344u);
                        break;
                    }
                    OnePool_ret_1 = best_6;
                    break;
                }
                v_314 = v_310 == 2u;
                if (v_314) {
                    cond_3 = padded_3;
                } else {
                    cond_3 = inside_3;
                }
                v_315 = inside_3 == 0u;
                if (v_315) {
                    OnePool_ret_1 = as_type<float>(2143289344u);
                    break;
                }
                v_316 = float(cond_3);
                v_317 = sum_4 / v_316;
                OnePool_ret_1 = v_317;
                break;
            }
            while (true) {
                v_318 = as_type<uint>(OnePool_ret_1);
                v_319 = v_318 >> 16u;
                v_320 = v_319 & 32768u;
                v_321 = v_318 & 2147483647u;
                v_322 = v_321 > 2139095040u;
                if (v_322) {
                    v_323 = v_320 | 32256u;
                    FloatToHalf_ret = v_323;
                    break;
                }
                v_324 = v_321 >= 1199566848u;
                if (v_324) {
                    v_325 = v_320 | 31744u;
                    FloatToHalf_ret = v_325;
                    break;
                }
                v_326 = v_321 < 855638017u;
                if (v_326) {
                    FloatToHalf_ret = v_320;
                    break;
                }
                v_327 = v_321 >> 23u;
                v_328 = v_327 < 113u;
                if (v_328) {
                    v_329 = v_321 & 8388607u;
                    v_330 = v_329 | 8388608u;
                    v_331 = 126u - v_327;
                    v_332 = v_331 & 31u;
                    v_333 = v_330 >> ((v_332 & 31u));
                    v_334 = 1u << ((v_332 & 31u));
                    v_335 = v_334 - 1u;
                    v_336 = v_330 & v_335;
                    v_337 = v_331 - 1u;
                    v_338 = v_337 & 31u;
                    v_339 = 1u << ((v_338 & 31u));
                    v_340 = v_336 > v_339;
                    if (v_340) {
                        sc_21 = v_340;
                    } else {
                        v_341 = v_336 == v_339;
                        if (v_341) {
                            v_342 = v_333 & 1u;
                            v_343 = v_342 != 0u;
                            sc_22 = v_343;
                        } else {
                            sc_22 = v_341;
                        }
                        sc_21 = sc_22;
                    }
                    if (sc_21) {
                        v_344 = v_333 + 1u;
                        q = v_344;
                    } else {
                        q = v_333;
                    }
                    v_345 = v_320 | q;
                    FloatToHalf_ret = v_345;
                    break;
                }
                v_346 = v_321 & 8388607u;
                v_347 = v_327 - 112u;
                v_348 = v_347 << 10u;
                v_349 = v_346 >> 13u;
                v_350 = v_348 | v_349;
                v_351 = v_346 & 8191u;
                v_352 = v_351 > 4096u;
                if (v_352) {
                    sc_23 = v_352;
                } else {
                    v_353 = v_351 == 4096u;
                    if (v_353) {
                        v_354 = v_350 & 1u;
                        v_355 = v_354 != 0u;
                        sc_24 = v_355;
                    } else {
                        sc_24 = v_353;
                    }
                    sc_23 = sc_24;
                }
                if (sc_23) {
                    v_356 = v_350 + 1u;
                    q_1 = v_356;
                } else {
                    q_1 = v_350;
                }
                v_357 = v_320 | q_1;
                FloatToHalf_ret = v_357;
                break;
            }
            v_358 = l * 16u;
            v_359 = v_358 & 31u;
            v_360 = 65535u << ((v_359 & 31u));
            v_361 = ~v_360;
            v_362 = word & v_361;
            v_363 = FloatToHalf_ret << ((v_359 & 31u));
            v_364 = v_363 & v_360;
            v_365 = v_362 | v_364;
            word_1 = v_365;
            v_177 = l + 1u;
            word = word_1;
            l = v_177;
        }
        PO.data[v_167] = word;
        break;
    }
    return;
}

