// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ApplyParams_mem {
    uint n;
    uint t;
    uint red;
    uint ooff;
    uint uoff;
    uint sent;
    uint gridX;
    uint pad;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ApplyParams_mem) == 32, "ApplyParams_mem size");
static_assert(__builtin_offsetof(ApplyParams_mem, n) == 0, "ApplyParams_mem.n offset");
static_assert(__builtin_offsetof(ApplyParams_mem, t) == 4, "ApplyParams_mem.t offset");
static_assert(__builtin_offsetof(ApplyParams_mem, red) == 8, "ApplyParams_mem.red offset");
static_assert(__builtin_offsetof(ApplyParams_mem, ooff) == 12, "ApplyParams_mem.ooff offset");
static_assert(__builtin_offsetof(ApplyParams_mem, uoff) == 16, "ApplyParams_mem.uoff offset");
static_assert(__builtin_offsetof(ApplyParams_mem, sent) == 20, "ApplyParams_mem.sent offset");
static_assert(__builtin_offsetof(ApplyParams_mem, gridX) == 24, "ApplyParams_mem.gridX offset");
static_assert(__builtin_offsetof(ApplyParams_mem, pad) == 28, "ApplyParams_mem.pad offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScApply(
    constant ApplyParams_mem& ap [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AU [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AK [[buffer(3)]],
    uint3 ScApply_gid_in [[threadgroup_position_in_grid]],
    uint3 ScApply_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 ScApply_gid = uint3(ScApply_gid_in);
    thread uint3 ScApply_tid = uint3(ScApply_tid_in);
    array<uint, 8> ks;
    array<uint, 8> us;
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
    bool v_17;
    bool v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    bool sc;
    uint v_24;
    uint v_25;
    uint v_26;
    bool v_27;
    bool sc_1;
    bool v_28;
    bool sc_2;
    bool v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint eb;
    uint j;
    bool v_33;
    uint eb_1;
    uint q;
    bool v_34;
    uint v_35;
    bool v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint cond;
    uint v_40;
    uint t;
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
    uint cond_1;
    uint t_1;
    uint v_51;
    uint eb_2;
    bool more;
    uint r;
    bool v_52;
    uint t_2;
    uint v_53;
    bool v_54;
    bool sc_3;
    uint v_55;
    bool v_56;
    uint t_3;
    uint v_57;
    uint eb_3;
    float v_58;
    uint t_4;
    uint v_59;
    float v_60;
    bool v_61;
    float v_62;
    float CombineF_ret;
    bool v_63;
    float v_64;
    uint v_65;
    bool v_66;
    uint v_67;
    bool v_68;
    bool sc_4;
    bool sc_5;
    uint v_69;
    bool v_70;
    uint v_71;
    bool v_72;
    bool sc_6;
    uint v_73;
    uint v_74;
    bool v_75;
    bool v_76;
    bool v_77;
    float cond_2;
    bool v_78;
    float cond_3;
    uint v_79;
    uint eb_4;
    int v_80;
    uint t_5;
    uint v_81;
    int v_82;
    bool v_83;
    int v_84;
    int CombineI_ret;
    bool v_85;
    int v_86;
    bool v_87;
    bool v_88;
    int cond_4;
    bool v_89;
    int cond_5;
    uint v_90;
    uint eb_5;
    bool more_1;
    uint v_91;
    bool v_92;
    uint v_93;
    uint j_1;
    bool v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    bool v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    bool v_106;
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
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    bool v_124;
    uint v_125;
    uint v_126;
    bool v_127;
    uint cond_6;
    uint v_128;
    uint Combine64_ret_lo;
    uint Combine64_ret_hi;
    bool v_129;
    uint v_130;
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
    uint v_154;
    uint v_155;
    bool v_156;
    uint v_157;
    bool v_158;
    uint v_159;
    bool v_160;
    bool v_161;
    bool Less64_ret;
    bool v_162;
    bool sc_7;
    bool v_163;
    bool v_164;
    bool sc_8;
    uint cond_lo;
    uint cond_hi;
    uint v_165;
    bool v_166;
    uint v_167;
    bool v_168;
    bool v_169;
    bool Less64_ret_1;
    bool v_170;
    bool sc_9;
    bool v_171;
    bool v_172;
    bool sc_10;
    uint cond_lo_1;
    uint cond_hi_1;
    bool v_173;
    uint v_174;
    uint v_175;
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
    uint tries;
    bool v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    bool v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    bool v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    float v_203;
    float HalfToFloat_ret;
    bool v_204;
    bool v_205;
    float v_206;
    float v_207;
    float v_208;
    uint v_209;
    uint v_210;
    float v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    float v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    bool v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    float v_227;
    float HalfToFloat_ret_1;
    bool v_228;
    bool v_229;
    float v_230;
    float v_231;
    float v_232;
    uint v_233;
    uint v_234;
    float v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    float v_241;
    bool v_242;
    float v_243;
    float CombineF_ret_1;
    bool v_244;
    float v_245;
    uint v_246;
    uint v_247;
    bool v_248;
    uint v_249;
    bool v_250;
    bool sc_11;
    bool sc_12;
    uint v_251;
    uint v_252;
    bool v_253;
    uint v_254;
    bool v_255;
    bool sc_13;
    uint v_256;
    uint v_257;
    uint v_258;
    bool v_259;
    bool v_260;
    bool v_261;
    float cond_7;
    bool v_262;
    float cond_8;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    bool v_267;
    uint v_268;
    uint FloatToHalf_ret;
    bool v_269;
    uint v_270;
    bool v_271;
    uint v_272;
    bool v_273;
    uint v_274;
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
    bool v_285;
    bool sc_14;
    bool v_286;
    uint v_287;
    bool v_288;
    bool sc_15;
    uint v_289;
    uint q_1;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    bool v_297;
    bool sc_16;
    bool v_298;
    uint v_299;
    bool v_300;
    bool sc_17;
    uint v_301;
    uint q_2;
    uint v_302;
    uint nb;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint t_6;
    bool v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    bool v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    float v_321;
    float v_322;
    bool v_323;
    float v_324;
    float CombineF_ret_2;
    bool v_325;
    float v_326;
    uint v_327;
    bool v_328;
    uint v_329;
    bool v_330;
    bool sc_18;
    bool sc_19;
    uint v_331;
    bool v_332;
    uint v_333;
    bool v_334;
    bool sc_20;
    uint v_335;
    uint v_336;
    bool v_337;
    bool v_338;
    bool v_339;
    float cond_9;
    bool v_340;
    float cond_10;
    uint v_341;
    int v_342;
    int v_343;
    bool v_344;
    int v_345;
    int CombineI_ret_1;
    bool v_346;
    int v_347;
    bool v_348;
    bool v_349;
    int cond_11;
    bool v_350;
    int cond_12;
    uint v_351;
    uint v_352;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScApply_gid;
    v_2 = ScApply_tid;
    while (true) {
        v_3 = ap.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = ap.n;
        v_12 = v_10 >= v_11;
        if (v_12) {
            break;
        }
        v_13 = v_10 * 4u;
        v_14 = v_13 >> 2u;
        v_15 = AK.data[v_14];
        v_16 = ap.sent;
        v_17 = v_15 == v_16;
        if (v_17) {
            break;
        }
        v_18 = v_10 > 0u;
        if (v_18) {
            v_19 = v_10 - 1u;
            v_20 = v_19 * 4u;
            v_21 = v_20 >> 2u;
            v_22 = AK.data[v_21];
            v_23 = v_22 == v_15;
            sc = v_23;
        } else {
            sc = v_18;
        }
        if (sc) {
            break;
        }
        v_24 = ap.ooff;
        v_25 = v_24 + v_15;
        v_26 = ap.t;
        v_27 = v_26 == 0u;
        if (v_27) {
            sc_1 = v_27;
        } else {
            v_28 = v_26 == 3u;
            sc_1 = v_28;
        }
        if (sc_1) {
            sc_2 = sc_1;
        } else {
            v_29 = v_26 == 4u;
            sc_2 = v_29;
        }
        if (sc_2) {
            v_30 = v_25 * 4u;
            v_31 = v_30 >> 2u;
            v_32 = AO.data[v_31];
            eb = v_32;
            j = v_10;
            while (true) {
                v_33 = j < v_11;
                if (!(v_33)) {
                    eb_1 = eb;
                    break;
                }
                ks = array<uint, 8>{};
                us = array<uint, 8>{};
                q = 0u;
                while (true) {
                    v_34 = q < 8u;
                    if (!(v_34)) {
                        break;
                    }
                    v_35 = j + q;
                    v_36 = v_35 < v_11;
                    if (v_36) {
                        v_37 = v_35 * 4u;
                        v_38 = v_37 >> 2u;
                        v_39 = AK.data[v_38];
                        cond = v_39;
                    } else {
                        v_40 = v_16 + 1u;
                        cond = v_40;
                    }
                    t = q;
                    ks[t] = cond;
                    if (v_36) {
                        v_41 = ap.uoff;
                        v_42 = v_11 + j;
                        v_43 = v_42 + q;
                        v_44 = v_43 * 4u;
                        v_45 = v_44 >> 2u;
                        v_46 = AK.data[v_45];
                        v_47 = v_41 + v_46;
                        v_48 = v_47 * 4u;
                        v_49 = v_48 >> 2u;
                        v_50 = AU.data[v_49];
                        cond_1 = v_50;
                    } else {
                        cond_1 = 0u;
                    }
                    t_1 = q;
                    us[t_1] = cond_1;
                    v_51 = q + 1u;
                    q = v_51;
                }
                eb_2 = eb;
                more = true;
                r = 0u;
                while (true) {
                    v_52 = r < 8u;
                    if (!(v_52)) {
                        break;
                    }
                    if (more) {
                        t_2 = r;
                        v_53 = ks[t_2];
                        v_54 = v_53 == v_15;
                        sc_3 = v_54;
                    } else {
                        sc_3 = more;
                    }
                    if (sc_3) {
                        v_55 = ap.red;
                        v_56 = v_55 == 0u;
                        if (v_56) {
                            t_3 = r;
                            v_57 = us[t_3];
                            eb_3 = v_57;
                        } else {
                            if (v_27) {
                                v_58 = as_type<float>(eb_2);
                                t_4 = r;
                                v_59 = us[t_4];
                                v_60 = as_type<float>(v_59);
                                while (true) {
                                    v_61 = v_55 == 1u;
                                    if (v_61) {
                                        v_62 = v_58 + v_60;
                                        CombineF_ret = v_62;
                                        break;
                                    }
                                    v_63 = v_55 == 2u;
                                    if (v_63) {
                                        v_64 = v_58 * v_60;
                                        CombineF_ret = v_64;
                                        break;
                                    }
                                    v_65 = eb_2 & 2139095040u;
                                    v_66 = v_65 == 2139095040u;
                                    if (v_66) {
                                        v_67 = eb_2 & 8388607u;
                                        v_68 = v_67 != 0u;
                                        sc_4 = v_68;
                                    } else {
                                        sc_4 = v_66;
                                    }
                                    if (sc_4) {
                                        sc_5 = sc_4;
                                    } else {
                                        v_69 = v_59 & 2139095040u;
                                        v_70 = v_69 == 2139095040u;
                                        if (v_70) {
                                            v_71 = v_59 & 8388607u;
                                            v_72 = v_71 != 0u;
                                            sc_6 = v_72;
                                        } else {
                                            sc_6 = v_70;
                                        }
                                        sc_5 = sc_6;
                                    }
                                    if (sc_5) {
                                        CombineF_ret = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_73 = eb_2 | v_59;
                                    v_74 = v_73 & 2147483647u;
                                    v_75 = v_74 == 0u;
                                    if (v_75) {
                                        CombineF_ret = v_58;
                                        break;
                                    }
                                    v_76 = v_55 == 3u;
                                    if (v_76) {
                                        v_77 = v_60 < v_58;
                                        if (v_77) {
                                            cond_2 = v_60;
                                        } else {
                                            cond_2 = v_58;
                                        }
                                        CombineF_ret = cond_2;
                                        break;
                                    }
                                    v_78 = v_60 > v_58;
                                    if (v_78) {
                                        cond_3 = v_60;
                                    } else {
                                        cond_3 = v_58;
                                    }
                                    CombineF_ret = cond_3;
                                    break;
                                }
                                v_79 = as_type<uint>(CombineF_ret);
                                eb_4 = v_79;
                            } else {
                                v_80 = int(eb_2);
                                t_5 = r;
                                v_81 = us[t_5];
                                v_82 = int(v_81);
                                while (true) {
                                    v_83 = v_55 == 1u;
                                    if (v_83) {
                                        v_84 = v_80 + v_82;
                                        CombineI_ret = v_84;
                                        break;
                                    }
                                    v_85 = v_55 == 2u;
                                    if (v_85) {
                                        v_86 = v_80 * v_82;
                                        CombineI_ret = v_86;
                                        break;
                                    }
                                    v_87 = v_55 == 3u;
                                    if (v_87) {
                                        v_88 = v_82 < v_80;
                                        if (v_88) {
                                            cond_4 = v_82;
                                        } else {
                                            cond_4 = v_80;
                                        }
                                        CombineI_ret = cond_4;
                                        break;
                                    }
                                    v_89 = v_82 > v_80;
                                    if (v_89) {
                                        cond_5 = v_82;
                                    } else {
                                        cond_5 = v_80;
                                    }
                                    CombineI_ret = cond_5;
                                    break;
                                }
                                v_90 = uint(CombineI_ret);
                                eb_4 = v_90;
                            }
                            eb_3 = eb_4;
                        }
                        eb_5 = eb_3;
                        more_1 = more;
                    } else {
                        eb_5 = eb_2;
                        more_1 = false;
                    }
                    v_91 = r + 1u;
                    eb_2 = eb_5;
                    more = more_1;
                    r = v_91;
                }
                v_92 = !more;
                if (v_92) {
                    eb_1 = eb_2;
                    break;
                }
                v_93 = j + 8u;
                eb = eb_2;
                j = v_93;
            }
            AO.data[v_31] = eb_1;
            break;
        }
        j_1 = v_10;
        while (true) {
            v_94 = j_1 < v_11;
            if (!(v_94)) {
                break;
            }
            v_95 = j_1 * 4u;
            v_96 = v_95 >> 2u;
            v_97 = AK.data[v_96];
            v_98 = v_97 != v_15;
            if (v_98) {
                break;
            }
            v_99 = ap.red;
            v_100 = ap.uoff;
            v_101 = v_11 + j_1;
            v_102 = v_101 * 4u;
            v_103 = v_102 >> 2u;
            v_104 = AK.data[v_103];
            v_105 = v_100 + v_104;
            while (true) {
                v_106 = v_26 == 5u;
                if (v_106) {
                    v_107 = v_105 * 8u;
                    v_108 = v_107 >> 2u;
                    v_109 = AU.data[v_108];
                    v_110 = v_107 + 4u;
                    v_111 = v_110 >> 2u;
                    v_112 = AU.data[v_111];
                    v_113 = v_99 == 0u;
                    if (v_113) {
                        v_114 = v_25 * 8u;
                        v_115 = v_114 >> 2u;
                        AO.data[v_115] = v_109;
                        v_116 = v_114 + 4u;
                        v_117 = v_116 >> 2u;
                        AO.data[v_117] = v_112;
                        break;
                    }
                    v_118 = v_25 * 8u;
                    v_119 = v_118 >> 2u;
                    v_120 = AO.data[v_119];
                    v_121 = v_118 + 4u;
                    v_122 = v_121 >> 2u;
                    v_123 = AO.data[v_122];
                    while (true) {
                        v_124 = v_99 == 1u;
                        if (v_124) {
                            v_125 = v_120 + v_109;
                            v_126 = v_123 + v_112;
                            v_127 = v_125 < v_120;
                            if (v_127) {
                                cond_6 = 1u;
                            } else {
                                cond_6 = 0u;
                            }
                            v_128 = v_126 + cond_6;
                            Combine64_ret_lo = v_125;
                            Combine64_ret_hi = v_128;
                            break;
                        }
                        v_129 = v_99 == 2u;
                        if (v_129) {
                            v_130 = v_120 & 65535u;
                            v_131 = v_120 >> 16u;
                            v_132 = v_109 & 65535u;
                            v_133 = v_109 >> 16u;
                            v_134 = v_130 * v_132;
                            v_135 = v_130 * v_133;
                            v_136 = v_131 * v_132;
                            v_137 = v_131 * v_133;
                            v_138 = v_134 >> 16u;
                            v_139 = v_135 & 65535u;
                            v_140 = v_138 + v_139;
                            v_141 = v_136 & 65535u;
                            v_142 = v_140 + v_141;
                            v_143 = v_134 & 65535u;
                            v_144 = v_142 << 16u;
                            v_145 = v_143 | v_144;
                            v_146 = v_135 >> 16u;
                            v_147 = v_137 + v_146;
                            v_148 = v_136 >> 16u;
                            v_149 = v_147 + v_148;
                            v_150 = v_142 >> 16u;
                            v_151 = v_149 + v_150;
                            v_152 = v_120 * v_112;
                            v_153 = v_123 * v_109;
                            v_154 = v_152 + v_153;
                            v_155 = v_151 + v_154;
                            Combine64_ret_lo = v_145;
                            Combine64_ret_hi = v_155;
                            break;
                        }
                        v_156 = v_99 == 3u;
                        if (v_156) {
                            while (true) {
                                v_157 = v_112 & 2147483648u;
                                v_158 = v_157 != 0u;
                                v_159 = v_123 & 2147483648u;
                                v_160 = v_159 != 0u;
                                v_161 = v_158 != v_160;
                                if (v_161) {
                                    Less64_ret = v_158;
                                    break;
                                }
                                v_162 = v_112 < v_123;
                                if (v_162) {
                                    sc_7 = v_162;
                                } else {
                                    v_163 = v_112 == v_123;
                                    if (v_163) {
                                        v_164 = v_109 < v_120;
                                        sc_8 = v_164;
                                    } else {
                                        sc_8 = v_163;
                                    }
                                    sc_7 = sc_8;
                                }
                                Less64_ret = sc_7;
                                break;
                            }
                            if (Less64_ret) {
                                cond_lo = v_109;
                                cond_hi = v_112;
                            } else {
                                cond_lo = v_120;
                                cond_hi = v_123;
                            }
                            Combine64_ret_lo = cond_lo;
                            Combine64_ret_hi = cond_hi;
                            break;
                        }
                        while (true) {
                            v_165 = v_123 & 2147483648u;
                            v_166 = v_165 != 0u;
                            v_167 = v_112 & 2147483648u;
                            v_168 = v_167 != 0u;
                            v_169 = v_166 != v_168;
                            if (v_169) {
                                Less64_ret_1 = v_166;
                                break;
                            }
                            v_170 = v_123 < v_112;
                            if (v_170) {
                                sc_9 = v_170;
                            } else {
                                v_171 = v_123 == v_112;
                                if (v_171) {
                                    v_172 = v_120 < v_109;
                                    sc_10 = v_172;
                                } else {
                                    sc_10 = v_171;
                                }
                                sc_9 = sc_10;
                            }
                            Less64_ret_1 = sc_9;
                            break;
                        }
                        if (Less64_ret_1) {
                            cond_lo_1 = v_109;
                            cond_hi_1 = v_112;
                        } else {
                            cond_lo_1 = v_120;
                            cond_hi_1 = v_123;
                        }
                        Combine64_ret_lo = cond_lo_1;
                        Combine64_ret_hi = cond_hi_1;
                        break;
                    }
                    AO.data[v_119] = Combine64_ret_lo;
                    AO.data[v_122] = Combine64_ret_hi;
                    break;
                }
                v_173 = v_26 == 1u;
                if (v_173) {
                    while (true) {
                        v_174 = v_105 >> 1u;
                        v_175 = v_174 * 4u;
                        v_176 = v_175 >> 2u;
                        v_177 = AU.data[v_176];
                        v_178 = v_105 & 1u;
                        v_179 = v_178 * 16u;
                        v_180 = v_179 & 31u;
                        v_181 = v_177 >> ((v_180 & 31u));
                        v_182 = v_181 & 65535u;
                        break;
                    }
                    v_183 = v_25 & 1u;
                    v_184 = v_25 >> 1u;
                    v_185 = v_184 * 4u;
                    tries = 0u;
                    while (true) {
                        v_186 = tries < 1000000u;
                        if (!(v_186)) {
                            break;
                        }
                        v_187 = v_185 >> 2u;
                        v_188 = AO.data[v_187];
                        v_189 = v_183 * 16u;
                        v_190 = v_189 & 31u;
                        v_191 = v_188 >> ((v_190 & 31u));
                        v_192 = v_191 & 65535u;
                        v_193 = v_99 != 0u;
                        if (v_193) {
                            while (true) {
                                v_194 = v_192 & 32768u;
                                v_195 = v_194 << 16u;
                                v_196 = v_192 >> 10u;
                                v_197 = v_196 & 31u;
                                v_198 = v_192 & 1023u;
                                v_199 = v_197 == 31u;
                                if (v_199) {
                                    v_200 = v_195 | 2139095040u;
                                    v_201 = v_198 << 13u;
                                    v_202 = v_200 | v_201;
                                    v_203 = as_type<float>(v_202);
                                    HalfToFloat_ret = v_203;
                                    break;
                                }
                                v_204 = v_197 == 0u;
                                if (v_204) {
                                    v_205 = v_198 == 0u;
                                    if (v_205) {
                                        v_206 = as_type<float>(v_195);
                                        HalfToFloat_ret = v_206;
                                        break;
                                    }
                                    v_207 = float(v_198);
                                    v_208 = v_207 * (5.9604645e-08f);
                                    v_209 = as_type<uint>(v_208);
                                    v_210 = v_209 | v_195;
                                    v_211 = as_type<float>(v_210);
                                    HalfToFloat_ret = v_211;
                                    break;
                                }
                                v_212 = v_197 + 112u;
                                v_213 = v_212 << 23u;
                                v_214 = v_195 | v_213;
                                v_215 = v_198 << 13u;
                                v_216 = v_214 | v_215;
                                v_217 = as_type<float>(v_216);
                                HalfToFloat_ret = v_217;
                                break;
                            }
                            while (true) {
                                v_218 = v_182 & 32768u;
                                v_219 = v_218 << 16u;
                                v_220 = v_182 >> 10u;
                                v_221 = v_220 & 31u;
                                v_222 = v_182 & 1023u;
                                v_223 = v_221 == 31u;
                                if (v_223) {
                                    v_224 = v_219 | 2139095040u;
                                    v_225 = v_222 << 13u;
                                    v_226 = v_224 | v_225;
                                    v_227 = as_type<float>(v_226);
                                    HalfToFloat_ret_1 = v_227;
                                    break;
                                }
                                v_228 = v_221 == 0u;
                                if (v_228) {
                                    v_229 = v_222 == 0u;
                                    if (v_229) {
                                        v_230 = as_type<float>(v_219);
                                        HalfToFloat_ret_1 = v_230;
                                        break;
                                    }
                                    v_231 = float(v_222);
                                    v_232 = v_231 * (5.9604645e-08f);
                                    v_233 = as_type<uint>(v_232);
                                    v_234 = v_233 | v_219;
                                    v_235 = as_type<float>(v_234);
                                    HalfToFloat_ret_1 = v_235;
                                    break;
                                }
                                v_236 = v_221 + 112u;
                                v_237 = v_236 << 23u;
                                v_238 = v_219 | v_237;
                                v_239 = v_222 << 13u;
                                v_240 = v_238 | v_239;
                                v_241 = as_type<float>(v_240);
                                HalfToFloat_ret_1 = v_241;
                                break;
                            }
                            while (true) {
                                v_242 = v_99 == 1u;
                                if (v_242) {
                                    v_243 = HalfToFloat_ret + HalfToFloat_ret_1;
                                    CombineF_ret_1 = v_243;
                                    break;
                                }
                                v_244 = v_99 == 2u;
                                if (v_244) {
                                    v_245 = HalfToFloat_ret * HalfToFloat_ret_1;
                                    CombineF_ret_1 = v_245;
                                    break;
                                }
                                v_246 = as_type<uint>(HalfToFloat_ret);
                                v_247 = v_246 & 2139095040u;
                                v_248 = v_247 == 2139095040u;
                                if (v_248) {
                                    v_249 = v_246 & 8388607u;
                                    v_250 = v_249 != 0u;
                                    sc_11 = v_250;
                                } else {
                                    sc_11 = v_248;
                                }
                                if (sc_11) {
                                    sc_12 = sc_11;
                                } else {
                                    v_251 = as_type<uint>(HalfToFloat_ret_1);
                                    v_252 = v_251 & 2139095040u;
                                    v_253 = v_252 == 2139095040u;
                                    if (v_253) {
                                        v_254 = v_251 & 8388607u;
                                        v_255 = v_254 != 0u;
                                        sc_13 = v_255;
                                    } else {
                                        sc_13 = v_253;
                                    }
                                    sc_12 = sc_13;
                                }
                                if (sc_12) {
                                    CombineF_ret_1 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_256 = as_type<uint>(HalfToFloat_ret_1);
                                v_257 = v_246 | v_256;
                                v_258 = v_257 & 2147483647u;
                                v_259 = v_258 == 0u;
                                if (v_259) {
                                    CombineF_ret_1 = HalfToFloat_ret;
                                    break;
                                }
                                v_260 = v_99 == 3u;
                                if (v_260) {
                                    v_261 = HalfToFloat_ret_1 < HalfToFloat_ret;
                                    if (v_261) {
                                        cond_7 = HalfToFloat_ret_1;
                                    } else {
                                        cond_7 = HalfToFloat_ret;
                                    }
                                    CombineF_ret_1 = cond_7;
                                    break;
                                }
                                v_262 = HalfToFloat_ret_1 > HalfToFloat_ret;
                                if (v_262) {
                                    cond_8 = HalfToFloat_ret_1;
                                } else {
                                    cond_8 = HalfToFloat_ret;
                                }
                                CombineF_ret_1 = cond_8;
                                break;
                            }
                            while (true) {
                                v_263 = as_type<uint>(CombineF_ret_1);
                                v_264 = v_263 >> 16u;
                                v_265 = v_264 & 32768u;
                                v_266 = v_263 & 2147483647u;
                                v_267 = v_266 > 2139095040u;
                                if (v_267) {
                                    v_268 = v_265 | 32256u;
                                    FloatToHalf_ret = v_268;
                                    break;
                                }
                                v_269 = v_266 >= 1199566848u;
                                if (v_269) {
                                    v_270 = v_265 | 31744u;
                                    FloatToHalf_ret = v_270;
                                    break;
                                }
                                v_271 = v_266 < 855638017u;
                                if (v_271) {
                                    FloatToHalf_ret = v_265;
                                    break;
                                }
                                v_272 = v_266 >> 23u;
                                v_273 = v_272 < 113u;
                                if (v_273) {
                                    v_274 = v_266 & 8388607u;
                                    v_275 = v_274 | 8388608u;
                                    v_276 = 126u - v_272;
                                    v_277 = v_276 & 31u;
                                    v_278 = v_275 >> ((v_277 & 31u));
                                    v_279 = 1u << ((v_277 & 31u));
                                    v_280 = v_279 - 1u;
                                    v_281 = v_275 & v_280;
                                    v_282 = v_276 - 1u;
                                    v_283 = v_282 & 31u;
                                    v_284 = 1u << ((v_283 & 31u));
                                    v_285 = v_281 > v_284;
                                    if (v_285) {
                                        sc_14 = v_285;
                                    } else {
                                        v_286 = v_281 == v_284;
                                        if (v_286) {
                                            v_287 = v_278 & 1u;
                                            v_288 = v_287 != 0u;
                                            sc_15 = v_288;
                                        } else {
                                            sc_15 = v_286;
                                        }
                                        sc_14 = sc_15;
                                    }
                                    if (sc_14) {
                                        v_289 = v_278 + 1u;
                                        q_1 = v_289;
                                    } else {
                                        q_1 = v_278;
                                    }
                                    v_290 = v_265 | q_1;
                                    FloatToHalf_ret = v_290;
                                    break;
                                }
                                v_291 = v_266 & 8388607u;
                                v_292 = v_272 - 112u;
                                v_293 = v_292 << 10u;
                                v_294 = v_291 >> 13u;
                                v_295 = v_293 | v_294;
                                v_296 = v_291 & 8191u;
                                v_297 = v_296 > 4096u;
                                if (v_297) {
                                    sc_16 = v_297;
                                } else {
                                    v_298 = v_296 == 4096u;
                                    if (v_298) {
                                        v_299 = v_295 & 1u;
                                        v_300 = v_299 != 0u;
                                        sc_17 = v_300;
                                    } else {
                                        sc_17 = v_298;
                                    }
                                    sc_16 = sc_17;
                                }
                                if (sc_16) {
                                    v_301 = v_295 + 1u;
                                    q_2 = v_301;
                                } else {
                                    q_2 = v_295;
                                }
                                v_302 = v_265 | q_2;
                                FloatToHalf_ret = v_302;
                                break;
                            }
                            nb = FloatToHalf_ret;
                        } else {
                            nb = v_182;
                        }
                        v_303 = 65535u << ((v_190 & 31u));
                        v_304 = ~v_303;
                        v_305 = v_188 & v_304;
                        v_306 = nb << ((v_190 & 31u));
                        v_307 = v_306 & v_303;
                        v_308 = v_305 | v_307;
                        t_6 = v_188;
                        v_309 = t_6;
                        while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(AO.data[v_187]), &v_309, v_308, memory_order_relaxed, memory_order_relaxed) && v_309 == t_6) {}
                        v_310 = v_309 == v_188;
                        if (v_310) {
                            break;
                        }
                        v_311 = tries + 1u;
                        tries = v_311;
                    }
                    break;
                }
                v_312 = v_105 * 4u;
                v_313 = v_312 >> 2u;
                v_314 = AU.data[v_313];
                v_315 = v_99 == 0u;
                if (v_315) {
                    v_316 = v_25 * 4u;
                    v_317 = v_316 >> 2u;
                    AO.data[v_317] = v_314;
                    break;
                }
                v_318 = v_25 * 4u;
                v_319 = v_318 >> 2u;
                v_320 = AO.data[v_319];
                if (v_27) {
                    v_321 = as_type<float>(v_320);
                    v_322 = as_type<float>(v_314);
                    while (true) {
                        v_323 = v_99 == 1u;
                        if (v_323) {
                            v_324 = v_321 + v_322;
                            CombineF_ret_2 = v_324;
                            break;
                        }
                        v_325 = v_99 == 2u;
                        if (v_325) {
                            v_326 = v_321 * v_322;
                            CombineF_ret_2 = v_326;
                            break;
                        }
                        v_327 = v_320 & 2139095040u;
                        v_328 = v_327 == 2139095040u;
                        if (v_328) {
                            v_329 = v_320 & 8388607u;
                            v_330 = v_329 != 0u;
                            sc_18 = v_330;
                        } else {
                            sc_18 = v_328;
                        }
                        if (sc_18) {
                            sc_19 = sc_18;
                        } else {
                            v_331 = v_314 & 2139095040u;
                            v_332 = v_331 == 2139095040u;
                            if (v_332) {
                                v_333 = v_314 & 8388607u;
                                v_334 = v_333 != 0u;
                                sc_20 = v_334;
                            } else {
                                sc_20 = v_332;
                            }
                            sc_19 = sc_20;
                        }
                        if (sc_19) {
                            CombineF_ret_2 = as_type<float>(2143289344u);
                            break;
                        }
                        v_335 = v_320 | v_314;
                        v_336 = v_335 & 2147483647u;
                        v_337 = v_336 == 0u;
                        if (v_337) {
                            CombineF_ret_2 = v_321;
                            break;
                        }
                        v_338 = v_99 == 3u;
                        if (v_338) {
                            v_339 = v_322 < v_321;
                            if (v_339) {
                                cond_9 = v_322;
                            } else {
                                cond_9 = v_321;
                            }
                            CombineF_ret_2 = cond_9;
                            break;
                        }
                        v_340 = v_322 > v_321;
                        if (v_340) {
                            cond_10 = v_322;
                        } else {
                            cond_10 = v_321;
                        }
                        CombineF_ret_2 = cond_10;
                        break;
                    }
                    v_341 = as_type<uint>(CombineF_ret_2);
                    AO.data[v_319] = v_341;
                } else {
                    v_342 = int(v_320);
                    v_343 = int(v_314);
                    while (true) {
                        v_344 = v_99 == 1u;
                        if (v_344) {
                            v_345 = v_342 + v_343;
                            CombineI_ret_1 = v_345;
                            break;
                        }
                        v_346 = v_99 == 2u;
                        if (v_346) {
                            v_347 = v_342 * v_343;
                            CombineI_ret_1 = v_347;
                            break;
                        }
                        v_348 = v_99 == 3u;
                        if (v_348) {
                            v_349 = v_343 < v_342;
                            if (v_349) {
                                cond_11 = v_343;
                            } else {
                                cond_11 = v_342;
                            }
                            CombineI_ret_1 = cond_11;
                            break;
                        }
                        v_350 = v_343 > v_342;
                        if (v_350) {
                            cond_12 = v_343;
                        } else {
                            cond_12 = v_342;
                        }
                        CombineI_ret_1 = cond_12;
                        break;
                    }
                    v_351 = uint(CombineI_ret_1);
                    AO.data[v_319] = v_351;
                }
                break;
            }
            v_352 = j_1 + 1u;
            j_1 = v_352;
        }
        break;
    }
    return;
}

