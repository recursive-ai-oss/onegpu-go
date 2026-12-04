// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct RqParams_mem {
    uint n;
    uint total;
    uint ooff;
    uint soff;
    uint vec;
    uint moff;
    uint zpy;
    uint signedY;
    uint gridX;
    uint pad0;
    uint pad1;
    uint pad2;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(RqParams_mem) == 48, "RqParams_mem size");
static_assert(__builtin_offsetof(RqParams_mem, n) == 0, "RqParams_mem.n offset");
static_assert(__builtin_offsetof(RqParams_mem, total) == 4, "RqParams_mem.total offset");
static_assert(__builtin_offsetof(RqParams_mem, ooff) == 8, "RqParams_mem.ooff offset");
static_assert(__builtin_offsetof(RqParams_mem, soff) == 12, "RqParams_mem.soff offset");
static_assert(__builtin_offsetof(RqParams_mem, vec) == 16, "RqParams_mem.vec offset");
static_assert(__builtin_offsetof(RqParams_mem, moff) == 20, "RqParams_mem.moff offset");
static_assert(__builtin_offsetof(RqParams_mem, zpy) == 24, "RqParams_mem.zpy offset");
static_assert(__builtin_offsetof(RqParams_mem, signedY) == 28, "RqParams_mem.signedY offset");
static_assert(__builtin_offsetof(RqParams_mem, gridX) == 32, "RqParams_mem.gridX offset");
static_assert(__builtin_offsetof(RqParams_mem, pad0) == 36, "RqParams_mem.pad0 offset");
static_assert(__builtin_offsetof(RqParams_mem, pad1) == 40, "RqParams_mem.pad1 offset");
static_assert(__builtin_offsetof(RqParams_mem, pad2) == 44, "RqParams_mem.pad2 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void I8Requant(
    constant RqParams_mem& rq [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RS [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RM [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& RY [[buffer(3)]],
    uint3 I8Requant_gid_in [[threadgroup_position_in_grid]],
    uint3 I8Requant_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread uint3 I8Requant_gid = uint3(I8Requant_gid_in);
    thread uint3 I8Requant_tid = uint3(I8Requant_tid_in);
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
    int v_36;
    float v_37;
    uint v_38;
    uint v_39;
    bool v_40;
    uint cond;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    float v_45;
    float v_46;
    float v_47;
    uint v_48;
    bool v_49;
    float cond_1;
    float cond_2;
    uint v_50;
    uint v_51;
    bool v_52;
    uint v_53;
    bool v_54;
    bool sc_1;
    float v_55;
    uint v_56;
    int v_57;
    float v_58;
    float v_59;
    float v_60;
    int v_61;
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
    v = I8Requant_gid;
    v_1 = I8Requant_tid;
    while (true) {
        v_2 = rq.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = rq.ooff;
        v_11 = v_10 / 4u;
        v_12 = v_9 + v_11;
        v_13 = v_12 * 4u;
        v_14 = rq.total;
        v_15 = v_10 + v_14;
        v_16 = v_13 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_13 >> 2u;
        v_18 = RY.data[v_17];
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
            v_29 = rq.n;
            v_30 = v_28 % v_29;
            v_31 = rq.soff;
            v_32 = v_31 + v_28;
            v_33 = v_32 * 4u;
            v_34 = v_33 >> 2u;
            v_35 = RS.data[v_34];
            v_36 = int(v_35);
            v_37 = float(v_36);
            v_38 = rq.moff;
            v_39 = rq.vec;
            v_40 = v_39 != 0u;
            if (v_40) {
                cond = v_30;
            } else {
                cond = 0u;
            }
            v_41 = v_38 + cond;
            v_42 = v_41 * 4u;
            v_43 = v_42 >> 2u;
            v_44 = RM.data[v_43];
            v_45 = as_type<float>(v_44);
            v_46 = v_37 * v_45;
            v_47 = rint(v_46);
            v_48 = rq.signedY;
            v_49 = v_48 != 0u;
            if (v_49) {
                cond_1 = (-128.0f);
            } else {
                cond_1 = 0.0f;
            }
            if (v_49) {
                cond_2 = 127.0f;
            } else {
                cond_2 = 255.0f;
            }
            v_50 = as_type<uint>(v_47);
            v_51 = v_50 & 2139095040u;
            v_52 = v_51 == 2139095040u;
            if (v_52) {
                v_53 = v_50 & 8388607u;
                v_54 = v_53 != 0u;
                sc_1 = v_54;
            } else {
                sc_1 = v_52;
            }
            if (sc_1) {
                v_55 = cond_1;
            } else {
                v_56 = rq.zpy;
                v_57 = int(v_56);
                v_58 = float(v_57);
                v_59 = v_47 + v_58;
                v_60 = clamp(v_59, cond_1, cond_2);
                v_55 = v_60;
            }
            v_61 = int(v_55);
            v_62 = uint(v_61);
            v_63 = v_62 & 255u;
            v_64 = l * 8u;
            v_65 = v_64 & 31u;
            v_66 = 255u << ((v_65 & 31u));
            v_67 = ~v_66;
            v_68 = word & v_67;
            v_69 = v_63 << ((v_65 & 31u));
            v_70 = v_69 & v_66;
            v_71 = v_68 | v_70;
            word_1 = v_71;
            v_27 = l + 1u;
            word = word_1;
            l = v_27;
        }
        RY.data[v_17] = word;
        break;
    }
    return;
}

