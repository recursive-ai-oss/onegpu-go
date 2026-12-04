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
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 256> rsh;
    thread uint3 RdPartial_gid = uint3(RdPartial_gid_in);
    thread uint3 RdPartial_tid = uint3(RdPartial_tid_in);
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
    bool v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    bool v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint r;
    uint base;
    int d;
    bool v_21;
    int t;
    uint v_22;
    uint v_23;
    int t_1;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    int v_28;
    uint v_29;
    uint v_30;
    bool v_31;
    float RIdentity_ret;
    bool v_32;
    bool v_33;
    uint v_34;
    float acc;
    uint r_1;
    bool v_35;
    uint v_36;
    uint r_2;
    uint off;
    int d_1;
    bool v_37;
    int t_2;
    uint v_38;
    uint v_39;
    int t_3;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    int v_44;
    uint v_45;
    bool v_46;
    bool sc;
    bool v_47;
    uint TSize_ret;
    bool v_48;
    bool sc_1;
    bool v_49;
    bool v_50;
    bool v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint LoadBits_ret;
    bool v_55;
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
    uint v_78;
    bool v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    float v_83;
    float HalfToFloat_ret;
    bool v_84;
    bool v_85;
    float v_86;
    float v_87;
    float v_88;
    uint v_89;
    uint v_90;
    float v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    float v_97;
    float BitsToFloat_ret;
    bool v_98;
    uint v_99;
    float v_100;
    float v_101;
    bool v_102;
    uint v_103;
    uint v_104;
    float v_105;
    float RMap_ret;
    bool v_106;
    bool sc_2;
    bool v_107;
    float v_108;
    float v_109;
    float RCombine_ret;
    bool v_110;
    bool sc_3;
    bool v_111;
    uint v_112;
    uint v_113;
    bool v_114;
    uint v_115;
    bool v_116;
    bool sc_4;
    uint v_117;
    uint v_118;
    bool v_119;
    uint v_120;
    bool v_121;
    bool sc_5;
    float v_122;
    float cond;
    float v_123;
    float v_124;
    uint v_125;
    uint s;
    bool v_126;
    bool v_127;
    float v_128;
    uint v_129;
    float v_130;
    float v_131;
    float RCombine_ret_1;
    bool v_132;
    bool sc_6;
    bool v_133;
    uint v_134;
    uint v_135;
    bool v_136;
    uint v_137;
    bool v_138;
    bool sc_7;
    uint v_139;
    uint v_140;
    bool v_141;
    uint v_142;
    bool v_143;
    bool sc_8;
    float v_144;
    float cond_1;
    float v_145;
    float v_146;
    uint v_147;
    float v_148;
    bool v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    bool v_156;
    bool sc_9;
    bool v_157;
    uint TSize_ret_1;
    bool v_158;
    bool sc_10;
    bool v_159;
    bool v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    bool v_168;
    bool v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint cond_2;
    uint word;
    uint l;
    bool v_173;
    uint v_174;
    int v_175;
    int v_176;
    int v_177;
    bool v_178;
    int v_179;
    bool v_180;
    bool sc_11;
    uint v_181;
    uint cond_3;
    uint v_182;
    uint v_183;
    uint r_3;
    uint base_1;
    int d_2;
    bool v_184;
    int t_4;
    uint v_185;
    uint v_186;
    int t_5;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    int v_191;
    uint v_192;
    uint v_193;
    bool v_194;
    float RIdentity_ret_1;
    bool v_195;
    bool v_196;
    float acc_1;
    uint r_4;
    bool v_197;
    uint r_5;
    uint off_1;
    int d_3;
    bool v_198;
    int t_6;
    uint v_199;
    uint v_200;
    int t_7;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    int v_205;
    uint v_206;
    bool sc_12;
    bool v_207;
    uint TSize_ret_2;
    bool v_208;
    bool sc_13;
    bool v_209;
    bool v_210;
    bool v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint LoadBits_ret_1;
    bool v_215;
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
    uint v_238;
    bool v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    float v_243;
    float HalfToFloat_ret_1;
    bool v_244;
    bool v_245;
    float v_246;
    float v_247;
    float v_248;
    uint v_249;
    uint v_250;
    float v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    float v_257;
    float BitsToFloat_ret_1;
    bool v_258;
    uint v_259;
    float v_260;
    float v_261;
    bool v_262;
    uint v_263;
    uint v_264;
    float v_265;
    float RMap_ret_1;
    bool v_266;
    bool sc_14;
    bool v_267;
    float v_268;
    float v_269;
    float RCombine_ret_2;
    bool v_270;
    bool sc_15;
    bool v_271;
    uint v_272;
    uint v_273;
    bool v_274;
    uint v_275;
    bool v_276;
    bool sc_16;
    uint v_277;
    uint v_278;
    bool v_279;
    uint v_280;
    bool v_281;
    bool sc_17;
    float v_282;
    float cond_4;
    float v_283;
    float v_284;
    uint v_285;
    uint s_1;
    bool v_286;
    bool v_287;
    float v_288;
    uint v_289;
    float v_290;
    float v_291;
    float RCombine_ret_3;
    bool v_292;
    bool sc_18;
    bool v_293;
    uint v_294;
    uint v_295;
    bool v_296;
    uint v_297;
    bool v_298;
    bool sc_19;
    uint v_299;
    uint v_300;
    bool v_301;
    uint v_302;
    bool v_303;
    bool sc_20;
    float v_304;
    float cond_5;
    float v_305;
    float v_306;
    uint v_307;
    float v_308;
    bool v_309;
    float v_310;
    float v_311;
    float RFinal_ret;
    bool v_312;
    float v_313;
    bool v_314;
    float v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    bool v_320;
    uint v_321;
    uint FloatToHalf_ret;
    bool v_322;
    uint v_323;
    bool v_324;
    uint v_325;
    bool v_326;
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
    uint v_337;
    bool v_338;
    bool sc_21;
    bool v_339;
    uint v_340;
    bool v_341;
    bool sc_22;
    uint v_342;
    uint q;
    uint v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    bool v_350;
    bool sc_23;
    bool v_351;
    uint v_352;
    bool v_353;
    bool sc_24;
    uint v_354;
    uint q_1;
    uint v_355;
    uint FloatToBits_ret;
    bool v_356;
    uint v_357;
    uint v_358;
    bool v_359;
    uint v_360;
    bool v_361;
    bool sc_25;
    uint v_362;
    uint v_363;
    uint v_364;
    uint FloatToBF16_ret;
    uint v_365;
    uint v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    bool v_373;
    uint cond_6;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint cond_7;
    uint word_1;
    uint v_381;
    bool v_382;
    uint v_383;
    uint v_384;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = RdPartial_gid;
    v_2 = RdPartial_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = rp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_2.x;
        v_9 = rp.chunks;
        v_10 = v_9 > 1u;
        if (v_10) {
            v_11 = v_7 / v_9;
            v_12 = v_7 % v_9;
            v_13 = rp.outputs;
            v_14 = v_11 >= v_13;
            if (v_14) {
                break;
            }
            v_15 = rp.chunkLen;
            v_16 = v_12 * v_15;
            v_17 = rp.rlen;
            v_18 = v_16 + v_15;
            v_19 = min(v_17, v_18);
            v_20 = rp.xoff;
            r = v_11;
            base = 0u;
            d = 3;
            while (true) {
                v_21 = d >= 0;
                if (!(v_21)) {
                    break;
                }
                t = d;
                v_22 = rp.kdims[t];
                v_23 = r % v_22;
                t_1 = d;
                v_24 = rp.kstr[t_1];
                v_25 = v_23 * v_24;
                v_26 = base + v_25;
                v_27 = r / v_22;
                v_28 = d - 1;
                r = v_27;
                base = v_26;
                d = v_28;
            }
            v_29 = v_20 + base;
            v_30 = rp.op;
            while (true) {
                v_31 = v_30 == 4u;
                if (v_31) {
                    RIdentity_ret = 1.0f;
                    break;
                }
                v_32 = v_30 == 2u;
                if (v_32) {
                    RIdentity_ret = as_type<float>(4286578688u);
                    break;
                }
                v_33 = v_30 == 3u;
                if (v_33) {
                    RIdentity_ret = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret = 0.0f;
                break;
            }
            v_34 = v_16 + v_8;
            acc = RIdentity_ret;
            r_1 = v_34;
            while (true) {
                v_35 = r_1 < v_19;
                if (!(v_35)) {
                    break;
                }
                v_36 = rp.ty;
                r_2 = r_1;
                off = 0u;
                d_1 = 3;
                while (true) {
                    v_37 = d_1 >= 0;
                    if (!(v_37)) {
                        break;
                    }
                    t_2 = d_1;
                    v_38 = rp.rdims[t_2];
                    v_39 = r_2 % v_38;
                    t_3 = d_1;
                    v_40 = rp.rstr[t_3];
                    v_41 = v_39 * v_40;
                    v_42 = off + v_41;
                    v_43 = r_2 / v_38;
                    v_44 = d_1 - 1;
                    r_2 = v_43;
                    off = v_42;
                    d_1 = v_44;
                }
                v_45 = v_29 + off;
                while (true) {
                    v_46 = v_36 == 1u;
                    if (v_46) {
                        sc = v_46;
                    } else {
                        v_47 = v_36 == 2u;
                        sc = v_47;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_48 = v_36 == 6u;
                    if (v_48) {
                        sc_1 = v_48;
                    } else {
                        v_49 = v_36 == 7u;
                        sc_1 = v_49;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_50 = v_36 == 5u;
                    if (v_50) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_51 = TSize_ret == 4u;
                    if (v_51) {
                        v_52 = v_45 * 4u;
                        v_53 = v_52 >> 2u;
                        v_54 = RX.data[v_53];
                        LoadBits_ret = v_54;
                        break;
                    }
                    v_55 = TSize_ret == 2u;
                    if (v_55) {
                        v_56 = v_45 >> 1u;
                        v_57 = v_56 * 4u;
                        v_58 = v_57 >> 2u;
                        v_59 = RX.data[v_58];
                        v_60 = v_45 & 1u;
                        v_61 = v_60 * 16u;
                        v_62 = v_61 & 31u;
                        v_63 = v_59 >> ((v_62 & 31u));
                        v_64 = v_63 & 65535u;
                        LoadBits_ret = v_64;
                        break;
                    }
                    v_65 = v_45 >> 2u;
                    v_66 = v_65 * 4u;
                    v_67 = v_66 >> 2u;
                    v_68 = RX.data[v_67];
                    v_69 = v_45 & 3u;
                    v_70 = v_69 * 8u;
                    v_71 = v_70 & 31u;
                    v_72 = v_68 >> ((v_71 & 31u));
                    v_73 = v_72 & 255u;
                    LoadBits_ret = v_73;
                    break;
                }
                while (true) {
                    if (v_46) {
                        while (true) {
                            v_74 = LoadBits_ret & 32768u;
                            v_75 = v_74 << 16u;
                            v_76 = LoadBits_ret >> 10u;
                            v_77 = v_76 & 31u;
                            v_78 = LoadBits_ret & 1023u;
                            v_79 = v_77 == 31u;
                            if (v_79) {
                                v_80 = v_75 | 2139095040u;
                                v_81 = v_78 << 13u;
                                v_82 = v_80 | v_81;
                                v_83 = as_type<float>(v_82);
                                HalfToFloat_ret = v_83;
                                break;
                            }
                            v_84 = v_77 == 0u;
                            if (v_84) {
                                v_85 = v_78 == 0u;
                                if (v_85) {
                                    v_86 = as_type<float>(v_75);
                                    HalfToFloat_ret = v_86;
                                    break;
                                }
                                v_87 = float(v_78);
                                v_88 = v_87 * (5.9604645e-08f);
                                v_89 = as_type<uint>(v_88);
                                v_90 = v_89 | v_75;
                                v_91 = as_type<float>(v_90);
                                HalfToFloat_ret = v_91;
                                break;
                            }
                            v_92 = v_77 + 112u;
                            v_93 = v_92 << 23u;
                            v_94 = v_75 | v_93;
                            v_95 = v_78 << 13u;
                            v_96 = v_94 | v_95;
                            v_97 = as_type<float>(v_96);
                            HalfToFloat_ret = v_97;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_98 = v_36 == 2u;
                    if (v_98) {
                        v_99 = LoadBits_ret << 16u;
                        v_100 = as_type<float>(v_99);
                        BitsToFloat_ret = v_100;
                        break;
                    }
                    v_101 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_101;
                    break;
                }
                while (true) {
                    v_102 = v_30 == 5u;
                    if (v_102) {
                        v_103 = as_type<uint>(BitsToFloat_ret);
                        v_104 = v_103 & 2147483647u;
                        v_105 = as_type<float>(v_104);
                        RMap_ret = v_105;
                        break;
                    }
                    v_106 = v_30 == 6u;
                    if (v_106) {
                        sc_2 = v_106;
                    } else {
                        v_107 = v_30 == 7u;
                        sc_2 = v_107;
                    }
                    if (sc_2) {
                        v_108 = BitsToFloat_ret * BitsToFloat_ret;
                        RMap_ret = v_108;
                        break;
                    }
                    RMap_ret = BitsToFloat_ret;
                    break;
                }
                while (true) {
                    if (v_31) {
                        v_109 = acc * RMap_ret;
                        RCombine_ret = v_109;
                        break;
                    }
                    v_110 = v_30 == 2u;
                    if (v_110) {
                        sc_3 = v_110;
                    } else {
                        v_111 = v_30 == 3u;
                        sc_3 = v_111;
                    }
                    if (sc_3) {
                        v_112 = as_type<uint>(acc);
                        v_113 = v_112 & 2139095040u;
                        v_114 = v_113 == 2139095040u;
                        if (v_114) {
                            v_115 = v_112 & 8388607u;
                            v_116 = v_115 != 0u;
                            sc_4 = v_116;
                        } else {
                            sc_4 = v_114;
                        }
                        if (sc_4) {
                            RCombine_ret = acc;
                            break;
                        }
                        v_117 = as_type<uint>(RMap_ret);
                        v_118 = v_117 & 2139095040u;
                        v_119 = v_118 == 2139095040u;
                        if (v_119) {
                            v_120 = v_117 & 8388607u;
                            v_121 = v_120 != 0u;
                            sc_5 = v_121;
                        } else {
                            sc_5 = v_119;
                        }
                        if (sc_5) {
                            RCombine_ret = RMap_ret;
                            break;
                        }
                        if (v_110) {
                            v_122 = max(acc, RMap_ret);
                            cond = v_122;
                        } else {
                            v_123 = min(acc, RMap_ret);
                            cond = v_123;
                        }
                        RCombine_ret = cond;
                        break;
                    }
                    v_124 = acc + RMap_ret;
                    RCombine_ret = v_124;
                    break;
                }
                v_125 = r_1 + 256u;
                acc = RCombine_ret;
                r_1 = v_125;
            }
            rsh[v_8] = acc;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s = 128u;
            while (true) {
                v_126 = s > 0u;
                if (!(v_126)) {
                    break;
                }
                v_127 = v_8 < s;
                if (v_127) {
                    v_128 = rsh[v_8];
                    v_129 = v_8 + s;
                    v_130 = rsh[v_129];
                    while (true) {
                        if (v_31) {
                            v_131 = v_128 * v_130;
                            RCombine_ret_1 = v_131;
                            break;
                        }
                        v_132 = v_30 == 2u;
                        if (v_132) {
                            sc_6 = v_132;
                        } else {
                            v_133 = v_30 == 3u;
                            sc_6 = v_133;
                        }
                        if (sc_6) {
                            v_134 = as_type<uint>(v_128);
                            v_135 = v_134 & 2139095040u;
                            v_136 = v_135 == 2139095040u;
                            if (v_136) {
                                v_137 = v_134 & 8388607u;
                                v_138 = v_137 != 0u;
                                sc_7 = v_138;
                            } else {
                                sc_7 = v_136;
                            }
                            if (sc_7) {
                                RCombine_ret_1 = v_128;
                                break;
                            }
                            v_139 = as_type<uint>(v_130);
                            v_140 = v_139 & 2139095040u;
                            v_141 = v_140 == 2139095040u;
                            if (v_141) {
                                v_142 = v_139 & 8388607u;
                                v_143 = v_142 != 0u;
                                sc_8 = v_143;
                            } else {
                                sc_8 = v_141;
                            }
                            if (sc_8) {
                                RCombine_ret_1 = v_130;
                                break;
                            }
                            if (v_132) {
                                v_144 = max(v_128, v_130);
                                cond_1 = v_144;
                            } else {
                                v_145 = min(v_128, v_130);
                                cond_1 = v_145;
                            }
                            RCombine_ret_1 = cond_1;
                            break;
                        }
                        v_146 = v_128 + v_130;
                        RCombine_ret_1 = v_146;
                        break;
                    }
                    rsh[v_8] = RCombine_ret_1;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_147 = s >> 1u;
                s = v_147;
            }
            v_148 = rsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_149 = v_8 == 0u;
            if (v_149) {
                v_150 = rp.scoff;
                v_151 = v_150 + v_7;
                v_152 = v_151 * 4u;
                v_153 = v_152 >> 2u;
                v_154 = as_type<uint>(v_148);
                RP.data[v_153] = v_154;
            }
            break;
        }
        v_155 = rp.ty;
        while (true) {
            v_156 = v_155 == 1u;
            if (v_156) {
                sc_9 = v_156;
            } else {
                v_157 = v_155 == 2u;
                sc_9 = v_157;
            }
            if (sc_9) {
                TSize_ret_1 = 2u;
                break;
            }
            v_158 = v_155 == 6u;
            if (v_158) {
                sc_10 = v_158;
            } else {
                v_159 = v_155 == 7u;
                sc_10 = v_159;
            }
            if (sc_10) {
                TSize_ret_1 = 1u;
                break;
            }
            v_160 = v_155 == 5u;
            if (v_160) {
                TSize_ret_1 = 8u;
                break;
            }
            TSize_ret_1 = 4u;
            break;
        }
        v_161 = 4u / TSize_ret_1;
        v_162 = rp.ooff;
        v_163 = v_162 / v_161;
        v_164 = v_7 + v_163;
        v_165 = v_164 * v_161;
        v_166 = rp.outputs;
        v_167 = v_162 + v_166;
        v_168 = v_165 >= v_167;
        if (v_168) {
            break;
        }
        v_169 = v_161 > 1u;
        if (v_169) {
            v_170 = v_164 * 4u;
            v_171 = v_170 >> 2u;
            v_172 = RO.data[v_171];
            cond_2 = v_172;
        } else {
            cond_2 = 0u;
        }
        word = cond_2;
        l = 0u;
        while (true) {
            v_173 = l < v_161;
            if (!(v_173)) {
                break;
            }
            v_174 = v_165 + l;
            v_175 = int(v_174);
            v_176 = int(v_162);
            v_177 = v_175 - v_176;
            v_178 = v_177 >= 0;
            if (v_178) {
                v_179 = int(v_166);
                v_180 = v_177 < v_179;
                sc_11 = v_180;
            } else {
                sc_11 = v_178;
            }
            if (sc_11) {
                v_181 = uint(v_177);
                cond_3 = v_181;
            } else {
                cond_3 = 0u;
            }
            v_182 = rp.rlen;
            v_183 = rp.xoff;
            r_3 = cond_3;
            base_1 = 0u;
            d_2 = 3;
            while (true) {
                v_184 = d_2 >= 0;
                if (!(v_184)) {
                    break;
                }
                t_4 = d_2;
                v_185 = rp.kdims[t_4];
                v_186 = r_3 % v_185;
                t_5 = d_2;
                v_187 = rp.kstr[t_5];
                v_188 = v_186 * v_187;
                v_189 = base_1 + v_188;
                v_190 = r_3 / v_185;
                v_191 = d_2 - 1;
                r_3 = v_190;
                base_1 = v_189;
                d_2 = v_191;
            }
            v_192 = v_183 + base_1;
            v_193 = rp.op;
            while (true) {
                v_194 = v_193 == 4u;
                if (v_194) {
                    RIdentity_ret_1 = 1.0f;
                    break;
                }
                v_195 = v_193 == 2u;
                if (v_195) {
                    RIdentity_ret_1 = as_type<float>(4286578688u);
                    break;
                }
                v_196 = v_193 == 3u;
                if (v_196) {
                    RIdentity_ret_1 = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret_1 = 0.0f;
                break;
            }
            acc_1 = RIdentity_ret_1;
            r_4 = v_8;
            while (true) {
                v_197 = r_4 < v_182;
                if (!(v_197)) {
                    break;
                }
                r_5 = r_4;
                off_1 = 0u;
                d_3 = 3;
                while (true) {
                    v_198 = d_3 >= 0;
                    if (!(v_198)) {
                        break;
                    }
                    t_6 = d_3;
                    v_199 = rp.rdims[t_6];
                    v_200 = r_5 % v_199;
                    t_7 = d_3;
                    v_201 = rp.rstr[t_7];
                    v_202 = v_200 * v_201;
                    v_203 = off_1 + v_202;
                    v_204 = r_5 / v_199;
                    v_205 = d_3 - 1;
                    r_5 = v_204;
                    off_1 = v_203;
                    d_3 = v_205;
                }
                v_206 = v_192 + off_1;
                while (true) {
                    if (v_156) {
                        sc_12 = v_156;
                    } else {
                        v_207 = v_155 == 2u;
                        sc_12 = v_207;
                    }
                    if (sc_12) {
                        TSize_ret_2 = 2u;
                        break;
                    }
                    v_208 = v_155 == 6u;
                    if (v_208) {
                        sc_13 = v_208;
                    } else {
                        v_209 = v_155 == 7u;
                        sc_13 = v_209;
                    }
                    if (sc_13) {
                        TSize_ret_2 = 1u;
                        break;
                    }
                    v_210 = v_155 == 5u;
                    if (v_210) {
                        TSize_ret_2 = 8u;
                        break;
                    }
                    TSize_ret_2 = 4u;
                    break;
                }
                while (true) {
                    v_211 = TSize_ret_2 == 4u;
                    if (v_211) {
                        v_212 = v_206 * 4u;
                        v_213 = v_212 >> 2u;
                        v_214 = RX.data[v_213];
                        LoadBits_ret_1 = v_214;
                        break;
                    }
                    v_215 = TSize_ret_2 == 2u;
                    if (v_215) {
                        v_216 = v_206 >> 1u;
                        v_217 = v_216 * 4u;
                        v_218 = v_217 >> 2u;
                        v_219 = RX.data[v_218];
                        v_220 = v_206 & 1u;
                        v_221 = v_220 * 16u;
                        v_222 = v_221 & 31u;
                        v_223 = v_219 >> ((v_222 & 31u));
                        v_224 = v_223 & 65535u;
                        LoadBits_ret_1 = v_224;
                        break;
                    }
                    v_225 = v_206 >> 2u;
                    v_226 = v_225 * 4u;
                    v_227 = v_226 >> 2u;
                    v_228 = RX.data[v_227];
                    v_229 = v_206 & 3u;
                    v_230 = v_229 * 8u;
                    v_231 = v_230 & 31u;
                    v_232 = v_228 >> ((v_231 & 31u));
                    v_233 = v_232 & 255u;
                    LoadBits_ret_1 = v_233;
                    break;
                }
                while (true) {
                    if (v_156) {
                        while (true) {
                            v_234 = LoadBits_ret_1 & 32768u;
                            v_235 = v_234 << 16u;
                            v_236 = LoadBits_ret_1 >> 10u;
                            v_237 = v_236 & 31u;
                            v_238 = LoadBits_ret_1 & 1023u;
                            v_239 = v_237 == 31u;
                            if (v_239) {
                                v_240 = v_235 | 2139095040u;
                                v_241 = v_238 << 13u;
                                v_242 = v_240 | v_241;
                                v_243 = as_type<float>(v_242);
                                HalfToFloat_ret_1 = v_243;
                                break;
                            }
                            v_244 = v_237 == 0u;
                            if (v_244) {
                                v_245 = v_238 == 0u;
                                if (v_245) {
                                    v_246 = as_type<float>(v_235);
                                    HalfToFloat_ret_1 = v_246;
                                    break;
                                }
                                v_247 = float(v_238);
                                v_248 = v_247 * (5.9604645e-08f);
                                v_249 = as_type<uint>(v_248);
                                v_250 = v_249 | v_235;
                                v_251 = as_type<float>(v_250);
                                HalfToFloat_ret_1 = v_251;
                                break;
                            }
                            v_252 = v_237 + 112u;
                            v_253 = v_252 << 23u;
                            v_254 = v_235 | v_253;
                            v_255 = v_238 << 13u;
                            v_256 = v_254 | v_255;
                            v_257 = as_type<float>(v_256);
                            HalfToFloat_ret_1 = v_257;
                            break;
                        }
                        BitsToFloat_ret_1 = HalfToFloat_ret_1;
                        break;
                    }
                    v_258 = v_155 == 2u;
                    if (v_258) {
                        v_259 = LoadBits_ret_1 << 16u;
                        v_260 = as_type<float>(v_259);
                        BitsToFloat_ret_1 = v_260;
                        break;
                    }
                    v_261 = as_type<float>(LoadBits_ret_1);
                    BitsToFloat_ret_1 = v_261;
                    break;
                }
                while (true) {
                    v_262 = v_193 == 5u;
                    if (v_262) {
                        v_263 = as_type<uint>(BitsToFloat_ret_1);
                        v_264 = v_263 & 2147483647u;
                        v_265 = as_type<float>(v_264);
                        RMap_ret_1 = v_265;
                        break;
                    }
                    v_266 = v_193 == 6u;
                    if (v_266) {
                        sc_14 = v_266;
                    } else {
                        v_267 = v_193 == 7u;
                        sc_14 = v_267;
                    }
                    if (sc_14) {
                        v_268 = BitsToFloat_ret_1 * BitsToFloat_ret_1;
                        RMap_ret_1 = v_268;
                        break;
                    }
                    RMap_ret_1 = BitsToFloat_ret_1;
                    break;
                }
                while (true) {
                    if (v_194) {
                        v_269 = acc_1 * RMap_ret_1;
                        RCombine_ret_2 = v_269;
                        break;
                    }
                    v_270 = v_193 == 2u;
                    if (v_270) {
                        sc_15 = v_270;
                    } else {
                        v_271 = v_193 == 3u;
                        sc_15 = v_271;
                    }
                    if (sc_15) {
                        v_272 = as_type<uint>(acc_1);
                        v_273 = v_272 & 2139095040u;
                        v_274 = v_273 == 2139095040u;
                        if (v_274) {
                            v_275 = v_272 & 8388607u;
                            v_276 = v_275 != 0u;
                            sc_16 = v_276;
                        } else {
                            sc_16 = v_274;
                        }
                        if (sc_16) {
                            RCombine_ret_2 = acc_1;
                            break;
                        }
                        v_277 = as_type<uint>(RMap_ret_1);
                        v_278 = v_277 & 2139095040u;
                        v_279 = v_278 == 2139095040u;
                        if (v_279) {
                            v_280 = v_277 & 8388607u;
                            v_281 = v_280 != 0u;
                            sc_17 = v_281;
                        } else {
                            sc_17 = v_279;
                        }
                        if (sc_17) {
                            RCombine_ret_2 = RMap_ret_1;
                            break;
                        }
                        if (v_270) {
                            v_282 = max(acc_1, RMap_ret_1);
                            cond_4 = v_282;
                        } else {
                            v_283 = min(acc_1, RMap_ret_1);
                            cond_4 = v_283;
                        }
                        RCombine_ret_2 = cond_4;
                        break;
                    }
                    v_284 = acc_1 + RMap_ret_1;
                    RCombine_ret_2 = v_284;
                    break;
                }
                v_285 = r_4 + 256u;
                acc_1 = RCombine_ret_2;
                r_4 = v_285;
            }
            rsh[v_8] = acc_1;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s_1 = 128u;
            while (true) {
                v_286 = s_1 > 0u;
                if (!(v_286)) {
                    break;
                }
                v_287 = v_8 < s_1;
                if (v_287) {
                    v_288 = rsh[v_8];
                    v_289 = v_8 + s_1;
                    v_290 = rsh[v_289];
                    while (true) {
                        if (v_194) {
                            v_291 = v_288 * v_290;
                            RCombine_ret_3 = v_291;
                            break;
                        }
                        v_292 = v_193 == 2u;
                        if (v_292) {
                            sc_18 = v_292;
                        } else {
                            v_293 = v_193 == 3u;
                            sc_18 = v_293;
                        }
                        if (sc_18) {
                            v_294 = as_type<uint>(v_288);
                            v_295 = v_294 & 2139095040u;
                            v_296 = v_295 == 2139095040u;
                            if (v_296) {
                                v_297 = v_294 & 8388607u;
                                v_298 = v_297 != 0u;
                                sc_19 = v_298;
                            } else {
                                sc_19 = v_296;
                            }
                            if (sc_19) {
                                RCombine_ret_3 = v_288;
                                break;
                            }
                            v_299 = as_type<uint>(v_290);
                            v_300 = v_299 & 2139095040u;
                            v_301 = v_300 == 2139095040u;
                            if (v_301) {
                                v_302 = v_299 & 8388607u;
                                v_303 = v_302 != 0u;
                                sc_20 = v_303;
                            } else {
                                sc_20 = v_301;
                            }
                            if (sc_20) {
                                RCombine_ret_3 = v_290;
                                break;
                            }
                            if (v_292) {
                                v_304 = max(v_288, v_290);
                                cond_5 = v_304;
                            } else {
                                v_305 = min(v_288, v_290);
                                cond_5 = v_305;
                            }
                            RCombine_ret_3 = cond_5;
                            break;
                        }
                        v_306 = v_288 + v_290;
                        RCombine_ret_3 = v_306;
                        break;
                    }
                    rsh[v_8] = RCombine_ret_3;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_307 = s_1 >> 1u;
                s_1 = v_307;
            }
            v_308 = rsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            if (sc_11) {
                while (true) {
                    v_309 = v_193 == 1u;
                    if (v_309) {
                        v_310 = float(v_182);
                        v_311 = v_308 / v_310;
                        RFinal_ret = v_311;
                        break;
                    }
                    v_312 = v_193 == 6u;
                    if (v_312) {
                        v_313 = sqrt(v_308);
                        RFinal_ret = v_313;
                        break;
                    }
                    v_314 = v_193 == 8u;
                    if (v_314) {
                        v_315 = log(v_308);
                        RFinal_ret = v_315;
                        break;
                    }
                    RFinal_ret = v_308;
                    break;
                }
                while (true) {
                    if (v_156) {
                        while (true) {
                            v_316 = as_type<uint>(RFinal_ret);
                            v_317 = v_316 >> 16u;
                            v_318 = v_317 & 32768u;
                            v_319 = v_316 & 2147483647u;
                            v_320 = v_319 > 2139095040u;
                            if (v_320) {
                                v_321 = v_318 | 32256u;
                                FloatToHalf_ret = v_321;
                                break;
                            }
                            v_322 = v_319 >= 1199566848u;
                            if (v_322) {
                                v_323 = v_318 | 31744u;
                                FloatToHalf_ret = v_323;
                                break;
                            }
                            v_324 = v_319 < 855638017u;
                            if (v_324) {
                                FloatToHalf_ret = v_318;
                                break;
                            }
                            v_325 = v_319 >> 23u;
                            v_326 = v_325 < 113u;
                            if (v_326) {
                                v_327 = v_319 & 8388607u;
                                v_328 = v_327 | 8388608u;
                                v_329 = 126u - v_325;
                                v_330 = v_329 & 31u;
                                v_331 = v_328 >> ((v_330 & 31u));
                                v_332 = 1u << ((v_330 & 31u));
                                v_333 = v_332 - 1u;
                                v_334 = v_328 & v_333;
                                v_335 = v_329 - 1u;
                                v_336 = v_335 & 31u;
                                v_337 = 1u << ((v_336 & 31u));
                                v_338 = v_334 > v_337;
                                if (v_338) {
                                    sc_21 = v_338;
                                } else {
                                    v_339 = v_334 == v_337;
                                    if (v_339) {
                                        v_340 = v_331 & 1u;
                                        v_341 = v_340 != 0u;
                                        sc_22 = v_341;
                                    } else {
                                        sc_22 = v_339;
                                    }
                                    sc_21 = sc_22;
                                }
                                if (sc_21) {
                                    v_342 = v_331 + 1u;
                                    q = v_342;
                                } else {
                                    q = v_331;
                                }
                                v_343 = v_318 | q;
                                FloatToHalf_ret = v_343;
                                break;
                            }
                            v_344 = v_319 & 8388607u;
                            v_345 = v_325 - 112u;
                            v_346 = v_345 << 10u;
                            v_347 = v_344 >> 13u;
                            v_348 = v_346 | v_347;
                            v_349 = v_344 & 8191u;
                            v_350 = v_349 > 4096u;
                            if (v_350) {
                                sc_23 = v_350;
                            } else {
                                v_351 = v_349 == 4096u;
                                if (v_351) {
                                    v_352 = v_348 & 1u;
                                    v_353 = v_352 != 0u;
                                    sc_24 = v_353;
                                } else {
                                    sc_24 = v_351;
                                }
                                sc_23 = sc_24;
                            }
                            if (sc_23) {
                                v_354 = v_348 + 1u;
                                q_1 = v_354;
                            } else {
                                q_1 = v_348;
                            }
                            v_355 = v_318 | q_1;
                            FloatToHalf_ret = v_355;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_356 = v_155 == 2u;
                    if (v_356) {
                        while (true) {
                            v_357 = as_type<uint>(RFinal_ret);
                            v_358 = v_357 & 2139095040u;
                            v_359 = v_358 == 2139095040u;
                            if (v_359) {
                                v_360 = v_357 & 8388607u;
                                v_361 = v_360 != 0u;
                                sc_25 = v_361;
                            } else {
                                sc_25 = v_359;
                            }
                            if (sc_25) {
                                v_362 = v_357 >> 16u;
                                v_363 = v_362 | 64u;
                                v_364 = v_363 & 65535u;
                                FloatToBF16_ret = v_364;
                                break;
                            }
                            v_365 = v_357 + 32767u;
                            v_366 = v_357 >> 16u;
                            v_367 = v_366 & 1u;
                            v_368 = v_365 + v_367;
                            v_369 = v_368 >> 16u;
                            FloatToBF16_ret = v_369;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_370 = as_type<uint>(RFinal_ret);
                    FloatToBits_ret = v_370;
                    break;
                }
                if (v_169) {
                    v_371 = TSize_ret_1 * 8u;
                    v_372 = l * v_371;
                    v_373 = TSize_ret_1 == 2u;
                    if (v_373) {
                        cond_6 = 65535u;
                    } else {
                        cond_6 = 255u;
                    }
                    v_374 = v_372 & 31u;
                    v_375 = cond_6 << ((v_374 & 31u));
                    v_376 = ~v_375;
                    v_377 = word & v_376;
                    v_378 = FloatToBits_ret << ((v_374 & 31u));
                    v_379 = v_378 & v_375;
                    v_380 = v_377 | v_379;
                    cond_7 = v_380;
                } else {
                    cond_7 = FloatToBits_ret;
                }
                word_1 = cond_7;
            } else {
                word_1 = word;
            }
            v_381 = l + 1u;
            word = word_1;
            l = v_381;
        }
        v_382 = v_8 == 0u;
        if (v_382) {
            v_383 = v_164 * 4u;
            v_384 = v_383 >> 2u;
            RO.data[v_384] = word;
        }
        break;
    }
    return;
}

