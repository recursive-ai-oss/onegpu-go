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
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 ScNd_gid = uint3(ScNd_gid_in);
    thread uint3 ScNd_tid = uint3(ScNd_tid_in);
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
    uint v_17;
    bool v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint base;
    uint j;
    bool v_22;
    bool Tuple_returned;
    uint v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    bool v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    int v_37;
    uint v_38;
    bool v_39;
    uint cond;
    bool v_40;
    bool LoadIndex_ret;
    int v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    int v_45;
    bool v_46;
    uint jj;
    bool sc_1;
    uint t;
    uint v_47;
    int v_48;
    bool v_49;
    int v_50;
    bool v_51;
    bool NormIndex_ret;
    uint jj_1;
    int v_52;
    uint v_53;
    bool v_54;
    uint v_55;
    bool v_56;
    bool v_57;
    uint v_58;
    bool v_59;
    bool sc_2;
    uint v_60;
    uint v_61;
    uint t_1;
    uint v_62;
    uint v_63;
    uint v_64;
    uint base_1;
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
    bool v_75;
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
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    bool v_93;
    uint v_94;
    uint v_95;
    bool v_96;
    uint cond_1;
    uint v_97;
    uint Combine64_ret_lo;
    uint Combine64_ret_hi;
    bool v_98;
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
    uint v_124;
    bool v_125;
    uint v_126;
    bool v_127;
    uint v_128;
    bool v_129;
    bool v_130;
    bool Less64_ret;
    bool v_131;
    bool sc_3;
    bool v_132;
    bool v_133;
    bool sc_4;
    uint cond_lo;
    uint cond_hi;
    uint v_134;
    bool v_135;
    uint v_136;
    bool v_137;
    bool v_138;
    bool Less64_ret_1;
    bool v_139;
    bool sc_5;
    bool v_140;
    bool v_141;
    bool sc_6;
    uint cond_lo_1;
    uint cond_hi_1;
    bool v_142;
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
    uint v_154;
    uint tries;
    bool v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    bool v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    bool v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    float v_172;
    float HalfToFloat_ret;
    bool v_173;
    bool v_174;
    float v_175;
    float v_176;
    float v_177;
    uint v_178;
    uint v_179;
    float v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    float v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    bool v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    float v_196;
    float HalfToFloat_ret_1;
    bool v_197;
    bool v_198;
    float v_199;
    float v_200;
    float v_201;
    uint v_202;
    uint v_203;
    float v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    float v_210;
    bool v_211;
    float v_212;
    float CombineF_ret;
    bool v_213;
    float v_214;
    uint v_215;
    uint v_216;
    bool v_217;
    uint v_218;
    bool v_219;
    bool sc_7;
    bool sc_8;
    uint v_220;
    uint v_221;
    bool v_222;
    uint v_223;
    bool v_224;
    bool sc_9;
    uint v_225;
    uint v_226;
    uint v_227;
    bool v_228;
    bool v_229;
    bool v_230;
    float cond_2;
    bool v_231;
    float cond_3;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    bool v_236;
    uint v_237;
    uint FloatToHalf_ret;
    bool v_238;
    uint v_239;
    bool v_240;
    uint v_241;
    bool v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    bool v_254;
    bool sc_10;
    bool v_255;
    uint v_256;
    bool v_257;
    bool sc_11;
    uint v_258;
    uint q;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    uint v_265;
    bool v_266;
    bool sc_12;
    bool v_267;
    uint v_268;
    bool v_269;
    bool sc_13;
    uint v_270;
    uint q_1;
    uint v_271;
    uint nb;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint t_2;
    bool v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    bool v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    bool v_290;
    float v_291;
    float v_292;
    bool v_293;
    float v_294;
    float CombineF_ret_1;
    bool v_295;
    float v_296;
    uint v_297;
    bool v_298;
    uint v_299;
    bool v_300;
    bool sc_14;
    bool sc_15;
    uint v_301;
    bool v_302;
    uint v_303;
    bool v_304;
    bool sc_16;
    uint v_305;
    uint v_306;
    bool v_307;
    bool v_308;
    bool v_309;
    float cond_4;
    bool v_310;
    float cond_5;
    uint v_311;
    int v_312;
    int v_313;
    bool v_314;
    int v_315;
    int CombineI_ret;
    bool v_316;
    int v_317;
    bool v_318;
    bool v_319;
    int cond_6;
    bool v_320;
    int cond_7;
    uint v_321;
    uint t_3;
    uint v_322;
    bool v_323;
    uint base_2;
    uint j_1;
    bool v_324;
    bool Tuple_returned_1;
    uint v_325;
    bool v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    bool v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    uint v_338;
    int v_339;
    uint v_340;
    bool v_341;
    uint cond_8;
    bool v_342;
    bool LoadIndex_ret_1;
    int v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    int v_347;
    bool v_348;
    uint jj_2;
    bool sc_17;
    uint t_4;
    uint v_349;
    int v_350;
    bool v_351;
    int v_352;
    bool v_353;
    bool NormIndex_ret_1;
    uint jj_3;
    int v_354;
    uint v_355;
    bool v_356;
    uint v_357;
    bool v_358;
    uint v_359;
    bool v_360;
    bool sc_18;
    uint v_361;
    uint v_362;
    uint t_5;
    uint v_363;
    uint v_364;
    uint v_365;
    uint base_3;
    uint v_366;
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
    uint t_6;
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
    v_1 = ScNd_gid;
    v_2 = ScNd_tid;
    while (true) {
        v_3 = np.gridX;
        v_4 = v_1.y;
        v_5 = v_4 * v_3;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_7 * 256u;
        v_9 = v_2.x;
        v_10 = v_8 + v_9;
        v_11 = v_10 == 0u;
        if (v_11) {
            v_12 = np.opcode;
            v_13 = v_12 != 0u;
            sc = v_13;
        } else {
            sc = v_11;
        }
        if (sc) {
            v_14 = np.opcode;
            NS.data[1u] = v_14;
        }
        v_15 = np.n;
        v_16 = v_10 >= v_15;
        if (v_16) {
            break;
        }
        v_17 = np.mode;
        v_18 = v_17 == 1u;
        if (v_18) {
            v_19 = np.slice;
            v_20 = v_10 / v_19;
            v_21 = v_10 % v_19;
            while (true) {
                base = 0u;
                j = 0u;
                while (true) {
                    v_22 = j < 6u;
                    if (!(v_22)) {
                        Tuple_returned = false;
                        break;
                    }
                    v_23 = np.k;
                    v_24 = j < v_23;
                    if (v_24) {
                        v_25 = np.isz;
                        v_26 = np.ioff;
                        v_27 = v_20 * v_23;
                        v_28 = v_26 + v_27;
                        v_29 = v_28 + j;
                        while (true) {
                            v_30 = v_25 == 8u;
                            if (v_30) {
                                v_31 = v_29 * 8u;
                                v_32 = v_31 >> 2u;
                                v_33 = NI.data[v_32];
                                v_34 = v_31 + 4u;
                                v_35 = v_34 >> 2u;
                                v_36 = NI.data[v_35];
                                v_37 = int(v_33);
                                v_38 = v_33 & 2147483648u;
                                v_39 = v_38 != 0u;
                                if (v_39) {
                                    cond = 4294967295u;
                                } else {
                                    cond = 0u;
                                }
                                v_40 = v_36 == cond;
                                LoadIndex_ret = v_40;
                                v_41 = v_37;
                                break;
                            }
                            v_42 = v_29 * 4u;
                            v_43 = v_42 >> 2u;
                            v_44 = NI.data[v_43];
                            v_45 = int(v_44);
                            LoadIndex_ret = true;
                            v_41 = v_45;
                            break;
                        }
                        v_46 = !LoadIndex_ret;
                        if (v_46) {
                            jj = 0u;
                            sc_1 = v_46;
                        } else {
                            t = j;
                            v_47 = np.dims[t];
                            while (true) {
                                v_48 = int(v_47);
                                v_49 = v_41 < 0;
                                if (v_49) {
                                    v_50 = -v_48;
                                    v_51 = v_41 < v_50;
                                    if (v_51) {
                                        NormIndex_ret = false;
                                        jj_1 = 0u;
                                        break;
                                    }
                                    v_52 = v_41 + v_48;
                                    v_53 = uint(v_52);
                                    NormIndex_ret = true;
                                    jj_1 = v_53;
                                    break;
                                }
                                v_54 = v_41 >= v_48;
                                if (v_54) {
                                    NormIndex_ret = false;
                                    jj_1 = 0u;
                                    break;
                                }
                                v_55 = uint(v_41);
                                NormIndex_ret = true;
                                jj_1 = v_55;
                                break;
                            }
                            v_56 = !NormIndex_ret;
                            jj = jj_1;
                            sc_1 = v_56;
                        }
                        if (sc_1) {
                            v_57 = v_21 == 0u;
                            if (v_57) {
                                v_58 = np.opcode;
                                v_59 = v_58 != 0u;
                                sc_2 = v_59;
                            } else {
                                sc_2 = v_57;
                            }
                            if (sc_2) {
                                v_60 = v_27 + j;
                                v_61 = atomic_fetch_min_explicit((device atomic_uint*)&(NS.data[0u]), v_60, memory_order_relaxed);
                            }
                            Tuple_returned = true;
                            break;
                        }
                        t_1 = j;
                        v_62 = np.strides[t_1];
                        v_63 = jj * v_62;
                        v_64 = base + v_63;
                        base_1 = v_64;
                    } else {
                        base_1 = base;
                    }
                    v_65 = j + 1u;
                    base = base_1;
                    j = v_65;
                }
                if (Tuple_returned) {
                    break;
                }
                v_66 = np.t;
                v_67 = np.red;
                v_68 = np.ooff;
                v_69 = v_68 + base;
                v_70 = v_69 + v_21;
                v_71 = np.uoff;
                v_72 = v_20 * v_19;
                v_73 = v_71 + v_72;
                v_74 = v_73 + v_21;
                while (true) {
                    v_75 = v_66 == 5u;
                    if (v_75) {
                        v_76 = v_74 * 8u;
                        v_77 = v_76 >> 2u;
                        v_78 = NU.data[v_77];
                        v_79 = v_76 + 4u;
                        v_80 = v_79 >> 2u;
                        v_81 = NU.data[v_80];
                        v_82 = v_67 == 0u;
                        if (v_82) {
                            v_83 = v_70 * 8u;
                            v_84 = v_83 >> 2u;
                            NO.data[v_84] = v_78;
                            v_85 = v_83 + 4u;
                            v_86 = v_85 >> 2u;
                            NO.data[v_86] = v_81;
                            break;
                        }
                        v_87 = v_70 * 8u;
                        v_88 = v_87 >> 2u;
                        v_89 = NO.data[v_88];
                        v_90 = v_87 + 4u;
                        v_91 = v_90 >> 2u;
                        v_92 = NO.data[v_91];
                        while (true) {
                            v_93 = v_67 == 1u;
                            if (v_93) {
                                v_94 = v_89 + v_78;
                                v_95 = v_92 + v_81;
                                v_96 = v_94 < v_89;
                                if (v_96) {
                                    cond_1 = 1u;
                                } else {
                                    cond_1 = 0u;
                                }
                                v_97 = v_95 + cond_1;
                                Combine64_ret_lo = v_94;
                                Combine64_ret_hi = v_97;
                                break;
                            }
                            v_98 = v_67 == 2u;
                            if (v_98) {
                                v_99 = v_89 & 65535u;
                                v_100 = v_89 >> 16u;
                                v_101 = v_78 & 65535u;
                                v_102 = v_78 >> 16u;
                                v_103 = v_99 * v_101;
                                v_104 = v_99 * v_102;
                                v_105 = v_100 * v_101;
                                v_106 = v_100 * v_102;
                                v_107 = v_103 >> 16u;
                                v_108 = v_104 & 65535u;
                                v_109 = v_107 + v_108;
                                v_110 = v_105 & 65535u;
                                v_111 = v_109 + v_110;
                                v_112 = v_103 & 65535u;
                                v_113 = v_111 << 16u;
                                v_114 = v_112 | v_113;
                                v_115 = v_104 >> 16u;
                                v_116 = v_106 + v_115;
                                v_117 = v_105 >> 16u;
                                v_118 = v_116 + v_117;
                                v_119 = v_111 >> 16u;
                                v_120 = v_118 + v_119;
                                v_121 = v_89 * v_81;
                                v_122 = v_92 * v_78;
                                v_123 = v_121 + v_122;
                                v_124 = v_120 + v_123;
                                Combine64_ret_lo = v_114;
                                Combine64_ret_hi = v_124;
                                break;
                            }
                            v_125 = v_67 == 3u;
                            if (v_125) {
                                while (true) {
                                    v_126 = v_81 & 2147483648u;
                                    v_127 = v_126 != 0u;
                                    v_128 = v_92 & 2147483648u;
                                    v_129 = v_128 != 0u;
                                    v_130 = v_127 != v_129;
                                    if (v_130) {
                                        Less64_ret = v_127;
                                        break;
                                    }
                                    v_131 = v_81 < v_92;
                                    if (v_131) {
                                        sc_3 = v_131;
                                    } else {
                                        v_132 = v_81 == v_92;
                                        if (v_132) {
                                            v_133 = v_78 < v_89;
                                            sc_4 = v_133;
                                        } else {
                                            sc_4 = v_132;
                                        }
                                        sc_3 = sc_4;
                                    }
                                    Less64_ret = sc_3;
                                    break;
                                }
                                if (Less64_ret) {
                                    cond_lo = v_78;
                                    cond_hi = v_81;
                                } else {
                                    cond_lo = v_89;
                                    cond_hi = v_92;
                                }
                                Combine64_ret_lo = cond_lo;
                                Combine64_ret_hi = cond_hi;
                                break;
                            }
                            while (true) {
                                v_134 = v_92 & 2147483648u;
                                v_135 = v_134 != 0u;
                                v_136 = v_81 & 2147483648u;
                                v_137 = v_136 != 0u;
                                v_138 = v_135 != v_137;
                                if (v_138) {
                                    Less64_ret_1 = v_135;
                                    break;
                                }
                                v_139 = v_92 < v_81;
                                if (v_139) {
                                    sc_5 = v_139;
                                } else {
                                    v_140 = v_92 == v_81;
                                    if (v_140) {
                                        v_141 = v_89 < v_78;
                                        sc_6 = v_141;
                                    } else {
                                        sc_6 = v_140;
                                    }
                                    sc_5 = sc_6;
                                }
                                Less64_ret_1 = sc_5;
                                break;
                            }
                            if (Less64_ret_1) {
                                cond_lo_1 = v_78;
                                cond_hi_1 = v_81;
                            } else {
                                cond_lo_1 = v_89;
                                cond_hi_1 = v_92;
                            }
                            Combine64_ret_lo = cond_lo_1;
                            Combine64_ret_hi = cond_hi_1;
                            break;
                        }
                        NO.data[v_88] = Combine64_ret_lo;
                        NO.data[v_91] = Combine64_ret_hi;
                        break;
                    }
                    v_142 = v_66 == 1u;
                    if (v_142) {
                        while (true) {
                            v_143 = v_74 >> 1u;
                            v_144 = v_143 * 4u;
                            v_145 = v_144 >> 2u;
                            v_146 = NU.data[v_145];
                            v_147 = v_74 & 1u;
                            v_148 = v_147 * 16u;
                            v_149 = v_148 & 31u;
                            v_150 = v_146 >> ((v_149 & 31u));
                            v_151 = v_150 & 65535u;
                            break;
                        }
                        v_152 = v_70 & 1u;
                        v_153 = v_70 >> 1u;
                        v_154 = v_153 * 4u;
                        tries = 0u;
                        while (true) {
                            v_155 = tries < 1000000u;
                            if (!(v_155)) {
                                break;
                            }
                            v_156 = v_154 >> 2u;
                            v_157 = NO.data[v_156];
                            v_158 = v_152 * 16u;
                            v_159 = v_158 & 31u;
                            v_160 = v_157 >> ((v_159 & 31u));
                            v_161 = v_160 & 65535u;
                            v_162 = v_67 != 0u;
                            if (v_162) {
                                while (true) {
                                    v_163 = v_161 & 32768u;
                                    v_164 = v_163 << 16u;
                                    v_165 = v_161 >> 10u;
                                    v_166 = v_165 & 31u;
                                    v_167 = v_161 & 1023u;
                                    v_168 = v_166 == 31u;
                                    if (v_168) {
                                        v_169 = v_164 | 2139095040u;
                                        v_170 = v_167 << 13u;
                                        v_171 = v_169 | v_170;
                                        v_172 = as_type<float>(v_171);
                                        HalfToFloat_ret = v_172;
                                        break;
                                    }
                                    v_173 = v_166 == 0u;
                                    if (v_173) {
                                        v_174 = v_167 == 0u;
                                        if (v_174) {
                                            v_175 = as_type<float>(v_164);
                                            HalfToFloat_ret = v_175;
                                            break;
                                        }
                                        v_176 = float(v_167);
                                        v_177 = v_176 * (5.9604645e-08f);
                                        v_178 = as_type<uint>(v_177);
                                        v_179 = v_178 | v_164;
                                        v_180 = as_type<float>(v_179);
                                        HalfToFloat_ret = v_180;
                                        break;
                                    }
                                    v_181 = v_166 + 112u;
                                    v_182 = v_181 << 23u;
                                    v_183 = v_164 | v_182;
                                    v_184 = v_167 << 13u;
                                    v_185 = v_183 | v_184;
                                    v_186 = as_type<float>(v_185);
                                    HalfToFloat_ret = v_186;
                                    break;
                                }
                                while (true) {
                                    v_187 = v_151 & 32768u;
                                    v_188 = v_187 << 16u;
                                    v_189 = v_151 >> 10u;
                                    v_190 = v_189 & 31u;
                                    v_191 = v_151 & 1023u;
                                    v_192 = v_190 == 31u;
                                    if (v_192) {
                                        v_193 = v_188 | 2139095040u;
                                        v_194 = v_191 << 13u;
                                        v_195 = v_193 | v_194;
                                        v_196 = as_type<float>(v_195);
                                        HalfToFloat_ret_1 = v_196;
                                        break;
                                    }
                                    v_197 = v_190 == 0u;
                                    if (v_197) {
                                        v_198 = v_191 == 0u;
                                        if (v_198) {
                                            v_199 = as_type<float>(v_188);
                                            HalfToFloat_ret_1 = v_199;
                                            break;
                                        }
                                        v_200 = float(v_191);
                                        v_201 = v_200 * (5.9604645e-08f);
                                        v_202 = as_type<uint>(v_201);
                                        v_203 = v_202 | v_188;
                                        v_204 = as_type<float>(v_203);
                                        HalfToFloat_ret_1 = v_204;
                                        break;
                                    }
                                    v_205 = v_190 + 112u;
                                    v_206 = v_205 << 23u;
                                    v_207 = v_188 | v_206;
                                    v_208 = v_191 << 13u;
                                    v_209 = v_207 | v_208;
                                    v_210 = as_type<float>(v_209);
                                    HalfToFloat_ret_1 = v_210;
                                    break;
                                }
                                while (true) {
                                    v_211 = v_67 == 1u;
                                    if (v_211) {
                                        v_212 = HalfToFloat_ret + HalfToFloat_ret_1;
                                        CombineF_ret = v_212;
                                        break;
                                    }
                                    v_213 = v_67 == 2u;
                                    if (v_213) {
                                        v_214 = HalfToFloat_ret * HalfToFloat_ret_1;
                                        CombineF_ret = v_214;
                                        break;
                                    }
                                    v_215 = as_type<uint>(HalfToFloat_ret);
                                    v_216 = v_215 & 2139095040u;
                                    v_217 = v_216 == 2139095040u;
                                    if (v_217) {
                                        v_218 = v_215 & 8388607u;
                                        v_219 = v_218 != 0u;
                                        sc_7 = v_219;
                                    } else {
                                        sc_7 = v_217;
                                    }
                                    if (sc_7) {
                                        sc_8 = sc_7;
                                    } else {
                                        v_220 = as_type<uint>(HalfToFloat_ret_1);
                                        v_221 = v_220 & 2139095040u;
                                        v_222 = v_221 == 2139095040u;
                                        if (v_222) {
                                            v_223 = v_220 & 8388607u;
                                            v_224 = v_223 != 0u;
                                            sc_9 = v_224;
                                        } else {
                                            sc_9 = v_222;
                                        }
                                        sc_8 = sc_9;
                                    }
                                    if (sc_8) {
                                        CombineF_ret = as_type<float>(2143289344u);
                                        break;
                                    }
                                    v_225 = as_type<uint>(HalfToFloat_ret_1);
                                    v_226 = v_215 | v_225;
                                    v_227 = v_226 & 2147483647u;
                                    v_228 = v_227 == 0u;
                                    if (v_228) {
                                        CombineF_ret = HalfToFloat_ret;
                                        break;
                                    }
                                    v_229 = v_67 == 3u;
                                    if (v_229) {
                                        v_230 = HalfToFloat_ret_1 < HalfToFloat_ret;
                                        if (v_230) {
                                            cond_2 = HalfToFloat_ret_1;
                                        } else {
                                            cond_2 = HalfToFloat_ret;
                                        }
                                        CombineF_ret = cond_2;
                                        break;
                                    }
                                    v_231 = HalfToFloat_ret_1 > HalfToFloat_ret;
                                    if (v_231) {
                                        cond_3 = HalfToFloat_ret_1;
                                    } else {
                                        cond_3 = HalfToFloat_ret;
                                    }
                                    CombineF_ret = cond_3;
                                    break;
                                }
                                while (true) {
                                    v_232 = as_type<uint>(CombineF_ret);
                                    v_233 = v_232 >> 16u;
                                    v_234 = v_233 & 32768u;
                                    v_235 = v_232 & 2147483647u;
                                    v_236 = v_235 > 2139095040u;
                                    if (v_236) {
                                        v_237 = v_234 | 32256u;
                                        FloatToHalf_ret = v_237;
                                        break;
                                    }
                                    v_238 = v_235 >= 1199566848u;
                                    if (v_238) {
                                        v_239 = v_234 | 31744u;
                                        FloatToHalf_ret = v_239;
                                        break;
                                    }
                                    v_240 = v_235 < 855638017u;
                                    if (v_240) {
                                        FloatToHalf_ret = v_234;
                                        break;
                                    }
                                    v_241 = v_235 >> 23u;
                                    v_242 = v_241 < 113u;
                                    if (v_242) {
                                        v_243 = v_235 & 8388607u;
                                        v_244 = v_243 | 8388608u;
                                        v_245 = 126u - v_241;
                                        v_246 = v_245 & 31u;
                                        v_247 = v_244 >> ((v_246 & 31u));
                                        v_248 = 1u << ((v_246 & 31u));
                                        v_249 = v_248 - 1u;
                                        v_250 = v_244 & v_249;
                                        v_251 = v_245 - 1u;
                                        v_252 = v_251 & 31u;
                                        v_253 = 1u << ((v_252 & 31u));
                                        v_254 = v_250 > v_253;
                                        if (v_254) {
                                            sc_10 = v_254;
                                        } else {
                                            v_255 = v_250 == v_253;
                                            if (v_255) {
                                                v_256 = v_247 & 1u;
                                                v_257 = v_256 != 0u;
                                                sc_11 = v_257;
                                            } else {
                                                sc_11 = v_255;
                                            }
                                            sc_10 = sc_11;
                                        }
                                        if (sc_10) {
                                            v_258 = v_247 + 1u;
                                            q = v_258;
                                        } else {
                                            q = v_247;
                                        }
                                        v_259 = v_234 | q;
                                        FloatToHalf_ret = v_259;
                                        break;
                                    }
                                    v_260 = v_235 & 8388607u;
                                    v_261 = v_241 - 112u;
                                    v_262 = v_261 << 10u;
                                    v_263 = v_260 >> 13u;
                                    v_264 = v_262 | v_263;
                                    v_265 = v_260 & 8191u;
                                    v_266 = v_265 > 4096u;
                                    if (v_266) {
                                        sc_12 = v_266;
                                    } else {
                                        v_267 = v_265 == 4096u;
                                        if (v_267) {
                                            v_268 = v_264 & 1u;
                                            v_269 = v_268 != 0u;
                                            sc_13 = v_269;
                                        } else {
                                            sc_13 = v_267;
                                        }
                                        sc_12 = sc_13;
                                    }
                                    if (sc_12) {
                                        v_270 = v_264 + 1u;
                                        q_1 = v_270;
                                    } else {
                                        q_1 = v_264;
                                    }
                                    v_271 = v_234 | q_1;
                                    FloatToHalf_ret = v_271;
                                    break;
                                }
                                nb = FloatToHalf_ret;
                            } else {
                                nb = v_151;
                            }
                            v_272 = 65535u << ((v_159 & 31u));
                            v_273 = ~v_272;
                            v_274 = v_157 & v_273;
                            v_275 = nb << ((v_159 & 31u));
                            v_276 = v_275 & v_272;
                            v_277 = v_274 | v_276;
                            t_2 = v_157;
                            v_278 = t_2;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(NO.data[v_156]), &v_278, v_277, memory_order_relaxed, memory_order_relaxed) && v_278 == t_2) {}
                            v_279 = v_278 == v_157;
                            if (v_279) {
                                break;
                            }
                            v_280 = tries + 1u;
                            tries = v_280;
                        }
                        break;
                    }
                    v_281 = v_74 * 4u;
                    v_282 = v_281 >> 2u;
                    v_283 = NU.data[v_282];
                    v_284 = v_67 == 0u;
                    if (v_284) {
                        v_285 = v_70 * 4u;
                        v_286 = v_285 >> 2u;
                        NO.data[v_286] = v_283;
                        break;
                    }
                    v_287 = v_70 * 4u;
                    v_288 = v_287 >> 2u;
                    v_289 = NO.data[v_288];
                    v_290 = v_66 == 0u;
                    if (v_290) {
                        v_291 = as_type<float>(v_289);
                        v_292 = as_type<float>(v_283);
                        while (true) {
                            v_293 = v_67 == 1u;
                            if (v_293) {
                                v_294 = v_291 + v_292;
                                CombineF_ret_1 = v_294;
                                break;
                            }
                            v_295 = v_67 == 2u;
                            if (v_295) {
                                v_296 = v_291 * v_292;
                                CombineF_ret_1 = v_296;
                                break;
                            }
                            v_297 = v_289 & 2139095040u;
                            v_298 = v_297 == 2139095040u;
                            if (v_298) {
                                v_299 = v_289 & 8388607u;
                                v_300 = v_299 != 0u;
                                sc_14 = v_300;
                            } else {
                                sc_14 = v_298;
                            }
                            if (sc_14) {
                                sc_15 = sc_14;
                            } else {
                                v_301 = v_283 & 2139095040u;
                                v_302 = v_301 == 2139095040u;
                                if (v_302) {
                                    v_303 = v_283 & 8388607u;
                                    v_304 = v_303 != 0u;
                                    sc_16 = v_304;
                                } else {
                                    sc_16 = v_302;
                                }
                                sc_15 = sc_16;
                            }
                            if (sc_15) {
                                CombineF_ret_1 = as_type<float>(2143289344u);
                                break;
                            }
                            v_305 = v_289 | v_283;
                            v_306 = v_305 & 2147483647u;
                            v_307 = v_306 == 0u;
                            if (v_307) {
                                CombineF_ret_1 = v_291;
                                break;
                            }
                            v_308 = v_67 == 3u;
                            if (v_308) {
                                v_309 = v_292 < v_291;
                                if (v_309) {
                                    cond_4 = v_292;
                                } else {
                                    cond_4 = v_291;
                                }
                                CombineF_ret_1 = cond_4;
                                break;
                            }
                            v_310 = v_292 > v_291;
                            if (v_310) {
                                cond_5 = v_292;
                            } else {
                                cond_5 = v_291;
                            }
                            CombineF_ret_1 = cond_5;
                            break;
                        }
                        v_311 = as_type<uint>(CombineF_ret_1);
                        NO.data[v_288] = v_311;
                    } else {
                        v_312 = int(v_289);
                        v_313 = int(v_283);
                        while (true) {
                            v_314 = v_67 == 1u;
                            if (v_314) {
                                v_315 = v_312 + v_313;
                                CombineI_ret = v_315;
                                break;
                            }
                            v_316 = v_67 == 2u;
                            if (v_316) {
                                v_317 = v_312 * v_313;
                                CombineI_ret = v_317;
                                break;
                            }
                            v_318 = v_67 == 3u;
                            if (v_318) {
                                v_319 = v_313 < v_312;
                                if (v_319) {
                                    cond_6 = v_313;
                                } else {
                                    cond_6 = v_312;
                                }
                                CombineI_ret = cond_6;
                                break;
                            }
                            v_320 = v_313 > v_312;
                            if (v_320) {
                                cond_7 = v_313;
                            } else {
                                cond_7 = v_312;
                            }
                            CombineI_ret = cond_7;
                            break;
                        }
                        v_321 = uint(CombineI_ret);
                        NO.data[v_288] = v_321;
                    }
                    break;
                }
                break;
            }
            break;
        }
        t_3 = 0u;
        while (true) {
            v_322 = np.tuples;
            v_323 = t_3 < v_322;
            if (!(v_323)) {
                break;
            }
            while (true) {
                base_2 = 0u;
                j_1 = 0u;
                while (true) {
                    v_324 = j_1 < 6u;
                    if (!(v_324)) {
                        Tuple_returned_1 = false;
                        break;
                    }
                    v_325 = np.k;
                    v_326 = j_1 < v_325;
                    if (v_326) {
                        v_327 = np.isz;
                        v_328 = np.ioff;
                        v_329 = t_3 * v_325;
                        v_330 = v_328 + v_329;
                        v_331 = v_330 + j_1;
                        while (true) {
                            v_332 = v_327 == 8u;
                            if (v_332) {
                                v_333 = v_331 * 8u;
                                v_334 = v_333 >> 2u;
                                v_335 = NI.data[v_334];
                                v_336 = v_333 + 4u;
                                v_337 = v_336 >> 2u;
                                v_338 = NI.data[v_337];
                                v_339 = int(v_335);
                                v_340 = v_335 & 2147483648u;
                                v_341 = v_340 != 0u;
                                if (v_341) {
                                    cond_8 = 4294967295u;
                                } else {
                                    cond_8 = 0u;
                                }
                                v_342 = v_338 == cond_8;
                                LoadIndex_ret_1 = v_342;
                                v_343 = v_339;
                                break;
                            }
                            v_344 = v_331 * 4u;
                            v_345 = v_344 >> 2u;
                            v_346 = NI.data[v_345];
                            v_347 = int(v_346);
                            LoadIndex_ret_1 = true;
                            v_343 = v_347;
                            break;
                        }
                        v_348 = !LoadIndex_ret_1;
                        if (v_348) {
                            jj_2 = 0u;
                            sc_17 = v_348;
                        } else {
                            t_4 = j_1;
                            v_349 = np.dims[t_4];
                            while (true) {
                                v_350 = int(v_349);
                                v_351 = v_343 < 0;
                                if (v_351) {
                                    v_352 = -v_350;
                                    v_353 = v_343 < v_352;
                                    if (v_353) {
                                        NormIndex_ret_1 = false;
                                        jj_3 = 0u;
                                        break;
                                    }
                                    v_354 = v_343 + v_350;
                                    v_355 = uint(v_354);
                                    NormIndex_ret_1 = true;
                                    jj_3 = v_355;
                                    break;
                                }
                                v_356 = v_343 >= v_350;
                                if (v_356) {
                                    NormIndex_ret_1 = false;
                                    jj_3 = 0u;
                                    break;
                                }
                                v_357 = uint(v_343);
                                NormIndex_ret_1 = true;
                                jj_3 = v_357;
                                break;
                            }
                            v_358 = !NormIndex_ret_1;
                            jj_2 = jj_3;
                            sc_17 = v_358;
                        }
                        if (sc_17) {
                            if (v_11) {
                                v_359 = np.opcode;
                                v_360 = v_359 != 0u;
                                sc_18 = v_360;
                            } else {
                                sc_18 = v_11;
                            }
                            if (sc_18) {
                                v_361 = v_329 + j_1;
                                v_362 = atomic_fetch_min_explicit((device atomic_uint*)&(NS.data[0u]), v_361, memory_order_relaxed);
                            }
                            Tuple_returned_1 = true;
                            break;
                        }
                        t_5 = j_1;
                        v_363 = np.strides[t_5];
                        v_364 = jj_2 * v_363;
                        v_365 = base_2 + v_364;
                        base_3 = v_365;
                    } else {
                        base_3 = base_2;
                    }
                    v_366 = j_1 + 1u;
                    base_2 = base_3;
                    j_1 = v_366;
                }
                if (Tuple_returned_1) {
                    break;
                }
                v_367 = np.t;
                v_368 = np.red;
                v_369 = np.ooff;
                v_370 = v_369 + base_2;
                v_371 = v_370 + v_10;
                v_372 = np.uoff;
                v_373 = np.slice;
                v_374 = t_3 * v_373;
                v_375 = v_372 + v_374;
                v_376 = v_375 + v_10;
                while (true) {
                    v_377 = v_367 == 5u;
                    if (v_377) {
                        v_378 = v_376 * 8u;
                        v_379 = v_378 >> 2u;
                        v_380 = NU.data[v_379];
                        v_381 = v_378 + 4u;
                        v_382 = v_381 >> 2u;
                        v_383 = NU.data[v_382];
                        v_384 = v_368 == 0u;
                        if (v_384) {
                            v_385 = v_371 * 8u;
                            v_386 = v_385 >> 2u;
                            NO.data[v_386] = v_380;
                            v_387 = v_385 + 4u;
                            v_388 = v_387 >> 2u;
                            NO.data[v_388] = v_383;
                            break;
                        }
                        v_389 = v_371 * 8u;
                        v_390 = v_389 >> 2u;
                        v_391 = NO.data[v_390];
                        v_392 = v_389 + 4u;
                        v_393 = v_392 >> 2u;
                        v_394 = NO.data[v_393];
                        while (true) {
                            v_395 = v_368 == 1u;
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
                            v_400 = v_368 == 2u;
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
                            v_427 = v_368 == 3u;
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
                        NO.data[v_390] = Combine64_ret_lo_1;
                        NO.data[v_393] = Combine64_ret_hi_1;
                        break;
                    }
                    v_444 = v_367 == 1u;
                    if (v_444) {
                        while (true) {
                            v_445 = v_376 >> 1u;
                            v_446 = v_445 * 4u;
                            v_447 = v_446 >> 2u;
                            v_448 = NU.data[v_447];
                            v_449 = v_376 & 1u;
                            v_450 = v_449 * 16u;
                            v_451 = v_450 & 31u;
                            v_452 = v_448 >> ((v_451 & 31u));
                            v_453 = v_452 & 65535u;
                            break;
                        }
                        v_454 = v_371 & 1u;
                        v_455 = v_371 >> 1u;
                        v_456 = v_455 * 4u;
                        tries_1 = 0u;
                        while (true) {
                            v_457 = tries_1 < 1000000u;
                            if (!(v_457)) {
                                break;
                            }
                            v_458 = v_456 >> 2u;
                            v_459 = NO.data[v_458];
                            v_460 = v_454 * 16u;
                            v_461 = v_460 & 31u;
                            v_462 = v_459 >> ((v_461 & 31u));
                            v_463 = v_462 & 65535u;
                            v_464 = v_368 != 0u;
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
                                    v_513 = v_368 == 1u;
                                    if (v_513) {
                                        v_514 = HalfToFloat_ret_2 + HalfToFloat_ret_3;
                                        CombineF_ret_2 = v_514;
                                        break;
                                    }
                                    v_515 = v_368 == 2u;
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
                                    v_531 = v_368 == 3u;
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
                            t_6 = v_459;
                            v_580 = t_6;
                            while (!atomic_compare_exchange_weak_explicit((device atomic_uint*)&(NO.data[v_458]), &v_580, v_579, memory_order_relaxed, memory_order_relaxed) && v_580 == t_6) {}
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
                    v_585 = NU.data[v_584];
                    v_586 = v_368 == 0u;
                    if (v_586) {
                        v_587 = v_371 * 4u;
                        v_588 = v_587 >> 2u;
                        NO.data[v_588] = v_585;
                        break;
                    }
                    v_589 = v_371 * 4u;
                    v_590 = v_589 >> 2u;
                    v_591 = NO.data[v_590];
                    v_592 = v_367 == 0u;
                    if (v_592) {
                        v_593 = as_type<float>(v_591);
                        v_594 = as_type<float>(v_585);
                        while (true) {
                            v_595 = v_368 == 1u;
                            if (v_595) {
                                v_596 = v_593 + v_594;
                                CombineF_ret_3 = v_596;
                                break;
                            }
                            v_597 = v_368 == 2u;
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
                            v_610 = v_368 == 3u;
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
                        NO.data[v_590] = v_613;
                    } else {
                        v_614 = int(v_591);
                        v_615 = int(v_585);
                        while (true) {
                            v_616 = v_368 == 1u;
                            if (v_616) {
                                v_617 = v_614 + v_615;
                                CombineI_ret_1 = v_617;
                                break;
                            }
                            v_618 = v_368 == 2u;
                            if (v_618) {
                                v_619 = v_614 * v_615;
                                CombineI_ret_1 = v_619;
                                break;
                            }
                            v_620 = v_368 == 3u;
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
                        NO.data[v_590] = v_623;
                    }
                    break;
                }
                break;
            }
            v_624 = t_3 + 1u;
            t_3 = v_624;
        }
        break;
    }
    return;
}

