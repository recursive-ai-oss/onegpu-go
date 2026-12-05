// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct KeyParams_mem {
    uint n;
    uint isz;
    uint ioff;
    uint gridX;
    uint opcode;
    uint rank;
    uint axis;
    uint axisLen;
    uint sent;
    uint pad0;
    uint pad1;
    uint pad2;
    uint dims[6];
    uint dst[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(KeyParams_mem) == 96, "KeyParams_mem size");
static_assert(__builtin_offsetof(KeyParams_mem, n) == 0, "KeyParams_mem.n offset");
static_assert(__builtin_offsetof(KeyParams_mem, isz) == 4, "KeyParams_mem.isz offset");
static_assert(__builtin_offsetof(KeyParams_mem, ioff) == 8, "KeyParams_mem.ioff offset");
static_assert(__builtin_offsetof(KeyParams_mem, gridX) == 12, "KeyParams_mem.gridX offset");
static_assert(__builtin_offsetof(KeyParams_mem, opcode) == 16, "KeyParams_mem.opcode offset");
static_assert(__builtin_offsetof(KeyParams_mem, rank) == 20, "KeyParams_mem.rank offset");
static_assert(__builtin_offsetof(KeyParams_mem, axis) == 24, "KeyParams_mem.axis offset");
static_assert(__builtin_offsetof(KeyParams_mem, axisLen) == 28, "KeyParams_mem.axisLen offset");
static_assert(__builtin_offsetof(KeyParams_mem, sent) == 32, "KeyParams_mem.sent offset");
static_assert(__builtin_offsetof(KeyParams_mem, pad0) == 36, "KeyParams_mem.pad0 offset");
static_assert(__builtin_offsetof(KeyParams_mem, pad1) == 40, "KeyParams_mem.pad1 offset");
static_assert(__builtin_offsetof(KeyParams_mem, pad2) == 44, "KeyParams_mem.pad2 offset");
static_assert(__builtin_offsetof(KeyParams_mem, dims) == 48, "KeyParams_mem.dims offset");
static_assert(__builtin_offsetof(KeyParams_mem, dst) == 72, "KeyParams_mem.dst offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScKeysEl(
    constant KeyParams_mem& kp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& KI [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& KK [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& KS [[buffer(3)]],
    uint3 ScKeysEl_gid_in [[threadgroup_position_in_grid]],
    uint3 ScKeysEl_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 ScKeysEl_gid = uint3(ScKeysEl_gid_in);
    thread uint3 ScKeysEl_tid = uint3(ScKeysEl_tid_in);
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
    bool v_11;
    uint v_12;
    bool v_13;
    bool sc;
    uint v_14;
    uint v_15;
    bool v_16;
    uint rem;
    uint dbase;
    int d;
    bool v_17;
    uint v_18;
    uint v_19;
    bool v_20;
    int t;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    bool v_25;
    int t_1;
    uint v_26;
    uint v_27;
    uint v_28;
    uint dbase_1;
    uint rem_1;
    uint dbase_2;
    int v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    bool v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    int v_41;
    uint v_42;
    bool v_43;
    uint cond;
    bool v_44;
    bool LoadIndex_ret;
    int v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    int v_49;
    uint v_50;
    int v_51;
    bool v_52;
    int v_53;
    bool v_54;
    bool NormIndex_ret;
    uint tj;
    int v_55;
    uint v_56;
    bool v_57;
    uint v_58;
    uint tj_1;
    bool sc_1;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint key;
    uint v_63;
    bool v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScKeysEl_gid;
    v_2 = ScKeysEl_tid;
    while (true) {
        v_3 = kp.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = v_10 == 0u;
        if (v_11) {
            v_12 = kp.opcode;
            v_13 = v_12 != 0u;
            sc = v_13;
        } else {
            sc = v_11;
        }
        if (sc) {
            v_14 = kp.opcode;
            KS.data[1u] = v_14;
        }
        v_15 = kp.n;
        v_16 = v_10 >= v_15;
        if (v_16) {
            break;
        }
        rem = v_10;
        dbase = 0u;
        d = 5;
        while (true) {
            v_17 = d >= 0;
            if (!(v_17)) {
                break;
            }
            v_18 = uint(d);
            v_19 = kp.rank;
            v_20 = v_18 < v_19;
            if (v_20) {
                t = d;
                v_21 = kp.dims[t];
                v_22 = rem % v_21;
                v_23 = rem / v_21;
                v_24 = kp.axis;
                v_25 = v_18 != v_24;
                if (v_25) {
                    t_1 = d;
                    v_26 = kp.dst[t_1];
                    v_27 = v_22 * v_26;
                    v_28 = dbase + v_27;
                    dbase_1 = v_28;
                } else {
                    dbase_1 = dbase;
                }
                rem_1 = v_23;
                dbase_2 = dbase_1;
            } else {
                rem_1 = rem;
                dbase_2 = dbase;
            }
            v_29 = d - 1;
            rem = rem_1;
            dbase = dbase_2;
            d = v_29;
        }
        v_30 = kp.sent;
        v_31 = kp.isz;
        v_32 = kp.ioff;
        v_33 = v_32 + v_10;
        while (true) {
            v_34 = v_31 == 8u;
            if (v_34) {
                v_35 = v_33 * 8u;
                v_36 = v_35 >> 2u;
                v_37 = KI.data[v_36];
                v_38 = v_35 + 4u;
                v_39 = v_38 >> 2u;
                v_40 = KI.data[v_39];
                v_41 = int(v_37);
                v_42 = v_37 & 2147483648u;
                v_43 = v_42 != 0u;
                if (v_43) {
                    cond = 4294967295u;
                } else {
                    cond = 0u;
                }
                v_44 = v_40 == cond;
                LoadIndex_ret = v_44;
                v_45 = v_41;
                break;
            }
            v_46 = v_33 * 4u;
            v_47 = v_46 >> 2u;
            v_48 = KI.data[v_47];
            v_49 = int(v_48);
            LoadIndex_ret = true;
            v_45 = v_49;
            break;
        }
        if (LoadIndex_ret) {
            v_50 = kp.axisLen;
            while (true) {
                v_51 = int(v_50);
                v_52 = v_45 < 0;
                if (v_52) {
                    v_53 = -v_51;
                    v_54 = v_45 < v_53;
                    if (v_54) {
                        NormIndex_ret = false;
                        tj = 0u;
                        break;
                    }
                    v_55 = v_45 + v_51;
                    v_56 = uint(v_55);
                    NormIndex_ret = true;
                    tj = v_56;
                    break;
                }
                v_57 = v_45 >= v_51;
                if (v_57) {
                    NormIndex_ret = false;
                    tj = 0u;
                    break;
                }
                v_58 = uint(v_45);
                NormIndex_ret = true;
                tj = v_58;
                break;
            }
            tj_1 = tj;
            sc_1 = NormIndex_ret;
        } else {
            tj_1 = 0u;
            sc_1 = LoadIndex_ret;
        }
        if (sc_1) {
            v_59 = kp.axis;
            v_60 = kp.dst[v_59];
            v_61 = tj_1 * v_60;
            v_62 = dbase + v_61;
            key = v_62;
        } else {
            v_63 = kp.opcode;
            v_64 = v_63 != 0u;
            if (v_64) {
                v_65 = atomic_fetch_min_explicit((device atomic_uint*)&(KS.data[0u]), v_10, memory_order_relaxed);
            }
            key = v_30;
        }
        v_66 = v_10 * 4u;
        v_67 = v_66 >> 2u;
        KK.data[v_67] = key;
        v_68 = v_15 + v_10;
        v_69 = v_68 * 4u;
        v_70 = v_69 >> 2u;
        KK.data[v_70] = v_10;
        break;
    }
    return;
}

