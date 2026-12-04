// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct InitParams_mem {
    uint flags;
    uint dirs;
    uint batch;
    uint hid;
    uint ho;
    uint co;
    uint so;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(InitParams_mem) == 32, "InitParams_mem size");
static_assert(__builtin_offsetof(InitParams_mem, flags) == 0, "InitParams_mem.flags offset");
static_assert(__builtin_offsetof(InitParams_mem, dirs) == 4, "InitParams_mem.dirs offset");
static_assert(__builtin_offsetof(InitParams_mem, batch) == 8, "InitParams_mem.batch offset");
static_assert(__builtin_offsetof(InitParams_mem, hid) == 12, "InitParams_mem.hid offset");
static_assert(__builtin_offsetof(InitParams_mem, ho) == 16, "InitParams_mem.ho offset");
static_assert(__builtin_offsetof(InitParams_mem, co) == 20, "InitParams_mem.co offset");
static_assert(__builtin_offsetof(InitParams_mem, so) == 24, "InitParams_mem.so offset");
static_assert(__builtin_offsetof(InitParams_mem, gridX) == 28, "InitParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void RcInit(
    constant InitParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IH [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IC [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& IS [[buffer(3)]],
    uint3 RcInit_gid_in [[threadgroup_position_in_grid]],
    uint3 RcInit_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 RcInit_gid = uint3(RcInit_gid_in);
    thread uint3 RcInit_tid = uint3(RcInit_tid_in);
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
    bool v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint cond;
    uint v_28;
    uint v_29;
    uint v_30;
    bool v_31;
    uint v_32;
    uint v_33;
    bool v_34;
    bool sc;
    bool v_35;
    uint TSize_ret;
    bool v_36;
    bool sc_1;
    bool v_37;
    bool v_38;
    bool v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint LoadBits_ret;
    bool v_43;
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
    bool v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    float v_71;
    float HalfToFloat_ret;
    bool v_72;
    bool v_73;
    float v_74;
    float v_75;
    float v_76;
    uint v_77;
    uint v_78;
    float v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    float v_85;
    float BitsToFloat_ret;
    bool v_86;
    uint v_87;
    float v_88;
    float v_89;
    float h;
    uint v_90;
    bool v_91;
    uint v_92;
    uint v_93;
    bool v_94;
    bool sc_2;
    bool v_95;
    uint TSize_ret_1;
    bool v_96;
    bool sc_3;
    bool v_97;
    bool v_98;
    bool v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint LoadBits_ret_1;
    bool v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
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
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    bool v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    float v_131;
    float HalfToFloat_ret_1;
    bool v_132;
    bool v_133;
    float v_134;
    float v_135;
    float v_136;
    uint v_137;
    uint v_138;
    float v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    uint v_144;
    float v_145;
    float BitsToFloat_ret_1;
    bool v_146;
    uint v_147;
    float v_148;
    float v_149;
    float c;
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
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = RcInit_gid;
    v_2 = RcInit_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = ip.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = ip.dirs;
        v_12 = ip.batch;
        v_13 = v_11 * v_12;
        v_14 = ip.hid;
        v_15 = v_13 * v_14;
        v_16 = v_10 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_10 % v_14;
        v_18 = v_10 / v_14;
        v_19 = v_18 % v_12;
        v_20 = v_18 / v_12;
        v_21 = ip.flags;
        v_22 = v_21 & 4u;
        v_23 = v_22 != 0u;
        if (v_23) {
            v_24 = v_19 * v_11;
            v_25 = v_24 + v_20;
            v_26 = v_25 * v_14;
            v_27 = v_26 + v_17;
            cond = v_27;
        } else {
            cond = v_10;
        }
        v_28 = v_21 >> 8u;
        v_29 = v_28 & 3u;
        v_30 = v_21 & 1u;
        v_31 = v_30 != 0u;
        if (v_31) {
            v_32 = ip.ho;
            v_33 = v_32 + cond;
            while (true) {
                v_34 = v_29 == 1u;
                if (v_34) {
                    sc = v_34;
                } else {
                    v_35 = v_29 == 2u;
                    sc = v_35;
                }
                if (sc) {
                    TSize_ret = 2u;
                    break;
                }
                v_36 = v_29 == 6u;
                if (v_36) {
                    sc_1 = v_36;
                } else {
                    v_37 = v_29 == 7u;
                    sc_1 = v_37;
                }
                if (sc_1) {
                    TSize_ret = 1u;
                    break;
                }
                v_38 = v_29 == 5u;
                if (v_38) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_39 = TSize_ret == 4u;
                if (v_39) {
                    v_40 = v_33 * 4u;
                    v_41 = v_40 >> 2u;
                    v_42 = IH.data[v_41];
                    LoadBits_ret = v_42;
                    break;
                }
                v_43 = TSize_ret == 2u;
                if (v_43) {
                    v_44 = v_33 >> 1u;
                    v_45 = v_44 * 4u;
                    v_46 = v_45 >> 2u;
                    v_47 = IH.data[v_46];
                    v_48 = v_33 & 1u;
                    v_49 = v_48 * 16u;
                    v_50 = v_49 & 31u;
                    v_51 = v_47 >> ((v_50 & 31u));
                    v_52 = v_51 & 65535u;
                    LoadBits_ret = v_52;
                    break;
                }
                v_53 = v_33 >> 2u;
                v_54 = v_53 * 4u;
                v_55 = v_54 >> 2u;
                v_56 = IH.data[v_55];
                v_57 = v_33 & 3u;
                v_58 = v_57 * 8u;
                v_59 = v_58 & 31u;
                v_60 = v_56 >> ((v_59 & 31u));
                v_61 = v_60 & 255u;
                LoadBits_ret = v_61;
                break;
            }
            while (true) {
                if (v_34) {
                    while (true) {
                        v_62 = LoadBits_ret & 32768u;
                        v_63 = v_62 << 16u;
                        v_64 = LoadBits_ret >> 10u;
                        v_65 = v_64 & 31u;
                        v_66 = LoadBits_ret & 1023u;
                        v_67 = v_65 == 31u;
                        if (v_67) {
                            v_68 = v_63 | 2139095040u;
                            v_69 = v_66 << 13u;
                            v_70 = v_68 | v_69;
                            v_71 = as_type<float>(v_70);
                            HalfToFloat_ret = v_71;
                            break;
                        }
                        v_72 = v_65 == 0u;
                        if (v_72) {
                            v_73 = v_66 == 0u;
                            if (v_73) {
                                v_74 = as_type<float>(v_63);
                                HalfToFloat_ret = v_74;
                                break;
                            }
                            v_75 = float(v_66);
                            v_76 = v_75 * (5.9604645e-08f);
                            v_77 = as_type<uint>(v_76);
                            v_78 = v_77 | v_63;
                            v_79 = as_type<float>(v_78);
                            HalfToFloat_ret = v_79;
                            break;
                        }
                        v_80 = v_65 + 112u;
                        v_81 = v_80 << 23u;
                        v_82 = v_63 | v_81;
                        v_83 = v_66 << 13u;
                        v_84 = v_82 | v_83;
                        v_85 = as_type<float>(v_84);
                        HalfToFloat_ret = v_85;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_86 = v_29 == 2u;
                if (v_86) {
                    v_87 = LoadBits_ret << 16u;
                    v_88 = as_type<float>(v_87);
                    BitsToFloat_ret = v_88;
                    break;
                }
                v_89 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_89;
                break;
            }
            h = BitsToFloat_ret;
        } else {
            h = 0.0f;
        }
        v_90 = v_21 & 2u;
        v_91 = v_90 != 0u;
        if (v_91) {
            v_92 = ip.co;
            v_93 = v_92 + cond;
            while (true) {
                v_94 = v_29 == 1u;
                if (v_94) {
                    sc_2 = v_94;
                } else {
                    v_95 = v_29 == 2u;
                    sc_2 = v_95;
                }
                if (sc_2) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_96 = v_29 == 6u;
                if (v_96) {
                    sc_3 = v_96;
                } else {
                    v_97 = v_29 == 7u;
                    sc_3 = v_97;
                }
                if (sc_3) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_98 = v_29 == 5u;
                if (v_98) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_99 = TSize_ret_1 == 4u;
                if (v_99) {
                    v_100 = v_93 * 4u;
                    v_101 = v_100 >> 2u;
                    v_102 = IC.data[v_101];
                    LoadBits_ret_1 = v_102;
                    break;
                }
                v_103 = TSize_ret_1 == 2u;
                if (v_103) {
                    v_104 = v_93 >> 1u;
                    v_105 = v_104 * 4u;
                    v_106 = v_105 >> 2u;
                    v_107 = IC.data[v_106];
                    v_108 = v_93 & 1u;
                    v_109 = v_108 * 16u;
                    v_110 = v_109 & 31u;
                    v_111 = v_107 >> ((v_110 & 31u));
                    v_112 = v_111 & 65535u;
                    LoadBits_ret_1 = v_112;
                    break;
                }
                v_113 = v_93 >> 2u;
                v_114 = v_113 * 4u;
                v_115 = v_114 >> 2u;
                v_116 = IC.data[v_115];
                v_117 = v_93 & 3u;
                v_118 = v_117 * 8u;
                v_119 = v_118 & 31u;
                v_120 = v_116 >> ((v_119 & 31u));
                v_121 = v_120 & 255u;
                LoadBits_ret_1 = v_121;
                break;
            }
            while (true) {
                if (v_94) {
                    while (true) {
                        v_122 = LoadBits_ret_1 & 32768u;
                        v_123 = v_122 << 16u;
                        v_124 = LoadBits_ret_1 >> 10u;
                        v_125 = v_124 & 31u;
                        v_126 = LoadBits_ret_1 & 1023u;
                        v_127 = v_125 == 31u;
                        if (v_127) {
                            v_128 = v_123 | 2139095040u;
                            v_129 = v_126 << 13u;
                            v_130 = v_128 | v_129;
                            v_131 = as_type<float>(v_130);
                            HalfToFloat_ret_1 = v_131;
                            break;
                        }
                        v_132 = v_125 == 0u;
                        if (v_132) {
                            v_133 = v_126 == 0u;
                            if (v_133) {
                                v_134 = as_type<float>(v_123);
                                HalfToFloat_ret_1 = v_134;
                                break;
                            }
                            v_135 = float(v_126);
                            v_136 = v_135 * (5.9604645e-08f);
                            v_137 = as_type<uint>(v_136);
                            v_138 = v_137 | v_123;
                            v_139 = as_type<float>(v_138);
                            HalfToFloat_ret_1 = v_139;
                            break;
                        }
                        v_140 = v_125 + 112u;
                        v_141 = v_140 << 23u;
                        v_142 = v_123 | v_141;
                        v_143 = v_126 << 13u;
                        v_144 = v_142 | v_143;
                        v_145 = as_type<float>(v_144);
                        HalfToFloat_ret_1 = v_145;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_146 = v_29 == 2u;
                if (v_146) {
                    v_147 = LoadBits_ret_1 << 16u;
                    v_148 = as_type<float>(v_147);
                    BitsToFloat_ret_1 = v_148;
                    break;
                }
                v_149 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_149;
                break;
            }
            c = BitsToFloat_ret_1;
        } else {
            c = 0.0f;
        }
        v_150 = ip.so;
        v_151 = v_150 + v_10;
        v_152 = v_151 * 4u;
        v_153 = v_152 >> 2u;
        v_154 = as_type<uint>(h);
        IS.data[v_153] = v_154;
        v_155 = v_150 + v_15;
        v_156 = v_155 + v_10;
        v_157 = v_156 * 4u;
        v_158 = v_157 >> 2u;
        v_159 = as_type<uint>(c);
        IS.data[v_158] = v_159;
        break;
    }
    return;
}

