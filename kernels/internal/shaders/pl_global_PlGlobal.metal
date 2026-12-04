// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct GlobalParams_mem {
    uint planes;
    uint size;
    uint t;
    uint kind;
    uint xoff;
    uint ooff;
    uint gridX;
    uint pad0;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(GlobalParams_mem) == 32, "GlobalParams_mem size");
static_assert(__builtin_offsetof(GlobalParams_mem, planes) == 0, "GlobalParams_mem.planes offset");
static_assert(__builtin_offsetof(GlobalParams_mem, size) == 4, "GlobalParams_mem.size offset");
static_assert(__builtin_offsetof(GlobalParams_mem, t) == 8, "GlobalParams_mem.t offset");
static_assert(__builtin_offsetof(GlobalParams_mem, kind) == 12, "GlobalParams_mem.kind offset");
static_assert(__builtin_offsetof(GlobalParams_mem, xoff) == 16, "GlobalParams_mem.xoff offset");
static_assert(__builtin_offsetof(GlobalParams_mem, ooff) == 20, "GlobalParams_mem.ooff offset");
static_assert(__builtin_offsetof(GlobalParams_mem, gridX) == 24, "GlobalParams_mem.gridX offset");
static_assert(__builtin_offsetof(GlobalParams_mem, pad0) == 28, "GlobalParams_mem.pad0 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void PlGlobal(
    constant GlobalParams_mem& gl [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GO [[buffer(2)]],
    uint3 PlGlobal_gid_in [[threadgroup_position_in_grid]],
    uint3 PlGlobal_tid_in [[thread_position_in_threadgroup]])
{
    threadgroup array<float, 256> gsh;
    thread uint3 PlGlobal_gid = uint3(PlGlobal_gid_in);
    thread uint3 PlGlobal_tid = uint3(PlGlobal_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    bool v_3;
    int cond;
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
    uint v_14;
    uint v_15;
    uint v_16;
    uint word;
    bool v_17;
    float cond_1;
    uint word_1;
    bool touched;
    uint l;
    bool v_18;
    uint v_19;
    uint v_20;
    int v_21;
    int v_22;
    int v_23;
    bool v_24;
    uint v_25;
    int v_26;
    bool v_27;
    bool sc;
    bool touched_1;
    uint v_28;
    bool v_29;
    float cond_2;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    float acc;
    uint v_35;
    float acc_1;
    uint i;
    bool v_36;
    uint v_37;
    bool sc_1;
    bool v_38;
    uint TSize_ret;
    bool v_39;
    bool sc_2;
    bool v_40;
    bool v_41;
    bool v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint LoadBits_ret;
    bool v_46;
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
    uint v_67;
    uint v_68;
    uint v_69;
    bool v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    float v_74;
    float HalfToFloat_ret;
    bool v_75;
    bool v_76;
    float v_77;
    float v_78;
    float v_79;
    uint v_80;
    uint v_81;
    float v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    float v_88;
    float BitsToFloat_ret;
    bool v_89;
    uint v_90;
    float v_91;
    float v_92;
    uint v_93;
    uint v_94;
    bool v_95;
    uint v_96;
    bool v_97;
    bool sc_3;
    bool v_98;
    bool v_99;
    bool sc_4;
    float acc_2;
    float acc_3;
    float v_100;
    uint v_101;
    float acc_4;
    uint v_102;
    uint s;
    bool v_103;
    bool v_104;
    float v_105;
    uint v_106;
    float v_107;
    bool v_108;
    float cond_3;
    float cond_4;
    float v_109;
    uint v_110;
    bool v_111;
    bool sc_5;
    float v_112;
    float v_113;
    float r;
    uint v_114;
    float v_115;
    float v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    bool v_121;
    uint v_122;
    uint FloatToHalf_ret;
    bool v_123;
    uint v_124;
    bool v_125;
    uint v_126;
    bool v_127;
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
    bool v_139;
    bool sc_6;
    bool v_140;
    uint v_141;
    bool v_142;
    bool sc_7;
    uint v_143;
    uint q;
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    bool v_151;
    bool sc_8;
    bool v_152;
    uint v_153;
    bool v_154;
    bool sc_9;
    uint v_155;
    uint q_1;
    uint v_156;
    uint FloatToBits_ret;
    bool v_157;
    uint v_158;
    uint v_159;
    bool v_160;
    uint v_161;
    bool v_162;
    bool sc_10;
    uint v_163;
    uint v_164;
    uint v_165;
    uint FloatToBF16_ret;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    bool v_172;
    uint word_2;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint word_3;
    uint v_181;
    uint v_182;
    bool v_183;
    bool sc_11;
    uint v_184;
    uint v_185;
    v = PlGlobal_gid;
    v_1 = PlGlobal_tid;
    v_2 = gl.t;
    v_3 = v_2 == 0u;
    if (v_3) {
        cond = 1;
    } else {
        cond = 2;
    }
    v_4 = uint(cond);
    v_5 = v.y;
    v_6 = gl.gridX;
    v_7 = v_5 * v_6;
    v_8 = v.x;
    v_9 = v_7 + v_8;
    v_10 = gl.ooff;
    v_11 = v_10 / v_4;
    v_12 = v_9 + v_11;
    v_13 = v_4 > 1u;
    if (v_13) {
        v_14 = v_12 * 4u;
        v_15 = v_14 >> 2u;
        v_16 = GO.data[v_15];
        word = v_16;
    } else {
        word = 0u;
    }
    v_17 = v_2 == 1u;
    if (v_17) {
        cond_1 = (-65504.0f);
    } else {
        cond_1 = (-3.4028235e+38f);
    }
    word_1 = word;
    touched = false;
    l = 0u;
    while (true) {
        v_18 = l < v_4;
        if (!(v_18)) {
            break;
        }
        v_19 = v_12 * v_4;
        v_20 = v_19 + l;
        v_21 = int(v_20);
        v_22 = int(v_10);
        v_23 = v_21 - v_22;
        v_24 = v_23 >= 0;
        if (v_24) {
            v_25 = gl.planes;
            v_26 = int(v_25);
            v_27 = v_23 < v_26;
            sc = v_27;
        } else {
            sc = v_24;
        }
        if (sc) {
            touched_1 = true;
        } else {
            touched_1 = touched;
        }
        v_28 = gl.kind;
        v_29 = v_28 == 0u;
        if (v_29) {
            cond_2 = (-3.4028235e+38f);
        } else {
            cond_2 = 0.0f;
        }
        if (sc) {
            v_30 = gl.xoff;
            v_31 = uint(v_23);
            v_32 = gl.size;
            v_33 = v_31 * v_32;
            v_34 = v_30 + v_33;
            if (v_29) {
                acc = as_type<float>(4286578688u);
            } else {
                acc = cond_2;
            }
            v_35 = v_1.x;
            acc_1 = acc;
            i = v_35;
            while (true) {
                v_36 = i < v_32;
                if (!(v_36)) {
                    break;
                }
                v_37 = v_34 + i;
                while (true) {
                    if (v_17) {
                        sc_1 = v_17;
                    } else {
                        v_38 = v_2 == 2u;
                        sc_1 = v_38;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_39 = v_2 == 6u;
                    if (v_39) {
                        sc_2 = v_39;
                    } else {
                        v_40 = v_2 == 7u;
                        sc_2 = v_40;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_41 = v_2 == 5u;
                    if (v_41) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_42 = TSize_ret == 4u;
                    if (v_42) {
                        v_43 = v_37 * 4u;
                        v_44 = v_43 >> 2u;
                        v_45 = GX.data[v_44];
                        LoadBits_ret = v_45;
                        break;
                    }
                    v_46 = TSize_ret == 2u;
                    if (v_46) {
                        v_47 = v_37 >> 1u;
                        v_48 = v_47 * 4u;
                        v_49 = v_48 >> 2u;
                        v_50 = GX.data[v_49];
                        v_51 = v_37 & 1u;
                        v_52 = v_51 * 16u;
                        v_53 = v_52 & 31u;
                        v_54 = v_50 >> ((v_53 & 31u));
                        v_55 = v_54 & 65535u;
                        LoadBits_ret = v_55;
                        break;
                    }
                    v_56 = v_37 >> 2u;
                    v_57 = v_56 * 4u;
                    v_58 = v_57 >> 2u;
                    v_59 = GX.data[v_58];
                    v_60 = v_37 & 3u;
                    v_61 = v_60 * 8u;
                    v_62 = v_61 & 31u;
                    v_63 = v_59 >> ((v_62 & 31u));
                    v_64 = v_63 & 255u;
                    LoadBits_ret = v_64;
                    break;
                }
                while (true) {
                    if (v_17) {
                        while (true) {
                            v_65 = LoadBits_ret & 32768u;
                            v_66 = v_65 << 16u;
                            v_67 = LoadBits_ret >> 10u;
                            v_68 = v_67 & 31u;
                            v_69 = LoadBits_ret & 1023u;
                            v_70 = v_68 == 31u;
                            if (v_70) {
                                v_71 = v_66 | 2139095040u;
                                v_72 = v_69 << 13u;
                                v_73 = v_71 | v_72;
                                v_74 = as_type<float>(v_73);
                                HalfToFloat_ret = v_74;
                                break;
                            }
                            v_75 = v_68 == 0u;
                            if (v_75) {
                                v_76 = v_69 == 0u;
                                if (v_76) {
                                    v_77 = as_type<float>(v_66);
                                    HalfToFloat_ret = v_77;
                                    break;
                                }
                                v_78 = float(v_69);
                                v_79 = v_78 * (5.9604645e-08f);
                                v_80 = as_type<uint>(v_79);
                                v_81 = v_80 | v_66;
                                v_82 = as_type<float>(v_81);
                                HalfToFloat_ret = v_82;
                                break;
                            }
                            v_83 = v_68 + 112u;
                            v_84 = v_83 << 23u;
                            v_85 = v_66 | v_84;
                            v_86 = v_69 << 13u;
                            v_87 = v_85 | v_86;
                            v_88 = as_type<float>(v_87);
                            HalfToFloat_ret = v_88;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_89 = v_2 == 2u;
                    if (v_89) {
                        v_90 = LoadBits_ret << 16u;
                        v_91 = as_type<float>(v_90);
                        BitsToFloat_ret = v_91;
                        break;
                    }
                    v_92 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_92;
                    break;
                }
                if (v_29) {
                    v_93 = as_type<uint>(BitsToFloat_ret);
                    v_94 = v_93 & 2139095040u;
                    v_95 = v_94 == 2139095040u;
                    if (v_95) {
                        v_96 = v_93 & 8388607u;
                        v_97 = v_96 != 0u;
                        sc_3 = v_97;
                    } else {
                        sc_3 = v_95;
                    }
                    v_98 = !sc_3;
                    if (v_98) {
                        v_99 = BitsToFloat_ret > acc_1;
                        sc_4 = v_99;
                    } else {
                        sc_4 = v_98;
                    }
                    if (sc_4) {
                        acc_2 = BitsToFloat_ret;
                    } else {
                        acc_2 = acc_1;
                    }
                    acc_3 = acc_2;
                } else {
                    v_100 = acc_1 + BitsToFloat_ret;
                    acc_3 = v_100;
                }
                v_101 = i + 256u;
                acc_1 = acc_3;
                i = v_101;
            }
            acc_4 = acc_1;
        } else {
            acc_4 = cond_2;
        }
        v_102 = v_1.x;
        gsh[v_102] = acc_4;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_103 = s > 0u;
            if (!(v_103)) {
                break;
            }
            v_104 = v_102 < s;
            if (v_104) {
                v_105 = gsh[v_102];
                v_106 = v_102 + s;
                v_107 = gsh[v_106];
                if (v_29) {
                    v_108 = v_107 > v_105;
                    if (v_108) {
                        cond_3 = v_107;
                    } else {
                        cond_3 = v_105;
                    }
                    cond_4 = cond_3;
                } else {
                    v_109 = v_105 + v_107;
                    cond_4 = v_109;
                }
                gsh[v_102] = cond_4;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_110 = s >> 1u;
            s = v_110;
        }
        v_111 = v_102 == 0u;
        if (v_111) {
            sc_5 = sc;
        } else {
            sc_5 = v_111;
        }
        if (sc_5) {
            v_112 = gsh[0];
            if (v_29) {
                v_113 = max(v_112, cond_1);
                r = v_113;
            } else {
                v_114 = gl.size;
                v_115 = float(v_114);
                v_116 = v_112 / v_115;
                r = v_116;
            }
            while (true) {
                if (v_17) {
                    while (true) {
                        v_117 = as_type<uint>(r);
                        v_118 = v_117 >> 16u;
                        v_119 = v_118 & 32768u;
                        v_120 = v_117 & 2147483647u;
                        v_121 = v_120 > 2139095040u;
                        if (v_121) {
                            v_122 = v_119 | 32256u;
                            FloatToHalf_ret = v_122;
                            break;
                        }
                        v_123 = v_120 >= 1199566848u;
                        if (v_123) {
                            v_124 = v_119 | 31744u;
                            FloatToHalf_ret = v_124;
                            break;
                        }
                        v_125 = v_120 < 855638017u;
                        if (v_125) {
                            FloatToHalf_ret = v_119;
                            break;
                        }
                        v_126 = v_120 >> 23u;
                        v_127 = v_126 < 113u;
                        if (v_127) {
                            v_128 = v_120 & 8388607u;
                            v_129 = v_128 | 8388608u;
                            v_130 = 126u - v_126;
                            v_131 = v_130 & 31u;
                            v_132 = v_129 >> ((v_131 & 31u));
                            v_133 = 1u << ((v_131 & 31u));
                            v_134 = v_133 - 1u;
                            v_135 = v_129 & v_134;
                            v_136 = v_130 - 1u;
                            v_137 = v_136 & 31u;
                            v_138 = 1u << ((v_137 & 31u));
                            v_139 = v_135 > v_138;
                            if (v_139) {
                                sc_6 = v_139;
                            } else {
                                v_140 = v_135 == v_138;
                                if (v_140) {
                                    v_141 = v_132 & 1u;
                                    v_142 = v_141 != 0u;
                                    sc_7 = v_142;
                                } else {
                                    sc_7 = v_140;
                                }
                                sc_6 = sc_7;
                            }
                            if (sc_6) {
                                v_143 = v_132 + 1u;
                                q = v_143;
                            } else {
                                q = v_132;
                            }
                            v_144 = v_119 | q;
                            FloatToHalf_ret = v_144;
                            break;
                        }
                        v_145 = v_120 & 8388607u;
                        v_146 = v_126 - 112u;
                        v_147 = v_146 << 10u;
                        v_148 = v_145 >> 13u;
                        v_149 = v_147 | v_148;
                        v_150 = v_145 & 8191u;
                        v_151 = v_150 > 4096u;
                        if (v_151) {
                            sc_8 = v_151;
                        } else {
                            v_152 = v_150 == 4096u;
                            if (v_152) {
                                v_153 = v_149 & 1u;
                                v_154 = v_153 != 0u;
                                sc_9 = v_154;
                            } else {
                                sc_9 = v_152;
                            }
                            sc_8 = sc_9;
                        }
                        if (sc_8) {
                            v_155 = v_149 + 1u;
                            q_1 = v_155;
                        } else {
                            q_1 = v_149;
                        }
                        v_156 = v_119 | q_1;
                        FloatToHalf_ret = v_156;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_157 = v_2 == 2u;
                if (v_157) {
                    while (true) {
                        v_158 = as_type<uint>(r);
                        v_159 = v_158 & 2139095040u;
                        v_160 = v_159 == 2139095040u;
                        if (v_160) {
                            v_161 = v_158 & 8388607u;
                            v_162 = v_161 != 0u;
                            sc_10 = v_162;
                        } else {
                            sc_10 = v_160;
                        }
                        if (sc_10) {
                            v_163 = v_158 >> 16u;
                            v_164 = v_163 | 64u;
                            v_165 = v_164 & 65535u;
                            FloatToBF16_ret = v_165;
                            break;
                        }
                        v_166 = v_158 + 32767u;
                        v_167 = v_158 >> 16u;
                        v_168 = v_167 & 1u;
                        v_169 = v_166 + v_168;
                        v_170 = v_169 >> 16u;
                        FloatToBF16_ret = v_170;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_171 = as_type<uint>(r);
                FloatToBits_ret = v_171;
                break;
            }
            v_172 = v_4 == 1u;
            if (v_172) {
                word_2 = FloatToBits_ret;
            } else {
                v_173 = l * 16u;
                v_174 = v_173 & 31u;
                v_175 = 65535u << ((v_174 & 31u));
                v_176 = ~v_175;
                v_177 = word_1 & v_176;
                v_178 = FloatToBits_ret << ((v_174 & 31u));
                v_179 = v_178 & v_175;
                v_180 = v_177 | v_179;
                word_2 = v_180;
            }
            word_3 = word_2;
        } else {
            word_3 = word_1;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_181 = l + 1u;
        word_1 = word_3;
        touched = touched_1;
        l = v_181;
    }
    v_182 = v_1.x;
    v_183 = v_182 == 0u;
    if (v_183) {
        sc_11 = touched;
    } else {
        sc_11 = v_183;
    }
    if (sc_11) {
        v_184 = v_12 * 4u;
        v_185 = v_184 >> 2u;
        GO.data[v_185] = word_1;
    }
    return;
}

