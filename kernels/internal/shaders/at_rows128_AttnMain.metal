// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct AttnParams_mem {
    uint flags;
    uint batch;
    uint heads;
    uint kvHeads;
    uint qlen;
    uint klen;
    uint hd;
    float scale;
    int causalOff;
    uint klOff;
    uint qo;
    uint qbs;
    uint qhs;
    uint qrs;
    uint ko;
    uint kbs;
    uint khs;
    uint krs;
    uint vo;
    uint vbs;
    uint vhs;
    uint vrs;
    uint oo;
    uint obs;
    uint ohs;
    uint ors;
    uint mo;
    uint mbs;
    uint mhs;
    uint mrs;
    uint rangeKeys;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(AttnParams_mem) == 128, "AttnParams_mem size");
static_assert(__builtin_offsetof(AttnParams_mem, flags) == 0, "AttnParams_mem.flags offset");
static_assert(__builtin_offsetof(AttnParams_mem, batch) == 4, "AttnParams_mem.batch offset");
static_assert(__builtin_offsetof(AttnParams_mem, heads) == 8, "AttnParams_mem.heads offset");
static_assert(__builtin_offsetof(AttnParams_mem, kvHeads) == 12, "AttnParams_mem.kvHeads offset");
static_assert(__builtin_offsetof(AttnParams_mem, qlen) == 16, "AttnParams_mem.qlen offset");
static_assert(__builtin_offsetof(AttnParams_mem, klen) == 20, "AttnParams_mem.klen offset");
static_assert(__builtin_offsetof(AttnParams_mem, hd) == 24, "AttnParams_mem.hd offset");
static_assert(__builtin_offsetof(AttnParams_mem, scale) == 28, "AttnParams_mem.scale offset");
static_assert(__builtin_offsetof(AttnParams_mem, causalOff) == 32, "AttnParams_mem.causalOff offset");
static_assert(__builtin_offsetof(AttnParams_mem, klOff) == 36, "AttnParams_mem.klOff offset");
static_assert(__builtin_offsetof(AttnParams_mem, qo) == 40, "AttnParams_mem.qo offset");
static_assert(__builtin_offsetof(AttnParams_mem, qbs) == 44, "AttnParams_mem.qbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, qhs) == 48, "AttnParams_mem.qhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, qrs) == 52, "AttnParams_mem.qrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ko) == 56, "AttnParams_mem.ko offset");
static_assert(__builtin_offsetof(AttnParams_mem, kbs) == 60, "AttnParams_mem.kbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, khs) == 64, "AttnParams_mem.khs offset");
static_assert(__builtin_offsetof(AttnParams_mem, krs) == 68, "AttnParams_mem.krs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vo) == 72, "AttnParams_mem.vo offset");
static_assert(__builtin_offsetof(AttnParams_mem, vbs) == 76, "AttnParams_mem.vbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vhs) == 80, "AttnParams_mem.vhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vrs) == 84, "AttnParams_mem.vrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, oo) == 88, "AttnParams_mem.oo offset");
static_assert(__builtin_offsetof(AttnParams_mem, obs) == 92, "AttnParams_mem.obs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ohs) == 96, "AttnParams_mem.ohs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ors) == 100, "AttnParams_mem.ors offset");
static_assert(__builtin_offsetof(AttnParams_mem, mo) == 104, "AttnParams_mem.mo offset");
static_assert(__builtin_offsetof(AttnParams_mem, mbs) == 108, "AttnParams_mem.mbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, mhs) == 112, "AttnParams_mem.mhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, mrs) == 116, "AttnParams_mem.mrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, rangeKeys) == 120, "AttnParams_mem.rangeKeys offset");
static_assert(__builtin_offsetof(AttnParams_mem, gridX) == 124, "AttnParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void AttnMain(
    constant AttnParams_mem& ap [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AQ [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AK [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AV [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AO [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& AM [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& AKL [[buffer(6)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(7)]],
    uint3 AttnMain_gid_in [[threadgroup_position_in_grid]],
    uint3 AttnMain_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 2048> Ks;
    threadgroup array<float, 2048> Vs;
    thread uint3 AttnMain_gid = uint3(AttnMain_gid_in);
    thread uint3 AttnMain_tid = uint3(AttnMain_tid_in);
    array<float, 128> qv;
    array<float, 129> acc;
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
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    bool v_27;
    uint v_28;
    bool v_29;
    uint v_30;
    bool v_31;
    uint v_32;
    bool v_33;
    uint v_34;
    uint v_35;
    bool v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint d;
    bool v_50;
    uint v_51;
    bool v_52;
    bool sc;
    uint v_53;
    bool v_54;
    bool sc_1;
    bool v_55;
    uint TSize_ret;
    bool v_56;
    bool sc_2;
    bool v_57;
    bool v_58;
    bool v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint LoadBits_ret;
    bool v_63;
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
    uint v_85;
    uint v_86;
    bool v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    float v_91;
    float HalfToFloat_ret;
    bool v_92;
    bool v_93;
    float v_94;
    float v_95;
    float v_96;
    uint v_97;
    uint v_98;
    float v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    float v_105;
    float BitsToFloat_ret;
    bool v_106;
    uint v_107;
    float v_108;
    float v_109;
    float v_110;
    uint t;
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
    int v_122;
    int v_123;
    int v_124;
    uint v_125;
    uint v_126;
    uint lim;
    int v_127;
    int v_128;
    int v_129;
    int v_130;
    int v_131;
    uint v_132;
    uint v_133;
    uint lim_1;
    bool v_134;
    uint lim_2;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    uint v_144;
    uint d_1;
    bool v_145;
    uint t_1;
    uint v_146;
    float m;
    float l;
    bool bad;
    uint kt;
    bool v_147;
    uint i;
    bool v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    bool v_152;
    uint v_153;
    bool v_154;
    bool sc_3;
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
    uint v_165;
    bool v_166;
    bool sc_4;
    bool v_167;
    uint TSize_ret_1;
    bool v_168;
    bool sc_5;
    bool v_169;
    bool v_170;
    bool v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint LoadBits_ret_1;
    bool v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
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
    float BitsToFloat_ret_1;
    bool v_218;
    uint v_219;
    float v_220;
    float v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    bool sc_6;
    bool v_233;
    uint TSize_ret_2;
    bool v_234;
    bool sc_7;
    bool v_235;
    bool v_236;
    bool v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint LoadBits_ret_2;
    bool v_241;
    uint v_242;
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
    uint v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    uint v_264;
    bool v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    float v_269;
    float HalfToFloat_ret_2;
    bool v_270;
    bool v_271;
    float v_272;
    float v_273;
    float v_274;
    uint v_275;
    uint v_276;
    float v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    float v_283;
    float BitsToFloat_ret_2;
    bool v_284;
    uint v_285;
    float v_286;
    float v_287;
    float kv;
    float vv;
    uint t_2;
    uint t_3;
    uint v_288;
    bool v_289;
    uint v_290;
    uint v_291;
    uint cond;
    float m_1;
    float l_1;
    bool bad_1;
    uint j;
    bool v_292;
    uint v_293;
    float part;
    uint d_2;
    bool v_294;
    uint t_4;
    float v_295;
    uint v_296;
    float v_297;
    float v_298;
    float v_299;
    uint v_300;
    float v_301;
    float v_302;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    float v_308;
    float v_309;
    float s;
    uint v_310;
    uint v_311;
    bool v_312;
    uint v_313;
    bool v_314;
    bool sc_8;
    bool sc_9;
    bool v_315;
    float m_2;
    float l_2;
    bool bad_2;
    uint v_316;
    bool v_317;
    bool v_318;
    float v_319;
    float v_320;
    uint d_3;
    bool v_321;
    uint t_5;
    float v_322;
    float v_323;
    uint v_324;
    float v_325;
    float m_3;
    float l_3;
    float v_326;
    float v_327;
    float v_328;
    uint d_4;
    bool v_329;
    uint v_330;
    float v_331;
    float v_332;
    uint t_6;
    float v_333;
    float v_334;
    uint v_335;
    uint v_336;
    bool v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    uint v_344;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    uint cond_1;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint d_5;
    bool v_355;
    bool v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    uint t_7;
    float v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint v_366;
    uint v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint d_6;
    bool v_374;
    uint v_375;
    bool v_376;
    uint v_377;
    bool v_378;
    uint v_379;
    uint v_380;
    uint t_8;
    float v_381;
    float OutVal_ret;
    bool v_382;
    float cond_2;
    float v_383;
    uint v_384;
    uint v_385;
    bool v_386;
    uint v_387;
    bool v_388;
    bool v_389;
    bool sc_10;
    uint v_390;
    uint v_391;
    uint v_392;
    uint t_9;
    float v_393;
    float OutVal_ret_1;
    bool v_394;
    float cond_3;
    float v_395;
    bool v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    bool v_401;
    uint v_402;
    uint FloatToHalf_ret;
    bool v_403;
    uint v_404;
    bool v_405;
    uint v_406;
    bool v_407;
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
    bool sc_11;
    bool v_420;
    uint v_421;
    bool v_422;
    bool sc_12;
    uint v_423;
    uint q;
    uint v_424;
    uint v_425;
    uint v_426;
    uint v_427;
    uint v_428;
    uint v_429;
    uint v_430;
    bool v_431;
    bool sc_13;
    bool v_432;
    uint v_433;
    bool v_434;
    bool sc_14;
    uint v_435;
    uint q_1;
    uint v_436;
    uint FloatToBits_ret;
    bool v_437;
    uint v_438;
    uint v_439;
    bool v_440;
    uint v_441;
    bool v_442;
    bool sc_15;
    uint v_443;
    uint v_444;
    uint v_445;
    uint FloatToBF16_ret;
    uint v_446;
    uint v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    uint v_451;
    float v_452;
    float OutVal_ret_2;
    bool v_453;
    float cond_4;
    float v_454;
    uint v_455;
    uint v_456;
    uint v_457;
    uint v_458;
    bool v_459;
    uint v_460;
    uint FloatToHalf_ret_1;
    bool v_461;
    uint v_462;
    bool v_463;
    uint v_464;
    bool v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    uint v_469;
    uint v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    uint v_474;
    uint v_475;
    uint v_476;
    bool v_477;
    bool sc_16;
    bool v_478;
    uint v_479;
    bool v_480;
    bool sc_17;
    uint v_481;
    uint q_2;
    uint v_482;
    uint v_483;
    uint v_484;
    uint v_485;
    uint v_486;
    uint v_487;
    uint v_488;
    bool v_489;
    bool sc_18;
    bool v_490;
    uint v_491;
    bool v_492;
    bool sc_19;
    uint v_493;
    uint q_3;
    uint v_494;
    uint FloatToBits_ret_1;
    bool v_495;
    uint v_496;
    uint v_497;
    bool v_498;
    uint v_499;
    bool v_500;
    bool sc_20;
    uint v_501;
    uint v_502;
    uint v_503;
    uint FloatToBF16_ret_1;
    uint v_504;
    uint v_505;
    uint v_506;
    uint v_507;
    uint v_508;
    uint v_509;
    uint v_510;
    uint v_511;
    uint t_10;
    float v_512;
    float OutVal_ret_3;
    bool v_513;
    float cond_5;
    float v_514;
    bool v_515;
    uint v_516;
    uint v_517;
    uint v_518;
    uint v_519;
    bool v_520;
    uint v_521;
    uint FloatToHalf_ret_2;
    bool v_522;
    uint v_523;
    bool v_524;
    uint v_525;
    bool v_526;
    uint v_527;
    uint v_528;
    uint v_529;
    uint v_530;
    uint v_531;
    uint v_532;
    uint v_533;
    uint v_534;
    uint v_535;
    uint v_536;
    uint v_537;
    bool v_538;
    bool sc_21;
    bool v_539;
    uint v_540;
    bool v_541;
    bool sc_22;
    uint v_542;
    uint q_4;
    uint v_543;
    uint v_544;
    uint v_545;
    uint v_546;
    uint v_547;
    uint v_548;
    uint v_549;
    bool v_550;
    bool sc_23;
    bool v_551;
    uint v_552;
    bool v_553;
    bool sc_24;
    uint v_554;
    uint q_5;
    uint v_555;
    uint FloatToBits_ret_2;
    bool v_556;
    uint v_557;
    uint v_558;
    bool v_559;
    uint v_560;
    bool v_561;
    bool sc_25;
    uint v_562;
    uint v_563;
    uint v_564;
    uint FloatToBF16_ret_2;
    uint v_565;
    uint v_566;
    uint v_567;
    uint v_568;
    uint v_569;
    uint v_570;
    uint v_571;
    uint v_572;
    uint v_573;
    uint v_574;
    uint v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    uint v_580;
    uint v_581;
    bool v_582;
    uint t_11;
    float v_583;
    float OutVal_ret_4;
    bool v_584;
    float cond_6;
    float v_585;
    bool v_586;
    uint v_587;
    uint v_588;
    uint v_589;
    uint v_590;
    bool v_591;
    uint v_592;
    uint FloatToHalf_ret_3;
    bool v_593;
    uint v_594;
    bool v_595;
    uint v_596;
    bool v_597;
    uint v_598;
    uint v_599;
    uint v_600;
    uint v_601;
    uint v_602;
    uint v_603;
    uint v_604;
    uint v_605;
    uint v_606;
    uint v_607;
    uint v_608;
    bool v_609;
    bool sc_26;
    bool v_610;
    uint v_611;
    bool v_612;
    bool sc_27;
    uint v_613;
    uint q_6;
    uint v_614;
    uint v_615;
    uint v_616;
    uint v_617;
    uint v_618;
    uint v_619;
    uint v_620;
    bool v_621;
    bool sc_28;
    bool v_622;
    uint v_623;
    bool v_624;
    bool sc_29;
    uint v_625;
    uint q_7;
    uint v_626;
    uint FloatToBits_ret_3;
    bool v_627;
    uint v_628;
    uint v_629;
    bool v_630;
    uint v_631;
    bool v_632;
    bool sc_30;
    uint v_633;
    uint v_634;
    uint v_635;
    uint FloatToBF16_ret_3;
    uint v_636;
    uint v_637;
    uint v_638;
    uint v_639;
    uint v_640;
    uint v_641;
    uint v_642;
    uint v_643;
    uint v_644;
    uint v_645;
    uint v_646;
    uint v_647;
    uint v_648;
    uint v_649;
    uint v_650;
    uint v_651;
    uint v_652;
    uint v_653;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = AttnMain_gid;
    v_2 = AttnMain_tid;
    while (true) {
        v_3 = v_2.x;
        v_4 = v_1.y;
        v_5 = ap.gridX;
        v_6 = v_4 * v_5;
        v_7 = v_1.x;
        v_8 = v_6 + v_7;
        v_9 = ap.qlen;
        v_10 = v_9 + 64u;
        v_11 = v_10 - 1u;
        v_12 = v_11 / 64u;
        v_13 = v_8 % v_12;
        v_14 = v_8 / v_12;
        v_15 = ap.heads;
        v_16 = v_14 % v_15;
        v_17 = v_14 / v_15;
        v_18 = ap.batch;
        v_19 = v_17 % v_18;
        v_20 = v_17 / v_18;
        v_21 = ap.flags;
        v_22 = v_21 >> 8u;
        v_23 = v_22 & 255u;
        v_24 = v_20 >= v_23;
        if (v_24) {
            break;
        }
        v_25 = v_21 & 3u;
        v_26 = v_21 & 4u;
        v_27 = v_26 != 0u;
        v_28 = v_21 & 8u;
        v_29 = v_28 != 0u;
        v_30 = v_21 & 16u;
        v_31 = v_30 != 0u;
        v_32 = v_21 & 32u;
        v_33 = v_32 != 0u;
        v_34 = v_13 * 64u;
        v_35 = v_34 + v_3;
        v_36 = v_35 < v_9;
        v_37 = ap.kvHeads;
        v_38 = v_15 / v_37;
        v_39 = v_16 / v_38;
        qv = array<float, 128>{};
        v_40 = ap.qo;
        v_41 = ap.qbs;
        v_42 = v_19 * v_41;
        v_43 = v_40 + v_42;
        v_44 = ap.qhs;
        v_45 = v_16 * v_44;
        v_46 = v_43 + v_45;
        v_47 = ap.qrs;
        v_48 = v_35 * v_47;
        v_49 = v_46 + v_48;
        d = 0u;
        while (true) {
            v_50 = d < 128u;
            if (!(v_50)) {
                break;
            }
            if (v_36) {
                v_51 = ap.hd;
                v_52 = d < v_51;
                sc = v_52;
            } else {
                sc = v_36;
            }
            if (sc) {
                v_53 = v_49 + d;
                while (true) {
                    v_54 = v_25 == 1u;
                    if (v_54) {
                        sc_1 = v_54;
                    } else {
                        v_55 = v_25 == 2u;
                        sc_1 = v_55;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_56 = v_25 == 6u;
                    if (v_56) {
                        sc_2 = v_56;
                    } else {
                        v_57 = v_25 == 7u;
                        sc_2 = v_57;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_58 = v_25 == 5u;
                    if (v_58) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_59 = TSize_ret == 4u;
                    if (v_59) {
                        v_60 = v_53 * 4u;
                        v_61 = v_60 >> 2u;
                        v_62 = AQ.data[v_61];
                        LoadBits_ret = v_62;
                        break;
                    }
                    v_63 = TSize_ret == 2u;
                    if (v_63) {
                        v_64 = v_53 >> 1u;
                        v_65 = v_64 * 4u;
                        v_66 = v_65 >> 2u;
                        v_67 = AQ.data[v_66];
                        v_68 = v_53 & 1u;
                        v_69 = v_68 * 16u;
                        v_70 = v_69 & 31u;
                        v_71 = v_67 >> ((v_70 & 31u));
                        v_72 = v_71 & 65535u;
                        LoadBits_ret = v_72;
                        break;
                    }
                    v_73 = v_53 >> 2u;
                    v_74 = v_73 * 4u;
                    v_75 = v_74 >> 2u;
                    v_76 = AQ.data[v_75];
                    v_77 = v_53 & 3u;
                    v_78 = v_77 * 8u;
                    v_79 = v_78 & 31u;
                    v_80 = v_76 >> ((v_79 & 31u));
                    v_81 = v_80 & 255u;
                    LoadBits_ret = v_81;
                    break;
                }
                while (true) {
                    if (v_54) {
                        while (true) {
                            v_82 = LoadBits_ret & 32768u;
                            v_83 = v_82 << 16u;
                            v_84 = LoadBits_ret >> 10u;
                            v_85 = v_84 & 31u;
                            v_86 = LoadBits_ret & 1023u;
                            v_87 = v_85 == 31u;
                            if (v_87) {
                                v_88 = v_83 | 2139095040u;
                                v_89 = v_86 << 13u;
                                v_90 = v_88 | v_89;
                                v_91 = as_type<float>(v_90);
                                HalfToFloat_ret = v_91;
                                break;
                            }
                            v_92 = v_85 == 0u;
                            if (v_92) {
                                v_93 = v_86 == 0u;
                                if (v_93) {
                                    v_94 = as_type<float>(v_83);
                                    HalfToFloat_ret = v_94;
                                    break;
                                }
                                v_95 = float(v_86);
                                v_96 = v_95 * (5.9604645e-08f);
                                v_97 = as_type<uint>(v_96);
                                v_98 = v_97 | v_83;
                                v_99 = as_type<float>(v_98);
                                HalfToFloat_ret = v_99;
                                break;
                            }
                            v_100 = v_85 + 112u;
                            v_101 = v_100 << 23u;
                            v_102 = v_83 | v_101;
                            v_103 = v_86 << 13u;
                            v_104 = v_102 | v_103;
                            v_105 = as_type<float>(v_104);
                            HalfToFloat_ret = v_105;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_106 = v_25 == 2u;
                    if (v_106) {
                        v_107 = LoadBits_ret << 16u;
                        v_108 = as_type<float>(v_107);
                        BitsToFloat_ret = v_108;
                        break;
                    }
                    v_109 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_109;
                    break;
                }
                v_110 = BitsToFloat_ret;
            } else {
                v_110 = 0.0f;
            }
            t = d;
            qv[t] = v_110;
            v_111 = d + 1u;
            d = v_111;
        }
        v_112 = ap.rangeKeys;
        v_113 = v_20 * v_112;
        v_114 = ap.klen;
        v_115 = v_113 + v_112;
        v_116 = min(v_114, v_115);
        if (v_29) {
            v_117 = ap.klOff;
            v_118 = v_117 + v_19;
            v_119 = v_118 * 4u;
            v_120 = v_119 >> 2u;
            v_121 = AKL.data[v_120];
            v_122 = as_type<int>(v_121);
            v_123 = int(v_114);
            v_124 = clamp(v_122, 0, v_123);
            v_125 = uint(v_124);
            v_126 = min(v_116, v_125);
            lim = v_126;
        } else {
            lim = v_116;
        }
        if (v_31) {
            v_127 = int(v_35);
            v_128 = ap.causalOff;
            v_129 = v_127 + v_128;
            v_130 = v_129 + 1;
            v_131 = max(v_130, 0);
            v_132 = uint(v_131);
            v_133 = min(lim, v_132);
            lim_1 = v_133;
        } else {
            lim_1 = lim;
        }
        v_134 = !v_36;
        if (v_134) {
            lim_2 = 0u;
        } else {
            lim_2 = lim_1;
        }
        v_135 = ap.mo;
        v_136 = ap.mbs;
        v_137 = v_19 * v_136;
        v_138 = v_135 + v_137;
        v_139 = ap.mhs;
        v_140 = v_16 * v_139;
        v_141 = v_138 + v_140;
        v_142 = ap.mrs;
        v_143 = v_35 * v_142;
        v_144 = v_141 + v_143;
        acc = array<float, 129>{};
        d_1 = 0u;
        while (true) {
            v_145 = d_1 < 129u;
            if (!(v_145)) {
                break;
            }
            t_1 = d_1;
            acc[t_1] = 0.0f;
            v_146 = d_1 + 1u;
            d_1 = v_146;
        }
        m = as_type<float>(4286578688u);
        l = 0.0f;
        bad = false;
        kt = v_113;
        while (true) {
            v_147 = kt < v_116;
            if (!(v_147)) {
                break;
            }
            i = v_3;
            while (true) {
                v_148 = i < 2048u;
                if (!(v_148)) {
                    break;
                }
                v_149 = i / 128u;
                v_150 = i % 128u;
                v_151 = kt + v_149;
                v_152 = v_151 < v_116;
                if (v_152) {
                    v_153 = ap.hd;
                    v_154 = v_150 < v_153;
                    sc_3 = v_154;
                } else {
                    sc_3 = v_152;
                }
                if (sc_3) {
                    v_155 = ap.ko;
                    v_156 = ap.kbs;
                    v_157 = v_19 * v_156;
                    v_158 = v_155 + v_157;
                    v_159 = ap.khs;
                    v_160 = v_39 * v_159;
                    v_161 = v_158 + v_160;
                    v_162 = ap.krs;
                    v_163 = v_151 * v_162;
                    v_164 = v_161 + v_163;
                    v_165 = v_164 + v_150;
                    while (true) {
                        v_166 = v_25 == 1u;
                        if (v_166) {
                            sc_4 = v_166;
                        } else {
                            v_167 = v_25 == 2u;
                            sc_4 = v_167;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_168 = v_25 == 6u;
                        if (v_168) {
                            sc_5 = v_168;
                        } else {
                            v_169 = v_25 == 7u;
                            sc_5 = v_169;
                        }
                        if (sc_5) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_170 = v_25 == 5u;
                        if (v_170) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    while (true) {
                        v_171 = TSize_ret_1 == 4u;
                        if (v_171) {
                            v_172 = v_165 * 4u;
                            v_173 = v_172 >> 2u;
                            v_174 = AK.data[v_173];
                            LoadBits_ret_1 = v_174;
                            break;
                        }
                        v_175 = TSize_ret_1 == 2u;
                        if (v_175) {
                            v_176 = v_165 >> 1u;
                            v_177 = v_176 * 4u;
                            v_178 = v_177 >> 2u;
                            v_179 = AK.data[v_178];
                            v_180 = v_165 & 1u;
                            v_181 = v_180 * 16u;
                            v_182 = v_181 & 31u;
                            v_183 = v_179 >> ((v_182 & 31u));
                            v_184 = v_183 & 65535u;
                            LoadBits_ret_1 = v_184;
                            break;
                        }
                        v_185 = v_165 >> 2u;
                        v_186 = v_185 * 4u;
                        v_187 = v_186 >> 2u;
                        v_188 = AK.data[v_187];
                        v_189 = v_165 & 3u;
                        v_190 = v_189 * 8u;
                        v_191 = v_190 & 31u;
                        v_192 = v_188 >> ((v_191 & 31u));
                        v_193 = v_192 & 255u;
                        LoadBits_ret_1 = v_193;
                        break;
                    }
                    while (true) {
                        if (v_166) {
                            while (true) {
                                v_194 = LoadBits_ret_1 & 32768u;
                                v_195 = v_194 << 16u;
                                v_196 = LoadBits_ret_1 >> 10u;
                                v_197 = v_196 & 31u;
                                v_198 = LoadBits_ret_1 & 1023u;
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
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_218 = v_25 == 2u;
                        if (v_218) {
                            v_219 = LoadBits_ret_1 << 16u;
                            v_220 = as_type<float>(v_219);
                            BitsToFloat_ret_1 = v_220;
                            break;
                        }
                        v_221 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret_1 = v_221;
                        break;
                    }
                    v_222 = ap.vo;
                    v_223 = ap.vbs;
                    v_224 = v_19 * v_223;
                    v_225 = v_222 + v_224;
                    v_226 = ap.vhs;
                    v_227 = v_39 * v_226;
                    v_228 = v_225 + v_227;
                    v_229 = ap.vrs;
                    v_230 = v_151 * v_229;
                    v_231 = v_228 + v_230;
                    v_232 = v_231 + v_150;
                    while (true) {
                        if (v_166) {
                            sc_6 = v_166;
                        } else {
                            v_233 = v_25 == 2u;
                            sc_6 = v_233;
                        }
                        if (sc_6) {
                            TSize_ret_2 = 2u;
                            break;
                        }
                        v_234 = v_25 == 6u;
                        if (v_234) {
                            sc_7 = v_234;
                        } else {
                            v_235 = v_25 == 7u;
                            sc_7 = v_235;
                        }
                        if (sc_7) {
                            TSize_ret_2 = 1u;
                            break;
                        }
                        v_236 = v_25 == 5u;
                        if (v_236) {
                            TSize_ret_2 = 8u;
                            break;
                        }
                        TSize_ret_2 = 4u;
                        break;
                    }
                    while (true) {
                        v_237 = TSize_ret_2 == 4u;
                        if (v_237) {
                            v_238 = v_232 * 4u;
                            v_239 = v_238 >> 2u;
                            v_240 = AV.data[v_239];
                            LoadBits_ret_2 = v_240;
                            break;
                        }
                        v_241 = TSize_ret_2 == 2u;
                        if (v_241) {
                            v_242 = v_232 >> 1u;
                            v_243 = v_242 * 4u;
                            v_244 = v_243 >> 2u;
                            v_245 = AV.data[v_244];
                            v_246 = v_232 & 1u;
                            v_247 = v_246 * 16u;
                            v_248 = v_247 & 31u;
                            v_249 = v_245 >> ((v_248 & 31u));
                            v_250 = v_249 & 65535u;
                            LoadBits_ret_2 = v_250;
                            break;
                        }
                        v_251 = v_232 >> 2u;
                        v_252 = v_251 * 4u;
                        v_253 = v_252 >> 2u;
                        v_254 = AV.data[v_253];
                        v_255 = v_232 & 3u;
                        v_256 = v_255 * 8u;
                        v_257 = v_256 & 31u;
                        v_258 = v_254 >> ((v_257 & 31u));
                        v_259 = v_258 & 255u;
                        LoadBits_ret_2 = v_259;
                        break;
                    }
                    while (true) {
                        if (v_166) {
                            while (true) {
                                v_260 = LoadBits_ret_2 & 32768u;
                                v_261 = v_260 << 16u;
                                v_262 = LoadBits_ret_2 >> 10u;
                                v_263 = v_262 & 31u;
                                v_264 = LoadBits_ret_2 & 1023u;
                                v_265 = v_263 == 31u;
                                if (v_265) {
                                    v_266 = v_261 | 2139095040u;
                                    v_267 = v_264 << 13u;
                                    v_268 = v_266 | v_267;
                                    v_269 = as_type<float>(v_268);
                                    HalfToFloat_ret_2 = v_269;
                                    break;
                                }
                                v_270 = v_263 == 0u;
                                if (v_270) {
                                    v_271 = v_264 == 0u;
                                    if (v_271) {
                                        v_272 = as_type<float>(v_261);
                                        HalfToFloat_ret_2 = v_272;
                                        break;
                                    }
                                    v_273 = float(v_264);
                                    v_274 = v_273 * (5.9604645e-08f);
                                    v_275 = as_type<uint>(v_274);
                                    v_276 = v_275 | v_261;
                                    v_277 = as_type<float>(v_276);
                                    HalfToFloat_ret_2 = v_277;
                                    break;
                                }
                                v_278 = v_263 + 112u;
                                v_279 = v_278 << 23u;
                                v_280 = v_261 | v_279;
                                v_281 = v_264 << 13u;
                                v_282 = v_280 | v_281;
                                v_283 = as_type<float>(v_282);
                                HalfToFloat_ret_2 = v_283;
                                break;
                            }
                            BitsToFloat_ret_2 = HalfToFloat_ret_2;
                            break;
                        }
                        v_284 = v_25 == 2u;
                        if (v_284) {
                            v_285 = LoadBits_ret_2 << 16u;
                            v_286 = as_type<float>(v_285);
                            BitsToFloat_ret_2 = v_286;
                            break;
                        }
                        v_287 = as_type<float>(LoadBits_ret_2);
                        BitsToFloat_ret_2 = v_287;
                        break;
                    }
                    kv = BitsToFloat_ret_1;
                    vv = BitsToFloat_ret_2;
                } else {
                    kv = 0.0f;
                    vv = 0.0f;
                }
                t_2 = i;
                Ks[t_2] = kv;
                t_3 = i;
                Vs[t_3] = vv;
                v_288 = i + 64u;
                i = v_288;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_289 = lim_2 > kt;
            if (v_289) {
                v_290 = lim_2 - kt;
                v_291 = min(16u, v_290);
                cond = v_291;
            } else {
                cond = 0u;
            }
            m_1 = m;
            l_1 = l;
            bad_1 = bad;
            j = 0u;
            while (true) {
                v_292 = j < cond;
                if (!(v_292)) {
                    break;
                }
                v_293 = j * 128u;
                part = 0.0f;
                d_2 = 0u;
                while (true) {
                    v_294 = d_2 < 128u;
                    if (!(v_294)) {
                        break;
                    }
                    t_4 = d_2;
                    v_295 = qv[t_4];
                    v_296 = v_293 + d_2;
                    v_297 = Ks[v_296];
                    v_298 = v_295 * v_297;
                    v_299 = part + v_298;
                    v_300 = d_2 + 1u;
                    part = v_299;
                    d_2 = v_300;
                }
                v_301 = ap.scale;
                v_302 = part * v_301;
                if (v_27) {
                    v_303 = v_144 + kt;
                    v_304 = v_303 + j;
                    v_305 = v_304 * 4u;
                    v_306 = v_305 >> 2u;
                    v_307 = AM.data[v_306];
                    v_308 = as_type<float>(v_307);
                    v_309 = v_302 + v_308;
                    s = v_309;
                } else {
                    s = v_302;
                }
                v_310 = as_type<uint>(s);
                v_311 = v_310 & 2139095040u;
                v_312 = v_311 == 2139095040u;
                if (v_312) {
                    v_313 = v_310 & 8388607u;
                    v_314 = v_313 != 0u;
                    sc_8 = v_314;
                } else {
                    sc_8 = v_312;
                }
                if (sc_8) {
                    sc_9 = sc_8;
                } else {
                    v_315 = v_310 == 2139095040u;
                    sc_9 = v_315;
                }
                if (sc_9) {
                    m_2 = m_1;
                    l_2 = l_1;
                    bad_2 = true;
                    v_316 = j + 1u;
                    m_1 = m_2;
                    l_1 = l_2;
                    bad_1 = bad_2;
                    j = v_316;
                    continue;
                }
                v_317 = v_310 == 4286578688u;
                if (v_317) {
                    m_2 = m_1;
                    l_2 = l_1;
                    bad_2 = bad_1;
                    v_316 = j + 1u;
                    m_1 = m_2;
                    l_1 = l_2;
                    bad_1 = bad_2;
                    j = v_316;
                    continue;
                }
                v_318 = s > m_1;
                if (v_318) {
                    v_319 = m_1 - s;
                    v_320 = exp(v_319);
                    d_3 = 0u;
                    while (true) {
                        v_321 = d_3 < 128u;
                        if (!(v_321)) {
                            break;
                        }
                        t_5 = d_3;
                        v_322 = acc[t_5];
                        v_323 = v_322 * v_320;
                        acc[t_5] = v_323;
                        v_324 = d_3 + 1u;
                        d_3 = v_324;
                    }
                    v_325 = l_1 * v_320;
                    m_3 = s;
                    l_3 = v_325;
                } else {
                    m_3 = m_1;
                    l_3 = l_1;
                }
                v_326 = s - m_3;
                v_327 = exp(v_326);
                v_328 = l_3 + v_327;
                d_4 = 0u;
                while (true) {
                    v_329 = d_4 < 128u;
                    if (!(v_329)) {
                        break;
                    }
                    v_330 = v_293 + d_4;
                    v_331 = Vs[v_330];
                    v_332 = v_327 * v_331;
                    t_6 = d_4;
                    v_333 = acc[t_6];
                    v_334 = v_333 + v_332;
                    acc[t_6] = v_334;
                    v_335 = d_4 + 1u;
                    d_4 = v_335;
                }
                m_2 = m_3;
                l_2 = v_328;
                bad_2 = bad_1;
                v_316 = j + 1u;
                m_1 = m_2;
                l_1 = l_2;
                bad_1 = bad_2;
                j = v_316;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_336 = kt + 16u;
            m = m_1;
            l = l_1;
            bad = bad_1;
            kt = v_336;
        }
        if (v_134) {
            break;
        }
        v_337 = v_23 > 1u;
        if (v_337) {
            v_338 = v_20 * v_18;
            v_339 = v_338 * v_15;
            v_340 = v_19 * v_15;
            v_341 = v_339 + v_340;
            v_342 = v_341 + v_16;
            v_343 = v_342 * v_9;
            v_344 = v_343 + v_35;
            v_345 = ap.hd;
            v_346 = v_345 + 2u;
            v_347 = v_344 * v_346;
            v_348 = v_347 * 4u;
            v_349 = v_348 >> 2u;
            if (bad) {
                cond_1 = 2143289344u;
            } else {
                v_350 = as_type<uint>(m);
                cond_1 = v_350;
            }
            AS.data[v_349] = cond_1;
            v_351 = v_347 + 1u;
            v_352 = v_351 * 4u;
            v_353 = v_352 >> 2u;
            v_354 = as_type<uint>(l);
            AS.data[v_353] = v_354;
            d_5 = 0u;
            while (true) {
                v_355 = d_5 < 128u;
                if (!(v_355)) {
                    break;
                }
                v_356 = d_5 < v_345;
                if (v_356) {
                    v_357 = v_347 + 2u;
                    v_358 = v_357 + d_5;
                    v_359 = v_358 * 4u;
                    v_360 = v_359 >> 2u;
                    t_7 = d_5;
                    v_361 = acc[t_7];
                    v_362 = as_type<uint>(v_361);
                    AS.data[v_360] = v_362;
                }
                v_363 = d_5 + 1u;
                d_5 = v_363;
            }
            break;
        }
        v_364 = ap.oo;
        v_365 = ap.obs;
        v_366 = v_19 * v_365;
        v_367 = v_364 + v_366;
        v_368 = ap.ohs;
        v_369 = v_16 * v_368;
        v_370 = v_367 + v_369;
        v_371 = ap.ors;
        v_372 = v_35 * v_371;
        v_373 = v_370 + v_372;
        d_6 = 0u;
        while (true) {
            v_374 = d_6 < 128u;
            if (!(v_374)) {
                break;
            }
            v_375 = ap.hd;
            v_376 = d_6 < v_375;
            if (v_376) {
                v_377 = v_373 + d_6;
                v_378 = v_25 == 0u;
                if (v_378) {
                    v_379 = v_377 * 4u;
                    v_380 = v_379 >> 2u;
                    t_8 = d_6;
                    v_381 = acc[t_8];
                    while (true) {
                        if (bad) {
                            OutVal_ret = as_type<float>(2143289344u);
                            break;
                        }
                        v_382 = l == 0.0f;
                        if (v_382) {
                            if (v_33) {
                                cond_2 = 0.0f;
                            } else {
                                cond_2 = as_type<float>(2143289344u);
                            }
                            OutVal_ret = cond_2;
                            break;
                        }
                        v_383 = precise::divide(v_381, l);
                        OutVal_ret = v_383;
                        break;
                    }
                    v_384 = as_type<uint>(OutVal_ret);
                    AO.data[v_380] = v_384;
                } else {
                    v_385 = v_377 & 1u;
                    v_386 = v_385 == 0u;
                    if (v_386) {
                        v_387 = d_6 + 1u;
                        v_388 = v_387 < v_375;
                        if (v_388) {
                            v_389 = v_387 < 128u;
                            sc_10 = v_389;
                        } else {
                            sc_10 = v_388;
                        }
                        if (sc_10) {
                            v_390 = v_377 >> 1u;
                            v_391 = v_390 * 4u;
                            v_392 = v_391 >> 2u;
                            t_9 = d_6;
                            v_393 = acc[t_9];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_1 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_394 = l == 0.0f;
                                if (v_394) {
                                    if (v_33) {
                                        cond_3 = 0.0f;
                                    } else {
                                        cond_3 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_1 = cond_3;
                                    break;
                                }
                                v_395 = precise::divide(v_393, l);
                                OutVal_ret_1 = v_395;
                                break;
                            }
                            while (true) {
                                v_396 = v_25 == 1u;
                                if (v_396) {
                                    while (true) {
                                        v_397 = as_type<uint>(OutVal_ret_1);
                                        v_398 = v_397 >> 16u;
                                        v_399 = v_398 & 32768u;
                                        v_400 = v_397 & 2147483647u;
                                        v_401 = v_400 > 2139095040u;
                                        if (v_401) {
                                            v_402 = v_399 | 32256u;
                                            FloatToHalf_ret = v_402;
                                            break;
                                        }
                                        v_403 = v_400 >= 1199566848u;
                                        if (v_403) {
                                            v_404 = v_399 | 31744u;
                                            FloatToHalf_ret = v_404;
                                            break;
                                        }
                                        v_405 = v_400 < 855638017u;
                                        if (v_405) {
                                            FloatToHalf_ret = v_399;
                                            break;
                                        }
                                        v_406 = v_400 >> 23u;
                                        v_407 = v_406 < 113u;
                                        if (v_407) {
                                            v_408 = v_400 & 8388607u;
                                            v_409 = v_408 | 8388608u;
                                            v_410 = 126u - v_406;
                                            v_411 = v_410 & 31u;
                                            v_412 = v_409 >> ((v_411 & 31u));
                                            v_413 = 1u << ((v_411 & 31u));
                                            v_414 = v_413 - 1u;
                                            v_415 = v_409 & v_414;
                                            v_416 = v_410 - 1u;
                                            v_417 = v_416 & 31u;
                                            v_418 = 1u << ((v_417 & 31u));
                                            v_419 = v_415 > v_418;
                                            if (v_419) {
                                                sc_11 = v_419;
                                            } else {
                                                v_420 = v_415 == v_418;
                                                if (v_420) {
                                                    v_421 = v_412 & 1u;
                                                    v_422 = v_421 != 0u;
                                                    sc_12 = v_422;
                                                } else {
                                                    sc_12 = v_420;
                                                }
                                                sc_11 = sc_12;
                                            }
                                            if (sc_11) {
                                                v_423 = v_412 + 1u;
                                                q = v_423;
                                            } else {
                                                q = v_412;
                                            }
                                            v_424 = v_399 | q;
                                            FloatToHalf_ret = v_424;
                                            break;
                                        }
                                        v_425 = v_400 & 8388607u;
                                        v_426 = v_406 - 112u;
                                        v_427 = v_426 << 10u;
                                        v_428 = v_425 >> 13u;
                                        v_429 = v_427 | v_428;
                                        v_430 = v_425 & 8191u;
                                        v_431 = v_430 > 4096u;
                                        if (v_431) {
                                            sc_13 = v_431;
                                        } else {
                                            v_432 = v_430 == 4096u;
                                            if (v_432) {
                                                v_433 = v_429 & 1u;
                                                v_434 = v_433 != 0u;
                                                sc_14 = v_434;
                                            } else {
                                                sc_14 = v_432;
                                            }
                                            sc_13 = sc_14;
                                        }
                                        if (sc_13) {
                                            v_435 = v_429 + 1u;
                                            q_1 = v_435;
                                        } else {
                                            q_1 = v_429;
                                        }
                                        v_436 = v_399 | q_1;
                                        FloatToHalf_ret = v_436;
                                        break;
                                    }
                                    FloatToBits_ret = FloatToHalf_ret;
                                    break;
                                }
                                v_437 = v_25 == 2u;
                                if (v_437) {
                                    while (true) {
                                        v_438 = as_type<uint>(OutVal_ret_1);
                                        v_439 = v_438 & 2139095040u;
                                        v_440 = v_439 == 2139095040u;
                                        if (v_440) {
                                            v_441 = v_438 & 8388607u;
                                            v_442 = v_441 != 0u;
                                            sc_15 = v_442;
                                        } else {
                                            sc_15 = v_440;
                                        }
                                        if (sc_15) {
                                            v_443 = v_438 >> 16u;
                                            v_444 = v_443 | 64u;
                                            v_445 = v_444 & 65535u;
                                            FloatToBF16_ret = v_445;
                                            break;
                                        }
                                        v_446 = v_438 + 32767u;
                                        v_447 = v_438 >> 16u;
                                        v_448 = v_447 & 1u;
                                        v_449 = v_446 + v_448;
                                        v_450 = v_449 >> 16u;
                                        FloatToBF16_ret = v_450;
                                        break;
                                    }
                                    FloatToBits_ret = FloatToBF16_ret;
                                    break;
                                }
                                v_451 = as_type<uint>(OutVal_ret_1);
                                FloatToBits_ret = v_451;
                                break;
                            }
                            v_452 = acc[v_387];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_2 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_453 = l == 0.0f;
                                if (v_453) {
                                    if (v_33) {
                                        cond_4 = 0.0f;
                                    } else {
                                        cond_4 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_2 = cond_4;
                                    break;
                                }
                                v_454 = precise::divide(v_452, l);
                                OutVal_ret_2 = v_454;
                                break;
                            }
                            while (true) {
                                if (v_396) {
                                    while (true) {
                                        v_455 = as_type<uint>(OutVal_ret_2);
                                        v_456 = v_455 >> 16u;
                                        v_457 = v_456 & 32768u;
                                        v_458 = v_455 & 2147483647u;
                                        v_459 = v_458 > 2139095040u;
                                        if (v_459) {
                                            v_460 = v_457 | 32256u;
                                            FloatToHalf_ret_1 = v_460;
                                            break;
                                        }
                                        v_461 = v_458 >= 1199566848u;
                                        if (v_461) {
                                            v_462 = v_457 | 31744u;
                                            FloatToHalf_ret_1 = v_462;
                                            break;
                                        }
                                        v_463 = v_458 < 855638017u;
                                        if (v_463) {
                                            FloatToHalf_ret_1 = v_457;
                                            break;
                                        }
                                        v_464 = v_458 >> 23u;
                                        v_465 = v_464 < 113u;
                                        if (v_465) {
                                            v_466 = v_458 & 8388607u;
                                            v_467 = v_466 | 8388608u;
                                            v_468 = 126u - v_464;
                                            v_469 = v_468 & 31u;
                                            v_470 = v_467 >> ((v_469 & 31u));
                                            v_471 = 1u << ((v_469 & 31u));
                                            v_472 = v_471 - 1u;
                                            v_473 = v_467 & v_472;
                                            v_474 = v_468 - 1u;
                                            v_475 = v_474 & 31u;
                                            v_476 = 1u << ((v_475 & 31u));
                                            v_477 = v_473 > v_476;
                                            if (v_477) {
                                                sc_16 = v_477;
                                            } else {
                                                v_478 = v_473 == v_476;
                                                if (v_478) {
                                                    v_479 = v_470 & 1u;
                                                    v_480 = v_479 != 0u;
                                                    sc_17 = v_480;
                                                } else {
                                                    sc_17 = v_478;
                                                }
                                                sc_16 = sc_17;
                                            }
                                            if (sc_16) {
                                                v_481 = v_470 + 1u;
                                                q_2 = v_481;
                                            } else {
                                                q_2 = v_470;
                                            }
                                            v_482 = v_457 | q_2;
                                            FloatToHalf_ret_1 = v_482;
                                            break;
                                        }
                                        v_483 = v_458 & 8388607u;
                                        v_484 = v_464 - 112u;
                                        v_485 = v_484 << 10u;
                                        v_486 = v_483 >> 13u;
                                        v_487 = v_485 | v_486;
                                        v_488 = v_483 & 8191u;
                                        v_489 = v_488 > 4096u;
                                        if (v_489) {
                                            sc_18 = v_489;
                                        } else {
                                            v_490 = v_488 == 4096u;
                                            if (v_490) {
                                                v_491 = v_487 & 1u;
                                                v_492 = v_491 != 0u;
                                                sc_19 = v_492;
                                            } else {
                                                sc_19 = v_490;
                                            }
                                            sc_18 = sc_19;
                                        }
                                        if (sc_18) {
                                            v_493 = v_487 + 1u;
                                            q_3 = v_493;
                                        } else {
                                            q_3 = v_487;
                                        }
                                        v_494 = v_457 | q_3;
                                        FloatToHalf_ret_1 = v_494;
                                        break;
                                    }
                                    FloatToBits_ret_1 = FloatToHalf_ret_1;
                                    break;
                                }
                                v_495 = v_25 == 2u;
                                if (v_495) {
                                    while (true) {
                                        v_496 = as_type<uint>(OutVal_ret_2);
                                        v_497 = v_496 & 2139095040u;
                                        v_498 = v_497 == 2139095040u;
                                        if (v_498) {
                                            v_499 = v_496 & 8388607u;
                                            v_500 = v_499 != 0u;
                                            sc_20 = v_500;
                                        } else {
                                            sc_20 = v_498;
                                        }
                                        if (sc_20) {
                                            v_501 = v_496 >> 16u;
                                            v_502 = v_501 | 64u;
                                            v_503 = v_502 & 65535u;
                                            FloatToBF16_ret_1 = v_503;
                                            break;
                                        }
                                        v_504 = v_496 + 32767u;
                                        v_505 = v_496 >> 16u;
                                        v_506 = v_505 & 1u;
                                        v_507 = v_504 + v_506;
                                        v_508 = v_507 >> 16u;
                                        FloatToBF16_ret_1 = v_508;
                                        break;
                                    }
                                    FloatToBits_ret_1 = FloatToBF16_ret_1;
                                    break;
                                }
                                v_509 = as_type<uint>(OutVal_ret_2);
                                FloatToBits_ret_1 = v_509;
                                break;
                            }
                            v_510 = FloatToBits_ret_1 << 16u;
                            v_511 = FloatToBits_ret | v_510;
                            AO.data[v_392] = v_511;
                        } else {
                            t_10 = d_6;
                            v_512 = acc[t_10];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_3 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_513 = l == 0.0f;
                                if (v_513) {
                                    if (v_33) {
                                        cond_5 = 0.0f;
                                    } else {
                                        cond_5 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_3 = cond_5;
                                    break;
                                }
                                v_514 = precise::divide(v_512, l);
                                OutVal_ret_3 = v_514;
                                break;
                            }
                            while (true) {
                                v_515 = v_25 == 1u;
                                if (v_515) {
                                    while (true) {
                                        v_516 = as_type<uint>(OutVal_ret_3);
                                        v_517 = v_516 >> 16u;
                                        v_518 = v_517 & 32768u;
                                        v_519 = v_516 & 2147483647u;
                                        v_520 = v_519 > 2139095040u;
                                        if (v_520) {
                                            v_521 = v_518 | 32256u;
                                            FloatToHalf_ret_2 = v_521;
                                            break;
                                        }
                                        v_522 = v_519 >= 1199566848u;
                                        if (v_522) {
                                            v_523 = v_518 | 31744u;
                                            FloatToHalf_ret_2 = v_523;
                                            break;
                                        }
                                        v_524 = v_519 < 855638017u;
                                        if (v_524) {
                                            FloatToHalf_ret_2 = v_518;
                                            break;
                                        }
                                        v_525 = v_519 >> 23u;
                                        v_526 = v_525 < 113u;
                                        if (v_526) {
                                            v_527 = v_519 & 8388607u;
                                            v_528 = v_527 | 8388608u;
                                            v_529 = 126u - v_525;
                                            v_530 = v_529 & 31u;
                                            v_531 = v_528 >> ((v_530 & 31u));
                                            v_532 = 1u << ((v_530 & 31u));
                                            v_533 = v_532 - 1u;
                                            v_534 = v_528 & v_533;
                                            v_535 = v_529 - 1u;
                                            v_536 = v_535 & 31u;
                                            v_537 = 1u << ((v_536 & 31u));
                                            v_538 = v_534 > v_537;
                                            if (v_538) {
                                                sc_21 = v_538;
                                            } else {
                                                v_539 = v_534 == v_537;
                                                if (v_539) {
                                                    v_540 = v_531 & 1u;
                                                    v_541 = v_540 != 0u;
                                                    sc_22 = v_541;
                                                } else {
                                                    sc_22 = v_539;
                                                }
                                                sc_21 = sc_22;
                                            }
                                            if (sc_21) {
                                                v_542 = v_531 + 1u;
                                                q_4 = v_542;
                                            } else {
                                                q_4 = v_531;
                                            }
                                            v_543 = v_518 | q_4;
                                            FloatToHalf_ret_2 = v_543;
                                            break;
                                        }
                                        v_544 = v_519 & 8388607u;
                                        v_545 = v_525 - 112u;
                                        v_546 = v_545 << 10u;
                                        v_547 = v_544 >> 13u;
                                        v_548 = v_546 | v_547;
                                        v_549 = v_544 & 8191u;
                                        v_550 = v_549 > 4096u;
                                        if (v_550) {
                                            sc_23 = v_550;
                                        } else {
                                            v_551 = v_549 == 4096u;
                                            if (v_551) {
                                                v_552 = v_548 & 1u;
                                                v_553 = v_552 != 0u;
                                                sc_24 = v_553;
                                            } else {
                                                sc_24 = v_551;
                                            }
                                            sc_23 = sc_24;
                                        }
                                        if (sc_23) {
                                            v_554 = v_548 + 1u;
                                            q_5 = v_554;
                                        } else {
                                            q_5 = v_548;
                                        }
                                        v_555 = v_518 | q_5;
                                        FloatToHalf_ret_2 = v_555;
                                        break;
                                    }
                                    FloatToBits_ret_2 = FloatToHalf_ret_2;
                                    break;
                                }
                                v_556 = v_25 == 2u;
                                if (v_556) {
                                    while (true) {
                                        v_557 = as_type<uint>(OutVal_ret_3);
                                        v_558 = v_557 & 2139095040u;
                                        v_559 = v_558 == 2139095040u;
                                        if (v_559) {
                                            v_560 = v_557 & 8388607u;
                                            v_561 = v_560 != 0u;
                                            sc_25 = v_561;
                                        } else {
                                            sc_25 = v_559;
                                        }
                                        if (sc_25) {
                                            v_562 = v_557 >> 16u;
                                            v_563 = v_562 | 64u;
                                            v_564 = v_563 & 65535u;
                                            FloatToBF16_ret_2 = v_564;
                                            break;
                                        }
                                        v_565 = v_557 + 32767u;
                                        v_566 = v_557 >> 16u;
                                        v_567 = v_566 & 1u;
                                        v_568 = v_565 + v_567;
                                        v_569 = v_568 >> 16u;
                                        FloatToBF16_ret_2 = v_569;
                                        break;
                                    }
                                    FloatToBits_ret_2 = FloatToBF16_ret_2;
                                    break;
                                }
                                v_570 = as_type<uint>(OutVal_ret_3);
                                FloatToBits_ret_2 = v_570;
                                break;
                            }
                            v_571 = v_385 * 16u;
                            v_572 = v_377 >> 1u;
                            v_573 = v_572 * 4u;
                            v_574 = v_573 >> 2u;
                            v_575 = v_571 & 31u;
                            v_576 = 65535u << ((v_575 & 31u));
                            v_577 = ~v_576;
                            v_578 = atomic_fetch_and_explicit((device atomic_uint*)&(AO.data[v_574]), v_577, memory_order_relaxed);
                            v_579 = FloatToBits_ret_2 & 65535u;
                            v_580 = v_579 << ((v_575 & 31u));
                            v_581 = atomic_fetch_or_explicit((device atomic_uint*)&(AO.data[v_574]), v_580, memory_order_relaxed);
                        }
                    } else {
                        v_582 = d_6 == 0u;
                        if (v_582) {
                            t_11 = d_6;
                            v_583 = acc[t_11];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_4 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_584 = l == 0.0f;
                                if (v_584) {
                                    if (v_33) {
                                        cond_6 = 0.0f;
                                    } else {
                                        cond_6 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_4 = cond_6;
                                    break;
                                }
                                v_585 = precise::divide(v_583, l);
                                OutVal_ret_4 = v_585;
                                break;
                            }
                            while (true) {
                                v_586 = v_25 == 1u;
                                if (v_586) {
                                    while (true) {
                                        v_587 = as_type<uint>(OutVal_ret_4);
                                        v_588 = v_587 >> 16u;
                                        v_589 = v_588 & 32768u;
                                        v_590 = v_587 & 2147483647u;
                                        v_591 = v_590 > 2139095040u;
                                        if (v_591) {
                                            v_592 = v_589 | 32256u;
                                            FloatToHalf_ret_3 = v_592;
                                            break;
                                        }
                                        v_593 = v_590 >= 1199566848u;
                                        if (v_593) {
                                            v_594 = v_589 | 31744u;
                                            FloatToHalf_ret_3 = v_594;
                                            break;
                                        }
                                        v_595 = v_590 < 855638017u;
                                        if (v_595) {
                                            FloatToHalf_ret_3 = v_589;
                                            break;
                                        }
                                        v_596 = v_590 >> 23u;
                                        v_597 = v_596 < 113u;
                                        if (v_597) {
                                            v_598 = v_590 & 8388607u;
                                            v_599 = v_598 | 8388608u;
                                            v_600 = 126u - v_596;
                                            v_601 = v_600 & 31u;
                                            v_602 = v_599 >> ((v_601 & 31u));
                                            v_603 = 1u << ((v_601 & 31u));
                                            v_604 = v_603 - 1u;
                                            v_605 = v_599 & v_604;
                                            v_606 = v_600 - 1u;
                                            v_607 = v_606 & 31u;
                                            v_608 = 1u << ((v_607 & 31u));
                                            v_609 = v_605 > v_608;
                                            if (v_609) {
                                                sc_26 = v_609;
                                            } else {
                                                v_610 = v_605 == v_608;
                                                if (v_610) {
                                                    v_611 = v_602 & 1u;
                                                    v_612 = v_611 != 0u;
                                                    sc_27 = v_612;
                                                } else {
                                                    sc_27 = v_610;
                                                }
                                                sc_26 = sc_27;
                                            }
                                            if (sc_26) {
                                                v_613 = v_602 + 1u;
                                                q_6 = v_613;
                                            } else {
                                                q_6 = v_602;
                                            }
                                            v_614 = v_589 | q_6;
                                            FloatToHalf_ret_3 = v_614;
                                            break;
                                        }
                                        v_615 = v_590 & 8388607u;
                                        v_616 = v_596 - 112u;
                                        v_617 = v_616 << 10u;
                                        v_618 = v_615 >> 13u;
                                        v_619 = v_617 | v_618;
                                        v_620 = v_615 & 8191u;
                                        v_621 = v_620 > 4096u;
                                        if (v_621) {
                                            sc_28 = v_621;
                                        } else {
                                            v_622 = v_620 == 4096u;
                                            if (v_622) {
                                                v_623 = v_619 & 1u;
                                                v_624 = v_623 != 0u;
                                                sc_29 = v_624;
                                            } else {
                                                sc_29 = v_622;
                                            }
                                            sc_28 = sc_29;
                                        }
                                        if (sc_28) {
                                            v_625 = v_619 + 1u;
                                            q_7 = v_625;
                                        } else {
                                            q_7 = v_619;
                                        }
                                        v_626 = v_589 | q_7;
                                        FloatToHalf_ret_3 = v_626;
                                        break;
                                    }
                                    FloatToBits_ret_3 = FloatToHalf_ret_3;
                                    break;
                                }
                                v_627 = v_25 == 2u;
                                if (v_627) {
                                    while (true) {
                                        v_628 = as_type<uint>(OutVal_ret_4);
                                        v_629 = v_628 & 2139095040u;
                                        v_630 = v_629 == 2139095040u;
                                        if (v_630) {
                                            v_631 = v_628 & 8388607u;
                                            v_632 = v_631 != 0u;
                                            sc_30 = v_632;
                                        } else {
                                            sc_30 = v_630;
                                        }
                                        if (sc_30) {
                                            v_633 = v_628 >> 16u;
                                            v_634 = v_633 | 64u;
                                            v_635 = v_634 & 65535u;
                                            FloatToBF16_ret_3 = v_635;
                                            break;
                                        }
                                        v_636 = v_628 + 32767u;
                                        v_637 = v_628 >> 16u;
                                        v_638 = v_637 & 1u;
                                        v_639 = v_636 + v_638;
                                        v_640 = v_639 >> 16u;
                                        FloatToBF16_ret_3 = v_640;
                                        break;
                                    }
                                    FloatToBits_ret_3 = FloatToBF16_ret_3;
                                    break;
                                }
                                v_641 = as_type<uint>(OutVal_ret_4);
                                FloatToBits_ret_3 = v_641;
                                break;
                            }
                            v_642 = v_385 * 16u;
                            v_643 = v_377 >> 1u;
                            v_644 = v_643 * 4u;
                            v_645 = v_644 >> 2u;
                            v_646 = v_642 & 31u;
                            v_647 = 65535u << ((v_646 & 31u));
                            v_648 = ~v_647;
                            v_649 = atomic_fetch_and_explicit((device atomic_uint*)&(AO.data[v_645]), v_648, memory_order_relaxed);
                            v_650 = FloatToBits_ret_3 & 65535u;
                            v_651 = v_650 << ((v_646 & 31u));
                            v_652 = atomic_fetch_or_explicit((device atomic_uint*)&(AO.data[v_645]), v_651, memory_order_relaxed);
                        }
                    }
                }
            }
            v_653 = d_6 + 1u;
            d_6 = v_653;
        }
        break;
    }
    return;
}

