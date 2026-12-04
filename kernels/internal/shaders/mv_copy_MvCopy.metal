// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct CopyParams_mem {
    uint n;
    uint xoff;
    uint ooff;
    uint sz;
    uint gridX;
    uint pad0;
    uint pad1;
    uint pad2;
    uint dims[6];
    int st[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(CopyParams_mem) == 80, "CopyParams_mem size");
static_assert(__builtin_offsetof(CopyParams_mem, n) == 0, "CopyParams_mem.n offset");
static_assert(__builtin_offsetof(CopyParams_mem, xoff) == 4, "CopyParams_mem.xoff offset");
static_assert(__builtin_offsetof(CopyParams_mem, ooff) == 8, "CopyParams_mem.ooff offset");
static_assert(__builtin_offsetof(CopyParams_mem, sz) == 12, "CopyParams_mem.sz offset");
static_assert(__builtin_offsetof(CopyParams_mem, gridX) == 16, "CopyParams_mem.gridX offset");
static_assert(__builtin_offsetof(CopyParams_mem, pad0) == 20, "CopyParams_mem.pad0 offset");
static_assert(__builtin_offsetof(CopyParams_mem, pad1) == 24, "CopyParams_mem.pad1 offset");
static_assert(__builtin_offsetof(CopyParams_mem, pad2) == 28, "CopyParams_mem.pad2 offset");
static_assert(__builtin_offsetof(CopyParams_mem, dims) == 32, "CopyParams_mem.dims offset");
static_assert(__builtin_offsetof(CopyParams_mem, st) == 56, "CopyParams_mem.st offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void MvCopy(
    constant CopyParams_mem& cp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(2)]],
    uint3 MvCopy_gid_in [[threadgroup_position_in_grid]],
    uint3 MvCopy_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 MvCopy_gid = uint3(MvCopy_gid_in);
    thread uint3 MvCopy_tid = uint3(MvCopy_tid_in);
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
    int v_18;
    uint r;
    int ix;
    int d;
    bool v_19;
    int t;
    uint v_20;
    uint v_21;
    uint v_22;
    int v_23;
    int t_1;
    int v_24;
    int v_25;
    int v_26;
    int v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    bool v_54;
    bool v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    uint cond;
    uint word;
    uint l;
    bool v_59;
    uint v_60;
    int v_61;
    int v_62;
    int v_63;
    bool v_64;
    bool sc;
    int v_65;
    bool v_66;
    uint word_1;
    uint v_67;
    uint v_68;
    uint v_69;
    int v_70;
    uint r_1;
    int ix_1;
    int d_1;
    bool v_71;
    int t_2;
    uint v_72;
    uint v_73;
    uint v_74;
    int v_75;
    int t_3;
    int v_76;
    int v_77;
    int v_78;
    int v_79;
    uint v_80;
    bool v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint LoadBits_ret;
    bool v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    bool v_106;
    uint cond_1;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    uint cond_2;
    uint v_114;
    uint v_115;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = MvCopy_gid;
    v_2 = MvCopy_tid;
    while (true) {
        v_3 = cp.sz;
        v_4 = v_3 == 8u;
        if (v_4) {
            v_5 = cp.gridX;
            v_6 = v_1.y;
            v_7 = v_6 * v_5;
            v_8 = v_1.x;
            v_9 = v_7 + v_8;
            v_10 = v_9 * 256u;
            v_11 = v_2.x;
            v_12 = v_10 + v_11;
            v_13 = cp.n;
            v_14 = v_12 >= v_13;
            if (v_14) {
                break;
            }
            v_15 = cp.ooff;
            v_16 = v_15 + v_12;
            v_17 = cp.xoff;
            v_18 = int(v_17);
            r = v_12;
            ix = v_18;
            d = 5;
            while (true) {
                v_19 = d >= 0;
                if (!(v_19)) {
                    break;
                }
                t = d;
                v_20 = cp.dims[t];
                v_21 = r % v_20;
                v_22 = r / v_20;
                v_23 = int(v_21);
                t_1 = d;
                v_24 = cp.st[t_1];
                v_25 = v_23 * v_24;
                v_26 = ix + v_25;
                v_27 = d - 1;
                r = v_22;
                ix = v_26;
                d = v_27;
            }
            v_28 = uint(ix);
            v_29 = v_28 * 8u;
            v_30 = v_29 >> 2u;
            v_31 = CX.data[v_30];
            v_32 = v_29 + 4u;
            v_33 = v_32 >> 2u;
            v_34 = CX.data[v_33];
            v_35 = v_16 * 8u;
            v_36 = v_35 >> 2u;
            CO.data[v_36] = v_31;
            v_37 = v_35 + 4u;
            v_38 = v_37 >> 2u;
            CO.data[v_38] = v_34;
            break;
        }
        v_39 = 4u / v_3;
        v_40 = cp.gridX;
        v_41 = v_1.y;
        v_42 = v_41 * v_40;
        v_43 = v_1.x;
        v_44 = v_42 + v_43;
        v_45 = v_44 * 256u;
        v_46 = v_2.x;
        v_47 = v_45 + v_46;
        v_48 = cp.ooff;
        v_49 = v_48 / v_39;
        v_50 = v_47 + v_49;
        v_51 = v_50 * v_39;
        v_52 = cp.n;
        v_53 = v_48 + v_52;
        v_54 = v_51 >= v_53;
        if (v_54) {
            break;
        }
        v_55 = v_39 > 1u;
        if (v_55) {
            v_56 = v_50 * 4u;
            v_57 = v_56 >> 2u;
            v_58 = CO.data[v_57];
            cond = v_58;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_59 = l < v_39;
            if (!(v_59)) {
                break;
            }
            v_60 = v_51 + l;
            v_61 = int(v_60);
            v_62 = int(v_48);
            v_63 = v_61 - v_62;
            v_64 = v_63 < 0;
            if (v_64) {
                sc = v_64;
            } else {
                v_65 = int(v_52);
                v_66 = v_63 >= v_65;
                sc = v_66;
            }
            if (sc) {
                word_1 = word;
                v_67 = l + 1u;
                word = word_1;
                l = v_67;
                continue;
            }
            v_68 = uint(v_63);
            v_69 = cp.xoff;
            v_70 = int(v_69);
            r_1 = v_68;
            ix_1 = v_70;
            d_1 = 5;
            while (true) {
                v_71 = d_1 >= 0;
                if (!(v_71)) {
                    break;
                }
                t_2 = d_1;
                v_72 = cp.dims[t_2];
                v_73 = r_1 % v_72;
                v_74 = r_1 / v_72;
                v_75 = int(v_73);
                t_3 = d_1;
                v_76 = cp.st[t_3];
                v_77 = v_75 * v_76;
                v_78 = ix_1 + v_77;
                v_79 = d_1 - 1;
                r_1 = v_74;
                ix_1 = v_78;
                d_1 = v_79;
            }
            v_80 = uint(ix_1);
            while (true) {
                v_81 = v_3 == 4u;
                if (v_81) {
                    v_82 = v_80 * 4u;
                    v_83 = v_82 >> 2u;
                    v_84 = CX.data[v_83];
                    LoadBits_ret = v_84;
                    break;
                }
                v_85 = v_3 == 2u;
                if (v_85) {
                    v_86 = v_80 >> 1u;
                    v_87 = v_86 * 4u;
                    v_88 = v_87 >> 2u;
                    v_89 = CX.data[v_88];
                    v_90 = v_80 & 1u;
                    v_91 = v_90 * 16u;
                    v_92 = v_91 & 31u;
                    v_93 = v_89 >> ((v_92 & 31u));
                    v_94 = v_93 & 65535u;
                    LoadBits_ret = v_94;
                    break;
                }
                v_95 = v_80 >> 2u;
                v_96 = v_95 * 4u;
                v_97 = v_96 >> 2u;
                v_98 = CX.data[v_97];
                v_99 = v_80 & 3u;
                v_100 = v_99 * 8u;
                v_101 = v_100 & 31u;
                v_102 = v_98 >> ((v_101 & 31u));
                v_103 = v_102 & 255u;
                LoadBits_ret = v_103;
                break;
            }
            if (v_55) {
                v_104 = v_3 * 8u;
                v_105 = l * v_104;
                v_106 = v_3 == 2u;
                if (v_106) {
                    cond_1 = 65535u;
                } else {
                    cond_1 = 255u;
                }
                v_107 = v_105 & 31u;
                v_108 = cond_1 << ((v_107 & 31u));
                v_109 = ~v_108;
                v_110 = word & v_109;
                v_111 = LoadBits_ret << ((v_107 & 31u));
                v_112 = v_111 & v_108;
                v_113 = v_110 | v_112;
                cond_2 = v_113;
            } else {
                cond_2 = LoadBits_ret;
            }
            word_1 = cond_2;
            v_67 = l + 1u;
            word = word_1;
            l = v_67;
        }
        v_114 = v_50 * 4u;
        v_115 = v_114 >> 2u;
        CO.data[v_115] = word;
        break;
    }
    return;
}

