// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct DaParams_mem {
    uint n;
    uint gridX;
    uint xoff;
    uint ooff;
    uint soff;
    uint zoff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(DaParams_mem) == 24, "DaParams_mem size");
static_assert(__builtin_offsetof(DaParams_mem, n) == 0, "DaParams_mem.n offset");
static_assert(__builtin_offsetof(DaParams_mem, gridX) == 4, "DaParams_mem.gridX offset");
static_assert(__builtin_offsetof(DaParams_mem, xoff) == 8, "DaParams_mem.xoff offset");
static_assert(__builtin_offsetof(DaParams_mem, ooff) == 12, "DaParams_mem.ooff offset");
static_assert(__builtin_offsetof(DaParams_mem, soff) == 16, "DaParams_mem.soff offset");
static_assert(__builtin_offsetof(DaParams_mem, zoff) == 20, "DaParams_mem.zoff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void QtDynApply(
    constant DaParams_mem& da [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AZ [[buffer(4)]],
    uint3 QtDynApply_gid_in [[threadgroup_position_in_grid]],
    uint3 QtDynApply_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread uint3 QtDynApply_gid = uint3(QtDynApply_gid_in);
    thread uint3 QtDynApply_tid = uint3(QtDynApply_tid_in);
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
    uint v_19;
    uint v_20;
    float v_21;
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
    float v_32;
    uint v_33;
    uint v_34;
    uint word;
    uint l;
    bool v_35;
    uint v_36;
    int v_37;
    int v_38;
    int v_39;
    bool v_40;
    bool sc;
    int v_41;
    bool v_42;
    uint word_1;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    float v_50;
    float v_51;
    float v_52;
    float v_53;
    uint v_54;
    uint v_55;
    bool v_56;
    uint v_57;
    bool v_58;
    bool sc_1;
    bool v_59;
    float v_60;
    float v_61;
    uint v_62;
    uint b;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    v = QtDynApply_gid;
    v_1 = QtDynApply_tid;
    while (true) {
        v_2 = da.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = da.ooff;
        v_11 = v_10 / 4u;
        v_12 = v_9 + v_11;
        v_13 = v_12 * 4u;
        v_14 = da.n;
        v_15 = v_10 + v_14;
        v_16 = v_13 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = da.soff;
        v_18 = v_17 * 4u;
        v_19 = v_18 >> 2u;
        v_20 = AS.data[v_19];
        v_21 = as_type<float>(v_20);
        v_22 = da.zoff;
        while (true) {
            v_23 = v_22 >> 2u;
            v_24 = v_23 * 4u;
            v_25 = v_24 >> 2u;
            v_26 = AZ.data[v_25];
            v_27 = v_22 & 3u;
            v_28 = v_27 * 8u;
            v_29 = v_28 & 31u;
            v_30 = v_26 >> ((v_29 & 31u));
            v_31 = v_30 & 255u;
            break;
        }
        v_32 = float(v_31);
        v_33 = v_13 >> 2u;
        v_34 = AO.data[v_33];
        word = v_34;
        l = 0u;
        while (true) {
            v_35 = l < 4u;
            if (!(v_35)) {
                break;
            }
            v_36 = v_13 + l;
            v_37 = int(v_36);
            v_38 = int(v_10);
            v_39 = v_37 - v_38;
            v_40 = v_39 < 0;
            if (v_40) {
                sc = v_40;
            } else {
                v_41 = int(v_14);
                v_42 = v_39 >= v_41;
                sc = v_42;
            }
            if (sc) {
                word_1 = word;
                v_43 = l + 1u;
                word = word_1;
                l = v_43;
                continue;
            }
            v_44 = da.xoff;
            v_45 = uint(v_39);
            v_46 = v_44 + v_45;
            v_47 = v_46 * 4u;
            v_48 = v_47 >> 2u;
            v_49 = AX.data[v_48];
            v_50 = as_type<float>(v_49);
            v_51 = precise::divide(v_50, v_21);
            v_52 = rint(v_51);
            v_53 = v_52 + v_32;
            v_54 = as_type<uint>(v_53);
            v_55 = v_54 & 2139095040u;
            v_56 = v_55 == 2139095040u;
            if (v_56) {
                v_57 = v_54 & 8388607u;
                v_58 = v_57 != 0u;
                sc_1 = v_58;
            } else {
                sc_1 = v_56;
            }
            v_59 = !sc_1;
            if (v_59) {
                v_60 = max(v_53, 0.0f);
                v_61 = min(v_60, 255.0f);
                v_62 = uint(v_61);
                b = v_62;
            } else {
                b = 0u;
            }
            v_63 = l * 8u;
            v_64 = v_63 & 31u;
            v_65 = 255u << ((v_64 & 31u));
            v_66 = ~v_65;
            v_67 = word & v_66;
            v_68 = b << ((v_64 & 31u));
            v_69 = v_68 & v_65;
            v_70 = v_67 | v_69;
            word_1 = v_70;
            v_43 = l + 1u;
            word = word_1;
            l = v_43;
        }
        AO.data[v_33] = word;
        break;
    }
    return;
}

