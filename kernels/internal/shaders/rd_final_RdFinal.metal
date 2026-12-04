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
    uint v_19;
    uint v_20;
    uint v_21;
    bool v_22;
    bool v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint cond;
    uint word;
    uint l;
    bool v_27;
    uint v_28;
    int v_29;
    int v_30;
    int v_31;
    bool v_32;
    bool sc_2;
    int v_33;
    bool v_34;
    uint word_1;
    uint v_35;
    uint v_36;
    bool v_37;
    float RIdentity_ret;
    bool v_38;
    bool v_39;
    float acc;
    uint c;
    uint v_40;
    bool v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    float v_50;
    float v_51;
    float RCombine_ret;
    bool v_52;
    bool sc_3;
    bool v_53;
    uint v_54;
    uint v_55;
    bool v_56;
    uint v_57;
    bool v_58;
    bool sc_4;
    uint v_59;
    bool v_60;
    uint v_61;
    bool v_62;
    bool sc_5;
    float v_63;
    float cond_1;
    float v_64;
    float v_65;
    uint v_66;
    uint v_67;
    bool v_68;
    float v_69;
    float v_70;
    float RFinal_ret;
    bool v_71;
    float v_72;
    bool v_73;
    float v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    bool v_79;
    uint v_80;
    uint FloatToHalf_ret;
    bool v_81;
    uint v_82;
    bool v_83;
    uint v_84;
    bool v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    bool v_97;
    bool sc_6;
    bool v_98;
    uint v_99;
    bool v_100;
    bool sc_7;
    uint v_101;
    uint q;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    bool v_109;
    bool sc_8;
    bool v_110;
    uint v_111;
    bool v_112;
    bool sc_9;
    uint v_113;
    uint q_1;
    uint v_114;
    uint FloatToBits_ret;
    bool v_115;
    uint v_116;
    uint v_117;
    bool v_118;
    uint v_119;
    bool v_120;
    bool sc_10;
    uint v_121;
    uint v_122;
    uint v_123;
    uint FloatToBF16_ret;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    bool v_132;
    uint cond_2;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint cond_3;
    uint v_140;
    uint v_141;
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
        v_19 = v_18 * v_15;
        v_20 = rp.outputs;
        v_21 = v_16 + v_20;
        v_22 = v_19 >= v_21;
        if (v_22) {
            break;
        }
        v_23 = v_15 > 1u;
        if (v_23) {
            v_24 = v_18 * 4u;
            v_25 = v_24 >> 2u;
            v_26 = FO.data[v_25];
            cond = v_26;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_27 = l < v_15;
            if (!(v_27)) {
                break;
            }
            v_28 = v_19 + l;
            v_29 = int(v_28);
            v_30 = int(v_16);
            v_31 = v_29 - v_30;
            v_32 = v_31 < 0;
            if (v_32) {
                sc_2 = v_32;
            } else {
                v_33 = int(v_20);
                v_34 = v_31 >= v_33;
                sc_2 = v_34;
            }
            if (sc_2) {
                word_1 = word;
                v_35 = l + 1u;
                word = word_1;
                l = v_35;
                continue;
            }
            v_36 = rp.op;
            while (true) {
                v_37 = v_36 == 4u;
                if (v_37) {
                    RIdentity_ret = 1.0f;
                    break;
                }
                v_38 = v_36 == 2u;
                if (v_38) {
                    RIdentity_ret = as_type<float>(4286578688u);
                    break;
                }
                v_39 = v_36 == 3u;
                if (v_39) {
                    RIdentity_ret = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret = 0.0f;
                break;
            }
            acc = RIdentity_ret;
            c = 0u;
            while (true) {
                v_40 = rp.chunks;
                v_41 = c < v_40;
                if (!(v_41)) {
                    break;
                }
                v_42 = rp.scoff;
                v_43 = uint(v_31);
                v_44 = v_43 * v_40;
                v_45 = v_42 + v_44;
                v_46 = v_45 + c;
                v_47 = v_46 * 4u;
                v_48 = v_47 >> 2u;
                v_49 = FP.data[v_48];
                v_50 = as_type<float>(v_49);
                while (true) {
                    if (v_37) {
                        v_51 = acc * v_50;
                        RCombine_ret = v_51;
                        break;
                    }
                    v_52 = v_36 == 2u;
                    if (v_52) {
                        sc_3 = v_52;
                    } else {
                        v_53 = v_36 == 3u;
                        sc_3 = v_53;
                    }
                    if (sc_3) {
                        v_54 = as_type<uint>(acc);
                        v_55 = v_54 & 2139095040u;
                        v_56 = v_55 == 2139095040u;
                        if (v_56) {
                            v_57 = v_54 & 8388607u;
                            v_58 = v_57 != 0u;
                            sc_4 = v_58;
                        } else {
                            sc_4 = v_56;
                        }
                        if (sc_4) {
                            RCombine_ret = acc;
                            break;
                        }
                        v_59 = v_49 & 2139095040u;
                        v_60 = v_59 == 2139095040u;
                        if (v_60) {
                            v_61 = v_49 & 8388607u;
                            v_62 = v_61 != 0u;
                            sc_5 = v_62;
                        } else {
                            sc_5 = v_60;
                        }
                        if (sc_5) {
                            RCombine_ret = v_50;
                            break;
                        }
                        if (v_52) {
                            v_63 = max(acc, v_50);
                            cond_1 = v_63;
                        } else {
                            v_64 = min(acc, v_50);
                            cond_1 = v_64;
                        }
                        RCombine_ret = cond_1;
                        break;
                    }
                    v_65 = acc + v_50;
                    RCombine_ret = v_65;
                    break;
                }
                v_66 = c + 1u;
                acc = RCombine_ret;
                c = v_66;
            }
            v_67 = rp.rlen;
            while (true) {
                v_68 = v_36 == 1u;
                if (v_68) {
                    v_69 = float(v_67);
                    v_70 = acc / v_69;
                    RFinal_ret = v_70;
                    break;
                }
                v_71 = v_36 == 6u;
                if (v_71) {
                    v_72 = sqrt(acc);
                    RFinal_ret = v_72;
                    break;
                }
                v_73 = v_36 == 8u;
                if (v_73) {
                    v_74 = log(acc);
                    RFinal_ret = v_74;
                    break;
                }
                RFinal_ret = acc;
                break;
            }
            while (true) {
                if (v_10) {
                    while (true) {
                        v_75 = as_type<uint>(RFinal_ret);
                        v_76 = v_75 >> 16u;
                        v_77 = v_76 & 32768u;
                        v_78 = v_75 & 2147483647u;
                        v_79 = v_78 > 2139095040u;
                        if (v_79) {
                            v_80 = v_77 | 32256u;
                            FloatToHalf_ret = v_80;
                            break;
                        }
                        v_81 = v_78 >= 1199566848u;
                        if (v_81) {
                            v_82 = v_77 | 31744u;
                            FloatToHalf_ret = v_82;
                            break;
                        }
                        v_83 = v_78 < 855638017u;
                        if (v_83) {
                            FloatToHalf_ret = v_77;
                            break;
                        }
                        v_84 = v_78 >> 23u;
                        v_85 = v_84 < 113u;
                        if (v_85) {
                            v_86 = v_78 & 8388607u;
                            v_87 = v_86 | 8388608u;
                            v_88 = 126u - v_84;
                            v_89 = v_88 & 31u;
                            v_90 = v_87 >> ((v_89 & 31u));
                            v_91 = 1u << ((v_89 & 31u));
                            v_92 = v_91 - 1u;
                            v_93 = v_87 & v_92;
                            v_94 = v_88 - 1u;
                            v_95 = v_94 & 31u;
                            v_96 = 1u << ((v_95 & 31u));
                            v_97 = v_93 > v_96;
                            if (v_97) {
                                sc_6 = v_97;
                            } else {
                                v_98 = v_93 == v_96;
                                if (v_98) {
                                    v_99 = v_90 & 1u;
                                    v_100 = v_99 != 0u;
                                    sc_7 = v_100;
                                } else {
                                    sc_7 = v_98;
                                }
                                sc_6 = sc_7;
                            }
                            if (sc_6) {
                                v_101 = v_90 + 1u;
                                q = v_101;
                            } else {
                                q = v_90;
                            }
                            v_102 = v_77 | q;
                            FloatToHalf_ret = v_102;
                            break;
                        }
                        v_103 = v_78 & 8388607u;
                        v_104 = v_84 - 112u;
                        v_105 = v_104 << 10u;
                        v_106 = v_103 >> 13u;
                        v_107 = v_105 | v_106;
                        v_108 = v_103 & 8191u;
                        v_109 = v_108 > 4096u;
                        if (v_109) {
                            sc_8 = v_109;
                        } else {
                            v_110 = v_108 == 4096u;
                            if (v_110) {
                                v_111 = v_107 & 1u;
                                v_112 = v_111 != 0u;
                                sc_9 = v_112;
                            } else {
                                sc_9 = v_110;
                            }
                            sc_8 = sc_9;
                        }
                        if (sc_8) {
                            v_113 = v_107 + 1u;
                            q_1 = v_113;
                        } else {
                            q_1 = v_107;
                        }
                        v_114 = v_77 | q_1;
                        FloatToHalf_ret = v_114;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_115 = v_9 == 2u;
                if (v_115) {
                    while (true) {
                        v_116 = as_type<uint>(RFinal_ret);
                        v_117 = v_116 & 2139095040u;
                        v_118 = v_117 == 2139095040u;
                        if (v_118) {
                            v_119 = v_116 & 8388607u;
                            v_120 = v_119 != 0u;
                            sc_10 = v_120;
                        } else {
                            sc_10 = v_118;
                        }
                        if (sc_10) {
                            v_121 = v_116 >> 16u;
                            v_122 = v_121 | 64u;
                            v_123 = v_122 & 65535u;
                            FloatToBF16_ret = v_123;
                            break;
                        }
                        v_124 = v_116 + 32767u;
                        v_125 = v_116 >> 16u;
                        v_126 = v_125 & 1u;
                        v_127 = v_124 + v_126;
                        v_128 = v_127 >> 16u;
                        FloatToBF16_ret = v_128;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_129 = as_type<uint>(RFinal_ret);
                FloatToBits_ret = v_129;
                break;
            }
            if (v_23) {
                v_130 = TSize_ret * 8u;
                v_131 = l * v_130;
                v_132 = TSize_ret == 2u;
                if (v_132) {
                    cond_2 = 65535u;
                } else {
                    cond_2 = 255u;
                }
                v_133 = v_131 & 31u;
                v_134 = cond_2 << ((v_133 & 31u));
                v_135 = ~v_134;
                v_136 = word & v_135;
                v_137 = FloatToBits_ret << ((v_133 & 31u));
                v_138 = v_137 & v_134;
                v_139 = v_136 | v_138;
                cond_3 = v_139;
            } else {
                cond_3 = FloatToBits_ret;
            }
            word_1 = cond_3;
            v_35 = l + 1u;
            word = word_1;
            l = v_35;
        }
        v_140 = v_18 * 4u;
        v_141 = v_140 >> 2u;
        FO.data[v_141] = word;
        break;
    }
    return;
}

