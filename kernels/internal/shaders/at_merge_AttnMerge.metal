// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct MergeParams_mem {
    uint flags;
    uint batch;
    uint heads;
    uint qlen;
    uint hd;
    uint oo;
    uint obs;
    uint ohs;
    uint ors;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(MergeParams_mem) == 40, "MergeParams_mem size");
static_assert(__builtin_offsetof(MergeParams_mem, flags) == 0, "MergeParams_mem.flags offset");
static_assert(__builtin_offsetof(MergeParams_mem, batch) == 4, "MergeParams_mem.batch offset");
static_assert(__builtin_offsetof(MergeParams_mem, heads) == 8, "MergeParams_mem.heads offset");
static_assert(__builtin_offsetof(MergeParams_mem, qlen) == 12, "MergeParams_mem.qlen offset");
static_assert(__builtin_offsetof(MergeParams_mem, hd) == 16, "MergeParams_mem.hd offset");
static_assert(__builtin_offsetof(MergeParams_mem, oo) == 20, "MergeParams_mem.oo offset");
static_assert(__builtin_offsetof(MergeParams_mem, obs) == 24, "MergeParams_mem.obs offset");
static_assert(__builtin_offsetof(MergeParams_mem, ohs) == 28, "MergeParams_mem.ohs offset");
static_assert(__builtin_offsetof(MergeParams_mem, ors) == 32, "MergeParams_mem.ors offset");
static_assert(__builtin_offsetof(MergeParams_mem, gridX) == 36, "MergeParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void AttnMerge(
    constant MergeParams_mem& mp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(2)]],
    uint3 AttnMerge_gid_in [[threadgroup_position_in_grid]],
    uint3 AttnMerge_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 AttnMerge_gid = uint3(AttnMerge_gid_in);
    thread uint3 AttnMerge_tid = uint3(AttnMerge_tid_in);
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
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    bool v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    float top;
    bool bad;
    uint r;
    bool v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    float v_34;
    uint v_35;
    bool v_36;
    uint v_37;
    bool v_38;
    bool sc;
    float top_1;
    bool bad_1;
    float v_39;
    uint v_40;
    bool v_41;
    uint v_42;
    bool v_43;
    bool sc_1;
    float l;
    float a;
    uint r_1;
    bool v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    float v_51;
    bool v_52;
    float l_1;
    float a_1;
    uint v_53;
    float v_54;
    float v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    float v_60;
    float v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    float v_67;
    float v_68;
    float v_69;
    float v_70;
    float l_2;
    float a_2;
    bool v_71;
    uint v_72;
    bool v_73;
    float cond;
    float v_74;
    float v_75;
    float v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    bool v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    bool v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    bool v_101;
    uint v_102;
    uint FloatToHalf_ret;
    bool v_103;
    uint v_104;
    bool v_105;
    uint v_106;
    bool v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    bool v_119;
    bool sc_2;
    bool v_120;
    uint v_121;
    bool v_122;
    bool sc_3;
    uint v_123;
    uint q;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    bool v_131;
    bool sc_4;
    bool v_132;
    uint v_133;
    bool v_134;
    bool sc_5;
    uint v_135;
    uint q_1;
    uint v_136;
    uint FloatToBits_ret;
    bool v_137;
    uint v_138;
    uint v_139;
    bool v_140;
    uint v_141;
    bool v_142;
    bool sc_6;
    uint v_143;
    uint v_144;
    uint v_145;
    uint FloatToBF16_ret;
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
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = AttnMerge_gid;
    v_2 = AttnMerge_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = mp.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = mp.batch;
        v_12 = mp.heads;
        v_13 = v_11 * v_12;
        v_14 = mp.qlen;
        v_15 = v_13 * v_14;
        v_16 = mp.hd;
        v_17 = v_15 * v_16;
        v_18 = v_10 >= v_17;
        if (v_18) {
            break;
        }
        v_19 = v_10 % v_16;
        v_20 = v_10 / v_16;
        v_21 = mp.flags;
        v_22 = v_21 >> 8u;
        v_23 = v_22 & 255u;
        v_24 = v_21 & 3u;
        v_25 = v_16 + 2u;
        v_26 = v_15 * v_25;
        top = as_type<float>(4286578688u);
        bad = false;
        r = 0u;
        while (true) {
            v_27 = r < v_23;
            if (!(v_27)) {
                break;
            }
            v_28 = r * v_26;
            v_29 = v_20 * v_25;
            v_30 = v_28 + v_29;
            v_31 = v_30 * 4u;
            v_32 = v_31 >> 2u;
            v_33 = AS.data[v_32];
            v_34 = as_type<float>(v_33);
            v_35 = v_33 & 2139095040u;
            v_36 = v_35 == 2139095040u;
            if (v_36) {
                v_37 = v_33 & 8388607u;
                v_38 = v_37 != 0u;
                sc = v_38;
            } else {
                sc = v_36;
            }
            if (sc) {
                top_1 = top;
                bad_1 = true;
            } else {
                v_39 = max(top, v_34);
                top_1 = v_39;
                bad_1 = bad;
            }
            v_40 = r + 1u;
            top = top_1;
            bad = bad_1;
            r = v_40;
        }
        v_41 = !bad;
        if (v_41) {
            v_42 = as_type<uint>(top);
            v_43 = v_42 != 4286578688u;
            sc_1 = v_43;
        } else {
            sc_1 = v_41;
        }
        if (sc_1) {
            l = 0.0f;
            a = 0.0f;
            r_1 = 0u;
            while (true) {
                v_44 = r_1 < v_23;
                if (!(v_44)) {
                    break;
                }
                v_45 = r_1 * v_26;
                v_46 = v_20 * v_25;
                v_47 = v_45 + v_46;
                v_48 = v_47 * 4u;
                v_49 = v_48 >> 2u;
                v_50 = AS.data[v_49];
                v_51 = as_type<float>(v_50);
                v_52 = v_50 == 4286578688u;
                if (v_52) {
                    l_1 = l;
                    a_1 = a;
                    v_53 = r_1 + 1u;
                    l = l_1;
                    a = a_1;
                    r_1 = v_53;
                    continue;
                }
                v_54 = v_51 - top;
                v_55 = exp(v_54);
                v_56 = v_47 + 1u;
                v_57 = v_56 * 4u;
                v_58 = v_57 >> 2u;
                v_59 = AS.data[v_58];
                v_60 = as_type<float>(v_59);
                v_61 = v_55 * v_60;
                v_62 = v_47 + 2u;
                v_63 = v_62 + v_19;
                v_64 = v_63 * 4u;
                v_65 = v_64 >> 2u;
                v_66 = AS.data[v_65];
                v_67 = as_type<float>(v_66);
                v_68 = v_55 * v_67;
                v_69 = l + v_61;
                v_70 = a + v_68;
                l_1 = v_69;
                a_1 = v_70;
                v_53 = r_1 + 1u;
                l = l_1;
                a = a_1;
                r_1 = v_53;
            }
            l_2 = l;
            a_2 = a;
        } else {
            l_2 = 0.0f;
            a_2 = 0.0f;
        }
        if (v_41) {
            v_71 = l_2 == 0.0f;
            if (v_71) {
                v_72 = v_21 & 32u;
                v_73 = v_72 != 0u;
                if (v_73) {
                    cond = 0.0f;
                } else {
                    cond = as_type<float>(2143289344u);
                }
                v_74 = cond;
            } else {
                v_75 = a_2 / l_2;
                v_74 = v_75;
            }
            v_76 = v_74;
        } else {
            v_76 = as_type<float>(2143289344u);
        }
        v_77 = v_20 / v_14;
        v_78 = v_20 % v_14;
        v_79 = v_77 / v_12;
        v_80 = v_77 % v_12;
        v_81 = mp.oo;
        v_82 = mp.obs;
        v_83 = v_79 * v_82;
        v_84 = v_81 + v_83;
        v_85 = mp.ohs;
        v_86 = v_80 * v_85;
        v_87 = v_84 + v_86;
        v_88 = mp.ors;
        v_89 = v_78 * v_88;
        v_90 = v_87 + v_89;
        v_91 = v_90 + v_19;
        v_92 = v_24 == 0u;
        if (v_92) {
            v_93 = v_91 * 4u;
            v_94 = v_93 >> 2u;
            v_95 = as_type<uint>(v_76);
            AO.data[v_94] = v_95;
        } else {
            while (true) {
                v_96 = v_24 == 1u;
                if (v_96) {
                    while (true) {
                        v_97 = as_type<uint>(v_76);
                        v_98 = v_97 >> 16u;
                        v_99 = v_98 & 32768u;
                        v_100 = v_97 & 2147483647u;
                        v_101 = v_100 > 2139095040u;
                        if (v_101) {
                            v_102 = v_99 | 32256u;
                            FloatToHalf_ret = v_102;
                            break;
                        }
                        v_103 = v_100 >= 1199566848u;
                        if (v_103) {
                            v_104 = v_99 | 31744u;
                            FloatToHalf_ret = v_104;
                            break;
                        }
                        v_105 = v_100 < 855638017u;
                        if (v_105) {
                            FloatToHalf_ret = v_99;
                            break;
                        }
                        v_106 = v_100 >> 23u;
                        v_107 = v_106 < 113u;
                        if (v_107) {
                            v_108 = v_100 & 8388607u;
                            v_109 = v_108 | 8388608u;
                            v_110 = 126u - v_106;
                            v_111 = v_110 & 31u;
                            v_112 = v_109 >> ((v_111 & 31u));
                            v_113 = 1u << ((v_111 & 31u));
                            v_114 = v_113 - 1u;
                            v_115 = v_109 & v_114;
                            v_116 = v_110 - 1u;
                            v_117 = v_116 & 31u;
                            v_118 = 1u << ((v_117 & 31u));
                            v_119 = v_115 > v_118;
                            if (v_119) {
                                sc_2 = v_119;
                            } else {
                                v_120 = v_115 == v_118;
                                if (v_120) {
                                    v_121 = v_112 & 1u;
                                    v_122 = v_121 != 0u;
                                    sc_3 = v_122;
                                } else {
                                    sc_3 = v_120;
                                }
                                sc_2 = sc_3;
                            }
                            if (sc_2) {
                                v_123 = v_112 + 1u;
                                q = v_123;
                            } else {
                                q = v_112;
                            }
                            v_124 = v_99 | q;
                            FloatToHalf_ret = v_124;
                            break;
                        }
                        v_125 = v_100 & 8388607u;
                        v_126 = v_106 - 112u;
                        v_127 = v_126 << 10u;
                        v_128 = v_125 >> 13u;
                        v_129 = v_127 | v_128;
                        v_130 = v_125 & 8191u;
                        v_131 = v_130 > 4096u;
                        if (v_131) {
                            sc_4 = v_131;
                        } else {
                            v_132 = v_130 == 4096u;
                            if (v_132) {
                                v_133 = v_129 & 1u;
                                v_134 = v_133 != 0u;
                                sc_5 = v_134;
                            } else {
                                sc_5 = v_132;
                            }
                            sc_4 = sc_5;
                        }
                        if (sc_4) {
                            v_135 = v_129 + 1u;
                            q_1 = v_135;
                        } else {
                            q_1 = v_129;
                        }
                        v_136 = v_99 | q_1;
                        FloatToHalf_ret = v_136;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_137 = v_24 == 2u;
                if (v_137) {
                    while (true) {
                        v_138 = as_type<uint>(v_76);
                        v_139 = v_138 & 2139095040u;
                        v_140 = v_139 == 2139095040u;
                        if (v_140) {
                            v_141 = v_138 & 8388607u;
                            v_142 = v_141 != 0u;
                            sc_6 = v_142;
                        } else {
                            sc_6 = v_140;
                        }
                        if (sc_6) {
                            v_143 = v_138 >> 16u;
                            v_144 = v_143 | 64u;
                            v_145 = v_144 & 65535u;
                            FloatToBF16_ret = v_145;
                            break;
                        }
                        v_146 = v_138 + 32767u;
                        v_147 = v_138 >> 16u;
                        v_148 = v_147 & 1u;
                        v_149 = v_146 + v_148;
                        v_150 = v_149 >> 16u;
                        FloatToBF16_ret = v_150;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_151 = as_type<uint>(v_76);
                FloatToBits_ret = v_151;
                break;
            }
            v_152 = v_91 & 1u;
            v_153 = v_152 * 16u;
            v_154 = v_91 >> 1u;
            v_155 = v_154 * 4u;
            v_156 = v_155 >> 2u;
            v_157 = v_153 & 31u;
            v_158 = 65535u << ((v_157 & 31u));
            v_159 = ~v_158;
            v_160 = atomic_fetch_and_explicit((device atomic_uint*)&(AO.data[v_156]), v_159, memory_order_relaxed);
            v_161 = FloatToBits_ret & 65535u;
            v_162 = v_161 << ((v_157 & 31u));
            v_163 = atomic_fetch_or_explicit((device atomic_uint*)&(AO.data[v_156]), v_162, memory_order_relaxed);
        }
        break;
    }
    return;
}

