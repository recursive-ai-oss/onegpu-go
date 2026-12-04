// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct NdParams_mem {
    uint mode;
    uint n;
    uint t;
    uint red;
    uint isz;
    uint ioff;
    uint uoff;
    uint ooff;
    uint gridX;
    uint opcode;
    uint k;
    uint tuples;
    uint slice;
    uint pad0;
    uint dims[6];
    uint strides[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(NdParams_mem) == 104, "NdParams_mem size");
static_assert(__builtin_offsetof(NdParams_mem, mode) == 0, "NdParams_mem.mode offset");
static_assert(__builtin_offsetof(NdParams_mem, n) == 4, "NdParams_mem.n offset");
static_assert(__builtin_offsetof(NdParams_mem, t) == 8, "NdParams_mem.t offset");
static_assert(__builtin_offsetof(NdParams_mem, red) == 12, "NdParams_mem.red offset");
static_assert(__builtin_offsetof(NdParams_mem, isz) == 16, "NdParams_mem.isz offset");
static_assert(__builtin_offsetof(NdParams_mem, ioff) == 20, "NdParams_mem.ioff offset");
static_assert(__builtin_offsetof(NdParams_mem, uoff) == 24, "NdParams_mem.uoff offset");
static_assert(__builtin_offsetof(NdParams_mem, ooff) == 28, "NdParams_mem.ooff offset");
static_assert(__builtin_offsetof(NdParams_mem, gridX) == 32, "NdParams_mem.gridX offset");
static_assert(__builtin_offsetof(NdParams_mem, opcode) == 36, "NdParams_mem.opcode offset");
static_assert(__builtin_offsetof(NdParams_mem, k) == 40, "NdParams_mem.k offset");
static_assert(__builtin_offsetof(NdParams_mem, tuples) == 44, "NdParams_mem.tuples offset");
static_assert(__builtin_offsetof(NdParams_mem, slice) == 48, "NdParams_mem.slice offset");
static_assert(__builtin_offsetof(NdParams_mem, pad0) == 52, "NdParams_mem.pad0 offset");
static_assert(__builtin_offsetof(NdParams_mem, dims) == 56, "NdParams_mem.dims offset");
static_assert(__builtin_offsetof(NdParams_mem, strides) == 80, "NdParams_mem.strides offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScNd(
    constant NdParams_mem& np [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& NO [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& NI [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& NU [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& NS [[buffer(4)]],
    uint3 ScNd_gid_in [[threadgroup_position_in_grid]],
    uint3 ScNd_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 ScNd_gid = uint3(ScNd_gid_in);
    thread uint3 ScNd_tid = uint3(ScNd_tid_in);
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
    bool v_10;
    uint v_11;
    bool v_12;
    bool sc;
    uint v_13;
    uint v_14;
    bool v_15;
    uint v_16;
    bool v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint base;
    uint j;
    bool v_21;
    bool Tuple_returned;
    uint v_22;
    bool v_23;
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
    int v_36;
    uint v_37;
    bool v_38;
    uint cond;
    bool v_39;
    bool LoadIndex_ret;
    int v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    int v_44;
    bool v_45;
    uint jj;
    bool sc_1;
    uint t;
    uint v_46;
    int v_47;
    bool v_48;
    int v_49;
    bool v_50;
    bool NormIndex_ret;
    uint jj_1;
    int v_51;
    uint v_52;
    bool v_53;
    uint v_54;
    bool v_55;
    bool v_56;
    uint v_57;
    bool v_58;
    bool sc_2;
    uint v_59;
    uint v_60;
    uint t_1;
    uint v_61;
    uint v_62;
    uint v_63;
    uint base_1;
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
    bool v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    bool v_81;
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
    uint v_94;
    bool v_95;
    uint cond_1;
    uint v_96;
    uint Combine64_ret_lo;
    uint Combine64_ret_hi;
    bool v_97;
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
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    uint v_116;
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
    uint v_127;
    bool v_128;
    bool v_129;
    bool Less64_ret;
    bool v_130;
    bool sc_3;
    bool v_131;
    bool v_132;
    bool sc_4;
    uint cond_lo;
    uint cond_hi;
    uint v_133;
    bool v_134;
    uint v_135;
    bool v_136;
    bool v_137;
    bool Less64_ret_1;
    bool v_138;
    bool sc_5;
    bool v_139;
    bool v_140;
    bool sc_6;
    uint cond_lo_1;
    uint cond_hi_1;
    bool v_141;
    uint v_142;
    uint v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint tries;
    bool v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    bool v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    bool v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    float v_171;
    float HalfToFloat_ret;
    bool v_172;
    bool v_173;
    float v_174;
    float v_175;
    float v_176;
    uint v_177;
    uint v_178;
    float v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    float v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    bool v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    float v_195;
    float HalfToFloat_ret_1;
    bool v_196;
    bool v_197;
    float v_198;
    float v_199;
    float v_200;
    uint v_201;
    uint v_202;
    float v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    float v_209;
    bool v_210;
    float v_211;
    float CombineF_ret;
    bool v_212;
    float v_213;
    uint v_214;
    uint v_215;
    bool v_216;
    uint v_217;
    bool v_218;
    bool sc_7;
    bool sc_8;
    uint v_219;
    uint v_220;
    bool v_221;
    uint v_222;
    bool v_223;
    bool sc_9;
    bool v_224;
    bool v_225;
    float cond_2;
    bool v_226;
    float cond_3;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    bool v_231;
    uint v_232;
    uint FloatToHalf_ret;
    bool v_233;
    uint v_234;
    bool v_235;
    uint v_236;
    bool v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    bool v_249;
    bool sc_10;
    bool v_250;
    uint v_251;
    bool v_252;
    bool sc_11;
    uint v_253;
    uint q;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    bool v_261;
    bool sc_12;
    bool v_262;
    uint v_263;
    bool v_264;
    bool sc_13;
    uint v_265;
    uint q_1;
    uint v_266;
    uint nb;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint t_2;
    bool v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    bool v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    bool v_285;
    float v_286;
    float v_287;
    bool v_288;
    float v_289;
    float CombineF_ret_1;
    bool v_290;
    float v_291;
    uint v_292;
    bool v_293;
    uint v_294;
    bool v_295;
    bool sc_14;
    bool sc_15;
    uint v_296;
    bool v_297;
    uint v_298;
    bool v_299;
    bool sc_16;
    bool v_300;
    bool v_301;
    float cond_4;
    bool v_302;
    float cond_5;
    uint v_303;
    int v_304;
    int v_305;
    bool v_306;
    int v_307;
    int CombineI_ret;
    bool v_308;
    int v_309;
    bool v_310;
    bool v_311;
    int cond_6;
    bool v_312;
    int cond_7;
    uint v_313;
    uint t_3;
    uint v_314;
    bool v_315;
    uint base_2;
    uint j_1;
    bool v_316;
    bool Tuple_returned_1;
    uint v_317;
    bool v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    bool v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    int v_331;
    uint v_332;
    bool v_333;
    uint cond_8;
    bool v_334;
    bool LoadIndex_ret_1;
    int v_335;
    uint v_336;
    uint v_337;
    uint v_338;
    int v_339;
    bool v_340;
    uint jj_2;
    bool sc_17;
    uint t_4;
    uint v_341;
    int v_342;
    bool v_343;
    int v_344;
    bool v_345;
    bool NormIndex_ret_1;
    uint jj_3;
    int v_346;
    uint v_347;
    bool v_348;
    uint v_349;
    bool v_350;
    uint v_351;
    bool v_352;
    bool sc_18;
    uint v_353;
    uint v_354;
    uint t_5;
    uint v_355;
    uint v_356;
    uint v_357;
    uint base_3;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    uint v_368;
    bool v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    bool v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    bool v_387;
    uint v_388;
    uint v_389;
    bool v_390;
    uint cond_9;
    uint v_391;
    uint Combine64_ret_lo_1;
    uint Combine64_ret_hi_1;
    bool v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    uint v_404;
    uint v_405;
    uint v_406;
    uint v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    uint v_417;
    uint v_418;
    bool v_419;
    uint v_420;
    bool v_421;
    uint v_422;
    bool v_423;
    bool v_424;
    bool Less64_ret_2;
    bool v_425;
    bool sc_19;
    bool v_426;
    bool v_427;
    bool sc_20;
    uint cond_lo_2;
    uint cond_hi_2;
    uint v_428;
    bool v_429;
    uint v_430;
    bool v_431;
    bool v_432;
    bool Less64_ret_3;
    bool v_433;
    bool sc_21;
    bool v_434;
    bool v_435;
    bool sc_22;
    uint cond_lo_3;
    uint cond_hi_3;
    bool v_436;
    uint v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    uint v_444;
    uint v_445;
    uint v_446;
    uint v_447;
    uint v_448;
    uint tries_1;
    bool v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    bool v_456;
    uint v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    bool v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    float v_466;
    float HalfToFloat_ret_2;
    bool v_467;
    bool v_468;
    float v_469;
    float v_470;
    float v_471;
    uint v_472;
    uint v_473;
    float v_474;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    uint v_479;
    float v_480;
    uint v_481;
    uint v_482;
    uint v_483;
    uint v_484;
    uint v_485;
    bool v_486;
    uint v_487;
    uint v_488;
    uint v_489;
    float v_490;
    float HalfToFloat_ret_3;
    bool v_491;
    bool v_492;
    float v_493;
    float v_494;
    float v_495;
    uint v_496;
    uint v_497;
    float v_498;
    uint v_499;
    uint v_500;
    uint v_501;
    uint v_502;
    uint v_503;
    float v_504;
    bool v_505;
    float v_506;
    float CombineF_ret_2;
    bool v_507;
    float v_508;
    uint v_509;
    uint v_510;
    bool v_511;
    uint v_512;
    bool v_513;
    bool sc_23;
    bool sc_24;
    uint v_514;
    uint v_515;
    bool v_516;
    uint v_517;
    bool v_518;
    bool sc_25;
    bool v_519;
    bool v_520;
    float cond_10;
    bool v_521;
    float cond_11;
    uint v_522;
    uint v_523;
    uint v_524;
    uint v_525;
    bool v_526;
    uint v_527;
    uint FloatToHalf_ret_1;
    bool v_528;
    uint v_529;
    bool v_530;
    uint v_531;
    bool v_532;
    uint v_533;
    uint v_534;
    uint v_535;
    uint v_536;
    uint v_537;
    uint v_538;
    uint v_539;
    uint v_540;
    uint v_541;
    uint v_542;
    uint v_543;
    bool v_544;
    bool sc_26;
    bool v_545;
    uint v_546;
    bool v_547;
    bool sc_27;
    uint v_548;
    uint q_2;
    uint v_549;
    uint v_550;
    uint v_551;
    uint v_552;
    uint v_553;
    uint v_554;
    uint v_555;
    bool v_556;
    bool sc_28;
    bool v_557;
    uint v_558;
    bool v_559;
    bool sc_29;
    uint v_560;
    uint q_3;
    uint v_561;
    uint nb_1;
    uint v_562;
    uint v_563;
    uint v_564;
    uint v_565;
    uint v_566;
    uint v_567;
    uint v_568;
    uint t_6;
    bool v_569;
    uint v_570;
    uint v_571;
    uint v_572;
    uint v_573;
    bool v_574;
    uint v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    bool v_580;
    float v_581;
    float v_582;
    bool v_583;
    float v_584;
    float CombineF_ret_3;
    bool v_585;
    float v_586;
    uint v_587;
    bool v_588;
    uint v_589;
    bool v_590;
    bool sc_30;
    bool sc_31;
    uint v_591;
    bool v_592;
    uint v_593;
    bool v_594;
    bool sc_32;
    bool v_595;
    bool v_596;
    float cond_12;
    bool v_597;
    float cond_13;
    uint v_598;
    int v_599;
    int v_600;
    bool v_601;
    int v_602;
    int CombineI_ret_1;
    bool v_603;
    int v_604;
    bool v_605;
    bool v_606;
    int cond_14;
    bool v_607;
    int cond_15;
    uint v_608;
    uint v_609;
    v = ScNd_gid;
    v_1 = ScNd_tid;
    while (true) {
        v_2 = np.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = v_9 == 0u;
        if (v_10) {
            v_11 = np.opcode;
            v_12 = v_11 != 0u;
            sc = v_12;
        } else {
            sc = v_10;
        }
        if (sc) {
            v_13 = np.opcode;
            NS.data[1u] = v_13;
        }
        v_14 = np.n;
        v_15 = v_9 >= v_14;
        if (v_15) {
            break;
        }
        v_16 = np.mode;
        v_17 = v_16 == 1u;
        if (v_17) {
            v_18 = np.slice;
            v_19 = v_9 / v_18;
            v_20 = v_9 % v_18;
            while (true) {
                base = 0u;
                j = 0u;
                while (true) {
                    v_21 = j < 6u;
                    if (!(v_21)) {
                        Tuple_returned = false;
                        break;
                    }
                    v_22 = np.k;
                    v_23 = j < v_22;
                    if (v_23) {
                        v_24 = np.isz;
                        v_25 = np.ioff;
                        v_26 = v_19 * v_22;
                        v_27 = v_25 + v_26;
                        v_28 = v_27 + j;
                        while (true) {
                            v_29 = v_24 == 8u;
                            if (v_29) {
                                v_30 = v_28 * 8u;
                                v_31 = v_30 >> 2u;
                                v_32 = NI.data[v_31];
                                v_33 = v_30 + 4u;
                                v_34 = v_33 >> 2u;
                                v_35 = NI.data[v_34];
                                v_36 = int(v_32);
                                v_37 = v_32 & 2147483648u;
                                v_38 = v_37 != 0u;
                                if (v_38) {
                                    cond = 4294967295u;
                                } else {
                                    cond = 0u;
                                }
                                v_39 = v_35 == cond;
                                LoadIndex_ret = v_39;
                                v_40 = v_36;
                                break;
                            }
                            v_41 = v_28 * 4u;
                            v_42 = v_41 >> 2u;
                            v_43 = NI.data[v_42];
                            v_44 = int(v_43);
                            LoadIndex_ret = true;
                            v_40 = v_44;
                            break;
                        }
                        v_45 = !LoadIndex_ret;
                        if (v_45) {
                            jj = 0u;
                            sc_1 = v_45;
                        } else {
                            t = j;
                            v_46 = np.dims[t];
                            while (true) {
                                v_47 = int(v_46);
                                v_48 = v_40 < 0;
                                if (v_48) {
                                    v_49 = -v_47;
                                    v_50 = v_40 < v_49;
                                    if (v_50) {
                                        NormIndex_ret = false;
                                        jj_1 = 0u;
                                        break;
                                    }
                                    v_51 = v_40 + v_47;
                                    v_52 = uint(v_51);
                                    NormIndex_ret = true;
                                    jj_1 = v_52;
                                    break;
                                }
                                v_53 = v_40 >= v_47;
                                if (v_53) {
                                    NormIndex_ret = false;
                                    jj_1 = 0u;
                                    break;
                                }
                                v_54 = uint(v_40);
                                NormIndex_ret = true;
                                jj_1 = v_54;
                                break;
                            }
                            v_55 = !NormIndex_ret;
                            jj = jj_1;
                            sc_1 = v_55;
                        }
                        if (sc_1) {
                            v_56 = v_20 == 0u;
                            if (v_56) {
                                v_57 = np.opcode;
                                v_58 = v_57 != 0u;
                                sc_2 = v_58;
                            } else {
                                sc_2 = v_56;
                            }
                            if (sc_2) {
                                v_59 = v_26 + j;
                                v_60 = atomic_fetch_min_explicit((device atomic_uint*)&(NS.data[0u]), v_59, memory_order_relaxed);
                            }
                            Tuple_returned = true;
                            break;
                        }
                        t_1 = j;
                        v_61 = np.strides[t_1];
                        v_62 = jj * v_61;
                        v_63 = base + v_62;
                        base_1 = v_63;
                    } else {
                        base_1 = base;
                    }
                    v_64 = j + 1u;
                    base = base_1;
                    j = v_64;
                }
                if (Tuple_returned) {
                    break;
                }
                v_65 = np.t;
                v_66 = np.red;
                v_67 = np.ooff;
                v_68 = v_67 + base;
                v_69 = v_68 + v_20;
                v_70 = np.uoff;
                v_71 = v_19 * v_18;
                v_72 = v_70 + v_71;
                v_73 = v_72 + v_20;
                while (true) {
                    v_74 = v_65 == 5u;
                    if (v_74) {
                        v_75 = v_73 * 8u;
                        v_76 = v_75 >> 2u;
                        v_77 = NU.data[v_76];
                        v_78 = v_75 + 4u;
                        v_79 = v_78 >> 2u;
                        v_80 = NU.data[v_79];
                        v_81 = v_66 == 0u;
                        if (v_81) {
                            v_82 = v_69 * 8u;
                            v_83 = v_82 >> 2u;
                            NO.data[v_83] = v_77;
                            v_84 = v_82 + 4u;
                            v_85 = v_84 >> 2u;
                            NO.data[v_85] = v_80;
                            break;
                        }
                        v_86 = v_69 * 8u;
                        v_87 = v_86 >> 2u;
                        v_88 = NO.data[v_87];
                        v_89 = v_86 + 4u;
                        v_90 = v_89 >> 2u;
                        v_91 = NO.data[v_90];
                        while (true) {
                            v_92 = v_66 == 1u;
                            if (v_92) {
                                v_93 = v_88 + v_77;
                                v_94 = v_91 + v_80;
                                v_95 = v_93 < v_88;
                                if (v_95) {
                                    cond_1 = 1u;
                                } else {
                                    cond_1 = 0u;
                                }
                                v_96 = v_94 + cond_1;
                                Combine64_ret_lo = v_93;
                                Combine64_ret_hi = v_96;
                                break;
                            }
                            v_97 = v_66 == 2u;
                            if (v_97) {
                                v_98 = v_88 & 65535u;
                                v_99 = v_88 >> 16u;
                                v_100 = v_77 & 65535u;
                                v_101 = v_77 >> 16u;
                                v_102 = v_98 * v_100;
                                v_103 = v_98 * v_101;
                                v_104 = v_99 * v_100;
                                v_105 = v_99 * v_101;
                                v_106 = v_102 >> 16u;
                                v_107 = v_103 & 65535u;
                                v_108 = v_106 + v_107;
                                v_109 = v_104 & 65535u;
                                v_110 = v_108 + v_109;
                                v_111 = v_102 & 65535u;
                                v_112 = v_110 << 16u;
                                v_113 = v_111 | v_112;
                                v_114 = v_103 >> 16u;
                                v_115 = v_105 + v_114;
                                v_116 = v_104 >> 16u;
                                v_117 = v_115 + v_116;
                                v_118 = v_110 >> 16u;
                                v_119 = v_117 + v_118;
                                v_120 = v_88 * v_80;
                                v_121 = v_91 * v_77;
                                v_122 = v_120 + v_121;
                                v_123 = v_119 + v_122;
                                Combine64_ret_lo = v_113;
                                Combine64_ret_hi = v_123;
                                break;
                            }
                            v_124 = v_66 == 3u;
                            if (v_124) {
                                while (true) {
                                    v_125 = v_80 & 2147483648u;
                                    v_126 = v_125 != 0u;
                                    v_127 = v_91 & 2147483648u;
                                    v_128 = v_127 != 0u;
                                    v_129 = v_126 != v_128;
                                    if (v_129) {
                                        Less64_ret = v_126;
                                        break;
                                    }
                                    v_130 = v_80 < v_91;
                                    if (v_130) {
                                        sc_3 = v_130;
                                    } else {
                                        v_131 = v_80 == v_91;
                                        if (v_131) {
                                            v_132 = v_77 < v_88;
                                            sc_4 = v_132;
                                        } else {
                                            sc_4 = v_131;
                                        }
                                        sc_3 = sc_4;
                                    }
                                    Less64_ret = sc_3;
                                    break;
                                }
                                if (Less64_ret) {
                                    cond_lo = v_77;
                                    cond_hi = v_80;
                                } else {
                                    cond_lo = v_88;
                                    cond_hi = v_91;
                                }
                                Combine64_ret_lo = cond_lo;
                                Combine64_ret_hi = cond_hi;
                                break;
                            }
                            while (true) {
                                v_133 = v_91 & 2147483648u;
                                v_134 = v_133 != 0u;
                                v_135 = v_80 & 2147483648u;
                                v_136 = v_135 != 0u;
                                v_137 = v_134 != v_136;
                                if (v_137) {
                                    Less64_ret_1 = v_134;
                                    break;
                                }
                                v_138 = v_91 < v_80;
                                if (v_138) {
                                    sc_5 = v_138;
                                } else {
                                    v_139 = v_91 == v_80;
                                    if (v_139) {
                                        v_140 = v_88 < v_77;
                                        sc_6 = v_140;
                                    } else {
                                        sc_6 = v_139;
                                    }
                                    sc_5 = sc_6;
                                }
                                Less64_ret_1 = sc_5;
                                break;
                            }
                            if (Less64_ret_1) {
                                cond_lo_1 = v_77;
                                cond_hi_1 = v_80;
                            } else {
                                cond_lo_1 = v_88;
                                cond_hi_1 = v_91;
                            }
                            Combine64_ret_lo = cond_lo_1;
                            Combine64_ret_hi = cond_hi_1;
                            break;
                        }
                        NO.data[v_87] = Combine64_ret_lo;
                        NO.data[v_90] = Combine64_ret_hi;
                        break;
                    }
                    v_141 = v_65 == 1u;
                    if (v_141) {
                        while (true) {
                            v_142 = v_73 >> 1u;
                            v_143 = v_142 * 4u;
                            v_144 = v_143 >> 2u;
                            v_145 = NU.data[v_144];
                            v_146 = v_73 & 1u;
                            v_147 = v_146 * 16u;
                            v_148 = v_147 & 31u;
                            v_149 = v_145 >> ((v_148 & 31u));
                            v_150 = v_149 & 65535u;
                            break;
                        }
                        v_151 = v_69 & 1u;
                        v_152 = v_69 >> 1u;
                        v_153 = v_152 * 4u;
                        tries = 0u;
                        while (true) {
                            v_154 = tries < 1000000u;
                            if (!(v_154)) {
                                break;
                            }
                            v_155 = v_153 >> 2u;
                            v_156 = NO.data[v_155];
                            v_157 = v_151 * 16u;
                            v_158 = v_157 & 31u;
                            v_159 = v_156 >> ((v_158 & 31u));
                            v_160 = v_159 & 65535u;
                            v_161 = v_66 != 0u;
                            if (v_161) {
                                while (true) {
                                    v_162 = v_160 & 32768u;
                                    v_163 = v_162 << 16u;
                                    v_164 = v_160 >> 10u;
                                    v_165 = v_164 & 31u;
                                    v_166 = v_160 & 1023u;
                                    v_167 = v_165 == 31u;
                                    if (v_167) {
                                        v_168 = v_163 | 2139095040u;
                                        v_169 = v_166 << 13u;
                                        v_170 = v_168 | v_169;
                                        v_171 = as_type<float>(v_170);
                                        HalfToFloat_ret = v_171;
                                        break;
                                    }
                                    v_172 = v_165 == 0u;
                                    if (v_172) {
                                        v_173 = v_166 == 0u;
                                        if (v_173) {
                                            v_174 = as_type<float>(v_163);
                                            HalfToFloat_ret = v_174;
                                            break;
                                        }
                                        v_175 = float(v_166);
                                        v_176 = v_175 * (5.9604645e-08f);
                                        v_177 = as_type<uint>(v_176);
                                        v_178 = v_177 | v_163;
                                        v_179 = as_type<float>(v_178);
                                        HalfToFloat_ret = v_179;
                                        break;
                                    }
                                    v_180 = v_165 + 112u;
                                    v_181 = v_180 << 23u;
                                    v_182 = v_163 | v_181;
                                    v_183 = v_166 << 13u;
                                    v_184 = v_182 | v_183;
                                    v_185 = as_type<float>(v_184);
                                    HalfToFloat_ret = v_185;
                                    break;
                                }
                                while (true) {
                                    v_186 = v_150 & 32768u;
                                    v_187 = v_186 << 16u;
                                    v_188 = v_150 >> 10u;
                                    v_189 = v_188 & 31u;
                                    v_190 = v_150 & 1023u;
                                    v_191 = v_189 == 31u;
                                    if (v_191) {
                                        v_192 = v_187 | 2139095040u;
                                        v_193 = v_190 << 13u;
                                        v_194 = v_192 | v_193;
                                        v_195 = as_type<float>(v_194);
                                        HalfToFloat_ret_1 = v_195;
                                        break;
                                    }
                                    v_196 = v_189 == 0u;
                                    if (v_196) {
                                        v_197 = v_190 == 0u;
                                        if (v_197) {
                                            v_198 = as_type<float>(v_187);
                                            HalfToFloat_ret_1 = v_198;
                                            break;
                                        }
                                        v_199 = float(v_190);
                                        v_200 = v_199 * (5.9604645e-08f);
                                        v_201 = as_type<uint>(v_200);
                                        v_202 = v_201 | v_187;
                                        v_203 = as_type<float>(v_202);
                                        HalfToFloat_ret_1 = v_203;
                                        break;
                                    }
                                    v_204 = v_189 + 112u;
                                    v_205 = v_204 << 23u;
                                    v_206 = v_187 | v_205;
                                    v_207 = v_190 << 13u;
                                    v_208 = v_206 | v_207;
                                    v_209 = as_type<float>(v_208);
                                    HalfToFloat_ret_1 = v_209;
                                    break;
                                }
                                while (true) {
                                    v_210 = v_66 == 1u;
                                    if (v_210) {
                                        v_211 = HalfToFloat_ret + HalfToFloat_ret_1;
                                        CombineF_ret = v_211;
                                        break;
                                    }
                                    v_212 = v_66 == 2u;
                                    if (v_212) {
                                        v_213 = HalfToFloat_ret * HalfToFloat_ret_1;
                                        CombineF_ret = v_213;
                                        break;
                                    }
                                    v_214 = as_type<uint>(HalfToFloat_ret);
                                    v_215 = v_214 & 2139095040u;
                                    v_216 = v_215 == 2139095040u;
                                    if (v_216) {
                                        v_217 = v_214 & 8388607u;
                                        v_218 = v_217 != 0u;
                                        sc_7 = v_218;
                                    } else {
                                        sc_7 = v_216;
                                    }
                                    if (sc_7) {
                                        sc_8 = sc_7;
                                    } else {
                                        v_219 = as_type<uint>(HalfToFloat_ret_1);
                                        v_220 = v_219 & 2139095040u;
                                        v_221 = v_220 == 2139095040u;
                                        if (v_221) {
                                            v_222 = v_219 & 8388607u;
                                            v_223 = v_222 != 0u;
                                            sc_9 = v_223;
                                        } else {
                                            sc_9 = v_221;
                                        }
                                        sc_8 = sc_9;
                                    }
                                    if (sc_8) {
                                        CombineF_ret = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_224 = v_66 == 3u;
                                    if (v_224) {
                                        v_225 = HalfToFloat_ret_1 < HalfToFloat_ret;
                                        if (v_225) {
                                            cond_2 = HalfToFloat_ret_1;
                                        } else {
                                            cond_2 = HalfToFloat_ret;
                                        }
                                        CombineF_ret = cond_2;
                                        break;
                                    }
                                    v_226 = HalfToFloat_ret_1 > HalfToFloat_ret;
                                    if (v_226) {
                                        cond_3 = HalfToFloat_ret_1;
                                    } else {
                                        cond_3 = HalfToFloat_ret;
                                    }
                                    CombineF_ret = cond_3;
                                    break;
                                }
                                while (true) {
                                    v_227 = as_type<uint>(CombineF_ret);
                                    v_228 = v_227 >> 16u;
                                    v_229 = v_228 & 32768u;
                                    v_230 = v_227 & 2147483647u;
                                    v_231 = v_230 > 2139095040u;
                                    if (v_231) {
                                        v_232 = v_229 | 32256u;
                                        FloatToHalf_ret = v_232;
                                        break;
                                    }
                                    v_233 = v_230 >= 1199566848u;
                                    if (v_233) {
                                        v_234 = v_229 | 31744u;
                                        FloatToHalf_ret = v_234;
                                        break;
                                    }
                                    v_235 = v_230 < 855638017u;
                                    if (v_235) {
                                        FloatToHalf_ret = v_229;
                                        break;
                                    }
                                    v_236 = v_230 >> 23u;
                                    v_237 = v_236 < 113u;
                                    if (v_237) {
                                        v_238 = v_230 & 8388607u;
                                        v_239 = v_238 | 8388608u;
                                        v_240 = 126u - v_236;
                                        v_241 = v_240 & 31u;
                                        v_242 = v_239 >> ((v_241 & 31u));
                                        v_243 = 1u << ((v_241 & 31u));
                                        v_244 = v_243 - 1u;
                                        v_245 = v_239 & v_244;
                                        v_246 = v_240 - 1u;
                                        v_247 = v_246 & 31u;
                                        v_248 = 1u << ((v_247 & 31u));
                                        v_249 = v_245 > v_248;
                                        if (v_249) {
                                            sc_10 = v_249;
                                        } else {
                                            v_250 = v_245 == v_248;
                                            if (v_250) {
                                                v_251 = v_242 & 1u;
                                                v_252 = v_251 != 0u;
                                                sc_11 = v_252;
                                            } else {
                                                sc_11 = v_250;
                                            }
                                            sc_10 = sc_11;
                                        }
                                        if (sc_10) {
                                            v_253 = v_242 + 1u;
                                            q = v_253;
                                        } else {
                                            q = v_242;
                                        }
                                        v_254 = v_229 | q;
                                        FloatToHalf_ret = v_254;
                                        break;
                                    }
                                    v_255 = v_230 & 8388607u;
                                    v_256 = v_236 - 112u;
                                    v_257 = v_256 << 10u;
                                    v_258 = v_255 >> 13u;
                                    v_259 = v_257 | v_258;
                                    v_260 = v_255 & 8191u;
                                    v_261 = v_260 > 4096u;
                                    if (v_261) {
                                        sc_12 = v_261;
                                    } else {
                                        v_262 = v_260 == 4096u;
                                        if (v_262) {
                                            v_263 = v_259 & 1u;
                                            v_264 = v_263 != 0u;
                                            sc_13 = v_264;
                                        } else {
                                            sc_13 = v_262;
                                        }
                                        sc_12 = sc_13;
                                    }
                                    if (sc_12) {
                                        v_265 = v_259 + 1u;
                                        q_1 = v_265;
                                    } else {
                                        q_1 = v_259;
                                    }
                                    v_266 = v_229 | q_1;
                                    FloatToHalf_ret = v_266;
                                    break;
                                }
                                nb = FloatToHalf_ret;
                            } else {
                                nb = v_150;
                            }
                            v_267 = 65535u << ((v_158 & 31u));
                            v_268 = ~v_267;
                            v_269 = v_156 & v_268;
                            v_270 = nb << ((v_158 & 31u));
                            v_271 = v_270 & v_267;
                            v_272 = v_269 | v_271;
                            t_2 = v_156;
                            v_273 = t_2;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(NO.data[v_155]), &v_273, v_272, memory_order_relaxed, memory_order_relaxed) && v_273 == t_2) {}
                            v_274 = v_273 == v_156;
                            if (v_274) {
                                break;
                            }
                            v_275 = tries + 1u;
                            tries = v_275;
                        }
                        break;
                    }
                    v_276 = v_73 * 4u;
                    v_277 = v_276 >> 2u;
                    v_278 = NU.data[v_277];
                    v_279 = v_66 == 0u;
                    if (v_279) {
                        v_280 = v_69 * 4u;
                        v_281 = v_280 >> 2u;
                        NO.data[v_281] = v_278;
                        break;
                    }
                    v_282 = v_69 * 4u;
                    v_283 = v_282 >> 2u;
                    v_284 = NO.data[v_283];
                    v_285 = v_65 == 0u;
                    if (v_285) {
                        v_286 = as_type<float>(v_284);
                        v_287 = as_type<float>(v_278);
                        while (true) {
                            v_288 = v_66 == 1u;
                            if (v_288) {
                                v_289 = v_286 + v_287;
                                CombineF_ret_1 = v_289;
                                break;
                            }
                            v_290 = v_66 == 2u;
                            if (v_290) {
                                v_291 = v_286 * v_287;
                                CombineF_ret_1 = v_291;
                                break;
                            }
                            v_292 = v_284 & 2139095040u;
                            v_293 = v_292 == 2139095040u;
                            if (v_293) {
                                v_294 = v_284 & 8388607u;
                                v_295 = v_294 != 0u;
                                sc_14 = v_295;
                            } else {
                                sc_14 = v_293;
                            }
                            if (sc_14) {
                                sc_15 = sc_14;
                            } else {
                                v_296 = v_278 & 2139095040u;
                                v_297 = v_296 == 2139095040u;
                                if (v_297) {
                                    v_298 = v_278 & 8388607u;
                                    v_299 = v_298 != 0u;
                                    sc_16 = v_299;
                                } else {
                                    sc_16 = v_297;
                                }
                                sc_15 = sc_16;
                            }
                            if (sc_15) {
                                CombineF_ret_1 = as_type<float>(2143289344u);
                                break;
                            }
                            v_300 = v_66 == 3u;
                            if (v_300) {
                                v_301 = v_287 < v_286;
                                if (v_301) {
                                    cond_4 = v_287;
                                } else {
                                    cond_4 = v_286;
                                }
                                CombineF_ret_1 = cond_4;
                                break;
                            }
                            v_302 = v_287 > v_286;
                            if (v_302) {
                                cond_5 = v_287;
                            } else {
                                cond_5 = v_286;
                            }
                            CombineF_ret_1 = cond_5;
                            break;
                        }
                        v_303 = as_type<uint>(CombineF_ret_1);
                        NO.data[v_283] = v_303;
                    } else {
                        v_304 = int(v_284);
                        v_305 = int(v_278);
                        while (true) {
                            v_306 = v_66 == 1u;
                            if (v_306) {
                                v_307 = v_304 + v_305;
                                CombineI_ret = v_307;
                                break;
                            }
                            v_308 = v_66 == 2u;
                            if (v_308) {
                                v_309 = v_304 * v_305;
                                CombineI_ret = v_309;
                                break;
                            }
                            v_310 = v_66 == 3u;
                            if (v_310) {
                                v_311 = v_305 < v_304;
                                if (v_311) {
                                    cond_6 = v_305;
                                } else {
                                    cond_6 = v_304;
                                }
                                CombineI_ret = cond_6;
                                break;
                            }
                            v_312 = v_305 > v_304;
                            if (v_312) {
                                cond_7 = v_305;
                            } else {
                                cond_7 = v_304;
                            }
                            CombineI_ret = cond_7;
                            break;
                        }
                        v_313 = uint(CombineI_ret);
                        NO.data[v_283] = v_313;
                    }
                    break;
                }
                break;
            }
            break;
        }
        t_3 = 0u;
        while (true) {
            v_314 = np.tuples;
            v_315 = t_3 < v_314;
            if (!(v_315)) {
                break;
            }
            while (true) {
                base_2 = 0u;
                j_1 = 0u;
                while (true) {
                    v_316 = j_1 < 6u;
                    if (!(v_316)) {
                        Tuple_returned_1 = false;
                        break;
                    }
                    v_317 = np.k;
                    v_318 = j_1 < v_317;
                    if (v_318) {
                        v_319 = np.isz;
                        v_320 = np.ioff;
                        v_321 = t_3 * v_317;
                        v_322 = v_320 + v_321;
                        v_323 = v_322 + j_1;
                        while (true) {
                            v_324 = v_319 == 8u;
                            if (v_324) {
                                v_325 = v_323 * 8u;
                                v_326 = v_325 >> 2u;
                                v_327 = NI.data[v_326];
                                v_328 = v_325 + 4u;
                                v_329 = v_328 >> 2u;
                                v_330 = NI.data[v_329];
                                v_331 = int(v_327);
                                v_332 = v_327 & 2147483648u;
                                v_333 = v_332 != 0u;
                                if (v_333) {
                                    cond_8 = 4294967295u;
                                } else {
                                    cond_8 = 0u;
                                }
                                v_334 = v_330 == cond_8;
                                LoadIndex_ret_1 = v_334;
                                v_335 = v_331;
                                break;
                            }
                            v_336 = v_323 * 4u;
                            v_337 = v_336 >> 2u;
                            v_338 = NI.data[v_337];
                            v_339 = int(v_338);
                            LoadIndex_ret_1 = true;
                            v_335 = v_339;
                            break;
                        }
                        v_340 = !LoadIndex_ret_1;
                        if (v_340) {
                            jj_2 = 0u;
                            sc_17 = v_340;
                        } else {
                            t_4 = j_1;
                            v_341 = np.dims[t_4];
                            while (true) {
                                v_342 = int(v_341);
                                v_343 = v_335 < 0;
                                if (v_343) {
                                    v_344 = -v_342;
                                    v_345 = v_335 < v_344;
                                    if (v_345) {
                                        NormIndex_ret_1 = false;
                                        jj_3 = 0u;
                                        break;
                                    }
                                    v_346 = v_335 + v_342;
                                    v_347 = uint(v_346);
                                    NormIndex_ret_1 = true;
                                    jj_3 = v_347;
                                    break;
                                }
                                v_348 = v_335 >= v_342;
                                if (v_348) {
                                    NormIndex_ret_1 = false;
                                    jj_3 = 0u;
                                    break;
                                }
                                v_349 = uint(v_335);
                                NormIndex_ret_1 = true;
                                jj_3 = v_349;
                                break;
                            }
                            v_350 = !NormIndex_ret_1;
                            jj_2 = jj_3;
                            sc_17 = v_350;
                        }
                        if (sc_17) {
                            if (v_10) {
                                v_351 = np.opcode;
                                v_352 = v_351 != 0u;
                                sc_18 = v_352;
                            } else {
                                sc_18 = v_10;
                            }
                            if (sc_18) {
                                v_353 = v_321 + j_1;
                                v_354 = atomic_fetch_min_explicit((device atomic_uint*)&(NS.data[0u]), v_353, memory_order_relaxed);
                            }
                            Tuple_returned_1 = true;
                            break;
                        }
                        t_5 = j_1;
                        v_355 = np.strides[t_5];
                        v_356 = jj_2 * v_355;
                        v_357 = base_2 + v_356;
                        base_3 = v_357;
                    } else {
                        base_3 = base_2;
                    }
                    v_358 = j_1 + 1u;
                    base_2 = base_3;
                    j_1 = v_358;
                }
                if (Tuple_returned_1) {
                    break;
                }
                v_359 = np.t;
                v_360 = np.red;
                v_361 = np.ooff;
                v_362 = v_361 + base_2;
                v_363 = v_362 + v_9;
                v_364 = np.uoff;
                v_365 = np.slice;
                v_366 = t_3 * v_365;
                v_367 = v_364 + v_366;
                v_368 = v_367 + v_9;
                while (true) {
                    v_369 = v_359 == 5u;
                    if (v_369) {
                        v_370 = v_368 * 8u;
                        v_371 = v_370 >> 2u;
                        v_372 = NU.data[v_371];
                        v_373 = v_370 + 4u;
                        v_374 = v_373 >> 2u;
                        v_375 = NU.data[v_374];
                        v_376 = v_360 == 0u;
                        if (v_376) {
                            v_377 = v_363 * 8u;
                            v_378 = v_377 >> 2u;
                            NO.data[v_378] = v_372;
                            v_379 = v_377 + 4u;
                            v_380 = v_379 >> 2u;
                            NO.data[v_380] = v_375;
                            break;
                        }
                        v_381 = v_363 * 8u;
                        v_382 = v_381 >> 2u;
                        v_383 = NO.data[v_382];
                        v_384 = v_381 + 4u;
                        v_385 = v_384 >> 2u;
                        v_386 = NO.data[v_385];
                        while (true) {
                            v_387 = v_360 == 1u;
                            if (v_387) {
                                v_388 = v_383 + v_372;
                                v_389 = v_386 + v_375;
                                v_390 = v_388 < v_383;
                                if (v_390) {
                                    cond_9 = 1u;
                                } else {
                                    cond_9 = 0u;
                                }
                                v_391 = v_389 + cond_9;
                                Combine64_ret_lo_1 = v_388;
                                Combine64_ret_hi_1 = v_391;
                                break;
                            }
                            v_392 = v_360 == 2u;
                            if (v_392) {
                                v_393 = v_383 & 65535u;
                                v_394 = v_383 >> 16u;
                                v_395 = v_372 & 65535u;
                                v_396 = v_372 >> 16u;
                                v_397 = v_393 * v_395;
                                v_398 = v_393 * v_396;
                                v_399 = v_394 * v_395;
                                v_400 = v_394 * v_396;
                                v_401 = v_397 >> 16u;
                                v_402 = v_398 & 65535u;
                                v_403 = v_401 + v_402;
                                v_404 = v_399 & 65535u;
                                v_405 = v_403 + v_404;
                                v_406 = v_397 & 65535u;
                                v_407 = v_405 << 16u;
                                v_408 = v_406 | v_407;
                                v_409 = v_398 >> 16u;
                                v_410 = v_400 + v_409;
                                v_411 = v_399 >> 16u;
                                v_412 = v_410 + v_411;
                                v_413 = v_405 >> 16u;
                                v_414 = v_412 + v_413;
                                v_415 = v_383 * v_375;
                                v_416 = v_386 * v_372;
                                v_417 = v_415 + v_416;
                                v_418 = v_414 + v_417;
                                Combine64_ret_lo_1 = v_408;
                                Combine64_ret_hi_1 = v_418;
                                break;
                            }
                            v_419 = v_360 == 3u;
                            if (v_419) {
                                while (true) {
                                    v_420 = v_375 & 2147483648u;
                                    v_421 = v_420 != 0u;
                                    v_422 = v_386 & 2147483648u;
                                    v_423 = v_422 != 0u;
                                    v_424 = v_421 != v_423;
                                    if (v_424) {
                                        Less64_ret_2 = v_421;
                                        break;
                                    }
                                    v_425 = v_375 < v_386;
                                    if (v_425) {
                                        sc_19 = v_425;
                                    } else {
                                        v_426 = v_375 == v_386;
                                        if (v_426) {
                                            v_427 = v_372 < v_383;
                                            sc_20 = v_427;
                                        } else {
                                            sc_20 = v_426;
                                        }
                                        sc_19 = sc_20;
                                    }
                                    Less64_ret_2 = sc_19;
                                    break;
                                }
                                if (Less64_ret_2) {
                                    cond_lo_2 = v_372;
                                    cond_hi_2 = v_375;
                                } else {
                                    cond_lo_2 = v_383;
                                    cond_hi_2 = v_386;
                                }
                                Combine64_ret_lo_1 = cond_lo_2;
                                Combine64_ret_hi_1 = cond_hi_2;
                                break;
                            }
                            while (true) {
                                v_428 = v_386 & 2147483648u;
                                v_429 = v_428 != 0u;
                                v_430 = v_375 & 2147483648u;
                                v_431 = v_430 != 0u;
                                v_432 = v_429 != v_431;
                                if (v_432) {
                                    Less64_ret_3 = v_429;
                                    break;
                                }
                                v_433 = v_386 < v_375;
                                if (v_433) {
                                    sc_21 = v_433;
                                } else {
                                    v_434 = v_386 == v_375;
                                    if (v_434) {
                                        v_435 = v_383 < v_372;
                                        sc_22 = v_435;
                                    } else {
                                        sc_22 = v_434;
                                    }
                                    sc_21 = sc_22;
                                }
                                Less64_ret_3 = sc_21;
                                break;
                            }
                            if (Less64_ret_3) {
                                cond_lo_3 = v_372;
                                cond_hi_3 = v_375;
                            } else {
                                cond_lo_3 = v_383;
                                cond_hi_3 = v_386;
                            }
                            Combine64_ret_lo_1 = cond_lo_3;
                            Combine64_ret_hi_1 = cond_hi_3;
                            break;
                        }
                        NO.data[v_382] = Combine64_ret_lo_1;
                        NO.data[v_385] = Combine64_ret_hi_1;
                        break;
                    }
                    v_436 = v_359 == 1u;
                    if (v_436) {
                        while (true) {
                            v_437 = v_368 >> 1u;
                            v_438 = v_437 * 4u;
                            v_439 = v_438 >> 2u;
                            v_440 = NU.data[v_439];
                            v_441 = v_368 & 1u;
                            v_442 = v_441 * 16u;
                            v_443 = v_442 & 31u;
                            v_444 = v_440 >> ((v_443 & 31u));
                            v_445 = v_444 & 65535u;
                            break;
                        }
                        v_446 = v_363 & 1u;
                        v_447 = v_363 >> 1u;
                        v_448 = v_447 * 4u;
                        tries_1 = 0u;
                        while (true) {
                            v_449 = tries_1 < 1000000u;
                            if (!(v_449)) {
                                break;
                            }
                            v_450 = v_448 >> 2u;
                            v_451 = NO.data[v_450];
                            v_452 = v_446 * 16u;
                            v_453 = v_452 & 31u;
                            v_454 = v_451 >> ((v_453 & 31u));
                            v_455 = v_454 & 65535u;
                            v_456 = v_360 != 0u;
                            if (v_456) {
                                while (true) {
                                    v_457 = v_455 & 32768u;
                                    v_458 = v_457 << 16u;
                                    v_459 = v_455 >> 10u;
                                    v_460 = v_459 & 31u;
                                    v_461 = v_455 & 1023u;
                                    v_462 = v_460 == 31u;
                                    if (v_462) {
                                        v_463 = v_458 | 2139095040u;
                                        v_464 = v_461 << 13u;
                                        v_465 = v_463 | v_464;
                                        v_466 = as_type<float>(v_465);
                                        HalfToFloat_ret_2 = v_466;
                                        break;
                                    }
                                    v_467 = v_460 == 0u;
                                    if (v_467) {
                                        v_468 = v_461 == 0u;
                                        if (v_468) {
                                            v_469 = as_type<float>(v_458);
                                            HalfToFloat_ret_2 = v_469;
                                            break;
                                        }
                                        v_470 = float(v_461);
                                        v_471 = v_470 * (5.9604645e-08f);
                                        v_472 = as_type<uint>(v_471);
                                        v_473 = v_472 | v_458;
                                        v_474 = as_type<float>(v_473);
                                        HalfToFloat_ret_2 = v_474;
                                        break;
                                    }
                                    v_475 = v_460 + 112u;
                                    v_476 = v_475 << 23u;
                                    v_477 = v_458 | v_476;
                                    v_478 = v_461 << 13u;
                                    v_479 = v_477 | v_478;
                                    v_480 = as_type<float>(v_479);
                                    HalfToFloat_ret_2 = v_480;
                                    break;
                                }
                                while (true) {
                                    v_481 = v_445 & 32768u;
                                    v_482 = v_481 << 16u;
                                    v_483 = v_445 >> 10u;
                                    v_484 = v_483 & 31u;
                                    v_485 = v_445 & 1023u;
                                    v_486 = v_484 == 31u;
                                    if (v_486) {
                                        v_487 = v_482 | 2139095040u;
                                        v_488 = v_485 << 13u;
                                        v_489 = v_487 | v_488;
                                        v_490 = as_type<float>(v_489);
                                        HalfToFloat_ret_3 = v_490;
                                        break;
                                    }
                                    v_491 = v_484 == 0u;
                                    if (v_491) {
                                        v_492 = v_485 == 0u;
                                        if (v_492) {
                                            v_493 = as_type<float>(v_482);
                                            HalfToFloat_ret_3 = v_493;
                                            break;
                                        }
                                        v_494 = float(v_485);
                                        v_495 = v_494 * (5.9604645e-08f);
                                        v_496 = as_type<uint>(v_495);
                                        v_497 = v_496 | v_482;
                                        v_498 = as_type<float>(v_497);
                                        HalfToFloat_ret_3 = v_498;
                                        break;
                                    }
                                    v_499 = v_484 + 112u;
                                    v_500 = v_499 << 23u;
                                    v_501 = v_482 | v_500;
                                    v_502 = v_485 << 13u;
                                    v_503 = v_501 | v_502;
                                    v_504 = as_type<float>(v_503);
                                    HalfToFloat_ret_3 = v_504;
                                    break;
                                }
                                while (true) {
                                    v_505 = v_360 == 1u;
                                    if (v_505) {
                                        v_506 = HalfToFloat_ret_2 + HalfToFloat_ret_3;
                                        CombineF_ret_2 = v_506;
                                        break;
                                    }
                                    v_507 = v_360 == 2u;
                                    if (v_507) {
                                        v_508 = HalfToFloat_ret_2 * HalfToFloat_ret_3;
                                        CombineF_ret_2 = v_508;
                                        break;
                                    }
                                    v_509 = as_type<uint>(HalfToFloat_ret_2);
                                    v_510 = v_509 & 2139095040u;
                                    v_511 = v_510 == 2139095040u;
                                    if (v_511) {
                                        v_512 = v_509 & 8388607u;
                                        v_513 = v_512 != 0u;
                                        sc_23 = v_513;
                                    } else {
                                        sc_23 = v_511;
                                    }
                                    if (sc_23) {
                                        sc_24 = sc_23;
                                    } else {
                                        v_514 = as_type<uint>(HalfToFloat_ret_3);
                                        v_515 = v_514 & 2139095040u;
                                        v_516 = v_515 == 2139095040u;
                                        if (v_516) {
                                            v_517 = v_514 & 8388607u;
                                            v_518 = v_517 != 0u;
                                            sc_25 = v_518;
                                        } else {
                                            sc_25 = v_516;
                                        }
                                        sc_24 = sc_25;
                                    }
                                    if (sc_24) {
                                        CombineF_ret_2 = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_519 = v_360 == 3u;
                                    if (v_519) {
                                        v_520 = HalfToFloat_ret_3 < HalfToFloat_ret_2;
                                        if (v_520) {
                                            cond_10 = HalfToFloat_ret_3;
                                        } else {
                                            cond_10 = HalfToFloat_ret_2;
                                        }
                                        CombineF_ret_2 = cond_10;
                                        break;
                                    }
                                    v_521 = HalfToFloat_ret_3 > HalfToFloat_ret_2;
                                    if (v_521) {
                                        cond_11 = HalfToFloat_ret_3;
                                    } else {
                                        cond_11 = HalfToFloat_ret_2;
                                    }
                                    CombineF_ret_2 = cond_11;
                                    break;
                                }
                                while (true) {
                                    v_522 = as_type<uint>(CombineF_ret_2);
                                    v_523 = v_522 >> 16u;
                                    v_524 = v_523 & 32768u;
                                    v_525 = v_522 & 2147483647u;
                                    v_526 = v_525 > 2139095040u;
                                    if (v_526) {
                                        v_527 = v_524 | 32256u;
                                        FloatToHalf_ret_1 = v_527;
                                        break;
                                    }
                                    v_528 = v_525 >= 1199566848u;
                                    if (v_528) {
                                        v_529 = v_524 | 31744u;
                                        FloatToHalf_ret_1 = v_529;
                                        break;
                                    }
                                    v_530 = v_525 < 855638017u;
                                    if (v_530) {
                                        FloatToHalf_ret_1 = v_524;
                                        break;
                                    }
                                    v_531 = v_525 >> 23u;
                                    v_532 = v_531 < 113u;
                                    if (v_532) {
                                        v_533 = v_525 & 8388607u;
                                        v_534 = v_533 | 8388608u;
                                        v_535 = 126u - v_531;
                                        v_536 = v_535 & 31u;
                                        v_537 = v_534 >> ((v_536 & 31u));
                                        v_538 = 1u << ((v_536 & 31u));
                                        v_539 = v_538 - 1u;
                                        v_540 = v_534 & v_539;
                                        v_541 = v_535 - 1u;
                                        v_542 = v_541 & 31u;
                                        v_543 = 1u << ((v_542 & 31u));
                                        v_544 = v_540 > v_543;
                                        if (v_544) {
                                            sc_26 = v_544;
                                        } else {
                                            v_545 = v_540 == v_543;
                                            if (v_545) {
                                                v_546 = v_537 & 1u;
                                                v_547 = v_546 != 0u;
                                                sc_27 = v_547;
                                            } else {
                                                sc_27 = v_545;
                                            }
                                            sc_26 = sc_27;
                                        }
                                        if (sc_26) {
                                            v_548 = v_537 + 1u;
                                            q_2 = v_548;
                                        } else {
                                            q_2 = v_537;
                                        }
                                        v_549 = v_524 | q_2;
                                        FloatToHalf_ret_1 = v_549;
                                        break;
                                    }
                                    v_550 = v_525 & 8388607u;
                                    v_551 = v_531 - 112u;
                                    v_552 = v_551 << 10u;
                                    v_553 = v_550 >> 13u;
                                    v_554 = v_552 | v_553;
                                    v_555 = v_550 & 8191u;
                                    v_556 = v_555 > 4096u;
                                    if (v_556) {
                                        sc_28 = v_556;
                                    } else {
                                        v_557 = v_555 == 4096u;
                                        if (v_557) {
                                            v_558 = v_554 & 1u;
                                            v_559 = v_558 != 0u;
                                            sc_29 = v_559;
                                        } else {
                                            sc_29 = v_557;
                                        }
                                        sc_28 = sc_29;
                                    }
                                    if (sc_28) {
                                        v_560 = v_554 + 1u;
                                        q_3 = v_560;
                                    } else {
                                        q_3 = v_554;
                                    }
                                    v_561 = v_524 | q_3;
                                    FloatToHalf_ret_1 = v_561;
                                    break;
                                }
                                nb_1 = FloatToHalf_ret_1;
                            } else {
                                nb_1 = v_445;
                            }
                            v_562 = 65535u << ((v_453 & 31u));
                            v_563 = ~v_562;
                            v_564 = v_451 & v_563;
                            v_565 = nb_1 << ((v_453 & 31u));
                            v_566 = v_565 & v_562;
                            v_567 = v_564 | v_566;
                            t_6 = v_451;
                            v_568 = t_6;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(NO.data[v_450]), &v_568, v_567, memory_order_relaxed, memory_order_relaxed) && v_568 == t_6) {}
                            v_569 = v_568 == v_451;
                            if (v_569) {
                                break;
                            }
                            v_570 = tries_1 + 1u;
                            tries_1 = v_570;
                        }
                        break;
                    }
                    v_571 = v_368 * 4u;
                    v_572 = v_571 >> 2u;
                    v_573 = NU.data[v_572];
                    v_574 = v_360 == 0u;
                    if (v_574) {
                        v_575 = v_363 * 4u;
                        v_576 = v_575 >> 2u;
                        NO.data[v_576] = v_573;
                        break;
                    }
                    v_577 = v_363 * 4u;
                    v_578 = v_577 >> 2u;
                    v_579 = NO.data[v_578];
                    v_580 = v_359 == 0u;
                    if (v_580) {
                        v_581 = as_type<float>(v_579);
                        v_582 = as_type<float>(v_573);
                        while (true) {
                            v_583 = v_360 == 1u;
                            if (v_583) {
                                v_584 = v_581 + v_582;
                                CombineF_ret_3 = v_584;
                                break;
                            }
                            v_585 = v_360 == 2u;
                            if (v_585) {
                                v_586 = v_581 * v_582;
                                CombineF_ret_3 = v_586;
                                break;
                            }
                            v_587 = v_579 & 2139095040u;
                            v_588 = v_587 == 2139095040u;
                            if (v_588) {
                                v_589 = v_579 & 8388607u;
                                v_590 = v_589 != 0u;
                                sc_30 = v_590;
                            } else {
                                sc_30 = v_588;
                            }
                            if (sc_30) {
                                sc_31 = sc_30;
                            } else {
                                v_591 = v_573 & 2139095040u;
                                v_592 = v_591 == 2139095040u;
                                if (v_592) {
                                    v_593 = v_573 & 8388607u;
                                    v_594 = v_593 != 0u;
                                    sc_32 = v_594;
                                } else {
                                    sc_32 = v_592;
                                }
                                sc_31 = sc_32;
                            }
                            if (sc_31) {
                                CombineF_ret_3 = as_type<float>(2143289344u);
                                break;
                            }
                            v_595 = v_360 == 3u;
                            if (v_595) {
                                v_596 = v_582 < v_581;
                                if (v_596) {
                                    cond_12 = v_582;
                                } else {
                                    cond_12 = v_581;
                                }
                                CombineF_ret_3 = cond_12;
                                break;
                            }
                            v_597 = v_582 > v_581;
                            if (v_597) {
                                cond_13 = v_582;
                            } else {
                                cond_13 = v_581;
                            }
                            CombineF_ret_3 = cond_13;
                            break;
                        }
                        v_598 = as_type<uint>(CombineF_ret_3);
                        NO.data[v_578] = v_598;
                    } else {
                        v_599 = int(v_579);
                        v_600 = int(v_573);
                        while (true) {
                            v_601 = v_360 == 1u;
                            if (v_601) {
                                v_602 = v_599 + v_600;
                                CombineI_ret_1 = v_602;
                                break;
                            }
                            v_603 = v_360 == 2u;
                            if (v_603) {
                                v_604 = v_599 * v_600;
                                CombineI_ret_1 = v_604;
                                break;
                            }
                            v_605 = v_360 == 3u;
                            if (v_605) {
                                v_606 = v_600 < v_599;
                                if (v_606) {
                                    cond_14 = v_600;
                                } else {
                                    cond_14 = v_599;
                                }
                                CombineI_ret_1 = cond_14;
                                break;
                            }
                            v_607 = v_600 > v_599;
                            if (v_607) {
                                cond_15 = v_600;
                            } else {
                                cond_15 = v_599;
                            }
                            CombineI_ret_1 = cond_15;
                            break;
                        }
                        v_608 = uint(CombineI_ret_1);
                        NO.data[v_578] = v_608;
                    }
                    break;
                }
                break;
            }
            v_609 = t_3 + 1u;
            t_3 = v_609;
        }
        break;
    }
    return;
}

