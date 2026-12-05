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

kernel void ScScanJoin(
    constant ScanParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& ST [[buffer(1)]],
    uint3 ScScanJoin_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<uint, 256> tot;
    thread uint3 ScScanJoin_tid = uint3(ScScanJoin_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint v_2;
    uint run;
    uint s;
    bool v_3;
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
    bool v_14;
    uint acc;
    uint i;
    bool v_15;
    uint t;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScScanJoin_tid;
    v_2 = v_1.x;
    run = 0u;
    s = 0u;
    while (true) {
        v_3 = s < 16u;
        if (!(v_3)) {
            break;
        }
        v_4 = sp.nb;
        v_5 = v_4 + 1u;
        v_6 = v_5 + s;
        v_7 = v_6 * 256u;
        v_8 = v_7 + v_2;
        v_9 = v_8 * 4u;
        v_10 = v_9 >> 2u;
        v_11 = ST.data[v_10];
        ST.data[v_10] = run;
        v_12 = run + v_11;
        v_13 = s + 1u;
        run = v_12;
        s = v_13;
    }
    tot[v_2] = run;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_14 = v_2 == 0u;
    if (v_14) {
        acc = 0u;
        i = 0u;
        while (true) {
            v_15 = i < 256u;
            if (!(v_15)) {
                break;
            }
            t = i;
            v_16 = tot[t];
            tot[t] = acc;
            v_17 = acc + v_16;
            v_18 = i + 1u;
            acc = v_17;
            i = v_18;
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_19 = sp.nb;
    v_20 = v_19 * 256u;
    v_21 = v_20 + v_2;
    v_22 = v_21 * 4u;
    v_23 = v_22 >> 2u;
    v_24 = tot[v_2];
    ST.data[v_23] = v_24;
    return;
}

