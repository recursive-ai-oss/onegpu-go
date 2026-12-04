// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct SoftmaxParams_mem {
    uint ty;
    uint xoff;
    uint ooff;
    uint rows;
    uint len;
    uint inner;
    uint isLog;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(SoftmaxParams_mem) == 32, "SoftmaxParams_mem size");
static_assert(__builtin_offsetof(SoftmaxParams_mem, ty) == 0, "SoftmaxParams_mem.ty offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, xoff) == 4, "SoftmaxParams_mem.xoff offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, ooff) == 8, "SoftmaxParams_mem.ooff offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, rows) == 12, "SoftmaxParams_mem.rows offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, len) == 16, "SoftmaxParams_mem.len offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, inner) == 20, "SoftmaxParams_mem.inner offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, isLog) == 24, "SoftmaxParams_mem.isLog offset");
static_assert(__builtin_offsetof(SoftmaxParams_mem, gridX) == 28, "SoftmaxParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void SmSoftmax(
    constant SoftmaxParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& SX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& SO [[buffer(2)]],
    uint3 SmSoftmax_gid_in [[threadgroup_position_in_grid]],
    uint3 SmSoftmax_tid_in [[thread_position_in_threadgroup]])
{
    threadgroup array<float, 256> ssh;
    thread uint3 SmSoftmax_gid = uint3(SmSoftmax_gid_in);
    thread uint3 SmSoftmax_tid = uint3(SmSoftmax_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    bool v_9;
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
    float m;
    uint k;
    bool v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    bool v_26;
    bool sc;
    bool v_27;
    uint TSize_ret;
    bool v_28;
    bool sc_1;
    bool v_29;
    bool v_30;
    bool v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint LoadBits_ret;
    bool v_35;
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
    bool v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    float v_63;
    float HalfToFloat_ret;
    bool v_64;
    bool v_65;
    float v_66;
    float v_67;
    float v_68;
    uint v_69;
    uint v_70;
    float v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    float v_77;
    float BitsToFloat_ret;
    bool v_78;
    uint v_79;
    float v_80;
    float v_81;
    uint v_82;
    uint v_83;
    bool v_84;
    uint v_85;
    bool v_86;
    bool sc_2;
    float cond;
    uint v_87;
    uint v_88;
    bool v_89;
    uint v_90;
    bool v_91;
    bool sc_3;
    float cond_1;
    float v_92;
    uint v_93;
    uint s;
    bool v_94;
    bool v_95;
    float v_96;
    uint v_97;
    float v_98;
    uint v_99;
    uint v_100;
    bool v_101;
    uint v_102;
    bool v_103;
    bool sc_4;
    float cond_2;
    uint v_104;
    uint v_105;
    bool v_106;
    uint v_107;
    bool v_108;
    bool sc_5;
    float cond_3;
    float v_109;
    uint v_110;
    float v_111;
    uint v_112;
    uint v_113;
    bool v_114;
    uint v_115;
    bool v_116;
    bool sc_6;
    bool sc_7;
    uint v_117;
    bool v_118;
    float cond_4;
    float s_1;
    uint k_1;
    bool v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    bool v_123;
    bool sc_8;
    bool v_124;
    uint TSize_ret_1;
    bool v_125;
    bool sc_9;
    bool v_126;
    bool v_127;
    bool v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint LoadBits_ret_1;
    bool v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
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
    bool v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    float v_160;
    float HalfToFloat_ret_1;
    bool v_161;
    bool v_162;
    float v_163;
    float v_164;
    float v_165;
    uint v_166;
    uint v_167;
    float v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    float v_174;
    float BitsToFloat_ret_1;
    bool v_175;
    uint v_176;
    float v_177;
    float v_178;
    float v_179;
    float v_180;
    float v_181;
    uint v_182;
    uint s_2;
    bool v_183;
    bool v_184;
    float v_185;
    uint v_186;
    float v_187;
    float v_188;
    uint v_189;
    float v_190;
    float v_191;
    uint v_192;
    bool v_193;
    bool sc_10;
    bool v_194;
    uint TSize_ret_2;
    bool v_195;
    bool sc_11;
    bool v_196;
    bool v_197;
    bool v_198;
    uint v_199;
    uint k_2;
    bool v_200;
    uint word;
    uint l;
    bool v_201;
    bool v_202;
    uint v_203;
    uint v_204;
    bool sc_12;
    bool v_205;
    uint TSize_ret_3;
    bool v_206;
    bool sc_13;
    bool v_207;
    bool v_208;
    bool v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint LoadBits_ret_2;
    bool v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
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
    bool v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    float v_241;
    float HalfToFloat_ret_2;
    bool v_242;
    bool v_243;
    float v_244;
    float v_245;
    float v_246;
    uint v_247;
    uint v_248;
    float v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    float v_255;
    float BitsToFloat_ret_2;
    bool v_256;
    uint v_257;
    float v_258;
    float v_259;
    float v_260;
    uint v_261;
    bool v_262;
    float v_263;
    float cond_5;
    float v_264;
    float v_265;
    float r;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    bool v_270;
    uint v_271;
    uint FloatToHalf_ret;
    bool v_272;
    uint v_273;
    bool v_274;
    uint v_275;
    bool v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    bool v_288;
    bool sc_14;
    bool v_289;
    uint v_290;
    bool v_291;
    bool sc_15;
    uint v_292;
    uint q;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    bool v_300;
    bool sc_16;
    bool v_301;
    uint v_302;
    bool v_303;
    bool sc_17;
    uint v_304;
    uint q_1;
    uint v_305;
    uint FloatToBits_ret;
    bool v_306;
    uint v_307;
    uint v_308;
    bool v_309;
    uint v_310;
    bool v_311;
    bool sc_18;
    uint v_312;
    uint v_313;
    uint v_314;
    uint FloatToBF16_ret;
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
    uint k_3;
    bool v_330;
    bool v_331;
    uint v_332;
    uint v_333;
    bool sc_19;
    bool v_334;
    uint TSize_ret_4;
    bool v_335;
    bool sc_20;
    bool v_336;
    bool v_337;
    bool v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint LoadBits_ret_3;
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
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    bool v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    float v_370;
    float HalfToFloat_ret_3;
    bool v_371;
    bool v_372;
    float v_373;
    float v_374;
    float v_375;
    uint v_376;
    uint v_377;
    float v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    float v_384;
    float BitsToFloat_ret_3;
    bool v_385;
    uint v_386;
    float v_387;
    float v_388;
    float v_389;
    uint v_390;
    bool v_391;
    float v_392;
    float cond_6;
    float v_393;
    float v_394;
    float r_1;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    v = SmSoftmax_gid;
    v_1 = SmSoftmax_tid;
    while (true) {
        v_2 = v.y;
        v_3 = sp.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = sp.rows;
        v_9 = v_6 >= v_8;
        if (v_9) {
            break;
        }
        v_10 = sp.xoff;
        v_11 = sp.inner;
        v_12 = v_6 / v_11;
        v_13 = sp.len;
        v_14 = v_12 * v_13;
        v_15 = v_14 * v_11;
        v_16 = v_10 + v_15;
        v_17 = v_6 % v_11;
        v_18 = v_16 + v_17;
        v_19 = sp.ooff;
        v_20 = v_19 + v_15;
        v_21 = v_20 + v_17;
        m = as_type<float>(4286578688u);
        k = v_7;
        while (true) {
            v_22 = k < v_13;
            if (!(v_22)) {
                break;
            }
            v_23 = sp.ty;
            v_24 = k * v_11;
            v_25 = v_18 + v_24;
            while (true) {
                v_26 = v_23 == 1u;
                if (v_26) {
                    sc = v_26;
                } else {
                    v_27 = v_23 == 2u;
                    sc = v_27;
                }
                if (sc) {
                    TSize_ret = 2u;
                    break;
                }
                v_28 = v_23 == 6u;
                if (v_28) {
                    sc_1 = v_28;
                } else {
                    v_29 = v_23 == 7u;
                    sc_1 = v_29;
                }
                if (sc_1) {
                    TSize_ret = 1u;
                    break;
                }
                v_30 = v_23 == 5u;
                if (v_30) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_31 = TSize_ret == 4u;
                if (v_31) {
                    v_32 = v_25 * 4u;
                    v_33 = v_32 >> 2u;
                    v_34 = SX.data[v_33];
                    LoadBits_ret = v_34;
                    break;
                }
                v_35 = TSize_ret == 2u;
                if (v_35) {
                    v_36 = v_25 >> 1u;
                    v_37 = v_36 * 4u;
                    v_38 = v_37 >> 2u;
                    v_39 = SX.data[v_38];
                    v_40 = v_25 & 1u;
                    v_41 = v_40 * 16u;
                    v_42 = v_41 & 31u;
                    v_43 = v_39 >> ((v_42 & 31u));
                    v_44 = v_43 & 65535u;
                    LoadBits_ret = v_44;
                    break;
                }
                v_45 = v_25 >> 2u;
                v_46 = v_45 * 4u;
                v_47 = v_46 >> 2u;
                v_48 = SX.data[v_47];
                v_49 = v_25 & 3u;
                v_50 = v_49 * 8u;
                v_51 = v_50 & 31u;
                v_52 = v_48 >> ((v_51 & 31u));
                v_53 = v_52 & 255u;
                LoadBits_ret = v_53;
                break;
            }
            while (true) {
                if (v_26) {
                    while (true) {
                        v_54 = LoadBits_ret & 32768u;
                        v_55 = v_54 << 16u;
                        v_56 = LoadBits_ret >> 10u;
                        v_57 = v_56 & 31u;
                        v_58 = LoadBits_ret & 1023u;
                        v_59 = v_57 == 31u;
                        if (v_59) {
                            v_60 = v_55 | 2139095040u;
                            v_61 = v_58 << 13u;
                            v_62 = v_60 | v_61;
                            v_63 = as_type<float>(v_62);
                            HalfToFloat_ret = v_63;
                            break;
                        }
                        v_64 = v_57 == 0u;
                        if (v_64) {
                            v_65 = v_58 == 0u;
                            if (v_65) {
                                v_66 = as_type<float>(v_55);
                                HalfToFloat_ret = v_66;
                                break;
                            }
                            v_67 = float(v_58);
                            v_68 = v_67 * (5.9604645e-08f);
                            v_69 = as_type<uint>(v_68);
                            v_70 = v_69 | v_55;
                            v_71 = as_type<float>(v_70);
                            HalfToFloat_ret = v_71;
                            break;
                        }
                        v_72 = v_57 + 112u;
                        v_73 = v_72 << 23u;
                        v_74 = v_55 | v_73;
                        v_75 = v_58 << 13u;
                        v_76 = v_74 | v_75;
                        v_77 = as_type<float>(v_76);
                        HalfToFloat_ret = v_77;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_78 = v_23 == 2u;
                if (v_78) {
                    v_79 = LoadBits_ret << 16u;
                    v_80 = as_type<float>(v_79);
                    BitsToFloat_ret = v_80;
                    break;
                }
                v_81 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_81;
                break;
            }
            v_82 = as_type<uint>(m);
            v_83 = v_82 & 2139095040u;
            v_84 = v_83 == 2139095040u;
            if (v_84) {
                v_85 = v_82 & 8388607u;
                v_86 = v_85 != 0u;
                sc_2 = v_86;
            } else {
                sc_2 = v_84;
            }
            if (sc_2) {
                cond = m;
            } else {
                v_87 = as_type<uint>(BitsToFloat_ret);
                v_88 = v_87 & 2139095040u;
                v_89 = v_88 == 2139095040u;
                if (v_89) {
                    v_90 = v_87 & 8388607u;
                    v_91 = v_90 != 0u;
                    sc_3 = v_91;
                } else {
                    sc_3 = v_89;
                }
                if (sc_3) {
                    cond_1 = BitsToFloat_ret;
                } else {
                    v_92 = max(m, BitsToFloat_ret);
                    cond_1 = v_92;
                }
                cond = cond_1;
            }
            v_93 = k + 256u;
            m = cond;
            k = v_93;
        }
        ssh[v_7] = m;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_94 = s > 0u;
            if (!(v_94)) {
                break;
            }
            v_95 = v_7 < s;
            if (v_95) {
                v_96 = ssh[v_7];
                v_97 = v_7 + s;
                v_98 = ssh[v_97];
                v_99 = as_type<uint>(v_96);
                v_100 = v_99 & 2139095040u;
                v_101 = v_100 == 2139095040u;
                if (v_101) {
                    v_102 = v_99 & 8388607u;
                    v_103 = v_102 != 0u;
                    sc_4 = v_103;
                } else {
                    sc_4 = v_101;
                }
                if (sc_4) {
                    cond_2 = v_96;
                } else {
                    v_104 = as_type<uint>(v_98);
                    v_105 = v_104 & 2139095040u;
                    v_106 = v_105 == 2139095040u;
                    if (v_106) {
                        v_107 = v_104 & 8388607u;
                        v_108 = v_107 != 0u;
                        sc_5 = v_108;
                    } else {
                        sc_5 = v_106;
                    }
                    if (sc_5) {
                        cond_3 = v_98;
                    } else {
                        v_109 = max(v_96, v_98);
                        cond_3 = v_109;
                    }
                    cond_2 = cond_3;
                }
                ssh[v_7] = cond_2;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_110 = s >> 1u;
            s = v_110;
        }
        v_111 = ssh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_112 = as_type<uint>(v_111);
        v_113 = v_112 & 2139095040u;
        v_114 = v_113 == 2139095040u;
        if (v_114) {
            v_115 = v_112 & 8388607u;
            v_116 = v_115 != 0u;
            sc_6 = v_116;
        } else {
            sc_6 = v_114;
        }
        if (sc_6) {
            sc_7 = sc_6;
        } else {
            v_117 = v_112 & 2147483647u;
            v_118 = v_117 == 2139095040u;
            sc_7 = v_118;
        }
        if (sc_7) {
            cond_4 = 0.0f;
        } else {
            cond_4 = v_111;
        }
        s_1 = 0.0f;
        k_1 = v_7;
        while (true) {
            v_119 = k_1 < v_13;
            if (!(v_119)) {
                break;
            }
            v_120 = sp.ty;
            v_121 = k_1 * v_11;
            v_122 = v_18 + v_121;
            while (true) {
                v_123 = v_120 == 1u;
                if (v_123) {
                    sc_8 = v_123;
                } else {
                    v_124 = v_120 == 2u;
                    sc_8 = v_124;
                }
                if (sc_8) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_125 = v_120 == 6u;
                if (v_125) {
                    sc_9 = v_125;
                } else {
                    v_126 = v_120 == 7u;
                    sc_9 = v_126;
                }
                if (sc_9) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_127 = v_120 == 5u;
                if (v_127) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_128 = TSize_ret_1 == 4u;
                if (v_128) {
                    v_129 = v_122 * 4u;
                    v_130 = v_129 >> 2u;
                    v_131 = SX.data[v_130];
                    LoadBits_ret_1 = v_131;
                    break;
                }
                v_132 = TSize_ret_1 == 2u;
                if (v_132) {
                    v_133 = v_122 >> 1u;
                    v_134 = v_133 * 4u;
                    v_135 = v_134 >> 2u;
                    v_136 = SX.data[v_135];
                    v_137 = v_122 & 1u;
                    v_138 = v_137 * 16u;
                    v_139 = v_138 & 31u;
                    v_140 = v_136 >> ((v_139 & 31u));
                    v_141 = v_140 & 65535u;
                    LoadBits_ret_1 = v_141;
                    break;
                }
                v_142 = v_122 >> 2u;
                v_143 = v_142 * 4u;
                v_144 = v_143 >> 2u;
                v_145 = SX.data[v_144];
                v_146 = v_122 & 3u;
                v_147 = v_146 * 8u;
                v_148 = v_147 & 31u;
                v_149 = v_145 >> ((v_148 & 31u));
                v_150 = v_149 & 255u;
                LoadBits_ret_1 = v_150;
                break;
            }
            while (true) {
                if (v_123) {
                    while (true) {
                        v_151 = LoadBits_ret_1 & 32768u;
                        v_152 = v_151 << 16u;
                        v_153 = LoadBits_ret_1 >> 10u;
                        v_154 = v_153 & 31u;
                        v_155 = LoadBits_ret_1 & 1023u;
                        v_156 = v_154 == 31u;
                        if (v_156) {
                            v_157 = v_152 | 2139095040u;
                            v_158 = v_155 << 13u;
                            v_159 = v_157 | v_158;
                            v_160 = as_type<float>(v_159);
                            HalfToFloat_ret_1 = v_160;
                            break;
                        }
                        v_161 = v_154 == 0u;
                        if (v_161) {
                            v_162 = v_155 == 0u;
                            if (v_162) {
                                v_163 = as_type<float>(v_152);
                                HalfToFloat_ret_1 = v_163;
                                break;
                            }
                            v_164 = float(v_155);
                            v_165 = v_164 * (5.9604645e-08f);
                            v_166 = as_type<uint>(v_165);
                            v_167 = v_166 | v_152;
                            v_168 = as_type<float>(v_167);
                            HalfToFloat_ret_1 = v_168;
                            break;
                        }
                        v_169 = v_154 + 112u;
                        v_170 = v_169 << 23u;
                        v_171 = v_152 | v_170;
                        v_172 = v_155 << 13u;
                        v_173 = v_171 | v_172;
                        v_174 = as_type<float>(v_173);
                        HalfToFloat_ret_1 = v_174;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_175 = v_120 == 2u;
                if (v_175) {
                    v_176 = LoadBits_ret_1 << 16u;
                    v_177 = as_type<float>(v_176);
                    BitsToFloat_ret_1 = v_177;
                    break;
                }
                v_178 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_178;
                break;
            }
            v_179 = BitsToFloat_ret_1 - cond_4;
            v_180 = exp(v_179);
            v_181 = s_1 + v_180;
            v_182 = k_1 + 256u;
            s_1 = v_181;
            k_1 = v_182;
        }
        ssh[v_7] = s_1;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s_2 = 128u;
        while (true) {
            v_183 = s_2 > 0u;
            if (!(v_183)) {
                break;
            }
            v_184 = v_7 < s_2;
            if (v_184) {
                v_185 = ssh[v_7];
                v_186 = v_7 + s_2;
                v_187 = ssh[v_186];
                v_188 = v_185 + v_187;
                ssh[v_7] = v_188;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_189 = s_2 >> 1u;
            s_2 = v_189;
        }
        v_190 = ssh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_191 = log(v_190);
        v_192 = sp.ty;
        while (true) {
            v_193 = v_192 == 1u;
            if (v_193) {
                sc_10 = v_193;
            } else {
                v_194 = v_192 == 2u;
                sc_10 = v_194;
            }
            if (sc_10) {
                TSize_ret_2 = 2u;
                break;
            }
            v_195 = v_192 == 6u;
            if (v_195) {
                sc_11 = v_195;
            } else {
                v_196 = v_192 == 7u;
                sc_11 = v_196;
            }
            if (sc_11) {
                TSize_ret_2 = 1u;
                break;
            }
            v_197 = v_192 == 5u;
            if (v_197) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        v_198 = TSize_ret_2 == 2u;
        if (v_198) {
            v_199 = 2u * v_7;
            k_2 = v_199;
            while (true) {
                v_200 = k_2 < v_13;
                if (!(v_200)) {
                    break;
                }
                word = 0u;
                l = 0u;
                while (true) {
                    v_201 = l < 2u;
                    if (!(v_201)) {
                        break;
                    }
                    v_202 = !sc_7;
                    if (v_202) {
                        v_203 = v_18 + k_2;
                        v_204 = v_203 + l;
                        while (true) {
                            if (v_193) {
                                sc_12 = v_193;
                            } else {
                                v_205 = v_192 == 2u;
                                sc_12 = v_205;
                            }
                            if (sc_12) {
                                TSize_ret_3 = 2u;
                                break;
                            }
                            v_206 = v_192 == 6u;
                            if (v_206) {
                                sc_13 = v_206;
                            } else {
                                v_207 = v_192 == 7u;
                                sc_13 = v_207;
                            }
                            if (sc_13) {
                                TSize_ret_3 = 1u;
                                break;
                            }
                            v_208 = v_192 == 5u;
                            if (v_208) {
                                TSize_ret_3 = 8u;
                                break;
                            }
                            TSize_ret_3 = 4u;
                            break;
                        }
                        while (true) {
                            v_209 = TSize_ret_3 == 4u;
                            if (v_209) {
                                v_210 = v_204 * 4u;
                                v_211 = v_210 >> 2u;
                                v_212 = SX.data[v_211];
                                LoadBits_ret_2 = v_212;
                                break;
                            }
                            v_213 = TSize_ret_3 == 2u;
                            if (v_213) {
                                v_214 = v_204 >> 1u;
                                v_215 = v_214 * 4u;
                                v_216 = v_215 >> 2u;
                                v_217 = SX.data[v_216];
                                v_218 = v_204 & 1u;
                                v_219 = v_218 * 16u;
                                v_220 = v_219 & 31u;
                                v_221 = v_217 >> ((v_220 & 31u));
                                v_222 = v_221 & 65535u;
                                LoadBits_ret_2 = v_222;
                                break;
                            }
                            v_223 = v_204 >> 2u;
                            v_224 = v_223 * 4u;
                            v_225 = v_224 >> 2u;
                            v_226 = SX.data[v_225];
                            v_227 = v_204 & 3u;
                            v_228 = v_227 * 8u;
                            v_229 = v_228 & 31u;
                            v_230 = v_226 >> ((v_229 & 31u));
                            v_231 = v_230 & 255u;
                            LoadBits_ret_2 = v_231;
                            break;
                        }
                        while (true) {
                            if (v_193) {
                                while (true) {
                                    v_232 = LoadBits_ret_2 & 32768u;
                                    v_233 = v_232 << 16u;
                                    v_234 = LoadBits_ret_2 >> 10u;
                                    v_235 = v_234 & 31u;
                                    v_236 = LoadBits_ret_2 & 1023u;
                                    v_237 = v_235 == 31u;
                                    if (v_237) {
                                        v_238 = v_233 | 2139095040u;
                                        v_239 = v_236 << 13u;
                                        v_240 = v_238 | v_239;
                                        v_241 = as_type<float>(v_240);
                                        HalfToFloat_ret_2 = v_241;
                                        break;
                                    }
                                    v_242 = v_235 == 0u;
                                    if (v_242) {
                                        v_243 = v_236 == 0u;
                                        if (v_243) {
                                            v_244 = as_type<float>(v_233);
                                            HalfToFloat_ret_2 = v_244;
                                            break;
                                        }
                                        v_245 = float(v_236);
                                        v_246 = v_245 * (5.9604645e-08f);
                                        v_247 = as_type<uint>(v_246);
                                        v_248 = v_247 | v_233;
                                        v_249 = as_type<float>(v_248);
                                        HalfToFloat_ret_2 = v_249;
                                        break;
                                    }
                                    v_250 = v_235 + 112u;
                                    v_251 = v_250 << 23u;
                                    v_252 = v_233 | v_251;
                                    v_253 = v_236 << 13u;
                                    v_254 = v_252 | v_253;
                                    v_255 = as_type<float>(v_254);
                                    HalfToFloat_ret_2 = v_255;
                                    break;
                                }
                                BitsToFloat_ret_2 = HalfToFloat_ret_2;
                                break;
                            }
                            v_256 = v_192 == 2u;
                            if (v_256) {
                                v_257 = LoadBits_ret_2 << 16u;
                                v_258 = as_type<float>(v_257);
                                BitsToFloat_ret_2 = v_258;
                                break;
                            }
                            v_259 = as_type<float>(LoadBits_ret_2);
                            BitsToFloat_ret_2 = v_259;
                            break;
                        }
                        v_260 = BitsToFloat_ret_2 - cond_4;
                        v_261 = sp.isLog;
                        v_262 = v_261 != 0u;
                        if (v_262) {
                            v_263 = v_260 - v_191;
                            cond_5 = v_263;
                        } else {
                            v_264 = exp(v_260);
                            v_265 = v_264 / v_190;
                            cond_5 = v_265;
                        }
                        r = cond_5;
                    } else {
                        r = as_type<float>(2143289344u);
                    }
                    while (true) {
                        if (v_193) {
                            while (true) {
                                v_266 = as_type<uint>(r);
                                v_267 = v_266 >> 16u;
                                v_268 = v_267 & 32768u;
                                v_269 = v_266 & 2147483647u;
                                v_270 = v_269 > 2139095040u;
                                if (v_270) {
                                    v_271 = v_268 | 32256u;
                                    FloatToHalf_ret = v_271;
                                    break;
                                }
                                v_272 = v_269 >= 1199566848u;
                                if (v_272) {
                                    v_273 = v_268 | 31744u;
                                    FloatToHalf_ret = v_273;
                                    break;
                                }
                                v_274 = v_269 < 855638017u;
                                if (v_274) {
                                    FloatToHalf_ret = v_268;
                                    break;
                                }
                                v_275 = v_269 >> 23u;
                                v_276 = v_275 < 113u;
                                if (v_276) {
                                    v_277 = v_269 & 8388607u;
                                    v_278 = v_277 | 8388608u;
                                    v_279 = 126u - v_275;
                                    v_280 = v_279 & 31u;
                                    v_281 = v_278 >> ((v_280 & 31u));
                                    v_282 = 1u << ((v_280 & 31u));
                                    v_283 = v_282 - 1u;
                                    v_284 = v_278 & v_283;
                                    v_285 = v_279 - 1u;
                                    v_286 = v_285 & 31u;
                                    v_287 = 1u << ((v_286 & 31u));
                                    v_288 = v_284 > v_287;
                                    if (v_288) {
                                        sc_14 = v_288;
                                    } else {
                                        v_289 = v_284 == v_287;
                                        if (v_289) {
                                            v_290 = v_281 & 1u;
                                            v_291 = v_290 != 0u;
                                            sc_15 = v_291;
                                        } else {
                                            sc_15 = v_289;
                                        }
                                        sc_14 = sc_15;
                                    }
                                    if (sc_14) {
                                        v_292 = v_281 + 1u;
                                        q = v_292;
                                    } else {
                                        q = v_281;
                                    }
                                    v_293 = v_268 | q;
                                    FloatToHalf_ret = v_293;
                                    break;
                                }
                                v_294 = v_269 & 8388607u;
                                v_295 = v_275 - 112u;
                                v_296 = v_295 << 10u;
                                v_297 = v_294 >> 13u;
                                v_298 = v_296 | v_297;
                                v_299 = v_294 & 8191u;
                                v_300 = v_299 > 4096u;
                                if (v_300) {
                                    sc_16 = v_300;
                                } else {
                                    v_301 = v_299 == 4096u;
                                    if (v_301) {
                                        v_302 = v_298 & 1u;
                                        v_303 = v_302 != 0u;
                                        sc_17 = v_303;
                                    } else {
                                        sc_17 = v_301;
                                    }
                                    sc_16 = sc_17;
                                }
                                if (sc_16) {
                                    v_304 = v_298 + 1u;
                                    q_1 = v_304;
                                } else {
                                    q_1 = v_298;
                                }
                                v_305 = v_268 | q_1;
                                FloatToHalf_ret = v_305;
                                break;
                            }
                            FloatToBits_ret = FloatToHalf_ret;
                            break;
                        }
                        v_306 = v_192 == 2u;
                        if (v_306) {
                            while (true) {
                                v_307 = as_type<uint>(r);
                                v_308 = v_307 & 2139095040u;
                                v_309 = v_308 == 2139095040u;
                                if (v_309) {
                                    v_310 = v_307 & 8388607u;
                                    v_311 = v_310 != 0u;
                                    sc_18 = v_311;
                                } else {
                                    sc_18 = v_309;
                                }
                                if (sc_18) {
                                    v_312 = v_307 >> 16u;
                                    v_313 = v_312 | 64u;
                                    v_314 = v_313 & 65535u;
                                    FloatToBF16_ret = v_314;
                                    break;
                                }
                                v_315 = v_307 + 32767u;
                                v_316 = v_307 >> 16u;
                                v_317 = v_316 & 1u;
                                v_318 = v_315 + v_317;
                                v_319 = v_318 >> 16u;
                                FloatToBF16_ret = v_319;
                                break;
                            }
                            FloatToBits_ret = FloatToBF16_ret;
                            break;
                        }
                        v_320 = as_type<uint>(r);
                        FloatToBits_ret = v_320;
                        break;
                    }
                    v_321 = 16u * l;
                    v_322 = v_321 & 31u;
                    v_323 = FloatToBits_ret << ((v_322 & 31u));
                    v_324 = word | v_323;
                    v_325 = l + 1u;
                    word = v_324;
                    l = v_325;
                }
                v_326 = v_21 + k_2;
                v_327 = v_326 * 2u;
                v_328 = v_327 >> 2u;
                SO.data[v_328] = word;
                v_329 = k_2 + 512u;
                k_2 = v_329;
            }
            break;
        }
        k_3 = v_7;
        while (true) {
            v_330 = k_3 < v_13;
            if (!(v_330)) {
                break;
            }
            v_331 = !sc_7;
            if (v_331) {
                v_332 = k_3 * v_11;
                v_333 = v_18 + v_332;
                while (true) {
                    if (v_193) {
                        sc_19 = v_193;
                    } else {
                        v_334 = v_192 == 2u;
                        sc_19 = v_334;
                    }
                    if (sc_19) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_335 = v_192 == 6u;
                    if (v_335) {
                        sc_20 = v_335;
                    } else {
                        v_336 = v_192 == 7u;
                        sc_20 = v_336;
                    }
                    if (sc_20) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_337 = v_192 == 5u;
                    if (v_337) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_338 = TSize_ret_4 == 4u;
                    if (v_338) {
                        v_339 = v_333 * 4u;
                        v_340 = v_339 >> 2u;
                        v_341 = SX.data[v_340];
                        LoadBits_ret_3 = v_341;
                        break;
                    }
                    v_342 = TSize_ret_4 == 2u;
                    if (v_342) {
                        v_343 = v_333 >> 1u;
                        v_344 = v_343 * 4u;
                        v_345 = v_344 >> 2u;
                        v_346 = SX.data[v_345];
                        v_347 = v_333 & 1u;
                        v_348 = v_347 * 16u;
                        v_349 = v_348 & 31u;
                        v_350 = v_346 >> ((v_349 & 31u));
                        v_351 = v_350 & 65535u;
                        LoadBits_ret_3 = v_351;
                        break;
                    }
                    v_352 = v_333 >> 2u;
                    v_353 = v_352 * 4u;
                    v_354 = v_353 >> 2u;
                    v_355 = SX.data[v_354];
                    v_356 = v_333 & 3u;
                    v_357 = v_356 * 8u;
                    v_358 = v_357 & 31u;
                    v_359 = v_355 >> ((v_358 & 31u));
                    v_360 = v_359 & 255u;
                    LoadBits_ret_3 = v_360;
                    break;
                }
                while (true) {
                    if (v_193) {
                        while (true) {
                            v_361 = LoadBits_ret_3 & 32768u;
                            v_362 = v_361 << 16u;
                            v_363 = LoadBits_ret_3 >> 10u;
                            v_364 = v_363 & 31u;
                            v_365 = LoadBits_ret_3 & 1023u;
                            v_366 = v_364 == 31u;
                            if (v_366) {
                                v_367 = v_362 | 2139095040u;
                                v_368 = v_365 << 13u;
                                v_369 = v_367 | v_368;
                                v_370 = as_type<float>(v_369);
                                HalfToFloat_ret_3 = v_370;
                                break;
                            }
                            v_371 = v_364 == 0u;
                            if (v_371) {
                                v_372 = v_365 == 0u;
                                if (v_372) {
                                    v_373 = as_type<float>(v_362);
                                    HalfToFloat_ret_3 = v_373;
                                    break;
                                }
                                v_374 = float(v_365);
                                v_375 = v_374 * (5.9604645e-08f);
                                v_376 = as_type<uint>(v_375);
                                v_377 = v_376 | v_362;
                                v_378 = as_type<float>(v_377);
                                HalfToFloat_ret_3 = v_378;
                                break;
                            }
                            v_379 = v_364 + 112u;
                            v_380 = v_379 << 23u;
                            v_381 = v_362 | v_380;
                            v_382 = v_365 << 13u;
                            v_383 = v_381 | v_382;
                            v_384 = as_type<float>(v_383);
                            HalfToFloat_ret_3 = v_384;
                            break;
                        }
                        BitsToFloat_ret_3 = HalfToFloat_ret_3;
                        break;
                    }
                    v_385 = v_192 == 2u;
                    if (v_385) {
                        v_386 = LoadBits_ret_3 << 16u;
                        v_387 = as_type<float>(v_386);
                        BitsToFloat_ret_3 = v_387;
                        break;
                    }
                    v_388 = as_type<float>(LoadBits_ret_3);
                    BitsToFloat_ret_3 = v_388;
                    break;
                }
                v_389 = BitsToFloat_ret_3 - cond_4;
                v_390 = sp.isLog;
                v_391 = v_390 != 0u;
                if (v_391) {
                    v_392 = v_389 - v_191;
                    cond_6 = v_392;
                } else {
                    v_393 = exp(v_389);
                    v_394 = v_393 / v_190;
                    cond_6 = v_394;
                }
                r_1 = cond_6;
            } else {
                r_1 = as_type<float>(2143289344u);
            }
            v_395 = k_3 * v_11;
            v_396 = v_21 + v_395;
            v_397 = v_396 * 4u;
            v_398 = v_397 >> 2u;
            v_399 = as_type<uint>(r_1);
            SO.data[v_398] = v_399;
            v_400 = k_3 + 256u;
            k_3 = v_400;
        }
        break;
    }
    return;
}

