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
    thread uint3 EWWhere_gid = uint3(EWWhere_gid_in);
    thread uint3 EWWhere_tid = uint3(EWWhere_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    bool v_3;
    bool sc;
    bool v_4;
    uint TSize_ret;
    bool v_5;
    bool sc_1;
    bool v_6;
    bool v_7;
    bool v_8;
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
    uint r;
    uint ic;
    uint ia;
    uint ib;
    int d;
    bool v_22;
    int t;
    uint v_23;
    uint v_24;
    uint v_25;
    int t_1;
    uint v_26;
    uint v_27;
    uint v_28;
    int t_2;
    uint v_29;
    uint v_30;
    uint v_31;
    int t_3;
    uint v_32;
    uint v_33;
    uint v_34;
    int v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    bool v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint cond_lo;
    uint cond_hi;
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
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    bool v_79;
    bool v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint cond;
    uint word;
    uint l;
    bool v_84;
    uint v_85;
    int v_86;
    int v_87;
    int v_88;
    bool v_89;
    bool sc_2;
    int v_90;
    bool v_91;
    uint word_1;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint r_1;
    uint ic_1;
    uint ia_1;
    uint ib_1;
    int d_1;
    bool v_97;
    int t_4;
    uint v_98;
    uint v_99;
    uint v_100;
    int t_5;
    uint v_101;
    uint v_102;
    uint v_103;
    int t_6;
    uint v_104;
    uint v_105;
    uint v_106;
    int t_7;
    uint v_107;
    uint v_108;
    uint v_109;
    int v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    bool v_120;
    bool v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint LoadBits_ret;
    bool v_125;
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
    uint v_143;
    uint cond_1;
    bool v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint LoadBits_ret_1;
    bool v_148;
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
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    bool v_169;
    uint cond_2;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint cond_3;
    uint v_177;
    uint v_178;
    v = EWWhere_gid;
    v_1 = EWWhere_tid;
    while (true) {
        v_2 = wp.ty;
        while (true) {
            v_3 = v_2 == 1u;
            if (v_3) {
                sc = v_3;
            } else {
                v_4 = v_2 == 2u;
                sc = v_4;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_5 = v_2 == 6u;
            if (v_5) {
                sc_1 = v_5;
            } else {
                v_6 = v_2 == 7u;
                sc_1 = v_6;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_7 = v_2 == 5u;
            if (v_7) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_8 = TSize_ret == 8u;
        if (v_8) {
            v_9 = wp.gridX;
            v_10 = v.y;
            v_11 = v_10 * v_9;
            v_12 = v.x;
            v_13 = v_11 + v_12;
            v_14 = v_13 * 256u;
            v_15 = v_1.x;
            v_16 = v_14 + v_15;
            v_17 = wp.n;
            v_18 = v_16 >= v_17;
            if (v_18) {
                break;
            }
            v_19 = wp.coff;
            v_20 = wp.aoff;
            v_21 = wp.boff;
            r = v_16;
            ic = v_19;
            ia = v_20;
            ib = v_21;
            d = 4;
            while (true) {
                v_22 = d >= 0;
                if (!(v_22)) {
                    break;
                }
                t = d;
                v_23 = wp.dims[t];
                v_24 = r % v_23;
                v_25 = r / v_23;
                t_1 = d;
                v_26 = wp.sc[t_1];
                v_27 = v_24 * v_26;
                v_28 = ic + v_27;
                t_2 = d;
                v_29 = wp.sa[t_2];
                v_30 = v_24 * v_29;
                v_31 = ia + v_30;
                t_3 = d;
                v_32 = wp.sb[t_3];
                v_33 = v_24 * v_32;
                v_34 = ib + v_33;
                v_35 = d - 1;
                r = v_25;
                ic = v_28;
                ia = v_31;
                ib = v_34;
                d = v_35;
            }
            while (true) {
                v_36 = ic >> 2u;
                v_37 = v_36 * 4u;
                v_38 = v_37 >> 2u;
                v_39 = WC.data[v_38];
                v_40 = ic & 3u;
                v_41 = v_40 * 8u;
                v_42 = v_41 & 31u;
                v_43 = v_39 >> ((v_42 & 31u));
                v_44 = v_43 & 255u;
                break;
            }
            v_45 = v_44 != 0u;
            v_46 = wp.ooff;
            v_47 = v_46 + v_16;
            if (v_45) {
                v_48 = ia * 8u;
                v_49 = v_48 >> 2u;
                v_50 = WA.data[v_49];
                v_51 = v_48 + 4u;
                v_52 = v_51 >> 2u;
                v_53 = WA.data[v_52];
                cond_lo = v_50;
                cond_hi = v_53;
            } else {
                v_54 = ib * 8u;
                v_55 = v_54 >> 2u;
                v_56 = WB.data[v_55];
                v_57 = v_54 + 4u;
                v_58 = v_57 >> 2u;
                v_59 = WB.data[v_58];
                cond_lo = v_56;
                cond_hi = v_59;
            }
            v_60 = v_47 * 8u;
            v_61 = v_60 >> 2u;
            WO.data[v_61] = cond_lo;
            v_62 = v_60 + 4u;
            v_63 = v_62 >> 2u;
            WO.data[v_63] = cond_hi;
            break;
        }
        v_64 = 4u / TSize_ret;
        v_65 = wp.gridX;
        v_66 = v.y;
        v_67 = v_66 * v_65;
        v_68 = v.x;
        v_69 = v_67 + v_68;
        v_70 = v_69 * 256u;
        v_71 = v_1.x;
        v_72 = v_70 + v_71;
        v_73 = wp.ooff;
        v_74 = v_73 / v_64;
        v_75 = v_72 + v_74;
        v_76 = v_75 * v_64;
        v_77 = wp.n;
        v_78 = v_73 + v_77;
        v_79 = v_76 >= v_78;
        if (v_79) {
            break;
        }
        v_80 = v_64 > 1u;
        if (v_80) {
            v_81 = v_75 * 4u;
            v_82 = v_81 >> 2u;
            v_83 = WO.data[v_82];
            cond = v_83;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_84 = l < v_64;
            if (!(v_84)) {
                break;
            }
            v_85 = v_76 + l;
            v_86 = int(v_85);
            v_87 = int(v_73);
            v_88 = v_86 - v_87;
            v_89 = v_88 < 0;
            if (v_89) {
                sc_2 = v_89;
            } else {
                v_90 = int(v_77);
                v_91 = v_88 >= v_90;
                sc_2 = v_91;
            }
            if (sc_2) {
                word_1 = word;
                v_92 = l + 1u;
                word = word_1;
                l = v_92;
                continue;
            }
            v_93 = uint(v_88);
            v_94 = wp.coff;
            v_95 = wp.aoff;
            v_96 = wp.boff;
            r_1 = v_93;
            ic_1 = v_94;
            ia_1 = v_95;
            ib_1 = v_96;
            d_1 = 4;
            while (true) {
                v_97 = d_1 >= 0;
                if (!(v_97)) {
                    break;
                }
                t_4 = d_1;
                v_98 = wp.dims[t_4];
                v_99 = r_1 % v_98;
                v_100 = r_1 / v_98;
                t_5 = d_1;
                v_101 = wp.sc[t_5];
                v_102 = v_99 * v_101;
                v_103 = ic_1 + v_102;
                t_6 = d_1;
                v_104 = wp.sa[t_6];
                v_105 = v_99 * v_104;
                v_106 = ia_1 + v_105;
                t_7 = d_1;
                v_107 = wp.sb[t_7];
                v_108 = v_99 * v_107;
                v_109 = ib_1 + v_108;
                v_110 = d_1 - 1;
                r_1 = v_100;
                ic_1 = v_103;
                ia_1 = v_106;
                ib_1 = v_109;
                d_1 = v_110;
            }
            while (true) {
                v_111 = ic_1 >> 2u;
                v_112 = v_111 * 4u;
                v_113 = v_112 >> 2u;
                v_114 = WC.data[v_113];
                v_115 = ic_1 & 3u;
                v_116 = v_115 * 8u;
                v_117 = v_116 & 31u;
                v_118 = v_114 >> ((v_117 & 31u));
                v_119 = v_118 & 255u;
                break;
            }
            v_120 = v_119 != 0u;
            if (v_120) {
                while (true) {
                    v_121 = TSize_ret == 4u;
                    if (v_121) {
                        v_122 = ia_1 * 4u;
                        v_123 = v_122 >> 2u;
                        v_124 = WA.data[v_123];
                        LoadBits_ret = v_124;
                        break;
                    }
                    v_125 = TSize_ret == 2u;
                    if (v_125) {
                        v_126 = ia_1 >> 1u;
                        v_127 = v_126 * 4u;
                        v_128 = v_127 >> 2u;
                        v_129 = WA.data[v_128];
                        v_130 = ia_1 & 1u;
                        v_131 = v_130 * 16u;
                        v_132 = v_131 & 31u;
                        v_133 = v_129 >> ((v_132 & 31u));
                        v_134 = v_133 & 65535u;
                        LoadBits_ret = v_134;
                        break;
                    }
                    v_135 = ia_1 >> 2u;
                    v_136 = v_135 * 4u;
                    v_137 = v_136 >> 2u;
                    v_138 = WA.data[v_137];
                    v_139 = ia_1 & 3u;
                    v_140 = v_139 * 8u;
                    v_141 = v_140 & 31u;
                    v_142 = v_138 >> ((v_141 & 31u));
                    v_143 = v_142 & 255u;
                    LoadBits_ret = v_143;
                    break;
                }
                cond_1 = LoadBits_ret;
            } else {
                while (true) {
                    v_144 = TSize_ret == 4u;
                    if (v_144) {
                        v_145 = ib_1 * 4u;
                        v_146 = v_145 >> 2u;
                        v_147 = WB.data[v_146];
                        LoadBits_ret_1 = v_147;
                        break;
                    }
                    v_148 = TSize_ret == 2u;
                    if (v_148) {
                        v_149 = ib_1 >> 1u;
                        v_150 = v_149 * 4u;
                        v_151 = v_150 >> 2u;
                        v_152 = WB.data[v_151];
                        v_153 = ib_1 & 1u;
                        v_154 = v_153 * 16u;
                        v_155 = v_154 & 31u;
                        v_156 = v_152 >> ((v_155 & 31u));
                        v_157 = v_156 & 65535u;
                        LoadBits_ret_1 = v_157;
                        break;
                    }
                    v_158 = ib_1 >> 2u;
                    v_159 = v_158 * 4u;
                    v_160 = v_159 >> 2u;
                    v_161 = WB.data[v_160];
                    v_162 = ib_1 & 3u;
                    v_163 = v_162 * 8u;
                    v_164 = v_163 & 31u;
                    v_165 = v_161 >> ((v_164 & 31u));
                    v_166 = v_165 & 255u;
                    LoadBits_ret_1 = v_166;
                    break;
                }
                cond_1 = LoadBits_ret_1;
            }
            if (v_80) {
                v_167 = TSize_ret * 8u;
                v_168 = l * v_167;
                v_169 = TSize_ret == 2u;
                if (v_169) {
                    cond_2 = 65535u;
                } else {
                    cond_2 = 255u;
                }
                v_170 = v_168 & 31u;
                v_171 = cond_2 << ((v_170 & 31u));
                v_172 = ~v_171;
                v_173 = word & v_172;
                v_174 = cond_1 << ((v_170 & 31u));
                v_175 = v_174 & v_171;
                v_176 = v_173 | v_175;
                cond_3 = v_176;
            } else {
                cond_3 = cond_1;
            }
            word_1 = cond_3;
            v_92 = l + 1u;
            word = word_1;
            l = v_92;
        }
        v_177 = v_75 * 4u;
        v_178 = v_177 >> 2u;
        WO.data[v_178] = word;
        break;
    }
    return;
}

