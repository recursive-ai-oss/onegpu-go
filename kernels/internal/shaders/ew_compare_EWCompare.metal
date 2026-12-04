// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct CompareParams_mem {
    uint n;
    uint aoff;
    uint boff;
    uint ooff;
    uint op;
    uint ty;
    uint gridX;
    uint pad0;
    uint dims[6];
    uint sa[6];
    uint sb[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(CompareParams_mem) == 104, "CompareParams_mem size");
static_assert(__builtin_offsetof(CompareParams_mem, n) == 0, "CompareParams_mem.n offset");
static_assert(__builtin_offsetof(CompareParams_mem, aoff) == 4, "CompareParams_mem.aoff offset");
static_assert(__builtin_offsetof(CompareParams_mem, boff) == 8, "CompareParams_mem.boff offset");
static_assert(__builtin_offsetof(CompareParams_mem, ooff) == 12, "CompareParams_mem.ooff offset");
static_assert(__builtin_offsetof(CompareParams_mem, op) == 16, "CompareParams_mem.op offset");
static_assert(__builtin_offsetof(CompareParams_mem, ty) == 20, "CompareParams_mem.ty offset");
static_assert(__builtin_offsetof(CompareParams_mem, gridX) == 24, "CompareParams_mem.gridX offset");
static_assert(__builtin_offsetof(CompareParams_mem, pad0) == 28, "CompareParams_mem.pad0 offset");
static_assert(__builtin_offsetof(CompareParams_mem, dims) == 32, "CompareParams_mem.dims offset");
static_assert(__builtin_offsetof(CompareParams_mem, sa) == 56, "CompareParams_mem.sa offset");
static_assert(__builtin_offsetof(CompareParams_mem, sb) == 80, "CompareParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void EWCompare(
    constant CompareParams_mem& cp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(3)]],
    uint3 EWCompare_gid_in [[threadgroup_position_in_grid]],
    uint3 EWCompare_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 EWCompare_gid = uint3(EWCompare_gid_in);
    thread uint3 EWCompare_tid = uint3(EWCompare_tid_in);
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
    uint v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    bool v_16;
    uint v_17;
    uint v_18;
    uint word;
    uint l;
    bool v_19;
    uint v_20;
    int v_21;
    int v_22;
    int v_23;
    bool v_24;
    bool sc;
    int v_25;
    bool v_26;
    uint word_1;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint r;
    uint ia;
    uint ib;
    int d;
    bool v_31;
    int t;
    uint v_32;
    uint v_33;
    uint v_34;
    int t_1;
    uint v_35;
    uint v_36;
    uint v_37;
    int t_2;
    uint v_38;
    uint v_39;
    uint v_40;
    int v_41;
    uint v_42;
    bool v_43;
    bool sc_1;
    bool v_44;
    uint TSize_ret;
    bool v_45;
    bool sc_2;
    bool v_46;
    bool v_47;
    bool v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint LoadBits_ret;
    bool v_52;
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
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    bool v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    float v_80;
    float HalfToFloat_ret;
    bool v_81;
    bool v_82;
    float v_83;
    float v_84;
    float v_85;
    uint v_86;
    uint v_87;
    float v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    float v_94;
    float BitsToFloat_ret;
    bool v_95;
    uint v_96;
    float v_97;
    float v_98;
    bool sc_3;
    bool v_99;
    uint TSize_ret_1;
    bool v_100;
    bool sc_4;
    bool v_101;
    bool v_102;
    bool v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint LoadBits_ret_1;
    bool v_107;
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
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    bool v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    float v_135;
    float HalfToFloat_ret_1;
    bool v_136;
    bool v_137;
    float v_138;
    float v_139;
    float v_140;
    uint v_141;
    uint v_142;
    float v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    float v_149;
    float BitsToFloat_ret_1;
    bool v_150;
    uint v_151;
    float v_152;
    float v_153;
    uint v_154;
    uint v_155;
    bool v_156;
    uint v_157;
    bool v_158;
    bool sc_5;
    bool v_159;
    uint v_160;
    uint v_161;
    bool v_162;
    uint v_163;
    bool v_164;
    bool sc_6;
    bool v_165;
    bool sc_7;
    uint v_166;
    bool v_167;
    bool res;
    bool v_168;
    bool v_169;
    bool v_170;
    bool v_171;
    bool res_1;
    uint cond;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    v = EWCompare_gid;
    v_1 = EWCompare_tid;
    while (true) {
        v_2 = cp.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = cp.ooff;
        v_11 = v_10 / 4u;
        v_12 = v_9 + v_11;
        v_13 = v_12 * 4u;
        v_14 = cp.n;
        v_15 = v_10 + v_14;
        v_16 = v_13 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_13 >> 2u;
        v_18 = CO.data[v_17];
        word = v_18;
        l = 0u;
        while (true) {
            v_19 = l < 4u;
            if (!(v_19)) {
                break;
            }
            v_20 = v_13 + l;
            v_21 = int(v_20);
            v_22 = int(v_10);
            v_23 = v_21 - v_22;
            v_24 = v_23 < 0;
            if (v_24) {
                sc = v_24;
            } else {
                v_25 = int(v_14);
                v_26 = v_23 >= v_25;
                sc = v_26;
            }
            if (sc) {
                word_1 = word;
                v_27 = l + 1u;
                word = word_1;
                l = v_27;
                continue;
            }
            v_28 = uint(v_23);
            v_29 = cp.aoff;
            v_30 = cp.boff;
            r = v_28;
            ia = v_29;
            ib = v_30;
            d = 5;
            while (true) {
                v_31 = d >= 0;
                if (!(v_31)) {
                    break;
                }
                t = d;
                v_32 = cp.dims[t];
                v_33 = r % v_32;
                v_34 = r / v_32;
                t_1 = d;
                v_35 = cp.sa[t_1];
                v_36 = v_33 * v_35;
                v_37 = ia + v_36;
                t_2 = d;
                v_38 = cp.sb[t_2];
                v_39 = v_33 * v_38;
                v_40 = ib + v_39;
                v_41 = d - 1;
                r = v_34;
                ia = v_37;
                ib = v_40;
                d = v_41;
            }
            v_42 = cp.ty;
            while (true) {
                v_43 = v_42 == 1u;
                if (v_43) {
                    sc_1 = v_43;
                } else {
                    v_44 = v_42 == 2u;
                    sc_1 = v_44;
                }
                if (sc_1) {
                    TSize_ret = 2u;
                    break;
                }
                v_45 = v_42 == 6u;
                if (v_45) {
                    sc_2 = v_45;
                } else {
                    v_46 = v_42 == 7u;
                    sc_2 = v_46;
                }
                if (sc_2) {
                    TSize_ret = 1u;
                    break;
                }
                v_47 = v_42 == 5u;
                if (v_47) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_48 = TSize_ret == 4u;
                if (v_48) {
                    v_49 = ia * 4u;
                    v_50 = v_49 >> 2u;
                    v_51 = CA.data[v_50];
                    LoadBits_ret = v_51;
                    break;
                }
                v_52 = TSize_ret == 2u;
                if (v_52) {
                    v_53 = ia >> 1u;
                    v_54 = v_53 * 4u;
                    v_55 = v_54 >> 2u;
                    v_56 = CA.data[v_55];
                    v_57 = ia & 1u;
                    v_58 = v_57 * 16u;
                    v_59 = v_58 & 31u;
                    v_60 = v_56 >> ((v_59 & 31u));
                    v_61 = v_60 & 65535u;
                    LoadBits_ret = v_61;
                    break;
                }
                v_62 = ia >> 2u;
                v_63 = v_62 * 4u;
                v_64 = v_63 >> 2u;
                v_65 = CA.data[v_64];
                v_66 = ia & 3u;
                v_67 = v_66 * 8u;
                v_68 = v_67 & 31u;
                v_69 = v_65 >> ((v_68 & 31u));
                v_70 = v_69 & 255u;
                LoadBits_ret = v_70;
                break;
            }
            while (true) {
                if (v_43) {
                    while (true) {
                        v_71 = LoadBits_ret & 32768u;
                        v_72 = v_71 << 16u;
                        v_73 = LoadBits_ret >> 10u;
                        v_74 = v_73 & 31u;
                        v_75 = LoadBits_ret & 1023u;
                        v_76 = v_74 == 31u;
                        if (v_76) {
                            v_77 = v_72 | 2139095040u;
                            v_78 = v_75 << 13u;
                            v_79 = v_77 | v_78;
                            v_80 = as_type<float>(v_79);
                            HalfToFloat_ret = v_80;
                            break;
                        }
                        v_81 = v_74 == 0u;
                        if (v_81) {
                            v_82 = v_75 == 0u;
                            if (v_82) {
                                v_83 = as_type<float>(v_72);
                                HalfToFloat_ret = v_83;
                                break;
                            }
                            v_84 = float(v_75);
                            v_85 = v_84 * (5.9604645e-08f);
                            v_86 = as_type<uint>(v_85);
                            v_87 = v_86 | v_72;
                            v_88 = as_type<float>(v_87);
                            HalfToFloat_ret = v_88;
                            break;
                        }
                        v_89 = v_74 + 112u;
                        v_90 = v_89 << 23u;
                        v_91 = v_72 | v_90;
                        v_92 = v_75 << 13u;
                        v_93 = v_91 | v_92;
                        v_94 = as_type<float>(v_93);
                        HalfToFloat_ret = v_94;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_95 = v_42 == 2u;
                if (v_95) {
                    v_96 = LoadBits_ret << 16u;
                    v_97 = as_type<float>(v_96);
                    BitsToFloat_ret = v_97;
                    break;
                }
                v_98 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_98;
                break;
            }
            while (true) {
                if (v_43) {
                    sc_3 = v_43;
                } else {
                    v_99 = v_42 == 2u;
                    sc_3 = v_99;
                }
                if (sc_3) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_100 = v_42 == 6u;
                if (v_100) {
                    sc_4 = v_100;
                } else {
                    v_101 = v_42 == 7u;
                    sc_4 = v_101;
                }
                if (sc_4) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_102 = v_42 == 5u;
                if (v_102) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_103 = TSize_ret_1 == 4u;
                if (v_103) {
                    v_104 = ib * 4u;
                    v_105 = v_104 >> 2u;
                    v_106 = CB.data[v_105];
                    LoadBits_ret_1 = v_106;
                    break;
                }
                v_107 = TSize_ret_1 == 2u;
                if (v_107) {
                    v_108 = ib >> 1u;
                    v_109 = v_108 * 4u;
                    v_110 = v_109 >> 2u;
                    v_111 = CB.data[v_110];
                    v_112 = ib & 1u;
                    v_113 = v_112 * 16u;
                    v_114 = v_113 & 31u;
                    v_115 = v_111 >> ((v_114 & 31u));
                    v_116 = v_115 & 65535u;
                    LoadBits_ret_1 = v_116;
                    break;
                }
                v_117 = ib >> 2u;
                v_118 = v_117 * 4u;
                v_119 = v_118 >> 2u;
                v_120 = CB.data[v_119];
                v_121 = ib & 3u;
                v_122 = v_121 * 8u;
                v_123 = v_122 & 31u;
                v_124 = v_120 >> ((v_123 & 31u));
                v_125 = v_124 & 255u;
                LoadBits_ret_1 = v_125;
                break;
            }
            while (true) {
                if (v_43) {
                    while (true) {
                        v_126 = LoadBits_ret_1 & 32768u;
                        v_127 = v_126 << 16u;
                        v_128 = LoadBits_ret_1 >> 10u;
                        v_129 = v_128 & 31u;
                        v_130 = LoadBits_ret_1 & 1023u;
                        v_131 = v_129 == 31u;
                        if (v_131) {
                            v_132 = v_127 | 2139095040u;
                            v_133 = v_130 << 13u;
                            v_134 = v_132 | v_133;
                            v_135 = as_type<float>(v_134);
                            HalfToFloat_ret_1 = v_135;
                            break;
                        }
                        v_136 = v_129 == 0u;
                        if (v_136) {
                            v_137 = v_130 == 0u;
                            if (v_137) {
                                v_138 = as_type<float>(v_127);
                                HalfToFloat_ret_1 = v_138;
                                break;
                            }
                            v_139 = float(v_130);
                            v_140 = v_139 * (5.9604645e-08f);
                            v_141 = as_type<uint>(v_140);
                            v_142 = v_141 | v_127;
                            v_143 = as_type<float>(v_142);
                            HalfToFloat_ret_1 = v_143;
                            break;
                        }
                        v_144 = v_129 + 112u;
                        v_145 = v_144 << 23u;
                        v_146 = v_127 | v_145;
                        v_147 = v_130 << 13u;
                        v_148 = v_146 | v_147;
                        v_149 = as_type<float>(v_148);
                        HalfToFloat_ret_1 = v_149;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_150 = v_42 == 2u;
                if (v_150) {
                    v_151 = LoadBits_ret_1 << 16u;
                    v_152 = as_type<float>(v_151);
                    BitsToFloat_ret_1 = v_152;
                    break;
                }
                v_153 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_153;
                break;
            }
            v_154 = as_type<uint>(BitsToFloat_ret);
            v_155 = v_154 & 2139095040u;
            v_156 = v_155 == 2139095040u;
            if (v_156) {
                v_157 = v_154 & 8388607u;
                v_158 = v_157 != 0u;
                sc_5 = v_158;
            } else {
                sc_5 = v_156;
            }
            v_159 = !sc_5;
            if (v_159) {
                v_160 = as_type<uint>(BitsToFloat_ret_1);
                v_161 = v_160 & 2139095040u;
                v_162 = v_161 == 2139095040u;
                if (v_162) {
                    v_163 = v_160 & 8388607u;
                    v_164 = v_163 != 0u;
                    sc_6 = v_164;
                } else {
                    sc_6 = v_162;
                }
                v_165 = !sc_6;
                sc_7 = v_165;
            } else {
                sc_7 = v_159;
            }
            if (sc_7) {
                v_166 = cp.op;
                switch (v_166) {
                default:
                {
                    v_167 = BitsToFloat_ret >= BitsToFloat_ret_1;
                    res = v_167;
                    break;
                }
                case 0u:
                {
                    v_168 = BitsToFloat_ret == BitsToFloat_ret_1;
                    res = v_168;
                    break;
                }
                case 1u:
                {
                    v_169 = BitsToFloat_ret < BitsToFloat_ret_1;
                    res = v_169;
                    break;
                }
                case 2u:
                {
                    v_170 = BitsToFloat_ret > BitsToFloat_ret_1;
                    res = v_170;
                    break;
                }
                case 3u:
                {
                    v_171 = BitsToFloat_ret <= BitsToFloat_ret_1;
                    res = v_171;
                    break;
                }
                }
                res_1 = res;
            } else {
                res_1 = false;
            }
            if (res_1) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_172 = l * 8u;
            v_173 = v_172 & 31u;
            v_174 = 255u << ((v_173 & 31u));
            v_175 = ~v_174;
            v_176 = word & v_175;
            v_177 = cond << ((v_173 & 31u));
            v_178 = v_177 & v_174;
            v_179 = v_176 | v_178;
            word_1 = v_179;
            v_27 = l + 1u;
            word = word_1;
            l = v_27;
        }
        CO.data[v_17] = word;
        break;
    }
    return;
}

