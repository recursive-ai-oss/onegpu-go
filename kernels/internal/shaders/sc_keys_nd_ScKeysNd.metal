// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct NdKeyParams_mem {
    uint n;
    uint isz;
    uint ioff;
    uint gridX;
    uint opcode;
    uint k;
    uint slice;
    uint sent;
    uint dims[6];
    uint strides[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(NdKeyParams_mem) == 80, "NdKeyParams_mem size");
static_assert(__builtin_offsetof(NdKeyParams_mem, n) == 0, "NdKeyParams_mem.n offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, isz) == 4, "NdKeyParams_mem.isz offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, ioff) == 8, "NdKeyParams_mem.ioff offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, gridX) == 12, "NdKeyParams_mem.gridX offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, opcode) == 16, "NdKeyParams_mem.opcode offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, k) == 20, "NdKeyParams_mem.k offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, slice) == 24, "NdKeyParams_mem.slice offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, sent) == 28, "NdKeyParams_mem.sent offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, dims) == 32, "NdKeyParams_mem.dims offset");
static_assert(__builtin_offsetof(NdKeyParams_mem, strides) == 56, "NdKeyParams_mem.strides offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScKeysNd(
    constant NdKeyParams_mem& kp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& KI [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& KK [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& KS [[buffer(3)]],
    uint3 ScKeysNd_gid_in [[threadgroup_position_in_grid]],
    uint3 ScKeysNd_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 ScKeysNd_gid = uint3(ScKeysNd_gid_in);
    thread uint3 ScKeysNd_tid = uint3(ScKeysNd_tid_in);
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
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint base;
    bool ok;
    uint j;
    bool v_21;
    uint v_22;
    bool v_23;
    bool sc_1;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    bool v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    int v_37;
    uint v_38;
    bool v_39;
    uint cond;
    bool v_40;
    bool LoadIndex_ret;
    int v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    int v_45;
    bool v_46;
    uint jj;
    bool sc_2;
    uint t;
    uint v_47;
    int v_48;
    bool v_49;
    int v_50;
    bool v_51;
    bool NormIndex_ret;
    uint jj_1;
    int v_52;
    uint v_53;
    bool v_54;
    uint v_55;
    bool v_56;
    bool v_57;
    uint v_58;
    bool v_59;
    bool sc_3;
    uint v_60;
    uint v_61;
    uint base_1;
    bool ok_1;
    uint t_1;
    uint v_62;
    uint v_63;
    uint v_64;
    uint base_2;
    bool ok_2;
    uint v_65;
    uint v_66;
    uint key;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScKeysNd_gid;
    v_2 = ScKeysNd_tid;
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
        v_17 = kp.slice;
        v_18 = v_10 / v_17;
        v_19 = v_10 % v_17;
        v_20 = kp.sent;
        base = 0u;
        ok = true;
        j = 0u;
        while (true) {
            v_21 = j < 6u;
            if (!(v_21)) {
                break;
            }
            if (ok) {
                v_22 = kp.k;
                v_23 = j < v_22;
                sc_1 = v_23;
            } else {
                sc_1 = ok;
            }
            if (sc_1) {
                v_24 = kp.isz;
                v_25 = kp.ioff;
                v_26 = kp.k;
                v_27 = v_18 * v_26;
                v_28 = v_25 + v_27;
                v_29 = v_28 + j;
                while (true) {
                    v_30 = v_24 == 8u;
                    if (v_30) {
                        v_31 = v_29 * 8u;
                        v_32 = v_31 >> 2u;
                        v_33 = KI.data[v_32];
                        v_34 = v_31 + 4u;
                        v_35 = v_34 >> 2u;
                        v_36 = KI.data[v_35];
                        v_37 = int(v_33);
                        v_38 = v_33 & 2147483648u;
                        v_39 = v_38 != 0u;
                        if (v_39) {
                            cond = 4294967295u;
                        } else {
                            cond = 0u;
                        }
                        v_40 = v_36 == cond;
                        LoadIndex_ret = v_40;
                        v_41 = v_37;
                        break;
                    }
                    v_42 = v_29 * 4u;
                    v_43 = v_42 >> 2u;
                    v_44 = KI.data[v_43];
                    v_45 = int(v_44);
                    LoadIndex_ret = true;
                    v_41 = v_45;
                    break;
                }
                v_46 = !LoadIndex_ret;
                if (v_46) {
                    jj = 0u;
                    sc_2 = v_46;
                } else {
                    t = j;
                    v_47 = kp.dims[t];
                    while (true) {
                        v_48 = int(v_47);
                        v_49 = v_41 < 0;
                        if (v_49) {
                            v_50 = -v_48;
                            v_51 = v_41 < v_50;
                            if (v_51) {
                                NormIndex_ret = false;
                                jj_1 = 0u;
                                break;
                            }
                            v_52 = v_41 + v_48;
                            v_53 = uint(v_52);
                            NormIndex_ret = true;
                            jj_1 = v_53;
                            break;
                        }
                        v_54 = v_41 >= v_48;
                        if (v_54) {
                            NormIndex_ret = false;
                            jj_1 = 0u;
                            break;
                        }
                        v_55 = uint(v_41);
                        NormIndex_ret = true;
                        jj_1 = v_55;
                        break;
                    }
                    v_56 = !NormIndex_ret;
                    jj = jj_1;
                    sc_2 = v_56;
                }
                if (sc_2) {
                    v_57 = v_19 == 0u;
                    if (v_57) {
                        v_58 = kp.opcode;
                        v_59 = v_58 != 0u;
                        sc_3 = v_59;
                    } else {
                        sc_3 = v_57;
                    }
                    if (sc_3) {
                        v_60 = v_27 + j;
                        v_61 = atomic_fetch_min_explicit((device atomic_uint*)&(KS.data[0u]), v_60, memory_order_relaxed);
                    }
                    base_1 = base;
                    ok_1 = false;
                } else {
                    t_1 = j;
                    v_62 = kp.strides[t_1];
                    v_63 = jj * v_62;
                    v_64 = base + v_63;
                    base_1 = v_64;
                    ok_1 = ok;
                }
                base_2 = base_1;
                ok_2 = ok_1;
            } else {
                base_2 = base;
                ok_2 = ok;
            }
            v_65 = j + 1u;
            base = base_2;
            ok = ok_2;
            j = v_65;
        }
        if (ok) {
            v_66 = base + v_19;
            key = v_66;
        } else {
            key = v_20;
        }
        v_67 = v_10 * 4u;
        v_68 = v_67 >> 2u;
        KK.data[v_68] = key;
        v_69 = v_15 + v_10;
        v_70 = v_69 * 4u;
        v_71 = v_70 >> 2u;
        KK.data[v_71] = v_10;
        break;
    }
    return;
}

