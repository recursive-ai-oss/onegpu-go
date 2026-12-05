// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct RcParams_mem {
    uint flags;
    uint seq;
    uint batch;
    uint hid;
    uint step0;
    float clip;
    uint actKinds;
    float a0;
    float a1;
    float a2;
    float a3;
    float a4;
    float a5;
    float b0;
    float b1;
    float b2;
    float b3;
    float b4;
    float b5;
    uint ro;
    uint bo;
    uint po;
    uint lo;
    uint xo;
    uint so;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(RcParams_mem) == 104, "RcParams_mem size");
static_assert(__builtin_offsetof(RcParams_mem, flags) == 0, "RcParams_mem.flags offset");
static_assert(__builtin_offsetof(RcParams_mem, seq) == 4, "RcParams_mem.seq offset");
static_assert(__builtin_offsetof(RcParams_mem, batch) == 8, "RcParams_mem.batch offset");
static_assert(__builtin_offsetof(RcParams_mem, hid) == 12, "RcParams_mem.hid offset");
static_assert(__builtin_offsetof(RcParams_mem, step0) == 16, "RcParams_mem.step0 offset");
static_assert(__builtin_offsetof(RcParams_mem, clip) == 20, "RcParams_mem.clip offset");
static_assert(__builtin_offsetof(RcParams_mem, actKinds) == 24, "RcParams_mem.actKinds offset");
static_assert(__builtin_offsetof(RcParams_mem, a0) == 28, "RcParams_mem.a0 offset");
static_assert(__builtin_offsetof(RcParams_mem, a1) == 32, "RcParams_mem.a1 offset");
static_assert(__builtin_offsetof(RcParams_mem, a2) == 36, "RcParams_mem.a2 offset");
static_assert(__builtin_offsetof(RcParams_mem, a3) == 40, "RcParams_mem.a3 offset");
static_assert(__builtin_offsetof(RcParams_mem, a4) == 44, "RcParams_mem.a4 offset");
static_assert(__builtin_offsetof(RcParams_mem, a5) == 48, "RcParams_mem.a5 offset");
static_assert(__builtin_offsetof(RcParams_mem, b0) == 52, "RcParams_mem.b0 offset");
static_assert(__builtin_offsetof(RcParams_mem, b1) == 56, "RcParams_mem.b1 offset");
static_assert(__builtin_offsetof(RcParams_mem, b2) == 60, "RcParams_mem.b2 offset");
static_assert(__builtin_offsetof(RcParams_mem, b3) == 64, "RcParams_mem.b3 offset");
static_assert(__builtin_offsetof(RcParams_mem, b4) == 68, "RcParams_mem.b4 offset");
static_assert(__builtin_offsetof(RcParams_mem, b5) == 72, "RcParams_mem.b5 offset");
static_assert(__builtin_offsetof(RcParams_mem, ro) == 76, "RcParams_mem.ro offset");
static_assert(__builtin_offsetof(RcParams_mem, bo) == 80, "RcParams_mem.bo offset");
static_assert(__builtin_offsetof(RcParams_mem, po) == 84, "RcParams_mem.po offset");
static_assert(__builtin_offsetof(RcParams_mem, lo) == 88, "RcParams_mem.lo offset");
static_assert(__builtin_offsetof(RcParams_mem, xo) == 92, "RcParams_mem.xo offset");
static_assert(__builtin_offsetof(RcParams_mem, so) == 96, "RcParams_mem.so offset");
static_assert(__builtin_offsetof(RcParams_mem, gridX) == 100, "RcParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

void RcStep_1(
    uint3 gid,
    uint3 tid,
    constant RcParams_mem& rp,
    device type_RWByteAddressBuffer_mem& RR,
    device type_RWByteAddressBuffer_mem& RB,
    device type_RWByteAddressBuffer_mem& RP,
    device type_RWByteAddressBuffer_mem& RL,
    device type_RWByteAddressBuffer_mem& RX,
    device type_RWByteAddressBuffer_mem& RS,
    threadgroup array<float, 2048>& sums)
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    array<float, 4> rec;
    array<float, 4> pre;
    uint v;
    uint v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    bool v_7;
    uint cond;
    bool v_8;
    uint cond_1;
    bool v_9;
    uint cond_2;
    bool v_10;
    bool v_11;
    bool sc;
    uint gates;
    bool v_12;
    bool sc_1;
    uint gates_1;
    uint g0;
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
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    bool v_41;
    bool v_42;
    bool sc_2;
    uint v_43;
    uint v_44;
    uint v_45;
    uint cond_3;
    uint cond_4;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    bool v_53;
    uint cond_5;
    uint v_54;
    bool v_55;
    uint cond_6;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    float acc0;
    float acc1;
    float acc2;
    float acc3;
    float acc4;
    float acc5;
    float acc6;
    float acc7;
    uint kb;
    bool v_67;
    float acc0_1;
    float acc1_1;
    float acc2_1;
    float acc3_1;
    float acc4_1;
    float acc5_1;
    float acc6_1;
    float acc7_1;
    uint tn;
    bool v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    bool v_73;
    float acc0_2;
    float acc1_2;
    float acc2_2;
    float acc3_2;
    float acc4_2;
    float acc5_2;
    float acc6_2;
    float acc7_2;
    uint v_74;
    bool v_75;
    uint v_76;
    bool v_77;
    bool sc_3;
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
    float v_88;
    float v_89;
    float v_90;
    float v_91;
    float rv0;
    float rv1;
    float rv2;
    float rv3;
    uint v_92;
    bool v_93;
    bool sc_4;
    bool v_94;
    uint TSize_ret;
    bool v_95;
    bool sc_5;
    bool v_96;
    bool v_97;
    bool v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint LoadBits_ret;
    bool v_102;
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
    uint v_125;
    bool v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    float v_130;
    float HalfToFloat_ret;
    bool v_131;
    bool v_132;
    float v_133;
    float v_134;
    float v_135;
    uint v_136;
    uint v_137;
    float v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    float v_144;
    float BitsToFloat_ret;
    bool v_145;
    uint v_146;
    float v_147;
    float v_148;
    uint v_149;
    bool v_150;
    uint v_151;
    bool sc_6;
    bool v_152;
    uint TSize_ret_1;
    bool v_153;
    bool sc_7;
    bool v_154;
    bool v_155;
    bool v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint LoadBits_ret_1;
    bool v_160;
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
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    bool v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    float v_188;
    float HalfToFloat_ret_1;
    bool v_189;
    bool v_190;
    float v_191;
    float v_192;
    float v_193;
    uint v_194;
    uint v_195;
    float v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    uint v_201;
    float v_202;
    float BitsToFloat_ret_1;
    bool v_203;
    uint v_204;
    float v_205;
    float v_206;
    float cond_7;
    uint v_207;
    bool v_208;
    uint v_209;
    bool sc_8;
    bool v_210;
    uint TSize_ret_2;
    bool v_211;
    bool sc_9;
    bool v_212;
    bool v_213;
    bool v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint LoadBits_ret_2;
    bool v_218;
    uint v_219;
    uint v_220;
    uint v_221;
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
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    bool v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    float v_246;
    float HalfToFloat_ret_2;
    bool v_247;
    bool v_248;
    float v_249;
    float v_250;
    float v_251;
    uint v_252;
    uint v_253;
    float v_254;
    uint v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    uint v_259;
    float v_260;
    float BitsToFloat_ret_2;
    bool v_261;
    uint v_262;
    float v_263;
    float v_264;
    float cond_8;
    uint v_265;
    bool v_266;
    uint v_267;
    bool sc_10;
    bool v_268;
    uint TSize_ret_3;
    bool v_269;
    bool sc_11;
    bool v_270;
    bool v_271;
    bool v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint LoadBits_ret_3;
    bool v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    bool v_300;
    uint v_301;
    uint v_302;
    uint v_303;
    float v_304;
    float HalfToFloat_ret_3;
    bool v_305;
    bool v_306;
    float v_307;
    float v_308;
    float v_309;
    uint v_310;
    uint v_311;
    float v_312;
    uint v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    float v_318;
    float BitsToFloat_ret_3;
    bool v_319;
    uint v_320;
    float v_321;
    float v_322;
    float cond_9;
    uint v_323;
    uint v_324;
    float acc0_3;
    float acc1_3;
    float acc2_3;
    float acc3_3;
    float acc4_3;
    float acc5_3;
    float acc6_3;
    float acc7_3;
    uint bi;
    bool v_325;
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
    uint v_339;
    uint v_340;
    float v_341;
    float v_342;
    float v_343;
    float v_344;
    float x0;
    float x1;
    float x2;
    float x3;
    uint v_345;
    uint v_346;
    float v_347;
    bool v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    float v_352;
    float cond_10;
    bool v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    float v_357;
    float cond_11;
    bool v_358;
    float cond_12;
    bool v_359;
    float cond_13;
    bool v_360;
    float cond_14;
    bool v_361;
    float cond_15;
    bool v_362;
    float cond_16;
    bool v_363;
    float cond_17;
    bool v_364;
    float cond_18;
    float v_365;
    float v_366;
    float v_367;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    float v_372;
    float acc0_4;
    float acc1_4;
    float acc2_4;
    float acc3_4;
    float acc4_4;
    float acc5_4;
    float acc6_4;
    float acc7_4;
    bool v_373;
    float acc1_5;
    float acc2_5;
    float acc3_5;
    float acc4_5;
    float acc5_5;
    float acc6_5;
    float acc7_5;
    bool v_374;
    float acc2_6;
    float acc3_6;
    float acc4_6;
    float acc5_6;
    float acc6_6;
    float acc7_6;
    bool v_375;
    float acc3_7;
    float acc4_7;
    float acc5_7;
    float acc6_7;
    float acc7_7;
    bool v_376;
    float acc4_8;
    float acc5_8;
    float acc6_8;
    float acc7_8;
    bool v_377;
    float acc5_9;
    float acc6_9;
    float acc7_9;
    bool v_378;
    float acc6_10;
    float acc7_10;
    float acc0_5;
    float acc1_6;
    float acc2_7;
    float acc3_8;
    float acc4_9;
    float acc5_10;
    float acc6_11;
    float acc7_11;
    uint v_379;
    uint v_380;
    float acc0_6;
    float acc1_7;
    float acc2_8;
    float acc3_9;
    float acc4_10;
    float acc5_11;
    float acc6_12;
    float acc7_12;
    uint v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    bool v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    bool v_396;
    bool sc_12;
    bool v_397;
    uint v_398;
    uint v_399;
    bool v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    uint v_404;
    uint v_405;
    int v_406;
    int v_407;
    int v_408;
    uint v_409;
    uint len;
    uint v_410;
    uint v_411;
    bool v_412;
    uint cond_19;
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
    uint v_427;
    uint v_428;
    uint v_429;
    uint v_430;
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
    float v_441;
    bool v_442;
    bool v_443;
    bool v_444;
    uint v_445;
    uint v_446;
    uint v_447;
    bool v_448;
    bool sc_13;
    bool v_449;
    bool sc_14;
    uint v_450;
    uint v_451;
    uint cond_20;
    uint v_452;
    bool v_453;
    uint v_454;
    uint v_455;
    uint cond_21;
    uint v_456;
    uint v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    bool v_466;
    uint v_467;
    uint v_468;
    uint v_469;
    uint v_470;
    uint v_471;
    uint gi;
    bool v_472;
    bool v_473;
    uint v_474;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    float v_479;
    uint v_480;
    float v_481;
    uint v_482;
    float v_483;
    uint v_484;
    float v_485;
    uint v_486;
    float v_487;
    uint v_488;
    float v_489;
    uint v_490;
    float v_491;
    uint v_492;
    float v_493;
    float v_494;
    float v_495;
    float v_496;
    float v_497;
    float v_498;
    float v_499;
    float v_500;
    float v_501;
    uint t;
    uint v_502;
    bool sc_15;
    uint cond_22;
    uint v_503;
    uint v_504;
    uint v_505;
    uint v_506;
    uint v_507;
    uint v_508;
    uint v_509;
    uint v_510;
    uint v_511;
    uint v_512;
    uint v_513;
    uint v_514;
    uint v_515;
    uint v_516;
    uint v_517;
    bool v_518;
    float v_519;
    float SlotAlpha_ret;
    bool v_520;
    float v_521;
    bool v_522;
    float v_523;
    bool v_524;
    float v_525;
    bool v_526;
    float v_527;
    float v_528;
    float v_529;
    float SlotBeta_ret;
    bool v_530;
    float v_531;
    bool v_532;
    float v_533;
    bool v_534;
    float v_535;
    bool v_536;
    float v_537;
    float v_538;
    bool v_539;
    float v_540;
    float SlotAlpha_ret_1;
    bool v_541;
    float v_542;
    bool v_543;
    float v_544;
    bool v_545;
    float v_546;
    bool v_547;
    float v_548;
    float v_549;
    float v_550;
    float SlotBeta_ret_1;
    bool v_551;
    float v_552;
    bool v_553;
    float v_554;
    bool v_555;
    float v_556;
    bool v_557;
    float v_558;
    float v_559;
    bool v_560;
    float v_561;
    float SlotAlpha_ret_2;
    bool v_562;
    float v_563;
    bool v_564;
    float v_565;
    bool v_566;
    float v_567;
    bool v_568;
    float v_569;
    float v_570;
    float v_571;
    float SlotBeta_ret_2;
    bool v_572;
    float v_573;
    bool v_574;
    float v_575;
    bool v_576;
    float v_577;
    bool v_578;
    float v_579;
    float v_580;
    uint gi_1;
    bool v_581;
    bool v_582;
    uint v_583;
    uint v_584;
    uint v_585;
    uint v_586;
    uint v_587;
    uint v_588;
    uint v_589;
    float v_590;
    uint v_591;
    uint v_592;
    bool v_593;
    bool sc_16;
    bool v_594;
    uint TSize_ret_4;
    bool v_595;
    bool sc_17;
    bool v_596;
    bool v_597;
    bool v_598;
    uint v_599;
    uint v_600;
    uint v_601;
    uint LoadBits_ret_4;
    bool v_602;
    uint v_603;
    uint v_604;
    uint v_605;
    uint v_606;
    uint v_607;
    uint v_608;
    uint v_609;
    uint v_610;
    uint v_611;
    uint v_612;
    uint v_613;
    uint v_614;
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
    uint v_627;
    uint v_628;
    uint v_629;
    float v_630;
    float HalfToFloat_ret_4;
    bool v_631;
    bool v_632;
    float v_633;
    float v_634;
    float v_635;
    uint v_636;
    uint v_637;
    float v_638;
    uint v_639;
    uint v_640;
    uint v_641;
    uint v_642;
    uint v_643;
    float v_644;
    float BitsToFloat_ret_4;
    bool v_645;
    uint v_646;
    float v_647;
    float v_648;
    uint v_649;
    uint v_650;
    uint v_651;
    uint v_652;
    bool sc_18;
    bool v_653;
    uint TSize_ret_5;
    bool v_654;
    bool sc_19;
    bool v_655;
    bool v_656;
    bool v_657;
    uint v_658;
    uint v_659;
    uint v_660;
    uint LoadBits_ret_5;
    bool v_661;
    uint v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    uint v_667;
    uint v_668;
    uint v_669;
    uint v_670;
    uint v_671;
    uint v_672;
    uint v_673;
    uint v_674;
    uint v_675;
    uint v_676;
    uint v_677;
    uint v_678;
    uint v_679;
    uint v_680;
    uint v_681;
    uint v_682;
    uint v_683;
    uint v_684;
    bool v_685;
    uint v_686;
    uint v_687;
    uint v_688;
    float v_689;
    float HalfToFloat_ret_5;
    bool v_690;
    bool v_691;
    float v_692;
    float v_693;
    float v_694;
    uint v_695;
    uint v_696;
    float v_697;
    uint v_698;
    uint v_699;
    uint v_700;
    uint v_701;
    uint v_702;
    float v_703;
    float BitsToFloat_ret_5;
    bool v_704;
    uint v_705;
    float v_706;
    float v_707;
    float wb;
    float rb;
    uint t_1;
    float v_708;
    float v_709;
    float v_710;
    float v_711;
    float v_712;
    uint t_2;
    uint v_713;
    bool v_714;
    float v_715;
    float v_716;
    bool v_717;
    uint v_718;
    uint v_719;
    bool v_720;
    uint v_721;
    bool v_722;
    bool sc_20;
    bool v_723;
    bool sc_21;
    float v_724;
    float v_725;
    float v_726;
    float RcClip_ret;
    bool v_727;
    float v_728;
    float v_729;
    float v_730;
    float v_731;
    float RcAct_ret;
    bool v_732;
    float v_733;
    float v_734;
    float v_735;
    float v_736;
    float v_737;
    float v_738;
    float v_739;
    bool v_740;
    float v_741;
    float cond_23;
    uint v_742;
    uint v_743;
    bool v_744;
    uint v_745;
    bool v_746;
    bool sc_22;
    float cond_24;
    bool v_747;
    uint v_748;
    uint v_749;
    bool v_750;
    uint v_751;
    bool v_752;
    bool sc_23;
    float cond_25;
    float v_753;
    bool v_754;
    float v_755;
    float v_756;
    bool v_757;
    float v_758;
    bool v_759;
    float cond_26;
    bool v_760;
    bool v_761;
    float cond_27;
    bool v_762;
    float v_763;
    float v_764;
    float v_765;
    float v_766;
    float v_767;
    float v_768;
    float v_769;
    float v_770;
    bool v_771;
    float v_772;
    float cond_28;
    uint v_773;
    uint v_774;
    bool v_775;
    uint v_776;
    bool v_777;
    bool sc_24;
    float cond_29;
    float v_778;
    bool v_779;
    float v_780;
    float v_781;
    float v_782;
    float v_783;
    bool v_784;
    bool v_785;
    float cond_30;
    float v_786;
    float v_787;
    float v_788;
    bool v_789;
    float v_790;
    float v_791;
    float v_792;
    float v_793;
    float v_794;
    float v_795;
    float v_796;
    float v_797;
    float v_798;
    float v_799;
    uint v_800;
    uint v_801;
    uint v_802;
    uint v_803;
    uint v_804;
    uint v_805;
    float v_806;
    uint v_807;
    bool v_808;
    uint v_809;
    uint v_810;
    uint v_811;
    uint v_812;
    uint v_813;
    bool v_814;
    bool sc_25;
    bool v_815;
    uint TSize_ret_6;
    bool v_816;
    bool sc_26;
    bool v_817;
    bool v_818;
    bool v_819;
    uint v_820;
    uint v_821;
    uint v_822;
    uint LoadBits_ret_6;
    bool v_823;
    uint v_824;
    uint v_825;
    uint v_826;
    uint v_827;
    uint v_828;
    uint v_829;
    uint v_830;
    uint v_831;
    uint v_832;
    uint v_833;
    uint v_834;
    uint v_835;
    uint v_836;
    uint v_837;
    uint v_838;
    uint v_839;
    uint v_840;
    uint v_841;
    uint v_842;
    uint v_843;
    uint v_844;
    uint v_845;
    uint v_846;
    bool v_847;
    uint v_848;
    uint v_849;
    uint v_850;
    float v_851;
    float HalfToFloat_ret_6;
    bool v_852;
    bool v_853;
    float v_854;
    float v_855;
    float v_856;
    uint v_857;
    uint v_858;
    float v_859;
    uint v_860;
    uint v_861;
    uint v_862;
    uint v_863;
    uint v_864;
    float v_865;
    float BitsToFloat_ret_6;
    bool v_866;
    uint v_867;
    float v_868;
    float v_869;
    uint v_870;
    uint v_871;
    bool sc_27;
    bool v_872;
    uint TSize_ret_7;
    bool v_873;
    bool sc_28;
    bool v_874;
    bool v_875;
    bool v_876;
    uint v_877;
    uint v_878;
    uint v_879;
    uint LoadBits_ret_7;
    bool v_880;
    uint v_881;
    uint v_882;
    uint v_883;
    uint v_884;
    uint v_885;
    uint v_886;
    uint v_887;
    uint v_888;
    uint v_889;
    uint v_890;
    uint v_891;
    uint v_892;
    uint v_893;
    uint v_894;
    uint v_895;
    uint v_896;
    uint v_897;
    uint v_898;
    uint v_899;
    uint v_900;
    uint v_901;
    uint v_902;
    uint v_903;
    bool v_904;
    uint v_905;
    uint v_906;
    uint v_907;
    float v_908;
    float HalfToFloat_ret_7;
    bool v_909;
    bool v_910;
    float v_911;
    float v_912;
    float v_913;
    uint v_914;
    uint v_915;
    float v_916;
    uint v_917;
    uint v_918;
    uint v_919;
    uint v_920;
    uint v_921;
    float v_922;
    float BitsToFloat_ret_7;
    bool v_923;
    uint v_924;
    float v_925;
    float v_926;
    uint v_927;
    uint v_928;
    uint v_929;
    bool sc_29;
    bool v_930;
    uint TSize_ret_8;
    bool v_931;
    bool sc_30;
    bool v_932;
    bool v_933;
    bool v_934;
    uint v_935;
    uint v_936;
    uint v_937;
    uint LoadBits_ret_8;
    bool v_938;
    uint v_939;
    uint v_940;
    uint v_941;
    uint v_942;
    uint v_943;
    uint v_944;
    uint v_945;
    uint v_946;
    uint v_947;
    uint v_948;
    uint v_949;
    uint v_950;
    uint v_951;
    uint v_952;
    uint v_953;
    uint v_954;
    uint v_955;
    uint v_956;
    uint v_957;
    uint v_958;
    uint v_959;
    uint v_960;
    uint v_961;
    bool v_962;
    uint v_963;
    uint v_964;
    uint v_965;
    float v_966;
    float HalfToFloat_ret_8;
    bool v_967;
    bool v_968;
    float v_969;
    float v_970;
    float v_971;
    uint v_972;
    uint v_973;
    float v_974;
    uint v_975;
    uint v_976;
    uint v_977;
    uint v_978;
    uint v_979;
    float v_980;
    float BitsToFloat_ret_8;
    bool v_981;
    uint v_982;
    float v_983;
    float v_984;
    float pi;
    float po;
    float pf;
    float v_985;
    float v_986;
    float v_987;
    float v_988;
    bool v_989;
    uint v_990;
    uint v_991;
    bool v_992;
    uint v_993;
    bool v_994;
    bool sc_31;
    bool v_995;
    bool sc_32;
    float v_996;
    float v_997;
    float v_998;
    float RcClip_ret_1;
    bool v_999;
    float v_1000;
    float v_1001;
    float v_1002;
    float v_1003;
    float RcAct_ret_1;
    bool v_1004;
    float v_1005;
    float v_1006;
    float v_1007;
    float v_1008;
    float v_1009;
    float v_1010;
    float v_1011;
    bool v_1012;
    float v_1013;
    float cond_31;
    uint v_1014;
    uint v_1015;
    bool v_1016;
    uint v_1017;
    bool v_1018;
    bool sc_33;
    float cond_32;
    bool v_1019;
    uint v_1020;
    uint v_1021;
    bool v_1022;
    uint v_1023;
    bool v_1024;
    bool sc_34;
    float cond_33;
    float v_1025;
    bool v_1026;
    float v_1027;
    float v_1028;
    bool v_1029;
    float v_1030;
    bool v_1031;
    float cond_34;
    bool v_1032;
    bool v_1033;
    float cond_35;
    bool v_1034;
    float v_1035;
    float v_1036;
    float v_1037;
    float v_1038;
    float v_1039;
    float v_1040;
    float v_1041;
    float v_1042;
    bool v_1043;
    float v_1044;
    float cond_36;
    uint v_1045;
    uint v_1046;
    bool v_1047;
    uint v_1048;
    bool v_1049;
    bool sc_35;
    float cond_37;
    float v_1050;
    bool v_1051;
    float v_1052;
    float v_1053;
    float v_1054;
    float v_1055;
    bool v_1056;
    bool v_1057;
    float cond_38;
    float v_1058;
    float v_1059;
    float v_1060;
    bool v_1061;
    float v_1062;
    float v_1063;
    float v_1064;
    float v_1065;
    float v_1066;
    float v_1067;
    float v_1068;
    float v_1069;
    float v_1070;
    float v_1071;
    float v_1072;
    uint v_1073;
    bool v_1074;
    float v_1075;
    float v_1076;
    float v_1077;
    uint v_1078;
    uint v_1079;
    bool v_1080;
    uint v_1081;
    bool v_1082;
    bool sc_36;
    bool v_1083;
    bool sc_37;
    float v_1084;
    float v_1085;
    float v_1086;
    float RcClip_ret_2;
    float v_1087;
    float v_1088;
    float v_1089;
    float v_1090;
    float RcAct_ret_2;
    bool v_1091;
    float v_1092;
    float v_1093;
    float v_1094;
    float v_1095;
    float v_1096;
    float v_1097;
    float v_1098;
    bool v_1099;
    float v_1100;
    float cond_39;
    uint v_1101;
    uint v_1102;
    bool v_1103;
    uint v_1104;
    bool v_1105;
    bool sc_38;
    float cond_40;
    bool v_1106;
    uint v_1107;
    uint v_1108;
    bool v_1109;
    uint v_1110;
    bool v_1111;
    bool sc_39;
    float cond_41;
    float v_1112;
    bool v_1113;
    float v_1114;
    float v_1115;
    bool v_1116;
    float v_1117;
    bool v_1118;
    float cond_42;
    bool v_1119;
    bool v_1120;
    float cond_43;
    bool v_1121;
    float v_1122;
    float v_1123;
    float v_1124;
    float v_1125;
    float v_1126;
    float v_1127;
    float v_1128;
    float v_1129;
    bool v_1130;
    float v_1131;
    float cond_44;
    uint v_1132;
    uint v_1133;
    bool v_1134;
    uint v_1135;
    bool v_1136;
    bool sc_40;
    float cond_45;
    float v_1137;
    bool v_1138;
    float v_1139;
    float v_1140;
    float v_1141;
    float v_1142;
    bool v_1143;
    bool v_1144;
    float cond_46;
    float v_1145;
    float v_1146;
    float v_1147;
    bool v_1148;
    float v_1149;
    float v_1150;
    float v_1151;
    float v_1152;
    float v_1153;
    float v_1154;
    float v_1155;
    float v_1156;
    float v_1157;
    float v_1158;
    float fg;
    float v_1159;
    uint v_1160;
    uint v_1161;
    bool v_1162;
    uint v_1163;
    bool v_1164;
    bool sc_41;
    bool v_1165;
    bool sc_42;
    float v_1166;
    float v_1167;
    float v_1168;
    float RcClip_ret_3;
    bool v_1169;
    float v_1170;
    float v_1171;
    float v_1172;
    float v_1173;
    float RcAct_ret_3;
    bool v_1174;
    float v_1175;
    float v_1176;
    float v_1177;
    float v_1178;
    float v_1179;
    float v_1180;
    float v_1181;
    bool v_1182;
    float v_1183;
    float cond_47;
    uint v_1184;
    uint v_1185;
    bool v_1186;
    uint v_1187;
    bool v_1188;
    bool sc_43;
    float cond_48;
    bool v_1189;
    uint v_1190;
    uint v_1191;
    bool v_1192;
    uint v_1193;
    bool v_1194;
    bool sc_44;
    float cond_49;
    float v_1195;
    bool v_1196;
    float v_1197;
    float v_1198;
    bool v_1199;
    float v_1200;
    bool v_1201;
    float cond_50;
    bool v_1202;
    bool v_1203;
    float cond_51;
    bool v_1204;
    float v_1205;
    float v_1206;
    float v_1207;
    float v_1208;
    float v_1209;
    float v_1210;
    float v_1211;
    float v_1212;
    bool v_1213;
    float v_1214;
    float cond_52;
    uint v_1215;
    uint v_1216;
    bool v_1217;
    uint v_1218;
    bool v_1219;
    bool sc_45;
    float cond_53;
    float v_1220;
    bool v_1221;
    float v_1222;
    float v_1223;
    float v_1224;
    float v_1225;
    bool v_1226;
    bool v_1227;
    float cond_54;
    float v_1228;
    float v_1229;
    float v_1230;
    bool v_1231;
    float v_1232;
    float v_1233;
    float v_1234;
    float v_1235;
    float v_1236;
    float v_1237;
    float v_1238;
    float v_1239;
    float v_1240;
    float v_1241;
    float v_1242;
    float v_1243;
    float v_1244;
    float v_1245;
    float v_1246;
    float v_1247;
    uint v_1248;
    uint v_1249;
    bool v_1250;
    uint v_1251;
    bool v_1252;
    bool sc_46;
    bool v_1253;
    bool sc_47;
    float v_1254;
    float v_1255;
    float v_1256;
    float RcClip_ret_4;
    float v_1257;
    float v_1258;
    float v_1259;
    float v_1260;
    float RcAct_ret_4;
    bool v_1261;
    float v_1262;
    float v_1263;
    float v_1264;
    float v_1265;
    float v_1266;
    float v_1267;
    float v_1268;
    bool v_1269;
    float v_1270;
    float cond_55;
    uint v_1271;
    uint v_1272;
    bool v_1273;
    uint v_1274;
    bool v_1275;
    bool sc_48;
    float cond_56;
    bool v_1276;
    uint v_1277;
    uint v_1278;
    bool v_1279;
    uint v_1280;
    bool v_1281;
    bool sc_49;
    float cond_57;
    float v_1282;
    bool v_1283;
    float v_1284;
    float v_1285;
    bool v_1286;
    float v_1287;
    bool v_1288;
    float cond_58;
    bool v_1289;
    bool v_1290;
    float cond_59;
    bool v_1291;
    float v_1292;
    float v_1293;
    float v_1294;
    float v_1295;
    float v_1296;
    float v_1297;
    float v_1298;
    float v_1299;
    bool v_1300;
    float v_1301;
    float cond_60;
    uint v_1302;
    uint v_1303;
    bool v_1304;
    uint v_1305;
    bool v_1306;
    bool sc_50;
    float cond_61;
    float v_1307;
    bool v_1308;
    float v_1309;
    float v_1310;
    float v_1311;
    float v_1312;
    bool v_1313;
    bool v_1314;
    float cond_62;
    float v_1315;
    float v_1316;
    float v_1317;
    bool v_1318;
    float v_1319;
    float v_1320;
    float v_1321;
    float v_1322;
    float v_1323;
    float v_1324;
    float v_1325;
    float v_1326;
    float v_1327;
    float v_1328;
    bool v_1329;
    float v_1330;
    float v_1331;
    float v_1332;
    float v_1333;
    float RcAct_ret_5;
    bool v_1334;
    float v_1335;
    float v_1336;
    float v_1337;
    float v_1338;
    float v_1339;
    float v_1340;
    float v_1341;
    bool v_1342;
    float v_1343;
    float cond_63;
    uint v_1344;
    uint v_1345;
    bool v_1346;
    uint v_1347;
    bool v_1348;
    bool sc_51;
    float cond_64;
    bool v_1349;
    uint v_1350;
    uint v_1351;
    bool v_1352;
    uint v_1353;
    bool v_1354;
    bool sc_52;
    float cond_65;
    float v_1355;
    bool v_1356;
    float v_1357;
    float v_1358;
    bool v_1359;
    float v_1360;
    bool v_1361;
    float cond_66;
    bool v_1362;
    bool v_1363;
    float cond_67;
    bool v_1364;
    float v_1365;
    float v_1366;
    float v_1367;
    float v_1368;
    float v_1369;
    float v_1370;
    float v_1371;
    float v_1372;
    bool v_1373;
    float v_1374;
    float cond_68;
    uint v_1375;
    uint v_1376;
    bool v_1377;
    uint v_1378;
    bool v_1379;
    bool sc_53;
    float cond_69;
    float v_1380;
    bool v_1381;
    float v_1382;
    float v_1383;
    float v_1384;
    float v_1385;
    bool v_1386;
    bool v_1387;
    float cond_70;
    float v_1388;
    float v_1389;
    float v_1390;
    bool v_1391;
    float v_1392;
    float v_1393;
    float v_1394;
    float v_1395;
    float v_1396;
    float v_1397;
    float v_1398;
    float v_1399;
    float v_1400;
    float v_1401;
    float v_1402;
    uint v_1403;
    uint v_1404;
    uint v_1405;
    uint v_1406;
    bool v_1407;
    float v_1408;
    float v_1409;
    bool v_1410;
    uint v_1411;
    uint v_1412;
    bool v_1413;
    uint v_1414;
    bool v_1415;
    bool sc_54;
    bool v_1416;
    bool sc_55;
    float v_1417;
    float v_1418;
    float v_1419;
    float RcClip_ret_5;
    bool v_1420;
    float v_1421;
    float v_1422;
    float v_1423;
    float v_1424;
    float RcAct_ret_6;
    bool v_1425;
    float v_1426;
    float v_1427;
    float v_1428;
    float v_1429;
    float v_1430;
    float v_1431;
    float v_1432;
    bool v_1433;
    float v_1434;
    float cond_71;
    uint v_1435;
    uint v_1436;
    bool v_1437;
    uint v_1438;
    bool v_1439;
    bool sc_56;
    float cond_72;
    bool v_1440;
    uint v_1441;
    uint v_1442;
    bool v_1443;
    uint v_1444;
    bool v_1445;
    bool sc_57;
    float cond_73;
    float v_1446;
    bool v_1447;
    float v_1448;
    float v_1449;
    bool v_1450;
    float v_1451;
    bool v_1452;
    float cond_74;
    bool v_1453;
    bool v_1454;
    float cond_75;
    bool v_1455;
    float v_1456;
    float v_1457;
    float v_1458;
    float v_1459;
    float v_1460;
    float v_1461;
    float v_1462;
    float v_1463;
    bool v_1464;
    float v_1465;
    float cond_76;
    uint v_1466;
    uint v_1467;
    bool v_1468;
    uint v_1469;
    bool v_1470;
    bool sc_58;
    float cond_77;
    float v_1471;
    bool v_1472;
    float v_1473;
    float v_1474;
    float v_1475;
    float v_1476;
    bool v_1477;
    bool v_1478;
    float cond_78;
    float v_1479;
    float v_1480;
    float v_1481;
    bool v_1482;
    float v_1483;
    float v_1484;
    float v_1485;
    float v_1486;
    float v_1487;
    float v_1488;
    float v_1489;
    float v_1490;
    float v_1491;
    float v_1492;
    float v_1493;
    uint v_1494;
    uint v_1495;
    bool v_1496;
    uint v_1497;
    bool v_1498;
    bool sc_59;
    bool v_1499;
    bool sc_60;
    float v_1500;
    float v_1501;
    float v_1502;
    float RcClip_ret_6;
    float v_1503;
    float v_1504;
    float v_1505;
    float v_1506;
    float RcAct_ret_7;
    bool v_1507;
    float v_1508;
    float v_1509;
    float v_1510;
    float v_1511;
    float v_1512;
    float v_1513;
    float v_1514;
    bool v_1515;
    float v_1516;
    float cond_79;
    uint v_1517;
    uint v_1518;
    bool v_1519;
    uint v_1520;
    bool v_1521;
    bool sc_61;
    float cond_80;
    bool v_1522;
    uint v_1523;
    uint v_1524;
    bool v_1525;
    uint v_1526;
    bool v_1527;
    bool sc_62;
    float cond_81;
    float v_1528;
    bool v_1529;
    float v_1530;
    float v_1531;
    bool v_1532;
    float v_1533;
    bool v_1534;
    float cond_82;
    bool v_1535;
    bool v_1536;
    float cond_83;
    bool v_1537;
    float v_1538;
    float v_1539;
    float v_1540;
    float v_1541;
    float v_1542;
    float v_1543;
    float v_1544;
    float v_1545;
    bool v_1546;
    float v_1547;
    float cond_84;
    uint v_1548;
    uint v_1549;
    bool v_1550;
    uint v_1551;
    bool v_1552;
    bool sc_63;
    float cond_85;
    float v_1553;
    bool v_1554;
    float v_1555;
    float v_1556;
    float v_1557;
    float v_1558;
    bool v_1559;
    bool v_1560;
    float cond_86;
    float v_1561;
    float v_1562;
    float v_1563;
    bool v_1564;
    float v_1565;
    float v_1566;
    float v_1567;
    float v_1568;
    float v_1569;
    float v_1570;
    float v_1571;
    float v_1572;
    float v_1573;
    float v_1574;
    float v_1575;
    uint v_1576;
    uint v_1577;
    uint v_1578;
    uint v_1579;
    uint v_1580;
    uint v_1581;
    uint v_1582;
    uint v_1583;
    uint v_1584;
    float v_1585;
    float v_1586;
    float z;
    float cand;
    float v_1587;
    float v_1588;
    bool v_1589;
    uint v_1590;
    uint v_1591;
    bool v_1592;
    uint v_1593;
    bool v_1594;
    bool sc_64;
    bool v_1595;
    bool sc_65;
    float v_1596;
    float v_1597;
    float v_1598;
    float RcClip_ret_7;
    bool v_1599;
    float v_1600;
    float v_1601;
    float v_1602;
    float v_1603;
    float RcAct_ret_8;
    bool v_1604;
    float v_1605;
    float v_1606;
    float v_1607;
    float v_1608;
    float v_1609;
    float v_1610;
    float v_1611;
    bool v_1612;
    float v_1613;
    float cond_87;
    uint v_1614;
    uint v_1615;
    bool v_1616;
    uint v_1617;
    bool v_1618;
    bool sc_66;
    float cond_88;
    bool v_1619;
    uint v_1620;
    uint v_1621;
    bool v_1622;
    uint v_1623;
    bool v_1624;
    bool sc_67;
    float cond_89;
    float v_1625;
    bool v_1626;
    float v_1627;
    float v_1628;
    bool v_1629;
    float v_1630;
    bool v_1631;
    float cond_90;
    bool v_1632;
    bool v_1633;
    float cond_91;
    bool v_1634;
    float v_1635;
    float v_1636;
    float v_1637;
    float v_1638;
    float v_1639;
    float v_1640;
    float v_1641;
    float v_1642;
    bool v_1643;
    float v_1644;
    float cond_92;
    uint v_1645;
    uint v_1646;
    bool v_1647;
    uint v_1648;
    bool v_1649;
    bool sc_68;
    float cond_93;
    float v_1650;
    bool v_1651;
    float v_1652;
    float v_1653;
    float v_1654;
    float v_1655;
    bool v_1656;
    bool v_1657;
    float cond_94;
    float v_1658;
    float v_1659;
    float v_1660;
    bool v_1661;
    float v_1662;
    float v_1663;
    float v_1664;
    float v_1665;
    float v_1666;
    float v_1667;
    float v_1668;
    float v_1669;
    float v_1670;
    float v_1671;
    float v_1672;
    uint v_1673;
    uint v_1674;
    bool v_1675;
    uint v_1676;
    bool v_1677;
    bool sc_69;
    bool v_1678;
    bool sc_70;
    float v_1679;
    float v_1680;
    float v_1681;
    float RcClip_ret_8;
    float v_1682;
    float v_1683;
    float v_1684;
    float v_1685;
    float RcAct_ret_9;
    bool v_1686;
    float v_1687;
    float v_1688;
    float v_1689;
    float v_1690;
    float v_1691;
    float v_1692;
    float v_1693;
    bool v_1694;
    float v_1695;
    float cond_95;
    uint v_1696;
    uint v_1697;
    bool v_1698;
    uint v_1699;
    bool v_1700;
    bool sc_71;
    float cond_96;
    bool v_1701;
    uint v_1702;
    uint v_1703;
    bool v_1704;
    uint v_1705;
    bool v_1706;
    bool sc_72;
    float cond_97;
    float v_1707;
    bool v_1708;
    float v_1709;
    float v_1710;
    bool v_1711;
    float v_1712;
    bool v_1713;
    float cond_98;
    bool v_1714;
    bool v_1715;
    float cond_99;
    bool v_1716;
    float v_1717;
    float v_1718;
    float v_1719;
    float v_1720;
    float v_1721;
    float v_1722;
    float v_1723;
    float v_1724;
    bool v_1725;
    float v_1726;
    float cond_100;
    uint v_1727;
    uint v_1728;
    bool v_1729;
    uint v_1730;
    bool v_1731;
    bool sc_73;
    float cond_101;
    float v_1732;
    bool v_1733;
    float v_1734;
    float v_1735;
    float v_1736;
    float v_1737;
    bool v_1738;
    bool v_1739;
    float cond_102;
    float v_1740;
    float v_1741;
    float v_1742;
    bool v_1743;
    float v_1744;
    float v_1745;
    float v_1746;
    float v_1747;
    float v_1748;
    float v_1749;
    float v_1750;
    float v_1751;
    float v_1752;
    float v_1753;
    uint v_1754;
    uint v_1755;
    uint v_1756;
    uint v_1757;
    uint v_1758;
    uint v_1759;
    float v_1760;
    uint v_1761;
    uint v_1762;
    bool v_1763;
    bool sc_74;
    bool v_1764;
    uint TSize_ret_9;
    bool v_1765;
    bool sc_75;
    bool v_1766;
    bool v_1767;
    bool v_1768;
    uint v_1769;
    uint v_1770;
    uint v_1771;
    uint LoadBits_ret_9;
    bool v_1772;
    uint v_1773;
    uint v_1774;
    uint v_1775;
    uint v_1776;
    uint v_1777;
    uint v_1778;
    uint v_1779;
    uint v_1780;
    uint v_1781;
    uint v_1782;
    uint v_1783;
    uint v_1784;
    uint v_1785;
    uint v_1786;
    uint v_1787;
    uint v_1788;
    uint v_1789;
    uint v_1790;
    uint v_1791;
    uint v_1792;
    uint v_1793;
    uint v_1794;
    uint v_1795;
    bool v_1796;
    uint v_1797;
    uint v_1798;
    uint v_1799;
    float v_1800;
    float HalfToFloat_ret_9;
    bool v_1801;
    bool v_1802;
    float v_1803;
    float v_1804;
    float v_1805;
    uint v_1806;
    uint v_1807;
    float v_1808;
    uint v_1809;
    uint v_1810;
    uint v_1811;
    uint v_1812;
    uint v_1813;
    float v_1814;
    float BitsToFloat_ret_9;
    bool v_1815;
    uint v_1816;
    float v_1817;
    float v_1818;
    uint v_1819;
    uint v_1820;
    uint v_1821;
    uint v_1822;
    bool sc_76;
    bool v_1823;
    uint TSize_ret_10;
    bool v_1824;
    bool sc_77;
    bool v_1825;
    bool v_1826;
    bool v_1827;
    uint v_1828;
    uint v_1829;
    uint v_1830;
    uint LoadBits_ret_10;
    bool v_1831;
    uint v_1832;
    uint v_1833;
    uint v_1834;
    uint v_1835;
    uint v_1836;
    uint v_1837;
    uint v_1838;
    uint v_1839;
    uint v_1840;
    uint v_1841;
    uint v_1842;
    uint v_1843;
    uint v_1844;
    uint v_1845;
    uint v_1846;
    uint v_1847;
    uint v_1848;
    uint v_1849;
    uint v_1850;
    uint v_1851;
    uint v_1852;
    uint v_1853;
    uint v_1854;
    bool v_1855;
    uint v_1856;
    uint v_1857;
    uint v_1858;
    float v_1859;
    float HalfToFloat_ret_10;
    bool v_1860;
    bool v_1861;
    float v_1862;
    float v_1863;
    float v_1864;
    uint v_1865;
    uint v_1866;
    float v_1867;
    uint v_1868;
    uint v_1869;
    uint v_1870;
    uint v_1871;
    uint v_1872;
    float v_1873;
    float BitsToFloat_ret_10;
    bool v_1874;
    uint v_1875;
    float v_1876;
    float v_1877;
    float wbh;
    float rbh;
    float v_1878;
    float v_1879;
    float v_1880;
    float v_1881;
    float v_1882;
    float v_1883;
    bool v_1884;
    uint v_1885;
    uint v_1886;
    bool v_1887;
    uint v_1888;
    bool v_1889;
    bool sc_78;
    bool v_1890;
    bool sc_79;
    float v_1891;
    float v_1892;
    float v_1893;
    float RcClip_ret_9;
    bool v_1894;
    float v_1895;
    float v_1896;
    float v_1897;
    float v_1898;
    float RcAct_ret_10;
    bool v_1899;
    float v_1900;
    float v_1901;
    float v_1902;
    float v_1903;
    float v_1904;
    float v_1905;
    float v_1906;
    bool v_1907;
    float v_1908;
    float cond_103;
    uint v_1909;
    uint v_1910;
    bool v_1911;
    uint v_1912;
    bool v_1913;
    bool sc_80;
    float cond_104;
    bool v_1914;
    uint v_1915;
    uint v_1916;
    bool v_1917;
    uint v_1918;
    bool v_1919;
    bool sc_81;
    float cond_105;
    float v_1920;
    bool v_1921;
    float v_1922;
    float v_1923;
    bool v_1924;
    float v_1925;
    bool v_1926;
    float cond_106;
    bool v_1927;
    bool v_1928;
    float cond_107;
    bool v_1929;
    float v_1930;
    float v_1931;
    float v_1932;
    float v_1933;
    float v_1934;
    float v_1935;
    float v_1936;
    float v_1937;
    bool v_1938;
    float v_1939;
    float cond_108;
    uint v_1940;
    uint v_1941;
    bool v_1942;
    uint v_1943;
    bool v_1944;
    bool sc_82;
    float cond_109;
    float v_1945;
    bool v_1946;
    float v_1947;
    float v_1948;
    float v_1949;
    float v_1950;
    bool v_1951;
    bool v_1952;
    float cond_110;
    float v_1953;
    float v_1954;
    float v_1955;
    bool v_1956;
    float v_1957;
    float v_1958;
    float v_1959;
    float v_1960;
    float v_1961;
    float v_1962;
    float v_1963;
    float v_1964;
    float v_1965;
    float v_1966;
    float v_1967;
    float v_1968;
    float v_1969;
    float v_1970;
    uint v_1971;
    uint v_1972;
    uint v_1973;
    v = rp.flags;
    v_1 = v & 3u;
    v_2 = v >> 12u;
    v_3 = v_2 & 3u;
    v_4 = v >> 8u;
    v_5 = v_4 & 3u;
    v_6 = v & 1024u;
    v_7 = v_6 != 0u;
    if (v_7) {
        cond = 2u;
    } else {
        cond = 1u;
    }
    v_8 = v_1 == 2u;
    if (v_8) {
        cond_1 = 4u;
    } else {
        v_9 = v_1 == 1u;
        if (v_9) {
            cond_2 = 3u;
        } else {
            cond_2 = 1u;
        }
        cond_1 = cond_2;
    }
    v_10 = v_1 == 1u;
    if (v_10) {
        v_11 = v_3 == 1u;
        sc = v_11;
    } else {
        sc = v_10;
    }
    if (sc) {
        gates = 2u;
    } else {
        gates = cond_1;
    }
    if (v_10) {
        v_12 = v_3 == 2u;
        sc_1 = v_12;
    } else {
        sc_1 = v_10;
    }
    if (sc_1) {
        gates_1 = 1u;
        g0 = 2u;
    } else {
        gates_1 = gates;
        g0 = 0u;
    }
    v_13 = 32u / gates_1;
    v_14 = rp.hid;
    v_15 = v_14 + v_13;
    v_16 = v_15 - 1u;
    v_17 = v_16 / v_13;
    v_18 = rp.batch;
    v_19 = v_18 + 7u;
    v_20 = v_19 / 8u;
    v_21 = gid.y;
    v_22 = rp.gridX;
    v_23 = v_21 * v_22;
    v_24 = gid.x;
    v_25 = v_23 + v_24;
    v_26 = v_25 % v_17;
    v_27 = v_25 / v_17;
    v_28 = v_27 % v_20;
    v_29 = v_27 / v_20;
    v_30 = v_29 >= cond;
    if (v_30) {
        return;
    }
    v_31 = tid.x;
    v_32 = cond * v_18;
    v_33 = v_32 * v_14;
    v_34 = v_31 >> 3u;
    v_35 = v_31 & 7u;
    v_36 = v_34 / gates_1;
    v_37 = v_34 % gates_1;
    v_38 = v_26 * v_13;
    v_39 = v_38 + v_36;
    v_40 = gates_1 * v_13;
    v_41 = v_34 < v_40;
    if (v_41) {
        v_42 = v_39 < v_14;
        sc_2 = v_42;
    } else {
        sc_2 = v_41;
    }
    v_43 = g0 + v_37;
    v_44 = v_43 * v_14;
    v_45 = v_44 + v_39;
    if (v_8) {
        cond_3 = 4u;
    } else {
        if (v_10) {
            cond_4 = 3u;
        } else {
            cond_4 = 1u;
        }
        cond_3 = cond_4;
    }
    v_46 = rp.ro;
    v_47 = v_29 * cond_3;
    v_48 = v_47 * v_14;
    v_49 = v_48 * v_14;
    v_50 = v_46 + v_49;
    v_51 = v_45 * v_14;
    v_52 = v_50 + v_51;
    v_53 = v_3 == 2u;
    if (v_53) {
        cond_5 = 3u;
    } else {
        v_54 = rp.step0;
        v_55 = v_54 == 0u;
        if (v_55) {
            cond_6 = 0u;
        } else {
            v_56 = 5u + v_54;
            v_57 = v_56 - 1u;
            cond_6 = v_57;
        }
        cond_5 = cond_6;
    }
    if (sc_2) {
        v_58 = rp.so;
        v_59 = cond_5 * v_33;
        v_60 = v_58 + v_59;
        v_61 = v_29 * v_18;
        v_62 = v_61 * v_14;
        v_63 = v_60 + v_62;
        v_64 = v_28 * 8u;
        v_65 = v_18 - v_64;
        v_66 = min(8u, v_65);
        acc0 = 0.0f;
        acc1 = 0.0f;
        acc2 = 0.0f;
        acc3 = 0.0f;
        acc4 = 0.0f;
        acc5 = 0.0f;
        acc6 = 0.0f;
        acc7 = 0.0f;
        kb = 0u;
        while (true) {
            v_67 = kb < v_14;
            if (!(v_67)) {
                break;
            }
            acc0_1 = acc0;
            acc1_1 = acc1;
            acc2_1 = acc2;
            acc3_1 = acc3;
            acc4_1 = acc4;
            acc5_1 = acc5;
            acc6_1 = acc6;
            acc7_1 = acc7;
            tn = 0u;
            while (true) {
                v_68 = tn < 8u;
                if (!(v_68)) {
                    break;
                }
                v_69 = tn * 8u;
                v_70 = v_69 + v_35;
                v_71 = v_70 * 4u;
                v_72 = kb + v_71;
                v_73 = v_72 >= v_14;
                if (v_73) {
                    acc0_2 = acc0_1;
                    acc1_2 = acc1_1;
                    acc2_2 = acc2_1;
                    acc3_2 = acc3_1;
                    acc4_2 = acc4_1;
                    acc5_2 = acc5_1;
                    acc6_2 = acc6_1;
                    acc7_2 = acc7_1;
                    v_74 = tn + 1u;
                    acc0_1 = acc0_2;
                    acc1_1 = acc1_2;
                    acc2_1 = acc2_2;
                    acc3_1 = acc3_2;
                    acc4_1 = acc4_2;
                    acc5_1 = acc5_2;
                    acc6_1 = acc6_2;
                    acc7_1 = acc7_2;
                    tn = v_74;
                    continue;
                }
                v_75 = v_5 == 0u;
                if (v_75) {
                    v_76 = v_72 + 4u;
                    v_77 = v_76 <= v_14;
                    sc_3 = v_77;
                } else {
                    sc_3 = v_75;
                }
                if (sc_3) {
                    v_78 = v_52 + v_72;
                    v_79 = v_78 * 4u;
                    v_80 = v_79 >> 2u;
                    v_81 = RR.data[v_80];
                    v_82 = v_80 + 1u;
                    v_83 = RR.data[v_82];
                    v_84 = v_80 + 2u;
                    v_85 = RR.data[v_84];
                    v_86 = v_80 + 3u;
                    v_87 = RR.data[v_86];
                    v_88 = as_type<float>(v_81);
                    v_89 = as_type<float>(v_83);
                    v_90 = as_type<float>(v_85);
                    v_91 = as_type<float>(v_87);
                    rv0 = v_88;
                    rv1 = v_89;
                    rv2 = v_90;
                    rv3 = v_91;
                } else {
                    v_92 = v_52 + v_72;
                    while (true) {
                        v_93 = v_5 == 1u;
                        if (v_93) {
                            sc_4 = v_93;
                        } else {
                            v_94 = v_5 == 2u;
                            sc_4 = v_94;
                        }
                        if (sc_4) {
                            TSize_ret = 2u;
                            break;
                        }
                        v_95 = v_5 == 6u;
                        if (v_95) {
                            sc_5 = v_95;
                        } else {
                            v_96 = v_5 == 7u;
                            sc_5 = v_96;
                        }
                        if (sc_5) {
                            TSize_ret = 1u;
                            break;
                        }
                        v_97 = v_5 == 5u;
                        if (v_97) {
                            TSize_ret = 8u;
                            break;
                        }
                        TSize_ret = 4u;
                        break;
                    }
                    while (true) {
                        v_98 = TSize_ret == 4u;
                        if (v_98) {
                            v_99 = v_92 * 4u;
                            v_100 = v_99 >> 2u;
                            v_101 = RR.data[v_100];
                            LoadBits_ret = v_101;
                            break;
                        }
                        v_102 = TSize_ret == 2u;
                        if (v_102) {
                            v_103 = v_92 >> 1u;
                            v_104 = v_103 * 4u;
                            v_105 = v_104 >> 2u;
                            v_106 = RR.data[v_105];
                            v_107 = v_92 & 1u;
                            v_108 = v_107 * 16u;
                            v_109 = v_108 & 31u;
                            v_110 = v_106 >> ((v_109 & 31u));
                            v_111 = v_110 & 65535u;
                            LoadBits_ret = v_111;
                            break;
                        }
                        v_112 = v_92 >> 2u;
                        v_113 = v_112 * 4u;
                        v_114 = v_113 >> 2u;
                        v_115 = RR.data[v_114];
                        v_116 = v_92 & 3u;
                        v_117 = v_116 * 8u;
                        v_118 = v_117 & 31u;
                        v_119 = v_115 >> ((v_118 & 31u));
                        v_120 = v_119 & 255u;
                        LoadBits_ret = v_120;
                        break;
                    }
                    while (true) {
                        if (v_93) {
                            while (true) {
                                v_121 = LoadBits_ret & 32768u;
                                v_122 = v_121 << 16u;
                                v_123 = LoadBits_ret >> 10u;
                                v_124 = v_123 & 31u;
                                v_125 = LoadBits_ret & 1023u;
                                v_126 = v_124 == 31u;
                                if (v_126) {
                                    v_127 = v_122 | 2139095040u;
                                    v_128 = v_125 << 13u;
                                    v_129 = v_127 | v_128;
                                    v_130 = as_type<float>(v_129);
                                    HalfToFloat_ret = v_130;
                                    break;
                                }
                                v_131 = v_124 == 0u;
                                if (v_131) {
                                    v_132 = v_125 == 0u;
                                    if (v_132) {
                                        v_133 = as_type<float>(v_122);
                                        HalfToFloat_ret = v_133;
                                        break;
                                    }
                                    v_134 = float(v_125);
                                    v_135 = v_134 * (5.9604645e-08f);
                                    v_136 = as_type<uint>(v_135);
                                    v_137 = v_136 | v_122;
                                    v_138 = as_type<float>(v_137);
                                    HalfToFloat_ret = v_138;
                                    break;
                                }
                                v_139 = v_124 + 112u;
                                v_140 = v_139 << 23u;
                                v_141 = v_122 | v_140;
                                v_142 = v_125 << 13u;
                                v_143 = v_141 | v_142;
                                v_144 = as_type<float>(v_143);
                                HalfToFloat_ret = v_144;
                                break;
                            }
                            BitsToFloat_ret = HalfToFloat_ret;
                            break;
                        }
                        v_145 = v_5 == 2u;
                        if (v_145) {
                            v_146 = LoadBits_ret << 16u;
                            v_147 = as_type<float>(v_146);
                            BitsToFloat_ret = v_147;
                            break;
                        }
                        v_148 = as_type<float>(LoadBits_ret);
                        BitsToFloat_ret = v_148;
                        break;
                    }
                    v_149 = v_72 + 1u;
                    v_150 = v_149 < v_14;
                    if (v_150) {
                        v_151 = v_92 + 1u;
                        while (true) {
                            if (v_93) {
                                sc_6 = v_93;
                            } else {
                                v_152 = v_5 == 2u;
                                sc_6 = v_152;
                            }
                            if (sc_6) {
                                TSize_ret_1 = 2u;
                                break;
                            }
                            v_153 = v_5 == 6u;
                            if (v_153) {
                                sc_7 = v_153;
                            } else {
                                v_154 = v_5 == 7u;
                                sc_7 = v_154;
                            }
                            if (sc_7) {
                                TSize_ret_1 = 1u;
                                break;
                            }
                            v_155 = v_5 == 5u;
                            if (v_155) {
                                TSize_ret_1 = 8u;
                                break;
                            }
                            TSize_ret_1 = 4u;
                            break;
                        }
                        while (true) {
                            v_156 = TSize_ret_1 == 4u;
                            if (v_156) {
                                v_157 = v_151 * 4u;
                                v_158 = v_157 >> 2u;
                                v_159 = RR.data[v_158];
                                LoadBits_ret_1 = v_159;
                                break;
                            }
                            v_160 = TSize_ret_1 == 2u;
                            if (v_160) {
                                v_161 = v_151 >> 1u;
                                v_162 = v_161 * 4u;
                                v_163 = v_162 >> 2u;
                                v_164 = RR.data[v_163];
                                v_165 = v_151 & 1u;
                                v_166 = v_165 * 16u;
                                v_167 = v_166 & 31u;
                                v_168 = v_164 >> ((v_167 & 31u));
                                v_169 = v_168 & 65535u;
                                LoadBits_ret_1 = v_169;
                                break;
                            }
                            v_170 = v_151 >> 2u;
                            v_171 = v_170 * 4u;
                            v_172 = v_171 >> 2u;
                            v_173 = RR.data[v_172];
                            v_174 = v_151 & 3u;
                            v_175 = v_174 * 8u;
                            v_176 = v_175 & 31u;
                            v_177 = v_173 >> ((v_176 & 31u));
                            v_178 = v_177 & 255u;
                            LoadBits_ret_1 = v_178;
                            break;
                        }
                        while (true) {
                            if (v_93) {
                                while (true) {
                                    v_179 = LoadBits_ret_1 & 32768u;
                                    v_180 = v_179 << 16u;
                                    v_181 = LoadBits_ret_1 >> 10u;
                                    v_182 = v_181 & 31u;
                                    v_183 = LoadBits_ret_1 & 1023u;
                                    v_184 = v_182 == 31u;
                                    if (v_184) {
                                        v_185 = v_180 | 2139095040u;
                                        v_186 = v_183 << 13u;
                                        v_187 = v_185 | v_186;
                                        v_188 = as_type<float>(v_187);
                                        HalfToFloat_ret_1 = v_188;
                                        break;
                                    }
                                    v_189 = v_182 == 0u;
                                    if (v_189) {
                                        v_190 = v_183 == 0u;
                                        if (v_190) {
                                            v_191 = as_type<float>(v_180);
                                            HalfToFloat_ret_1 = v_191;
                                            break;
                                        }
                                        v_192 = float(v_183);
                                        v_193 = v_192 * (5.9604645e-08f);
                                        v_194 = as_type<uint>(v_193);
                                        v_195 = v_194 | v_180;
                                        v_196 = as_type<float>(v_195);
                                        HalfToFloat_ret_1 = v_196;
                                        break;
                                    }
                                    v_197 = v_182 + 112u;
                                    v_198 = v_197 << 23u;
                                    v_199 = v_180 | v_198;
                                    v_200 = v_183 << 13u;
                                    v_201 = v_199 | v_200;
                                    v_202 = as_type<float>(v_201);
                                    HalfToFloat_ret_1 = v_202;
                                    break;
                                }
                                BitsToFloat_ret_1 = HalfToFloat_ret_1;
                                break;
                            }
                            v_203 = v_5 == 2u;
                            if (v_203) {
                                v_204 = LoadBits_ret_1 << 16u;
                                v_205 = as_type<float>(v_204);
                                BitsToFloat_ret_1 = v_205;
                                break;
                            }
                            v_206 = as_type<float>(LoadBits_ret_1);
                            BitsToFloat_ret_1 = v_206;
                            break;
                        }
                        cond_7 = BitsToFloat_ret_1;
                    } else {
                        cond_7 = 0.0f;
                    }
                    v_207 = v_72 + 2u;
                    v_208 = v_207 < v_14;
                    if (v_208) {
                        v_209 = v_92 + 2u;
                        while (true) {
                            if (v_93) {
                                sc_8 = v_93;
                            } else {
                                v_210 = v_5 == 2u;
                                sc_8 = v_210;
                            }
                            if (sc_8) {
                                TSize_ret_2 = 2u;
                                break;
                            }
                            v_211 = v_5 == 6u;
                            if (v_211) {
                                sc_9 = v_211;
                            } else {
                                v_212 = v_5 == 7u;
                                sc_9 = v_212;
                            }
                            if (sc_9) {
                                TSize_ret_2 = 1u;
                                break;
                            }
                            v_213 = v_5 == 5u;
                            if (v_213) {
                                TSize_ret_2 = 8u;
                                break;
                            }
                            TSize_ret_2 = 4u;
                            break;
                        }
                        while (true) {
                            v_214 = TSize_ret_2 == 4u;
                            if (v_214) {
                                v_215 = v_209 * 4u;
                                v_216 = v_215 >> 2u;
                                v_217 = RR.data[v_216];
                                LoadBits_ret_2 = v_217;
                                break;
                            }
                            v_218 = TSize_ret_2 == 2u;
                            if (v_218) {
                                v_219 = v_209 >> 1u;
                                v_220 = v_219 * 4u;
                                v_221 = v_220 >> 2u;
                                v_222 = RR.data[v_221];
                                v_223 = v_209 & 1u;
                                v_224 = v_223 * 16u;
                                v_225 = v_224 & 31u;
                                v_226 = v_222 >> ((v_225 & 31u));
                                v_227 = v_226 & 65535u;
                                LoadBits_ret_2 = v_227;
                                break;
                            }
                            v_228 = v_209 >> 2u;
                            v_229 = v_228 * 4u;
                            v_230 = v_229 >> 2u;
                            v_231 = RR.data[v_230];
                            v_232 = v_209 & 3u;
                            v_233 = v_232 * 8u;
                            v_234 = v_233 & 31u;
                            v_235 = v_231 >> ((v_234 & 31u));
                            v_236 = v_235 & 255u;
                            LoadBits_ret_2 = v_236;
                            break;
                        }
                        while (true) {
                            if (v_93) {
                                while (true) {
                                    v_237 = LoadBits_ret_2 & 32768u;
                                    v_238 = v_237 << 16u;
                                    v_239 = LoadBits_ret_2 >> 10u;
                                    v_240 = v_239 & 31u;
                                    v_241 = LoadBits_ret_2 & 1023u;
                                    v_242 = v_240 == 31u;
                                    if (v_242) {
                                        v_243 = v_238 | 2139095040u;
                                        v_244 = v_241 << 13u;
                                        v_245 = v_243 | v_244;
                                        v_246 = as_type<float>(v_245);
                                        HalfToFloat_ret_2 = v_246;
                                        break;
                                    }
                                    v_247 = v_240 == 0u;
                                    if (v_247) {
                                        v_248 = v_241 == 0u;
                                        if (v_248) {
                                            v_249 = as_type<float>(v_238);
                                            HalfToFloat_ret_2 = v_249;
                                            break;
                                        }
                                        v_250 = float(v_241);
                                        v_251 = v_250 * (5.9604645e-08f);
                                        v_252 = as_type<uint>(v_251);
                                        v_253 = v_252 | v_238;
                                        v_254 = as_type<float>(v_253);
                                        HalfToFloat_ret_2 = v_254;
                                        break;
                                    }
                                    v_255 = v_240 + 112u;
                                    v_256 = v_255 << 23u;
                                    v_257 = v_238 | v_256;
                                    v_258 = v_241 << 13u;
                                    v_259 = v_257 | v_258;
                                    v_260 = as_type<float>(v_259);
                                    HalfToFloat_ret_2 = v_260;
                                    break;
                                }
                                BitsToFloat_ret_2 = HalfToFloat_ret_2;
                                break;
                            }
                            v_261 = v_5 == 2u;
                            if (v_261) {
                                v_262 = LoadBits_ret_2 << 16u;
                                v_263 = as_type<float>(v_262);
                                BitsToFloat_ret_2 = v_263;
                                break;
                            }
                            v_264 = as_type<float>(LoadBits_ret_2);
                            BitsToFloat_ret_2 = v_264;
                            break;
                        }
                        cond_8 = BitsToFloat_ret_2;
                    } else {
                        cond_8 = 0.0f;
                    }
                    v_265 = v_72 + 3u;
                    v_266 = v_265 < v_14;
                    if (v_266) {
                        v_267 = v_92 + 3u;
                        while (true) {
                            if (v_93) {
                                sc_10 = v_93;
                            } else {
                                v_268 = v_5 == 2u;
                                sc_10 = v_268;
                            }
                            if (sc_10) {
                                TSize_ret_3 = 2u;
                                break;
                            }
                            v_269 = v_5 == 6u;
                            if (v_269) {
                                sc_11 = v_269;
                            } else {
                                v_270 = v_5 == 7u;
                                sc_11 = v_270;
                            }
                            if (sc_11) {
                                TSize_ret_3 = 1u;
                                break;
                            }
                            v_271 = v_5 == 5u;
                            if (v_271) {
                                TSize_ret_3 = 8u;
                                break;
                            }
                            TSize_ret_3 = 4u;
                            break;
                        }
                        while (true) {
                            v_272 = TSize_ret_3 == 4u;
                            if (v_272) {
                                v_273 = v_267 * 4u;
                                v_274 = v_273 >> 2u;
                                v_275 = RR.data[v_274];
                                LoadBits_ret_3 = v_275;
                                break;
                            }
                            v_276 = TSize_ret_3 == 2u;
                            if (v_276) {
                                v_277 = v_267 >> 1u;
                                v_278 = v_277 * 4u;
                                v_279 = v_278 >> 2u;
                                v_280 = RR.data[v_279];
                                v_281 = v_267 & 1u;
                                v_282 = v_281 * 16u;
                                v_283 = v_282 & 31u;
                                v_284 = v_280 >> ((v_283 & 31u));
                                v_285 = v_284 & 65535u;
                                LoadBits_ret_3 = v_285;
                                break;
                            }
                            v_286 = v_267 >> 2u;
                            v_287 = v_286 * 4u;
                            v_288 = v_287 >> 2u;
                            v_289 = RR.data[v_288];
                            v_290 = v_267 & 3u;
                            v_291 = v_290 * 8u;
                            v_292 = v_291 & 31u;
                            v_293 = v_289 >> ((v_292 & 31u));
                            v_294 = v_293 & 255u;
                            LoadBits_ret_3 = v_294;
                            break;
                        }
                        while (true) {
                            if (v_93) {
                                while (true) {
                                    v_295 = LoadBits_ret_3 & 32768u;
                                    v_296 = v_295 << 16u;
                                    v_297 = LoadBits_ret_3 >> 10u;
                                    v_298 = v_297 & 31u;
                                    v_299 = LoadBits_ret_3 & 1023u;
                                    v_300 = v_298 == 31u;
                                    if (v_300) {
                                        v_301 = v_296 | 2139095040u;
                                        v_302 = v_299 << 13u;
                                        v_303 = v_301 | v_302;
                                        v_304 = as_type<float>(v_303);
                                        HalfToFloat_ret_3 = v_304;
                                        break;
                                    }
                                    v_305 = v_298 == 0u;
                                    if (v_305) {
                                        v_306 = v_299 == 0u;
                                        if (v_306) {
                                            v_307 = as_type<float>(v_296);
                                            HalfToFloat_ret_3 = v_307;
                                            break;
                                        }
                                        v_308 = float(v_299);
                                        v_309 = v_308 * (5.9604645e-08f);
                                        v_310 = as_type<uint>(v_309);
                                        v_311 = v_310 | v_296;
                                        v_312 = as_type<float>(v_311);
                                        HalfToFloat_ret_3 = v_312;
                                        break;
                                    }
                                    v_313 = v_298 + 112u;
                                    v_314 = v_313 << 23u;
                                    v_315 = v_296 | v_314;
                                    v_316 = v_299 << 13u;
                                    v_317 = v_315 | v_316;
                                    v_318 = as_type<float>(v_317);
                                    HalfToFloat_ret_3 = v_318;
                                    break;
                                }
                                BitsToFloat_ret_3 = HalfToFloat_ret_3;
                                break;
                            }
                            v_319 = v_5 == 2u;
                            if (v_319) {
                                v_320 = LoadBits_ret_3 << 16u;
                                v_321 = as_type<float>(v_320);
                                BitsToFloat_ret_3 = v_321;
                                break;
                            }
                            v_322 = as_type<float>(LoadBits_ret_3);
                            BitsToFloat_ret_3 = v_322;
                            break;
                        }
                        cond_9 = BitsToFloat_ret_3;
                    } else {
                        cond_9 = 0.0f;
                    }
                    rv0 = BitsToFloat_ret;
                    rv1 = cond_7;
                    rv2 = cond_8;
                    rv3 = cond_9;
                }
                v_323 = v_14 - v_72;
                v_324 = min(4u, v_323);
                acc0_3 = acc0_1;
                acc1_3 = acc1_1;
                acc2_3 = acc2_1;
                acc3_3 = acc3_1;
                acc4_3 = acc4_1;
                acc5_3 = acc5_1;
                acc6_3 = acc6_1;
                acc7_3 = acc7_1;
                bi = 0u;
                while (true) {
                    v_325 = bi < 8u;
                    if (!(v_325)) {
                        break;
                    }
                    v_326 = bi < v_66;
                    if (v_326) {
                        v_327 = v_64 + bi;
                        v_328 = v_327 * v_14;
                        v_329 = v_63 + v_328;
                        v_330 = v_329 + v_72;
                        v_331 = v_330 * 4u;
                        v_332 = v_324 == 4u;
                        if (v_332) {
                            v_333 = v_331 >> 2u;
                            v_334 = RS.data[v_333];
                            v_335 = v_333 + 1u;
                            v_336 = RS.data[v_335];
                            v_337 = v_333 + 2u;
                            v_338 = RS.data[v_337];
                            v_339 = v_333 + 3u;
                            v_340 = RS.data[v_339];
                            v_341 = as_type<float>(v_334);
                            v_342 = as_type<float>(v_336);
                            v_343 = as_type<float>(v_338);
                            v_344 = as_type<float>(v_340);
                            x0 = v_341;
                            x1 = v_342;
                            x2 = v_343;
                            x3 = v_344;
                        } else {
                            v_345 = v_331 >> 2u;
                            v_346 = RS.data[v_345];
                            v_347 = as_type<float>(v_346);
                            v_348 = v_324 > 1u;
                            if (v_348) {
                                v_349 = v_331 + 4u;
                                v_350 = v_349 >> 2u;
                                v_351 = RS.data[v_350];
                                v_352 = as_type<float>(v_351);
                                cond_10 = v_352;
                            } else {
                                cond_10 = 0.0f;
                            }
                            v_353 = v_324 > 2u;
                            if (v_353) {
                                v_354 = v_331 + 8u;
                                v_355 = v_354 >> 2u;
                                v_356 = RS.data[v_355];
                                v_357 = as_type<float>(v_356);
                                cond_11 = v_357;
                            } else {
                                cond_11 = 0.0f;
                            }
                            x0 = v_347;
                            x1 = cond_10;
                            x2 = cond_11;
                            x3 = 0.0f;
                        }
                        v_358 = bi == 0u;
                        if (v_358) {
                            cond_12 = acc0_3;
                        } else {
                            v_359 = bi == 1u;
                            if (v_359) {
                                cond_13 = acc1_3;
                            } else {
                                v_360 = bi == 2u;
                                if (v_360) {
                                    cond_14 = acc2_3;
                                } else {
                                    v_361 = bi == 3u;
                                    if (v_361) {
                                        cond_15 = acc3_3;
                                    } else {
                                        v_362 = bi == 4u;
                                        if (v_362) {
                                            cond_16 = acc4_3;
                                        } else {
                                            v_363 = bi == 5u;
                                            if (v_363) {
                                                cond_17 = acc5_3;
                                            } else {
                                                v_364 = bi == 6u;
                                                if (v_364) {
                                                    cond_18 = acc6_3;
                                                } else {
                                                    cond_18 = acc7_3;
                                                }
                                                cond_17 = cond_18;
                                            }
                                            cond_16 = cond_17;
                                        }
                                        cond_15 = cond_16;
                                    }
                                    cond_14 = cond_15;
                                }
                                cond_13 = cond_14;
                            }
                            cond_12 = cond_13;
                        }
                        v_365 = rv0 * x0;
                        v_366 = cond_12 + v_365;
                        v_367 = rv1 * x1;
                        v_368 = v_366 + v_367;
                        v_369 = rv2 * x2;
                        v_370 = v_368 + v_369;
                        v_371 = rv3 * x3;
                        v_372 = v_370 + v_371;
                        if (v_358) {
                            acc0_4 = v_372;
                            acc1_4 = acc1_3;
                            acc2_4 = acc2_3;
                            acc3_4 = acc3_3;
                            acc4_4 = acc4_3;
                            acc5_4 = acc5_3;
                            acc6_4 = acc6_3;
                            acc7_4 = acc7_3;
                        } else {
                            v_373 = bi == 1u;
                            if (v_373) {
                                acc1_5 = v_372;
                                acc2_5 = acc2_3;
                                acc3_5 = acc3_3;
                                acc4_5 = acc4_3;
                                acc5_5 = acc5_3;
                                acc6_5 = acc6_3;
                                acc7_5 = acc7_3;
                            } else {
                                v_374 = bi == 2u;
                                if (v_374) {
                                    acc2_6 = v_372;
                                    acc3_6 = acc3_3;
                                    acc4_6 = acc4_3;
                                    acc5_6 = acc5_3;
                                    acc6_6 = acc6_3;
                                    acc7_6 = acc7_3;
                                } else {
                                    v_375 = bi == 3u;
                                    if (v_375) {
                                        acc3_7 = v_372;
                                        acc4_7 = acc4_3;
                                        acc5_7 = acc5_3;
                                        acc6_7 = acc6_3;
                                        acc7_7 = acc7_3;
                                    } else {
                                        v_376 = bi == 4u;
                                        if (v_376) {
                                            acc4_8 = v_372;
                                            acc5_8 = acc5_3;
                                            acc6_8 = acc6_3;
                                            acc7_8 = acc7_3;
                                        } else {
                                            v_377 = bi == 5u;
                                            if (v_377) {
                                                acc5_9 = v_372;
                                                acc6_9 = acc6_3;
                                                acc7_9 = acc7_3;
                                            } else {
                                                v_378 = bi == 6u;
                                                if (v_378) {
                                                    acc6_10 = v_372;
                                                    acc7_10 = acc7_3;
                                                } else {
                                                    acc6_10 = acc6_3;
                                                    acc7_10 = v_372;
                                                }
                                                acc5_9 = acc5_3;
                                                acc6_9 = acc6_10;
                                                acc7_9 = acc7_10;
                                            }
                                            acc4_8 = acc4_3;
                                            acc5_8 = acc5_9;
                                            acc6_8 = acc6_9;
                                            acc7_8 = acc7_9;
                                        }
                                        acc3_7 = acc3_3;
                                        acc4_7 = acc4_8;
                                        acc5_7 = acc5_8;
                                        acc6_7 = acc6_8;
                                        acc7_7 = acc7_8;
                                    }
                                    acc2_6 = acc2_3;
                                    acc3_6 = acc3_7;
                                    acc4_6 = acc4_7;
                                    acc5_6 = acc5_7;
                                    acc6_6 = acc6_7;
                                    acc7_6 = acc7_7;
                                }
                                acc1_5 = acc1_3;
                                acc2_5 = acc2_6;
                                acc3_5 = acc3_6;
                                acc4_5 = acc4_6;
                                acc5_5 = acc5_6;
                                acc6_5 = acc6_6;
                                acc7_5 = acc7_6;
                            }
                            acc0_4 = acc0_3;
                            acc1_4 = acc1_5;
                            acc2_4 = acc2_5;
                            acc3_4 = acc3_5;
                            acc4_4 = acc4_5;
                            acc5_4 = acc5_5;
                            acc6_4 = acc6_5;
                            acc7_4 = acc7_5;
                        }
                        acc0_5 = acc0_4;
                        acc1_6 = acc1_4;
                        acc2_7 = acc2_4;
                        acc3_8 = acc3_4;
                        acc4_9 = acc4_4;
                        acc5_10 = acc5_4;
                        acc6_11 = acc6_4;
                        acc7_11 = acc7_4;
                    } else {
                        acc0_5 = acc0_3;
                        acc1_6 = acc1_3;
                        acc2_7 = acc2_3;
                        acc3_8 = acc3_3;
                        acc4_9 = acc4_3;
                        acc5_10 = acc5_3;
                        acc6_11 = acc6_3;
                        acc7_11 = acc7_3;
                    }
                    v_379 = bi + 1u;
                    acc0_3 = acc0_5;
                    acc1_3 = acc1_6;
                    acc2_3 = acc2_7;
                    acc3_3 = acc3_8;
                    acc4_3 = acc4_9;
                    acc5_3 = acc5_10;
                    acc6_3 = acc6_11;
                    acc7_3 = acc7_11;
                    bi = v_379;
                }
                acc0_2 = acc0_3;
                acc1_2 = acc1_3;
                acc2_2 = acc2_3;
                acc3_2 = acc3_3;
                acc4_2 = acc4_3;
                acc5_2 = acc5_3;
                acc6_2 = acc6_3;
                acc7_2 = acc7_3;
                v_74 = tn + 1u;
                acc0_1 = acc0_2;
                acc1_1 = acc1_2;
                acc2_1 = acc2_2;
                acc3_1 = acc3_2;
                acc4_1 = acc4_2;
                acc5_1 = acc5_2;
                acc6_1 = acc6_2;
                acc7_1 = acc7_2;
                tn = v_74;
            }
            v_380 = kb + 256u;
            acc0 = acc0_1;
            acc1 = acc1_1;
            acc2 = acc2_1;
            acc3 = acc3_1;
            acc4 = acc4_1;
            acc5 = acc5_1;
            acc6 = acc6_1;
            acc7 = acc7_1;
            kb = v_380;
        }
        acc0_6 = acc0;
        acc1_7 = acc1;
        acc2_8 = acc2;
        acc3_9 = acc3;
        acc4_10 = acc4;
        acc5_11 = acc5;
        acc6_12 = acc6;
        acc7_12 = acc7;
    } else {
        acc0_6 = 0.0f;
        acc1_7 = 0.0f;
        acc2_8 = 0.0f;
        acc3_9 = 0.0f;
        acc4_10 = 0.0f;
        acc5_11 = 0.0f;
        acc6_12 = 0.0f;
        acc7_12 = 0.0f;
    }
    v_381 = v_34 * 8u;
    v_382 = v_381 * 8u;
    v_383 = v_382 + v_35;
    sums[v_383] = acc0_6;
    v_384 = v_383 + 8u;
    sums[v_384] = acc1_7;
    v_385 = v_383 + 16u;
    sums[v_385] = acc2_8;
    v_386 = v_383 + 24u;
    sums[v_386] = acc3_9;
    v_387 = v_383 + 32u;
    sums[v_387] = acc4_10;
    v_388 = v_383 + 40u;
    sums[v_388] = acc5_11;
    v_389 = v_383 + 48u;
    sums[v_389] = acc6_12;
    v_390 = v_383 + 56u;
    sums[v_390] = acc7_12;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_391 = v_13 * 8u;
    v_392 = v_31 >= v_391;
    if (v_392) {
        return;
    }
    v_393 = v_38 + v_34;
    v_394 = v_28 * 8u;
    v_395 = v_394 + v_35;
    v_396 = v_393 >= v_14;
    if (v_396) {
        sc_12 = v_396;
    } else {
        v_397 = v_395 >= v_18;
        sc_12 = v_397;
    }
    if (sc_12) {
        return;
    }
    v_398 = rp.seq;
    v_399 = v & 64u;
    v_400 = v_399 != 0u;
    if (v_400) {
        v_401 = rp.lo;
        v_402 = v_401 + v_395;
        v_403 = v_402 * 4u;
        v_404 = v_403 >> 2u;
        v_405 = RL.data[v_404];
        v_406 = as_type<int>(v_405);
        v_407 = int(v_398);
        v_408 = clamp(v_406, 0, v_407);
        v_409 = uint(v_408);
        len = v_409;
    } else {
        len = v_398;
    }
    v_410 = rp.so;
    v_411 = rp.step0;
    v_412 = v_411 == 0u;
    if (v_412) {
        cond_19 = 0u;
    } else {
        v_413 = 5u + v_411;
        v_414 = v_413 - 1u;
        cond_19 = v_414;
    }
    v_415 = cond_19 * v_33;
    v_416 = v_410 + v_415;
    v_417 = v_29 * v_18;
    v_418 = v_417 + v_395;
    v_419 = v_418 * v_14;
    v_420 = v_416 + v_419;
    v_421 = v_420 + v_393;
    v_422 = 5u + v_411;
    v_423 = v_422 * v_33;
    v_424 = v_410 + v_423;
    v_425 = v_424 + v_419;
    v_426 = v_425 + v_393;
    v_427 = v_410 + v_33;
    v_428 = v_427 + v_419;
    v_429 = v_428 + v_393;
    v_430 = 2u * v_33;
    v_431 = v_410 + v_430;
    v_432 = v_431 + v_419;
    v_433 = v_432 + v_393;
    v_434 = 3u * v_33;
    v_435 = v_410 + v_434;
    v_436 = v_435 + v_419;
    v_437 = v_436 + v_393;
    v_438 = v_421 * 4u;
    v_439 = v_438 >> 2u;
    v_440 = RS.data[v_439];
    v_441 = as_type<float>(v_440);
    v_442 = v_411 < len;
    v_443 = !v_442;
    if (v_443) {
        v_444 = v_3 != 1u;
        if (v_444) {
            v_445 = v_426 * 4u;
            v_446 = v_445 >> 2u;
            RS.data[v_446] = v_440;
        }
        return;
    }
    v_447 = v & 2048u;
    v_448 = v_447 != 0u;
    if (v_448) {
        sc_13 = v_448;
    } else {
        if (v_7) {
            v_449 = v_29 == 1u;
            sc_14 = v_449;
        } else {
            sc_14 = v_7;
        }
        sc_13 = sc_14;
    }
    if (sc_13) {
        v_450 = len - 1u;
        v_451 = v_450 - v_411;
        cond_20 = v_451;
    } else {
        cond_20 = v_411;
    }
    v_452 = v & 128u;
    v_453 = v_452 != 0u;
    if (v_453) {
        v_454 = v_395 * v_398;
        v_455 = v_454 + cond_20;
        cond_21 = v_455;
    } else {
        v_456 = cond_20 * v_18;
        v_457 = v_456 + v_395;
        cond_21 = v_457;
    }
    v_458 = rp.xo;
    v_459 = v_29 * v_398;
    v_460 = v_459 * v_18;
    v_461 = v_460 + cond_21;
    v_462 = v_461 * cond_3;
    v_463 = v_462 * v_14;
    v_464 = v_458 + v_463;
    v_465 = v & 16u;
    v_466 = v_465 != 0u;
    v_467 = rp.bo;
    v_468 = v_29 * 2u;
    v_469 = v_468 * cond_3;
    v_470 = v_469 * v_14;
    v_471 = v_467 + v_470;
    rec = array<float, 4>{};
    gi = 0u;
    while (true) {
        v_472 = gi < 4u;
        if (!(v_472)) {
            break;
        }
        v_473 = gi < gates_1;
        if (v_473) {
            v_474 = v_34 * gates_1;
            v_475 = v_474 + gi;
            v_476 = v_475 * 8u;
            v_477 = v_476 + v_35;
            v_478 = v_477 * 8u;
            v_479 = sums[v_478];
            v_480 = v_478 + 1u;
            v_481 = sums[v_480];
            v_482 = v_478 + 2u;
            v_483 = sums[v_482];
            v_484 = v_478 + 3u;
            v_485 = sums[v_484];
            v_486 = v_478 + 4u;
            v_487 = sums[v_486];
            v_488 = v_478 + 5u;
            v_489 = sums[v_488];
            v_490 = v_478 + 6u;
            v_491 = sums[v_490];
            v_492 = v_478 + 7u;
            v_493 = sums[v_492];
            v_494 = v_479 + v_487;
            v_495 = v_483 + v_491;
            v_496 = v_494 + v_495;
            v_497 = v_481 + v_489;
            v_498 = v_485 + v_493;
            v_499 = v_497 + v_498;
            v_500 = v_496 + v_499;
            v_501 = v_500;
        } else {
            v_501 = 0.0f;
        }
        t = gi;
        rec[t] = v_501;
        v_502 = gi + 1u;
        gi = v_502;
    }
    if (sc_13) {
        sc_15 = v_7;
    } else {
        sc_15 = sc_13;
    }
    if (sc_15) {
        cond_22 = 3u;
    } else {
        cond_22 = 0u;
    }
    v_503 = rp.actKinds;
    v_504 = 4u * cond_22;
    v_505 = v_504 & 31u;
    v_506 = v_503 >> ((v_505 & 31u));
    v_507 = v_506 & 15u;
    v_508 = cond_22 + 1u;
    v_509 = 4u * v_508;
    v_510 = v_509 & 31u;
    v_511 = v_503 >> ((v_510 & 31u));
    v_512 = v_511 & 15u;
    v_513 = cond_22 + 2u;
    v_514 = 4u * v_513;
    v_515 = v_514 & 31u;
    v_516 = v_503 >> ((v_515 & 31u));
    v_517 = v_516 & 15u;
    while (true) {
        v_518 = cond_22 == 0u;
        if (v_518) {
            v_519 = rp.a0;
            SlotAlpha_ret = v_519;
            break;
        }
        v_520 = cond_22 == 1u;
        if (v_520) {
            v_521 = rp.a1;
            SlotAlpha_ret = v_521;
            break;
        }
        v_522 = cond_22 == 2u;
        if (v_522) {
            v_523 = rp.a2;
            SlotAlpha_ret = v_523;
            break;
        }
        v_524 = cond_22 == 3u;
        if (v_524) {
            v_525 = rp.a3;
            SlotAlpha_ret = v_525;
            break;
        }
        v_526 = cond_22 == 4u;
        if (v_526) {
            v_527 = rp.a4;
            SlotAlpha_ret = v_527;
            break;
        }
        v_528 = rp.a5;
        SlotAlpha_ret = v_528;
        break;
    }
    while (true) {
        if (v_518) {
            v_529 = rp.b0;
            SlotBeta_ret = v_529;
            break;
        }
        v_530 = cond_22 == 1u;
        if (v_530) {
            v_531 = rp.b1;
            SlotBeta_ret = v_531;
            break;
        }
        v_532 = cond_22 == 2u;
        if (v_532) {
            v_533 = rp.b2;
            SlotBeta_ret = v_533;
            break;
        }
        v_534 = cond_22 == 3u;
        if (v_534) {
            v_535 = rp.b3;
            SlotBeta_ret = v_535;
            break;
        }
        v_536 = cond_22 == 4u;
        if (v_536) {
            v_537 = rp.b4;
            SlotBeta_ret = v_537;
            break;
        }
        v_538 = rp.b5;
        SlotBeta_ret = v_538;
        break;
    }
    while (true) {
        v_539 = v_508 == 0u;
        if (v_539) {
            v_540 = rp.a0;
            SlotAlpha_ret_1 = v_540;
            break;
        }
        v_541 = v_508 == 1u;
        if (v_541) {
            v_542 = rp.a1;
            SlotAlpha_ret_1 = v_542;
            break;
        }
        v_543 = v_508 == 2u;
        if (v_543) {
            v_544 = rp.a2;
            SlotAlpha_ret_1 = v_544;
            break;
        }
        v_545 = v_508 == 3u;
        if (v_545) {
            v_546 = rp.a3;
            SlotAlpha_ret_1 = v_546;
            break;
        }
        v_547 = v_508 == 4u;
        if (v_547) {
            v_548 = rp.a4;
            SlotAlpha_ret_1 = v_548;
            break;
        }
        v_549 = rp.a5;
        SlotAlpha_ret_1 = v_549;
        break;
    }
    while (true) {
        if (v_539) {
            v_550 = rp.b0;
            SlotBeta_ret_1 = v_550;
            break;
        }
        v_551 = v_508 == 1u;
        if (v_551) {
            v_552 = rp.b1;
            SlotBeta_ret_1 = v_552;
            break;
        }
        v_553 = v_508 == 2u;
        if (v_553) {
            v_554 = rp.b2;
            SlotBeta_ret_1 = v_554;
            break;
        }
        v_555 = v_508 == 3u;
        if (v_555) {
            v_556 = rp.b3;
            SlotBeta_ret_1 = v_556;
            break;
        }
        v_557 = v_508 == 4u;
        if (v_557) {
            v_558 = rp.b4;
            SlotBeta_ret_1 = v_558;
            break;
        }
        v_559 = rp.b5;
        SlotBeta_ret_1 = v_559;
        break;
    }
    while (true) {
        v_560 = v_513 == 0u;
        if (v_560) {
            v_561 = rp.a0;
            SlotAlpha_ret_2 = v_561;
            break;
        }
        v_562 = v_513 == 1u;
        if (v_562) {
            v_563 = rp.a1;
            SlotAlpha_ret_2 = v_563;
            break;
        }
        v_564 = v_513 == 2u;
        if (v_564) {
            v_565 = rp.a2;
            SlotAlpha_ret_2 = v_565;
            break;
        }
        v_566 = v_513 == 3u;
        if (v_566) {
            v_567 = rp.a3;
            SlotAlpha_ret_2 = v_567;
            break;
        }
        v_568 = v_513 == 4u;
        if (v_568) {
            v_569 = rp.a4;
            SlotAlpha_ret_2 = v_569;
            break;
        }
        v_570 = rp.a5;
        SlotAlpha_ret_2 = v_570;
        break;
    }
    while (true) {
        if (v_560) {
            v_571 = rp.b0;
            SlotBeta_ret_2 = v_571;
            break;
        }
        v_572 = v_513 == 1u;
        if (v_572) {
            v_573 = rp.b1;
            SlotBeta_ret_2 = v_573;
            break;
        }
        v_574 = v_513 == 2u;
        if (v_574) {
            v_575 = rp.b2;
            SlotBeta_ret_2 = v_575;
            break;
        }
        v_576 = v_513 == 3u;
        if (v_576) {
            v_577 = rp.b3;
            SlotBeta_ret_2 = v_577;
            break;
        }
        v_578 = v_513 == 4u;
        if (v_578) {
            v_579 = rp.b4;
            SlotBeta_ret_2 = v_579;
            break;
        }
        v_580 = rp.b5;
        SlotBeta_ret_2 = v_580;
        break;
    }
    pre = array<float, 4>{};
    gi_1 = 0u;
    while (true) {
        v_581 = gi_1 < 4u;
        if (!(v_581)) {
            break;
        }
        v_582 = gi_1 < gates_1;
        if (v_582) {
            v_583 = g0 + gi_1;
            v_584 = v_583 * v_14;
            v_585 = v_464 + v_584;
            v_586 = v_585 + v_393;
            v_587 = v_586 * 4u;
            v_588 = v_587 >> 2u;
            v_589 = RX.data[v_588];
            v_590 = as_type<float>(v_589);
            if (v_466) {
                v_591 = v_471 + v_584;
                v_592 = v_591 + v_393;
                while (true) {
                    v_593 = v_5 == 1u;
                    if (v_593) {
                        sc_16 = v_593;
                    } else {
                        v_594 = v_5 == 2u;
                        sc_16 = v_594;
                    }
                    if (sc_16) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_595 = v_5 == 6u;
                    if (v_595) {
                        sc_17 = v_595;
                    } else {
                        v_596 = v_5 == 7u;
                        sc_17 = v_596;
                    }
                    if (sc_17) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_597 = v_5 == 5u;
                    if (v_597) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_598 = TSize_ret_4 == 4u;
                    if (v_598) {
                        v_599 = v_592 * 4u;
                        v_600 = v_599 >> 2u;
                        v_601 = RB.data[v_600];
                        LoadBits_ret_4 = v_601;
                        break;
                    }
                    v_602 = TSize_ret_4 == 2u;
                    if (v_602) {
                        v_603 = v_592 >> 1u;
                        v_604 = v_603 * 4u;
                        v_605 = v_604 >> 2u;
                        v_606 = RB.data[v_605];
                        v_607 = v_592 & 1u;
                        v_608 = v_607 * 16u;
                        v_609 = v_608 & 31u;
                        v_610 = v_606 >> ((v_609 & 31u));
                        v_611 = v_610 & 65535u;
                        LoadBits_ret_4 = v_611;
                        break;
                    }
                    v_612 = v_592 >> 2u;
                    v_613 = v_612 * 4u;
                    v_614 = v_613 >> 2u;
                    v_615 = RB.data[v_614];
                    v_616 = v_592 & 3u;
                    v_617 = v_616 * 8u;
                    v_618 = v_617 & 31u;
                    v_619 = v_615 >> ((v_618 & 31u));
                    v_620 = v_619 & 255u;
                    LoadBits_ret_4 = v_620;
                    break;
                }
                while (true) {
                    if (v_593) {
                        while (true) {
                            v_621 = LoadBits_ret_4 & 32768u;
                            v_622 = v_621 << 16u;
                            v_623 = LoadBits_ret_4 >> 10u;
                            v_624 = v_623 & 31u;
                            v_625 = LoadBits_ret_4 & 1023u;
                            v_626 = v_624 == 31u;
                            if (v_626) {
                                v_627 = v_622 | 2139095040u;
                                v_628 = v_625 << 13u;
                                v_629 = v_627 | v_628;
                                v_630 = as_type<float>(v_629);
                                HalfToFloat_ret_4 = v_630;
                                break;
                            }
                            v_631 = v_624 == 0u;
                            if (v_631) {
                                v_632 = v_625 == 0u;
                                if (v_632) {
                                    v_633 = as_type<float>(v_622);
                                    HalfToFloat_ret_4 = v_633;
                                    break;
                                }
                                v_634 = float(v_625);
                                v_635 = v_634 * (5.9604645e-08f);
                                v_636 = as_type<uint>(v_635);
                                v_637 = v_636 | v_622;
                                v_638 = as_type<float>(v_637);
                                HalfToFloat_ret_4 = v_638;
                                break;
                            }
                            v_639 = v_624 + 112u;
                            v_640 = v_639 << 23u;
                            v_641 = v_622 | v_640;
                            v_642 = v_625 << 13u;
                            v_643 = v_641 | v_642;
                            v_644 = as_type<float>(v_643);
                            HalfToFloat_ret_4 = v_644;
                            break;
                        }
                        BitsToFloat_ret_4 = HalfToFloat_ret_4;
                        break;
                    }
                    v_645 = v_5 == 2u;
                    if (v_645) {
                        v_646 = LoadBits_ret_4 << 16u;
                        v_647 = as_type<float>(v_646);
                        BitsToFloat_ret_4 = v_647;
                        break;
                    }
                    v_648 = as_type<float>(LoadBits_ret_4);
                    BitsToFloat_ret_4 = v_648;
                    break;
                }
                v_649 = cond_3 * v_14;
                v_650 = v_471 + v_649;
                v_651 = v_650 + v_584;
                v_652 = v_651 + v_393;
                while (true) {
                    if (v_593) {
                        sc_18 = v_593;
                    } else {
                        v_653 = v_5 == 2u;
                        sc_18 = v_653;
                    }
                    if (sc_18) {
                        TSize_ret_5 = 2u;
                        break;
                    }
                    v_654 = v_5 == 6u;
                    if (v_654) {
                        sc_19 = v_654;
                    } else {
                        v_655 = v_5 == 7u;
                        sc_19 = v_655;
                    }
                    if (sc_19) {
                        TSize_ret_5 = 1u;
                        break;
                    }
                    v_656 = v_5 == 5u;
                    if (v_656) {
                        TSize_ret_5 = 8u;
                        break;
                    }
                    TSize_ret_5 = 4u;
                    break;
                }
                while (true) {
                    v_657 = TSize_ret_5 == 4u;
                    if (v_657) {
                        v_658 = v_652 * 4u;
                        v_659 = v_658 >> 2u;
                        v_660 = RB.data[v_659];
                        LoadBits_ret_5 = v_660;
                        break;
                    }
                    v_661 = TSize_ret_5 == 2u;
                    if (v_661) {
                        v_662 = v_652 >> 1u;
                        v_663 = v_662 * 4u;
                        v_664 = v_663 >> 2u;
                        v_665 = RB.data[v_664];
                        v_666 = v_652 & 1u;
                        v_667 = v_666 * 16u;
                        v_668 = v_667 & 31u;
                        v_669 = v_665 >> ((v_668 & 31u));
                        v_670 = v_669 & 65535u;
                        LoadBits_ret_5 = v_670;
                        break;
                    }
                    v_671 = v_652 >> 2u;
                    v_672 = v_671 * 4u;
                    v_673 = v_672 >> 2u;
                    v_674 = RB.data[v_673];
                    v_675 = v_652 & 3u;
                    v_676 = v_675 * 8u;
                    v_677 = v_676 & 31u;
                    v_678 = v_674 >> ((v_677 & 31u));
                    v_679 = v_678 & 255u;
                    LoadBits_ret_5 = v_679;
                    break;
                }
                while (true) {
                    if (v_593) {
                        while (true) {
                            v_680 = LoadBits_ret_5 & 32768u;
                            v_681 = v_680 << 16u;
                            v_682 = LoadBits_ret_5 >> 10u;
                            v_683 = v_682 & 31u;
                            v_684 = LoadBits_ret_5 & 1023u;
                            v_685 = v_683 == 31u;
                            if (v_685) {
                                v_686 = v_681 | 2139095040u;
                                v_687 = v_684 << 13u;
                                v_688 = v_686 | v_687;
                                v_689 = as_type<float>(v_688);
                                HalfToFloat_ret_5 = v_689;
                                break;
                            }
                            v_690 = v_683 == 0u;
                            if (v_690) {
                                v_691 = v_684 == 0u;
                                if (v_691) {
                                    v_692 = as_type<float>(v_681);
                                    HalfToFloat_ret_5 = v_692;
                                    break;
                                }
                                v_693 = float(v_684);
                                v_694 = v_693 * (5.9604645e-08f);
                                v_695 = as_type<uint>(v_694);
                                v_696 = v_695 | v_681;
                                v_697 = as_type<float>(v_696);
                                HalfToFloat_ret_5 = v_697;
                                break;
                            }
                            v_698 = v_683 + 112u;
                            v_699 = v_698 << 23u;
                            v_700 = v_681 | v_699;
                            v_701 = v_684 << 13u;
                            v_702 = v_700 | v_701;
                            v_703 = as_type<float>(v_702);
                            HalfToFloat_ret_5 = v_703;
                            break;
                        }
                        BitsToFloat_ret_5 = HalfToFloat_ret_5;
                        break;
                    }
                    v_704 = v_5 == 2u;
                    if (v_704) {
                        v_705 = LoadBits_ret_5 << 16u;
                        v_706 = as_type<float>(v_705);
                        BitsToFloat_ret_5 = v_706;
                        break;
                    }
                    v_707 = as_type<float>(LoadBits_ret_5);
                    BitsToFloat_ret_5 = v_707;
                    break;
                }
                wb = BitsToFloat_ret_4;
                rb = BitsToFloat_ret_5;
            } else {
                wb = 0.0f;
                rb = 0.0f;
            }
            t_1 = gi_1;
            v_708 = rec[t_1];
            v_709 = v_590 + v_708;
            v_710 = v_709 + wb;
            v_711 = v_710 + rb;
            v_712 = v_711;
        } else {
            v_712 = 0.0f;
        }
        t_2 = gi_1;
        pre[t_2] = v_712;
        v_713 = gi_1 + 1u;
        gi_1 = v_713;
    }
    v_714 = v_1 == 0u;
    if (v_714) {
        v_715 = pre[0];
        v_716 = rp.clip;
        while (true) {
            v_717 = v_716 > 0.0f;
            if (v_717) {
                v_718 = as_type<uint>(v_715);
                v_719 = v_718 & 2139095040u;
                v_720 = v_719 == 2139095040u;
                if (v_720) {
                    v_721 = v_718 & 8388607u;
                    v_722 = v_721 != 0u;
                    sc_20 = v_722;
                } else {
                    sc_20 = v_720;
                }
                v_723 = !sc_20;
                sc_21 = v_723;
            } else {
                sc_21 = v_717;
            }
            if (sc_21) {
                v_724 = -v_716;
                v_725 = max(v_715, v_724);
                v_726 = min(v_725, v_716);
                RcClip_ret = v_726;
                break;
            }
            RcClip_ret = v_715;
            break;
        }
        while (true) {
            v_727 = v_507 == 0u;
            if (v_727) {
                v_728 = -RcClip_ret;
                v_729 = exp(v_728);
                v_730 = 1.0f + v_729;
                v_731 = 1.0f / v_730;
                RcAct_ret = v_731;
                break;
            }
            v_732 = v_507 == 1u;
            if (v_732) {
                v_733 = abs(RcClip_ret);
                v_734 = min(v_733, 20.0f);
                v_735 = ((-2.0f)) * v_734;
                v_736 = exp(v_735);
                v_737 = 1.0f - v_736;
                v_738 = 1.0f + v_736;
                v_739 = v_737 / v_738;
                v_740 = RcClip_ret < 0.0f;
                if (v_740) {
                    v_741 = -v_739;
                    cond_23 = v_741;
                } else {
                    v_742 = as_type<uint>(RcClip_ret);
                    v_743 = v_742 & 2139095040u;
                    v_744 = v_743 == 2139095040u;
                    if (v_744) {
                        v_745 = v_742 & 8388607u;
                        v_746 = v_745 != 0u;
                        sc_22 = v_746;
                    } else {
                        sc_22 = v_744;
                    }
                    if (sc_22) {
                        cond_24 = RcClip_ret;
                    } else {
                        cond_24 = v_739;
                    }
                    cond_23 = cond_24;
                }
                RcAct_ret = cond_23;
                break;
            }
            v_747 = v_507 == 2u;
            if (v_747) {
                v_748 = as_type<uint>(RcClip_ret);
                v_749 = v_748 & 2139095040u;
                v_750 = v_749 == 2139095040u;
                if (v_750) {
                    v_751 = v_748 & 8388607u;
                    v_752 = v_751 != 0u;
                    sc_23 = v_752;
                } else {
                    sc_23 = v_750;
                }
                if (sc_23) {
                    cond_25 = RcClip_ret;
                } else {
                    v_753 = max(RcClip_ret, 0.0f);
                    cond_25 = v_753;
                }
                RcAct_ret = cond_25;
                break;
            }
            v_754 = v_507 == 3u;
            if (v_754) {
                v_755 = SlotAlpha_ret * RcClip_ret;
                v_756 = v_755 + SlotBeta_ret;
                RcAct_ret = v_756;
                break;
            }
            v_757 = v_507 == 4u;
            if (v_757) {
                v_758 = SlotAlpha_ret * RcClip_ret;
                v_759 = RcClip_ret < 0.0f;
                if (v_759) {
                    cond_26 = v_758;
                } else {
                    cond_26 = RcClip_ret;
                }
                RcAct_ret = cond_26;
                break;
            }
            v_760 = v_507 == 5u;
            if (v_760) {
                v_761 = RcClip_ret > SlotAlpha_ret;
                if (v_761) {
                    cond_27 = RcClip_ret;
                } else {
                    cond_27 = 0.0f;
                }
                RcAct_ret = cond_27;
                break;
            }
            v_762 = v_507 == 6u;
            if (v_762) {
                v_763 = SlotBeta_ret * RcClip_ret;
                v_764 = abs(v_763);
                v_765 = min(v_764, 20.0f);
                v_766 = ((-2.0f)) * v_765;
                v_767 = exp(v_766);
                v_768 = 1.0f - v_767;
                v_769 = 1.0f + v_767;
                v_770 = v_768 / v_769;
                v_771 = v_763 < 0.0f;
                if (v_771) {
                    v_772 = -v_770;
                    cond_28 = v_772;
                } else {
                    v_773 = as_type<uint>(v_763);
                    v_774 = v_773 & 2139095040u;
                    v_775 = v_774 == 2139095040u;
                    if (v_775) {
                        v_776 = v_773 & 8388607u;
                        v_777 = v_776 != 0u;
                        sc_24 = v_777;
                    } else {
                        sc_24 = v_775;
                    }
                    if (sc_24) {
                        cond_29 = v_763;
                    } else {
                        cond_29 = v_770;
                    }
                    cond_28 = cond_29;
                }
                v_778 = SlotAlpha_ret * cond_28;
                RcAct_ret = v_778;
                break;
            }
            v_779 = v_507 == 7u;
            if (v_779) {
                v_780 = SlotAlpha_ret * RcClip_ret;
                v_781 = v_780 + SlotBeta_ret;
                v_782 = max(0.0f, v_781);
                v_783 = min(1.0f, v_782);
                RcAct_ret = v_783;
                break;
            }
            v_784 = v_507 == 8u;
            if (v_784) {
                v_785 = RcClip_ret >= 0.0f;
                if (v_785) {
                    cond_30 = RcClip_ret;
                } else {
                    v_786 = exp(RcClip_ret);
                    v_787 = v_786 - 1.0f;
                    v_788 = SlotAlpha_ret * v_787;
                    cond_30 = v_788;
                }
                RcAct_ret = cond_30;
                break;
            }
            v_789 = v_507 == 9u;
            if (v_789) {
                v_790 = abs(RcClip_ret);
                v_791 = 1.0f + v_790;
                v_792 = RcClip_ret / v_791;
                RcAct_ret = v_792;
                break;
            }
            v_793 = max(RcClip_ret, 0.0f);
            v_794 = abs(RcClip_ret);
            v_795 = -v_794;
            v_796 = exp(v_795);
            v_797 = 1.0f + v_796;
            v_798 = log(v_797);
            v_799 = v_793 + v_798;
            RcAct_ret = v_799;
            break;
        }
        v_800 = v_426 * 4u;
        v_801 = v_800 >> 2u;
        v_802 = as_type<uint>(RcAct_ret);
        RS.data[v_801] = v_802;
    } else {
        if (v_8) {
            v_803 = v_429 * 4u;
            v_804 = v_803 >> 2u;
            v_805 = RS.data[v_804];
            v_806 = as_type<float>(v_805);
            v_807 = v & 32u;
            v_808 = v_807 != 0u;
            if (v_808) {
                v_809 = rp.po;
                v_810 = v_29 * 3u;
                v_811 = v_810 * v_14;
                v_812 = v_809 + v_811;
                v_813 = v_812 + v_393;
                while (true) {
                    v_814 = v_5 == 1u;
                    if (v_814) {
                        sc_25 = v_814;
                    } else {
                        v_815 = v_5 == 2u;
                        sc_25 = v_815;
                    }
                    if (sc_25) {
                        TSize_ret_6 = 2u;
                        break;
                    }
                    v_816 = v_5 == 6u;
                    if (v_816) {
                        sc_26 = v_816;
                    } else {
                        v_817 = v_5 == 7u;
                        sc_26 = v_817;
                    }
                    if (sc_26) {
                        TSize_ret_6 = 1u;
                        break;
                    }
                    v_818 = v_5 == 5u;
                    if (v_818) {
                        TSize_ret_6 = 8u;
                        break;
                    }
                    TSize_ret_6 = 4u;
                    break;
                }
                while (true) {
                    v_819 = TSize_ret_6 == 4u;
                    if (v_819) {
                        v_820 = v_813 * 4u;
                        v_821 = v_820 >> 2u;
                        v_822 = RP.data[v_821];
                        LoadBits_ret_6 = v_822;
                        break;
                    }
                    v_823 = TSize_ret_6 == 2u;
                    if (v_823) {
                        v_824 = v_813 >> 1u;
                        v_825 = v_824 * 4u;
                        v_826 = v_825 >> 2u;
                        v_827 = RP.data[v_826];
                        v_828 = v_813 & 1u;
                        v_829 = v_828 * 16u;
                        v_830 = v_829 & 31u;
                        v_831 = v_827 >> ((v_830 & 31u));
                        v_832 = v_831 & 65535u;
                        LoadBits_ret_6 = v_832;
                        break;
                    }
                    v_833 = v_813 >> 2u;
                    v_834 = v_833 * 4u;
                    v_835 = v_834 >> 2u;
                    v_836 = RP.data[v_835];
                    v_837 = v_813 & 3u;
                    v_838 = v_837 * 8u;
                    v_839 = v_838 & 31u;
                    v_840 = v_836 >> ((v_839 & 31u));
                    v_841 = v_840 & 255u;
                    LoadBits_ret_6 = v_841;
                    break;
                }
                while (true) {
                    if (v_814) {
                        while (true) {
                            v_842 = LoadBits_ret_6 & 32768u;
                            v_843 = v_842 << 16u;
                            v_844 = LoadBits_ret_6 >> 10u;
                            v_845 = v_844 & 31u;
                            v_846 = LoadBits_ret_6 & 1023u;
                            v_847 = v_845 == 31u;
                            if (v_847) {
                                v_848 = v_843 | 2139095040u;
                                v_849 = v_846 << 13u;
                                v_850 = v_848 | v_849;
                                v_851 = as_type<float>(v_850);
                                HalfToFloat_ret_6 = v_851;
                                break;
                            }
                            v_852 = v_845 == 0u;
                            if (v_852) {
                                v_853 = v_846 == 0u;
                                if (v_853) {
                                    v_854 = as_type<float>(v_843);
                                    HalfToFloat_ret_6 = v_854;
                                    break;
                                }
                                v_855 = float(v_846);
                                v_856 = v_855 * (5.9604645e-08f);
                                v_857 = as_type<uint>(v_856);
                                v_858 = v_857 | v_843;
                                v_859 = as_type<float>(v_858);
                                HalfToFloat_ret_6 = v_859;
                                break;
                            }
                            v_860 = v_845 + 112u;
                            v_861 = v_860 << 23u;
                            v_862 = v_843 | v_861;
                            v_863 = v_846 << 13u;
                            v_864 = v_862 | v_863;
                            v_865 = as_type<float>(v_864);
                            HalfToFloat_ret_6 = v_865;
                            break;
                        }
                        BitsToFloat_ret_6 = HalfToFloat_ret_6;
                        break;
                    }
                    v_866 = v_5 == 2u;
                    if (v_866) {
                        v_867 = LoadBits_ret_6 << 16u;
                        v_868 = as_type<float>(v_867);
                        BitsToFloat_ret_6 = v_868;
                        break;
                    }
                    v_869 = as_type<float>(LoadBits_ret_6);
                    BitsToFloat_ret_6 = v_869;
                    break;
                }
                v_870 = v_812 + v_14;
                v_871 = v_870 + v_393;
                while (true) {
                    if (v_814) {
                        sc_27 = v_814;
                    } else {
                        v_872 = v_5 == 2u;
                        sc_27 = v_872;
                    }
                    if (sc_27) {
                        TSize_ret_7 = 2u;
                        break;
                    }
                    v_873 = v_5 == 6u;
                    if (v_873) {
                        sc_28 = v_873;
                    } else {
                        v_874 = v_5 == 7u;
                        sc_28 = v_874;
                    }
                    if (sc_28) {
                        TSize_ret_7 = 1u;
                        break;
                    }
                    v_875 = v_5 == 5u;
                    if (v_875) {
                        TSize_ret_7 = 8u;
                        break;
                    }
                    TSize_ret_7 = 4u;
                    break;
                }
                while (true) {
                    v_876 = TSize_ret_7 == 4u;
                    if (v_876) {
                        v_877 = v_871 * 4u;
                        v_878 = v_877 >> 2u;
                        v_879 = RP.data[v_878];
                        LoadBits_ret_7 = v_879;
                        break;
                    }
                    v_880 = TSize_ret_7 == 2u;
                    if (v_880) {
                        v_881 = v_871 >> 1u;
                        v_882 = v_881 * 4u;
                        v_883 = v_882 >> 2u;
                        v_884 = RP.data[v_883];
                        v_885 = v_871 & 1u;
                        v_886 = v_885 * 16u;
                        v_887 = v_886 & 31u;
                        v_888 = v_884 >> ((v_887 & 31u));
                        v_889 = v_888 & 65535u;
                        LoadBits_ret_7 = v_889;
                        break;
                    }
                    v_890 = v_871 >> 2u;
                    v_891 = v_890 * 4u;
                    v_892 = v_891 >> 2u;
                    v_893 = RP.data[v_892];
                    v_894 = v_871 & 3u;
                    v_895 = v_894 * 8u;
                    v_896 = v_895 & 31u;
                    v_897 = v_893 >> ((v_896 & 31u));
                    v_898 = v_897 & 255u;
                    LoadBits_ret_7 = v_898;
                    break;
                }
                while (true) {
                    if (v_814) {
                        while (true) {
                            v_899 = LoadBits_ret_7 & 32768u;
                            v_900 = v_899 << 16u;
                            v_901 = LoadBits_ret_7 >> 10u;
                            v_902 = v_901 & 31u;
                            v_903 = LoadBits_ret_7 & 1023u;
                            v_904 = v_902 == 31u;
                            if (v_904) {
                                v_905 = v_900 | 2139095040u;
                                v_906 = v_903 << 13u;
                                v_907 = v_905 | v_906;
                                v_908 = as_type<float>(v_907);
                                HalfToFloat_ret_7 = v_908;
                                break;
                            }
                            v_909 = v_902 == 0u;
                            if (v_909) {
                                v_910 = v_903 == 0u;
                                if (v_910) {
                                    v_911 = as_type<float>(v_900);
                                    HalfToFloat_ret_7 = v_911;
                                    break;
                                }
                                v_912 = float(v_903);
                                v_913 = v_912 * (5.9604645e-08f);
                                v_914 = as_type<uint>(v_913);
                                v_915 = v_914 | v_900;
                                v_916 = as_type<float>(v_915);
                                HalfToFloat_ret_7 = v_916;
                                break;
                            }
                            v_917 = v_902 + 112u;
                            v_918 = v_917 << 23u;
                            v_919 = v_900 | v_918;
                            v_920 = v_903 << 13u;
                            v_921 = v_919 | v_920;
                            v_922 = as_type<float>(v_921);
                            HalfToFloat_ret_7 = v_922;
                            break;
                        }
                        BitsToFloat_ret_7 = HalfToFloat_ret_7;
                        break;
                    }
                    v_923 = v_5 == 2u;
                    if (v_923) {
                        v_924 = LoadBits_ret_7 << 16u;
                        v_925 = as_type<float>(v_924);
                        BitsToFloat_ret_7 = v_925;
                        break;
                    }
                    v_926 = as_type<float>(LoadBits_ret_7);
                    BitsToFloat_ret_7 = v_926;
                    break;
                }
                v_927 = 2u * v_14;
                v_928 = v_812 + v_927;
                v_929 = v_928 + v_393;
                while (true) {
                    if (v_814) {
                        sc_29 = v_814;
                    } else {
                        v_930 = v_5 == 2u;
                        sc_29 = v_930;
                    }
                    if (sc_29) {
                        TSize_ret_8 = 2u;
                        break;
                    }
                    v_931 = v_5 == 6u;
                    if (v_931) {
                        sc_30 = v_931;
                    } else {
                        v_932 = v_5 == 7u;
                        sc_30 = v_932;
                    }
                    if (sc_30) {
                        TSize_ret_8 = 1u;
                        break;
                    }
                    v_933 = v_5 == 5u;
                    if (v_933) {
                        TSize_ret_8 = 8u;
                        break;
                    }
                    TSize_ret_8 = 4u;
                    break;
                }
                while (true) {
                    v_934 = TSize_ret_8 == 4u;
                    if (v_934) {
                        v_935 = v_929 * 4u;
                        v_936 = v_935 >> 2u;
                        v_937 = RP.data[v_936];
                        LoadBits_ret_8 = v_937;
                        break;
                    }
                    v_938 = TSize_ret_8 == 2u;
                    if (v_938) {
                        v_939 = v_929 >> 1u;
                        v_940 = v_939 * 4u;
                        v_941 = v_940 >> 2u;
                        v_942 = RP.data[v_941];
                        v_943 = v_929 & 1u;
                        v_944 = v_943 * 16u;
                        v_945 = v_944 & 31u;
                        v_946 = v_942 >> ((v_945 & 31u));
                        v_947 = v_946 & 65535u;
                        LoadBits_ret_8 = v_947;
                        break;
                    }
                    v_948 = v_929 >> 2u;
                    v_949 = v_948 * 4u;
                    v_950 = v_949 >> 2u;
                    v_951 = RP.data[v_950];
                    v_952 = v_929 & 3u;
                    v_953 = v_952 * 8u;
                    v_954 = v_953 & 31u;
                    v_955 = v_951 >> ((v_954 & 31u));
                    v_956 = v_955 & 255u;
                    LoadBits_ret_8 = v_956;
                    break;
                }
                while (true) {
                    if (v_814) {
                        while (true) {
                            v_957 = LoadBits_ret_8 & 32768u;
                            v_958 = v_957 << 16u;
                            v_959 = LoadBits_ret_8 >> 10u;
                            v_960 = v_959 & 31u;
                            v_961 = LoadBits_ret_8 & 1023u;
                            v_962 = v_960 == 31u;
                            if (v_962) {
                                v_963 = v_958 | 2139095040u;
                                v_964 = v_961 << 13u;
                                v_965 = v_963 | v_964;
                                v_966 = as_type<float>(v_965);
                                HalfToFloat_ret_8 = v_966;
                                break;
                            }
                            v_967 = v_960 == 0u;
                            if (v_967) {
                                v_968 = v_961 == 0u;
                                if (v_968) {
                                    v_969 = as_type<float>(v_958);
                                    HalfToFloat_ret_8 = v_969;
                                    break;
                                }
                                v_970 = float(v_961);
                                v_971 = v_970 * (5.9604645e-08f);
                                v_972 = as_type<uint>(v_971);
                                v_973 = v_972 | v_958;
                                v_974 = as_type<float>(v_973);
                                HalfToFloat_ret_8 = v_974;
                                break;
                            }
                            v_975 = v_960 + 112u;
                            v_976 = v_975 << 23u;
                            v_977 = v_958 | v_976;
                            v_978 = v_961 << 13u;
                            v_979 = v_977 | v_978;
                            v_980 = as_type<float>(v_979);
                            HalfToFloat_ret_8 = v_980;
                            break;
                        }
                        BitsToFloat_ret_8 = HalfToFloat_ret_8;
                        break;
                    }
                    v_981 = v_5 == 2u;
                    if (v_981) {
                        v_982 = LoadBits_ret_8 << 16u;
                        v_983 = as_type<float>(v_982);
                        BitsToFloat_ret_8 = v_983;
                        break;
                    }
                    v_984 = as_type<float>(LoadBits_ret_8);
                    BitsToFloat_ret_8 = v_984;
                    break;
                }
                pi = BitsToFloat_ret_6;
                po = BitsToFloat_ret_7;
                pf = BitsToFloat_ret_8;
            } else {
                pi = 0.0f;
                po = 0.0f;
                pf = 0.0f;
            }
            v_985 = pi * v_806;
            v_986 = pre[0];
            v_987 = v_986 + v_985;
            v_988 = rp.clip;
            while (true) {
                v_989 = v_988 > 0.0f;
                if (v_989) {
                    v_990 = as_type<uint>(v_987);
                    v_991 = v_990 & 2139095040u;
                    v_992 = v_991 == 2139095040u;
                    if (v_992) {
                        v_993 = v_990 & 8388607u;
                        v_994 = v_993 != 0u;
                        sc_31 = v_994;
                    } else {
                        sc_31 = v_992;
                    }
                    v_995 = !sc_31;
                    sc_32 = v_995;
                } else {
                    sc_32 = v_989;
                }
                if (sc_32) {
                    v_996 = -v_988;
                    v_997 = max(v_987, v_996);
                    v_998 = min(v_997, v_988);
                    RcClip_ret_1 = v_998;
                    break;
                }
                RcClip_ret_1 = v_987;
                break;
            }
            while (true) {
                v_999 = v_507 == 0u;
                if (v_999) {
                    v_1000 = -RcClip_ret_1;
                    v_1001 = exp(v_1000);
                    v_1002 = 1.0f + v_1001;
                    v_1003 = 1.0f / v_1002;
                    RcAct_ret_1 = v_1003;
                    break;
                }
                v_1004 = v_507 == 1u;
                if (v_1004) {
                    v_1005 = abs(RcClip_ret_1);
                    v_1006 = min(v_1005, 20.0f);
                    v_1007 = ((-2.0f)) * v_1006;
                    v_1008 = exp(v_1007);
                    v_1009 = 1.0f - v_1008;
                    v_1010 = 1.0f + v_1008;
                    v_1011 = v_1009 / v_1010;
                    v_1012 = RcClip_ret_1 < 0.0f;
                    if (v_1012) {
                        v_1013 = -v_1011;
                        cond_31 = v_1013;
                    } else {
                        v_1014 = as_type<uint>(RcClip_ret_1);
                        v_1015 = v_1014 & 2139095040u;
                        v_1016 = v_1015 == 2139095040u;
                        if (v_1016) {
                            v_1017 = v_1014 & 8388607u;
                            v_1018 = v_1017 != 0u;
                            sc_33 = v_1018;
                        } else {
                            sc_33 = v_1016;
                        }
                        if (sc_33) {
                            cond_32 = RcClip_ret_1;
                        } else {
                            cond_32 = v_1011;
                        }
                        cond_31 = cond_32;
                    }
                    RcAct_ret_1 = cond_31;
                    break;
                }
                v_1019 = v_507 == 2u;
                if (v_1019) {
                    v_1020 = as_type<uint>(RcClip_ret_1);
                    v_1021 = v_1020 & 2139095040u;
                    v_1022 = v_1021 == 2139095040u;
                    if (v_1022) {
                        v_1023 = v_1020 & 8388607u;
                        v_1024 = v_1023 != 0u;
                        sc_34 = v_1024;
                    } else {
                        sc_34 = v_1022;
                    }
                    if (sc_34) {
                        cond_33 = RcClip_ret_1;
                    } else {
                        v_1025 = max(RcClip_ret_1, 0.0f);
                        cond_33 = v_1025;
                    }
                    RcAct_ret_1 = cond_33;
                    break;
                }
                v_1026 = v_507 == 3u;
                if (v_1026) {
                    v_1027 = SlotAlpha_ret * RcClip_ret_1;
                    v_1028 = v_1027 + SlotBeta_ret;
                    RcAct_ret_1 = v_1028;
                    break;
                }
                v_1029 = v_507 == 4u;
                if (v_1029) {
                    v_1030 = SlotAlpha_ret * RcClip_ret_1;
                    v_1031 = RcClip_ret_1 < 0.0f;
                    if (v_1031) {
                        cond_34 = v_1030;
                    } else {
                        cond_34 = RcClip_ret_1;
                    }
                    RcAct_ret_1 = cond_34;
                    break;
                }
                v_1032 = v_507 == 5u;
                if (v_1032) {
                    v_1033 = RcClip_ret_1 > SlotAlpha_ret;
                    if (v_1033) {
                        cond_35 = RcClip_ret_1;
                    } else {
                        cond_35 = 0.0f;
                    }
                    RcAct_ret_1 = cond_35;
                    break;
                }
                v_1034 = v_507 == 6u;
                if (v_1034) {
                    v_1035 = SlotBeta_ret * RcClip_ret_1;
                    v_1036 = abs(v_1035);
                    v_1037 = min(v_1036, 20.0f);
                    v_1038 = ((-2.0f)) * v_1037;
                    v_1039 = exp(v_1038);
                    v_1040 = 1.0f - v_1039;
                    v_1041 = 1.0f + v_1039;
                    v_1042 = v_1040 / v_1041;
                    v_1043 = v_1035 < 0.0f;
                    if (v_1043) {
                        v_1044 = -v_1042;
                        cond_36 = v_1044;
                    } else {
                        v_1045 = as_type<uint>(v_1035);
                        v_1046 = v_1045 & 2139095040u;
                        v_1047 = v_1046 == 2139095040u;
                        if (v_1047) {
                            v_1048 = v_1045 & 8388607u;
                            v_1049 = v_1048 != 0u;
                            sc_35 = v_1049;
                        } else {
                            sc_35 = v_1047;
                        }
                        if (sc_35) {
                            cond_37 = v_1035;
                        } else {
                            cond_37 = v_1042;
                        }
                        cond_36 = cond_37;
                    }
                    v_1050 = SlotAlpha_ret * cond_36;
                    RcAct_ret_1 = v_1050;
                    break;
                }
                v_1051 = v_507 == 7u;
                if (v_1051) {
                    v_1052 = SlotAlpha_ret * RcClip_ret_1;
                    v_1053 = v_1052 + SlotBeta_ret;
                    v_1054 = max(0.0f, v_1053);
                    v_1055 = min(1.0f, v_1054);
                    RcAct_ret_1 = v_1055;
                    break;
                }
                v_1056 = v_507 == 8u;
                if (v_1056) {
                    v_1057 = RcClip_ret_1 >= 0.0f;
                    if (v_1057) {
                        cond_38 = RcClip_ret_1;
                    } else {
                        v_1058 = exp(RcClip_ret_1);
                        v_1059 = v_1058 - 1.0f;
                        v_1060 = SlotAlpha_ret * v_1059;
                        cond_38 = v_1060;
                    }
                    RcAct_ret_1 = cond_38;
                    break;
                }
                v_1061 = v_507 == 9u;
                if (v_1061) {
                    v_1062 = abs(RcClip_ret_1);
                    v_1063 = 1.0f + v_1062;
                    v_1064 = RcClip_ret_1 / v_1063;
                    RcAct_ret_1 = v_1064;
                    break;
                }
                v_1065 = max(RcClip_ret_1, 0.0f);
                v_1066 = abs(RcClip_ret_1);
                v_1067 = -v_1066;
                v_1068 = exp(v_1067);
                v_1069 = 1.0f + v_1068;
                v_1070 = log(v_1069);
                v_1071 = v_1065 + v_1070;
                RcAct_ret_1 = v_1071;
                break;
            }
            v_1072 = 1.0f - RcAct_ret_1;
            v_1073 = v & 8u;
            v_1074 = v_1073 == 0u;
            if (v_1074) {
                v_1075 = pf * v_806;
                v_1076 = pre[2];
                v_1077 = v_1076 + v_1075;
                while (true) {
                    if (v_989) {
                        v_1078 = as_type<uint>(v_1077);
                        v_1079 = v_1078 & 2139095040u;
                        v_1080 = v_1079 == 2139095040u;
                        if (v_1080) {
                            v_1081 = v_1078 & 8388607u;
                            v_1082 = v_1081 != 0u;
                            sc_36 = v_1082;
                        } else {
                            sc_36 = v_1080;
                        }
                        v_1083 = !sc_36;
                        sc_37 = v_1083;
                    } else {
                        sc_37 = v_989;
                    }
                    if (sc_37) {
                        v_1084 = -v_988;
                        v_1085 = max(v_1077, v_1084);
                        v_1086 = min(v_1085, v_988);
                        RcClip_ret_2 = v_1086;
                        break;
                    }
                    RcClip_ret_2 = v_1077;
                    break;
                }
                while (true) {
                    if (v_999) {
                        v_1087 = -RcClip_ret_2;
                        v_1088 = exp(v_1087);
                        v_1089 = 1.0f + v_1088;
                        v_1090 = 1.0f / v_1089;
                        RcAct_ret_2 = v_1090;
                        break;
                    }
                    v_1091 = v_507 == 1u;
                    if (v_1091) {
                        v_1092 = abs(RcClip_ret_2);
                        v_1093 = min(v_1092, 20.0f);
                        v_1094 = ((-2.0f)) * v_1093;
                        v_1095 = exp(v_1094);
                        v_1096 = 1.0f - v_1095;
                        v_1097 = 1.0f + v_1095;
                        v_1098 = v_1096 / v_1097;
                        v_1099 = RcClip_ret_2 < 0.0f;
                        if (v_1099) {
                            v_1100 = -v_1098;
                            cond_39 = v_1100;
                        } else {
                            v_1101 = as_type<uint>(RcClip_ret_2);
                            v_1102 = v_1101 & 2139095040u;
                            v_1103 = v_1102 == 2139095040u;
                            if (v_1103) {
                                v_1104 = v_1101 & 8388607u;
                                v_1105 = v_1104 != 0u;
                                sc_38 = v_1105;
                            } else {
                                sc_38 = v_1103;
                            }
                            if (sc_38) {
                                cond_40 = RcClip_ret_2;
                            } else {
                                cond_40 = v_1098;
                            }
                            cond_39 = cond_40;
                        }
                        RcAct_ret_2 = cond_39;
                        break;
                    }
                    v_1106 = v_507 == 2u;
                    if (v_1106) {
                        v_1107 = as_type<uint>(RcClip_ret_2);
                        v_1108 = v_1107 & 2139095040u;
                        v_1109 = v_1108 == 2139095040u;
                        if (v_1109) {
                            v_1110 = v_1107 & 8388607u;
                            v_1111 = v_1110 != 0u;
                            sc_39 = v_1111;
                        } else {
                            sc_39 = v_1109;
                        }
                        if (sc_39) {
                            cond_41 = RcClip_ret_2;
                        } else {
                            v_1112 = max(RcClip_ret_2, 0.0f);
                            cond_41 = v_1112;
                        }
                        RcAct_ret_2 = cond_41;
                        break;
                    }
                    v_1113 = v_507 == 3u;
                    if (v_1113) {
                        v_1114 = SlotAlpha_ret * RcClip_ret_2;
                        v_1115 = v_1114 + SlotBeta_ret;
                        RcAct_ret_2 = v_1115;
                        break;
                    }
                    v_1116 = v_507 == 4u;
                    if (v_1116) {
                        v_1117 = SlotAlpha_ret * RcClip_ret_2;
                        v_1118 = RcClip_ret_2 < 0.0f;
                        if (v_1118) {
                            cond_42 = v_1117;
                        } else {
                            cond_42 = RcClip_ret_2;
                        }
                        RcAct_ret_2 = cond_42;
                        break;
                    }
                    v_1119 = v_507 == 5u;
                    if (v_1119) {
                        v_1120 = RcClip_ret_2 > SlotAlpha_ret;
                        if (v_1120) {
                            cond_43 = RcClip_ret_2;
                        } else {
                            cond_43 = 0.0f;
                        }
                        RcAct_ret_2 = cond_43;
                        break;
                    }
                    v_1121 = v_507 == 6u;
                    if (v_1121) {
                        v_1122 = SlotBeta_ret * RcClip_ret_2;
                        v_1123 = abs(v_1122);
                        v_1124 = min(v_1123, 20.0f);
                        v_1125 = ((-2.0f)) * v_1124;
                        v_1126 = exp(v_1125);
                        v_1127 = 1.0f - v_1126;
                        v_1128 = 1.0f + v_1126;
                        v_1129 = v_1127 / v_1128;
                        v_1130 = v_1122 < 0.0f;
                        if (v_1130) {
                            v_1131 = -v_1129;
                            cond_44 = v_1131;
                        } else {
                            v_1132 = as_type<uint>(v_1122);
                            v_1133 = v_1132 & 2139095040u;
                            v_1134 = v_1133 == 2139095040u;
                            if (v_1134) {
                                v_1135 = v_1132 & 8388607u;
                                v_1136 = v_1135 != 0u;
                                sc_40 = v_1136;
                            } else {
                                sc_40 = v_1134;
                            }
                            if (sc_40) {
                                cond_45 = v_1122;
                            } else {
                                cond_45 = v_1129;
                            }
                            cond_44 = cond_45;
                        }
                        v_1137 = SlotAlpha_ret * cond_44;
                        RcAct_ret_2 = v_1137;
                        break;
                    }
                    v_1138 = v_507 == 7u;
                    if (v_1138) {
                        v_1139 = SlotAlpha_ret * RcClip_ret_2;
                        v_1140 = v_1139 + SlotBeta_ret;
                        v_1141 = max(0.0f, v_1140);
                        v_1142 = min(1.0f, v_1141);
                        RcAct_ret_2 = v_1142;
                        break;
                    }
                    v_1143 = v_507 == 8u;
                    if (v_1143) {
                        v_1144 = RcClip_ret_2 >= 0.0f;
                        if (v_1144) {
                            cond_46 = RcClip_ret_2;
                        } else {
                            v_1145 = exp(RcClip_ret_2);
                            v_1146 = v_1145 - 1.0f;
                            v_1147 = SlotAlpha_ret * v_1146;
                            cond_46 = v_1147;
                        }
                        RcAct_ret_2 = cond_46;
                        break;
                    }
                    v_1148 = v_507 == 9u;
                    if (v_1148) {
                        v_1149 = abs(RcClip_ret_2);
                        v_1150 = 1.0f + v_1149;
                        v_1151 = RcClip_ret_2 / v_1150;
                        RcAct_ret_2 = v_1151;
                        break;
                    }
                    v_1152 = max(RcClip_ret_2, 0.0f);
                    v_1153 = abs(RcClip_ret_2);
                    v_1154 = -v_1153;
                    v_1155 = exp(v_1154);
                    v_1156 = 1.0f + v_1155;
                    v_1157 = log(v_1156);
                    v_1158 = v_1152 + v_1157;
                    RcAct_ret_2 = v_1158;
                    break;
                }
                fg = RcAct_ret_2;
            } else {
                fg = v_1072;
            }
            v_1159 = pre[3];
            while (true) {
                if (v_989) {
                    v_1160 = as_type<uint>(v_1159);
                    v_1161 = v_1160 & 2139095040u;
                    v_1162 = v_1161 == 2139095040u;
                    if (v_1162) {
                        v_1163 = v_1160 & 8388607u;
                        v_1164 = v_1163 != 0u;
                        sc_41 = v_1164;
                    } else {
                        sc_41 = v_1162;
                    }
                    v_1165 = !sc_41;
                    sc_42 = v_1165;
                } else {
                    sc_42 = v_989;
                }
                if (sc_42) {
                    v_1166 = -v_988;
                    v_1167 = max(v_1159, v_1166);
                    v_1168 = min(v_1167, v_988);
                    RcClip_ret_3 = v_1168;
                    break;
                }
                RcClip_ret_3 = v_1159;
                break;
            }
            while (true) {
                v_1169 = v_512 == 0u;
                if (v_1169) {
                    v_1170 = -RcClip_ret_3;
                    v_1171 = exp(v_1170);
                    v_1172 = 1.0f + v_1171;
                    v_1173 = 1.0f / v_1172;
                    RcAct_ret_3 = v_1173;
                    break;
                }
                v_1174 = v_512 == 1u;
                if (v_1174) {
                    v_1175 = abs(RcClip_ret_3);
                    v_1176 = min(v_1175, 20.0f);
                    v_1177 = ((-2.0f)) * v_1176;
                    v_1178 = exp(v_1177);
                    v_1179 = 1.0f - v_1178;
                    v_1180 = 1.0f + v_1178;
                    v_1181 = v_1179 / v_1180;
                    v_1182 = RcClip_ret_3 < 0.0f;
                    if (v_1182) {
                        v_1183 = -v_1181;
                        cond_47 = v_1183;
                    } else {
                        v_1184 = as_type<uint>(RcClip_ret_3);
                        v_1185 = v_1184 & 2139095040u;
                        v_1186 = v_1185 == 2139095040u;
                        if (v_1186) {
                            v_1187 = v_1184 & 8388607u;
                            v_1188 = v_1187 != 0u;
                            sc_43 = v_1188;
                        } else {
                            sc_43 = v_1186;
                        }
                        if (sc_43) {
                            cond_48 = RcClip_ret_3;
                        } else {
                            cond_48 = v_1181;
                        }
                        cond_47 = cond_48;
                    }
                    RcAct_ret_3 = cond_47;
                    break;
                }
                v_1189 = v_512 == 2u;
                if (v_1189) {
                    v_1190 = as_type<uint>(RcClip_ret_3);
                    v_1191 = v_1190 & 2139095040u;
                    v_1192 = v_1191 == 2139095040u;
                    if (v_1192) {
                        v_1193 = v_1190 & 8388607u;
                        v_1194 = v_1193 != 0u;
                        sc_44 = v_1194;
                    } else {
                        sc_44 = v_1192;
                    }
                    if (sc_44) {
                        cond_49 = RcClip_ret_3;
                    } else {
                        v_1195 = max(RcClip_ret_3, 0.0f);
                        cond_49 = v_1195;
                    }
                    RcAct_ret_3 = cond_49;
                    break;
                }
                v_1196 = v_512 == 3u;
                if (v_1196) {
                    v_1197 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_1198 = v_1197 + SlotBeta_ret_1;
                    RcAct_ret_3 = v_1198;
                    break;
                }
                v_1199 = v_512 == 4u;
                if (v_1199) {
                    v_1200 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_1201 = RcClip_ret_3 < 0.0f;
                    if (v_1201) {
                        cond_50 = v_1200;
                    } else {
                        cond_50 = RcClip_ret_3;
                    }
                    RcAct_ret_3 = cond_50;
                    break;
                }
                v_1202 = v_512 == 5u;
                if (v_1202) {
                    v_1203 = RcClip_ret_3 > SlotAlpha_ret_1;
                    if (v_1203) {
                        cond_51 = RcClip_ret_3;
                    } else {
                        cond_51 = 0.0f;
                    }
                    RcAct_ret_3 = cond_51;
                    break;
                }
                v_1204 = v_512 == 6u;
                if (v_1204) {
                    v_1205 = SlotBeta_ret_1 * RcClip_ret_3;
                    v_1206 = abs(v_1205);
                    v_1207 = min(v_1206, 20.0f);
                    v_1208 = ((-2.0f)) * v_1207;
                    v_1209 = exp(v_1208);
                    v_1210 = 1.0f - v_1209;
                    v_1211 = 1.0f + v_1209;
                    v_1212 = v_1210 / v_1211;
                    v_1213 = v_1205 < 0.0f;
                    if (v_1213) {
                        v_1214 = -v_1212;
                        cond_52 = v_1214;
                    } else {
                        v_1215 = as_type<uint>(v_1205);
                        v_1216 = v_1215 & 2139095040u;
                        v_1217 = v_1216 == 2139095040u;
                        if (v_1217) {
                            v_1218 = v_1215 & 8388607u;
                            v_1219 = v_1218 != 0u;
                            sc_45 = v_1219;
                        } else {
                            sc_45 = v_1217;
                        }
                        if (sc_45) {
                            cond_53 = v_1205;
                        } else {
                            cond_53 = v_1212;
                        }
                        cond_52 = cond_53;
                    }
                    v_1220 = SlotAlpha_ret_1 * cond_52;
                    RcAct_ret_3 = v_1220;
                    break;
                }
                v_1221 = v_512 == 7u;
                if (v_1221) {
                    v_1222 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_1223 = v_1222 + SlotBeta_ret_1;
                    v_1224 = max(0.0f, v_1223);
                    v_1225 = min(1.0f, v_1224);
                    RcAct_ret_3 = v_1225;
                    break;
                }
                v_1226 = v_512 == 8u;
                if (v_1226) {
                    v_1227 = RcClip_ret_3 >= 0.0f;
                    if (v_1227) {
                        cond_54 = RcClip_ret_3;
                    } else {
                        v_1228 = exp(RcClip_ret_3);
                        v_1229 = v_1228 - 1.0f;
                        v_1230 = SlotAlpha_ret_1 * v_1229;
                        cond_54 = v_1230;
                    }
                    RcAct_ret_3 = cond_54;
                    break;
                }
                v_1231 = v_512 == 9u;
                if (v_1231) {
                    v_1232 = abs(RcClip_ret_3);
                    v_1233 = 1.0f + v_1232;
                    v_1234 = RcClip_ret_3 / v_1233;
                    RcAct_ret_3 = v_1234;
                    break;
                }
                v_1235 = max(RcClip_ret_3, 0.0f);
                v_1236 = abs(RcClip_ret_3);
                v_1237 = -v_1236;
                v_1238 = exp(v_1237);
                v_1239 = 1.0f + v_1238;
                v_1240 = log(v_1239);
                v_1241 = v_1235 + v_1240;
                RcAct_ret_3 = v_1241;
                break;
            }
            v_1242 = fg * v_806;
            v_1243 = RcAct_ret_1 * RcAct_ret_3;
            v_1244 = v_1242 + v_1243;
            v_1245 = po * v_1244;
            v_1246 = pre[1];
            v_1247 = v_1246 + v_1245;
            while (true) {
                if (v_989) {
                    v_1248 = as_type<uint>(v_1247);
                    v_1249 = v_1248 & 2139095040u;
                    v_1250 = v_1249 == 2139095040u;
                    if (v_1250) {
                        v_1251 = v_1248 & 8388607u;
                        v_1252 = v_1251 != 0u;
                        sc_46 = v_1252;
                    } else {
                        sc_46 = v_1250;
                    }
                    v_1253 = !sc_46;
                    sc_47 = v_1253;
                } else {
                    sc_47 = v_989;
                }
                if (sc_47) {
                    v_1254 = -v_988;
                    v_1255 = max(v_1247, v_1254);
                    v_1256 = min(v_1255, v_988);
                    RcClip_ret_4 = v_1256;
                    break;
                }
                RcClip_ret_4 = v_1247;
                break;
            }
            while (true) {
                if (v_999) {
                    v_1257 = -RcClip_ret_4;
                    v_1258 = exp(v_1257);
                    v_1259 = 1.0f + v_1258;
                    v_1260 = 1.0f / v_1259;
                    RcAct_ret_4 = v_1260;
                    break;
                }
                v_1261 = v_507 == 1u;
                if (v_1261) {
                    v_1262 = abs(RcClip_ret_4);
                    v_1263 = min(v_1262, 20.0f);
                    v_1264 = ((-2.0f)) * v_1263;
                    v_1265 = exp(v_1264);
                    v_1266 = 1.0f - v_1265;
                    v_1267 = 1.0f + v_1265;
                    v_1268 = v_1266 / v_1267;
                    v_1269 = RcClip_ret_4 < 0.0f;
                    if (v_1269) {
                        v_1270 = -v_1268;
                        cond_55 = v_1270;
                    } else {
                        v_1271 = as_type<uint>(RcClip_ret_4);
                        v_1272 = v_1271 & 2139095040u;
                        v_1273 = v_1272 == 2139095040u;
                        if (v_1273) {
                            v_1274 = v_1271 & 8388607u;
                            v_1275 = v_1274 != 0u;
                            sc_48 = v_1275;
                        } else {
                            sc_48 = v_1273;
                        }
                        if (sc_48) {
                            cond_56 = RcClip_ret_4;
                        } else {
                            cond_56 = v_1268;
                        }
                        cond_55 = cond_56;
                    }
                    RcAct_ret_4 = cond_55;
                    break;
                }
                v_1276 = v_507 == 2u;
                if (v_1276) {
                    v_1277 = as_type<uint>(RcClip_ret_4);
                    v_1278 = v_1277 & 2139095040u;
                    v_1279 = v_1278 == 2139095040u;
                    if (v_1279) {
                        v_1280 = v_1277 & 8388607u;
                        v_1281 = v_1280 != 0u;
                        sc_49 = v_1281;
                    } else {
                        sc_49 = v_1279;
                    }
                    if (sc_49) {
                        cond_57 = RcClip_ret_4;
                    } else {
                        v_1282 = max(RcClip_ret_4, 0.0f);
                        cond_57 = v_1282;
                    }
                    RcAct_ret_4 = cond_57;
                    break;
                }
                v_1283 = v_507 == 3u;
                if (v_1283) {
                    v_1284 = SlotAlpha_ret * RcClip_ret_4;
                    v_1285 = v_1284 + SlotBeta_ret;
                    RcAct_ret_4 = v_1285;
                    break;
                }
                v_1286 = v_507 == 4u;
                if (v_1286) {
                    v_1287 = SlotAlpha_ret * RcClip_ret_4;
                    v_1288 = RcClip_ret_4 < 0.0f;
                    if (v_1288) {
                        cond_58 = v_1287;
                    } else {
                        cond_58 = RcClip_ret_4;
                    }
                    RcAct_ret_4 = cond_58;
                    break;
                }
                v_1289 = v_507 == 5u;
                if (v_1289) {
                    v_1290 = RcClip_ret_4 > SlotAlpha_ret;
                    if (v_1290) {
                        cond_59 = RcClip_ret_4;
                    } else {
                        cond_59 = 0.0f;
                    }
                    RcAct_ret_4 = cond_59;
                    break;
                }
                v_1291 = v_507 == 6u;
                if (v_1291) {
                    v_1292 = SlotBeta_ret * RcClip_ret_4;
                    v_1293 = abs(v_1292);
                    v_1294 = min(v_1293, 20.0f);
                    v_1295 = ((-2.0f)) * v_1294;
                    v_1296 = exp(v_1295);
                    v_1297 = 1.0f - v_1296;
                    v_1298 = 1.0f + v_1296;
                    v_1299 = v_1297 / v_1298;
                    v_1300 = v_1292 < 0.0f;
                    if (v_1300) {
                        v_1301 = -v_1299;
                        cond_60 = v_1301;
                    } else {
                        v_1302 = as_type<uint>(v_1292);
                        v_1303 = v_1302 & 2139095040u;
                        v_1304 = v_1303 == 2139095040u;
                        if (v_1304) {
                            v_1305 = v_1302 & 8388607u;
                            v_1306 = v_1305 != 0u;
                            sc_50 = v_1306;
                        } else {
                            sc_50 = v_1304;
                        }
                        if (sc_50) {
                            cond_61 = v_1292;
                        } else {
                            cond_61 = v_1299;
                        }
                        cond_60 = cond_61;
                    }
                    v_1307 = SlotAlpha_ret * cond_60;
                    RcAct_ret_4 = v_1307;
                    break;
                }
                v_1308 = v_507 == 7u;
                if (v_1308) {
                    v_1309 = SlotAlpha_ret * RcClip_ret_4;
                    v_1310 = v_1309 + SlotBeta_ret;
                    v_1311 = max(0.0f, v_1310);
                    v_1312 = min(1.0f, v_1311);
                    RcAct_ret_4 = v_1312;
                    break;
                }
                v_1313 = v_507 == 8u;
                if (v_1313) {
                    v_1314 = RcClip_ret_4 >= 0.0f;
                    if (v_1314) {
                        cond_62 = RcClip_ret_4;
                    } else {
                        v_1315 = exp(RcClip_ret_4);
                        v_1316 = v_1315 - 1.0f;
                        v_1317 = SlotAlpha_ret * v_1316;
                        cond_62 = v_1317;
                    }
                    RcAct_ret_4 = cond_62;
                    break;
                }
                v_1318 = v_507 == 9u;
                if (v_1318) {
                    v_1319 = abs(RcClip_ret_4);
                    v_1320 = 1.0f + v_1319;
                    v_1321 = RcClip_ret_4 / v_1320;
                    RcAct_ret_4 = v_1321;
                    break;
                }
                v_1322 = max(RcClip_ret_4, 0.0f);
                v_1323 = abs(RcClip_ret_4);
                v_1324 = -v_1323;
                v_1325 = exp(v_1324);
                v_1326 = 1.0f + v_1325;
                v_1327 = log(v_1326);
                v_1328 = v_1322 + v_1327;
                RcAct_ret_4 = v_1328;
                break;
            }
            while (true) {
                v_1329 = v_517 == 0u;
                if (v_1329) {
                    v_1330 = -v_1244;
                    v_1331 = exp(v_1330);
                    v_1332 = 1.0f + v_1331;
                    v_1333 = 1.0f / v_1332;
                    RcAct_ret_5 = v_1333;
                    break;
                }
                v_1334 = v_517 == 1u;
                if (v_1334) {
                    v_1335 = abs(v_1244);
                    v_1336 = min(v_1335, 20.0f);
                    v_1337 = ((-2.0f)) * v_1336;
                    v_1338 = exp(v_1337);
                    v_1339 = 1.0f - v_1338;
                    v_1340 = 1.0f + v_1338;
                    v_1341 = v_1339 / v_1340;
                    v_1342 = v_1244 < 0.0f;
                    if (v_1342) {
                        v_1343 = -v_1341;
                        cond_63 = v_1343;
                    } else {
                        v_1344 = as_type<uint>(v_1244);
                        v_1345 = v_1344 & 2139095040u;
                        v_1346 = v_1345 == 2139095040u;
                        if (v_1346) {
                            v_1347 = v_1344 & 8388607u;
                            v_1348 = v_1347 != 0u;
                            sc_51 = v_1348;
                        } else {
                            sc_51 = v_1346;
                        }
                        if (sc_51) {
                            cond_64 = v_1244;
                        } else {
                            cond_64 = v_1341;
                        }
                        cond_63 = cond_64;
                    }
                    RcAct_ret_5 = cond_63;
                    break;
                }
                v_1349 = v_517 == 2u;
                if (v_1349) {
                    v_1350 = as_type<uint>(v_1244);
                    v_1351 = v_1350 & 2139095040u;
                    v_1352 = v_1351 == 2139095040u;
                    if (v_1352) {
                        v_1353 = v_1350 & 8388607u;
                        v_1354 = v_1353 != 0u;
                        sc_52 = v_1354;
                    } else {
                        sc_52 = v_1352;
                    }
                    if (sc_52) {
                        cond_65 = v_1244;
                    } else {
                        v_1355 = max(v_1244, 0.0f);
                        cond_65 = v_1355;
                    }
                    RcAct_ret_5 = cond_65;
                    break;
                }
                v_1356 = v_517 == 3u;
                if (v_1356) {
                    v_1357 = SlotAlpha_ret_2 * v_1244;
                    v_1358 = v_1357 + SlotBeta_ret_2;
                    RcAct_ret_5 = v_1358;
                    break;
                }
                v_1359 = v_517 == 4u;
                if (v_1359) {
                    v_1360 = SlotAlpha_ret_2 * v_1244;
                    v_1361 = v_1244 < 0.0f;
                    if (v_1361) {
                        cond_66 = v_1360;
                    } else {
                        cond_66 = v_1244;
                    }
                    RcAct_ret_5 = cond_66;
                    break;
                }
                v_1362 = v_517 == 5u;
                if (v_1362) {
                    v_1363 = v_1244 > SlotAlpha_ret_2;
                    if (v_1363) {
                        cond_67 = v_1244;
                    } else {
                        cond_67 = 0.0f;
                    }
                    RcAct_ret_5 = cond_67;
                    break;
                }
                v_1364 = v_517 == 6u;
                if (v_1364) {
                    v_1365 = SlotBeta_ret_2 * v_1244;
                    v_1366 = abs(v_1365);
                    v_1367 = min(v_1366, 20.0f);
                    v_1368 = ((-2.0f)) * v_1367;
                    v_1369 = exp(v_1368);
                    v_1370 = 1.0f - v_1369;
                    v_1371 = 1.0f + v_1369;
                    v_1372 = v_1370 / v_1371;
                    v_1373 = v_1365 < 0.0f;
                    if (v_1373) {
                        v_1374 = -v_1372;
                        cond_68 = v_1374;
                    } else {
                        v_1375 = as_type<uint>(v_1365);
                        v_1376 = v_1375 & 2139095040u;
                        v_1377 = v_1376 == 2139095040u;
                        if (v_1377) {
                            v_1378 = v_1375 & 8388607u;
                            v_1379 = v_1378 != 0u;
                            sc_53 = v_1379;
                        } else {
                            sc_53 = v_1377;
                        }
                        if (sc_53) {
                            cond_69 = v_1365;
                        } else {
                            cond_69 = v_1372;
                        }
                        cond_68 = cond_69;
                    }
                    v_1380 = SlotAlpha_ret_2 * cond_68;
                    RcAct_ret_5 = v_1380;
                    break;
                }
                v_1381 = v_517 == 7u;
                if (v_1381) {
                    v_1382 = SlotAlpha_ret_2 * v_1244;
                    v_1383 = v_1382 + SlotBeta_ret_2;
                    v_1384 = max(0.0f, v_1383);
                    v_1385 = min(1.0f, v_1384);
                    RcAct_ret_5 = v_1385;
                    break;
                }
                v_1386 = v_517 == 8u;
                if (v_1386) {
                    v_1387 = v_1244 >= 0.0f;
                    if (v_1387) {
                        cond_70 = v_1244;
                    } else {
                        v_1388 = exp(v_1244);
                        v_1389 = v_1388 - 1.0f;
                        v_1390 = SlotAlpha_ret_2 * v_1389;
                        cond_70 = v_1390;
                    }
                    RcAct_ret_5 = cond_70;
                    break;
                }
                v_1391 = v_517 == 9u;
                if (v_1391) {
                    v_1392 = abs(v_1244);
                    v_1393 = 1.0f + v_1392;
                    v_1394 = v_1244 / v_1393;
                    RcAct_ret_5 = v_1394;
                    break;
                }
                v_1395 = max(v_1244, 0.0f);
                v_1396 = abs(v_1244);
                v_1397 = -v_1396;
                v_1398 = exp(v_1397);
                v_1399 = 1.0f + v_1398;
                v_1400 = log(v_1399);
                v_1401 = v_1395 + v_1400;
                RcAct_ret_5 = v_1401;
                break;
            }
            v_1402 = RcAct_ret_4 * RcAct_ret_5;
            v_1403 = as_type<uint>(v_1244);
            RS.data[v_804] = v_1403;
            v_1404 = v_426 * 4u;
            v_1405 = v_1404 >> 2u;
            v_1406 = as_type<uint>(v_1402);
            RS.data[v_1405] = v_1406;
        } else {
            v_1407 = v_3 == 1u;
            if (v_1407) {
                v_1408 = pre[0];
                v_1409 = rp.clip;
                while (true) {
                    v_1410 = v_1409 > 0.0f;
                    if (v_1410) {
                        v_1411 = as_type<uint>(v_1408);
                        v_1412 = v_1411 & 2139095040u;
                        v_1413 = v_1412 == 2139095040u;
                        if (v_1413) {
                            v_1414 = v_1411 & 8388607u;
                            v_1415 = v_1414 != 0u;
                            sc_54 = v_1415;
                        } else {
                            sc_54 = v_1413;
                        }
                        v_1416 = !sc_54;
                        sc_55 = v_1416;
                    } else {
                        sc_55 = v_1410;
                    }
                    if (sc_55) {
                        v_1417 = -v_1409;
                        v_1418 = max(v_1408, v_1417);
                        v_1419 = min(v_1418, v_1409);
                        RcClip_ret_5 = v_1419;
                        break;
                    }
                    RcClip_ret_5 = v_1408;
                    break;
                }
                while (true) {
                    v_1420 = v_507 == 0u;
                    if (v_1420) {
                        v_1421 = -RcClip_ret_5;
                        v_1422 = exp(v_1421);
                        v_1423 = 1.0f + v_1422;
                        v_1424 = 1.0f / v_1423;
                        RcAct_ret_6 = v_1424;
                        break;
                    }
                    v_1425 = v_507 == 1u;
                    if (v_1425) {
                        v_1426 = abs(RcClip_ret_5);
                        v_1427 = min(v_1426, 20.0f);
                        v_1428 = ((-2.0f)) * v_1427;
                        v_1429 = exp(v_1428);
                        v_1430 = 1.0f - v_1429;
                        v_1431 = 1.0f + v_1429;
                        v_1432 = v_1430 / v_1431;
                        v_1433 = RcClip_ret_5 < 0.0f;
                        if (v_1433) {
                            v_1434 = -v_1432;
                            cond_71 = v_1434;
                        } else {
                            v_1435 = as_type<uint>(RcClip_ret_5);
                            v_1436 = v_1435 & 2139095040u;
                            v_1437 = v_1436 == 2139095040u;
                            if (v_1437) {
                                v_1438 = v_1435 & 8388607u;
                                v_1439 = v_1438 != 0u;
                                sc_56 = v_1439;
                            } else {
                                sc_56 = v_1437;
                            }
                            if (sc_56) {
                                cond_72 = RcClip_ret_5;
                            } else {
                                cond_72 = v_1432;
                            }
                            cond_71 = cond_72;
                        }
                        RcAct_ret_6 = cond_71;
                        break;
                    }
                    v_1440 = v_507 == 2u;
                    if (v_1440) {
                        v_1441 = as_type<uint>(RcClip_ret_5);
                        v_1442 = v_1441 & 2139095040u;
                        v_1443 = v_1442 == 2139095040u;
                        if (v_1443) {
                            v_1444 = v_1441 & 8388607u;
                            v_1445 = v_1444 != 0u;
                            sc_57 = v_1445;
                        } else {
                            sc_57 = v_1443;
                        }
                        if (sc_57) {
                            cond_73 = RcClip_ret_5;
                        } else {
                            v_1446 = max(RcClip_ret_5, 0.0f);
                            cond_73 = v_1446;
                        }
                        RcAct_ret_6 = cond_73;
                        break;
                    }
                    v_1447 = v_507 == 3u;
                    if (v_1447) {
                        v_1448 = SlotAlpha_ret * RcClip_ret_5;
                        v_1449 = v_1448 + SlotBeta_ret;
                        RcAct_ret_6 = v_1449;
                        break;
                    }
                    v_1450 = v_507 == 4u;
                    if (v_1450) {
                        v_1451 = SlotAlpha_ret * RcClip_ret_5;
                        v_1452 = RcClip_ret_5 < 0.0f;
                        if (v_1452) {
                            cond_74 = v_1451;
                        } else {
                            cond_74 = RcClip_ret_5;
                        }
                        RcAct_ret_6 = cond_74;
                        break;
                    }
                    v_1453 = v_507 == 5u;
                    if (v_1453) {
                        v_1454 = RcClip_ret_5 > SlotAlpha_ret;
                        if (v_1454) {
                            cond_75 = RcClip_ret_5;
                        } else {
                            cond_75 = 0.0f;
                        }
                        RcAct_ret_6 = cond_75;
                        break;
                    }
                    v_1455 = v_507 == 6u;
                    if (v_1455) {
                        v_1456 = SlotBeta_ret * RcClip_ret_5;
                        v_1457 = abs(v_1456);
                        v_1458 = min(v_1457, 20.0f);
                        v_1459 = ((-2.0f)) * v_1458;
                        v_1460 = exp(v_1459);
                        v_1461 = 1.0f - v_1460;
                        v_1462 = 1.0f + v_1460;
                        v_1463 = v_1461 / v_1462;
                        v_1464 = v_1456 < 0.0f;
                        if (v_1464) {
                            v_1465 = -v_1463;
                            cond_76 = v_1465;
                        } else {
                            v_1466 = as_type<uint>(v_1456);
                            v_1467 = v_1466 & 2139095040u;
                            v_1468 = v_1467 == 2139095040u;
                            if (v_1468) {
                                v_1469 = v_1466 & 8388607u;
                                v_1470 = v_1469 != 0u;
                                sc_58 = v_1470;
                            } else {
                                sc_58 = v_1468;
                            }
                            if (sc_58) {
                                cond_77 = v_1456;
                            } else {
                                cond_77 = v_1463;
                            }
                            cond_76 = cond_77;
                        }
                        v_1471 = SlotAlpha_ret * cond_76;
                        RcAct_ret_6 = v_1471;
                        break;
                    }
                    v_1472 = v_507 == 7u;
                    if (v_1472) {
                        v_1473 = SlotAlpha_ret * RcClip_ret_5;
                        v_1474 = v_1473 + SlotBeta_ret;
                        v_1475 = max(0.0f, v_1474);
                        v_1476 = min(1.0f, v_1475);
                        RcAct_ret_6 = v_1476;
                        break;
                    }
                    v_1477 = v_507 == 8u;
                    if (v_1477) {
                        v_1478 = RcClip_ret_5 >= 0.0f;
                        if (v_1478) {
                            cond_78 = RcClip_ret_5;
                        } else {
                            v_1479 = exp(RcClip_ret_5);
                            v_1480 = v_1479 - 1.0f;
                            v_1481 = SlotAlpha_ret * v_1480;
                            cond_78 = v_1481;
                        }
                        RcAct_ret_6 = cond_78;
                        break;
                    }
                    v_1482 = v_507 == 9u;
                    if (v_1482) {
                        v_1483 = abs(RcClip_ret_5);
                        v_1484 = 1.0f + v_1483;
                        v_1485 = RcClip_ret_5 / v_1484;
                        RcAct_ret_6 = v_1485;
                        break;
                    }
                    v_1486 = max(RcClip_ret_5, 0.0f);
                    v_1487 = abs(RcClip_ret_5);
                    v_1488 = -v_1487;
                    v_1489 = exp(v_1488);
                    v_1490 = 1.0f + v_1489;
                    v_1491 = log(v_1490);
                    v_1492 = v_1486 + v_1491;
                    RcAct_ret_6 = v_1492;
                    break;
                }
                v_1493 = pre[1];
                while (true) {
                    if (v_1410) {
                        v_1494 = as_type<uint>(v_1493);
                        v_1495 = v_1494 & 2139095040u;
                        v_1496 = v_1495 == 2139095040u;
                        if (v_1496) {
                            v_1497 = v_1494 & 8388607u;
                            v_1498 = v_1497 != 0u;
                            sc_59 = v_1498;
                        } else {
                            sc_59 = v_1496;
                        }
                        v_1499 = !sc_59;
                        sc_60 = v_1499;
                    } else {
                        sc_60 = v_1410;
                    }
                    if (sc_60) {
                        v_1500 = -v_1409;
                        v_1501 = max(v_1493, v_1500);
                        v_1502 = min(v_1501, v_1409);
                        RcClip_ret_6 = v_1502;
                        break;
                    }
                    RcClip_ret_6 = v_1493;
                    break;
                }
                while (true) {
                    if (v_1420) {
                        v_1503 = -RcClip_ret_6;
                        v_1504 = exp(v_1503);
                        v_1505 = 1.0f + v_1504;
                        v_1506 = 1.0f / v_1505;
                        RcAct_ret_7 = v_1506;
                        break;
                    }
                    v_1507 = v_507 == 1u;
                    if (v_1507) {
                        v_1508 = abs(RcClip_ret_6);
                        v_1509 = min(v_1508, 20.0f);
                        v_1510 = ((-2.0f)) * v_1509;
                        v_1511 = exp(v_1510);
                        v_1512 = 1.0f - v_1511;
                        v_1513 = 1.0f + v_1511;
                        v_1514 = v_1512 / v_1513;
                        v_1515 = RcClip_ret_6 < 0.0f;
                        if (v_1515) {
                            v_1516 = -v_1514;
                            cond_79 = v_1516;
                        } else {
                            v_1517 = as_type<uint>(RcClip_ret_6);
                            v_1518 = v_1517 & 2139095040u;
                            v_1519 = v_1518 == 2139095040u;
                            if (v_1519) {
                                v_1520 = v_1517 & 8388607u;
                                v_1521 = v_1520 != 0u;
                                sc_61 = v_1521;
                            } else {
                                sc_61 = v_1519;
                            }
                            if (sc_61) {
                                cond_80 = RcClip_ret_6;
                            } else {
                                cond_80 = v_1514;
                            }
                            cond_79 = cond_80;
                        }
                        RcAct_ret_7 = cond_79;
                        break;
                    }
                    v_1522 = v_507 == 2u;
                    if (v_1522) {
                        v_1523 = as_type<uint>(RcClip_ret_6);
                        v_1524 = v_1523 & 2139095040u;
                        v_1525 = v_1524 == 2139095040u;
                        if (v_1525) {
                            v_1526 = v_1523 & 8388607u;
                            v_1527 = v_1526 != 0u;
                            sc_62 = v_1527;
                        } else {
                            sc_62 = v_1525;
                        }
                        if (sc_62) {
                            cond_81 = RcClip_ret_6;
                        } else {
                            v_1528 = max(RcClip_ret_6, 0.0f);
                            cond_81 = v_1528;
                        }
                        RcAct_ret_7 = cond_81;
                        break;
                    }
                    v_1529 = v_507 == 3u;
                    if (v_1529) {
                        v_1530 = SlotAlpha_ret * RcClip_ret_6;
                        v_1531 = v_1530 + SlotBeta_ret;
                        RcAct_ret_7 = v_1531;
                        break;
                    }
                    v_1532 = v_507 == 4u;
                    if (v_1532) {
                        v_1533 = SlotAlpha_ret * RcClip_ret_6;
                        v_1534 = RcClip_ret_6 < 0.0f;
                        if (v_1534) {
                            cond_82 = v_1533;
                        } else {
                            cond_82 = RcClip_ret_6;
                        }
                        RcAct_ret_7 = cond_82;
                        break;
                    }
                    v_1535 = v_507 == 5u;
                    if (v_1535) {
                        v_1536 = RcClip_ret_6 > SlotAlpha_ret;
                        if (v_1536) {
                            cond_83 = RcClip_ret_6;
                        } else {
                            cond_83 = 0.0f;
                        }
                        RcAct_ret_7 = cond_83;
                        break;
                    }
                    v_1537 = v_507 == 6u;
                    if (v_1537) {
                        v_1538 = SlotBeta_ret * RcClip_ret_6;
                        v_1539 = abs(v_1538);
                        v_1540 = min(v_1539, 20.0f);
                        v_1541 = ((-2.0f)) * v_1540;
                        v_1542 = exp(v_1541);
                        v_1543 = 1.0f - v_1542;
                        v_1544 = 1.0f + v_1542;
                        v_1545 = v_1543 / v_1544;
                        v_1546 = v_1538 < 0.0f;
                        if (v_1546) {
                            v_1547 = -v_1545;
                            cond_84 = v_1547;
                        } else {
                            v_1548 = as_type<uint>(v_1538);
                            v_1549 = v_1548 & 2139095040u;
                            v_1550 = v_1549 == 2139095040u;
                            if (v_1550) {
                                v_1551 = v_1548 & 8388607u;
                                v_1552 = v_1551 != 0u;
                                sc_63 = v_1552;
                            } else {
                                sc_63 = v_1550;
                            }
                            if (sc_63) {
                                cond_85 = v_1538;
                            } else {
                                cond_85 = v_1545;
                            }
                            cond_84 = cond_85;
                        }
                        v_1553 = SlotAlpha_ret * cond_84;
                        RcAct_ret_7 = v_1553;
                        break;
                    }
                    v_1554 = v_507 == 7u;
                    if (v_1554) {
                        v_1555 = SlotAlpha_ret * RcClip_ret_6;
                        v_1556 = v_1555 + SlotBeta_ret;
                        v_1557 = max(0.0f, v_1556);
                        v_1558 = min(1.0f, v_1557);
                        RcAct_ret_7 = v_1558;
                        break;
                    }
                    v_1559 = v_507 == 8u;
                    if (v_1559) {
                        v_1560 = RcClip_ret_6 >= 0.0f;
                        if (v_1560) {
                            cond_86 = RcClip_ret_6;
                        } else {
                            v_1561 = exp(RcClip_ret_6);
                            v_1562 = v_1561 - 1.0f;
                            v_1563 = SlotAlpha_ret * v_1562;
                            cond_86 = v_1563;
                        }
                        RcAct_ret_7 = cond_86;
                        break;
                    }
                    v_1564 = v_507 == 9u;
                    if (v_1564) {
                        v_1565 = abs(RcClip_ret_6);
                        v_1566 = 1.0f + v_1565;
                        v_1567 = RcClip_ret_6 / v_1566;
                        RcAct_ret_7 = v_1567;
                        break;
                    }
                    v_1568 = max(RcClip_ret_6, 0.0f);
                    v_1569 = abs(RcClip_ret_6);
                    v_1570 = -v_1569;
                    v_1571 = exp(v_1570);
                    v_1572 = 1.0f + v_1571;
                    v_1573 = log(v_1572);
                    v_1574 = v_1568 + v_1573;
                    RcAct_ret_7 = v_1574;
                    break;
                }
                v_1575 = RcAct_ret_7 * v_441;
                v_1576 = v_433 * 4u;
                v_1577 = v_1576 >> 2u;
                v_1578 = as_type<uint>(RcAct_ret_6);
                RS.data[v_1577] = v_1578;
                v_1579 = v_437 * 4u;
                v_1580 = v_1579 >> 2u;
                v_1581 = as_type<uint>(v_1575);
                RS.data[v_1580] = v_1581;
            } else {
                if (v_53) {
                    v_1582 = v_433 * 4u;
                    v_1583 = v_1582 >> 2u;
                    v_1584 = RS.data[v_1583];
                    v_1585 = as_type<float>(v_1584);
                    v_1586 = pre[0];
                    z = v_1585;
                    cand = v_1586;
                } else {
                    v_1587 = pre[0];
                    v_1588 = rp.clip;
                    while (true) {
                        v_1589 = v_1588 > 0.0f;
                        if (v_1589) {
                            v_1590 = as_type<uint>(v_1587);
                            v_1591 = v_1590 & 2139095040u;
                            v_1592 = v_1591 == 2139095040u;
                            if (v_1592) {
                                v_1593 = v_1590 & 8388607u;
                                v_1594 = v_1593 != 0u;
                                sc_64 = v_1594;
                            } else {
                                sc_64 = v_1592;
                            }
                            v_1595 = !sc_64;
                            sc_65 = v_1595;
                        } else {
                            sc_65 = v_1589;
                        }
                        if (sc_65) {
                            v_1596 = -v_1588;
                            v_1597 = max(v_1587, v_1596);
                            v_1598 = min(v_1597, v_1588);
                            RcClip_ret_7 = v_1598;
                            break;
                        }
                        RcClip_ret_7 = v_1587;
                        break;
                    }
                    while (true) {
                        v_1599 = v_507 == 0u;
                        if (v_1599) {
                            v_1600 = -RcClip_ret_7;
                            v_1601 = exp(v_1600);
                            v_1602 = 1.0f + v_1601;
                            v_1603 = 1.0f / v_1602;
                            RcAct_ret_8 = v_1603;
                            break;
                        }
                        v_1604 = v_507 == 1u;
                        if (v_1604) {
                            v_1605 = abs(RcClip_ret_7);
                            v_1606 = min(v_1605, 20.0f);
                            v_1607 = ((-2.0f)) * v_1606;
                            v_1608 = exp(v_1607);
                            v_1609 = 1.0f - v_1608;
                            v_1610 = 1.0f + v_1608;
                            v_1611 = v_1609 / v_1610;
                            v_1612 = RcClip_ret_7 < 0.0f;
                            if (v_1612) {
                                v_1613 = -v_1611;
                                cond_87 = v_1613;
                            } else {
                                v_1614 = as_type<uint>(RcClip_ret_7);
                                v_1615 = v_1614 & 2139095040u;
                                v_1616 = v_1615 == 2139095040u;
                                if (v_1616) {
                                    v_1617 = v_1614 & 8388607u;
                                    v_1618 = v_1617 != 0u;
                                    sc_66 = v_1618;
                                } else {
                                    sc_66 = v_1616;
                                }
                                if (sc_66) {
                                    cond_88 = RcClip_ret_7;
                                } else {
                                    cond_88 = v_1611;
                                }
                                cond_87 = cond_88;
                            }
                            RcAct_ret_8 = cond_87;
                            break;
                        }
                        v_1619 = v_507 == 2u;
                        if (v_1619) {
                            v_1620 = as_type<uint>(RcClip_ret_7);
                            v_1621 = v_1620 & 2139095040u;
                            v_1622 = v_1621 == 2139095040u;
                            if (v_1622) {
                                v_1623 = v_1620 & 8388607u;
                                v_1624 = v_1623 != 0u;
                                sc_67 = v_1624;
                            } else {
                                sc_67 = v_1622;
                            }
                            if (sc_67) {
                                cond_89 = RcClip_ret_7;
                            } else {
                                v_1625 = max(RcClip_ret_7, 0.0f);
                                cond_89 = v_1625;
                            }
                            RcAct_ret_8 = cond_89;
                            break;
                        }
                        v_1626 = v_507 == 3u;
                        if (v_1626) {
                            v_1627 = SlotAlpha_ret * RcClip_ret_7;
                            v_1628 = v_1627 + SlotBeta_ret;
                            RcAct_ret_8 = v_1628;
                            break;
                        }
                        v_1629 = v_507 == 4u;
                        if (v_1629) {
                            v_1630 = SlotAlpha_ret * RcClip_ret_7;
                            v_1631 = RcClip_ret_7 < 0.0f;
                            if (v_1631) {
                                cond_90 = v_1630;
                            } else {
                                cond_90 = RcClip_ret_7;
                            }
                            RcAct_ret_8 = cond_90;
                            break;
                        }
                        v_1632 = v_507 == 5u;
                        if (v_1632) {
                            v_1633 = RcClip_ret_7 > SlotAlpha_ret;
                            if (v_1633) {
                                cond_91 = RcClip_ret_7;
                            } else {
                                cond_91 = 0.0f;
                            }
                            RcAct_ret_8 = cond_91;
                            break;
                        }
                        v_1634 = v_507 == 6u;
                        if (v_1634) {
                            v_1635 = SlotBeta_ret * RcClip_ret_7;
                            v_1636 = abs(v_1635);
                            v_1637 = min(v_1636, 20.0f);
                            v_1638 = ((-2.0f)) * v_1637;
                            v_1639 = exp(v_1638);
                            v_1640 = 1.0f - v_1639;
                            v_1641 = 1.0f + v_1639;
                            v_1642 = v_1640 / v_1641;
                            v_1643 = v_1635 < 0.0f;
                            if (v_1643) {
                                v_1644 = -v_1642;
                                cond_92 = v_1644;
                            } else {
                                v_1645 = as_type<uint>(v_1635);
                                v_1646 = v_1645 & 2139095040u;
                                v_1647 = v_1646 == 2139095040u;
                                if (v_1647) {
                                    v_1648 = v_1645 & 8388607u;
                                    v_1649 = v_1648 != 0u;
                                    sc_68 = v_1649;
                                } else {
                                    sc_68 = v_1647;
                                }
                                if (sc_68) {
                                    cond_93 = v_1635;
                                } else {
                                    cond_93 = v_1642;
                                }
                                cond_92 = cond_93;
                            }
                            v_1650 = SlotAlpha_ret * cond_92;
                            RcAct_ret_8 = v_1650;
                            break;
                        }
                        v_1651 = v_507 == 7u;
                        if (v_1651) {
                            v_1652 = SlotAlpha_ret * RcClip_ret_7;
                            v_1653 = v_1652 + SlotBeta_ret;
                            v_1654 = max(0.0f, v_1653);
                            v_1655 = min(1.0f, v_1654);
                            RcAct_ret_8 = v_1655;
                            break;
                        }
                        v_1656 = v_507 == 8u;
                        if (v_1656) {
                            v_1657 = RcClip_ret_7 >= 0.0f;
                            if (v_1657) {
                                cond_94 = RcClip_ret_7;
                            } else {
                                v_1658 = exp(RcClip_ret_7);
                                v_1659 = v_1658 - 1.0f;
                                v_1660 = SlotAlpha_ret * v_1659;
                                cond_94 = v_1660;
                            }
                            RcAct_ret_8 = cond_94;
                            break;
                        }
                        v_1661 = v_507 == 9u;
                        if (v_1661) {
                            v_1662 = abs(RcClip_ret_7);
                            v_1663 = 1.0f + v_1662;
                            v_1664 = RcClip_ret_7 / v_1663;
                            RcAct_ret_8 = v_1664;
                            break;
                        }
                        v_1665 = max(RcClip_ret_7, 0.0f);
                        v_1666 = abs(RcClip_ret_7);
                        v_1667 = -v_1666;
                        v_1668 = exp(v_1667);
                        v_1669 = 1.0f + v_1668;
                        v_1670 = log(v_1669);
                        v_1671 = v_1665 + v_1670;
                        RcAct_ret_8 = v_1671;
                        break;
                    }
                    v_1672 = pre[1];
                    while (true) {
                        if (v_1589) {
                            v_1673 = as_type<uint>(v_1672);
                            v_1674 = v_1673 & 2139095040u;
                            v_1675 = v_1674 == 2139095040u;
                            if (v_1675) {
                                v_1676 = v_1673 & 8388607u;
                                v_1677 = v_1676 != 0u;
                                sc_69 = v_1677;
                            } else {
                                sc_69 = v_1675;
                            }
                            v_1678 = !sc_69;
                            sc_70 = v_1678;
                        } else {
                            sc_70 = v_1589;
                        }
                        if (sc_70) {
                            v_1679 = -v_1588;
                            v_1680 = max(v_1672, v_1679);
                            v_1681 = min(v_1680, v_1588);
                            RcClip_ret_8 = v_1681;
                            break;
                        }
                        RcClip_ret_8 = v_1672;
                        break;
                    }
                    while (true) {
                        if (v_1599) {
                            v_1682 = -RcClip_ret_8;
                            v_1683 = exp(v_1682);
                            v_1684 = 1.0f + v_1683;
                            v_1685 = 1.0f / v_1684;
                            RcAct_ret_9 = v_1685;
                            break;
                        }
                        v_1686 = v_507 == 1u;
                        if (v_1686) {
                            v_1687 = abs(RcClip_ret_8);
                            v_1688 = min(v_1687, 20.0f);
                            v_1689 = ((-2.0f)) * v_1688;
                            v_1690 = exp(v_1689);
                            v_1691 = 1.0f - v_1690;
                            v_1692 = 1.0f + v_1690;
                            v_1693 = v_1691 / v_1692;
                            v_1694 = RcClip_ret_8 < 0.0f;
                            if (v_1694) {
                                v_1695 = -v_1693;
                                cond_95 = v_1695;
                            } else {
                                v_1696 = as_type<uint>(RcClip_ret_8);
                                v_1697 = v_1696 & 2139095040u;
                                v_1698 = v_1697 == 2139095040u;
                                if (v_1698) {
                                    v_1699 = v_1696 & 8388607u;
                                    v_1700 = v_1699 != 0u;
                                    sc_71 = v_1700;
                                } else {
                                    sc_71 = v_1698;
                                }
                                if (sc_71) {
                                    cond_96 = RcClip_ret_8;
                                } else {
                                    cond_96 = v_1693;
                                }
                                cond_95 = cond_96;
                            }
                            RcAct_ret_9 = cond_95;
                            break;
                        }
                        v_1701 = v_507 == 2u;
                        if (v_1701) {
                            v_1702 = as_type<uint>(RcClip_ret_8);
                            v_1703 = v_1702 & 2139095040u;
                            v_1704 = v_1703 == 2139095040u;
                            if (v_1704) {
                                v_1705 = v_1702 & 8388607u;
                                v_1706 = v_1705 != 0u;
                                sc_72 = v_1706;
                            } else {
                                sc_72 = v_1704;
                            }
                            if (sc_72) {
                                cond_97 = RcClip_ret_8;
                            } else {
                                v_1707 = max(RcClip_ret_8, 0.0f);
                                cond_97 = v_1707;
                            }
                            RcAct_ret_9 = cond_97;
                            break;
                        }
                        v_1708 = v_507 == 3u;
                        if (v_1708) {
                            v_1709 = SlotAlpha_ret * RcClip_ret_8;
                            v_1710 = v_1709 + SlotBeta_ret;
                            RcAct_ret_9 = v_1710;
                            break;
                        }
                        v_1711 = v_507 == 4u;
                        if (v_1711) {
                            v_1712 = SlotAlpha_ret * RcClip_ret_8;
                            v_1713 = RcClip_ret_8 < 0.0f;
                            if (v_1713) {
                                cond_98 = v_1712;
                            } else {
                                cond_98 = RcClip_ret_8;
                            }
                            RcAct_ret_9 = cond_98;
                            break;
                        }
                        v_1714 = v_507 == 5u;
                        if (v_1714) {
                            v_1715 = RcClip_ret_8 > SlotAlpha_ret;
                            if (v_1715) {
                                cond_99 = RcClip_ret_8;
                            } else {
                                cond_99 = 0.0f;
                            }
                            RcAct_ret_9 = cond_99;
                            break;
                        }
                        v_1716 = v_507 == 6u;
                        if (v_1716) {
                            v_1717 = SlotBeta_ret * RcClip_ret_8;
                            v_1718 = abs(v_1717);
                            v_1719 = min(v_1718, 20.0f);
                            v_1720 = ((-2.0f)) * v_1719;
                            v_1721 = exp(v_1720);
                            v_1722 = 1.0f - v_1721;
                            v_1723 = 1.0f + v_1721;
                            v_1724 = v_1722 / v_1723;
                            v_1725 = v_1717 < 0.0f;
                            if (v_1725) {
                                v_1726 = -v_1724;
                                cond_100 = v_1726;
                            } else {
                                v_1727 = as_type<uint>(v_1717);
                                v_1728 = v_1727 & 2139095040u;
                                v_1729 = v_1728 == 2139095040u;
                                if (v_1729) {
                                    v_1730 = v_1727 & 8388607u;
                                    v_1731 = v_1730 != 0u;
                                    sc_73 = v_1731;
                                } else {
                                    sc_73 = v_1729;
                                }
                                if (sc_73) {
                                    cond_101 = v_1717;
                                } else {
                                    cond_101 = v_1724;
                                }
                                cond_100 = cond_101;
                            }
                            v_1732 = SlotAlpha_ret * cond_100;
                            RcAct_ret_9 = v_1732;
                            break;
                        }
                        v_1733 = v_507 == 7u;
                        if (v_1733) {
                            v_1734 = SlotAlpha_ret * RcClip_ret_8;
                            v_1735 = v_1734 + SlotBeta_ret;
                            v_1736 = max(0.0f, v_1735);
                            v_1737 = min(1.0f, v_1736);
                            RcAct_ret_9 = v_1737;
                            break;
                        }
                        v_1738 = v_507 == 8u;
                        if (v_1738) {
                            v_1739 = RcClip_ret_8 >= 0.0f;
                            if (v_1739) {
                                cond_102 = RcClip_ret_8;
                            } else {
                                v_1740 = exp(RcClip_ret_8);
                                v_1741 = v_1740 - 1.0f;
                                v_1742 = SlotAlpha_ret * v_1741;
                                cond_102 = v_1742;
                            }
                            RcAct_ret_9 = cond_102;
                            break;
                        }
                        v_1743 = v_507 == 9u;
                        if (v_1743) {
                            v_1744 = abs(RcClip_ret_8);
                            v_1745 = 1.0f + v_1744;
                            v_1746 = RcClip_ret_8 / v_1745;
                            RcAct_ret_9 = v_1746;
                            break;
                        }
                        v_1747 = max(RcClip_ret_8, 0.0f);
                        v_1748 = abs(RcClip_ret_8);
                        v_1749 = -v_1748;
                        v_1750 = exp(v_1749);
                        v_1751 = 1.0f + v_1750;
                        v_1752 = log(v_1751);
                        v_1753 = v_1747 + v_1752;
                        RcAct_ret_9 = v_1753;
                        break;
                    }
                    v_1754 = 2u * v_14;
                    v_1755 = v_464 + v_1754;
                    v_1756 = v_1755 + v_393;
                    v_1757 = v_1756 * 4u;
                    v_1758 = v_1757 >> 2u;
                    v_1759 = RX.data[v_1758];
                    v_1760 = as_type<float>(v_1759);
                    if (v_466) {
                        v_1761 = v_471 + v_1754;
                        v_1762 = v_1761 + v_393;
                        while (true) {
                            v_1763 = v_5 == 1u;
                            if (v_1763) {
                                sc_74 = v_1763;
                            } else {
                                v_1764 = v_5 == 2u;
                                sc_74 = v_1764;
                            }
                            if (sc_74) {
                                TSize_ret_9 = 2u;
                                break;
                            }
                            v_1765 = v_5 == 6u;
                            if (v_1765) {
                                sc_75 = v_1765;
                            } else {
                                v_1766 = v_5 == 7u;
                                sc_75 = v_1766;
                            }
                            if (sc_75) {
                                TSize_ret_9 = 1u;
                                break;
                            }
                            v_1767 = v_5 == 5u;
                            if (v_1767) {
                                TSize_ret_9 = 8u;
                                break;
                            }
                            TSize_ret_9 = 4u;
                            break;
                        }
                        while (true) {
                            v_1768 = TSize_ret_9 == 4u;
                            if (v_1768) {
                                v_1769 = v_1762 * 4u;
                                v_1770 = v_1769 >> 2u;
                                v_1771 = RB.data[v_1770];
                                LoadBits_ret_9 = v_1771;
                                break;
                            }
                            v_1772 = TSize_ret_9 == 2u;
                            if (v_1772) {
                                v_1773 = v_1762 >> 1u;
                                v_1774 = v_1773 * 4u;
                                v_1775 = v_1774 >> 2u;
                                v_1776 = RB.data[v_1775];
                                v_1777 = v_1762 & 1u;
                                v_1778 = v_1777 * 16u;
                                v_1779 = v_1778 & 31u;
                                v_1780 = v_1776 >> ((v_1779 & 31u));
                                v_1781 = v_1780 & 65535u;
                                LoadBits_ret_9 = v_1781;
                                break;
                            }
                            v_1782 = v_1762 >> 2u;
                            v_1783 = v_1782 * 4u;
                            v_1784 = v_1783 >> 2u;
                            v_1785 = RB.data[v_1784];
                            v_1786 = v_1762 & 3u;
                            v_1787 = v_1786 * 8u;
                            v_1788 = v_1787 & 31u;
                            v_1789 = v_1785 >> ((v_1788 & 31u));
                            v_1790 = v_1789 & 255u;
                            LoadBits_ret_9 = v_1790;
                            break;
                        }
                        while (true) {
                            if (v_1763) {
                                while (true) {
                                    v_1791 = LoadBits_ret_9 & 32768u;
                                    v_1792 = v_1791 << 16u;
                                    v_1793 = LoadBits_ret_9 >> 10u;
                                    v_1794 = v_1793 & 31u;
                                    v_1795 = LoadBits_ret_9 & 1023u;
                                    v_1796 = v_1794 == 31u;
                                    if (v_1796) {
                                        v_1797 = v_1792 | 2139095040u;
                                        v_1798 = v_1795 << 13u;
                                        v_1799 = v_1797 | v_1798;
                                        v_1800 = as_type<float>(v_1799);
                                        HalfToFloat_ret_9 = v_1800;
                                        break;
                                    }
                                    v_1801 = v_1794 == 0u;
                                    if (v_1801) {
                                        v_1802 = v_1795 == 0u;
                                        if (v_1802) {
                                            v_1803 = as_type<float>(v_1792);
                                            HalfToFloat_ret_9 = v_1803;
                                            break;
                                        }
                                        v_1804 = float(v_1795);
                                        v_1805 = v_1804 * (5.9604645e-08f);
                                        v_1806 = as_type<uint>(v_1805);
                                        v_1807 = v_1806 | v_1792;
                                        v_1808 = as_type<float>(v_1807);
                                        HalfToFloat_ret_9 = v_1808;
                                        break;
                                    }
                                    v_1809 = v_1794 + 112u;
                                    v_1810 = v_1809 << 23u;
                                    v_1811 = v_1792 | v_1810;
                                    v_1812 = v_1795 << 13u;
                                    v_1813 = v_1811 | v_1812;
                                    v_1814 = as_type<float>(v_1813);
                                    HalfToFloat_ret_9 = v_1814;
                                    break;
                                }
                                BitsToFloat_ret_9 = HalfToFloat_ret_9;
                                break;
                            }
                            v_1815 = v_5 == 2u;
                            if (v_1815) {
                                v_1816 = LoadBits_ret_9 << 16u;
                                v_1817 = as_type<float>(v_1816);
                                BitsToFloat_ret_9 = v_1817;
                                break;
                            }
                            v_1818 = as_type<float>(LoadBits_ret_9);
                            BitsToFloat_ret_9 = v_1818;
                            break;
                        }
                        v_1819 = cond_3 * v_14;
                        v_1820 = v_471 + v_1819;
                        v_1821 = v_1820 + v_1754;
                        v_1822 = v_1821 + v_393;
                        while (true) {
                            if (v_1763) {
                                sc_76 = v_1763;
                            } else {
                                v_1823 = v_5 == 2u;
                                sc_76 = v_1823;
                            }
                            if (sc_76) {
                                TSize_ret_10 = 2u;
                                break;
                            }
                            v_1824 = v_5 == 6u;
                            if (v_1824) {
                                sc_77 = v_1824;
                            } else {
                                v_1825 = v_5 == 7u;
                                sc_77 = v_1825;
                            }
                            if (sc_77) {
                                TSize_ret_10 = 1u;
                                break;
                            }
                            v_1826 = v_5 == 5u;
                            if (v_1826) {
                                TSize_ret_10 = 8u;
                                break;
                            }
                            TSize_ret_10 = 4u;
                            break;
                        }
                        while (true) {
                            v_1827 = TSize_ret_10 == 4u;
                            if (v_1827) {
                                v_1828 = v_1822 * 4u;
                                v_1829 = v_1828 >> 2u;
                                v_1830 = RB.data[v_1829];
                                LoadBits_ret_10 = v_1830;
                                break;
                            }
                            v_1831 = TSize_ret_10 == 2u;
                            if (v_1831) {
                                v_1832 = v_1822 >> 1u;
                                v_1833 = v_1832 * 4u;
                                v_1834 = v_1833 >> 2u;
                                v_1835 = RB.data[v_1834];
                                v_1836 = v_1822 & 1u;
                                v_1837 = v_1836 * 16u;
                                v_1838 = v_1837 & 31u;
                                v_1839 = v_1835 >> ((v_1838 & 31u));
                                v_1840 = v_1839 & 65535u;
                                LoadBits_ret_10 = v_1840;
                                break;
                            }
                            v_1841 = v_1822 >> 2u;
                            v_1842 = v_1841 * 4u;
                            v_1843 = v_1842 >> 2u;
                            v_1844 = RB.data[v_1843];
                            v_1845 = v_1822 & 3u;
                            v_1846 = v_1845 * 8u;
                            v_1847 = v_1846 & 31u;
                            v_1848 = v_1844 >> ((v_1847 & 31u));
                            v_1849 = v_1848 & 255u;
                            LoadBits_ret_10 = v_1849;
                            break;
                        }
                        while (true) {
                            if (v_1763) {
                                while (true) {
                                    v_1850 = LoadBits_ret_10 & 32768u;
                                    v_1851 = v_1850 << 16u;
                                    v_1852 = LoadBits_ret_10 >> 10u;
                                    v_1853 = v_1852 & 31u;
                                    v_1854 = LoadBits_ret_10 & 1023u;
                                    v_1855 = v_1853 == 31u;
                                    if (v_1855) {
                                        v_1856 = v_1851 | 2139095040u;
                                        v_1857 = v_1854 << 13u;
                                        v_1858 = v_1856 | v_1857;
                                        v_1859 = as_type<float>(v_1858);
                                        HalfToFloat_ret_10 = v_1859;
                                        break;
                                    }
                                    v_1860 = v_1853 == 0u;
                                    if (v_1860) {
                                        v_1861 = v_1854 == 0u;
                                        if (v_1861) {
                                            v_1862 = as_type<float>(v_1851);
                                            HalfToFloat_ret_10 = v_1862;
                                            break;
                                        }
                                        v_1863 = float(v_1854);
                                        v_1864 = v_1863 * (5.9604645e-08f);
                                        v_1865 = as_type<uint>(v_1864);
                                        v_1866 = v_1865 | v_1851;
                                        v_1867 = as_type<float>(v_1866);
                                        HalfToFloat_ret_10 = v_1867;
                                        break;
                                    }
                                    v_1868 = v_1853 + 112u;
                                    v_1869 = v_1868 << 23u;
                                    v_1870 = v_1851 | v_1869;
                                    v_1871 = v_1854 << 13u;
                                    v_1872 = v_1870 | v_1871;
                                    v_1873 = as_type<float>(v_1872);
                                    HalfToFloat_ret_10 = v_1873;
                                    break;
                                }
                                BitsToFloat_ret_10 = HalfToFloat_ret_10;
                                break;
                            }
                            v_1874 = v_5 == 2u;
                            if (v_1874) {
                                v_1875 = LoadBits_ret_10 << 16u;
                                v_1876 = as_type<float>(v_1875);
                                BitsToFloat_ret_10 = v_1876;
                                break;
                            }
                            v_1877 = as_type<float>(LoadBits_ret_10);
                            BitsToFloat_ret_10 = v_1877;
                            break;
                        }
                        wbh = BitsToFloat_ret_9;
                        rbh = BitsToFloat_ret_10;
                    } else {
                        wbh = 0.0f;
                        rbh = 0.0f;
                    }
                    v_1878 = rec[2];
                    v_1879 = v_1878 + rbh;
                    v_1880 = RcAct_ret_9 * v_1879;
                    v_1881 = v_1760 + v_1880;
                    v_1882 = v_1881 + wbh;
                    z = RcAct_ret_8;
                    cand = v_1882;
                }
                v_1883 = rp.clip;
                while (true) {
                    v_1884 = v_1883 > 0.0f;
                    if (v_1884) {
                        v_1885 = as_type<uint>(cand);
                        v_1886 = v_1885 & 2139095040u;
                        v_1887 = v_1886 == 2139095040u;
                        if (v_1887) {
                            v_1888 = v_1885 & 8388607u;
                            v_1889 = v_1888 != 0u;
                            sc_78 = v_1889;
                        } else {
                            sc_78 = v_1887;
                        }
                        v_1890 = !sc_78;
                        sc_79 = v_1890;
                    } else {
                        sc_79 = v_1884;
                    }
                    if (sc_79) {
                        v_1891 = -v_1883;
                        v_1892 = max(cand, v_1891);
                        v_1893 = min(v_1892, v_1883);
                        RcClip_ret_9 = v_1893;
                        break;
                    }
                    RcClip_ret_9 = cand;
                    break;
                }
                while (true) {
                    v_1894 = v_512 == 0u;
                    if (v_1894) {
                        v_1895 = -RcClip_ret_9;
                        v_1896 = exp(v_1895);
                        v_1897 = 1.0f + v_1896;
                        v_1898 = 1.0f / v_1897;
                        RcAct_ret_10 = v_1898;
                        break;
                    }
                    v_1899 = v_512 == 1u;
                    if (v_1899) {
                        v_1900 = abs(RcClip_ret_9);
                        v_1901 = min(v_1900, 20.0f);
                        v_1902 = ((-2.0f)) * v_1901;
                        v_1903 = exp(v_1902);
                        v_1904 = 1.0f - v_1903;
                        v_1905 = 1.0f + v_1903;
                        v_1906 = v_1904 / v_1905;
                        v_1907 = RcClip_ret_9 < 0.0f;
                        if (v_1907) {
                            v_1908 = -v_1906;
                            cond_103 = v_1908;
                        } else {
                            v_1909 = as_type<uint>(RcClip_ret_9);
                            v_1910 = v_1909 & 2139095040u;
                            v_1911 = v_1910 == 2139095040u;
                            if (v_1911) {
                                v_1912 = v_1909 & 8388607u;
                                v_1913 = v_1912 != 0u;
                                sc_80 = v_1913;
                            } else {
                                sc_80 = v_1911;
                            }
                            if (sc_80) {
                                cond_104 = RcClip_ret_9;
                            } else {
                                cond_104 = v_1906;
                            }
                            cond_103 = cond_104;
                        }
                        RcAct_ret_10 = cond_103;
                        break;
                    }
                    v_1914 = v_512 == 2u;
                    if (v_1914) {
                        v_1915 = as_type<uint>(RcClip_ret_9);
                        v_1916 = v_1915 & 2139095040u;
                        v_1917 = v_1916 == 2139095040u;
                        if (v_1917) {
                            v_1918 = v_1915 & 8388607u;
                            v_1919 = v_1918 != 0u;
                            sc_81 = v_1919;
                        } else {
                            sc_81 = v_1917;
                        }
                        if (sc_81) {
                            cond_105 = RcClip_ret_9;
                        } else {
                            v_1920 = max(RcClip_ret_9, 0.0f);
                            cond_105 = v_1920;
                        }
                        RcAct_ret_10 = cond_105;
                        break;
                    }
                    v_1921 = v_512 == 3u;
                    if (v_1921) {
                        v_1922 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1923 = v_1922 + SlotBeta_ret_1;
                        RcAct_ret_10 = v_1923;
                        break;
                    }
                    v_1924 = v_512 == 4u;
                    if (v_1924) {
                        v_1925 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1926 = RcClip_ret_9 < 0.0f;
                        if (v_1926) {
                            cond_106 = v_1925;
                        } else {
                            cond_106 = RcClip_ret_9;
                        }
                        RcAct_ret_10 = cond_106;
                        break;
                    }
                    v_1927 = v_512 == 5u;
                    if (v_1927) {
                        v_1928 = RcClip_ret_9 > SlotAlpha_ret_1;
                        if (v_1928) {
                            cond_107 = RcClip_ret_9;
                        } else {
                            cond_107 = 0.0f;
                        }
                        RcAct_ret_10 = cond_107;
                        break;
                    }
                    v_1929 = v_512 == 6u;
                    if (v_1929) {
                        v_1930 = SlotBeta_ret_1 * RcClip_ret_9;
                        v_1931 = abs(v_1930);
                        v_1932 = min(v_1931, 20.0f);
                        v_1933 = ((-2.0f)) * v_1932;
                        v_1934 = exp(v_1933);
                        v_1935 = 1.0f - v_1934;
                        v_1936 = 1.0f + v_1934;
                        v_1937 = v_1935 / v_1936;
                        v_1938 = v_1930 < 0.0f;
                        if (v_1938) {
                            v_1939 = -v_1937;
                            cond_108 = v_1939;
                        } else {
                            v_1940 = as_type<uint>(v_1930);
                            v_1941 = v_1940 & 2139095040u;
                            v_1942 = v_1941 == 2139095040u;
                            if (v_1942) {
                                v_1943 = v_1940 & 8388607u;
                                v_1944 = v_1943 != 0u;
                                sc_82 = v_1944;
                            } else {
                                sc_82 = v_1942;
                            }
                            if (sc_82) {
                                cond_109 = v_1930;
                            } else {
                                cond_109 = v_1937;
                            }
                            cond_108 = cond_109;
                        }
                        v_1945 = SlotAlpha_ret_1 * cond_108;
                        RcAct_ret_10 = v_1945;
                        break;
                    }
                    v_1946 = v_512 == 7u;
                    if (v_1946) {
                        v_1947 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1948 = v_1947 + SlotBeta_ret_1;
                        v_1949 = max(0.0f, v_1948);
                        v_1950 = min(1.0f, v_1949);
                        RcAct_ret_10 = v_1950;
                        break;
                    }
                    v_1951 = v_512 == 8u;
                    if (v_1951) {
                        v_1952 = RcClip_ret_9 >= 0.0f;
                        if (v_1952) {
                            cond_110 = RcClip_ret_9;
                        } else {
                            v_1953 = exp(RcClip_ret_9);
                            v_1954 = v_1953 - 1.0f;
                            v_1955 = SlotAlpha_ret_1 * v_1954;
                            cond_110 = v_1955;
                        }
                        RcAct_ret_10 = cond_110;
                        break;
                    }
                    v_1956 = v_512 == 9u;
                    if (v_1956) {
                        v_1957 = abs(RcClip_ret_9);
                        v_1958 = 1.0f + v_1957;
                        v_1959 = RcClip_ret_9 / v_1958;
                        RcAct_ret_10 = v_1959;
                        break;
                    }
                    v_1960 = max(RcClip_ret_9, 0.0f);
                    v_1961 = abs(RcClip_ret_9);
                    v_1962 = -v_1961;
                    v_1963 = exp(v_1962);
                    v_1964 = 1.0f + v_1963;
                    v_1965 = log(v_1964);
                    v_1966 = v_1960 + v_1965;
                    RcAct_ret_10 = v_1966;
                    break;
                }
                v_1967 = 1.0f - z;
                v_1968 = v_1967 * RcAct_ret_10;
                v_1969 = z * v_441;
                v_1970 = v_1968 + v_1969;
                v_1971 = v_426 * 4u;
                v_1972 = v_1971 >> 2u;
                v_1973 = as_type<uint>(v_1970);
                RS.data[v_1972] = v_1973;
            }
        }
    }
    return;
}

kernel void RcStep(
    constant RcParams_mem& rp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RR [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& RP [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& RL [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& RX [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& RS [[buffer(6)]],
    uint3 RcStep_gid_in [[threadgroup_position_in_grid]],
    uint3 RcStep_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 2048> sums;
    thread uint3 RcStep_gid = uint3(RcStep_gid_in);
    thread uint3 RcStep_tid = uint3(RcStep_tid_in);
    array<float, 80> v_1974;
    uint3 v_1975;
    uint3 v_1976;
    v_1974 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1974;
    v_1975 = RcStep_gid;
    v_1976 = RcStep_tid;
    RcStep_1(v_1975, v_1976, rp, RR, RB, RP, RL, RX, RS, sums);
    return;
}

