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
    uint3 AttnMain_tid_in [[thread_position_in_threadgroup]],
    uint gl_SubgroupInvocationID_in [[thread_index_in_simdgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 2048> Ks;
    threadgroup array<float, 2048> Vs;
    thread uint3 AttnMain_gid = uint3(AttnMain_gid_in);
    thread uint3 AttnMain_tid = uint3(AttnMain_tid_in);
    thread uint gl_SubgroupInvocationID = uint(gl_SubgroupInvocationID_in);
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
    uint v_36;
    uint v_37;
    bool v_38;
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
    uint v_50;
    uint v_51;
    uint v_52;
    uint d;
    bool v_53;
    uint v_54;
    uint v_55;
    bool v_56;
    bool sc;
    uint v_57;
    uint v_58;
    bool v_59;
    bool sc_1;
    bool v_60;
    uint TSize_ret;
    bool v_61;
    bool sc_2;
    bool v_62;
    bool v_63;
    bool v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint LoadBits_ret;
    bool v_68;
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
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    bool v_92;
    uint v_93;
    uint v_94;
    uint v_95;
    float v_96;
    float HalfToFloat_ret;
    bool v_97;
    bool v_98;
    float v_99;
    float v_100;
    float v_101;
    uint v_102;
    uint v_103;
    float v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    float v_110;
    float BitsToFloat_ret;
    bool v_111;
    uint v_112;
    float v_113;
    float v_114;
    float v_115;
    uint t;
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
    int v_127;
    int v_128;
    int v_129;
    uint v_130;
    uint v_131;
    uint lim;
    int v_132;
    int v_133;
    int v_134;
    int v_135;
    int v_136;
    uint v_137;
    uint v_138;
    uint lim_1;
    bool v_139;
    uint lim_2;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint d_1;
    bool v_150;
    uint t_1;
    uint v_151;
    float m;
    float l;
    bool bad;
    uint kt;
    bool v_152;
    uint i;
    bool v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    bool v_157;
    uint v_158;
    bool v_159;
    bool sc_3;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    bool v_171;
    bool sc_4;
    bool v_172;
    uint TSize_ret_1;
    bool v_173;
    bool sc_5;
    bool v_174;
    bool v_175;
    bool v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint LoadBits_ret_1;
    bool v_180;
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
    uint v_199;
    uint v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    bool v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    float v_208;
    float HalfToFloat_ret_1;
    bool v_209;
    bool v_210;
    float v_211;
    float v_212;
    float v_213;
    uint v_214;
    uint v_215;
    float v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    float v_222;
    float BitsToFloat_ret_1;
    bool v_223;
    uint v_224;
    float v_225;
    float v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    bool sc_6;
    bool v_238;
    uint TSize_ret_2;
    bool v_239;
    bool sc_7;
    bool v_240;
    bool v_241;
    bool v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    uint LoadBits_ret_2;
    bool v_246;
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
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    bool v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    float v_274;
    float HalfToFloat_ret_2;
    bool v_275;
    bool v_276;
    float v_277;
    float v_278;
    float v_279;
    uint v_280;
    uint v_281;
    float v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    float v_288;
    float BitsToFloat_ret_2;
    bool v_289;
    uint v_290;
    float v_291;
    float v_292;
    float kv;
    float vv;
    uint t_2;
    uint t_3;
    uint v_293;
    bool v_294;
    uint v_295;
    uint v_296;
    uint cond;
    float m_1;
    float l_1;
    bool bad_1;
    uint j;
    bool v_297;
    uint v_298;
    uint v_299;
    float part;
    uint d_2;
    bool v_300;
    uint t_4;
    float v_301;
    uint v_302;
    float v_303;
    float v_304;
    float v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    float v_309;
    float v_310;
    float v_311;
    float v_312;
    uint v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    float v_318;
    float v_319;
    float s;
    uint v_320;
    uint v_321;
    bool v_322;
    uint v_323;
    bool v_324;
    bool sc_8;
    bool sc_9;
    bool v_325;
    float m_2;
    float l_2;
    bool bad_2;
    uint v_326;
    bool v_327;
    bool v_328;
    float v_329;
    float v_330;
    uint d_3;
    bool v_331;
    uint t_5;
    float v_332;
    float v_333;
    uint v_334;
    float v_335;
    float m_3;
    float l_3;
    float v_336;
    float v_337;
    float v_338;
    uint d_4;
    bool v_339;
    uint v_340;
    float v_341;
    float v_342;
    uint t_6;
    float v_343;
    float v_344;
    uint v_345;
    uint v_346;
    bool v_347;
    uint v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    bool v_358;
    uint v_359;
    uint v_360;
    uint cond_1;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    uint d_5;
    bool v_366;
    uint v_367;
    bool v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint t_7;
    float v_374;
    uint v_375;
    uint v_376;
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
    uint v_387;
    uint d_6;
    bool v_388;
    uint v_389;
    uint v_390;
    bool v_391;
    uint v_392;
    bool v_393;
    uint v_394;
    uint v_395;
    uint t_8;
    float v_396;
    float OutVal_ret;
    bool v_397;
    float cond_2;
    float v_398;
    uint v_399;
    uint v_400;
    bool v_401;
    uint v_402;
    bool v_403;
    uint v_404;
    bool v_405;
    bool sc_10;
    uint v_406;
    uint v_407;
    uint v_408;
    uint t_9;
    float v_409;
    float OutVal_ret_1;
    bool v_410;
    float cond_3;
    float v_411;
    bool v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    bool v_417;
    uint v_418;
    uint FloatToHalf_ret;
    bool v_419;
    uint v_420;
    bool v_421;
    uint v_422;
    bool v_423;
    uint v_424;
    uint v_425;
    uint v_426;
    uint v_427;
    uint v_428;
    uint v_429;
    uint v_430;
    uint v_431;
    uint v_432;
    uint v_433;
    uint v_434;
    bool v_435;
    bool sc_11;
    bool v_436;
    uint v_437;
    bool v_438;
    bool sc_12;
    uint v_439;
    uint q;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    uint v_444;
    uint v_445;
    uint v_446;
    bool v_447;
    bool sc_13;
    bool v_448;
    uint v_449;
    bool v_450;
    bool sc_14;
    uint v_451;
    uint q_1;
    uint v_452;
    uint FloatToBits_ret;
    bool v_453;
    uint v_454;
    uint v_455;
    bool v_456;
    uint v_457;
    bool v_458;
    bool sc_15;
    uint v_459;
    uint v_460;
    uint v_461;
    uint FloatToBF16_ret;
    uint v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    float v_469;
    float OutVal_ret_2;
    bool v_470;
    float cond_4;
    float v_471;
    uint v_472;
    uint v_473;
    uint v_474;
    uint v_475;
    bool v_476;
    uint v_477;
    uint FloatToHalf_ret_1;
    bool v_478;
    uint v_479;
    bool v_480;
    uint v_481;
    bool v_482;
    uint v_483;
    uint v_484;
    uint v_485;
    uint v_486;
    uint v_487;
    uint v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    uint v_493;
    bool v_494;
    bool sc_16;
    bool v_495;
    uint v_496;
    bool v_497;
    bool sc_17;
    uint v_498;
    uint q_2;
    uint v_499;
    uint v_500;
    uint v_501;
    uint v_502;
    uint v_503;
    uint v_504;
    uint v_505;
    bool v_506;
    bool sc_18;
    bool v_507;
    uint v_508;
    bool v_509;
    bool sc_19;
    uint v_510;
    uint q_3;
    uint v_511;
    uint FloatToBits_ret_1;
    bool v_512;
    uint v_513;
    uint v_514;
    bool v_515;
    uint v_516;
    bool v_517;
    bool sc_20;
    uint v_518;
    uint v_519;
    uint v_520;
    uint FloatToBF16_ret_1;
    uint v_521;
    uint v_522;
    uint v_523;
    uint v_524;
    uint v_525;
    uint v_526;
    uint v_527;
    uint v_528;
    uint t_10;
    float v_529;
    float OutVal_ret_3;
    bool v_530;
    float cond_5;
    float v_531;
    bool v_532;
    uint v_533;
    uint v_534;
    uint v_535;
    uint v_536;
    bool v_537;
    uint v_538;
    uint FloatToHalf_ret_2;
    bool v_539;
    uint v_540;
    bool v_541;
    uint v_542;
    bool v_543;
    uint v_544;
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
    bool v_555;
    bool sc_21;
    bool v_556;
    uint v_557;
    bool v_558;
    bool sc_22;
    uint v_559;
    uint q_4;
    uint v_560;
    uint v_561;
    uint v_562;
    uint v_563;
    uint v_564;
    uint v_565;
    uint v_566;
    bool v_567;
    bool sc_23;
    bool v_568;
    uint v_569;
    bool v_570;
    bool sc_24;
    uint v_571;
    uint q_5;
    uint v_572;
    uint FloatToBits_ret_2;
    bool v_573;
    uint v_574;
    uint v_575;
    bool v_576;
    uint v_577;
    bool v_578;
    bool sc_25;
    uint v_579;
    uint v_580;
    uint v_581;
    uint FloatToBF16_ret_2;
    uint v_582;
    uint v_583;
    uint v_584;
    uint v_585;
    uint v_586;
    uint v_587;
    uint v_588;
    uint v_589;
    uint v_590;
    uint v_591;
    uint v_592;
    uint v_593;
    uint v_594;
    uint v_595;
    uint v_596;
    uint v_597;
    uint v_598;
    bool v_599;
    uint t_11;
    float v_600;
    float OutVal_ret_4;
    bool v_601;
    float cond_6;
    float v_602;
    bool v_603;
    uint v_604;
    uint v_605;
    uint v_606;
    uint v_607;
    bool v_608;
    uint v_609;
    uint FloatToHalf_ret_3;
    bool v_610;
    uint v_611;
    bool v_612;
    uint v_613;
    bool v_614;
    uint v_615;
    uint v_616;
    uint v_617;
    uint v_618;
    uint v_619;
    uint v_620;
    uint v_621;
    uint v_622;
    uint v_623;
    uint v_624;
    uint v_625;
    bool v_626;
    bool sc_26;
    bool v_627;
    uint v_628;
    bool v_629;
    bool sc_27;
    uint v_630;
    uint q_6;
    uint v_631;
    uint v_632;
    uint v_633;
    uint v_634;
    uint v_635;
    uint v_636;
    uint v_637;
    bool v_638;
    bool sc_28;
    bool v_639;
    uint v_640;
    bool v_641;
    bool sc_29;
    uint v_642;
    uint q_7;
    uint v_643;
    uint FloatToBits_ret_3;
    bool v_644;
    uint v_645;
    uint v_646;
    bool v_647;
    uint v_648;
    bool v_649;
    bool sc_30;
    uint v_650;
    uint v_651;
    uint v_652;
    uint FloatToBF16_ret_3;
    uint v_653;
    uint v_654;
    uint v_655;
    uint v_656;
    uint v_657;
    uint v_658;
    uint v_659;
    uint v_660;
    uint v_661;
    uint v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    uint v_667;
    uint v_668;
    uint v_669;
    uint v_670;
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
        v_10 = v_9 + 32u;
        v_11 = v_10 - 1u;
        v_12 = v_11 / 32u;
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
        v_34 = v_3 & 1u;
        v_35 = v_13 * 32u;
        v_36 = v_3 >> 1u;
        v_37 = v_35 + v_36;
        v_38 = v_37 < v_9;
        v_39 = v_34 * 128u;
        v_40 = ap.kvHeads;
        v_41 = v_15 / v_40;
        v_42 = v_16 / v_41;
        qv = array<float, 128>{};
        v_43 = ap.qo;
        v_44 = ap.qbs;
        v_45 = v_19 * v_44;
        v_46 = v_43 + v_45;
        v_47 = ap.qhs;
        v_48 = v_16 * v_47;
        v_49 = v_46 + v_48;
        v_50 = ap.qrs;
        v_51 = v_37 * v_50;
        v_52 = v_49 + v_51;
        d = 0u;
        while (true) {
            v_53 = d < 128u;
            if (!(v_53)) {
                break;
            }
            if (v_38) {
                v_54 = v_39 + d;
                v_55 = ap.hd;
                v_56 = v_54 < v_55;
                sc = v_56;
            } else {
                sc = v_38;
            }
            if (sc) {
                v_57 = v_52 + v_39;
                v_58 = v_57 + d;
                while (true) {
                    v_59 = v_25 == 1u;
                    if (v_59) {
                        sc_1 = v_59;
                    } else {
                        v_60 = v_25 == 2u;
                        sc_1 = v_60;
                    }
                    if (sc_1) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_61 = v_25 == 6u;
                    if (v_61) {
                        sc_2 = v_61;
                    } else {
                        v_62 = v_25 == 7u;
                        sc_2 = v_62;
                    }
                    if (sc_2) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_63 = v_25 == 5u;
                    if (v_63) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_64 = TSize_ret == 4u;
                    if (v_64) {
                        v_65 = v_58 * 4u;
                        v_66 = v_65 >> 2u;
                        v_67 = AQ.data[v_66];
                        LoadBits_ret = v_67;
                        break;
                    }
                    v_68 = TSize_ret == 2u;
                    if (v_68) {
                        v_69 = v_58 >> 1u;
                        v_70 = v_69 * 4u;
                        v_71 = v_70 >> 2u;
                        v_72 = AQ.data[v_71];
                        v_73 = v_58 & 1u;
                        v_74 = v_73 * 16u;
                        v_75 = v_74 & 31u;
                        v_76 = v_72 >> ((v_75 & 31u));
                        v_77 = v_76 & 65535u;
                        LoadBits_ret = v_77;
                        break;
                    }
                    v_78 = v_58 >> 2u;
                    v_79 = v_78 * 4u;
                    v_80 = v_79 >> 2u;
                    v_81 = AQ.data[v_80];
                    v_82 = v_58 & 3u;
                    v_83 = v_82 * 8u;
                    v_84 = v_83 & 31u;
                    v_85 = v_81 >> ((v_84 & 31u));
                    v_86 = v_85 & 255u;
                    LoadBits_ret = v_86;
                    break;
                }
                while (true) {
                    if (v_59) {
                        while (true) {
                            v_87 = LoadBits_ret & 32768u;
                            v_88 = v_87 << 16u;
                            v_89 = LoadBits_ret >> 10u;
                            v_90 = v_89 & 31u;
                            v_91 = LoadBits_ret & 1023u;
                            v_92 = v_90 == 31u;
                            if (v_92) {
                                v_93 = v_88 | 2139095040u;
                                v_94 = v_91 << 13u;
                                v_95 = v_93 | v_94;
                                v_96 = as_type<float>(v_95);
                                HalfToFloat_ret = v_96;
                                break;
                            }
                            v_97 = v_90 == 0u;
                            if (v_97) {
                                v_98 = v_91 == 0u;
                                if (v_98) {
                                    v_99 = as_type<float>(v_88);
                                    HalfToFloat_ret = v_99;
                                    break;
                                }
                                v_100 = float(v_91);
                                v_101 = v_100 * (5.9604645e-08f);
                                v_102 = as_type<uint>(v_101);
                                v_103 = v_102 | v_88;
                                v_104 = as_type<float>(v_103);
                                HalfToFloat_ret = v_104;
                                break;
                            }
                            v_105 = v_90 + 112u;
                            v_106 = v_105 << 23u;
                            v_107 = v_88 | v_106;
                            v_108 = v_91 << 13u;
                            v_109 = v_107 | v_108;
                            v_110 = as_type<float>(v_109);
                            HalfToFloat_ret = v_110;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_111 = v_25 == 2u;
                    if (v_111) {
                        v_112 = LoadBits_ret << 16u;
                        v_113 = as_type<float>(v_112);
                        BitsToFloat_ret = v_113;
                        break;
                    }
                    v_114 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_114;
                    break;
                }
                v_115 = BitsToFloat_ret;
            } else {
                v_115 = 0.0f;
            }
            t = d;
            qv[t] = v_115;
            v_116 = d + 1u;
            d = v_116;
        }
        v_117 = ap.rangeKeys;
        v_118 = v_20 * v_117;
        v_119 = ap.klen;
        v_120 = v_118 + v_117;
        v_121 = min(v_119, v_120);
        if (v_29) {
            v_122 = ap.klOff;
            v_123 = v_122 + v_19;
            v_124 = v_123 * 4u;
            v_125 = v_124 >> 2u;
            v_126 = AKL.data[v_125];
            v_127 = as_type<int>(v_126);
            v_128 = int(v_119);
            v_129 = clamp(v_127, 0, v_128);
            v_130 = uint(v_129);
            v_131 = min(v_121, v_130);
            lim = v_131;
        } else {
            lim = v_121;
        }
        if (v_31) {
            v_132 = int(v_37);
            v_133 = ap.causalOff;
            v_134 = v_132 + v_133;
            v_135 = v_134 + 1;
            v_136 = max(v_135, 0);
            v_137 = uint(v_136);
            v_138 = min(lim, v_137);
            lim_1 = v_138;
        } else {
            lim_1 = lim;
        }
        v_139 = !v_38;
        if (v_139) {
            lim_2 = 0u;
        } else {
            lim_2 = lim_1;
        }
        v_140 = ap.mo;
        v_141 = ap.mbs;
        v_142 = v_19 * v_141;
        v_143 = v_140 + v_142;
        v_144 = ap.mhs;
        v_145 = v_16 * v_144;
        v_146 = v_143 + v_145;
        v_147 = ap.mrs;
        v_148 = v_37 * v_147;
        v_149 = v_146 + v_148;
        acc = array<float, 129>{};
        d_1 = 0u;
        while (true) {
            v_150 = d_1 < 129u;
            if (!(v_150)) {
                break;
            }
            t_1 = d_1;
            acc[t_1] = 0.0f;
            v_151 = d_1 + 1u;
            d_1 = v_151;
        }
        m = as_type<float>(4286578688u);
        l = 0.0f;
        bad = false;
        kt = v_118;
        while (true) {
            v_152 = kt < v_121;
            if (!(v_152)) {
                break;
            }
            i = v_3;
            while (true) {
                v_153 = i < 2048u;
                if (!(v_153)) {
                    break;
                }
                v_154 = i / 256u;
                v_155 = i % 256u;
                v_156 = kt + v_154;
                v_157 = v_156 < v_121;
                if (v_157) {
                    v_158 = ap.hd;
                    v_159 = v_155 < v_158;
                    sc_3 = v_159;
                } else {
                    sc_3 = v_157;
                }
                if (sc_3) {
                    v_160 = ap.ko;
                    v_161 = ap.kbs;
                    v_162 = v_19 * v_161;
                    v_163 = v_160 + v_162;
                    v_164 = ap.khs;
                    v_165 = v_42 * v_164;
                    v_166 = v_163 + v_165;
                    v_167 = ap.krs;
                    v_168 = v_156 * v_167;
                    v_169 = v_166 + v_168;
                    v_170 = v_169 + v_155;
                    while (true) {
                        v_171 = v_25 == 1u;
                        if (v_171) {
                            sc_4 = v_171;
                        } else {
                            v_172 = v_25 == 2u;
                            sc_4 = v_172;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_173 = v_25 == 6u;
                        if (v_173) {
                            sc_5 = v_173;
                        } else {
                            v_174 = v_25 == 7u;
                            sc_5 = v_174;
                        }
                        if (sc_5) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_175 = v_25 == 5u;
                        if (v_175) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    while (true) {
                        v_176 = TSize_ret_1 == 4u;
                        if (v_176) {
                            v_177 = v_170 * 4u;
                            v_178 = v_177 >> 2u;
                            v_179 = AK.data[v_178];
                            LoadBits_ret_1 = v_179;
                            break;
                        }
                        v_180 = TSize_ret_1 == 2u;
                        if (v_180) {
                            v_181 = v_170 >> 1u;
                            v_182 = v_181 * 4u;
                            v_183 = v_182 >> 2u;
                            v_184 = AK.data[v_183];
                            v_185 = v_170 & 1u;
                            v_186 = v_185 * 16u;
                            v_187 = v_186 & 31u;
                            v_188 = v_184 >> ((v_187 & 31u));
                            v_189 = v_188 & 65535u;
                            LoadBits_ret_1 = v_189;
                            break;
                        }
                        v_190 = v_170 >> 2u;
                        v_191 = v_190 * 4u;
                        v_192 = v_191 >> 2u;
                        v_193 = AK.data[v_192];
                        v_194 = v_170 & 3u;
                        v_195 = v_194 * 8u;
                        v_196 = v_195 & 31u;
                        v_197 = v_193 >> ((v_196 & 31u));
                        v_198 = v_197 & 255u;
                        LoadBits_ret_1 = v_198;
                        break;
                    }
                    while (true) {
                        if (v_171) {
                            while (true) {
                                v_199 = LoadBits_ret_1 & 32768u;
                                v_200 = v_199 << 16u;
                                v_201 = LoadBits_ret_1 >> 10u;
                                v_202 = v_201 & 31u;
                                v_203 = LoadBits_ret_1 & 1023u;
                                v_204 = v_202 == 31u;
                                if (v_204) {
                                    v_205 = v_200 | 2139095040u;
                                    v_206 = v_203 << 13u;
                                    v_207 = v_205 | v_206;
                                    v_208 = as_type<float>(v_207);
                                    HalfToFloat_ret_1 = v_208;
                                    break;
                                }
                                v_209 = v_202 == 0u;
                                if (v_209) {
                                    v_210 = v_203 == 0u;
                                    if (v_210) {
                                        v_211 = as_type<float>(v_200);
                                        HalfToFloat_ret_1 = v_211;
                                        break;
                                    }
                                    v_212 = float(v_203);
                                    v_213 = v_212 * (5.9604645e-08f);
                                    v_214 = as_type<uint>(v_213);
                                    v_215 = v_214 | v_200;
                                    v_216 = as_type<float>(v_215);
                                    HalfToFloat_ret_1 = v_216;
                                    break;
                                }
                                v_217 = v_202 + 112u;
                                v_218 = v_217 << 23u;
                                v_219 = v_200 | v_218;
                                v_220 = v_203 << 13u;
                                v_221 = v_219 | v_220;
                                v_222 = as_type<float>(v_221);
                                HalfToFloat_ret_1 = v_222;
                                break;
                            }
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_223 = v_25 == 2u;
                        if (v_223) {
                            v_224 = LoadBits_ret_1 << 16u;
                            v_225 = as_type<float>(v_224);
                            BitsToFloat_ret_1 = v_225;
                            break;
                        }
                        v_226 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret_1 = v_226;
                        break;
                    }
                    v_227 = ap.vo;
                    v_228 = ap.vbs;
                    v_229 = v_19 * v_228;
                    v_230 = v_227 + v_229;
                    v_231 = ap.vhs;
                    v_232 = v_42 * v_231;
                    v_233 = v_230 + v_232;
                    v_234 = ap.vrs;
                    v_235 = v_156 * v_234;
                    v_236 = v_233 + v_235;
                    v_237 = v_236 + v_155;
                    while (true) {
                        if (v_171) {
                            sc_6 = v_171;
                        } else {
                            v_238 = v_25 == 2u;
                            sc_6 = v_238;
                        }
                        if (sc_6) {
                            TSize_ret_2 = 2u;
                            break;
                        }
                        v_239 = v_25 == 6u;
                        if (v_239) {
                            sc_7 = v_239;
                        } else {
                            v_240 = v_25 == 7u;
                            sc_7 = v_240;
                        }
                        if (sc_7) {
                            TSize_ret_2 = 1u;
                            break;
                        }
                        v_241 = v_25 == 5u;
                        if (v_241) {
                            TSize_ret_2 = 8u;
                            break;
                        }
                        TSize_ret_2 = 4u;
                        break;
                    }
                    while (true) {
                        v_242 = TSize_ret_2 == 4u;
                        if (v_242) {
                            v_243 = v_237 * 4u;
                            v_244 = v_243 >> 2u;
                            v_245 = AV.data[v_244];
                            LoadBits_ret_2 = v_245;
                            break;
                        }
                        v_246 = TSize_ret_2 == 2u;
                        if (v_246) {
                            v_247 = v_237 >> 1u;
                            v_248 = v_247 * 4u;
                            v_249 = v_248 >> 2u;
                            v_250 = AV.data[v_249];
                            v_251 = v_237 & 1u;
                            v_252 = v_251 * 16u;
                            v_253 = v_252 & 31u;
                            v_254 = v_250 >> ((v_253 & 31u));
                            v_255 = v_254 & 65535u;
                            LoadBits_ret_2 = v_255;
                            break;
                        }
                        v_256 = v_237 >> 2u;
                        v_257 = v_256 * 4u;
                        v_258 = v_257 >> 2u;
                        v_259 = AV.data[v_258];
                        v_260 = v_237 & 3u;
                        v_261 = v_260 * 8u;
                        v_262 = v_261 & 31u;
                        v_263 = v_259 >> ((v_262 & 31u));
                        v_264 = v_263 & 255u;
                        LoadBits_ret_2 = v_264;
                        break;
                    }
                    while (true) {
                        if (v_171) {
                            while (true) {
                                v_265 = LoadBits_ret_2 & 32768u;
                                v_266 = v_265 << 16u;
                                v_267 = LoadBits_ret_2 >> 10u;
                                v_268 = v_267 & 31u;
                                v_269 = LoadBits_ret_2 & 1023u;
                                v_270 = v_268 == 31u;
                                if (v_270) {
                                    v_271 = v_266 | 2139095040u;
                                    v_272 = v_269 << 13u;
                                    v_273 = v_271 | v_272;
                                    v_274 = as_type<float>(v_273);
                                    HalfToFloat_ret_2 = v_274;
                                    break;
                                }
                                v_275 = v_268 == 0u;
                                if (v_275) {
                                    v_276 = v_269 == 0u;
                                    if (v_276) {
                                        v_277 = as_type<float>(v_266);
                                        HalfToFloat_ret_2 = v_277;
                                        break;
                                    }
                                    v_278 = float(v_269);
                                    v_279 = v_278 * (5.9604645e-08f);
                                    v_280 = as_type<uint>(v_279);
                                    v_281 = v_280 | v_266;
                                    v_282 = as_type<float>(v_281);
                                    HalfToFloat_ret_2 = v_282;
                                    break;
                                }
                                v_283 = v_268 + 112u;
                                v_284 = v_283 << 23u;
                                v_285 = v_266 | v_284;
                                v_286 = v_269 << 13u;
                                v_287 = v_285 | v_286;
                                v_288 = as_type<float>(v_287);
                                HalfToFloat_ret_2 = v_288;
                                break;
                            }
                            BitsToFloat_ret_2 = HalfToFloat_ret_2;
                            break;
                        }
                        v_289 = v_25 == 2u;
                        if (v_289) {
                            v_290 = LoadBits_ret_2 << 16u;
                            v_291 = as_type<float>(v_290);
                            BitsToFloat_ret_2 = v_291;
                            break;
                        }
                        v_292 = as_type<float>(LoadBits_ret_2);
                        BitsToFloat_ret_2 = v_292;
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
                v_293 = i + 64u;
                i = v_293;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_294 = lim_2 > kt;
            if (v_294) {
                v_295 = lim_2 - kt;
                v_296 = min(8u, v_295);
                cond = v_296;
            } else {
                cond = 0u;
            }
            m_1 = m;
            l_1 = l;
            bad_1 = bad;
            j = 0u;
            while (true) {
                v_297 = j < cond;
                if (!(v_297)) {
                    break;
                }
                v_298 = j * 256u;
                v_299 = v_298 + v_39;
                part = 0.0f;
                d_2 = 0u;
                while (true) {
                    v_300 = d_2 < 128u;
                    if (!(v_300)) {
                        break;
                    }
                    t_4 = d_2;
                    v_301 = qv[t_4];
                    v_302 = v_299 + d_2;
                    v_303 = Ks[v_302];
                    v_304 = v_301 * v_303;
                    v_305 = part + v_304;
                    v_306 = d_2 + 1u;
                    part = v_305;
                    d_2 = v_306;
                }
                v_307 = gl_SubgroupInvocationID;
                v_308 = v_307 ^ 1u;
                v_309 = simd_shuffle(part, ushort(v_308));
                v_310 = part + v_309;
                v_311 = ap.scale;
                v_312 = v_310 * v_311;
                if (v_27) {
                    v_313 = v_149 + kt;
                    v_314 = v_313 + j;
                    v_315 = v_314 * 4u;
                    v_316 = v_315 >> 2u;
                    v_317 = AM.data[v_316];
                    v_318 = as_type<float>(v_317);
                    v_319 = v_312 + v_318;
                    s = v_319;
                } else {
                    s = v_312;
                }
                v_320 = as_type<uint>(s);
                v_321 = v_320 & 2139095040u;
                v_322 = v_321 == 2139095040u;
                if (v_322) {
                    v_323 = v_320 & 8388607u;
                    v_324 = v_323 != 0u;
                    sc_8 = v_324;
                } else {
                    sc_8 = v_322;
                }
                if (sc_8) {
                    sc_9 = sc_8;
                } else {
                    v_325 = v_320 == 2139095040u;
                    sc_9 = v_325;
                }
                if (sc_9) {
                    m_2 = m_1;
                    l_2 = l_1;
                    bad_2 = true;
                    v_326 = j + 1u;
                    m_1 = m_2;
                    l_1 = l_2;
                    bad_1 = bad_2;
                    j = v_326;
                    continue;
                }
                v_327 = v_320 == 4286578688u;
                if (v_327) {
                    m_2 = m_1;
                    l_2 = l_1;
                    bad_2 = bad_1;
                    v_326 = j + 1u;
                    m_1 = m_2;
                    l_1 = l_2;
                    bad_1 = bad_2;
                    j = v_326;
                    continue;
                }
                v_328 = s > m_1;
                if (v_328) {
                    v_329 = m_1 - s;
                    v_330 = exp(v_329);
                    d_3 = 0u;
                    while (true) {
                        v_331 = d_3 < 128u;
                        if (!(v_331)) {
                            break;
                        }
                        t_5 = d_3;
                        v_332 = acc[t_5];
                        v_333 = v_332 * v_330;
                        acc[t_5] = v_333;
                        v_334 = d_3 + 1u;
                        d_3 = v_334;
                    }
                    v_335 = l_1 * v_330;
                    m_3 = s;
                    l_3 = v_335;
                } else {
                    m_3 = m_1;
                    l_3 = l_1;
                }
                v_336 = s - m_3;
                v_337 = exp(v_336);
                v_338 = l_3 + v_337;
                d_4 = 0u;
                while (true) {
                    v_339 = d_4 < 128u;
                    if (!(v_339)) {
                        break;
                    }
                    v_340 = v_299 + d_4;
                    v_341 = Vs[v_340];
                    v_342 = v_337 * v_341;
                    t_6 = d_4;
                    v_343 = acc[t_6];
                    v_344 = v_343 + v_342;
                    acc[t_6] = v_344;
                    v_345 = d_4 + 1u;
                    d_4 = v_345;
                }
                m_2 = m_3;
                l_2 = v_338;
                bad_2 = bad_1;
                v_326 = j + 1u;
                m_1 = m_2;
                l_1 = l_2;
                bad_1 = bad_2;
                j = v_326;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_346 = kt + 8u;
            m = m_1;
            l = l_1;
            bad = bad_1;
            kt = v_346;
        }
        if (v_139) {
            break;
        }
        v_347 = v_23 > 1u;
        if (v_347) {
            v_348 = v_20 * v_18;
            v_349 = v_348 * v_15;
            v_350 = v_19 * v_15;
            v_351 = v_349 + v_350;
            v_352 = v_351 + v_16;
            v_353 = v_352 * v_9;
            v_354 = v_353 + v_37;
            v_355 = ap.hd;
            v_356 = v_355 + 2u;
            v_357 = v_354 * v_356;
            v_358 = v_34 == 0u;
            if (v_358) {
                v_359 = v_357 * 4u;
                v_360 = v_359 >> 2u;
                if (bad) {
                    cond_1 = 2143289344u;
                } else {
                    v_361 = as_type<uint>(m);
                    cond_1 = v_361;
                }
                AS.data[v_360] = cond_1;
                v_362 = v_357 + 1u;
                v_363 = v_362 * 4u;
                v_364 = v_363 >> 2u;
                v_365 = as_type<uint>(l);
                AS.data[v_364] = v_365;
            }
            d_5 = 0u;
            while (true) {
                v_366 = d_5 < 128u;
                if (!(v_366)) {
                    break;
                }
                v_367 = v_39 + d_5;
                v_368 = v_367 < v_355;
                if (v_368) {
                    v_369 = v_357 + 2u;
                    v_370 = v_369 + v_39;
                    v_371 = v_370 + d_5;
                    v_372 = v_371 * 4u;
                    v_373 = v_372 >> 2u;
                    t_7 = d_5;
                    v_374 = acc[t_7];
                    v_375 = as_type<uint>(v_374);
                    AS.data[v_373] = v_375;
                }
                v_376 = d_5 + 1u;
                d_5 = v_376;
            }
            break;
        }
        v_377 = ap.oo;
        v_378 = ap.obs;
        v_379 = v_19 * v_378;
        v_380 = v_377 + v_379;
        v_381 = ap.ohs;
        v_382 = v_16 * v_381;
        v_383 = v_380 + v_382;
        v_384 = ap.ors;
        v_385 = v_37 * v_384;
        v_386 = v_383 + v_385;
        v_387 = v_386 + v_39;
        d_6 = 0u;
        while (true) {
            v_388 = d_6 < 128u;
            if (!(v_388)) {
                break;
            }
            v_389 = v_39 + d_6;
            v_390 = ap.hd;
            v_391 = v_389 < v_390;
            if (v_391) {
                v_392 = v_387 + d_6;
                v_393 = v_25 == 0u;
                if (v_393) {
                    v_394 = v_392 * 4u;
                    v_395 = v_394 >> 2u;
                    t_8 = d_6;
                    v_396 = acc[t_8];
                    while (true) {
                        if (bad) {
                            OutVal_ret = as_type<float>(2143289344u);
                            break;
                        }
                        v_397 = l == 0.0f;
                        if (v_397) {
                            if (v_33) {
                                cond_2 = 0.0f;
                            } else {
                                cond_2 = as_type<float>(2143289344u);
                            }
                            OutVal_ret = cond_2;
                            break;
                        }
                        v_398 = precise::divide(v_396, l);
                        OutVal_ret = v_398;
                        break;
                    }
                    v_399 = as_type<uint>(OutVal_ret);
                    AO.data[v_395] = v_399;
                } else {
                    v_400 = v_392 & 1u;
                    v_401 = v_400 == 0u;
                    if (v_401) {
                        v_402 = v_389 + 1u;
                        v_403 = v_402 < v_390;
                        if (v_403) {
                            v_404 = d_6 + 1u;
                            v_405 = v_404 < 128u;
                            sc_10 = v_405;
                        } else {
                            sc_10 = v_403;
                        }
                        if (sc_10) {
                            v_406 = v_392 >> 1u;
                            v_407 = v_406 * 4u;
                            v_408 = v_407 >> 2u;
                            t_9 = d_6;
                            v_409 = acc[t_9];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_1 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_410 = l == 0.0f;
                                if (v_410) {
                                    if (v_33) {
                                        cond_3 = 0.0f;
                                    } else {
                                        cond_3 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_1 = cond_3;
                                    break;
                                }
                                v_411 = precise::divide(v_409, l);
                                OutVal_ret_1 = v_411;
                                break;
                            }
                            while (true) {
                                v_412 = v_25 == 1u;
                                if (v_412) {
                                    while (true) {
                                        v_413 = as_type<uint>(OutVal_ret_1);
                                        v_414 = v_413 >> 16u;
                                        v_415 = v_414 & 32768u;
                                        v_416 = v_413 & 2147483647u;
                                        v_417 = v_416 > 2139095040u;
                                        if (v_417) {
                                            v_418 = v_415 | 32256u;
                                            FloatToHalf_ret = v_418;
                                            break;
                                        }
                                        v_419 = v_416 >= 1199566848u;
                                        if (v_419) {
                                            v_420 = v_415 | 31744u;
                                            FloatToHalf_ret = v_420;
                                            break;
                                        }
                                        v_421 = v_416 < 855638017u;
                                        if (v_421) {
                                            FloatToHalf_ret = v_415;
                                            break;
                                        }
                                        v_422 = v_416 >> 23u;
                                        v_423 = v_422 < 113u;
                                        if (v_423) {
                                            v_424 = v_416 & 8388607u;
                                            v_425 = v_424 | 8388608u;
                                            v_426 = 126u - v_422;
                                            v_427 = v_426 & 31u;
                                            v_428 = v_425 >> ((v_427 & 31u));
                                            v_429 = 1u << ((v_427 & 31u));
                                            v_430 = v_429 - 1u;
                                            v_431 = v_425 & v_430;
                                            v_432 = v_426 - 1u;
                                            v_433 = v_432 & 31u;
                                            v_434 = 1u << ((v_433 & 31u));
                                            v_435 = v_431 > v_434;
                                            if (v_435) {
                                                sc_11 = v_435;
                                            } else {
                                                v_436 = v_431 == v_434;
                                                if (v_436) {
                                                    v_437 = v_428 & 1u;
                                                    v_438 = v_437 != 0u;
                                                    sc_12 = v_438;
                                                } else {
                                                    sc_12 = v_436;
                                                }
                                                sc_11 = sc_12;
                                            }
                                            if (sc_11) {
                                                v_439 = v_428 + 1u;
                                                q = v_439;
                                            } else {
                                                q = v_428;
                                            }
                                            v_440 = v_415 | q;
                                            FloatToHalf_ret = v_440;
                                            break;
                                        }
                                        v_441 = v_416 & 8388607u;
                                        v_442 = v_422 - 112u;
                                        v_443 = v_442 << 10u;
                                        v_444 = v_441 >> 13u;
                                        v_445 = v_443 | v_444;
                                        v_446 = v_441 & 8191u;
                                        v_447 = v_446 > 4096u;
                                        if (v_447) {
                                            sc_13 = v_447;
                                        } else {
                                            v_448 = v_446 == 4096u;
                                            if (v_448) {
                                                v_449 = v_445 & 1u;
                                                v_450 = v_449 != 0u;
                                                sc_14 = v_450;
                                            } else {
                                                sc_14 = v_448;
                                            }
                                            sc_13 = sc_14;
                                        }
                                        if (sc_13) {
                                            v_451 = v_445 + 1u;
                                            q_1 = v_451;
                                        } else {
                                            q_1 = v_445;
                                        }
                                        v_452 = v_415 | q_1;
                                        FloatToHalf_ret = v_452;
                                        break;
                                    }
                                    FloatToBits_ret = FloatToHalf_ret;
                                    break;
                                }
                                v_453 = v_25 == 2u;
                                if (v_453) {
                                    while (true) {
                                        v_454 = as_type<uint>(OutVal_ret_1);
                                        v_455 = v_454 & 2139095040u;
                                        v_456 = v_455 == 2139095040u;
                                        if (v_456) {
                                            v_457 = v_454 & 8388607u;
                                            v_458 = v_457 != 0u;
                                            sc_15 = v_458;
                                        } else {
                                            sc_15 = v_456;
                                        }
                                        if (sc_15) {
                                            v_459 = v_454 >> 16u;
                                            v_460 = v_459 | 64u;
                                            v_461 = v_460 & 65535u;
                                            FloatToBF16_ret = v_461;
                                            break;
                                        }
                                        v_462 = v_454 + 32767u;
                                        v_463 = v_454 >> 16u;
                                        v_464 = v_463 & 1u;
                                        v_465 = v_462 + v_464;
                                        v_466 = v_465 >> 16u;
                                        FloatToBF16_ret = v_466;
                                        break;
                                    }
                                    FloatToBits_ret = FloatToBF16_ret;
                                    break;
                                }
                                v_467 = as_type<uint>(OutVal_ret_1);
                                FloatToBits_ret = v_467;
                                break;
                            }
                            v_468 = d_6 + 1u;
                            v_469 = acc[v_468];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_2 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_470 = l == 0.0f;
                                if (v_470) {
                                    if (v_33) {
                                        cond_4 = 0.0f;
                                    } else {
                                        cond_4 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_2 = cond_4;
                                    break;
                                }
                                v_471 = precise::divide(v_469, l);
                                OutVal_ret_2 = v_471;
                                break;
                            }
                            while (true) {
                                if (v_412) {
                                    while (true) {
                                        v_472 = as_type<uint>(OutVal_ret_2);
                                        v_473 = v_472 >> 16u;
                                        v_474 = v_473 & 32768u;
                                        v_475 = v_472 & 2147483647u;
                                        v_476 = v_475 > 2139095040u;
                                        if (v_476) {
                                            v_477 = v_474 | 32256u;
                                            FloatToHalf_ret_1 = v_477;
                                            break;
                                        }
                                        v_478 = v_475 >= 1199566848u;
                                        if (v_478) {
                                            v_479 = v_474 | 31744u;
                                            FloatToHalf_ret_1 = v_479;
                                            break;
                                        }
                                        v_480 = v_475 < 855638017u;
                                        if (v_480) {
                                            FloatToHalf_ret_1 = v_474;
                                            break;
                                        }
                                        v_481 = v_475 >> 23u;
                                        v_482 = v_481 < 113u;
                                        if (v_482) {
                                            v_483 = v_475 & 8388607u;
                                            v_484 = v_483 | 8388608u;
                                            v_485 = 126u - v_481;
                                            v_486 = v_485 & 31u;
                                            v_487 = v_484 >> ((v_486 & 31u));
                                            v_488 = 1u << ((v_486 & 31u));
                                            v_489 = v_488 - 1u;
                                            v_490 = v_484 & v_489;
                                            v_491 = v_485 - 1u;
                                            v_492 = v_491 & 31u;
                                            v_493 = 1u << ((v_492 & 31u));
                                            v_494 = v_490 > v_493;
                                            if (v_494) {
                                                sc_16 = v_494;
                                            } else {
                                                v_495 = v_490 == v_493;
                                                if (v_495) {
                                                    v_496 = v_487 & 1u;
                                                    v_497 = v_496 != 0u;
                                                    sc_17 = v_497;
                                                } else {
                                                    sc_17 = v_495;
                                                }
                                                sc_16 = sc_17;
                                            }
                                            if (sc_16) {
                                                v_498 = v_487 + 1u;
                                                q_2 = v_498;
                                            } else {
                                                q_2 = v_487;
                                            }
                                            v_499 = v_474 | q_2;
                                            FloatToHalf_ret_1 = v_499;
                                            break;
                                        }
                                        v_500 = v_475 & 8388607u;
                                        v_501 = v_481 - 112u;
                                        v_502 = v_501 << 10u;
                                        v_503 = v_500 >> 13u;
                                        v_504 = v_502 | v_503;
                                        v_505 = v_500 & 8191u;
                                        v_506 = v_505 > 4096u;
                                        if (v_506) {
                                            sc_18 = v_506;
                                        } else {
                                            v_507 = v_505 == 4096u;
                                            if (v_507) {
                                                v_508 = v_504 & 1u;
                                                v_509 = v_508 != 0u;
                                                sc_19 = v_509;
                                            } else {
                                                sc_19 = v_507;
                                            }
                                            sc_18 = sc_19;
                                        }
                                        if (sc_18) {
                                            v_510 = v_504 + 1u;
                                            q_3 = v_510;
                                        } else {
                                            q_3 = v_504;
                                        }
                                        v_511 = v_474 | q_3;
                                        FloatToHalf_ret_1 = v_511;
                                        break;
                                    }
                                    FloatToBits_ret_1 = FloatToHalf_ret_1;
                                    break;
                                }
                                v_512 = v_25 == 2u;
                                if (v_512) {
                                    while (true) {
                                        v_513 = as_type<uint>(OutVal_ret_2);
                                        v_514 = v_513 & 2139095040u;
                                        v_515 = v_514 == 2139095040u;
                                        if (v_515) {
                                            v_516 = v_513 & 8388607u;
                                            v_517 = v_516 != 0u;
                                            sc_20 = v_517;
                                        } else {
                                            sc_20 = v_515;
                                        }
                                        if (sc_20) {
                                            v_518 = v_513 >> 16u;
                                            v_519 = v_518 | 64u;
                                            v_520 = v_519 & 65535u;
                                            FloatToBF16_ret_1 = v_520;
                                            break;
                                        }
                                        v_521 = v_513 + 32767u;
                                        v_522 = v_513 >> 16u;
                                        v_523 = v_522 & 1u;
                                        v_524 = v_521 + v_523;
                                        v_525 = v_524 >> 16u;
                                        FloatToBF16_ret_1 = v_525;
                                        break;
                                    }
                                    FloatToBits_ret_1 = FloatToBF16_ret_1;
                                    break;
                                }
                                v_526 = as_type<uint>(OutVal_ret_2);
                                FloatToBits_ret_1 = v_526;
                                break;
                            }
                            v_527 = FloatToBits_ret_1 << 16u;
                            v_528 = FloatToBits_ret | v_527;
                            AO.data[v_408] = v_528;
                        } else {
                            t_10 = d_6;
                            v_529 = acc[t_10];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_3 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_530 = l == 0.0f;
                                if (v_530) {
                                    if (v_33) {
                                        cond_5 = 0.0f;
                                    } else {
                                        cond_5 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_3 = cond_5;
                                    break;
                                }
                                v_531 = precise::divide(v_529, l);
                                OutVal_ret_3 = v_531;
                                break;
                            }
                            while (true) {
                                v_532 = v_25 == 1u;
                                if (v_532) {
                                    while (true) {
                                        v_533 = as_type<uint>(OutVal_ret_3);
                                        v_534 = v_533 >> 16u;
                                        v_535 = v_534 & 32768u;
                                        v_536 = v_533 & 2147483647u;
                                        v_537 = v_536 > 2139095040u;
                                        if (v_537) {
                                            v_538 = v_535 | 32256u;
                                            FloatToHalf_ret_2 = v_538;
                                            break;
                                        }
                                        v_539 = v_536 >= 1199566848u;
                                        if (v_539) {
                                            v_540 = v_535 | 31744u;
                                            FloatToHalf_ret_2 = v_540;
                                            break;
                                        }
                                        v_541 = v_536 < 855638017u;
                                        if (v_541) {
                                            FloatToHalf_ret_2 = v_535;
                                            break;
                                        }
                                        v_542 = v_536 >> 23u;
                                        v_543 = v_542 < 113u;
                                        if (v_543) {
                                            v_544 = v_536 & 8388607u;
                                            v_545 = v_544 | 8388608u;
                                            v_546 = 126u - v_542;
                                            v_547 = v_546 & 31u;
                                            v_548 = v_545 >> ((v_547 & 31u));
                                            v_549 = 1u << ((v_547 & 31u));
                                            v_550 = v_549 - 1u;
                                            v_551 = v_545 & v_550;
                                            v_552 = v_546 - 1u;
                                            v_553 = v_552 & 31u;
                                            v_554 = 1u << ((v_553 & 31u));
                                            v_555 = v_551 > v_554;
                                            if (v_555) {
                                                sc_21 = v_555;
                                            } else {
                                                v_556 = v_551 == v_554;
                                                if (v_556) {
                                                    v_557 = v_548 & 1u;
                                                    v_558 = v_557 != 0u;
                                                    sc_22 = v_558;
                                                } else {
                                                    sc_22 = v_556;
                                                }
                                                sc_21 = sc_22;
                                            }
                                            if (sc_21) {
                                                v_559 = v_548 + 1u;
                                                q_4 = v_559;
                                            } else {
                                                q_4 = v_548;
                                            }
                                            v_560 = v_535 | q_4;
                                            FloatToHalf_ret_2 = v_560;
                                            break;
                                        }
                                        v_561 = v_536 & 8388607u;
                                        v_562 = v_542 - 112u;
                                        v_563 = v_562 << 10u;
                                        v_564 = v_561 >> 13u;
                                        v_565 = v_563 | v_564;
                                        v_566 = v_561 & 8191u;
                                        v_567 = v_566 > 4096u;
                                        if (v_567) {
                                            sc_23 = v_567;
                                        } else {
                                            v_568 = v_566 == 4096u;
                                            if (v_568) {
                                                v_569 = v_565 & 1u;
                                                v_570 = v_569 != 0u;
                                                sc_24 = v_570;
                                            } else {
                                                sc_24 = v_568;
                                            }
                                            sc_23 = sc_24;
                                        }
                                        if (sc_23) {
                                            v_571 = v_565 + 1u;
                                            q_5 = v_571;
                                        } else {
                                            q_5 = v_565;
                                        }
                                        v_572 = v_535 | q_5;
                                        FloatToHalf_ret_2 = v_572;
                                        break;
                                    }
                                    FloatToBits_ret_2 = FloatToHalf_ret_2;
                                    break;
                                }
                                v_573 = v_25 == 2u;
                                if (v_573) {
                                    while (true) {
                                        v_574 = as_type<uint>(OutVal_ret_3);
                                        v_575 = v_574 & 2139095040u;
                                        v_576 = v_575 == 2139095040u;
                                        if (v_576) {
                                            v_577 = v_574 & 8388607u;
                                            v_578 = v_577 != 0u;
                                            sc_25 = v_578;
                                        } else {
                                            sc_25 = v_576;
                                        }
                                        if (sc_25) {
                                            v_579 = v_574 >> 16u;
                                            v_580 = v_579 | 64u;
                                            v_581 = v_580 & 65535u;
                                            FloatToBF16_ret_2 = v_581;
                                            break;
                                        }
                                        v_582 = v_574 + 32767u;
                                        v_583 = v_574 >> 16u;
                                        v_584 = v_583 & 1u;
                                        v_585 = v_582 + v_584;
                                        v_586 = v_585 >> 16u;
                                        FloatToBF16_ret_2 = v_586;
                                        break;
                                    }
                                    FloatToBits_ret_2 = FloatToBF16_ret_2;
                                    break;
                                }
                                v_587 = as_type<uint>(OutVal_ret_3);
                                FloatToBits_ret_2 = v_587;
                                break;
                            }
                            v_588 = v_400 * 16u;
                            v_589 = v_392 >> 1u;
                            v_590 = v_589 * 4u;
                            v_591 = v_590 >> 2u;
                            v_592 = v_588 & 31u;
                            v_593 = 65535u << ((v_592 & 31u));
                            v_594 = ~v_593;
                            v_595 = atomic_fetch_and_explicit((device atomic_uint*)&(AO.data[v_591]), v_594, memory_order_relaxed);
                            v_596 = FloatToBits_ret_2 & 65535u;
                            v_597 = v_596 << ((v_592 & 31u));
                            v_598 = atomic_fetch_or_explicit((device atomic_uint*)&(AO.data[v_591]), v_597, memory_order_relaxed);
                        }
                    } else {
                        v_599 = d_6 == 0u;
                        if (v_599) {
                            t_11 = d_6;
                            v_600 = acc[t_11];
                            while (true) {
                                if (bad) {
                                    OutVal_ret_4 = as_type<float>(2143289344u);
                                    break;
                                }
                                v_601 = l == 0.0f;
                                if (v_601) {
                                    if (v_33) {
                                        cond_6 = 0.0f;
                                    } else {
                                        cond_6 = as_type<float>(2143289344u);
                                    }
                                    OutVal_ret_4 = cond_6;
                                    break;
                                }
                                v_602 = precise::divide(v_600, l);
                                OutVal_ret_4 = v_602;
                                break;
                            }
                            while (true) {
                                v_603 = v_25 == 1u;
                                if (v_603) {
                                    while (true) {
                                        v_604 = as_type<uint>(OutVal_ret_4);
                                        v_605 = v_604 >> 16u;
                                        v_606 = v_605 & 32768u;
                                        v_607 = v_604 & 2147483647u;
                                        v_608 = v_607 > 2139095040u;
                                        if (v_608) {
                                            v_609 = v_606 | 32256u;
                                            FloatToHalf_ret_3 = v_609;
                                            break;
                                        }
                                        v_610 = v_607 >= 1199566848u;
                                        if (v_610) {
                                            v_611 = v_606 | 31744u;
                                            FloatToHalf_ret_3 = v_611;
                                            break;
                                        }
                                        v_612 = v_607 < 855638017u;
                                        if (v_612) {
                                            FloatToHalf_ret_3 = v_606;
                                            break;
                                        }
                                        v_613 = v_607 >> 23u;
                                        v_614 = v_613 < 113u;
                                        if (v_614) {
                                            v_615 = v_607 & 8388607u;
                                            v_616 = v_615 | 8388608u;
                                            v_617 = 126u - v_613;
                                            v_618 = v_617 & 31u;
                                            v_619 = v_616 >> ((v_618 & 31u));
                                            v_620 = 1u << ((v_618 & 31u));
                                            v_621 = v_620 - 1u;
                                            v_622 = v_616 & v_621;
                                            v_623 = v_617 - 1u;
                                            v_624 = v_623 & 31u;
                                            v_625 = 1u << ((v_624 & 31u));
                                            v_626 = v_622 > v_625;
                                            if (v_626) {
                                                sc_26 = v_626;
                                            } else {
                                                v_627 = v_622 == v_625;
                                                if (v_627) {
                                                    v_628 = v_619 & 1u;
                                                    v_629 = v_628 != 0u;
                                                    sc_27 = v_629;
                                                } else {
                                                    sc_27 = v_627;
                                                }
                                                sc_26 = sc_27;
                                            }
                                            if (sc_26) {
                                                v_630 = v_619 + 1u;
                                                q_6 = v_630;
                                            } else {
                                                q_6 = v_619;
                                            }
                                            v_631 = v_606 | q_6;
                                            FloatToHalf_ret_3 = v_631;
                                            break;
                                        }
                                        v_632 = v_607 & 8388607u;
                                        v_633 = v_613 - 112u;
                                        v_634 = v_633 << 10u;
                                        v_635 = v_632 >> 13u;
                                        v_636 = v_634 | v_635;
                                        v_637 = v_632 & 8191u;
                                        v_638 = v_637 > 4096u;
                                        if (v_638) {
                                            sc_28 = v_638;
                                        } else {
                                            v_639 = v_637 == 4096u;
                                            if (v_639) {
                                                v_640 = v_636 & 1u;
                                                v_641 = v_640 != 0u;
                                                sc_29 = v_641;
                                            } else {
                                                sc_29 = v_639;
                                            }
                                            sc_28 = sc_29;
                                        }
                                        if (sc_28) {
                                            v_642 = v_636 + 1u;
                                            q_7 = v_642;
                                        } else {
                                            q_7 = v_636;
                                        }
                                        v_643 = v_606 | q_7;
                                        FloatToHalf_ret_3 = v_643;
                                        break;
                                    }
                                    FloatToBits_ret_3 = FloatToHalf_ret_3;
                                    break;
                                }
                                v_644 = v_25 == 2u;
                                if (v_644) {
                                    while (true) {
                                        v_645 = as_type<uint>(OutVal_ret_4);
                                        v_646 = v_645 & 2139095040u;
                                        v_647 = v_646 == 2139095040u;
                                        if (v_647) {
                                            v_648 = v_645 & 8388607u;
                                            v_649 = v_648 != 0u;
                                            sc_30 = v_649;
                                        } else {
                                            sc_30 = v_647;
                                        }
                                        if (sc_30) {
                                            v_650 = v_645 >> 16u;
                                            v_651 = v_650 | 64u;
                                            v_652 = v_651 & 65535u;
                                            FloatToBF16_ret_3 = v_652;
                                            break;
                                        }
                                        v_653 = v_645 + 32767u;
                                        v_654 = v_645 >> 16u;
                                        v_655 = v_654 & 1u;
                                        v_656 = v_653 + v_655;
                                        v_657 = v_656 >> 16u;
                                        FloatToBF16_ret_3 = v_657;
                                        break;
                                    }
                                    FloatToBits_ret_3 = FloatToBF16_ret_3;
                                    break;
                                }
                                v_658 = as_type<uint>(OutVal_ret_4);
                                FloatToBits_ret_3 = v_658;
                                break;
                            }
                            v_659 = v_400 * 16u;
                            v_660 = v_392 >> 1u;
                            v_661 = v_660 * 4u;
                            v_662 = v_661 >> 2u;
                            v_663 = v_659 & 31u;
                            v_664 = 65535u << ((v_663 & 31u));
                            v_665 = ~v_664;
                            v_666 = atomic_fetch_and_explicit((device atomic_uint*)&(AO.data[v_662]), v_665, memory_order_relaxed);
                            v_667 = FloatToBits_ret_3 & 65535u;
                            v_668 = v_667 << ((v_663 & 31u));
                            v_669 = atomic_fetch_or_explicit((device atomic_uint*)&(AO.data[v_662]), v_668, memory_order_relaxed);
                        }
                    }
                }
            }
            v_670 = d_6 + 1u;
            d_6 = v_670;
        }
        break;
    }
    return;
}

