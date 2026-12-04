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

kernel void IntFill(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(1)]],
    uint3 IntFill_gid_in [[threadgroup_position_in_grid]],
    uint3 IntFill_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 IntFill_gid = uint3(IntFill_gid_in);
    thread uint3 IntFill_tid = uint3(IntFill_tid_in);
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
    uint v_22;
    uint v_23;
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
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    bool v_42;
    bool v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint cond;
    uint word;
    uint l;
    bool v_47;
    uint v_48;
    int v_49;
    int v_50;
    int v_51;
    bool v_52;
    bool sc_2;
    int v_53;
    bool v_54;
    uint word_1;
    uint v_55;
    uint v_56;
    uint v_57;
    uint v_58;
    bool v_59;
    uint cond_1;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint cond_2;
    uint v_67;
    uint v_68;
    uint v_69;
    v = IntFill_gid;
    v_1 = IntFill_tid;
    while (true) {
        v_2 = ip.ty;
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
            v_9 = ip.gridX;
            v_10 = v.y;
            v_11 = v_10 * v_9;
            v_12 = v.x;
            v_13 = v_11 + v_12;
            v_14 = v_13 * 256u;
            v_15 = v_1.x;
            v_16 = v_14 + v_15;
            v_17 = ip.n;
            v_18 = v_16 >= v_17;
            if (v_18) {
                break;
            }
            v_19 = ip.ooff;
            v_20 = v_19 + v_16;
            v_21 = ip.v0;
            v_22 = ip.v1;
            v_23 = v_20 * 8u;
            v_24 = v_23 >> 2u;
            IO.data[v_24] = v_21;
            v_25 = v_23 + 4u;
            v_26 = v_25 >> 2u;
            IO.data[v_26] = v_22;
            break;
        }
        v_27 = 4u / TSize_ret;
        v_28 = ip.gridX;
        v_29 = v.y;
        v_30 = v_29 * v_28;
        v_31 = v.x;
        v_32 = v_30 + v_31;
        v_33 = v_32 * 256u;
        v_34 = v_1.x;
        v_35 = v_33 + v_34;
        v_36 = ip.ooff;
        v_37 = v_36 / v_27;
        v_38 = v_35 + v_37;
        v_39 = v_38 * v_27;
        v_40 = ip.n;
        v_41 = v_36 + v_40;
        v_42 = v_39 >= v_41;
        if (v_42) {
            break;
        }
        v_43 = v_27 > 1u;
        if (v_43) {
            v_44 = v_38 * 4u;
            v_45 = v_44 >> 2u;
            v_46 = IO.data[v_45];
            cond = v_46;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_47 = l < v_27;
            if (!(v_47)) {
                break;
            }
            v_48 = v_39 + l;
            v_49 = int(v_48);
            v_50 = int(v_36);
            v_51 = v_49 - v_50;
            v_52 = v_51 < 0;
            if (v_52) {
                sc_2 = v_52;
            } else {
                v_53 = int(v_40);
                v_54 = v_51 >= v_53;
                sc_2 = v_54;
            }
            if (sc_2) {
                word_1 = word;
                v_55 = l + 1u;
                word = word_1;
                l = v_55;
                continue;
            }
            if (v_43) {
                v_56 = ip.v0;
                v_57 = TSize_ret * 8u;
                v_58 = l * v_57;
                v_59 = TSize_ret == 2u;
                if (v_59) {
                    cond_1 = 65535u;
                } else {
                    cond_1 = 255u;
                }
                v_60 = v_58 & 31u;
                v_61 = cond_1 << ((v_60 & 31u));
                v_62 = ~v_61;
                v_63 = word & v_62;
                v_64 = v_56 << ((v_60 & 31u));
                v_65 = v_64 & v_61;
                v_66 = v_63 | v_65;
                cond_2 = v_66;
            } else {
                v_67 = ip.v0;
                cond_2 = v_67;
            }
            word_1 = cond_2;
            v_55 = l + 1u;
            word = word_1;
            l = v_55;
        }
        v_68 = v_38 * 4u;
        v_69 = v_68 >> 2u;
        IO.data[v_69] = word;
        break;
    }
    return;
}

