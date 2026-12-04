// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct OutParams_mem {
    uint flags;
    uint seq;
    uint batch;
    uint hid;
    uint steps;
    uint lo;
    uint oo;
    uint so;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(OutParams_mem) == 36, "OutParams_mem size");
static_assert(__builtin_offsetof(OutParams_mem, flags) == 0, "OutParams_mem.flags offset");
static_assert(__builtin_offsetof(OutParams_mem, seq) == 4, "OutParams_mem.seq offset");
static_assert(__builtin_offsetof(OutParams_mem, batch) == 8, "OutParams_mem.batch offset");
static_assert(__builtin_offsetof(OutParams_mem, hid) == 12, "OutParams_mem.hid offset");
static_assert(__builtin_offsetof(OutParams_mem, steps) == 16, "OutParams_mem.steps offset");
static_assert(__builtin_offsetof(OutParams_mem, lo) == 20, "OutParams_mem.lo offset");
static_assert(__builtin_offsetof(OutParams_mem, oo) == 24, "OutParams_mem.oo offset");
static_assert(__builtin_offsetof(OutParams_mem, so) == 28, "OutParams_mem.so offset");
static_assert(__builtin_offsetof(OutParams_mem, gridX) == 32, "OutParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void RcOutY(
    constant OutParams_mem& op [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& OL [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& OS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& OO [[buffer(3)]],
    uint3 RcOutY_gid_in [[threadgroup_position_in_grid]],
    uint3 RcOutY_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 RcOutY_gid = uint3(RcOutY_gid_in);
    thread uint3 RcOutY_tid = uint3(RcOutY_tid_in);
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
    bool v_13;
    uint cond;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    bool v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint t;
    uint d;
    uint b;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    bool v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    int v_40;
    int v_41;
    int v_42;
    uint v_43;
    uint RowLen_ret;
    bool v_44;
    uint v_45;
    bool v_46;
    bool sc;
    bool v_47;
    bool v_48;
    bool sc_1;
    uint v_49;
    uint v_50;
    uint cond_1;
    uint v_51;
    uint v_52;
    uint v_53;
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
    float v_65;
    float v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    bool v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    bool v_75;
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
    bool sc_2;
    bool v_99;
    uint v_100;
    bool v_101;
    bool sc_3;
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
    bool sc_4;
    bool v_111;
    uint v_112;
    bool v_113;
    bool sc_5;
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
    bool sc_6;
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
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = RcOutY_gid;
    v_2 = RcOutY_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = op.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = op.flags;
        v_12 = v_11 & 4u;
        v_13 = v_12 != 0u;
        if (v_13) {
            cond = 2u;
        } else {
            cond = 1u;
        }
        v_14 = op.seq;
        v_15 = v_14 * cond;
        v_16 = op.batch;
        v_17 = v_15 * v_16;
        v_18 = op.hid;
        v_19 = v_17 * v_18;
        v_20 = v_10 >= v_19;
        if (v_20) {
            break;
        }
        v_21 = v_10 % v_18;
        v_22 = v_10 / v_18;
        v_23 = v_11 & 2u;
        v_24 = v_23 != 0u;
        if (v_24) {
            v_25 = v_22 % cond;
            v_26 = v_22 / cond;
            v_27 = v_26 % v_14;
            v_28 = v_26 / v_14;
            t = v_27;
            d = v_25;
            b = v_28;
        } else {
            v_29 = v_22 % v_16;
            v_30 = v_22 / v_16;
            v_31 = v_30 % cond;
            v_32 = v_30 / cond;
            t = v_32;
            d = v_31;
            b = v_29;
        }
        while (true) {
            v_33 = v_11 & 1u;
            v_34 = v_33 != 0u;
            if (v_34) {
                v_35 = op.lo;
                v_36 = v_35 + b;
                v_37 = v_36 * 4u;
                v_38 = v_37 >> 2u;
                v_39 = OL.data[v_38];
                v_40 = as_type<int>(v_39);
                v_41 = int(v_14);
                v_42 = clamp(v_40, 0, v_41);
                v_43 = uint(v_42);
                RowLen_ret = v_43;
                break;
            }
            RowLen_ret = v_14;
            break;
        }
        v_44 = t < RowLen_ret;
        if (v_44) {
            v_45 = v_11 & 8u;
            v_46 = v_45 != 0u;
            if (v_46) {
                sc = v_46;
            } else {
                v_47 = cond == 2u;
                if (v_47) {
                    v_48 = d == 1u;
                    sc_1 = v_48;
                } else {
                    sc_1 = v_47;
                }
                sc = sc_1;
            }
            if (sc) {
                v_49 = RowLen_ret - 1u;
                v_50 = v_49 - t;
                cond_1 = v_50;
            } else {
                cond_1 = t;
            }
            v_51 = cond * v_16;
            v_52 = v_51 * v_18;
            v_53 = op.so;
            v_54 = 5u + cond_1;
            v_55 = v_54 * v_52;
            v_56 = v_53 + v_55;
            v_57 = d * v_16;
            v_58 = v_57 + b;
            v_59 = v_58 * v_18;
            v_60 = v_56 + v_59;
            v_61 = v_60 + v_21;
            v_62 = v_61 * 4u;
            v_63 = v_62 >> 2u;
            v_64 = OS.data[v_63];
            v_65 = as_type<float>(v_64);
            v_66 = v_65;
        } else {
            v_66 = 0.0f;
        }
        v_67 = v_11 >> 8u;
        v_68 = v_67 & 3u;
        v_69 = op.oo;
        v_70 = v_69 + v_10;
        while (true) {
            v_71 = v_68 == 0u;
            if (v_71) {
                v_72 = v_70 * 4u;
                v_73 = v_72 >> 2u;
                v_74 = as_type<uint>(v_66);
                OO.data[v_73] = v_74;
                break;
            }
            while (true) {
                v_75 = v_68 == 1u;
                if (v_75) {
                    while (true) {
                        v_76 = as_type<uint>(v_66);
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
                                sc_2 = v_98;
                            } else {
                                v_99 = v_94 == v_97;
                                if (v_99) {
                                    v_100 = v_91 & 1u;
                                    v_101 = v_100 != 0u;
                                    sc_3 = v_101;
                                } else {
                                    sc_3 = v_99;
                                }
                                sc_2 = sc_3;
                            }
                            if (sc_2) {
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
                            sc_4 = v_110;
                        } else {
                            v_111 = v_109 == 4096u;
                            if (v_111) {
                                v_112 = v_108 & 1u;
                                v_113 = v_112 != 0u;
                                sc_5 = v_113;
                            } else {
                                sc_5 = v_111;
                            }
                            sc_4 = sc_5;
                        }
                        if (sc_4) {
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
                v_116 = v_68 == 2u;
                if (v_116) {
                    while (true) {
                        v_117 = as_type<uint>(v_66);
                        v_118 = v_117 & 2139095040u;
                        v_119 = v_118 == 2139095040u;
                        if (v_119) {
                            v_120 = v_117 & 8388607u;
                            v_121 = v_120 != 0u;
                            sc_6 = v_121;
                        } else {
                            sc_6 = v_119;
                        }
                        if (sc_6) {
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
                v_130 = as_type<uint>(v_66);
                FloatToBits_ret = v_130;
                break;
            }
            v_131 = v_70 & 1u;
            v_132 = v_131 * 16u;
            v_133 = v_70 >> 1u;
            v_134 = v_133 * 4u;
            v_135 = v_134 >> 2u;
            v_136 = v_132 & 31u;
            v_137 = 65535u << ((v_136 & 31u));
            v_138 = ~v_137;
            v_139 = atomic_fetch_and_explicit((device atomic_uint*)&(OO.data[v_135]), v_138, memory_order_relaxed);
            v_140 = FloatToBits_ret & 65535u;
            v_141 = v_140 << ((v_136 & 31u));
            v_142 = atomic_fetch_or_explicit((device atomic_uint*)&(OO.data[v_135]), v_141, memory_order_relaxed);
            break;
        }
        break;
    }
    return;
}

