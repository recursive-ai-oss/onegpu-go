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
    threadgroup array<float, 256> ash;
    threadgroup array<uint, 256> aidx;
    thread uint3 RdArg_gid = uint3(RdArg_gid_in);
    thread uint3 RdArg_tid = uint3(RdArg_tid_in);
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
    float best;
    uint bi;
    uint k;
    bool v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    bool sc;
    bool v_24;
    uint TSize_ret;
    bool v_25;
    bool sc_1;
    bool v_26;
    bool v_27;
    bool v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint LoadBits_ret;
    bool v_32;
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
    bool v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    float v_60;
    float HalfToFloat_ret;
    bool v_61;
    bool v_62;
    float v_63;
    float v_64;
    float v_65;
    uint v_66;
    uint v_67;
    float v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    float v_74;
    float BitsToFloat_ret;
    bool v_75;
    uint v_76;
    float v_77;
    float v_78;
    bool v_79;
    bool sc_2;
    uint v_80;
    uint v_81;
    bool v_82;
    uint v_83;
    bool v_84;
    bool sc_3;
    uint v_85;
    uint v_86;
    bool v_87;
    uint v_88;
    bool v_89;
    bool sc_4;
    bool sc_5;
    bool sc_6;
    bool v_90;
    bool Beats_ret;
    bool v_91;
    bool v_92;
    uint v_93;
    bool v_94;
    bool v_95;
    bool cond;
    bool v_96;
    float best_1;
    uint bi_1;
    uint v_97;
    uint s;
    bool v_98;
    bool v_99;
    uint v_100;
    uint v_101;
    bool v_102;
    uint v_103;
    bool v_104;
    bool sc_7;
    float v_105;
    float v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    bool v_110;
    uint v_111;
    bool v_112;
    bool sc_8;
    uint v_113;
    uint v_114;
    bool v_115;
    uint v_116;
    bool v_117;
    bool sc_9;
    bool sc_10;
    bool sc_11;
    bool v_118;
    bool Beats_ret_1;
    bool v_119;
    bool v_120;
    uint v_121;
    bool v_122;
    bool v_123;
    bool cond_1;
    bool v_124;
    bool sc_12;
    float v_125;
    uint v_126;
    bool v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    v = RdArg_gid;
    v_1 = RdArg_tid;
    while (true) {
        v_2 = v.y;
        v_3 = ap.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = ap.outputs;
        v_9 = v_6 >= v_8;
        if (v_9) {
            break;
        }
        v_10 = ap.xoff;
        v_11 = ap.inner;
        v_12 = v_6 / v_11;
        v_13 = ap.axisLen;
        v_14 = v_12 * v_13;
        v_15 = v_14 * v_11;
        v_16 = v_10 + v_15;
        v_17 = v_6 % v_11;
        v_18 = v_16 + v_17;
        best = 0.0f;
        bi = 4294967295u;
        k = v_7;
        while (true) {
            v_19 = k < v_13;
            if (!(v_19)) {
                break;
            }
            v_20 = ap.ty;
            v_21 = k * v_11;
            v_22 = v_18 + v_21;
            while (true) {
                v_23 = v_20 == 1u;
                if (v_23) {
                    sc = v_23;
                } else {
                    v_24 = v_20 == 2u;
                    sc = v_24;
                }
                if (sc) {
                    TSize_ret = 2u;
                    break;
                }
                v_25 = v_20 == 6u;
                if (v_25) {
                    sc_1 = v_25;
                } else {
                    v_26 = v_20 == 7u;
                    sc_1 = v_26;
                }
                if (sc_1) {
                    TSize_ret = 1u;
                    break;
                }
                v_27 = v_20 == 5u;
                if (v_27) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_28 = TSize_ret == 4u;
                if (v_28) {
                    v_29 = v_22 * 4u;
                    v_30 = v_29 >> 2u;
                    v_31 = AX.data[v_30];
                    LoadBits_ret = v_31;
                    break;
                }
                v_32 = TSize_ret == 2u;
                if (v_32) {
                    v_33 = v_22 >> 1u;
                    v_34 = v_33 * 4u;
                    v_35 = v_34 >> 2u;
                    v_36 = AX.data[v_35];
                    v_37 = v_22 & 1u;
                    v_38 = v_37 * 16u;
                    v_39 = v_38 & 31u;
                    v_40 = v_36 >> ((v_39 & 31u));
                    v_41 = v_40 & 65535u;
                    LoadBits_ret = v_41;
                    break;
                }
                v_42 = v_22 >> 2u;
                v_43 = v_42 * 4u;
                v_44 = v_43 >> 2u;
                v_45 = AX.data[v_44];
                v_46 = v_22 & 3u;
                v_47 = v_46 * 8u;
                v_48 = v_47 & 31u;
                v_49 = v_45 >> ((v_48 & 31u));
                v_50 = v_49 & 255u;
                LoadBits_ret = v_50;
                break;
            }
            while (true) {
                if (v_23) {
                    while (true) {
                        v_51 = LoadBits_ret & 32768u;
                        v_52 = v_51 << 16u;
                        v_53 = LoadBits_ret >> 10u;
                        v_54 = v_53 & 31u;
                        v_55 = LoadBits_ret & 1023u;
                        v_56 = v_54 == 31u;
                        if (v_56) {
                            v_57 = v_52 | 2139095040u;
                            v_58 = v_55 << 13u;
                            v_59 = v_57 | v_58;
                            v_60 = as_type<float>(v_59);
                            HalfToFloat_ret = v_60;
                            break;
                        }
                        v_61 = v_54 == 0u;
                        if (v_61) {
                            v_62 = v_55 == 0u;
                            if (v_62) {
                                v_63 = as_type<float>(v_52);
                                HalfToFloat_ret = v_63;
                                break;
                            }
                            v_64 = float(v_55);
                            v_65 = v_64 * (5.9604645e-08f);
                            v_66 = as_type<uint>(v_65);
                            v_67 = v_66 | v_52;
                            v_68 = as_type<float>(v_67);
                            HalfToFloat_ret = v_68;
                            break;
                        }
                        v_69 = v_54 + 112u;
                        v_70 = v_69 << 23u;
                        v_71 = v_52 | v_70;
                        v_72 = v_55 << 13u;
                        v_73 = v_71 | v_72;
                        v_74 = as_type<float>(v_73);
                        HalfToFloat_ret = v_74;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_75 = v_20 == 2u;
                if (v_75) {
                    v_76 = LoadBits_ret << 16u;
                    v_77 = as_type<float>(v_76);
                    BitsToFloat_ret = v_77;
                    break;
                }
                v_78 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_78;
                break;
            }
            v_79 = bi == 4294967295u;
            if (v_79) {
                sc_2 = v_79;
            } else {
                while (true) {
                    v_80 = as_type<uint>(BitsToFloat_ret);
                    v_81 = v_80 & 2139095040u;
                    v_82 = v_81 == 2139095040u;
                    if (v_82) {
                        v_83 = v_80 & 8388607u;
                        v_84 = v_83 != 0u;
                        sc_3 = v_84;
                    } else {
                        sc_3 = v_82;
                    }
                    v_85 = as_type<uint>(best);
                    v_86 = v_85 & 2139095040u;
                    v_87 = v_86 == 2139095040u;
                    if (v_87) {
                        v_88 = v_85 & 8388607u;
                        v_89 = v_88 != 0u;
                        sc_4 = v_89;
                    } else {
                        sc_4 = v_87;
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
                            v_90 = k < bi;
                            Beats_ret = v_90;
                            break;
                        }
                        Beats_ret = sc_3;
                        break;
                    }
                    v_91 = BitsToFloat_ret == best;
                    if (v_91) {
                        v_92 = k < bi;
                        Beats_ret = v_92;
                        break;
                    }
                    v_93 = ap.isMax;
                    v_94 = v_93 != 0u;
                    if (v_94) {
                        v_95 = BitsToFloat_ret > best;
                        cond = v_95;
                    } else {
                        v_96 = BitsToFloat_ret < best;
                        cond = v_96;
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
            v_97 = k + 256u;
            best = best_1;
            bi = bi_1;
            k = v_97;
        }
        ash[v_7] = best;
        aidx[v_7] = bi;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_98 = s > 0u;
            if (!(v_98)) {
                break;
            }
            v_99 = v_7 < s;
            if (v_99) {
                v_100 = v_7 + s;
                v_101 = aidx[v_100];
                v_102 = v_101 != 4294967295u;
                if (v_102) {
                    v_103 = aidx[v_7];
                    v_104 = v_103 == 4294967295u;
                    if (v_104) {
                        sc_7 = v_104;
                    } else {
                        v_105 = ash[v_100];
                        v_106 = ash[v_7];
                        v_107 = aidx[v_7];
                        while (true) {
                            v_108 = as_type<uint>(v_105);
                            v_109 = v_108 & 2139095040u;
                            v_110 = v_109 == 2139095040u;
                            if (v_110) {
                                v_111 = v_108 & 8388607u;
                                v_112 = v_111 != 0u;
                                sc_8 = v_112;
                            } else {
                                sc_8 = v_110;
                            }
                            v_113 = as_type<uint>(v_106);
                            v_114 = v_113 & 2139095040u;
                            v_115 = v_114 == 2139095040u;
                            if (v_115) {
                                v_116 = v_113 & 8388607u;
                                v_117 = v_116 != 0u;
                                sc_9 = v_117;
                            } else {
                                sc_9 = v_115;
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
                                    v_118 = v_101 < v_107;
                                    Beats_ret_1 = v_118;
                                    break;
                                }
                                Beats_ret_1 = sc_8;
                                break;
                            }
                            v_119 = v_105 == v_106;
                            if (v_119) {
                                v_120 = v_101 < v_107;
                                Beats_ret_1 = v_120;
                                break;
                            }
                            v_121 = ap.isMax;
                            v_122 = v_121 != 0u;
                            if (v_122) {
                                v_123 = v_105 > v_106;
                                cond_1 = v_123;
                            } else {
                                v_124 = v_105 < v_106;
                                cond_1 = v_124;
                            }
                            Beats_ret_1 = cond_1;
                            break;
                        }
                        sc_7 = Beats_ret_1;
                    }
                    sc_12 = sc_7;
                } else {
                    sc_12 = v_102;
                }
                if (sc_12) {
                    v_125 = ash[v_100];
                    ash[v_7] = v_125;
                    aidx[v_7] = v_101;
                }
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_126 = s >> 1u;
            s = v_126;
        }
        v_127 = v_7 == 0u;
        if (v_127) {
            v_128 = ap.ooff;
            v_129 = v_128 + v_6;
            v_130 = aidx[0];
            v_131 = v_129 * 8u;
            v_132 = v_131 >> 2u;
            AO.data[v_132] = v_130;
            v_133 = v_131 + 4u;
            v_134 = v_133 >> 2u;
            AO.data[v_134] = 0u;
        }
        break;
    }
    return;
}

