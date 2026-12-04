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
    thread uint3 IntBinary_gid = uint3(IntBinary_gid_in);
    thread uint3 IntBinary_tid = uint3(IntBinary_tid_in);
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
    uint v_13;
    uint r;
    int d;
    uint ia;
    uint ib;
    bool v_14;
    int t;
    uint v_15;
    uint v_16;
    uint v_17;
    int t_1;
    uint v_18;
    uint v_19;
    uint v_20;
    int t_2;
    uint v_21;
    uint v_22;
    uint v_23;
    int v_24;
    uint v_25;
    bool v_26;
    uint v_27;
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
    uint Bin64_ret_lo;
    uint Bin64_ret_hi;
    bool Bin64_returned;
    uint v_42;
    uint v_43;
    bool v_44;
    uint cond;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    bool v_49;
    uint cond_1;
    uint v_50;
    uint v_51;
    uint v_52;
    bool v_53;
    uint cond_2;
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
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    bool v_82;
    uint v_83;
    bool v_84;
    bool v_85;
    bool Less64_ret;
    bool v_86;
    bool sc;
    bool v_87;
    bool v_88;
    bool sc_1;
    uint cond_lo;
    uint cond_hi;
    uint v_89;
    bool v_90;
    uint v_91;
    bool v_92;
    bool v_93;
    bool Less64_ret_1;
    bool v_94;
    bool sc_2;
    bool v_95;
    bool v_96;
    bool sc_3;
    uint cond_lo_1;
    uint cond_hi_1;
    uint Bin64_ret_lo_1;
    uint Bin64_ret_hi_1;
    uint v_97;
    bool v_98;
    bool v_99;
    bool v_100;
    bool sc_4;
    bool v_101;
    bool v_102;
    bool sc_5;
    bool v_103;
    bool sc_6;
    bool v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    bool v_108;
    uint cond_3;
    uint v_109;
    uint v_110;
    bool v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    bool v_115;
    uint cond_4;
    uint v_116;
    uint cond_lo_2;
    uint cond_hi_2;
    uint v_117;
    bool v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    bool v_122;
    uint cond_5;
    uint v_123;
    uint cond_lo_3;
    uint cond_hi_3;
    bool v_124;
    bool v_125;
    bool sc_7;
    uint v_126;
    uint q_lo;
    uint q_hi;
    int i;
    uint q_lo_1;
    uint q_hi_1;
    uint r_lo;
    uint r_hi;
    bool v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    bool v_132;
    int v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint cond_6;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    bool v_143;
    bool sc_8;
    bool v_144;
    bool v_145;
    bool sc_9;
    bool v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    bool v_150;
    uint cond_7;
    uint v_151;
    uint v_152;
    uint v_153;
    bool v_154;
    uint cond_8;
    uint v_155;
    int v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint q_lo_2;
    uint q_hi_2;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint q_lo_3;
    uint q_hi_3;
    uint r_lo_1;
    uint r_hi_1;
    int v_165;
    bool v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    bool v_170;
    uint cond_9;
    uint v_171;
    uint cond_lo_4;
    uint cond_hi_4;
    uint v_172;
    bool v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    bool v_177;
    uint cond_10;
    uint v_178;
    uint cond_lo_5;
    uint cond_hi_5;
    uint v_179;
    bool v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    bool v_184;
    uint cond_11;
    uint v_185;
    uint cond_lo_6;
    uint cond_hi_6;
    bool v_186;
    bool v_187;
    bool sc_10;
    uint v_188;
    uint r_lo_2;
    uint r_hi_2;
    int i_1;
    uint r_lo_3;
    uint r_hi_3;
    bool v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    bool v_194;
    int v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    uint cond_12;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    bool v_205;
    bool sc_11;
    bool v_206;
    bool v_207;
    bool sc_12;
    bool v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    bool v_212;
    uint cond_13;
    uint v_213;
    uint v_214;
    uint v_215;
    bool v_216;
    uint cond_14;
    uint v_217;
    uint r_lo_4;
    uint r_hi_4;
    int v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    bool v_222;
    uint cond_15;
    uint v_223;
    uint cond_lo_7;
    uint cond_hi_7;
    bool v_224;
    uint v_225;
    bool v_226;
    bool sc_13;
    bool v_227;
    bool sc_14;
    uint v_228;
    uint v_229;
    bool v_230;
    uint cond_16;
    uint v_231;
    uint tr_lo;
    uint tr_hi;
    uint v_232;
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
    int v_247;
    int v_248;
    uint Bin32_ret;
    bool Bin32_returned;
    uint v_249;
    uint v_250;
    uint v_251;
    bool v_252;
    bool v_253;
    uint v_254;
    int v_255;
    uint v_256;
    bool v_257;
    bool sc_15;
    bool v_258;
    int v_259;
    int v_260;
    int v_261;
    bool v_262;
    bool v_263;
    bool v_264;
    bool v_265;
    bool sc_16;
    int v_266;
    int r_1;
    uint v_267;
    bool v_268;
    bool sc_17;
    bool v_269;
    int v_270;
    int v_271;
    int v_272;
    uint v_273;
    int v_274;
    uint v_275;
    uint Bin32_ret_1;
    int v_276;
    uint v_277;
    v = IntBinary_gid;
    v_1 = IntBinary_tid;
    while (true) {
        v_2 = ip.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = ip.n;
        v_11 = v_9 >= v_10;
        if (v_11) {
            break;
        }
        v_12 = ip.aoff;
        v_13 = ip.boff;
        r = v_9;
        d = 5;
        ia = v_12;
        ib = v_13;
        while (true) {
            v_14 = d >= 0;
            if (!(v_14)) {
                break;
            }
            t = d;
            v_15 = ip.dims[t];
            v_16 = r % v_15;
            v_17 = r / v_15;
            t_1 = d;
            v_18 = ip.sa[t_1];
            v_19 = v_16 * v_18;
            v_20 = ia + v_19;
            t_2 = d;
            v_21 = ip.sb[t_2];
            v_22 = v_16 * v_21;
            v_23 = ib + v_22;
            v_24 = d - 1;
            r = v_17;
            d = v_24;
            ia = v_20;
            ib = v_23;
        }
        v_25 = ip.ty;
        v_26 = v_25 == 5u;
        if (v_26) {
            v_27 = ip.ooff;
            v_28 = v_27 + v_9;
            v_29 = ip.op;
            v_30 = ia * 8u;
            v_31 = v_30 >> 2u;
            v_32 = IA.data[v_31];
            v_33 = v_30 + 4u;
            v_34 = v_33 >> 2u;
            v_35 = IA.data[v_34];
            v_36 = ib * 8u;
            v_37 = v_36 >> 2u;
            v_38 = IB.data[v_37];
            v_39 = v_36 + 4u;
            v_40 = v_39 >> 2u;
            v_41 = IB.data[v_40];
            while (true) {
                switch (v_29) {
                default:
                {
                    Bin64_ret_lo = 0u;
                    Bin64_ret_hi = 0u;
                    Bin64_returned = false;
                    break;
                }
                case 0u:
                {
                    v_42 = v_32 + v_38;
                    v_43 = v_35 + v_41;
                    v_44 = v_42 < v_32;
                    if (v_44) {
                        cond = 1u;
                    } else {
                        cond = 0u;
                    }
                    v_45 = v_43 + cond;
                    Bin64_ret_lo = v_42;
                    Bin64_ret_hi = v_45;
                    Bin64_returned = true;
                    break;
                }
                case 1u:
                {
                    v_46 = ~v_38;
                    v_47 = v_46 + 1u;
                    v_48 = ~v_41;
                    v_49 = v_47 == 0u;
                    if (v_49) {
                        cond_1 = 1u;
                    } else {
                        cond_1 = 0u;
                    }
                    v_50 = v_48 + cond_1;
                    v_51 = v_32 + v_47;
                    v_52 = v_35 + v_50;
                    v_53 = v_51 < v_32;
                    if (v_53) {
                        cond_2 = 1u;
                    } else {
                        cond_2 = 0u;
                    }
                    v_54 = v_52 + cond_2;
                    Bin64_ret_lo = v_51;
                    Bin64_ret_hi = v_54;
                    Bin64_returned = true;
                    break;
                }
                case 2u:
                {
                    v_55 = v_32 & 65535u;
                    v_56 = v_32 >> 16u;
                    v_57 = v_38 & 65535u;
                    v_58 = v_38 >> 16u;
                    v_59 = v_55 * v_57;
                    v_60 = v_55 * v_58;
                    v_61 = v_56 * v_57;
                    v_62 = v_56 * v_58;
                    v_63 = v_59 >> 16u;
                    v_64 = v_60 & 65535u;
                    v_65 = v_63 + v_64;
                    v_66 = v_61 & 65535u;
                    v_67 = v_65 + v_66;
                    v_68 = v_59 & 65535u;
                    v_69 = v_67 << 16u;
                    v_70 = v_68 | v_69;
                    v_71 = v_60 >> 16u;
                    v_72 = v_62 + v_71;
                    v_73 = v_61 >> 16u;
                    v_74 = v_72 + v_73;
                    v_75 = v_67 >> 16u;
                    v_76 = v_74 + v_75;
                    v_77 = v_32 * v_41;
                    v_78 = v_35 * v_38;
                    v_79 = v_77 + v_78;
                    v_80 = v_76 + v_79;
                    Bin64_ret_lo = v_70;
                    Bin64_ret_hi = v_80;
                    Bin64_returned = true;
                    break;
                }
                case 6u:
                {
                    while (true) {
                        v_81 = v_41 & 2147483648u;
                        v_82 = v_81 != 0u;
                        v_83 = v_35 & 2147483648u;
                        v_84 = v_83 != 0u;
                        v_85 = v_82 != v_84;
                        if (v_85) {
                            Less64_ret = v_82;
                            break;
                        }
                        v_86 = v_41 < v_35;
                        if (v_86) {
                            sc = v_86;
                        } else {
                            v_87 = v_41 == v_35;
                            if (v_87) {
                                v_88 = v_38 < v_32;
                                sc_1 = v_88;
                            } else {
                                sc_1 = v_87;
                            }
                            sc = sc_1;
                        }
                        Less64_ret = sc;
                        break;
                    }
                    if (Less64_ret) {
                        cond_lo = v_38;
                        cond_hi = v_41;
                    } else {
                        cond_lo = v_32;
                        cond_hi = v_35;
                    }
                    Bin64_ret_lo = cond_lo;
                    Bin64_ret_hi = cond_hi;
                    Bin64_returned = true;
                    break;
                }
                case 7u:
                {
                    while (true) {
                        v_89 = v_35 & 2147483648u;
                        v_90 = v_89 != 0u;
                        v_91 = v_41 & 2147483648u;
                        v_92 = v_91 != 0u;
                        v_93 = v_90 != v_92;
                        if (v_93) {
                            Less64_ret_1 = v_90;
                            break;
                        }
                        v_94 = v_35 < v_41;
                        if (v_94) {
                            sc_2 = v_94;
                        } else {
                            v_95 = v_35 == v_41;
                            if (v_95) {
                                v_96 = v_32 < v_38;
                                sc_3 = v_96;
                            } else {
                                sc_3 = v_95;
                            }
                            sc_2 = sc_3;
                        }
                        Less64_ret_1 = sc_2;
                        break;
                    }
                    if (Less64_ret_1) {
                        cond_lo_1 = v_38;
                        cond_hi_1 = v_41;
                    } else {
                        cond_lo_1 = v_32;
                        cond_hi_1 = v_35;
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
                v_97 = v_38 | v_41;
                v_98 = v_97 == 0u;
                v_99 = v_38 == 4294967295u;
                if (v_99) {
                    v_100 = v_41 == 4294967295u;
                    sc_4 = v_100;
                } else {
                    sc_4 = v_99;
                }
                v_101 = v_29 != 5u;
                if (v_101) {
                    v_102 = v_29 != 4u;
                    sc_5 = v_102;
                } else {
                    sc_5 = v_101;
                }
                if (sc_5) {
                    v_103 = v_29 != 3u;
                    sc_6 = v_103;
                } else {
                    sc_6 = sc_5;
                }
                if (sc_6) {
                    Bin64_ret_lo_1 = 0u;
                    Bin64_ret_hi_1 = 0u;
                    break;
                }
                if (v_98) {
                    Bin64_ret_lo_1 = 0u;
                    Bin64_ret_hi_1 = 0u;
                    break;
                }
                v_104 = v_29 == 3u;
                if (v_104) {
                    if (sc_4) {
                        v_105 = ~v_32;
                        v_106 = v_105 + 1u;
                        v_107 = ~v_35;
                        v_108 = v_106 == 0u;
                        if (v_108) {
                            cond_3 = 1u;
                        } else {
                            cond_3 = 0u;
                        }
                        v_109 = v_107 + cond_3;
                        Bin64_ret_lo_1 = v_106;
                        Bin64_ret_hi_1 = v_109;
                        break;
                    }
                    v_110 = v_35 & 2147483648u;
                    v_111 = v_110 != 0u;
                    if (v_111) {
                        v_112 = ~v_32;
                        v_113 = v_112 + 1u;
                        v_114 = ~v_35;
                        v_115 = v_113 == 0u;
                        if (v_115) {
                            cond_4 = 1u;
                        } else {
                            cond_4 = 0u;
                        }
                        v_116 = v_114 + cond_4;
                        cond_lo_2 = v_113;
                        cond_hi_2 = v_116;
                    } else {
                        cond_lo_2 = v_32;
                        cond_hi_2 = v_35;
                    }
                    v_117 = v_41 & 2147483648u;
                    v_118 = v_117 != 0u;
                    if (v_118) {
                        v_119 = ~v_38;
                        v_120 = v_119 + 1u;
                        v_121 = ~v_41;
                        v_122 = v_120 == 0u;
                        if (v_122) {
                            cond_5 = 1u;
                        } else {
                            cond_5 = 0u;
                        }
                        v_123 = v_121 + cond_5;
                        cond_lo_3 = v_120;
                        cond_hi_3 = v_123;
                    } else {
                        cond_lo_3 = v_38;
                        cond_hi_3 = v_41;
                    }
                    while (true) {
                        v_124 = cond_hi_2 == 0u;
                        if (v_124) {
                            v_125 = cond_hi_3 == 0u;
                            sc_7 = v_125;
                        } else {
                            sc_7 = v_124;
                        }
                        if (sc_7) {
                            v_126 = cond_lo_2 / cond_lo_3;
                            q_lo = v_126;
                            q_hi = 0u;
                            break;
                        }
                        i = 63;
                        q_lo_1 = 0u;
                        q_hi_1 = 0u;
                        r_lo = 0u;
                        r_hi = 0u;
                        while (true) {
                            v_127 = i >= 0;
                            if (!(v_127)) {
                                break;
                            }
                            v_128 = r_hi << 1u;
                            v_129 = r_lo >> 31u;
                            v_130 = v_128 | v_129;
                            v_131 = r_lo << 1u;
                            v_132 = i >= 32;
                            if (v_132) {
                                v_133 = i - 32;
                                v_134 = uint(v_133);
                                v_135 = v_134 & 31u;
                                v_136 = cond_hi_2 >> ((v_135 & 31u));
                                v_137 = v_136 & 1u;
                                cond_6 = v_137;
                            } else {
                                v_138 = uint(i);
                                v_139 = v_138 & 31u;
                                v_140 = cond_lo_2 >> ((v_139 & 31u));
                                v_141 = v_140 & 1u;
                                cond_6 = v_141;
                            }
                            v_142 = v_131 | cond_6;
                            v_143 = v_130 < cond_hi_3;
                            if (v_143) {
                                sc_8 = v_143;
                            } else {
                                v_144 = v_130 == cond_hi_3;
                                if (v_144) {
                                    v_145 = v_142 < cond_lo_3;
                                    sc_9 = v_145;
                                } else {
                                    sc_9 = v_144;
                                }
                                sc_8 = sc_9;
                            }
                            v_146 = !sc_8;
                            if (v_146) {
                                v_147 = ~cond_lo_3;
                                v_148 = v_147 + 1u;
                                v_149 = ~cond_hi_3;
                                v_150 = v_148 == 0u;
                                if (v_150) {
                                    cond_7 = 1u;
                                } else {
                                    cond_7 = 0u;
                                }
                                v_151 = v_149 + cond_7;
                                v_152 = v_142 + v_148;
                                v_153 = v_130 + v_151;
                                v_154 = v_152 < v_142;
                                if (v_154) {
                                    cond_8 = 1u;
                                } else {
                                    cond_8 = 0u;
                                }
                                v_155 = v_153 + cond_8;
                                if (v_132) {
                                    v_156 = i - 32;
                                    v_157 = uint(v_156);
                                    v_158 = v_157 & 31u;
                                    v_159 = 1u << ((v_158 & 31u));
                                    v_160 = q_hi_1 | v_159;
                                    q_lo_2 = q_lo_1;
                                    q_hi_2 = v_160;
                                } else {
                                    v_161 = uint(i);
                                    v_162 = v_161 & 31u;
                                    v_163 = 1u << ((v_162 & 31u));
                                    v_164 = q_lo_1 | v_163;
                                    q_lo_2 = v_164;
                                    q_hi_2 = q_hi_1;
                                }
                                q_lo_3 = q_lo_2;
                                q_hi_3 = q_hi_2;
                                r_lo_1 = v_152;
                                r_hi_1 = v_155;
                            } else {
                                q_lo_3 = q_lo_1;
                                q_hi_3 = q_hi_1;
                                r_lo_1 = v_142;
                                r_hi_1 = v_130;
                            }
                            v_165 = i - 1;
                            i = v_165;
                            q_lo_1 = q_lo_3;
                            q_hi_1 = q_hi_3;
                            r_lo = r_lo_1;
                            r_hi = r_hi_1;
                        }
                        q_lo = q_lo_1;
                        q_hi = q_hi_1;
                        break;
                    }
                    v_166 = v_111 != v_118;
                    if (v_166) {
                        v_167 = ~q_lo;
                        v_168 = v_167 + 1u;
                        v_169 = ~q_hi;
                        v_170 = v_168 == 0u;
                        if (v_170) {
                            cond_9 = 1u;
                        } else {
                            cond_9 = 0u;
                        }
                        v_171 = v_169 + cond_9;
                        cond_lo_4 = v_168;
                        cond_hi_4 = v_171;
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
                v_172 = v_35 & 2147483648u;
                v_173 = v_172 != 0u;
                if (v_173) {
                    v_174 = ~v_32;
                    v_175 = v_174 + 1u;
                    v_176 = ~v_35;
                    v_177 = v_175 == 0u;
                    if (v_177) {
                        cond_10 = 1u;
                    } else {
                        cond_10 = 0u;
                    }
                    v_178 = v_176 + cond_10;
                    cond_lo_5 = v_175;
                    cond_hi_5 = v_178;
                } else {
                    cond_lo_5 = v_32;
                    cond_hi_5 = v_35;
                }
                v_179 = v_41 & 2147483648u;
                v_180 = v_179 != 0u;
                if (v_180) {
                    v_181 = ~v_38;
                    v_182 = v_181 + 1u;
                    v_183 = ~v_41;
                    v_184 = v_182 == 0u;
                    if (v_184) {
                        cond_11 = 1u;
                    } else {
                        cond_11 = 0u;
                    }
                    v_185 = v_183 + cond_11;
                    cond_lo_6 = v_182;
                    cond_hi_6 = v_185;
                } else {
                    cond_lo_6 = v_38;
                    cond_hi_6 = v_41;
                }
                while (true) {
                    v_186 = cond_hi_5 == 0u;
                    if (v_186) {
                        v_187 = cond_hi_6 == 0u;
                        sc_10 = v_187;
                    } else {
                        sc_10 = v_186;
                    }
                    if (sc_10) {
                        v_188 = cond_lo_5 % cond_lo_6;
                        r_lo_2 = v_188;
                        r_hi_2 = 0u;
                        break;
                    }
                    i_1 = 63;
                    r_lo_3 = 0u;
                    r_hi_3 = 0u;
                    while (true) {
                        v_189 = i_1 >= 0;
                        if (!(v_189)) {
                            break;
                        }
                        v_190 = r_hi_3 << 1u;
                        v_191 = r_lo_3 >> 31u;
                        v_192 = v_190 | v_191;
                        v_193 = r_lo_3 << 1u;
                        v_194 = i_1 >= 32;
                        if (v_194) {
                            v_195 = i_1 - 32;
                            v_196 = uint(v_195);
                            v_197 = v_196 & 31u;
                            v_198 = cond_hi_5 >> ((v_197 & 31u));
                            v_199 = v_198 & 1u;
                            cond_12 = v_199;
                        } else {
                            v_200 = uint(i_1);
                            v_201 = v_200 & 31u;
                            v_202 = cond_lo_5 >> ((v_201 & 31u));
                            v_203 = v_202 & 1u;
                            cond_12 = v_203;
                        }
                        v_204 = v_193 | cond_12;
                        v_205 = v_192 < cond_hi_6;
                        if (v_205) {
                            sc_11 = v_205;
                        } else {
                            v_206 = v_192 == cond_hi_6;
                            if (v_206) {
                                v_207 = v_204 < cond_lo_6;
                                sc_12 = v_207;
                            } else {
                                sc_12 = v_206;
                            }
                            sc_11 = sc_12;
                        }
                        v_208 = !sc_11;
                        if (v_208) {
                            v_209 = ~cond_lo_6;
                            v_210 = v_209 + 1u;
                            v_211 = ~cond_hi_6;
                            v_212 = v_210 == 0u;
                            if (v_212) {
                                cond_13 = 1u;
                            } else {
                                cond_13 = 0u;
                            }
                            v_213 = v_211 + cond_13;
                            v_214 = v_204 + v_210;
                            v_215 = v_192 + v_213;
                            v_216 = v_214 < v_204;
                            if (v_216) {
                                cond_14 = 1u;
                            } else {
                                cond_14 = 0u;
                            }
                            v_217 = v_215 + cond_14;
                            r_lo_4 = v_214;
                            r_hi_4 = v_217;
                        } else {
                            r_lo_4 = v_204;
                            r_hi_4 = v_192;
                        }
                        v_218 = i_1 - 1;
                        i_1 = v_218;
                        r_lo_3 = r_lo_4;
                        r_hi_3 = r_hi_4;
                    }
                    r_lo_2 = r_lo_3;
                    r_hi_2 = r_hi_3;
                    break;
                }
                if (v_173) {
                    v_219 = ~r_lo_2;
                    v_220 = v_219 + 1u;
                    v_221 = ~r_hi_2;
                    v_222 = v_220 == 0u;
                    if (v_222) {
                        cond_15 = 1u;
                    } else {
                        cond_15 = 0u;
                    }
                    v_223 = v_221 + cond_15;
                    cond_lo_7 = v_220;
                    cond_hi_7 = v_223;
                } else {
                    cond_lo_7 = r_lo_2;
                    cond_hi_7 = r_hi_2;
                }
                v_224 = v_29 == 4u;
                if (v_224) {
                    v_225 = cond_lo_7 | cond_hi_7;
                    v_226 = v_225 != 0u;
                    sc_13 = v_226;
                } else {
                    sc_13 = v_224;
                }
                if (sc_13) {
                    v_227 = v_173 != v_180;
                    sc_14 = v_227;
                } else {
                    sc_14 = sc_13;
                }
                if (sc_14) {
                    v_228 = cond_lo_7 + v_38;
                    v_229 = cond_hi_7 + v_41;
                    v_230 = v_228 < cond_lo_7;
                    if (v_230) {
                        cond_16 = 1u;
                    } else {
                        cond_16 = 0u;
                    }
                    v_231 = v_229 + cond_16;
                    tr_lo = v_228;
                    tr_hi = v_231;
                } else {
                    tr_lo = cond_lo_7;
                    tr_hi = cond_hi_7;
                }
                Bin64_ret_lo_1 = tr_lo;
                Bin64_ret_hi_1 = tr_hi;
                break;
            }
            v_232 = v_28 * 8u;
            v_233 = v_232 >> 2u;
            IO.data[v_233] = Bin64_ret_lo_1;
            v_234 = v_232 + 4u;
            v_235 = v_234 >> 2u;
            IO.data[v_235] = Bin64_ret_hi_1;
        } else {
            v_236 = ip.ooff;
            v_237 = v_236 + v_9;
            v_238 = v_237 * 4u;
            v_239 = v_238 >> 2u;
            v_240 = ip.op;
            v_241 = ia * 4u;
            v_242 = v_241 >> 2u;
            v_243 = IA.data[v_242];
            v_244 = ib * 4u;
            v_245 = v_244 >> 2u;
            v_246 = IB.data[v_245];
            while (true) {
                v_247 = int(v_243);
                v_248 = int(v_246);
                switch (v_240) {
                default:
                {
                    Bin32_ret = 0u;
                    Bin32_returned = false;
                    break;
                }
                case 0u:
                {
                    v_249 = v_243 + v_246;
                    Bin32_ret = v_249;
                    Bin32_returned = true;
                    break;
                }
                case 1u:
                {
                    v_250 = v_243 - v_246;
                    Bin32_ret = v_250;
                    Bin32_returned = true;
                    break;
                }
                case 2u:
                {
                    v_251 = v_243 * v_246;
                    Bin32_ret = v_251;
                    Bin32_returned = true;
                    break;
                }
                case 3u:
                {
                    v_252 = v_248 == 0;
                    if (v_252) {
                        Bin32_ret = 0u;
                        Bin32_returned = true;
                        break;
                    }
                    v_253 = v_248 == ((-1));
                    if (v_253) {
                        v_254 = 0u - v_243;
                        Bin32_ret = v_254;
                        Bin32_returned = true;
                        break;
                    }
                    v_255 = v_247 / v_248;
                    v_256 = uint(v_255);
                    Bin32_ret = v_256;
                    Bin32_returned = true;
                    break;
                }
                case 4u:
                {
                    v_257 = v_248 == 0;
                    if (v_257) {
                        sc_15 = v_257;
                    } else {
                        v_258 = v_248 == ((-1));
                        sc_15 = v_258;
                    }
                    if (sc_15) {
                        Bin32_ret = 0u;
                        Bin32_returned = true;
                        break;
                    }
                    v_259 = v_247 / v_248;
                    v_260 = v_259 * v_248;
                    v_261 = v_247 - v_260;
                    v_262 = v_261 != 0;
                    if (v_262) {
                        v_263 = v_261 < 0;
                        v_264 = v_248 < 0;
                        v_265 = v_263 != v_264;
                        sc_16 = v_265;
                    } else {
                        sc_16 = v_262;
                    }
                    if (sc_16) {
                        v_266 = v_261 + v_248;
                        r_1 = v_266;
                    } else {
                        r_1 = v_261;
                    }
                    v_267 = uint(r_1);
                    Bin32_ret = v_267;
                    Bin32_returned = true;
                    break;
                }
                case 5u:
                {
                    v_268 = v_248 == 0;
                    if (v_268) {
                        sc_17 = v_268;
                    } else {
                        v_269 = v_248 == ((-1));
                        sc_17 = v_269;
                    }
                    if (sc_17) {
                        Bin32_ret = 0u;
                        Bin32_returned = true;
                        break;
                    }
                    v_270 = v_247 / v_248;
                    v_271 = v_270 * v_248;
                    v_272 = v_247 - v_271;
                    v_273 = uint(v_272);
                    Bin32_ret = v_273;
                    Bin32_returned = true;
                    break;
                }
                case 6u:
                {
                    v_274 = min(v_247, v_248);
                    v_275 = uint(v_274);
                    Bin32_ret = v_275;
                    Bin32_returned = true;
                    break;
                }
                }
                if (Bin32_returned) {
                    Bin32_ret_1 = Bin32_ret;
                    break;
                }
                v_276 = max(v_247, v_248);
                v_277 = uint(v_276);
                Bin32_ret_1 = v_277;
                break;
            }
            IO.data[v_239] = Bin32_ret_1;
        }
        break;
    }
    return;
}

