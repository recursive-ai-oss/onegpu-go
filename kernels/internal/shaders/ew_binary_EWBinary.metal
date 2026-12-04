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
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 EWBinary_gid = uint3(EWBinary_gid_in);
    thread uint3 EWBinary_tid = uint3(EWBinary_tid_in);
    array<float, 80> v;
    uint3 v_1;
    uint3 v_2;
    uint v_3;
    bool v_4;
    bool sc;
    bool v_5;
    uint TSize_ret;
    bool v_6;
    bool sc_1;
    bool v_7;
    bool v_8;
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
    bool v_24;
    bool v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint cond;
    float ApplyUnary_ret;
    float BinF_ret;
    uint word;
    uint l;
    bool v_29;
    uint v_30;
    int v_31;
    int v_32;
    int v_33;
    bool v_34;
    bool sc_2;
    int v_35;
    bool v_36;
    float ApplyUnary_ret_1;
    float BinF_ret_1;
    uint word_1;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint r;
    uint ia;
    uint ib;
    int d;
    bool v_41;
    int t;
    uint v_42;
    uint v_43;
    uint v_44;
    int t_1;
    uint v_45;
    uint v_46;
    uint v_47;
    int t_2;
    uint v_48;
    uint v_49;
    uint v_50;
    int v_51;
    uint v_52;
    bool sc_3;
    bool v_53;
    uint TSize_ret_1;
    bool v_54;
    bool sc_4;
    bool v_55;
    bool v_56;
    bool v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint LoadBits_ret;
    bool v_61;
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
    uint v_84;
    bool v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    float v_89;
    float HalfToFloat_ret;
    bool v_90;
    bool v_91;
    float v_92;
    float v_93;
    float v_94;
    uint v_95;
    uint v_96;
    float v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    float v_103;
    float BitsToFloat_ret;
    bool v_104;
    uint v_105;
    float v_106;
    float v_107;
    bool sc_5;
    bool v_108;
    uint TSize_ret_2;
    bool v_109;
    bool sc_6;
    bool v_110;
    bool v_111;
    bool v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint LoadBits_ret_1;
    bool v_116;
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
    uint v_139;
    bool v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    float v_144;
    float HalfToFloat_ret_1;
    bool v_145;
    bool v_146;
    float v_147;
    float v_148;
    float v_149;
    uint v_150;
    uint v_151;
    float v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    float v_158;
    float BitsToFloat_ret_1;
    bool v_159;
    uint v_160;
    float v_161;
    float v_162;
    float BinF_ret_2;
    bool BinF_returned;
    float v_163;
    float v_164;
    float v_165;
    float v_166;
    bool v_167;
    bool sc_7;
    bool v_168;
    float PowF_ret;
    uint v_169;
    uint v_170;
    bool v_171;
    uint v_172;
    bool v_173;
    bool sc_8;
    bool sc_9;
    uint v_174;
    uint v_175;
    bool v_176;
    uint v_177;
    bool v_178;
    bool sc_10;
    float v_179;
    bool v_180;
    float v_181;
    bool v_182;
    bool sc_11;
    float v_183;
    float v_184;
    bool v_185;
    bool sc_12;
    bool v_186;
    bool v_187;
    float v_188;
    float v_189;
    float v_190;
    float cond_1;
    bool v_191;
    bool v_192;
    float cond_2;
    bool v_193;
    float cond_3;
    float cond_4;
    float v_194;
    uint v_195;
    uint v_196;
    bool v_197;
    uint v_198;
    bool v_199;
    bool sc_13;
    uint v_200;
    uint v_201;
    bool v_202;
    uint v_203;
    bool v_204;
    bool sc_14;
    float v_205;
    float BinF_ret_3;
    uint v_206;
    uint v_207;
    bool v_208;
    uint v_209;
    bool v_210;
    bool sc_15;
    uint v_211;
    uint v_212;
    bool v_213;
    uint v_214;
    bool v_215;
    bool sc_16;
    float v_216;
    uint v_217;
    bool v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    bool v_223;
    uint v_224;
    uint FloatToHalf_ret;
    bool v_225;
    uint v_226;
    bool v_227;
    uint v_228;
    bool v_229;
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
    uint v_240;
    bool v_241;
    bool sc_17;
    bool v_242;
    uint v_243;
    bool v_244;
    bool sc_18;
    uint v_245;
    uint q;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    bool v_253;
    bool sc_19;
    bool v_254;
    uint v_255;
    bool v_256;
    bool sc_20;
    uint v_257;
    uint q_1;
    uint v_258;
    uint FloatToBits_ret;
    bool v_259;
    uint v_260;
    uint v_261;
    bool v_262;
    uint v_263;
    bool v_264;
    bool sc_21;
    uint v_265;
    uint v_266;
    uint v_267;
    uint FloatToBF16_ret;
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
    uint v_278;
    bool v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    float v_283;
    float HalfToFloat_ret_2;
    bool v_284;
    bool v_285;
    float v_286;
    float v_287;
    float v_288;
    uint v_289;
    uint v_290;
    float v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    float v_297;
    float BitsToFloat_ret_2;
    bool v_298;
    uint v_299;
    float v_300;
    float v_301;
    float v_302;
    float v_303;
    float ApplyUnary_ret_2;
    bool ApplyUnary_returned;
    uint v_304;
    uint v_305;
    float v_306;
    uint v_307;
    uint v_308;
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
    float v_320;
    bool v_321;
    float v_322;
    float cond_5;
    uint v_323;
    uint v_324;
    bool v_325;
    uint v_326;
    bool v_327;
    bool sc_22;
    float cond_6;
    float v_328;
    bool v_329;
    bool v_330;
    float cond_7;
    float ErfF_ret;
    float v_331;
    float v_332;
    float t_3;
    float s;
    uint n;
    bool v_333;
    float s_1;
    float v_334;
    uint t_4;
    float v_335;
    float v_336;
    float v_337;
    float v_338;
    bool v_339;
    uint v_340;
    float v_341;
    float v_342;
    float v_343;
    float v_344;
    bool v_345;
    float v_346;
    float cond_8;
    float v_347;
    float v_348;
    float v_349;
    float v_350;
    uint v_351;
    uint v_352;
    bool v_353;
    uint v_354;
    bool v_355;
    bool sc_23;
    float cond_9;
    float v_356;
    float v_357;
    float v_358;
    bool v_359;
    bool v_360;
    float cond_10;
    float ErfF_ret_1;
    float v_361;
    float v_362;
    float t_5;
    float s_2;
    uint n_1;
    bool v_363;
    float s_3;
    float v_364;
    uint t_6;
    float v_365;
    float v_366;
    float v_367;
    float v_368;
    bool v_369;
    uint v_370;
    float v_371;
    float v_372;
    float v_373;
    float v_374;
    bool v_375;
    float v_376;
    float cond_11;
    float v_377;
    float v_378;
    float v_379;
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
    bool v_392;
    float v_393;
    float cond_12;
    uint v_394;
    uint v_395;
    bool v_396;
    uint v_397;
    bool v_398;
    bool sc_24;
    float cond_13;
    float v_399;
    float v_400;
    float v_401;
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
    bool v_417;
    float cond_14;
    float v_418;
    float ApplyUnary_ret_3;
    float ApplyUnary_ret_4;
    float v_419;
    uint v_420;
    uint v_421;
    uint v_422;
    uint v_423;
    bool v_424;
    uint v_425;
    uint FloatToHalf_ret_1;
    bool v_426;
    uint v_427;
    bool v_428;
    uint v_429;
    bool v_430;
    uint v_431;
    uint v_432;
    uint v_433;
    uint v_434;
    uint v_435;
    uint v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    bool v_442;
    bool sc_25;
    bool v_443;
    uint v_444;
    bool v_445;
    bool sc_26;
    uint v_446;
    uint q_2;
    uint v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    bool v_454;
    bool sc_27;
    bool v_455;
    uint v_456;
    bool v_457;
    bool sc_28;
    uint v_458;
    uint q_3;
    uint v_459;
    uint FloatToBits_ret_1;
    bool v_460;
    uint v_461;
    uint v_462;
    bool v_463;
    uint v_464;
    bool v_465;
    bool sc_29;
    uint v_466;
    uint v_467;
    uint v_468;
    uint FloatToBF16_ret_1;
    uint v_469;
    uint v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    uint v_474;
    uint v_475;
    uint v_476;
    bool v_477;
    uint cond_15;
    uint v_478;
    uint v_479;
    uint v_480;
    uint v_481;
    uint v_482;
    uint v_483;
    uint v_484;
    uint cond_16;
    uint v_485;
    uint v_486;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = EWBinary_gid;
    v_2 = EWBinary_tid;
    while (true) {
        v_3 = bp.ty;
        while (true) {
            v_4 = v_3 == 1u;
            if (v_4) {
                sc = v_4;
            } else {
                v_5 = v_3 == 2u;
                sc = v_5;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_6 = v_3 == 6u;
            if (v_6) {
                sc_1 = v_6;
            } else {
                v_7 = v_3 == 7u;
                sc_1 = v_7;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_8 = v_3 == 5u;
            if (v_8) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_9 = 4u / TSize_ret;
        v_10 = bp.gridX;
        v_11 = v_1.y;
        v_12 = v_11 * v_10;
        v_13 = v_1.x;
        v_14 = v_12 + v_13;
        v_15 = v_14 * 256u;
        v_16 = v_2.x;
        v_17 = v_15 + v_16;
        v_18 = bp.ooff;
        v_19 = v_18 / v_9;
        v_20 = v_17 + v_19;
        v_21 = v_20 * v_9;
        v_22 = bp.n;
        v_23 = v_18 + v_22;
        v_24 = v_21 >= v_23;
        if (v_24) {
            break;
        }
        v_25 = v_9 > 1u;
        if (v_25) {
            v_26 = v_20 * 4u;
            v_27 = v_26 >> 2u;
            v_28 = BO.data[v_27];
            cond = v_28;
        } else {
            cond = 0u;
        }
        ApplyUnary_ret = 0.0f;
        BinF_ret = 0.0f;
        word = cond;
        l = 0u;
        while (true) {
            v_29 = l < v_9;
            if (!(v_29)) {
                break;
            }
            v_30 = v_21 + l;
            v_31 = int(v_30);
            v_32 = int(v_18);
            v_33 = v_31 - v_32;
            v_34 = v_33 < 0;
            if (v_34) {
                sc_2 = v_34;
            } else {
                v_35 = int(v_22);
                v_36 = v_33 >= v_35;
                sc_2 = v_36;
            }
            if (sc_2) {
                ApplyUnary_ret_1 = ApplyUnary_ret;
                BinF_ret_1 = BinF_ret;
                word_1 = word;
                v_37 = l + 1u;
                ApplyUnary_ret = ApplyUnary_ret_1;
                BinF_ret = BinF_ret_1;
                word = word_1;
                l = v_37;
                continue;
            }
            v_38 = uint(v_33);
            v_39 = bp.aoff;
            v_40 = bp.boff;
            r = v_38;
            ia = v_39;
            ib = v_40;
            d = 5;
            while (true) {
                v_41 = d >= 0;
                if (!(v_41)) {
                    break;
                }
                t = d;
                v_42 = bp.dims[t];
                v_43 = r % v_42;
                v_44 = r / v_42;
                t_1 = d;
                v_45 = bp.sa[t_1];
                v_46 = v_43 * v_45;
                v_47 = ia + v_46;
                t_2 = d;
                v_48 = bp.sb[t_2];
                v_49 = v_43 * v_48;
                v_50 = ib + v_49;
                v_51 = d - 1;
                r = v_44;
                ia = v_47;
                ib = v_50;
                d = v_51;
            }
            v_52 = bp.op;
            while (true) {
                if (v_4) {
                    sc_3 = v_4;
                } else {
                    v_53 = v_3 == 2u;
                    sc_3 = v_53;
                }
                if (sc_3) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_54 = v_3 == 6u;
                if (v_54) {
                    sc_4 = v_54;
                } else {
                    v_55 = v_3 == 7u;
                    sc_4 = v_55;
                }
                if (sc_4) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_56 = v_3 == 5u;
                if (v_56) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_57 = TSize_ret_1 == 4u;
                if (v_57) {
                    v_58 = ia * 4u;
                    v_59 = v_58 >> 2u;
                    v_60 = BA.data[v_59];
                    LoadBits_ret = v_60;
                    break;
                }
                v_61 = TSize_ret_1 == 2u;
                if (v_61) {
                    v_62 = ia >> 1u;
                    v_63 = v_62 * 4u;
                    v_64 = v_63 >> 2u;
                    v_65 = BA.data[v_64];
                    v_66 = ia & 1u;
                    v_67 = v_66 * 16u;
                    v_68 = v_67 & 31u;
                    v_69 = v_65 >> ((v_68 & 31u));
                    v_70 = v_69 & 65535u;
                    LoadBits_ret = v_70;
                    break;
                }
                v_71 = ia >> 2u;
                v_72 = v_71 * 4u;
                v_73 = v_72 >> 2u;
                v_74 = BA.data[v_73];
                v_75 = ia & 3u;
                v_76 = v_75 * 8u;
                v_77 = v_76 & 31u;
                v_78 = v_74 >> ((v_77 & 31u));
                v_79 = v_78 & 255u;
                LoadBits_ret = v_79;
                break;
            }
            while (true) {
                if (v_4) {
                    while (true) {
                        v_80 = LoadBits_ret & 32768u;
                        v_81 = v_80 << 16u;
                        v_82 = LoadBits_ret >> 10u;
                        v_83 = v_82 & 31u;
                        v_84 = LoadBits_ret & 1023u;
                        v_85 = v_83 == 31u;
                        if (v_85) {
                            v_86 = v_81 | 2139095040u;
                            v_87 = v_84 << 13u;
                            v_88 = v_86 | v_87;
                            v_89 = as_type<float>(v_88);
                            HalfToFloat_ret = v_89;
                            break;
                        }
                        v_90 = v_83 == 0u;
                        if (v_90) {
                            v_91 = v_84 == 0u;
                            if (v_91) {
                                v_92 = as_type<float>(v_81);
                                HalfToFloat_ret = v_92;
                                break;
                            }
                            v_93 = float(v_84);
                            v_94 = v_93 * (5.9604645e-08f);
                            v_95 = as_type<uint>(v_94);
                            v_96 = v_95 | v_81;
                            v_97 = as_type<float>(v_96);
                            HalfToFloat_ret = v_97;
                            break;
                        }
                        v_98 = v_83 + 112u;
                        v_99 = v_98 << 23u;
                        v_100 = v_81 | v_99;
                        v_101 = v_84 << 13u;
                        v_102 = v_100 | v_101;
                        v_103 = as_type<float>(v_102);
                        HalfToFloat_ret = v_103;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_104 = v_3 == 2u;
                if (v_104) {
                    v_105 = LoadBits_ret << 16u;
                    v_106 = as_type<float>(v_105);
                    BitsToFloat_ret = v_106;
                    break;
                }
                v_107 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_107;
                break;
            }
            while (true) {
                if (v_4) {
                    sc_5 = v_4;
                } else {
                    v_108 = v_3 == 2u;
                    sc_5 = v_108;
                }
                if (sc_5) {
                    TSize_ret_2 = 2u;
                    break;
                }
                v_109 = v_3 == 6u;
                if (v_109) {
                    sc_6 = v_109;
                } else {
                    v_110 = v_3 == 7u;
                    sc_6 = v_110;
                }
                if (sc_6) {
                    TSize_ret_2 = 1u;
                    break;
                }
                v_111 = v_3 == 5u;
                if (v_111) {
                    TSize_ret_2 = 8u;
                    break;
                }
                TSize_ret_2 = 4u;
                break;
            }
            while (true) {
                v_112 = TSize_ret_2 == 4u;
                if (v_112) {
                    v_113 = ib * 4u;
                    v_114 = v_113 >> 2u;
                    v_115 = BB.data[v_114];
                    LoadBits_ret_1 = v_115;
                    break;
                }
                v_116 = TSize_ret_2 == 2u;
                if (v_116) {
                    v_117 = ib >> 1u;
                    v_118 = v_117 * 4u;
                    v_119 = v_118 >> 2u;
                    v_120 = BB.data[v_119];
                    v_121 = ib & 1u;
                    v_122 = v_121 * 16u;
                    v_123 = v_122 & 31u;
                    v_124 = v_120 >> ((v_123 & 31u));
                    v_125 = v_124 & 65535u;
                    LoadBits_ret_1 = v_125;
                    break;
                }
                v_126 = ib >> 2u;
                v_127 = v_126 * 4u;
                v_128 = v_127 >> 2u;
                v_129 = BB.data[v_128];
                v_130 = ib & 3u;
                v_131 = v_130 * 8u;
                v_132 = v_131 & 31u;
                v_133 = v_129 >> ((v_132 & 31u));
                v_134 = v_133 & 255u;
                LoadBits_ret_1 = v_134;
                break;
            }
            while (true) {
                if (v_4) {
                    while (true) {
                        v_135 = LoadBits_ret_1 & 32768u;
                        v_136 = v_135 << 16u;
                        v_137 = LoadBits_ret_1 >> 10u;
                        v_138 = v_137 & 31u;
                        v_139 = LoadBits_ret_1 & 1023u;
                        v_140 = v_138 == 31u;
                        if (v_140) {
                            v_141 = v_136 | 2139095040u;
                            v_142 = v_139 << 13u;
                            v_143 = v_141 | v_142;
                            v_144 = as_type<float>(v_143);
                            HalfToFloat_ret_1 = v_144;
                            break;
                        }
                        v_145 = v_138 == 0u;
                        if (v_145) {
                            v_146 = v_139 == 0u;
                            if (v_146) {
                                v_147 = as_type<float>(v_136);
                                HalfToFloat_ret_1 = v_147;
                                break;
                            }
                            v_148 = float(v_139);
                            v_149 = v_148 * (5.9604645e-08f);
                            v_150 = as_type<uint>(v_149);
                            v_151 = v_150 | v_136;
                            v_152 = as_type<float>(v_151);
                            HalfToFloat_ret_1 = v_152;
                            break;
                        }
                        v_153 = v_138 + 112u;
                        v_154 = v_153 << 23u;
                        v_155 = v_136 | v_154;
                        v_156 = v_139 << 13u;
                        v_157 = v_155 | v_156;
                        v_158 = as_type<float>(v_157);
                        HalfToFloat_ret_1 = v_158;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_159 = v_3 == 2u;
                if (v_159) {
                    v_160 = LoadBits_ret_1 << 16u;
                    v_161 = as_type<float>(v_160);
                    BitsToFloat_ret_1 = v_161;
                    break;
                }
                v_162 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_162;
                break;
            }
            while (true) {
                switch (v_52) {
                default:
                {
                    BinF_ret_2 = BinF_ret;
                    BinF_returned = false;
                    break;
                }
                case 0u:
                {
                    v_163 = BitsToFloat_ret + BitsToFloat_ret_1;
                    BinF_ret_2 = v_163;
                    BinF_returned = true;
                    break;
                }
                case 1u:
                {
                    v_164 = BitsToFloat_ret - BitsToFloat_ret_1;
                    BinF_ret_2 = v_164;
                    BinF_returned = true;
                    break;
                }
                case 2u:
                {
                    v_165 = BitsToFloat_ret * BitsToFloat_ret_1;
                    BinF_ret_2 = v_165;
                    BinF_returned = true;
                    break;
                }
                case 3u:
                {
                    v_166 = BitsToFloat_ret / BitsToFloat_ret_1;
                    BinF_ret_2 = v_166;
                    BinF_returned = true;
                    break;
                }
                case 4u:
                {
                    while (true) {
                        v_167 = BitsToFloat_ret_1 == 0.0f;
                        if (v_167) {
                            sc_7 = v_167;
                        } else {
                            v_168 = BitsToFloat_ret == 1.0f;
                            sc_7 = v_168;
                        }
                        if (sc_7) {
                            PowF_ret = 1.0f;
                            break;
                        }
                        v_169 = as_type<uint>(BitsToFloat_ret);
                        v_170 = v_169 & 2139095040u;
                        v_171 = v_170 == 2139095040u;
                        if (v_171) {
                            v_172 = v_169 & 8388607u;
                            v_173 = v_172 != 0u;
                            sc_8 = v_173;
                        } else {
                            sc_8 = v_171;
                        }
                        if (sc_8) {
                            sc_9 = sc_8;
                        } else {
                            v_174 = as_type<uint>(BitsToFloat_ret_1);
                            v_175 = v_174 & 2139095040u;
                            v_176 = v_175 == 2139095040u;
                            if (v_176) {
                                v_177 = v_174 & 8388607u;
                                v_178 = v_177 != 0u;
                                sc_10 = v_178;
                            } else {
                                sc_10 = v_176;
                            }
                            sc_9 = sc_10;
                        }
                        if (sc_9) {
                            PowF_ret = as_type<float>(2143289344u);
                            break;
                        }
                        v_179 = floor(BitsToFloat_ret_1);
                        v_180 = BitsToFloat_ret_1 == v_179;
                        if (v_180) {
                            v_181 = abs(BitsToFloat_ret_1);
                            v_182 = v_181 < (1.6777216e+07f);
                            sc_11 = v_182;
                        } else {
                            sc_11 = v_180;
                        }
                        if (sc_11) {
                            v_183 = abs(BitsToFloat_ret_1);
                            v_184 = fmod(v_183, 2.0f);
                            v_185 = v_184 == 1.0f;
                            sc_12 = v_185;
                        } else {
                            sc_12 = sc_11;
                        }
                        v_186 = BitsToFloat_ret < 0.0f;
                        if (v_186) {
                            v_187 = !sc_11;
                            if (v_187) {
                                PowF_ret = as_type<float>(2143289344u);
                                break;
                            }
                            v_188 = -BitsToFloat_ret;
                            v_189 = pow(v_188, BitsToFloat_ret_1);
                            if (sc_12) {
                                v_190 = -v_189;
                                cond_1 = v_190;
                            } else {
                                cond_1 = v_189;
                            }
                            PowF_ret = cond_1;
                            break;
                        }
                        v_191 = BitsToFloat_ret == 0.0f;
                        if (v_191) {
                            v_192 = BitsToFloat_ret_1 > 0.0f;
                            if (v_192) {
                                if (sc_12) {
                                    cond_2 = BitsToFloat_ret;
                                } else {
                                    cond_2 = 0.0f;
                                }
                                PowF_ret = cond_2;
                                break;
                            }
                            if (sc_12) {
                                v_193 = v_169 != 0u;
                                if (v_193) {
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
                        v_194 = pow(BitsToFloat_ret, BitsToFloat_ret_1);
                        PowF_ret = v_194;
                        break;
                    }
                    BinF_ret_2 = PowF_ret;
                    BinF_returned = true;
                    break;
                }
                case 5u:
                {
                    v_195 = as_type<uint>(BitsToFloat_ret);
                    v_196 = v_195 & 2139095040u;
                    v_197 = v_196 == 2139095040u;
                    if (v_197) {
                        v_198 = v_195 & 8388607u;
                        v_199 = v_198 != 0u;
                        sc_13 = v_199;
                    } else {
                        sc_13 = v_197;
                    }
                    if (sc_13) {
                        BinF_ret_2 = BitsToFloat_ret;
                        BinF_returned = true;
                        break;
                    }
                    v_200 = as_type<uint>(BitsToFloat_ret_1);
                    v_201 = v_200 & 2139095040u;
                    v_202 = v_201 == 2139095040u;
                    if (v_202) {
                        v_203 = v_200 & 8388607u;
                        v_204 = v_203 != 0u;
                        sc_14 = v_204;
                    } else {
                        sc_14 = v_202;
                    }
                    if (sc_14) {
                        BinF_ret_2 = BitsToFloat_ret_1;
                        BinF_returned = true;
                        break;
                    }
                    v_205 = min(BitsToFloat_ret, BitsToFloat_ret_1);
                    BinF_ret_2 = v_205;
                    BinF_returned = true;
                    break;
                }
                }
                if (BinF_returned) {
                    BinF_ret_3 = BinF_ret_2;
                    break;
                }
                v_206 = as_type<uint>(BitsToFloat_ret);
                v_207 = v_206 & 2139095040u;
                v_208 = v_207 == 2139095040u;
                if (v_208) {
                    v_209 = v_206 & 8388607u;
                    v_210 = v_209 != 0u;
                    sc_15 = v_210;
                } else {
                    sc_15 = v_208;
                }
                if (sc_15) {
                    BinF_ret_3 = BitsToFloat_ret;
                    break;
                }
                v_211 = as_type<uint>(BitsToFloat_ret_1);
                v_212 = v_211 & 2139095040u;
                v_213 = v_212 == 2139095040u;
                if (v_213) {
                    v_214 = v_211 & 8388607u;
                    v_215 = v_214 != 0u;
                    sc_16 = v_215;
                } else {
                    sc_16 = v_213;
                }
                if (sc_16) {
                    BinF_ret_3 = BitsToFloat_ret_1;
                    break;
                }
                v_216 = max(BitsToFloat_ret, BitsToFloat_ret_1);
                BinF_ret_3 = v_216;
                break;
            }
            v_217 = bp.act;
            v_218 = v_217 != 255u;
            if (v_218) {
                while (true) {
                    if (v_4) {
                        while (true) {
                            v_219 = as_type<uint>(BinF_ret_3);
                            v_220 = v_219 >> 16u;
                            v_221 = v_220 & 32768u;
                            v_222 = v_219 & 2147483647u;
                            v_223 = v_222 > 2139095040u;
                            if (v_223) {
                                v_224 = v_221 | 32256u;
                                FloatToHalf_ret = v_224;
                                break;
                            }
                            v_225 = v_222 >= 1199566848u;
                            if (v_225) {
                                v_226 = v_221 | 31744u;
                                FloatToHalf_ret = v_226;
                                break;
                            }
                            v_227 = v_222 < 855638017u;
                            if (v_227) {
                                FloatToHalf_ret = v_221;
                                break;
                            }
                            v_228 = v_222 >> 23u;
                            v_229 = v_228 < 113u;
                            if (v_229) {
                                v_230 = v_222 & 8388607u;
                                v_231 = v_230 | 8388608u;
                                v_232 = 126u - v_228;
                                v_233 = v_232 & 31u;
                                v_234 = v_231 >> ((v_233 & 31u));
                                v_235 = 1u << ((v_233 & 31u));
                                v_236 = v_235 - 1u;
                                v_237 = v_231 & v_236;
                                v_238 = v_232 - 1u;
                                v_239 = v_238 & 31u;
                                v_240 = 1u << ((v_239 & 31u));
                                v_241 = v_237 > v_240;
                                if (v_241) {
                                    sc_17 = v_241;
                                } else {
                                    v_242 = v_237 == v_240;
                                    if (v_242) {
                                        v_243 = v_234 & 1u;
                                        v_244 = v_243 != 0u;
                                        sc_18 = v_244;
                                    } else {
                                        sc_18 = v_242;
                                    }
                                    sc_17 = sc_18;
                                }
                                if (sc_17) {
                                    v_245 = v_234 + 1u;
                                    q = v_245;
                                } else {
                                    q = v_234;
                                }
                                v_246 = v_221 | q;
                                FloatToHalf_ret = v_246;
                                break;
                            }
                            v_247 = v_222 & 8388607u;
                            v_248 = v_228 - 112u;
                            v_249 = v_248 << 10u;
                            v_250 = v_247 >> 13u;
                            v_251 = v_249 | v_250;
                            v_252 = v_247 & 8191u;
                            v_253 = v_252 > 4096u;
                            if (v_253) {
                                sc_19 = v_253;
                            } else {
                                v_254 = v_252 == 4096u;
                                if (v_254) {
                                    v_255 = v_251 & 1u;
                                    v_256 = v_255 != 0u;
                                    sc_20 = v_256;
                                } else {
                                    sc_20 = v_254;
                                }
                                sc_19 = sc_20;
                            }
                            if (sc_19) {
                                v_257 = v_251 + 1u;
                                q_1 = v_257;
                            } else {
                                q_1 = v_251;
                            }
                            v_258 = v_221 | q_1;
                            FloatToHalf_ret = v_258;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_259 = v_3 == 2u;
                    if (v_259) {
                        while (true) {
                            v_260 = as_type<uint>(BinF_ret_3);
                            v_261 = v_260 & 2139095040u;
                            v_262 = v_261 == 2139095040u;
                            if (v_262) {
                                v_263 = v_260 & 8388607u;
                                v_264 = v_263 != 0u;
                                sc_21 = v_264;
                            } else {
                                sc_21 = v_262;
                            }
                            if (sc_21) {
                                v_265 = v_260 >> 16u;
                                v_266 = v_265 | 64u;
                                v_267 = v_266 & 65535u;
                                FloatToBF16_ret = v_267;
                                break;
                            }
                            v_268 = v_260 + 32767u;
                            v_269 = v_260 >> 16u;
                            v_270 = v_269 & 1u;
                            v_271 = v_268 + v_270;
                            v_272 = v_271 >> 16u;
                            FloatToBF16_ret = v_272;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_273 = as_type<uint>(BinF_ret_3);
                    FloatToBits_ret = v_273;
                    break;
                }
                while (true) {
                    if (v_4) {
                        while (true) {
                            v_274 = FloatToBits_ret & 32768u;
                            v_275 = v_274 << 16u;
                            v_276 = FloatToBits_ret >> 10u;
                            v_277 = v_276 & 31u;
                            v_278 = FloatToBits_ret & 1023u;
                            v_279 = v_277 == 31u;
                            if (v_279) {
                                v_280 = v_275 | 2139095040u;
                                v_281 = v_278 << 13u;
                                v_282 = v_280 | v_281;
                                v_283 = as_type<float>(v_282);
                                HalfToFloat_ret_2 = v_283;
                                break;
                            }
                            v_284 = v_277 == 0u;
                            if (v_284) {
                                v_285 = v_278 == 0u;
                                if (v_285) {
                                    v_286 = as_type<float>(v_275);
                                    HalfToFloat_ret_2 = v_286;
                                    break;
                                }
                                v_287 = float(v_278);
                                v_288 = v_287 * (5.9604645e-08f);
                                v_289 = as_type<uint>(v_288);
                                v_290 = v_289 | v_275;
                                v_291 = as_type<float>(v_290);
                                HalfToFloat_ret_2 = v_291;
                                break;
                            }
                            v_292 = v_277 + 112u;
                            v_293 = v_292 << 23u;
                            v_294 = v_275 | v_293;
                            v_295 = v_278 << 13u;
                            v_296 = v_294 | v_295;
                            v_297 = as_type<float>(v_296);
                            HalfToFloat_ret_2 = v_297;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_298 = v_3 == 2u;
                    if (v_298) {
                        v_299 = FloatToBits_ret << 16u;
                        v_300 = as_type<float>(v_299);
                        BitsToFloat_ret_2 = v_300;
                        break;
                    }
                    v_301 = as_type<float>(FloatToBits_ret);
                    BitsToFloat_ret_2 = v_301;
                    break;
                }
                v_302 = bp.p0;
                v_303 = bp.p1;
                while (true) {
                    switch (v_217) {
                    default:
                    {
                        ApplyUnary_ret_2 = ApplyUnary_ret;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_304 = as_type<uint>(BitsToFloat_ret_2);
                        v_305 = v_304 ^ 2147483648u;
                        v_306 = as_type<float>(v_305);
                        ApplyUnary_ret_2 = v_306;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_307 = as_type<uint>(BitsToFloat_ret_2);
                        v_308 = v_307 & 2147483647u;
                        v_309 = as_type<float>(v_308);
                        ApplyUnary_ret_2 = v_309;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_310 = sqrt(BitsToFloat_ret_2);
                        ApplyUnary_ret_2 = v_310;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_311 = 1.0f / BitsToFloat_ret_2;
                        ApplyUnary_ret_2 = v_311;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_312 = exp(BitsToFloat_ret_2);
                        ApplyUnary_ret_2 = v_312;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_313 = log(BitsToFloat_ret_2);
                        ApplyUnary_ret_2 = v_313;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_314 = abs(BitsToFloat_ret_2);
                        v_315 = min(v_314, 20.0f);
                        v_316 = ((-2.0f)) * v_315;
                        v_317 = exp(v_316);
                        v_318 = 1.0f - v_317;
                        v_319 = 1.0f + v_317;
                        v_320 = v_318 / v_319;
                        v_321 = BitsToFloat_ret_2 < 0.0f;
                        if (v_321) {
                            v_322 = -v_320;
                            cond_5 = v_322;
                        } else {
                            v_323 = as_type<uint>(BitsToFloat_ret_2);
                            v_324 = v_323 & 2139095040u;
                            v_325 = v_324 == 2139095040u;
                            if (v_325) {
                                v_326 = v_323 & 8388607u;
                                v_327 = v_326 != 0u;
                                sc_22 = v_327;
                            } else {
                                sc_22 = v_325;
                            }
                            if (sc_22) {
                                cond_6 = BitsToFloat_ret_2;
                            } else {
                                cond_6 = v_320;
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
                            v_328 = abs(BitsToFloat_ret_2);
                            v_329 = v_328 >= 3.9f;
                            if (v_329) {
                                v_330 = BitsToFloat_ret_2 < 0.0f;
                                if (v_330) {
                                    cond_7 = (-1.0f);
                                } else {
                                    cond_7 = 1.0f;
                                }
                                ErfF_ret = cond_7;
                                break;
                            }
                            v_331 = v_328 * v_328;
                            v_332 = 2.0f * v_331;
                            t_3 = v_328;
                            s = v_328;
                            n = 0u;
                            while (true) {
                                v_333 = n < 80u;
                                if (!(v_333)) {
                                    s_1 = s;
                                    break;
                                }
                                v_334 = t_3 * v_332;
                                t_4 = n;
                                v_335 = kErfInv[t_4];
                                v_336 = v_334 * v_335;
                                v_337 = s + v_336;
                                v_338 = v_337 * (1e-08f);
                                v_339 = v_336 < v_338;
                                if (v_339) {
                                    s_1 = v_337;
                                    break;
                                }
                                v_340 = n + 1u;
                                t_3 = v_336;
                                s = v_337;
                                n = v_340;
                            }
                            v_341 = -v_331;
                            v_342 = exp(v_341);
                            v_343 = 1.1283792f * v_342;
                            v_344 = v_343 * s_1;
                            v_345 = BitsToFloat_ret_2 < 0.0f;
                            if (v_345) {
                                v_346 = -v_344;
                                cond_8 = v_346;
                            } else {
                                cond_8 = v_344;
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
                        v_347 = -BitsToFloat_ret_2;
                        v_348 = exp(v_347);
                        v_349 = 1.0f + v_348;
                        v_350 = 1.0f / v_349;
                        ApplyUnary_ret_2 = v_350;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_351 = as_type<uint>(BitsToFloat_ret_2);
                        v_352 = v_351 & 2139095040u;
                        v_353 = v_352 == 2139095040u;
                        if (v_353) {
                            v_354 = v_351 & 8388607u;
                            v_355 = v_354 != 0u;
                            sc_23 = v_355;
                        } else {
                            sc_23 = v_353;
                        }
                        if (sc_23) {
                            cond_9 = BitsToFloat_ret_2;
                        } else {
                            v_356 = max(BitsToFloat_ret_2, 0.0f);
                            cond_9 = v_356;
                        }
                        ApplyUnary_ret_2 = cond_9;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_357 = BitsToFloat_ret_2 * 0.70710677f;
                        while (true) {
                            v_358 = abs(v_357);
                            v_359 = v_358 >= 3.9f;
                            if (v_359) {
                                v_360 = v_357 < 0.0f;
                                if (v_360) {
                                    cond_10 = (-1.0f);
                                } else {
                                    cond_10 = 1.0f;
                                }
                                ErfF_ret_1 = cond_10;
                                break;
                            }
                            v_361 = v_358 * v_358;
                            v_362 = 2.0f * v_361;
                            t_5 = v_358;
                            s_2 = v_358;
                            n_1 = 0u;
                            while (true) {
                                v_363 = n_1 < 80u;
                                if (!(v_363)) {
                                    s_3 = s_2;
                                    break;
                                }
                                v_364 = t_5 * v_362;
                                t_6 = n_1;
                                v_365 = kErfInv[t_6];
                                v_366 = v_364 * v_365;
                                v_367 = s_2 + v_366;
                                v_368 = v_367 * (1e-08f);
                                v_369 = v_366 < v_368;
                                if (v_369) {
                                    s_3 = v_367;
                                    break;
                                }
                                v_370 = n_1 + 1u;
                                t_5 = v_366;
                                s_2 = v_367;
                                n_1 = v_370;
                            }
                            v_371 = -v_361;
                            v_372 = exp(v_371);
                            v_373 = 1.1283792f * v_372;
                            v_374 = v_373 * s_3;
                            v_375 = v_357 < 0.0f;
                            if (v_375) {
                                v_376 = -v_374;
                                cond_11 = v_376;
                            } else {
                                cond_11 = v_374;
                            }
                            ErfF_ret_1 = cond_11;
                            break;
                        }
                        v_377 = 1.0f + ErfF_ret_1;
                        v_378 = BitsToFloat_ret_2 * 0.5f;
                        v_379 = v_378 * v_377;
                        ApplyUnary_ret_2 = v_379;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_380 = BitsToFloat_ret_2 * BitsToFloat_ret_2;
                        v_381 = v_380 * BitsToFloat_ret_2;
                        v_382 = 0.044715f * v_381;
                        v_383 = BitsToFloat_ret_2 + v_382;
                        v_384 = 0.7978846f * v_383;
                        v_385 = abs(v_384);
                        v_386 = min(v_385, 20.0f);
                        v_387 = ((-2.0f)) * v_386;
                        v_388 = exp(v_387);
                        v_389 = 1.0f - v_388;
                        v_390 = 1.0f + v_388;
                        v_391 = v_389 / v_390;
                        v_392 = v_384 < 0.0f;
                        if (v_392) {
                            v_393 = -v_391;
                            cond_12 = v_393;
                        } else {
                            v_394 = as_type<uint>(v_384);
                            v_395 = v_394 & 2139095040u;
                            v_396 = v_395 == 2139095040u;
                            if (v_396) {
                                v_397 = v_394 & 8388607u;
                                v_398 = v_397 != 0u;
                                sc_24 = v_398;
                            } else {
                                sc_24 = v_396;
                            }
                            if (sc_24) {
                                cond_13 = v_384;
                            } else {
                                cond_13 = v_391;
                            }
                            cond_12 = cond_13;
                        }
                        v_399 = 1.0f + cond_12;
                        v_400 = 0.5f * BitsToFloat_ret_2;
                        v_401 = v_400 * v_399;
                        ApplyUnary_ret_2 = v_401;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_402 = -BitsToFloat_ret_2;
                        v_403 = exp(v_402);
                        v_404 = 1.0f + v_403;
                        v_405 = BitsToFloat_ret_2 / v_404;
                        ApplyUnary_ret_2 = v_405;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_406 = v_302 * BitsToFloat_ret_2;
                        v_407 = v_406 + v_303;
                        v_408 = min(1.0f, v_407);
                        v_409 = max(0.0f, v_408);
                        ApplyUnary_ret_2 = v_409;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_410 = precise::divide(BitsToFloat_ret_2, 6.0f);
                        v_411 = v_410 + 0.5f;
                        v_412 = min(1.0f, v_411);
                        v_413 = max(0.0f, v_412);
                        v_414 = BitsToFloat_ret_2 * v_413;
                        ApplyUnary_ret_2 = v_414;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_415 = max(BitsToFloat_ret_2, v_302);
                        v_416 = min(v_415, v_303);
                        ApplyUnary_ret_2 = v_416;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_417 = BitsToFloat_ret_2 >= 0.0f;
                        if (v_417) {
                            cond_14 = BitsToFloat_ret_2;
                        } else {
                            v_418 = v_302 * BitsToFloat_ret_2;
                            cond_14 = v_418;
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
                v_419 = ApplyUnary_ret_3;
            } else {
                ApplyUnary_ret_4 = ApplyUnary_ret;
                v_419 = BinF_ret_3;
            }
            while (true) {
                if (v_4) {
                    while (true) {
                        v_420 = as_type<uint>(v_419);
                        v_421 = v_420 >> 16u;
                        v_422 = v_421 & 32768u;
                        v_423 = v_420 & 2147483647u;
                        v_424 = v_423 > 2139095040u;
                        if (v_424) {
                            v_425 = v_422 | 32256u;
                            FloatToHalf_ret_1 = v_425;
                            break;
                        }
                        v_426 = v_423 >= 1199566848u;
                        if (v_426) {
                            v_427 = v_422 | 31744u;
                            FloatToHalf_ret_1 = v_427;
                            break;
                        }
                        v_428 = v_423 < 855638017u;
                        if (v_428) {
                            FloatToHalf_ret_1 = v_422;
                            break;
                        }
                        v_429 = v_423 >> 23u;
                        v_430 = v_429 < 113u;
                        if (v_430) {
                            v_431 = v_423 & 8388607u;
                            v_432 = v_431 | 8388608u;
                            v_433 = 126u - v_429;
                            v_434 = v_433 & 31u;
                            v_435 = v_432 >> ((v_434 & 31u));
                            v_436 = 1u << ((v_434 & 31u));
                            v_437 = v_436 - 1u;
                            v_438 = v_432 & v_437;
                            v_439 = v_433 - 1u;
                            v_440 = v_439 & 31u;
                            v_441 = 1u << ((v_440 & 31u));
                            v_442 = v_438 > v_441;
                            if (v_442) {
                                sc_25 = v_442;
                            } else {
                                v_443 = v_438 == v_441;
                                if (v_443) {
                                    v_444 = v_435 & 1u;
                                    v_445 = v_444 != 0u;
                                    sc_26 = v_445;
                                } else {
                                    sc_26 = v_443;
                                }
                                sc_25 = sc_26;
                            }
                            if (sc_25) {
                                v_446 = v_435 + 1u;
                                q_2 = v_446;
                            } else {
                                q_2 = v_435;
                            }
                            v_447 = v_422 | q_2;
                            FloatToHalf_ret_1 = v_447;
                            break;
                        }
                        v_448 = v_423 & 8388607u;
                        v_449 = v_429 - 112u;
                        v_450 = v_449 << 10u;
                        v_451 = v_448 >> 13u;
                        v_452 = v_450 | v_451;
                        v_453 = v_448 & 8191u;
                        v_454 = v_453 > 4096u;
                        if (v_454) {
                            sc_27 = v_454;
                        } else {
                            v_455 = v_453 == 4096u;
                            if (v_455) {
                                v_456 = v_452 & 1u;
                                v_457 = v_456 != 0u;
                                sc_28 = v_457;
                            } else {
                                sc_28 = v_455;
                            }
                            sc_27 = sc_28;
                        }
                        if (sc_27) {
                            v_458 = v_452 + 1u;
                            q_3 = v_458;
                        } else {
                            q_3 = v_452;
                        }
                        v_459 = v_422 | q_3;
                        FloatToHalf_ret_1 = v_459;
                        break;
                    }
                    FloatToBits_ret_1 = FloatToHalf_ret_1;
                    break;
                }
                v_460 = v_3 == 2u;
                if (v_460) {
                    while (true) {
                        v_461 = as_type<uint>(v_419);
                        v_462 = v_461 & 2139095040u;
                        v_463 = v_462 == 2139095040u;
                        if (v_463) {
                            v_464 = v_461 & 8388607u;
                            v_465 = v_464 != 0u;
                            sc_29 = v_465;
                        } else {
                            sc_29 = v_463;
                        }
                        if (sc_29) {
                            v_466 = v_461 >> 16u;
                            v_467 = v_466 | 64u;
                            v_468 = v_467 & 65535u;
                            FloatToBF16_ret_1 = v_468;
                            break;
                        }
                        v_469 = v_461 + 32767u;
                        v_470 = v_461 >> 16u;
                        v_471 = v_470 & 1u;
                        v_472 = v_469 + v_471;
                        v_473 = v_472 >> 16u;
                        FloatToBF16_ret_1 = v_473;
                        break;
                    }
                    FloatToBits_ret_1 = FloatToBF16_ret_1;
                    break;
                }
                v_474 = as_type<uint>(v_419);
                FloatToBits_ret_1 = v_474;
                break;
            }
            if (v_25) {
                v_475 = TSize_ret * 8u;
                v_476 = l * v_475;
                v_477 = TSize_ret == 2u;
                if (v_477) {
                    cond_15 = 65535u;
                } else {
                    cond_15 = 255u;
                }
                v_478 = v_476 & 31u;
                v_479 = cond_15 << ((v_478 & 31u));
                v_480 = ~v_479;
                v_481 = word & v_480;
                v_482 = FloatToBits_ret_1 << ((v_478 & 31u));
                v_483 = v_482 & v_479;
                v_484 = v_481 | v_483;
                cond_16 = v_484;
            } else {
                cond_16 = FloatToBits_ret_1;
            }
            ApplyUnary_ret_1 = ApplyUnary_ret_4;
            BinF_ret_1 = BinF_ret_3;
            word_1 = cond_16;
            v_37 = l + 1u;
            ApplyUnary_ret = ApplyUnary_ret_1;
            BinF_ret = BinF_ret_1;
            word = word_1;
            l = v_37;
        }
        v_485 = v_20 * 4u;
        v_486 = v_485 >> 2u;
        BO.data[v_486] = word;
        break;
    }
    return;
}

