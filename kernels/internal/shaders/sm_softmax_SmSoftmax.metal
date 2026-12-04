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
    float m;
    uint k;
    bool v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    bool sc;
    bool v_25;
    uint TSize_ret;
    bool v_26;
    bool sc_1;
    bool v_27;
    bool v_28;
    bool v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint LoadBits_ret;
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
    bool v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    float v_61;
    float HalfToFloat_ret;
    bool v_62;
    bool v_63;
    float v_64;
    float v_65;
    float v_66;
    uint v_67;
    uint v_68;
    float v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    float v_75;
    float BitsToFloat_ret;
    bool v_76;
    uint v_77;
    float v_78;
    float v_79;
    uint v_80;
    uint v_81;
    bool v_82;
    uint v_83;
    bool v_84;
    bool sc_2;
    float cond;
    uint v_85;
    uint v_86;
    bool v_87;
    uint v_88;
    bool v_89;
    bool sc_3;
    float cond_1;
    float v_90;
    uint v_91;
    uint s;
    bool v_92;
    bool v_93;
    float v_94;
    uint v_95;
    float v_96;
    uint v_97;
    uint v_98;
    bool v_99;
    uint v_100;
    bool v_101;
    bool sc_4;
    float cond_2;
    uint v_102;
    uint v_103;
    bool v_104;
    uint v_105;
    bool v_106;
    bool sc_5;
    float cond_3;
    float v_107;
    uint v_108;
    float v_109;
    uint v_110;
    uint v_111;
    bool v_112;
    uint v_113;
    bool v_114;
    bool sc_6;
    bool sc_7;
    uint v_115;
    bool v_116;
    float cond_4;
    float s_1;
    uint k_1;
    bool v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    bool v_121;
    bool sc_8;
    bool v_122;
    uint TSize_ret_1;
    bool v_123;
    bool sc_9;
    bool v_124;
    bool v_125;
    bool v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint LoadBits_ret_1;
    bool v_130;
    uint v_131;
    uint v_132;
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
    bool v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    float v_158;
    float HalfToFloat_ret_1;
    bool v_159;
    bool v_160;
    float v_161;
    float v_162;
    float v_163;
    uint v_164;
    uint v_165;
    float v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    float v_172;
    float BitsToFloat_ret_1;
    bool v_173;
    uint v_174;
    float v_175;
    float v_176;
    float v_177;
    float v_178;
    float v_179;
    uint v_180;
    uint s_2;
    bool v_181;
    bool v_182;
    float v_183;
    uint v_184;
    float v_185;
    float v_186;
    uint v_187;
    float v_188;
    float v_189;
    uint v_190;
    bool v_191;
    bool sc_10;
    bool v_192;
    uint TSize_ret_2;
    bool v_193;
    bool sc_11;
    bool v_194;
    bool v_195;
    bool v_196;
    uint v_197;
    uint k_2;
    bool v_198;
    uint word;
    uint l;
    bool v_199;
    bool v_200;
    uint v_201;
    uint v_202;
    bool sc_12;
    bool v_203;
    uint TSize_ret_3;
    bool v_204;
    bool sc_13;
    bool v_205;
    bool v_206;
    bool v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint LoadBits_ret_2;
    bool v_211;
    uint v_212;
    uint v_213;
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
    bool v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    float v_239;
    float HalfToFloat_ret_2;
    bool v_240;
    bool v_241;
    float v_242;
    float v_243;
    float v_244;
    uint v_245;
    uint v_246;
    float v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    float v_253;
    float BitsToFloat_ret_2;
    bool v_254;
    uint v_255;
    float v_256;
    float v_257;
    float v_258;
    uint v_259;
    bool v_260;
    float v_261;
    float cond_5;
    float v_262;
    float v_263;
    float r;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    bool v_268;
    uint v_269;
    uint FloatToHalf_ret;
    bool v_270;
    uint v_271;
    bool v_272;
    uint v_273;
    bool v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    bool v_286;
    bool sc_14;
    bool v_287;
    uint v_288;
    bool v_289;
    bool sc_15;
    uint v_290;
    uint q;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    bool v_298;
    bool sc_16;
    bool v_299;
    uint v_300;
    bool v_301;
    bool sc_17;
    uint v_302;
    uint q_1;
    uint v_303;
    uint FloatToBits_ret;
    bool v_304;
    uint v_305;
    uint v_306;
    bool v_307;
    uint v_308;
    bool v_309;
    bool sc_18;
    uint v_310;
    uint v_311;
    uint v_312;
    uint FloatToBF16_ret;
    uint v_313;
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
    uint k_3;
    bool v_328;
    bool v_329;
    uint v_330;
    uint v_331;
    bool sc_19;
    bool v_332;
    uint TSize_ret_4;
    bool v_333;
    bool sc_20;
    bool v_334;
    bool v_335;
    bool v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    uint LoadBits_ret_3;
    bool v_340;
    uint v_341;
    uint v_342;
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
    bool v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    float v_368;
    float HalfToFloat_ret_3;
    bool v_369;
    bool v_370;
    float v_371;
    float v_372;
    float v_373;
    uint v_374;
    uint v_375;
    float v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    float v_382;
    float BitsToFloat_ret_3;
    bool v_383;
    uint v_384;
    float v_385;
    float v_386;
    float v_387;
    uint v_388;
    bool v_389;
    float v_390;
    float cond_6;
    float v_391;
    float v_392;
    float r_1;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    v = SmSoftmax_gid;
    v_1 = SmSoftmax_tid;
    while (true) {
        v_2 = v.y;
        v_3 = sp.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = sp.xoff;
        v_9 = sp.inner;
        v_10 = v_6 / v_9;
        v_11 = sp.len;
        v_12 = v_10 * v_11;
        v_13 = v_12 * v_9;
        v_14 = v_8 + v_13;
        v_15 = v_6 % v_9;
        v_16 = v_14 + v_15;
        v_17 = sp.ooff;
        v_18 = v_17 + v_13;
        v_19 = v_18 + v_15;
        m = as_type<float>(4286578688u);
        k = v_7;
        while (true) {
            v_20 = k < v_11;
            if (!(v_20)) {
                break;
            }
            v_21 = sp.ty;
            v_22 = k * v_9;
            v_23 = v_16 + v_22;
            while (true) {
                v_24 = v_21 == 1u;
                if (v_24) {
                    sc = v_24;
                } else {
                    v_25 = v_21 == 2u;
                    sc = v_25;
                }
                if (sc) {
                    TSize_ret = 2u;
                    break;
                }
                v_26 = v_21 == 6u;
                if (v_26) {
                    sc_1 = v_26;
                } else {
                    v_27 = v_21 == 7u;
                    sc_1 = v_27;
                }
                if (sc_1) {
                    TSize_ret = 1u;
                    break;
                }
                v_28 = v_21 == 5u;
                if (v_28) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_29 = TSize_ret == 4u;
                if (v_29) {
                    v_30 = v_23 * 4u;
                    v_31 = v_30 >> 2u;
                    v_32 = SX.data[v_31];
                    LoadBits_ret = v_32;
                    break;
                }
                v_33 = TSize_ret == 2u;
                if (v_33) {
                    v_34 = v_23 >> 1u;
                    v_35 = v_34 * 4u;
                    v_36 = v_35 >> 2u;
                    v_37 = SX.data[v_36];
                    v_38 = v_23 & 1u;
                    v_39 = v_38 * 16u;
                    v_40 = v_39 & 31u;
                    v_41 = v_37 >> ((v_40 & 31u));
                    v_42 = v_41 & 65535u;
                    LoadBits_ret = v_42;
                    break;
                }
                v_43 = v_23 >> 2u;
                v_44 = v_43 * 4u;
                v_45 = v_44 >> 2u;
                v_46 = SX.data[v_45];
                v_47 = v_23 & 3u;
                v_48 = v_47 * 8u;
                v_49 = v_48 & 31u;
                v_50 = v_46 >> ((v_49 & 31u));
                v_51 = v_50 & 255u;
                LoadBits_ret = v_51;
                break;
            }
            while (true) {
                if (v_24) {
                    while (true) {
                        v_52 = LoadBits_ret & 32768u;
                        v_53 = v_52 << 16u;
                        v_54 = LoadBits_ret >> 10u;
                        v_55 = v_54 & 31u;
                        v_56 = LoadBits_ret & 1023u;
                        v_57 = v_55 == 31u;
                        if (v_57) {
                            v_58 = v_53 | 2139095040u;
                            v_59 = v_56 << 13u;
                            v_60 = v_58 | v_59;
                            v_61 = as_type<float>(v_60);
                            HalfToFloat_ret = v_61;
                            break;
                        }
                        v_62 = v_55 == 0u;
                        if (v_62) {
                            v_63 = v_56 == 0u;
                            if (v_63) {
                                v_64 = as_type<float>(v_53);
                                HalfToFloat_ret = v_64;
                                break;
                            }
                            v_65 = float(v_56);
                            v_66 = v_65 * (5.9604645e-08f);
                            v_67 = as_type<uint>(v_66);
                            v_68 = v_67 | v_53;
                            v_69 = as_type<float>(v_68);
                            HalfToFloat_ret = v_69;
                            break;
                        }
                        v_70 = v_55 + 112u;
                        v_71 = v_70 << 23u;
                        v_72 = v_53 | v_71;
                        v_73 = v_56 << 13u;
                        v_74 = v_72 | v_73;
                        v_75 = as_type<float>(v_74);
                        HalfToFloat_ret = v_75;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_76 = v_21 == 2u;
                if (v_76) {
                    v_77 = LoadBits_ret << 16u;
                    v_78 = as_type<float>(v_77);
                    BitsToFloat_ret = v_78;
                    break;
                }
                v_79 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_79;
                break;
            }
            v_80 = as_type<uint>(m);
            v_81 = v_80 & 2139095040u;
            v_82 = v_81 == 2139095040u;
            if (v_82) {
                v_83 = v_80 & 8388607u;
                v_84 = v_83 != 0u;
                sc_2 = v_84;
            } else {
                sc_2 = v_82;
            }
            if (sc_2) {
                cond = m;
            } else {
                v_85 = as_type<uint>(BitsToFloat_ret);
                v_86 = v_85 & 2139095040u;
                v_87 = v_86 == 2139095040u;
                if (v_87) {
                    v_88 = v_85 & 8388607u;
                    v_89 = v_88 != 0u;
                    sc_3 = v_89;
                } else {
                    sc_3 = v_87;
                }
                if (sc_3) {
                    cond_1 = BitsToFloat_ret;
                } else {
                    v_90 = max(m, BitsToFloat_ret);
                    cond_1 = v_90;
                }
                cond = cond_1;
            }
            v_91 = k + 256u;
            m = cond;
            k = v_91;
        }
        ssh[v_7] = m;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_92 = s > 0u;
            if (!(v_92)) {
                break;
            }
            v_93 = v_7 < s;
            if (v_93) {
                v_94 = ssh[v_7];
                v_95 = v_7 + s;
                v_96 = ssh[v_95];
                v_97 = as_type<uint>(v_94);
                v_98 = v_97 & 2139095040u;
                v_99 = v_98 == 2139095040u;
                if (v_99) {
                    v_100 = v_97 & 8388607u;
                    v_101 = v_100 != 0u;
                    sc_4 = v_101;
                } else {
                    sc_4 = v_99;
                }
                if (sc_4) {
                    cond_2 = v_94;
                } else {
                    v_102 = as_type<uint>(v_96);
                    v_103 = v_102 & 2139095040u;
                    v_104 = v_103 == 2139095040u;
                    if (v_104) {
                        v_105 = v_102 & 8388607u;
                        v_106 = v_105 != 0u;
                        sc_5 = v_106;
                    } else {
                        sc_5 = v_104;
                    }
                    if (sc_5) {
                        cond_3 = v_96;
                    } else {
                        v_107 = max(v_94, v_96);
                        cond_3 = v_107;
                    }
                    cond_2 = cond_3;
                }
                ssh[v_7] = cond_2;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_108 = s >> 1u;
            s = v_108;
        }
        v_109 = ssh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_110 = as_type<uint>(v_109);
        v_111 = v_110 & 2139095040u;
        v_112 = v_111 == 2139095040u;
        if (v_112) {
            v_113 = v_110 & 8388607u;
            v_114 = v_113 != 0u;
            sc_6 = v_114;
        } else {
            sc_6 = v_112;
        }
        if (sc_6) {
            sc_7 = sc_6;
        } else {
            v_115 = v_110 & 2147483647u;
            v_116 = v_115 == 2139095040u;
            sc_7 = v_116;
        }
        if (sc_7) {
            cond_4 = 0.0f;
        } else {
            cond_4 = v_109;
        }
        s_1 = 0.0f;
        k_1 = v_7;
        while (true) {
            v_117 = k_1 < v_11;
            if (!(v_117)) {
                break;
            }
            v_118 = sp.ty;
            v_119 = k_1 * v_9;
            v_120 = v_16 + v_119;
            while (true) {
                v_121 = v_118 == 1u;
                if (v_121) {
                    sc_8 = v_121;
                } else {
                    v_122 = v_118 == 2u;
                    sc_8 = v_122;
                }
                if (sc_8) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_123 = v_118 == 6u;
                if (v_123) {
                    sc_9 = v_123;
                } else {
                    v_124 = v_118 == 7u;
                    sc_9 = v_124;
                }
                if (sc_9) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_125 = v_118 == 5u;
                if (v_125) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_126 = TSize_ret_1 == 4u;
                if (v_126) {
                    v_127 = v_120 * 4u;
                    v_128 = v_127 >> 2u;
                    v_129 = SX.data[v_128];
                    LoadBits_ret_1 = v_129;
                    break;
                }
                v_130 = TSize_ret_1 == 2u;
                if (v_130) {
                    v_131 = v_120 >> 1u;
                    v_132 = v_131 * 4u;
                    v_133 = v_132 >> 2u;
                    v_134 = SX.data[v_133];
                    v_135 = v_120 & 1u;
                    v_136 = v_135 * 16u;
                    v_137 = v_136 & 31u;
                    v_138 = v_134 >> ((v_137 & 31u));
                    v_139 = v_138 & 65535u;
                    LoadBits_ret_1 = v_139;
                    break;
                }
                v_140 = v_120 >> 2u;
                v_141 = v_140 * 4u;
                v_142 = v_141 >> 2u;
                v_143 = SX.data[v_142];
                v_144 = v_120 & 3u;
                v_145 = v_144 * 8u;
                v_146 = v_145 & 31u;
                v_147 = v_143 >> ((v_146 & 31u));
                v_148 = v_147 & 255u;
                LoadBits_ret_1 = v_148;
                break;
            }
            while (true) {
                if (v_121) {
                    while (true) {
                        v_149 = LoadBits_ret_1 & 32768u;
                        v_150 = v_149 << 16u;
                        v_151 = LoadBits_ret_1 >> 10u;
                        v_152 = v_151 & 31u;
                        v_153 = LoadBits_ret_1 & 1023u;
                        v_154 = v_152 == 31u;
                        if (v_154) {
                            v_155 = v_150 | 2139095040u;
                            v_156 = v_153 << 13u;
                            v_157 = v_155 | v_156;
                            v_158 = as_type<float>(v_157);
                            HalfToFloat_ret_1 = v_158;
                            break;
                        }
                        v_159 = v_152 == 0u;
                        if (v_159) {
                            v_160 = v_153 == 0u;
                            if (v_160) {
                                v_161 = as_type<float>(v_150);
                                HalfToFloat_ret_1 = v_161;
                                break;
                            }
                            v_162 = float(v_153);
                            v_163 = v_162 * (5.9604645e-08f);
                            v_164 = as_type<uint>(v_163);
                            v_165 = v_164 | v_150;
                            v_166 = as_type<float>(v_165);
                            HalfToFloat_ret_1 = v_166;
                            break;
                        }
                        v_167 = v_152 + 112u;
                        v_168 = v_167 << 23u;
                        v_169 = v_150 | v_168;
                        v_170 = v_153 << 13u;
                        v_171 = v_169 | v_170;
                        v_172 = as_type<float>(v_171);
                        HalfToFloat_ret_1 = v_172;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_173 = v_118 == 2u;
                if (v_173) {
                    v_174 = LoadBits_ret_1 << 16u;
                    v_175 = as_type<float>(v_174);
                    BitsToFloat_ret_1 = v_175;
                    break;
                }
                v_176 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_176;
                break;
            }
            v_177 = BitsToFloat_ret_1 - cond_4;
            v_178 = exp(v_177);
            v_179 = s_1 + v_178;
            v_180 = k_1 + 256u;
            s_1 = v_179;
            k_1 = v_180;
        }
        ssh[v_7] = s_1;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s_2 = 128u;
        while (true) {
            v_181 = s_2 > 0u;
            if (!(v_181)) {
                break;
            }
            v_182 = v_7 < s_2;
            if (v_182) {
                v_183 = ssh[v_7];
                v_184 = v_7 + s_2;
                v_185 = ssh[v_184];
                v_186 = v_183 + v_185;
                ssh[v_7] = v_186;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_187 = s_2 >> 1u;
            s_2 = v_187;
        }
        v_188 = ssh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_189 = log(v_188);
        v_190 = sp.ty;
        while (true) {
            v_191 = v_190 == 1u;
            if (v_191) {
                sc_10 = v_191;
            } else {
                v_192 = v_190 == 2u;
                sc_10 = v_192;
            }
            if (sc_10) {
                TSize_ret_2 = 2u;
                break;
            }
            v_193 = v_190 == 6u;
            if (v_193) {
                sc_11 = v_193;
            } else {
                v_194 = v_190 == 7u;
                sc_11 = v_194;
            }
            if (sc_11) {
                TSize_ret_2 = 1u;
                break;
            }
            v_195 = v_190 == 5u;
            if (v_195) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        v_196 = TSize_ret_2 == 2u;
        if (v_196) {
            v_197 = 2u * v_7;
            k_2 = v_197;
            while (true) {
                v_198 = k_2 < v_11;
                if (!(v_198)) {
                    break;
                }
                word = 0u;
                l = 0u;
                while (true) {
                    v_199 = l < 2u;
                    if (!(v_199)) {
                        break;
                    }
                    v_200 = !sc_7;
                    if (v_200) {
                        v_201 = v_16 + k_2;
                        v_202 = v_201 + l;
                        while (true) {
                            if (v_191) {
                                sc_12 = v_191;
                            } else {
                                v_203 = v_190 == 2u;
                                sc_12 = v_203;
                            }
                            if (sc_12) {
                                TSize_ret_3 = 2u;
                                break;
                            }
                            v_204 = v_190 == 6u;
                            if (v_204) {
                                sc_13 = v_204;
                            } else {
                                v_205 = v_190 == 7u;
                                sc_13 = v_205;
                            }
                            if (sc_13) {
                                TSize_ret_3 = 1u;
                                break;
                            }
                            v_206 = v_190 == 5u;
                            if (v_206) {
                                TSize_ret_3 = 8u;
                                break;
                            }
                            TSize_ret_3 = 4u;
                            break;
                        }
                        while (true) {
                            v_207 = TSize_ret_3 == 4u;
                            if (v_207) {
                                v_208 = v_202 * 4u;
                                v_209 = v_208 >> 2u;
                                v_210 = SX.data[v_209];
                                LoadBits_ret_2 = v_210;
                                break;
                            }
                            v_211 = TSize_ret_3 == 2u;
                            if (v_211) {
                                v_212 = v_202 >> 1u;
                                v_213 = v_212 * 4u;
                                v_214 = v_213 >> 2u;
                                v_215 = SX.data[v_214];
                                v_216 = v_202 & 1u;
                                v_217 = v_216 * 16u;
                                v_218 = v_217 & 31u;
                                v_219 = v_215 >> ((v_218 & 31u));
                                v_220 = v_219 & 65535u;
                                LoadBits_ret_2 = v_220;
                                break;
                            }
                            v_221 = v_202 >> 2u;
                            v_222 = v_221 * 4u;
                            v_223 = v_222 >> 2u;
                            v_224 = SX.data[v_223];
                            v_225 = v_202 & 3u;
                            v_226 = v_225 * 8u;
                            v_227 = v_226 & 31u;
                            v_228 = v_224 >> ((v_227 & 31u));
                            v_229 = v_228 & 255u;
                            LoadBits_ret_2 = v_229;
                            break;
                        }
                        while (true) {
                            if (v_191) {
                                while (true) {
                                    v_230 = LoadBits_ret_2 & 32768u;
                                    v_231 = v_230 << 16u;
                                    v_232 = LoadBits_ret_2 >> 10u;
                                    v_233 = v_232 & 31u;
                                    v_234 = LoadBits_ret_2 & 1023u;
                                    v_235 = v_233 == 31u;
                                    if (v_235) {
                                        v_236 = v_231 | 2139095040u;
                                        v_237 = v_234 << 13u;
                                        v_238 = v_236 | v_237;
                                        v_239 = as_type<float>(v_238);
                                        HalfToFloat_ret_2 = v_239;
                                        break;
                                    }
                                    v_240 = v_233 == 0u;
                                    if (v_240) {
                                        v_241 = v_234 == 0u;
                                        if (v_241) {
                                            v_242 = as_type<float>(v_231);
                                            HalfToFloat_ret_2 = v_242;
                                            break;
                                        }
                                        v_243 = float(v_234);
                                        v_244 = v_243 * (5.9604645e-08f);
                                        v_245 = as_type<uint>(v_244);
                                        v_246 = v_245 | v_231;
                                        v_247 = as_type<float>(v_246);
                                        HalfToFloat_ret_2 = v_247;
                                        break;
                                    }
                                    v_248 = v_233 + 112u;
                                    v_249 = v_248 << 23u;
                                    v_250 = v_231 | v_249;
                                    v_251 = v_234 << 13u;
                                    v_252 = v_250 | v_251;
                                    v_253 = as_type<float>(v_252);
                                    HalfToFloat_ret_2 = v_253;
                                    break;
                                }
                                BitsToFloat_ret_2 = HalfToFloat_ret_2;
                                break;
                            }
                            v_254 = v_190 == 2u;
                            if (v_254) {
                                v_255 = LoadBits_ret_2 << 16u;
                                v_256 = as_type<float>(v_255);
                                BitsToFloat_ret_2 = v_256;
                                break;
                            }
                            v_257 = as_type<float>(LoadBits_ret_2);
                            BitsToFloat_ret_2 = v_257;
                            break;
                        }
                        v_258 = BitsToFloat_ret_2 - cond_4;
                        v_259 = sp.isLog;
                        v_260 = v_259 != 0u;
                        if (v_260) {
                            v_261 = v_258 - v_189;
                            cond_5 = v_261;
                        } else {
                            v_262 = exp(v_258);
                            v_263 = v_262 / v_188;
                            cond_5 = v_263;
                        }
                        r = cond_5;
                    } else {
                        r = as_type<float>(2143289344u);
                    }
                    while (true) {
                        if (v_191) {
                            while (true) {
                                v_264 = as_type<uint>(r);
                                v_265 = v_264 >> 16u;
                                v_266 = v_265 & 32768u;
                                v_267 = v_264 & 2147483647u;
                                v_268 = v_267 > 2139095040u;
                                if (v_268) {
                                    v_269 = v_266 | 32256u;
                                    FloatToHalf_ret = v_269;
                                    break;
                                }
                                v_270 = v_267 >= 1199566848u;
                                if (v_270) {
                                    v_271 = v_266 | 31744u;
                                    FloatToHalf_ret = v_271;
                                    break;
                                }
                                v_272 = v_267 < 855638017u;
                                if (v_272) {
                                    FloatToHalf_ret = v_266;
                                    break;
                                }
                                v_273 = v_267 >> 23u;
                                v_274 = v_273 < 113u;
                                if (v_274) {
                                    v_275 = v_267 & 8388607u;
                                    v_276 = v_275 | 8388608u;
                                    v_277 = 126u - v_273;
                                    v_278 = v_277 & 31u;
                                    v_279 = v_276 >> ((v_278 & 31u));
                                    v_280 = 1u << ((v_278 & 31u));
                                    v_281 = v_280 - 1u;
                                    v_282 = v_276 & v_281;
                                    v_283 = v_277 - 1u;
                                    v_284 = v_283 & 31u;
                                    v_285 = 1u << ((v_284 & 31u));
                                    v_286 = v_282 > v_285;
                                    if (v_286) {
                                        sc_14 = v_286;
                                    } else {
                                        v_287 = v_282 == v_285;
                                        if (v_287) {
                                            v_288 = v_279 & 1u;
                                            v_289 = v_288 != 0u;
                                            sc_15 = v_289;
                                        } else {
                                            sc_15 = v_287;
                                        }
                                        sc_14 = sc_15;
                                    }
                                    if (sc_14) {
                                        v_290 = v_279 + 1u;
                                        q = v_290;
                                    } else {
                                        q = v_279;
                                    }
                                    v_291 = v_266 | q;
                                    FloatToHalf_ret = v_291;
                                    break;
                                }
                                v_292 = v_267 & 8388607u;
                                v_293 = v_273 - 112u;
                                v_294 = v_293 << 10u;
                                v_295 = v_292 >> 13u;
                                v_296 = v_294 | v_295;
                                v_297 = v_292 & 8191u;
                                v_298 = v_297 > 4096u;
                                if (v_298) {
                                    sc_16 = v_298;
                                } else {
                                    v_299 = v_297 == 4096u;
                                    if (v_299) {
                                        v_300 = v_296 & 1u;
                                        v_301 = v_300 != 0u;
                                        sc_17 = v_301;
                                    } else {
                                        sc_17 = v_299;
                                    }
                                    sc_16 = sc_17;
                                }
                                if (sc_16) {
                                    v_302 = v_296 + 1u;
                                    q_1 = v_302;
                                } else {
                                    q_1 = v_296;
                                }
                                v_303 = v_266 | q_1;
                                FloatToHalf_ret = v_303;
                                break;
                            }
                            FloatToBits_ret = FloatToHalf_ret;
                            break;
                        }
                        v_304 = v_190 == 2u;
                        if (v_304) {
                            while (true) {
                                v_305 = as_type<uint>(r);
                                v_306 = v_305 & 2139095040u;
                                v_307 = v_306 == 2139095040u;
                                if (v_307) {
                                    v_308 = v_305 & 8388607u;
                                    v_309 = v_308 != 0u;
                                    sc_18 = v_309;
                                } else {
                                    sc_18 = v_307;
                                }
                                if (sc_18) {
                                    v_310 = v_305 >> 16u;
                                    v_311 = v_310 | 64u;
                                    v_312 = v_311 & 65535u;
                                    FloatToBF16_ret = v_312;
                                    break;
                                }
                                v_313 = v_305 + 32767u;
                                v_314 = v_305 >> 16u;
                                v_315 = v_314 & 1u;
                                v_316 = v_313 + v_315;
                                v_317 = v_316 >> 16u;
                                FloatToBF16_ret = v_317;
                                break;
                            }
                            FloatToBits_ret = FloatToBF16_ret;
                            break;
                        }
                        v_318 = as_type<uint>(r);
                        FloatToBits_ret = v_318;
                        break;
                    }
                    v_319 = 16u * l;
                    v_320 = v_319 & 31u;
                    v_321 = FloatToBits_ret << ((v_320 & 31u));
                    v_322 = word | v_321;
                    v_323 = l + 1u;
                    word = v_322;
                    l = v_323;
                }
                v_324 = v_19 + k_2;
                v_325 = v_324 * 2u;
                v_326 = v_325 >> 2u;
                SO.data[v_326] = word;
                v_327 = k_2 + 512u;
                k_2 = v_327;
            }
            break;
        }
        k_3 = v_7;
        while (true) {
            v_328 = k_3 < v_11;
            if (!(v_328)) {
                break;
            }
            v_329 = !sc_7;
            if (v_329) {
                v_330 = k_3 * v_9;
                v_331 = v_16 + v_330;
                while (true) {
                    if (v_191) {
                        sc_19 = v_191;
                    } else {
                        v_332 = v_190 == 2u;
                        sc_19 = v_332;
                    }
                    if (sc_19) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_333 = v_190 == 6u;
                    if (v_333) {
                        sc_20 = v_333;
                    } else {
                        v_334 = v_190 == 7u;
                        sc_20 = v_334;
                    }
                    if (sc_20) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_335 = v_190 == 5u;
                    if (v_335) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_336 = TSize_ret_4 == 4u;
                    if (v_336) {
                        v_337 = v_331 * 4u;
                        v_338 = v_337 >> 2u;
                        v_339 = SX.data[v_338];
                        LoadBits_ret_3 = v_339;
                        break;
                    }
                    v_340 = TSize_ret_4 == 2u;
                    if (v_340) {
                        v_341 = v_331 >> 1u;
                        v_342 = v_341 * 4u;
                        v_343 = v_342 >> 2u;
                        v_344 = SX.data[v_343];
                        v_345 = v_331 & 1u;
                        v_346 = v_345 * 16u;
                        v_347 = v_346 & 31u;
                        v_348 = v_344 >> ((v_347 & 31u));
                        v_349 = v_348 & 65535u;
                        LoadBits_ret_3 = v_349;
                        break;
                    }
                    v_350 = v_331 >> 2u;
                    v_351 = v_350 * 4u;
                    v_352 = v_351 >> 2u;
                    v_353 = SX.data[v_352];
                    v_354 = v_331 & 3u;
                    v_355 = v_354 * 8u;
                    v_356 = v_355 & 31u;
                    v_357 = v_353 >> ((v_356 & 31u));
                    v_358 = v_357 & 255u;
                    LoadBits_ret_3 = v_358;
                    break;
                }
                while (true) {
                    if (v_191) {
                        while (true) {
                            v_359 = LoadBits_ret_3 & 32768u;
                            v_360 = v_359 << 16u;
                            v_361 = LoadBits_ret_3 >> 10u;
                            v_362 = v_361 & 31u;
                            v_363 = LoadBits_ret_3 & 1023u;
                            v_364 = v_362 == 31u;
                            if (v_364) {
                                v_365 = v_360 | 2139095040u;
                                v_366 = v_363 << 13u;
                                v_367 = v_365 | v_366;
                                v_368 = as_type<float>(v_367);
                                HalfToFloat_ret_3 = v_368;
                                break;
                            }
                            v_369 = v_362 == 0u;
                            if (v_369) {
                                v_370 = v_363 == 0u;
                                if (v_370) {
                                    v_371 = as_type<float>(v_360);
                                    HalfToFloat_ret_3 = v_371;
                                    break;
                                }
                                v_372 = float(v_363);
                                v_373 = v_372 * (5.9604645e-08f);
                                v_374 = as_type<uint>(v_373);
                                v_375 = v_374 | v_360;
                                v_376 = as_type<float>(v_375);
                                HalfToFloat_ret_3 = v_376;
                                break;
                            }
                            v_377 = v_362 + 112u;
                            v_378 = v_377 << 23u;
                            v_379 = v_360 | v_378;
                            v_380 = v_363 << 13u;
                            v_381 = v_379 | v_380;
                            v_382 = as_type<float>(v_381);
                            HalfToFloat_ret_3 = v_382;
                            break;
                        }
                        BitsToFloat_ret_3 = HalfToFloat_ret_3;
                        break;
                    }
                    v_383 = v_190 == 2u;
                    if (v_383) {
                        v_384 = LoadBits_ret_3 << 16u;
                        v_385 = as_type<float>(v_384);
                        BitsToFloat_ret_3 = v_385;
                        break;
                    }
                    v_386 = as_type<float>(LoadBits_ret_3);
                    BitsToFloat_ret_3 = v_386;
                    break;
                }
                v_387 = BitsToFloat_ret_3 - cond_4;
                v_388 = sp.isLog;
                v_389 = v_388 != 0u;
                if (v_389) {
                    v_390 = v_387 - v_189;
                    cond_6 = v_390;
                } else {
                    v_391 = exp(v_387);
                    v_392 = v_391 / v_188;
                    cond_6 = v_392;
                }
                r_1 = cond_6;
            } else {
                r_1 = as_type<float>(2143289344u);
            }
            v_393 = k_3 * v_9;
            v_394 = v_19 + v_393;
            v_395 = v_394 * 4u;
            v_396 = v_395 >> 2u;
            v_397 = as_type<uint>(r_1);
            SO.data[v_396] = v_397;
            v_398 = k_3 + 256u;
            k_3 = v_398;
        }
        break;
    }
    return;
}

