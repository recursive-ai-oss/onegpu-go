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
    thread uint3 MvCopy_gid = uint3(MvCopy_gid_in);
    thread uint3 MvCopy_tid = uint3(MvCopy_tid_in);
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
    int v_17;
    uint r;
    int ix;
    int d;
    bool v_18;
    int t;
    uint v_19;
    uint v_20;
    uint v_21;
    int v_22;
    int t_1;
    int v_23;
    int v_24;
    int v_25;
    int v_26;
    uint v_27;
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
    bool v_53;
    bool v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    uint cond;
    uint word;
    uint l;
    bool v_58;
    uint v_59;
    int v_60;
    int v_61;
    int v_62;
    bool v_63;
    bool sc;
    int v_64;
    bool v_65;
    uint word_1;
    uint v_66;
    uint v_67;
    uint v_68;
    int v_69;
    uint r_1;
    int ix_1;
    int d_1;
    bool v_70;
    int t_2;
    uint v_71;
    uint v_72;
    uint v_73;
    int v_74;
    int t_3;
    int v_75;
    int v_76;
    int v_77;
    int v_78;
    uint v_79;
    bool v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint LoadBits_ret;
    bool v_84;
    uint v_85;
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
    bool v_105;
    uint cond_1;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint cond_2;
    uint v_113;
    uint v_114;
    v = MvCopy_gid;
    v_1 = MvCopy_tid;
    while (true) {
        v_2 = cp.sz;
        v_3 = v_2 == 8u;
        if (v_3) {
            v_4 = cp.gridX;
            v_5 = v.y;
            v_6 = v_5 * v_4;
            v_7 = v.x;
            v_8 = v_6 + v_7;
            v_9 = v_8 * 256u;
            v_10 = v_1.x;
            v_11 = v_9 + v_10;
            v_12 = cp.n;
            v_13 = v_11 >= v_12;
            if (v_13) {
                break;
            }
            v_14 = cp.ooff;
            v_15 = v_14 + v_11;
            v_16 = cp.xoff;
            v_17 = int(v_16);
            r = v_11;
            ix = v_17;
            d = 5;
            while (true) {
                v_18 = d >= 0;
                if (!(v_18)) {
                    break;
                }
                t = d;
                v_19 = cp.dims[t];
                v_20 = r % v_19;
                v_21 = r / v_19;
                v_22 = int(v_20);
                t_1 = d;
                v_23 = cp.st[t_1];
                v_24 = v_22 * v_23;
                v_25 = ix + v_24;
                v_26 = d - 1;
                r = v_21;
                ix = v_25;
                d = v_26;
            }
            v_27 = uint(ix);
            v_28 = v_27 * 8u;
            v_29 = v_28 >> 2u;
            v_30 = CX.data[v_29];
            v_31 = v_28 + 4u;
            v_32 = v_31 >> 2u;
            v_33 = CX.data[v_32];
            v_34 = v_15 * 8u;
            v_35 = v_34 >> 2u;
            CO.data[v_35] = v_30;
            v_36 = v_34 + 4u;
            v_37 = v_36 >> 2u;
            CO.data[v_37] = v_33;
            break;
        }
        v_38 = 4u / v_2;
        v_39 = cp.gridX;
        v_40 = v.y;
        v_41 = v_40 * v_39;
        v_42 = v.x;
        v_43 = v_41 + v_42;
        v_44 = v_43 * 256u;
        v_45 = v_1.x;
        v_46 = v_44 + v_45;
        v_47 = cp.ooff;
        v_48 = v_47 / v_38;
        v_49 = v_46 + v_48;
        v_50 = v_49 * v_38;
        v_51 = cp.n;
        v_52 = v_47 + v_51;
        v_53 = v_50 >= v_52;
        if (v_53) {
            break;
        }
        v_54 = v_38 > 1u;
        if (v_54) {
            v_55 = v_49 * 4u;
            v_56 = v_55 >> 2u;
            v_57 = CO.data[v_56];
            cond = v_57;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_58 = l < v_38;
            if (!(v_58)) {
                break;
            }
            v_59 = v_50 + l;
            v_60 = int(v_59);
            v_61 = int(v_47);
            v_62 = v_60 - v_61;
            v_63 = v_62 < 0;
            if (v_63) {
                sc = v_63;
            } else {
                v_64 = int(v_51);
                v_65 = v_62 >= v_64;
                sc = v_65;
            }
            if (sc) {
                word_1 = word;
                v_66 = l + 1u;
                word = word_1;
                l = v_66;
                continue;
            }
            v_67 = uint(v_62);
            v_68 = cp.xoff;
            v_69 = int(v_68);
            r_1 = v_67;
            ix_1 = v_69;
            d_1 = 5;
            while (true) {
                v_70 = d_1 >= 0;
                if (!(v_70)) {
                    break;
                }
                t_2 = d_1;
                v_71 = cp.dims[t_2];
                v_72 = r_1 % v_71;
                v_73 = r_1 / v_71;
                v_74 = int(v_72);
                t_3 = d_1;
                v_75 = cp.st[t_3];
                v_76 = v_74 * v_75;
                v_77 = ix_1 + v_76;
                v_78 = d_1 - 1;
                r_1 = v_73;
                ix_1 = v_77;
                d_1 = v_78;
            }
            v_79 = uint(ix_1);
            while (true) {
                v_80 = v_2 == 4u;
                if (v_80) {
                    v_81 = v_79 * 4u;
                    v_82 = v_81 >> 2u;
                    v_83 = CX.data[v_82];
                    LoadBits_ret = v_83;
                    break;
                }
                v_84 = v_2 == 2u;
                if (v_84) {
                    v_85 = v_79 >> 1u;
                    v_86 = v_85 * 4u;
                    v_87 = v_86 >> 2u;
                    v_88 = CX.data[v_87];
                    v_89 = v_79 & 1u;
                    v_90 = v_89 * 16u;
                    v_91 = v_90 & 31u;
                    v_92 = v_88 >> ((v_91 & 31u));
                    v_93 = v_92 & 65535u;
                    LoadBits_ret = v_93;
                    break;
                }
                v_94 = v_79 >> 2u;
                v_95 = v_94 * 4u;
                v_96 = v_95 >> 2u;
                v_97 = CX.data[v_96];
                v_98 = v_79 & 3u;
                v_99 = v_98 * 8u;
                v_100 = v_99 & 31u;
                v_101 = v_97 >> ((v_100 & 31u));
                v_102 = v_101 & 255u;
                LoadBits_ret = v_102;
                break;
            }
            if (v_54) {
                v_103 = v_2 * 8u;
                v_104 = l * v_103;
                v_105 = v_2 == 2u;
                if (v_105) {
                    cond_1 = 65535u;
                } else {
                    cond_1 = 255u;
                }
                v_106 = v_104 & 31u;
                v_107 = cond_1 << ((v_106 & 31u));
                v_108 = ~v_107;
                v_109 = word & v_108;
                v_110 = LoadBits_ret << ((v_106 & 31u));
                v_111 = v_110 & v_107;
                v_112 = v_109 | v_111;
                cond_2 = v_112;
            } else {
                cond_2 = LoadBits_ret;
            }
            word_1 = cond_2;
            v_66 = l + 1u;
            word = word_1;
            l = v_66;
        }
        v_113 = v_49 * 4u;
        v_114 = v_113 >> 2u;
        CO.data[v_114] = word;
        break;
    }
    return;
}

