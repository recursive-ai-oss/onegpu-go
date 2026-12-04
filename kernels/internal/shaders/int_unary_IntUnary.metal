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
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 IntUnary_gid = uint3(IntUnary_gid_in);
    thread uint3 IntUnary_tid = uint3(IntUnary_tid_in);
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
    bool v_14;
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
    uint v_25;
    bool v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    bool v_30;
    uint cond;
    uint v_31;
    uint cond_lo;
    uint cond_hi;
    uint v_32;
    bool v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    bool v_37;
    uint cond_1;
    uint v_38;
    uint cond_lo_1;
    uint cond_hi_1;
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
    bool v_49;
    uint v_50;
    uint cond_2;
    int v_51;
    bool v_52;
    uint v_53;
    uint cond_3;
    uint v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = IntUnary_gid;
    v_2 = IntUnary_tid;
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
        v_13 = ip.ty;
        v_14 = v_13 == 5u;
        if (v_14) {
            v_15 = ip.aoff;
            v_16 = v_15 + v_10;
            v_17 = v_16 * 8u;
            v_18 = v_17 >> 2u;
            v_19 = IA.data[v_18];
            v_20 = v_17 + 4u;
            v_21 = v_20 >> 2u;
            v_22 = IA.data[v_21];
            v_23 = ip.ooff;
            v_24 = v_23 + v_10;
            v_25 = ip.op;
            v_26 = v_25 == 0u;
            if (v_26) {
                v_27 = ~v_19;
                v_28 = v_27 + 1u;
                v_29 = ~v_22;
                v_30 = v_28 == 0u;
                if (v_30) {
                    cond = 1u;
                } else {
                    cond = 0u;
                }
                v_31 = v_29 + cond;
                cond_lo = v_28;
                cond_hi = v_31;
            } else {
                v_32 = v_22 & 2147483648u;
                v_33 = v_32 != 0u;
                if (v_33) {
                    v_34 = ~v_19;
                    v_35 = v_34 + 1u;
                    v_36 = ~v_22;
                    v_37 = v_35 == 0u;
                    if (v_37) {
                        cond_1 = 1u;
                    } else {
                        cond_1 = 0u;
                    }
                    v_38 = v_36 + cond_1;
                    cond_lo_1 = v_35;
                    cond_hi_1 = v_38;
                } else {
                    cond_lo_1 = v_19;
                    cond_hi_1 = v_22;
                }
                cond_lo = cond_lo_1;
                cond_hi = cond_hi_1;
            }
            v_39 = v_24 * 8u;
            v_40 = v_39 >> 2u;
            IO.data[v_40] = cond_lo;
            v_41 = v_39 + 4u;
            v_42 = v_41 >> 2u;
            IO.data[v_42] = cond_hi;
        } else {
            v_43 = ip.aoff;
            v_44 = v_43 + v_10;
            v_45 = v_44 * 4u;
            v_46 = v_45 >> 2u;
            v_47 = IA.data[v_46];
            v_48 = ip.op;
            v_49 = v_48 == 0u;
            if (v_49) {
                v_50 = 0u - v_47;
                cond_2 = v_50;
            } else {
                v_51 = int(v_47);
                v_52 = v_51 < 0;
                if (v_52) {
                    v_53 = 0u - v_47;
                    cond_3 = v_53;
                } else {
                    cond_3 = v_47;
                }
                cond_2 = cond_3;
            }
            v_54 = ip.ooff;
            v_55 = v_54 + v_10;
            v_56 = v_55 * 4u;
            v_57 = v_56 >> 2u;
            IO.data[v_57] = cond_2;
        }
        break;
    }
    return;
}

