// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ScatterParams_mem {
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
    uint rank;
    uint axis;
    uint axisLen;
    uint dims[6];
    uint dst[6];
    uint ist[6];
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ScatterParams_mem) == 124, "ScatterParams_mem size");
static_assert(__builtin_offsetof(ScatterParams_mem, mode) == 0, "ScatterParams_mem.mode offset");
static_assert(__builtin_offsetof(ScatterParams_mem, n) == 4, "ScatterParams_mem.n offset");
static_assert(__builtin_offsetof(ScatterParams_mem, t) == 8, "ScatterParams_mem.t offset");
static_assert(__builtin_offsetof(ScatterParams_mem, red) == 12, "ScatterParams_mem.red offset");
static_assert(__builtin_offsetof(ScatterParams_mem, isz) == 16, "ScatterParams_mem.isz offset");
static_assert(__builtin_offsetof(ScatterParams_mem, ioff) == 20, "ScatterParams_mem.ioff offset");
static_assert(__builtin_offsetof(ScatterParams_mem, uoff) == 24, "ScatterParams_mem.uoff offset");
static_assert(__builtin_offsetof(ScatterParams_mem, ooff) == 28, "ScatterParams_mem.ooff offset");
static_assert(__builtin_offsetof(ScatterParams_mem, gridX) == 32, "ScatterParams_mem.gridX offset");
static_assert(__builtin_offsetof(ScatterParams_mem, opcode) == 36, "ScatterParams_mem.opcode offset");
static_assert(__builtin_offsetof(ScatterParams_mem, rank) == 40, "ScatterParams_mem.rank offset");
static_assert(__builtin_offsetof(ScatterParams_mem, axis) == 44, "ScatterParams_mem.axis offset");
static_assert(__builtin_offsetof(ScatterParams_mem, axisLen) == 48, "ScatterParams_mem.axisLen offset");
static_assert(__builtin_offsetof(ScatterParams_mem, dims) == 52, "ScatterParams_mem.dims offset");
static_assert(__builtin_offsetof(ScatterParams_mem, dst) == 76, "ScatterParams_mem.dst offset");
static_assert(__builtin_offsetof(ScatterParams_mem, ist) == 100, "ScatterParams_mem.ist offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void ScElements(
    constant ScatterParams_mem& sp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& SO [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& SI [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& SU [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& SS [[buffer(4)]],
    uint3 ScElements_gid_in [[threadgroup_position_in_grid]],
    uint3 ScElements_tid_in [[thread_position_in_threadgroup]])
{
    thread uint3 ScElements_gid = uint3(ScElements_gid_in);
    thread uint3 ScElements_tid = uint3(ScElements_tid_in);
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
    uint rem;
    uint dbase;
    uint ibase;
    int d;
    bool v_16;
    uint v_17;
    uint v_18;
    bool v_19;
    uint v_20;
    bool v_21;
    bool sc_1;
    uint v_22;
    bool v_23;
    bool sc_2;
    int t;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    bool v_28;
    int t_1;
    uint v_29;
    uint v_30;
    uint v_31;
    int t_2;
    uint v_32;
    uint v_33;
    uint v_34;
    uint dbase_1;
    uint ibase_1;
    uint rem_1;
    uint dbase_2;
    uint ibase_2;
    int v_35;
    uint v_36;
    bool v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    bool v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    int v_48;
    uint v_49;
    bool v_50;
    uint cond;
    bool v_51;
    bool LoadIndex_ret;
    int v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    int v_56;
    bool v_57;
    uint tj;
    bool sc_3;
    uint v_58;
    int v_59;
    bool v_60;
    int v_61;
    bool v_62;
    bool NormIndex_ret;
    uint tj_1;
    int v_63;
    uint v_64;
    bool v_65;
    uint v_66;
    bool v_67;
    uint v_68;
    bool v_69;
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
    bool v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    bool v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    bool v_99;
    uint v_100;
    uint v_101;
    bool v_102;
    uint cond_1;
    uint v_103;
    uint Combine64_ret_lo;
    uint Combine64_ret_hi;
    bool v_104;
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
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    bool v_131;
    uint v_132;
    bool v_133;
    uint v_134;
    bool v_135;
    bool v_136;
    bool Less64_ret;
    bool v_137;
    bool sc_4;
    bool v_138;
    bool v_139;
    bool sc_5;
    uint cond_lo;
    uint cond_hi;
    uint v_140;
    bool v_141;
    uint v_142;
    bool v_143;
    bool v_144;
    bool Less64_ret_1;
    bool v_145;
    bool sc_6;
    bool v_146;
    bool v_147;
    bool sc_7;
    uint cond_lo_1;
    uint cond_hi_1;
    bool v_148;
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
    uint tries;
    bool v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    bool v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    bool v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    float v_178;
    float HalfToFloat_ret;
    bool v_179;
    bool v_180;
    float v_181;
    float v_182;
    float v_183;
    uint v_184;
    uint v_185;
    float v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    float v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    bool v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    float v_202;
    float HalfToFloat_ret_1;
    bool v_203;
    bool v_204;
    float v_205;
    float v_206;
    float v_207;
    uint v_208;
    uint v_209;
    float v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    float v_216;
    bool v_217;
    float v_218;
    float CombineF_ret;
    bool v_219;
    float v_220;
    uint v_221;
    uint v_222;
    bool v_223;
    uint v_224;
    bool v_225;
    bool sc_8;
    bool sc_9;
    uint v_226;
    uint v_227;
    bool v_228;
    uint v_229;
    bool v_230;
    bool sc_10;
    bool v_231;
    bool v_232;
    float cond_2;
    bool v_233;
    float cond_3;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    bool v_238;
    uint v_239;
    uint FloatToHalf_ret;
    bool v_240;
    uint v_241;
    bool v_242;
    uint v_243;
    bool v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    bool v_256;
    bool sc_11;
    bool v_257;
    uint v_258;
    bool v_259;
    bool sc_12;
    uint v_260;
    uint q;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    bool v_268;
    bool sc_13;
    bool v_269;
    uint v_270;
    bool v_271;
    bool sc_14;
    uint v_272;
    uint q_1;
    uint v_273;
    uint nb;
    uint v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint t_3;
    bool v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    bool v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    bool v_292;
    float v_293;
    float v_294;
    bool v_295;
    float v_296;
    float CombineF_ret_1;
    bool v_297;
    float v_298;
    uint v_299;
    bool v_300;
    uint v_301;
    bool v_302;
    bool sc_15;
    bool sc_16;
    uint v_303;
    bool v_304;
    uint v_305;
    bool v_306;
    bool sc_17;
    bool v_307;
    bool v_308;
    float cond_4;
    bool v_309;
    float cond_5;
    uint v_310;
    int v_311;
    int v_312;
    bool v_313;
    int v_314;
    int CombineI_ret;
    bool v_315;
    int v_316;
    bool v_317;
    bool v_318;
    int cond_6;
    bool v_319;
    int cond_7;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint j;
    bool v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    bool v_330;
    uint v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    int v_337;
    uint v_338;
    bool v_339;
    uint cond_8;
    bool v_340;
    bool LoadIndex_ret_1;
    int v_341;
    uint v_342;
    uint v_343;
    uint v_344;
    int v_345;
    bool v_346;
    uint tj_2;
    bool sc_18;
    uint v_347;
    int v_348;
    bool v_349;
    int v_350;
    bool v_351;
    bool NormIndex_ret_1;
    uint tj_3;
    int v_352;
    uint v_353;
    bool v_354;
    uint v_355;
    bool v_356;
    uint v_357;
    bool v_358;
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
    uint t_4;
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
    v = ScElements_gid;
    v_1 = ScElements_tid;
    while (true) {
        v_2 = sp.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = v_9 == 0u;
        if (v_10) {
            v_11 = sp.opcode;
            v_12 = v_11 != 0u;
            sc = v_12;
        } else {
            sc = v_10;
        }
        if (sc) {
            v_13 = sp.opcode;
            SS.data[1u] = v_13;
        }
        v_14 = sp.n;
        v_15 = v_9 >= v_14;
        if (v_15) {
            break;
        }
        rem = v_9;
        dbase = 0u;
        ibase = 0u;
        d = 5;
        while (true) {
            v_16 = d >= 0;
            if (!(v_16)) {
                break;
            }
            v_17 = uint(d);
            v_18 = sp.rank;
            v_19 = v_17 < v_18;
            if (v_19) {
                v_20 = sp.mode;
                v_21 = v_20 == 1u;
                if (v_21) {
                    sc_1 = v_21;
                } else {
                    v_22 = sp.axis;
                    v_23 = v_17 != v_22;
                    sc_1 = v_23;
                }
                sc_2 = sc_1;
            } else {
                sc_2 = v_19;
            }
            if (sc_2) {
                t = d;
                v_24 = sp.dims[t];
                v_25 = rem % v_24;
                v_26 = rem / v_24;
                v_27 = sp.axis;
                v_28 = v_17 != v_27;
                if (v_28) {
                    t_1 = d;
                    v_29 = sp.dst[t_1];
                    v_30 = v_25 * v_29;
                    v_31 = dbase + v_30;
                    t_2 = d;
                    v_32 = sp.ist[t_2];
                    v_33 = v_25 * v_32;
                    v_34 = ibase + v_33;
                    dbase_1 = v_31;
                    ibase_1 = v_34;
                } else {
                    dbase_1 = dbase;
                    ibase_1 = ibase;
                }
                rem_1 = v_26;
                dbase_2 = dbase_1;
                ibase_2 = ibase_1;
            } else {
                rem_1 = rem;
                dbase_2 = dbase;
                ibase_2 = ibase;
            }
            v_35 = d - 1;
            rem = rem_1;
            dbase = dbase_2;
            ibase = ibase_2;
            d = v_35;
        }
        v_36 = sp.mode;
        v_37 = v_36 == 1u;
        if (v_37) {
            while (true) {
                v_38 = sp.isz;
                v_39 = sp.ioff;
                v_40 = v_39 + v_9;
                while (true) {
                    v_41 = v_38 == 8u;
                    if (v_41) {
                        v_42 = v_40 * 8u;
                        v_43 = v_42 >> 2u;
                        v_44 = SI.data[v_43];
                        v_45 = v_42 + 4u;
                        v_46 = v_45 >> 2u;
                        v_47 = SI.data[v_46];
                        v_48 = int(v_44);
                        v_49 = v_44 & 2147483648u;
                        v_50 = v_49 != 0u;
                        if (v_50) {
                            cond = 4294967295u;
                        } else {
                            cond = 0u;
                        }
                        v_51 = v_47 == cond;
                        LoadIndex_ret = v_51;
                        v_52 = v_48;
                        break;
                    }
                    v_53 = v_40 * 4u;
                    v_54 = v_53 >> 2u;
                    v_55 = SI.data[v_54];
                    v_56 = int(v_55);
                    LoadIndex_ret = true;
                    v_52 = v_56;
                    break;
                }
                v_57 = !LoadIndex_ret;
                if (v_57) {
                    tj = 0u;
                    sc_3 = v_57;
                } else {
                    v_58 = sp.axisLen;
                    while (true) {
                        v_59 = int(v_58);
                        v_60 = v_52 < 0;
                        if (v_60) {
                            v_61 = -v_59;
                            v_62 = v_52 < v_61;
                            if (v_62) {
                                NormIndex_ret = false;
                                tj_1 = 0u;
                                break;
                            }
                            v_63 = v_52 + v_59;
                            v_64 = uint(v_63);
                            NormIndex_ret = true;
                            tj_1 = v_64;
                            break;
                        }
                        v_65 = v_52 >= v_59;
                        if (v_65) {
                            NormIndex_ret = false;
                            tj_1 = 0u;
                            break;
                        }
                        v_66 = uint(v_52);
                        NormIndex_ret = true;
                        tj_1 = v_66;
                        break;
                    }
                    v_67 = !NormIndex_ret;
                    tj = tj_1;
                    sc_3 = v_67;
                }
                if (sc_3) {
                    v_68 = sp.opcode;
                    v_69 = v_68 != 0u;
                    if (v_69) {
                        v_70 = atomic_fetch_min_explicit((device atomic_uint*)&(SS.data[0u]), v_9, memory_order_relaxed);
                    }
                    break;
                }
                v_71 = sp.t;
                v_72 = sp.red;
                v_73 = sp.ooff;
                v_74 = v_73 + dbase;
                v_75 = sp.axis;
                v_76 = sp.dst[v_75];
                v_77 = tj * v_76;
                v_78 = v_74 + v_77;
                v_79 = sp.uoff;
                v_80 = v_79 + v_9;
                while (true) {
                    v_81 = v_71 == 5u;
                    if (v_81) {
                        v_82 = v_80 * 8u;
                        v_83 = v_82 >> 2u;
                        v_84 = SU.data[v_83];
                        v_85 = v_82 + 4u;
                        v_86 = v_85 >> 2u;
                        v_87 = SU.data[v_86];
                        v_88 = v_72 == 0u;
                        if (v_88) {
                            v_89 = v_78 * 8u;
                            v_90 = v_89 >> 2u;
                            SO.data[v_90] = v_84;
                            v_91 = v_89 + 4u;
                            v_92 = v_91 >> 2u;
                            SO.data[v_92] = v_87;
                            break;
                        }
                        v_93 = v_78 * 8u;
                        v_94 = v_93 >> 2u;
                        v_95 = SO.data[v_94];
                        v_96 = v_93 + 4u;
                        v_97 = v_96 >> 2u;
                        v_98 = SO.data[v_97];
                        while (true) {
                            v_99 = v_72 == 1u;
                            if (v_99) {
                                v_100 = v_95 + v_84;
                                v_101 = v_98 + v_87;
                                v_102 = v_100 < v_95;
                                if (v_102) {
                                    cond_1 = 1u;
                                } else {
                                    cond_1 = 0u;
                                }
                                v_103 = v_101 + cond_1;
                                Combine64_ret_lo = v_100;
                                Combine64_ret_hi = v_103;
                                break;
                            }
                            v_104 = v_72 == 2u;
                            if (v_104) {
                                v_105 = v_95 & 65535u;
                                v_106 = v_95 >> 16u;
                                v_107 = v_84 & 65535u;
                                v_108 = v_84 >> 16u;
                                v_109 = v_105 * v_107;
                                v_110 = v_105 * v_108;
                                v_111 = v_106 * v_107;
                                v_112 = v_106 * v_108;
                                v_113 = v_109 >> 16u;
                                v_114 = v_110 & 65535u;
                                v_115 = v_113 + v_114;
                                v_116 = v_111 & 65535u;
                                v_117 = v_115 + v_116;
                                v_118 = v_109 & 65535u;
                                v_119 = v_117 << 16u;
                                v_120 = v_118 | v_119;
                                v_121 = v_110 >> 16u;
                                v_122 = v_112 + v_121;
                                v_123 = v_111 >> 16u;
                                v_124 = v_122 + v_123;
                                v_125 = v_117 >> 16u;
                                v_126 = v_124 + v_125;
                                v_127 = v_95 * v_87;
                                v_128 = v_98 * v_84;
                                v_129 = v_127 + v_128;
                                v_130 = v_126 + v_129;
                                Combine64_ret_lo = v_120;
                                Combine64_ret_hi = v_130;
                                break;
                            }
                            v_131 = v_72 == 3u;
                            if (v_131) {
                                while (true) {
                                    v_132 = v_87 & 2147483648u;
                                    v_133 = v_132 != 0u;
                                    v_134 = v_98 & 2147483648u;
                                    v_135 = v_134 != 0u;
                                    v_136 = v_133 != v_135;
                                    if (v_136) {
                                        Less64_ret = v_133;
                                        break;
                                    }
                                    v_137 = v_87 < v_98;
                                    if (v_137) {
                                        sc_4 = v_137;
                                    } else {
                                        v_138 = v_87 == v_98;
                                        if (v_138) {
                                            v_139 = v_84 < v_95;
                                            sc_5 = v_139;
                                        } else {
                                            sc_5 = v_138;
                                        }
                                        sc_4 = sc_5;
                                    }
                                    Less64_ret = sc_4;
                                    break;
                                }
                                if (Less64_ret) {
                                    cond_lo = v_84;
                                    cond_hi = v_87;
                                } else {
                                    cond_lo = v_95;
                                    cond_hi = v_98;
                                }
                                Combine64_ret_lo = cond_lo;
                                Combine64_ret_hi = cond_hi;
                                break;
                            }
                            while (true) {
                                v_140 = v_98 & 2147483648u;
                                v_141 = v_140 != 0u;
                                v_142 = v_87 & 2147483648u;
                                v_143 = v_142 != 0u;
                                v_144 = v_141 != v_143;
                                if (v_144) {
                                    Less64_ret_1 = v_141;
                                    break;
                                }
                                v_145 = v_98 < v_87;
                                if (v_145) {
                                    sc_6 = v_145;
                                } else {
                                    v_146 = v_98 == v_87;
                                    if (v_146) {
                                        v_147 = v_95 < v_84;
                                        sc_7 = v_147;
                                    } else {
                                        sc_7 = v_146;
                                    }
                                    sc_6 = sc_7;
                                }
                                Less64_ret_1 = sc_6;
                                break;
                            }
                            if (Less64_ret_1) {
                                cond_lo_1 = v_84;
                                cond_hi_1 = v_87;
                            } else {
                                cond_lo_1 = v_95;
                                cond_hi_1 = v_98;
                            }
                            Combine64_ret_lo = cond_lo_1;
                            Combine64_ret_hi = cond_hi_1;
                            break;
                        }
                        SO.data[v_94] = Combine64_ret_lo;
                        SO.data[v_97] = Combine64_ret_hi;
                        break;
                    }
                    v_148 = v_71 == 1u;
                    if (v_148) {
                        while (true) {
                            v_149 = v_80 >> 1u;
                            v_150 = v_149 * 4u;
                            v_151 = v_150 >> 2u;
                            v_152 = SU.data[v_151];
                            v_153 = v_80 & 1u;
                            v_154 = v_153 * 16u;
                            v_155 = v_154 & 31u;
                            v_156 = v_152 >> ((v_155 & 31u));
                            v_157 = v_156 & 65535u;
                            break;
                        }
                        v_158 = v_78 & 1u;
                        v_159 = v_78 >> 1u;
                        v_160 = v_159 * 4u;
                        tries = 0u;
                        while (true) {
                            v_161 = tries < 1000000u;
                            if (!(v_161)) {
                                break;
                            }
                            v_162 = v_160 >> 2u;
                            v_163 = SO.data[v_162];
                            v_164 = v_158 * 16u;
                            v_165 = v_164 & 31u;
                            v_166 = v_163 >> ((v_165 & 31u));
                            v_167 = v_166 & 65535u;
                            v_168 = v_72 != 0u;
                            if (v_168) {
                                while (true) {
                                    v_169 = v_167 & 32768u;
                                    v_170 = v_169 << 16u;
                                    v_171 = v_167 >> 10u;
                                    v_172 = v_171 & 31u;
                                    v_173 = v_167 & 1023u;
                                    v_174 = v_172 == 31u;
                                    if (v_174) {
                                        v_175 = v_170 | 2139095040u;
                                        v_176 = v_173 << 13u;
                                        v_177 = v_175 | v_176;
                                        v_178 = as_type<float>(v_177);
                                        HalfToFloat_ret = v_178;
                                        break;
                                    }
                                    v_179 = v_172 == 0u;
                                    if (v_179) {
                                        v_180 = v_173 == 0u;
                                        if (v_180) {
                                            v_181 = as_type<float>(v_170);
                                            HalfToFloat_ret = v_181;
                                            break;
                                        }
                                        v_182 = float(v_173);
                                        v_183 = v_182 * (5.9604645e-08f);
                                        v_184 = as_type<uint>(v_183);
                                        v_185 = v_184 | v_170;
                                        v_186 = as_type<float>(v_185);
                                        HalfToFloat_ret = v_186;
                                        break;
                                    }
                                    v_187 = v_172 + 112u;
                                    v_188 = v_187 << 23u;
                                    v_189 = v_170 | v_188;
                                    v_190 = v_173 << 13u;
                                    v_191 = v_189 | v_190;
                                    v_192 = as_type<float>(v_191);
                                    HalfToFloat_ret = v_192;
                                    break;
                                }
                                while (true) {
                                    v_193 = v_157 & 32768u;
                                    v_194 = v_193 << 16u;
                                    v_195 = v_157 >> 10u;
                                    v_196 = v_195 & 31u;
                                    v_197 = v_157 & 1023u;
                                    v_198 = v_196 == 31u;
                                    if (v_198) {
                                        v_199 = v_194 | 2139095040u;
                                        v_200 = v_197 << 13u;
                                        v_201 = v_199 | v_200;
                                        v_202 = as_type<float>(v_201);
                                        HalfToFloat_ret_1 = v_202;
                                        break;
                                    }
                                    v_203 = v_196 == 0u;
                                    if (v_203) {
                                        v_204 = v_197 == 0u;
                                        if (v_204) {
                                            v_205 = as_type<float>(v_194);
                                            HalfToFloat_ret_1 = v_205;
                                            break;
                                        }
                                        v_206 = float(v_197);
                                        v_207 = v_206 * (5.9604645e-08f);
                                        v_208 = as_type<uint>(v_207);
                                        v_209 = v_208 | v_194;
                                        v_210 = as_type<float>(v_209);
                                        HalfToFloat_ret_1 = v_210;
                                        break;
                                    }
                                    v_211 = v_196 + 112u;
                                    v_212 = v_211 << 23u;
                                    v_213 = v_194 | v_212;
                                    v_214 = v_197 << 13u;
                                    v_215 = v_213 | v_214;
                                    v_216 = as_type<float>(v_215);
                                    HalfToFloat_ret_1 = v_216;
                                    break;
                                }
                                while (true) {
                                    v_217 = v_72 == 1u;
                                    if (v_217) {
                                        v_218 = HalfToFloat_ret + HalfToFloat_ret_1;
                                        CombineF_ret = v_218;
                                        break;
                                    }
                                    v_219 = v_72 == 2u;
                                    if (v_219) {
                                        v_220 = HalfToFloat_ret * HalfToFloat_ret_1;
                                        CombineF_ret = v_220;
                                        break;
                                    }
                                    v_221 = as_type<uint>(HalfToFloat_ret);
                                    v_222 = v_221 & 2139095040u;
                                    v_223 = v_222 == 2139095040u;
                                    if (v_223) {
                                        v_224 = v_221 & 8388607u;
                                        v_225 = v_224 != 0u;
                                        sc_8 = v_225;
                                    } else {
                                        sc_8 = v_223;
                                    }
                                    if (sc_8) {
                                        sc_9 = sc_8;
                                    } else {
                                        v_226 = as_type<uint>(HalfToFloat_ret_1);
                                        v_227 = v_226 & 2139095040u;
                                        v_228 = v_227 == 2139095040u;
                                        if (v_228) {
                                            v_229 = v_226 & 8388607u;
                                            v_230 = v_229 != 0u;
                                            sc_10 = v_230;
                                        } else {
                                            sc_10 = v_228;
                                        }
                                        sc_9 = sc_10;
                                    }
                                    if (sc_9) {
                                        CombineF_ret = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_231 = v_72 == 3u;
                                    if (v_231) {
                                        v_232 = HalfToFloat_ret_1 < HalfToFloat_ret;
                                        if (v_232) {
                                            cond_2 = HalfToFloat_ret_1;
                                        } else {
                                            cond_2 = HalfToFloat_ret;
                                        }
                                        CombineF_ret = cond_2;
                                        break;
                                    }
                                    v_233 = HalfToFloat_ret_1 > HalfToFloat_ret;
                                    if (v_233) {
                                        cond_3 = HalfToFloat_ret_1;
                                    } else {
                                        cond_3 = HalfToFloat_ret;
                                    }
                                    CombineF_ret = cond_3;
                                    break;
                                }
                                while (true) {
                                    v_234 = as_type<uint>(CombineF_ret);
                                    v_235 = v_234 >> 16u;
                                    v_236 = v_235 & 32768u;
                                    v_237 = v_234 & 2147483647u;
                                    v_238 = v_237 > 2139095040u;
                                    if (v_238) {
                                        v_239 = v_236 | 32256u;
                                        FloatToHalf_ret = v_239;
                                        break;
                                    }
                                    v_240 = v_237 >= 1199566848u;
                                    if (v_240) {
                                        v_241 = v_236 | 31744u;
                                        FloatToHalf_ret = v_241;
                                        break;
                                    }
                                    v_242 = v_237 < 855638017u;
                                    if (v_242) {
                                        FloatToHalf_ret = v_236;
                                        break;
                                    }
                                    v_243 = v_237 >> 23u;
                                    v_244 = v_243 < 113u;
                                    if (v_244) {
                                        v_245 = v_237 & 8388607u;
                                        v_246 = v_245 | 8388608u;
                                        v_247 = 126u - v_243;
                                        v_248 = v_247 & 31u;
                                        v_249 = v_246 >> ((v_248 & 31u));
                                        v_250 = 1u << ((v_248 & 31u));
                                        v_251 = v_250 - 1u;
                                        v_252 = v_246 & v_251;
                                        v_253 = v_247 - 1u;
                                        v_254 = v_253 & 31u;
                                        v_255 = 1u << ((v_254 & 31u));
                                        v_256 = v_252 > v_255;
                                        if (v_256) {
                                            sc_11 = v_256;
                                        } else {
                                            v_257 = v_252 == v_255;
                                            if (v_257) {
                                                v_258 = v_249 & 1u;
                                                v_259 = v_258 != 0u;
                                                sc_12 = v_259;
                                            } else {
                                                sc_12 = v_257;
                                            }
                                            sc_11 = sc_12;
                                        }
                                        if (sc_11) {
                                            v_260 = v_249 + 1u;
                                            q = v_260;
                                        } else {
                                            q = v_249;
                                        }
                                        v_261 = v_236 | q;
                                        FloatToHalf_ret = v_261;
                                        break;
                                    }
                                    v_262 = v_237 & 8388607u;
                                    v_263 = v_243 - 112u;
                                    v_264 = v_263 << 10u;
                                    v_265 = v_262 >> 13u;
                                    v_266 = v_264 | v_265;
                                    v_267 = v_262 & 8191u;
                                    v_268 = v_267 > 4096u;
                                    if (v_268) {
                                        sc_13 = v_268;
                                    } else {
                                        v_269 = v_267 == 4096u;
                                        if (v_269) {
                                            v_270 = v_266 & 1u;
                                            v_271 = v_270 != 0u;
                                            sc_14 = v_271;
                                        } else {
                                            sc_14 = v_269;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_272 = v_266 + 1u;
                                        q_1 = v_272;
                                    } else {
                                        q_1 = v_266;
                                    }
                                    v_273 = v_236 | q_1;
                                    FloatToHalf_ret = v_273;
                                    break;
                                }
                                nb = FloatToHalf_ret;
                            } else {
                                nb = v_157;
                            }
                            v_274 = 65535u << ((v_165 & 31u));
                            v_275 = ~v_274;
                            v_276 = v_163 & v_275;
                            v_277 = nb << ((v_165 & 31u));
                            v_278 = v_277 & v_274;
                            v_279 = v_276 | v_278;
                            t_3 = v_163;
                            v_280 = t_3;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(SO.data[v_162]), &v_280, v_279, memory_order_relaxed, memory_order_relaxed) && v_280 == t_3) {}
                            v_281 = v_280 == v_163;
                            if (v_281) {
                                break;
                            }
                            v_282 = tries + 1u;
                            tries = v_282;
                        }
                        break;
                    }
                    v_283 = v_80 * 4u;
                    v_284 = v_283 >> 2u;
                    v_285 = SU.data[v_284];
                    v_286 = v_72 == 0u;
                    if (v_286) {
                        v_287 = v_78 * 4u;
                        v_288 = v_287 >> 2u;
                        SO.data[v_288] = v_285;
                        break;
                    }
                    v_289 = v_78 * 4u;
                    v_290 = v_289 >> 2u;
                    v_291 = SO.data[v_290];
                    v_292 = v_71 == 0u;
                    if (v_292) {
                        v_293 = as_type<float>(v_291);
                        v_294 = as_type<float>(v_285);
                        while (true) {
                            v_295 = v_72 == 1u;
                            if (v_295) {
                                v_296 = v_293 + v_294;
                                CombineF_ret_1 = v_296;
                                break;
                            }
                            v_297 = v_72 == 2u;
                            if (v_297) {
                                v_298 = v_293 * v_294;
                                CombineF_ret_1 = v_298;
                                break;
                            }
                            v_299 = v_291 & 2139095040u;
                            v_300 = v_299 == 2139095040u;
                            if (v_300) {
                                v_301 = v_291 & 8388607u;
                                v_302 = v_301 != 0u;
                                sc_15 = v_302;
                            } else {
                                sc_15 = v_300;
                            }
                            if (sc_15) {
                                sc_16 = sc_15;
                            } else {
                                v_303 = v_285 & 2139095040u;
                                v_304 = v_303 == 2139095040u;
                                if (v_304) {
                                    v_305 = v_285 & 8388607u;
                                    v_306 = v_305 != 0u;
                                    sc_17 = v_306;
                                } else {
                                    sc_17 = v_304;
                                }
                                sc_16 = sc_17;
                            }
                            if (sc_16) {
                                CombineF_ret_1 = as_type<float>(2143289344u);
                                break;
                            }
                            v_307 = v_72 == 3u;
                            if (v_307) {
                                v_308 = v_294 < v_293;
                                if (v_308) {
                                    cond_4 = v_294;
                                } else {
                                    cond_4 = v_293;
                                }
                                CombineF_ret_1 = cond_4;
                                break;
                            }
                            v_309 = v_294 > v_293;
                            if (v_309) {
                                cond_5 = v_294;
                            } else {
                                cond_5 = v_293;
                            }
                            CombineF_ret_1 = cond_5;
                            break;
                        }
                        v_310 = as_type<uint>(CombineF_ret_1);
                        SO.data[v_290] = v_310;
                    } else {
                        v_311 = int(v_291);
                        v_312 = int(v_285);
                        while (true) {
                            v_313 = v_72 == 1u;
                            if (v_313) {
                                v_314 = v_311 + v_312;
                                CombineI_ret = v_314;
                                break;
                            }
                            v_315 = v_72 == 2u;
                            if (v_315) {
                                v_316 = v_311 * v_312;
                                CombineI_ret = v_316;
                                break;
                            }
                            v_317 = v_72 == 3u;
                            if (v_317) {
                                v_318 = v_312 < v_311;
                                if (v_318) {
                                    cond_6 = v_312;
                                } else {
                                    cond_6 = v_311;
                                }
                                CombineI_ret = cond_6;
                                break;
                            }
                            v_319 = v_312 > v_311;
                            if (v_319) {
                                cond_7 = v_312;
                            } else {
                                cond_7 = v_311;
                            }
                            CombineI_ret = cond_7;
                            break;
                        }
                        v_320 = uint(CombineI_ret);
                        SO.data[v_290] = v_320;
                    }
                    break;
                }
                break;
            }
            break;
        }
        v_321 = sp.axis;
        v_322 = sp.dims[v_321];
        v_323 = sp.ist[v_321];
        j = 0u;
        while (true) {
            v_324 = j < v_322;
            if (!(v_324)) {
                break;
            }
            v_325 = j * v_323;
            v_326 = ibase + v_325;
            while (true) {
                v_327 = sp.isz;
                v_328 = sp.ioff;
                v_329 = v_328 + v_326;
                while (true) {
                    v_330 = v_327 == 8u;
                    if (v_330) {
                        v_331 = v_329 * 8u;
                        v_332 = v_331 >> 2u;
                        v_333 = SI.data[v_332];
                        v_334 = v_331 + 4u;
                        v_335 = v_334 >> 2u;
                        v_336 = SI.data[v_335];
                        v_337 = int(v_333);
                        v_338 = v_333 & 2147483648u;
                        v_339 = v_338 != 0u;
                        if (v_339) {
                            cond_8 = 4294967295u;
                        } else {
                            cond_8 = 0u;
                        }
                        v_340 = v_336 == cond_8;
                        LoadIndex_ret_1 = v_340;
                        v_341 = v_337;
                        break;
                    }
                    v_342 = v_329 * 4u;
                    v_343 = v_342 >> 2u;
                    v_344 = SI.data[v_343];
                    v_345 = int(v_344);
                    LoadIndex_ret_1 = true;
                    v_341 = v_345;
                    break;
                }
                v_346 = !LoadIndex_ret_1;
                if (v_346) {
                    tj_2 = 0u;
                    sc_18 = v_346;
                } else {
                    v_347 = sp.axisLen;
                    while (true) {
                        v_348 = int(v_347);
                        v_349 = v_341 < 0;
                        if (v_349) {
                            v_350 = -v_348;
                            v_351 = v_341 < v_350;
                            if (v_351) {
                                NormIndex_ret_1 = false;
                                tj_3 = 0u;
                                break;
                            }
                            v_352 = v_341 + v_348;
                            v_353 = uint(v_352);
                            NormIndex_ret_1 = true;
                            tj_3 = v_353;
                            break;
                        }
                        v_354 = v_341 >= v_348;
                        if (v_354) {
                            NormIndex_ret_1 = false;
                            tj_3 = 0u;
                            break;
                        }
                        v_355 = uint(v_341);
                        NormIndex_ret_1 = true;
                        tj_3 = v_355;
                        break;
                    }
                    v_356 = !NormIndex_ret_1;
                    tj_2 = tj_3;
                    sc_18 = v_356;
                }
                if (sc_18) {
                    v_357 = sp.opcode;
                    v_358 = v_357 != 0u;
                    if (v_358) {
                        v_359 = atomic_fetch_min_explicit((device atomic_uint*)&(SS.data[0u]), v_326, memory_order_relaxed);
                    }
                    break;
                }
                v_360 = sp.t;
                v_361 = sp.red;
                v_362 = sp.ooff;
                v_363 = v_362 + dbase;
                v_364 = sp.dst[v_321];
                v_365 = tj_2 * v_364;
                v_366 = v_363 + v_365;
                v_367 = sp.uoff;
                v_368 = v_367 + v_326;
                while (true) {
                    v_369 = v_360 == 5u;
                    if (v_369) {
                        v_370 = v_368 * 8u;
                        v_371 = v_370 >> 2u;
                        v_372 = SU.data[v_371];
                        v_373 = v_370 + 4u;
                        v_374 = v_373 >> 2u;
                        v_375 = SU.data[v_374];
                        v_376 = v_361 == 0u;
                        if (v_376) {
                            v_377 = v_366 * 8u;
                            v_378 = v_377 >> 2u;
                            SO.data[v_378] = v_372;
                            v_379 = v_377 + 4u;
                            v_380 = v_379 >> 2u;
                            SO.data[v_380] = v_375;
                            break;
                        }
                        v_381 = v_366 * 8u;
                        v_382 = v_381 >> 2u;
                        v_383 = SO.data[v_382];
                        v_384 = v_381 + 4u;
                        v_385 = v_384 >> 2u;
                        v_386 = SO.data[v_385];
                        while (true) {
                            v_387 = v_361 == 1u;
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
                            v_392 = v_361 == 2u;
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
                            v_419 = v_361 == 3u;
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
                        SO.data[v_382] = Combine64_ret_lo_1;
                        SO.data[v_385] = Combine64_ret_hi_1;
                        break;
                    }
                    v_436 = v_360 == 1u;
                    if (v_436) {
                        while (true) {
                            v_437 = v_368 >> 1u;
                            v_438 = v_437 * 4u;
                            v_439 = v_438 >> 2u;
                            v_440 = SU.data[v_439];
                            v_441 = v_368 & 1u;
                            v_442 = v_441 * 16u;
                            v_443 = v_442 & 31u;
                            v_444 = v_440 >> ((v_443 & 31u));
                            v_445 = v_444 & 65535u;
                            break;
                        }
                        v_446 = v_366 & 1u;
                        v_447 = v_366 >> 1u;
                        v_448 = v_447 * 4u;
                        tries_1 = 0u;
                        while (true) {
                            v_449 = tries_1 < 1000000u;
                            if (!(v_449)) {
                                break;
                            }
                            v_450 = v_448 >> 2u;
                            v_451 = SO.data[v_450];
                            v_452 = v_446 * 16u;
                            v_453 = v_452 & 31u;
                            v_454 = v_451 >> ((v_453 & 31u));
                            v_455 = v_454 & 65535u;
                            v_456 = v_361 != 0u;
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
                                    v_505 = v_361 == 1u;
                                    if (v_505) {
                                        v_506 = HalfToFloat_ret_2 + HalfToFloat_ret_3;
                                        CombineF_ret_2 = v_506;
                                        break;
                                    }
                                    v_507 = v_361 == 2u;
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
                                    v_519 = v_361 == 3u;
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
                            t_4 = v_451;
                            v_568 = t_4;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(SO.data[v_450]), &v_568, v_567, memory_order_relaxed, memory_order_relaxed) && v_568 == t_4) {}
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
                    v_573 = SU.data[v_572];
                    v_574 = v_361 == 0u;
                    if (v_574) {
                        v_575 = v_366 * 4u;
                        v_576 = v_575 >> 2u;
                        SO.data[v_576] = v_573;
                        break;
                    }
                    v_577 = v_366 * 4u;
                    v_578 = v_577 >> 2u;
                    v_579 = SO.data[v_578];
                    v_580 = v_360 == 0u;
                    if (v_580) {
                        v_581 = as_type<float>(v_579);
                        v_582 = as_type<float>(v_573);
                        while (true) {
                            v_583 = v_361 == 1u;
                            if (v_583) {
                                v_584 = v_581 + v_582;
                                CombineF_ret_3 = v_584;
                                break;
                            }
                            v_585 = v_361 == 2u;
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
                            v_595 = v_361 == 3u;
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
                        SO.data[v_578] = v_598;
                    } else {
                        v_599 = int(v_579);
                        v_600 = int(v_573);
                        while (true) {
                            v_601 = v_361 == 1u;
                            if (v_601) {
                                v_602 = v_599 + v_600;
                                CombineI_ret_1 = v_602;
                                break;
                            }
                            v_603 = v_361 == 2u;
                            if (v_603) {
                                v_604 = v_599 * v_600;
                                CombineI_ret_1 = v_604;
                                break;
                            }
                            v_605 = v_361 == 3u;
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
                        SO.data[v_578] = v_608;
                    }
                    break;
                }
                break;
            }
            v_609 = j + 1u;
            j = v_609;
        }
        break;
    }
    return;
}

