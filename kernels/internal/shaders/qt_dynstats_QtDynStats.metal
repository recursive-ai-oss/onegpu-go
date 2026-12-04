// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct DsParams_mem {
    uint count;
    uint xoff;
    uint soff;
    uint zoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(DsParams_mem) == 16, "DsParams_mem size");
static_assert(__builtin_offsetof(DsParams_mem, count) == 0, "DsParams_mem.count offset");
static_assert(__builtin_offsetof(DsParams_mem, xoff) == 4, "DsParams_mem.xoff offset");
static_assert(__builtin_offsetof(DsParams_mem, soff) == 8, "DsParams_mem.soff offset");
static_assert(__builtin_offsetof(DsParams_mem, zoff) == 12, "DsParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtDynStats(
    constant DsParams_mem& ds [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& SX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& SS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& SZ [[buffer(3)]],
    uint3 QtDynStats_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 256> smin;
    threadgroup array<float, 256> smax;
    thread uint3 QtDynStats_tid = uint3(QtDynStats_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint v_2;
    float lo;
    float hi;
    uint i;
    uint v_3;
    bool v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    uint v_9;
    float v_10;
    uint v_11;
    bool v_12;
    uint v_13;
    bool v_14;
    bool sc;
    bool v_15;
    float v_16;
    float v_17;
    float lo_1;
    float hi_1;
    uint v_18;
    uint s;
    bool v_19;
    bool v_20;
    float v_21;
    uint v_22;
    float v_23;
    float v_24;
    float v_25;
    float v_26;
    float v_27;
    uint v_28;
    bool v_29;
    float v_30;
    float v_31;
    float v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    bool v_36;
    bool sc_1;
    bool v_37;
    bool sc_2;
    bool sc_3;
    float v_38;
    float DivExact_ret;
    uint v_39;
    uint v_40;
    uint q;
    uint r;
    uint i_1;
    bool v_41;
    uint v_42;
    bool v_43;
    uint v_44;
    uint v_45;
    uint q_1;
    uint r_1;
    uint v_46;
    uint v_47;
    int v_48;
    int v_49;
    int v_50;
    bool v_51;
    int e;
    uint shift;
    int v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    bool v_61;
    bool sc_4;
    bool v_62;
    bool v_63;
    bool sc_5;
    uint v_64;
    bool v_65;
    bool sc_6;
    uint v_66;
    uint m;
    bool v_67;
    int v_68;
    int e_1;
    uint m_1;
    bool v_69;
    bool sc_7;
    bool v_70;
    float v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    float v_79;
    bool v_80;
    float scale;
    float zp;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    bool v_87;
    bool sc_8;
    bool v_88;
    bool sc_9;
    bool v_89;
    bool sc_10;
    bool v_90;
    float v_91;
    float DivExact_ret_1;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint q_2;
    uint r_2;
    uint i_2;
    bool v_96;
    uint v_97;
    bool v_98;
    uint v_99;
    uint v_100;
    uint q_3;
    uint r_3;
    uint v_101;
    uint v_102;
    int v_103;
    int v_104;
    int v_105;
    int v_106;
    bool v_107;
    int e_2;
    uint shift_1;
    int v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    bool v_117;
    bool sc_11;
    bool v_118;
    bool v_119;
    bool sc_12;
    uint v_120;
    bool v_121;
    bool sc_13;
    uint v_122;
    uint m_2;
    bool v_123;
    int v_124;
    int e_3;
    uint m_3;
    bool v_125;
    bool sc_14;
    bool v_126;
    float v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    float v_135;
    float v_136;
    float v_137;
    float v_138;
    float v_139;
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
    uint v_156;
    uint v_157;
    uint v_158;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = QtDynStats_tid;
    while (true) {
        v_2 = v_1.x;
        lo = 0.0f;
        hi = 0.0f;
        i = v_2;
        while (true) {
            v_3 = ds.count;
            v_4 = i < v_3;
            if (!(v_4)) {
                break;
            }
            v_5 = ds.xoff;
            v_6 = v_5 + i;
            v_7 = v_6 * 4u;
            v_8 = v_7 >> 2u;
            v_9 = SX.data[v_8];
            v_10 = as_type<float>(v_9);
            v_11 = v_9 & 2139095040u;
            v_12 = v_11 == 2139095040u;
            if (v_12) {
                v_13 = v_9 & 8388607u;
                v_14 = v_13 != 0u;
                sc = v_14;
            } else {
                sc = v_12;
            }
            v_15 = !sc;
            if (v_15) {
                v_16 = min(lo, v_10);
                v_17 = max(hi, v_10);
                lo_1 = v_16;
                hi_1 = v_17;
            } else {
                lo_1 = lo;
                hi_1 = hi;
            }
            v_18 = i + 256u;
            lo = lo_1;
            hi = hi_1;
            i = v_18;
        }
        smin[v_2] = lo;
        smax[v_2] = hi;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_19 = s > 0u;
            if (!(v_19)) {
                break;
            }
            v_20 = v_2 < s;
            if (v_20) {
                v_21 = smin[v_2];
                v_22 = v_2 + s;
                v_23 = smin[v_22];
                v_24 = min(v_21, v_23);
                smin[v_2] = v_24;
                v_25 = smax[v_2];
                v_26 = smax[v_22];
                v_27 = max(v_25, v_26);
                smax[v_2] = v_27;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_28 = s >> 1u;
            s = v_28;
        }
        v_29 = v_2 != 0u;
        if (v_29) {
            break;
        }
        v_30 = smin[0];
        v_31 = smax[0];
        v_32 = v_31 - v_30;
        while (true) {
            v_33 = as_type<uint>(v_32);
            v_34 = v_33 >> 23u;
            v_35 = v_34 & 255u;
            v_36 = v_35 == 0u;
            if (v_36) {
                sc_1 = v_36;
            } else {
                v_37 = v_35 == 255u;
                sc_1 = v_37;
            }
            if (sc_1) {
                sc_2 = sc_1;
            } else {
                sc_2 = false;
            }
            if (sc_2) {
                sc_3 = sc_2;
            } else {
                sc_3 = false;
            }
            if (sc_3) {
                v_38 = v_32 / 255.0f;
                DivExact_ret = v_38;
                break;
            }
            v_39 = v_33 & 8388607u;
            v_40 = v_39 | 8388608u;
            q = 0u;
            r = v_40;
            i_1 = 0u;
            while (true) {
                v_41 = i_1 < 27u;
                if (!(v_41)) {
                    break;
                }
                v_42 = q << 1u;
                v_43 = r >= 16711680u;
                if (v_43) {
                    v_44 = v_42 | 1u;
                    v_45 = r - 16711680u;
                    q_1 = v_44;
                    r_1 = v_45;
                } else {
                    q_1 = v_42;
                    r_1 = r;
                }
                v_46 = r_1 << 1u;
                v_47 = i_1 + 1u;
                q = q_1;
                r = v_46;
                i_1 = v_47;
            }
            v_48 = int(v_35);
            v_49 = v_48 - 134;
            v_50 = v_49 + 127;
            v_51 = q >= 67108864u;
            if (v_51) {
                e = v_50;
                shift = 3u;
            } else {
                v_52 = v_50 - 1;
                e = v_52;
                shift = 2u;
            }
            v_53 = shift & 31u;
            v_54 = q >> ((v_53 & 31u));
            v_55 = 1u << ((v_53 & 31u));
            v_56 = v_55 - 1u;
            v_57 = q & v_56;
            v_58 = shift - 1u;
            v_59 = v_58 & 31u;
            v_60 = 1u << ((v_59 & 31u));
            v_61 = v_57 > v_60;
            if (v_61) {
                sc_4 = v_61;
            } else {
                v_62 = v_57 == v_60;
                if (v_62) {
                    v_63 = r != 0u;
                    if (v_63) {
                        sc_5 = v_63;
                    } else {
                        v_64 = v_54 & 1u;
                        v_65 = v_64 != 0u;
                        sc_5 = v_65;
                    }
                    sc_6 = sc_5;
                } else {
                    sc_6 = v_62;
                }
                sc_4 = sc_6;
            }
            if (sc_4) {
                v_66 = v_54 + 1u;
                m = v_66;
            } else {
                m = v_54;
            }
            v_67 = m == 16777216u;
            if (v_67) {
                v_68 = e + 1;
                e_1 = v_68;
                m_1 = 8388608u;
            } else {
                e_1 = e;
                m_1 = m;
            }
            v_69 = e_1 <= 0;
            if (v_69) {
                sc_7 = v_69;
            } else {
                v_70 = e_1 >= 255;
                sc_7 = v_70;
            }
            if (sc_7) {
                v_71 = v_32 / 255.0f;
                DivExact_ret = v_71;
                break;
            }
            v_72 = v_33 ^ 1132396544u;
            v_73 = v_72 & 2147483648u;
            v_74 = uint(e_1);
            v_75 = v_74 << 23u;
            v_76 = v_73 | v_75;
            v_77 = m_1 & 8388607u;
            v_78 = v_76 | v_77;
            v_79 = as_type<float>(v_78);
            DivExact_ret = v_79;
            break;
        }
        v_80 = DivExact_ret == 0.0f;
        if (v_80) {
            scale = 1.0f;
            zp = 0.0f;
        } else {
            while (true) {
                v_81 = as_type<uint>(v_30);
                v_82 = as_type<uint>(DivExact_ret);
                v_83 = v_81 >> 23u;
                v_84 = v_83 & 255u;
                v_85 = v_82 >> 23u;
                v_86 = v_85 & 255u;
                v_87 = v_84 == 0u;
                if (v_87) {
                    sc_8 = v_87;
                } else {
                    v_88 = v_84 == 255u;
                    sc_8 = v_88;
                }
                if (sc_8) {
                    sc_9 = sc_8;
                } else {
                    v_89 = v_86 == 0u;
                    sc_9 = v_89;
                }
                if (sc_9) {
                    sc_10 = sc_9;
                } else {
                    v_90 = v_86 == 255u;
                    sc_10 = v_90;
                }
                if (sc_10) {
                    v_91 = v_30 / DivExact_ret;
                    DivExact_ret_1 = v_91;
                    break;
                }
                v_92 = v_81 & 8388607u;
                v_93 = v_92 | 8388608u;
                v_94 = v_82 & 8388607u;
                v_95 = v_94 | 8388608u;
                q_2 = 0u;
                r_2 = v_93;
                i_2 = 0u;
                while (true) {
                    v_96 = i_2 < 27u;
                    if (!(v_96)) {
                        break;
                    }
                    v_97 = q_2 << 1u;
                    v_98 = r_2 >= v_95;
                    if (v_98) {
                        v_99 = v_97 | 1u;
                        v_100 = r_2 - v_95;
                        q_3 = v_99;
                        r_3 = v_100;
                    } else {
                        q_3 = v_97;
                        r_3 = r_2;
                    }
                    v_101 = r_3 << 1u;
                    v_102 = i_2 + 1u;
                    q_2 = q_3;
                    r_2 = v_101;
                    i_2 = v_102;
                }
                v_103 = int(v_84);
                v_104 = int(v_86);
                v_105 = v_103 - v_104;
                v_106 = v_105 + 127;
                v_107 = q_2 >= 67108864u;
                if (v_107) {
                    e_2 = v_106;
                    shift_1 = 3u;
                } else {
                    v_108 = v_106 - 1;
                    e_2 = v_108;
                    shift_1 = 2u;
                }
                v_109 = shift_1 & 31u;
                v_110 = q_2 >> ((v_109 & 31u));
                v_111 = 1u << ((v_109 & 31u));
                v_112 = v_111 - 1u;
                v_113 = q_2 & v_112;
                v_114 = shift_1 - 1u;
                v_115 = v_114 & 31u;
                v_116 = 1u << ((v_115 & 31u));
                v_117 = v_113 > v_116;
                if (v_117) {
                    sc_11 = v_117;
                } else {
                    v_118 = v_113 == v_116;
                    if (v_118) {
                        v_119 = r_2 != 0u;
                        if (v_119) {
                            sc_12 = v_119;
                        } else {
                            v_120 = v_110 & 1u;
                            v_121 = v_120 != 0u;
                            sc_12 = v_121;
                        }
                        sc_13 = sc_12;
                    } else {
                        sc_13 = v_118;
                    }
                    sc_11 = sc_13;
                }
                if (sc_11) {
                    v_122 = v_110 + 1u;
                    m_2 = v_122;
                } else {
                    m_2 = v_110;
                }
                v_123 = m_2 == 16777216u;
                if (v_123) {
                    v_124 = e_2 + 1;
                    e_3 = v_124;
                    m_3 = 8388608u;
                } else {
                    e_3 = e_2;
                    m_3 = m_2;
                }
                v_125 = e_3 <= 0;
                if (v_125) {
                    sc_14 = v_125;
                } else {
                    v_126 = e_3 >= 255;
                    sc_14 = v_126;
                }
                if (sc_14) {
                    v_127 = v_30 / DivExact_ret;
                    DivExact_ret_1 = v_127;
                    break;
                }
                v_128 = v_81 ^ v_82;
                v_129 = v_128 & 2147483648u;
                v_130 = uint(e_3);
                v_131 = v_130 << 23u;
                v_132 = v_129 | v_131;
                v_133 = m_3 & 8388607u;
                v_134 = v_132 | v_133;
                v_135 = as_type<float>(v_134);
                DivExact_ret_1 = v_135;
                break;
            }
            v_136 = -DivExact_ret_1;
            v_137 = rint(v_136);
            v_138 = max(v_137, 0.0f);
            v_139 = min(v_138, 255.0f);
            scale = DivExact_ret;
            zp = v_139;
        }
        v_140 = ds.soff;
        v_141 = v_140 * 4u;
        v_142 = v_141 >> 2u;
        v_143 = as_type<uint>(scale);
        SS.data[v_142] = v_143;
        v_144 = ds.zoff;
        v_145 = v_144 / 4u;
        v_146 = v_145 * 4u;
        v_147 = v_144 & 3u;
        v_148 = v_146 >> 2u;
        v_149 = SZ.data[v_148];
        v_150 = uint(zp);
        v_151 = v_147 * 8u;
        v_152 = v_151 & 31u;
        v_153 = 255u << ((v_152 & 31u));
        v_154 = ~v_153;
        v_155 = v_149 & v_154;
        v_156 = v_150 << ((v_152 & 31u));
        v_157 = v_156 & v_153;
        v_158 = v_155 | v_157;
        SZ.data[v_148] = v_158;
        break;
    }
    return;
}

