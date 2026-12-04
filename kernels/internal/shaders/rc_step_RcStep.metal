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
    float acc0;
    float acc1;
    float acc2;
    float acc3;
    float acc4;
    float acc5;
    float acc6;
    float acc7;
    uint k;
    bool v_58;
    uint v_59;
    bool v_60;
    bool sc_3;
    bool v_61;
    uint TSize_ret;
    bool v_62;
    bool sc_4;
    bool v_63;
    bool v_64;
    bool v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint LoadBits_ret;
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
    uint v_92;
    bool v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    float v_97;
    float HalfToFloat_ret;
    bool v_98;
    bool v_99;
    float v_100;
    float v_101;
    float v_102;
    uint v_103;
    uint v_104;
    float v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    float v_111;
    float BitsToFloat_ret;
    bool v_112;
    uint v_113;
    float v_114;
    float v_115;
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
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    float v_131;
    float v_132;
    float v_133;
    float acc0_1;
    uint v_134;
    bool v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    float v_142;
    float v_143;
    float v_144;
    float acc1_1;
    uint v_145;
    bool v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    float v_153;
    float v_154;
    float v_155;
    float acc2_1;
    uint v_156;
    bool v_157;
    uint v_158;
    uint v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    uint v_163;
    float v_164;
    float v_165;
    float v_166;
    float acc3_1;
    uint v_167;
    bool v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    float v_175;
    float v_176;
    float v_177;
    float acc4_1;
    uint v_178;
    bool v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    float v_186;
    float v_187;
    float v_188;
    float acc5_1;
    uint v_189;
    bool v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    float v_197;
    float v_198;
    float v_199;
    float acc6_1;
    uint v_200;
    bool v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    float v_208;
    float v_209;
    float v_210;
    float acc7_1;
    uint v_211;
    float acc0_2;
    float acc1_2;
    float acc2_2;
    float acc3_2;
    float acc4_2;
    float acc5_2;
    float acc6_2;
    float acc7_2;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    bool v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    bool v_227;
    bool sc_5;
    bool v_228;
    uint v_229;
    uint v_230;
    bool v_231;
    uint v_232;
    uint v_233;
    uint v_234;
    uint v_235;
    uint v_236;
    int v_237;
    int v_238;
    int v_239;
    uint v_240;
    uint len;
    uint v_241;
    uint v_242;
    bool v_243;
    uint cond_7;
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
    uint v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    float v_272;
    bool v_273;
    bool v_274;
    bool v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    bool v_279;
    bool sc_6;
    bool v_280;
    bool sc_7;
    uint v_281;
    uint v_282;
    uint cond_8;
    uint v_283;
    bool v_284;
    uint v_285;
    uint v_286;
    uint cond_9;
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
    bool v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    uint v_301;
    uint v_302;
    uint gi;
    bool v_303;
    bool v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    float v_310;
    uint v_311;
    float v_312;
    uint v_313;
    float v_314;
    uint v_315;
    float v_316;
    uint v_317;
    float v_318;
    uint v_319;
    float v_320;
    uint v_321;
    float v_322;
    uint v_323;
    float v_324;
    float v_325;
    float v_326;
    float v_327;
    float v_328;
    float v_329;
    float v_330;
    float v_331;
    float v_332;
    uint t;
    uint v_333;
    bool sc_8;
    uint cond_10;
    uint v_334;
    uint v_335;
    uint v_336;
    uint v_337;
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
    bool v_349;
    float v_350;
    float SlotAlpha_ret;
    bool v_351;
    float v_352;
    bool v_353;
    float v_354;
    bool v_355;
    float v_356;
    bool v_357;
    float v_358;
    float v_359;
    float v_360;
    float SlotBeta_ret;
    bool v_361;
    float v_362;
    bool v_363;
    float v_364;
    bool v_365;
    float v_366;
    bool v_367;
    float v_368;
    float v_369;
    bool v_370;
    float v_371;
    float SlotAlpha_ret_1;
    bool v_372;
    float v_373;
    bool v_374;
    float v_375;
    bool v_376;
    float v_377;
    bool v_378;
    float v_379;
    float v_380;
    float v_381;
    float SlotBeta_ret_1;
    bool v_382;
    float v_383;
    bool v_384;
    float v_385;
    bool v_386;
    float v_387;
    bool v_388;
    float v_389;
    float v_390;
    bool v_391;
    float v_392;
    float SlotAlpha_ret_2;
    bool v_393;
    float v_394;
    bool v_395;
    float v_396;
    bool v_397;
    float v_398;
    bool v_399;
    float v_400;
    float v_401;
    float v_402;
    float SlotBeta_ret_2;
    bool v_403;
    float v_404;
    bool v_405;
    float v_406;
    bool v_407;
    float v_408;
    bool v_409;
    float v_410;
    float v_411;
    uint gi_1;
    bool v_412;
    bool v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    uint v_417;
    uint v_418;
    uint v_419;
    uint v_420;
    float v_421;
    uint v_422;
    uint v_423;
    bool v_424;
    bool sc_9;
    bool v_425;
    uint TSize_ret_1;
    bool v_426;
    bool sc_10;
    bool v_427;
    bool v_428;
    bool v_429;
    uint v_430;
    uint v_431;
    uint v_432;
    uint LoadBits_ret_1;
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
    bool v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    float v_461;
    float HalfToFloat_ret_1;
    bool v_462;
    bool v_463;
    float v_464;
    float v_465;
    float v_466;
    uint v_467;
    uint v_468;
    float v_469;
    uint v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    uint v_474;
    float v_475;
    float BitsToFloat_ret_1;
    bool v_476;
    uint v_477;
    float v_478;
    float v_479;
    uint v_480;
    uint v_481;
    uint v_482;
    uint v_483;
    bool sc_11;
    bool v_484;
    uint TSize_ret_2;
    bool v_485;
    bool sc_12;
    bool v_486;
    bool v_487;
    bool v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint LoadBits_ret_2;
    bool v_492;
    uint v_493;
    uint v_494;
    uint v_495;
    uint v_496;
    uint v_497;
    uint v_498;
    uint v_499;
    uint v_500;
    uint v_501;
    uint v_502;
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
    bool v_516;
    uint v_517;
    uint v_518;
    uint v_519;
    float v_520;
    float HalfToFloat_ret_2;
    bool v_521;
    bool v_522;
    float v_523;
    float v_524;
    float v_525;
    uint v_526;
    uint v_527;
    float v_528;
    uint v_529;
    uint v_530;
    uint v_531;
    uint v_532;
    uint v_533;
    float v_534;
    float BitsToFloat_ret_2;
    bool v_535;
    uint v_536;
    float v_537;
    float v_538;
    float wb;
    float rb;
    uint t_1;
    float v_539;
    float v_540;
    float v_541;
    float v_542;
    float v_543;
    uint t_2;
    uint v_544;
    bool v_545;
    float v_546;
    float v_547;
    bool v_548;
    uint v_549;
    uint v_550;
    bool v_551;
    uint v_552;
    bool v_553;
    bool sc_13;
    bool v_554;
    bool sc_14;
    float v_555;
    float v_556;
    float v_557;
    float RcClip_ret;
    bool v_558;
    float v_559;
    float v_560;
    float v_561;
    float v_562;
    float RcAct_ret;
    bool v_563;
    float v_564;
    float v_565;
    float v_566;
    float v_567;
    float v_568;
    float v_569;
    float v_570;
    bool v_571;
    float v_572;
    float cond_11;
    uint v_573;
    uint v_574;
    bool v_575;
    uint v_576;
    bool v_577;
    bool sc_15;
    float cond_12;
    bool v_578;
    uint v_579;
    uint v_580;
    bool v_581;
    uint v_582;
    bool v_583;
    bool sc_16;
    float cond_13;
    float v_584;
    bool v_585;
    float v_586;
    float v_587;
    bool v_588;
    float v_589;
    bool v_590;
    float cond_14;
    bool v_591;
    bool v_592;
    float cond_15;
    bool v_593;
    float v_594;
    float v_595;
    float v_596;
    float v_597;
    float v_598;
    float v_599;
    float v_600;
    float v_601;
    bool v_602;
    float v_603;
    float cond_16;
    uint v_604;
    uint v_605;
    bool v_606;
    uint v_607;
    bool v_608;
    bool sc_17;
    float cond_17;
    float v_609;
    bool v_610;
    float v_611;
    float v_612;
    float v_613;
    float v_614;
    bool v_615;
    bool v_616;
    float cond_18;
    float v_617;
    float v_618;
    float v_619;
    bool v_620;
    float v_621;
    float v_622;
    float v_623;
    float v_624;
    float v_625;
    float v_626;
    float v_627;
    float v_628;
    float v_629;
    float v_630;
    uint v_631;
    uint v_632;
    uint v_633;
    uint v_634;
    uint v_635;
    uint v_636;
    float v_637;
    uint v_638;
    bool v_639;
    uint v_640;
    uint v_641;
    uint v_642;
    uint v_643;
    uint v_644;
    bool v_645;
    bool sc_18;
    bool v_646;
    uint TSize_ret_3;
    bool v_647;
    bool sc_19;
    bool v_648;
    bool v_649;
    bool v_650;
    uint v_651;
    uint v_652;
    uint v_653;
    uint LoadBits_ret_3;
    bool v_654;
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
    uint v_671;
    uint v_672;
    uint v_673;
    uint v_674;
    uint v_675;
    uint v_676;
    uint v_677;
    bool v_678;
    uint v_679;
    uint v_680;
    uint v_681;
    float v_682;
    float HalfToFloat_ret_3;
    bool v_683;
    bool v_684;
    float v_685;
    float v_686;
    float v_687;
    uint v_688;
    uint v_689;
    float v_690;
    uint v_691;
    uint v_692;
    uint v_693;
    uint v_694;
    uint v_695;
    float v_696;
    float BitsToFloat_ret_3;
    bool v_697;
    uint v_698;
    float v_699;
    float v_700;
    uint v_701;
    uint v_702;
    bool sc_20;
    bool v_703;
    uint TSize_ret_4;
    bool v_704;
    bool sc_21;
    bool v_705;
    bool v_706;
    bool v_707;
    uint v_708;
    uint v_709;
    uint v_710;
    uint LoadBits_ret_4;
    bool v_711;
    uint v_712;
    uint v_713;
    uint v_714;
    uint v_715;
    uint v_716;
    uint v_717;
    uint v_718;
    uint v_719;
    uint v_720;
    uint v_721;
    uint v_722;
    uint v_723;
    uint v_724;
    uint v_725;
    uint v_726;
    uint v_727;
    uint v_728;
    uint v_729;
    uint v_730;
    uint v_731;
    uint v_732;
    uint v_733;
    uint v_734;
    bool v_735;
    uint v_736;
    uint v_737;
    uint v_738;
    float v_739;
    float HalfToFloat_ret_4;
    bool v_740;
    bool v_741;
    float v_742;
    float v_743;
    float v_744;
    uint v_745;
    uint v_746;
    float v_747;
    uint v_748;
    uint v_749;
    uint v_750;
    uint v_751;
    uint v_752;
    float v_753;
    float BitsToFloat_ret_4;
    bool v_754;
    uint v_755;
    float v_756;
    float v_757;
    uint v_758;
    uint v_759;
    uint v_760;
    bool sc_22;
    bool v_761;
    uint TSize_ret_5;
    bool v_762;
    bool sc_23;
    bool v_763;
    bool v_764;
    bool v_765;
    uint v_766;
    uint v_767;
    uint v_768;
    uint LoadBits_ret_5;
    bool v_769;
    uint v_770;
    uint v_771;
    uint v_772;
    uint v_773;
    uint v_774;
    uint v_775;
    uint v_776;
    uint v_777;
    uint v_778;
    uint v_779;
    uint v_780;
    uint v_781;
    uint v_782;
    uint v_783;
    uint v_784;
    uint v_785;
    uint v_786;
    uint v_787;
    uint v_788;
    uint v_789;
    uint v_790;
    uint v_791;
    uint v_792;
    bool v_793;
    uint v_794;
    uint v_795;
    uint v_796;
    float v_797;
    float HalfToFloat_ret_5;
    bool v_798;
    bool v_799;
    float v_800;
    float v_801;
    float v_802;
    uint v_803;
    uint v_804;
    float v_805;
    uint v_806;
    uint v_807;
    uint v_808;
    uint v_809;
    uint v_810;
    float v_811;
    float BitsToFloat_ret_5;
    bool v_812;
    uint v_813;
    float v_814;
    float v_815;
    float pi;
    float po;
    float pf;
    float v_816;
    float v_817;
    float v_818;
    float v_819;
    bool v_820;
    uint v_821;
    uint v_822;
    bool v_823;
    uint v_824;
    bool v_825;
    bool sc_24;
    bool v_826;
    bool sc_25;
    float v_827;
    float v_828;
    float v_829;
    float RcClip_ret_1;
    bool v_830;
    float v_831;
    float v_832;
    float v_833;
    float v_834;
    float RcAct_ret_1;
    bool v_835;
    float v_836;
    float v_837;
    float v_838;
    float v_839;
    float v_840;
    float v_841;
    float v_842;
    bool v_843;
    float v_844;
    float cond_19;
    uint v_845;
    uint v_846;
    bool v_847;
    uint v_848;
    bool v_849;
    bool sc_26;
    float cond_20;
    bool v_850;
    uint v_851;
    uint v_852;
    bool v_853;
    uint v_854;
    bool v_855;
    bool sc_27;
    float cond_21;
    float v_856;
    bool v_857;
    float v_858;
    float v_859;
    bool v_860;
    float v_861;
    bool v_862;
    float cond_22;
    bool v_863;
    bool v_864;
    float cond_23;
    bool v_865;
    float v_866;
    float v_867;
    float v_868;
    float v_869;
    float v_870;
    float v_871;
    float v_872;
    float v_873;
    bool v_874;
    float v_875;
    float cond_24;
    uint v_876;
    uint v_877;
    bool v_878;
    uint v_879;
    bool v_880;
    bool sc_28;
    float cond_25;
    float v_881;
    bool v_882;
    float v_883;
    float v_884;
    float v_885;
    float v_886;
    bool v_887;
    bool v_888;
    float cond_26;
    float v_889;
    float v_890;
    float v_891;
    bool v_892;
    float v_893;
    float v_894;
    float v_895;
    float v_896;
    float v_897;
    float v_898;
    float v_899;
    float v_900;
    float v_901;
    float v_902;
    float v_903;
    uint v_904;
    bool v_905;
    float v_906;
    float v_907;
    float v_908;
    uint v_909;
    uint v_910;
    bool v_911;
    uint v_912;
    bool v_913;
    bool sc_29;
    bool v_914;
    bool sc_30;
    float v_915;
    float v_916;
    float v_917;
    float RcClip_ret_2;
    float v_918;
    float v_919;
    float v_920;
    float v_921;
    float RcAct_ret_2;
    bool v_922;
    float v_923;
    float v_924;
    float v_925;
    float v_926;
    float v_927;
    float v_928;
    float v_929;
    bool v_930;
    float v_931;
    float cond_27;
    uint v_932;
    uint v_933;
    bool v_934;
    uint v_935;
    bool v_936;
    bool sc_31;
    float cond_28;
    bool v_937;
    uint v_938;
    uint v_939;
    bool v_940;
    uint v_941;
    bool v_942;
    bool sc_32;
    float cond_29;
    float v_943;
    bool v_944;
    float v_945;
    float v_946;
    bool v_947;
    float v_948;
    bool v_949;
    float cond_30;
    bool v_950;
    bool v_951;
    float cond_31;
    bool v_952;
    float v_953;
    float v_954;
    float v_955;
    float v_956;
    float v_957;
    float v_958;
    float v_959;
    float v_960;
    bool v_961;
    float v_962;
    float cond_32;
    uint v_963;
    uint v_964;
    bool v_965;
    uint v_966;
    bool v_967;
    bool sc_33;
    float cond_33;
    float v_968;
    bool v_969;
    float v_970;
    float v_971;
    float v_972;
    float v_973;
    bool v_974;
    bool v_975;
    float cond_34;
    float v_976;
    float v_977;
    float v_978;
    bool v_979;
    float v_980;
    float v_981;
    float v_982;
    float v_983;
    float v_984;
    float v_985;
    float v_986;
    float v_987;
    float v_988;
    float v_989;
    float fg;
    float v_990;
    uint v_991;
    uint v_992;
    bool v_993;
    uint v_994;
    bool v_995;
    bool sc_34;
    bool v_996;
    bool sc_35;
    float v_997;
    float v_998;
    float v_999;
    float RcClip_ret_3;
    bool v_1000;
    float v_1001;
    float v_1002;
    float v_1003;
    float v_1004;
    float RcAct_ret_3;
    bool v_1005;
    float v_1006;
    float v_1007;
    float v_1008;
    float v_1009;
    float v_1010;
    float v_1011;
    float v_1012;
    bool v_1013;
    float v_1014;
    float cond_35;
    uint v_1015;
    uint v_1016;
    bool v_1017;
    uint v_1018;
    bool v_1019;
    bool sc_36;
    float cond_36;
    bool v_1020;
    uint v_1021;
    uint v_1022;
    bool v_1023;
    uint v_1024;
    bool v_1025;
    bool sc_37;
    float cond_37;
    float v_1026;
    bool v_1027;
    float v_1028;
    float v_1029;
    bool v_1030;
    float v_1031;
    bool v_1032;
    float cond_38;
    bool v_1033;
    bool v_1034;
    float cond_39;
    bool v_1035;
    float v_1036;
    float v_1037;
    float v_1038;
    float v_1039;
    float v_1040;
    float v_1041;
    float v_1042;
    float v_1043;
    bool v_1044;
    float v_1045;
    float cond_40;
    uint v_1046;
    uint v_1047;
    bool v_1048;
    uint v_1049;
    bool v_1050;
    bool sc_38;
    float cond_41;
    float v_1051;
    bool v_1052;
    float v_1053;
    float v_1054;
    float v_1055;
    float v_1056;
    bool v_1057;
    bool v_1058;
    float cond_42;
    float v_1059;
    float v_1060;
    float v_1061;
    bool v_1062;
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
    float v_1073;
    float v_1074;
    float v_1075;
    float v_1076;
    float v_1077;
    float v_1078;
    uint v_1079;
    uint v_1080;
    bool v_1081;
    uint v_1082;
    bool v_1083;
    bool sc_39;
    bool v_1084;
    bool sc_40;
    float v_1085;
    float v_1086;
    float v_1087;
    float RcClip_ret_4;
    float v_1088;
    float v_1089;
    float v_1090;
    float v_1091;
    float RcAct_ret_4;
    bool v_1092;
    float v_1093;
    float v_1094;
    float v_1095;
    float v_1096;
    float v_1097;
    float v_1098;
    float v_1099;
    bool v_1100;
    float v_1101;
    float cond_43;
    uint v_1102;
    uint v_1103;
    bool v_1104;
    uint v_1105;
    bool v_1106;
    bool sc_41;
    float cond_44;
    bool v_1107;
    uint v_1108;
    uint v_1109;
    bool v_1110;
    uint v_1111;
    bool v_1112;
    bool sc_42;
    float cond_45;
    float v_1113;
    bool v_1114;
    float v_1115;
    float v_1116;
    bool v_1117;
    float v_1118;
    bool v_1119;
    float cond_46;
    bool v_1120;
    bool v_1121;
    float cond_47;
    bool v_1122;
    float v_1123;
    float v_1124;
    float v_1125;
    float v_1126;
    float v_1127;
    float v_1128;
    float v_1129;
    float v_1130;
    bool v_1131;
    float v_1132;
    float cond_48;
    uint v_1133;
    uint v_1134;
    bool v_1135;
    uint v_1136;
    bool v_1137;
    bool sc_43;
    float cond_49;
    float v_1138;
    bool v_1139;
    float v_1140;
    float v_1141;
    float v_1142;
    float v_1143;
    bool v_1144;
    bool v_1145;
    float cond_50;
    float v_1146;
    float v_1147;
    float v_1148;
    bool v_1149;
    float v_1150;
    float v_1151;
    float v_1152;
    float v_1153;
    float v_1154;
    float v_1155;
    float v_1156;
    float v_1157;
    float v_1158;
    float v_1159;
    bool v_1160;
    float v_1161;
    float v_1162;
    float v_1163;
    float v_1164;
    float RcAct_ret_5;
    bool v_1165;
    float v_1166;
    float v_1167;
    float v_1168;
    float v_1169;
    float v_1170;
    float v_1171;
    float v_1172;
    bool v_1173;
    float v_1174;
    float cond_51;
    uint v_1175;
    uint v_1176;
    bool v_1177;
    uint v_1178;
    bool v_1179;
    bool sc_44;
    float cond_52;
    bool v_1180;
    uint v_1181;
    uint v_1182;
    bool v_1183;
    uint v_1184;
    bool v_1185;
    bool sc_45;
    float cond_53;
    float v_1186;
    bool v_1187;
    float v_1188;
    float v_1189;
    bool v_1190;
    float v_1191;
    bool v_1192;
    float cond_54;
    bool v_1193;
    bool v_1194;
    float cond_55;
    bool v_1195;
    float v_1196;
    float v_1197;
    float v_1198;
    float v_1199;
    float v_1200;
    float v_1201;
    float v_1202;
    float v_1203;
    bool v_1204;
    float v_1205;
    float cond_56;
    uint v_1206;
    uint v_1207;
    bool v_1208;
    uint v_1209;
    bool v_1210;
    bool sc_46;
    float cond_57;
    float v_1211;
    bool v_1212;
    float v_1213;
    float v_1214;
    float v_1215;
    float v_1216;
    bool v_1217;
    bool v_1218;
    float cond_58;
    float v_1219;
    float v_1220;
    float v_1221;
    bool v_1222;
    float v_1223;
    float v_1224;
    float v_1225;
    float v_1226;
    float v_1227;
    float v_1228;
    float v_1229;
    float v_1230;
    float v_1231;
    float v_1232;
    float v_1233;
    uint v_1234;
    uint v_1235;
    uint v_1236;
    uint v_1237;
    bool v_1238;
    float v_1239;
    float v_1240;
    bool v_1241;
    uint v_1242;
    uint v_1243;
    bool v_1244;
    uint v_1245;
    bool v_1246;
    bool sc_47;
    bool v_1247;
    bool sc_48;
    float v_1248;
    float v_1249;
    float v_1250;
    float RcClip_ret_5;
    bool v_1251;
    float v_1252;
    float v_1253;
    float v_1254;
    float v_1255;
    float RcAct_ret_6;
    bool v_1256;
    float v_1257;
    float v_1258;
    float v_1259;
    float v_1260;
    float v_1261;
    float v_1262;
    float v_1263;
    bool v_1264;
    float v_1265;
    float cond_59;
    uint v_1266;
    uint v_1267;
    bool v_1268;
    uint v_1269;
    bool v_1270;
    bool sc_49;
    float cond_60;
    bool v_1271;
    uint v_1272;
    uint v_1273;
    bool v_1274;
    uint v_1275;
    bool v_1276;
    bool sc_50;
    float cond_61;
    float v_1277;
    bool v_1278;
    float v_1279;
    float v_1280;
    bool v_1281;
    float v_1282;
    bool v_1283;
    float cond_62;
    bool v_1284;
    bool v_1285;
    float cond_63;
    bool v_1286;
    float v_1287;
    float v_1288;
    float v_1289;
    float v_1290;
    float v_1291;
    float v_1292;
    float v_1293;
    float v_1294;
    bool v_1295;
    float v_1296;
    float cond_64;
    uint v_1297;
    uint v_1298;
    bool v_1299;
    uint v_1300;
    bool v_1301;
    bool sc_51;
    float cond_65;
    float v_1302;
    bool v_1303;
    float v_1304;
    float v_1305;
    float v_1306;
    float v_1307;
    bool v_1308;
    bool v_1309;
    float cond_66;
    float v_1310;
    float v_1311;
    float v_1312;
    bool v_1313;
    float v_1314;
    float v_1315;
    float v_1316;
    float v_1317;
    float v_1318;
    float v_1319;
    float v_1320;
    float v_1321;
    float v_1322;
    float v_1323;
    float v_1324;
    uint v_1325;
    uint v_1326;
    bool v_1327;
    uint v_1328;
    bool v_1329;
    bool sc_52;
    bool v_1330;
    bool sc_53;
    float v_1331;
    float v_1332;
    float v_1333;
    float RcClip_ret_6;
    float v_1334;
    float v_1335;
    float v_1336;
    float v_1337;
    float RcAct_ret_7;
    bool v_1338;
    float v_1339;
    float v_1340;
    float v_1341;
    float v_1342;
    float v_1343;
    float v_1344;
    float v_1345;
    bool v_1346;
    float v_1347;
    float cond_67;
    uint v_1348;
    uint v_1349;
    bool v_1350;
    uint v_1351;
    bool v_1352;
    bool sc_54;
    float cond_68;
    bool v_1353;
    uint v_1354;
    uint v_1355;
    bool v_1356;
    uint v_1357;
    bool v_1358;
    bool sc_55;
    float cond_69;
    float v_1359;
    bool v_1360;
    float v_1361;
    float v_1362;
    bool v_1363;
    float v_1364;
    bool v_1365;
    float cond_70;
    bool v_1366;
    bool v_1367;
    float cond_71;
    bool v_1368;
    float v_1369;
    float v_1370;
    float v_1371;
    float v_1372;
    float v_1373;
    float v_1374;
    float v_1375;
    float v_1376;
    bool v_1377;
    float v_1378;
    float cond_72;
    uint v_1379;
    uint v_1380;
    bool v_1381;
    uint v_1382;
    bool v_1383;
    bool sc_56;
    float cond_73;
    float v_1384;
    bool v_1385;
    float v_1386;
    float v_1387;
    float v_1388;
    float v_1389;
    bool v_1390;
    bool v_1391;
    float cond_74;
    float v_1392;
    float v_1393;
    float v_1394;
    bool v_1395;
    float v_1396;
    float v_1397;
    float v_1398;
    float v_1399;
    float v_1400;
    float v_1401;
    float v_1402;
    float v_1403;
    float v_1404;
    float v_1405;
    float v_1406;
    uint v_1407;
    uint v_1408;
    uint v_1409;
    uint v_1410;
    uint v_1411;
    uint v_1412;
    uint v_1413;
    uint v_1414;
    uint v_1415;
    float v_1416;
    float v_1417;
    float z;
    float cand;
    float v_1418;
    float v_1419;
    bool v_1420;
    uint v_1421;
    uint v_1422;
    bool v_1423;
    uint v_1424;
    bool v_1425;
    bool sc_57;
    bool v_1426;
    bool sc_58;
    float v_1427;
    float v_1428;
    float v_1429;
    float RcClip_ret_7;
    bool v_1430;
    float v_1431;
    float v_1432;
    float v_1433;
    float v_1434;
    float RcAct_ret_8;
    bool v_1435;
    float v_1436;
    float v_1437;
    float v_1438;
    float v_1439;
    float v_1440;
    float v_1441;
    float v_1442;
    bool v_1443;
    float v_1444;
    float cond_75;
    uint v_1445;
    uint v_1446;
    bool v_1447;
    uint v_1448;
    bool v_1449;
    bool sc_59;
    float cond_76;
    bool v_1450;
    uint v_1451;
    uint v_1452;
    bool v_1453;
    uint v_1454;
    bool v_1455;
    bool sc_60;
    float cond_77;
    float v_1456;
    bool v_1457;
    float v_1458;
    float v_1459;
    bool v_1460;
    float v_1461;
    bool v_1462;
    float cond_78;
    bool v_1463;
    bool v_1464;
    float cond_79;
    bool v_1465;
    float v_1466;
    float v_1467;
    float v_1468;
    float v_1469;
    float v_1470;
    float v_1471;
    float v_1472;
    float v_1473;
    bool v_1474;
    float v_1475;
    float cond_80;
    uint v_1476;
    uint v_1477;
    bool v_1478;
    uint v_1479;
    bool v_1480;
    bool sc_61;
    float cond_81;
    float v_1481;
    bool v_1482;
    float v_1483;
    float v_1484;
    float v_1485;
    float v_1486;
    bool v_1487;
    bool v_1488;
    float cond_82;
    float v_1489;
    float v_1490;
    float v_1491;
    bool v_1492;
    float v_1493;
    float v_1494;
    float v_1495;
    float v_1496;
    float v_1497;
    float v_1498;
    float v_1499;
    float v_1500;
    float v_1501;
    float v_1502;
    float v_1503;
    uint v_1504;
    uint v_1505;
    bool v_1506;
    uint v_1507;
    bool v_1508;
    bool sc_62;
    bool v_1509;
    bool sc_63;
    float v_1510;
    float v_1511;
    float v_1512;
    float RcClip_ret_8;
    float v_1513;
    float v_1514;
    float v_1515;
    float v_1516;
    float RcAct_ret_9;
    bool v_1517;
    float v_1518;
    float v_1519;
    float v_1520;
    float v_1521;
    float v_1522;
    float v_1523;
    float v_1524;
    bool v_1525;
    float v_1526;
    float cond_83;
    uint v_1527;
    uint v_1528;
    bool v_1529;
    uint v_1530;
    bool v_1531;
    bool sc_64;
    float cond_84;
    bool v_1532;
    uint v_1533;
    uint v_1534;
    bool v_1535;
    uint v_1536;
    bool v_1537;
    bool sc_65;
    float cond_85;
    float v_1538;
    bool v_1539;
    float v_1540;
    float v_1541;
    bool v_1542;
    float v_1543;
    bool v_1544;
    float cond_86;
    bool v_1545;
    bool v_1546;
    float cond_87;
    bool v_1547;
    float v_1548;
    float v_1549;
    float v_1550;
    float v_1551;
    float v_1552;
    float v_1553;
    float v_1554;
    float v_1555;
    bool v_1556;
    float v_1557;
    float cond_88;
    uint v_1558;
    uint v_1559;
    bool v_1560;
    uint v_1561;
    bool v_1562;
    bool sc_66;
    float cond_89;
    float v_1563;
    bool v_1564;
    float v_1565;
    float v_1566;
    float v_1567;
    float v_1568;
    bool v_1569;
    bool v_1570;
    float cond_90;
    float v_1571;
    float v_1572;
    float v_1573;
    bool v_1574;
    float v_1575;
    float v_1576;
    float v_1577;
    float v_1578;
    float v_1579;
    float v_1580;
    float v_1581;
    float v_1582;
    float v_1583;
    float v_1584;
    uint v_1585;
    uint v_1586;
    uint v_1587;
    uint v_1588;
    uint v_1589;
    uint v_1590;
    float v_1591;
    uint v_1592;
    uint v_1593;
    bool v_1594;
    bool sc_67;
    bool v_1595;
    uint TSize_ret_6;
    bool v_1596;
    bool sc_68;
    bool v_1597;
    bool v_1598;
    bool v_1599;
    uint v_1600;
    uint v_1601;
    uint v_1602;
    uint LoadBits_ret_6;
    bool v_1603;
    uint v_1604;
    uint v_1605;
    uint v_1606;
    uint v_1607;
    uint v_1608;
    uint v_1609;
    uint v_1610;
    uint v_1611;
    uint v_1612;
    uint v_1613;
    uint v_1614;
    uint v_1615;
    uint v_1616;
    uint v_1617;
    uint v_1618;
    uint v_1619;
    uint v_1620;
    uint v_1621;
    uint v_1622;
    uint v_1623;
    uint v_1624;
    uint v_1625;
    uint v_1626;
    bool v_1627;
    uint v_1628;
    uint v_1629;
    uint v_1630;
    float v_1631;
    float HalfToFloat_ret_6;
    bool v_1632;
    bool v_1633;
    float v_1634;
    float v_1635;
    float v_1636;
    uint v_1637;
    uint v_1638;
    float v_1639;
    uint v_1640;
    uint v_1641;
    uint v_1642;
    uint v_1643;
    uint v_1644;
    float v_1645;
    float BitsToFloat_ret_6;
    bool v_1646;
    uint v_1647;
    float v_1648;
    float v_1649;
    uint v_1650;
    uint v_1651;
    uint v_1652;
    uint v_1653;
    bool sc_69;
    bool v_1654;
    uint TSize_ret_7;
    bool v_1655;
    bool sc_70;
    bool v_1656;
    bool v_1657;
    bool v_1658;
    uint v_1659;
    uint v_1660;
    uint v_1661;
    uint LoadBits_ret_7;
    bool v_1662;
    uint v_1663;
    uint v_1664;
    uint v_1665;
    uint v_1666;
    uint v_1667;
    uint v_1668;
    uint v_1669;
    uint v_1670;
    uint v_1671;
    uint v_1672;
    uint v_1673;
    uint v_1674;
    uint v_1675;
    uint v_1676;
    uint v_1677;
    uint v_1678;
    uint v_1679;
    uint v_1680;
    uint v_1681;
    uint v_1682;
    uint v_1683;
    uint v_1684;
    uint v_1685;
    bool v_1686;
    uint v_1687;
    uint v_1688;
    uint v_1689;
    float v_1690;
    float HalfToFloat_ret_7;
    bool v_1691;
    bool v_1692;
    float v_1693;
    float v_1694;
    float v_1695;
    uint v_1696;
    uint v_1697;
    float v_1698;
    uint v_1699;
    uint v_1700;
    uint v_1701;
    uint v_1702;
    uint v_1703;
    float v_1704;
    float BitsToFloat_ret_7;
    bool v_1705;
    uint v_1706;
    float v_1707;
    float v_1708;
    float wbh;
    float rbh;
    float v_1709;
    float v_1710;
    float v_1711;
    float v_1712;
    float v_1713;
    float v_1714;
    bool v_1715;
    uint v_1716;
    uint v_1717;
    bool v_1718;
    uint v_1719;
    bool v_1720;
    bool sc_71;
    bool v_1721;
    bool sc_72;
    float v_1722;
    float v_1723;
    float v_1724;
    float RcClip_ret_9;
    bool v_1725;
    float v_1726;
    float v_1727;
    float v_1728;
    float v_1729;
    float RcAct_ret_10;
    bool v_1730;
    float v_1731;
    float v_1732;
    float v_1733;
    float v_1734;
    float v_1735;
    float v_1736;
    float v_1737;
    bool v_1738;
    float v_1739;
    float cond_91;
    uint v_1740;
    uint v_1741;
    bool v_1742;
    uint v_1743;
    bool v_1744;
    bool sc_73;
    float cond_92;
    bool v_1745;
    uint v_1746;
    uint v_1747;
    bool v_1748;
    uint v_1749;
    bool v_1750;
    bool sc_74;
    float cond_93;
    float v_1751;
    bool v_1752;
    float v_1753;
    float v_1754;
    bool v_1755;
    float v_1756;
    bool v_1757;
    float cond_94;
    bool v_1758;
    bool v_1759;
    float cond_95;
    bool v_1760;
    float v_1761;
    float v_1762;
    float v_1763;
    float v_1764;
    float v_1765;
    float v_1766;
    float v_1767;
    float v_1768;
    bool v_1769;
    float v_1770;
    float cond_96;
    uint v_1771;
    uint v_1772;
    bool v_1773;
    uint v_1774;
    bool v_1775;
    bool sc_75;
    float cond_97;
    float v_1776;
    bool v_1777;
    float v_1778;
    float v_1779;
    float v_1780;
    float v_1781;
    bool v_1782;
    bool v_1783;
    float cond_98;
    float v_1784;
    float v_1785;
    float v_1786;
    bool v_1787;
    float v_1788;
    float v_1789;
    float v_1790;
    float v_1791;
    float v_1792;
    float v_1793;
    float v_1794;
    float v_1795;
    float v_1796;
    float v_1797;
    float v_1798;
    float v_1799;
    float v_1800;
    float v_1801;
    uint v_1802;
    uint v_1803;
    uint v_1804;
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
        acc0 = 0.0f;
        acc1 = 0.0f;
        acc2 = 0.0f;
        acc3 = 0.0f;
        acc4 = 0.0f;
        acc5 = 0.0f;
        acc6 = 0.0f;
        acc7 = 0.0f;
        k = v_35;
        while (true) {
            v_58 = k < v_14;
            if (!(v_58)) {
                break;
            }
            v_59 = v_52 + k;
            while (true) {
                v_60 = v_5 == 1u;
                if (v_60) {
                    sc_3 = v_60;
                } else {
                    v_61 = v_5 == 2u;
                    sc_3 = v_61;
                }
                if (sc_3) {
                    TSize_ret = 2u;
                    break;
                }
                v_62 = v_5 == 6u;
                if (v_62) {
                    sc_4 = v_62;
                } else {
                    v_63 = v_5 == 7u;
                    sc_4 = v_63;
                }
                if (sc_4) {
                    TSize_ret = 1u;
                    break;
                }
                v_64 = v_5 == 5u;
                if (v_64) {
                    TSize_ret = 8u;
                    break;
                }
                TSize_ret = 4u;
                break;
            }
            while (true) {
                v_65 = TSize_ret == 4u;
                if (v_65) {
                    v_66 = v_59 * 4u;
                    v_67 = v_66 >> 2u;
                    v_68 = RR.data[v_67];
                    LoadBits_ret = v_68;
                    break;
                }
                v_69 = TSize_ret == 2u;
                if (v_69) {
                    v_70 = v_59 >> 1u;
                    v_71 = v_70 * 4u;
                    v_72 = v_71 >> 2u;
                    v_73 = RR.data[v_72];
                    v_74 = v_59 & 1u;
                    v_75 = v_74 * 16u;
                    v_76 = v_75 & 31u;
                    v_77 = v_73 >> ((v_76 & 31u));
                    v_78 = v_77 & 65535u;
                    LoadBits_ret = v_78;
                    break;
                }
                v_79 = v_59 >> 2u;
                v_80 = v_79 * 4u;
                v_81 = v_80 >> 2u;
                v_82 = RR.data[v_81];
                v_83 = v_59 & 3u;
                v_84 = v_83 * 8u;
                v_85 = v_84 & 31u;
                v_86 = v_82 >> ((v_85 & 31u));
                v_87 = v_86 & 255u;
                LoadBits_ret = v_87;
                break;
            }
            while (true) {
                if (v_60) {
                    while (true) {
                        v_88 = LoadBits_ret & 32768u;
                        v_89 = v_88 << 16u;
                        v_90 = LoadBits_ret >> 10u;
                        v_91 = v_90 & 31u;
                        v_92 = LoadBits_ret & 1023u;
                        v_93 = v_91 == 31u;
                        if (v_93) {
                            v_94 = v_89 | 2139095040u;
                            v_95 = v_92 << 13u;
                            v_96 = v_94 | v_95;
                            v_97 = as_type<float>(v_96);
                            HalfToFloat_ret = v_97;
                            break;
                        }
                        v_98 = v_91 == 0u;
                        if (v_98) {
                            v_99 = v_92 == 0u;
                            if (v_99) {
                                v_100 = as_type<float>(v_89);
                                HalfToFloat_ret = v_100;
                                break;
                            }
                            v_101 = float(v_92);
                            v_102 = v_101 * (5.9604645e-08f);
                            v_103 = as_type<uint>(v_102);
                            v_104 = v_103 | v_89;
                            v_105 = as_type<float>(v_104);
                            HalfToFloat_ret = v_105;
                            break;
                        }
                        v_106 = v_91 + 112u;
                        v_107 = v_106 << 23u;
                        v_108 = v_89 | v_107;
                        v_109 = v_92 << 13u;
                        v_110 = v_108 | v_109;
                        v_111 = as_type<float>(v_110);
                        HalfToFloat_ret = v_111;
                        break;
                    }
                    BitsToFloat_ret = HalfToFloat_ret;
                    break;
                }
                v_112 = v_5 == 2u;
                if (v_112) {
                    v_113 = LoadBits_ret << 16u;
                    v_114 = as_type<float>(v_113);
                    BitsToFloat_ret = v_114;
                    break;
                }
                v_115 = as_type<float>(LoadBits_ret);
                BitsToFloat_ret = v_115;
                break;
            }
            v_116 = rp.so;
            v_117 = cond_5 * v_33;
            v_118 = v_116 + v_117;
            v_119 = v_29 * v_18;
            v_120 = v_119 * v_14;
            v_121 = v_118 + v_120;
            v_122 = v_121 + k;
            v_123 = v_28 * 8u;
            v_124 = v_123 < v_18;
            if (v_124) {
                v_125 = v_123 + 0u;
                v_126 = v_125 * v_14;
                v_127 = v_122 + v_126;
                v_128 = v_127 * 4u;
                v_129 = v_128 >> 2u;
                v_130 = RS.data[v_129];
                v_131 = as_type<float>(v_130);
                v_132 = BitsToFloat_ret * v_131;
                v_133 = acc0 + v_132;
                acc0_1 = v_133;
            } else {
                acc0_1 = acc0;
            }
            v_134 = v_123 + 1u;
            v_135 = v_134 < v_18;
            if (v_135) {
                v_136 = v_123 + 1u;
                v_137 = v_136 * v_14;
                v_138 = v_122 + v_137;
                v_139 = v_138 * 4u;
                v_140 = v_139 >> 2u;
                v_141 = RS.data[v_140];
                v_142 = as_type<float>(v_141);
                v_143 = BitsToFloat_ret * v_142;
                v_144 = acc1 + v_143;
                acc1_1 = v_144;
            } else {
                acc1_1 = acc1;
            }
            v_145 = v_123 + 2u;
            v_146 = v_145 < v_18;
            if (v_146) {
                v_147 = v_123 + 2u;
                v_148 = v_147 * v_14;
                v_149 = v_122 + v_148;
                v_150 = v_149 * 4u;
                v_151 = v_150 >> 2u;
                v_152 = RS.data[v_151];
                v_153 = as_type<float>(v_152);
                v_154 = BitsToFloat_ret * v_153;
                v_155 = acc2 + v_154;
                acc2_1 = v_155;
            } else {
                acc2_1 = acc2;
            }
            v_156 = v_123 + 3u;
            v_157 = v_156 < v_18;
            if (v_157) {
                v_158 = v_123 + 3u;
                v_159 = v_158 * v_14;
                v_160 = v_122 + v_159;
                v_161 = v_160 * 4u;
                v_162 = v_161 >> 2u;
                v_163 = RS.data[v_162];
                v_164 = as_type<float>(v_163);
                v_165 = BitsToFloat_ret * v_164;
                v_166 = acc3 + v_165;
                acc3_1 = v_166;
            } else {
                acc3_1 = acc3;
            }
            v_167 = v_123 + 4u;
            v_168 = v_167 < v_18;
            if (v_168) {
                v_169 = v_123 + 4u;
                v_170 = v_169 * v_14;
                v_171 = v_122 + v_170;
                v_172 = v_171 * 4u;
                v_173 = v_172 >> 2u;
                v_174 = RS.data[v_173];
                v_175 = as_type<float>(v_174);
                v_176 = BitsToFloat_ret * v_175;
                v_177 = acc4 + v_176;
                acc4_1 = v_177;
            } else {
                acc4_1 = acc4;
            }
            v_178 = v_123 + 5u;
            v_179 = v_178 < v_18;
            if (v_179) {
                v_180 = v_123 + 5u;
                v_181 = v_180 * v_14;
                v_182 = v_122 + v_181;
                v_183 = v_182 * 4u;
                v_184 = v_183 >> 2u;
                v_185 = RS.data[v_184];
                v_186 = as_type<float>(v_185);
                v_187 = BitsToFloat_ret * v_186;
                v_188 = acc5 + v_187;
                acc5_1 = v_188;
            } else {
                acc5_1 = acc5;
            }
            v_189 = v_123 + 6u;
            v_190 = v_189 < v_18;
            if (v_190) {
                v_191 = v_123 + 6u;
                v_192 = v_191 * v_14;
                v_193 = v_122 + v_192;
                v_194 = v_193 * 4u;
                v_195 = v_194 >> 2u;
                v_196 = RS.data[v_195];
                v_197 = as_type<float>(v_196);
                v_198 = BitsToFloat_ret * v_197;
                v_199 = acc6 + v_198;
                acc6_1 = v_199;
            } else {
                acc6_1 = acc6;
            }
            v_200 = v_123 + 7u;
            v_201 = v_200 < v_18;
            if (v_201) {
                v_202 = v_123 + 7u;
                v_203 = v_202 * v_14;
                v_204 = v_122 + v_203;
                v_205 = v_204 * 4u;
                v_206 = v_205 >> 2u;
                v_207 = RS.data[v_206];
                v_208 = as_type<float>(v_207);
                v_209 = BitsToFloat_ret * v_208;
                v_210 = acc7 + v_209;
                acc7_1 = v_210;
            } else {
                acc7_1 = acc7;
            }
            v_211 = k + 8u;
            acc0 = acc0_1;
            acc1 = acc1_1;
            acc2 = acc2_1;
            acc3 = acc3_1;
            acc4 = acc4_1;
            acc5 = acc5_1;
            acc6 = acc6_1;
            acc7 = acc7_1;
            k = v_211;
        }
        acc0_2 = acc0;
        acc1_2 = acc1;
        acc2_2 = acc2;
        acc3_2 = acc3;
        acc4_2 = acc4;
        acc5_2 = acc5;
        acc6_2 = acc6;
        acc7_2 = acc7;
    } else {
        acc0_2 = 0.0f;
        acc1_2 = 0.0f;
        acc2_2 = 0.0f;
        acc3_2 = 0.0f;
        acc4_2 = 0.0f;
        acc5_2 = 0.0f;
        acc6_2 = 0.0f;
        acc7_2 = 0.0f;
    }
    v_212 = v_34 * 8u;
    v_213 = v_212 * 8u;
    v_214 = v_213 + v_35;
    sums[v_214] = acc0_2;
    v_215 = v_214 + 8u;
    sums[v_215] = acc1_2;
    v_216 = v_214 + 16u;
    sums[v_216] = acc2_2;
    v_217 = v_214 + 24u;
    sums[v_217] = acc3_2;
    v_218 = v_214 + 32u;
    sums[v_218] = acc4_2;
    v_219 = v_214 + 40u;
    sums[v_219] = acc5_2;
    v_220 = v_214 + 48u;
    sums[v_220] = acc6_2;
    v_221 = v_214 + 56u;
    sums[v_221] = acc7_2;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_222 = v_13 * 8u;
    v_223 = v_31 >= v_222;
    if (v_223) {
        return;
    }
    v_224 = v_38 + v_34;
    v_225 = v_28 * 8u;
    v_226 = v_225 + v_35;
    v_227 = v_224 >= v_14;
    if (v_227) {
        sc_5 = v_227;
    } else {
        v_228 = v_226 >= v_18;
        sc_5 = v_228;
    }
    if (sc_5) {
        return;
    }
    v_229 = rp.seq;
    v_230 = v & 64u;
    v_231 = v_230 != 0u;
    if (v_231) {
        v_232 = rp.lo;
        v_233 = v_232 + v_226;
        v_234 = v_233 * 4u;
        v_235 = v_234 >> 2u;
        v_236 = RL.data[v_235];
        v_237 = as_type<int>(v_236);
        v_238 = int(v_229);
        v_239 = clamp(v_237, 0, v_238);
        v_240 = uint(v_239);
        len = v_240;
    } else {
        len = v_229;
    }
    v_241 = rp.so;
    v_242 = rp.step0;
    v_243 = v_242 == 0u;
    if (v_243) {
        cond_7 = 0u;
    } else {
        v_244 = 5u + v_242;
        v_245 = v_244 - 1u;
        cond_7 = v_245;
    }
    v_246 = cond_7 * v_33;
    v_247 = v_241 + v_246;
    v_248 = v_29 * v_18;
    v_249 = v_248 + v_226;
    v_250 = v_249 * v_14;
    v_251 = v_247 + v_250;
    v_252 = v_251 + v_224;
    v_253 = 5u + v_242;
    v_254 = v_253 * v_33;
    v_255 = v_241 + v_254;
    v_256 = v_255 + v_250;
    v_257 = v_256 + v_224;
    v_258 = v_241 + v_33;
    v_259 = v_258 + v_250;
    v_260 = v_259 + v_224;
    v_261 = 2u * v_33;
    v_262 = v_241 + v_261;
    v_263 = v_262 + v_250;
    v_264 = v_263 + v_224;
    v_265 = 3u * v_33;
    v_266 = v_241 + v_265;
    v_267 = v_266 + v_250;
    v_268 = v_267 + v_224;
    v_269 = v_252 * 4u;
    v_270 = v_269 >> 2u;
    v_271 = RS.data[v_270];
    v_272 = as_type<float>(v_271);
    v_273 = v_242 < len;
    v_274 = !v_273;
    if (v_274) {
        v_275 = v_3 != 1u;
        if (v_275) {
            v_276 = v_257 * 4u;
            v_277 = v_276 >> 2u;
            RS.data[v_277] = v_271;
        }
        return;
    }
    v_278 = v & 2048u;
    v_279 = v_278 != 0u;
    if (v_279) {
        sc_6 = v_279;
    } else {
        if (v_7) {
            v_280 = v_29 == 1u;
            sc_7 = v_280;
        } else {
            sc_7 = v_7;
        }
        sc_6 = sc_7;
    }
    if (sc_6) {
        v_281 = len - 1u;
        v_282 = v_281 - v_242;
        cond_8 = v_282;
    } else {
        cond_8 = v_242;
    }
    v_283 = v & 128u;
    v_284 = v_283 != 0u;
    if (v_284) {
        v_285 = v_226 * v_229;
        v_286 = v_285 + cond_8;
        cond_9 = v_286;
    } else {
        v_287 = cond_8 * v_18;
        v_288 = v_287 + v_226;
        cond_9 = v_288;
    }
    v_289 = rp.xo;
    v_290 = v_29 * v_229;
    v_291 = v_290 * v_18;
    v_292 = v_291 + cond_9;
    v_293 = v_292 * cond_3;
    v_294 = v_293 * v_14;
    v_295 = v_289 + v_294;
    v_296 = v & 16u;
    v_297 = v_296 != 0u;
    v_298 = rp.bo;
    v_299 = v_29 * 2u;
    v_300 = v_299 * cond_3;
    v_301 = v_300 * v_14;
    v_302 = v_298 + v_301;
    rec = array<float, 4>{};
    gi = 0u;
    while (true) {
        v_303 = gi < 4u;
        if (!(v_303)) {
            break;
        }
        v_304 = gi < gates_1;
        if (v_304) {
            v_305 = v_34 * gates_1;
            v_306 = v_305 + gi;
            v_307 = v_306 * 8u;
            v_308 = v_307 + v_35;
            v_309 = v_308 * 8u;
            v_310 = sums[v_309];
            v_311 = v_309 + 1u;
            v_312 = sums[v_311];
            v_313 = v_309 + 2u;
            v_314 = sums[v_313];
            v_315 = v_309 + 3u;
            v_316 = sums[v_315];
            v_317 = v_309 + 4u;
            v_318 = sums[v_317];
            v_319 = v_309 + 5u;
            v_320 = sums[v_319];
            v_321 = v_309 + 6u;
            v_322 = sums[v_321];
            v_323 = v_309 + 7u;
            v_324 = sums[v_323];
            v_325 = v_310 + v_318;
            v_326 = v_314 + v_322;
            v_327 = v_325 + v_326;
            v_328 = v_312 + v_320;
            v_329 = v_316 + v_324;
            v_330 = v_328 + v_329;
            v_331 = v_327 + v_330;
            v_332 = v_331;
        } else {
            v_332 = 0.0f;
        }
        t = gi;
        rec[t] = v_332;
        v_333 = gi + 1u;
        gi = v_333;
    }
    if (sc_6) {
        sc_8 = v_7;
    } else {
        sc_8 = sc_6;
    }
    if (sc_8) {
        cond_10 = 3u;
    } else {
        cond_10 = 0u;
    }
    v_334 = rp.actKinds;
    v_335 = 4u * cond_10;
    v_336 = v_335 & 31u;
    v_337 = v_334 >> ((v_336 & 31u));
    v_338 = v_337 & 15u;
    v_339 = cond_10 + 1u;
    v_340 = 4u * v_339;
    v_341 = v_340 & 31u;
    v_342 = v_334 >> ((v_341 & 31u));
    v_343 = v_342 & 15u;
    v_344 = cond_10 + 2u;
    v_345 = 4u * v_344;
    v_346 = v_345 & 31u;
    v_347 = v_334 >> ((v_346 & 31u));
    v_348 = v_347 & 15u;
    while (true) {
        v_349 = cond_10 == 0u;
        if (v_349) {
            v_350 = rp.a0;
            SlotAlpha_ret = v_350;
            break;
        }
        v_351 = cond_10 == 1u;
        if (v_351) {
            v_352 = rp.a1;
            SlotAlpha_ret = v_352;
            break;
        }
        v_353 = cond_10 == 2u;
        if (v_353) {
            v_354 = rp.a2;
            SlotAlpha_ret = v_354;
            break;
        }
        v_355 = cond_10 == 3u;
        if (v_355) {
            v_356 = rp.a3;
            SlotAlpha_ret = v_356;
            break;
        }
        v_357 = cond_10 == 4u;
        if (v_357) {
            v_358 = rp.a4;
            SlotAlpha_ret = v_358;
            break;
        }
        v_359 = rp.a5;
        SlotAlpha_ret = v_359;
        break;
    }
    while (true) {
        if (v_349) {
            v_360 = rp.b0;
            SlotBeta_ret = v_360;
            break;
        }
        v_361 = cond_10 == 1u;
        if (v_361) {
            v_362 = rp.b1;
            SlotBeta_ret = v_362;
            break;
        }
        v_363 = cond_10 == 2u;
        if (v_363) {
            v_364 = rp.b2;
            SlotBeta_ret = v_364;
            break;
        }
        v_365 = cond_10 == 3u;
        if (v_365) {
            v_366 = rp.b3;
            SlotBeta_ret = v_366;
            break;
        }
        v_367 = cond_10 == 4u;
        if (v_367) {
            v_368 = rp.b4;
            SlotBeta_ret = v_368;
            break;
        }
        v_369 = rp.b5;
        SlotBeta_ret = v_369;
        break;
    }
    while (true) {
        v_370 = v_339 == 0u;
        if (v_370) {
            v_371 = rp.a0;
            SlotAlpha_ret_1 = v_371;
            break;
        }
        v_372 = v_339 == 1u;
        if (v_372) {
            v_373 = rp.a1;
            SlotAlpha_ret_1 = v_373;
            break;
        }
        v_374 = v_339 == 2u;
        if (v_374) {
            v_375 = rp.a2;
            SlotAlpha_ret_1 = v_375;
            break;
        }
        v_376 = v_339 == 3u;
        if (v_376) {
            v_377 = rp.a3;
            SlotAlpha_ret_1 = v_377;
            break;
        }
        v_378 = v_339 == 4u;
        if (v_378) {
            v_379 = rp.a4;
            SlotAlpha_ret_1 = v_379;
            break;
        }
        v_380 = rp.a5;
        SlotAlpha_ret_1 = v_380;
        break;
    }
    while (true) {
        if (v_370) {
            v_381 = rp.b0;
            SlotBeta_ret_1 = v_381;
            break;
        }
        v_382 = v_339 == 1u;
        if (v_382) {
            v_383 = rp.b1;
            SlotBeta_ret_1 = v_383;
            break;
        }
        v_384 = v_339 == 2u;
        if (v_384) {
            v_385 = rp.b2;
            SlotBeta_ret_1 = v_385;
            break;
        }
        v_386 = v_339 == 3u;
        if (v_386) {
            v_387 = rp.b3;
            SlotBeta_ret_1 = v_387;
            break;
        }
        v_388 = v_339 == 4u;
        if (v_388) {
            v_389 = rp.b4;
            SlotBeta_ret_1 = v_389;
            break;
        }
        v_390 = rp.b5;
        SlotBeta_ret_1 = v_390;
        break;
    }
    while (true) {
        v_391 = v_344 == 0u;
        if (v_391) {
            v_392 = rp.a0;
            SlotAlpha_ret_2 = v_392;
            break;
        }
        v_393 = v_344 == 1u;
        if (v_393) {
            v_394 = rp.a1;
            SlotAlpha_ret_2 = v_394;
            break;
        }
        v_395 = v_344 == 2u;
        if (v_395) {
            v_396 = rp.a2;
            SlotAlpha_ret_2 = v_396;
            break;
        }
        v_397 = v_344 == 3u;
        if (v_397) {
            v_398 = rp.a3;
            SlotAlpha_ret_2 = v_398;
            break;
        }
        v_399 = v_344 == 4u;
        if (v_399) {
            v_400 = rp.a4;
            SlotAlpha_ret_2 = v_400;
            break;
        }
        v_401 = rp.a5;
        SlotAlpha_ret_2 = v_401;
        break;
    }
    while (true) {
        if (v_391) {
            v_402 = rp.b0;
            SlotBeta_ret_2 = v_402;
            break;
        }
        v_403 = v_344 == 1u;
        if (v_403) {
            v_404 = rp.b1;
            SlotBeta_ret_2 = v_404;
            break;
        }
        v_405 = v_344 == 2u;
        if (v_405) {
            v_406 = rp.b2;
            SlotBeta_ret_2 = v_406;
            break;
        }
        v_407 = v_344 == 3u;
        if (v_407) {
            v_408 = rp.b3;
            SlotBeta_ret_2 = v_408;
            break;
        }
        v_409 = v_344 == 4u;
        if (v_409) {
            v_410 = rp.b4;
            SlotBeta_ret_2 = v_410;
            break;
        }
        v_411 = rp.b5;
        SlotBeta_ret_2 = v_411;
        break;
    }
    pre = array<float, 4>{};
    gi_1 = 0u;
    while (true) {
        v_412 = gi_1 < 4u;
        if (!(v_412)) {
            break;
        }
        v_413 = gi_1 < gates_1;
        if (v_413) {
            v_414 = g0 + gi_1;
            v_415 = v_414 * v_14;
            v_416 = v_295 + v_415;
            v_417 = v_416 + v_224;
            v_418 = v_417 * 4u;
            v_419 = v_418 >> 2u;
            v_420 = RX.data[v_419];
            v_421 = as_type<float>(v_420);
            if (v_297) {
                v_422 = v_302 + v_415;
                v_423 = v_422 + v_224;
                while (true) {
                    v_424 = v_5 == 1u;
                    if (v_424) {
                        sc_9 = v_424;
                    } else {
                        v_425 = v_5 == 2u;
                        sc_9 = v_425;
                    }
                    if (sc_9) {
                        TSize_ret_1 = 2u;
                        break;
                    }
                    v_426 = v_5 == 6u;
                    if (v_426) {
                        sc_10 = v_426;
                    } else {
                        v_427 = v_5 == 7u;
                        sc_10 = v_427;
                    }
                    if (sc_10) {
                        TSize_ret_1 = 1u;
                        break;
                    }
                    v_428 = v_5 == 5u;
                    if (v_428) {
                        TSize_ret_1 = 8u;
                        break;
                    }
                    TSize_ret_1 = 4u;
                    break;
                }
                while (true) {
                    v_429 = TSize_ret_1 == 4u;
                    if (v_429) {
                        v_430 = v_423 * 4u;
                        v_431 = v_430 >> 2u;
                        v_432 = RB.data[v_431];
                        LoadBits_ret_1 = v_432;
                        break;
                    }
                    v_433 = TSize_ret_1 == 2u;
                    if (v_433) {
                        v_434 = v_423 >> 1u;
                        v_435 = v_434 * 4u;
                        v_436 = v_435 >> 2u;
                        v_437 = RB.data[v_436];
                        v_438 = v_423 & 1u;
                        v_439 = v_438 * 16u;
                        v_440 = v_439 & 31u;
                        v_441 = v_437 >> ((v_440 & 31u));
                        v_442 = v_441 & 65535u;
                        LoadBits_ret_1 = v_442;
                        break;
                    }
                    v_443 = v_423 >> 2u;
                    v_444 = v_443 * 4u;
                    v_445 = v_444 >> 2u;
                    v_446 = RB.data[v_445];
                    v_447 = v_423 & 3u;
                    v_448 = v_447 * 8u;
                    v_449 = v_448 & 31u;
                    v_450 = v_446 >> ((v_449 & 31u));
                    v_451 = v_450 & 255u;
                    LoadBits_ret_1 = v_451;
                    break;
                }
                while (true) {
                    if (v_424) {
                        while (true) {
                            v_452 = LoadBits_ret_1 & 32768u;
                            v_453 = v_452 << 16u;
                            v_454 = LoadBits_ret_1 >> 10u;
                            v_455 = v_454 & 31u;
                            v_456 = LoadBits_ret_1 & 1023u;
                            v_457 = v_455 == 31u;
                            if (v_457) {
                                v_458 = v_453 | 2139095040u;
                                v_459 = v_456 << 13u;
                                v_460 = v_458 | v_459;
                                v_461 = as_type<float>(v_460);
                                HalfToFloat_ret_1 = v_461;
                                break;
                            }
                            v_462 = v_455 == 0u;
                            if (v_462) {
                                v_463 = v_456 == 0u;
                                if (v_463) {
                                    v_464 = as_type<float>(v_453);
                                    HalfToFloat_ret_1 = v_464;
                                    break;
                                }
                                v_465 = float(v_456);
                                v_466 = v_465 * (5.9604645e-08f);
                                v_467 = as_type<uint>(v_466);
                                v_468 = v_467 | v_453;
                                v_469 = as_type<float>(v_468);
                                HalfToFloat_ret_1 = v_469;
                                break;
                            }
                            v_470 = v_455 + 112u;
                            v_471 = v_470 << 23u;
                            v_472 = v_453 | v_471;
                            v_473 = v_456 << 13u;
                            v_474 = v_472 | v_473;
                            v_475 = as_type<float>(v_474);
                            HalfToFloat_ret_1 = v_475;
                            break;
                        }
                        BitsToFloat_ret_1 = HalfToFloat_ret_1;
                        break;
                    }
                    v_476 = v_5 == 2u;
                    if (v_476) {
                        v_477 = LoadBits_ret_1 << 16u;
                        v_478 = as_type<float>(v_477);
                        BitsToFloat_ret_1 = v_478;
                        break;
                    }
                    v_479 = as_type<float>(LoadBits_ret_1);
                    BitsToFloat_ret_1 = v_479;
                    break;
                }
                v_480 = cond_3 * v_14;
                v_481 = v_302 + v_480;
                v_482 = v_481 + v_415;
                v_483 = v_482 + v_224;
                while (true) {
                    if (v_424) {
                        sc_11 = v_424;
                    } else {
                        v_484 = v_5 == 2u;
                        sc_11 = v_484;
                    }
                    if (sc_11) {
                        TSize_ret_2 = 2u;
                        break;
                    }
                    v_485 = v_5 == 6u;
                    if (v_485) {
                        sc_12 = v_485;
                    } else {
                        v_486 = v_5 == 7u;
                        sc_12 = v_486;
                    }
                    if (sc_12) {
                        TSize_ret_2 = 1u;
                        break;
                    }
                    v_487 = v_5 == 5u;
                    if (v_487) {
                        TSize_ret_2 = 8u;
                        break;
                    }
                    TSize_ret_2 = 4u;
                    break;
                }
                while (true) {
                    v_488 = TSize_ret_2 == 4u;
                    if (v_488) {
                        v_489 = v_483 * 4u;
                        v_490 = v_489 >> 2u;
                        v_491 = RB.data[v_490];
                        LoadBits_ret_2 = v_491;
                        break;
                    }
                    v_492 = TSize_ret_2 == 2u;
                    if (v_492) {
                        v_493 = v_483 >> 1u;
                        v_494 = v_493 * 4u;
                        v_495 = v_494 >> 2u;
                        v_496 = RB.data[v_495];
                        v_497 = v_483 & 1u;
                        v_498 = v_497 * 16u;
                        v_499 = v_498 & 31u;
                        v_500 = v_496 >> ((v_499 & 31u));
                        v_501 = v_500 & 65535u;
                        LoadBits_ret_2 = v_501;
                        break;
                    }
                    v_502 = v_483 >> 2u;
                    v_503 = v_502 * 4u;
                    v_504 = v_503 >> 2u;
                    v_505 = RB.data[v_504];
                    v_506 = v_483 & 3u;
                    v_507 = v_506 * 8u;
                    v_508 = v_507 & 31u;
                    v_509 = v_505 >> ((v_508 & 31u));
                    v_510 = v_509 & 255u;
                    LoadBits_ret_2 = v_510;
                    break;
                }
                while (true) {
                    if (v_424) {
                        while (true) {
                            v_511 = LoadBits_ret_2 & 32768u;
                            v_512 = v_511 << 16u;
                            v_513 = LoadBits_ret_2 >> 10u;
                            v_514 = v_513 & 31u;
                            v_515 = LoadBits_ret_2 & 1023u;
                            v_516 = v_514 == 31u;
                            if (v_516) {
                                v_517 = v_512 | 2139095040u;
                                v_518 = v_515 << 13u;
                                v_519 = v_517 | v_518;
                                v_520 = as_type<float>(v_519);
                                HalfToFloat_ret_2 = v_520;
                                break;
                            }
                            v_521 = v_514 == 0u;
                            if (v_521) {
                                v_522 = v_515 == 0u;
                                if (v_522) {
                                    v_523 = as_type<float>(v_512);
                                    HalfToFloat_ret_2 = v_523;
                                    break;
                                }
                                v_524 = float(v_515);
                                v_525 = v_524 * (5.9604645e-08f);
                                v_526 = as_type<uint>(v_525);
                                v_527 = v_526 | v_512;
                                v_528 = as_type<float>(v_527);
                                HalfToFloat_ret_2 = v_528;
                                break;
                            }
                            v_529 = v_514 + 112u;
                            v_530 = v_529 << 23u;
                            v_531 = v_512 | v_530;
                            v_532 = v_515 << 13u;
                            v_533 = v_531 | v_532;
                            v_534 = as_type<float>(v_533);
                            HalfToFloat_ret_2 = v_534;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_535 = v_5 == 2u;
                    if (v_535) {
                        v_536 = LoadBits_ret_2 << 16u;
                        v_537 = as_type<float>(v_536);
                        BitsToFloat_ret_2 = v_537;
                        break;
                    }
                    v_538 = as_type<float>(LoadBits_ret_2);
                    BitsToFloat_ret_2 = v_538;
                    break;
                }
                wb = BitsToFloat_ret_1;
                rb = BitsToFloat_ret_2;
            } else {
                wb = 0.0f;
                rb = 0.0f;
            }
            t_1 = gi_1;
            v_539 = rec[t_1];
            v_540 = v_421 + v_539;
            v_541 = v_540 + wb;
            v_542 = v_541 + rb;
            v_543 = v_542;
        } else {
            v_543 = 0.0f;
        }
        t_2 = gi_1;
        pre[t_2] = v_543;
        v_544 = gi_1 + 1u;
        gi_1 = v_544;
    }
    v_545 = v_1 == 0u;
    if (v_545) {
        v_546 = pre[0];
        v_547 = rp.clip;
        while (true) {
            v_548 = v_547 > 0.0f;
            if (v_548) {
                v_549 = as_type<uint>(v_546);
                v_550 = v_549 & 2139095040u;
                v_551 = v_550 == 2139095040u;
                if (v_551) {
                    v_552 = v_549 & 8388607u;
                    v_553 = v_552 != 0u;
                    sc_13 = v_553;
                } else {
                    sc_13 = v_551;
                }
                v_554 = !sc_13;
                sc_14 = v_554;
            } else {
                sc_14 = v_548;
            }
            if (sc_14) {
                v_555 = -v_547;
                v_556 = max(v_546, v_555);
                v_557 = min(v_556, v_547);
                RcClip_ret = v_557;
                break;
            }
            RcClip_ret = v_546;
            break;
        }
        while (true) {
            v_558 = v_338 == 0u;
            if (v_558) {
                v_559 = -RcClip_ret;
                v_560 = exp(v_559);
                v_561 = 1.0f + v_560;
                v_562 = 1.0f / v_561;
                RcAct_ret = v_562;
                break;
            }
            v_563 = v_338 == 1u;
            if (v_563) {
                v_564 = abs(RcClip_ret);
                v_565 = min(v_564, 20.0f);
                v_566 = ((-2.0f)) * v_565;
                v_567 = exp(v_566);
                v_568 = 1.0f - v_567;
                v_569 = 1.0f + v_567;
                v_570 = v_568 / v_569;
                v_571 = RcClip_ret < 0.0f;
                if (v_571) {
                    v_572 = -v_570;
                    cond_11 = v_572;
                } else {
                    v_573 = as_type<uint>(RcClip_ret);
                    v_574 = v_573 & 2139095040u;
                    v_575 = v_574 == 2139095040u;
                    if (v_575) {
                        v_576 = v_573 & 8388607u;
                        v_577 = v_576 != 0u;
                        sc_15 = v_577;
                    } else {
                        sc_15 = v_575;
                    }
                    if (sc_15) {
                        cond_12 = RcClip_ret;
                    } else {
                        cond_12 = v_570;
                    }
                    cond_11 = cond_12;
                }
                RcAct_ret = cond_11;
                break;
            }
            v_578 = v_338 == 2u;
            if (v_578) {
                v_579 = as_type<uint>(RcClip_ret);
                v_580 = v_579 & 2139095040u;
                v_581 = v_580 == 2139095040u;
                if (v_581) {
                    v_582 = v_579 & 8388607u;
                    v_583 = v_582 != 0u;
                    sc_16 = v_583;
                } else {
                    sc_16 = v_581;
                }
                if (sc_16) {
                    cond_13 = RcClip_ret;
                } else {
                    v_584 = max(RcClip_ret, 0.0f);
                    cond_13 = v_584;
                }
                RcAct_ret = cond_13;
                break;
            }
            v_585 = v_338 == 3u;
            if (v_585) {
                v_586 = SlotAlpha_ret * RcClip_ret;
                v_587 = v_586 + SlotBeta_ret;
                RcAct_ret = v_587;
                break;
            }
            v_588 = v_338 == 4u;
            if (v_588) {
                v_589 = SlotAlpha_ret * RcClip_ret;
                v_590 = RcClip_ret < 0.0f;
                if (v_590) {
                    cond_14 = v_589;
                } else {
                    cond_14 = RcClip_ret;
                }
                RcAct_ret = cond_14;
                break;
            }
            v_591 = v_338 == 5u;
            if (v_591) {
                v_592 = RcClip_ret > SlotAlpha_ret;
                if (v_592) {
                    cond_15 = RcClip_ret;
                } else {
                    cond_15 = 0.0f;
                }
                RcAct_ret = cond_15;
                break;
            }
            v_593 = v_338 == 6u;
            if (v_593) {
                v_594 = SlotBeta_ret * RcClip_ret;
                v_595 = abs(v_594);
                v_596 = min(v_595, 20.0f);
                v_597 = ((-2.0f)) * v_596;
                v_598 = exp(v_597);
                v_599 = 1.0f - v_598;
                v_600 = 1.0f + v_598;
                v_601 = v_599 / v_600;
                v_602 = v_594 < 0.0f;
                if (v_602) {
                    v_603 = -v_601;
                    cond_16 = v_603;
                } else {
                    v_604 = as_type<uint>(v_594);
                    v_605 = v_604 & 2139095040u;
                    v_606 = v_605 == 2139095040u;
                    if (v_606) {
                        v_607 = v_604 & 8388607u;
                        v_608 = v_607 != 0u;
                        sc_17 = v_608;
                    } else {
                        sc_17 = v_606;
                    }
                    if (sc_17) {
                        cond_17 = v_594;
                    } else {
                        cond_17 = v_601;
                    }
                    cond_16 = cond_17;
                }
                v_609 = SlotAlpha_ret * cond_16;
                RcAct_ret = v_609;
                break;
            }
            v_610 = v_338 == 7u;
            if (v_610) {
                v_611 = SlotAlpha_ret * RcClip_ret;
                v_612 = v_611 + SlotBeta_ret;
                v_613 = max(0.0f, v_612);
                v_614 = min(1.0f, v_613);
                RcAct_ret = v_614;
                break;
            }
            v_615 = v_338 == 8u;
            if (v_615) {
                v_616 = RcClip_ret >= 0.0f;
                if (v_616) {
                    cond_18 = RcClip_ret;
                } else {
                    v_617 = exp(RcClip_ret);
                    v_618 = v_617 - 1.0f;
                    v_619 = SlotAlpha_ret * v_618;
                    cond_18 = v_619;
                }
                RcAct_ret = cond_18;
                break;
            }
            v_620 = v_338 == 9u;
            if (v_620) {
                v_621 = abs(RcClip_ret);
                v_622 = 1.0f + v_621;
                v_623 = RcClip_ret / v_622;
                RcAct_ret = v_623;
                break;
            }
            v_624 = max(RcClip_ret, 0.0f);
            v_625 = abs(RcClip_ret);
            v_626 = -v_625;
            v_627 = exp(v_626);
            v_628 = 1.0f + v_627;
            v_629 = log(v_628);
            v_630 = v_624 + v_629;
            RcAct_ret = v_630;
            break;
        }
        v_631 = v_257 * 4u;
        v_632 = v_631 >> 2u;
        v_633 = as_type<uint>(RcAct_ret);
        RS.data[v_632] = v_633;
    } else {
        if (v_8) {
            v_634 = v_260 * 4u;
            v_635 = v_634 >> 2u;
            v_636 = RS.data[v_635];
            v_637 = as_type<float>(v_636);
            v_638 = v & 32u;
            v_639 = v_638 != 0u;
            if (v_639) {
                v_640 = rp.po;
                v_641 = v_29 * 3u;
                v_642 = v_641 * v_14;
                v_643 = v_640 + v_642;
                v_644 = v_643 + v_224;
                while (true) {
                    v_645 = v_5 == 1u;
                    if (v_645) {
                        sc_18 = v_645;
                    } else {
                        v_646 = v_5 == 2u;
                        sc_18 = v_646;
                    }
                    if (sc_18) {
                        TSize_ret_3 = 2u;
                        break;
                    }
                    v_647 = v_5 == 6u;
                    if (v_647) {
                        sc_19 = v_647;
                    } else {
                        v_648 = v_5 == 7u;
                        sc_19 = v_648;
                    }
                    if (sc_19) {
                        TSize_ret_3 = 1u;
                        break;
                    }
                    v_649 = v_5 == 5u;
                    if (v_649) {
                        TSize_ret_3 = 8u;
                        break;
                    }
                    TSize_ret_3 = 4u;
                    break;
                }
                while (true) {
                    v_650 = TSize_ret_3 == 4u;
                    if (v_650) {
                        v_651 = v_644 * 4u;
                        v_652 = v_651 >> 2u;
                        v_653 = RP.data[v_652];
                        LoadBits_ret_3 = v_653;
                        break;
                    }
                    v_654 = TSize_ret_3 == 2u;
                    if (v_654) {
                        v_655 = v_644 >> 1u;
                        v_656 = v_655 * 4u;
                        v_657 = v_656 >> 2u;
                        v_658 = RP.data[v_657];
                        v_659 = v_644 & 1u;
                        v_660 = v_659 * 16u;
                        v_661 = v_660 & 31u;
                        v_662 = v_658 >> ((v_661 & 31u));
                        v_663 = v_662 & 65535u;
                        LoadBits_ret_3 = v_663;
                        break;
                    }
                    v_664 = v_644 >> 2u;
                    v_665 = v_664 * 4u;
                    v_666 = v_665 >> 2u;
                    v_667 = RP.data[v_666];
                    v_668 = v_644 & 3u;
                    v_669 = v_668 * 8u;
                    v_670 = v_669 & 31u;
                    v_671 = v_667 >> ((v_670 & 31u));
                    v_672 = v_671 & 255u;
                    LoadBits_ret_3 = v_672;
                    break;
                }
                while (true) {
                    if (v_645) {
                        while (true) {
                            v_673 = LoadBits_ret_3 & 32768u;
                            v_674 = v_673 << 16u;
                            v_675 = LoadBits_ret_3 >> 10u;
                            v_676 = v_675 & 31u;
                            v_677 = LoadBits_ret_3 & 1023u;
                            v_678 = v_676 == 31u;
                            if (v_678) {
                                v_679 = v_674 | 2139095040u;
                                v_680 = v_677 << 13u;
                                v_681 = v_679 | v_680;
                                v_682 = as_type<float>(v_681);
                                HalfToFloat_ret_3 = v_682;
                                break;
                            }
                            v_683 = v_676 == 0u;
                            if (v_683) {
                                v_684 = v_677 == 0u;
                                if (v_684) {
                                    v_685 = as_type<float>(v_674);
                                    HalfToFloat_ret_3 = v_685;
                                    break;
                                }
                                v_686 = float(v_677);
                                v_687 = v_686 * (5.9604645e-08f);
                                v_688 = as_type<uint>(v_687);
                                v_689 = v_688 | v_674;
                                v_690 = as_type<float>(v_689);
                                HalfToFloat_ret_3 = v_690;
                                break;
                            }
                            v_691 = v_676 + 112u;
                            v_692 = v_691 << 23u;
                            v_693 = v_674 | v_692;
                            v_694 = v_677 << 13u;
                            v_695 = v_693 | v_694;
                            v_696 = as_type<float>(v_695);
                            HalfToFloat_ret_3 = v_696;
                            break;
                        }
                        BitsToFloat_ret_3 = HalfToFloat_ret_3;
                        break;
                    }
                    v_697 = v_5 == 2u;
                    if (v_697) {
                        v_698 = LoadBits_ret_3 << 16u;
                        v_699 = as_type<float>(v_698);
                        BitsToFloat_ret_3 = v_699;
                        break;
                    }
                    v_700 = as_type<float>(LoadBits_ret_3);
                    BitsToFloat_ret_3 = v_700;
                    break;
                }
                v_701 = v_643 + v_14;
                v_702 = v_701 + v_224;
                while (true) {
                    if (v_645) {
                        sc_20 = v_645;
                    } else {
                        v_703 = v_5 == 2u;
                        sc_20 = v_703;
                    }
                    if (sc_20) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_704 = v_5 == 6u;
                    if (v_704) {
                        sc_21 = v_704;
                    } else {
                        v_705 = v_5 == 7u;
                        sc_21 = v_705;
                    }
                    if (sc_21) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_706 = v_5 == 5u;
                    if (v_706) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_707 = TSize_ret_4 == 4u;
                    if (v_707) {
                        v_708 = v_702 * 4u;
                        v_709 = v_708 >> 2u;
                        v_710 = RP.data[v_709];
                        LoadBits_ret_4 = v_710;
                        break;
                    }
                    v_711 = TSize_ret_4 == 2u;
                    if (v_711) {
                        v_712 = v_702 >> 1u;
                        v_713 = v_712 * 4u;
                        v_714 = v_713 >> 2u;
                        v_715 = RP.data[v_714];
                        v_716 = v_702 & 1u;
                        v_717 = v_716 * 16u;
                        v_718 = v_717 & 31u;
                        v_719 = v_715 >> ((v_718 & 31u));
                        v_720 = v_719 & 65535u;
                        LoadBits_ret_4 = v_720;
                        break;
                    }
                    v_721 = v_702 >> 2u;
                    v_722 = v_721 * 4u;
                    v_723 = v_722 >> 2u;
                    v_724 = RP.data[v_723];
                    v_725 = v_702 & 3u;
                    v_726 = v_725 * 8u;
                    v_727 = v_726 & 31u;
                    v_728 = v_724 >> ((v_727 & 31u));
                    v_729 = v_728 & 255u;
                    LoadBits_ret_4 = v_729;
                    break;
                }
                while (true) {
                    if (v_645) {
                        while (true) {
                            v_730 = LoadBits_ret_4 & 32768u;
                            v_731 = v_730 << 16u;
                            v_732 = LoadBits_ret_4 >> 10u;
                            v_733 = v_732 & 31u;
                            v_734 = LoadBits_ret_4 & 1023u;
                            v_735 = v_733 == 31u;
                            if (v_735) {
                                v_736 = v_731 | 2139095040u;
                                v_737 = v_734 << 13u;
                                v_738 = v_736 | v_737;
                                v_739 = as_type<float>(v_738);
                                HalfToFloat_ret_4 = v_739;
                                break;
                            }
                            v_740 = v_733 == 0u;
                            if (v_740) {
                                v_741 = v_734 == 0u;
                                if (v_741) {
                                    v_742 = as_type<float>(v_731);
                                    HalfToFloat_ret_4 = v_742;
                                    break;
                                }
                                v_743 = float(v_734);
                                v_744 = v_743 * (5.9604645e-08f);
                                v_745 = as_type<uint>(v_744);
                                v_746 = v_745 | v_731;
                                v_747 = as_type<float>(v_746);
                                HalfToFloat_ret_4 = v_747;
                                break;
                            }
                            v_748 = v_733 + 112u;
                            v_749 = v_748 << 23u;
                            v_750 = v_731 | v_749;
                            v_751 = v_734 << 13u;
                            v_752 = v_750 | v_751;
                            v_753 = as_type<float>(v_752);
                            HalfToFloat_ret_4 = v_753;
                            break;
                        }
                        BitsToFloat_ret_4 = HalfToFloat_ret_4;
                        break;
                    }
                    v_754 = v_5 == 2u;
                    if (v_754) {
                        v_755 = LoadBits_ret_4 << 16u;
                        v_756 = as_type<float>(v_755);
                        BitsToFloat_ret_4 = v_756;
                        break;
                    }
                    v_757 = as_type<float>(LoadBits_ret_4);
                    BitsToFloat_ret_4 = v_757;
                    break;
                }
                v_758 = 2u * v_14;
                v_759 = v_643 + v_758;
                v_760 = v_759 + v_224;
                while (true) {
                    if (v_645) {
                        sc_22 = v_645;
                    } else {
                        v_761 = v_5 == 2u;
                        sc_22 = v_761;
                    }
                    if (sc_22) {
                        TSize_ret_5 = 2u;
                        break;
                    }
                    v_762 = v_5 == 6u;
                    if (v_762) {
                        sc_23 = v_762;
                    } else {
                        v_763 = v_5 == 7u;
                        sc_23 = v_763;
                    }
                    if (sc_23) {
                        TSize_ret_5 = 1u;
                        break;
                    }
                    v_764 = v_5 == 5u;
                    if (v_764) {
                        TSize_ret_5 = 8u;
                        break;
                    }
                    TSize_ret_5 = 4u;
                    break;
                }
                while (true) {
                    v_765 = TSize_ret_5 == 4u;
                    if (v_765) {
                        v_766 = v_760 * 4u;
                        v_767 = v_766 >> 2u;
                        v_768 = RP.data[v_767];
                        LoadBits_ret_5 = v_768;
                        break;
                    }
                    v_769 = TSize_ret_5 == 2u;
                    if (v_769) {
                        v_770 = v_760 >> 1u;
                        v_771 = v_770 * 4u;
                        v_772 = v_771 >> 2u;
                        v_773 = RP.data[v_772];
                        v_774 = v_760 & 1u;
                        v_775 = v_774 * 16u;
                        v_776 = v_775 & 31u;
                        v_777 = v_773 >> ((v_776 & 31u));
                        v_778 = v_777 & 65535u;
                        LoadBits_ret_5 = v_778;
                        break;
                    }
                    v_779 = v_760 >> 2u;
                    v_780 = v_779 * 4u;
                    v_781 = v_780 >> 2u;
                    v_782 = RP.data[v_781];
                    v_783 = v_760 & 3u;
                    v_784 = v_783 * 8u;
                    v_785 = v_784 & 31u;
                    v_786 = v_782 >> ((v_785 & 31u));
                    v_787 = v_786 & 255u;
                    LoadBits_ret_5 = v_787;
                    break;
                }
                while (true) {
                    if (v_645) {
                        while (true) {
                            v_788 = LoadBits_ret_5 & 32768u;
                            v_789 = v_788 << 16u;
                            v_790 = LoadBits_ret_5 >> 10u;
                            v_791 = v_790 & 31u;
                            v_792 = LoadBits_ret_5 & 1023u;
                            v_793 = v_791 == 31u;
                            if (v_793) {
                                v_794 = v_789 | 2139095040u;
                                v_795 = v_792 << 13u;
                                v_796 = v_794 | v_795;
                                v_797 = as_type<float>(v_796);
                                HalfToFloat_ret_5 = v_797;
                                break;
                            }
                            v_798 = v_791 == 0u;
                            if (v_798) {
                                v_799 = v_792 == 0u;
                                if (v_799) {
                                    v_800 = as_type<float>(v_789);
                                    HalfToFloat_ret_5 = v_800;
                                    break;
                                }
                                v_801 = float(v_792);
                                v_802 = v_801 * (5.9604645e-08f);
                                v_803 = as_type<uint>(v_802);
                                v_804 = v_803 | v_789;
                                v_805 = as_type<float>(v_804);
                                HalfToFloat_ret_5 = v_805;
                                break;
                            }
                            v_806 = v_791 + 112u;
                            v_807 = v_806 << 23u;
                            v_808 = v_789 | v_807;
                            v_809 = v_792 << 13u;
                            v_810 = v_808 | v_809;
                            v_811 = as_type<float>(v_810);
                            HalfToFloat_ret_5 = v_811;
                            break;
                        }
                        BitsToFloat_ret_5 = HalfToFloat_ret_5;
                        break;
                    }
                    v_812 = v_5 == 2u;
                    if (v_812) {
                        v_813 = LoadBits_ret_5 << 16u;
                        v_814 = as_type<float>(v_813);
                        BitsToFloat_ret_5 = v_814;
                        break;
                    }
                    v_815 = as_type<float>(LoadBits_ret_5);
                    BitsToFloat_ret_5 = v_815;
                    break;
                }
                pi = BitsToFloat_ret_3;
                po = BitsToFloat_ret_4;
                pf = BitsToFloat_ret_5;
            } else {
                pi = 0.0f;
                po = 0.0f;
                pf = 0.0f;
            }
            v_816 = pi * v_637;
            v_817 = pre[0];
            v_818 = v_817 + v_816;
            v_819 = rp.clip;
            while (true) {
                v_820 = v_819 > 0.0f;
                if (v_820) {
                    v_821 = as_type<uint>(v_818);
                    v_822 = v_821 & 2139095040u;
                    v_823 = v_822 == 2139095040u;
                    if (v_823) {
                        v_824 = v_821 & 8388607u;
                        v_825 = v_824 != 0u;
                        sc_24 = v_825;
                    } else {
                        sc_24 = v_823;
                    }
                    v_826 = !sc_24;
                    sc_25 = v_826;
                } else {
                    sc_25 = v_820;
                }
                if (sc_25) {
                    v_827 = -v_819;
                    v_828 = max(v_818, v_827);
                    v_829 = min(v_828, v_819);
                    RcClip_ret_1 = v_829;
                    break;
                }
                RcClip_ret_1 = v_818;
                break;
            }
            while (true) {
                v_830 = v_338 == 0u;
                if (v_830) {
                    v_831 = -RcClip_ret_1;
                    v_832 = exp(v_831);
                    v_833 = 1.0f + v_832;
                    v_834 = 1.0f / v_833;
                    RcAct_ret_1 = v_834;
                    break;
                }
                v_835 = v_338 == 1u;
                if (v_835) {
                    v_836 = abs(RcClip_ret_1);
                    v_837 = min(v_836, 20.0f);
                    v_838 = ((-2.0f)) * v_837;
                    v_839 = exp(v_838);
                    v_840 = 1.0f - v_839;
                    v_841 = 1.0f + v_839;
                    v_842 = v_840 / v_841;
                    v_843 = RcClip_ret_1 < 0.0f;
                    if (v_843) {
                        v_844 = -v_842;
                        cond_19 = v_844;
                    } else {
                        v_845 = as_type<uint>(RcClip_ret_1);
                        v_846 = v_845 & 2139095040u;
                        v_847 = v_846 == 2139095040u;
                        if (v_847) {
                            v_848 = v_845 & 8388607u;
                            v_849 = v_848 != 0u;
                            sc_26 = v_849;
                        } else {
                            sc_26 = v_847;
                        }
                        if (sc_26) {
                            cond_20 = RcClip_ret_1;
                        } else {
                            cond_20 = v_842;
                        }
                        cond_19 = cond_20;
                    }
                    RcAct_ret_1 = cond_19;
                    break;
                }
                v_850 = v_338 == 2u;
                if (v_850) {
                    v_851 = as_type<uint>(RcClip_ret_1);
                    v_852 = v_851 & 2139095040u;
                    v_853 = v_852 == 2139095040u;
                    if (v_853) {
                        v_854 = v_851 & 8388607u;
                        v_855 = v_854 != 0u;
                        sc_27 = v_855;
                    } else {
                        sc_27 = v_853;
                    }
                    if (sc_27) {
                        cond_21 = RcClip_ret_1;
                    } else {
                        v_856 = max(RcClip_ret_1, 0.0f);
                        cond_21 = v_856;
                    }
                    RcAct_ret_1 = cond_21;
                    break;
                }
                v_857 = v_338 == 3u;
                if (v_857) {
                    v_858 = SlotAlpha_ret * RcClip_ret_1;
                    v_859 = v_858 + SlotBeta_ret;
                    RcAct_ret_1 = v_859;
                    break;
                }
                v_860 = v_338 == 4u;
                if (v_860) {
                    v_861 = SlotAlpha_ret * RcClip_ret_1;
                    v_862 = RcClip_ret_1 < 0.0f;
                    if (v_862) {
                        cond_22 = v_861;
                    } else {
                        cond_22 = RcClip_ret_1;
                    }
                    RcAct_ret_1 = cond_22;
                    break;
                }
                v_863 = v_338 == 5u;
                if (v_863) {
                    v_864 = RcClip_ret_1 > SlotAlpha_ret;
                    if (v_864) {
                        cond_23 = RcClip_ret_1;
                    } else {
                        cond_23 = 0.0f;
                    }
                    RcAct_ret_1 = cond_23;
                    break;
                }
                v_865 = v_338 == 6u;
                if (v_865) {
                    v_866 = SlotBeta_ret * RcClip_ret_1;
                    v_867 = abs(v_866);
                    v_868 = min(v_867, 20.0f);
                    v_869 = ((-2.0f)) * v_868;
                    v_870 = exp(v_869);
                    v_871 = 1.0f - v_870;
                    v_872 = 1.0f + v_870;
                    v_873 = v_871 / v_872;
                    v_874 = v_866 < 0.0f;
                    if (v_874) {
                        v_875 = -v_873;
                        cond_24 = v_875;
                    } else {
                        v_876 = as_type<uint>(v_866);
                        v_877 = v_876 & 2139095040u;
                        v_878 = v_877 == 2139095040u;
                        if (v_878) {
                            v_879 = v_876 & 8388607u;
                            v_880 = v_879 != 0u;
                            sc_28 = v_880;
                        } else {
                            sc_28 = v_878;
                        }
                        if (sc_28) {
                            cond_25 = v_866;
                        } else {
                            cond_25 = v_873;
                        }
                        cond_24 = cond_25;
                    }
                    v_881 = SlotAlpha_ret * cond_24;
                    RcAct_ret_1 = v_881;
                    break;
                }
                v_882 = v_338 == 7u;
                if (v_882) {
                    v_883 = SlotAlpha_ret * RcClip_ret_1;
                    v_884 = v_883 + SlotBeta_ret;
                    v_885 = max(0.0f, v_884);
                    v_886 = min(1.0f, v_885);
                    RcAct_ret_1 = v_886;
                    break;
                }
                v_887 = v_338 == 8u;
                if (v_887) {
                    v_888 = RcClip_ret_1 >= 0.0f;
                    if (v_888) {
                        cond_26 = RcClip_ret_1;
                    } else {
                        v_889 = exp(RcClip_ret_1);
                        v_890 = v_889 - 1.0f;
                        v_891 = SlotAlpha_ret * v_890;
                        cond_26 = v_891;
                    }
                    RcAct_ret_1 = cond_26;
                    break;
                }
                v_892 = v_338 == 9u;
                if (v_892) {
                    v_893 = abs(RcClip_ret_1);
                    v_894 = 1.0f + v_893;
                    v_895 = RcClip_ret_1 / v_894;
                    RcAct_ret_1 = v_895;
                    break;
                }
                v_896 = max(RcClip_ret_1, 0.0f);
                v_897 = abs(RcClip_ret_1);
                v_898 = -v_897;
                v_899 = exp(v_898);
                v_900 = 1.0f + v_899;
                v_901 = log(v_900);
                v_902 = v_896 + v_901;
                RcAct_ret_1 = v_902;
                break;
            }
            v_903 = 1.0f - RcAct_ret_1;
            v_904 = v & 8u;
            v_905 = v_904 == 0u;
            if (v_905) {
                v_906 = pf * v_637;
                v_907 = pre[2];
                v_908 = v_907 + v_906;
                while (true) {
                    if (v_820) {
                        v_909 = as_type<uint>(v_908);
                        v_910 = v_909 & 2139095040u;
                        v_911 = v_910 == 2139095040u;
                        if (v_911) {
                            v_912 = v_909 & 8388607u;
                            v_913 = v_912 != 0u;
                            sc_29 = v_913;
                        } else {
                            sc_29 = v_911;
                        }
                        v_914 = !sc_29;
                        sc_30 = v_914;
                    } else {
                        sc_30 = v_820;
                    }
                    if (sc_30) {
                        v_915 = -v_819;
                        v_916 = max(v_908, v_915);
                        v_917 = min(v_916, v_819);
                        RcClip_ret_2 = v_917;
                        break;
                    }
                    RcClip_ret_2 = v_908;
                    break;
                }
                while (true) {
                    if (v_830) {
                        v_918 = -RcClip_ret_2;
                        v_919 = exp(v_918);
                        v_920 = 1.0f + v_919;
                        v_921 = 1.0f / v_920;
                        RcAct_ret_2 = v_921;
                        break;
                    }
                    v_922 = v_338 == 1u;
                    if (v_922) {
                        v_923 = abs(RcClip_ret_2);
                        v_924 = min(v_923, 20.0f);
                        v_925 = ((-2.0f)) * v_924;
                        v_926 = exp(v_925);
                        v_927 = 1.0f - v_926;
                        v_928 = 1.0f + v_926;
                        v_929 = v_927 / v_928;
                        v_930 = RcClip_ret_2 < 0.0f;
                        if (v_930) {
                            v_931 = -v_929;
                            cond_27 = v_931;
                        } else {
                            v_932 = as_type<uint>(RcClip_ret_2);
                            v_933 = v_932 & 2139095040u;
                            v_934 = v_933 == 2139095040u;
                            if (v_934) {
                                v_935 = v_932 & 8388607u;
                                v_936 = v_935 != 0u;
                                sc_31 = v_936;
                            } else {
                                sc_31 = v_934;
                            }
                            if (sc_31) {
                                cond_28 = RcClip_ret_2;
                            } else {
                                cond_28 = v_929;
                            }
                            cond_27 = cond_28;
                        }
                        RcAct_ret_2 = cond_27;
                        break;
                    }
                    v_937 = v_338 == 2u;
                    if (v_937) {
                        v_938 = as_type<uint>(RcClip_ret_2);
                        v_939 = v_938 & 2139095040u;
                        v_940 = v_939 == 2139095040u;
                        if (v_940) {
                            v_941 = v_938 & 8388607u;
                            v_942 = v_941 != 0u;
                            sc_32 = v_942;
                        } else {
                            sc_32 = v_940;
                        }
                        if (sc_32) {
                            cond_29 = RcClip_ret_2;
                        } else {
                            v_943 = max(RcClip_ret_2, 0.0f);
                            cond_29 = v_943;
                        }
                        RcAct_ret_2 = cond_29;
                        break;
                    }
                    v_944 = v_338 == 3u;
                    if (v_944) {
                        v_945 = SlotAlpha_ret * RcClip_ret_2;
                        v_946 = v_945 + SlotBeta_ret;
                        RcAct_ret_2 = v_946;
                        break;
                    }
                    v_947 = v_338 == 4u;
                    if (v_947) {
                        v_948 = SlotAlpha_ret * RcClip_ret_2;
                        v_949 = RcClip_ret_2 < 0.0f;
                        if (v_949) {
                            cond_30 = v_948;
                        } else {
                            cond_30 = RcClip_ret_2;
                        }
                        RcAct_ret_2 = cond_30;
                        break;
                    }
                    v_950 = v_338 == 5u;
                    if (v_950) {
                        v_951 = RcClip_ret_2 > SlotAlpha_ret;
                        if (v_951) {
                            cond_31 = RcClip_ret_2;
                        } else {
                            cond_31 = 0.0f;
                        }
                        RcAct_ret_2 = cond_31;
                        break;
                    }
                    v_952 = v_338 == 6u;
                    if (v_952) {
                        v_953 = SlotBeta_ret * RcClip_ret_2;
                        v_954 = abs(v_953);
                        v_955 = min(v_954, 20.0f);
                        v_956 = ((-2.0f)) * v_955;
                        v_957 = exp(v_956);
                        v_958 = 1.0f - v_957;
                        v_959 = 1.0f + v_957;
                        v_960 = v_958 / v_959;
                        v_961 = v_953 < 0.0f;
                        if (v_961) {
                            v_962 = -v_960;
                            cond_32 = v_962;
                        } else {
                            v_963 = as_type<uint>(v_953);
                            v_964 = v_963 & 2139095040u;
                            v_965 = v_964 == 2139095040u;
                            if (v_965) {
                                v_966 = v_963 & 8388607u;
                                v_967 = v_966 != 0u;
                                sc_33 = v_967;
                            } else {
                                sc_33 = v_965;
                            }
                            if (sc_33) {
                                cond_33 = v_953;
                            } else {
                                cond_33 = v_960;
                            }
                            cond_32 = cond_33;
                        }
                        v_968 = SlotAlpha_ret * cond_32;
                        RcAct_ret_2 = v_968;
                        break;
                    }
                    v_969 = v_338 == 7u;
                    if (v_969) {
                        v_970 = SlotAlpha_ret * RcClip_ret_2;
                        v_971 = v_970 + SlotBeta_ret;
                        v_972 = max(0.0f, v_971);
                        v_973 = min(1.0f, v_972);
                        RcAct_ret_2 = v_973;
                        break;
                    }
                    v_974 = v_338 == 8u;
                    if (v_974) {
                        v_975 = RcClip_ret_2 >= 0.0f;
                        if (v_975) {
                            cond_34 = RcClip_ret_2;
                        } else {
                            v_976 = exp(RcClip_ret_2);
                            v_977 = v_976 - 1.0f;
                            v_978 = SlotAlpha_ret * v_977;
                            cond_34 = v_978;
                        }
                        RcAct_ret_2 = cond_34;
                        break;
                    }
                    v_979 = v_338 == 9u;
                    if (v_979) {
                        v_980 = abs(RcClip_ret_2);
                        v_981 = 1.0f + v_980;
                        v_982 = RcClip_ret_2 / v_981;
                        RcAct_ret_2 = v_982;
                        break;
                    }
                    v_983 = max(RcClip_ret_2, 0.0f);
                    v_984 = abs(RcClip_ret_2);
                    v_985 = -v_984;
                    v_986 = exp(v_985);
                    v_987 = 1.0f + v_986;
                    v_988 = log(v_987);
                    v_989 = v_983 + v_988;
                    RcAct_ret_2 = v_989;
                    break;
                }
                fg = RcAct_ret_2;
            } else {
                fg = v_903;
            }
            v_990 = pre[3];
            while (true) {
                if (v_820) {
                    v_991 = as_type<uint>(v_990);
                    v_992 = v_991 & 2139095040u;
                    v_993 = v_992 == 2139095040u;
                    if (v_993) {
                        v_994 = v_991 & 8388607u;
                        v_995 = v_994 != 0u;
                        sc_34 = v_995;
                    } else {
                        sc_34 = v_993;
                    }
                    v_996 = !sc_34;
                    sc_35 = v_996;
                } else {
                    sc_35 = v_820;
                }
                if (sc_35) {
                    v_997 = -v_819;
                    v_998 = max(v_990, v_997);
                    v_999 = min(v_998, v_819);
                    RcClip_ret_3 = v_999;
                    break;
                }
                RcClip_ret_3 = v_990;
                break;
            }
            while (true) {
                v_1000 = v_343 == 0u;
                if (v_1000) {
                    v_1001 = -RcClip_ret_3;
                    v_1002 = exp(v_1001);
                    v_1003 = 1.0f + v_1002;
                    v_1004 = 1.0f / v_1003;
                    RcAct_ret_3 = v_1004;
                    break;
                }
                v_1005 = v_343 == 1u;
                if (v_1005) {
                    v_1006 = abs(RcClip_ret_3);
                    v_1007 = min(v_1006, 20.0f);
                    v_1008 = ((-2.0f)) * v_1007;
                    v_1009 = exp(v_1008);
                    v_1010 = 1.0f - v_1009;
                    v_1011 = 1.0f + v_1009;
                    v_1012 = v_1010 / v_1011;
                    v_1013 = RcClip_ret_3 < 0.0f;
                    if (v_1013) {
                        v_1014 = -v_1012;
                        cond_35 = v_1014;
                    } else {
                        v_1015 = as_type<uint>(RcClip_ret_3);
                        v_1016 = v_1015 & 2139095040u;
                        v_1017 = v_1016 == 2139095040u;
                        if (v_1017) {
                            v_1018 = v_1015 & 8388607u;
                            v_1019 = v_1018 != 0u;
                            sc_36 = v_1019;
                        } else {
                            sc_36 = v_1017;
                        }
                        if (sc_36) {
                            cond_36 = RcClip_ret_3;
                        } else {
                            cond_36 = v_1012;
                        }
                        cond_35 = cond_36;
                    }
                    RcAct_ret_3 = cond_35;
                    break;
                }
                v_1020 = v_343 == 2u;
                if (v_1020) {
                    v_1021 = as_type<uint>(RcClip_ret_3);
                    v_1022 = v_1021 & 2139095040u;
                    v_1023 = v_1022 == 2139095040u;
                    if (v_1023) {
                        v_1024 = v_1021 & 8388607u;
                        v_1025 = v_1024 != 0u;
                        sc_37 = v_1025;
                    } else {
                        sc_37 = v_1023;
                    }
                    if (sc_37) {
                        cond_37 = RcClip_ret_3;
                    } else {
                        v_1026 = max(RcClip_ret_3, 0.0f);
                        cond_37 = v_1026;
                    }
                    RcAct_ret_3 = cond_37;
                    break;
                }
                v_1027 = v_343 == 3u;
                if (v_1027) {
                    v_1028 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_1029 = v_1028 + SlotBeta_ret_1;
                    RcAct_ret_3 = v_1029;
                    break;
                }
                v_1030 = v_343 == 4u;
                if (v_1030) {
                    v_1031 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_1032 = RcClip_ret_3 < 0.0f;
                    if (v_1032) {
                        cond_38 = v_1031;
                    } else {
                        cond_38 = RcClip_ret_3;
                    }
                    RcAct_ret_3 = cond_38;
                    break;
                }
                v_1033 = v_343 == 5u;
                if (v_1033) {
                    v_1034 = RcClip_ret_3 > SlotAlpha_ret_1;
                    if (v_1034) {
                        cond_39 = RcClip_ret_3;
                    } else {
                        cond_39 = 0.0f;
                    }
                    RcAct_ret_3 = cond_39;
                    break;
                }
                v_1035 = v_343 == 6u;
                if (v_1035) {
                    v_1036 = SlotBeta_ret_1 * RcClip_ret_3;
                    v_1037 = abs(v_1036);
                    v_1038 = min(v_1037, 20.0f);
                    v_1039 = ((-2.0f)) * v_1038;
                    v_1040 = exp(v_1039);
                    v_1041 = 1.0f - v_1040;
                    v_1042 = 1.0f + v_1040;
                    v_1043 = v_1041 / v_1042;
                    v_1044 = v_1036 < 0.0f;
                    if (v_1044) {
                        v_1045 = -v_1043;
                        cond_40 = v_1045;
                    } else {
                        v_1046 = as_type<uint>(v_1036);
                        v_1047 = v_1046 & 2139095040u;
                        v_1048 = v_1047 == 2139095040u;
                        if (v_1048) {
                            v_1049 = v_1046 & 8388607u;
                            v_1050 = v_1049 != 0u;
                            sc_38 = v_1050;
                        } else {
                            sc_38 = v_1048;
                        }
                        if (sc_38) {
                            cond_41 = v_1036;
                        } else {
                            cond_41 = v_1043;
                        }
                        cond_40 = cond_41;
                    }
                    v_1051 = SlotAlpha_ret_1 * cond_40;
                    RcAct_ret_3 = v_1051;
                    break;
                }
                v_1052 = v_343 == 7u;
                if (v_1052) {
                    v_1053 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_1054 = v_1053 + SlotBeta_ret_1;
                    v_1055 = max(0.0f, v_1054);
                    v_1056 = min(1.0f, v_1055);
                    RcAct_ret_3 = v_1056;
                    break;
                }
                v_1057 = v_343 == 8u;
                if (v_1057) {
                    v_1058 = RcClip_ret_3 >= 0.0f;
                    if (v_1058) {
                        cond_42 = RcClip_ret_3;
                    } else {
                        v_1059 = exp(RcClip_ret_3);
                        v_1060 = v_1059 - 1.0f;
                        v_1061 = SlotAlpha_ret_1 * v_1060;
                        cond_42 = v_1061;
                    }
                    RcAct_ret_3 = cond_42;
                    break;
                }
                v_1062 = v_343 == 9u;
                if (v_1062) {
                    v_1063 = abs(RcClip_ret_3);
                    v_1064 = 1.0f + v_1063;
                    v_1065 = RcClip_ret_3 / v_1064;
                    RcAct_ret_3 = v_1065;
                    break;
                }
                v_1066 = max(RcClip_ret_3, 0.0f);
                v_1067 = abs(RcClip_ret_3);
                v_1068 = -v_1067;
                v_1069 = exp(v_1068);
                v_1070 = 1.0f + v_1069;
                v_1071 = log(v_1070);
                v_1072 = v_1066 + v_1071;
                RcAct_ret_3 = v_1072;
                break;
            }
            v_1073 = fg * v_637;
            v_1074 = RcAct_ret_1 * RcAct_ret_3;
            v_1075 = v_1073 + v_1074;
            v_1076 = po * v_1075;
            v_1077 = pre[1];
            v_1078 = v_1077 + v_1076;
            while (true) {
                if (v_820) {
                    v_1079 = as_type<uint>(v_1078);
                    v_1080 = v_1079 & 2139095040u;
                    v_1081 = v_1080 == 2139095040u;
                    if (v_1081) {
                        v_1082 = v_1079 & 8388607u;
                        v_1083 = v_1082 != 0u;
                        sc_39 = v_1083;
                    } else {
                        sc_39 = v_1081;
                    }
                    v_1084 = !sc_39;
                    sc_40 = v_1084;
                } else {
                    sc_40 = v_820;
                }
                if (sc_40) {
                    v_1085 = -v_819;
                    v_1086 = max(v_1078, v_1085);
                    v_1087 = min(v_1086, v_819);
                    RcClip_ret_4 = v_1087;
                    break;
                }
                RcClip_ret_4 = v_1078;
                break;
            }
            while (true) {
                if (v_830) {
                    v_1088 = -RcClip_ret_4;
                    v_1089 = exp(v_1088);
                    v_1090 = 1.0f + v_1089;
                    v_1091 = 1.0f / v_1090;
                    RcAct_ret_4 = v_1091;
                    break;
                }
                v_1092 = v_338 == 1u;
                if (v_1092) {
                    v_1093 = abs(RcClip_ret_4);
                    v_1094 = min(v_1093, 20.0f);
                    v_1095 = ((-2.0f)) * v_1094;
                    v_1096 = exp(v_1095);
                    v_1097 = 1.0f - v_1096;
                    v_1098 = 1.0f + v_1096;
                    v_1099 = v_1097 / v_1098;
                    v_1100 = RcClip_ret_4 < 0.0f;
                    if (v_1100) {
                        v_1101 = -v_1099;
                        cond_43 = v_1101;
                    } else {
                        v_1102 = as_type<uint>(RcClip_ret_4);
                        v_1103 = v_1102 & 2139095040u;
                        v_1104 = v_1103 == 2139095040u;
                        if (v_1104) {
                            v_1105 = v_1102 & 8388607u;
                            v_1106 = v_1105 != 0u;
                            sc_41 = v_1106;
                        } else {
                            sc_41 = v_1104;
                        }
                        if (sc_41) {
                            cond_44 = RcClip_ret_4;
                        } else {
                            cond_44 = v_1099;
                        }
                        cond_43 = cond_44;
                    }
                    RcAct_ret_4 = cond_43;
                    break;
                }
                v_1107 = v_338 == 2u;
                if (v_1107) {
                    v_1108 = as_type<uint>(RcClip_ret_4);
                    v_1109 = v_1108 & 2139095040u;
                    v_1110 = v_1109 == 2139095040u;
                    if (v_1110) {
                        v_1111 = v_1108 & 8388607u;
                        v_1112 = v_1111 != 0u;
                        sc_42 = v_1112;
                    } else {
                        sc_42 = v_1110;
                    }
                    if (sc_42) {
                        cond_45 = RcClip_ret_4;
                    } else {
                        v_1113 = max(RcClip_ret_4, 0.0f);
                        cond_45 = v_1113;
                    }
                    RcAct_ret_4 = cond_45;
                    break;
                }
                v_1114 = v_338 == 3u;
                if (v_1114) {
                    v_1115 = SlotAlpha_ret * RcClip_ret_4;
                    v_1116 = v_1115 + SlotBeta_ret;
                    RcAct_ret_4 = v_1116;
                    break;
                }
                v_1117 = v_338 == 4u;
                if (v_1117) {
                    v_1118 = SlotAlpha_ret * RcClip_ret_4;
                    v_1119 = RcClip_ret_4 < 0.0f;
                    if (v_1119) {
                        cond_46 = v_1118;
                    } else {
                        cond_46 = RcClip_ret_4;
                    }
                    RcAct_ret_4 = cond_46;
                    break;
                }
                v_1120 = v_338 == 5u;
                if (v_1120) {
                    v_1121 = RcClip_ret_4 > SlotAlpha_ret;
                    if (v_1121) {
                        cond_47 = RcClip_ret_4;
                    } else {
                        cond_47 = 0.0f;
                    }
                    RcAct_ret_4 = cond_47;
                    break;
                }
                v_1122 = v_338 == 6u;
                if (v_1122) {
                    v_1123 = SlotBeta_ret * RcClip_ret_4;
                    v_1124 = abs(v_1123);
                    v_1125 = min(v_1124, 20.0f);
                    v_1126 = ((-2.0f)) * v_1125;
                    v_1127 = exp(v_1126);
                    v_1128 = 1.0f - v_1127;
                    v_1129 = 1.0f + v_1127;
                    v_1130 = v_1128 / v_1129;
                    v_1131 = v_1123 < 0.0f;
                    if (v_1131) {
                        v_1132 = -v_1130;
                        cond_48 = v_1132;
                    } else {
                        v_1133 = as_type<uint>(v_1123);
                        v_1134 = v_1133 & 2139095040u;
                        v_1135 = v_1134 == 2139095040u;
                        if (v_1135) {
                            v_1136 = v_1133 & 8388607u;
                            v_1137 = v_1136 != 0u;
                            sc_43 = v_1137;
                        } else {
                            sc_43 = v_1135;
                        }
                        if (sc_43) {
                            cond_49 = v_1123;
                        } else {
                            cond_49 = v_1130;
                        }
                        cond_48 = cond_49;
                    }
                    v_1138 = SlotAlpha_ret * cond_48;
                    RcAct_ret_4 = v_1138;
                    break;
                }
                v_1139 = v_338 == 7u;
                if (v_1139) {
                    v_1140 = SlotAlpha_ret * RcClip_ret_4;
                    v_1141 = v_1140 + SlotBeta_ret;
                    v_1142 = max(0.0f, v_1141);
                    v_1143 = min(1.0f, v_1142);
                    RcAct_ret_4 = v_1143;
                    break;
                }
                v_1144 = v_338 == 8u;
                if (v_1144) {
                    v_1145 = RcClip_ret_4 >= 0.0f;
                    if (v_1145) {
                        cond_50 = RcClip_ret_4;
                    } else {
                        v_1146 = exp(RcClip_ret_4);
                        v_1147 = v_1146 - 1.0f;
                        v_1148 = SlotAlpha_ret * v_1147;
                        cond_50 = v_1148;
                    }
                    RcAct_ret_4 = cond_50;
                    break;
                }
                v_1149 = v_338 == 9u;
                if (v_1149) {
                    v_1150 = abs(RcClip_ret_4);
                    v_1151 = 1.0f + v_1150;
                    v_1152 = RcClip_ret_4 / v_1151;
                    RcAct_ret_4 = v_1152;
                    break;
                }
                v_1153 = max(RcClip_ret_4, 0.0f);
                v_1154 = abs(RcClip_ret_4);
                v_1155 = -v_1154;
                v_1156 = exp(v_1155);
                v_1157 = 1.0f + v_1156;
                v_1158 = log(v_1157);
                v_1159 = v_1153 + v_1158;
                RcAct_ret_4 = v_1159;
                break;
            }
            while (true) {
                v_1160 = v_348 == 0u;
                if (v_1160) {
                    v_1161 = -v_1075;
                    v_1162 = exp(v_1161);
                    v_1163 = 1.0f + v_1162;
                    v_1164 = 1.0f / v_1163;
                    RcAct_ret_5 = v_1164;
                    break;
                }
                v_1165 = v_348 == 1u;
                if (v_1165) {
                    v_1166 = abs(v_1075);
                    v_1167 = min(v_1166, 20.0f);
                    v_1168 = ((-2.0f)) * v_1167;
                    v_1169 = exp(v_1168);
                    v_1170 = 1.0f - v_1169;
                    v_1171 = 1.0f + v_1169;
                    v_1172 = v_1170 / v_1171;
                    v_1173 = v_1075 < 0.0f;
                    if (v_1173) {
                        v_1174 = -v_1172;
                        cond_51 = v_1174;
                    } else {
                        v_1175 = as_type<uint>(v_1075);
                        v_1176 = v_1175 & 2139095040u;
                        v_1177 = v_1176 == 2139095040u;
                        if (v_1177) {
                            v_1178 = v_1175 & 8388607u;
                            v_1179 = v_1178 != 0u;
                            sc_44 = v_1179;
                        } else {
                            sc_44 = v_1177;
                        }
                        if (sc_44) {
                            cond_52 = v_1075;
                        } else {
                            cond_52 = v_1172;
                        }
                        cond_51 = cond_52;
                    }
                    RcAct_ret_5 = cond_51;
                    break;
                }
                v_1180 = v_348 == 2u;
                if (v_1180) {
                    v_1181 = as_type<uint>(v_1075);
                    v_1182 = v_1181 & 2139095040u;
                    v_1183 = v_1182 == 2139095040u;
                    if (v_1183) {
                        v_1184 = v_1181 & 8388607u;
                        v_1185 = v_1184 != 0u;
                        sc_45 = v_1185;
                    } else {
                        sc_45 = v_1183;
                    }
                    if (sc_45) {
                        cond_53 = v_1075;
                    } else {
                        v_1186 = max(v_1075, 0.0f);
                        cond_53 = v_1186;
                    }
                    RcAct_ret_5 = cond_53;
                    break;
                }
                v_1187 = v_348 == 3u;
                if (v_1187) {
                    v_1188 = SlotAlpha_ret_2 * v_1075;
                    v_1189 = v_1188 + SlotBeta_ret_2;
                    RcAct_ret_5 = v_1189;
                    break;
                }
                v_1190 = v_348 == 4u;
                if (v_1190) {
                    v_1191 = SlotAlpha_ret_2 * v_1075;
                    v_1192 = v_1075 < 0.0f;
                    if (v_1192) {
                        cond_54 = v_1191;
                    } else {
                        cond_54 = v_1075;
                    }
                    RcAct_ret_5 = cond_54;
                    break;
                }
                v_1193 = v_348 == 5u;
                if (v_1193) {
                    v_1194 = v_1075 > SlotAlpha_ret_2;
                    if (v_1194) {
                        cond_55 = v_1075;
                    } else {
                        cond_55 = 0.0f;
                    }
                    RcAct_ret_5 = cond_55;
                    break;
                }
                v_1195 = v_348 == 6u;
                if (v_1195) {
                    v_1196 = SlotBeta_ret_2 * v_1075;
                    v_1197 = abs(v_1196);
                    v_1198 = min(v_1197, 20.0f);
                    v_1199 = ((-2.0f)) * v_1198;
                    v_1200 = exp(v_1199);
                    v_1201 = 1.0f - v_1200;
                    v_1202 = 1.0f + v_1200;
                    v_1203 = v_1201 / v_1202;
                    v_1204 = v_1196 < 0.0f;
                    if (v_1204) {
                        v_1205 = -v_1203;
                        cond_56 = v_1205;
                    } else {
                        v_1206 = as_type<uint>(v_1196);
                        v_1207 = v_1206 & 2139095040u;
                        v_1208 = v_1207 == 2139095040u;
                        if (v_1208) {
                            v_1209 = v_1206 & 8388607u;
                            v_1210 = v_1209 != 0u;
                            sc_46 = v_1210;
                        } else {
                            sc_46 = v_1208;
                        }
                        if (sc_46) {
                            cond_57 = v_1196;
                        } else {
                            cond_57 = v_1203;
                        }
                        cond_56 = cond_57;
                    }
                    v_1211 = SlotAlpha_ret_2 * cond_56;
                    RcAct_ret_5 = v_1211;
                    break;
                }
                v_1212 = v_348 == 7u;
                if (v_1212) {
                    v_1213 = SlotAlpha_ret_2 * v_1075;
                    v_1214 = v_1213 + SlotBeta_ret_2;
                    v_1215 = max(0.0f, v_1214);
                    v_1216 = min(1.0f, v_1215);
                    RcAct_ret_5 = v_1216;
                    break;
                }
                v_1217 = v_348 == 8u;
                if (v_1217) {
                    v_1218 = v_1075 >= 0.0f;
                    if (v_1218) {
                        cond_58 = v_1075;
                    } else {
                        v_1219 = exp(v_1075);
                        v_1220 = v_1219 - 1.0f;
                        v_1221 = SlotAlpha_ret_2 * v_1220;
                        cond_58 = v_1221;
                    }
                    RcAct_ret_5 = cond_58;
                    break;
                }
                v_1222 = v_348 == 9u;
                if (v_1222) {
                    v_1223 = abs(v_1075);
                    v_1224 = 1.0f + v_1223;
                    v_1225 = v_1075 / v_1224;
                    RcAct_ret_5 = v_1225;
                    break;
                }
                v_1226 = max(v_1075, 0.0f);
                v_1227 = abs(v_1075);
                v_1228 = -v_1227;
                v_1229 = exp(v_1228);
                v_1230 = 1.0f + v_1229;
                v_1231 = log(v_1230);
                v_1232 = v_1226 + v_1231;
                RcAct_ret_5 = v_1232;
                break;
            }
            v_1233 = RcAct_ret_4 * RcAct_ret_5;
            v_1234 = as_type<uint>(v_1075);
            RS.data[v_635] = v_1234;
            v_1235 = v_257 * 4u;
            v_1236 = v_1235 >> 2u;
            v_1237 = as_type<uint>(v_1233);
            RS.data[v_1236] = v_1237;
        } else {
            v_1238 = v_3 == 1u;
            if (v_1238) {
                v_1239 = pre[0];
                v_1240 = rp.clip;
                while (true) {
                    v_1241 = v_1240 > 0.0f;
                    if (v_1241) {
                        v_1242 = as_type<uint>(v_1239);
                        v_1243 = v_1242 & 2139095040u;
                        v_1244 = v_1243 == 2139095040u;
                        if (v_1244) {
                            v_1245 = v_1242 & 8388607u;
                            v_1246 = v_1245 != 0u;
                            sc_47 = v_1246;
                        } else {
                            sc_47 = v_1244;
                        }
                        v_1247 = !sc_47;
                        sc_48 = v_1247;
                    } else {
                        sc_48 = v_1241;
                    }
                    if (sc_48) {
                        v_1248 = -v_1240;
                        v_1249 = max(v_1239, v_1248);
                        v_1250 = min(v_1249, v_1240);
                        RcClip_ret_5 = v_1250;
                        break;
                    }
                    RcClip_ret_5 = v_1239;
                    break;
                }
                while (true) {
                    v_1251 = v_338 == 0u;
                    if (v_1251) {
                        v_1252 = -RcClip_ret_5;
                        v_1253 = exp(v_1252);
                        v_1254 = 1.0f + v_1253;
                        v_1255 = 1.0f / v_1254;
                        RcAct_ret_6 = v_1255;
                        break;
                    }
                    v_1256 = v_338 == 1u;
                    if (v_1256) {
                        v_1257 = abs(RcClip_ret_5);
                        v_1258 = min(v_1257, 20.0f);
                        v_1259 = ((-2.0f)) * v_1258;
                        v_1260 = exp(v_1259);
                        v_1261 = 1.0f - v_1260;
                        v_1262 = 1.0f + v_1260;
                        v_1263 = v_1261 / v_1262;
                        v_1264 = RcClip_ret_5 < 0.0f;
                        if (v_1264) {
                            v_1265 = -v_1263;
                            cond_59 = v_1265;
                        } else {
                            v_1266 = as_type<uint>(RcClip_ret_5);
                            v_1267 = v_1266 & 2139095040u;
                            v_1268 = v_1267 == 2139095040u;
                            if (v_1268) {
                                v_1269 = v_1266 & 8388607u;
                                v_1270 = v_1269 != 0u;
                                sc_49 = v_1270;
                            } else {
                                sc_49 = v_1268;
                            }
                            if (sc_49) {
                                cond_60 = RcClip_ret_5;
                            } else {
                                cond_60 = v_1263;
                            }
                            cond_59 = cond_60;
                        }
                        RcAct_ret_6 = cond_59;
                        break;
                    }
                    v_1271 = v_338 == 2u;
                    if (v_1271) {
                        v_1272 = as_type<uint>(RcClip_ret_5);
                        v_1273 = v_1272 & 2139095040u;
                        v_1274 = v_1273 == 2139095040u;
                        if (v_1274) {
                            v_1275 = v_1272 & 8388607u;
                            v_1276 = v_1275 != 0u;
                            sc_50 = v_1276;
                        } else {
                            sc_50 = v_1274;
                        }
                        if (sc_50) {
                            cond_61 = RcClip_ret_5;
                        } else {
                            v_1277 = max(RcClip_ret_5, 0.0f);
                            cond_61 = v_1277;
                        }
                        RcAct_ret_6 = cond_61;
                        break;
                    }
                    v_1278 = v_338 == 3u;
                    if (v_1278) {
                        v_1279 = SlotAlpha_ret * RcClip_ret_5;
                        v_1280 = v_1279 + SlotBeta_ret;
                        RcAct_ret_6 = v_1280;
                        break;
                    }
                    v_1281 = v_338 == 4u;
                    if (v_1281) {
                        v_1282 = SlotAlpha_ret * RcClip_ret_5;
                        v_1283 = RcClip_ret_5 < 0.0f;
                        if (v_1283) {
                            cond_62 = v_1282;
                        } else {
                            cond_62 = RcClip_ret_5;
                        }
                        RcAct_ret_6 = cond_62;
                        break;
                    }
                    v_1284 = v_338 == 5u;
                    if (v_1284) {
                        v_1285 = RcClip_ret_5 > SlotAlpha_ret;
                        if (v_1285) {
                            cond_63 = RcClip_ret_5;
                        } else {
                            cond_63 = 0.0f;
                        }
                        RcAct_ret_6 = cond_63;
                        break;
                    }
                    v_1286 = v_338 == 6u;
                    if (v_1286) {
                        v_1287 = SlotBeta_ret * RcClip_ret_5;
                        v_1288 = abs(v_1287);
                        v_1289 = min(v_1288, 20.0f);
                        v_1290 = ((-2.0f)) * v_1289;
                        v_1291 = exp(v_1290);
                        v_1292 = 1.0f - v_1291;
                        v_1293 = 1.0f + v_1291;
                        v_1294 = v_1292 / v_1293;
                        v_1295 = v_1287 < 0.0f;
                        if (v_1295) {
                            v_1296 = -v_1294;
                            cond_64 = v_1296;
                        } else {
                            v_1297 = as_type<uint>(v_1287);
                            v_1298 = v_1297 & 2139095040u;
                            v_1299 = v_1298 == 2139095040u;
                            if (v_1299) {
                                v_1300 = v_1297 & 8388607u;
                                v_1301 = v_1300 != 0u;
                                sc_51 = v_1301;
                            } else {
                                sc_51 = v_1299;
                            }
                            if (sc_51) {
                                cond_65 = v_1287;
                            } else {
                                cond_65 = v_1294;
                            }
                            cond_64 = cond_65;
                        }
                        v_1302 = SlotAlpha_ret * cond_64;
                        RcAct_ret_6 = v_1302;
                        break;
                    }
                    v_1303 = v_338 == 7u;
                    if (v_1303) {
                        v_1304 = SlotAlpha_ret * RcClip_ret_5;
                        v_1305 = v_1304 + SlotBeta_ret;
                        v_1306 = max(0.0f, v_1305);
                        v_1307 = min(1.0f, v_1306);
                        RcAct_ret_6 = v_1307;
                        break;
                    }
                    v_1308 = v_338 == 8u;
                    if (v_1308) {
                        v_1309 = RcClip_ret_5 >= 0.0f;
                        if (v_1309) {
                            cond_66 = RcClip_ret_5;
                        } else {
                            v_1310 = exp(RcClip_ret_5);
                            v_1311 = v_1310 - 1.0f;
                            v_1312 = SlotAlpha_ret * v_1311;
                            cond_66 = v_1312;
                        }
                        RcAct_ret_6 = cond_66;
                        break;
                    }
                    v_1313 = v_338 == 9u;
                    if (v_1313) {
                        v_1314 = abs(RcClip_ret_5);
                        v_1315 = 1.0f + v_1314;
                        v_1316 = RcClip_ret_5 / v_1315;
                        RcAct_ret_6 = v_1316;
                        break;
                    }
                    v_1317 = max(RcClip_ret_5, 0.0f);
                    v_1318 = abs(RcClip_ret_5);
                    v_1319 = -v_1318;
                    v_1320 = exp(v_1319);
                    v_1321 = 1.0f + v_1320;
                    v_1322 = log(v_1321);
                    v_1323 = v_1317 + v_1322;
                    RcAct_ret_6 = v_1323;
                    break;
                }
                v_1324 = pre[1];
                while (true) {
                    if (v_1241) {
                        v_1325 = as_type<uint>(v_1324);
                        v_1326 = v_1325 & 2139095040u;
                        v_1327 = v_1326 == 2139095040u;
                        if (v_1327) {
                            v_1328 = v_1325 & 8388607u;
                            v_1329 = v_1328 != 0u;
                            sc_52 = v_1329;
                        } else {
                            sc_52 = v_1327;
                        }
                        v_1330 = !sc_52;
                        sc_53 = v_1330;
                    } else {
                        sc_53 = v_1241;
                    }
                    if (sc_53) {
                        v_1331 = -v_1240;
                        v_1332 = max(v_1324, v_1331);
                        v_1333 = min(v_1332, v_1240);
                        RcClip_ret_6 = v_1333;
                        break;
                    }
                    RcClip_ret_6 = v_1324;
                    break;
                }
                while (true) {
                    if (v_1251) {
                        v_1334 = -RcClip_ret_6;
                        v_1335 = exp(v_1334);
                        v_1336 = 1.0f + v_1335;
                        v_1337 = 1.0f / v_1336;
                        RcAct_ret_7 = v_1337;
                        break;
                    }
                    v_1338 = v_338 == 1u;
                    if (v_1338) {
                        v_1339 = abs(RcClip_ret_6);
                        v_1340 = min(v_1339, 20.0f);
                        v_1341 = ((-2.0f)) * v_1340;
                        v_1342 = exp(v_1341);
                        v_1343 = 1.0f - v_1342;
                        v_1344 = 1.0f + v_1342;
                        v_1345 = v_1343 / v_1344;
                        v_1346 = RcClip_ret_6 < 0.0f;
                        if (v_1346) {
                            v_1347 = -v_1345;
                            cond_67 = v_1347;
                        } else {
                            v_1348 = as_type<uint>(RcClip_ret_6);
                            v_1349 = v_1348 & 2139095040u;
                            v_1350 = v_1349 == 2139095040u;
                            if (v_1350) {
                                v_1351 = v_1348 & 8388607u;
                                v_1352 = v_1351 != 0u;
                                sc_54 = v_1352;
                            } else {
                                sc_54 = v_1350;
                            }
                            if (sc_54) {
                                cond_68 = RcClip_ret_6;
                            } else {
                                cond_68 = v_1345;
                            }
                            cond_67 = cond_68;
                        }
                        RcAct_ret_7 = cond_67;
                        break;
                    }
                    v_1353 = v_338 == 2u;
                    if (v_1353) {
                        v_1354 = as_type<uint>(RcClip_ret_6);
                        v_1355 = v_1354 & 2139095040u;
                        v_1356 = v_1355 == 2139095040u;
                        if (v_1356) {
                            v_1357 = v_1354 & 8388607u;
                            v_1358 = v_1357 != 0u;
                            sc_55 = v_1358;
                        } else {
                            sc_55 = v_1356;
                        }
                        if (sc_55) {
                            cond_69 = RcClip_ret_6;
                        } else {
                            v_1359 = max(RcClip_ret_6, 0.0f);
                            cond_69 = v_1359;
                        }
                        RcAct_ret_7 = cond_69;
                        break;
                    }
                    v_1360 = v_338 == 3u;
                    if (v_1360) {
                        v_1361 = SlotAlpha_ret * RcClip_ret_6;
                        v_1362 = v_1361 + SlotBeta_ret;
                        RcAct_ret_7 = v_1362;
                        break;
                    }
                    v_1363 = v_338 == 4u;
                    if (v_1363) {
                        v_1364 = SlotAlpha_ret * RcClip_ret_6;
                        v_1365 = RcClip_ret_6 < 0.0f;
                        if (v_1365) {
                            cond_70 = v_1364;
                        } else {
                            cond_70 = RcClip_ret_6;
                        }
                        RcAct_ret_7 = cond_70;
                        break;
                    }
                    v_1366 = v_338 == 5u;
                    if (v_1366) {
                        v_1367 = RcClip_ret_6 > SlotAlpha_ret;
                        if (v_1367) {
                            cond_71 = RcClip_ret_6;
                        } else {
                            cond_71 = 0.0f;
                        }
                        RcAct_ret_7 = cond_71;
                        break;
                    }
                    v_1368 = v_338 == 6u;
                    if (v_1368) {
                        v_1369 = SlotBeta_ret * RcClip_ret_6;
                        v_1370 = abs(v_1369);
                        v_1371 = min(v_1370, 20.0f);
                        v_1372 = ((-2.0f)) * v_1371;
                        v_1373 = exp(v_1372);
                        v_1374 = 1.0f - v_1373;
                        v_1375 = 1.0f + v_1373;
                        v_1376 = v_1374 / v_1375;
                        v_1377 = v_1369 < 0.0f;
                        if (v_1377) {
                            v_1378 = -v_1376;
                            cond_72 = v_1378;
                        } else {
                            v_1379 = as_type<uint>(v_1369);
                            v_1380 = v_1379 & 2139095040u;
                            v_1381 = v_1380 == 2139095040u;
                            if (v_1381) {
                                v_1382 = v_1379 & 8388607u;
                                v_1383 = v_1382 != 0u;
                                sc_56 = v_1383;
                            } else {
                                sc_56 = v_1381;
                            }
                            if (sc_56) {
                                cond_73 = v_1369;
                            } else {
                                cond_73 = v_1376;
                            }
                            cond_72 = cond_73;
                        }
                        v_1384 = SlotAlpha_ret * cond_72;
                        RcAct_ret_7 = v_1384;
                        break;
                    }
                    v_1385 = v_338 == 7u;
                    if (v_1385) {
                        v_1386 = SlotAlpha_ret * RcClip_ret_6;
                        v_1387 = v_1386 + SlotBeta_ret;
                        v_1388 = max(0.0f, v_1387);
                        v_1389 = min(1.0f, v_1388);
                        RcAct_ret_7 = v_1389;
                        break;
                    }
                    v_1390 = v_338 == 8u;
                    if (v_1390) {
                        v_1391 = RcClip_ret_6 >= 0.0f;
                        if (v_1391) {
                            cond_74 = RcClip_ret_6;
                        } else {
                            v_1392 = exp(RcClip_ret_6);
                            v_1393 = v_1392 - 1.0f;
                            v_1394 = SlotAlpha_ret * v_1393;
                            cond_74 = v_1394;
                        }
                        RcAct_ret_7 = cond_74;
                        break;
                    }
                    v_1395 = v_338 == 9u;
                    if (v_1395) {
                        v_1396 = abs(RcClip_ret_6);
                        v_1397 = 1.0f + v_1396;
                        v_1398 = RcClip_ret_6 / v_1397;
                        RcAct_ret_7 = v_1398;
                        break;
                    }
                    v_1399 = max(RcClip_ret_6, 0.0f);
                    v_1400 = abs(RcClip_ret_6);
                    v_1401 = -v_1400;
                    v_1402 = exp(v_1401);
                    v_1403 = 1.0f + v_1402;
                    v_1404 = log(v_1403);
                    v_1405 = v_1399 + v_1404;
                    RcAct_ret_7 = v_1405;
                    break;
                }
                v_1406 = RcAct_ret_7 * v_272;
                v_1407 = v_264 * 4u;
                v_1408 = v_1407 >> 2u;
                v_1409 = as_type<uint>(RcAct_ret_6);
                RS.data[v_1408] = v_1409;
                v_1410 = v_268 * 4u;
                v_1411 = v_1410 >> 2u;
                v_1412 = as_type<uint>(v_1406);
                RS.data[v_1411] = v_1412;
            } else {
                if (v_53) {
                    v_1413 = v_264 * 4u;
                    v_1414 = v_1413 >> 2u;
                    v_1415 = RS.data[v_1414];
                    v_1416 = as_type<float>(v_1415);
                    v_1417 = pre[0];
                    z = v_1416;
                    cand = v_1417;
                } else {
                    v_1418 = pre[0];
                    v_1419 = rp.clip;
                    while (true) {
                        v_1420 = v_1419 > 0.0f;
                        if (v_1420) {
                            v_1421 = as_type<uint>(v_1418);
                            v_1422 = v_1421 & 2139095040u;
                            v_1423 = v_1422 == 2139095040u;
                            if (v_1423) {
                                v_1424 = v_1421 & 8388607u;
                                v_1425 = v_1424 != 0u;
                                sc_57 = v_1425;
                            } else {
                                sc_57 = v_1423;
                            }
                            v_1426 = !sc_57;
                            sc_58 = v_1426;
                        } else {
                            sc_58 = v_1420;
                        }
                        if (sc_58) {
                            v_1427 = -v_1419;
                            v_1428 = max(v_1418, v_1427);
                            v_1429 = min(v_1428, v_1419);
                            RcClip_ret_7 = v_1429;
                            break;
                        }
                        RcClip_ret_7 = v_1418;
                        break;
                    }
                    while (true) {
                        v_1430 = v_338 == 0u;
                        if (v_1430) {
                            v_1431 = -RcClip_ret_7;
                            v_1432 = exp(v_1431);
                            v_1433 = 1.0f + v_1432;
                            v_1434 = 1.0f / v_1433;
                            RcAct_ret_8 = v_1434;
                            break;
                        }
                        v_1435 = v_338 == 1u;
                        if (v_1435) {
                            v_1436 = abs(RcClip_ret_7);
                            v_1437 = min(v_1436, 20.0f);
                            v_1438 = ((-2.0f)) * v_1437;
                            v_1439 = exp(v_1438);
                            v_1440 = 1.0f - v_1439;
                            v_1441 = 1.0f + v_1439;
                            v_1442 = v_1440 / v_1441;
                            v_1443 = RcClip_ret_7 < 0.0f;
                            if (v_1443) {
                                v_1444 = -v_1442;
                                cond_75 = v_1444;
                            } else {
                                v_1445 = as_type<uint>(RcClip_ret_7);
                                v_1446 = v_1445 & 2139095040u;
                                v_1447 = v_1446 == 2139095040u;
                                if (v_1447) {
                                    v_1448 = v_1445 & 8388607u;
                                    v_1449 = v_1448 != 0u;
                                    sc_59 = v_1449;
                                } else {
                                    sc_59 = v_1447;
                                }
                                if (sc_59) {
                                    cond_76 = RcClip_ret_7;
                                } else {
                                    cond_76 = v_1442;
                                }
                                cond_75 = cond_76;
                            }
                            RcAct_ret_8 = cond_75;
                            break;
                        }
                        v_1450 = v_338 == 2u;
                        if (v_1450) {
                            v_1451 = as_type<uint>(RcClip_ret_7);
                            v_1452 = v_1451 & 2139095040u;
                            v_1453 = v_1452 == 2139095040u;
                            if (v_1453) {
                                v_1454 = v_1451 & 8388607u;
                                v_1455 = v_1454 != 0u;
                                sc_60 = v_1455;
                            } else {
                                sc_60 = v_1453;
                            }
                            if (sc_60) {
                                cond_77 = RcClip_ret_7;
                            } else {
                                v_1456 = max(RcClip_ret_7, 0.0f);
                                cond_77 = v_1456;
                            }
                            RcAct_ret_8 = cond_77;
                            break;
                        }
                        v_1457 = v_338 == 3u;
                        if (v_1457) {
                            v_1458 = SlotAlpha_ret * RcClip_ret_7;
                            v_1459 = v_1458 + SlotBeta_ret;
                            RcAct_ret_8 = v_1459;
                            break;
                        }
                        v_1460 = v_338 == 4u;
                        if (v_1460) {
                            v_1461 = SlotAlpha_ret * RcClip_ret_7;
                            v_1462 = RcClip_ret_7 < 0.0f;
                            if (v_1462) {
                                cond_78 = v_1461;
                            } else {
                                cond_78 = RcClip_ret_7;
                            }
                            RcAct_ret_8 = cond_78;
                            break;
                        }
                        v_1463 = v_338 == 5u;
                        if (v_1463) {
                            v_1464 = RcClip_ret_7 > SlotAlpha_ret;
                            if (v_1464) {
                                cond_79 = RcClip_ret_7;
                            } else {
                                cond_79 = 0.0f;
                            }
                            RcAct_ret_8 = cond_79;
                            break;
                        }
                        v_1465 = v_338 == 6u;
                        if (v_1465) {
                            v_1466 = SlotBeta_ret * RcClip_ret_7;
                            v_1467 = abs(v_1466);
                            v_1468 = min(v_1467, 20.0f);
                            v_1469 = ((-2.0f)) * v_1468;
                            v_1470 = exp(v_1469);
                            v_1471 = 1.0f - v_1470;
                            v_1472 = 1.0f + v_1470;
                            v_1473 = v_1471 / v_1472;
                            v_1474 = v_1466 < 0.0f;
                            if (v_1474) {
                                v_1475 = -v_1473;
                                cond_80 = v_1475;
                            } else {
                                v_1476 = as_type<uint>(v_1466);
                                v_1477 = v_1476 & 2139095040u;
                                v_1478 = v_1477 == 2139095040u;
                                if (v_1478) {
                                    v_1479 = v_1476 & 8388607u;
                                    v_1480 = v_1479 != 0u;
                                    sc_61 = v_1480;
                                } else {
                                    sc_61 = v_1478;
                                }
                                if (sc_61) {
                                    cond_81 = v_1466;
                                } else {
                                    cond_81 = v_1473;
                                }
                                cond_80 = cond_81;
                            }
                            v_1481 = SlotAlpha_ret * cond_80;
                            RcAct_ret_8 = v_1481;
                            break;
                        }
                        v_1482 = v_338 == 7u;
                        if (v_1482) {
                            v_1483 = SlotAlpha_ret * RcClip_ret_7;
                            v_1484 = v_1483 + SlotBeta_ret;
                            v_1485 = max(0.0f, v_1484);
                            v_1486 = min(1.0f, v_1485);
                            RcAct_ret_8 = v_1486;
                            break;
                        }
                        v_1487 = v_338 == 8u;
                        if (v_1487) {
                            v_1488 = RcClip_ret_7 >= 0.0f;
                            if (v_1488) {
                                cond_82 = RcClip_ret_7;
                            } else {
                                v_1489 = exp(RcClip_ret_7);
                                v_1490 = v_1489 - 1.0f;
                                v_1491 = SlotAlpha_ret * v_1490;
                                cond_82 = v_1491;
                            }
                            RcAct_ret_8 = cond_82;
                            break;
                        }
                        v_1492 = v_338 == 9u;
                        if (v_1492) {
                            v_1493 = abs(RcClip_ret_7);
                            v_1494 = 1.0f + v_1493;
                            v_1495 = RcClip_ret_7 / v_1494;
                            RcAct_ret_8 = v_1495;
                            break;
                        }
                        v_1496 = max(RcClip_ret_7, 0.0f);
                        v_1497 = abs(RcClip_ret_7);
                        v_1498 = -v_1497;
                        v_1499 = exp(v_1498);
                        v_1500 = 1.0f + v_1499;
                        v_1501 = log(v_1500);
                        v_1502 = v_1496 + v_1501;
                        RcAct_ret_8 = v_1502;
                        break;
                    }
                    v_1503 = pre[1];
                    while (true) {
                        if (v_1420) {
                            v_1504 = as_type<uint>(v_1503);
                            v_1505 = v_1504 & 2139095040u;
                            v_1506 = v_1505 == 2139095040u;
                            if (v_1506) {
                                v_1507 = v_1504 & 8388607u;
                                v_1508 = v_1507 != 0u;
                                sc_62 = v_1508;
                            } else {
                                sc_62 = v_1506;
                            }
                            v_1509 = !sc_62;
                            sc_63 = v_1509;
                        } else {
                            sc_63 = v_1420;
                        }
                        if (sc_63) {
                            v_1510 = -v_1419;
                            v_1511 = max(v_1503, v_1510);
                            v_1512 = min(v_1511, v_1419);
                            RcClip_ret_8 = v_1512;
                            break;
                        }
                        RcClip_ret_8 = v_1503;
                        break;
                    }
                    while (true) {
                        if (v_1430) {
                            v_1513 = -RcClip_ret_8;
                            v_1514 = exp(v_1513);
                            v_1515 = 1.0f + v_1514;
                            v_1516 = 1.0f / v_1515;
                            RcAct_ret_9 = v_1516;
                            break;
                        }
                        v_1517 = v_338 == 1u;
                        if (v_1517) {
                            v_1518 = abs(RcClip_ret_8);
                            v_1519 = min(v_1518, 20.0f);
                            v_1520 = ((-2.0f)) * v_1519;
                            v_1521 = exp(v_1520);
                            v_1522 = 1.0f - v_1521;
                            v_1523 = 1.0f + v_1521;
                            v_1524 = v_1522 / v_1523;
                            v_1525 = RcClip_ret_8 < 0.0f;
                            if (v_1525) {
                                v_1526 = -v_1524;
                                cond_83 = v_1526;
                            } else {
                                v_1527 = as_type<uint>(RcClip_ret_8);
                                v_1528 = v_1527 & 2139095040u;
                                v_1529 = v_1528 == 2139095040u;
                                if (v_1529) {
                                    v_1530 = v_1527 & 8388607u;
                                    v_1531 = v_1530 != 0u;
                                    sc_64 = v_1531;
                                } else {
                                    sc_64 = v_1529;
                                }
                                if (sc_64) {
                                    cond_84 = RcClip_ret_8;
                                } else {
                                    cond_84 = v_1524;
                                }
                                cond_83 = cond_84;
                            }
                            RcAct_ret_9 = cond_83;
                            break;
                        }
                        v_1532 = v_338 == 2u;
                        if (v_1532) {
                            v_1533 = as_type<uint>(RcClip_ret_8);
                            v_1534 = v_1533 & 2139095040u;
                            v_1535 = v_1534 == 2139095040u;
                            if (v_1535) {
                                v_1536 = v_1533 & 8388607u;
                                v_1537 = v_1536 != 0u;
                                sc_65 = v_1537;
                            } else {
                                sc_65 = v_1535;
                            }
                            if (sc_65) {
                                cond_85 = RcClip_ret_8;
                            } else {
                                v_1538 = max(RcClip_ret_8, 0.0f);
                                cond_85 = v_1538;
                            }
                            RcAct_ret_9 = cond_85;
                            break;
                        }
                        v_1539 = v_338 == 3u;
                        if (v_1539) {
                            v_1540 = SlotAlpha_ret * RcClip_ret_8;
                            v_1541 = v_1540 + SlotBeta_ret;
                            RcAct_ret_9 = v_1541;
                            break;
                        }
                        v_1542 = v_338 == 4u;
                        if (v_1542) {
                            v_1543 = SlotAlpha_ret * RcClip_ret_8;
                            v_1544 = RcClip_ret_8 < 0.0f;
                            if (v_1544) {
                                cond_86 = v_1543;
                            } else {
                                cond_86 = RcClip_ret_8;
                            }
                            RcAct_ret_9 = cond_86;
                            break;
                        }
                        v_1545 = v_338 == 5u;
                        if (v_1545) {
                            v_1546 = RcClip_ret_8 > SlotAlpha_ret;
                            if (v_1546) {
                                cond_87 = RcClip_ret_8;
                            } else {
                                cond_87 = 0.0f;
                            }
                            RcAct_ret_9 = cond_87;
                            break;
                        }
                        v_1547 = v_338 == 6u;
                        if (v_1547) {
                            v_1548 = SlotBeta_ret * RcClip_ret_8;
                            v_1549 = abs(v_1548);
                            v_1550 = min(v_1549, 20.0f);
                            v_1551 = ((-2.0f)) * v_1550;
                            v_1552 = exp(v_1551);
                            v_1553 = 1.0f - v_1552;
                            v_1554 = 1.0f + v_1552;
                            v_1555 = v_1553 / v_1554;
                            v_1556 = v_1548 < 0.0f;
                            if (v_1556) {
                                v_1557 = -v_1555;
                                cond_88 = v_1557;
                            } else {
                                v_1558 = as_type<uint>(v_1548);
                                v_1559 = v_1558 & 2139095040u;
                                v_1560 = v_1559 == 2139095040u;
                                if (v_1560) {
                                    v_1561 = v_1558 & 8388607u;
                                    v_1562 = v_1561 != 0u;
                                    sc_66 = v_1562;
                                } else {
                                    sc_66 = v_1560;
                                }
                                if (sc_66) {
                                    cond_89 = v_1548;
                                } else {
                                    cond_89 = v_1555;
                                }
                                cond_88 = cond_89;
                            }
                            v_1563 = SlotAlpha_ret * cond_88;
                            RcAct_ret_9 = v_1563;
                            break;
                        }
                        v_1564 = v_338 == 7u;
                        if (v_1564) {
                            v_1565 = SlotAlpha_ret * RcClip_ret_8;
                            v_1566 = v_1565 + SlotBeta_ret;
                            v_1567 = max(0.0f, v_1566);
                            v_1568 = min(1.0f, v_1567);
                            RcAct_ret_9 = v_1568;
                            break;
                        }
                        v_1569 = v_338 == 8u;
                        if (v_1569) {
                            v_1570 = RcClip_ret_8 >= 0.0f;
                            if (v_1570) {
                                cond_90 = RcClip_ret_8;
                            } else {
                                v_1571 = exp(RcClip_ret_8);
                                v_1572 = v_1571 - 1.0f;
                                v_1573 = SlotAlpha_ret * v_1572;
                                cond_90 = v_1573;
                            }
                            RcAct_ret_9 = cond_90;
                            break;
                        }
                        v_1574 = v_338 == 9u;
                        if (v_1574) {
                            v_1575 = abs(RcClip_ret_8);
                            v_1576 = 1.0f + v_1575;
                            v_1577 = RcClip_ret_8 / v_1576;
                            RcAct_ret_9 = v_1577;
                            break;
                        }
                        v_1578 = max(RcClip_ret_8, 0.0f);
                        v_1579 = abs(RcClip_ret_8);
                        v_1580 = -v_1579;
                        v_1581 = exp(v_1580);
                        v_1582 = 1.0f + v_1581;
                        v_1583 = log(v_1582);
                        v_1584 = v_1578 + v_1583;
                        RcAct_ret_9 = v_1584;
                        break;
                    }
                    v_1585 = 2u * v_14;
                    v_1586 = v_295 + v_1585;
                    v_1587 = v_1586 + v_224;
                    v_1588 = v_1587 * 4u;
                    v_1589 = v_1588 >> 2u;
                    v_1590 = RX.data[v_1589];
                    v_1591 = as_type<float>(v_1590);
                    if (v_297) {
                        v_1592 = v_302 + v_1585;
                        v_1593 = v_1592 + v_224;
                        while (true) {
                            v_1594 = v_5 == 1u;
                            if (v_1594) {
                                sc_67 = v_1594;
                            } else {
                                v_1595 = v_5 == 2u;
                                sc_67 = v_1595;
                            }
                            if (sc_67) {
                                TSize_ret_6 = 2u;
                                break;
                            }
                            v_1596 = v_5 == 6u;
                            if (v_1596) {
                                sc_68 = v_1596;
                            } else {
                                v_1597 = v_5 == 7u;
                                sc_68 = v_1597;
                            }
                            if (sc_68) {
                                TSize_ret_6 = 1u;
                                break;
                            }
                            v_1598 = v_5 == 5u;
                            if (v_1598) {
                                TSize_ret_6 = 8u;
                                break;
                            }
                            TSize_ret_6 = 4u;
                            break;
                        }
                        while (true) {
                            v_1599 = TSize_ret_6 == 4u;
                            if (v_1599) {
                                v_1600 = v_1593 * 4u;
                                v_1601 = v_1600 >> 2u;
                                v_1602 = RB.data[v_1601];
                                LoadBits_ret_6 = v_1602;
                                break;
                            }
                            v_1603 = TSize_ret_6 == 2u;
                            if (v_1603) {
                                v_1604 = v_1593 >> 1u;
                                v_1605 = v_1604 * 4u;
                                v_1606 = v_1605 >> 2u;
                                v_1607 = RB.data[v_1606];
                                v_1608 = v_1593 & 1u;
                                v_1609 = v_1608 * 16u;
                                v_1610 = v_1609 & 31u;
                                v_1611 = v_1607 >> ((v_1610 & 31u));
                                v_1612 = v_1611 & 65535u;
                                LoadBits_ret_6 = v_1612;
                                break;
                            }
                            v_1613 = v_1593 >> 2u;
                            v_1614 = v_1613 * 4u;
                            v_1615 = v_1614 >> 2u;
                            v_1616 = RB.data[v_1615];
                            v_1617 = v_1593 & 3u;
                            v_1618 = v_1617 * 8u;
                            v_1619 = v_1618 & 31u;
                            v_1620 = v_1616 >> ((v_1619 & 31u));
                            v_1621 = v_1620 & 255u;
                            LoadBits_ret_6 = v_1621;
                            break;
                        }
                        while (true) {
                            if (v_1594) {
                                while (true) {
                                    v_1622 = LoadBits_ret_6 & 32768u;
                                    v_1623 = v_1622 << 16u;
                                    v_1624 = LoadBits_ret_6 >> 10u;
                                    v_1625 = v_1624 & 31u;
                                    v_1626 = LoadBits_ret_6 & 1023u;
                                    v_1627 = v_1625 == 31u;
                                    if (v_1627) {
                                        v_1628 = v_1623 | 2139095040u;
                                        v_1629 = v_1626 << 13u;
                                        v_1630 = v_1628 | v_1629;
                                        v_1631 = as_type<float>(v_1630);
                                        HalfToFloat_ret_6 = v_1631;
                                        break;
                                    }
                                    v_1632 = v_1625 == 0u;
                                    if (v_1632) {
                                        v_1633 = v_1626 == 0u;
                                        if (v_1633) {
                                            v_1634 = as_type<float>(v_1623);
                                            HalfToFloat_ret_6 = v_1634;
                                            break;
                                        }
                                        v_1635 = float(v_1626);
                                        v_1636 = v_1635 * (5.9604645e-08f);
                                        v_1637 = as_type<uint>(v_1636);
                                        v_1638 = v_1637 | v_1623;
                                        v_1639 = as_type<float>(v_1638);
                                        HalfToFloat_ret_6 = v_1639;
                                        break;
                                    }
                                    v_1640 = v_1625 + 112u;
                                    v_1641 = v_1640 << 23u;
                                    v_1642 = v_1623 | v_1641;
                                    v_1643 = v_1626 << 13u;
                                    v_1644 = v_1642 | v_1643;
                                    v_1645 = as_type<float>(v_1644);
                                    HalfToFloat_ret_6 = v_1645;
                                    break;
                                }
                                BitsToFloat_ret_6 = HalfToFloat_ret_6;
                                break;
                            }
                            v_1646 = v_5 == 2u;
                            if (v_1646) {
                                v_1647 = LoadBits_ret_6 << 16u;
                                v_1648 = as_type<float>(v_1647);
                                BitsToFloat_ret_6 = v_1648;
                                break;
                            }
                            v_1649 = as_type<float>(LoadBits_ret_6);
                            BitsToFloat_ret_6 = v_1649;
                            break;
                        }
                        v_1650 = cond_3 * v_14;
                        v_1651 = v_302 + v_1650;
                        v_1652 = v_1651 + v_1585;
                        v_1653 = v_1652 + v_224;
                        while (true) {
                            if (v_1594) {
                                sc_69 = v_1594;
                            } else {
                                v_1654 = v_5 == 2u;
                                sc_69 = v_1654;
                            }
                            if (sc_69) {
                                TSize_ret_7 = 2u;
                                break;
                            }
                            v_1655 = v_5 == 6u;
                            if (v_1655) {
                                sc_70 = v_1655;
                            } else {
                                v_1656 = v_5 == 7u;
                                sc_70 = v_1656;
                            }
                            if (sc_70) {
                                TSize_ret_7 = 1u;
                                break;
                            }
                            v_1657 = v_5 == 5u;
                            if (v_1657) {
                                TSize_ret_7 = 8u;
                                break;
                            }
                            TSize_ret_7 = 4u;
                            break;
                        }
                        while (true) {
                            v_1658 = TSize_ret_7 == 4u;
                            if (v_1658) {
                                v_1659 = v_1653 * 4u;
                                v_1660 = v_1659 >> 2u;
                                v_1661 = RB.data[v_1660];
                                LoadBits_ret_7 = v_1661;
                                break;
                            }
                            v_1662 = TSize_ret_7 == 2u;
                            if (v_1662) {
                                v_1663 = v_1653 >> 1u;
                                v_1664 = v_1663 * 4u;
                                v_1665 = v_1664 >> 2u;
                                v_1666 = RB.data[v_1665];
                                v_1667 = v_1653 & 1u;
                                v_1668 = v_1667 * 16u;
                                v_1669 = v_1668 & 31u;
                                v_1670 = v_1666 >> ((v_1669 & 31u));
                                v_1671 = v_1670 & 65535u;
                                LoadBits_ret_7 = v_1671;
                                break;
                            }
                            v_1672 = v_1653 >> 2u;
                            v_1673 = v_1672 * 4u;
                            v_1674 = v_1673 >> 2u;
                            v_1675 = RB.data[v_1674];
                            v_1676 = v_1653 & 3u;
                            v_1677 = v_1676 * 8u;
                            v_1678 = v_1677 & 31u;
                            v_1679 = v_1675 >> ((v_1678 & 31u));
                            v_1680 = v_1679 & 255u;
                            LoadBits_ret_7 = v_1680;
                            break;
                        }
                        while (true) {
                            if (v_1594) {
                                while (true) {
                                    v_1681 = LoadBits_ret_7 & 32768u;
                                    v_1682 = v_1681 << 16u;
                                    v_1683 = LoadBits_ret_7 >> 10u;
                                    v_1684 = v_1683 & 31u;
                                    v_1685 = LoadBits_ret_7 & 1023u;
                                    v_1686 = v_1684 == 31u;
                                    if (v_1686) {
                                        v_1687 = v_1682 | 2139095040u;
                                        v_1688 = v_1685 << 13u;
                                        v_1689 = v_1687 | v_1688;
                                        v_1690 = as_type<float>(v_1689);
                                        HalfToFloat_ret_7 = v_1690;
                                        break;
                                    }
                                    v_1691 = v_1684 == 0u;
                                    if (v_1691) {
                                        v_1692 = v_1685 == 0u;
                                        if (v_1692) {
                                            v_1693 = as_type<float>(v_1682);
                                            HalfToFloat_ret_7 = v_1693;
                                            break;
                                        }
                                        v_1694 = float(v_1685);
                                        v_1695 = v_1694 * (5.9604645e-08f);
                                        v_1696 = as_type<uint>(v_1695);
                                        v_1697 = v_1696 | v_1682;
                                        v_1698 = as_type<float>(v_1697);
                                        HalfToFloat_ret_7 = v_1698;
                                        break;
                                    }
                                    v_1699 = v_1684 + 112u;
                                    v_1700 = v_1699 << 23u;
                                    v_1701 = v_1682 | v_1700;
                                    v_1702 = v_1685 << 13u;
                                    v_1703 = v_1701 | v_1702;
                                    v_1704 = as_type<float>(v_1703);
                                    HalfToFloat_ret_7 = v_1704;
                                    break;
                                }
                                BitsToFloat_ret_7 = HalfToFloat_ret_7;
                                break;
                            }
                            v_1705 = v_5 == 2u;
                            if (v_1705) {
                                v_1706 = LoadBits_ret_7 << 16u;
                                v_1707 = as_type<float>(v_1706);
                                BitsToFloat_ret_7 = v_1707;
                                break;
                            }
                            v_1708 = as_type<float>(LoadBits_ret_7);
                            BitsToFloat_ret_7 = v_1708;
                            break;
                        }
                        wbh = BitsToFloat_ret_6;
                        rbh = BitsToFloat_ret_7;
                    } else {
                        wbh = 0.0f;
                        rbh = 0.0f;
                    }
                    v_1709 = rec[2];
                    v_1710 = v_1709 + rbh;
                    v_1711 = RcAct_ret_9 * v_1710;
                    v_1712 = v_1591 + v_1711;
                    v_1713 = v_1712 + wbh;
                    z = RcAct_ret_8;
                    cand = v_1713;
                }
                v_1714 = rp.clip;
                while (true) {
                    v_1715 = v_1714 > 0.0f;
                    if (v_1715) {
                        v_1716 = as_type<uint>(cand);
                        v_1717 = v_1716 & 2139095040u;
                        v_1718 = v_1717 == 2139095040u;
                        if (v_1718) {
                            v_1719 = v_1716 & 8388607u;
                            v_1720 = v_1719 != 0u;
                            sc_71 = v_1720;
                        } else {
                            sc_71 = v_1718;
                        }
                        v_1721 = !sc_71;
                        sc_72 = v_1721;
                    } else {
                        sc_72 = v_1715;
                    }
                    if (sc_72) {
                        v_1722 = -v_1714;
                        v_1723 = max(cand, v_1722);
                        v_1724 = min(v_1723, v_1714);
                        RcClip_ret_9 = v_1724;
                        break;
                    }
                    RcClip_ret_9 = cand;
                    break;
                }
                while (true) {
                    v_1725 = v_343 == 0u;
                    if (v_1725) {
                        v_1726 = -RcClip_ret_9;
                        v_1727 = exp(v_1726);
                        v_1728 = 1.0f + v_1727;
                        v_1729 = 1.0f / v_1728;
                        RcAct_ret_10 = v_1729;
                        break;
                    }
                    v_1730 = v_343 == 1u;
                    if (v_1730) {
                        v_1731 = abs(RcClip_ret_9);
                        v_1732 = min(v_1731, 20.0f);
                        v_1733 = ((-2.0f)) * v_1732;
                        v_1734 = exp(v_1733);
                        v_1735 = 1.0f - v_1734;
                        v_1736 = 1.0f + v_1734;
                        v_1737 = v_1735 / v_1736;
                        v_1738 = RcClip_ret_9 < 0.0f;
                        if (v_1738) {
                            v_1739 = -v_1737;
                            cond_91 = v_1739;
                        } else {
                            v_1740 = as_type<uint>(RcClip_ret_9);
                            v_1741 = v_1740 & 2139095040u;
                            v_1742 = v_1741 == 2139095040u;
                            if (v_1742) {
                                v_1743 = v_1740 & 8388607u;
                                v_1744 = v_1743 != 0u;
                                sc_73 = v_1744;
                            } else {
                                sc_73 = v_1742;
                            }
                            if (sc_73) {
                                cond_92 = RcClip_ret_9;
                            } else {
                                cond_92 = v_1737;
                            }
                            cond_91 = cond_92;
                        }
                        RcAct_ret_10 = cond_91;
                        break;
                    }
                    v_1745 = v_343 == 2u;
                    if (v_1745) {
                        v_1746 = as_type<uint>(RcClip_ret_9);
                        v_1747 = v_1746 & 2139095040u;
                        v_1748 = v_1747 == 2139095040u;
                        if (v_1748) {
                            v_1749 = v_1746 & 8388607u;
                            v_1750 = v_1749 != 0u;
                            sc_74 = v_1750;
                        } else {
                            sc_74 = v_1748;
                        }
                        if (sc_74) {
                            cond_93 = RcClip_ret_9;
                        } else {
                            v_1751 = max(RcClip_ret_9, 0.0f);
                            cond_93 = v_1751;
                        }
                        RcAct_ret_10 = cond_93;
                        break;
                    }
                    v_1752 = v_343 == 3u;
                    if (v_1752) {
                        v_1753 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1754 = v_1753 + SlotBeta_ret_1;
                        RcAct_ret_10 = v_1754;
                        break;
                    }
                    v_1755 = v_343 == 4u;
                    if (v_1755) {
                        v_1756 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1757 = RcClip_ret_9 < 0.0f;
                        if (v_1757) {
                            cond_94 = v_1756;
                        } else {
                            cond_94 = RcClip_ret_9;
                        }
                        RcAct_ret_10 = cond_94;
                        break;
                    }
                    v_1758 = v_343 == 5u;
                    if (v_1758) {
                        v_1759 = RcClip_ret_9 > SlotAlpha_ret_1;
                        if (v_1759) {
                            cond_95 = RcClip_ret_9;
                        } else {
                            cond_95 = 0.0f;
                        }
                        RcAct_ret_10 = cond_95;
                        break;
                    }
                    v_1760 = v_343 == 6u;
                    if (v_1760) {
                        v_1761 = SlotBeta_ret_1 * RcClip_ret_9;
                        v_1762 = abs(v_1761);
                        v_1763 = min(v_1762, 20.0f);
                        v_1764 = ((-2.0f)) * v_1763;
                        v_1765 = exp(v_1764);
                        v_1766 = 1.0f - v_1765;
                        v_1767 = 1.0f + v_1765;
                        v_1768 = v_1766 / v_1767;
                        v_1769 = v_1761 < 0.0f;
                        if (v_1769) {
                            v_1770 = -v_1768;
                            cond_96 = v_1770;
                        } else {
                            v_1771 = as_type<uint>(v_1761);
                            v_1772 = v_1771 & 2139095040u;
                            v_1773 = v_1772 == 2139095040u;
                            if (v_1773) {
                                v_1774 = v_1771 & 8388607u;
                                v_1775 = v_1774 != 0u;
                                sc_75 = v_1775;
                            } else {
                                sc_75 = v_1773;
                            }
                            if (sc_75) {
                                cond_97 = v_1761;
                            } else {
                                cond_97 = v_1768;
                            }
                            cond_96 = cond_97;
                        }
                        v_1776 = SlotAlpha_ret_1 * cond_96;
                        RcAct_ret_10 = v_1776;
                        break;
                    }
                    v_1777 = v_343 == 7u;
                    if (v_1777) {
                        v_1778 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1779 = v_1778 + SlotBeta_ret_1;
                        v_1780 = max(0.0f, v_1779);
                        v_1781 = min(1.0f, v_1780);
                        RcAct_ret_10 = v_1781;
                        break;
                    }
                    v_1782 = v_343 == 8u;
                    if (v_1782) {
                        v_1783 = RcClip_ret_9 >= 0.0f;
                        if (v_1783) {
                            cond_98 = RcClip_ret_9;
                        } else {
                            v_1784 = exp(RcClip_ret_9);
                            v_1785 = v_1784 - 1.0f;
                            v_1786 = SlotAlpha_ret_1 * v_1785;
                            cond_98 = v_1786;
                        }
                        RcAct_ret_10 = cond_98;
                        break;
                    }
                    v_1787 = v_343 == 9u;
                    if (v_1787) {
                        v_1788 = abs(RcClip_ret_9);
                        v_1789 = 1.0f + v_1788;
                        v_1790 = RcClip_ret_9 / v_1789;
                        RcAct_ret_10 = v_1790;
                        break;
                    }
                    v_1791 = max(RcClip_ret_9, 0.0f);
                    v_1792 = abs(RcClip_ret_9);
                    v_1793 = -v_1792;
                    v_1794 = exp(v_1793);
                    v_1795 = 1.0f + v_1794;
                    v_1796 = log(v_1795);
                    v_1797 = v_1791 + v_1796;
                    RcAct_ret_10 = v_1797;
                    break;
                }
                v_1798 = 1.0f - z;
                v_1799 = v_1798 * RcAct_ret_10;
                v_1800 = z * v_272;
                v_1801 = v_1799 + v_1800;
                v_1802 = v_257 * 4u;
                v_1803 = v_1802 >> 2u;
                v_1804 = as_type<uint>(v_1801);
                RS.data[v_1803] = v_1804;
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
    array<float, 80> v_1805;
    uint3 v_1806;
    uint3 v_1807;
    v_1805 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1805;
    v_1806 = RcStep_gid;
    v_1807 = RcStep_tid;
    RcStep_1(v_1806, v_1807, rp, RR, RB, RP, RL, RX, RS, sums);
    return;
}

