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

kernel void IntRange(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(1)]],
    uint3 IntRange_gid_in [[threadgroup_position_in_grid]],
    uint3 IntRange_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread uint3 IntRange_gid = uint3(IntRange_gid_in);
    thread uint3 IntRange_tid = uint3(IntRange_tid_in);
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
    bool v_13;
    float v_14;
    uint v_15;
    float v_16;
    float v_17;
    uint v_18;
    float v_19;
    float v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    bool v_26;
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
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    bool v_57;
    uint cond;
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
    v = IntRange_gid;
    v_1 = IntRange_tid;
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
        v_12 = ip.ty;
        v_13 = v_12 == 0u;
        if (v_13) {
            v_14 = float(v_9);
            v_15 = ip.v2;
            v_16 = as_type<float>(v_15);
            v_17 = v_14 * v_16;
            v_18 = ip.v0;
            v_19 = as_type<float>(v_18);
            v_20 = v_17 + v_19;
            v_21 = ip.ooff;
            v_22 = v_21 + v_9;
            v_23 = v_22 * 4u;
            v_24 = v_23 >> 2u;
            v_25 = as_type<uint>(v_20);
            IO.data[v_24] = v_25;
        } else {
            v_26 = v_12 == 5u;
            if (v_26) {
                v_27 = ip.v0;
                v_28 = ip.v1;
                v_29 = ip.v2;
                v_30 = ip.v3;
                v_31 = v_29 & 65535u;
                v_32 = v_29 >> 16u;
                v_33 = v_9 & 65535u;
                v_34 = v_9 >> 16u;
                v_35 = v_31 * v_33;
                v_36 = v_31 * v_34;
                v_37 = v_32 * v_33;
                v_38 = v_32 * v_34;
                v_39 = v_35 >> 16u;
                v_40 = v_36 & 65535u;
                v_41 = v_39 + v_40;
                v_42 = v_37 & 65535u;
                v_43 = v_41 + v_42;
                v_44 = v_35 & 65535u;
                v_45 = v_43 << 16u;
                v_46 = v_44 | v_45;
                v_47 = v_36 >> 16u;
                v_48 = v_38 + v_47;
                v_49 = v_37 >> 16u;
                v_50 = v_48 + v_49;
                v_51 = v_43 >> 16u;
                v_52 = v_50 + v_51;
                v_53 = v_30 * v_9;
                v_54 = v_52 + v_53;
                v_55 = v_27 + v_46;
                v_56 = v_28 + v_54;
                v_57 = v_55 < v_27;
                if (v_57) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_58 = v_56 + cond;
                v_59 = ip.ooff;
                v_60 = v_59 + v_9;
                v_61 = v_60 * 8u;
                v_62 = v_61 >> 2u;
                IO.data[v_62] = v_55;
                v_63 = v_61 + 4u;
                v_64 = v_63 >> 2u;
                IO.data[v_64] = v_58;
            } else {
                v_65 = ip.ooff;
                v_66 = v_65 + v_9;
                v_67 = v_66 * 4u;
                v_68 = v_67 >> 2u;
                v_69 = ip.v0;
                v_70 = ip.v2;
                v_71 = v_70 * v_9;
                v_72 = v_69 + v_71;
                IO.data[v_68] = v_72;
            }
        }
        break;
    }
    return;
}

