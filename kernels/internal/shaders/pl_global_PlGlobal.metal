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
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 256> gsh;
    thread uint3 PlGlobal_gid = uint3(PlGlobal_gid_in);
    thread uint3 PlGlobal_tid = uint3(PlGlobal_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    bool v_4;
    int cond;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    uint v_9;
    uint v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    bool v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint word;
    bool v_18;
    float cond_1;
    uint word_1;
    bool touched;
    uint l;
    bool v_19;
    uint v_20;
    uint v_21;
    int v_22;
    int v_23;
    int v_24;
    bool v_25;
    uint v_26;
    int v_27;
    bool v_28;
    bool sc;
    bool touched_1;
    uint v_29;
    bool v_30;
    float cond_2;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    float acc;
    uint v_36;
    float acc_1;
    uint i;
    bool v_37;
    uint v_38;
    bool sc_1;
    bool v_39;
    uint TSize_ret;
    bool v_40;
    bool sc_2;
    bool v_41;
    bool v_42;
    bool v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint LoadBits_ret;
    bool v_47;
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
    uint v_70;
    bool v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    float v_75;
    float HalfToFloat_ret;
    bool v_76;
    bool v_77;
    float v_78;
    float v_79;
    float v_80;
    uint v_81;
    uint v_82;
    float v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    float v_89;
    float BitsToFloat_ret;
    bool v_90;
    uint v_91;
    float v_92;
    float v_93;
    uint v_94;
    uint v_95;
    bool v_96;
    uint v_97;
    bool v_98;
    bool sc_3;
    bool v_99;
    bool v_100;
    bool sc_4;
    float acc_2;
    float acc_3;
    float v_101;
    uint v_102;
    float acc_4;
    uint v_103;
    uint s;
    bool v_104;
    bool v_105;
    float v_106;
    uint v_107;
    float v_108;
    bool v_109;
    float cond_3;
    float cond_4;
    float v_110;
    uint v_111;
    bool v_112;
    bool sc_5;
    float v_113;
    float v_114;
    float r;
    uint v_115;
    float v_116;
    float v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    bool v_122;
    uint v_123;
    uint FloatToHalf_ret;
    bool v_124;
    uint v_125;
    bool v_126;
    uint v_127;
    bool v_128;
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
    bool v_140;
    bool sc_6;
    bool v_141;
    uint v_142;
    bool v_143;
    bool sc_7;
    uint v_144;
    uint q;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    bool v_152;
    bool sc_8;
    bool v_153;
    uint v_154;
    bool v_155;
    bool sc_9;
    uint v_156;
    uint q_1;
    uint v_157;
    uint FloatToBits_ret;
    bool v_158;
    uint v_159;
    uint v_160;
    bool v_161;
    uint v_162;
    bool v_163;
    bool sc_10;
    uint v_164;
    uint v_165;
    uint v_166;
    uint FloatToBF16_ret;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    bool v_173;
    uint word_2;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint word_3;
    uint v_182;
    uint v_183;
    bool v_184;
    bool sc_11;
    uint v_185;
    uint v_186;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = PlGlobal_gid;
    v_2 = PlGlobal_tid;
    v_3 = gl.t;
    v_4 = v_3 == 0u;
    if (v_4) {
        cond = 1;
    } else {
        cond = 2;
    }
    v_5 = uint(cond);
    v_6 = v_1.y;
    v_7 = gl.gridX;
    v_8 = v_6 * v_7;
    v_9 = v_1.x;
    v_10 = v_8 + v_9;
    v_11 = gl.ooff;
    v_12 = v_11 / v_5;
    v_13 = v_10 + v_12;
    v_14 = v_5 > 1u;
    if (v_14) {
        v_15 = v_13 * 4u;
        v_16 = v_15 >> 2u;
        v_17 = GO.data[v_16];
        word = v_17;
    } else {
        word = 0u;
    }
    v_18 = v_3 == 1u;
    if (v_18) {
        cond_1 = (-65504.0f);
    } else {
        cond_1 = (-3.4028235e+38f);
    }
    word_1 = word;
    touched = false;
    l = 0u;
    while (true) {
        v_19 = l < v_5;
        if (!(v_19)) {
            break;
        }
        v_20 = v_13 * v_5;
        v_21 = v_20 + l;
        v_22 = int(v_21);
        v_23 = int(v_11);
        v_24 = v_22 - v_23;
        v_25 = v_24 >= 0;
        if (v_25) {
            v_26 = gl.planes;
            v_27 = int(v_26);
            v_28 = v_24 < v_27;
            sc = v_28;
        } else {
            sc = v_25;
        }
        if (sc) {
            touched_1 = true;
        } else {
            touched_1 = touched;
        }
        v_29 = gl.kind;
        v_30 = v_29 == 0u;
        if (v_30) {
            cond_2 = (-3.4028235e+38f);
        } else {
            cond_2 = 0.0f;
        }
        if (sc) {
            v_31 = gl.xoff;
            v_32 = uint(v_24);
            v_33 = gl.size;
            v_34 = v_32 * v_33;
            v_35 = v_31 + v_34;
            if (v_30) {
                acc = as_type<float>(4286578688u);
            } else {
                acc = cond_2;
            }
            v_36 = v_2.x;
            acc_1 = acc;
            i = v_36;
            while (true) {
                v_37 = i < v_33;
                if (!(v_37)) {
                    break;
                }
                v_38 = v_35 + i;
                while (true) {
                    if (v_18) {
                        sc_1 = v_18;
                    } else {
                        v_39 = v_3 == 2u;
                        sc_1 = v_39;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_40 = v_3 == 6u;
                    if (v_40) {
                        sc_2 = v_40;
                    } else {
                        v_41 = v_3 == 7u;
                        sc_2 = v_41;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_42 = v_3 == 5u;
                    if (v_42) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_43 = TSize_ret == 4u;
                    if (v_43) {
                        v_44 = v_38 * 4u;
                        v_45 = v_44 >> 2u;
                        v_46 = GX.data[v_45];
                        LoadBits_ret = v_46;
                        break;
                    }
                    v_47 = TSize_ret == 2u;
                    if (v_47) {
                        v_48 = v_38 >> 1u;
                        v_49 = v_48 * 4u;
                        v_50 = v_49 >> 2u;
                        v_51 = GX.data[v_50];
                        v_52 = v_38 & 1u;
                        v_53 = v_52 * 16u;
                        v_54 = v_53 & 31u;
                        v_55 = v_51 >> ((v_54 & 31u));
                        v_56 = v_55 & 65535u;
                        LoadBits_ret = v_56;
                        break;
                    }
                    v_57 = v_38 >> 2u;
                    v_58 = v_57 * 4u;
                    v_59 = v_58 >> 2u;
                    v_60 = GX.data[v_59];
                    v_61 = v_38 & 3u;
                    v_62 = v_61 * 8u;
                    v_63 = v_62 & 31u;
                    v_64 = v_60 >> ((v_63 & 31u));
                    v_65 = v_64 & 255u;
                    LoadBits_ret = v_65;
                    break;
                }
                while (true) {
                    if (v_18) {
                        while (true) {
                            v_66 = LoadBits_ret & 32768u;
                            v_67 = v_66 << 16u;
                            v_68 = LoadBits_ret >> 10u;
                            v_69 = v_68 & 31u;
                            v_70 = LoadBits_ret & 1023u;
                            v_71 = v_69 == 31u;
                            if (v_71) {
                                v_72 = v_67 | 2139095040u;
                                v_73 = v_70 << 13u;
                                v_74 = v_72 | v_73;
                                v_75 = as_type<float>(v_74);
                                HalfToFloat_ret = v_75;
                                break;
                            }
                            v_76 = v_69 == 0u;
                            if (v_76) {
                                v_77 = v_70 == 0u;
                                if (v_77) {
                                    v_78 = as_type<float>(v_67);
                                    HalfToFloat_ret = v_78;
                                    break;
                                }
                                v_79 = float(v_70);
                                v_80 = v_79 * (5.9604645e-08f);
                                v_81 = as_type<uint>(v_80);
                                v_82 = v_81 | v_67;
                                v_83 = as_type<float>(v_82);
                                HalfToFloat_ret = v_83;
                                break;
                            }
                            v_84 = v_69 + 112u;
                            v_85 = v_84 << 23u;
                            v_86 = v_67 | v_85;
                            v_87 = v_70 << 13u;
                            v_88 = v_86 | v_87;
                            v_89 = as_type<float>(v_88);
                            HalfToFloat_ret = v_89;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_90 = v_3 == 2u;
                    if (v_90) {
                        v_91 = LoadBits_ret << 16u;
                        v_92 = as_type<float>(v_91);
                        BitsToFloat_ret = v_92;
                        break;
                    }
                    v_93 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_93;
                    break;
                }
                if (v_30) {
                    v_94 = as_type<uint>(BitsToFloat_ret);
                    v_95 = v_94 & 2139095040u;
                    v_96 = v_95 == 2139095040u;
                    if (v_96) {
                        v_97 = v_94 & 8388607u;
                        v_98 = v_97 != 0u;
                        sc_3 = v_98;
                    } else {
                        sc_3 = v_96;
                    }
                    v_99 = !sc_3;
                    if (v_99) {
                        v_100 = BitsToFloat_ret > acc_1;
                        sc_4 = v_100;
                    } else {
                        sc_4 = v_99;
                    }
                    if (sc_4) {
                        acc_2 = BitsToFloat_ret;
                    } else {
                        acc_2 = acc_1;
                    }
                    acc_3 = acc_2;
                } else {
                    v_101 = acc_1 + BitsToFloat_ret;
                    acc_3 = v_101;
                }
                v_102 = i + 256u;
                acc_1 = acc_3;
                i = v_102;
            }
            acc_4 = acc_1;
        } else {
            acc_4 = cond_2;
        }
        v_103 = v_2.x;
        gsh[v_103] = acc_4;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_104 = s > 0u;
            if (!(v_104)) {
                break;
            }
            v_105 = v_103 < s;
            if (v_105) {
                v_106 = gsh[v_103];
                v_107 = v_103 + s;
                v_108 = gsh[v_107];
                if (v_30) {
                    v_109 = v_108 > v_106;
                    if (v_109) {
                        cond_3 = v_108;
                    } else {
                        cond_3 = v_106;
                    }
                    cond_4 = cond_3;
                } else {
                    v_110 = v_106 + v_108;
                    cond_4 = v_110;
                }
                gsh[v_103] = cond_4;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_111 = s >> 1u;
            s = v_111;
        }
        v_112 = v_103 == 0u;
        if (v_112) {
            sc_5 = sc;
        } else {
            sc_5 = v_112;
        }
        if (sc_5) {
            v_113 = gsh[0];
            if (v_30) {
                v_114 = max(v_113, cond_1);
                r = v_114;
            } else {
                v_115 = gl.size;
                v_116 = float(v_115);
                v_117 = v_113 / v_116;
                r = v_117;
            }
            while (true) {
                if (v_18) {
                    while (true) {
                        v_118 = as_type<uint>(r);
                        v_119 = v_118 >> 16u;
                        v_120 = v_119 & 32768u;
                        v_121 = v_118 & 2147483647u;
                        v_122 = v_121 > 2139095040u;
                        if (v_122) {
                            v_123 = v_120 | 32256u;
                            FloatToHalf_ret = v_123;
                            break;
                        }
                        v_124 = v_121 >= 1199566848u;
                        if (v_124) {
                            v_125 = v_120 | 31744u;
                            FloatToHalf_ret = v_125;
                            break;
                        }
                        v_126 = v_121 < 855638017u;
                        if (v_126) {
                            FloatToHalf_ret = v_120;
                            break;
                        }
                        v_127 = v_121 >> 23u;
                        v_128 = v_127 < 113u;
                        if (v_128) {
                            v_129 = v_121 & 8388607u;
                            v_130 = v_129 | 8388608u;
                            v_131 = 126u - v_127;
                            v_132 = v_131 & 31u;
                            v_133 = v_130 >> ((v_132 & 31u));
                            v_134 = 1u << ((v_132 & 31u));
                            v_135 = v_134 - 1u;
                            v_136 = v_130 & v_135;
                            v_137 = v_131 - 1u;
                            v_138 = v_137 & 31u;
                            v_139 = 1u << ((v_138 & 31u));
                            v_140 = v_136 > v_139;
                            if (v_140) {
                                sc_6 = v_140;
                            } else {
                                v_141 = v_136 == v_139;
                                if (v_141) {
                                    v_142 = v_133 & 1u;
                                    v_143 = v_142 != 0u;
                                    sc_7 = v_143;
                                } else {
                                    sc_7 = v_141;
                                }
                                sc_6 = sc_7;
                            }
                            if (sc_6) {
                                v_144 = v_133 + 1u;
                                q = v_144;
                            } else {
                                q = v_133;
                            }
                            v_145 = v_120 | q;
                            FloatToHalf_ret = v_145;
                            break;
                        }
                        v_146 = v_121 & 8388607u;
                        v_147 = v_127 - 112u;
                        v_148 = v_147 << 10u;
                        v_149 = v_146 >> 13u;
                        v_150 = v_148 | v_149;
                        v_151 = v_146 & 8191u;
                        v_152 = v_151 > 4096u;
                        if (v_152) {
                            sc_8 = v_152;
                        } else {
                            v_153 = v_151 == 4096u;
                            if (v_153) {
                                v_154 = v_150 & 1u;
                                v_155 = v_154 != 0u;
                                sc_9 = v_155;
                            } else {
                                sc_9 = v_153;
                            }
                            sc_8 = sc_9;
                        }
                        if (sc_8) {
                            v_156 = v_150 + 1u;
                            q_1 = v_156;
                        } else {
                            q_1 = v_150;
                        }
                        v_157 = v_120 | q_1;
                        FloatToHalf_ret = v_157;
                        break;
                    }
                    FloatToBits_ret = FloatToHalf_ret;
                    break;
                }
                v_158 = v_3 == 2u;
                if (v_158) {
                    while (true) {
                        v_159 = as_type<uint>(r);
                        v_160 = v_159 & 2139095040u;
                        v_161 = v_160 == 2139095040u;
                        if (v_161) {
                            v_162 = v_159 & 8388607u;
                            v_163 = v_162 != 0u;
                            sc_10 = v_163;
                        } else {
                            sc_10 = v_161;
                        }
                        if (sc_10) {
                            v_164 = v_159 >> 16u;
                            v_165 = v_164 | 64u;
                            v_166 = v_165 & 65535u;
                            FloatToBF16_ret = v_166;
                            break;
                        }
                        v_167 = v_159 + 32767u;
                        v_168 = v_159 >> 16u;
                        v_169 = v_168 & 1u;
                        v_170 = v_167 + v_169;
                        v_171 = v_170 >> 16u;
                        FloatToBF16_ret = v_171;
                        break;
                    }
                    FloatToBits_ret = FloatToBF16_ret;
                    break;
                }
                v_172 = as_type<uint>(r);
                FloatToBits_ret = v_172;
                break;
            }
            v_173 = v_5 == 1u;
            if (v_173) {
                word_2 = FloatToBits_ret;
            } else {
                v_174 = l * 16u;
                v_175 = v_174 & 31u;
                v_176 = 65535u << ((v_175 & 31u));
                v_177 = ~v_176;
                v_178 = word_1 & v_177;
                v_179 = FloatToBits_ret << ((v_175 & 31u));
                v_180 = v_179 & v_176;
                v_181 = v_178 | v_180;
                word_2 = v_181;
            }
            word_3 = word_2;
        } else {
            word_3 = word_1;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_182 = l + 1u;
        word_1 = word_3;
        touched = touched_1;
        l = v_182;
    }
    v_183 = v_2.x;
    v_184 = v_183 == 0u;
    if (v_184) {
        sc_11 = touched;
    } else {
        sc_11 = v_184;
    }
    if (sc_11) {
        v_185 = v_13 * 4u;
        v_186 = v_185 >> 2u;
        GO.data[v_186] = word_1;
    }
    return;
}

