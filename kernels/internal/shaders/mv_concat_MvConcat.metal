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
    thread uint3 MvConcat_gid = uint3(MvConcat_gid_in);
    thread uint3 MvConcat_tid = uint3(MvConcat_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    bool v_3;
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
    uint v_17;
    uint v_18;
    uint v_19;
    uint q;
    uint j;
    uint idx;
    bool v_20;
    uint v_21;
    bool v_22;
    uint t;
    uint v_23;
    bool v_24;
    bool sc;
    uint t_1;
    uint v_25;
    uint t_2;
    uint v_26;
    uint v_27;
    bool v_28;
    bool sc_1;
    uint t_3;
    uint v_29;
    uint t_4;
    uint v_30;
    uint v_31;
    uint t_5;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint j_1;
    uint idx_1;
    uint v_38;
    bool v_39;
    uint v_40;
    uint v_41;
    bool v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint LoadIn64_ret_lo;
    uint LoadIn64_ret_hi;
    bool v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    bool v_56;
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
    bool v_88;
    bool v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint cond;
    uint word;
    bool any0;
    uint l;
    bool v_93;
    uint v_94;
    int v_95;
    int v_96;
    int v_97;
    bool v_98;
    bool sc_2;
    int v_99;
    bool v_100;
    uint word_1;
    bool any0_1;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint q_1;
    uint j_2;
    uint idx_2;
    bool v_109;
    uint v_110;
    bool v_111;
    uint t_6;
    uint v_112;
    bool v_113;
    bool sc_3;
    uint t_7;
    uint v_114;
    uint t_8;
    uint v_115;
    uint v_116;
    bool v_117;
    bool sc_4;
    uint t_9;
    uint v_118;
    uint t_10;
    uint v_119;
    uint v_120;
    uint t_11;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint j_3;
    uint idx_3;
    uint v_127;
    bool v_128;
    uint LoadIn_ret;
    bool v_129;
    bool v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint LoadBits_ret;
    bool v_134;
    uint v_135;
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
    bool v_153;
    bool v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint LoadBits_ret_1;
    bool v_158;
    uint v_159;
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
    bool v_177;
    bool v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint LoadBits_ret_2;
    bool v_182;
    uint v_183;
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
    bool v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint LoadBits_ret_3;
    bool v_205;
    uint v_206;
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
    bool v_226;
    uint cond_1;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint cond_2;
    bool sc_5;
    uint v_234;
    uint v_235;
    v = MvConcat_gid;
    v_1 = MvConcat_tid;
    while (true) {
        v_2 = kp.sz;
        v_3 = v_2 == 8u;
        if (v_3) {
            v_4 = kp.gridX;
            v_5 = v.y;
            v_6 = v_5 * v_4;
            v_7 = v.x;
            v_8 = v_6 + v_7;
            v_9 = v_8 * 256u;
            v_10 = v_1.x;
            v_11 = v_9 + v_10;
            v_12 = kp.n;
            v_13 = v_11 >= v_12;
            if (v_13) {
                break;
            }
            v_14 = kp.inner;
            v_15 = v_11 % v_14;
            v_16 = v_11 / v_14;
            v_17 = kp.axisTotal;
            v_18 = v_16 % v_17;
            v_19 = v_16 / v_17;
            q = 0u;
            j = 4u;
            idx = 0u;
            while (true) {
                v_20 = q < 4u;
                if (!(v_20)) {
                    break;
                }
                v_21 = kp.count;
                v_22 = q < v_21;
                if (v_22) {
                    t = q;
                    v_23 = kp.a0[t];
                    v_24 = v_18 >= v_23;
                    sc = v_24;
                } else {
                    sc = v_22;
                }
                if (sc) {
                    t_1 = q;
                    v_25 = kp.a0[t_1];
                    t_2 = q;
                    v_26 = kp.len[t_2];
                    v_27 = v_25 + v_26;
                    v_28 = v_18 < v_27;
                    sc_1 = v_28;
                } else {
                    sc_1 = sc;
                }
                if (sc_1) {
                    t_3 = q;
                    v_29 = kp.off[t_3];
                    t_4 = q;
                    v_30 = kp.len[t_4];
                    v_31 = v_19 * v_30;
                    t_5 = q;
                    v_32 = kp.a0[t_5];
                    v_33 = v_18 - v_32;
                    v_34 = v_31 + v_33;
                    v_35 = v_34 * v_14;
                    v_36 = v_29 + v_35;
                    v_37 = v_36 + v_15;
                    j_1 = q;
                    idx_1 = v_37;
                } else {
                    j_1 = j;
                    idx_1 = idx;
                }
                v_38 = q + 1u;
                q = v_38;
                j = j_1;
                idx = idx_1;
            }
            v_39 = j < 4u;
            if (v_39) {
                v_40 = kp.ooff;
                v_41 = v_40 + v_11;
                while (true) {
                    v_42 = j == 0u;
                    if (v_42) {
                        v_43 = idx * 8u;
                        v_44 = v_43 >> 2u;
                        v_45 = K0.data[v_44];
                        v_46 = v_43 + 4u;
                        v_47 = v_46 >> 2u;
                        v_48 = K0.data[v_47];
                        LoadIn64_ret_lo = v_45;
                        LoadIn64_ret_hi = v_48;
                        break;
                    }
                    v_49 = j == 1u;
                    if (v_49) {
                        v_50 = idx * 8u;
                        v_51 = v_50 >> 2u;
                        v_52 = K1.data[v_51];
                        v_53 = v_50 + 4u;
                        v_54 = v_53 >> 2u;
                        v_55 = K1.data[v_54];
                        LoadIn64_ret_lo = v_52;
                        LoadIn64_ret_hi = v_55;
                        break;
                    }
                    v_56 = j == 2u;
                    if (v_56) {
                        v_57 = idx * 8u;
                        v_58 = v_57 >> 2u;
                        v_59 = K2.data[v_58];
                        v_60 = v_57 + 4u;
                        v_61 = v_60 >> 2u;
                        v_62 = K2.data[v_61];
                        LoadIn64_ret_lo = v_59;
                        LoadIn64_ret_hi = v_62;
                        break;
                    }
                    v_63 = idx * 8u;
                    v_64 = v_63 >> 2u;
                    v_65 = K3.data[v_64];
                    v_66 = v_63 + 4u;
                    v_67 = v_66 >> 2u;
                    v_68 = K3.data[v_67];
                    LoadIn64_ret_lo = v_65;
                    LoadIn64_ret_hi = v_68;
                    break;
                }
                v_69 = v_41 * 8u;
                v_70 = v_69 >> 2u;
                KO.data[v_70] = LoadIn64_ret_lo;
                v_71 = v_69 + 4u;
                v_72 = v_71 >> 2u;
                KO.data[v_72] = LoadIn64_ret_hi;
            }
            break;
        }
        v_73 = 4u / v_2;
        v_74 = kp.gridX;
        v_75 = v.y;
        v_76 = v_75 * v_74;
        v_77 = v.x;
        v_78 = v_76 + v_77;
        v_79 = v_78 * 256u;
        v_80 = v_1.x;
        v_81 = v_79 + v_80;
        v_82 = kp.ooff;
        v_83 = v_82 / v_73;
        v_84 = v_81 + v_83;
        v_85 = v_84 * v_73;
        v_86 = kp.n;
        v_87 = v_82 + v_86;
        v_88 = v_85 >= v_87;
        if (v_88) {
            break;
        }
        v_89 = v_73 > 1u;
        if (v_89) {
            v_90 = v_84 * 4u;
            v_91 = v_90 >> 2u;
            v_92 = KO.data[v_91];
            cond = v_92;
        } else {
            cond = 0u;
        }
        word = cond;
        any0 = false;
        l = 0u;
        while (true) {
            v_93 = l < v_73;
            if (!(v_93)) {
                break;
            }
            v_94 = v_85 + l;
            v_95 = int(v_94);
            v_96 = int(v_82);
            v_97 = v_95 - v_96;
            v_98 = v_97 < 0;
            if (v_98) {
                sc_2 = v_98;
            } else {
                v_99 = int(v_86);
                v_100 = v_97 >= v_99;
                sc_2 = v_100;
            }
            if (sc_2) {
                word_1 = word;
                any0_1 = any0;
                v_101 = l + 1u;
                word = word_1;
                any0 = any0_1;
                l = v_101;
                continue;
            }
            v_102 = uint(v_97);
            v_103 = kp.inner;
            v_104 = v_102 % v_103;
            v_105 = v_102 / v_103;
            v_106 = kp.axisTotal;
            v_107 = v_105 % v_106;
            v_108 = v_105 / v_106;
            q_1 = 0u;
            j_2 = 4u;
            idx_2 = 0u;
            while (true) {
                v_109 = q_1 < 4u;
                if (!(v_109)) {
                    break;
                }
                v_110 = kp.count;
                v_111 = q_1 < v_110;
                if (v_111) {
                    t_6 = q_1;
                    v_112 = kp.a0[t_6];
                    v_113 = v_107 >= v_112;
                    sc_3 = v_113;
                } else {
                    sc_3 = v_111;
                }
                if (sc_3) {
                    t_7 = q_1;
                    v_114 = kp.a0[t_7];
                    t_8 = q_1;
                    v_115 = kp.len[t_8];
                    v_116 = v_114 + v_115;
                    v_117 = v_107 < v_116;
                    sc_4 = v_117;
                } else {
                    sc_4 = sc_3;
                }
                if (sc_4) {
                    t_9 = q_1;
                    v_118 = kp.off[t_9];
                    t_10 = q_1;
                    v_119 = kp.len[t_10];
                    v_120 = v_108 * v_119;
                    t_11 = q_1;
                    v_121 = kp.a0[t_11];
                    v_122 = v_107 - v_121;
                    v_123 = v_120 + v_122;
                    v_124 = v_123 * v_103;
                    v_125 = v_118 + v_124;
                    v_126 = v_125 + v_104;
                    j_3 = q_1;
                    idx_3 = v_126;
                } else {
                    j_3 = j_2;
                    idx_3 = idx_2;
                }
                v_127 = q_1 + 1u;
                q_1 = v_127;
                j_2 = j_3;
                idx_2 = idx_3;
            }
            v_128 = j_2 >= 4u;
            if (v_128) {
                word_1 = word;
                any0_1 = any0;
                v_101 = l + 1u;
                word = word_1;
                any0 = any0_1;
                l = v_101;
                continue;
            }
            while (true) {
                if (v_3) {
                    LoadIn_ret = 0u;
                    break;
                }
                v_129 = j_2 == 0u;
                if (v_129) {
                    while (true) {
                        v_130 = v_2 == 4u;
                        if (v_130) {
                            v_131 = idx_2 * 4u;
                            v_132 = v_131 >> 2u;
                            v_133 = K0.data[v_132];
                            LoadBits_ret = v_133;
                            break;
                        }
                        v_134 = v_2 == 2u;
                        if (v_134) {
                            v_135 = idx_2 >> 1u;
                            v_136 = v_135 * 4u;
                            v_137 = v_136 >> 2u;
                            v_138 = K0.data[v_137];
                            v_139 = idx_2 & 1u;
                            v_140 = v_139 * 16u;
                            v_141 = v_140 & 31u;
                            v_142 = v_138 >> ((v_141 & 31u));
                            v_143 = v_142 & 65535u;
                            LoadBits_ret = v_143;
                            break;
                        }
                        v_144 = idx_2 >> 2u;
                        v_145 = v_144 * 4u;
                        v_146 = v_145 >> 2u;
                        v_147 = K0.data[v_146];
                        v_148 = idx_2 & 3u;
                        v_149 = v_148 * 8u;
                        v_150 = v_149 & 31u;
                        v_151 = v_147 >> ((v_150 & 31u));
                        v_152 = v_151 & 255u;
                        LoadBits_ret = v_152;
                        break;
                    }
                    LoadIn_ret = LoadBits_ret;
                    break;
                }
                v_153 = j_2 == 1u;
                if (v_153) {
                    while (true) {
                        v_154 = v_2 == 4u;
                        if (v_154) {
                            v_155 = idx_2 * 4u;
                            v_156 = v_155 >> 2u;
                            v_157 = K1.data[v_156];
                            LoadBits_ret_1 = v_157;
                            break;
                        }
                        v_158 = v_2 == 2u;
                        if (v_158) {
                            v_159 = idx_2 >> 1u;
                            v_160 = v_159 * 4u;
                            v_161 = v_160 >> 2u;
                            v_162 = K1.data[v_161];
                            v_163 = idx_2 & 1u;
                            v_164 = v_163 * 16u;
                            v_165 = v_164 & 31u;
                            v_166 = v_162 >> ((v_165 & 31u));
                            v_167 = v_166 & 65535u;
                            LoadBits_ret_1 = v_167;
                            break;
                        }
                        v_168 = idx_2 >> 2u;
                        v_169 = v_168 * 4u;
                        v_170 = v_169 >> 2u;
                        v_171 = K1.data[v_170];
                        v_172 = idx_2 & 3u;
                        v_173 = v_172 * 8u;
                        v_174 = v_173 & 31u;
                        v_175 = v_171 >> ((v_174 & 31u));
                        v_176 = v_175 & 255u;
                        LoadBits_ret_1 = v_176;
                        break;
                    }
                    LoadIn_ret = LoadBits_ret_1;
                    break;
                }
                v_177 = j_2 == 2u;
                if (v_177) {
                    while (true) {
                        v_178 = v_2 == 4u;
                        if (v_178) {
                            v_179 = idx_2 * 4u;
                            v_180 = v_179 >> 2u;
                            v_181 = K2.data[v_180];
                            LoadBits_ret_2 = v_181;
                            break;
                        }
                        v_182 = v_2 == 2u;
                        if (v_182) {
                            v_183 = idx_2 >> 1u;
                            v_184 = v_183 * 4u;
                            v_185 = v_184 >> 2u;
                            v_186 = K2.data[v_185];
                            v_187 = idx_2 & 1u;
                            v_188 = v_187 * 16u;
                            v_189 = v_188 & 31u;
                            v_190 = v_186 >> ((v_189 & 31u));
                            v_191 = v_190 & 65535u;
                            LoadBits_ret_2 = v_191;
                            break;
                        }
                        v_192 = idx_2 >> 2u;
                        v_193 = v_192 * 4u;
                        v_194 = v_193 >> 2u;
                        v_195 = K2.data[v_194];
                        v_196 = idx_2 & 3u;
                        v_197 = v_196 * 8u;
                        v_198 = v_197 & 31u;
                        v_199 = v_195 >> ((v_198 & 31u));
                        v_200 = v_199 & 255u;
                        LoadBits_ret_2 = v_200;
                        break;
                    }
                    LoadIn_ret = LoadBits_ret_2;
                    break;
                }
                while (true) {
                    v_201 = v_2 == 4u;
                    if (v_201) {
                        v_202 = idx_2 * 4u;
                        v_203 = v_202 >> 2u;
                        v_204 = K3.data[v_203];
                        LoadBits_ret_3 = v_204;
                        break;
                    }
                    v_205 = v_2 == 2u;
                    if (v_205) {
                        v_206 = idx_2 >> 1u;
                        v_207 = v_206 * 4u;
                        v_208 = v_207 >> 2u;
                        v_209 = K3.data[v_208];
                        v_210 = idx_2 & 1u;
                        v_211 = v_210 * 16u;
                        v_212 = v_211 & 31u;
                        v_213 = v_209 >> ((v_212 & 31u));
                        v_214 = v_213 & 65535u;
                        LoadBits_ret_3 = v_214;
                        break;
                    }
                    v_215 = idx_2 >> 2u;
                    v_216 = v_215 * 4u;
                    v_217 = v_216 >> 2u;
                    v_218 = K3.data[v_217];
                    v_219 = idx_2 & 3u;
                    v_220 = v_219 * 8u;
                    v_221 = v_220 & 31u;
                    v_222 = v_218 >> ((v_221 & 31u));
                    v_223 = v_222 & 255u;
                    LoadBits_ret_3 = v_223;
                    break;
                }
                LoadIn_ret = LoadBits_ret_3;
                break;
            }
            if (v_89) {
                v_224 = v_2 * 8u;
                v_225 = l * v_224;
                v_226 = v_2 == 2u;
                if (v_226) {
                    cond_1 = 65535u;
                } else {
                    cond_1 = 255u;
                }
                v_227 = v_225 & 31u;
                v_228 = cond_1 << ((v_227 & 31u));
                v_229 = ~v_228;
                v_230 = word & v_229;
                v_231 = LoadIn_ret << ((v_227 & 31u));
                v_232 = v_231 & v_228;
                v_233 = v_230 | v_232;
                cond_2 = v_233;
            } else {
                cond_2 = LoadIn_ret;
            }
            word_1 = cond_2;
            any0_1 = true;
            v_101 = l + 1u;
            word = word_1;
            any0 = any0_1;
            l = v_101;
        }
        if (any0) {
            sc_5 = any0;
        } else {
            sc_5 = v_89;
        }
        if (sc_5) {
            v_234 = v_84 * 4u;
            v_235 = v_234 >> 2u;
            KO.data[v_235] = word;
        }
        break;
    }
    return;
}

