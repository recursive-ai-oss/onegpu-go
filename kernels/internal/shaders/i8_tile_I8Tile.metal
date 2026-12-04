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
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    bool v_38;
    uint v_39;
    int v_40;
    int v_41;
    int cond;
    int v_42;
    int zas;
    uint v_43;
    bool v_44;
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
    bool v_56;
    uint v_57;
    int v_58;
    int v_59;
    int cond_1;
    int v_60;
    int zbs;
    uint z;
    bool v_61;
    uint t;
    uint v_62;
    uint k0;
    uint v_63;
    bool v_64;
    uint i;
    bool v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    bool v_74;
    bool v_75;
    bool sc;
    bool v_76;
    uint v_77;
    uint v_78;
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
    bool v_89;
    uint v_90;
    int v_91;
    int v_92;
    int cond_2;
    int v_93;
    int cond_3;
    uint v_94;
    uint v_95;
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
    bool v_108;
    uint v_109;
    int v_110;
    int v_111;
    int cond_4;
    int v_112;
    int v_113;
    int v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    bool v_122;
    uint v_123;
    bool v_124;
    bool sc_1;
    bool v_125;
    uint v_126;
    uint v_127;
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
    bool v_138;
    uint v_139;
    int v_140;
    int v_141;
    int cond_5;
    int v_142;
    int cond_6;
    uint v_143;
    bool v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint cond_7;
    uint v_148;
    uint v_149;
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
    bool v_162;
    uint v_163;
    int v_164;
    int v_165;
    int cond_8;
    int v_166;
    int v_167;
    int w;
    uint v_168;
    uint v_169;
    uint v_170;
    uint kk;
    bool v_171;
    uint v_172;
    uint v_173;
    int v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    int v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    int v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    int v_186;
    uint v_187;
    uint v_188;
    int v_189;
    uint v_190;
    int v_191;
    uint v_192;
    int v_193;
    uint v_194;
    int v_195;
    uint v_196;
    int v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    int v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    int v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    int v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    int v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    int v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    int v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    int v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    int v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    int v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    int v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    int v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    int v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    int v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    int v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    int v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    uint i_1;
    bool v_262;
    uint j;
    bool v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    bool v_273;
    uint v_274;
    bool v_275;
    bool sc_2;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    bool v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint s;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    bool v_295;
    uint v_296;
    uint v_297;
    int v_298;
    float v_299;
    uint v_300;
    uint v_301;
    bool v_302;
    uint cond_9;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    float v_307;
    float v_308;
    uint v_309;
    bool v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    uint v_314;
    uint v_315;
    float v_316;
    float v_317;
    float v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    v = I8Tile_gid;
    v_1 = I8Tile_tid;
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
    v_14 = v_1.x;
    v_15 = v_14 % 16u;
    v_16 = v_14 / 16u;
    v_17 = ip.oa;
    v_18 = ip.sa;
    v_19 = v_10 * v_18;
    v_20 = v_17 + v_19;
    v_21 = ip.ob;
    v_22 = ip.sb;
    v_23 = v_10 * v_22;
    v_24 = v_21 + v_23;
    v_25 = ip.zpaMode;
    v_26 = v_25 == 1u;
    if (v_26) {
        v_27 = ip.zpaOff;
        while (true) {
            v_28 = v_27 >> 2u;
            v_29 = v_28 * 4u;
            v_30 = v_29 >> 2u;
            v_31 = IZA.data[v_30];
            v_32 = v_27 & 3u;
            v_33 = v_32 * 8u;
            v_34 = v_33 & 31u;
            v_35 = v_31 >> ((v_34 & 31u));
            v_36 = v_35 & 255u;
            break;
        }
        v_37 = ip.signedA;
        v_38 = v_37 != 0u;
        if (v_38) {
            v_39 = v_36 << 24u;
            v_40 = int(v_39);
            v_41 = v_40 >> 24;
            cond = v_41;
        } else {
            v_42 = int(v_36);
            cond = v_42;
        }
        zas = cond;
    } else {
        zas = 0;
    }
    v_43 = ip.zpbMode;
    v_44 = v_43 == 1u;
    if (v_44) {
        v_45 = ip.zpbOff;
        while (true) {
            v_46 = v_45 >> 2u;
            v_47 = v_46 * 4u;
            v_48 = v_47 >> 2u;
            v_49 = IZB.data[v_48];
            v_50 = v_45 & 3u;
            v_51 = v_50 * 8u;
            v_52 = v_51 & 31u;
            v_53 = v_49 >> ((v_52 & 31u));
            v_54 = v_53 & 255u;
            break;
        }
        v_55 = ip.signedB;
        v_56 = v_55 != 0u;
        if (v_56) {
            v_57 = v_54 << 24u;
            v_58 = int(v_57);
            v_59 = v_58 >> 24;
            cond_1 = v_59;
        } else {
            v_60 = int(v_54);
            cond_1 = v_60;
        }
        zbs = cond_1;
    } else {
        zbs = 0;
    }
    acc = array<uint, 16>{};
    z = 0u;
    while (true) {
        v_61 = z < 16u;
        if (!(v_61)) {
            break;
        }
        t = z;
        acc[t] = 0u;
        v_62 = z + 1u;
        z = v_62;
    }
    k0 = 0u;
    while (true) {
        v_63 = ip.k;
        v_64 = k0 < v_63;
        if (!(v_64)) {
            break;
        }
        i = 0u;
        while (true) {
            v_65 = i < 4u;
            if (!(v_65)) {
                break;
            }
            v_66 = i * 256u;
            v_67 = v_14 + v_66;
            v_68 = v_67 / 16u;
            v_69 = v_67 % 16u;
            v_70 = v_12 * 64u;
            v_71 = v_70 + v_68;
            v_72 = k0 + v_69;
            v_73 = ip.m;
            v_74 = v_71 < v_73;
            if (v_74) {
                v_75 = v_72 < v_63;
                sc = v_75;
            } else {
                sc = v_74;
            }
            if (sc) {
                v_76 = v_25 == 2u;
                if (v_76) {
                    v_77 = ip.zpaOff;
                    v_78 = v_77 + v_71;
                    while (true) {
                        v_79 = v_78 >> 2u;
                        v_80 = v_79 * 4u;
                        v_81 = v_80 >> 2u;
                        v_82 = IZA.data[v_81];
                        v_83 = v_78 & 3u;
                        v_84 = v_83 * 8u;
                        v_85 = v_84 & 31u;
                        v_86 = v_82 >> ((v_85 & 31u));
                        v_87 = v_86 & 255u;
                        break;
                    }
                    v_88 = ip.signedA;
                    v_89 = v_88 != 0u;
                    if (v_89) {
                        v_90 = v_87 << 24u;
                        v_91 = int(v_90);
                        v_92 = v_91 >> 24;
                        cond_2 = v_92;
                    } else {
                        v_93 = int(v_87);
                        cond_2 = v_93;
                    }
                    cond_3 = cond_2;
                } else {
                    cond_3 = zas;
                }
                v_94 = ip.lda;
                v_95 = v_71 * v_94;
                v_96 = v_20 + v_95;
                v_97 = v_96 + v_72;
                while (true) {
                    v_98 = v_97 >> 2u;
                    v_99 = v_98 * 4u;
                    v_100 = v_99 >> 2u;
                    v_101 = IA.data[v_100];
                    v_102 = v_97 & 3u;
                    v_103 = v_102 * 8u;
                    v_104 = v_103 & 31u;
                    v_105 = v_101 >> ((v_104 & 31u));
                    v_106 = v_105 & 255u;
                    break;
                }
                v_107 = ip.signedA;
                v_108 = v_107 != 0u;
                if (v_108) {
                    v_109 = v_106 << 24u;
                    v_110 = int(v_109);
                    v_111 = v_110 >> 24;
                    cond_4 = v_111;
                } else {
                    v_112 = int(v_106);
                    cond_4 = v_112;
                }
                v_113 = cond_4 - cond_3;
                v_114 = v_113;
            } else {
                v_114 = 0;
            }
            v_115 = v_68 * 16u;
            v_116 = v_115 + v_69;
            As[v_116] = v_114;
            v_117 = v_67 / 64u;
            v_118 = v_67 % 64u;
            v_119 = k0 + v_117;
            v_120 = v_13 * 64u;
            v_121 = v_120 + v_118;
            v_122 = v_119 < v_63;
            if (v_122) {
                v_123 = ip.n;
                v_124 = v_121 < v_123;
                sc_1 = v_124;
            } else {
                sc_1 = v_122;
            }
            if (sc_1) {
                v_125 = v_43 == 2u;
                if (v_125) {
                    v_126 = ip.zpbOff;
                    v_127 = v_126 + v_121;
                    while (true) {
                        v_128 = v_127 >> 2u;
                        v_129 = v_128 * 4u;
                        v_130 = v_129 >> 2u;
                        v_131 = IZB.data[v_130];
                        v_132 = v_127 & 3u;
                        v_133 = v_132 * 8u;
                        v_134 = v_133 & 31u;
                        v_135 = v_131 >> ((v_134 & 31u));
                        v_136 = v_135 & 255u;
                        break;
                    }
                    v_137 = ip.signedB;
                    v_138 = v_137 != 0u;
                    if (v_138) {
                        v_139 = v_136 << 24u;
                        v_140 = int(v_139);
                        v_141 = v_140 >> 24;
                        cond_5 = v_141;
                    } else {
                        v_142 = int(v_136);
                        cond_5 = v_142;
                    }
                    cond_6 = cond_5;
                } else {
                    cond_6 = zbs;
                }
                v_143 = ip.tb;
                v_144 = v_143 != 0u;
                if (v_144) {
                    v_145 = ip.ldb;
                    v_146 = v_121 * v_145;
                    v_147 = v_146 + v_119;
                    cond_7 = v_147;
                } else {
                    v_148 = ip.ldb;
                    v_149 = v_119 * v_148;
                    v_150 = v_149 + v_121;
                    cond_7 = v_150;
                }
                v_151 = v_24 + cond_7;
                while (true) {
                    v_152 = v_151 >> 2u;
                    v_153 = v_152 * 4u;
                    v_154 = v_153 >> 2u;
                    v_155 = IB.data[v_154];
                    v_156 = v_151 & 3u;
                    v_157 = v_156 * 8u;
                    v_158 = v_157 & 31u;
                    v_159 = v_155 >> ((v_158 & 31u));
                    v_160 = v_159 & 255u;
                    break;
                }
                v_161 = ip.signedB;
                v_162 = v_161 != 0u;
                if (v_162) {
                    v_163 = v_160 << 24u;
                    v_164 = int(v_163);
                    v_165 = v_164 >> 24;
                    cond_8 = v_165;
                } else {
                    v_166 = int(v_160);
                    cond_8 = v_166;
                }
                v_167 = cond_8 - cond_6;
                w = v_167;
            } else {
                w = 0;
            }
            v_168 = v_117 * 64u;
            v_169 = v_168 + v_118;
            Bs[v_169] = w;
            v_170 = i + 1u;
            i = v_170;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        kk = 0u;
        while (true) {
            v_171 = kk < 16u;
            if (!(v_171)) {
                break;
            }
            v_172 = v_16 * 16u;
            v_173 = v_172 + kk;
            v_174 = As[v_173];
            v_175 = v_16 + 16u;
            v_176 = v_175 * 16u;
            v_177 = v_176 + kk;
            v_178 = As[v_177];
            v_179 = v_16 + 32u;
            v_180 = v_179 * 16u;
            v_181 = v_180 + kk;
            v_182 = As[v_181];
            v_183 = v_16 + 48u;
            v_184 = v_183 * 16u;
            v_185 = v_184 + kk;
            v_186 = As[v_185];
            v_187 = kk * 64u;
            v_188 = v_187 + v_15;
            v_189 = Bs[v_188];
            v_190 = v_188 + 16u;
            v_191 = Bs[v_190];
            v_192 = v_188 + 32u;
            v_193 = Bs[v_192];
            v_194 = v_188 + 48u;
            v_195 = Bs[v_194];
            v_196 = acc[0];
            v_197 = v_174 * v_189;
            v_198 = uint(v_197);
            v_199 = v_196 + v_198;
            acc[0] = v_199;
            v_200 = acc[1];
            v_201 = v_174 * v_191;
            v_202 = uint(v_201);
            v_203 = v_200 + v_202;
            acc[1] = v_203;
            v_204 = acc[2];
            v_205 = v_174 * v_193;
            v_206 = uint(v_205);
            v_207 = v_204 + v_206;
            acc[2] = v_207;
            v_208 = acc[3];
            v_209 = v_174 * v_195;
            v_210 = uint(v_209);
            v_211 = v_208 + v_210;
            acc[3] = v_211;
            v_212 = acc[4];
            v_213 = v_178 * v_189;
            v_214 = uint(v_213);
            v_215 = v_212 + v_214;
            acc[4] = v_215;
            v_216 = acc[5];
            v_217 = v_178 * v_191;
            v_218 = uint(v_217);
            v_219 = v_216 + v_218;
            acc[5] = v_219;
            v_220 = acc[6];
            v_221 = v_178 * v_193;
            v_222 = uint(v_221);
            v_223 = v_220 + v_222;
            acc[6] = v_223;
            v_224 = acc[7];
            v_225 = v_178 * v_195;
            v_226 = uint(v_225);
            v_227 = v_224 + v_226;
            acc[7] = v_227;
            v_228 = acc[8];
            v_229 = v_182 * v_189;
            v_230 = uint(v_229);
            v_231 = v_228 + v_230;
            acc[8] = v_231;
            v_232 = acc[9];
            v_233 = v_182 * v_191;
            v_234 = uint(v_233);
            v_235 = v_232 + v_234;
            acc[9] = v_235;
            v_236 = acc[10];
            v_237 = v_182 * v_193;
            v_238 = uint(v_237);
            v_239 = v_236 + v_238;
            acc[10] = v_239;
            v_240 = acc[11];
            v_241 = v_182 * v_195;
            v_242 = uint(v_241);
            v_243 = v_240 + v_242;
            acc[11] = v_243;
            v_244 = acc[12];
            v_245 = v_186 * v_189;
            v_246 = uint(v_245);
            v_247 = v_244 + v_246;
            acc[12] = v_247;
            v_248 = acc[13];
            v_249 = v_186 * v_191;
            v_250 = uint(v_249);
            v_251 = v_248 + v_250;
            acc[13] = v_251;
            v_252 = acc[14];
            v_253 = v_186 * v_193;
            v_254 = uint(v_253);
            v_255 = v_252 + v_254;
            acc[14] = v_255;
            v_256 = acc[15];
            v_257 = v_186 * v_195;
            v_258 = uint(v_257);
            v_259 = v_256 + v_258;
            acc[15] = v_259;
            v_260 = kk + 1u;
            kk = v_260;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_261 = k0 + 16u;
        k0 = v_261;
    }
    i_1 = 0u;
    while (true) {
        v_262 = i_1 < 4u;
        if (!(v_262)) {
            break;
        }
        j = 0u;
        while (true) {
            v_263 = j < 4u;
            if (!(v_263)) {
                break;
            }
            v_264 = v_12 * 64u;
            v_265 = v_264 + v_16;
            v_266 = 16u * i_1;
            v_267 = v_265 + v_266;
            v_268 = v_13 * 64u;
            v_269 = v_268 + v_15;
            v_270 = 16u * j;
            v_271 = v_269 + v_270;
            v_272 = ip.m;
            v_273 = v_267 < v_272;
            if (v_273) {
                v_274 = ip.n;
                v_275 = v_271 < v_274;
                sc_2 = v_275;
            } else {
                sc_2 = v_273;
            }
            if (sc_2) {
                v_276 = i_1 * 4u;
                v_277 = v_276 + j;
                v_278 = acc[v_277];
                v_279 = ip.biasHas;
                v_280 = v_279 != 0u;
                if (v_280) {
                    v_281 = ip.biasOff;
                    v_282 = v_281 + v_271;
                    v_283 = v_282 * 4u;
                    v_284 = v_283 >> 2u;
                    v_285 = IBI.data[v_284];
                    v_286 = v_278 + v_285;
                    s = v_286;
                } else {
                    s = v_278;
                }
                v_287 = ip.oc;
                v_288 = v_10 * v_272;
                v_289 = v_288 + v_267;
                v_290 = ip.n;
                v_291 = v_289 * v_290;
                v_292 = v_287 + v_291;
                v_293 = v_292 + v_271;
                v_294 = ip.kind;
                v_295 = v_294 == 0u;
                if (v_295) {
                    v_296 = v_293 * 4u;
                    v_297 = v_296 >> 2u;
                    IC.data[v_297] = s;
                } else {
                    v_298 = int(s);
                    v_299 = float(v_298);
                    v_300 = ip.scaleOff;
                    v_301 = ip.scaleVec;
                    v_302 = v_301 != 0u;
                    if (v_302) {
                        cond_9 = v_271;
                    } else {
                        cond_9 = 0u;
                    }
                    v_303 = v_300 + cond_9;
                    v_304 = v_303 * 4u;
                    v_305 = v_304 >> 2u;
                    v_306 = ISC.data[v_305];
                    v_307 = as_type<float>(v_306);
                    v_308 = v_299 * v_307;
                    v_309 = ip.fbiasHas;
                    v_310 = v_309 != 0u;
                    if (v_310) {
                        v_311 = ip.fbiasOff;
                        v_312 = v_311 + v_271;
                        v_313 = v_312 * 4u;
                        v_314 = v_313 >> 2u;
                        v_315 = IFB.data[v_314];
                        v_316 = as_type<float>(v_315);
                        v_317 = v_308 + v_316;
                        v_318 = v_317;
                    } else {
                        v_318 = v_308;
                    }
                    v_319 = v_293 * 4u;
                    v_320 = v_319 >> 2u;
                    v_321 = as_type<uint>(v_318);
                    IC.data[v_320] = v_321;
                }
            }
            v_322 = j + 1u;
            j = v_322;
        }
        v_323 = i_1 + 1u;
        i_1 = v_323;
    }
    return;
}

