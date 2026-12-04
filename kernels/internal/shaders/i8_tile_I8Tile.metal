// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct Int8Params_mem {
    uint signedA;
    uint signedB;
    uint m;
    uint n;
    uint k;
    uint batch;
    uint tb;
    uint lda;
    uint ldb;
    uint oa;
    uint ob;
    uint oc;
    uint sa;
    uint sb;
    uint zpaMode;
    uint zpaOff;
    uint zpbMode;
    uint zpbOff;
    uint biasHas;
    uint biasOff;
    uint kind;
    uint scaleVec;
    uint scaleOff;
    uint fbiasHas;
    uint fbiasOff;
    uint gridX;
    uint tilesM;
    uint tilesN;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(Int8Params_mem) == 112, "Int8Params_mem size");
static_assert(__builtin_offsetof(Int8Params_mem, signedA) == 0, "Int8Params_mem.signedA offset");
static_assert(__builtin_offsetof(Int8Params_mem, signedB) == 4, "Int8Params_mem.signedB offset");
static_assert(__builtin_offsetof(Int8Params_mem, m) == 8, "Int8Params_mem.m offset");
static_assert(__builtin_offsetof(Int8Params_mem, n) == 12, "Int8Params_mem.n offset");
static_assert(__builtin_offsetof(Int8Params_mem, k) == 16, "Int8Params_mem.k offset");
static_assert(__builtin_offsetof(Int8Params_mem, batch) == 20, "Int8Params_mem.batch offset");
static_assert(__builtin_offsetof(Int8Params_mem, tb) == 24, "Int8Params_mem.tb offset");
static_assert(__builtin_offsetof(Int8Params_mem, lda) == 28, "Int8Params_mem.lda offset");
static_assert(__builtin_offsetof(Int8Params_mem, ldb) == 32, "Int8Params_mem.ldb offset");
static_assert(__builtin_offsetof(Int8Params_mem, oa) == 36, "Int8Params_mem.oa offset");
static_assert(__builtin_offsetof(Int8Params_mem, ob) == 40, "Int8Params_mem.ob offset");
static_assert(__builtin_offsetof(Int8Params_mem, oc) == 44, "Int8Params_mem.oc offset");
static_assert(__builtin_offsetof(Int8Params_mem, sa) == 48, "Int8Params_mem.sa offset");
static_assert(__builtin_offsetof(Int8Params_mem, sb) == 52, "Int8Params_mem.sb offset");
static_assert(__builtin_offsetof(Int8Params_mem, zpaMode) == 56, "Int8Params_mem.zpaMode offset");
static_assert(__builtin_offsetof(Int8Params_mem, zpaOff) == 60, "Int8Params_mem.zpaOff offset");
static_assert(__builtin_offsetof(Int8Params_mem, zpbMode) == 64, "Int8Params_mem.zpbMode offset");
static_assert(__builtin_offsetof(Int8Params_mem, zpbOff) == 68, "Int8Params_mem.zpbOff offset");
static_assert(__builtin_offsetof(Int8Params_mem, biasHas) == 72, "Int8Params_mem.biasHas offset");
static_assert(__builtin_offsetof(Int8Params_mem, biasOff) == 76, "Int8Params_mem.biasOff offset");
static_assert(__builtin_offsetof(Int8Params_mem, kind) == 80, "Int8Params_mem.kind offset");
static_assert(__builtin_offsetof(Int8Params_mem, scaleVec) == 84, "Int8Params_mem.scaleVec offset");
static_assert(__builtin_offsetof(Int8Params_mem, scaleOff) == 88, "Int8Params_mem.scaleOff offset");
static_assert(__builtin_offsetof(Int8Params_mem, fbiasHas) == 92, "Int8Params_mem.fbiasHas offset");
static_assert(__builtin_offsetof(Int8Params_mem, fbiasOff) == 96, "Int8Params_mem.fbiasOff offset");
static_assert(__builtin_offsetof(Int8Params_mem, gridX) == 100, "Int8Params_mem.gridX offset");
static_assert(__builtin_offsetof(Int8Params_mem, tilesM) == 104, "Int8Params_mem.tilesM offset");
static_assert(__builtin_offsetof(Int8Params_mem, tilesN) == 108, "Int8Params_mem.tilesN offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void I8Tile(
    constant Int8Params_mem& ip [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& IA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& IB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& IC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& IZA [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& IZB [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& IBI [[buffer(6)]],
    device type_RWByteAddressBuffer_mem& ISC [[buffer(7)]],
    device type_RWByteAddressBuffer_mem& IFB [[buffer(8)]],
    uint3 I8Tile_gid_in [[threadgroup_position_in_grid]],
    uint3 I8Tile_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<int, 1024> As;
    threadgroup array<int, 1024> Bs;
    thread uint3 I8Tile_gid = uint3(I8Tile_gid_in);
    thread uint3 I8Tile_tid = uint3(I8Tile_tid_in);
    array<uint, 16> acc;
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
    bool v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    bool v_29;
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
    bool v_41;
    uint v_42;
    int v_43;
    int v_44;
    int cond;
    int v_45;
    int zas;
    uint v_46;
    bool v_47;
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
    bool v_59;
    uint v_60;
    int v_61;
    int v_62;
    int cond_1;
    int v_63;
    int zbs;
    uint z;
    bool v_64;
    uint t;
    uint v_65;
    uint k0;
    uint v_66;
    bool v_67;
    uint i;
    bool v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    bool v_77;
    bool v_78;
    bool sc;
    bool v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    bool v_92;
    uint v_93;
    int v_94;
    int v_95;
    int cond_2;
    int v_96;
    int cond_3;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    bool v_111;
    uint v_112;
    int v_113;
    int v_114;
    int cond_4;
    int v_115;
    int v_116;
    int v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    bool v_125;
    uint v_126;
    bool v_127;
    bool sc_1;
    bool v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    bool v_141;
    uint v_142;
    int v_143;
    int v_144;
    int cond_5;
    int v_145;
    int cond_6;
    uint v_146;
    bool v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint cond_7;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    bool v_165;
    uint v_166;
    int v_167;
    int v_168;
    int cond_8;
    int v_169;
    int v_170;
    int w;
    uint v_171;
    uint v_172;
    uint v_173;
    uint kk;
    bool v_174;
    uint v_175;
    uint v_176;
    int v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    int v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    int v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    int v_189;
    uint v_190;
    uint v_191;
    int v_192;
    uint v_193;
    int v_194;
    uint v_195;
    int v_196;
    uint v_197;
    int v_198;
    uint v_199;
    int v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    int v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    int v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    int v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    int v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    int v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    int v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    int v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    int v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    int v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    int v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    int v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    int v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    int v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    int v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    int v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint i_1;
    bool v_265;
    uint j;
    bool v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    bool v_276;
    uint v_277;
    bool v_278;
    bool sc_2;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    bool v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint s;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    bool v_298;
    uint v_299;
    uint v_300;
    int v_301;
    float v_302;
    uint v_303;
    uint v_304;
    bool v_305;
    uint cond_9;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    float v_310;
    float v_311;
    uint v_312;
    bool v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    float v_319;
    float v_320;
    float v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = I8Tile_gid;
    v_2 = I8Tile_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = ip.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = ip.tilesM;
        v_9 = ip.tilesN;
        v_10 = v_8 * v_9;
        v_11 = v_7 / v_10;
        v_12 = v_7 % v_10;
        v_13 = v_12 / v_9;
        v_14 = v_12 % v_9;
        v_15 = ip.batch;
        v_16 = v_11 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = v_2.x;
        v_18 = v_17 % 16u;
        v_19 = v_17 / 16u;
        v_20 = ip.oa;
        v_21 = ip.sa;
        v_22 = v_11 * v_21;
        v_23 = v_20 + v_22;
        v_24 = ip.ob;
        v_25 = ip.sb;
        v_26 = v_11 * v_25;
        v_27 = v_24 + v_26;
        v_28 = ip.zpaMode;
        v_29 = v_28 == 1u;
        if (v_29) {
            v_30 = ip.zpaOff;
            while (true) {
                v_31 = v_30 >> 2u;
                v_32 = v_31 * 4u;
                v_33 = v_32 >> 2u;
                v_34 = IZA.data[v_33];
                v_35 = v_30 & 3u;
                v_36 = v_35 * 8u;
                v_37 = v_36 & 31u;
                v_38 = v_34 >> ((v_37 & 31u));
                v_39 = v_38 & 255u;
                break;
            }
            v_40 = ip.signedA;
            v_41 = v_40 != 0u;
            if (v_41) {
                v_42 = v_39 << 24u;
                v_43 = int(v_42);
                v_44 = v_43 >> 24;
                cond = v_44;
            } else {
                v_45 = int(v_39);
                cond = v_45;
            }
            zas = cond;
        } else {
            zas = 0;
        }
        v_46 = ip.zpbMode;
        v_47 = v_46 == 1u;
        if (v_47) {
            v_48 = ip.zpbOff;
            while (true) {
                v_49 = v_48 >> 2u;
                v_50 = v_49 * 4u;
                v_51 = v_50 >> 2u;
                v_52 = IZB.data[v_51];
                v_53 = v_48 & 3u;
                v_54 = v_53 * 8u;
                v_55 = v_54 & 31u;
                v_56 = v_52 >> ((v_55 & 31u));
                v_57 = v_56 & 255u;
                break;
            }
            v_58 = ip.signedB;
            v_59 = v_58 != 0u;
            if (v_59) {
                v_60 = v_57 << 24u;
                v_61 = int(v_60);
                v_62 = v_61 >> 24;
                cond_1 = v_62;
            } else {
                v_63 = int(v_57);
                cond_1 = v_63;
            }
            zbs = cond_1;
        } else {
            zbs = 0;
        }
        acc = array<uint, 16>{};
        z = 0u;
        while (true) {
            v_64 = z < 16u;
            if (!(v_64)) {
                break;
            }
            t = z;
            acc[t] = 0u;
            v_65 = z + 1u;
            z = v_65;
        }
        k0 = 0u;
        while (true) {
            v_66 = ip.k;
            v_67 = k0 < v_66;
            if (!(v_67)) {
                break;
            }
            i = 0u;
            while (true) {
                v_68 = i < 4u;
                if (!(v_68)) {
                    break;
                }
                v_69 = i * 256u;
                v_70 = v_17 + v_69;
                v_71 = v_70 / 16u;
                v_72 = v_70 % 16u;
                v_73 = v_13 * 64u;
                v_74 = v_73 + v_71;
                v_75 = k0 + v_72;
                v_76 = ip.m;
                v_77 = v_74 < v_76;
                if (v_77) {
                    v_78 = v_75 < v_66;
                    sc = v_78;
                } else {
                    sc = v_77;
                }
                if (sc) {
                    v_79 = v_28 == 2u;
                    if (v_79) {
                        v_80 = ip.zpaOff;
                        v_81 = v_80 + v_74;
                        while (true) {
                            v_82 = v_81 >> 2u;
                            v_83 = v_82 * 4u;
                            v_84 = v_83 >> 2u;
                            v_85 = IZA.data[v_84];
                            v_86 = v_81 & 3u;
                            v_87 = v_86 * 8u;
                            v_88 = v_87 & 31u;
                            v_89 = v_85 >> ((v_88 & 31u));
                            v_90 = v_89 & 255u;
                            break;
                        }
                        v_91 = ip.signedA;
                        v_92 = v_91 != 0u;
                        if (v_92) {
                            v_93 = v_90 << 24u;
                            v_94 = int(v_93);
                            v_95 = v_94 >> 24;
                            cond_2 = v_95;
                        } else {
                            v_96 = int(v_90);
                            cond_2 = v_96;
                        }
                        cond_3 = cond_2;
                    } else {
                        cond_3 = zas;
                    }
                    v_97 = ip.lda;
                    v_98 = v_74 * v_97;
                    v_99 = v_23 + v_98;
                    v_100 = v_99 + v_75;
                    while (true) {
                        v_101 = v_100 >> 2u;
                        v_102 = v_101 * 4u;
                        v_103 = v_102 >> 2u;
                        v_104 = IA.data[v_103];
                        v_105 = v_100 & 3u;
                        v_106 = v_105 * 8u;
                        v_107 = v_106 & 31u;
                        v_108 = v_104 >> ((v_107 & 31u));
                        v_109 = v_108 & 255u;
                        break;
                    }
                    v_110 = ip.signedA;
                    v_111 = v_110 != 0u;
                    if (v_111) {
                        v_112 = v_109 << 24u;
                        v_113 = int(v_112);
                        v_114 = v_113 >> 24;
                        cond_4 = v_114;
                    } else {
                        v_115 = int(v_109);
                        cond_4 = v_115;
                    }
                    v_116 = cond_4 - cond_3;
                    v_117 = v_116;
                } else {
                    v_117 = 0;
                }
                v_118 = v_71 * 16u;
                v_119 = v_118 + v_72;
                As[v_119] = v_117;
                v_120 = v_70 / 64u;
                v_121 = v_70 % 64u;
                v_122 = k0 + v_120;
                v_123 = v_14 * 64u;
                v_124 = v_123 + v_121;
                v_125 = v_122 < v_66;
                if (v_125) {
                    v_126 = ip.n;
                    v_127 = v_124 < v_126;
                    sc_1 = v_127;
                } else {
                    sc_1 = v_125;
                }
                if (sc_1) {
                    v_128 = v_46 == 2u;
                    if (v_128) {
                        v_129 = ip.zpbOff;
                        v_130 = v_129 + v_124;
                        while (true) {
                            v_131 = v_130 >> 2u;
                            v_132 = v_131 * 4u;
                            v_133 = v_132 >> 2u;
                            v_134 = IZB.data[v_133];
                            v_135 = v_130 & 3u;
                            v_136 = v_135 * 8u;
                            v_137 = v_136 & 31u;
                            v_138 = v_134 >> ((v_137 & 31u));
                            v_139 = v_138 & 255u;
                            break;
                        }
                        v_140 = ip.signedB;
                        v_141 = v_140 != 0u;
                        if (v_141) {
                            v_142 = v_139 << 24u;
                            v_143 = int(v_142);
                            v_144 = v_143 >> 24;
                            cond_5 = v_144;
                        } else {
                            v_145 = int(v_139);
                            cond_5 = v_145;
                        }
                        cond_6 = cond_5;
                    } else {
                        cond_6 = zbs;
                    }
                    v_146 = ip.tb;
                    v_147 = v_146 != 0u;
                    if (v_147) {
                        v_148 = ip.ldb;
                        v_149 = v_124 * v_148;
                        v_150 = v_149 + v_122;
                        cond_7 = v_150;
                    } else {
                        v_151 = ip.ldb;
                        v_152 = v_122 * v_151;
                        v_153 = v_152 + v_124;
                        cond_7 = v_153;
                    }
                    v_154 = v_27 + cond_7;
                    while (true) {
                        v_155 = v_154 >> 2u;
                        v_156 = v_155 * 4u;
                        v_157 = v_156 >> 2u;
                        v_158 = IB.data[v_157];
                        v_159 = v_154 & 3u;
                        v_160 = v_159 * 8u;
                        v_161 = v_160 & 31u;
                        v_162 = v_158 >> ((v_161 & 31u));
                        v_163 = v_162 & 255u;
                        break;
                    }
                    v_164 = ip.signedB;
                    v_165 = v_164 != 0u;
                    if (v_165) {
                        v_166 = v_163 << 24u;
                        v_167 = int(v_166);
                        v_168 = v_167 >> 24;
                        cond_8 = v_168;
                    } else {
                        v_169 = int(v_163);
                        cond_8 = v_169;
                    }
                    v_170 = cond_8 - cond_6;
                    w = v_170;
                } else {
                    w = 0;
                }
                v_171 = v_120 * 64u;
                v_172 = v_171 + v_121;
                Bs[v_172] = w;
                v_173 = i + 1u;
                i = v_173;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            kk = 0u;
            while (true) {
                v_174 = kk < 16u;
                if (!(v_174)) {
                    break;
                }
                v_175 = v_19 * 16u;
                v_176 = v_175 + kk;
                v_177 = As[v_176];
                v_178 = v_19 + 16u;
                v_179 = v_178 * 16u;
                v_180 = v_179 + kk;
                v_181 = As[v_180];
                v_182 = v_19 + 32u;
                v_183 = v_182 * 16u;
                v_184 = v_183 + kk;
                v_185 = As[v_184];
                v_186 = v_19 + 48u;
                v_187 = v_186 * 16u;
                v_188 = v_187 + kk;
                v_189 = As[v_188];
                v_190 = kk * 64u;
                v_191 = v_190 + v_18;
                v_192 = Bs[v_191];
                v_193 = v_191 + 16u;
                v_194 = Bs[v_193];
                v_195 = v_191 + 32u;
                v_196 = Bs[v_195];
                v_197 = v_191 + 48u;
                v_198 = Bs[v_197];
                v_199 = acc[0];
                v_200 = v_177 * v_192;
                v_201 = uint(v_200);
                v_202 = v_199 + v_201;
                acc[0] = v_202;
                v_203 = acc[1];
                v_204 = v_177 * v_194;
                v_205 = uint(v_204);
                v_206 = v_203 + v_205;
                acc[1] = v_206;
                v_207 = acc[2];
                v_208 = v_177 * v_196;
                v_209 = uint(v_208);
                v_210 = v_207 + v_209;
                acc[2] = v_210;
                v_211 = acc[3];
                v_212 = v_177 * v_198;
                v_213 = uint(v_212);
                v_214 = v_211 + v_213;
                acc[3] = v_214;
                v_215 = acc[4];
                v_216 = v_181 * v_192;
                v_217 = uint(v_216);
                v_218 = v_215 + v_217;
                acc[4] = v_218;
                v_219 = acc[5];
                v_220 = v_181 * v_194;
                v_221 = uint(v_220);
                v_222 = v_219 + v_221;
                acc[5] = v_222;
                v_223 = acc[6];
                v_224 = v_181 * v_196;
                v_225 = uint(v_224);
                v_226 = v_223 + v_225;
                acc[6] = v_226;
                v_227 = acc[7];
                v_228 = v_181 * v_198;
                v_229 = uint(v_228);
                v_230 = v_227 + v_229;
                acc[7] = v_230;
                v_231 = acc[8];
                v_232 = v_185 * v_192;
                v_233 = uint(v_232);
                v_234 = v_231 + v_233;
                acc[8] = v_234;
                v_235 = acc[9];
                v_236 = v_185 * v_194;
                v_237 = uint(v_236);
                v_238 = v_235 + v_237;
                acc[9] = v_238;
                v_239 = acc[10];
                v_240 = v_185 * v_196;
                v_241 = uint(v_240);
                v_242 = v_239 + v_241;
                acc[10] = v_242;
                v_243 = acc[11];
                v_244 = v_185 * v_198;
                v_245 = uint(v_244);
                v_246 = v_243 + v_245;
                acc[11] = v_246;
                v_247 = acc[12];
                v_248 = v_189 * v_192;
                v_249 = uint(v_248);
                v_250 = v_247 + v_249;
                acc[12] = v_250;
                v_251 = acc[13];
                v_252 = v_189 * v_194;
                v_253 = uint(v_252);
                v_254 = v_251 + v_253;
                acc[13] = v_254;
                v_255 = acc[14];
                v_256 = v_189 * v_196;
                v_257 = uint(v_256);
                v_258 = v_255 + v_257;
                acc[14] = v_258;
                v_259 = acc[15];
                v_260 = v_189 * v_198;
                v_261 = uint(v_260);
                v_262 = v_259 + v_261;
                acc[15] = v_262;
                v_263 = kk + 1u;
                kk = v_263;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_264 = k0 + 16u;
            k0 = v_264;
        }
        i_1 = 0u;
        while (true) {
            v_265 = i_1 < 4u;
            if (!(v_265)) {
                break;
            }
            j = 0u;
            while (true) {
                v_266 = j < 4u;
                if (!(v_266)) {
                    break;
                }
                v_267 = v_13 * 64u;
                v_268 = v_267 + v_19;
                v_269 = 16u * i_1;
                v_270 = v_268 + v_269;
                v_271 = v_14 * 64u;
                v_272 = v_271 + v_18;
                v_273 = 16u * j;
                v_274 = v_272 + v_273;
                v_275 = ip.m;
                v_276 = v_270 < v_275;
                if (v_276) {
                    v_277 = ip.n;
                    v_278 = v_274 < v_277;
                    sc_2 = v_278;
                } else {
                    sc_2 = v_276;
                }
                if (sc_2) {
                    v_279 = i_1 * 4u;
                    v_280 = v_279 + j;
                    v_281 = acc[v_280];
                    v_282 = ip.biasHas;
                    v_283 = v_282 != 0u;
                    if (v_283) {
                        v_284 = ip.biasOff;
                        v_285 = v_284 + v_274;
                        v_286 = v_285 * 4u;
                        v_287 = v_286 >> 2u;
                        v_288 = IBI.data[v_287];
                        v_289 = v_281 + v_288;
                        s = v_289;
                    } else {
                        s = v_281;
                    }
                    v_290 = ip.oc;
                    v_291 = v_11 * v_275;
                    v_292 = v_291 + v_270;
                    v_293 = ip.n;
                    v_294 = v_292 * v_293;
                    v_295 = v_290 + v_294;
                    v_296 = v_295 + v_274;
                    v_297 = ip.kind;
                    v_298 = v_297 == 0u;
                    if (v_298) {
                        v_299 = v_296 * 4u;
                        v_300 = v_299 >> 2u;
                        IC.data[v_300] = s;
                    } else {
                        v_301 = int(s);
                        v_302 = float(v_301);
                        v_303 = ip.scaleOff;
                        v_304 = ip.scaleVec;
                        v_305 = v_304 != 0u;
                        if (v_305) {
                            cond_9 = v_274;
                        } else {
                            cond_9 = 0u;
                        }
                        v_306 = v_303 + cond_9;
                        v_307 = v_306 * 4u;
                        v_308 = v_307 >> 2u;
                        v_309 = ISC.data[v_308];
                        v_310 = as_type<float>(v_309);
                        v_311 = v_302 * v_310;
                        v_312 = ip.fbiasHas;
                        v_313 = v_312 != 0u;
                        if (v_313) {
                            v_314 = ip.fbiasOff;
                            v_315 = v_314 + v_274;
                            v_316 = v_315 * 4u;
                            v_317 = v_316 >> 2u;
                            v_318 = IFB.data[v_317];
                            v_319 = as_type<float>(v_318);
                            v_320 = v_311 + v_319;
                            v_321 = v_320;
                        } else {
                            v_321 = v_311;
                        }
                        v_322 = v_296 * 4u;
                        v_323 = v_322 >> 2u;
                        v_324 = as_type<uint>(v_321);
                        IC.data[v_323] = v_324;
                    }
                }
                v_325 = j + 1u;
                j = v_325;
            }
            v_326 = i_1 + 1u;
            i_1 = v_326;
        }
        break;
    }
    return;
}

