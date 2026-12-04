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

kernel void IntUnary(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(2)]],
    uint3 IntUnary_gid_in [[threadgroup_position_in_grid]],
    uint3 IntUnary_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 IntUnary_gid = uint3(IntUnary_gid_in);
    thread uint3 IntUnary_tid = uint3(IntUnary_tid_in);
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
    uint v_24;
    bool v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    bool v_29;
    uint cond;
    uint v_30;
    uint cond_lo;
    uint cond_hi;
    uint v_31;
    bool v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    bool v_36;
    uint cond_1;
    uint v_37;
    uint cond_lo_1;
    uint cond_hi_1;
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
    bool v_48;
    uint v_49;
    uint cond_2;
    int v_50;
    bool v_51;
    uint v_52;
    uint cond_3;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    v = IntUnary_gid;
    v_1 = IntUnary_tid;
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
        v_13 = v_12 == 5u;
        if (v_13) {
            v_14 = ip.aoff;
            v_15 = v_14 + v_9;
            v_16 = v_15 * 8u;
            v_17 = v_16 >> 2u;
            v_18 = IA.data[v_17];
            v_19 = v_16 + 4u;
            v_20 = v_19 >> 2u;
            v_21 = IA.data[v_20];
            v_22 = ip.ooff;
            v_23 = v_22 + v_9;
            v_24 = ip.op;
            v_25 = v_24 == 0u;
            if (v_25) {
                v_26 = ~v_18;
                v_27 = v_26 + 1u;
                v_28 = ~v_21;
                v_29 = v_27 == 0u;
                if (v_29) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_30 = v_28 + cond;
                cond_lo = v_27;
                cond_hi = v_30;
            } else {
                v_31 = v_21 & 2147483648u;
                v_32 = v_31 != 0u;
                if (v_32) {
                    v_33 = ~v_18;
                    v_34 = v_33 + 1u;
                    v_35 = ~v_21;
                    v_36 = v_34 == 0u;
                    if (v_36) {
                        cond_1 = 1u;
                    } else {
                        cond_1 = 0u;
                    }
                    v_37 = v_35 + cond_1;
                    cond_lo_1 = v_34;
                    cond_hi_1 = v_37;
                } else {
                    cond_lo_1 = v_18;
                    cond_hi_1 = v_21;
                }
                cond_lo = cond_lo_1;
                cond_hi = cond_hi_1;
            }
            v_38 = v_23 * 8u;
            v_39 = v_38 >> 2u;
            IO.data[v_39] = cond_lo;
            v_40 = v_38 + 4u;
            v_41 = v_40 >> 2u;
            IO.data[v_41] = cond_hi;
        } else {
            v_42 = ip.aoff;
            v_43 = v_42 + v_9;
            v_44 = v_43 * 4u;
            v_45 = v_44 >> 2u;
            v_46 = IA.data[v_45];
            v_47 = ip.op;
            v_48 = v_47 == 0u;
            if (v_48) {
                v_49 = 0u - v_46;
                cond_2 = v_49;
            } else {
                v_50 = int(v_46);
                v_51 = v_50 < 0;
                if (v_51) {
                    v_52 = 0u - v_46;
                    cond_3 = v_52;
                } else {
                    cond_3 = v_46;
                }
                cond_2 = cond_3;
            }
            v_53 = ip.ooff;
            v_54 = v_53 + v_9;
            v_55 = v_54 * 4u;
            v_56 = v_55 >> 2u;
            IO.data[v_56] = cond_2;
        }
        break;
    }
    return;
}

