// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct BinaryParams_mem {
    uint n;
    uint aoff;
    uint boff;
    uint ooff;
    uint op;
    uint act;
    float p0;
    float p1;
    uint ty;
    uint gridX;
    uint pad0;
    uint pad1;
    uint dims[6];
    uint sa[6];
    uint sb[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(BinaryParams_mem) == 120, "BinaryParams_mem size");
static_assert(__builtin_offsetof(BinaryParams_mem, n) == 0, "BinaryParams_mem.n offset");
static_assert(__builtin_offsetof(BinaryParams_mem, aoff) == 4, "BinaryParams_mem.aoff offset");
static_assert(__builtin_offsetof(BinaryParams_mem, boff) == 8, "BinaryParams_mem.boff offset");
static_assert(__builtin_offsetof(BinaryParams_mem, ooff) == 12, "BinaryParams_mem.ooff offset");
static_assert(__builtin_offsetof(BinaryParams_mem, op) == 16, "BinaryParams_mem.op offset");
static_assert(__builtin_offsetof(BinaryParams_mem, act) == 20, "BinaryParams_mem.act offset");
static_assert(__builtin_offsetof(BinaryParams_mem, p0) == 24, "BinaryParams_mem.p0 offset");
static_assert(__builtin_offsetof(BinaryParams_mem, p1) == 28, "BinaryParams_mem.p1 offset");
static_assert(__builtin_offsetof(BinaryParams_mem, ty) == 32, "BinaryParams_mem.ty offset");
static_assert(__builtin_offsetof(BinaryParams_mem, gridX) == 36, "BinaryParams_mem.gridX offset");
static_assert(__builtin_offsetof(BinaryParams_mem, pad0) == 40, "BinaryParams_mem.pad0 offset");
static_assert(__builtin_offsetof(BinaryParams_mem, pad1) == 44, "BinaryParams_mem.pad1 offset");
static_assert(__builtin_offsetof(BinaryParams_mem, dims) == 48, "BinaryParams_mem.dims offset");
static_assert(__builtin_offsetof(BinaryParams_mem, sa) == 72, "BinaryParams_mem.sa offset");
static_assert(__builtin_offsetof(BinaryParams_mem, sb) == 96, "BinaryParams_mem.sb offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void EWBinary(
    constant BinaryParams_mem& bp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& BA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& BB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& BO [[buffer(3)]],
    uint3 EWBinary_gid_in [[threadgroup_position_in_grid]],
    uint3 EWBinary_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread uint3 EWBinary_gid = uint3(EWBinary_gid_in);
    thread uint3 EWBinary_tid = uint3(EWBinary_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    bool v_3;
    bool sc;
    bool v_4;
    uint TSize_ret;
    bool v_5;
    bool sc_1;
    bool v_6;
    bool v_7;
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
    bool v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint cond;
    float ApplyUnary_ret;
    float BinF_ret;
    uint word;
    uint l;
    bool v_28;
    uint v_29;
    int v_30;
    int v_31;
    int v_32;
    bool v_33;
    bool sc_2;
    int v_34;
    bool v_35;
    float ApplyUnary_ret_1;
    float BinF_ret_1;
    uint word_1;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint r;
    uint ia;
    uint ib;
    int d;
    bool v_40;
    int t;
    uint v_41;
    uint v_42;
    uint v_43;
    int t_1;
    uint v_44;
    uint v_45;
    uint v_46;
    int t_2;
    uint v_47;
    uint v_48;
    uint v_49;
    int v_50;
    uint v_51;
    bool sc_3;
    bool v_52;
    uint TSize_ret_1;
    bool v_53;
    bool sc_4;
    bool v_54;
    bool v_55;
    bool v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint LoadBits_ret;
    bool v_60;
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
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    bool v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    float v_88;
    float HalfToFloat_ret;
    bool v_89;
    bool v_90;
    float v_91;
    float v_92;
    float v_93;
    uint v_94;
    uint v_95;
    float v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    float v_102;
    float BitsToFloat_ret;
    bool v_103;
    uint v_104;
    float v_105;
    float v_106;
    bool sc_5;
    bool v_107;
    uint TSize_ret_2;
    bool v_108;
    bool sc_6;
    bool v_109;
    bool v_110;
    bool v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint LoadBits_ret_1;
    bool v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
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
    uint v_138;
    bool v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    float v_143;
    float HalfToFloat_ret_1;
    bool v_144;
    bool v_145;
    float v_146;
    float v_147;
    float v_148;
    uint v_149;
    uint v_150;
    float v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    float v_157;
    float BitsToFloat_ret_1;
    bool v_158;
    uint v_159;
    float v_160;
    float v_161;
    float BinF_ret_2;
    bool BinF_returned;
    float v_162;
    float v_163;
    float v_164;
    float v_165;
    bool v_166;
    bool sc_7;
    bool v_167;
    float PowF_ret;
    uint v_168;
    uint v_169;
    bool v_170;
    uint v_171;
    bool v_172;
    bool sc_8;
    bool sc_9;
    uint v_173;
    uint v_174;
    bool v_175;
    uint v_176;
    bool v_177;
    bool sc_10;
    float v_178;
    bool v_179;
    float v_180;
    bool v_181;
    bool sc_11;
    float v_182;
    float v_183;
    bool v_184;
    bool sc_12;
    bool v_185;
    bool v_186;
    float v_187;
    float v_188;
    float v_189;
    float cond_1;
    bool v_190;
    bool v_191;
    float cond_2;
    bool v_192;
    float cond_3;
    float cond_4;
    float v_193;
    uint v_194;
    uint v_195;
    bool v_196;
    uint v_197;
    bool v_198;
    bool sc_13;
    uint v_199;
    uint v_200;
    bool v_201;
    uint v_202;
    bool v_203;
    bool sc_14;
    float v_204;
    float BinF_ret_3;
    uint v_205;
    uint v_206;
    bool v_207;
    uint v_208;
    bool v_209;
    bool sc_15;
    uint v_210;
    uint v_211;
    bool v_212;
    uint v_213;
    bool v_214;
    bool sc_16;
    float v_215;
    uint v_216;
    bool v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    bool v_222;
    uint v_223;
    uint FloatToHalf_ret;
    bool v_224;
    uint v_225;
    bool v_226;
    uint v_227;
    bool v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    bool v_240;
    bool sc_17;
    bool v_241;
    uint v_242;
    bool v_243;
    bool sc_18;
    uint v_244;
    uint q;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    bool v_252;
    bool sc_19;
    bool v_253;
    uint v_254;
    bool v_255;
    bool sc_20;
    uint v_256;
    uint q_1;
    uint v_257;
    uint FloatToBits_ret;
    bool v_258;
    uint v_259;
    uint v_260;
    bool v_261;
    uint v_262;
    bool v_263;
    bool sc_21;
    uint v_264;
    uint v_265;
    uint v_266;
    uint FloatToBF16_ret;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    bool v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    float v_282;
    float HalfToFloat_ret_2;
    bool v_283;
    bool v_284;
    float v_285;
    float v_286;
    float v_287;
    uint v_288;
    uint v_289;
    float v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    float v_296;
    float BitsToFloat_ret_2;
    bool v_297;
    uint v_298;
    float v_299;
    float v_300;
    float v_301;
    float v_302;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_303;
    uint v_304;
    float v_305;
    uint v_306;
    uint v_307;
    float v_308;
    float v_309;
    float v_310;
    float v_311;
    float v_312;
    float v_313;
    float v_314;
    float v_315;
    float v_316;
    float v_317;
    float v_318;
    float v_319;
    bool v_320;
    float v_321;
    float cond_5;
    uint v_322;
    uint v_323;
    bool v_324;
    uint v_325;
    bool v_326;
    bool sc_22;
    float cond_6;
    float v_327;
    bool v_328;
    bool v_329;
    float cond_7;
    float ErfF_ret;
    float v_330;
    float t_3;
    float s;
    uint n;
    bool v_331;
    float s_1;
    float v_332;
    float v_333;
    uint v_334;
    uint v_335;
    float v_336;
    float v_337;
    float v_338;
    float v_339;
    bool v_340;
    uint v_341;
    float v_342;
    float v_343;
    float v_344;
    float v_345;
    bool v_346;
    float v_347;
    float cond_8;
    float v_348;
    float v_349;
    float v_350;
    float v_351;
    uint v_352;
    uint v_353;
    bool v_354;
    uint v_355;
    bool v_356;
    bool sc_23;
    float cond_9;
    float v_357;
    float v_358;
    float v_359;
    bool v_360;
    bool v_361;
    float cond_10;
    float ErfF_ret_1;
    float v_362;
    float t_4;
    float s_2;
    uint n_1;
    bool v_363;
    float s_3;
    float v_364;
    float v_365;
    uint v_366;
    uint v_367;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    bool v_372;
    uint v_373;
    float v_374;
    float v_375;
    float v_376;
    float v_377;
    bool v_378;
    float v_379;
    float cond_11;
    float v_380;
    float v_381;
    float v_382;
    float v_383;
    float v_384;
    float v_385;
    float v_386;
    float v_387;
    float v_388;
    float v_389;
    float v_390;
    float v_391;
    float v_392;
    float v_393;
    float v_394;
    bool v_395;
    float v_396;
    float cond_12;
    uint v_397;
    uint v_398;
    bool v_399;
    uint v_400;
    bool v_401;
    bool sc_24;
    float cond_13;
    float v_402;
    float v_403;
    float v_404;
    float v_405;
    float v_406;
    float v_407;
    float v_408;
    float v_409;
    float v_410;
    float v_411;
    float v_412;
    float v_413;
    float v_414;
    float v_415;
    float v_416;
    float v_417;
    float v_418;
    float v_419;
    bool v_420;
    float cond_14;
    float v_421;
    float ApplyUnary_ret_3;
    float ApplyUnary_ret_4;
    float v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    uint v_426;
    bool v_427;
    uint v_428;
    uint FloatToHalf_ret_1;
    bool v_429;
    uint v_430;
    bool v_431;
    uint v_432;
    bool v_433;
    uint v_434;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    uint v_444;
    bool v_445;
    bool sc_25;
    bool v_446;
    uint v_447;
    bool v_448;
    bool sc_26;
    uint v_449;
    uint q_2;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    uint v_456;
    bool v_457;
    bool sc_27;
    bool v_458;
    uint v_459;
    bool v_460;
    bool sc_28;
    uint v_461;
    uint q_3;
    uint v_462;
    uint FloatToBits_ret_1;
    bool v_463;
    uint v_464;
    uint v_465;
    bool v_466;
    uint v_467;
    bool v_468;
    bool sc_29;
    uint v_469;
    uint v_470;
    uint v_471;
    uint FloatToBF16_ret_1;
    uint v_472;
    uint v_473;
    uint v_474;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    uint v_479;
    bool v_480;
    uint cond_15;
    uint v_481;
    uint v_482;
    uint v_483;
    uint v_484;
    uint v_485;
    uint v_486;
    uint v_487;
    uint cond_16;
    uint v_488;
    uint v_489;
    v = EWBinary_gid;
    v_1 = EWBinary_tid;
    while (true) {
        v_2 = bp.ty;
        while (true) {
            v_3 = v_2 == 1u;
            if (v_3) {
                sc = v_3;
            } else {
                v_4 = v_2 == 2u;
                sc = v_4;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_5 = v_2 == 6u;
            if (v_5) {
                sc_1 = v_5;
            } else {
                v_6 = v_2 == 7u;
                sc_1 = v_6;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_7 = v_2 == 5u;
            if (v_7) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_8 = 4u / TSize_ret;
        v_9 = bp.gridX;
        v_10 = v.y;
        v_11 = v_10 * v_9;
        v_12 = v.x;
        v_13 = v_11 + v_12;
        v_14 = v_13 * 256u;
        v_15 = v_1.x;
        v_16 = v_14 + v_15;
        v_17 = bp.ooff;
        v_18 = v_17 / v_8;
        v_19 = v_16 + v_18;
        v_20 = v_19 * v_8;
        v_21 = bp.n;
        v_22 = v_17 + v_21;
        v_23 = v_20 >= v_22;
        if (v_23) {
            break;
        }
        v_24 = v_8 > 1u;
        if (v_24) {
            v_25 = v_19 * 4u;
            v_26 = v_25 >> 2u;
            v_27 = BO.data[v_26];
            cond = v_27;
        } else {
            cond = 0u;
        }
        ApplyUnary_ret = 0.0f;
        BinF_ret = 0.0f;
        word = cond;
        l = 0u;
        while (true) {
            v_28 = l < v_8;
            if (!(v_28)) {
                break;
            }
            v_29 = v_20 + l;
            v_30 = int(v_29);
            v_31 = int(v_17);
            v_32 = v_30 - v_31;
            v_33 = v_32 < 0;
            if (v_33) {
                sc_2 = v_33;
            } else {
                v_34 = int(v_21);
                v_35 = v_32 >= v_34;
                sc_2 = v_35;
            }
            if (sc_2) {
                ApplyUnary_ret_1 = ApplyUnary_ret;
                BinF_ret_1 = BinF_ret;
                word_1 = word;
                v_36 = l + 1u;
                ApplyUnary_ret = ApplyUnary_ret_1;
                BinF_ret = BinF_ret_1;
                word = word_1;
                l = v_36;
                continue;
            }
            v_37 = uint(v_32);
            v_38 = bp.aoff;
            v_39 = bp.boff;
            r = v_37;
            ia = v_38;
            ib = v_39;
            d = 5;
            while (true) {
                v_40 = d >= 0;
                if (!(v_40)) {
                    break;
                }
                t = d;
                v_41 = bp.dims[t];
                v_42 = r % v_41;
                v_43 = r / v_41;
                t_1 = d;
                v_44 = bp.sa[t_1];
                v_45 = v_42 * v_44;
                v_46 = ia + v_45;
                t_2 = d;
                v_47 = bp.sb[t_2];
                v_48 = v_42 * v_47;
                v_49 = ib + v_48;
                v_50 = d - 1;
                r = v_43;
                ia = v_46;
                ib = v_49;
                d = v_50;
            }
            v_51 = bp.op;
            while (true) {
                if (v_3) {
                    sc_3 = v_3;
                } else {
                    v_52 = v_2 == 2u;
                    sc_3 = v_52;
                }
                if (sc_3) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_53 = v_2 == 6u;
                if (v_53) {
                    sc_4 = v_53;
                } else {
                    v_54 = v_2 == 7u;
                    sc_4 = v_54;
                }
                if (sc_4) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_55 = v_2 == 5u;
                if (v_55) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_56 = TSize_ret_1 == 4u;
                if (v_56) {
                    v_57 = ia * 4u;
                    v_58 = v_57 >> 2u;
                    v_59 = BA.data[v_58];
                    LoadBits_ret = v_59;
                    break;
                }
                v_60 = TSize_ret_1 == 2u;
                if (v_60) {
                    v_61 = ia >> 1u;
                    v_62 = v_61 * 4u;
                    v_63 = v_62 >> 2u;
                    v_64 = BA.data[v_63];
                    v_65 = ia & 1u;
                    v_66 = v_65 * 16u;
                    v_67 = v_66 & 31u;
                    v_68 = v_64 >> ((v_67 & 31u));
                    v_69 = v_68 & 65535u;
                    LoadBits_ret = v_69;
                    break;
                }
                v_70 = ia >> 2u;
                v_71 = v_70 * 4u;
                v_72 = v_71 >> 2u;
                v_73 = BA.data[v_72];
                v_74 = ia & 3u;
                v_75 = v_74 * 8u;
                v_76 = v_75 & 31u;
                v_77 = v_73 >> ((v_76 & 31u));
                v_78 = v_77 & 255u;
                LoadBits_ret = v_78;
                break;
            }
            while (true) {
                if (v_3) {
                    while (true) {
                        v_79 = LoadBits_ret & 32768u;
                        v_80 = v_79 << 16u;
                        v_81 = LoadBits_ret >> 10u;
                        v_82 = v_81 & 31u;
                        v_83 = LoadBits_ret & 1023u;
                        v_84 = v_82 == 31u;
                        if (v_84) {
                            v_85 = v_80 | 2139095040u;
                            v_86 = v_83 << 13u;
                            v_87 = v_85 | v_86;
                            v_88 = as_type<float>(v_87);
                            HalfToFloat_ret = v_88;
                            break;
                        }
                        v_89 = v_82 == 0u;
                        if (v_89) {
                            v_90 = v_83 == 0u;
                            if (v_90) {
                                v_91 = as_type<float>(v_80);
                                HalfToFloat_ret = v_91;
                                break;
                            }
                            v_92 = float(v_83);
                            v_93 = v_92 * (5.9604645e-08f);
                            v_94 = as_type<uint>(v_93);
                            v_95 = v_94 | v_80;
                            v_96 = as_type<float>(v_95);
                            HalfToFloat_ret = v_96;
                            break;
                        }
                        v_97 = v_82 + 112u;
                        v_98 = v_97 << 23u;
                        v_99 = v_80 | v_98;
                        v_100 = v_83 << 13u;
                        v_101 = v_99 | v_100;
                        v_102 = as_type<float>(v_101);
                        HalfToFloat_ret = v_102;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_103 = v_2 == 2u;
                if (v_103) {
                    v_104 = LoadBits_ret << 16u;
                    v_105 = as_type<float>(v_104);
                    BitsToFloat_ret = v_105;
                    break;
                }
                v_106 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_106;
                break;
            }
            while (true) {
                if (v_3) {
                    sc_5 = v_3;
                } else {
                    v_107 = v_2 == 2u;
                    sc_5 = v_107;
                }
                if (sc_5) {
                    TSize_ret_2 = 2u;
                    break;
                }
                v_108 = v_2 == 6u;
                if (v_108) {
                    sc_6 = v_108;
                } else {
                    v_109 = v_2 == 7u;
                    sc_6 = v_109;
                }
                if (sc_6) {
                    TSize_ret_2 = 1u;
                    break;
                }
                v_110 = v_2 == 5u;
                if (v_110) {
                    TSize_ret_2 = 8u;
                    break;
                }
                TSize_ret_2 = 4u;
                break;
            }
            while (true) {
                v_111 = TSize_ret_2 == 4u;
                if (v_111) {
                    v_112 = ib * 4u;
                    v_113 = v_112 >> 2u;
                    v_114 = BB.data[v_113];
                    LoadBits_ret_1 = v_114;
                    break;
                }
                v_115 = TSize_ret_2 == 2u;
                if (v_115) {
                    v_116 = ib >> 1u;
                    v_117 = v_116 * 4u;
                    v_118 = v_117 >> 2u;
                    v_119 = BB.data[v_118];
                    v_120 = ib & 1u;
                    v_121 = v_120 * 16u;
                    v_122 = v_121 & 31u;
                    v_123 = v_119 >> ((v_122 & 31u));
                    v_124 = v_123 & 65535u;
                    LoadBits_ret_1 = v_124;
                    break;
                }
                v_125 = ib >> 2u;
                v_126 = v_125 * 4u;
                v_127 = v_126 >> 2u;
                v_128 = BB.data[v_127];
                v_129 = ib & 3u;
                v_130 = v_129 * 8u;
                v_131 = v_130 & 31u;
                v_132 = v_128 >> ((v_131 & 31u));
                v_133 = v_132 & 255u;
                LoadBits_ret_1 = v_133;
                break;
            }
            while (true) {
                if (v_3) {
                    while (true) {
                        v_134 = LoadBits_ret_1 & 32768u;
                        v_135 = v_134 << 16u;
                        v_136 = LoadBits_ret_1 >> 10u;
                        v_137 = v_136 & 31u;
                        v_138 = LoadBits_ret_1 & 1023u;
                        v_139 = v_137 == 31u;
                        if (v_139) {
                            v_140 = v_135 | 2139095040u;
                            v_141 = v_138 << 13u;
                            v_142 = v_140 | v_141;
                            v_143 = as_type<float>(v_142);
                            HalfToFloat_ret_1 = v_143;
                            break;
                        }
                        v_144 = v_137 == 0u;
                        if (v_144) {
                            v_145 = v_138 == 0u;
                            if (v_145) {
                                v_146 = as_type<float>(v_135);
                                HalfToFloat_ret_1 = v_146;
                                break;
                            }
                            v_147 = float(v_138);
                            v_148 = v_147 * (5.9604645e-08f);
                            v_149 = as_type<uint>(v_148);
                            v_150 = v_149 | v_135;
                            v_151 = as_type<float>(v_150);
                            HalfToFloat_ret_1 = v_151;
                            break;
                        }
                        v_152 = v_137 + 112u;
                        v_153 = v_152 << 23u;
                        v_154 = v_135 | v_153;
                        v_155 = v_138 << 13u;
                        v_156 = v_154 | v_155;
                        v_157 = as_type<float>(v_156);
                        HalfToFloat_ret_1 = v_157;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_158 = v_2 == 2u;
                if (v_158) {
                    v_159 = LoadBits_ret_1 << 16u;
                    v_160 = as_type<float>(v_159);
                    BitsToFloat_ret_1 = v_160;
                    break;
                }
                v_161 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_161;
                break;
            }
            while (true) {
                switch (v_51) {
                default:
                {
                    BinF_ret_2 = BinF_ret;
                    BinF_returned = false;
                    break;
                }
                case 0u:
                {
                    v_162 = BitsToFloat_ret + BitsToFloat_ret_1;
                    BinF_ret_2 = v_162;
                    BinF_returned = true;
                    break;
                }
                case 1u:
                {
                    v_163 = BitsToFloat_ret - BitsToFloat_ret_1;
                    BinF_ret_2 = v_163;
                    BinF_returned = true;
                    break;
                }
                case 2u:
                {
                    v_164 = BitsToFloat_ret * BitsToFloat_ret_1;
                    BinF_ret_2 = v_164;
                    BinF_returned = true;
                    break;
                }
                case 3u:
                {
                    v_165 = BitsToFloat_ret / BitsToFloat_ret_1;
                    BinF_ret_2 = v_165;
                    BinF_returned = true;
                    break;
                }
                case 4u:
                {
                    while (true) {
                        v_166 = BitsToFloat_ret_1 == 0.0f;
                        if (v_166) {
                            sc_7 = v_166;
                        } else {
                            v_167 = BitsToFloat_ret == 1.0f;
                            sc_7 = v_167;
                        }
                        if (sc_7) {
                            PowF_ret = 1.0f;
                            break;
                        }
                        v_168 = as_type<uint>(BitsToFloat_ret);
                        v_169 = v_168 & 2139095040u;
                        v_170 = v_169 == 2139095040u;
                        if (v_170) {
                            v_171 = v_168 & 8388607u;
                            v_172 = v_171 != 0u;
                            sc_8 = v_172;
                        } else {
                            sc_8 = v_170;
                        }
                        if (sc_8) {
                            sc_9 = sc_8;
                        } else {
                            v_173 = as_type<uint>(BitsToFloat_ret_1);
                            v_174 = v_173 & 2139095040u;
                            v_175 = v_174 == 2139095040u;
                            if (v_175) {
                                v_176 = v_173 & 8388607u;
                                v_177 = v_176 != 0u;
                                sc_10 = v_177;
                            } else {
                                sc_10 = v_175;
                            }
                            sc_9 = sc_10;
                        }
                        if (sc_9) {
                            PowF_ret = as_type<float>(2143289344u);
                            break;
                        }
                        v_178 = floor(BitsToFloat_ret_1);
                        v_179 = BitsToFloat_ret_1 == v_178;
                        if (v_179) {
                            v_180 = abs(BitsToFloat_ret_1);
                            v_181 = v_180 < (1.6777216e+07f);
                            sc_11 = v_181;
                        } else {
                            sc_11 = v_179;
                        }
                        if (sc_11) {
                            v_182 = abs(BitsToFloat_ret_1);
                            v_183 = fmod(v_182, 2.0f);
                            v_184 = v_183 == 1.0f;
                            sc_12 = v_184;
                        } else {
                            sc_12 = sc_11;
                        }
                        v_185 = BitsToFloat_ret < 0.0f;
                        if (v_185) {
                            v_186 = !sc_11;
                            if (v_186) {
                                PowF_ret = as_type<float>(2143289344u);
                                break;
                            }
                            v_187 = -BitsToFloat_ret;
                            v_188 = pow(v_187, BitsToFloat_ret_1);
                            if (sc_12) {
                                v_189 = -v_188;
                                cond_1 = v_189;
                            } else {
                                cond_1 = v_188;
                            }
                            PowF_ret = cond_1;
                            break;
                        }
                        v_190 = BitsToFloat_ret == 0.0f;
                        if (v_190) {
                            v_191 = BitsToFloat_ret_1 > 0.0f;
                            if (v_191) {
                                if (sc_12) {
                                    cond_2 = BitsToFloat_ret;
                                } else {
                                    cond_2 = 0.0f;
                                }
                                PowF_ret = cond_2;
                                break;
                            }
                            if (sc_12) {
                                v_192 = v_168 != 0u;
                                if (v_192) {
                                    cond_3 = as_type<float>(4286578688u);
                                } else {
                                    cond_3 = as_type<float>(2139095040u);
                                }
                                cond_4 = cond_3;
                            } else {
                                cond_4 = as_type<float>(2139095040u);
                            }
                            PowF_ret = cond_4;
                            break;
                        }
                        v_193 = pow(BitsToFloat_ret, BitsToFloat_ret_1);
                        PowF_ret = v_193;
                        break;
                    }
                    BinF_ret_2 = PowF_ret;
                    BinF_returned = true;
                    break;
                }
                case 5u:
                {
                    v_194 = as_type<uint>(BitsToFloat_ret);
                    v_195 = v_194 & 2139095040u;
                    v_196 = v_195 == 2139095040u;
                    if (v_196) {
                        v_197 = v_194 & 8388607u;
                        v_198 = v_197 != 0u;
                        sc_13 = v_198;
                    } else {
                        sc_13 = v_196;
                    }
                    if (sc_13) {
                        BinF_ret_2 = BitsToFloat_ret;
                        BinF_returned = true;
                        break;
                    }
                    v_199 = as_type<uint>(BitsToFloat_ret_1);
                    v_200 = v_199 & 2139095040u;
                    v_201 = v_200 == 2139095040u;
                    if (v_201) {
                        v_202 = v_199 & 8388607u;
                        v_203 = v_202 != 0u;
                        sc_14 = v_203;
                    } else {
                        sc_14 = v_201;
                    }
                    if (sc_14) {
                        BinF_ret_2 = BitsToFloat_ret_1;
                        BinF_returned = true;
                        break;
                    }
                    v_204 = min(BitsToFloat_ret, BitsToFloat_ret_1);
                    BinF_ret_2 = v_204;
                    BinF_returned = true;
                    break;
                }
                }
                if (BinF_returned) {
                    BinF_ret_3 = BinF_ret_2;
                    break;
                }
                v_205 = as_type<uint>(BitsToFloat_ret);
                v_206 = v_205 & 2139095040u;
                v_207 = v_206 == 2139095040u;
                if (v_207) {
                    v_208 = v_205 & 8388607u;
                    v_209 = v_208 != 0u;
                    sc_15 = v_209;
                } else {
                    sc_15 = v_207;
                }
                if (sc_15) {
                    BinF_ret_3 = BitsToFloat_ret;
                    break;
                }
                v_210 = as_type<uint>(BitsToFloat_ret_1);
                v_211 = v_210 & 2139095040u;
                v_212 = v_211 == 2139095040u;
                if (v_212) {
                    v_213 = v_210 & 8388607u;
                    v_214 = v_213 != 0u;
                    sc_16 = v_214;
                } else {
                    sc_16 = v_212;
                }
                if (sc_16) {
                    BinF_ret_3 = BitsToFloat_ret_1;
                    break;
                }
                v_215 = max(BitsToFloat_ret, BitsToFloat_ret_1);
                BinF_ret_3 = v_215;
                break;
            }
            v_216 = bp.act;
            v_217 = v_216 != 255u;
            if (v_217) {
                while (true) {
                    if (v_3) {
                        while (true) {
                            v_218 = as_type<uint>(BinF_ret_3);
                            v_219 = v_218 >> 16u;
                            v_220 = v_219 & 32768u;
                            v_221 = v_218 & 2147483647u;
                            v_222 = v_221 > 2139095040u;
                            if (v_222) {
                                v_223 = v_220 | 32256u;
                                FloatToHalf_ret = v_223;
                                break;
                            }
                            v_224 = v_221 >= 1199566848u;
                            if (v_224) {
                                v_225 = v_220 | 31744u;
                                FloatToHalf_ret = v_225;
                                break;
                            }
                            v_226 = v_221 < 855638017u;
                            if (v_226) {
                                FloatToHalf_ret = v_220;
                                break;
                            }
                            v_227 = v_221 >> 23u;
                            v_228 = v_227 < 113u;
                            if (v_228) {
                                v_229 = v_221 & 8388607u;
                                v_230 = v_229 | 8388608u;
                                v_231 = 126u - v_227;
                                v_232 = v_231 & 31u;
                                v_233 = v_230 >> ((v_232 & 31u));
                                v_234 = 1u << ((v_232 & 31u));
                                v_235 = v_234 - 1u;
                                v_236 = v_230 & v_235;
                                v_237 = v_231 - 1u;
                                v_238 = v_237 & 31u;
                                v_239 = 1u << ((v_238 & 31u));
                                v_240 = v_236 > v_239;
                                if (v_240) {
                                    sc_17 = v_240;
                                } else {
                                    v_241 = v_236 == v_239;
                                    if (v_241) {
                                        v_242 = v_233 & 1u;
                                        v_243 = v_242 != 0u;
                                        sc_18 = v_243;
                                    } else {
                                        sc_18 = v_241;
                                    }
                                    sc_17 = sc_18;
                                }
                                if (sc_17) {
                                    v_244 = v_233 + 1u;
                                    q = v_244;
                                } else {
                                    q = v_233;
                                }
                                v_245 = v_220 | q;
                                FloatToHalf_ret = v_245;
                                break;
                            }
                            v_246 = v_221 & 8388607u;
                            v_247 = v_227 - 112u;
                            v_248 = v_247 << 10u;
                            v_249 = v_246 >> 13u;
                            v_250 = v_248 | v_249;
                            v_251 = v_246 & 8191u;
                            v_252 = v_251 > 4096u;
                            if (v_252) {
                                sc_19 = v_252;
                            } else {
                                v_253 = v_251 == 4096u;
                                if (v_253) {
                                    v_254 = v_250 & 1u;
                                    v_255 = v_254 != 0u;
                                    sc_20 = v_255;
                                } else {
                                    sc_20 = v_253;
                                }
                                sc_19 = sc_20;
                            }
                            if (sc_19) {
                                v_256 = v_250 + 1u;
                                q_1 = v_256;
                            } else {
                                q_1 = v_250;
                            }
                            v_257 = v_220 | q_1;
                            FloatToHalf_ret = v_257;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_258 = v_2 == 2u;
                    if (v_258) {
                        while (true) {
                            v_259 = as_type<uint>(BinF_ret_3);
                            v_260 = v_259 & 2139095040u;
                            v_261 = v_260 == 2139095040u;
                            if (v_261) {
                                v_262 = v_259 & 8388607u;
                                v_263 = v_262 != 0u;
                                sc_21 = v_263;
                            } else {
                                sc_21 = v_261;
                            }
                            if (sc_21) {
                                v_264 = v_259 >> 16u;
                                v_265 = v_264 | 64u;
                                v_266 = v_265 & 65535u;
                                FloatToBF16_ret = v_266;
                                break;
                            }
                            v_267 = v_259 + 32767u;
                            v_268 = v_259 >> 16u;
                            v_269 = v_268 & 1u;
                            v_270 = v_267 + v_269;
                            v_271 = v_270 >> 16u;
                            FloatToBF16_ret = v_271;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_272 = as_type<uint>(BinF_ret_3);
                    FloatToBits_ret = v_272;
                    break;
                }
                while (true) {
                    if (v_3) {
                        while (true) {
                            v_273 = FloatToBits_ret & 32768u;
                            v_274 = v_273 << 16u;
                            v_275 = FloatToBits_ret >> 10u;
                            v_276 = v_275 & 31u;
                            v_277 = FloatToBits_ret & 1023u;
                            v_278 = v_276 == 31u;
                            if (v_278) {
                                v_279 = v_274 | 2139095040u;
                                v_280 = v_277 << 13u;
                                v_281 = v_279 | v_280;
                                v_282 = as_type<float>(v_281);
                                HalfToFloat_ret_2 = v_282;
                                break;
                            }
                            v_283 = v_276 == 0u;
                            if (v_283) {
                                v_284 = v_277 == 0u;
                                if (v_284) {
                                    v_285 = as_type<float>(v_274);
                                    HalfToFloat_ret_2 = v_285;
                                    break;
                                }
                                v_286 = float(v_277);
                                v_287 = v_286 * (5.9604645e-08f);
                                v_288 = as_type<uint>(v_287);
                                v_289 = v_288 | v_274;
                                v_290 = as_type<float>(v_289);
                                HalfToFloat_ret_2 = v_290;
                                break;
                            }
                            v_291 = v_276 + 112u;
                            v_292 = v_291 << 23u;
                            v_293 = v_274 | v_292;
                            v_294 = v_277 << 13u;
                            v_295 = v_293 | v_294;
                            v_296 = as_type<float>(v_295);
                            HalfToFloat_ret_2 = v_296;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_297 = v_2 == 2u;
                    if (v_297) {
                        v_298 = FloatToBits_ret << 16u;
                        v_299 = as_type<float>(v_298);
                        BitsToFloat_ret_2 = v_299;
                        break;
                    }
                    v_300 = as_type<float>(FloatToBits_ret);
                    BitsToFloat_ret_2 = v_300;
                    break;
                }
                v_301 = bp.p0;
                v_302 = bp.p1;
                while (true) {
                    switch (v_216) {
                    default:
                    {
                        ApplyUnary_ret_2 = ApplyUnary_ret;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_303 = as_type<uint>(BitsToFloat_ret_2);
                        v_304 = v_303 ^ 2147483648u;
                        v_305 = as_type<float>(v_304);
                        ApplyUnary_ret_2 = v_305;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_306 = as_type<uint>(BitsToFloat_ret_2);
                        v_307 = v_306 & 2147483647u;
                        v_308 = as_type<float>(v_307);
                        ApplyUnary_ret_2 = v_308;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_309 = sqrt(BitsToFloat_ret_2);
                        ApplyUnary_ret_2 = v_309;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_310 = 1.0f / BitsToFloat_ret_2;
                        ApplyUnary_ret_2 = v_310;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_311 = exp(BitsToFloat_ret_2);
                        ApplyUnary_ret_2 = v_311;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_312 = log(BitsToFloat_ret_2);
                        ApplyUnary_ret_2 = v_312;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_313 = abs(BitsToFloat_ret_2);
                        v_314 = min(v_313, 20.0f);
                        v_315 = ((-2.0f)) * v_314;
                        v_316 = exp(v_315);
                        v_317 = 1.0f - v_316;
                        v_318 = 1.0f + v_316;
                        v_319 = v_317 / v_318;
                        v_320 = BitsToFloat_ret_2 < 0.0f;
                        if (v_320) {
                            v_321 = -v_319;
                            cond_5 = v_321;
                        } else {
                            v_322 = as_type<uint>(BitsToFloat_ret_2);
                            v_323 = v_322 & 2139095040u;
                            v_324 = v_323 == 2139095040u;
                            if (v_324) {
                                v_325 = v_322 & 8388607u;
                                v_326 = v_325 != 0u;
                                sc_22 = v_326;
                            } else {
                                sc_22 = v_324;
                            }
                            if (sc_22) {
                                cond_6 = BitsToFloat_ret_2;
                            } else {
                                cond_6 = v_319;
                            }
                            cond_5 = cond_6;
                        }
                        ApplyUnary_ret_2 = cond_5;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_327 = abs(BitsToFloat_ret_2);
                            v_328 = v_327 >= 3.9f;
                            if (v_328) {
                                v_329 = BitsToFloat_ret_2 < 0.0f;
                                if (v_329) {
                                    cond_7 = (-1.0f);
                                } else {
                                    cond_7 = 1.0f;
                                }
                                ErfF_ret = cond_7;
                                break;
                            }
                            v_330 = v_327 * v_327;
                            t_3 = v_327;
                            s = v_327;
                            n = 0u;
                            while (true) {
                                v_331 = n < 80u;
                                if (!(v_331)) {
                                    s_1 = s;
                                    break;
                                }
                                v_332 = 2.0f * v_330;
                                v_333 = t_3 * v_332;
                                v_334 = 2u * n;
                                v_335 = v_334 + 3u;
                                v_336 = float(v_335);
                                v_337 = v_333 / v_336;
                                v_338 = s + v_337;
                                v_339 = v_338 * (1e-08f);
                                v_340 = v_337 < v_339;
                                if (v_340) {
                                    s_1 = v_338;
                                    break;
                                }
                                v_341 = n + 1u;
                                t_3 = v_337;
                                s = v_338;
                                n = v_341;
                            }
                            v_342 = -v_330;
                            v_343 = exp(v_342);
                            v_344 = 1.1283792f * v_343;
                            v_345 = v_344 * s_1;
                            v_346 = BitsToFloat_ret_2 < 0.0f;
                            if (v_346) {
                                v_347 = -v_345;
                                cond_8 = v_347;
                            } else {
                                cond_8 = v_345;
                            }
                            ErfF_ret = cond_8;
                            break;
                        }
                        ApplyUnary_ret_2 = ErfF_ret;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 9u:
                    {
                        v_348 = -BitsToFloat_ret_2;
                        v_349 = exp(v_348);
                        v_350 = 1.0f + v_349;
                        v_351 = 1.0f / v_350;
                        ApplyUnary_ret_2 = v_351;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_352 = as_type<uint>(BitsToFloat_ret_2);
                        v_353 = v_352 & 2139095040u;
                        v_354 = v_353 == 2139095040u;
                        if (v_354) {
                            v_355 = v_352 & 8388607u;
                            v_356 = v_355 != 0u;
                            sc_23 = v_356;
                        } else {
                            sc_23 = v_354;
                        }
                        if (sc_23) {
                            cond_9 = BitsToFloat_ret_2;
                        } else {
                            v_357 = max(BitsToFloat_ret_2, 0.0f);
                            cond_9 = v_357;
                        }
                        ApplyUnary_ret_2 = cond_9;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_358 = BitsToFloat_ret_2 * 0.70710677f;
                        while (true) {
                            v_359 = abs(v_358);
                            v_360 = v_359 >= 3.9f;
                            if (v_360) {
                                v_361 = v_358 < 0.0f;
                                if (v_361) {
                                    cond_10 = (-1.0f);
                                } else {
                                    cond_10 = 1.0f;
                                }
                                ErfF_ret_1 = cond_10;
                                break;
                            }
                            v_362 = v_359 * v_359;
                            t_4 = v_359;
                            s_2 = v_359;
                            n_1 = 0u;
                            while (true) {
                                v_363 = n_1 < 80u;
                                if (!(v_363)) {
                                    s_3 = s_2;
                                    break;
                                }
                                v_364 = 2.0f * v_362;
                                v_365 = t_4 * v_364;
                                v_366 = 2u * n_1;
                                v_367 = v_366 + 3u;
                                v_368 = float(v_367);
                                v_369 = v_365 / v_368;
                                v_370 = s_2 + v_369;
                                v_371 = v_370 * (1e-08f);
                                v_372 = v_369 < v_371;
                                if (v_372) {
                                    s_3 = v_370;
                                    break;
                                }
                                v_373 = n_1 + 1u;
                                t_4 = v_369;
                                s_2 = v_370;
                                n_1 = v_373;
                            }
                            v_374 = -v_362;
                            v_375 = exp(v_374);
                            v_376 = 1.1283792f * v_375;
                            v_377 = v_376 * s_3;
                            v_378 = v_358 < 0.0f;
                            if (v_378) {
                                v_379 = -v_377;
                                cond_11 = v_379;
                            } else {
                                cond_11 = v_377;
                            }
                            ErfF_ret_1 = cond_11;
                            break;
                        }
                        v_380 = 1.0f + ErfF_ret_1;
                        v_381 = BitsToFloat_ret_2 * 0.5f;
                        v_382 = v_381 * v_380;
                        ApplyUnary_ret_2 = v_382;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_383 = BitsToFloat_ret_2 * BitsToFloat_ret_2;
                        v_384 = v_383 * BitsToFloat_ret_2;
                        v_385 = 0.044715f * v_384;
                        v_386 = BitsToFloat_ret_2 + v_385;
                        v_387 = 0.7978846f * v_386;
                        v_388 = abs(v_387);
                        v_389 = min(v_388, 20.0f);
                        v_390 = ((-2.0f)) * v_389;
                        v_391 = exp(v_390);
                        v_392 = 1.0f - v_391;
                        v_393 = 1.0f + v_391;
                        v_394 = v_392 / v_393;
                        v_395 = v_387 < 0.0f;
                        if (v_395) {
                            v_396 = -v_394;
                            cond_12 = v_396;
                        } else {
                            v_397 = as_type<uint>(v_387);
                            v_398 = v_397 & 2139095040u;
                            v_399 = v_398 == 2139095040u;
                            if (v_399) {
                                v_400 = v_397 & 8388607u;
                                v_401 = v_400 != 0u;
                                sc_24 = v_401;
                            } else {
                                sc_24 = v_399;
                            }
                            if (sc_24) {
                                cond_13 = v_387;
                            } else {
                                cond_13 = v_394;
                            }
                            cond_12 = cond_13;
                        }
                        v_402 = 1.0f + cond_12;
                        v_403 = 0.5f * BitsToFloat_ret_2;
                        v_404 = v_403 * v_402;
                        ApplyUnary_ret_2 = v_404;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_405 = -BitsToFloat_ret_2;
                        v_406 = exp(v_405);
                        v_407 = 1.0f + v_406;
                        v_408 = BitsToFloat_ret_2 / v_407;
                        ApplyUnary_ret_2 = v_408;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_409 = v_301 * BitsToFloat_ret_2;
                        v_410 = v_409 + v_302;
                        v_411 = min(1.0f, v_410);
                        v_412 = max(0.0f, v_411);
                        ApplyUnary_ret_2 = v_412;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_413 = precise::divide(BitsToFloat_ret_2, 6.0f);
                        v_414 = v_413 + 0.5f;
                        v_415 = min(1.0f, v_414);
                        v_416 = max(0.0f, v_415);
                        v_417 = BitsToFloat_ret_2 * v_416;
                        ApplyUnary_ret_2 = v_417;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_418 = max(BitsToFloat_ret_2, v_301);
                        v_419 = min(v_418, v_302);
                        ApplyUnary_ret_2 = v_419;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_420 = BitsToFloat_ret_2 >= 0.0f;
                        if (v_420) {
                            cond_14 = BitsToFloat_ret_2;
                        } else {
                            v_421 = v_301 * BitsToFloat_ret_2;
                            cond_14 = v_421;
                        }
                        ApplyUnary_ret_2 = cond_14;
                        ApplyUnary_returned = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned) {
                        ApplyUnary_ret_3 = ApplyUnary_ret_2;
                        break;
                    }
                    ApplyUnary_ret_3 = BitsToFloat_ret_2;
                    break;
                }
                ApplyUnary_ret_4 = ApplyUnary_ret_3;
                v_422 = ApplyUnary_ret_3;
            } else {
                ApplyUnary_ret_4 = ApplyUnary_ret;
                v_422 = BinF_ret_3;
            }
            while (true) {
                if (v_3) {
                    while (true) {
                        v_423 = as_type<uint>(v_422);
                        v_424 = v_423 >> 16u;
                        v_425 = v_424 & 32768u;
                        v_426 = v_423 & 2147483647u;
                        v_427 = v_426 > 2139095040u;
                        if (v_427) {
                            v_428 = v_425 | 32256u;
                            FloatToHalf_ret_1 = v_428;
                            break;
                        }
                        v_429 = v_426 >= 1199566848u;
                        if (v_429) {
                            v_430 = v_425 | 31744u;
                            FloatToHalf_ret_1 = v_430;
                            break;
                        }
                        v_431 = v_426 < 855638017u;
                        if (v_431) {
                            FloatToHalf_ret_1 = v_425;
                            break;
                        }
                        v_432 = v_426 >> 23u;
                        v_433 = v_432 < 113u;
                        if (v_433) {
                            v_434 = v_426 & 8388607u;
                            v_435 = v_434 | 8388608u;
                            v_436 = 126u - v_432;
                            v_437 = v_436 & 31u;
                            v_438 = v_435 >> ((v_437 & 31u));
                            v_439 = 1u << ((v_437 & 31u));
                            v_440 = v_439 - 1u;
                            v_441 = v_435 & v_440;
                            v_442 = v_436 - 1u;
                            v_443 = v_442 & 31u;
                            v_444 = 1u << ((v_443 & 31u));
                            v_445 = v_441 > v_444;
                            if (v_445) {
                                sc_25 = v_445;
                            } else {
                                v_446 = v_441 == v_444;
                                if (v_446) {
                                    v_447 = v_438 & 1u;
                                    v_448 = v_447 != 0u;
                                    sc_26 = v_448;
                                } else {
                                    sc_26 = v_446;
                                }
                                sc_25 = sc_26;
                            }
                            if (sc_25) {
                                v_449 = v_438 + 1u;
                                q_2 = v_449;
                            } else {
                                q_2 = v_438;
                            }
                            v_450 = v_425 | q_2;
                            FloatToHalf_ret_1 = v_450;
                            break;
                        }
                        v_451 = v_426 & 8388607u;
                        v_452 = v_432 - 112u;
                        v_453 = v_452 << 10u;
                        v_454 = v_451 >> 13u;
                        v_455 = v_453 | v_454;
                        v_456 = v_451 & 8191u;
                        v_457 = v_456 > 4096u;
                        if (v_457) {
                            sc_27 = v_457;
                        } else {
                            v_458 = v_456 == 4096u;
                            if (v_458) {
                                v_459 = v_455 & 1u;
                                v_460 = v_459 != 0u;
                                sc_28 = v_460;
                            } else {
                                sc_28 = v_458;
                            }
                            sc_27 = sc_28;
                        }
                        if (sc_27) {
                            v_461 = v_455 + 1u;
                            q_3 = v_461;
                        } else {
                            q_3 = v_455;
                        }
                        v_462 = v_425 | q_3;
                        FloatToHalf_ret_1 = v_462;
                        break;
                    }
                    FloatToBits_ret_1 = FloatToHalf_ret_1;
                    break;
                }
                v_463 = v_2 == 2u;
                if (v_463) {
                    while (true) {
                        v_464 = as_type<uint>(v_422);
                        v_465 = v_464 & 2139095040u;
                        v_466 = v_465 == 2139095040u;
                        if (v_466) {
                            v_467 = v_464 & 8388607u;
                            v_468 = v_467 != 0u;
                            sc_29 = v_468;
                        } else {
                            sc_29 = v_466;
                        }
                        if (sc_29) {
                            v_469 = v_464 >> 16u;
                            v_470 = v_469 | 64u;
                            v_471 = v_470 & 65535u;
                            FloatToBF16_ret_1 = v_471;
                            break;
                        }
                        v_472 = v_464 + 32767u;
                        v_473 = v_464 >> 16u;
                        v_474 = v_473 & 1u;
                        v_475 = v_472 + v_474;
                        v_476 = v_475 >> 16u;
                        FloatToBF16_ret_1 = v_476;
                        break;
                    }
                    FloatToBits_ret_1 = FloatToBF16_ret_1;
                    break;
                }
                v_477 = as_type<uint>(v_422);
                FloatToBits_ret_1 = v_477;
                break;
            }
            if (v_24) {
                v_478 = TSize_ret * 8u;
                v_479 = l * v_478;
                v_480 = TSize_ret == 2u;
                if (v_480) {
                    cond_15 = 65535u;
                } else {
                    cond_15 = 255u;
                }
                v_481 = v_479 & 31u;
                v_482 = cond_15 << ((v_481 & 31u));
                v_483 = ~v_482;
                v_484 = word & v_483;
                v_485 = FloatToBits_ret_1 << ((v_481 & 31u));
                v_486 = v_485 & v_482;
                v_487 = v_484 | v_486;
                cond_16 = v_487;
            } else {
                cond_16 = FloatToBits_ret_1;
            }
            ApplyUnary_ret_1 = ApplyUnary_ret_4;
            BinF_ret_1 = BinF_ret_3;
            word_1 = cond_16;
            v_36 = l + 1u;
            ApplyUnary_ret = ApplyUnary_ret_1;
            BinF_ret = BinF_ret_1;
            word = word_1;
            l = v_36;
        }
        v_488 = v_19 * 4u;
        v_489 = v_488 >> 2u;
        BO.data[v_489] = word;
        break;
    }
    return;
}

