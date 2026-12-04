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
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint r;
    uint base;
    int d;
    bool v_18;
    int t;
    uint v_19;
    uint v_20;
    int t_1;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    int v_25;
    uint v_26;
    uint v_27;
    bool v_28;
    float RIdentity_ret;
    bool v_29;
    bool v_30;
    uint v_31;
    float acc;
    uint r_1;
    bool v_32;
    uint v_33;
    uint r_2;
    uint off;
    int d_1;
    bool v_34;
    int t_2;
    uint v_35;
    uint v_36;
    int t_3;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    int v_41;
    uint v_42;
    bool v_43;
    bool sc;
    bool v_44;
    uint TSize_ret;
    bool v_45;
    bool sc_1;
    bool v_46;
    bool v_47;
    bool v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint LoadBits_ret;
    bool v_52;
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
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    bool v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    float v_80;
    float HalfToFloat_ret;
    bool v_81;
    bool v_82;
    float v_83;
    float v_84;
    float v_85;
    uint v_86;
    uint v_87;
    float v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    float v_94;
    float BitsToFloat_ret;
    bool v_95;
    uint v_96;
    float v_97;
    float v_98;
    bool v_99;
    uint v_100;
    uint v_101;
    float v_102;
    float RMap_ret;
    bool v_103;
    bool sc_2;
    bool v_104;
    float v_105;
    float v_106;
    float RCombine_ret;
    bool v_107;
    bool sc_3;
    bool v_108;
    uint v_109;
    uint v_110;
    bool v_111;
    uint v_112;
    bool v_113;
    bool sc_4;
    uint v_114;
    uint v_115;
    bool v_116;
    uint v_117;
    bool v_118;
    bool sc_5;
    float v_119;
    float cond;
    float v_120;
    float v_121;
    uint v_122;
    uint s;
    bool v_123;
    bool v_124;
    float v_125;
    uint v_126;
    float v_127;
    float v_128;
    float RCombine_ret_1;
    bool v_129;
    bool sc_6;
    bool v_130;
    uint v_131;
    uint v_132;
    bool v_133;
    uint v_134;
    bool v_135;
    bool sc_7;
    uint v_136;
    uint v_137;
    bool v_138;
    uint v_139;
    bool v_140;
    bool sc_8;
    float v_141;
    float cond_1;
    float v_142;
    float v_143;
    uint v_144;
    float v_145;
    bool v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    bool v_153;
    bool sc_9;
    bool v_154;
    uint TSize_ret_1;
    bool v_155;
    bool sc_10;
    bool v_156;
    bool v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    bool v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint cond_2;
    uint word;
    uint l;
    bool v_166;
    uint v_167;
    uint v_168;
    int v_169;
    int v_170;
    int v_171;
    bool v_172;
    uint v_173;
    int v_174;
    bool v_175;
    bool sc_11;
    uint v_176;
    uint cond_3;
    uint v_177;
    uint v_178;
    uint r_3;
    uint base_1;
    int d_2;
    bool v_179;
    int t_4;
    uint v_180;
    uint v_181;
    int t_5;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    int v_186;
    uint v_187;
    uint v_188;
    bool v_189;
    float RIdentity_ret_1;
    bool v_190;
    bool v_191;
    float acc_1;
    uint r_4;
    bool v_192;
    uint r_5;
    uint off_1;
    int d_3;
    bool v_193;
    int t_6;
    uint v_194;
    uint v_195;
    int t_7;
    uint v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    int v_200;
    uint v_201;
    bool sc_12;
    bool v_202;
    uint TSize_ret_2;
    bool v_203;
    bool sc_13;
    bool v_204;
    bool v_205;
    bool v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    uint LoadBits_ret_1;
    bool v_210;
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
    bool v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    float v_238;
    float HalfToFloat_ret_1;
    bool v_239;
    bool v_240;
    float v_241;
    float v_242;
    float v_243;
    uint v_244;
    uint v_245;
    float v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    float v_252;
    float BitsToFloat_ret_1;
    bool v_253;
    uint v_254;
    float v_255;
    float v_256;
    bool v_257;
    uint v_258;
    uint v_259;
    float v_260;
    float RMap_ret_1;
    bool v_261;
    bool sc_14;
    bool v_262;
    float v_263;
    float v_264;
    float RCombine_ret_2;
    bool v_265;
    bool sc_15;
    bool v_266;
    uint v_267;
    uint v_268;
    bool v_269;
    uint v_270;
    bool v_271;
    bool sc_16;
    uint v_272;
    uint v_273;
    bool v_274;
    uint v_275;
    bool v_276;
    bool sc_17;
    float v_277;
    float cond_4;
    float v_278;
    float v_279;
    uint v_280;
    uint s_1;
    bool v_281;
    bool v_282;
    float v_283;
    uint v_284;
    float v_285;
    float v_286;
    float RCombine_ret_3;
    bool v_287;
    bool sc_18;
    bool v_288;
    uint v_289;
    uint v_290;
    bool v_291;
    uint v_292;
    bool v_293;
    bool sc_19;
    uint v_294;
    uint v_295;
    bool v_296;
    uint v_297;
    bool v_298;
    bool sc_20;
    float v_299;
    float cond_5;
    float v_300;
    float v_301;
    uint v_302;
    float v_303;
    bool v_304;
    float v_305;
    float v_306;
    float RFinal_ret;
    bool v_307;
    float v_308;
    bool v_309;
    float v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    bool v_315;
    uint v_316;
    uint FloatToHalf_ret;
    bool v_317;
    uint v_318;
    bool v_319;
    uint v_320;
    bool v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
    bool v_333;
    bool sc_21;
    bool v_334;
    uint v_335;
    bool v_336;
    bool sc_22;
    uint v_337;
    uint q;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    uint v_344;
    bool v_345;
    bool sc_23;
    bool v_346;
    uint v_347;
    bool v_348;
    bool sc_24;
    uint v_349;
    uint q_1;
    uint v_350;
    uint FloatToBits_ret;
    bool v_351;
    uint v_352;
    uint v_353;
    bool v_354;
    uint v_355;
    bool v_356;
    bool sc_25;
    uint v_357;
    uint v_358;
    uint v_359;
    uint FloatToBF16_ret;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    bool v_368;
    uint cond_6;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint cond_7;
    uint word_1;
    uint v_376;
    bool v_377;
    uint v_378;
    uint v_379;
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
            v_12 = rp.chunkLen;
            v_13 = v_11 * v_12;
            v_14 = rp.rlen;
            v_15 = v_13 + v_12;
            v_16 = min(v_14, v_15);
            v_17 = rp.xoff;
            r = v_10;
            base = 0u;
            d = 3;
            while (true) {
                v_18 = d >= 0;
                if (!(v_18)) {
                    break;
                }
                t = d;
                v_19 = rp.kdims[t];
                v_20 = r % v_19;
                t_1 = d;
                v_21 = rp.kstr[t_1];
                v_22 = v_20 * v_21;
                v_23 = base + v_22;
                v_24 = r / v_19;
                v_25 = d - 1;
                r = v_24;
                base = v_23;
                d = v_25;
            }
            v_26 = v_17 + base;
            v_27 = rp.op;
            while (true) {
                v_28 = v_27 == 4u;
                if (v_28) {
                    RIdentity_ret = 1.0f;
                    break;
                }
                v_29 = v_27 == 2u;
                if (v_29) {
                    RIdentity_ret = as_type<float>(4286578688u);
                    break;
                }
                v_30 = v_27 == 3u;
                if (v_30) {
                    RIdentity_ret = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret = 0.0f;
                break;
            }
            v_31 = v_13 + v_7;
            acc = RIdentity_ret;
            r_1 = v_31;
            while (true) {
                v_32 = r_1 < v_16;
                if (!(v_32)) {
                    break;
                }
                v_33 = rp.ty;
                r_2 = r_1;
                off = 0u;
                d_1 = 3;
                while (true) {
                    v_34 = d_1 >= 0;
                    if (!(v_34)) {
                        break;
                    }
                    t_2 = d_1;
                    v_35 = rp.rdims[t_2];
                    v_36 = r_2 % v_35;
                    t_3 = d_1;
                    v_37 = rp.rstr[t_3];
                    v_38 = v_36 * v_37;
                    v_39 = off + v_38;
                    v_40 = r_2 / v_35;
                    v_41 = d_1 - 1;
                    r_2 = v_40;
                    off = v_39;
                    d_1 = v_41;
                }
                v_42 = v_26 + off;
                while (true) {
                    v_43 = v_33 == 1u;
                    if (v_43) {
                        sc = v_43;
                    } else {
                        v_44 = v_33 == 2u;
                        sc = v_44;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_45 = v_33 == 6u;
                    if (v_45) {
                        sc_1 = v_45;
                    } else {
                        v_46 = v_33 == 7u;
                        sc_1 = v_46;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_47 = v_33 == 5u;
                    if (v_47) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_48 = TSize_ret == 4u;
                    if (v_48) {
                        v_49 = v_42 * 4u;
                        v_50 = v_49 >> 2u;
                        v_51 = RX.data[v_50];
                        LoadBits_ret = v_51;
                        break;
                    }
                    v_52 = TSize_ret == 2u;
                    if (v_52) {
                        v_53 = v_42 >> 1u;
                        v_54 = v_53 * 4u;
                        v_55 = v_54 >> 2u;
                        v_56 = RX.data[v_55];
                        v_57 = v_42 & 1u;
                        v_58 = v_57 * 16u;
                        v_59 = v_58 & 31u;
                        v_60 = v_56 >> ((v_59 & 31u));
                        v_61 = v_60 & 65535u;
                        LoadBits_ret = v_61;
                        break;
                    }
                    v_62 = v_42 >> 2u;
                    v_63 = v_62 * 4u;
                    v_64 = v_63 >> 2u;
                    v_65 = RX.data[v_64];
                    v_66 = v_42 & 3u;
                    v_67 = v_66 * 8u;
                    v_68 = v_67 & 31u;
                    v_69 = v_65 >> ((v_68 & 31u));
                    v_70 = v_69 & 255u;
                    LoadBits_ret = v_70;
                    break;
                }
                while (true) {
                    if (v_43) {
                        while (true) {
                            v_71 = LoadBits_ret & 32768u;
                            v_72 = v_71 << 16u;
                            v_73 = LoadBits_ret >> 10u;
                            v_74 = v_73 & 31u;
                            v_75 = LoadBits_ret & 1023u;
                            v_76 = v_74 == 31u;
                            if (v_76) {
                                v_77 = v_72 | 2139095040u;
                                v_78 = v_75 << 13u;
                                v_79 = v_77 | v_78;
                                v_80 = as_type<float>(v_79);
                                HalfToFloat_ret = v_80;
                                break;
                            }
                            v_81 = v_74 == 0u;
                            if (v_81) {
                                v_82 = v_75 == 0u;
                                if (v_82) {
                                    v_83 = as_type<float>(v_72);
                                    HalfToFloat_ret = v_83;
                                    break;
                                }
                                v_84 = float(v_75);
                                v_85 = v_84 * (5.9604645e-08f);
                                v_86 = as_type<uint>(v_85);
                                v_87 = v_86 | v_72;
                                v_88 = as_type<float>(v_87);
                                HalfToFloat_ret = v_88;
                                break;
                            }
                            v_89 = v_74 + 112u;
                            v_90 = v_89 << 23u;
                            v_91 = v_72 | v_90;
                            v_92 = v_75 << 13u;
                            v_93 = v_91 | v_92;
                            v_94 = as_type<float>(v_93);
                            HalfToFloat_ret = v_94;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_95 = v_33 == 2u;
                    if (v_95) {
                        v_96 = LoadBits_ret << 16u;
                        v_97 = as_type<float>(v_96);
                        BitsToFloat_ret = v_97;
                        break;
                    }
                    v_98 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_98;
                    break;
                }
                while (true) {
                    v_99 = v_27 == 5u;
                    if (v_99) {
                        v_100 = as_type<uint>(BitsToFloat_ret);
                        v_101 = v_100 & 2147483647u;
                        v_102 = as_type<float>(v_101);
                        RMap_ret = v_102;
                        break;
                    }
                    v_103 = v_27 == 6u;
                    if (v_103) {
                        sc_2 = v_103;
                    } else {
                        v_104 = v_27 == 7u;
                        sc_2 = v_104;
                    }
                    if (sc_2) {
                        v_105 = BitsToFloat_ret * BitsToFloat_ret;
                        RMap_ret = v_105;
                        break;
                    }
                    RMap_ret = BitsToFloat_ret;
                    break;
                }
                while (true) {
                    if (v_28) {
                        v_106 = acc * RMap_ret;
                        RCombine_ret = v_106;
                        break;
                    }
                    v_107 = v_27 == 2u;
                    if (v_107) {
                        sc_3 = v_107;
                    } else {
                        v_108 = v_27 == 3u;
                        sc_3 = v_108;
                    }
                    if (sc_3) {
                        v_109 = as_type<uint>(acc);
                        v_110 = v_109 & 2139095040u;
                        v_111 = v_110 == 2139095040u;
                        if (v_111) {
                            v_112 = v_109 & 8388607u;
                            v_113 = v_112 != 0u;
                            sc_4 = v_113;
                        } else {
                            sc_4 = v_111;
                        }
                        if (sc_4) {
                            RCombine_ret = acc;
                            break;
                        }
                        v_114 = as_type<uint>(RMap_ret);
                        v_115 = v_114 & 2139095040u;
                        v_116 = v_115 == 2139095040u;
                        if (v_116) {
                            v_117 = v_114 & 8388607u;
                            v_118 = v_117 != 0u;
                            sc_5 = v_118;
                        } else {
                            sc_5 = v_116;
                        }
                        if (sc_5) {
                            RCombine_ret = RMap_ret;
                            break;
                        }
                        if (v_107) {
                            v_119 = max(acc, RMap_ret);
                            cond = v_119;
                        } else {
                            v_120 = min(acc, RMap_ret);
                            cond = v_120;
                        }
                        RCombine_ret = cond;
                        break;
                    }
                    v_121 = acc + RMap_ret;
                    RCombine_ret = v_121;
                    break;
                }
                v_122 = r_1 + 256u;
                acc = RCombine_ret;
                r_1 = v_122;
            }
            rsh[v_7] = acc;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s = 128u;
            while (true) {
                v_123 = s > 0u;
                if (!(v_123)) {
                    break;
                }
                v_124 = v_7 < s;
                if (v_124) {
                    v_125 = rsh[v_7];
                    v_126 = v_7 + s;
                    v_127 = rsh[v_126];
                    while (true) {
                        if (v_28) {
                            v_128 = v_125 * v_127;
                            RCombine_ret_1 = v_128;
                            break;
                        }
                        v_129 = v_27 == 2u;
                        if (v_129) {
                            sc_6 = v_129;
                        } else {
                            v_130 = v_27 == 3u;
                            sc_6 = v_130;
                        }
                        if (sc_6) {
                            v_131 = as_type<uint>(v_125);
                            v_132 = v_131 & 2139095040u;
                            v_133 = v_132 == 2139095040u;
                            if (v_133) {
                                v_134 = v_131 & 8388607u;
                                v_135 = v_134 != 0u;
                                sc_7 = v_135;
                            } else {
                                sc_7 = v_133;
                            }
                            if (sc_7) {
                                RCombine_ret_1 = v_125;
                                break;
                            }
                            v_136 = as_type<uint>(v_127);
                            v_137 = v_136 & 2139095040u;
                            v_138 = v_137 == 2139095040u;
                            if (v_138) {
                                v_139 = v_136 & 8388607u;
                                v_140 = v_139 != 0u;
                                sc_8 = v_140;
                            } else {
                                sc_8 = v_138;
                            }
                            if (sc_8) {
                                RCombine_ret_1 = v_127;
                                break;
                            }
                            if (v_129) {
                                v_141 = max(v_125, v_127);
                                cond_1 = v_141;
                            } else {
                                v_142 = min(v_125, v_127);
                                cond_1 = v_142;
                            }
                            RCombine_ret_1 = cond_1;
                            break;
                        }
                        v_143 = v_125 + v_127;
                        RCombine_ret_1 = v_143;
                        break;
                    }
                    rsh[v_7] = RCombine_ret_1;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_144 = s >> 1u;
                s = v_144;
            }
            v_145 = rsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_146 = v_7 == 0u;
            if (v_146) {
                v_147 = rp.scoff;
                v_148 = v_147 + v_6;
                v_149 = v_148 * 4u;
                v_150 = v_149 >> 2u;
                v_151 = as_type<uint>(v_145);
                RP.data[v_150] = v_151;
            }
            break;
        }
        v_152 = rp.ty;
        while (true) {
            v_153 = v_152 == 1u;
            if (v_153) {
                sc_9 = v_153;
            } else {
                v_154 = v_152 == 2u;
                sc_9 = v_154;
            }
            if (sc_9) {
                TSize_ret_1 = 2u;
                break;
            }
            v_155 = v_152 == 6u;
            if (v_155) {
                sc_10 = v_155;
            } else {
                v_156 = v_152 == 7u;
                sc_10 = v_156;
            }
            if (sc_10) {
                TSize_ret_1 = 1u;
                break;
            }
            v_157 = v_152 == 5u;
            if (v_157) {
                TSize_ret_1 = 8u;
                break;
            }
            TSize_ret_1 = 4u;
            break;
        }
        v_158 = 4u / TSize_ret_1;
        v_159 = rp.ooff;
        v_160 = v_159 / v_158;
        v_161 = v_6 + v_160;
        v_162 = v_158 > 1u;
        if (v_162) {
            v_163 = v_161 * 4u;
            v_164 = v_163 >> 2u;
            v_165 = RO.data[v_164];
            cond_2 = v_165;
        } else {
            cond_2 = 0u;
        }
        word = cond_2;
        l = 0u;
        while (true) {
            v_166 = l < v_158;
            if (!(v_166)) {
                break;
            }
            v_167 = v_161 * v_158;
            v_168 = v_167 + l;
            v_169 = int(v_168);
            v_170 = int(v_159);
            v_171 = v_169 - v_170;
            v_172 = v_171 >= 0;
            if (v_172) {
                v_173 = rp.outputs;
                v_174 = int(v_173);
                v_175 = v_171 < v_174;
                sc_11 = v_175;
            } else {
                sc_11 = v_172;
            }
            if (sc_11) {
                v_176 = uint(v_171);
                cond_3 = v_176;
            } else {
                cond_3 = 0u;
            }
            v_177 = rp.rlen;
            v_178 = rp.xoff;
            r_3 = cond_3;
            base_1 = 0u;
            d_2 = 3;
            while (true) {
                v_179 = d_2 >= 0;
                if (!(v_179)) {
                    break;
                }
                t_4 = d_2;
                v_180 = rp.kdims[t_4];
                v_181 = r_3 % v_180;
                t_5 = d_2;
                v_182 = rp.kstr[t_5];
                v_183 = v_181 * v_182;
                v_184 = base_1 + v_183;
                v_185 = r_3 / v_180;
                v_186 = d_2 - 1;
                r_3 = v_185;
                base_1 = v_184;
                d_2 = v_186;
            }
            v_187 = v_178 + base_1;
            v_188 = rp.op;
            while (true) {
                v_189 = v_188 == 4u;
                if (v_189) {
                    RIdentity_ret_1 = 1.0f;
                    break;
                }
                v_190 = v_188 == 2u;
                if (v_190) {
                    RIdentity_ret_1 = as_type<float>(4286578688u);
                    break;
                }
                v_191 = v_188 == 3u;
                if (v_191) {
                    RIdentity_ret_1 = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret_1 = 0.0f;
                break;
            }
            acc_1 = RIdentity_ret_1;
            r_4 = v_7;
            while (true) {
                v_192 = r_4 < v_177;
                if (!(v_192)) {
                    break;
                }
                r_5 = r_4;
                off_1 = 0u;
                d_3 = 3;
                while (true) {
                    v_193 = d_3 >= 0;
                    if (!(v_193)) {
                        break;
                    }
                    t_6 = d_3;
                    v_194 = rp.rdims[t_6];
                    v_195 = r_5 % v_194;
                    t_7 = d_3;
                    v_196 = rp.rstr[t_7];
                    v_197 = v_195 * v_196;
                    v_198 = off_1 + v_197;
                    v_199 = r_5 / v_194;
                    v_200 = d_3 - 1;
                    r_5 = v_199;
                    off_1 = v_198;
                    d_3 = v_200;
                }
                v_201 = v_187 + off_1;
                while (true) {
                    if (v_153) {
                        sc_12 = v_153;
                    } else {
                        v_202 = v_152 == 2u;
                        sc_12 = v_202;
                    }
                    if (sc_12) {
                        TSize_ret_2 = 2u;
                        break;
                    }
                    v_203 = v_152 == 6u;
                    if (v_203) {
                        sc_13 = v_203;
                    } else {
                        v_204 = v_152 == 7u;
                        sc_13 = v_204;
                    }
                    if (sc_13) {
                        TSize_ret_2 = 1u;
                        break;
                    }
                    v_205 = v_152 == 5u;
                    if (v_205) {
                        TSize_ret_2 = 8u;
                        break;
                    }
                    TSize_ret_2 = 4u;
                    break;
                }
                while (true) {
                    v_206 = TSize_ret_2 == 4u;
                    if (v_206) {
                        v_207 = v_201 * 4u;
                        v_208 = v_207 >> 2u;
                        v_209 = RX.data[v_208];
                        LoadBits_ret_1 = v_209;
                        break;
                    }
                    v_210 = TSize_ret_2 == 2u;
                    if (v_210) {
                        v_211 = v_201 >> 1u;
                        v_212 = v_211 * 4u;
                        v_213 = v_212 >> 2u;
                        v_214 = RX.data[v_213];
                        v_215 = v_201 & 1u;
                        v_216 = v_215 * 16u;
                        v_217 = v_216 & 31u;
                        v_218 = v_214 >> ((v_217 & 31u));
                        v_219 = v_218 & 65535u;
                        LoadBits_ret_1 = v_219;
                        break;
                    }
                    v_220 = v_201 >> 2u;
                    v_221 = v_220 * 4u;
                    v_222 = v_221 >> 2u;
                    v_223 = RX.data[v_222];
                    v_224 = v_201 & 3u;
                    v_225 = v_224 * 8u;
                    v_226 = v_225 & 31u;
                    v_227 = v_223 >> ((v_226 & 31u));
                    v_228 = v_227 & 255u;
                    LoadBits_ret_1 = v_228;
                    break;
                }
                while (true) {
                    if (v_153) {
                        while (true) {
                            v_229 = LoadBits_ret_1 & 32768u;
                            v_230 = v_229 << 16u;
                            v_231 = LoadBits_ret_1 >> 10u;
                            v_232 = v_231 & 31u;
                            v_233 = LoadBits_ret_1 & 1023u;
                            v_234 = v_232 == 31u;
                            if (v_234) {
                                v_235 = v_230 | 2139095040u;
                                v_236 = v_233 << 13u;
                                v_237 = v_235 | v_236;
                                v_238 = as_type<float>(v_237);
                                HalfToFloat_ret_1 = v_238;
                                break;
                            }
                            v_239 = v_232 == 0u;
                            if (v_239) {
                                v_240 = v_233 == 0u;
                                if (v_240) {
                                    v_241 = as_type<float>(v_230);
                                    HalfToFloat_ret_1 = v_241;
                                    break;
                                }
                                v_242 = float(v_233);
                                v_243 = v_242 * (5.9604645e-08f);
                                v_244 = as_type<uint>(v_243);
                                v_245 = v_244 | v_230;
                                v_246 = as_type<float>(v_245);
                                HalfToFloat_ret_1 = v_246;
                                break;
                            }
                            v_247 = v_232 + 112u;
                            v_248 = v_247 << 23u;
                            v_249 = v_230 | v_248;
                            v_250 = v_233 << 13u;
                            v_251 = v_249 | v_250;
                            v_252 = as_type<float>(v_251);
                            HalfToFloat_ret_1 = v_252;
                            break;
                        }
                        BitsToFloat_ret_1 = HalfToFloat_ret_1;
                        break;
                    }
                    v_253 = v_152 == 2u;
                    if (v_253) {
                        v_254 = LoadBits_ret_1 << 16u;
                        v_255 = as_type<float>(v_254);
                        BitsToFloat_ret_1 = v_255;
                        break;
                    }
                    v_256 = as_type<float>(LoadBits_ret_1);
                    BitsToFloat_ret_1 = v_256;
                    break;
                }
                while (true) {
                    v_257 = v_188 == 5u;
                    if (v_257) {
                        v_258 = as_type<uint>(BitsToFloat_ret_1);
                        v_259 = v_258 & 2147483647u;
                        v_260 = as_type<float>(v_259);
                        RMap_ret_1 = v_260;
                        break;
                    }
                    v_261 = v_188 == 6u;
                    if (v_261) {
                        sc_14 = v_261;
                    } else {
                        v_262 = v_188 == 7u;
                        sc_14 = v_262;
                    }
                    if (sc_14) {
                        v_263 = BitsToFloat_ret_1 * BitsToFloat_ret_1;
                        RMap_ret_1 = v_263;
                        break;
                    }
                    RMap_ret_1 = BitsToFloat_ret_1;
                    break;
                }
                while (true) {
                    if (v_189) {
                        v_264 = acc_1 * RMap_ret_1;
                        RCombine_ret_2 = v_264;
                        break;
                    }
                    v_265 = v_188 == 2u;
                    if (v_265) {
                        sc_15 = v_265;
                    } else {
                        v_266 = v_188 == 3u;
                        sc_15 = v_266;
                    }
                    if (sc_15) {
                        v_267 = as_type<uint>(acc_1);
                        v_268 = v_267 & 2139095040u;
                        v_269 = v_268 == 2139095040u;
                        if (v_269) {
                            v_270 = v_267 & 8388607u;
                            v_271 = v_270 != 0u;
                            sc_16 = v_271;
                        } else {
                            sc_16 = v_269;
                        }
                        if (sc_16) {
                            RCombine_ret_2 = acc_1;
                            break;
                        }
                        v_272 = as_type<uint>(RMap_ret_1);
                        v_273 = v_272 & 2139095040u;
                        v_274 = v_273 == 2139095040u;
                        if (v_274) {
                            v_275 = v_272 & 8388607u;
                            v_276 = v_275 != 0u;
                            sc_17 = v_276;
                        } else {
                            sc_17 = v_274;
                        }
                        if (sc_17) {
                            RCombine_ret_2 = RMap_ret_1;
                            break;
                        }
                        if (v_265) {
                            v_277 = max(acc_1, RMap_ret_1);
                            cond_4 = v_277;
                        } else {
                            v_278 = min(acc_1, RMap_ret_1);
                            cond_4 = v_278;
                        }
                        RCombine_ret_2 = cond_4;
                        break;
                    }
                    v_279 = acc_1 + RMap_ret_1;
                    RCombine_ret_2 = v_279;
                    break;
                }
                v_280 = r_4 + 256u;
                acc_1 = RCombine_ret_2;
                r_4 = v_280;
            }
            rsh[v_7] = acc_1;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s_1 = 128u;
            while (true) {
                v_281 = s_1 > 0u;
                if (!(v_281)) {
                    break;
                }
                v_282 = v_7 < s_1;
                if (v_282) {
                    v_283 = rsh[v_7];
                    v_284 = v_7 + s_1;
                    v_285 = rsh[v_284];
                    while (true) {
                        if (v_189) {
                            v_286 = v_283 * v_285;
                            RCombine_ret_3 = v_286;
                            break;
                        }
                        v_287 = v_188 == 2u;
                        if (v_287) {
                            sc_18 = v_287;
                        } else {
                            v_288 = v_188 == 3u;
                            sc_18 = v_288;
                        }
                        if (sc_18) {
                            v_289 = as_type<uint>(v_283);
                            v_290 = v_289 & 2139095040u;
                            v_291 = v_290 == 2139095040u;
                            if (v_291) {
                                v_292 = v_289 & 8388607u;
                                v_293 = v_292 != 0u;
                                sc_19 = v_293;
                            } else {
                                sc_19 = v_291;
                            }
                            if (sc_19) {
                                RCombine_ret_3 = v_283;
                                break;
                            }
                            v_294 = as_type<uint>(v_285);
                            v_295 = v_294 & 2139095040u;
                            v_296 = v_295 == 2139095040u;
                            if (v_296) {
                                v_297 = v_294 & 8388607u;
                                v_298 = v_297 != 0u;
                                sc_20 = v_298;
                            } else {
                                sc_20 = v_296;
                            }
                            if (sc_20) {
                                RCombine_ret_3 = v_285;
                                break;
                            }
                            if (v_287) {
                                v_299 = max(v_283, v_285);
                                cond_5 = v_299;
                            } else {
                                v_300 = min(v_283, v_285);
                                cond_5 = v_300;
                            }
                            RCombine_ret_3 = cond_5;
                            break;
                        }
                        v_301 = v_283 + v_285;
                        RCombine_ret_3 = v_301;
                        break;
                    }
                    rsh[v_7] = RCombine_ret_3;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_302 = s_1 >> 1u;
                s_1 = v_302;
            }
            v_303 = rsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (sc_11) {
                while (true) {
                    v_304 = v_188 == 1u;
                    if (v_304) {
                        v_305 = float(v_177);
                        v_306 = v_303 / v_305;
                        RFinal_ret = v_306;
                        break;
                    }
                    v_307 = v_188 == 6u;
                    if (v_307) {
                        v_308 = sqrt(v_303);
                        RFinal_ret = v_308;
                        break;
                    }
                    v_309 = v_188 == 8u;
                    if (v_309) {
                        v_310 = log(v_303);
                        RFinal_ret = v_310;
                        break;
                    }
                    RFinal_ret = v_303;
                    break;
                }
                while (true) {
                    if (v_153) {
                        while (true) {
                            v_311 = as_type<uint>(RFinal_ret);
                            v_312 = v_311 >> 16u;
                            v_313 = v_312 & 32768u;
                            v_314 = v_311 & 2147483647u;
                            v_315 = v_314 > 2139095040u;
                            if (v_315) {
                                v_316 = v_313 | 32256u;
                                FloatToHalf_ret = v_316;
                                break;
                            }
                            v_317 = v_314 >= 1199566848u;
                            if (v_317) {
                                v_318 = v_313 | 31744u;
                                FloatToHalf_ret = v_318;
                                break;
                            }
                            v_319 = v_314 < 855638017u;
                            if (v_319) {
                                FloatToHalf_ret = v_313;
                                break;
                            }
                            v_320 = v_314 >> 23u;
                            v_321 = v_320 < 113u;
                            if (v_321) {
                                v_322 = v_314 & 8388607u;
                                v_323 = v_322 | 8388608u;
                                v_324 = 126u - v_320;
                                v_325 = v_324 & 31u;
                                v_326 = v_323 >> ((v_325 & 31u));
                                v_327 = 1u << ((v_325 & 31u));
                                v_328 = v_327 - 1u;
                                v_329 = v_323 & v_328;
                                v_330 = v_324 - 1u;
                                v_331 = v_330 & 31u;
                                v_332 = 1u << ((v_331 & 31u));
                                v_333 = v_329 > v_332;
                                if (v_333) {
                                    sc_21 = v_333;
                                } else {
                                    v_334 = v_329 == v_332;
                                    if (v_334) {
                                        v_335 = v_326 & 1u;
                                        v_336 = v_335 != 0u;
                                        sc_22 = v_336;
                                    } else {
                                        sc_22 = v_334;
                                    }
                                    sc_21 = sc_22;
                                }
                                if (sc_21) {
                                    v_337 = v_326 + 1u;
                                    q = v_337;
                                } else {
                                    q = v_326;
                                }
                                v_338 = v_313 | q;
                                FloatToHalf_ret = v_338;
                                break;
                            }
                            v_339 = v_314 & 8388607u;
                            v_340 = v_320 - 112u;
                            v_341 = v_340 << 10u;
                            v_342 = v_339 >> 13u;
                            v_343 = v_341 | v_342;
                            v_344 = v_339 & 8191u;
                            v_345 = v_344 > 4096u;
                            if (v_345) {
                                sc_23 = v_345;
                            } else {
                                v_346 = v_344 == 4096u;
                                if (v_346) {
                                    v_347 = v_343 & 1u;
                                    v_348 = v_347 != 0u;
                                    sc_24 = v_348;
                                } else {
                                    sc_24 = v_346;
                                }
                                sc_23 = sc_24;
                            }
                            if (sc_23) {
                                v_349 = v_343 + 1u;
                                q_1 = v_349;
                            } else {
                                q_1 = v_343;
                            }
                            v_350 = v_313 | q_1;
                            FloatToHalf_ret = v_350;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_351 = v_152 == 2u;
                    if (v_351) {
                        while (true) {
                            v_352 = as_type<uint>(RFinal_ret);
                            v_353 = v_352 & 2139095040u;
                            v_354 = v_353 == 2139095040u;
                            if (v_354) {
                                v_355 = v_352 & 8388607u;
                                v_356 = v_355 != 0u;
                                sc_25 = v_356;
                            } else {
                                sc_25 = v_354;
                            }
                            if (sc_25) {
                                v_357 = v_352 >> 16u;
                                v_358 = v_357 | 64u;
                                v_359 = v_358 & 65535u;
                                FloatToBF16_ret = v_359;
                                break;
                            }
                            v_360 = v_352 + 32767u;
                            v_361 = v_352 >> 16u;
                            v_362 = v_361 & 1u;
                            v_363 = v_360 + v_362;
                            v_364 = v_363 >> 16u;
                            FloatToBF16_ret = v_364;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_365 = as_type<uint>(RFinal_ret);
                    FloatToBits_ret = v_365;
                    break;
                }
                if (v_162) {
                    v_366 = TSize_ret_1 * 8u;
                    v_367 = l * v_366;
                    v_368 = TSize_ret_1 == 2u;
                    if (v_368) {
                        cond_6 = 65535u;
                    } else {
                        cond_6 = 255u;
                    }
                    v_369 = v_367 & 31u;
                    v_370 = cond_6 << ((v_369 & 31u));
                    v_371 = ~v_370;
                    v_372 = word & v_371;
                    v_373 = FloatToBits_ret << ((v_369 & 31u));
                    v_374 = v_373 & v_370;
                    v_375 = v_372 | v_374;
                    cond_7 = v_375;
                } else {
                    cond_7 = FloatToBits_ret;
                }
                word_1 = cond_7;
            } else {
                word_1 = word;
            }
            v_376 = l + 1u;
            word = word_1;
            l = v_376;
        }
        v_377 = v_7 == 0u;
        if (v_377) {
            v_378 = v_161 * 4u;
            v_379 = v_378 >> 2u;
            RO.data[v_379] = word;
        }
        break;
    }
    return;
}

