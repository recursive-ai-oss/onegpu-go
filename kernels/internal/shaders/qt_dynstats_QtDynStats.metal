// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct DsParams_mem {
    uint count;
    uint xoff;
    uint soff;
    uint zoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(DsParams_mem) == 16, "DsParams_mem size");
static_assert(__builtin_offsetof(DsParams_mem, count) == 0, "DsParams_mem.count offset");
static_assert(__builtin_offsetof(DsParams_mem, xoff) == 4, "DsParams_mem.xoff offset");
static_assert(__builtin_offsetof(DsParams_mem, soff) == 8, "DsParams_mem.soff offset");
static_assert(__builtin_offsetof(DsParams_mem, zoff) == 12, "DsParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtDynStats(
    constant DsParams_mem& ds [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& SX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& SS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& SZ [[buffer(3)]],
    uint3 QtDynStats_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    threadgroup array<float, 256> smin;
    threadgroup array<float, 256> smax;
    thread uint3 QtDynStats_tid = uint3(QtDynStats_tid_in);
    uint3 v;
    uint v_1;
    float lo;
    float hi;
    uint i;
    uint v_2;
    bool v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    float v_9;
    uint v_10;
    bool v_11;
    uint v_12;
    bool v_13;
    bool sc;
    bool v_14;
    float v_15;
    float v_16;
    float lo_1;
    float hi_1;
    uint v_17;
    uint s;
    bool v_18;
    bool v_19;
    float v_20;
    uint v_21;
    float v_22;
    float v_23;
    float v_24;
    float v_25;
    float v_26;
    uint v_27;
    bool v_28;
    float v_29;
    float v_30;
    float v_31;
    float v_32;
    bool v_33;
    float scale;
    float zp;
    float v_34;
    float v_35;
    float v_36;
    float v_37;
    float v_38;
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
    v = QtDynStats_tid;
    while (true) {
        v_1 = v.x;
        lo = 0.0f;
        hi = 0.0f;
        i = v_1;
        while (true) {
            v_2 = ds.count;
            v_3 = i < v_2;
            if (!(v_3)) {
                break;
            }
            v_4 = ds.xoff;
            v_5 = v_4 + i;
            v_6 = v_5 * 4u;
            v_7 = v_6 >> 2u;
            v_8 = SX.data[v_7];
            v_9 = as_type<float>(v_8);
            v_10 = v_8 & 2139095040u;
            v_11 = v_10 == 2139095040u;
            if (v_11) {
                v_12 = v_8 & 8388607u;
                v_13 = v_12 != 0u;
                sc = v_13;
            } else {
                sc = v_11;
            }
            v_14 = !sc;
            if (v_14) {
                v_15 = min(lo, v_9);
                v_16 = max(hi, v_9);
                lo_1 = v_15;
                hi_1 = v_16;
            } else {
                lo_1 = lo;
                hi_1 = hi;
            }
            v_17 = i + 256u;
            lo = lo_1;
            hi = hi_1;
            i = v_17;
        }
        smin[v_1] = lo;
        smax[v_1] = hi;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 128u;
        while (true) {
            v_18 = s > 0u;
            if (!(v_18)) {
                break;
            }
            v_19 = v_1 < s;
            if (v_19) {
                v_20 = smin[v_1];
                v_21 = v_1 + s;
                v_22 = smin[v_21];
                v_23 = min(v_20, v_22);
                smin[v_1] = v_23;
                v_24 = smax[v_1];
                v_25 = smax[v_21];
                v_26 = max(v_24, v_25);
                smax[v_1] = v_26;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_27 = s >> 1u;
            s = v_27;
        }
        v_28 = v_1 != 0u;
        if (v_28) {
            break;
        }
        v_29 = smin[0];
        v_30 = smax[0];
        v_31 = v_30 - v_29;
        v_32 = v_31 / 255.0f;
        v_33 = v_32 == 0.0f;
        if (v_33) {
            scale = 1.0f;
            zp = 0.0f;
        } else {
            v_34 = precise::divide(v_29, v_32);
            v_35 = -v_34;
            v_36 = rint(v_35);
            v_37 = max(v_36, 0.0f);
            v_38 = min(v_37, 255.0f);
            scale = v_32;
            zp = v_38;
        }
        v_39 = ds.soff;
        v_40 = v_39 * 4u;
        v_41 = v_40 >> 2u;
        v_42 = as_type<uint>(scale);
        SS.data[v_41] = v_42;
        v_43 = ds.zoff;
        v_44 = v_43 / 4u;
        v_45 = v_44 * 4u;
        v_46 = v_43 & 3u;
        v_47 = v_45 >> 2u;
        v_48 = SZ.data[v_47];
        v_49 = uint(zp);
        v_50 = v_46 * 8u;
        v_51 = v_50 & 31u;
        v_52 = 255u << ((v_51 & 31u));
        v_53 = ~v_52;
        v_54 = v_48 & v_53;
        v_55 = v_49 << ((v_51 & 31u));
        v_56 = v_55 & v_52;
        v_57 = v_54 | v_56;
        SZ.data[v_47] = v_57;
        break;
    }
    return;
}

