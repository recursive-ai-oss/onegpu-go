// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct IntParams_mem {
    uint n;
    uint aoff;
    uint boff;
    uint ooff;
    uint op;
    uint ty;
    uint gridX;
    uint pad0;
    uint v0;
    uint v1;
    uint v2;
    uint v3;
    uint dims[6];
    uint sa[6];
    uint sb[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(IntParams_mem) == 120, "IntParams_mem size");
static_assert(__builtin_offsetof(IntParams_mem, n) == 0, "IntParams_mem.n offset");
static_assert(__builtin_offsetof(IntParams_mem, aoff) == 4, "IntParams_mem.aoff offset");
static_assert(__builtin_offsetof(IntParams_mem, boff) == 8, "IntParams_mem.boff offset");
static_assert(__builtin_offsetof(IntParams_mem, ooff) == 12, "IntParams_mem.ooff offset");
static_assert(__builtin_offsetof(IntParams_mem, op) == 16, "IntParams_mem.op offset");
static_assert(__builtin_offsetof(IntParams_mem, ty) == 20, "IntParams_mem.ty offset");
static_assert(__builtin_offsetof(IntParams_mem, gridX) == 24, "IntParams_mem.gridX offset");
static_assert(__builtin_offsetof(IntParams_mem, pad0) == 28, "IntParams_mem.pad0 offset");
static_assert(__builtin_offsetof(IntParams_mem, v0) == 32, "IntParams_mem.v0 offset");
static_assert(__builtin_offsetof(IntParams_mem, v1) == 36, "IntParams_mem.v1 offset");
static_assert(__builtin_offsetof(IntParams_mem, v2) == 40, "IntParams_mem.v2 offset");
static_assert(__builtin_offsetof(IntParams_mem, v3) == 44, "IntParams_mem.v3 offset");
static_assert(__builtin_offsetof(IntParams_mem, dims) == 48, "IntParams_mem.dims offset");
static_assert(__builtin_offsetof(IntParams_mem, sa) == 72, "IntParams_mem.sa offset");
static_assert(__builtin_offsetof(IntParams_mem, sb) == 96, "IntParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void IntCompare(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(3)]],
    uint3 IntCompare_gid_in [[threadgroup_position_in_grid]],
    uint3 IntCompare_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 IntCompare_gid = uint3(IntCompare_gid_in);
    thread uint3 IntCompare_tid = uint3(IntCompare_tid_in);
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
    int d;
    uint ia;
    uint ib;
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
    uint v_54;
    uint v_55;
    uint v_56;
    bool v_57;
    uint v_58;
    bool v_59;
    bool v_60;
    bool Less64_ret;
    bool v_61;
    bool sc_1;
    bool v_62;
    bool v_63;
    bool sc_2;
    bool v_64;
    bool v_65;
    bool sc_3;
    bool lt;
    bool eq;
    bool v_66;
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
    bool v_85;
    bool v_86;
    bool lt_1;
    bool eq_1;
    uint v_87;
    uint v_88;
    uint v_89;
    int v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    int v_94;
    bool v_95;
    bool v_96;
    uint v_97;
    bool v_98;
    bool r_1;
    bool v_99;
    bool v_100;
    bool sc_4;
    bool sc_5;
    uint cond;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    v = IntCompare_gid;
    v_1 = IntCompare_tid;
    while (true) {
        v_2 = ip.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = ip.ooff;
        v_11 = v_10 / 4u;
        v_12 = v_9 + v_11;
        v_13 = v_12 * 4u;
        v_14 = ip.n;
        v_15 = v_10 + v_14;
        v_16 = v_13 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_13 >> 2u;
        v_18 = IO.data[v_17];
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
            v_29 = ip.aoff;
            v_30 = ip.boff;
            r = v_28;
            d = 5;
            ia = v_29;
            ib = v_30;
            while (true) {
                v_31 = d >= 0;
                if (!(v_31)) {
                    break;
                }
                t = d;
                v_32 = ip.dims[t];
                v_33 = r % v_32;
                v_34 = r / v_32;
                t_1 = d;
                v_35 = ip.sa[t_1];
                v_36 = v_33 * v_35;
                v_37 = ia + v_36;
                t_2 = d;
                v_38 = ip.sb[t_2];
                v_39 = v_33 * v_38;
                v_40 = ib + v_39;
                v_41 = d - 1;
                r = v_34;
                d = v_41;
                ia = v_37;
                ib = v_40;
            }
            v_42 = ip.ty;
            v_43 = v_42 == 5u;
            if (v_43) {
                v_44 = ia * 8u;
                v_45 = v_44 >> 2u;
                v_46 = IA.data[v_45];
                v_47 = v_44 + 4u;
                v_48 = v_47 >> 2u;
                v_49 = IA.data[v_48];
                v_50 = ib * 8u;
                v_51 = v_50 >> 2u;
                v_52 = IB.data[v_51];
                v_53 = v_50 + 4u;
                v_54 = v_53 >> 2u;
                v_55 = IB.data[v_54];
                while (true) {
                    v_56 = v_49 & 2147483648u;
                    v_57 = v_56 != 0u;
                    v_58 = v_55 & 2147483648u;
                    v_59 = v_58 != 0u;
                    v_60 = v_57 != v_59;
                    if (v_60) {
                        Less64_ret = v_57;
                        break;
                    }
                    v_61 = v_49 < v_55;
                    if (v_61) {
                        sc_1 = v_61;
                    } else {
                        v_62 = v_49 == v_55;
                        if (v_62) {
                            v_63 = v_46 < v_52;
                            sc_2 = v_63;
                        } else {
                            sc_2 = v_62;
                        }
                        sc_1 = sc_2;
                    }
                    Less64_ret = sc_1;
                    break;
                }
                v_64 = v_46 == v_52;
                if (v_64) {
                    v_65 = v_49 == v_55;
                    sc_3 = v_65;
                } else {
                    sc_3 = v_64;
                }
                lt = Less64_ret;
                eq = sc_3;
            } else {
                v_66 = v_42 == 6u;
                if (v_66) {
                    while (true) {
                        v_67 = ia >> 2u;
                        v_68 = v_67 * 4u;
                        v_69 = v_68 >> 2u;
                        v_70 = IA.data[v_69];
                        v_71 = ia & 3u;
                        v_72 = v_71 * 8u;
                        v_73 = v_72 & 31u;
                        v_74 = v_70 >> ((v_73 & 31u));
                        v_75 = v_74 & 255u;
                        break;
                    }
                    while (true) {
                        v_76 = ib >> 2u;
                        v_77 = v_76 * 4u;
                        v_78 = v_77 >> 2u;
                        v_79 = IB.data[v_78];
                        v_80 = ib & 3u;
                        v_81 = v_80 * 8u;
                        v_82 = v_81 & 31u;
                        v_83 = v_79 >> ((v_82 & 31u));
                        v_84 = v_83 & 255u;
                        break;
                    }
                    v_85 = v_75 < v_84;
                    v_86 = v_75 == v_84;
                    lt_1 = v_85;
                    eq_1 = v_86;
                } else {
                    v_87 = ia * 4u;
                    v_88 = v_87 >> 2u;
                    v_89 = IA.data[v_88];
                    v_90 = int(v_89);
                    v_91 = ib * 4u;
                    v_92 = v_91 >> 2u;
                    v_93 = IB.data[v_92];
                    v_94 = int(v_93);
                    v_95 = v_90 < v_94;
                    v_96 = v_90 == v_94;
                    lt_1 = v_95;
                    eq_1 = v_96;
                }
                lt = lt_1;
                eq = eq_1;
            }
            v_97 = ip.op;
            switch (v_97) {
            default:
            {
                v_98 = !lt;
                r_1 = v_98;
                break;
            }
            case 0u:
            {
                r_1 = eq;
                break;
            }
            case 1u:
            {
                r_1 = lt;
                break;
            }
            case 2u:
            {
                v_99 = !lt;
                if (v_99) {
                    v_100 = !eq;
                    sc_4 = v_100;
                } else {
                    sc_4 = v_99;
                }
                r_1 = sc_4;
                break;
            }
            case 3u:
            {
                if (lt) {
                    sc_5 = lt;
                } else {
                    sc_5 = eq;
                }
                r_1 = sc_5;
                break;
            }
            }
            if (r_1) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_101 = l * 8u;
            v_102 = v_101 & 31u;
            v_103 = 255u << ((v_102 & 31u));
            v_104 = ~v_103;
            v_105 = word & v_104;
            v_106 = cond << ((v_102 & 31u));
            v_107 = v_106 & v_103;
            v_108 = v_105 | v_107;
            word_1 = v_108;
            v_27 = l + 1u;
            word = word_1;
            l = v_27;
        }
        IO.data[v_17] = word;
        break;
    }
    return;
}

