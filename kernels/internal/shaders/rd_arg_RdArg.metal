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
    uint v_9;
    uint v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    float best;
    uint bi;
    uint k;
    bool v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    bool v_21;
    bool sc;
    bool v_22;
    uint TSize_ret;
    bool v_23;
    bool sc_1;
    bool v_24;
    bool v_25;
    bool v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint LoadBits_ret;
    bool v_30;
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
    bool v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    float v_58;
    float HalfToFloat_ret;
    bool v_59;
    bool v_60;
    float v_61;
    float v_62;
    float v_63;
    uint v_64;
    uint v_65;
    float v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    float v_72;
    float BitsToFloat_ret;
    bool v_73;
    uint v_74;
    float v_75;
    float v_76;
    bool v_77;
    bool sc_2;
    uint v_78;
    uint v_79;
    bool v_80;
    uint v_81;
    bool v_82;
    bool sc_3;
    uint v_83;
    uint v_84;
    bool v_85;
    uint v_86;
    bool v_87;
    bool sc_4;
    bool sc_5;
    bool sc_6;
    bool v_88;
    bool Beats_ret;
    bool v_89;
    bool v_90;
    uint v_91;
    bool v_92;
    bool v_93;
    bool cond;
    bool v_94;
    float best_1;
    uint bi_1;
    uint v_95;
    uint s;
    bool v_96;
    bool v_97;
    uint v_98;
    uint v_99;
    bool v_100;
    uint v_101;
    bool v_102;
    bool sc_7;
    float v_103;
    float v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    bool v_108;
    uint v_109;
    bool v_110;
    bool sc_8;
    uint v_111;
    uint v_112;
    bool v_113;
    uint v_114;
    bool v_115;
    bool sc_9;
    bool sc_10;
    bool sc_11;
    bool v_116;
    bool Beats_ret_1;
    bool v_117;
    bool v_118;
    uint v_119;
    bool v_120;
    bool v_121;
    bool cond_1;
    bool v_122;
    bool sc_12;
    float v_123;
    uint v_124;
    bool v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    v = RdArg_gid;
    v_1 = RdArg_tid;
    v_2 = v.y;
    v_3 = ap.gridX;
    v_4 = v_2 * v_3;
    v_5 = v.x;
    v_6 = v_4 + v_5;
    v_7 = v_1.x;
    v_8 = ap.xoff;
    v_9 = ap.inner;
    v_10 = v_6 / v_9;
    v_11 = ap.axisLen;
    v_12 = v_10 * v_11;
    v_13 = v_12 * v_9;
    v_14 = v_8 + v_13;
    v_15 = v_6 % v_9;
    v_16 = v_14 + v_15;
    best = 0.0f;
    bi = 4294967295u;
    k = v_7;
    while (true) {
        v_17 = k < v_11;
        if (!(v_17)) {
            break;
        }
        v_18 = ap.ty;
        v_19 = k * v_9;
        v_20 = v_16 + v_19;
        while (true) {
            v_21 = v_18 == 1u;
            if (v_21) {
                sc = v_21;
            } else {
                v_22 = v_18 == 2u;
                sc = v_22;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_23 = v_18 == 6u;
            if (v_23) {
                sc_1 = v_23;
            } else {
                v_24 = v_18 == 7u;
                sc_1 = v_24;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_25 = v_18 == 5u;
            if (v_25) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        while (true) {
            v_26 = TSize_ret == 4u;
            if (v_26) {
                v_27 = v_20 * 4u;
                v_28 = v_27 >> 2u;
                v_29 = AX.data[v_28];
                LoadBits_ret = v_29;
                break;
            }
            v_30 = TSize_ret == 2u;
            if (v_30) {
                v_31 = v_20 >> 1u;
                v_32 = v_31 * 4u;
                v_33 = v_32 >> 2u;
                v_34 = AX.data[v_33];
                v_35 = v_20 & 1u;
                v_36 = v_35 * 16u;
                v_37 = v_36 & 31u;
                v_38 = v_34 >> ((v_37 & 31u));
                v_39 = v_38 & 65535u;
                LoadBits_ret = v_39;
                break;
            }
            v_40 = v_20 >> 2u;
            v_41 = v_40 * 4u;
            v_42 = v_41 >> 2u;
            v_43 = AX.data[v_42];
            v_44 = v_20 & 3u;
            v_45 = v_44 * 8u;
            v_46 = v_45 & 31u;
            v_47 = v_43 >> ((v_46 & 31u));
            v_48 = v_47 & 255u;
            LoadBits_ret = v_48;
            break;
        }
        while (true) {
            if (v_21) {
                while (true) {
                    v_49 = LoadBits_ret & 32768u;
                    v_50 = v_49 << 16u;
                    v_51 = LoadBits_ret >> 10u;
                    v_52 = v_51 & 31u;
                    v_53 = LoadBits_ret & 1023u;
                    v_54 = v_52 == 31u;
                    if (v_54) {
                        v_55 = v_50 | 2139095040u;
                        v_56 = v_53 << 13u;
                        v_57 = v_55 | v_56;
                        v_58 = as_type<float>(v_57);
                        HalfToFloat_ret = v_58;
                        break;
                    }
                    v_59 = v_52 == 0u;
                    if (v_59) {
                        v_60 = v_53 == 0u;
                        if (v_60) {
                            v_61 = as_type<float>(v_50);
                            HalfToFloat_ret = v_61;
                            break;
                        }
                        v_62 = float(v_53);
                        v_63 = v_62 * (5.9604645e-08f);
                        v_64 = as_type<uint>(v_63);
                        v_65 = v_64 | v_50;
                        v_66 = as_type<float>(v_65);
                        HalfToFloat_ret = v_66;
                        break;
                    }
                    v_67 = v_52 + 112u;
                    v_68 = v_67 << 23u;
                    v_69 = v_50 | v_68;
                    v_70 = v_53 << 13u;
                    v_71 = v_69 | v_70;
                    v_72 = as_type<float>(v_71);
                    HalfToFloat_ret = v_72;
                    break;
                }
                BitsToFloat_ret = HalfToFloat_ret;
                break;
            }
            v_73 = v_18 == 2u;
            if (v_73) {
                v_74 = LoadBits_ret << 16u;
                v_75 = as_type<float>(v_74);
                BitsToFloat_ret = v_75;
                break;
            }
            v_76 = as_type<float>(LoadBits_ret);
            BitsToFloat_ret = v_76;
            break;
        }
        v_77 = bi == 4294967295u;
        if (v_77) {
            sc_2 = v_77;
        } else {
            while (true) {
                v_78 = as_type<uint>(BitsToFloat_ret);
                v_79 = v_78 & 2139095040u;
                v_80 = v_79 == 2139095040u;
                if (v_80) {
                    v_81 = v_78 & 8388607u;
                    v_82 = v_81 != 0u;
                    sc_3 = v_82;
                } else {
                    sc_3 = v_80;
                }
                v_83 = as_type<uint>(best);
                v_84 = v_83 & 2139095040u;
                v_85 = v_84 == 2139095040u;
                if (v_85) {
                    v_86 = v_83 & 8388607u;
                    v_87 = v_86 != 0u;
                    sc_4 = v_87;
                } else {
                    sc_4 = v_85;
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
                        v_88 = k < bi;
                        Beats_ret = v_88;
                        break;
                    }
                    Beats_ret = sc_3;
                    break;
                }
                v_89 = BitsToFloat_ret == best;
                if (v_89) {
                    v_90 = k < bi;
                    Beats_ret = v_90;
                    break;
                }
                v_91 = ap.isMax;
                v_92 = v_91 != 0u;
                if (v_92) {
                    v_93 = BitsToFloat_ret > best;
                    cond = v_93;
                } else {
                    v_94 = BitsToFloat_ret < best;
                    cond = v_94;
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
        v_95 = k + 256u;
        best = best_1;
        bi = bi_1;
        k = v_95;
    }
    ash[v_7] = best;
    aidx[v_7] = bi;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    s = 128u;
    while (true) {
        v_96 = s > 0u;
        if (!(v_96)) {
            break;
        }
        v_97 = v_7 < s;
        if (v_97) {
            v_98 = v_7 + s;
            v_99 = aidx[v_98];
            v_100 = v_99 != 4294967295u;
            if (v_100) {
                v_101 = aidx[v_7];
                v_102 = v_101 == 4294967295u;
                if (v_102) {
                    sc_7 = v_102;
                } else {
                    v_103 = ash[v_98];
                    v_104 = ash[v_7];
                    v_105 = aidx[v_7];
                    while (true) {
                        v_106 = as_type<uint>(v_103);
                        v_107 = v_106 & 2139095040u;
                        v_108 = v_107 == 2139095040u;
                        if (v_108) {
                            v_109 = v_106 & 8388607u;
                            v_110 = v_109 != 0u;
                            sc_8 = v_110;
                        } else {
                            sc_8 = v_108;
                        }
                        v_111 = as_type<uint>(v_104);
                        v_112 = v_111 & 2139095040u;
                        v_113 = v_112 == 2139095040u;
                        if (v_113) {
                            v_114 = v_111 & 8388607u;
                            v_115 = v_114 != 0u;
                            sc_9 = v_115;
                        } else {
                            sc_9 = v_113;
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
                                v_116 = v_99 < v_105;
                                Beats_ret_1 = v_116;
                                break;
                            }
                            Beats_ret_1 = sc_8;
                            break;
                        }
                        v_117 = v_103 == v_104;
                        if (v_117) {
                            v_118 = v_99 < v_105;
                            Beats_ret_1 = v_118;
                            break;
                        }
                        v_119 = ap.isMax;
                        v_120 = v_119 != 0u;
                        if (v_120) {
                            v_121 = v_103 > v_104;
                            cond_1 = v_121;
                        } else {
                            v_122 = v_103 < v_104;
                            cond_1 = v_122;
                        }
                        Beats_ret_1 = cond_1;
                        break;
                    }
                    sc_7 = Beats_ret_1;
                }
                sc_12 = sc_7;
            } else {
                sc_12 = v_100;
            }
            if (sc_12) {
                v_123 = ash[v_98];
                ash[v_7] = v_123;
                aidx[v_7] = v_99;
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_124 = s >> 1u;
        s = v_124;
    }
    v_125 = v_7 == 0u;
    if (v_125) {
        v_126 = ap.ooff;
        v_127 = v_126 + v_6;
        v_128 = aidx[0];
        v_129 = v_127 * 8u;
        v_130 = v_129 >> 2u;
        AO.data[v_130] = v_128;
        v_131 = v_129 + 4u;
        v_132 = v_131 >> 2u;
        AO.data[v_132] = 0u;
    }
    return;
}

