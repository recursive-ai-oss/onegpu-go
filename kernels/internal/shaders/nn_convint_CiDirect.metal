// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct CiParams_mem {
    uint n;
    uint xt;
    uint wt;
    uint gridX;
    uint cin;
    uint h;
    uint w;
    uint cout;
    uint kh;
    uint kw;
    uint sh;
    uint sw;
    uint dh;
    uint dw;
    uint pt;
    uint pl;
    uint groups;
    uint oh;
    uint ow;
    uint flags;
    uint xoff;
    uint woff;
    uint ooff;
    uint xzoff;
    uint wzoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(CiParams_mem) == 100, "CiParams_mem size");
static_assert(__builtin_offsetof(CiParams_mem, n) == 0, "CiParams_mem.n offset");
static_assert(__builtin_offsetof(CiParams_mem, xt) == 4, "CiParams_mem.xt offset");
static_assert(__builtin_offsetof(CiParams_mem, wt) == 8, "CiParams_mem.wt offset");
static_assert(__builtin_offsetof(CiParams_mem, gridX) == 12, "CiParams_mem.gridX offset");
static_assert(__builtin_offsetof(CiParams_mem, cin) == 16, "CiParams_mem.cin offset");
static_assert(__builtin_offsetof(CiParams_mem, h) == 20, "CiParams_mem.h offset");
static_assert(__builtin_offsetof(CiParams_mem, w) == 24, "CiParams_mem.w offset");
static_assert(__builtin_offsetof(CiParams_mem, cout) == 28, "CiParams_mem.cout offset");
static_assert(__builtin_offsetof(CiParams_mem, kh) == 32, "CiParams_mem.kh offset");
static_assert(__builtin_offsetof(CiParams_mem, kw) == 36, "CiParams_mem.kw offset");
static_assert(__builtin_offsetof(CiParams_mem, sh) == 40, "CiParams_mem.sh offset");
static_assert(__builtin_offsetof(CiParams_mem, sw) == 44, "CiParams_mem.sw offset");
static_assert(__builtin_offsetof(CiParams_mem, dh) == 48, "CiParams_mem.dh offset");
static_assert(__builtin_offsetof(CiParams_mem, dw) == 52, "CiParams_mem.dw offset");
static_assert(__builtin_offsetof(CiParams_mem, pt) == 56, "CiParams_mem.pt offset");
static_assert(__builtin_offsetof(CiParams_mem, pl) == 60, "CiParams_mem.pl offset");
static_assert(__builtin_offsetof(CiParams_mem, groups) == 64, "CiParams_mem.groups offset");
static_assert(__builtin_offsetof(CiParams_mem, oh) == 68, "CiParams_mem.oh offset");
static_assert(__builtin_offsetof(CiParams_mem, ow) == 72, "CiParams_mem.ow offset");
static_assert(__builtin_offsetof(CiParams_mem, flags) == 76, "CiParams_mem.flags offset");
static_assert(__builtin_offsetof(CiParams_mem, xoff) == 80, "CiParams_mem.xoff offset");
static_assert(__builtin_offsetof(CiParams_mem, woff) == 84, "CiParams_mem.woff offset");
static_assert(__builtin_offsetof(CiParams_mem, ooff) == 88, "CiParams_mem.ooff offset");
static_assert(__builtin_offsetof(CiParams_mem, xzoff) == 92, "CiParams_mem.xzoff offset");
static_assert(__builtin_offsetof(CiParams_mem, wzoff) == 96, "CiParams_mem.wzoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void CiDirect(
    constant CiParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IW [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& IXZ [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& IWZ [[buffer(5)]],
    uint3 CiDirect_gid_in [[threadgroup_position_in_grid]],
    uint3 CiDirect_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 CiDirect_gid = uint3(CiDirect_gid_in);
    thread uint3 CiDirect_tid = uint3(CiDirect_tid_in);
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
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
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
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    bool v_35;
    uint v_36;
    int v_37;
    int v_38;
    int LoadI8U8_ret;
    int v_39;
    int cond;
    uint v_40;
    bool v_41;
    uint v_42;
    uint v_43;
    bool v_44;
    uint v_45;
    uint v_46;
    uint cond_1;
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
    bool v_57;
    uint v_58;
    int v_59;
    int v_60;
    int LoadI8U8_ret_1;
    int v_61;
    int wz;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    int sum;
    uint c;
    bool v_67;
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
    int sum_1;
    uint ky;
    bool v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    int v_92;
    uint v_93;
    int v_94;
    int v_95;
    bool v_96;
    bool sc;
    int v_97;
    bool v_98;
    int sum_2;
    uint v_99;
    int sum_3;
    uint kx;
    bool v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    int v_106;
    uint v_107;
    int v_108;
    int v_109;
    bool v_110;
    bool sc_1;
    int v_111;
    bool v_112;
    int sum_4;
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
    bool v_129;
    uint v_130;
    int v_131;
    int v_132;
    int LoadI8U8_ret_2;
    int v_133;
    int v_134;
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
    bool v_148;
    uint v_149;
    int v_150;
    int v_151;
    int LoadI8U8_ret_3;
    int v_152;
    int v_153;
    int v_154;
    int v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    v = CiDirect_gid;
    v_1 = CiDirect_tid;
    while (true) {
        v_2 = ip.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = ip.n;
        v_11 = v_9 >= v_10;
        if (v_11) {
            break;
        }
        v_12 = ip.ow;
        v_13 = v_9 % v_12;
        v_14 = v_9 / v_12;
        v_15 = ip.oh;
        v_16 = v_14 % v_15;
        v_17 = v_14 / v_15;
        v_18 = ip.cout;
        v_19 = v_17 % v_18;
        v_20 = v_17 / v_18;
        v_21 = ip.flags;
        v_22 = v_21 & 1u;
        v_23 = v_22 != 0u;
        if (v_23) {
            v_24 = ip.xt;
            v_25 = ip.xzoff;
            while (true) {
                while (true) {
                    v_26 = v_25 >> 2u;
                    v_27 = v_26 * 4u;
                    v_28 = v_27 >> 2u;
                    v_29 = IXZ.data[v_28];
                    v_30 = v_25 & 3u;
                    v_31 = v_30 * 8u;
                    v_32 = v_31 & 31u;
                    v_33 = v_29 >> ((v_32 & 31u));
                    v_34 = v_33 & 255u;
                    break;
                }
                v_35 = v_24 == 7u;
                if (v_35) {
                    v_36 = v_34 << 24u;
                    v_37 = int(v_36);
                    v_38 = v_37 >> 24;
                    LoadI8U8_ret = v_38;
                    break;
                }
                v_39 = int(v_34);
                LoadI8U8_ret = v_39;
                break;
            }
            cond = LoadI8U8_ret;
        } else {
            cond = 0;
        }
        v_40 = v_21 & 2u;
        v_41 = v_40 != 0u;
        if (v_41) {
            v_42 = ip.wt;
            v_43 = v_21 & 4u;
            v_44 = v_43 != 0u;
            if (v_44) {
                v_45 = ip.wzoff;
                v_46 = v_45 + v_19;
                cond_1 = v_46;
            } else {
                v_47 = ip.wzoff;
                cond_1 = v_47;
            }
            while (true) {
                while (true) {
                    v_48 = cond_1 >> 2u;
                    v_49 = v_48 * 4u;
                    v_50 = v_49 >> 2u;
                    v_51 = IWZ.data[v_50];
                    v_52 = cond_1 & 3u;
                    v_53 = v_52 * 8u;
                    v_54 = v_53 & 31u;
                    v_55 = v_51 >> ((v_54 & 31u));
                    v_56 = v_55 & 255u;
                    break;
                }
                v_57 = v_42 == 7u;
                if (v_57) {
                    v_58 = v_56 << 24u;
                    v_59 = int(v_58);
                    v_60 = v_59 >> 24;
                    LoadI8U8_ret_1 = v_60;
                    break;
                }
                v_61 = int(v_56);
                LoadI8U8_ret_1 = v_61;
                break;
            }
            wz = LoadI8U8_ret_1;
        } else {
            wz = 0;
        }
        v_62 = ip.cin;
        v_63 = ip.groups;
        v_64 = v_62 / v_63;
        v_65 = v_18 / v_63;
        v_66 = v_19 / v_65;
        sum = 0;
        c = 0u;
        while (true) {
            v_67 = c < v_64;
            if (!(v_67)) {
                break;
            }
            v_68 = ip.xoff;
            v_69 = v_20 * v_62;
            v_70 = v_66 * v_64;
            v_71 = v_69 + v_70;
            v_72 = v_71 + c;
            v_73 = ip.h;
            v_74 = v_72 * v_73;
            v_75 = ip.w;
            v_76 = v_74 * v_75;
            v_77 = v_68 + v_76;
            v_78 = ip.woff;
            v_79 = v_19 * v_64;
            v_80 = v_79 + c;
            v_81 = ip.kh;
            v_82 = v_80 * v_81;
            v_83 = ip.kw;
            v_84 = v_82 * v_83;
            v_85 = v_78 + v_84;
            sum_1 = sum;
            ky = 0u;
            while (true) {
                v_86 = ky < v_81;
                if (!(v_86)) {
                    break;
                }
                v_87 = ip.sh;
                v_88 = v_16 * v_87;
                v_89 = ip.dh;
                v_90 = ky * v_89;
                v_91 = v_88 + v_90;
                v_92 = int(v_91);
                v_93 = ip.pt;
                v_94 = int(v_93);
                v_95 = v_92 - v_94;
                v_96 = v_95 < 0;
                if (v_96) {
                    sc = v_96;
                } else {
                    v_97 = int(v_73);
                    v_98 = v_95 >= v_97;
                    sc = v_98;
                }
                if (sc) {
                    sum_2 = sum_1;
                    v_99 = ky + 1u;
                    sum_1 = sum_2;
                    ky = v_99;
                    continue;
                }
                sum_3 = sum_1;
                kx = 0u;
                while (true) {
                    v_100 = kx < v_83;
                    if (!(v_100)) {
                        break;
                    }
                    v_101 = ip.sw;
                    v_102 = v_13 * v_101;
                    v_103 = ip.dw;
                    v_104 = kx * v_103;
                    v_105 = v_102 + v_104;
                    v_106 = int(v_105);
                    v_107 = ip.pl;
                    v_108 = int(v_107);
                    v_109 = v_106 - v_108;
                    v_110 = v_109 < 0;
                    if (v_110) {
                        sc_1 = v_110;
                    } else {
                        v_111 = int(v_75);
                        v_112 = v_109 >= v_111;
                        sc_1 = v_112;
                    }
                    if (sc_1) {
                        sum_4 = sum_3;
                        v_113 = kx + 1u;
                        sum_3 = sum_4;
                        kx = v_113;
                        continue;
                    }
                    v_114 = ip.xt;
                    v_115 = uint(v_95);
                    v_116 = v_115 * v_75;
                    v_117 = v_77 + v_116;
                    v_118 = uint(v_109);
                    v_119 = v_117 + v_118;
                    while (true) {
                        while (true) {
                            v_120 = v_119 >> 2u;
                            v_121 = v_120 * 4u;
                            v_122 = v_121 >> 2u;
                            v_123 = IX.data[v_122];
                            v_124 = v_119 & 3u;
                            v_125 = v_124 * 8u;
                            v_126 = v_125 & 31u;
                            v_127 = v_123 >> ((v_126 & 31u));
                            v_128 = v_127 & 255u;
                            break;
                        }
                        v_129 = v_114 == 7u;
                        if (v_129) {
                            v_130 = v_128 << 24u;
                            v_131 = int(v_130);
                            v_132 = v_131 >> 24;
                            LoadI8U8_ret_2 = v_132;
                            break;
                        }
                        v_133 = int(v_128);
                        LoadI8U8_ret_2 = v_133;
                        break;
                    }
                    v_134 = LoadI8U8_ret_2 - cond;
                    v_135 = ip.wt;
                    v_136 = ky * v_83;
                    v_137 = v_85 + v_136;
                    v_138 = v_137 + kx;
                    while (true) {
                        while (true) {
                            v_139 = v_138 >> 2u;
                            v_140 = v_139 * 4u;
                            v_141 = v_140 >> 2u;
                            v_142 = IW.data[v_141];
                            v_143 = v_138 & 3u;
                            v_144 = v_143 * 8u;
                            v_145 = v_144 & 31u;
                            v_146 = v_142 >> ((v_145 & 31u));
                            v_147 = v_146 & 255u;
                            break;
                        }
                        v_148 = v_135 == 7u;
                        if (v_148) {
                            v_149 = v_147 << 24u;
                            v_150 = int(v_149);
                            v_151 = v_150 >> 24;
                            LoadI8U8_ret_3 = v_151;
                            break;
                        }
                        v_152 = int(v_147);
                        LoadI8U8_ret_3 = v_152;
                        break;
                    }
                    v_153 = LoadI8U8_ret_3 - wz;
                    v_154 = v_134 * v_153;
                    v_155 = sum_3 + v_154;
                    sum_4 = v_155;
                    v_113 = kx + 1u;
                    sum_3 = sum_4;
                    kx = v_113;
                }
                sum_2 = sum_3;
                v_99 = ky + 1u;
                sum_1 = sum_2;
                ky = v_99;
            }
            v_156 = c + 1u;
            sum = sum_1;
            c = v_156;
        }
        v_157 = ip.ooff;
        v_158 = v_157 + v_9;
        v_159 = v_158 * 4u;
        v_160 = v_159 >> 2u;
        v_161 = uint(sum);
        IO.data[v_160] = v_161;
        break;
    }
    return;
}

