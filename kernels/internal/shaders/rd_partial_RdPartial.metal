// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ReduceParams_mem {
    uint op;
    uint ty;
    uint xoff;
    uint ooff;
    uint outputs;
    uint rlen;
    uint chunks;
    uint chunkLen;
    uint scoff;
    uint gridX;
    uint pad0;
    uint pad1;
    uint kdims[4];
    uint kstr[4];
    uint rdims[4];
    uint rstr[4];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ReduceParams_mem) == 112, "ReduceParams_mem size");
static_assert(__builtin_offsetof(ReduceParams_mem, op) == 0, "ReduceParams_mem.op offset");
static_assert(__builtin_offsetof(ReduceParams_mem, ty) == 4, "ReduceParams_mem.ty offset");
static_assert(__builtin_offsetof(ReduceParams_mem, xoff) == 8, "ReduceParams_mem.xoff offset");
static_assert(__builtin_offsetof(ReduceParams_mem, ooff) == 12, "ReduceParams_mem.ooff offset");
static_assert(__builtin_offsetof(ReduceParams_mem, outputs) == 16, "ReduceParams_mem.outputs offset");
static_assert(__builtin_offsetof(ReduceParams_mem, rlen) == 20, "ReduceParams_mem.rlen offset");
static_assert(__builtin_offsetof(ReduceParams_mem, chunks) == 24, "ReduceParams_mem.chunks offset");
static_assert(__builtin_offsetof(ReduceParams_mem, chunkLen) == 28, "ReduceParams_mem.chunkLen offset");
static_assert(__builtin_offsetof(ReduceParams_mem, scoff) == 32, "ReduceParams_mem.scoff offset");
static_assert(__builtin_offsetof(ReduceParams_mem, gridX) == 36, "ReduceParams_mem.gridX offset");
static_assert(__builtin_offsetof(ReduceParams_mem, pad0) == 40, "ReduceParams_mem.pad0 offset");
static_assert(__builtin_offsetof(ReduceParams_mem, pad1) == 44, "ReduceParams_mem.pad1 offset");
static_assert(__builtin_offsetof(ReduceParams_mem, kdims) == 48, "ReduceParams_mem.kdims offset");
static_assert(__builtin_offsetof(ReduceParams_mem, kstr) == 64, "ReduceParams_mem.kstr offset");
static_assert(__builtin_offsetof(ReduceParams_mem, rdims) == 80, "ReduceParams_mem.rdims offset");
static_assert(__builtin_offsetof(ReduceParams_mem, rstr) == 96, "ReduceParams_mem.rstr offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void RdPartial(
    constant ReduceParams_mem& rp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RP [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& RO [[buffer(3)]],
    uint3 RdPartial_gid_in [[threadgroup_position_in_grid]],
    uint3 RdPartial_tid_in [[thread_position_in_threadgroup]])
{
    threadgroup array<float, 256> rsh;
    thread uint3 RdPartial_gid = uint3(RdPartial_gid_in);
    thread uint3 RdPartial_tid = uint3(RdPartial_tid_in);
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
    bool v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint r;
    uint base;
    int d;
    bool v_20;
    int t;
    uint v_21;
    uint v_22;
    int t_1;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    int v_27;
    uint v_28;
    uint v_29;
    bool v_30;
    float RIdentity_ret;
    bool v_31;
    bool v_32;
    uint v_33;
    float acc;
    uint r_1;
    bool v_34;
    uint v_35;
    uint r_2;
    uint off;
    int d_1;
    bool v_36;
    int t_2;
    uint v_37;
    uint v_38;
    int t_3;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    int v_43;
    uint v_44;
    bool v_45;
    bool sc;
    bool v_46;
    uint TSize_ret;
    bool v_47;
    bool sc_1;
    bool v_48;
    bool v_49;
    bool v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint LoadBits_ret;
    bool v_54;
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
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    bool v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    float v_82;
    float HalfToFloat_ret;
    bool v_83;
    bool v_84;
    float v_85;
    float v_86;
    float v_87;
    uint v_88;
    uint v_89;
    float v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    float v_96;
    float BitsToFloat_ret;
    bool v_97;
    uint v_98;
    float v_99;
    float v_100;
    bool v_101;
    uint v_102;
    uint v_103;
    float v_104;
    float RMap_ret;
    bool v_105;
    bool sc_2;
    bool v_106;
    float v_107;
    float v_108;
    float RCombine_ret;
    bool v_109;
    bool sc_3;
    bool v_110;
    uint v_111;
    uint v_112;
    bool v_113;
    uint v_114;
    bool v_115;
    bool sc_4;
    uint v_116;
    uint v_117;
    bool v_118;
    uint v_119;
    bool v_120;
    bool sc_5;
    float v_121;
    float cond;
    float v_122;
    float v_123;
    uint v_124;
    uint s;
    bool v_125;
    bool v_126;
    float v_127;
    uint v_128;
    float v_129;
    float v_130;
    float RCombine_ret_1;
    bool v_131;
    bool sc_6;
    bool v_132;
    uint v_133;
    uint v_134;
    bool v_135;
    uint v_136;
    bool v_137;
    bool sc_7;
    uint v_138;
    uint v_139;
    bool v_140;
    uint v_141;
    bool v_142;
    bool sc_8;
    float v_143;
    float cond_1;
    float v_144;
    float v_145;
    uint v_146;
    float v_147;
    bool v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    bool v_155;
    bool sc_9;
    bool v_156;
    uint TSize_ret_1;
    bool v_157;
    bool sc_10;
    bool v_158;
    bool v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    bool v_167;
    bool v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint cond_2;
    uint word;
    uint l;
    bool v_172;
    uint v_173;
    int v_174;
    int v_175;
    int v_176;
    bool v_177;
    int v_178;
    bool v_179;
    bool sc_11;
    uint v_180;
    uint cond_3;
    uint v_181;
    uint v_182;
    uint r_3;
    uint base_1;
    int d_2;
    bool v_183;
    int t_4;
    uint v_184;
    uint v_185;
    int t_5;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    int v_190;
    uint v_191;
    uint v_192;
    bool v_193;
    float RIdentity_ret_1;
    bool v_194;
    bool v_195;
    float acc_1;
    uint r_4;
    bool v_196;
    uint r_5;
    uint off_1;
    int d_3;
    bool v_197;
    int t_6;
    uint v_198;
    uint v_199;
    int t_7;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    int v_204;
    uint v_205;
    bool sc_12;
    bool v_206;
    uint TSize_ret_2;
    bool v_207;
    bool sc_13;
    bool v_208;
    bool v_209;
    bool v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint LoadBits_ret_1;
    bool v_214;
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
    uint v_237;
    bool v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    float v_242;
    float HalfToFloat_ret_1;
    bool v_243;
    bool v_244;
    float v_245;
    float v_246;
    float v_247;
    uint v_248;
    uint v_249;
    float v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    float v_256;
    float BitsToFloat_ret_1;
    bool v_257;
    uint v_258;
    float v_259;
    float v_260;
    bool v_261;
    uint v_262;
    uint v_263;
    float v_264;
    float RMap_ret_1;
    bool v_265;
    bool sc_14;
    bool v_266;
    float v_267;
    float v_268;
    float RCombine_ret_2;
    bool v_269;
    bool sc_15;
    bool v_270;
    uint v_271;
    uint v_272;
    bool v_273;
    uint v_274;
    bool v_275;
    bool sc_16;
    uint v_276;
    uint v_277;
    bool v_278;
    uint v_279;
    bool v_280;
    bool sc_17;
    float v_281;
    float cond_4;
    float v_282;
    float v_283;
    uint v_284;
    uint s_1;
    bool v_285;
    bool v_286;
    float v_287;
    uint v_288;
    float v_289;
    float v_290;
    float RCombine_ret_3;
    bool v_291;
    bool sc_18;
    bool v_292;
    uint v_293;
    uint v_294;
    bool v_295;
    uint v_296;
    bool v_297;
    bool sc_19;
    uint v_298;
    uint v_299;
    bool v_300;
    uint v_301;
    bool v_302;
    bool sc_20;
    float v_303;
    float cond_5;
    float v_304;
    float v_305;
    uint v_306;
    float v_307;
    bool v_308;
    float v_309;
    float v_310;
    float RFinal_ret;
    bool v_311;
    float v_312;
    bool v_313;
    float v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    bool v_319;
    uint v_320;
    uint FloatToHalf_ret;
    bool v_321;
    uint v_322;
    bool v_323;
    uint v_324;
    bool v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    bool v_337;
    bool sc_21;
    bool v_338;
    uint v_339;
    bool v_340;
    bool sc_22;
    uint v_341;
    uint q;
    uint v_342;
    uint v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    bool v_349;
    bool sc_23;
    bool v_350;
    uint v_351;
    bool v_352;
    bool sc_24;
    uint v_353;
    uint q_1;
    uint v_354;
    uint FloatToBits_ret;
    bool v_355;
    uint v_356;
    uint v_357;
    bool v_358;
    uint v_359;
    bool v_360;
    bool sc_25;
    uint v_361;
    uint v_362;
    uint v_363;
    uint FloatToBF16_ret;
    uint v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    bool v_372;
    uint cond_6;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint cond_7;
    uint word_1;
    uint v_380;
    bool v_381;
    uint v_382;
    uint v_383;
    v = RdPartial_gid;
    v_1 = RdPartial_tid;
    while (true) {
        v_2 = v.y;
        v_3 = rp.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = rp.chunks;
        v_9 = v_8 > 1u;
        if (v_9) {
            v_10 = v_6 / v_8;
            v_11 = v_6 % v_8;
            v_12 = rp.outputs;
            v_13 = v_10 >= v_12;
            if (v_13) {
                break;
            }
            v_14 = rp.chunkLen;
            v_15 = v_11 * v_14;
            v_16 = rp.rlen;
            v_17 = v_15 + v_14;
            v_18 = min(v_16, v_17);
            v_19 = rp.xoff;
            r = v_10;
            base = 0u;
            d = 3;
            while (true) {
                v_20 = d >= 0;
                if (!(v_20)) {
                    break;
                }
                t = d;
                v_21 = rp.kdims[t];
                v_22 = r % v_21;
                t_1 = d;
                v_23 = rp.kstr[t_1];
                v_24 = v_22 * v_23;
                v_25 = base + v_24;
                v_26 = r / v_21;
                v_27 = d - 1;
                r = v_26;
                base = v_25;
                d = v_27;
            }
            v_28 = v_19 + base;
            v_29 = rp.op;
            while (true) {
                v_30 = v_29 == 4u;
                if (v_30) {
                    RIdentity_ret = 1.0f;
                    break;
                }
                v_31 = v_29 == 2u;
                if (v_31) {
                    RIdentity_ret = as_type<float>(4286578688u);
                    break;
                }
                v_32 = v_29 == 3u;
                if (v_32) {
                    RIdentity_ret = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret = 0.0f;
                break;
            }
            v_33 = v_15 + v_7;
            acc = RIdentity_ret;
            r_1 = v_33;
            while (true) {
                v_34 = r_1 < v_18;
                if (!(v_34)) {
                    break;
                }
                v_35 = rp.ty;
                r_2 = r_1;
                off = 0u;
                d_1 = 3;
                while (true) {
                    v_36 = d_1 >= 0;
                    if (!(v_36)) {
                        break;
                    }
                    t_2 = d_1;
                    v_37 = rp.rdims[t_2];
                    v_38 = r_2 % v_37;
                    t_3 = d_1;
                    v_39 = rp.rstr[t_3];
                    v_40 = v_38 * v_39;
                    v_41 = off + v_40;
                    v_42 = r_2 / v_37;
                    v_43 = d_1 - 1;
                    r_2 = v_42;
                    off = v_41;
                    d_1 = v_43;
                }
                v_44 = v_28 + off;
                while (true) {
                    v_45 = v_35 == 1u;
                    if (v_45) {
                        sc = v_45;
                    } else {
                        v_46 = v_35 == 2u;
                        sc = v_46;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_47 = v_35 == 6u;
                    if (v_47) {
                        sc_1 = v_47;
                    } else {
                        v_48 = v_35 == 7u;
                        sc_1 = v_48;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_49 = v_35 == 5u;
                    if (v_49) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_50 = TSize_ret == 4u;
                    if (v_50) {
                        v_51 = v_44 * 4u;
                        v_52 = v_51 >> 2u;
                        v_53 = RX.data[v_52];
                        LoadBits_ret = v_53;
                        break;
                    }
                    v_54 = TSize_ret == 2u;
                    if (v_54) {
                        v_55 = v_44 >> 1u;
                        v_56 = v_55 * 4u;
                        v_57 = v_56 >> 2u;
                        v_58 = RX.data[v_57];
                        v_59 = v_44 & 1u;
                        v_60 = v_59 * 16u;
                        v_61 = v_60 & 31u;
                        v_62 = v_58 >> ((v_61 & 31u));
                        v_63 = v_62 & 65535u;
                        LoadBits_ret = v_63;
                        break;
                    }
                    v_64 = v_44 >> 2u;
                    v_65 = v_64 * 4u;
                    v_66 = v_65 >> 2u;
                    v_67 = RX.data[v_66];
                    v_68 = v_44 & 3u;
                    v_69 = v_68 * 8u;
                    v_70 = v_69 & 31u;
                    v_71 = v_67 >> ((v_70 & 31u));
                    v_72 = v_71 & 255u;
                    LoadBits_ret = v_72;
                    break;
                }
                while (true) {
                    if (v_45) {
                        while (true) {
                            v_73 = LoadBits_ret & 32768u;
                            v_74 = v_73 << 16u;
                            v_75 = LoadBits_ret >> 10u;
                            v_76 = v_75 & 31u;
                            v_77 = LoadBits_ret & 1023u;
                            v_78 = v_76 == 31u;
                            if (v_78) {
                                v_79 = v_74 | 2139095040u;
                                v_80 = v_77 << 13u;
                                v_81 = v_79 | v_80;
                                v_82 = as_type<float>(v_81);
                                HalfToFloat_ret = v_82;
                                break;
                            }
                            v_83 = v_76 == 0u;
                            if (v_83) {
                                v_84 = v_77 == 0u;
                                if (v_84) {
                                    v_85 = as_type<float>(v_74);
                                    HalfToFloat_ret = v_85;
                                    break;
                                }
                                v_86 = float(v_77);
                                v_87 = v_86 * (5.9604645e-08f);
                                v_88 = as_type<uint>(v_87);
                                v_89 = v_88 | v_74;
                                v_90 = as_type<float>(v_89);
                                HalfToFloat_ret = v_90;
                                break;
                            }
                            v_91 = v_76 + 112u;
                            v_92 = v_91 << 23u;
                            v_93 = v_74 | v_92;
                            v_94 = v_77 << 13u;
                            v_95 = v_93 | v_94;
                            v_96 = as_type<float>(v_95);
                            HalfToFloat_ret = v_96;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_97 = v_35 == 2u;
                    if (v_97) {
                        v_98 = LoadBits_ret << 16u;
                        v_99 = as_type<float>(v_98);
                        BitsToFloat_ret = v_99;
                        break;
                    }
                    v_100 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_100;
                    break;
                }
                while (true) {
                    v_101 = v_29 == 5u;
                    if (v_101) {
                        v_102 = as_type<uint>(BitsToFloat_ret);
                        v_103 = v_102 & 2147483647u;
                        v_104 = as_type<float>(v_103);
                        RMap_ret = v_104;
                        break;
                    }
                    v_105 = v_29 == 6u;
                    if (v_105) {
                        sc_2 = v_105;
                    } else {
                        v_106 = v_29 == 7u;
                        sc_2 = v_106;
                    }
                    if (sc_2) {
                        v_107 = BitsToFloat_ret * BitsToFloat_ret;
                        RMap_ret = v_107;
                        break;
                    }
                    RMap_ret = BitsToFloat_ret;
                    break;
                }
                while (true) {
                    if (v_30) {
                        v_108 = acc * RMap_ret;
                        RCombine_ret = v_108;
                        break;
                    }
                    v_109 = v_29 == 2u;
                    if (v_109) {
                        sc_3 = v_109;
                    } else {
                        v_110 = v_29 == 3u;
                        sc_3 = v_110;
                    }
                    if (sc_3) {
                        v_111 = as_type<uint>(acc);
                        v_112 = v_111 & 2139095040u;
                        v_113 = v_112 == 2139095040u;
                        if (v_113) {
                            v_114 = v_111 & 8388607u;
                            v_115 = v_114 != 0u;
                            sc_4 = v_115;
                        } else {
                            sc_4 = v_113;
                        }
                        if (sc_4) {
                            RCombine_ret = acc;
                            break;
                        }
                        v_116 = as_type<uint>(RMap_ret);
                        v_117 = v_116 & 2139095040u;
                        v_118 = v_117 == 2139095040u;
                        if (v_118) {
                            v_119 = v_116 & 8388607u;
                            v_120 = v_119 != 0u;
                            sc_5 = v_120;
                        } else {
                            sc_5 = v_118;
                        }
                        if (sc_5) {
                            RCombine_ret = RMap_ret;
                            break;
                        }
                        if (v_109) {
                            v_121 = max(acc, RMap_ret);
                            cond = v_121;
                        } else {
                            v_122 = min(acc, RMap_ret);
                            cond = v_122;
                        }
                        RCombine_ret = cond;
                        break;
                    }
                    v_123 = acc + RMap_ret;
                    RCombine_ret = v_123;
                    break;
                }
                v_124 = r_1 + 256u;
                acc = RCombine_ret;
                r_1 = v_124;
            }
            rsh[v_7] = acc;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s = 128u;
            while (true) {
                v_125 = s > 0u;
                if (!(v_125)) {
                    break;
                }
                v_126 = v_7 < s;
                if (v_126) {
                    v_127 = rsh[v_7];
                    v_128 = v_7 + s;
                    v_129 = rsh[v_128];
                    while (true) {
                        if (v_30) {
                            v_130 = v_127 * v_129;
                            RCombine_ret_1 = v_130;
                            break;
                        }
                        v_131 = v_29 == 2u;
                        if (v_131) {
                            sc_6 = v_131;
                        } else {
                            v_132 = v_29 == 3u;
                            sc_6 = v_132;
                        }
                        if (sc_6) {
                            v_133 = as_type<uint>(v_127);
                            v_134 = v_133 & 2139095040u;
                            v_135 = v_134 == 2139095040u;
                            if (v_135) {
                                v_136 = v_133 & 8388607u;
                                v_137 = v_136 != 0u;
                                sc_7 = v_137;
                            } else {
                                sc_7 = v_135;
                            }
                            if (sc_7) {
                                RCombine_ret_1 = v_127;
                                break;
                            }
                            v_138 = as_type<uint>(v_129);
                            v_139 = v_138 & 2139095040u;
                            v_140 = v_139 == 2139095040u;
                            if (v_140) {
                                v_141 = v_138 & 8388607u;
                                v_142 = v_141 != 0u;
                                sc_8 = v_142;
                            } else {
                                sc_8 = v_140;
                            }
                            if (sc_8) {
                                RCombine_ret_1 = v_129;
                                break;
                            }
                            if (v_131) {
                                v_143 = max(v_127, v_129);
                                cond_1 = v_143;
                            } else {
                                v_144 = min(v_127, v_129);
                                cond_1 = v_144;
                            }
                            RCombine_ret_1 = cond_1;
                            break;
                        }
                        v_145 = v_127 + v_129;
                        RCombine_ret_1 = v_145;
                        break;
                    }
                    rsh[v_7] = RCombine_ret_1;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_146 = s >> 1u;
                s = v_146;
            }
            v_147 = rsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_148 = v_7 == 0u;
            if (v_148) {
                v_149 = rp.scoff;
                v_150 = v_149 + v_6;
                v_151 = v_150 * 4u;
                v_152 = v_151 >> 2u;
                v_153 = as_type<uint>(v_147);
                RP.data[v_152] = v_153;
            }
            break;
        }
        v_154 = rp.ty;
        while (true) {
            v_155 = v_154 == 1u;
            if (v_155) {
                sc_9 = v_155;
            } else {
                v_156 = v_154 == 2u;
                sc_9 = v_156;
            }
            if (sc_9) {
                TSize_ret_1 = 2u;
                break;
            }
            v_157 = v_154 == 6u;
            if (v_157) {
                sc_10 = v_157;
            } else {
                v_158 = v_154 == 7u;
                sc_10 = v_158;
            }
            if (sc_10) {
                TSize_ret_1 = 1u;
                break;
            }
            v_159 = v_154 == 5u;
            if (v_159) {
                TSize_ret_1 = 8u;
                break;
            }
            TSize_ret_1 = 4u;
            break;
        }
        v_160 = 4u / TSize_ret_1;
        v_161 = rp.ooff;
        v_162 = v_161 / v_160;
        v_163 = v_6 + v_162;
        v_164 = v_163 * v_160;
        v_165 = rp.outputs;
        v_166 = v_161 + v_165;
        v_167 = v_164 >= v_166;
        if (v_167) {
            break;
        }
        v_168 = v_160 > 1u;
        if (v_168) {
            v_169 = v_163 * 4u;
            v_170 = v_169 >> 2u;
            v_171 = RO.data[v_170];
            cond_2 = v_171;
        } else {
            cond_2 = 0u;
        }
        word = cond_2;
        l = 0u;
        while (true) {
            v_172 = l < v_160;
            if (!(v_172)) {
                break;
            }
            v_173 = v_164 + l;
            v_174 = int(v_173);
            v_175 = int(v_161);
            v_176 = v_174 - v_175;
            v_177 = v_176 >= 0;
            if (v_177) {
                v_178 = int(v_165);
                v_179 = v_176 < v_178;
                sc_11 = v_179;
            } else {
                sc_11 = v_177;
            }
            if (sc_11) {
                v_180 = uint(v_176);
                cond_3 = v_180;
            } else {
                cond_3 = 0u;
            }
            v_181 = rp.rlen;
            v_182 = rp.xoff;
            r_3 = cond_3;
            base_1 = 0u;
            d_2 = 3;
            while (true) {
                v_183 = d_2 >= 0;
                if (!(v_183)) {
                    break;
                }
                t_4 = d_2;
                v_184 = rp.kdims[t_4];
                v_185 = r_3 % v_184;
                t_5 = d_2;
                v_186 = rp.kstr[t_5];
                v_187 = v_185 * v_186;
                v_188 = base_1 + v_187;
                v_189 = r_3 / v_184;
                v_190 = d_2 - 1;
                r_3 = v_189;
                base_1 = v_188;
                d_2 = v_190;
            }
            v_191 = v_182 + base_1;
            v_192 = rp.op;
            while (true) {
                v_193 = v_192 == 4u;
                if (v_193) {
                    RIdentity_ret_1 = 1.0f;
                    break;
                }
                v_194 = v_192 == 2u;
                if (v_194) {
                    RIdentity_ret_1 = as_type<float>(4286578688u);
                    break;
                }
                v_195 = v_192 == 3u;
                if (v_195) {
                    RIdentity_ret_1 = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret_1 = 0.0f;
                break;
            }
            acc_1 = RIdentity_ret_1;
            r_4 = v_7;
            while (true) {
                v_196 = r_4 < v_181;
                if (!(v_196)) {
                    break;
                }
                r_5 = r_4;
                off_1 = 0u;
                d_3 = 3;
                while (true) {
                    v_197 = d_3 >= 0;
                    if (!(v_197)) {
                        break;
                    }
                    t_6 = d_3;
                    v_198 = rp.rdims[t_6];
                    v_199 = r_5 % v_198;
                    t_7 = d_3;
                    v_200 = rp.rstr[t_7];
                    v_201 = v_199 * v_200;
                    v_202 = off_1 + v_201;
                    v_203 = r_5 / v_198;
                    v_204 = d_3 - 1;
                    r_5 = v_203;
                    off_1 = v_202;
                    d_3 = v_204;
                }
                v_205 = v_191 + off_1;
                while (true) {
                    if (v_155) {
                        sc_12 = v_155;
                    } else {
                        v_206 = v_154 == 2u;
                        sc_12 = v_206;
                    }
                    if (sc_12) {
                        TSize_ret_2 = 2u;
                        break;
                    }
                    v_207 = v_154 == 6u;
                    if (v_207) {
                        sc_13 = v_207;
                    } else {
                        v_208 = v_154 == 7u;
                        sc_13 = v_208;
                    }
                    if (sc_13) {
                        TSize_ret_2 = 1u;
                        break;
                    }
                    v_209 = v_154 == 5u;
                    if (v_209) {
                        TSize_ret_2 = 8u;
                        break;
                    }
                    TSize_ret_2 = 4u;
                    break;
                }
                while (true) {
                    v_210 = TSize_ret_2 == 4u;
                    if (v_210) {
                        v_211 = v_205 * 4u;
                        v_212 = v_211 >> 2u;
                        v_213 = RX.data[v_212];
                        LoadBits_ret_1 = v_213;
                        break;
                    }
                    v_214 = TSize_ret_2 == 2u;
                    if (v_214) {
                        v_215 = v_205 >> 1u;
                        v_216 = v_215 * 4u;
                        v_217 = v_216 >> 2u;
                        v_218 = RX.data[v_217];
                        v_219 = v_205 & 1u;
                        v_220 = v_219 * 16u;
                        v_221 = v_220 & 31u;
                        v_222 = v_218 >> ((v_221 & 31u));
                        v_223 = v_222 & 65535u;
                        LoadBits_ret_1 = v_223;
                        break;
                    }
                    v_224 = v_205 >> 2u;
                    v_225 = v_224 * 4u;
                    v_226 = v_225 >> 2u;
                    v_227 = RX.data[v_226];
                    v_228 = v_205 & 3u;
                    v_229 = v_228 * 8u;
                    v_230 = v_229 & 31u;
                    v_231 = v_227 >> ((v_230 & 31u));
                    v_232 = v_231 & 255u;
                    LoadBits_ret_1 = v_232;
                    break;
                }
                while (true) {
                    if (v_155) {
                        while (true) {
                            v_233 = LoadBits_ret_1 & 32768u;
                            v_234 = v_233 << 16u;
                            v_235 = LoadBits_ret_1 >> 10u;
                            v_236 = v_235 & 31u;
                            v_237 = LoadBits_ret_1 & 1023u;
                            v_238 = v_236 == 31u;
                            if (v_238) {
                                v_239 = v_234 | 2139095040u;
                                v_240 = v_237 << 13u;
                                v_241 = v_239 | v_240;
                                v_242 = as_type<float>(v_241);
                                HalfToFloat_ret_1 = v_242;
                                break;
                            }
                            v_243 = v_236 == 0u;
                            if (v_243) {
                                v_244 = v_237 == 0u;
                                if (v_244) {
                                    v_245 = as_type<float>(v_234);
                                    HalfToFloat_ret_1 = v_245;
                                    break;
                                }
                                v_246 = float(v_237);
                                v_247 = v_246 * (5.9604645e-08f);
                                v_248 = as_type<uint>(v_247);
                                v_249 = v_248 | v_234;
                                v_250 = as_type<float>(v_249);
                                HalfToFloat_ret_1 = v_250;
                                break;
                            }
                            v_251 = v_236 + 112u;
                            v_252 = v_251 << 23u;
                            v_253 = v_234 | v_252;
                            v_254 = v_237 << 13u;
                            v_255 = v_253 | v_254;
                            v_256 = as_type<float>(v_255);
                            HalfToFloat_ret_1 = v_256;
                            break;
                        }
                        BitsToFloat_ret_1 = HalfToFloat_ret_1;
                        break;
                    }
                    v_257 = v_154 == 2u;
                    if (v_257) {
                        v_258 = LoadBits_ret_1 << 16u;
                        v_259 = as_type<float>(v_258);
                        BitsToFloat_ret_1 = v_259;
                        break;
                    }
                    v_260 = as_type<float>(LoadBits_ret_1);
                    BitsToFloat_ret_1 = v_260;
                    break;
                }
                while (true) {
                    v_261 = v_192 == 5u;
                    if (v_261) {
                        v_262 = as_type<uint>(BitsToFloat_ret_1);
                        v_263 = v_262 & 2147483647u;
                        v_264 = as_type<float>(v_263);
                        RMap_ret_1 = v_264;
                        break;
                    }
                    v_265 = v_192 == 6u;
                    if (v_265) {
                        sc_14 = v_265;
                    } else {
                        v_266 = v_192 == 7u;
                        sc_14 = v_266;
                    }
                    if (sc_14) {
                        v_267 = BitsToFloat_ret_1 * BitsToFloat_ret_1;
                        RMap_ret_1 = v_267;
                        break;
                    }
                    RMap_ret_1 = BitsToFloat_ret_1;
                    break;
                }
                while (true) {
                    if (v_193) {
                        v_268 = acc_1 * RMap_ret_1;
                        RCombine_ret_2 = v_268;
                        break;
                    }
                    v_269 = v_192 == 2u;
                    if (v_269) {
                        sc_15 = v_269;
                    } else {
                        v_270 = v_192 == 3u;
                        sc_15 = v_270;
                    }
                    if (sc_15) {
                        v_271 = as_type<uint>(acc_1);
                        v_272 = v_271 & 2139095040u;
                        v_273 = v_272 == 2139095040u;
                        if (v_273) {
                            v_274 = v_271 & 8388607u;
                            v_275 = v_274 != 0u;
                            sc_16 = v_275;
                        } else {
                            sc_16 = v_273;
                        }
                        if (sc_16) {
                            RCombine_ret_2 = acc_1;
                            break;
                        }
                        v_276 = as_type<uint>(RMap_ret_1);
                        v_277 = v_276 & 2139095040u;
                        v_278 = v_277 == 2139095040u;
                        if (v_278) {
                            v_279 = v_276 & 8388607u;
                            v_280 = v_279 != 0u;
                            sc_17 = v_280;
                        } else {
                            sc_17 = v_278;
                        }
                        if (sc_17) {
                            RCombine_ret_2 = RMap_ret_1;
                            break;
                        }
                        if (v_269) {
                            v_281 = max(acc_1, RMap_ret_1);
                            cond_4 = v_281;
                        } else {
                            v_282 = min(acc_1, RMap_ret_1);
                            cond_4 = v_282;
                        }
                        RCombine_ret_2 = cond_4;
                        break;
                    }
                    v_283 = acc_1 + RMap_ret_1;
                    RCombine_ret_2 = v_283;
                    break;
                }
                v_284 = r_4 + 256u;
                acc_1 = RCombine_ret_2;
                r_4 = v_284;
            }
            rsh[v_7] = acc_1;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s_1 = 128u;
            while (true) {
                v_285 = s_1 > 0u;
                if (!(v_285)) {
                    break;
                }
                v_286 = v_7 < s_1;
                if (v_286) {
                    v_287 = rsh[v_7];
                    v_288 = v_7 + s_1;
                    v_289 = rsh[v_288];
                    while (true) {
                        if (v_193) {
                            v_290 = v_287 * v_289;
                            RCombine_ret_3 = v_290;
                            break;
                        }
                        v_291 = v_192 == 2u;
                        if (v_291) {
                            sc_18 = v_291;
                        } else {
                            v_292 = v_192 == 3u;
                            sc_18 = v_292;
                        }
                        if (sc_18) {
                            v_293 = as_type<uint>(v_287);
                            v_294 = v_293 & 2139095040u;
                            v_295 = v_294 == 2139095040u;
                            if (v_295) {
                                v_296 = v_293 & 8388607u;
                                v_297 = v_296 != 0u;
                                sc_19 = v_297;
                            } else {
                                sc_19 = v_295;
                            }
                            if (sc_19) {
                                RCombine_ret_3 = v_287;
                                break;
                            }
                            v_298 = as_type<uint>(v_289);
                            v_299 = v_298 & 2139095040u;
                            v_300 = v_299 == 2139095040u;
                            if (v_300) {
                                v_301 = v_298 & 8388607u;
                                v_302 = v_301 != 0u;
                                sc_20 = v_302;
                            } else {
                                sc_20 = v_300;
                            }
                            if (sc_20) {
                                RCombine_ret_3 = v_289;
                                break;
                            }
                            if (v_291) {
                                v_303 = max(v_287, v_289);
                                cond_5 = v_303;
                            } else {
                                v_304 = min(v_287, v_289);
                                cond_5 = v_304;
                            }
                            RCombine_ret_3 = cond_5;
                            break;
                        }
                        v_305 = v_287 + v_289;
                        RCombine_ret_3 = v_305;
                        break;
                    }
                    rsh[v_7] = RCombine_ret_3;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_306 = s_1 >> 1u;
                s_1 = v_306;
            }
            v_307 = rsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (sc_11) {
                while (true) {
                    v_308 = v_192 == 1u;
                    if (v_308) {
                        v_309 = float(v_181);
                        v_310 = v_307 / v_309;
                        RFinal_ret = v_310;
                        break;
                    }
                    v_311 = v_192 == 6u;
                    if (v_311) {
                        v_312 = sqrt(v_307);
                        RFinal_ret = v_312;
                        break;
                    }
                    v_313 = v_192 == 8u;
                    if (v_313) {
                        v_314 = log(v_307);
                        RFinal_ret = v_314;
                        break;
                    }
                    RFinal_ret = v_307;
                    break;
                }
                while (true) {
                    if (v_155) {
                        while (true) {
                            v_315 = as_type<uint>(RFinal_ret);
                            v_316 = v_315 >> 16u;
                            v_317 = v_316 & 32768u;
                            v_318 = v_315 & 2147483647u;
                            v_319 = v_318 > 2139095040u;
                            if (v_319) {
                                v_320 = v_317 | 32256u;
                                FloatToHalf_ret = v_320;
                                break;
                            }
                            v_321 = v_318 >= 1199566848u;
                            if (v_321) {
                                v_322 = v_317 | 31744u;
                                FloatToHalf_ret = v_322;
                                break;
                            }
                            v_323 = v_318 < 855638017u;
                            if (v_323) {
                                FloatToHalf_ret = v_317;
                                break;
                            }
                            v_324 = v_318 >> 23u;
                            v_325 = v_324 < 113u;
                            if (v_325) {
                                v_326 = v_318 & 8388607u;
                                v_327 = v_326 | 8388608u;
                                v_328 = 126u - v_324;
                                v_329 = v_328 & 31u;
                                v_330 = v_327 >> ((v_329 & 31u));
                                v_331 = 1u << ((v_329 & 31u));
                                v_332 = v_331 - 1u;
                                v_333 = v_327 & v_332;
                                v_334 = v_328 - 1u;
                                v_335 = v_334 & 31u;
                                v_336 = 1u << ((v_335 & 31u));
                                v_337 = v_333 > v_336;
                                if (v_337) {
                                    sc_21 = v_337;
                                } else {
                                    v_338 = v_333 == v_336;
                                    if (v_338) {
                                        v_339 = v_330 & 1u;
                                        v_340 = v_339 != 0u;
                                        sc_22 = v_340;
                                    } else {
                                        sc_22 = v_338;
                                    }
                                    sc_21 = sc_22;
                                }
                                if (sc_21) {
                                    v_341 = v_330 + 1u;
                                    q = v_341;
                                } else {
                                    q = v_330;
                                }
                                v_342 = v_317 | q;
                                FloatToHalf_ret = v_342;
                                break;
                            }
                            v_343 = v_318 & 8388607u;
                            v_344 = v_324 - 112u;
                            v_345 = v_344 << 10u;
                            v_346 = v_343 >> 13u;
                            v_347 = v_345 | v_346;
                            v_348 = v_343 & 8191u;
                            v_349 = v_348 > 4096u;
                            if (v_349) {
                                sc_23 = v_349;
                            } else {
                                v_350 = v_348 == 4096u;
                                if (v_350) {
                                    v_351 = v_347 & 1u;
                                    v_352 = v_351 != 0u;
                                    sc_24 = v_352;
                                } else {
                                    sc_24 = v_350;
                                }
                                sc_23 = sc_24;
                            }
                            if (sc_23) {
                                v_353 = v_347 + 1u;
                                q_1 = v_353;
                            } else {
                                q_1 = v_347;
                            }
                            v_354 = v_317 | q_1;
                            FloatToHalf_ret = v_354;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_355 = v_154 == 2u;
                    if (v_355) {
                        while (true) {
                            v_356 = as_type<uint>(RFinal_ret);
                            v_357 = v_356 & 2139095040u;
                            v_358 = v_357 == 2139095040u;
                            if (v_358) {
                                v_359 = v_356 & 8388607u;
                                v_360 = v_359 != 0u;
                                sc_25 = v_360;
                            } else {
                                sc_25 = v_358;
                            }
                            if (sc_25) {
                                v_361 = v_356 >> 16u;
                                v_362 = v_361 | 64u;
                                v_363 = v_362 & 65535u;
                                FloatToBF16_ret = v_363;
                                break;
                            }
                            v_364 = v_356 + 32767u;
                            v_365 = v_356 >> 16u;
                            v_366 = v_365 & 1u;
                            v_367 = v_364 + v_366;
                            v_368 = v_367 >> 16u;
                            FloatToBF16_ret = v_368;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_369 = as_type<uint>(RFinal_ret);
                    FloatToBits_ret = v_369;
                    break;
                }
                if (v_168) {
                    v_370 = TSize_ret_1 * 8u;
                    v_371 = l * v_370;
                    v_372 = TSize_ret_1 == 2u;
                    if (v_372) {
                        cond_6 = 65535u;
                    } else {
                        cond_6 = 255u;
                    }
                    v_373 = v_371 & 31u;
                    v_374 = cond_6 << ((v_373 & 31u));
                    v_375 = ~v_374;
                    v_376 = word & v_375;
                    v_377 = FloatToBits_ret << ((v_373 & 31u));
                    v_378 = v_377 & v_374;
                    v_379 = v_376 | v_378;
                    cond_7 = v_379;
                } else {
                    cond_7 = FloatToBits_ret;
                }
                word_1 = cond_7;
            } else {
                word_1 = word;
            }
            v_380 = l + 1u;
            word = word_1;
            l = v_380;
        }
        v_381 = v_7 == 0u;
        if (v_381) {
            v_382 = v_163 * 4u;
            v_383 = v_382 >> 2u;
            RO.data[v_383] = word;
        }
        break;
    }
    return;
}

