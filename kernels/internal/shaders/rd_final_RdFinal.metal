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

kernel void RdFinal(
    constant ReduceParams_mem& rp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& FP [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& FO [[buffer(2)]],
    uint3 RdFinal_gid_in [[threadgroup_position_in_grid]],
    uint3 RdFinal_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 RdFinal_gid = uint3(RdFinal_gid_in);
    thread uint3 RdFinal_tid = uint3(RdFinal_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    bool v_8;
    uint v_9;
    bool v_10;
    bool sc;
    bool v_11;
    uint TSize_ret;
    bool v_12;
    bool sc_1;
    bool v_13;
    bool v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    bool v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint cond;
    uint word;
    uint l;
    bool v_23;
    uint v_24;
    uint v_25;
    int v_26;
    int v_27;
    int v_28;
    bool v_29;
    bool sc_2;
    uint v_30;
    int v_31;
    bool v_32;
    uint word_1;
    uint v_33;
    uint v_34;
    bool v_35;
    float RIdentity_ret;
    bool v_36;
    bool v_37;
    float acc;
    uint c;
    uint v_38;
    bool v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    float v_48;
    float v_49;
    float RCombine_ret;
    bool v_50;
    bool sc_3;
    bool v_51;
    uint v_52;
    uint v_53;
    bool v_54;
    uint v_55;
    bool v_56;
    bool sc_4;
    uint v_57;
    bool v_58;
    uint v_59;
    bool v_60;
    bool sc_5;
    float v_61;
    float cond_1;
    float v_62;
    float v_63;
    uint v_64;
    uint v_65;
    bool v_66;
    float v_67;
    float v_68;
    float RFinal_ret;
    bool v_69;
    float v_70;
    bool v_71;
    float v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    bool v_77;
    uint v_78;
    uint FloatToHalf_ret;
    bool v_79;
    uint v_80;
    bool v_81;
    uint v_82;
    bool v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    bool v_95;
    bool sc_6;
    bool v_96;
    uint v_97;
    bool v_98;
    bool sc_7;
    uint v_99;
    uint q;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    bool v_107;
    bool sc_8;
    bool v_108;
    uint v_109;
    bool v_110;
    bool sc_9;
    uint v_111;
    uint q_1;
    uint v_112;
    uint FloatToBits_ret;
    bool v_113;
    uint v_114;
    uint v_115;
    bool v_116;
    uint v_117;
    bool v_118;
    bool sc_10;
    uint v_119;
    uint v_120;
    uint v_121;
    uint FloatToBF16_ret;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    bool v_130;
    uint cond_2;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint cond_3;
    uint v_138;
    uint v_139;
    v = RdFinal_gid;
    v_1 = RdFinal_tid;
    while (true) {
        v_2 = v.y;
        v_3 = rp.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = v_7 != 0u;
        if (v_8) {
            break;
        }
        v_9 = rp.ty;
        while (true) {
            v_10 = v_9 == 1u;
            if (v_10) {
                sc = v_10;
            } else {
                v_11 = v_9 == 2u;
                sc = v_11;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_12 = v_9 == 6u;
            if (v_12) {
                sc_1 = v_12;
            } else {
                v_13 = v_9 == 7u;
                sc_1 = v_13;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_14 = v_9 == 5u;
            if (v_14) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_15 = 4u / TSize_ret;
        v_16 = rp.ooff;
        v_17 = v_16 / v_15;
        v_18 = v_6 + v_17;
        v_19 = v_15 > 1u;
        if (v_19) {
            v_20 = v_18 * 4u;
            v_21 = v_20 >> 2u;
            v_22 = FO.data[v_21];
            cond = v_22;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_23 = l < v_15;
            if (!(v_23)) {
                break;
            }
            v_24 = v_18 * v_15;
            v_25 = v_24 + l;
            v_26 = int(v_25);
            v_27 = int(v_16);
            v_28 = v_26 - v_27;
            v_29 = v_28 < 0;
            if (v_29) {
                sc_2 = v_29;
            } else {
                v_30 = rp.outputs;
                v_31 = int(v_30);
                v_32 = v_28 >= v_31;
                sc_2 = v_32;
            }
            if (sc_2) {
                word_1 = word;
                v_33 = l + 1u;
                word = word_1;
                l = v_33;
                continue;
            }
            v_34 = rp.op;
            while (true) {
                v_35 = v_34 == 4u;
                if (v_35) {
                    RIdentity_ret = 1.0f;
                    break;
                }
                v_36 = v_34 == 2u;
                if (v_36) {
                    RIdentity_ret = as_type<float>(4286578688u);
                    break;
                }
                v_37 = v_34 == 3u;
                if (v_37) {
                    RIdentity_ret = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret = 0.0f;
                break;
            }
            acc = RIdentity_ret;
            c = 0u;
            while (true) {
                v_38 = rp.chunks;
                v_39 = c < v_38;
                if (!(v_39)) {
                    break;
                }
                v_40 = rp.scoff;
                v_41 = uint(v_28);
                v_42 = v_41 * v_38;
                v_43 = v_40 + v_42;
                v_44 = v_43 + c;
                v_45 = v_44 * 4u;
                v_46 = v_45 >> 2u;
                v_47 = FP.data[v_46];
                v_48 = as_type<float>(v_47);
                while (true) {
                    if (v_35) {
                        v_49 = acc * v_48;
                        RCombine_ret = v_49;
                        break;
                    }
                    v_50 = v_34 == 2u;
                    if (v_50) {
                        sc_3 = v_50;
                    } else {
                        v_51 = v_34 == 3u;
                        sc_3 = v_51;
                    }
                    if (sc_3) {
                        v_52 = as_type<uint>(acc);
                        v_53 = v_52 & 2139095040u;
                        v_54 = v_53 == 2139095040u;
                        if (v_54) {
                            v_55 = v_52 & 8388607u;
                            v_56 = v_55 != 0u;
                            sc_4 = v_56;
                        } else {
                            sc_4 = v_54;
                        }
                        if (sc_4) {
                            RCombine_ret = acc;
                            break;
                        }
                        v_57 = v_47 & 2139095040u;
                        v_58 = v_57 == 2139095040u;
                        if (v_58) {
                            v_59 = v_47 & 8388607u;
                            v_60 = v_59 != 0u;
                            sc_5 = v_60;
                        } else {
                            sc_5 = v_58;
                        }
                        if (sc_5) {
                            RCombine_ret = v_48;
                            break;
                        }
                        if (v_50) {
                            v_61 = max(acc, v_48);
                            cond_1 = v_61;
                        } else {
                            v_62 = min(acc, v_48);
                            cond_1 = v_62;
                        }
                        RCombine_ret = cond_1;
                        break;
                    }
                    v_63 = acc + v_48;
                    RCombine_ret = v_63;
                    break;
                }
                v_64 = c + 1u;
                acc = RCombine_ret;
                c = v_64;
            }
            v_65 = rp.rlen;
            while (true) {
                v_66 = v_34 == 1u;
                if (v_66) {
                    v_67 = float(v_65);
                    v_68 = acc / v_67;
                    RFinal_ret = v_68;
                    break;
                }
                v_69 = v_34 == 6u;
                if (v_69) {
                    v_70 = sqrt(acc);
                    RFinal_ret = v_70;
                    break;
                }
                v_71 = v_34 == 8u;
                if (v_71) {
                    v_72 = log(acc);
                    RFinal_ret = v_72;
                    break;
                }
                RFinal_ret = acc;
                break;
            }
            while (true) {
                if (v_10) {
                    while (true) {
                        v_73 = as_type<uint>(RFinal_ret);
                        v_74 = v_73 >> 16u;
                        v_75 = v_74 & 32768u;
                        v_76 = v_73 & 2147483647u;
                        v_77 = v_76 > 2139095040u;
                        if (v_77) {
                            v_78 = v_75 | 32256u;
                            FloatToHalf_ret = v_78;
                            break;
                        }
                        v_79 = v_76 >= 1199566848u;
                        if (v_79) {
                            v_80 = v_75 | 31744u;
                            FloatToHalf_ret = v_80;
                            break;
                        }
                        v_81 = v_76 < 855638017u;
                        if (v_81) {
                            FloatToHalf_ret = v_75;
                            break;
                        }
                        v_82 = v_76 >> 23u;
                        v_83 = v_82 < 113u;
                        if (v_83) {
                            v_84 = v_76 & 8388607u;
                            v_85 = v_84 | 8388608u;
                            v_86 = 126u - v_82;
                            v_87 = v_86 & 31u;
                            v_88 = v_85 >> ((v_87 & 31u));
                            v_89 = 1u << ((v_87 & 31u));
                            v_90 = v_89 - 1u;
                            v_91 = v_85 & v_90;
                            v_92 = v_86 - 1u;
                            v_93 = v_92 & 31u;
                            v_94 = 1u << ((v_93 & 31u));
                            v_95 = v_91 > v_94;
                            if (v_95) {
                                sc_6 = v_95;
                            } else {
                                v_96 = v_91 == v_94;
                                if (v_96) {
                                    v_97 = v_88 & 1u;
                                    v_98 = v_97 != 0u;
                                    sc_7 = v_98;
                                } else {
                                    sc_7 = v_96;
                                }
                                sc_6 = sc_7;
                            }
                            if (sc_6) {
                                v_99 = v_88 + 1u;
                                q = v_99;
                            } else {
                                q = v_88;
                            }
                            v_100 = v_75 | q;
                            FloatToHalf_ret = v_100;
                            break;
                        }
                        v_101 = v_76 & 8388607u;
                        v_102 = v_82 - 112u;
                        v_103 = v_102 << 10u;
                        v_104 = v_101 >> 13u;
                        v_105 = v_103 | v_104;
                        v_106 = v_101 & 8191u;
                        v_107 = v_106 > 4096u;
                        if (v_107) {
                            sc_8 = v_107;
                        } else {
                            v_108 = v_106 == 4096u;
                            if (v_108) {
                                v_109 = v_105 & 1u;
                                v_110 = v_109 != 0u;
                                sc_9 = v_110;
                            } else {
                                sc_9 = v_108;
                            }
                            sc_8 = sc_9;
                        }
                        if (sc_8) {
                            v_111 = v_105 + 1u;
                            q_1 = v_111;
                        } else {
                            q_1 = v_105;
                        }
                        v_112 = v_75 | q_1;
                        FloatToHalf_ret = v_112;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_113 = v_9 == 2u;
                if (v_113) {
                    while (true) {
                        v_114 = as_type<uint>(RFinal_ret);
                        v_115 = v_114 & 2139095040u;
                        v_116 = v_115 == 2139095040u;
                        if (v_116) {
                            v_117 = v_114 & 8388607u;
                            v_118 = v_117 != 0u;
                            sc_10 = v_118;
                        } else {
                            sc_10 = v_116;
                        }
                        if (sc_10) {
                            v_119 = v_114 >> 16u;
                            v_120 = v_119 | 64u;
                            v_121 = v_120 & 65535u;
                            FloatToBF16_ret = v_121;
                            break;
                        }
                        v_122 = v_114 + 32767u;
                        v_123 = v_114 >> 16u;
                        v_124 = v_123 & 1u;
                        v_125 = v_122 + v_124;
                        v_126 = v_125 >> 16u;
                        FloatToBF16_ret = v_126;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_127 = as_type<uint>(RFinal_ret);
                FloatToBits_ret = v_127;
                break;
            }
            if (v_19) {
                v_128 = TSize_ret * 8u;
                v_129 = l * v_128;
                v_130 = TSize_ret == 2u;
                if (v_130) {
                    cond_2 = 65535u;
                } else {
                    cond_2 = 255u;
                }
                v_131 = v_129 & 31u;
                v_132 = cond_2 << ((v_131 & 31u));
                v_133 = ~v_132;
                v_134 = word & v_133;
                v_135 = FloatToBits_ret << ((v_131 & 31u));
                v_136 = v_135 & v_132;
                v_137 = v_134 | v_136;
                cond_3 = v_137;
            } else {
                cond_3 = FloatToBits_ret;
            }
            word_1 = cond_3;
            v_33 = l + 1u;
            word = word_1;
            l = v_33;
        }
        v_138 = v_18 * 4u;
        v_139 = v_138 >> 2u;
        FO.data[v_139] = word;
        break;
    }
    return;
}

