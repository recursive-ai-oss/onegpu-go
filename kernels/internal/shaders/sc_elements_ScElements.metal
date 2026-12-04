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
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 ScElements_gid = uint3(ScElements_gid_in);
    thread uint3 ScElements_tid = uint3(ScElements_tid_in);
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
    bool v_11;
    uint v_12;
    bool v_13;
    bool sc;
    uint v_14;
    uint v_15;
    bool v_16;
    uint rem;
    uint dbase;
    uint ibase;
    int d;
    bool v_17;
    uint v_18;
    uint v_19;
    bool v_20;
    uint v_21;
    bool v_22;
    bool sc_1;
    uint v_23;
    bool v_24;
    bool sc_2;
    int t;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    bool v_29;
    int t_1;
    uint v_30;
    uint v_31;
    uint v_32;
    int t_2;
    uint v_33;
    uint v_34;
    uint v_35;
    uint dbase_1;
    uint ibase_1;
    uint rem_1;
    uint dbase_2;
    uint ibase_2;
    int v_36;
    uint v_37;
    bool v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    bool v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    int v_49;
    uint v_50;
    bool v_51;
    uint cond;
    bool v_52;
    bool LoadIndex_ret;
    int v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    int v_57;
    bool v_58;
    uint tj;
    bool sc_3;
    uint v_59;
    int v_60;
    bool v_61;
    int v_62;
    bool v_63;
    bool NormIndex_ret;
    uint tj_1;
    int v_64;
    uint v_65;
    bool v_66;
    uint v_67;
    bool v_68;
    uint v_69;
    bool v_70;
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
    bool v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    bool v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    bool v_100;
    uint v_101;
    uint v_102;
    bool v_103;
    uint cond_1;
    uint v_104;
    uint Combine64_ret_lo;
    uint Combine64_ret_hi;
    bool v_105;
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
    uint v_131;
    bool v_132;
    uint v_133;
    bool v_134;
    uint v_135;
    bool v_136;
    bool v_137;
    bool Less64_ret;
    bool v_138;
    bool sc_4;
    bool v_139;
    bool v_140;
    bool sc_5;
    uint cond_lo;
    uint cond_hi;
    uint v_141;
    bool v_142;
    uint v_143;
    bool v_144;
    bool v_145;
    bool Less64_ret_1;
    bool v_146;
    bool sc_6;
    bool v_147;
    bool v_148;
    bool sc_7;
    uint cond_lo_1;
    uint cond_hi_1;
    bool v_149;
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
    uint tries;
    bool v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    bool v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    bool v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    float v_179;
    float HalfToFloat_ret;
    bool v_180;
    bool v_181;
    float v_182;
    float v_183;
    float v_184;
    uint v_185;
    uint v_186;
    float v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    float v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    bool v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    float v_203;
    float HalfToFloat_ret_1;
    bool v_204;
    bool v_205;
    float v_206;
    float v_207;
    float v_208;
    uint v_209;
    uint v_210;
    float v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    float v_217;
    bool v_218;
    float v_219;
    float CombineF_ret;
    bool v_220;
    float v_221;
    uint v_222;
    uint v_223;
    bool v_224;
    uint v_225;
    bool v_226;
    bool sc_8;
    bool sc_9;
    uint v_227;
    uint v_228;
    bool v_229;
    uint v_230;
    bool v_231;
    bool sc_10;
    uint v_232;
    uint v_233;
    uint v_234;
    bool v_235;
    bool v_236;
    bool v_237;
    float cond_2;
    bool v_238;
    float cond_3;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    bool v_243;
    uint v_244;
    uint FloatToHalf_ret;
    bool v_245;
    uint v_246;
    bool v_247;
    uint v_248;
    bool v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    bool v_261;
    bool sc_11;
    bool v_262;
    uint v_263;
    bool v_264;
    bool sc_12;
    uint v_265;
    uint q;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    bool v_273;
    bool sc_13;
    bool v_274;
    uint v_275;
    bool v_276;
    bool sc_14;
    uint v_277;
    uint q_1;
    uint v_278;
    uint nb;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint t_3;
    bool v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    bool v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    bool v_297;
    float v_298;
    float v_299;
    bool v_300;
    float v_301;
    float CombineF_ret_1;
    bool v_302;
    float v_303;
    uint v_304;
    bool v_305;
    uint v_306;
    bool v_307;
    bool sc_15;
    bool sc_16;
    uint v_308;
    bool v_309;
    uint v_310;
    bool v_311;
    bool sc_17;
    uint v_312;
    uint v_313;
    bool v_314;
    bool v_315;
    bool v_316;
    float cond_4;
    bool v_317;
    float cond_5;
    uint v_318;
    int v_319;
    int v_320;
    bool v_321;
    int v_322;
    int CombineI_ret;
    bool v_323;
    int v_324;
    bool v_325;
    bool v_326;
    int cond_6;
    bool v_327;
    int cond_7;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint j;
    bool v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    bool v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    uint v_344;
    int v_345;
    uint v_346;
    bool v_347;
    uint cond_8;
    bool v_348;
    bool LoadIndex_ret_1;
    int v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    int v_353;
    bool v_354;
    uint tj_2;
    bool sc_18;
    uint v_355;
    int v_356;
    bool v_357;
    int v_358;
    bool v_359;
    bool NormIndex_ret_1;
    uint tj_3;
    int v_360;
    uint v_361;
    bool v_362;
    uint v_363;
    bool v_364;
    uint v_365;
    bool v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    bool v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint v_383;
    bool v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    bool v_395;
    uint v_396;
    uint v_397;
    bool v_398;
    uint cond_9;
    uint v_399;
    uint Combine64_ret_lo_1;
    uint Combine64_ret_hi_1;
    bool v_400;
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
    uint v_419;
    uint v_420;
    uint v_421;
    uint v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    uint v_426;
    bool v_427;
    uint v_428;
    bool v_429;
    uint v_430;
    bool v_431;
    bool v_432;
    bool Less64_ret_2;
    bool v_433;
    bool sc_19;
    bool v_434;
    bool v_435;
    bool sc_20;
    uint cond_lo_2;
    uint cond_hi_2;
    uint v_436;
    bool v_437;
    uint v_438;
    bool v_439;
    bool v_440;
    bool Less64_ret_3;
    bool v_441;
    bool sc_21;
    bool v_442;
    bool v_443;
    bool sc_22;
    uint cond_lo_3;
    uint cond_hi_3;
    bool v_444;
    uint v_445;
    uint v_446;
    uint v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    uint v_456;
    uint tries_1;
    bool v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    bool v_464;
    uint v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    uint v_469;
    bool v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    float v_474;
    float HalfToFloat_ret_2;
    bool v_475;
    bool v_476;
    float v_477;
    float v_478;
    float v_479;
    uint v_480;
    uint v_481;
    float v_482;
    uint v_483;
    uint v_484;
    uint v_485;
    uint v_486;
    uint v_487;
    float v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    uint v_493;
    bool v_494;
    uint v_495;
    uint v_496;
    uint v_497;
    float v_498;
    float HalfToFloat_ret_3;
    bool v_499;
    bool v_500;
    float v_501;
    float v_502;
    float v_503;
    uint v_504;
    uint v_505;
    float v_506;
    uint v_507;
    uint v_508;
    uint v_509;
    uint v_510;
    uint v_511;
    float v_512;
    bool v_513;
    float v_514;
    float CombineF_ret_2;
    bool v_515;
    float v_516;
    uint v_517;
    uint v_518;
    bool v_519;
    uint v_520;
    bool v_521;
    bool sc_23;
    bool sc_24;
    uint v_522;
    uint v_523;
    bool v_524;
    uint v_525;
    bool v_526;
    bool sc_25;
    uint v_527;
    uint v_528;
    uint v_529;
    bool v_530;
    bool v_531;
    bool v_532;
    float cond_10;
    bool v_533;
    float cond_11;
    uint v_534;
    uint v_535;
    uint v_536;
    uint v_537;
    bool v_538;
    uint v_539;
    uint FloatToHalf_ret_1;
    bool v_540;
    uint v_541;
    bool v_542;
    uint v_543;
    bool v_544;
    uint v_545;
    uint v_546;
    uint v_547;
    uint v_548;
    uint v_549;
    uint v_550;
    uint v_551;
    uint v_552;
    uint v_553;
    uint v_554;
    uint v_555;
    bool v_556;
    bool sc_26;
    bool v_557;
    uint v_558;
    bool v_559;
    bool sc_27;
    uint v_560;
    uint q_2;
    uint v_561;
    uint v_562;
    uint v_563;
    uint v_564;
    uint v_565;
    uint v_566;
    uint v_567;
    bool v_568;
    bool sc_28;
    bool v_569;
    uint v_570;
    bool v_571;
    bool sc_29;
    uint v_572;
    uint q_3;
    uint v_573;
    uint nb_1;
    uint v_574;
    uint v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    uint v_580;
    uint t_4;
    bool v_581;
    uint v_582;
    uint v_583;
    uint v_584;
    uint v_585;
    bool v_586;
    uint v_587;
    uint v_588;
    uint v_589;
    uint v_590;
    uint v_591;
    bool v_592;
    float v_593;
    float v_594;
    bool v_595;
    float v_596;
    float CombineF_ret_3;
    bool v_597;
    float v_598;
    uint v_599;
    bool v_600;
    uint v_601;
    bool v_602;
    bool sc_30;
    bool sc_31;
    uint v_603;
    bool v_604;
    uint v_605;
    bool v_606;
    bool sc_32;
    uint v_607;
    uint v_608;
    bool v_609;
    bool v_610;
    bool v_611;
    float cond_12;
    bool v_612;
    float cond_13;
    uint v_613;
    int v_614;
    int v_615;
    bool v_616;
    int v_617;
    int CombineI_ret_1;
    bool v_618;
    int v_619;
    bool v_620;
    bool v_621;
    int cond_14;
    bool v_622;
    int cond_15;
    uint v_623;
    uint v_624;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ScElements_gid;
    v_2 = ScElements_tid;
    while (true) {
        v_3 = sp.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = v_10 == 0u;
        if (v_11) {
            v_12 = sp.opcode;
            v_13 = v_12 != 0u;
            sc = v_13;
        } else {
            sc = v_11;
        }
        if (sc) {
            v_14 = sp.opcode;
            SS.data[1u] = v_14;
        }
        v_15 = sp.n;
        v_16 = v_10 >= v_15;
        if (v_16) {
            break;
        }
        rem = v_10;
        dbase = 0u;
        ibase = 0u;
        d = 5;
        while (true) {
            v_17 = d >= 0;
            if (!(v_17)) {
                break;
            }
            v_18 = uint(d);
            v_19 = sp.rank;
            v_20 = v_18 < v_19;
            if (v_20) {
                v_21 = sp.mode;
                v_22 = v_21 == 1u;
                if (v_22) {
                    sc_1 = v_22;
                } else {
                    v_23 = sp.axis;
                    v_24 = v_18 != v_23;
                    sc_1 = v_24;
                }
                sc_2 = sc_1;
            } else {
                sc_2 = v_20;
            }
            if (sc_2) {
                t = d;
                v_25 = sp.dims[t];
                v_26 = rem % v_25;
                v_27 = rem / v_25;
                v_28 = sp.axis;
                v_29 = v_18 != v_28;
                if (v_29) {
                    t_1 = d;
                    v_30 = sp.dst[t_1];
                    v_31 = v_26 * v_30;
                    v_32 = dbase + v_31;
                    t_2 = d;
                    v_33 = sp.ist[t_2];
                    v_34 = v_26 * v_33;
                    v_35 = ibase + v_34;
                    dbase_1 = v_32;
                    ibase_1 = v_35;
                } else {
                    dbase_1 = dbase;
                    ibase_1 = ibase;
                }
                rem_1 = v_27;
                dbase_2 = dbase_1;
                ibase_2 = ibase_1;
            } else {
                rem_1 = rem;
                dbase_2 = dbase;
                ibase_2 = ibase;
            }
            v_36 = d - 1;
            rem = rem_1;
            dbase = dbase_2;
            ibase = ibase_2;
            d = v_36;
        }
        v_37 = sp.mode;
        v_38 = v_37 == 1u;
        if (v_38) {
            while (true) {
                v_39 = sp.isz;
                v_40 = sp.ioff;
                v_41 = v_40 + v_10;
                while (true) {
                    v_42 = v_39 == 8u;
                    if (v_42) {
                        v_43 = v_41 * 8u;
                        v_44 = v_43 >> 2u;
                        v_45 = SI.data[v_44];
                        v_46 = v_43 + 4u;
                        v_47 = v_46 >> 2u;
                        v_48 = SI.data[v_47];
                        v_49 = int(v_45);
                        v_50 = v_45 & 2147483648u;
                        v_51 = v_50 != 0u;
                        if (v_51) {
                            cond = 4294967295u;
                        } else {
                            cond = 0u;
                        }
                        v_52 = v_48 == cond;
                        LoadIndex_ret = v_52;
                        v_53 = v_49;
                        break;
                    }
                    v_54 = v_41 * 4u;
                    v_55 = v_54 >> 2u;
                    v_56 = SI.data[v_55];
                    v_57 = int(v_56);
                    LoadIndex_ret = true;
                    v_53 = v_57;
                    break;
                }
                v_58 = !LoadIndex_ret;
                if (v_58) {
                    tj = 0u;
                    sc_3 = v_58;
                } else {
                    v_59 = sp.axisLen;
                    while (true) {
                        v_60 = int(v_59);
                        v_61 = v_53 < 0;
                        if (v_61) {
                            v_62 = -v_60;
                            v_63 = v_53 < v_62;
                            if (v_63) {
                                NormIndex_ret = false;
                                tj_1 = 0u;
                                break;
                            }
                            v_64 = v_53 + v_60;
                            v_65 = uint(v_64);
                            NormIndex_ret = true;
                            tj_1 = v_65;
                            break;
                        }
                        v_66 = v_53 >= v_60;
                        if (v_66) {
                            NormIndex_ret = false;
                            tj_1 = 0u;
                            break;
                        }
                        v_67 = uint(v_53);
                        NormIndex_ret = true;
                        tj_1 = v_67;
                        break;
                    }
                    v_68 = !NormIndex_ret;
                    tj = tj_1;
                    sc_3 = v_68;
                }
                if (sc_3) {
                    v_69 = sp.opcode;
                    v_70 = v_69 != 0u;
                    if (v_70) {
                        v_71 = atomic_fetch_min_explicit((device atomic_uint*)&(SS.data[0u]), v_10, memory_order_relaxed);
                    }
                    break;
                }
                v_72 = sp.t;
                v_73 = sp.red;
                v_74 = sp.ooff;
                v_75 = v_74 + dbase;
                v_76 = sp.axis;
                v_77 = sp.dst[v_76];
                v_78 = tj * v_77;
                v_79 = v_75 + v_78;
                v_80 = sp.uoff;
                v_81 = v_80 + v_10;
                while (true) {
                    v_82 = v_72 == 5u;
                    if (v_82) {
                        v_83 = v_81 * 8u;
                        v_84 = v_83 >> 2u;
                        v_85 = SU.data[v_84];
                        v_86 = v_83 + 4u;
                        v_87 = v_86 >> 2u;
                        v_88 = SU.data[v_87];
                        v_89 = v_73 == 0u;
                        if (v_89) {
                            v_90 = v_79 * 8u;
                            v_91 = v_90 >> 2u;
                            SO.data[v_91] = v_85;
                            v_92 = v_90 + 4u;
                            v_93 = v_92 >> 2u;
                            SO.data[v_93] = v_88;
                            break;
                        }
                        v_94 = v_79 * 8u;
                        v_95 = v_94 >> 2u;
                        v_96 = SO.data[v_95];
                        v_97 = v_94 + 4u;
                        v_98 = v_97 >> 2u;
                        v_99 = SO.data[v_98];
                        while (true) {
                            v_100 = v_73 == 1u;
                            if (v_100) {
                                v_101 = v_96 + v_85;
                                v_102 = v_99 + v_88;
                                v_103 = v_101 < v_96;
                                if (v_103) {
                                    cond_1 = 1u;
                                } else {
                                    cond_1 = 0u;
                                }
                                v_104 = v_102 + cond_1;
                                Combine64_ret_lo = v_101;
                                Combine64_ret_hi = v_104;
                                break;
                            }
                            v_105 = v_73 == 2u;
                            if (v_105) {
                                v_106 = v_96 & 65535u;
                                v_107 = v_96 >> 16u;
                                v_108 = v_85 & 65535u;
                                v_109 = v_85 >> 16u;
                                v_110 = v_106 * v_108;
                                v_111 = v_106 * v_109;
                                v_112 = v_107 * v_108;
                                v_113 = v_107 * v_109;
                                v_114 = v_110 >> 16u;
                                v_115 = v_111 & 65535u;
                                v_116 = v_114 + v_115;
                                v_117 = v_112 & 65535u;
                                v_118 = v_116 + v_117;
                                v_119 = v_110 & 65535u;
                                v_120 = v_118 << 16u;
                                v_121 = v_119 | v_120;
                                v_122 = v_111 >> 16u;
                                v_123 = v_113 + v_122;
                                v_124 = v_112 >> 16u;
                                v_125 = v_123 + v_124;
                                v_126 = v_118 >> 16u;
                                v_127 = v_125 + v_126;
                                v_128 = v_96 * v_88;
                                v_129 = v_99 * v_85;
                                v_130 = v_128 + v_129;
                                v_131 = v_127 + v_130;
                                Combine64_ret_lo = v_121;
                                Combine64_ret_hi = v_131;
                                break;
                            }
                            v_132 = v_73 == 3u;
                            if (v_132) {
                                while (true) {
                                    v_133 = v_88 & 2147483648u;
                                    v_134 = v_133 != 0u;
                                    v_135 = v_99 & 2147483648u;
                                    v_136 = v_135 != 0u;
                                    v_137 = v_134 != v_136;
                                    if (v_137) {
                                        Less64_ret = v_134;
                                        break;
                                    }
                                    v_138 = v_88 < v_99;
                                    if (v_138) {
                                        sc_4 = v_138;
                                    } else {
                                        v_139 = v_88 == v_99;
                                        if (v_139) {
                                            v_140 = v_85 < v_96;
                                            sc_5 = v_140;
                                        } else {
                                            sc_5 = v_139;
                                        }
                                        sc_4 = sc_5;
                                    }
                                    Less64_ret = sc_4;
                                    break;
                                }
                                if (Less64_ret) {
                                    cond_lo = v_85;
                                    cond_hi = v_88;
                                } else {
                                    cond_lo = v_96;
                                    cond_hi = v_99;
                                }
                                Combine64_ret_lo = cond_lo;
                                Combine64_ret_hi = cond_hi;
                                break;
                            }
                            while (true) {
                                v_141 = v_99 & 2147483648u;
                                v_142 = v_141 != 0u;
                                v_143 = v_88 & 2147483648u;
                                v_144 = v_143 != 0u;
                                v_145 = v_142 != v_144;
                                if (v_145) {
                                    Less64_ret_1 = v_142;
                                    break;
                                }
                                v_146 = v_99 < v_88;
                                if (v_146) {
                                    sc_6 = v_146;
                                } else {
                                    v_147 = v_99 == v_88;
                                    if (v_147) {
                                        v_148 = v_96 < v_85;
                                        sc_7 = v_148;
                                    } else {
                                        sc_7 = v_147;
                                    }
                                    sc_6 = sc_7;
                                }
                                Less64_ret_1 = sc_6;
                                break;
                            }
                            if (Less64_ret_1) {
                                cond_lo_1 = v_85;
                                cond_hi_1 = v_88;
                            } else {
                                cond_lo_1 = v_96;
                                cond_hi_1 = v_99;
                            }
                            Combine64_ret_lo = cond_lo_1;
                            Combine64_ret_hi = cond_hi_1;
                            break;
                        }
                        SO.data[v_95] = Combine64_ret_lo;
                        SO.data[v_98] = Combine64_ret_hi;
                        break;
                    }
                    v_149 = v_72 == 1u;
                    if (v_149) {
                        while (true) {
                            v_150 = v_81 >> 1u;
                            v_151 = v_150 * 4u;
                            v_152 = v_151 >> 2u;
                            v_153 = SU.data[v_152];
                            v_154 = v_81 & 1u;
                            v_155 = v_154 * 16u;
                            v_156 = v_155 & 31u;
                            v_157 = v_153 >> ((v_156 & 31u));
                            v_158 = v_157 & 65535u;
                            break;
                        }
                        v_159 = v_79 & 1u;
                        v_160 = v_79 >> 1u;
                        v_161 = v_160 * 4u;
                        tries = 0u;
                        while (true) {
                            v_162 = tries < 1000000u;
                            if (!(v_162)) {
                                break;
                            }
                            v_163 = v_161 >> 2u;
                            v_164 = SO.data[v_163];
                            v_165 = v_159 * 16u;
                            v_166 = v_165 & 31u;
                            v_167 = v_164 >> ((v_166 & 31u));
                            v_168 = v_167 & 65535u;
                            v_169 = v_73 != 0u;
                            if (v_169) {
                                while (true) {
                                    v_170 = v_168 & 32768u;
                                    v_171 = v_170 << 16u;
                                    v_172 = v_168 >> 10u;
                                    v_173 = v_172 & 31u;
                                    v_174 = v_168 & 1023u;
                                    v_175 = v_173 == 31u;
                                    if (v_175) {
                                        v_176 = v_171 | 2139095040u;
                                        v_177 = v_174 << 13u;
                                        v_178 = v_176 | v_177;
                                        v_179 = as_type<float>(v_178);
                                        HalfToFloat_ret = v_179;
                                        break;
                                    }
                                    v_180 = v_173 == 0u;
                                    if (v_180) {
                                        v_181 = v_174 == 0u;
                                        if (v_181) {
                                            v_182 = as_type<float>(v_171);
                                            HalfToFloat_ret = v_182;
                                            break;
                                        }
                                        v_183 = float(v_174);
                                        v_184 = v_183 * (5.9604645e-08f);
                                        v_185 = as_type<uint>(v_184);
                                        v_186 = v_185 | v_171;
                                        v_187 = as_type<float>(v_186);
                                        HalfToFloat_ret = v_187;
                                        break;
                                    }
                                    v_188 = v_173 + 112u;
                                    v_189 = v_188 << 23u;
                                    v_190 = v_171 | v_189;
                                    v_191 = v_174 << 13u;
                                    v_192 = v_190 | v_191;
                                    v_193 = as_type<float>(v_192);
                                    HalfToFloat_ret = v_193;
                                    break;
                                }
                                while (true) {
                                    v_194 = v_158 & 32768u;
                                    v_195 = v_194 << 16u;
                                    v_196 = v_158 >> 10u;
                                    v_197 = v_196 & 31u;
                                    v_198 = v_158 & 1023u;
                                    v_199 = v_197 == 31u;
                                    if (v_199) {
                                        v_200 = v_195 | 2139095040u;
                                        v_201 = v_198 << 13u;
                                        v_202 = v_200 | v_201;
                                        v_203 = as_type<float>(v_202);
                                        HalfToFloat_ret_1 = v_203;
                                        break;
                                    }
                                    v_204 = v_197 == 0u;
                                    if (v_204) {
                                        v_205 = v_198 == 0u;
                                        if (v_205) {
                                            v_206 = as_type<float>(v_195);
                                            HalfToFloat_ret_1 = v_206;
                                            break;
                                        }
                                        v_207 = float(v_198);
                                        v_208 = v_207 * (5.9604645e-08f);
                                        v_209 = as_type<uint>(v_208);
                                        v_210 = v_209 | v_195;
                                        v_211 = as_type<float>(v_210);
                                        HalfToFloat_ret_1 = v_211;
                                        break;
                                    }
                                    v_212 = v_197 + 112u;
                                    v_213 = v_212 << 23u;
                                    v_214 = v_195 | v_213;
                                    v_215 = v_198 << 13u;
                                    v_216 = v_214 | v_215;
                                    v_217 = as_type<float>(v_216);
                                    HalfToFloat_ret_1 = v_217;
                                    break;
                                }
                                while (true) {
                                    v_218 = v_73 == 1u;
                                    if (v_218) {
                                        v_219 = HalfToFloat_ret + HalfToFloat_ret_1;
                                        CombineF_ret = v_219;
                                        break;
                                    }
                                    v_220 = v_73 == 2u;
                                    if (v_220) {
                                        v_221 = HalfToFloat_ret * HalfToFloat_ret_1;
                                        CombineF_ret = v_221;
                                        break;
                                    }
                                    v_222 = as_type<uint>(HalfToFloat_ret);
                                    v_223 = v_222 & 2139095040u;
                                    v_224 = v_223 == 2139095040u;
                                    if (v_224) {
                                        v_225 = v_222 & 8388607u;
                                        v_226 = v_225 != 0u;
                                        sc_8 = v_226;
                                    } else {
                                        sc_8 = v_224;
                                    }
                                    if (sc_8) {
                                        sc_9 = sc_8;
                                    } else {
                                        v_227 = as_type<uint>(HalfToFloat_ret_1);
                                        v_228 = v_227 & 2139095040u;
                                        v_229 = v_228 == 2139095040u;
                                        if (v_229) {
                                            v_230 = v_227 & 8388607u;
                                            v_231 = v_230 != 0u;
                                            sc_10 = v_231;
                                        } else {
                                            sc_10 = v_229;
                                        }
                                        sc_9 = sc_10;
                                    }
                                    if (sc_9) {
                                        CombineF_ret = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_232 = as_type<uint>(HalfToFloat_ret_1);
                                    v_233 = v_222 | v_232;
                                    v_234 = v_233 & 2147483647u;
                                    v_235 = v_234 == 0u;
                                    if (v_235) {
                                        CombineF_ret = HalfToFloat_ret;
                                        break;
                                    }
                                    v_236 = v_73 == 3u;
                                    if (v_236) {
                                        v_237 = HalfToFloat_ret_1 < HalfToFloat_ret;
                                        if (v_237) {
                                            cond_2 = HalfToFloat_ret_1;
                                        } else {
                                            cond_2 = HalfToFloat_ret;
                                        }
                                        CombineF_ret = cond_2;
                                        break;
                                    }
                                    v_238 = HalfToFloat_ret_1 > HalfToFloat_ret;
                                    if (v_238) {
                                        cond_3 = HalfToFloat_ret_1;
                                    } else {
                                        cond_3 = HalfToFloat_ret;
                                    }
                                    CombineF_ret = cond_3;
                                    break;
                                }
                                while (true) {
                                    v_239 = as_type<uint>(CombineF_ret);
                                    v_240 = v_239 >> 16u;
                                    v_241 = v_240 & 32768u;
                                    v_242 = v_239 & 2147483647u;
                                    v_243 = v_242 > 2139095040u;
                                    if (v_243) {
                                        v_244 = v_241 | 32256u;
                                        FloatToHalf_ret = v_244;
                                        break;
                                    }
                                    v_245 = v_242 >= 1199566848u;
                                    if (v_245) {
                                        v_246 = v_241 | 31744u;
                                        FloatToHalf_ret = v_246;
                                        break;
                                    }
                                    v_247 = v_242 < 855638017u;
                                    if (v_247) {
                                        FloatToHalf_ret = v_241;
                                        break;
                                    }
                                    v_248 = v_242 >> 23u;
                                    v_249 = v_248 < 113u;
                                    if (v_249) {
                                        v_250 = v_242 & 8388607u;
                                        v_251 = v_250 | 8388608u;
                                        v_252 = 126u - v_248;
                                        v_253 = v_252 & 31u;
                                        v_254 = v_251 >> ((v_253 & 31u));
                                        v_255 = 1u << ((v_253 & 31u));
                                        v_256 = v_255 - 1u;
                                        v_257 = v_251 & v_256;
                                        v_258 = v_252 - 1u;
                                        v_259 = v_258 & 31u;
                                        v_260 = 1u << ((v_259 & 31u));
                                        v_261 = v_257 > v_260;
                                        if (v_261) {
                                            sc_11 = v_261;
                                        } else {
                                            v_262 = v_257 == v_260;
                                            if (v_262) {
                                                v_263 = v_254 & 1u;
                                                v_264 = v_263 != 0u;
                                                sc_12 = v_264;
                                            } else {
                                                sc_12 = v_262;
                                            }
                                            sc_11 = sc_12;
                                        }
                                        if (sc_11) {
                                            v_265 = v_254 + 1u;
                                            q = v_265;
                                        } else {
                                            q = v_254;
                                        }
                                        v_266 = v_241 | q;
                                        FloatToHalf_ret = v_266;
                                        break;
                                    }
                                    v_267 = v_242 & 8388607u;
                                    v_268 = v_248 - 112u;
                                    v_269 = v_268 << 10u;
                                    v_270 = v_267 >> 13u;
                                    v_271 = v_269 | v_270;
                                    v_272 = v_267 & 8191u;
                                    v_273 = v_272 > 4096u;
                                    if (v_273) {
                                        sc_13 = v_273;
                                    } else {
                                        v_274 = v_272 == 4096u;
                                        if (v_274) {
                                            v_275 = v_271 & 1u;
                                            v_276 = v_275 != 0u;
                                            sc_14 = v_276;
                                        } else {
                                            sc_14 = v_274;
                                        }
                                        sc_13 = sc_14;
                                    }
                                    if (sc_13) {
                                        v_277 = v_271 + 1u;
                                        q_1 = v_277;
                                    } else {
                                        q_1 = v_271;
                                    }
                                    v_278 = v_241 | q_1;
                                    FloatToHalf_ret = v_278;
                                    break;
                                }
                                nb = FloatToHalf_ret;
                            } else {
                                nb = v_158;
                            }
                            v_279 = 65535u << ((v_166 & 31u));
                            v_280 = ~v_279;
                            v_281 = v_164 & v_280;
                            v_282 = nb << ((v_166 & 31u));
                            v_283 = v_282 & v_279;
                            v_284 = v_281 | v_283;
                            t_3 = v_164;
                            v_285 = t_3;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(SO.data[v_163]), &v_285, v_284, memory_order_relaxed, memory_order_relaxed) && v_285 == t_3) {}
                            v_286 = v_285 == v_164;
                            if (v_286) {
                                break;
                            }
                            v_287 = tries + 1u;
                            tries = v_287;
                        }
                        break;
                    }
                    v_288 = v_81 * 4u;
                    v_289 = v_288 >> 2u;
                    v_290 = SU.data[v_289];
                    v_291 = v_73 == 0u;
                    if (v_291) {
                        v_292 = v_79 * 4u;
                        v_293 = v_292 >> 2u;
                        SO.data[v_293] = v_290;
                        break;
                    }
                    v_294 = v_79 * 4u;
                    v_295 = v_294 >> 2u;
                    v_296 = SO.data[v_295];
                    v_297 = v_72 == 0u;
                    if (v_297) {
                        v_298 = as_type<float>(v_296);
                        v_299 = as_type<float>(v_290);
                        while (true) {
                            v_300 = v_73 == 1u;
                            if (v_300) {
                                v_301 = v_298 + v_299;
                                CombineF_ret_1 = v_301;
                                break;
                            }
                            v_302 = v_73 == 2u;
                            if (v_302) {
                                v_303 = v_298 * v_299;
                                CombineF_ret_1 = v_303;
                                break;
                            }
                            v_304 = v_296 & 2139095040u;
                            v_305 = v_304 == 2139095040u;
                            if (v_305) {
                                v_306 = v_296 & 8388607u;
                                v_307 = v_306 != 0u;
                                sc_15 = v_307;
                            } else {
                                sc_15 = v_305;
                            }
                            if (sc_15) {
                                sc_16 = sc_15;
                            } else {
                                v_308 = v_290 & 2139095040u;
                                v_309 = v_308 == 2139095040u;
                                if (v_309) {
                                    v_310 = v_290 & 8388607u;
                                    v_311 = v_310 != 0u;
                                    sc_17 = v_311;
                                } else {
                                    sc_17 = v_309;
                                }
                                sc_16 = sc_17;
                            }
                            if (sc_16) {
                                CombineF_ret_1 = as_type<float>(2143289344u);
                                break;
                            }
                            v_312 = v_296 | v_290;
                            v_313 = v_312 & 2147483647u;
                            v_314 = v_313 == 0u;
                            if (v_314) {
                                CombineF_ret_1 = v_298;
                                break;
                            }
                            v_315 = v_73 == 3u;
                            if (v_315) {
                                v_316 = v_299 < v_298;
                                if (v_316) {
                                    cond_4 = v_299;
                                } else {
                                    cond_4 = v_298;
                                }
                                CombineF_ret_1 = cond_4;
                                break;
                            }
                            v_317 = v_299 > v_298;
                            if (v_317) {
                                cond_5 = v_299;
                            } else {
                                cond_5 = v_298;
                            }
                            CombineF_ret_1 = cond_5;
                            break;
                        }
                        v_318 = as_type<uint>(CombineF_ret_1);
                        SO.data[v_295] = v_318;
                    } else {
                        v_319 = int(v_296);
                        v_320 = int(v_290);
                        while (true) {
                            v_321 = v_73 == 1u;
                            if (v_321) {
                                v_322 = v_319 + v_320;
                                CombineI_ret = v_322;
                                break;
                            }
                            v_323 = v_73 == 2u;
                            if (v_323) {
                                v_324 = v_319 * v_320;
                                CombineI_ret = v_324;
                                break;
                            }
                            v_325 = v_73 == 3u;
                            if (v_325) {
                                v_326 = v_320 < v_319;
                                if (v_326) {
                                    cond_6 = v_320;
                                } else {
                                    cond_6 = v_319;
                                }
                                CombineI_ret = cond_6;
                                break;
                            }
                            v_327 = v_320 > v_319;
                            if (v_327) {
                                cond_7 = v_320;
                            } else {
                                cond_7 = v_319;
                            }
                            CombineI_ret = cond_7;
                            break;
                        }
                        v_328 = uint(CombineI_ret);
                        SO.data[v_295] = v_328;
                    }
                    break;
                }
                break;
            }
            break;
        }
        v_329 = sp.axis;
        v_330 = sp.dims[v_329];
        v_331 = sp.ist[v_329];
        j = 0u;
        while (true) {
            v_332 = j < v_330;
            if (!(v_332)) {
                break;
            }
            v_333 = j * v_331;
            v_334 = ibase + v_333;
            while (true) {
                v_335 = sp.isz;
                v_336 = sp.ioff;
                v_337 = v_336 + v_334;
                while (true) {
                    v_338 = v_335 == 8u;
                    if (v_338) {
                        v_339 = v_337 * 8u;
                        v_340 = v_339 >> 2u;
                        v_341 = SI.data[v_340];
                        v_342 = v_339 + 4u;
                        v_343 = v_342 >> 2u;
                        v_344 = SI.data[v_343];
                        v_345 = int(v_341);
                        v_346 = v_341 & 2147483648u;
                        v_347 = v_346 != 0u;
                        if (v_347) {
                            cond_8 = 4294967295u;
                        } else {
                            cond_8 = 0u;
                        }
                        v_348 = v_344 == cond_8;
                        LoadIndex_ret_1 = v_348;
                        v_349 = v_345;
                        break;
                    }
                    v_350 = v_337 * 4u;
                    v_351 = v_350 >> 2u;
                    v_352 = SI.data[v_351];
                    v_353 = int(v_352);
                    LoadIndex_ret_1 = true;
                    v_349 = v_353;
                    break;
                }
                v_354 = !LoadIndex_ret_1;
                if (v_354) {
                    tj_2 = 0u;
                    sc_18 = v_354;
                } else {
                    v_355 = sp.axisLen;
                    while (true) {
                        v_356 = int(v_355);
                        v_357 = v_349 < 0;
                        if (v_357) {
                            v_358 = -v_356;
                            v_359 = v_349 < v_358;
                            if (v_359) {
                                NormIndex_ret_1 = false;
                                tj_3 = 0u;
                                break;
                            }
                            v_360 = v_349 + v_356;
                            v_361 = uint(v_360);
                            NormIndex_ret_1 = true;
                            tj_3 = v_361;
                            break;
                        }
                        v_362 = v_349 >= v_356;
                        if (v_362) {
                            NormIndex_ret_1 = false;
                            tj_3 = 0u;
                            break;
                        }
                        v_363 = uint(v_349);
                        NormIndex_ret_1 = true;
                        tj_3 = v_363;
                        break;
                    }
                    v_364 = !NormIndex_ret_1;
                    tj_2 = tj_3;
                    sc_18 = v_364;
                }
                if (sc_18) {
                    v_365 = sp.opcode;
                    v_366 = v_365 != 0u;
                    if (v_366) {
                        v_367 = atomic_fetch_min_explicit((device atomic_uint*)&(SS.data[0u]), v_334, memory_order_relaxed);
                    }
                    break;
                }
                v_368 = sp.t;
                v_369 = sp.red;
                v_370 = sp.ooff;
                v_371 = v_370 + dbase;
                v_372 = sp.dst[v_329];
                v_373 = tj_2 * v_372;
                v_374 = v_371 + v_373;
                v_375 = sp.uoff;
                v_376 = v_375 + v_334;
                while (true) {
                    v_377 = v_368 == 5u;
                    if (v_377) {
                        v_378 = v_376 * 8u;
                        v_379 = v_378 >> 2u;
                        v_380 = SU.data[v_379];
                        v_381 = v_378 + 4u;
                        v_382 = v_381 >> 2u;
                        v_383 = SU.data[v_382];
                        v_384 = v_369 == 0u;
                        if (v_384) {
                            v_385 = v_374 * 8u;
                            v_386 = v_385 >> 2u;
                            SO.data[v_386] = v_380;
                            v_387 = v_385 + 4u;
                            v_388 = v_387 >> 2u;
                            SO.data[v_388] = v_383;
                            break;
                        }
                        v_389 = v_374 * 8u;
                        v_390 = v_389 >> 2u;
                        v_391 = SO.data[v_390];
                        v_392 = v_389 + 4u;
                        v_393 = v_392 >> 2u;
                        v_394 = SO.data[v_393];
                        while (true) {
                            v_395 = v_369 == 1u;
                            if (v_395) {
                                v_396 = v_391 + v_380;
                                v_397 = v_394 + v_383;
                                v_398 = v_396 < v_391;
                                if (v_398) {
                                    cond_9 = 1u;
                                } else {
                                    cond_9 = 0u;
                                }
                                v_399 = v_397 + cond_9;
                                Combine64_ret_lo_1 = v_396;
                                Combine64_ret_hi_1 = v_399;
                                break;
                            }
                            v_400 = v_369 == 2u;
                            if (v_400) {
                                v_401 = v_391 & 65535u;
                                v_402 = v_391 >> 16u;
                                v_403 = v_380 & 65535u;
                                v_404 = v_380 >> 16u;
                                v_405 = v_401 * v_403;
                                v_406 = v_401 * v_404;
                                v_407 = v_402 * v_403;
                                v_408 = v_402 * v_404;
                                v_409 = v_405 >> 16u;
                                v_410 = v_406 & 65535u;
                                v_411 = v_409 + v_410;
                                v_412 = v_407 & 65535u;
                                v_413 = v_411 + v_412;
                                v_414 = v_405 & 65535u;
                                v_415 = v_413 << 16u;
                                v_416 = v_414 | v_415;
                                v_417 = v_406 >> 16u;
                                v_418 = v_408 + v_417;
                                v_419 = v_407 >> 16u;
                                v_420 = v_418 + v_419;
                                v_421 = v_413 >> 16u;
                                v_422 = v_420 + v_421;
                                v_423 = v_391 * v_383;
                                v_424 = v_394 * v_380;
                                v_425 = v_423 + v_424;
                                v_426 = v_422 + v_425;
                                Combine64_ret_lo_1 = v_416;
                                Combine64_ret_hi_1 = v_426;
                                break;
                            }
                            v_427 = v_369 == 3u;
                            if (v_427) {
                                while (true) {
                                    v_428 = v_383 & 2147483648u;
                                    v_429 = v_428 != 0u;
                                    v_430 = v_394 & 2147483648u;
                                    v_431 = v_430 != 0u;
                                    v_432 = v_429 != v_431;
                                    if (v_432) {
                                        Less64_ret_2 = v_429;
                                        break;
                                    }
                                    v_433 = v_383 < v_394;
                                    if (v_433) {
                                        sc_19 = v_433;
                                    } else {
                                        v_434 = v_383 == v_394;
                                        if (v_434) {
                                            v_435 = v_380 < v_391;
                                            sc_20 = v_435;
                                        } else {
                                            sc_20 = v_434;
                                        }
                                        sc_19 = sc_20;
                                    }
                                    Less64_ret_2 = sc_19;
                                    break;
                                }
                                if (Less64_ret_2) {
                                    cond_lo_2 = v_380;
                                    cond_hi_2 = v_383;
                                } else {
                                    cond_lo_2 = v_391;
                                    cond_hi_2 = v_394;
                                }
                                Combine64_ret_lo_1 = cond_lo_2;
                                Combine64_ret_hi_1 = cond_hi_2;
                                break;
                            }
                            while (true) {
                                v_436 = v_394 & 2147483648u;
                                v_437 = v_436 != 0u;
                                v_438 = v_383 & 2147483648u;
                                v_439 = v_438 != 0u;
                                v_440 = v_437 != v_439;
                                if (v_440) {
                                    Less64_ret_3 = v_437;
                                    break;
                                }
                                v_441 = v_394 < v_383;
                                if (v_441) {
                                    sc_21 = v_441;
                                } else {
                                    v_442 = v_394 == v_383;
                                    if (v_442) {
                                        v_443 = v_391 < v_380;
                                        sc_22 = v_443;
                                    } else {
                                        sc_22 = v_442;
                                    }
                                    sc_21 = sc_22;
                                }
                                Less64_ret_3 = sc_21;
                                break;
                            }
                            if (Less64_ret_3) {
                                cond_lo_3 = v_380;
                                cond_hi_3 = v_383;
                            } else {
                                cond_lo_3 = v_391;
                                cond_hi_3 = v_394;
                            }
                            Combine64_ret_lo_1 = cond_lo_3;
                            Combine64_ret_hi_1 = cond_hi_3;
                            break;
                        }
                        SO.data[v_390] = Combine64_ret_lo_1;
                        SO.data[v_393] = Combine64_ret_hi_1;
                        break;
                    }
                    v_444 = v_368 == 1u;
                    if (v_444) {
                        while (true) {
                            v_445 = v_376 >> 1u;
                            v_446 = v_445 * 4u;
                            v_447 = v_446 >> 2u;
                            v_448 = SU.data[v_447];
                            v_449 = v_376 & 1u;
                            v_450 = v_449 * 16u;
                            v_451 = v_450 & 31u;
                            v_452 = v_448 >> ((v_451 & 31u));
                            v_453 = v_452 & 65535u;
                            break;
                        }
                        v_454 = v_374 & 1u;
                        v_455 = v_374 >> 1u;
                        v_456 = v_455 * 4u;
                        tries_1 = 0u;
                        while (true) {
                            v_457 = tries_1 < 1000000u;
                            if (!(v_457)) {
                                break;
                            }
                            v_458 = v_456 >> 2u;
                            v_459 = SO.data[v_458];
                            v_460 = v_454 * 16u;
                            v_461 = v_460 & 31u;
                            v_462 = v_459 >> ((v_461 & 31u));
                            v_463 = v_462 & 65535u;
                            v_464 = v_369 != 0u;
                            if (v_464) {
                                while (true) {
                                    v_465 = v_463 & 32768u;
                                    v_466 = v_465 << 16u;
                                    v_467 = v_463 >> 10u;
                                    v_468 = v_467 & 31u;
                                    v_469 = v_463 & 1023u;
                                    v_470 = v_468 == 31u;
                                    if (v_470) {
                                        v_471 = v_466 | 2139095040u;
                                        v_472 = v_469 << 13u;
                                        v_473 = v_471 | v_472;
                                        v_474 = as_type<float>(v_473);
                                        HalfToFloat_ret_2 = v_474;
                                        break;
                                    }
                                    v_475 = v_468 == 0u;
                                    if (v_475) {
                                        v_476 = v_469 == 0u;
                                        if (v_476) {
                                            v_477 = as_type<float>(v_466);
                                            HalfToFloat_ret_2 = v_477;
                                            break;
                                        }
                                        v_478 = float(v_469);
                                        v_479 = v_478 * (5.9604645e-08f);
                                        v_480 = as_type<uint>(v_479);
                                        v_481 = v_480 | v_466;
                                        v_482 = as_type<float>(v_481);
                                        HalfToFloat_ret_2 = v_482;
                                        break;
                                    }
                                    v_483 = v_468 + 112u;
                                    v_484 = v_483 << 23u;
                                    v_485 = v_466 | v_484;
                                    v_486 = v_469 << 13u;
                                    v_487 = v_485 | v_486;
                                    v_488 = as_type<float>(v_487);
                                    HalfToFloat_ret_2 = v_488;
                                    break;
                                }
                                while (true) {
                                    v_489 = v_453 & 32768u;
                                    v_490 = v_489 << 16u;
                                    v_491 = v_453 >> 10u;
                                    v_492 = v_491 & 31u;
                                    v_493 = v_453 & 1023u;
                                    v_494 = v_492 == 31u;
                                    if (v_494) {
                                        v_495 = v_490 | 2139095040u;
                                        v_496 = v_493 << 13u;
                                        v_497 = v_495 | v_496;
                                        v_498 = as_type<float>(v_497);
                                        HalfToFloat_ret_3 = v_498;
                                        break;
                                    }
                                    v_499 = v_492 == 0u;
                                    if (v_499) {
                                        v_500 = v_493 == 0u;
                                        if (v_500) {
                                            v_501 = as_type<float>(v_490);
                                            HalfToFloat_ret_3 = v_501;
                                            break;
                                        }
                                        v_502 = float(v_493);
                                        v_503 = v_502 * (5.9604645e-08f);
                                        v_504 = as_type<uint>(v_503);
                                        v_505 = v_504 | v_490;
                                        v_506 = as_type<float>(v_505);
                                        HalfToFloat_ret_3 = v_506;
                                        break;
                                    }
                                    v_507 = v_492 + 112u;
                                    v_508 = v_507 << 23u;
                                    v_509 = v_490 | v_508;
                                    v_510 = v_493 << 13u;
                                    v_511 = v_509 | v_510;
                                    v_512 = as_type<float>(v_511);
                                    HalfToFloat_ret_3 = v_512;
                                    break;
                                }
                                while (true) {
                                    v_513 = v_369 == 1u;
                                    if (v_513) {
                                        v_514 = HalfToFloat_ret_2 + HalfToFloat_ret_3;
                                        CombineF_ret_2 = v_514;
                                        break;
                                    }
                                    v_515 = v_369 == 2u;
                                    if (v_515) {
                                        v_516 = HalfToFloat_ret_2 * HalfToFloat_ret_3;
                                        CombineF_ret_2 = v_516;
                                        break;
                                    }
                                    v_517 = as_type<uint>(HalfToFloat_ret_2);
                                    v_518 = v_517 & 2139095040u;
                                    v_519 = v_518 == 2139095040u;
                                    if (v_519) {
                                        v_520 = v_517 & 8388607u;
                                        v_521 = v_520 != 0u;
                                        sc_23 = v_521;
                                    } else {
                                        sc_23 = v_519;
                                    }
                                    if (sc_23) {
                                        sc_24 = sc_23;
                                    } else {
                                        v_522 = as_type<uint>(HalfToFloat_ret_3);
                                        v_523 = v_522 & 2139095040u;
                                        v_524 = v_523 == 2139095040u;
                                        if (v_524) {
                                            v_525 = v_522 & 8388607u;
                                            v_526 = v_525 != 0u;
                                            sc_25 = v_526;
                                        } else {
                                            sc_25 = v_524;
                                        }
                                        sc_24 = sc_25;
                                    }
                                    if (sc_24) {
                                        CombineF_ret_2 = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_527 = as_type<uint>(HalfToFloat_ret_3);
                                    v_528 = v_517 | v_527;
                                    v_529 = v_528 & 2147483647u;
                                    v_530 = v_529 == 0u;
                                    if (v_530) {
                                        CombineF_ret_2 = HalfToFloat_ret_2;
                                        break;
                                    }
                                    v_531 = v_369 == 3u;
                                    if (v_531) {
                                        v_532 = HalfToFloat_ret_3 < HalfToFloat_ret_2;
                                        if (v_532) {
                                            cond_10 = HalfToFloat_ret_3;
                                        } else {
                                            cond_10 = HalfToFloat_ret_2;
                                        }
                                        CombineF_ret_2 = cond_10;
                                        break;
                                    }
                                    v_533 = HalfToFloat_ret_3 > HalfToFloat_ret_2;
                                    if (v_533) {
                                        cond_11 = HalfToFloat_ret_3;
                                    } else {
                                        cond_11 = HalfToFloat_ret_2;
                                    }
                                    CombineF_ret_2 = cond_11;
                                    break;
                                }
                                while (true) {
                                    v_534 = as_type<uint>(CombineF_ret_2);
                                    v_535 = v_534 >> 16u;
                                    v_536 = v_535 & 32768u;
                                    v_537 = v_534 & 2147483647u;
                                    v_538 = v_537 > 2139095040u;
                                    if (v_538) {
                                        v_539 = v_536 | 32256u;
                                        FloatToHalf_ret_1 = v_539;
                                        break;
                                    }
                                    v_540 = v_537 >= 1199566848u;
                                    if (v_540) {
                                        v_541 = v_536 | 31744u;
                                        FloatToHalf_ret_1 = v_541;
                                        break;
                                    }
                                    v_542 = v_537 < 855638017u;
                                    if (v_542) {
                                        FloatToHalf_ret_1 = v_536;
                                        break;
                                    }
                                    v_543 = v_537 >> 23u;
                                    v_544 = v_543 < 113u;
                                    if (v_544) {
                                        v_545 = v_537 & 8388607u;
                                        v_546 = v_545 | 8388608u;
                                        v_547 = 126u - v_543;
                                        v_548 = v_547 & 31u;
                                        v_549 = v_546 >> ((v_548 & 31u));
                                        v_550 = 1u << ((v_548 & 31u));
                                        v_551 = v_550 - 1u;
                                        v_552 = v_546 & v_551;
                                        v_553 = v_547 - 1u;
                                        v_554 = v_553 & 31u;
                                        v_555 = 1u << ((v_554 & 31u));
                                        v_556 = v_552 > v_555;
                                        if (v_556) {
                                            sc_26 = v_556;
                                        } else {
                                            v_557 = v_552 == v_555;
                                            if (v_557) {
                                                v_558 = v_549 & 1u;
                                                v_559 = v_558 != 0u;
                                                sc_27 = v_559;
                                            } else {
                                                sc_27 = v_557;
                                            }
                                            sc_26 = sc_27;
                                        }
                                        if (sc_26) {
                                            v_560 = v_549 + 1u;
                                            q_2 = v_560;
                                        } else {
                                            q_2 = v_549;
                                        }
                                        v_561 = v_536 | q_2;
                                        FloatToHalf_ret_1 = v_561;
                                        break;
                                    }
                                    v_562 = v_537 & 8388607u;
                                    v_563 = v_543 - 112u;
                                    v_564 = v_563 << 10u;
                                    v_565 = v_562 >> 13u;
                                    v_566 = v_564 | v_565;
                                    v_567 = v_562 & 8191u;
                                    v_568 = v_567 > 4096u;
                                    if (v_568) {
                                        sc_28 = v_568;
                                    } else {
                                        v_569 = v_567 == 4096u;
                                        if (v_569) {
                                            v_570 = v_566 & 1u;
                                            v_571 = v_570 != 0u;
                                            sc_29 = v_571;
                                        } else {
                                            sc_29 = v_569;
                                        }
                                        sc_28 = sc_29;
                                    }
                                    if (sc_28) {
                                        v_572 = v_566 + 1u;
                                        q_3 = v_572;
                                    } else {
                                        q_3 = v_566;
                                    }
                                    v_573 = v_536 | q_3;
                                    FloatToHalf_ret_1 = v_573;
                                    break;
                                }
                                nb_1 = FloatToHalf_ret_1;
                            } else {
                                nb_1 = v_453;
                            }
                            v_574 = 65535u << ((v_461 & 31u));
                            v_575 = ~v_574;
                            v_576 = v_459 & v_575;
                            v_577 = nb_1 << ((v_461 & 31u));
                            v_578 = v_577 & v_574;
                            v_579 = v_576 | v_578;
                            t_4 = v_459;
                            v_580 = t_4;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(SO.data[v_458]), &v_580, v_579, memory_order_relaxed, memory_order_relaxed) && v_580 == t_4) {}
                            v_581 = v_580 == v_459;
                            if (v_581) {
                                break;
                            }
                            v_582 = tries_1 + 1u;
                            tries_1 = v_582;
                        }
                        break;
                    }
                    v_583 = v_376 * 4u;
                    v_584 = v_583 >> 2u;
                    v_585 = SU.data[v_584];
                    v_586 = v_369 == 0u;
                    if (v_586) {
                        v_587 = v_374 * 4u;
                        v_588 = v_587 >> 2u;
                        SO.data[v_588] = v_585;
                        break;
                    }
                    v_589 = v_374 * 4u;
                    v_590 = v_589 >> 2u;
                    v_591 = SO.data[v_590];
                    v_592 = v_368 == 0u;
                    if (v_592) {
                        v_593 = as_type<float>(v_591);
                        v_594 = as_type<float>(v_585);
                        while (true) {
                            v_595 = v_369 == 1u;
                            if (v_595) {
                                v_596 = v_593 + v_594;
                                CombineF_ret_3 = v_596;
                                break;
                            }
                            v_597 = v_369 == 2u;
                            if (v_597) {
                                v_598 = v_593 * v_594;
                                CombineF_ret_3 = v_598;
                                break;
                            }
                            v_599 = v_591 & 2139095040u;
                            v_600 = v_599 == 2139095040u;
                            if (v_600) {
                                v_601 = v_591 & 8388607u;
                                v_602 = v_601 != 0u;
                                sc_30 = v_602;
                            } else {
                                sc_30 = v_600;
                            }
                            if (sc_30) {
                                sc_31 = sc_30;
                            } else {
                                v_603 = v_585 & 2139095040u;
                                v_604 = v_603 == 2139095040u;
                                if (v_604) {
                                    v_605 = v_585 & 8388607u;
                                    v_606 = v_605 != 0u;
                                    sc_32 = v_606;
                                } else {
                                    sc_32 = v_604;
                                }
                                sc_31 = sc_32;
                            }
                            if (sc_31) {
                                CombineF_ret_3 = as_type<float>(2143289344u);
                                break;
                            }
                            v_607 = v_591 | v_585;
                            v_608 = v_607 & 2147483647u;
                            v_609 = v_608 == 0u;
                            if (v_609) {
                                CombineF_ret_3 = v_593;
                                break;
                            }
                            v_610 = v_369 == 3u;
                            if (v_610) {
                                v_611 = v_594 < v_593;
                                if (v_611) {
                                    cond_12 = v_594;
                                } else {
                                    cond_12 = v_593;
                                }
                                CombineF_ret_3 = cond_12;
                                break;
                            }
                            v_612 = v_594 > v_593;
                            if (v_612) {
                                cond_13 = v_594;
                            } else {
                                cond_13 = v_593;
                            }
                            CombineF_ret_3 = cond_13;
                            break;
                        }
                        v_613 = as_type<uint>(CombineF_ret_3);
                        SO.data[v_590] = v_613;
                    } else {
                        v_614 = int(v_591);
                        v_615 = int(v_585);
                        while (true) {
                            v_616 = v_369 == 1u;
                            if (v_616) {
                                v_617 = v_614 + v_615;
                                CombineI_ret_1 = v_617;
                                break;
                            }
                            v_618 = v_369 == 2u;
                            if (v_618) {
                                v_619 = v_614 * v_615;
                                CombineI_ret_1 = v_619;
                                break;
                            }
                            v_620 = v_369 == 3u;
                            if (v_620) {
                                v_621 = v_615 < v_614;
                                if (v_621) {
                                    cond_14 = v_615;
                                } else {
                                    cond_14 = v_614;
                                }
                                CombineI_ret_1 = cond_14;
                                break;
                            }
                            v_622 = v_615 > v_614;
                            if (v_622) {
                                cond_15 = v_615;
                            } else {
                                cond_15 = v_614;
                            }
                            CombineI_ret_1 = cond_15;
                            break;
                        }
                        v_623 = uint(CombineI_ret_1);
                        SO.data[v_590] = v_623;
                    }
                    break;
                }
                break;
            }
            v_624 = j + 1u;
            j = v_624;
        }
        break;
    }
    return;
}

