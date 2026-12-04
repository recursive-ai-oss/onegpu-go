// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct IntParams_mem {
    uint n;
    uint aoff;
    uint boff;
    uint ooff;
    uint op;
    uint ty;
    uint gridX;
    uint pad0;
    uint v0;
    uint v1;
    uint v2;
    uint v3;
    uint dims[6];
    uint sa[6];
    uint sb[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(IntParams_mem) == 120, "IntParams_mem size");
static_assert(__builtin_offsetof(IntParams_mem, n) == 0, "IntParams_mem.n offset");
static_assert(__builtin_offsetof(IntParams_mem, aoff) == 4, "IntParams_mem.aoff offset");
static_assert(__builtin_offsetof(IntParams_mem, boff) == 8, "IntParams_mem.boff offset");
static_assert(__builtin_offsetof(IntParams_mem, ooff) == 12, "IntParams_mem.ooff offset");
static_assert(__builtin_offsetof(IntParams_mem, op) == 16, "IntParams_mem.op offset");
static_assert(__builtin_offsetof(IntParams_mem, ty) == 20, "IntParams_mem.ty offset");
static_assert(__builtin_offsetof(IntParams_mem, gridX) == 24, "IntParams_mem.gridX offset");
static_assert(__builtin_offsetof(IntParams_mem, pad0) == 28, "IntParams_mem.pad0 offset");
static_assert(__builtin_offsetof(IntParams_mem, v0) == 32, "IntParams_mem.v0 offset");
static_assert(__builtin_offsetof(IntParams_mem, v1) == 36, "IntParams_mem.v1 offset");
static_assert(__builtin_offsetof(IntParams_mem, v2) == 40, "IntParams_mem.v2 offset");
static_assert(__builtin_offsetof(IntParams_mem, v3) == 44, "IntParams_mem.v3 offset");
static_assert(__builtin_offsetof(IntParams_mem, dims) == 48, "IntParams_mem.dims offset");
static_assert(__builtin_offsetof(IntParams_mem, sa) == 72, "IntParams_mem.sa offset");
static_assert(__builtin_offsetof(IntParams_mem, sb) == 96, "IntParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void IntBinary(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(3)]],
    uint3 IntBinary_gid_in [[threadgroup_position_in_grid]],
    uint3 IntBinary_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 IntBinary_gid = uint3(IntBinary_gid_in);
    thread uint3 IntBinary_tid = uint3(IntBinary_tid_in);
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
    uint r;
    int d;
    uint ia;
    uint ib;
    bool v_15;
    int t;
    uint v_16;
    uint v_17;
    uint v_18;
    int t_1;
    uint v_19;
    uint v_20;
    uint v_21;
    int t_2;
    uint v_22;
    uint v_23;
    uint v_24;
    int v_25;
    uint v_26;
    bool v_27;
    uint v_28;
    uint v_29;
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
    uint v_40;
    uint v_41;
    uint v_42;
    uint Bin64_ret_lo;
    uint Bin64_ret_hi;
    bool Bin64_returned;
    uint v_43;
    uint v_44;
    bool v_45;
    uint cond;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    bool v_50;
    uint cond_1;
    uint v_51;
    uint v_52;
    uint v_53;
    bool v_54;
    uint cond_2;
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
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    bool v_83;
    uint v_84;
    bool v_85;
    bool v_86;
    bool Less64_ret;
    bool v_87;
    bool sc;
    bool v_88;
    bool v_89;
    bool sc_1;
    uint cond_lo;
    uint cond_hi;
    uint v_90;
    bool v_91;
    uint v_92;
    bool v_93;
    bool v_94;
    bool Less64_ret_1;
    bool v_95;
    bool sc_2;
    bool v_96;
    bool v_97;
    bool sc_3;
    uint cond_lo_1;
    uint cond_hi_1;
    uint Bin64_ret_lo_1;
    uint Bin64_ret_hi_1;
    uint v_98;
    bool v_99;
    bool v_100;
    bool v_101;
    bool sc_4;
    bool v_102;
    bool v_103;
    bool sc_5;
    bool v_104;
    bool sc_6;
    bool v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    bool v_109;
    uint cond_3;
    uint v_110;
    uint v_111;
    bool v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    bool v_116;
    uint cond_4;
    uint v_117;
    uint cond_lo_2;
    uint cond_hi_2;
    uint v_118;
    bool v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    bool v_123;
    uint cond_5;
    uint v_124;
    uint cond_lo_3;
    uint cond_hi_3;
    bool v_125;
    bool v_126;
    bool sc_7;
    uint v_127;
    uint q_lo;
    uint q_hi;
    int i;
    uint q_lo_1;
    uint q_hi_1;
    uint r_lo;
    uint r_hi;
    bool v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    bool v_133;
    int v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint cond_6;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    bool v_144;
    bool sc_8;
    bool v_145;
    bool v_146;
    bool sc_9;
    bool v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    bool v_151;
    uint cond_7;
    uint v_152;
    uint v_153;
    uint v_154;
    bool v_155;
    uint cond_8;
    uint v_156;
    int v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint q_lo_2;
    uint q_hi_2;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint q_lo_3;
    uint q_hi_3;
    uint r_lo_1;
    uint r_hi_1;
    int v_166;
    bool v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    bool v_171;
    uint cond_9;
    uint v_172;
    uint cond_lo_4;
    uint cond_hi_4;
    uint v_173;
    bool v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    bool v_178;
    uint cond_10;
    uint v_179;
    uint cond_lo_5;
    uint cond_hi_5;
    uint v_180;
    bool v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    bool v_185;
    uint cond_11;
    uint v_186;
    uint cond_lo_6;
    uint cond_hi_6;
    bool v_187;
    bool v_188;
    bool sc_10;
    uint v_189;
    uint r_lo_2;
    uint r_hi_2;
    int i_1;
    uint r_lo_3;
    uint r_hi_3;
    bool v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    bool v_195;
    int v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    uint cond_12;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    bool v_206;
    bool sc_11;
    bool v_207;
    bool v_208;
    bool sc_12;
    bool v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    bool v_213;
    uint cond_13;
    uint v_214;
    uint v_215;
    uint v_216;
    bool v_217;
    uint cond_14;
    uint v_218;
    uint r_lo_4;
    uint r_hi_4;
    int v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    bool v_223;
    uint cond_15;
    uint v_224;
    uint cond_lo_7;
    uint cond_hi_7;
    bool v_225;
    uint v_226;
    bool v_227;
    bool sc_13;
    bool v_228;
    bool sc_14;
    uint v_229;
    uint v_230;
    bool v_231;
    uint cond_16;
    uint v_232;
    uint tr_lo;
    uint tr_hi;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    int v_248;
    int v_249;
    uint Bin32_ret;
    bool Bin32_returned;
    uint v_250;
    uint v_251;
    uint v_252;
    bool v_253;
    bool v_254;
    uint v_255;
    int v_256;
    uint v_257;
    bool v_258;
    bool sc_15;
    bool v_259;
    int v_260;
    int v_261;
    int v_262;
    bool v_263;
    bool v_264;
    bool v_265;
    bool v_266;
    bool sc_16;
    int v_267;
    int r_1;
    uint v_268;
    bool v_269;
    bool sc_17;
    bool v_270;
    int v_271;
    int v_272;
    int v_273;
    uint v_274;
    int v_275;
    uint v_276;
    uint Bin32_ret_1;
    int v_277;
    uint v_278;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = IntBinary_gid;
    v_2 = IntBinary_tid;
    while (true) {
        v_3 = ip.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = ip.n;
        v_12 = v_10 >= v_11;
        if (v_12) {
            break;
        }
        v_13 = ip.aoff;
        v_14 = ip.boff;
        r = v_10;
        d = 5;
        ia = v_13;
        ib = v_14;
        while (true) {
            v_15 = d >= 0;
            if (!(v_15)) {
                break;
            }
            t = d;
            v_16 = ip.dims[t];
            v_17 = r % v_16;
            v_18 = r / v_16;
            t_1 = d;
            v_19 = ip.sa[t_1];
            v_20 = v_17 * v_19;
            v_21 = ia + v_20;
            t_2 = d;
            v_22 = ip.sb[t_2];
            v_23 = v_17 * v_22;
            v_24 = ib + v_23;
            v_25 = d - 1;
            r = v_18;
            d = v_25;
            ia = v_21;
            ib = v_24;
        }
        v_26 = ip.ty;
        v_27 = v_26 == 5u;
        if (v_27) {
            v_28 = ip.ooff;
            v_29 = v_28 + v_10;
            v_30 = ip.op;
            v_31 = ia * 8u;
            v_32 = v_31 >> 2u;
            v_33 = IA.data[v_32];
            v_34 = v_31 + 4u;
            v_35 = v_34 >> 2u;
            v_36 = IA.data[v_35];
            v_37 = ib * 8u;
            v_38 = v_37 >> 2u;
            v_39 = IB.data[v_38];
            v_40 = v_37 + 4u;
            v_41 = v_40 >> 2u;
            v_42 = IB.data[v_41];
            while (true) {
                switch (v_30) {
                default:
                {
                    Bin64_ret_lo = 0u;
                    Bin64_ret_hi = 0u;
                    Bin64_returned = false;
                    break;
                }
                case 0u:
                {
                    v_43 = v_33 + v_39;
                    v_44 = v_36 + v_42;
                    v_45 = v_43 < v_33;
                    if (v_45) {
                        cond = 1u;
                    } else {
                        cond = 0u;
                    }
                    v_46 = v_44 + cond;
                    Bin64_ret_lo = v_43;
                    Bin64_ret_hi = v_46;
                    Bin64_returned = true;
                    break;
                }
                case 1u:
                {
                    v_47 = ~v_39;
                    v_48 = v_47 + 1u;
                    v_49 = ~v_42;
                    v_50 = v_48 == 0u;
                    if (v_50) {
                        cond_1 = 1u;
                    } else {
                        cond_1 = 0u;
                    }
                    v_51 = v_49 + cond_1;
                    v_52 = v_33 + v_48;
                    v_53 = v_36 + v_51;
                    v_54 = v_52 < v_33;
                    if (v_54) {
                        cond_2 = 1u;
                    } else {
                        cond_2 = 0u;
                    }
                    v_55 = v_53 + cond_2;
                    Bin64_ret_lo = v_52;
                    Bin64_ret_hi = v_55;
                    Bin64_returned = true;
                    break;
                }
                case 2u:
                {
                    v_56 = v_33 & 65535u;
                    v_57 = v_33 >> 16u;
                    v_58 = v_39 & 65535u;
                    v_59 = v_39 >> 16u;
                    v_60 = v_56 * v_58;
                    v_61 = v_56 * v_59;
                    v_62 = v_57 * v_58;
                    v_63 = v_57 * v_59;
                    v_64 = v_60 >> 16u;
                    v_65 = v_61 & 65535u;
                    v_66 = v_64 + v_65;
                    v_67 = v_62 & 65535u;
                    v_68 = v_66 + v_67;
                    v_69 = v_60 & 65535u;
                    v_70 = v_68 << 16u;
                    v_71 = v_69 | v_70;
                    v_72 = v_61 >> 16u;
                    v_73 = v_63 + v_72;
                    v_74 = v_62 >> 16u;
                    v_75 = v_73 + v_74;
                    v_76 = v_68 >> 16u;
                    v_77 = v_75 + v_76;
                    v_78 = v_33 * v_42;
                    v_79 = v_36 * v_39;
                    v_80 = v_78 + v_79;
                    v_81 = v_77 + v_80;
                    Bin64_ret_lo = v_71;
                    Bin64_ret_hi = v_81;
                    Bin64_returned = true;
                    break;
                }
                case 6u:
                {
                    while (true) {
                        v_82 = v_42 & 2147483648u;
                        v_83 = v_82 != 0u;
                        v_84 = v_36 & 2147483648u;
                        v_85 = v_84 != 0u;
                        v_86 = v_83 != v_85;
                        if (v_86) {
                            Less64_ret = v_83;
                            break;
                        }
                        v_87 = v_42 < v_36;
                        if (v_87) {
                            sc = v_87;
                        } else {
                            v_88 = v_42 == v_36;
                            if (v_88) {
                                v_89 = v_39 < v_33;
                                sc_1 = v_89;
                            } else {
                                sc_1 = v_88;
                            }
                            sc = sc_1;
                        }
                        Less64_ret = sc;
                        break;
                    }
                    if (Less64_ret) {
                        cond_lo = v_39;
                        cond_hi = v_42;
                    } else {
                        cond_lo = v_33;
                        cond_hi = v_36;
                    }
                    Bin64_ret_lo = cond_lo;
                    Bin64_ret_hi = cond_hi;
                    Bin64_returned = true;
                    break;
                }
                case 7u:
                {
                    while (true) {
                        v_90 = v_36 & 2147483648u;
                        v_91 = v_90 != 0u;
                        v_92 = v_42 & 2147483648u;
                        v_93 = v_92 != 0u;
                        v_94 = v_91 != v_93;
                        if (v_94) {
                            Less64_ret_1 = v_91;
                            break;
                        }
                        v_95 = v_36 < v_42;
                        if (v_95) {
                            sc_2 = v_95;
                        } else {
                            v_96 = v_36 == v_42;
                            if (v_96) {
                                v_97 = v_33 < v_39;
                                sc_3 = v_97;
                            } else {
                                sc_3 = v_96;
                            }
                            sc_2 = sc_3;
                        }
                        Less64_ret_1 = sc_2;
                        break;
                    }
                    if (Less64_ret_1) {
                        cond_lo_1 = v_39;
                        cond_hi_1 = v_42;
                    } else {
                        cond_lo_1 = v_33;
                        cond_hi_1 = v_36;
                    }
                    Bin64_ret_lo = cond_lo_1;
                    Bin64_ret_hi = cond_hi_1;
                    Bin64_returned = true;
                    break;
                }
                }
                if (Bin64_returned) {
                    Bin64_ret_lo_1 = Bin64_ret_lo;
                    Bin64_ret_hi_1 = Bin64_ret_hi;
                    break;
                }
                v_98 = v_39 | v_42;
                v_99 = v_98 == 0u;
                v_100 = v_39 == 4294967295u;
                if (v_100) {
                    v_101 = v_42 == 4294967295u;
                    sc_4 = v_101;
                } else {
                    sc_4 = v_100;
                }
                v_102 = v_30 != 5u;
                if (v_102) {
                    v_103 = v_30 != 4u;
                    sc_5 = v_103;
                } else {
                    sc_5 = v_102;
                }
                if (sc_5) {
                    v_104 = v_30 != 3u;
                    sc_6 = v_104;
                } else {
                    sc_6 = sc_5;
                }
                if (sc_6) {
                    Bin64_ret_lo_1 = 0u;
                    Bin64_ret_hi_1 = 0u;
                    break;
                }
                if (v_99) {
                    Bin64_ret_lo_1 = 0u;
                    Bin64_ret_hi_1 = 0u;
                    break;
                }
                v_105 = v_30 == 3u;
                if (v_105) {
                    if (sc_4) {
                        v_106 = ~v_33;
                        v_107 = v_106 + 1u;
                        v_108 = ~v_36;
                        v_109 = v_107 == 0u;
                        if (v_109) {
                            cond_3 = 1u;
                        } else {
                            cond_3 = 0u;
                        }
                        v_110 = v_108 + cond_3;
                        Bin64_ret_lo_1 = v_107;
                        Bin64_ret_hi_1 = v_110;
                        break;
                    }
                    v_111 = v_36 & 2147483648u;
                    v_112 = v_111 != 0u;
                    if (v_112) {
                        v_113 = ~v_33;
                        v_114 = v_113 + 1u;
                        v_115 = ~v_36;
                        v_116 = v_114 == 0u;
                        if (v_116) {
                            cond_4 = 1u;
                        } else {
                            cond_4 = 0u;
                        }
                        v_117 = v_115 + cond_4;
                        cond_lo_2 = v_114;
                        cond_hi_2 = v_117;
                    } else {
                        cond_lo_2 = v_33;
                        cond_hi_2 = v_36;
                    }
                    v_118 = v_42 & 2147483648u;
                    v_119 = v_118 != 0u;
                    if (v_119) {
                        v_120 = ~v_39;
                        v_121 = v_120 + 1u;
                        v_122 = ~v_42;
                        v_123 = v_121 == 0u;
                        if (v_123) {
                            cond_5 = 1u;
                        } else {
                            cond_5 = 0u;
                        }
                        v_124 = v_122 + cond_5;
                        cond_lo_3 = v_121;
                        cond_hi_3 = v_124;
                    } else {
                        cond_lo_3 = v_39;
                        cond_hi_3 = v_42;
                    }
                    while (true) {
                        v_125 = cond_hi_2 == 0u;
                        if (v_125) {
                            v_126 = cond_hi_3 == 0u;
                            sc_7 = v_126;
                        } else {
                            sc_7 = v_125;
                        }
                        if (sc_7) {
                            v_127 = cond_lo_2 / cond_lo_3;
                            q_lo = v_127;
                            q_hi = 0u;
                            break;
                        }
                        i = 63;
                        q_lo_1 = 0u;
                        q_hi_1 = 0u;
                        r_lo = 0u;
                        r_hi = 0u;
                        while (true) {
                            v_128 = i >= 0;
                            if (!(v_128)) {
                                break;
                            }
                            v_129 = r_hi << 1u;
                            v_130 = r_lo >> 31u;
                            v_131 = v_129 | v_130;
                            v_132 = r_lo << 1u;
                            v_133 = i >= 32;
                            if (v_133) {
                                v_134 = i - 32;
                                v_135 = uint(v_134);
                                v_136 = v_135 & 31u;
                                v_137 = cond_hi_2 >> ((v_136 & 31u));
                                v_138 = v_137 & 1u;
                                cond_6 = v_138;
                            } else {
                                v_139 = uint(i);
                                v_140 = v_139 & 31u;
                                v_141 = cond_lo_2 >> ((v_140 & 31u));
                                v_142 = v_141 & 1u;
                                cond_6 = v_142;
                            }
                            v_143 = v_132 | cond_6;
                            v_144 = v_131 < cond_hi_3;
                            if (v_144) {
                                sc_8 = v_144;
                            } else {
                                v_145 = v_131 == cond_hi_3;
                                if (v_145) {
                                    v_146 = v_143 < cond_lo_3;
                                    sc_9 = v_146;
                                } else {
                                    sc_9 = v_145;
                                }
                                sc_8 = sc_9;
                            }
                            v_147 = !sc_8;
                            if (v_147) {
                                v_148 = ~cond_lo_3;
                                v_149 = v_148 + 1u;
                                v_150 = ~cond_hi_3;
                                v_151 = v_149 == 0u;
                                if (v_151) {
                                    cond_7 = 1u;
                                } else {
                                    cond_7 = 0u;
                                }
                                v_152 = v_150 + cond_7;
                                v_153 = v_143 + v_149;
                                v_154 = v_131 + v_152;
                                v_155 = v_153 < v_143;
                                if (v_155) {
                                    cond_8 = 1u;
                                } else {
                                    cond_8 = 0u;
                                }
                                v_156 = v_154 + cond_8;
                                if (v_133) {
                                    v_157 = i - 32;
                                    v_158 = uint(v_157);
                                    v_159 = v_158 & 31u;
                                    v_160 = 1u << ((v_159 & 31u));
                                    v_161 = q_hi_1 | v_160;
                                    q_lo_2 = q_lo_1;
                                    q_hi_2 = v_161;
                                } else {
                                    v_162 = uint(i);
                                    v_163 = v_162 & 31u;
                                    v_164 = 1u << ((v_163 & 31u));
                                    v_165 = q_lo_1 | v_164;
                                    q_lo_2 = v_165;
                                    q_hi_2 = q_hi_1;
                                }
                                q_lo_3 = q_lo_2;
                                q_hi_3 = q_hi_2;
                                r_lo_1 = v_153;
                                r_hi_1 = v_156;
                            } else {
                                q_lo_3 = q_lo_1;
                                q_hi_3 = q_hi_1;
                                r_lo_1 = v_143;
                                r_hi_1 = v_131;
                            }
                            v_166 = i - 1;
                            i = v_166;
                            q_lo_1 = q_lo_3;
                            q_hi_1 = q_hi_3;
                            r_lo = r_lo_1;
                            r_hi = r_hi_1;
                        }
                        q_lo = q_lo_1;
                        q_hi = q_hi_1;
                        break;
                    }
                    v_167 = v_112 != v_119;
                    if (v_167) {
                        v_168 = ~q_lo;
                        v_169 = v_168 + 1u;
                        v_170 = ~q_hi;
                        v_171 = v_169 == 0u;
                        if (v_171) {
                            cond_9 = 1u;
                        } else {
                            cond_9 = 0u;
                        }
                        v_172 = v_170 + cond_9;
                        cond_lo_4 = v_169;
                        cond_hi_4 = v_172;
                    } else {
                        cond_lo_4 = q_lo;
                        cond_hi_4 = q_hi;
                    }
                    Bin64_ret_lo_1 = cond_lo_4;
                    Bin64_ret_hi_1 = cond_hi_4;
                    break;
                }
                if (sc_4) {
                    Bin64_ret_lo_1 = 0u;
                    Bin64_ret_hi_1 = 0u;
                    break;
                }
                v_173 = v_36 & 2147483648u;
                v_174 = v_173 != 0u;
                if (v_174) {
                    v_175 = ~v_33;
                    v_176 = v_175 + 1u;
                    v_177 = ~v_36;
                    v_178 = v_176 == 0u;
                    if (v_178) {
                        cond_10 = 1u;
                    } else {
                        cond_10 = 0u;
                    }
                    v_179 = v_177 + cond_10;
                    cond_lo_5 = v_176;
                    cond_hi_5 = v_179;
                } else {
                    cond_lo_5 = v_33;
                    cond_hi_5 = v_36;
                }
                v_180 = v_42 & 2147483648u;
                v_181 = v_180 != 0u;
                if (v_181) {
                    v_182 = ~v_39;
                    v_183 = v_182 + 1u;
                    v_184 = ~v_42;
                    v_185 = v_183 == 0u;
                    if (v_185) {
                        cond_11 = 1u;
                    } else {
                        cond_11 = 0u;
                    }
                    v_186 = v_184 + cond_11;
                    cond_lo_6 = v_183;
                    cond_hi_6 = v_186;
                } else {
                    cond_lo_6 = v_39;
                    cond_hi_6 = v_42;
                }
                while (true) {
                    v_187 = cond_hi_5 == 0u;
                    if (v_187) {
                        v_188 = cond_hi_6 == 0u;
                        sc_10 = v_188;
                    } else {
                        sc_10 = v_187;
                    }
                    if (sc_10) {
                        v_189 = cond_lo_5 % cond_lo_6;
                        r_lo_2 = v_189;
                        r_hi_2 = 0u;
                        break;
                    }
                    i_1 = 63;
                    r_lo_3 = 0u;
                    r_hi_3 = 0u;
                    while (true) {
                        v_190 = i_1 >= 0;
                        if (!(v_190)) {
                            break;
                        }
                        v_191 = r_hi_3 << 1u;
                        v_192 = r_lo_3 >> 31u;
                        v_193 = v_191 | v_192;
                        v_194 = r_lo_3 << 1u;
                        v_195 = i_1 >= 32;
                        if (v_195) {
                            v_196 = i_1 - 32;
                            v_197 = uint(v_196);
                            v_198 = v_197 & 31u;
                            v_199 = cond_hi_5 >> ((v_198 & 31u));
                            v_200 = v_199 & 1u;
                            cond_12 = v_200;
                        } else {
                            v_201 = uint(i_1);
                            v_202 = v_201 & 31u;
                            v_203 = cond_lo_5 >> ((v_202 & 31u));
                            v_204 = v_203 & 1u;
                            cond_12 = v_204;
                        }
                        v_205 = v_194 | cond_12;
                        v_206 = v_193 < cond_hi_6;
                        if (v_206) {
                            sc_11 = v_206;
                        } else {
                            v_207 = v_193 == cond_hi_6;
                            if (v_207) {
                                v_208 = v_205 < cond_lo_6;
                                sc_12 = v_208;
                            } else {
                                sc_12 = v_207;
                            }
                            sc_11 = sc_12;
                        }
                        v_209 = !sc_11;
                        if (v_209) {
                            v_210 = ~cond_lo_6;
                            v_211 = v_210 + 1u;
                            v_212 = ~cond_hi_6;
                            v_213 = v_211 == 0u;
                            if (v_213) {
                                cond_13 = 1u;
                            } else {
                                cond_13 = 0u;
                            }
                            v_214 = v_212 + cond_13;
                            v_215 = v_205 + v_211;
                            v_216 = v_193 + v_214;
                            v_217 = v_215 < v_205;
                            if (v_217) {
                                cond_14 = 1u;
                            } else {
                                cond_14 = 0u;
                            }
                            v_218 = v_216 + cond_14;
                            r_lo_4 = v_215;
                            r_hi_4 = v_218;
                        } else {
                            r_lo_4 = v_205;
                            r_hi_4 = v_193;
                        }
                        v_219 = i_1 - 1;
                        i_1 = v_219;
                        r_lo_3 = r_lo_4;
                        r_hi_3 = r_hi_4;
                    }
                    r_lo_2 = r_lo_3;
                    r_hi_2 = r_hi_3;
                    break;
                }
                if (v_174) {
                    v_220 = ~r_lo_2;
                    v_221 = v_220 + 1u;
                    v_222 = ~r_hi_2;
                    v_223 = v_221 == 0u;
                    if (v_223) {
                        cond_15 = 1u;
                    } else {
                        cond_15 = 0u;
                    }
                    v_224 = v_222 + cond_15;
                    cond_lo_7 = v_221;
                    cond_hi_7 = v_224;
                } else {
                    cond_lo_7 = r_lo_2;
                    cond_hi_7 = r_hi_2;
                }
                v_225 = v_30 == 4u;
                if (v_225) {
                    v_226 = cond_lo_7 | cond_hi_7;
                    v_227 = v_226 != 0u;
                    sc_13 = v_227;
                } else {
                    sc_13 = v_225;
                }
                if (sc_13) {
                    v_228 = v_174 != v_181;
                    sc_14 = v_228;
                } else {
                    sc_14 = sc_13;
                }
                if (sc_14) {
                    v_229 = cond_lo_7 + v_39;
                    v_230 = cond_hi_7 + v_42;
                    v_231 = v_229 < cond_lo_7;
                    if (v_231) {
                        cond_16 = 1u;
                    } else {
                        cond_16 = 0u;
                    }
                    v_232 = v_230 + cond_16;
                    tr_lo = v_229;
                    tr_hi = v_232;
                } else {
                    tr_lo = cond_lo_7;
                    tr_hi = cond_hi_7;
                }
                Bin64_ret_lo_1 = tr_lo;
                Bin64_ret_hi_1 = tr_hi;
                break;
            }
            v_233 = v_29 * 8u;
            v_234 = v_233 >> 2u;
            IO.data[v_234] = Bin64_ret_lo_1;
            v_235 = v_233 + 4u;
            v_236 = v_235 >> 2u;
            IO.data[v_236] = Bin64_ret_hi_1;
        } else {
            v_237 = ip.ooff;
            v_238 = v_237 + v_10;
            v_239 = v_238 * 4u;
            v_240 = v_239 >> 2u;
            v_241 = ip.op;
            v_242 = ia * 4u;
            v_243 = v_242 >> 2u;
            v_244 = IA.data[v_243];
            v_245 = ib * 4u;
            v_246 = v_245 >> 2u;
            v_247 = IB.data[v_246];
            while (true) {
                v_248 = int(v_244);
                v_249 = int(v_247);
                switch (v_241) {
                default:
                {
                    Bin32_ret = 0u;
                    Bin32_returned = false;
                    break;
                }
                case 0u:
                {
                    v_250 = v_244 + v_247;
                    Bin32_ret = v_250;
                    Bin32_returned = true;
                    break;
                }
                case 1u:
                {
                    v_251 = v_244 - v_247;
                    Bin32_ret = v_251;
                    Bin32_returned = true;
                    break;
                }
                case 2u:
                {
                    v_252 = v_244 * v_247;
                    Bin32_ret = v_252;
                    Bin32_returned = true;
                    break;
                }
                case 3u:
                {
                    v_253 = v_249 == 0;
                    if (v_253) {
                        Bin32_ret = 0u;
                        Bin32_returned = true;
                        break;
                    }
                    v_254 = v_249 == ((-1));
                    if (v_254) {
                        v_255 = 0u - v_244;
                        Bin32_ret = v_255;
                        Bin32_returned = true;
                        break;
                    }
                    v_256 = v_248 / v_249;
                    v_257 = uint(v_256);
                    Bin32_ret = v_257;
                    Bin32_returned = true;
                    break;
                }
                case 4u:
                {
                    v_258 = v_249 == 0;
                    if (v_258) {
                        sc_15 = v_258;
                    } else {
                        v_259 = v_249 == ((-1));
                        sc_15 = v_259;
                    }
                    if (sc_15) {
                        Bin32_ret = 0u;
                        Bin32_returned = true;
                        break;
                    }
                    v_260 = v_248 / v_249;
                    v_261 = v_260 * v_249;
                    v_262 = v_248 - v_261;
                    v_263 = v_262 != 0;
                    if (v_263) {
                        v_264 = v_262 < 0;
                        v_265 = v_249 < 0;
                        v_266 = v_264 != v_265;
                        sc_16 = v_266;
                    } else {
                        sc_16 = v_263;
                    }
                    if (sc_16) {
                        v_267 = v_262 + v_249;
                        r_1 = v_267;
                    } else {
                        r_1 = v_262;
                    }
                    v_268 = uint(r_1);
                    Bin32_ret = v_268;
                    Bin32_returned = true;
                    break;
                }
                case 5u:
                {
                    v_269 = v_249 == 0;
                    if (v_269) {
                        sc_17 = v_269;
                    } else {
                        v_270 = v_249 == ((-1));
                        sc_17 = v_270;
                    }
                    if (sc_17) {
                        Bin32_ret = 0u;
                        Bin32_returned = true;
                        break;
                    }
                    v_271 = v_248 / v_249;
                    v_272 = v_271 * v_249;
                    v_273 = v_248 - v_272;
                    v_274 = uint(v_273);
                    Bin32_ret = v_274;
                    Bin32_returned = true;
                    break;
                }
                case 6u:
                {
                    v_275 = min(v_248, v_249);
                    v_276 = uint(v_275);
                    Bin32_ret = v_276;
                    Bin32_returned = true;
                    break;
                }
                }
                if (Bin32_returned) {
                    Bin32_ret_1 = Bin32_ret;
                    break;
                }
                v_277 = max(v_248, v_249);
                v_278 = uint(v_277);
                Bin32_ret_1 = v_278;
                break;
            }
            IO.data[v_240] = Bin32_ret_1;
        }
        break;
    }
    return;
}

