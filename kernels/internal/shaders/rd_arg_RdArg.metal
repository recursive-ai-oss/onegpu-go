// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ArgParams_mem {
    uint isMax;
    uint ty;
    uint xoff;
    uint ooff;
    uint outputs;
    uint axisLen;
    uint inner;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ArgParams_mem) == 32, "ArgParams_mem size");
static_assert(__builtin_offsetof(ArgParams_mem, isMax) == 0, "ArgParams_mem.isMax offset");
static_assert(__builtin_offsetof(ArgParams_mem, ty) == 4, "ArgParams_mem.ty offset");
static_assert(__builtin_offsetof(ArgParams_mem, xoff) == 8, "ArgParams_mem.xoff offset");
static_assert(__builtin_offsetof(ArgParams_mem, ooff) == 12, "ArgParams_mem.ooff offset");
static_assert(__builtin_offsetof(ArgParams_mem, outputs) == 16, "ArgParams_mem.outputs offset");
static_assert(__builtin_offsetof(ArgParams_mem, axisLen) == 20, "ArgParams_mem.axisLen offset");
static_assert(__builtin_offsetof(ArgParams_mem, inner) == 24, "ArgParams_mem.inner offset");
static_assert(__builtin_offsetof(ArgParams_mem, gridX) == 28, "ArgParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void RdArg(
    constant ArgParams_mem& ap [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(2)]],
    uint3 RdArg_gid_in [[threadgroup_position_in_grid]],
    uint3 RdArg_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 256> ash;
    threadgroup array<uint, 256> aidx;
    thread uint3 RdArg_gid = uint3(RdArg_gid_in);
    thread uint3 RdArg_tid = uint3(RdArg_tid_in);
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
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    float best;
    uint bi;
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
    bool v_80;
    bool sc_2;
    uint v_81;
    uint v_82;
    bool v_83;
    uint v_84;
    bool v_85;
    bool sc_3;
    uint v_86;
    uint v_87;
    bool v_88;
    uint v_89;
    bool v_90;
    bool sc_4;
    bool sc_5;
    bool sc_6;
    bool v_91;
    bool Beats_ret;
    bool v_92;
    bool v_93;
    uint v_94;
    bool v_95;
    bool v_96;
    bool cond;
    bool v_97;
    float best_1;
    uint bi_1;
    uint v_98;
    uint s;
    bool v_99;
    bool v_100;
    uint v_101;
    uint v_102;
    bool v_103;
    uint v_104;
    bool v_105;
    bool sc_7;
    float v_106;
    float v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    bool v_111;
    uint v_112;
    bool v_113;
    bool sc_8;
    uint v_114;
    uint v_115;
    bool v_116;
    uint v_117;
    bool v_118;
    bool sc_9;
    bool sc_10;
    bool sc_11;
    bool v_119;
    bool Beats_ret_1;
    bool v_120;
    bool v_121;
    uint v_122;
    bool v_123;
    bool v_124;
    bool cond_1;
    bool v_125;
    bool sc_12;
    float v_126;
    uint v_127;
    bool v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = RdArg_gid;
    v_2 = RdArg_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = ap.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_2.x;
        v_9 = ap.outputs;
        v_10 = v_7 >= v_9;
        if (v_10) {
            break;
        }
        v_11 = ap.xoff;
        v_12 = ap.inner;
        v_13 = v_7 / v_12;
        v_14 = ap.axisLen;
        v_15 = v_13 * v_14;
        v_16 = v_15 * v_12;
        v_17 = v_11 + v_16;
        v_18 = v_7 % v_12;
        v_19 = v_17 + v_18;
        best = 0.0f;
        bi = 4294967295u;
        k = v_8;
        while (true) {
            v_20 = k < v_14;
            if (!(v_20)) {
                break;
            }
            v_21 = ap.ty;
            v_22 = k * v_12;
            v_23 = v_19 + v_22;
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
                    v_32 = AX.data[v_31];
                    LoadBits_ret = v_32;
                    break;
                }
                v_33 = TSize_ret == 2u;
                if (v_33) {
                    v_34 = v_23 >> 1u;
                    v_35 = v_34 * 4u;
                    v_36 = v_35 >> 2u;
                    v_37 = AX.data[v_36];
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
                v_46 = AX.data[v_45];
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
            v_80 = bi == 4294967295u;
            if (v_80) {
                sc_2 = v_80;
            } else {
                while (true) {
                    v_81 = as_type<uint>(BitsToFloat_ret);
                    v_82 = v_81 & 2139095040u;
                    v_83 = v_82 == 2139095040u;
                    if (v_83) {
                        v_84 = v_81 & 8388607u;
                        v_85 = v_84 != 0u;
                        sc_3 = v_85;
                    } else {
                        sc_3 = v_83;
                    }
                    v_86 = as_type<uint>(best);
                    v_87 = v_86 & 2139095040u;
                    v_88 = v_87 == 2139095040u;
                    if (v_88) {
                        v_89 = v_86 & 8388607u;
                        v_90 = v_89 != 0u;
                        sc_4 = v_90;
                    } else {
                        sc_4 = v_88;
                    }
                    if (sc_3) {
                        sc_5 = sc_3;
                    } else {
                        sc_5 = sc_4;
                    }
                    if (sc_5) {
                        if (sc_3) {
                            sc_6 = sc_4;
                        } else {
                            sc_6 = sc_3;
                        }
                        if (sc_6) {
                            v_91 = k < bi;
                            Beats_ret = v_91;
                            break;
                        }
                        Beats_ret = sc_3;
                        break;
                    }
                    v_92 = BitsToFloat_ret == best;
                    if (v_92) {
                        v_93 = k < bi;
                        Beats_ret = v_93;
                        break;
                    }
                    v_94 = ap.isMax;
                    v_95 = v_94 != 0u;
                    if (v_95) {
                        v_96 = BitsToFloat_ret > best;
                        cond = v_96;
                    } else {
                        v_97 = BitsToFloat_ret < best;
                        cond = v_97;
                    }
                    Beats_ret = cond;
                    break;
                }
                sc_2 = Beats_ret;
            }
            if (sc_2) {
                best_1 = BitsToFloat_ret;
                bi_1 = k;
            } else {
                best_1 = best;
                bi_1 = bi;
            }
            v_98 = k + 256u;
            best = best_1;
            bi = bi_1;
            k = v_98;
        }
        ash[v_8] = best;
        aidx[v_8] = bi;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_99 = s > 0u;
            if (!(v_99)) {
                break;
            }
            v_100 = v_8 < s;
            if (v_100) {
                v_101 = v_8 + s;
                v_102 = aidx[v_101];
                v_103 = v_102 != 4294967295u;
                if (v_103) {
                    v_104 = aidx[v_8];
                    v_105 = v_104 == 4294967295u;
                    if (v_105) {
                        sc_7 = v_105;
                    } else {
                        v_106 = ash[v_101];
                        v_107 = ash[v_8];
                        v_108 = aidx[v_8];
                        while (true) {
                            v_109 = as_type<uint>(v_106);
                            v_110 = v_109 & 2139095040u;
                            v_111 = v_110 == 2139095040u;
                            if (v_111) {
                                v_112 = v_109 & 8388607u;
                                v_113 = v_112 != 0u;
                                sc_8 = v_113;
                            } else {
                                sc_8 = v_111;
                            }
                            v_114 = as_type<uint>(v_107);
                            v_115 = v_114 & 2139095040u;
                            v_116 = v_115 == 2139095040u;
                            if (v_116) {
                                v_117 = v_114 & 8388607u;
                                v_118 = v_117 != 0u;
                                sc_9 = v_118;
                            } else {
                                sc_9 = v_116;
                            }
                            if (sc_8) {
                                sc_10 = sc_8;
                            } else {
                                sc_10 = sc_9;
                            }
                            if (sc_10) {
                                if (sc_8) {
                                    sc_11 = sc_9;
                                } else {
                                    sc_11 = sc_8;
                                }
                                if (sc_11) {
                                    v_119 = v_102 < v_108;
                                    Beats_ret_1 = v_119;
                                    break;
                                }
                                Beats_ret_1 = sc_8;
                                break;
                            }
                            v_120 = v_106 == v_107;
                            if (v_120) {
                                v_121 = v_102 < v_108;
                                Beats_ret_1 = v_121;
                                break;
                            }
                            v_122 = ap.isMax;
                            v_123 = v_122 != 0u;
                            if (v_123) {
                                v_124 = v_106 > v_107;
                                cond_1 = v_124;
                            } else {
                                v_125 = v_106 < v_107;
                                cond_1 = v_125;
                            }
                            Beats_ret_1 = cond_1;
                            break;
                        }
                        sc_7 = Beats_ret_1;
                    }
                    sc_12 = sc_7;
                } else {
                    sc_12 = v_103;
                }
                if (sc_12) {
                    v_126 = ash[v_101];
                    ash[v_8] = v_126;
                    aidx[v_8] = v_102;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_127 = s >> 1u;
            s = v_127;
        }
        v_128 = v_8 == 0u;
        if (v_128) {
            v_129 = ap.ooff;
            v_130 = v_129 + v_7;
            v_131 = aidx[0];
            v_132 = v_130 * 8u;
            v_133 = v_132 >> 2u;
            AO.data[v_133] = v_131;
            v_134 = v_132 + 4u;
            v_135 = v_134 >> 2u;
            AO.data[v_135] = 0u;
        }
        break;
    }
    return;
}

