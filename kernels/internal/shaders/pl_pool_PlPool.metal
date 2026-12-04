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
    thread uint3 PlPool_gid = uint3(PlPool_gid_in);
    thread uint3 PlPool_tid = uint3(PlPool_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    uint v_9;
    uint v_10;
    bool v_11;
    uint v_12;
    bool v_13;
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
    uint v_29;
    uint v_30;
    uint v_31;
    int v_32;
    uint v_33;
    int v_34;
    int v_35;
    uint v_36;
    uint v_37;
    int v_38;
    uint v_39;
    int v_40;
    int v_41;
    float best;
    bool seen;
    bool allNaN;
    float sum;
    uint inside;
    uint padded;
    uint ky;
    uint v_42;
    bool v_43;
    uint v_44;
    uint v_45;
    int v_46;
    int v_47;
    int v_48;
    bool v_49;
    uint v_50;
    uint v_51;
    int v_52;
    bool v_53;
    bool sc;
    bool v_54;
    int v_55;
    bool v_56;
    bool sc_1;
    float best_1;
    bool seen_1;
    bool allNaN_1;
    float sum_1;
    uint inside_1;
    uint padded_1;
    uint kx;
    uint v_57;
    bool v_58;
    uint v_59;
    uint v_60;
    int v_61;
    int v_62;
    int v_63;
    bool v_64;
    bool sc_2;
    uint v_65;
    uint v_66;
    int v_67;
    bool v_68;
    bool sc_3;
    uint v_69;
    uint padded_2;
    bool v_70;
    bool sc_4;
    bool v_71;
    bool sc_5;
    int v_72;
    bool v_73;
    float best_2;
    bool seen_2;
    bool allNaN_2;
    float sum_2;
    uint inside_2;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    bool v_80;
    bool sc_6;
    bool v_81;
    uint TSize_ret;
    bool v_82;
    bool sc_7;
    bool v_83;
    bool v_84;
    bool v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint LoadBits_ret;
    bool v_89;
    uint v_90;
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
    bool v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    float v_117;
    float HalfToFloat_ret;
    bool v_118;
    bool v_119;
    float v_120;
    float v_121;
    float v_122;
    uint v_123;
    uint v_124;
    float v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    float v_131;
    float BitsToFloat_ret;
    bool v_132;
    uint v_133;
    float v_134;
    float v_135;
    uint v_136;
    uint v_137;
    bool v_138;
    uint v_139;
    uint v_140;
    bool v_141;
    uint v_142;
    bool v_143;
    bool sc_8;
    bool v_144;
    bool v_145;
    bool sc_9;
    bool v_146;
    float best_3;
    float best_4;
    bool seen_3;
    bool allNaN_3;
    float best_5;
    bool seen_4;
    bool allNaN_4;
    float sum_3;
    float v_147;
    uint v_148;
    uint v_149;
    bool v_150;
    bool v_151;
    bool v_152;
    float cond;
    float OnePool_ret;
    bool v_153;
    uint cond_1;
    bool v_154;
    float v_155;
    float v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    bool v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint word;
    uint l;
    bool v_168;
    uint v_169;
    int v_170;
    int v_171;
    int v_172;
    bool v_173;
    bool sc_10;
    int v_174;
    bool v_175;
    uint word_1;
    uint v_176;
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
    int v_192;
    uint v_193;
    int v_194;
    int v_195;
    uint v_196;
    uint v_197;
    int v_198;
    uint v_199;
    int v_200;
    int v_201;
    float best_6;
    bool seen_5;
    bool allNaN_5;
    float sum_4;
    uint inside_3;
    uint padded_3;
    uint ky_1;
    uint v_202;
    bool v_203;
    uint v_204;
    uint v_205;
    int v_206;
    int v_207;
    int v_208;
    bool v_209;
    uint v_210;
    uint v_211;
    int v_212;
    bool v_213;
    bool sc_11;
    bool v_214;
    int v_215;
    bool v_216;
    bool sc_12;
    float best_7;
    bool seen_6;
    bool allNaN_6;
    float sum_5;
    uint inside_4;
    uint padded_4;
    uint kx_1;
    uint v_217;
    bool v_218;
    uint v_219;
    uint v_220;
    int v_221;
    int v_222;
    int v_223;
    bool v_224;
    bool sc_13;
    uint v_225;
    uint v_226;
    int v_227;
    bool v_228;
    bool sc_14;
    uint v_229;
    uint padded_5;
    bool v_230;
    bool sc_15;
    bool v_231;
    bool sc_16;
    int v_232;
    bool v_233;
    float best_8;
    bool seen_7;
    bool allNaN_7;
    float sum_6;
    uint inside_5;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    bool v_240;
    bool sc_17;
    bool v_241;
    uint TSize_ret_1;
    bool v_242;
    bool sc_18;
    bool v_243;
    bool v_244;
    bool v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint LoadBits_ret_1;
    bool v_249;
    uint v_250;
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
    bool v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    float v_277;
    float HalfToFloat_ret_1;
    bool v_278;
    bool v_279;
    float v_280;
    float v_281;
    float v_282;
    uint v_283;
    uint v_284;
    float v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    float v_291;
    float BitsToFloat_ret_1;
    bool v_292;
    uint v_293;
    float v_294;
    float v_295;
    uint v_296;
    uint v_297;
    bool v_298;
    uint v_299;
    uint v_300;
    bool v_301;
    uint v_302;
    bool v_303;
    bool sc_19;
    bool v_304;
    bool v_305;
    bool sc_20;
    bool v_306;
    float best_9;
    float best_10;
    bool seen_8;
    bool allNaN_8;
    float best_11;
    bool seen_9;
    bool allNaN_9;
    float sum_7;
    float v_307;
    uint v_308;
    uint v_309;
    bool v_310;
    bool v_311;
    bool v_312;
    float cond_2;
    float OnePool_ret_1;
    bool v_313;
    uint cond_3;
    bool v_314;
    float v_315;
    float v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    bool v_321;
    uint v_322;
    uint FloatToHalf_ret;
    bool v_323;
    uint v_324;
    bool v_325;
    uint v_326;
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
    uint v_337;
    uint v_338;
    bool v_339;
    bool sc_21;
    bool v_340;
    uint v_341;
    bool v_342;
    bool sc_22;
    uint v_343;
    uint q;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    uint v_350;
    bool v_351;
    bool sc_23;
    bool v_352;
    uint v_353;
    bool v_354;
    bool sc_24;
    uint v_355;
    uint q_1;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    v = PlPool_gid;
    v_1 = PlPool_tid;
    while (true) {
        v_2 = pp.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = pp.t;
        v_11 = v_10 == 0u;
        if (v_11) {
            v_12 = pp.n;
            v_13 = v_9 >= v_12;
            if (v_13) {
                break;
            }
            v_14 = pp.ooff;
            v_15 = v_14 + v_9;
            v_16 = v_15 * 4u;
            v_17 = v_16 >> 2u;
            while (true) {
                v_18 = pp.ow;
                v_19 = v_9 % v_18;
                v_20 = v_9 / v_18;
                v_21 = pp.oh;
                v_22 = v_20 % v_21;
                v_23 = v_20 / v_21;
                v_24 = pp.xoff;
                v_25 = pp.h;
                v_26 = v_23 * v_25;
                v_27 = pp.w;
                v_28 = v_26 * v_27;
                v_29 = v_24 + v_28;
                v_30 = pp.sh;
                v_31 = v_22 * v_30;
                v_32 = int(v_31);
                v_33 = pp.pt;
                v_34 = int(v_33);
                v_35 = v_32 - v_34;
                v_36 = pp.sw;
                v_37 = v_19 * v_36;
                v_38 = int(v_37);
                v_39 = pp.pl;
                v_40 = int(v_39);
                v_41 = v_38 - v_40;
                best = (-3.4028235e+38f);
                seen = false;
                allNaN = true;
                sum = 0.0f;
                inside = 0u;
                padded = 0u;
                ky = 0u;
                while (true) {
                    v_42 = pp.kh;
                    v_43 = ky < v_42;
                    if (!(v_43)) {
                        break;
                    }
                    v_44 = pp.dh;
                    v_45 = ky * v_44;
                    v_46 = int(v_45);
                    v_47 = v_35 + v_46;
                    v_48 = -v_34;
                    v_49 = v_47 >= v_48;
                    if (v_49) {
                        v_50 = pp.pb;
                        v_51 = v_25 + v_50;
                        v_52 = int(v_51);
                        v_53 = v_47 < v_52;
                        sc = v_53;
                    } else {
                        sc = v_49;
                    }
                    v_54 = v_47 >= 0;
                    if (v_54) {
                        v_55 = int(v_25);
                        v_56 = v_47 < v_55;
                        sc_1 = v_56;
                    } else {
                        sc_1 = v_54;
                    }
                    best_1 = best;
                    seen_1 = seen;
                    allNaN_1 = allNaN;
                    sum_1 = sum;
                    inside_1 = inside;
                    padded_1 = padded;
                    kx = 0u;
                    while (true) {
                        v_57 = pp.kw;
                        v_58 = kx < v_57;
                        if (!(v_58)) {
                            break;
                        }
                        v_59 = pp.dw;
                        v_60 = kx * v_59;
                        v_61 = int(v_60);
                        v_62 = v_41 + v_61;
                        if (sc) {
                            v_63 = -v_40;
                            v_64 = v_62 >= v_63;
                            sc_2 = v_64;
                        } else {
                            sc_2 = sc;
                        }
                        if (sc_2) {
                            v_65 = pp.pr;
                            v_66 = v_27 + v_65;
                            v_67 = int(v_66);
                            v_68 = v_62 < v_67;
                            sc_3 = v_68;
                        } else {
                            sc_3 = sc_2;
                        }
                        if (sc_3) {
                            v_69 = padded_1 + 1u;
                            padded_2 = v_69;
                        } else {
                            padded_2 = padded_1;
                        }
                        v_70 = !sc_1;
                        if (v_70) {
                            sc_4 = v_70;
                        } else {
                            v_71 = v_62 < 0;
                            sc_4 = v_71;
                        }
                        if (sc_4) {
                            sc_5 = sc_4;
                        } else {
                            v_72 = int(v_27);
                            v_73 = v_62 >= v_72;
                            sc_5 = v_73;
                        }
                        if (sc_5) {
                            best_2 = best_1;
                            seen_2 = seen_1;
                            allNaN_2 = allNaN_1;
                            sum_2 = sum_1;
                            inside_2 = inside_1;
                            v_74 = kx + 1u;
                            best_1 = best_2;
                            seen_1 = seen_2;
                            allNaN_1 = allNaN_2;
                            sum_1 = sum_2;
                            inside_1 = inside_2;
                            padded_1 = padded_2;
                            kx = v_74;
                            continue;
                        }
                        v_75 = uint(v_47);
                        v_76 = v_75 * v_27;
                        v_77 = v_29 + v_76;
                        v_78 = uint(v_62);
                        v_79 = v_77 + v_78;
                        while (true) {
                            v_80 = v_10 == 1u;
                            if (v_80) {
                                sc_6 = v_80;
                            } else {
                                v_81 = v_10 == 2u;
                                sc_6 = v_81;
                            }
                            if (sc_6) {
                                TSize_ret = 2u;
                                break;
                            }
                            v_82 = v_10 == 6u;
                            if (v_82) {
                                sc_7 = v_82;
                            } else {
                                v_83 = v_10 == 7u;
                                sc_7 = v_83;
                            }
                            if (sc_7) {
                                TSize_ret = 1u;
                                break;
                            }
                            v_84 = v_10 == 5u;
                            if (v_84) {
                                TSize_ret = 8u;
                                break;
                            }
                            TSize_ret = 4u;
                            break;
                        }
                        while (true) {
                            v_85 = TSize_ret == 4u;
                            if (v_85) {
                                v_86 = v_79 * 4u;
                                v_87 = v_86 >> 2u;
                                v_88 = PX.data[v_87];
                                LoadBits_ret = v_88;
                                break;
                            }
                            v_89 = TSize_ret == 2u;
                            if (v_89) {
                                v_90 = v_79 >> 1u;
                                v_91 = v_90 * 4u;
                                v_92 = v_91 >> 2u;
                                v_93 = PX.data[v_92];
                                v_94 = v_79 & 1u;
                                v_95 = v_94 * 16u;
                                v_96 = v_95 & 31u;
                                v_97 = v_93 >> ((v_96 & 31u));
                                v_98 = v_97 & 65535u;
                                LoadBits_ret = v_98;
                                break;
                            }
                            v_99 = v_79 >> 2u;
                            v_100 = v_99 * 4u;
                            v_101 = v_100 >> 2u;
                            v_102 = PX.data[v_101];
                            v_103 = v_79 & 3u;
                            v_104 = v_103 * 8u;
                            v_105 = v_104 & 31u;
                            v_106 = v_102 >> ((v_105 & 31u));
                            v_107 = v_106 & 255u;
                            LoadBits_ret = v_107;
                            break;
                        }
                        while (true) {
                            if (v_80) {
                                while (true) {
                                    v_108 = LoadBits_ret & 32768u;
                                    v_109 = v_108 << 16u;
                                    v_110 = LoadBits_ret >> 10u;
                                    v_111 = v_110 & 31u;
                                    v_112 = LoadBits_ret & 1023u;
                                    v_113 = v_111 == 31u;
                                    if (v_113) {
                                        v_114 = v_109 | 2139095040u;
                                        v_115 = v_112 << 13u;
                                        v_116 = v_114 | v_115;
                                        v_117 = as_type<float>(v_116);
                                        HalfToFloat_ret = v_117;
                                        break;
                                    }
                                    v_118 = v_111 == 0u;
                                    if (v_118) {
                                        v_119 = v_112 == 0u;
                                        if (v_119) {
                                            v_120 = as_type<float>(v_109);
                                            HalfToFloat_ret = v_120;
                                            break;
                                        }
                                        v_121 = float(v_112);
                                        v_122 = v_121 * (5.9604645e-08f);
                                        v_123 = as_type<uint>(v_122);
                                        v_124 = v_123 | v_109;
                                        v_125 = as_type<float>(v_124);
                                        HalfToFloat_ret = v_125;
                                        break;
                                    }
                                    v_126 = v_111 + 112u;
                                    v_127 = v_126 << 23u;
                                    v_128 = v_109 | v_127;
                                    v_129 = v_112 << 13u;
                                    v_130 = v_128 | v_129;
                                    v_131 = as_type<float>(v_130);
                                    HalfToFloat_ret = v_131;
                                    break;
                                }
                                BitsToFloat_ret = HalfToFloat_ret;
                                break;
                            }
                            v_132 = v_10 == 2u;
                            if (v_132) {
                                v_133 = LoadBits_ret << 16u;
                                v_134 = as_type<float>(v_133);
                                BitsToFloat_ret = v_134;
                                break;
                            }
                            v_135 = as_type<float>(LoadBits_ret);
                            BitsToFloat_ret = v_135;
                            break;
                        }
                        v_136 = inside_1 + 1u;
                        v_137 = pp.kind;
                        v_138 = v_137 == 0u;
                        if (v_138) {
                            v_139 = as_type<uint>(BitsToFloat_ret);
                            v_140 = v_139 & 2139095040u;
                            v_141 = v_140 == 2139095040u;
                            if (v_141) {
                                v_142 = v_139 & 8388607u;
                                v_143 = v_142 != 0u;
                                sc_8 = v_143;
                            } else {
                                sc_8 = v_141;
                            }
                            v_144 = !sc_8;
                            if (v_144) {
                                v_145 = !seen_1;
                                if (v_145) {
                                    sc_9 = v_145;
                                } else {
                                    v_146 = BitsToFloat_ret > best_1;
                                    sc_9 = v_146;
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
                            v_147 = sum_1 + BitsToFloat_ret;
                            best_5 = best_1;
                            seen_4 = seen_1;
                            allNaN_4 = allNaN_1;
                            sum_3 = v_147;
                        }
                        best_2 = best_5;
                        seen_2 = seen_4;
                        allNaN_2 = allNaN_4;
                        sum_2 = sum_3;
                        inside_2 = v_136;
                        v_74 = kx + 1u;
                        best_1 = best_2;
                        seen_1 = seen_2;
                        allNaN_1 = allNaN_2;
                        sum_1 = sum_2;
                        inside_1 = inside_2;
                        padded_1 = padded_2;
                        kx = v_74;
                    }
                    v_148 = ky + 1u;
                    best = best_1;
                    seen = seen_1;
                    allNaN = allNaN_1;
                    sum = sum_1;
                    inside = inside_1;
                    padded = padded_1;
                    ky = v_148;
                }
                v_149 = pp.kind;
                v_150 = v_149 == 0u;
                if (v_150) {
                    v_151 = inside == 0u;
                    if (v_151) {
                        v_152 = v_10 == 1u;
                        if (v_152) {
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
                v_153 = v_149 == 2u;
                if (v_153) {
                    cond_1 = padded;
                } else {
                    cond_1 = inside;
                }
                v_154 = inside == 0u;
                if (v_154) {
                    OnePool_ret = as_type<float>(2143289344u);
                    break;
                }
                v_155 = float(cond_1);
                v_156 = sum / v_155;
                OnePool_ret = v_156;
                break;
            }
            v_157 = as_type<uint>(OnePool_ret);
            PO.data[v_17] = v_157;
            break;
        }
        v_158 = pp.ooff;
        v_159 = v_158 / 2u;
        v_160 = v_9 + v_159;
        v_161 = v_160 * 2u;
        v_162 = pp.n;
        v_163 = v_158 + v_162;
        v_164 = v_161 >= v_163;
        if (v_164) {
            break;
        }
        v_165 = v_160 * 4u;
        v_166 = v_165 >> 2u;
        v_167 = PO.data[v_166];
        word = v_167;
        l = 0u;
        while (true) {
            v_168 = l < 2u;
            if (!(v_168)) {
                break;
            }
            v_169 = v_161 + l;
            v_170 = int(v_169);
            v_171 = int(v_158);
            v_172 = v_170 - v_171;
            v_173 = v_172 < 0;
            if (v_173) {
                sc_10 = v_173;
            } else {
                v_174 = int(v_162);
                v_175 = v_172 >= v_174;
                sc_10 = v_175;
            }
            if (sc_10) {
                word_1 = word;
                v_176 = l + 1u;
                word = word_1;
                l = v_176;
                continue;
            }
            v_177 = uint(v_172);
            while (true) {
                v_178 = pp.ow;
                v_179 = v_177 % v_178;
                v_180 = v_177 / v_178;
                v_181 = pp.oh;
                v_182 = v_180 % v_181;
                v_183 = v_180 / v_181;
                v_184 = pp.xoff;
                v_185 = pp.h;
                v_186 = v_183 * v_185;
                v_187 = pp.w;
                v_188 = v_186 * v_187;
                v_189 = v_184 + v_188;
                v_190 = pp.sh;
                v_191 = v_182 * v_190;
                v_192 = int(v_191);
                v_193 = pp.pt;
                v_194 = int(v_193);
                v_195 = v_192 - v_194;
                v_196 = pp.sw;
                v_197 = v_179 * v_196;
                v_198 = int(v_197);
                v_199 = pp.pl;
                v_200 = int(v_199);
                v_201 = v_198 - v_200;
                best_6 = (-3.4028235e+38f);
                seen_5 = false;
                allNaN_5 = true;
                sum_4 = 0.0f;
                inside_3 = 0u;
                padded_3 = 0u;
                ky_1 = 0u;
                while (true) {
                    v_202 = pp.kh;
                    v_203 = ky_1 < v_202;
                    if (!(v_203)) {
                        break;
                    }
                    v_204 = pp.dh;
                    v_205 = ky_1 * v_204;
                    v_206 = int(v_205);
                    v_207 = v_195 + v_206;
                    v_208 = -v_194;
                    v_209 = v_207 >= v_208;
                    if (v_209) {
                        v_210 = pp.pb;
                        v_211 = v_185 + v_210;
                        v_212 = int(v_211);
                        v_213 = v_207 < v_212;
                        sc_11 = v_213;
                    } else {
                        sc_11 = v_209;
                    }
                    v_214 = v_207 >= 0;
                    if (v_214) {
                        v_215 = int(v_185);
                        v_216 = v_207 < v_215;
                        sc_12 = v_216;
                    } else {
                        sc_12 = v_214;
                    }
                    best_7 = best_6;
                    seen_6 = seen_5;
                    allNaN_6 = allNaN_5;
                    sum_5 = sum_4;
                    inside_4 = inside_3;
                    padded_4 = padded_3;
                    kx_1 = 0u;
                    while (true) {
                        v_217 = pp.kw;
                        v_218 = kx_1 < v_217;
                        if (!(v_218)) {
                            break;
                        }
                        v_219 = pp.dw;
                        v_220 = kx_1 * v_219;
                        v_221 = int(v_220);
                        v_222 = v_201 + v_221;
                        if (sc_11) {
                            v_223 = -v_200;
                            v_224 = v_222 >= v_223;
                            sc_13 = v_224;
                        } else {
                            sc_13 = sc_11;
                        }
                        if (sc_13) {
                            v_225 = pp.pr;
                            v_226 = v_187 + v_225;
                            v_227 = int(v_226);
                            v_228 = v_222 < v_227;
                            sc_14 = v_228;
                        } else {
                            sc_14 = sc_13;
                        }
                        if (sc_14) {
                            v_229 = padded_4 + 1u;
                            padded_5 = v_229;
                        } else {
                            padded_5 = padded_4;
                        }
                        v_230 = !sc_12;
                        if (v_230) {
                            sc_15 = v_230;
                        } else {
                            v_231 = v_222 < 0;
                            sc_15 = v_231;
                        }
                        if (sc_15) {
                            sc_16 = sc_15;
                        } else {
                            v_232 = int(v_187);
                            v_233 = v_222 >= v_232;
                            sc_16 = v_233;
                        }
                        if (sc_16) {
                            best_8 = best_7;
                            seen_7 = seen_6;
                            allNaN_7 = allNaN_6;
                            sum_6 = sum_5;
                            inside_5 = inside_4;
                            v_234 = kx_1 + 1u;
                            best_7 = best_8;
                            seen_6 = seen_7;
                            allNaN_6 = allNaN_7;
                            sum_5 = sum_6;
                            inside_4 = inside_5;
                            padded_4 = padded_5;
                            kx_1 = v_234;
                            continue;
                        }
                        v_235 = uint(v_207);
                        v_236 = v_235 * v_187;
                        v_237 = v_189 + v_236;
                        v_238 = uint(v_222);
                        v_239 = v_237 + v_238;
                        while (true) {
                            v_240 = v_10 == 1u;
                            if (v_240) {
                                sc_17 = v_240;
                            } else {
                                v_241 = v_10 == 2u;
                                sc_17 = v_241;
                            }
                            if (sc_17) {
                                TSize_ret_1 = 2u;
                                break;
                            }
                            v_242 = v_10 == 6u;
                            if (v_242) {
                                sc_18 = v_242;
                            } else {
                                v_243 = v_10 == 7u;
                                sc_18 = v_243;
                            }
                            if (sc_18) {
                                TSize_ret_1 = 1u;
                                break;
                            }
                            v_244 = v_10 == 5u;
                            if (v_244) {
                                TSize_ret_1 = 8u;
                                break;
                            }
                            TSize_ret_1 = 4u;
                            break;
                        }
                        while (true) {
                            v_245 = TSize_ret_1 == 4u;
                            if (v_245) {
                                v_246 = v_239 * 4u;
                                v_247 = v_246 >> 2u;
                                v_248 = PX.data[v_247];
                                LoadBits_ret_1 = v_248;
                                break;
                            }
                            v_249 = TSize_ret_1 == 2u;
                            if (v_249) {
                                v_250 = v_239 >> 1u;
                                v_251 = v_250 * 4u;
                                v_252 = v_251 >> 2u;
                                v_253 = PX.data[v_252];
                                v_254 = v_239 & 1u;
                                v_255 = v_254 * 16u;
                                v_256 = v_255 & 31u;
                                v_257 = v_253 >> ((v_256 & 31u));
                                v_258 = v_257 & 65535u;
                                LoadBits_ret_1 = v_258;
                                break;
                            }
                            v_259 = v_239 >> 2u;
                            v_260 = v_259 * 4u;
                            v_261 = v_260 >> 2u;
                            v_262 = PX.data[v_261];
                            v_263 = v_239 & 3u;
                            v_264 = v_263 * 8u;
                            v_265 = v_264 & 31u;
                            v_266 = v_262 >> ((v_265 & 31u));
                            v_267 = v_266 & 255u;
                            LoadBits_ret_1 = v_267;
                            break;
                        }
                        while (true) {
                            if (v_240) {
                                while (true) {
                                    v_268 = LoadBits_ret_1 & 32768u;
                                    v_269 = v_268 << 16u;
                                    v_270 = LoadBits_ret_1 >> 10u;
                                    v_271 = v_270 & 31u;
                                    v_272 = LoadBits_ret_1 & 1023u;
                                    v_273 = v_271 == 31u;
                                    if (v_273) {
                                        v_274 = v_269 | 2139095040u;
                                        v_275 = v_272 << 13u;
                                        v_276 = v_274 | v_275;
                                        v_277 = as_type<float>(v_276);
                                        HalfToFloat_ret_1 = v_277;
                                        break;
                                    }
                                    v_278 = v_271 == 0u;
                                    if (v_278) {
                                        v_279 = v_272 == 0u;
                                        if (v_279) {
                                            v_280 = as_type<float>(v_269);
                                            HalfToFloat_ret_1 = v_280;
                                            break;
                                        }
                                        v_281 = float(v_272);
                                        v_282 = v_281 * (5.9604645e-08f);
                                        v_283 = as_type<uint>(v_282);
                                        v_284 = v_283 | v_269;
                                        v_285 = as_type<float>(v_284);
                                        HalfToFloat_ret_1 = v_285;
                                        break;
                                    }
                                    v_286 = v_271 + 112u;
                                    v_287 = v_286 << 23u;
                                    v_288 = v_269 | v_287;
                                    v_289 = v_272 << 13u;
                                    v_290 = v_288 | v_289;
                                    v_291 = as_type<float>(v_290);
                                    HalfToFloat_ret_1 = v_291;
                                    break;
                                }
                                BitsToFloat_ret_1 = HalfToFloat_ret_1;
                                break;
                            }
                            v_292 = v_10 == 2u;
                            if (v_292) {
                                v_293 = LoadBits_ret_1 << 16u;
                                v_294 = as_type<float>(v_293);
                                BitsToFloat_ret_1 = v_294;
                                break;
                            }
                            v_295 = as_type<float>(LoadBits_ret_1);
                            BitsToFloat_ret_1 = v_295;
                            break;
                        }
                        v_296 = inside_4 + 1u;
                        v_297 = pp.kind;
                        v_298 = v_297 == 0u;
                        if (v_298) {
                            v_299 = as_type<uint>(BitsToFloat_ret_1);
                            v_300 = v_299 & 2139095040u;
                            v_301 = v_300 == 2139095040u;
                            if (v_301) {
                                v_302 = v_299 & 8388607u;
                                v_303 = v_302 != 0u;
                                sc_19 = v_303;
                            } else {
                                sc_19 = v_301;
                            }
                            v_304 = !sc_19;
                            if (v_304) {
                                v_305 = !seen_6;
                                if (v_305) {
                                    sc_20 = v_305;
                                } else {
                                    v_306 = BitsToFloat_ret_1 > best_7;
                                    sc_20 = v_306;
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
                            v_307 = sum_5 + BitsToFloat_ret_1;
                            best_11 = best_7;
                            seen_9 = seen_6;
                            allNaN_9 = allNaN_6;
                            sum_7 = v_307;
                        }
                        best_8 = best_11;
                        seen_7 = seen_9;
                        allNaN_7 = allNaN_9;
                        sum_6 = sum_7;
                        inside_5 = v_296;
                        v_234 = kx_1 + 1u;
                        best_7 = best_8;
                        seen_6 = seen_7;
                        allNaN_6 = allNaN_7;
                        sum_5 = sum_6;
                        inside_4 = inside_5;
                        padded_4 = padded_5;
                        kx_1 = v_234;
                    }
                    v_308 = ky_1 + 1u;
                    best_6 = best_7;
                    seen_5 = seen_6;
                    allNaN_5 = allNaN_6;
                    sum_4 = sum_5;
                    inside_3 = inside_4;
                    padded_3 = padded_4;
                    ky_1 = v_308;
                }
                v_309 = pp.kind;
                v_310 = v_309 == 0u;
                if (v_310) {
                    v_311 = inside_3 == 0u;
                    if (v_311) {
                        v_312 = v_10 == 1u;
                        if (v_312) {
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
                v_313 = v_309 == 2u;
                if (v_313) {
                    cond_3 = padded_3;
                } else {
                    cond_3 = inside_3;
                }
                v_314 = inside_3 == 0u;
                if (v_314) {
                    OnePool_ret_1 = as_type<float>(2143289344u);
                    break;
                }
                v_315 = float(cond_3);
                v_316 = sum_4 / v_315;
                OnePool_ret_1 = v_316;
                break;
            }
            while (true) {
                v_317 = as_type<uint>(OnePool_ret_1);
                v_318 = v_317 >> 16u;
                v_319 = v_318 & 32768u;
                v_320 = v_317 & 2147483647u;
                v_321 = v_320 > 2139095040u;
                if (v_321) {
                    v_322 = v_319 | 32256u;
                    FloatToHalf_ret = v_322;
                    break;
                }
                v_323 = v_320 >= 1199566848u;
                if (v_323) {
                    v_324 = v_319 | 31744u;
                    FloatToHalf_ret = v_324;
                    break;
                }
                v_325 = v_320 < 855638017u;
                if (v_325) {
                    FloatToHalf_ret = v_319;
                    break;
                }
                v_326 = v_320 >> 23u;
                v_327 = v_326 < 113u;
                if (v_327) {
                    v_328 = v_320 & 8388607u;
                    v_329 = v_328 | 8388608u;
                    v_330 = 126u - v_326;
                    v_331 = v_330 & 31u;
                    v_332 = v_329 >> ((v_331 & 31u));
                    v_333 = 1u << ((v_331 & 31u));
                    v_334 = v_333 - 1u;
                    v_335 = v_329 & v_334;
                    v_336 = v_330 - 1u;
                    v_337 = v_336 & 31u;
                    v_338 = 1u << ((v_337 & 31u));
                    v_339 = v_335 > v_338;
                    if (v_339) {
                        sc_21 = v_339;
                    } else {
                        v_340 = v_335 == v_338;
                        if (v_340) {
                            v_341 = v_332 & 1u;
                            v_342 = v_341 != 0u;
                            sc_22 = v_342;
                        } else {
                            sc_22 = v_340;
                        }
                        sc_21 = sc_22;
                    }
                    if (sc_21) {
                        v_343 = v_332 + 1u;
                        q = v_343;
                    } else {
                        q = v_332;
                    }
                    v_344 = v_319 | q;
                    FloatToHalf_ret = v_344;
                    break;
                }
                v_345 = v_320 & 8388607u;
                v_346 = v_326 - 112u;
                v_347 = v_346 << 10u;
                v_348 = v_345 >> 13u;
                v_349 = v_347 | v_348;
                v_350 = v_345 & 8191u;
                v_351 = v_350 > 4096u;
                if (v_351) {
                    sc_23 = v_351;
                } else {
                    v_352 = v_350 == 4096u;
                    if (v_352) {
                        v_353 = v_349 & 1u;
                        v_354 = v_353 != 0u;
                        sc_24 = v_354;
                    } else {
                        sc_24 = v_352;
                    }
                    sc_23 = sc_24;
                }
                if (sc_23) {
                    v_355 = v_349 + 1u;
                    q_1 = v_355;
                } else {
                    q_1 = v_349;
                }
                v_356 = v_319 | q_1;
                FloatToHalf_ret = v_356;
                break;
            }
            v_357 = l * 16u;
            v_358 = v_357 & 31u;
            v_359 = 65535u << ((v_358 & 31u));
            v_360 = ~v_359;
            v_361 = word & v_360;
            v_362 = FloatToHalf_ret << ((v_358 & 31u));
            v_363 = v_362 & v_359;
            v_364 = v_361 | v_363;
            word_1 = v_364;
            v_176 = l + 1u;
            word = word_1;
            l = v_176;
        }
        PO.data[v_166] = word;
        break;
    }
    return;
}

