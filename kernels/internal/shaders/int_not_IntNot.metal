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

kernel void IntNot(
    constant IntParams_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IO [[buffer(2)]],
    uint3 IntNot_gid_in [[threadgroup_position_in_grid]],
    uint3 IntNot_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 IntNot_gid = uint3(IntNot_gid_in);
    thread uint3 IntNot_tid = uint3(IntNot_tid_in);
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
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    bool v_40;
    uint cond;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    v = IntNot_gid;
    v_1 = IntNot_tid;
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
            v_28 = ip.aoff;
            v_29 = uint(v_23);
            v_30 = v_28 + v_29;
            while (true) {
                v_31 = v_30 >> 2u;
                v_32 = v_31 * 4u;
                v_33 = v_32 >> 2u;
                v_34 = IA.data[v_33];
                v_35 = v_30 & 3u;
                v_36 = v_35 * 8u;
                v_37 = v_36 & 31u;
                v_38 = v_34 >> ((v_37 & 31u));
                v_39 = v_38 & 255u;
                break;
            }
            v_40 = v_39 == 0u;
            if (v_40) {
                cond = 1u;
            } else {
                cond = 0u;
            }
            v_41 = l * 8u;
            v_42 = v_41 & 31u;
            v_43 = 255u << ((v_42 & 31u));
            v_44 = ~v_43;
            v_45 = word & v_44;
            v_46 = cond << ((v_42 & 31u));
            v_47 = v_46 & v_43;
            v_48 = v_45 | v_47;
            word_1 = v_48;
            v_27 = l + 1u;
            word = word_1;
            l = v_27;
        }
        IO.data[v_17] = word;
        break;
    }
    return;
}

