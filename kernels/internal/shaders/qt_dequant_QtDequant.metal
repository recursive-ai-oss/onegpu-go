// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct DqParams_mem {
    uint n;
    uint xt;
    uint ot;
    uint gridX;
    uint inner;
    uint axisLen;
    uint perAxis;
    uint hasZero;
    uint xoff;
    uint ooff;
    uint soff;
    uint zoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(DqParams_mem) == 48, "DqParams_mem size");
static_assert(__builtin_offsetof(DqParams_mem, n) == 0, "DqParams_mem.n offset");
static_assert(__builtin_offsetof(DqParams_mem, xt) == 4, "DqParams_mem.xt offset");
static_assert(__builtin_offsetof(DqParams_mem, ot) == 8, "DqParams_mem.ot offset");
static_assert(__builtin_offsetof(DqParams_mem, gridX) == 12, "DqParams_mem.gridX offset");
static_assert(__builtin_offsetof(DqParams_mem, inner) == 16, "DqParams_mem.inner offset");
static_assert(__builtin_offsetof(DqParams_mem, axisLen) == 20, "DqParams_mem.axisLen offset");
static_assert(__builtin_offsetof(DqParams_mem, perAxis) == 24, "DqParams_mem.perAxis offset");
static_assert(__builtin_offsetof(DqParams_mem, hasZero) == 28, "DqParams_mem.hasZero offset");
static_assert(__builtin_offsetof(DqParams_mem, xoff) == 32, "DqParams_mem.xoff offset");
static_assert(__builtin_offsetof(DqParams_mem, ooff) == 36, "DqParams_mem.ooff offset");
static_assert(__builtin_offsetof(DqParams_mem, soff) == 40, "DqParams_mem.soff offset");
static_assert(__builtin_offsetof(DqParams_mem, zoff) == 44, "DqParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtDequant(
    constant DqParams_mem& dq [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& DX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& DS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& DZ [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& DO [[buffer(4)]],
    uint3 QtDequant_gid_in [[threadgroup_position_in_grid]],
    uint3 QtDequant_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread uint3 QtDequant_gid = uint3(QtDequant_gid_in);
    thread uint3 QtDequant_tid = uint3(QtDequant_tid_in);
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
    uint v_38;
    bool v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint cond_1;
    uint v_44;
    bool v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    bool v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    int v_53;
    int LoadQ_ret;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    bool v_63;
    uint v_64;
    int v_65;
    int v_66;
    int v_67;
    int cond_2;
    uint v_68;
    uint v_69;
    uint v_70;
    bool v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    int v_75;
    int LoadQ_ret_1;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    bool v_85;
    uint v_86;
    int v_87;
    int v_88;
    int v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    float v_95;
    int v_96;
    float v_97;
    float v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    bool v_103;
    uint v_104;
    uint FloatToHalf_ret;
    bool v_105;
    uint v_106;
    bool v_107;
    uint v_108;
    bool v_109;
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
    bool v_121;
    bool sc_3;
    bool v_122;
    uint v_123;
    bool v_124;
    bool sc_4;
    uint v_125;
    uint q;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    bool v_133;
    bool sc_5;
    bool v_134;
    uint v_135;
    bool v_136;
    bool sc_6;
    uint v_137;
    uint q_1;
    uint v_138;
    uint FloatToBits_ret;
    bool v_139;
    uint v_140;
    uint v_141;
    bool v_142;
    uint v_143;
    bool v_144;
    bool sc_7;
    uint v_145;
    uint v_146;
    uint v_147;
    uint FloatToBF16_ret;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    bool v_156;
    uint cond_3;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint cond_4;
    uint v_164;
    uint v_165;
    v = QtDequant_gid;
    v_1 = QtDequant_tid;
    while (true) {
        v_2 = dq.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = dq.ot;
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
        v_17 = dq.ooff;
        v_18 = v_17 / v_16;
        v_19 = v_9 + v_18;
        v_20 = v_19 * v_16;
        v_21 = dq.n;
        v_22 = v_17 + v_21;
        v_23 = v_20 >= v_22;
        if (v_23) {
            break;
        }
        v_24 = v_16 > 1u;
        if (v_24) {
            v_25 = v_19 * 4u;
            v_26 = v_25 >> 2u;
            v_27 = DO.data[v_26];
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
            v_37 = uint(v_32);
            v_38 = dq.perAxis;
            v_39 = v_38 != 0u;
            if (v_39) {
                v_40 = dq.inner;
                v_41 = v_37 / v_40;
                v_42 = dq.axisLen;
                v_43 = v_41 % v_42;
                cond_1 = v_43;
            } else {
                cond_1 = 0u;
            }
            v_44 = dq.hasZero;
            v_45 = v_44 != 0u;
            if (v_45) {
                v_46 = dq.xt;
                v_47 = dq.zoff;
                v_48 = v_47 + cond_1;
                while (true) {
                    v_49 = v_46 == 3u;
                    if (v_49) {
                        v_50 = v_48 * 4u;
                        v_51 = v_50 >> 2u;
                        v_52 = DZ.data[v_51];
                        v_53 = int(v_52);
                        LoadQ_ret = v_53;
                        break;
                    }
                    while (true) {
                        v_54 = v_48 >> 2u;
                        v_55 = v_54 * 4u;
                        v_56 = v_55 >> 2u;
                        v_57 = DZ.data[v_56];
                        v_58 = v_48 & 3u;
                        v_59 = v_58 * 8u;
                        v_60 = v_59 & 31u;
                        v_61 = v_57 >> ((v_60 & 31u));
                        v_62 = v_61 & 255u;
                        break;
                    }
                    v_63 = v_46 == 7u;
                    if (v_63) {
                        v_64 = v_62 << 24u;
                        v_65 = int(v_64);
                        v_66 = v_65 >> 24;
                        LoadQ_ret = v_66;
                        break;
                    }
                    v_67 = int(v_62);
                    LoadQ_ret = v_67;
                    break;
                }
                cond_2 = LoadQ_ret;
            } else {
                cond_2 = 0;
            }
            v_68 = dq.xt;
            v_69 = dq.xoff;
            v_70 = v_69 + v_37;
            while (true) {
                v_71 = v_68 == 3u;
                if (v_71) {
                    v_72 = v_70 * 4u;
                    v_73 = v_72 >> 2u;
                    v_74 = DX.data[v_73];
                    v_75 = int(v_74);
                    LoadQ_ret_1 = v_75;
                    break;
                }
                while (true) {
                    v_76 = v_70 >> 2u;
                    v_77 = v_76 * 4u;
                    v_78 = v_77 >> 2u;
                    v_79 = DX.data[v_78];
                    v_80 = v_70 & 3u;
                    v_81 = v_80 * 8u;
                    v_82 = v_81 & 31u;
                    v_83 = v_79 >> ((v_82 & 31u));
                    v_84 = v_83 & 255u;
                    break;
                }
                v_85 = v_68 == 7u;
                if (v_85) {
                    v_86 = v_84 << 24u;
                    v_87 = int(v_86);
                    v_88 = v_87 >> 24;
                    LoadQ_ret_1 = v_88;
                    break;
                }
                v_89 = int(v_84);
                LoadQ_ret_1 = v_89;
                break;
            }
            v_90 = dq.soff;
            v_91 = v_90 + cond_1;
            v_92 = v_91 * 4u;
            v_93 = v_92 >> 2u;
            v_94 = DS.data[v_93];
            v_95 = as_type<float>(v_94);
            v_96 = LoadQ_ret_1 - cond_2;
            v_97 = float(v_96);
            v_98 = v_97 * v_95;
            while (true) {
                if (v_11) {
                    while (true) {
                        v_99 = as_type<uint>(v_98);
                        v_100 = v_99 >> 16u;
                        v_101 = v_100 & 32768u;
                        v_102 = v_99 & 2147483647u;
                        v_103 = v_102 > 2139095040u;
                        if (v_103) {
                            v_104 = v_101 | 32256u;
                            FloatToHalf_ret = v_104;
                            break;
                        }
                        v_105 = v_102 >= 1199566848u;
                        if (v_105) {
                            v_106 = v_101 | 31744u;
                            FloatToHalf_ret = v_106;
                            break;
                        }
                        v_107 = v_102 < 855638017u;
                        if (v_107) {
                            FloatToHalf_ret = v_101;
                            break;
                        }
                        v_108 = v_102 >> 23u;
                        v_109 = v_108 < 113u;
                        if (v_109) {
                            v_110 = v_102 & 8388607u;
                            v_111 = v_110 | 8388608u;
                            v_112 = 126u - v_108;
                            v_113 = v_112 & 31u;
                            v_114 = v_111 >> ((v_113 & 31u));
                            v_115 = 1u << ((v_113 & 31u));
                            v_116 = v_115 - 1u;
                            v_117 = v_111 & v_116;
                            v_118 = v_112 - 1u;
                            v_119 = v_118 & 31u;
                            v_120 = 1u << ((v_119 & 31u));
                            v_121 = v_117 > v_120;
                            if (v_121) {
                                sc_3 = v_121;
                            } else {
                                v_122 = v_117 == v_120;
                                if (v_122) {
                                    v_123 = v_114 & 1u;
                                    v_124 = v_123 != 0u;
                                    sc_4 = v_124;
                                } else {
                                    sc_4 = v_122;
                                }
                                sc_3 = sc_4;
                            }
                            if (sc_3) {
                                v_125 = v_114 + 1u;
                                q = v_125;
                            } else {
                                q = v_114;
                            }
                            v_126 = v_101 | q;
                            FloatToHalf_ret = v_126;
                            break;
                        }
                        v_127 = v_102 & 8388607u;
                        v_128 = v_108 - 112u;
                        v_129 = v_128 << 10u;
                        v_130 = v_127 >> 13u;
                        v_131 = v_129 | v_130;
                        v_132 = v_127 & 8191u;
                        v_133 = v_132 > 4096u;
                        if (v_133) {
                            sc_5 = v_133;
                        } else {
                            v_134 = v_132 == 4096u;
                            if (v_134) {
                                v_135 = v_131 & 1u;
                                v_136 = v_135 != 0u;
                                sc_6 = v_136;
                            } else {
                                sc_6 = v_134;
                            }
                            sc_5 = sc_6;
                        }
                        if (sc_5) {
                            v_137 = v_131 + 1u;
                            q_1 = v_137;
                        } else {
                            q_1 = v_131;
                        }
                        v_138 = v_101 | q_1;
                        FloatToHalf_ret = v_138;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_139 = v_10 == 2u;
                if (v_139) {
                    while (true) {
                        v_140 = as_type<uint>(v_98);
                        v_141 = v_140 & 2139095040u;
                        v_142 = v_141 == 2139095040u;
                        if (v_142) {
                            v_143 = v_140 & 8388607u;
                            v_144 = v_143 != 0u;
                            sc_7 = v_144;
                        } else {
                            sc_7 = v_142;
                        }
                        if (sc_7) {
                            v_145 = v_140 >> 16u;
                            v_146 = v_145 | 64u;
                            v_147 = v_146 & 65535u;
                            FloatToBF16_ret = v_147;
                            break;
                        }
                        v_148 = v_140 + 32767u;
                        v_149 = v_140 >> 16u;
                        v_150 = v_149 & 1u;
                        v_151 = v_148 + v_150;
                        v_152 = v_151 >> 16u;
                        FloatToBF16_ret = v_152;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_153 = as_type<uint>(v_98);
                FloatToBits_ret = v_153;
                break;
            }
            if (v_24) {
                v_154 = TSize_ret * 8u;
                v_155 = l * v_154;
                v_156 = TSize_ret == 2u;
                if (v_156) {
                    cond_3 = 65535u;
                } else {
                    cond_3 = 255u;
                }
                v_157 = v_155 & 31u;
                v_158 = cond_3 << ((v_157 & 31u));
                v_159 = ~v_158;
                v_160 = word & v_159;
                v_161 = FloatToBits_ret << ((v_157 & 31u));
                v_162 = v_161 & v_158;
                v_163 = v_160 | v_162;
                cond_4 = v_163;
            } else {
                cond_4 = FloatToBits_ret;
            }
            word_1 = cond_4;
            v_36 = l + 1u;
            word = word_1;
            l = v_36;
        }
        v_164 = v_19 * 4u;
        v_165 = v_164 >> 2u;
        DO.data[v_165] = word;
        break;
    }
    return;
}

