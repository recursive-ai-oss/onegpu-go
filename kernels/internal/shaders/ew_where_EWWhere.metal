// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct WhereParams_mem {
    uint n;
    uint coff;
    uint aoff;
    uint boff;
    uint ooff;
    uint ty;
    uint gridX;
    uint pad0;
    uint dims[5];
    uint sc[5];
    uint sa[5];
    uint sb[5];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(WhereParams_mem) == 112, "WhereParams_mem size");
static_assert(__builtin_offsetof(WhereParams_mem, n) == 0, "WhereParams_mem.n offset");
static_assert(__builtin_offsetof(WhereParams_mem, coff) == 4, "WhereParams_mem.coff offset");
static_assert(__builtin_offsetof(WhereParams_mem, aoff) == 8, "WhereParams_mem.aoff offset");
static_assert(__builtin_offsetof(WhereParams_mem, boff) == 12, "WhereParams_mem.boff offset");
static_assert(__builtin_offsetof(WhereParams_mem, ooff) == 16, "WhereParams_mem.ooff offset");
static_assert(__builtin_offsetof(WhereParams_mem, ty) == 20, "WhereParams_mem.ty offset");
static_assert(__builtin_offsetof(WhereParams_mem, gridX) == 24, "WhereParams_mem.gridX offset");
static_assert(__builtin_offsetof(WhereParams_mem, pad0) == 28, "WhereParams_mem.pad0 offset");
static_assert(__builtin_offsetof(WhereParams_mem, dims) == 32, "WhereParams_mem.dims offset");
static_assert(__builtin_offsetof(WhereParams_mem, sc) == 52, "WhereParams_mem.sc offset");
static_assert(__builtin_offsetof(WhereParams_mem, sa) == 72, "WhereParams_mem.sa offset");
static_assert(__builtin_offsetof(WhereParams_mem, sb) == 92, "WhereParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void EWWhere(
    constant WhereParams_mem& wp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& WC [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& WA [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& WB [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& WO [[buffer(4)]],
    uint3 EWWhere_gid_in [[threadgroup_position_in_grid]],
    uint3 EWWhere_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 EWWhere_gid = uint3(EWWhere_gid_in);
    thread uint3 EWWhere_tid = uint3(EWWhere_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    bool v_4;
    bool sc;
    bool v_5;
    uint TSize_ret;
    bool v_6;
    bool sc_1;
    bool v_7;
    bool v_8;
    bool v_9;
    uint v_10;
    uint v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    bool v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint r;
    uint ic;
    uint ia;
    uint ib;
    int d;
    bool v_23;
    int t;
    uint v_24;
    uint v_25;
    uint v_26;
    int t_1;
    uint v_27;
    uint v_28;
    uint v_29;
    int t_2;
    uint v_30;
    uint v_31;
    uint v_32;
    int t_3;
    uint v_33;
    uint v_34;
    uint v_35;
    int v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    bool v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint cond_lo;
    uint cond_hi;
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
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    bool v_80;
    bool v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint cond;
    uint word;
    uint l;
    bool v_85;
    uint v_86;
    int v_87;
    int v_88;
    int v_89;
    bool v_90;
    bool sc_2;
    int v_91;
    bool v_92;
    uint word_1;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    uint r_1;
    uint ic_1;
    uint ia_1;
    uint ib_1;
    int d_1;
    bool v_98;
    int t_4;
    uint v_99;
    uint v_100;
    uint v_101;
    int t_5;
    uint v_102;
    uint v_103;
    uint v_104;
    int t_6;
    uint v_105;
    uint v_106;
    uint v_107;
    int t_7;
    uint v_108;
    uint v_109;
    uint v_110;
    int v_111;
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
    bool v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint LoadBits_ret;
    bool v_126;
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
    uint v_143;
    uint v_144;
    uint cond_1;
    bool v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint LoadBits_ret_1;
    bool v_149;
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
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    bool v_170;
    uint cond_2;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint cond_3;
    uint v_178;
    uint v_179;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = EWWhere_gid;
    v_2 = EWWhere_tid;
    while (true) {
        v_3 = wp.ty;
        while (true) {
            v_4 = v_3 == 1u;
            if (v_4) {
                sc = v_4;
            } else {
                v_5 = v_3 == 2u;
                sc = v_5;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_6 = v_3 == 6u;
            if (v_6) {
                sc_1 = v_6;
            } else {
                v_7 = v_3 == 7u;
                sc_1 = v_7;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_8 = v_3 == 5u;
            if (v_8) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_9 = TSize_ret == 8u;
        if (v_9) {
            v_10 = wp.gridX;
            v_11 = v_1.y;
            v_12 = v_11 * v_10;
            v_13 = v_1.x;
            v_14 = v_12 + v_13;
            v_15 = v_14 * 256u;
            v_16 = v_2.x;
            v_17 = v_15 + v_16;
            v_18 = wp.n;
            v_19 = v_17 >= v_18;
            if (v_19) {
                break;
            }
            v_20 = wp.coff;
            v_21 = wp.aoff;
            v_22 = wp.boff;
            r = v_17;
            ic = v_20;
            ia = v_21;
            ib = v_22;
            d = 4;
            while (true) {
                v_23 = d >= 0;
                if (!(v_23)) {
                    break;
                }
                t = d;
                v_24 = wp.dims[t];
                v_25 = r % v_24;
                v_26 = r / v_24;
                t_1 = d;
                v_27 = wp.sc[t_1];
                v_28 = v_25 * v_27;
                v_29 = ic + v_28;
                t_2 = d;
                v_30 = wp.sa[t_2];
                v_31 = v_25 * v_30;
                v_32 = ia + v_31;
                t_3 = d;
                v_33 = wp.sb[t_3];
                v_34 = v_25 * v_33;
                v_35 = ib + v_34;
                v_36 = d - 1;
                r = v_26;
                ic = v_29;
                ia = v_32;
                ib = v_35;
                d = v_36;
            }
            while (true) {
                v_37 = ic >> 2u;
                v_38 = v_37 * 4u;
                v_39 = v_38 >> 2u;
                v_40 = WC.data[v_39];
                v_41 = ic & 3u;
                v_42 = v_41 * 8u;
                v_43 = v_42 & 31u;
                v_44 = v_40 >> ((v_43 & 31u));
                v_45 = v_44 & 255u;
                break;
            }
            v_46 = v_45 != 0u;
            v_47 = wp.ooff;
            v_48 = v_47 + v_17;
            if (v_46) {
                v_49 = ia * 8u;
                v_50 = v_49 >> 2u;
                v_51 = WA.data[v_50];
                v_52 = v_49 + 4u;
                v_53 = v_52 >> 2u;
                v_54 = WA.data[v_53];
                cond_lo = v_51;
                cond_hi = v_54;
            } else {
                v_55 = ib * 8u;
                v_56 = v_55 >> 2u;
                v_57 = WB.data[v_56];
                v_58 = v_55 + 4u;
                v_59 = v_58 >> 2u;
                v_60 = WB.data[v_59];
                cond_lo = v_57;
                cond_hi = v_60;
            }
            v_61 = v_48 * 8u;
            v_62 = v_61 >> 2u;
            WO.data[v_62] = cond_lo;
            v_63 = v_61 + 4u;
            v_64 = v_63 >> 2u;
            WO.data[v_64] = cond_hi;
            break;
        }
        v_65 = 4u / TSize_ret;
        v_66 = wp.gridX;
        v_67 = v_1.y;
        v_68 = v_67 * v_66;
        v_69 = v_1.x;
        v_70 = v_68 + v_69;
        v_71 = v_70 * 256u;
        v_72 = v_2.x;
        v_73 = v_71 + v_72;
        v_74 = wp.ooff;
        v_75 = v_74 / v_65;
        v_76 = v_73 + v_75;
        v_77 = v_76 * v_65;
        v_78 = wp.n;
        v_79 = v_74 + v_78;
        v_80 = v_77 >= v_79;
        if (v_80) {
            break;
        }
        v_81 = v_65 > 1u;
        if (v_81) {
            v_82 = v_76 * 4u;
            v_83 = v_82 >> 2u;
            v_84 = WO.data[v_83];
            cond = v_84;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_85 = l < v_65;
            if (!(v_85)) {
                break;
            }
            v_86 = v_77 + l;
            v_87 = int(v_86);
            v_88 = int(v_74);
            v_89 = v_87 - v_88;
            v_90 = v_89 < 0;
            if (v_90) {
                sc_2 = v_90;
            } else {
                v_91 = int(v_78);
                v_92 = v_89 >= v_91;
                sc_2 = v_92;
            }
            if (sc_2) {
                word_1 = word;
                v_93 = l + 1u;
                word = word_1;
                l = v_93;
                continue;
            }
            v_94 = uint(v_89);
            v_95 = wp.coff;
            v_96 = wp.aoff;
            v_97 = wp.boff;
            r_1 = v_94;
            ic_1 = v_95;
            ia_1 = v_96;
            ib_1 = v_97;
            d_1 = 4;
            while (true) {
                v_98 = d_1 >= 0;
                if (!(v_98)) {
                    break;
                }
                t_4 = d_1;
                v_99 = wp.dims[t_4];
                v_100 = r_1 % v_99;
                v_101 = r_1 / v_99;
                t_5 = d_1;
                v_102 = wp.sc[t_5];
                v_103 = v_100 * v_102;
                v_104 = ic_1 + v_103;
                t_6 = d_1;
                v_105 = wp.sa[t_6];
                v_106 = v_100 * v_105;
                v_107 = ia_1 + v_106;
                t_7 = d_1;
                v_108 = wp.sb[t_7];
                v_109 = v_100 * v_108;
                v_110 = ib_1 + v_109;
                v_111 = d_1 - 1;
                r_1 = v_101;
                ic_1 = v_104;
                ia_1 = v_107;
                ib_1 = v_110;
                d_1 = v_111;
            }
            while (true) {
                v_112 = ic_1 >> 2u;
                v_113 = v_112 * 4u;
                v_114 = v_113 >> 2u;
                v_115 = WC.data[v_114];
                v_116 = ic_1 & 3u;
                v_117 = v_116 * 8u;
                v_118 = v_117 & 31u;
                v_119 = v_115 >> ((v_118 & 31u));
                v_120 = v_119 & 255u;
                break;
            }
            v_121 = v_120 != 0u;
            if (v_121) {
                while (true) {
                    v_122 = TSize_ret == 4u;
                    if (v_122) {
                        v_123 = ia_1 * 4u;
                        v_124 = v_123 >> 2u;
                        v_125 = WA.data[v_124];
                        LoadBits_ret = v_125;
                        break;
                    }
                    v_126 = TSize_ret == 2u;
                    if (v_126) {
                        v_127 = ia_1 >> 1u;
                        v_128 = v_127 * 4u;
                        v_129 = v_128 >> 2u;
                        v_130 = WA.data[v_129];
                        v_131 = ia_1 & 1u;
                        v_132 = v_131 * 16u;
                        v_133 = v_132 & 31u;
                        v_134 = v_130 >> ((v_133 & 31u));
                        v_135 = v_134 & 65535u;
                        LoadBits_ret = v_135;
                        break;
                    }
                    v_136 = ia_1 >> 2u;
                    v_137 = v_136 * 4u;
                    v_138 = v_137 >> 2u;
                    v_139 = WA.data[v_138];
                    v_140 = ia_1 & 3u;
                    v_141 = v_140 * 8u;
                    v_142 = v_141 & 31u;
                    v_143 = v_139 >> ((v_142 & 31u));
                    v_144 = v_143 & 255u;
                    LoadBits_ret = v_144;
                    break;
                }
                cond_1 = LoadBits_ret;
            } else {
                while (true) {
                    v_145 = TSize_ret == 4u;
                    if (v_145) {
                        v_146 = ib_1 * 4u;
                        v_147 = v_146 >> 2u;
                        v_148 = WB.data[v_147];
                        LoadBits_ret_1 = v_148;
                        break;
                    }
                    v_149 = TSize_ret == 2u;
                    if (v_149) {
                        v_150 = ib_1 >> 1u;
                        v_151 = v_150 * 4u;
                        v_152 = v_151 >> 2u;
                        v_153 = WB.data[v_152];
                        v_154 = ib_1 & 1u;
                        v_155 = v_154 * 16u;
                        v_156 = v_155 & 31u;
                        v_157 = v_153 >> ((v_156 & 31u));
                        v_158 = v_157 & 65535u;
                        LoadBits_ret_1 = v_158;
                        break;
                    }
                    v_159 = ib_1 >> 2u;
                    v_160 = v_159 * 4u;
                    v_161 = v_160 >> 2u;
                    v_162 = WB.data[v_161];
                    v_163 = ib_1 & 3u;
                    v_164 = v_163 * 8u;
                    v_165 = v_164 & 31u;
                    v_166 = v_162 >> ((v_165 & 31u));
                    v_167 = v_166 & 255u;
                    LoadBits_ret_1 = v_167;
                    break;
                }
                cond_1 = LoadBits_ret_1;
            }
            if (v_81) {
                v_168 = TSize_ret * 8u;
                v_169 = l * v_168;
                v_170 = TSize_ret == 2u;
                if (v_170) {
                    cond_2 = 65535u;
                } else {
                    cond_2 = 255u;
                }
                v_171 = v_169 & 31u;
                v_172 = cond_2 << ((v_171 & 31u));
                v_173 = ~v_172;
                v_174 = word & v_173;
                v_175 = cond_1 << ((v_171 & 31u));
                v_176 = v_175 & v_172;
                v_177 = v_174 | v_176;
                cond_3 = v_177;
            } else {
                cond_3 = cond_1;
            }
            word_1 = cond_3;
            v_93 = l + 1u;
            word = word_1;
            l = v_93;
        }
        v_178 = v_76 * 4u;
        v_179 = v_178 >> 2u;
        WO.data[v_179] = word;
        break;
    }
    return;
}

