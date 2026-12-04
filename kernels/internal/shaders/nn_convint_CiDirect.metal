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
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 CiDirect_gid = uint3(CiDirect_gid_in);
    thread uint3 CiDirect_tid = uint3(CiDirect_tid_in);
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
    bool v_12;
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
    uint v_23;
    bool v_24;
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
    uint v_35;
    bool v_36;
    uint v_37;
    int v_38;
    int v_39;
    int LoadI8U8_ret;
    int v_40;
    int cond;
    uint v_41;
    bool v_42;
    uint v_43;
    uint v_44;
    bool v_45;
    uint v_46;
    uint v_47;
    uint cond_1;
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
    bool v_58;
    uint v_59;
    int v_60;
    int v_61;
    int LoadI8U8_ret_1;
    int v_62;
    int wz;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    int sum;
    uint c;
    bool v_68;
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
    int sum_1;
    uint ky;
    bool v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    int v_93;
    uint v_94;
    int v_95;
    int v_96;
    bool v_97;
    bool sc;
    int v_98;
    bool v_99;
    int sum_2;
    uint v_100;
    int sum_3;
    uint kx;
    bool v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    int v_107;
    uint v_108;
    int v_109;
    int v_110;
    bool v_111;
    bool sc_1;
    int v_112;
    bool v_113;
    int sum_4;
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
    bool v_130;
    uint v_131;
    int v_132;
    int v_133;
    int LoadI8U8_ret_2;
    int v_134;
    int v_135;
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
    bool v_149;
    uint v_150;
    int v_151;
    int v_152;
    int LoadI8U8_ret_3;
    int v_153;
    int v_154;
    int v_155;
    int v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = CiDirect_gid;
    v_2 = CiDirect_tid;
    while (true) {
        v_3 = ip.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = ip.n;
        v_12 = v_10 >= v_11;
        if (v_12) {
            break;
        }
        v_13 = ip.ow;
        v_14 = v_10 % v_13;
        v_15 = v_10 / v_13;
        v_16 = ip.oh;
        v_17 = v_15 % v_16;
        v_18 = v_15 / v_16;
        v_19 = ip.cout;
        v_20 = v_18 % v_19;
        v_21 = v_18 / v_19;
        v_22 = ip.flags;
        v_23 = v_22 & 1u;
        v_24 = v_23 != 0u;
        if (v_24) {
            v_25 = ip.xt;
            v_26 = ip.xzoff;
            while (true) {
                while (true) {
                    v_27 = v_26 >> 2u;
                    v_28 = v_27 * 4u;
                    v_29 = v_28 >> 2u;
                    v_30 = IXZ.data[v_29];
                    v_31 = v_26 & 3u;
                    v_32 = v_31 * 8u;
                    v_33 = v_32 & 31u;
                    v_34 = v_30 >> ((v_33 & 31u));
                    v_35 = v_34 & 255u;
                    break;
                }
                v_36 = v_25 == 7u;
                if (v_36) {
                    v_37 = v_35 << 24u;
                    v_38 = int(v_37);
                    v_39 = v_38 >> 24;
                    LoadI8U8_ret = v_39;
                    break;
                }
                v_40 = int(v_35);
                LoadI8U8_ret = v_40;
                break;
            }
            cond = LoadI8U8_ret;
        } else {
            cond = 0;
        }
        v_41 = v_22 & 2u;
        v_42 = v_41 != 0u;
        if (v_42) {
            v_43 = ip.wt;
            v_44 = v_22 & 4u;
            v_45 = v_44 != 0u;
            if (v_45) {
                v_46 = ip.wzoff;
                v_47 = v_46 + v_20;
                cond_1 = v_47;
            } else {
                v_48 = ip.wzoff;
                cond_1 = v_48;
            }
            while (true) {
                while (true) {
                    v_49 = cond_1 >> 2u;
                    v_50 = v_49 * 4u;
                    v_51 = v_50 >> 2u;
                    v_52 = IWZ.data[v_51];
                    v_53 = cond_1 & 3u;
                    v_54 = v_53 * 8u;
                    v_55 = v_54 & 31u;
                    v_56 = v_52 >> ((v_55 & 31u));
                    v_57 = v_56 & 255u;
                    break;
                }
                v_58 = v_43 == 7u;
                if (v_58) {
                    v_59 = v_57 << 24u;
                    v_60 = int(v_59);
                    v_61 = v_60 >> 24;
                    LoadI8U8_ret_1 = v_61;
                    break;
                }
                v_62 = int(v_57);
                LoadI8U8_ret_1 = v_62;
                break;
            }
            wz = LoadI8U8_ret_1;
        } else {
            wz = 0;
        }
        v_63 = ip.cin;
        v_64 = ip.groups;
        v_65 = v_63 / v_64;
        v_66 = v_19 / v_64;
        v_67 = v_20 / v_66;
        sum = 0;
        c = 0u;
        while (true) {
            v_68 = c < v_65;
            if (!(v_68)) {
                break;
            }
            v_69 = ip.xoff;
            v_70 = v_21 * v_63;
            v_71 = v_67 * v_65;
            v_72 = v_70 + v_71;
            v_73 = v_72 + c;
            v_74 = ip.h;
            v_75 = v_73 * v_74;
            v_76 = ip.w;
            v_77 = v_75 * v_76;
            v_78 = v_69 + v_77;
            v_79 = ip.woff;
            v_80 = v_20 * v_65;
            v_81 = v_80 + c;
            v_82 = ip.kh;
            v_83 = v_81 * v_82;
            v_84 = ip.kw;
            v_85 = v_83 * v_84;
            v_86 = v_79 + v_85;
            sum_1 = sum;
            ky = 0u;
            while (true) {
                v_87 = ky < v_82;
                if (!(v_87)) {
                    break;
                }
                v_88 = ip.sh;
                v_89 = v_17 * v_88;
                v_90 = ip.dh;
                v_91 = ky * v_90;
                v_92 = v_89 + v_91;
                v_93 = int(v_92);
                v_94 = ip.pt;
                v_95 = int(v_94);
                v_96 = v_93 - v_95;
                v_97 = v_96 < 0;
                if (v_97) {
                    sc = v_97;
                } else {
                    v_98 = int(v_74);
                    v_99 = v_96 >= v_98;
                    sc = v_99;
                }
                if (sc) {
                    sum_2 = sum_1;
                    v_100 = ky + 1u;
                    sum_1 = sum_2;
                    ky = v_100;
                    continue;
                }
                sum_3 = sum_1;
                kx = 0u;
                while (true) {
                    v_101 = kx < v_84;
                    if (!(v_101)) {
                        break;
                    }
                    v_102 = ip.sw;
                    v_103 = v_14 * v_102;
                    v_104 = ip.dw;
                    v_105 = kx * v_104;
                    v_106 = v_103 + v_105;
                    v_107 = int(v_106);
                    v_108 = ip.pl;
                    v_109 = int(v_108);
                    v_110 = v_107 - v_109;
                    v_111 = v_110 < 0;
                    if (v_111) {
                        sc_1 = v_111;
                    } else {
                        v_112 = int(v_76);
                        v_113 = v_110 >= v_112;
                        sc_1 = v_113;
                    }
                    if (sc_1) {
                        sum_4 = sum_3;
                        v_114 = kx + 1u;
                        sum_3 = sum_4;
                        kx = v_114;
                        continue;
                    }
                    v_115 = ip.xt;
                    v_116 = uint(v_96);
                    v_117 = v_116 * v_76;
                    v_118 = v_78 + v_117;
                    v_119 = uint(v_110);
                    v_120 = v_118 + v_119;
                    while (true) {
                        while (true) {
                            v_121 = v_120 >> 2u;
                            v_122 = v_121 * 4u;
                            v_123 = v_122 >> 2u;
                            v_124 = IX.data[v_123];
                            v_125 = v_120 & 3u;
                            v_126 = v_125 * 8u;
                            v_127 = v_126 & 31u;
                            v_128 = v_124 >> ((v_127 & 31u));
                            v_129 = v_128 & 255u;
                            break;
                        }
                        v_130 = v_115 == 7u;
                        if (v_130) {
                            v_131 = v_129 << 24u;
                            v_132 = int(v_131);
                            v_133 = v_132 >> 24;
                            LoadI8U8_ret_2 = v_133;
                            break;
                        }
                        v_134 = int(v_129);
                        LoadI8U8_ret_2 = v_134;
                        break;
                    }
                    v_135 = LoadI8U8_ret_2 - cond;
                    v_136 = ip.wt;
                    v_137 = ky * v_84;
                    v_138 = v_86 + v_137;
                    v_139 = v_138 + kx;
                    while (true) {
                        while (true) {
                            v_140 = v_139 >> 2u;
                            v_141 = v_140 * 4u;
                            v_142 = v_141 >> 2u;
                            v_143 = IW.data[v_142];
                            v_144 = v_139 & 3u;
                            v_145 = v_144 * 8u;
                            v_146 = v_145 & 31u;
                            v_147 = v_143 >> ((v_146 & 31u));
                            v_148 = v_147 & 255u;
                            break;
                        }
                        v_149 = v_136 == 7u;
                        if (v_149) {
                            v_150 = v_148 << 24u;
                            v_151 = int(v_150);
                            v_152 = v_151 >> 24;
                            LoadI8U8_ret_3 = v_152;
                            break;
                        }
                        v_153 = int(v_148);
                        LoadI8U8_ret_3 = v_153;
                        break;
                    }
                    v_154 = LoadI8U8_ret_3 - wz;
                    v_155 = v_135 * v_154;
                    v_156 = sum_3 + v_155;
                    sum_4 = v_156;
                    v_114 = kx + 1u;
                    sum_3 = sum_4;
                    kx = v_114;
                }
                sum_2 = sum_3;
                v_100 = ky + 1u;
                sum_1 = sum_2;
                ky = v_100;
            }
            v_157 = c + 1u;
            sum = sum_1;
            c = v_157;
        }
        v_158 = ip.ooff;
        v_159 = v_158 + v_10;
        v_160 = v_159 * 4u;
        v_161 = v_160 >> 2u;
        v_162 = uint(sum);
        IO.data[v_161] = v_162;
        break;
    }
    return;
}

