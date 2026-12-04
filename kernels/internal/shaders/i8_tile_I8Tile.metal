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
    threadgroup array<int, 1024> As;
    threadgroup array<int, 1024> Bs;
    thread uint3 I8Tile_gid = uint3(I8Tile_gid_in);
    thread uint3 I8Tile_tid = uint3(I8Tile_tid_in);
    array<uint, 16> acc;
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
    bool v_15;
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
    uint v_26;
    uint v_27;
    bool v_28;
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
    uint v_41;
    int v_42;
    int v_43;
    int cond;
    int v_44;
    int zas;
    uint v_45;
    bool v_46;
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
    bool v_58;
    uint v_59;
    int v_60;
    int v_61;
    int cond_1;
    int v_62;
    int zbs;
    uint z;
    bool v_63;
    uint t;
    uint v_64;
    uint k0;
    uint v_65;
    bool v_66;
    uint i;
    bool v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    bool v_76;
    bool v_77;
    bool sc;
    bool v_78;
    uint v_79;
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
    bool v_91;
    uint v_92;
    int v_93;
    int v_94;
    int cond_2;
    int v_95;
    int cond_3;
    uint v_96;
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
    bool v_110;
    uint v_111;
    int v_112;
    int v_113;
    int cond_4;
    int v_114;
    int v_115;
    int v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    bool v_124;
    uint v_125;
    bool v_126;
    bool sc_1;
    bool v_127;
    uint v_128;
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
    bool v_140;
    uint v_141;
    int v_142;
    int v_143;
    int cond_5;
    int v_144;
    int cond_6;
    uint v_145;
    bool v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint cond_7;
    uint v_150;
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
    bool v_164;
    uint v_165;
    int v_166;
    int v_167;
    int cond_8;
    int v_168;
    int v_169;
    int w;
    uint v_170;
    uint v_171;
    uint v_172;
    uint kk;
    bool v_173;
    uint v_174;
    uint v_175;
    int v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    int v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    int v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    int v_188;
    uint v_189;
    uint v_190;
    int v_191;
    uint v_192;
    int v_193;
    uint v_194;
    int v_195;
    uint v_196;
    int v_197;
    uint v_198;
    int v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    int v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    int v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    int v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    int v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    int v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    int v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    int v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    int v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    int v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    int v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    int v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    int v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    int v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    int v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    int v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint i_1;
    bool v_264;
    uint j;
    bool v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    bool v_275;
    uint v_276;
    bool v_277;
    bool sc_2;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    bool v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint s;
    uint v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    bool v_297;
    uint v_298;
    uint v_299;
    int v_300;
    float v_301;
    uint v_302;
    uint v_303;
    bool v_304;
    uint cond_9;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    float v_309;
    float v_310;
    uint v_311;
    bool v_312;
    uint v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    float v_318;
    float v_319;
    float v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    v = I8Tile_gid;
    v_1 = I8Tile_tid;
    while (true) {
        v_2 = v.y;
        v_3 = ip.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = ip.tilesM;
        v_8 = ip.tilesN;
        v_9 = v_7 * v_8;
        v_10 = v_6 / v_9;
        v_11 = v_6 % v_9;
        v_12 = v_11 / v_8;
        v_13 = v_11 % v_8;
        v_14 = ip.batch;
        v_15 = v_10 >= v_14;
        if (v_15) {
            break;
        }
        v_16 = v_1.x;
        v_17 = v_16 % 16u;
        v_18 = v_16 / 16u;
        v_19 = ip.oa;
        v_20 = ip.sa;
        v_21 = v_10 * v_20;
        v_22 = v_19 + v_21;
        v_23 = ip.ob;
        v_24 = ip.sb;
        v_25 = v_10 * v_24;
        v_26 = v_23 + v_25;
        v_27 = ip.zpaMode;
        v_28 = v_27 == 1u;
        if (v_28) {
            v_29 = ip.zpaOff;
            while (true) {
                v_30 = v_29 >> 2u;
                v_31 = v_30 * 4u;
                v_32 = v_31 >> 2u;
                v_33 = IZA.data[v_32];
                v_34 = v_29 & 3u;
                v_35 = v_34 * 8u;
                v_36 = v_35 & 31u;
                v_37 = v_33 >> ((v_36 & 31u));
                v_38 = v_37 & 255u;
                break;
            }
            v_39 = ip.signedA;
            v_40 = v_39 != 0u;
            if (v_40) {
                v_41 = v_38 << 24u;
                v_42 = int(v_41);
                v_43 = v_42 >> 24;
                cond = v_43;
            } else {
                v_44 = int(v_38);
                cond = v_44;
            }
            zas = cond;
        } else {
            zas = 0;
        }
        v_45 = ip.zpbMode;
        v_46 = v_45 == 1u;
        if (v_46) {
            v_47 = ip.zpbOff;
            while (true) {
                v_48 = v_47 >> 2u;
                v_49 = v_48 * 4u;
                v_50 = v_49 >> 2u;
                v_51 = IZB.data[v_50];
                v_52 = v_47 & 3u;
                v_53 = v_52 * 8u;
                v_54 = v_53 & 31u;
                v_55 = v_51 >> ((v_54 & 31u));
                v_56 = v_55 & 255u;
                break;
            }
            v_57 = ip.signedB;
            v_58 = v_57 != 0u;
            if (v_58) {
                v_59 = v_56 << 24u;
                v_60 = int(v_59);
                v_61 = v_60 >> 24;
                cond_1 = v_61;
            } else {
                v_62 = int(v_56);
                cond_1 = v_62;
            }
            zbs = cond_1;
        } else {
            zbs = 0;
        }
        acc = array<uint, 16>{};
        z = 0u;
        while (true) {
            v_63 = z < 16u;
            if (!(v_63)) {
                break;
            }
            t = z;
            acc[t] = 0u;
            v_64 = z + 1u;
            z = v_64;
        }
        k0 = 0u;
        while (true) {
            v_65 = ip.k;
            v_66 = k0 < v_65;
            if (!(v_66)) {
                break;
            }
            i = 0u;
            while (true) {
                v_67 = i < 4u;
                if (!(v_67)) {
                    break;
                }
                v_68 = i * 256u;
                v_69 = v_16 + v_68;
                v_70 = v_69 / 16u;
                v_71 = v_69 % 16u;
                v_72 = v_12 * 64u;
                v_73 = v_72 + v_70;
                v_74 = k0 + v_71;
                v_75 = ip.m;
                v_76 = v_73 < v_75;
                if (v_76) {
                    v_77 = v_74 < v_65;
                    sc = v_77;
                } else {
                    sc = v_76;
                }
                if (sc) {
                    v_78 = v_27 == 2u;
                    if (v_78) {
                        v_79 = ip.zpaOff;
                        v_80 = v_79 + v_73;
                        while (true) {
                            v_81 = v_80 >> 2u;
                            v_82 = v_81 * 4u;
                            v_83 = v_82 >> 2u;
                            v_84 = IZA.data[v_83];
                            v_85 = v_80 & 3u;
                            v_86 = v_85 * 8u;
                            v_87 = v_86 & 31u;
                            v_88 = v_84 >> ((v_87 & 31u));
                            v_89 = v_88 & 255u;
                            break;
                        }
                        v_90 = ip.signedA;
                        v_91 = v_90 != 0u;
                        if (v_91) {
                            v_92 = v_89 << 24u;
                            v_93 = int(v_92);
                            v_94 = v_93 >> 24;
                            cond_2 = v_94;
                        } else {
                            v_95 = int(v_89);
                            cond_2 = v_95;
                        }
                        cond_3 = cond_2;
                    } else {
                        cond_3 = zas;
                    }
                    v_96 = ip.lda;
                    v_97 = v_73 * v_96;
                    v_98 = v_22 + v_97;
                    v_99 = v_98 + v_74;
                    while (true) {
                        v_100 = v_99 >> 2u;
                        v_101 = v_100 * 4u;
                        v_102 = v_101 >> 2u;
                        v_103 = IA.data[v_102];
                        v_104 = v_99 & 3u;
                        v_105 = v_104 * 8u;
                        v_106 = v_105 & 31u;
                        v_107 = v_103 >> ((v_106 & 31u));
                        v_108 = v_107 & 255u;
                        break;
                    }
                    v_109 = ip.signedA;
                    v_110 = v_109 != 0u;
                    if (v_110) {
                        v_111 = v_108 << 24u;
                        v_112 = int(v_111);
                        v_113 = v_112 >> 24;
                        cond_4 = v_113;
                    } else {
                        v_114 = int(v_108);
                        cond_4 = v_114;
                    }
                    v_115 = cond_4 - cond_3;
                    v_116 = v_115;
                } else {
                    v_116 = 0;
                }
                v_117 = v_70 * 16u;
                v_118 = v_117 + v_71;
                As[v_118] = v_116;
                v_119 = v_69 / 64u;
                v_120 = v_69 % 64u;
                v_121 = k0 + v_119;
                v_122 = v_13 * 64u;
                v_123 = v_122 + v_120;
                v_124 = v_121 < v_65;
                if (v_124) {
                    v_125 = ip.n;
                    v_126 = v_123 < v_125;
                    sc_1 = v_126;
                } else {
                    sc_1 = v_124;
                }
                if (sc_1) {
                    v_127 = v_45 == 2u;
                    if (v_127) {
                        v_128 = ip.zpbOff;
                        v_129 = v_128 + v_123;
                        while (true) {
                            v_130 = v_129 >> 2u;
                            v_131 = v_130 * 4u;
                            v_132 = v_131 >> 2u;
                            v_133 = IZB.data[v_132];
                            v_134 = v_129 & 3u;
                            v_135 = v_134 * 8u;
                            v_136 = v_135 & 31u;
                            v_137 = v_133 >> ((v_136 & 31u));
                            v_138 = v_137 & 255u;
                            break;
                        }
                        v_139 = ip.signedB;
                        v_140 = v_139 != 0u;
                        if (v_140) {
                            v_141 = v_138 << 24u;
                            v_142 = int(v_141);
                            v_143 = v_142 >> 24;
                            cond_5 = v_143;
                        } else {
                            v_144 = int(v_138);
                            cond_5 = v_144;
                        }
                        cond_6 = cond_5;
                    } else {
                        cond_6 = zbs;
                    }
                    v_145 = ip.tb;
                    v_146 = v_145 != 0u;
                    if (v_146) {
                        v_147 = ip.ldb;
                        v_148 = v_123 * v_147;
                        v_149 = v_148 + v_121;
                        cond_7 = v_149;
                    } else {
                        v_150 = ip.ldb;
                        v_151 = v_121 * v_150;
                        v_152 = v_151 + v_123;
                        cond_7 = v_152;
                    }
                    v_153 = v_26 + cond_7;
                    while (true) {
                        v_154 = v_153 >> 2u;
                        v_155 = v_154 * 4u;
                        v_156 = v_155 >> 2u;
                        v_157 = IB.data[v_156];
                        v_158 = v_153 & 3u;
                        v_159 = v_158 * 8u;
                        v_160 = v_159 & 31u;
                        v_161 = v_157 >> ((v_160 & 31u));
                        v_162 = v_161 & 255u;
                        break;
                    }
                    v_163 = ip.signedB;
                    v_164 = v_163 != 0u;
                    if (v_164) {
                        v_165 = v_162 << 24u;
                        v_166 = int(v_165);
                        v_167 = v_166 >> 24;
                        cond_8 = v_167;
                    } else {
                        v_168 = int(v_162);
                        cond_8 = v_168;
                    }
                    v_169 = cond_8 - cond_6;
                    w = v_169;
                } else {
                    w = 0;
                }
                v_170 = v_119 * 64u;
                v_171 = v_170 + v_120;
                Bs[v_171] = w;
                v_172 = i + 1u;
                i = v_172;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            kk = 0u;
            while (true) {
                v_173 = kk < 16u;
                if (!(v_173)) {
                    break;
                }
                v_174 = v_18 * 16u;
                v_175 = v_174 + kk;
                v_176 = As[v_175];
                v_177 = v_18 + 16u;
                v_178 = v_177 * 16u;
                v_179 = v_178 + kk;
                v_180 = As[v_179];
                v_181 = v_18 + 32u;
                v_182 = v_181 * 16u;
                v_183 = v_182 + kk;
                v_184 = As[v_183];
                v_185 = v_18 + 48u;
                v_186 = v_185 * 16u;
                v_187 = v_186 + kk;
                v_188 = As[v_187];
                v_189 = kk * 64u;
                v_190 = v_189 + v_17;
                v_191 = Bs[v_190];
                v_192 = v_190 + 16u;
                v_193 = Bs[v_192];
                v_194 = v_190 + 32u;
                v_195 = Bs[v_194];
                v_196 = v_190 + 48u;
                v_197 = Bs[v_196];
                v_198 = acc[0];
                v_199 = v_176 * v_191;
                v_200 = uint(v_199);
                v_201 = v_198 + v_200;
                acc[0] = v_201;
                v_202 = acc[1];
                v_203 = v_176 * v_193;
                v_204 = uint(v_203);
                v_205 = v_202 + v_204;
                acc[1] = v_205;
                v_206 = acc[2];
                v_207 = v_176 * v_195;
                v_208 = uint(v_207);
                v_209 = v_206 + v_208;
                acc[2] = v_209;
                v_210 = acc[3];
                v_211 = v_176 * v_197;
                v_212 = uint(v_211);
                v_213 = v_210 + v_212;
                acc[3] = v_213;
                v_214 = acc[4];
                v_215 = v_180 * v_191;
                v_216 = uint(v_215);
                v_217 = v_214 + v_216;
                acc[4] = v_217;
                v_218 = acc[5];
                v_219 = v_180 * v_193;
                v_220 = uint(v_219);
                v_221 = v_218 + v_220;
                acc[5] = v_221;
                v_222 = acc[6];
                v_223 = v_180 * v_195;
                v_224 = uint(v_223);
                v_225 = v_222 + v_224;
                acc[6] = v_225;
                v_226 = acc[7];
                v_227 = v_180 * v_197;
                v_228 = uint(v_227);
                v_229 = v_226 + v_228;
                acc[7] = v_229;
                v_230 = acc[8];
                v_231 = v_184 * v_191;
                v_232 = uint(v_231);
                v_233 = v_230 + v_232;
                acc[8] = v_233;
                v_234 = acc[9];
                v_235 = v_184 * v_193;
                v_236 = uint(v_235);
                v_237 = v_234 + v_236;
                acc[9] = v_237;
                v_238 = acc[10];
                v_239 = v_184 * v_195;
                v_240 = uint(v_239);
                v_241 = v_238 + v_240;
                acc[10] = v_241;
                v_242 = acc[11];
                v_243 = v_184 * v_197;
                v_244 = uint(v_243);
                v_245 = v_242 + v_244;
                acc[11] = v_245;
                v_246 = acc[12];
                v_247 = v_188 * v_191;
                v_248 = uint(v_247);
                v_249 = v_246 + v_248;
                acc[12] = v_249;
                v_250 = acc[13];
                v_251 = v_188 * v_193;
                v_252 = uint(v_251);
                v_253 = v_250 + v_252;
                acc[13] = v_253;
                v_254 = acc[14];
                v_255 = v_188 * v_195;
                v_256 = uint(v_255);
                v_257 = v_254 + v_256;
                acc[14] = v_257;
                v_258 = acc[15];
                v_259 = v_188 * v_197;
                v_260 = uint(v_259);
                v_261 = v_258 + v_260;
                acc[15] = v_261;
                v_262 = kk + 1u;
                kk = v_262;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_263 = k0 + 16u;
            k0 = v_263;
        }
        i_1 = 0u;
        while (true) {
            v_264 = i_1 < 4u;
            if (!(v_264)) {
                break;
            }
            j = 0u;
            while (true) {
                v_265 = j < 4u;
                if (!(v_265)) {
                    break;
                }
                v_266 = v_12 * 64u;
                v_267 = v_266 + v_18;
                v_268 = 16u * i_1;
                v_269 = v_267 + v_268;
                v_270 = v_13 * 64u;
                v_271 = v_270 + v_17;
                v_272 = 16u * j;
                v_273 = v_271 + v_272;
                v_274 = ip.m;
                v_275 = v_269 < v_274;
                if (v_275) {
                    v_276 = ip.n;
                    v_277 = v_273 < v_276;
                    sc_2 = v_277;
                } else {
                    sc_2 = v_275;
                }
                if (sc_2) {
                    v_278 = i_1 * 4u;
                    v_279 = v_278 + j;
                    v_280 = acc[v_279];
                    v_281 = ip.biasHas;
                    v_282 = v_281 != 0u;
                    if (v_282) {
                        v_283 = ip.biasOff;
                        v_284 = v_283 + v_273;
                        v_285 = v_284 * 4u;
                        v_286 = v_285 >> 2u;
                        v_287 = IBI.data[v_286];
                        v_288 = v_280 + v_287;
                        s = v_288;
                    } else {
                        s = v_280;
                    }
                    v_289 = ip.oc;
                    v_290 = v_10 * v_274;
                    v_291 = v_290 + v_269;
                    v_292 = ip.n;
                    v_293 = v_291 * v_292;
                    v_294 = v_289 + v_293;
                    v_295 = v_294 + v_273;
                    v_296 = ip.kind;
                    v_297 = v_296 == 0u;
                    if (v_297) {
                        v_298 = v_295 * 4u;
                        v_299 = v_298 >> 2u;
                        IC.data[v_299] = s;
                    } else {
                        v_300 = int(s);
                        v_301 = float(v_300);
                        v_302 = ip.scaleOff;
                        v_303 = ip.scaleVec;
                        v_304 = v_303 != 0u;
                        if (v_304) {
                            cond_9 = v_273;
                        } else {
                            cond_9 = 0u;
                        }
                        v_305 = v_302 + cond_9;
                        v_306 = v_305 * 4u;
                        v_307 = v_306 >> 2u;
                        v_308 = ISC.data[v_307];
                        v_309 = as_type<float>(v_308);
                        v_310 = v_301 * v_309;
                        v_311 = ip.fbiasHas;
                        v_312 = v_311 != 0u;
                        if (v_312) {
                            v_313 = ip.fbiasOff;
                            v_314 = v_313 + v_273;
                            v_315 = v_314 * 4u;
                            v_316 = v_315 >> 2u;
                            v_317 = IFB.data[v_316];
                            v_318 = as_type<float>(v_317);
                            v_319 = v_310 + v_318;
                            v_320 = v_319;
                        } else {
                            v_320 = v_310;
                        }
                        v_321 = v_295 * 4u;
                        v_322 = v_321 >> 2u;
                        v_323 = as_type<uint>(v_320);
                        IC.data[v_322] = v_323;
                    }
                }
                v_324 = j + 1u;
                j = v_324;
            }
            v_325 = i_1 + 1u;
            i_1 = v_325;
        }
        break;
    }
    return;
}

