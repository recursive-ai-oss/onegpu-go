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
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 RdFinal_gid = uint3(RdFinal_gid_in);
    thread uint3 RdFinal_tid = uint3(RdFinal_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    bool v_9;
    uint v_10;
    bool v_11;
    bool sc;
    bool v_12;
    uint TSize_ret;
    bool v_13;
    bool sc_1;
    bool v_14;
    bool v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint cond;
    uint word;
    uint l;
    bool v_28;
    uint v_29;
    int v_30;
    int v_31;
    int v_32;
    bool v_33;
    bool sc_2;
    int v_34;
    bool v_35;
    uint word_1;
    uint v_36;
    uint v_37;
    bool v_38;
    float RIdentity_ret;
    bool v_39;
    bool v_40;
    float acc;
    uint c;
    uint v_41;
    bool v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    float v_51;
    float v_52;
    float RCombine_ret;
    bool v_53;
    bool sc_3;
    bool v_54;
    uint v_55;
    uint v_56;
    bool v_57;
    uint v_58;
    bool v_59;
    bool sc_4;
    uint v_60;
    bool v_61;
    uint v_62;
    bool v_63;
    bool sc_5;
    float v_64;
    float cond_1;
    float v_65;
    float v_66;
    uint v_67;
    uint v_68;
    bool v_69;
    float v_70;
    float v_71;
    float RFinal_ret;
    bool v_72;
    float v_73;
    bool v_74;
    float v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    bool v_80;
    uint v_81;
    uint FloatToHalf_ret;
    bool v_82;
    uint v_83;
    bool v_84;
    uint v_85;
    bool v_86;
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
    uint v_97;
    bool v_98;
    bool sc_6;
    bool v_99;
    uint v_100;
    bool v_101;
    bool sc_7;
    uint v_102;
    uint q;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    bool v_110;
    bool sc_8;
    bool v_111;
    uint v_112;
    bool v_113;
    bool sc_9;
    uint v_114;
    uint q_1;
    uint v_115;
    uint FloatToBits_ret;
    bool v_116;
    uint v_117;
    uint v_118;
    bool v_119;
    uint v_120;
    bool v_121;
    bool sc_10;
    uint v_122;
    uint v_123;
    uint v_124;
    uint FloatToBF16_ret;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    bool v_133;
    uint cond_2;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint cond_3;
    uint v_141;
    uint v_142;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = RdFinal_gid;
    v_2 = RdFinal_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = rp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_2.x;
        v_9 = v_8 != 0u;
        if (v_9) {
            break;
        }
        v_10 = rp.ty;
        while (true) {
            v_11 = v_10 == 1u;
            if (v_11) {
                sc = v_11;
            } else {
                v_12 = v_10 == 2u;
                sc = v_12;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_13 = v_10 == 6u;
            if (v_13) {
                sc_1 = v_13;
            } else {
                v_14 = v_10 == 7u;
                sc_1 = v_14;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_15 = v_10 == 5u;
            if (v_15) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_16 = 4u / TSize_ret;
        v_17 = rp.ooff;
        v_18 = v_17 / v_16;
        v_19 = v_7 + v_18;
        v_20 = v_19 * v_16;
        v_21 = rp.outputs;
        v_22 = v_17 + v_21;
        v_23 = v_20 >= v_22;
        if (v_23) {
            break;
        }
        v_24 = v_16 > 1u;
        if (v_24) {
            v_25 = v_19 * 4u;
            v_26 = v_25 >> 2u;
            v_27 = FO.data[v_26];
            cond = v_27;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_28 = l < v_16;
            if (!(v_28)) {
                break;
            }
            v_29 = v_20 + l;
            v_30 = int(v_29);
            v_31 = int(v_17);
            v_32 = v_30 - v_31;
            v_33 = v_32 < 0;
            if (v_33) {
                sc_2 = v_33;
            } else {
                v_34 = int(v_21);
                v_35 = v_32 >= v_34;
                sc_2 = v_35;
            }
            if (sc_2) {
                word_1 = word;
                v_36 = l + 1u;
                word = word_1;
                l = v_36;
                continue;
            }
            v_37 = rp.op;
            while (true) {
                v_38 = v_37 == 4u;
                if (v_38) {
                    RIdentity_ret = 1.0f;
                    break;
                }
                v_39 = v_37 == 2u;
                if (v_39) {
                    RIdentity_ret = as_type<float>(4286578688u);
                    break;
                }
                v_40 = v_37 == 3u;
                if (v_40) {
                    RIdentity_ret = as_type<float>(2139095040u);
                    break;
                }
                RIdentity_ret = 0.0f;
                break;
            }
            acc = RIdentity_ret;
            c = 0u;
            while (true) {
                v_41 = rp.chunks;
                v_42 = c < v_41;
                if (!(v_42)) {
                    break;
                }
                v_43 = rp.scoff;
                v_44 = uint(v_32);
                v_45 = v_44 * v_41;
                v_46 = v_43 + v_45;
                v_47 = v_46 + c;
                v_48 = v_47 * 4u;
                v_49 = v_48 >> 2u;
                v_50 = FP.data[v_49];
                v_51 = as_type<float>(v_50);
                while (true) {
                    if (v_38) {
                        v_52 = acc * v_51;
                        RCombine_ret = v_52;
                        break;
                    }
                    v_53 = v_37 == 2u;
                    if (v_53) {
                        sc_3 = v_53;
                    } else {
                        v_54 = v_37 == 3u;
                        sc_3 = v_54;
                    }
                    if (sc_3) {
                        v_55 = as_type<uint>(acc);
                        v_56 = v_55 & 2139095040u;
                        v_57 = v_56 == 2139095040u;
                        if (v_57) {
                            v_58 = v_55 & 8388607u;
                            v_59 = v_58 != 0u;
                            sc_4 = v_59;
                        } else {
                            sc_4 = v_57;
                        }
                        if (sc_4) {
                            RCombine_ret = acc;
                            break;
                        }
                        v_60 = v_50 & 2139095040u;
                        v_61 = v_60 == 2139095040u;
                        if (v_61) {
                            v_62 = v_50 & 8388607u;
                            v_63 = v_62 != 0u;
                            sc_5 = v_63;
                        } else {
                            sc_5 = v_61;
                        }
                        if (sc_5) {
                            RCombine_ret = v_51;
                            break;
                        }
                        if (v_53) {
                            v_64 = max(acc, v_51);
                            cond_1 = v_64;
                        } else {
                            v_65 = min(acc, v_51);
                            cond_1 = v_65;
                        }
                        RCombine_ret = cond_1;
                        break;
                    }
                    v_66 = acc + v_51;
                    RCombine_ret = v_66;
                    break;
                }
                v_67 = c + 1u;
                acc = RCombine_ret;
                c = v_67;
            }
            v_68 = rp.rlen;
            while (true) {
                v_69 = v_37 == 1u;
                if (v_69) {
                    v_70 = float(v_68);
                    v_71 = acc / v_70;
                    RFinal_ret = v_71;
                    break;
                }
                v_72 = v_37 == 6u;
                if (v_72) {
                    v_73 = sqrt(acc);
                    RFinal_ret = v_73;
                    break;
                }
                v_74 = v_37 == 8u;
                if (v_74) {
                    v_75 = log(acc);
                    RFinal_ret = v_75;
                    break;
                }
                RFinal_ret = acc;
                break;
            }
            while (true) {
                if (v_11) {
                    while (true) {
                        v_76 = as_type<uint>(RFinal_ret);
                        v_77 = v_76 >> 16u;
                        v_78 = v_77 & 32768u;
                        v_79 = v_76 & 2147483647u;
                        v_80 = v_79 > 2139095040u;
                        if (v_80) {
                            v_81 = v_78 | 32256u;
                            FloatToHalf_ret = v_81;
                            break;
                        }
                        v_82 = v_79 >= 1199566848u;
                        if (v_82) {
                            v_83 = v_78 | 31744u;
                            FloatToHalf_ret = v_83;
                            break;
                        }
                        v_84 = v_79 < 855638017u;
                        if (v_84) {
                            FloatToHalf_ret = v_78;
                            break;
                        }
                        v_85 = v_79 >> 23u;
                        v_86 = v_85 < 113u;
                        if (v_86) {
                            v_87 = v_79 & 8388607u;
                            v_88 = v_87 | 8388608u;
                            v_89 = 126u - v_85;
                            v_90 = v_89 & 31u;
                            v_91 = v_88 >> ((v_90 & 31u));
                            v_92 = 1u << ((v_90 & 31u));
                            v_93 = v_92 - 1u;
                            v_94 = v_88 & v_93;
                            v_95 = v_89 - 1u;
                            v_96 = v_95 & 31u;
                            v_97 = 1u << ((v_96 & 31u));
                            v_98 = v_94 > v_97;
                            if (v_98) {
                                sc_6 = v_98;
                            } else {
                                v_99 = v_94 == v_97;
                                if (v_99) {
                                    v_100 = v_91 & 1u;
                                    v_101 = v_100 != 0u;
                                    sc_7 = v_101;
                                } else {
                                    sc_7 = v_99;
                                }
                                sc_6 = sc_7;
                            }
                            if (sc_6) {
                                v_102 = v_91 + 1u;
                                q = v_102;
                            } else {
                                q = v_91;
                            }
                            v_103 = v_78 | q;
                            FloatToHalf_ret = v_103;
                            break;
                        }
                        v_104 = v_79 & 8388607u;
                        v_105 = v_85 - 112u;
                        v_106 = v_105 << 10u;
                        v_107 = v_104 >> 13u;
                        v_108 = v_106 | v_107;
                        v_109 = v_104 & 8191u;
                        v_110 = v_109 > 4096u;
                        if (v_110) {
                            sc_8 = v_110;
                        } else {
                            v_111 = v_109 == 4096u;
                            if (v_111) {
                                v_112 = v_108 & 1u;
                                v_113 = v_112 != 0u;
                                sc_9 = v_113;
                            } else {
                                sc_9 = v_111;
                            }
                            sc_8 = sc_9;
                        }
                        if (sc_8) {
                            v_114 = v_108 + 1u;
                            q_1 = v_114;
                        } else {
                            q_1 = v_108;
                        }
                        v_115 = v_78 | q_1;
                        FloatToHalf_ret = v_115;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_116 = v_10 == 2u;
                if (v_116) {
                    while (true) {
                        v_117 = as_type<uint>(RFinal_ret);
                        v_118 = v_117 & 2139095040u;
                        v_119 = v_118 == 2139095040u;
                        if (v_119) {
                            v_120 = v_117 & 8388607u;
                            v_121 = v_120 != 0u;
                            sc_10 = v_121;
                        } else {
                            sc_10 = v_119;
                        }
                        if (sc_10) {
                            v_122 = v_117 >> 16u;
                            v_123 = v_122 | 64u;
                            v_124 = v_123 & 65535u;
                            FloatToBF16_ret = v_124;
                            break;
                        }
                        v_125 = v_117 + 32767u;
                        v_126 = v_117 >> 16u;
                        v_127 = v_126 & 1u;
                        v_128 = v_125 + v_127;
                        v_129 = v_128 >> 16u;
                        FloatToBF16_ret = v_129;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_130 = as_type<uint>(RFinal_ret);
                FloatToBits_ret = v_130;
                break;
            }
            if (v_24) {
                v_131 = TSize_ret * 8u;
                v_132 = l * v_131;
                v_133 = TSize_ret == 2u;
                if (v_133) {
                    cond_2 = 65535u;
                } else {
                    cond_2 = 255u;
                }
                v_134 = v_132 & 31u;
                v_135 = cond_2 << ((v_134 & 31u));
                v_136 = ~v_135;
                v_137 = word & v_136;
                v_138 = FloatToBits_ret << ((v_134 & 31u));
                v_139 = v_138 & v_135;
                v_140 = v_137 | v_139;
                cond_3 = v_140;
            } else {
                cond_3 = FloatToBits_ret;
            }
            word_1 = cond_3;
            v_36 = l + 1u;
            word = word_1;
            l = v_36;
        }
        v_141 = v_19 * 4u;
        v_142 = v_141 >> 2u;
        FO.data[v_142] = word;
        break;
    }
    return;
}

