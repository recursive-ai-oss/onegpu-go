// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ScanParams_mem {
    uint nb;
    uint p0;
    uint p1;
    uint p2;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ScanParams_mem) == 16, "ScanParams_mem size");
static_assert(__builtin_offsetof(ScanParams_mem, nb) == 0, "ScanParams_mem.nb offset");
static_assert(__builtin_offsetof(ScanParams_mem, p0) == 4, "ScanParams_mem.p0 offset");
static_assert(__builtin_offsetof(ScanParams_mem, p1) == 8, "ScanParams_mem.p1 offset");
static_assert(__builtin_offsetof(ScanParams_mem, p2) == 12, "ScanParams_mem.p2 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScScanApply(
    constant ScanParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& ST [[buffer(1)]],
    uint3 ScScanApply_gid_in [[threadgroup_position_in_grid]],
    uint3 ScScanApply_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 ScScanApply_gid = uint3(ScScanApply_gid_in);
    thread uint3 ScScanApply_tid = uint3(ScScanApply_tid_in);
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
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint run;
    uint b;
    uint v_19;
    bool v_20;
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
    uint v_57;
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
    uint v_73;
    uint v_74;
    uint v_75;
    uint run_1;
    uint b_1;
    bool v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScScanApply_gid;
    v_2 = ScScanApply_tid;
    v_3 = v_2.x;
    v_4 = v_1.x;
    v_5 = sp.nb;
    v_6 = v_5 + 15u;
    v_7 = v_6 / 16u;
    v_8 = v_4 * v_7;
    v_9 = min(v_8, v_5);
    v_10 = v_9 + v_7;
    v_11 = min(v_10, v_5);
    v_12 = v_5 + 1u;
    v_13 = v_12 + v_4;
    v_14 = v_13 * 256u;
    v_15 = v_14 + v_3;
    v_16 = v_15 * 4u;
    v_17 = v_16 >> 2u;
    v_18 = ST.data[v_17];
    run = v_18;
    b = v_9;
    while (true) {
        v_19 = b + 8u;
        v_20 = v_19 <= v_11;
        if (!(v_20)) {
            break;
        }
        v_21 = b * 256u;
        v_22 = v_21 + v_3;
        v_23 = v_22 * 4u;
        v_24 = v_23 >> 2u;
        v_25 = ST.data[v_24];
        v_26 = b + 1u;
        v_27 = v_26 * 256u;
        v_28 = v_27 + v_3;
        v_29 = v_28 * 4u;
        v_30 = v_29 >> 2u;
        v_31 = ST.data[v_30];
        v_32 = b + 2u;
        v_33 = v_32 * 256u;
        v_34 = v_33 + v_3;
        v_35 = v_34 * 4u;
        v_36 = v_35 >> 2u;
        v_37 = ST.data[v_36];
        v_38 = b + 3u;
        v_39 = v_38 * 256u;
        v_40 = v_39 + v_3;
        v_41 = v_40 * 4u;
        v_42 = v_41 >> 2u;
        v_43 = ST.data[v_42];
        v_44 = b + 4u;
        v_45 = v_44 * 256u;
        v_46 = v_45 + v_3;
        v_47 = v_46 * 4u;
        v_48 = v_47 >> 2u;
        v_49 = ST.data[v_48];
        v_50 = b + 5u;
        v_51 = v_50 * 256u;
        v_52 = v_51 + v_3;
        v_53 = v_52 * 4u;
        v_54 = v_53 >> 2u;
        v_55 = ST.data[v_54];
        v_56 = b + 6u;
        v_57 = v_56 * 256u;
        v_58 = v_57 + v_3;
        v_59 = v_58 * 4u;
        v_60 = v_59 >> 2u;
        v_61 = ST.data[v_60];
        v_62 = b + 7u;
        v_63 = v_62 * 256u;
        v_64 = v_63 + v_3;
        v_65 = v_64 * 4u;
        v_66 = v_65 >> 2u;
        v_67 = ST.data[v_66];
        ST.data[v_24] = run;
        v_68 = run + v_25;
        ST.data[v_30] = v_68;
        v_69 = v_68 + v_31;
        ST.data[v_36] = v_69;
        v_70 = v_69 + v_37;
        ST.data[v_42] = v_70;
        v_71 = v_70 + v_43;
        ST.data[v_48] = v_71;
        v_72 = v_71 + v_49;
        ST.data[v_54] = v_72;
        v_73 = v_72 + v_55;
        ST.data[v_60] = v_73;
        v_74 = v_73 + v_61;
        ST.data[v_66] = v_74;
        v_75 = v_74 + v_67;
        run = v_75;
        b = v_19;
    }
    run_1 = run;
    b_1 = b;
    while (true) {
        v_76 = b_1 < v_11;
        if (!(v_76)) {
            break;
        }
        v_77 = b_1 * 256u;
        v_78 = v_77 + v_3;
        v_79 = v_78 * 4u;
        v_80 = v_79 >> 2u;
        v_81 = ST.data[v_80];
        ST.data[v_80] = run_1;
        v_82 = run_1 + v_81;
        v_83 = b_1 + 1u;
        run_1 = v_82;
        b_1 = v_83;
    }
    return;
}

