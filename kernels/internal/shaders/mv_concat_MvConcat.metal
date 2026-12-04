// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ConcatParams_mem {
    uint n;
    uint ooff;
    uint sz;
    uint gridX;
    uint inner;
    uint axisTotal;
    uint count;
    uint pad0;
    uint a0[4];
    uint len[4];
    uint off[4];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ConcatParams_mem) == 80, "ConcatParams_mem size");
static_assert(__builtin_offsetof(ConcatParams_mem, n) == 0, "ConcatParams_mem.n offset");
static_assert(__builtin_offsetof(ConcatParams_mem, ooff) == 4, "ConcatParams_mem.ooff offset");
static_assert(__builtin_offsetof(ConcatParams_mem, sz) == 8, "ConcatParams_mem.sz offset");
static_assert(__builtin_offsetof(ConcatParams_mem, gridX) == 12, "ConcatParams_mem.gridX offset");
static_assert(__builtin_offsetof(ConcatParams_mem, inner) == 16, "ConcatParams_mem.inner offset");
static_assert(__builtin_offsetof(ConcatParams_mem, axisTotal) == 20, "ConcatParams_mem.axisTotal offset");
static_assert(__builtin_offsetof(ConcatParams_mem, count) == 24, "ConcatParams_mem.count offset");
static_assert(__builtin_offsetof(ConcatParams_mem, pad0) == 28, "ConcatParams_mem.pad0 offset");
static_assert(__builtin_offsetof(ConcatParams_mem, a0) == 32, "ConcatParams_mem.a0 offset");
static_assert(__builtin_offsetof(ConcatParams_mem, len) == 48, "ConcatParams_mem.len offset");
static_assert(__builtin_offsetof(ConcatParams_mem, off) == 64, "ConcatParams_mem.off offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void MvConcat(
    constant ConcatParams_mem& kp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& K0 [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& K1 [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& K2 [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& K3 [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& KO [[buffer(5)]],
    uint3 MvConcat_gid_in [[threadgroup_position_in_grid]],
    uint3 MvConcat_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 MvConcat_gid = uint3(MvConcat_gid_in);
    thread uint3 MvConcat_tid = uint3(MvConcat_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    bool v_4;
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
    uint v_18;
    uint v_19;
    uint v_20;
    uint q;
    uint j;
    uint idx;
    bool v_21;
    uint v_22;
    bool v_23;
    uint t;
    uint v_24;
    bool v_25;
    bool sc;
    uint t_1;
    uint v_26;
    uint t_2;
    uint v_27;
    uint v_28;
    bool v_29;
    bool sc_1;
    uint t_3;
    uint v_30;
    uint t_4;
    uint v_31;
    uint v_32;
    uint t_5;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint j_1;
    uint idx_1;
    uint v_39;
    bool v_40;
    uint v_41;
    uint v_42;
    bool v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint LoadIn64_ret_lo;
    uint LoadIn64_ret_hi;
    bool v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    bool v_57;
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
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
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
    bool v_89;
    bool v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint cond;
    uint word;
    bool any0;
    uint l;
    bool v_94;
    uint v_95;
    int v_96;
    int v_97;
    int v_98;
    bool v_99;
    bool sc_2;
    int v_100;
    bool v_101;
    uint word_1;
    bool any0_1;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint q_1;
    uint j_2;
    uint idx_2;
    bool v_110;
    uint v_111;
    bool v_112;
    uint t_6;
    uint v_113;
    bool v_114;
    bool sc_3;
    uint t_7;
    uint v_115;
    uint t_8;
    uint v_116;
    uint v_117;
    bool v_118;
    bool sc_4;
    uint t_9;
    uint v_119;
    uint t_10;
    uint v_120;
    uint v_121;
    uint t_11;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint j_3;
    uint idx_3;
    uint v_128;
    bool v_129;
    uint LoadIn_ret;
    bool v_130;
    bool v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint LoadBits_ret;
    bool v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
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
    bool v_154;
    bool v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint LoadBits_ret_1;
    bool v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    bool v_178;
    bool v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint LoadBits_ret_2;
    bool v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    bool v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    uint LoadBits_ret_3;
    bool v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    bool v_227;
    uint cond_1;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint cond_2;
    bool sc_5;
    uint v_235;
    uint v_236;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = MvConcat_gid;
    v_2 = MvConcat_tid;
    while (true) {
        v_3 = kp.sz;
        v_4 = v_3 == 8u;
        if (v_4) {
            v_5 = kp.gridX;
            v_6 = v_1.y;
            v_7 = v_6 * v_5;
            v_8 = v_1.x;
            v_9 = v_7 + v_8;
            v_10 = v_9 * 256u;
            v_11 = v_2.x;
            v_12 = v_10 + v_11;
            v_13 = kp.n;
            v_14 = v_12 >= v_13;
            if (v_14) {
                break;
            }
            v_15 = kp.inner;
            v_16 = v_12 % v_15;
            v_17 = v_12 / v_15;
            v_18 = kp.axisTotal;
            v_19 = v_17 % v_18;
            v_20 = v_17 / v_18;
            q = 0u;
            j = 4u;
            idx = 0u;
            while (true) {
                v_21 = q < 4u;
                if (!(v_21)) {
                    break;
                }
                v_22 = kp.count;
                v_23 = q < v_22;
                if (v_23) {
                    t = q;
                    v_24 = kp.a0[t];
                    v_25 = v_19 >= v_24;
                    sc = v_25;
                } else {
                    sc = v_23;
                }
                if (sc) {
                    t_1 = q;
                    v_26 = kp.a0[t_1];
                    t_2 = q;
                    v_27 = kp.len[t_2];
                    v_28 = v_26 + v_27;
                    v_29 = v_19 < v_28;
                    sc_1 = v_29;
                } else {
                    sc_1 = sc;
                }
                if (sc_1) {
                    t_3 = q;
                    v_30 = kp.off[t_3];
                    t_4 = q;
                    v_31 = kp.len[t_4];
                    v_32 = v_20 * v_31;
                    t_5 = q;
                    v_33 = kp.a0[t_5];
                    v_34 = v_19 - v_33;
                    v_35 = v_32 + v_34;
                    v_36 = v_35 * v_15;
                    v_37 = v_30 + v_36;
                    v_38 = v_37 + v_16;
                    j_1 = q;
                    idx_1 = v_38;
                } else {
                    j_1 = j;
                    idx_1 = idx;
                }
                v_39 = q + 1u;
                q = v_39;
                j = j_1;
                idx = idx_1;
            }
            v_40 = j < 4u;
            if (v_40) {
                v_41 = kp.ooff;
                v_42 = v_41 + v_12;
                while (true) {
                    v_43 = j == 0u;
                    if (v_43) {
                        v_44 = idx * 8u;
                        v_45 = v_44 >> 2u;
                        v_46 = K0.data[v_45];
                        v_47 = v_44 + 4u;
                        v_48 = v_47 >> 2u;
                        v_49 = K0.data[v_48];
                        LoadIn64_ret_lo = v_46;
                        LoadIn64_ret_hi = v_49;
                        break;
                    }
                    v_50 = j == 1u;
                    if (v_50) {
                        v_51 = idx * 8u;
                        v_52 = v_51 >> 2u;
                        v_53 = K1.data[v_52];
                        v_54 = v_51 + 4u;
                        v_55 = v_54 >> 2u;
                        v_56 = K1.data[v_55];
                        LoadIn64_ret_lo = v_53;
                        LoadIn64_ret_hi = v_56;
                        break;
                    }
                    v_57 = j == 2u;
                    if (v_57) {
                        v_58 = idx * 8u;
                        v_59 = v_58 >> 2u;
                        v_60 = K2.data[v_59];
                        v_61 = v_58 + 4u;
                        v_62 = v_61 >> 2u;
                        v_63 = K2.data[v_62];
                        LoadIn64_ret_lo = v_60;
                        LoadIn64_ret_hi = v_63;
                        break;
                    }
                    v_64 = idx * 8u;
                    v_65 = v_64 >> 2u;
                    v_66 = K3.data[v_65];
                    v_67 = v_64 + 4u;
                    v_68 = v_67 >> 2u;
                    v_69 = K3.data[v_68];
                    LoadIn64_ret_lo = v_66;
                    LoadIn64_ret_hi = v_69;
                    break;
                }
                v_70 = v_42 * 8u;
                v_71 = v_70 >> 2u;
                KO.data[v_71] = LoadIn64_ret_lo;
                v_72 = v_70 + 4u;
                v_73 = v_72 >> 2u;
                KO.data[v_73] = LoadIn64_ret_hi;
            }
            break;
        }
        v_74 = 4u / v_3;
        v_75 = kp.gridX;
        v_76 = v_1.y;
        v_77 = v_76 * v_75;
        v_78 = v_1.x;
        v_79 = v_77 + v_78;
        v_80 = v_79 * 256u;
        v_81 = v_2.x;
        v_82 = v_80 + v_81;
        v_83 = kp.ooff;
        v_84 = v_83 / v_74;
        v_85 = v_82 + v_84;
        v_86 = v_85 * v_74;
        v_87 = kp.n;
        v_88 = v_83 + v_87;
        v_89 = v_86 >= v_88;
        if (v_89) {
            break;
        }
        v_90 = v_74 > 1u;
        if (v_90) {
            v_91 = v_85 * 4u;
            v_92 = v_91 >> 2u;
            v_93 = KO.data[v_92];
            cond = v_93;
        } else {
            cond = 0u;
        }
        word = cond;
        any0 = false;
        l = 0u;
        while (true) {
            v_94 = l < v_74;
            if (!(v_94)) {
                break;
            }
            v_95 = v_86 + l;
            v_96 = int(v_95);
            v_97 = int(v_83);
            v_98 = v_96 - v_97;
            v_99 = v_98 < 0;
            if (v_99) {
                sc_2 = v_99;
            } else {
                v_100 = int(v_87);
                v_101 = v_98 >= v_100;
                sc_2 = v_101;
            }
            if (sc_2) {
                word_1 = word;
                any0_1 = any0;
                v_102 = l + 1u;
                word = word_1;
                any0 = any0_1;
                l = v_102;
                continue;
            }
            v_103 = uint(v_98);
            v_104 = kp.inner;
            v_105 = v_103 % v_104;
            v_106 = v_103 / v_104;
            v_107 = kp.axisTotal;
            v_108 = v_106 % v_107;
            v_109 = v_106 / v_107;
            q_1 = 0u;
            j_2 = 4u;
            idx_2 = 0u;
            while (true) {
                v_110 = q_1 < 4u;
                if (!(v_110)) {
                    break;
                }
                v_111 = kp.count;
                v_112 = q_1 < v_111;
                if (v_112) {
                    t_6 = q_1;
                    v_113 = kp.a0[t_6];
                    v_114 = v_108 >= v_113;
                    sc_3 = v_114;
                } else {
                    sc_3 = v_112;
                }
                if (sc_3) {
                    t_7 = q_1;
                    v_115 = kp.a0[t_7];
                    t_8 = q_1;
                    v_116 = kp.len[t_8];
                    v_117 = v_115 + v_116;
                    v_118 = v_108 < v_117;
                    sc_4 = v_118;
                } else {
                    sc_4 = sc_3;
                }
                if (sc_4) {
                    t_9 = q_1;
                    v_119 = kp.off[t_9];
                    t_10 = q_1;
                    v_120 = kp.len[t_10];
                    v_121 = v_109 * v_120;
                    t_11 = q_1;
                    v_122 = kp.a0[t_11];
                    v_123 = v_108 - v_122;
                    v_124 = v_121 + v_123;
                    v_125 = v_124 * v_104;
                    v_126 = v_119 + v_125;
                    v_127 = v_126 + v_105;
                    j_3 = q_1;
                    idx_3 = v_127;
                } else {
                    j_3 = j_2;
                    idx_3 = idx_2;
                }
                v_128 = q_1 + 1u;
                q_1 = v_128;
                j_2 = j_3;
                idx_2 = idx_3;
            }
            v_129 = j_2 >= 4u;
            if (v_129) {
                word_1 = word;
                any0_1 = any0;
                v_102 = l + 1u;
                word = word_1;
                any0 = any0_1;
                l = v_102;
                continue;
            }
            while (true) {
                if (v_4) {
                    LoadIn_ret = 0u;
                    break;
                }
                v_130 = j_2 == 0u;
                if (v_130) {
                    while (true) {
                        v_131 = v_3 == 4u;
                        if (v_131) {
                            v_132 = idx_2 * 4u;
                            v_133 = v_132 >> 2u;
                            v_134 = K0.data[v_133];
                            LoadBits_ret = v_134;
                            break;
                        }
                        v_135 = v_3 == 2u;
                        if (v_135) {
                            v_136 = idx_2 >> 1u;
                            v_137 = v_136 * 4u;
                            v_138 = v_137 >> 2u;
                            v_139 = K0.data[v_138];
                            v_140 = idx_2 & 1u;
                            v_141 = v_140 * 16u;
                            v_142 = v_141 & 31u;
                            v_143 = v_139 >> ((v_142 & 31u));
                            v_144 = v_143 & 65535u;
                            LoadBits_ret = v_144;
                            break;
                        }
                        v_145 = idx_2 >> 2u;
                        v_146 = v_145 * 4u;
                        v_147 = v_146 >> 2u;
                        v_148 = K0.data[v_147];
                        v_149 = idx_2 & 3u;
                        v_150 = v_149 * 8u;
                        v_151 = v_150 & 31u;
                        v_152 = v_148 >> ((v_151 & 31u));
                        v_153 = v_152 & 255u;
                        LoadBits_ret = v_153;
                        break;
                    }
                    LoadIn_ret = LoadBits_ret;
                    break;
                }
                v_154 = j_2 == 1u;
                if (v_154) {
                    while (true) {
                        v_155 = v_3 == 4u;
                        if (v_155) {
                            v_156 = idx_2 * 4u;
                            v_157 = v_156 >> 2u;
                            v_158 = K1.data[v_157];
                            LoadBits_ret_1 = v_158;
                            break;
                        }
                        v_159 = v_3 == 2u;
                        if (v_159) {
                            v_160 = idx_2 >> 1u;
                            v_161 = v_160 * 4u;
                            v_162 = v_161 >> 2u;
                            v_163 = K1.data[v_162];
                            v_164 = idx_2 & 1u;
                            v_165 = v_164 * 16u;
                            v_166 = v_165 & 31u;
                            v_167 = v_163 >> ((v_166 & 31u));
                            v_168 = v_167 & 65535u;
                            LoadBits_ret_1 = v_168;
                            break;
                        }
                        v_169 = idx_2 >> 2u;
                        v_170 = v_169 * 4u;
                        v_171 = v_170 >> 2u;
                        v_172 = K1.data[v_171];
                        v_173 = idx_2 & 3u;
                        v_174 = v_173 * 8u;
                        v_175 = v_174 & 31u;
                        v_176 = v_172 >> ((v_175 & 31u));
                        v_177 = v_176 & 255u;
                        LoadBits_ret_1 = v_177;
                        break;
                    }
                    LoadIn_ret = LoadBits_ret_1;
                    break;
                }
                v_178 = j_2 == 2u;
                if (v_178) {
                    while (true) {
                        v_179 = v_3 == 4u;
                        if (v_179) {
                            v_180 = idx_2 * 4u;
                            v_181 = v_180 >> 2u;
                            v_182 = K2.data[v_181];
                            LoadBits_ret_2 = v_182;
                            break;
                        }
                        v_183 = v_3 == 2u;
                        if (v_183) {
                            v_184 = idx_2 >> 1u;
                            v_185 = v_184 * 4u;
                            v_186 = v_185 >> 2u;
                            v_187 = K2.data[v_186];
                            v_188 = idx_2 & 1u;
                            v_189 = v_188 * 16u;
                            v_190 = v_189 & 31u;
                            v_191 = v_187 >> ((v_190 & 31u));
                            v_192 = v_191 & 65535u;
                            LoadBits_ret_2 = v_192;
                            break;
                        }
                        v_193 = idx_2 >> 2u;
                        v_194 = v_193 * 4u;
                        v_195 = v_194 >> 2u;
                        v_196 = K2.data[v_195];
                        v_197 = idx_2 & 3u;
                        v_198 = v_197 * 8u;
                        v_199 = v_198 & 31u;
                        v_200 = v_196 >> ((v_199 & 31u));
                        v_201 = v_200 & 255u;
                        LoadBits_ret_2 = v_201;
                        break;
                    }
                    LoadIn_ret = LoadBits_ret_2;
                    break;
                }
                while (true) {
                    v_202 = v_3 == 4u;
                    if (v_202) {
                        v_203 = idx_2 * 4u;
                        v_204 = v_203 >> 2u;
                        v_205 = K3.data[v_204];
                        LoadBits_ret_3 = v_205;
                        break;
                    }
                    v_206 = v_3 == 2u;
                    if (v_206) {
                        v_207 = idx_2 >> 1u;
                        v_208 = v_207 * 4u;
                        v_209 = v_208 >> 2u;
                        v_210 = K3.data[v_209];
                        v_211 = idx_2 & 1u;
                        v_212 = v_211 * 16u;
                        v_213 = v_212 & 31u;
                        v_214 = v_210 >> ((v_213 & 31u));
                        v_215 = v_214 & 65535u;
                        LoadBits_ret_3 = v_215;
                        break;
                    }
                    v_216 = idx_2 >> 2u;
                    v_217 = v_216 * 4u;
                    v_218 = v_217 >> 2u;
                    v_219 = K3.data[v_218];
                    v_220 = idx_2 & 3u;
                    v_221 = v_220 * 8u;
                    v_222 = v_221 & 31u;
                    v_223 = v_219 >> ((v_222 & 31u));
                    v_224 = v_223 & 255u;
                    LoadBits_ret_3 = v_224;
                    break;
                }
                LoadIn_ret = LoadBits_ret_3;
                break;
            }
            if (v_90) {
                v_225 = v_3 * 8u;
                v_226 = l * v_225;
                v_227 = v_3 == 2u;
                if (v_227) {
                    cond_1 = 65535u;
                } else {
                    cond_1 = 255u;
                }
                v_228 = v_226 & 31u;
                v_229 = cond_1 << ((v_228 & 31u));
                v_230 = ~v_229;
                v_231 = word & v_230;
                v_232 = LoadIn_ret << ((v_228 & 31u));
                v_233 = v_232 & v_229;
                v_234 = v_231 | v_233;
                cond_2 = v_234;
            } else {
                cond_2 = LoadIn_ret;
            }
            word_1 = cond_2;
            any0_1 = true;
            v_102 = l + 1u;
            word = word_1;
            any0 = any0_1;
            l = v_102;
        }
        if (any0) {
            sc_5 = any0;
        } else {
            sc_5 = v_90;
        }
        if (sc_5) {
            v_235 = v_85 * 4u;
            v_236 = v_235 >> 2u;
            KO.data[v_236] = word;
        }
        break;
    }
    return;
}

