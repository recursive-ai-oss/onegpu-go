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
    array<float4, 8> rv;
    array<float4, 8> xv;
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
    float acc0;
    uint kb;
    bool v_63;
    uint tn;
    bool v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    bool v_69;
    uint cond_7;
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
    float v_90;
    float v_91;
    float v_92;
    float v_93;
    float4 v_94;
    uint t;
    float v_95;
    float v_96;
    float v_97;
    float v_98;
    float4 v_99;
    uint t_1;
    uint v_100;
    float acc0_1;
    uint tn_1;
    bool v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint t_2;
    float4 v_106;
    float v_107;
    uint t_3;
    float4 v_108;
    float v_109;
    float v_110;
    float v_111;
    float4 v_112;
    float v_113;
    float4 v_114;
    float v_115;
    float v_116;
    float v_117;
    float4 v_118;
    float v_119;
    float4 v_120;
    float v_121;
    float v_122;
    float v_123;
    float4 v_124;
    float v_125;
    float4 v_126;
    float v_127;
    float v_128;
    float v_129;
    bool v_130;
    float cond_8;
    uint v_131;
    uint v_132;
    float acc0_2;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    bool v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    bool v_148;
    bool sc_3;
    bool v_149;
    uint v_150;
    uint v_151;
    bool v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    int v_158;
    int v_159;
    int v_160;
    uint v_161;
    uint len;
    uint v_162;
    uint v_163;
    bool v_164;
    uint cond_9;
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
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    float v_193;
    bool v_194;
    bool v_195;
    bool v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    bool v_200;
    bool sc_4;
    bool v_201;
    bool sc_5;
    uint v_202;
    uint v_203;
    uint cond_10;
    uint v_204;
    bool v_205;
    uint v_206;
    uint v_207;
    uint cond_11;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    bool v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint gi;
    bool v_224;
    bool v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    float v_231;
    uint v_232;
    float v_233;
    uint v_234;
    float v_235;
    uint v_236;
    float v_237;
    uint v_238;
    float v_239;
    uint v_240;
    float v_241;
    uint v_242;
    float v_243;
    uint v_244;
    float v_245;
    float v_246;
    float v_247;
    float v_248;
    float v_249;
    float v_250;
    float v_251;
    float v_252;
    float v_253;
    uint t_4;
    uint v_254;
    bool sc_6;
    uint cond_12;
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
    float v_271;
    float SlotAlpha_ret;
    bool v_272;
    float v_273;
    bool v_274;
    float v_275;
    bool v_276;
    float v_277;
    bool v_278;
    float v_279;
    float v_280;
    float v_281;
    float SlotBeta_ret;
    bool v_282;
    float v_283;
    bool v_284;
    float v_285;
    bool v_286;
    float v_287;
    bool v_288;
    float v_289;
    float v_290;
    bool v_291;
    float v_292;
    float SlotAlpha_ret_1;
    bool v_293;
    float v_294;
    bool v_295;
    float v_296;
    bool v_297;
    float v_298;
    bool v_299;
    float v_300;
    float v_301;
    float v_302;
    float SlotBeta_ret_1;
    bool v_303;
    float v_304;
    bool v_305;
    float v_306;
    bool v_307;
    float v_308;
    bool v_309;
    float v_310;
    float v_311;
    bool v_312;
    float v_313;
    float SlotAlpha_ret_2;
    bool v_314;
    float v_315;
    bool v_316;
    float v_317;
    bool v_318;
    float v_319;
    bool v_320;
    float v_321;
    float v_322;
    float v_323;
    float SlotBeta_ret_2;
    bool v_324;
    float v_325;
    bool v_326;
    float v_327;
    bool v_328;
    float v_329;
    bool v_330;
    float v_331;
    float v_332;
    uint gi_1;
    bool v_333;
    bool v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    float v_342;
    uint v_343;
    uint v_344;
    bool v_345;
    bool sc_7;
    bool v_346;
    uint TSize_ret;
    bool v_347;
    bool sc_8;
    bool v_348;
    bool v_349;
    bool v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint LoadBits_ret;
    bool v_354;
    uint v_355;
    uint v_356;
    uint v_357;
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
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    bool v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    float v_382;
    float HalfToFloat_ret;
    bool v_383;
    bool v_384;
    float v_385;
    float v_386;
    float v_387;
    uint v_388;
    uint v_389;
    float v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    float v_396;
    float BitsToFloat_ret;
    bool v_397;
    uint v_398;
    float v_399;
    float v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    uint v_404;
    bool sc_9;
    bool v_405;
    uint TSize_ret_1;
    bool v_406;
    bool sc_10;
    bool v_407;
    bool v_408;
    bool v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint LoadBits_ret_1;
    bool v_413;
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
    bool v_437;
    uint v_438;
    uint v_439;
    uint v_440;
    float v_441;
    float HalfToFloat_ret_1;
    bool v_442;
    bool v_443;
    float v_444;
    float v_445;
    float v_446;
    uint v_447;
    uint v_448;
    float v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    float v_455;
    float BitsToFloat_ret_1;
    bool v_456;
    uint v_457;
    float v_458;
    float v_459;
    float wb;
    float rb;
    uint t_5;
    float v_460;
    float v_461;
    float v_462;
    float v_463;
    float v_464;
    uint t_6;
    uint v_465;
    bool v_466;
    float v_467;
    float v_468;
    bool v_469;
    uint v_470;
    uint v_471;
    bool v_472;
    uint v_473;
    bool v_474;
    bool sc_11;
    bool v_475;
    bool sc_12;
    float v_476;
    float v_477;
    float v_478;
    float RcClip_ret;
    bool v_479;
    float v_480;
    float v_481;
    float v_482;
    float v_483;
    float RcAct_ret;
    bool v_484;
    float v_485;
    float v_486;
    float v_487;
    float v_488;
    float v_489;
    float v_490;
    float v_491;
    bool v_492;
    float v_493;
    float cond_13;
    uint v_494;
    uint v_495;
    bool v_496;
    uint v_497;
    bool v_498;
    bool sc_13;
    float cond_14;
    bool v_499;
    uint v_500;
    uint v_501;
    bool v_502;
    uint v_503;
    bool v_504;
    bool sc_14;
    float cond_15;
    float v_505;
    bool v_506;
    float v_507;
    float v_508;
    bool v_509;
    float v_510;
    bool v_511;
    float cond_16;
    bool v_512;
    bool v_513;
    float cond_17;
    bool v_514;
    float v_515;
    float v_516;
    float v_517;
    float v_518;
    float v_519;
    float v_520;
    float v_521;
    float v_522;
    bool v_523;
    float v_524;
    float cond_18;
    uint v_525;
    uint v_526;
    bool v_527;
    uint v_528;
    bool v_529;
    bool sc_15;
    float cond_19;
    float v_530;
    bool v_531;
    float v_532;
    float v_533;
    float v_534;
    float v_535;
    bool v_536;
    bool v_537;
    float cond_20;
    float v_538;
    float v_539;
    float v_540;
    bool v_541;
    float v_542;
    float v_543;
    float v_544;
    float v_545;
    float v_546;
    float v_547;
    float v_548;
    float v_549;
    float v_550;
    float v_551;
    uint v_552;
    uint v_553;
    uint v_554;
    uint v_555;
    uint v_556;
    uint v_557;
    float v_558;
    uint v_559;
    bool v_560;
    uint v_561;
    uint v_562;
    uint v_563;
    uint v_564;
    uint v_565;
    bool v_566;
    bool sc_16;
    bool v_567;
    uint TSize_ret_2;
    bool v_568;
    bool sc_17;
    bool v_569;
    bool v_570;
    bool v_571;
    uint v_572;
    uint v_573;
    uint v_574;
    uint LoadBits_ret_2;
    bool v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    uint v_580;
    uint v_581;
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
    uint v_600;
    uint v_601;
    uint v_602;
    float v_603;
    float HalfToFloat_ret_2;
    bool v_604;
    bool v_605;
    float v_606;
    float v_607;
    float v_608;
    uint v_609;
    uint v_610;
    float v_611;
    uint v_612;
    uint v_613;
    uint v_614;
    uint v_615;
    uint v_616;
    float v_617;
    float BitsToFloat_ret_2;
    bool v_618;
    uint v_619;
    float v_620;
    float v_621;
    uint v_622;
    uint v_623;
    bool sc_18;
    bool v_624;
    uint TSize_ret_3;
    bool v_625;
    bool sc_19;
    bool v_626;
    bool v_627;
    bool v_628;
    uint v_629;
    uint v_630;
    uint v_631;
    uint LoadBits_ret_3;
    bool v_632;
    uint v_633;
    uint v_634;
    uint v_635;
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
    uint v_654;
    uint v_655;
    bool v_656;
    uint v_657;
    uint v_658;
    uint v_659;
    float v_660;
    float HalfToFloat_ret_3;
    bool v_661;
    bool v_662;
    float v_663;
    float v_664;
    float v_665;
    uint v_666;
    uint v_667;
    float v_668;
    uint v_669;
    uint v_670;
    uint v_671;
    uint v_672;
    uint v_673;
    float v_674;
    float BitsToFloat_ret_3;
    bool v_675;
    uint v_676;
    float v_677;
    float v_678;
    uint v_679;
    uint v_680;
    uint v_681;
    bool sc_20;
    bool v_682;
    uint TSize_ret_4;
    bool v_683;
    bool sc_21;
    bool v_684;
    bool v_685;
    bool v_686;
    uint v_687;
    uint v_688;
    uint v_689;
    uint LoadBits_ret_4;
    bool v_690;
    uint v_691;
    uint v_692;
    uint v_693;
    uint v_694;
    uint v_695;
    uint v_696;
    uint v_697;
    uint v_698;
    uint v_699;
    uint v_700;
    uint v_701;
    uint v_702;
    uint v_703;
    uint v_704;
    uint v_705;
    uint v_706;
    uint v_707;
    uint v_708;
    uint v_709;
    uint v_710;
    uint v_711;
    uint v_712;
    uint v_713;
    bool v_714;
    uint v_715;
    uint v_716;
    uint v_717;
    float v_718;
    float HalfToFloat_ret_4;
    bool v_719;
    bool v_720;
    float v_721;
    float v_722;
    float v_723;
    uint v_724;
    uint v_725;
    float v_726;
    uint v_727;
    uint v_728;
    uint v_729;
    uint v_730;
    uint v_731;
    float v_732;
    float BitsToFloat_ret_4;
    bool v_733;
    uint v_734;
    float v_735;
    float v_736;
    float pi;
    float po;
    float pf;
    float v_737;
    float v_738;
    float v_739;
    float v_740;
    bool v_741;
    uint v_742;
    uint v_743;
    bool v_744;
    uint v_745;
    bool v_746;
    bool sc_22;
    bool v_747;
    bool sc_23;
    float v_748;
    float v_749;
    float v_750;
    float RcClip_ret_1;
    bool v_751;
    float v_752;
    float v_753;
    float v_754;
    float v_755;
    float RcAct_ret_1;
    bool v_756;
    float v_757;
    float v_758;
    float v_759;
    float v_760;
    float v_761;
    float v_762;
    float v_763;
    bool v_764;
    float v_765;
    float cond_21;
    uint v_766;
    uint v_767;
    bool v_768;
    uint v_769;
    bool v_770;
    bool sc_24;
    float cond_22;
    bool v_771;
    uint v_772;
    uint v_773;
    bool v_774;
    uint v_775;
    bool v_776;
    bool sc_25;
    float cond_23;
    float v_777;
    bool v_778;
    float v_779;
    float v_780;
    bool v_781;
    float v_782;
    bool v_783;
    float cond_24;
    bool v_784;
    bool v_785;
    float cond_25;
    bool v_786;
    float v_787;
    float v_788;
    float v_789;
    float v_790;
    float v_791;
    float v_792;
    float v_793;
    float v_794;
    bool v_795;
    float v_796;
    float cond_26;
    uint v_797;
    uint v_798;
    bool v_799;
    uint v_800;
    bool v_801;
    bool sc_26;
    float cond_27;
    float v_802;
    bool v_803;
    float v_804;
    float v_805;
    float v_806;
    float v_807;
    bool v_808;
    bool v_809;
    float cond_28;
    float v_810;
    float v_811;
    float v_812;
    bool v_813;
    float v_814;
    float v_815;
    float v_816;
    float v_817;
    float v_818;
    float v_819;
    float v_820;
    float v_821;
    float v_822;
    float v_823;
    float v_824;
    uint v_825;
    bool v_826;
    float v_827;
    float v_828;
    float v_829;
    uint v_830;
    uint v_831;
    bool v_832;
    uint v_833;
    bool v_834;
    bool sc_27;
    bool v_835;
    bool sc_28;
    float v_836;
    float v_837;
    float v_838;
    float RcClip_ret_2;
    float v_839;
    float v_840;
    float v_841;
    float v_842;
    float RcAct_ret_2;
    bool v_843;
    float v_844;
    float v_845;
    float v_846;
    float v_847;
    float v_848;
    float v_849;
    float v_850;
    bool v_851;
    float v_852;
    float cond_29;
    uint v_853;
    uint v_854;
    bool v_855;
    uint v_856;
    bool v_857;
    bool sc_29;
    float cond_30;
    bool v_858;
    uint v_859;
    uint v_860;
    bool v_861;
    uint v_862;
    bool v_863;
    bool sc_30;
    float cond_31;
    float v_864;
    bool v_865;
    float v_866;
    float v_867;
    bool v_868;
    float v_869;
    bool v_870;
    float cond_32;
    bool v_871;
    bool v_872;
    float cond_33;
    bool v_873;
    float v_874;
    float v_875;
    float v_876;
    float v_877;
    float v_878;
    float v_879;
    float v_880;
    float v_881;
    bool v_882;
    float v_883;
    float cond_34;
    uint v_884;
    uint v_885;
    bool v_886;
    uint v_887;
    bool v_888;
    bool sc_31;
    float cond_35;
    float v_889;
    bool v_890;
    float v_891;
    float v_892;
    float v_893;
    float v_894;
    bool v_895;
    bool v_896;
    float cond_36;
    float v_897;
    float v_898;
    float v_899;
    bool v_900;
    float v_901;
    float v_902;
    float v_903;
    float v_904;
    float v_905;
    float v_906;
    float v_907;
    float v_908;
    float v_909;
    float v_910;
    float fg;
    float v_911;
    uint v_912;
    uint v_913;
    bool v_914;
    uint v_915;
    bool v_916;
    bool sc_32;
    bool v_917;
    bool sc_33;
    float v_918;
    float v_919;
    float v_920;
    float RcClip_ret_3;
    bool v_921;
    float v_922;
    float v_923;
    float v_924;
    float v_925;
    float RcAct_ret_3;
    bool v_926;
    float v_927;
    float v_928;
    float v_929;
    float v_930;
    float v_931;
    float v_932;
    float v_933;
    bool v_934;
    float v_935;
    float cond_37;
    uint v_936;
    uint v_937;
    bool v_938;
    uint v_939;
    bool v_940;
    bool sc_34;
    float cond_38;
    bool v_941;
    uint v_942;
    uint v_943;
    bool v_944;
    uint v_945;
    bool v_946;
    bool sc_35;
    float cond_39;
    float v_947;
    bool v_948;
    float v_949;
    float v_950;
    bool v_951;
    float v_952;
    bool v_953;
    float cond_40;
    bool v_954;
    bool v_955;
    float cond_41;
    bool v_956;
    float v_957;
    float v_958;
    float v_959;
    float v_960;
    float v_961;
    float v_962;
    float v_963;
    float v_964;
    bool v_965;
    float v_966;
    float cond_42;
    uint v_967;
    uint v_968;
    bool v_969;
    uint v_970;
    bool v_971;
    bool sc_36;
    float cond_43;
    float v_972;
    bool v_973;
    float v_974;
    float v_975;
    float v_976;
    float v_977;
    bool v_978;
    bool v_979;
    float cond_44;
    float v_980;
    float v_981;
    float v_982;
    bool v_983;
    float v_984;
    float v_985;
    float v_986;
    float v_987;
    float v_988;
    float v_989;
    float v_990;
    float v_991;
    float v_992;
    float v_993;
    float v_994;
    float v_995;
    float v_996;
    float v_997;
    float v_998;
    float v_999;
    uint v_1000;
    uint v_1001;
    bool v_1002;
    uint v_1003;
    bool v_1004;
    bool sc_37;
    bool v_1005;
    bool sc_38;
    float v_1006;
    float v_1007;
    float v_1008;
    float RcClip_ret_4;
    float v_1009;
    float v_1010;
    float v_1011;
    float v_1012;
    float RcAct_ret_4;
    bool v_1013;
    float v_1014;
    float v_1015;
    float v_1016;
    float v_1017;
    float v_1018;
    float v_1019;
    float v_1020;
    bool v_1021;
    float v_1022;
    float cond_45;
    uint v_1023;
    uint v_1024;
    bool v_1025;
    uint v_1026;
    bool v_1027;
    bool sc_39;
    float cond_46;
    bool v_1028;
    uint v_1029;
    uint v_1030;
    bool v_1031;
    uint v_1032;
    bool v_1033;
    bool sc_40;
    float cond_47;
    float v_1034;
    bool v_1035;
    float v_1036;
    float v_1037;
    bool v_1038;
    float v_1039;
    bool v_1040;
    float cond_48;
    bool v_1041;
    bool v_1042;
    float cond_49;
    bool v_1043;
    float v_1044;
    float v_1045;
    float v_1046;
    float v_1047;
    float v_1048;
    float v_1049;
    float v_1050;
    float v_1051;
    bool v_1052;
    float v_1053;
    float cond_50;
    uint v_1054;
    uint v_1055;
    bool v_1056;
    uint v_1057;
    bool v_1058;
    bool sc_41;
    float cond_51;
    float v_1059;
    bool v_1060;
    float v_1061;
    float v_1062;
    float v_1063;
    float v_1064;
    bool v_1065;
    bool v_1066;
    float cond_52;
    float v_1067;
    float v_1068;
    float v_1069;
    bool v_1070;
    float v_1071;
    float v_1072;
    float v_1073;
    float v_1074;
    float v_1075;
    float v_1076;
    float v_1077;
    float v_1078;
    float v_1079;
    float v_1080;
    bool v_1081;
    float v_1082;
    float v_1083;
    float v_1084;
    float v_1085;
    float RcAct_ret_5;
    bool v_1086;
    float v_1087;
    float v_1088;
    float v_1089;
    float v_1090;
    float v_1091;
    float v_1092;
    float v_1093;
    bool v_1094;
    float v_1095;
    float cond_53;
    uint v_1096;
    uint v_1097;
    bool v_1098;
    uint v_1099;
    bool v_1100;
    bool sc_42;
    float cond_54;
    bool v_1101;
    uint v_1102;
    uint v_1103;
    bool v_1104;
    uint v_1105;
    bool v_1106;
    bool sc_43;
    float cond_55;
    float v_1107;
    bool v_1108;
    float v_1109;
    float v_1110;
    bool v_1111;
    float v_1112;
    bool v_1113;
    float cond_56;
    bool v_1114;
    bool v_1115;
    float cond_57;
    bool v_1116;
    float v_1117;
    float v_1118;
    float v_1119;
    float v_1120;
    float v_1121;
    float v_1122;
    float v_1123;
    float v_1124;
    bool v_1125;
    float v_1126;
    float cond_58;
    uint v_1127;
    uint v_1128;
    bool v_1129;
    uint v_1130;
    bool v_1131;
    bool sc_44;
    float cond_59;
    float v_1132;
    bool v_1133;
    float v_1134;
    float v_1135;
    float v_1136;
    float v_1137;
    bool v_1138;
    bool v_1139;
    float cond_60;
    float v_1140;
    float v_1141;
    float v_1142;
    bool v_1143;
    float v_1144;
    float v_1145;
    float v_1146;
    float v_1147;
    float v_1148;
    float v_1149;
    float v_1150;
    float v_1151;
    float v_1152;
    float v_1153;
    float v_1154;
    uint v_1155;
    uint v_1156;
    uint v_1157;
    uint v_1158;
    bool v_1159;
    float v_1160;
    float v_1161;
    bool v_1162;
    uint v_1163;
    uint v_1164;
    bool v_1165;
    uint v_1166;
    bool v_1167;
    bool sc_45;
    bool v_1168;
    bool sc_46;
    float v_1169;
    float v_1170;
    float v_1171;
    float RcClip_ret_5;
    bool v_1172;
    float v_1173;
    float v_1174;
    float v_1175;
    float v_1176;
    float RcAct_ret_6;
    bool v_1177;
    float v_1178;
    float v_1179;
    float v_1180;
    float v_1181;
    float v_1182;
    float v_1183;
    float v_1184;
    bool v_1185;
    float v_1186;
    float cond_61;
    uint v_1187;
    uint v_1188;
    bool v_1189;
    uint v_1190;
    bool v_1191;
    bool sc_47;
    float cond_62;
    bool v_1192;
    uint v_1193;
    uint v_1194;
    bool v_1195;
    uint v_1196;
    bool v_1197;
    bool sc_48;
    float cond_63;
    float v_1198;
    bool v_1199;
    float v_1200;
    float v_1201;
    bool v_1202;
    float v_1203;
    bool v_1204;
    float cond_64;
    bool v_1205;
    bool v_1206;
    float cond_65;
    bool v_1207;
    float v_1208;
    float v_1209;
    float v_1210;
    float v_1211;
    float v_1212;
    float v_1213;
    float v_1214;
    float v_1215;
    bool v_1216;
    float v_1217;
    float cond_66;
    uint v_1218;
    uint v_1219;
    bool v_1220;
    uint v_1221;
    bool v_1222;
    bool sc_49;
    float cond_67;
    float v_1223;
    bool v_1224;
    float v_1225;
    float v_1226;
    float v_1227;
    float v_1228;
    bool v_1229;
    bool v_1230;
    float cond_68;
    float v_1231;
    float v_1232;
    float v_1233;
    bool v_1234;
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
    uint v_1246;
    uint v_1247;
    bool v_1248;
    uint v_1249;
    bool v_1250;
    bool sc_50;
    bool v_1251;
    bool sc_51;
    float v_1252;
    float v_1253;
    float v_1254;
    float RcClip_ret_6;
    float v_1255;
    float v_1256;
    float v_1257;
    float v_1258;
    float RcAct_ret_7;
    bool v_1259;
    float v_1260;
    float v_1261;
    float v_1262;
    float v_1263;
    float v_1264;
    float v_1265;
    float v_1266;
    bool v_1267;
    float v_1268;
    float cond_69;
    uint v_1269;
    uint v_1270;
    bool v_1271;
    uint v_1272;
    bool v_1273;
    bool sc_52;
    float cond_70;
    bool v_1274;
    uint v_1275;
    uint v_1276;
    bool v_1277;
    uint v_1278;
    bool v_1279;
    bool sc_53;
    float cond_71;
    float v_1280;
    bool v_1281;
    float v_1282;
    float v_1283;
    bool v_1284;
    float v_1285;
    bool v_1286;
    float cond_72;
    bool v_1287;
    bool v_1288;
    float cond_73;
    bool v_1289;
    float v_1290;
    float v_1291;
    float v_1292;
    float v_1293;
    float v_1294;
    float v_1295;
    float v_1296;
    float v_1297;
    bool v_1298;
    float v_1299;
    float cond_74;
    uint v_1300;
    uint v_1301;
    bool v_1302;
    uint v_1303;
    bool v_1304;
    bool sc_54;
    float cond_75;
    float v_1305;
    bool v_1306;
    float v_1307;
    float v_1308;
    float v_1309;
    float v_1310;
    bool v_1311;
    bool v_1312;
    float cond_76;
    float v_1313;
    float v_1314;
    float v_1315;
    bool v_1316;
    float v_1317;
    float v_1318;
    float v_1319;
    float v_1320;
    float v_1321;
    float v_1322;
    float v_1323;
    float v_1324;
    float v_1325;
    float v_1326;
    float v_1327;
    uint v_1328;
    uint v_1329;
    uint v_1330;
    uint v_1331;
    uint v_1332;
    uint v_1333;
    uint v_1334;
    uint v_1335;
    uint v_1336;
    float v_1337;
    float v_1338;
    float z;
    float cand;
    float v_1339;
    float v_1340;
    bool v_1341;
    uint v_1342;
    uint v_1343;
    bool v_1344;
    uint v_1345;
    bool v_1346;
    bool sc_55;
    bool v_1347;
    bool sc_56;
    float v_1348;
    float v_1349;
    float v_1350;
    float RcClip_ret_7;
    bool v_1351;
    float v_1352;
    float v_1353;
    float v_1354;
    float v_1355;
    float RcAct_ret_8;
    bool v_1356;
    float v_1357;
    float v_1358;
    float v_1359;
    float v_1360;
    float v_1361;
    float v_1362;
    float v_1363;
    bool v_1364;
    float v_1365;
    float cond_77;
    uint v_1366;
    uint v_1367;
    bool v_1368;
    uint v_1369;
    bool v_1370;
    bool sc_57;
    float cond_78;
    bool v_1371;
    uint v_1372;
    uint v_1373;
    bool v_1374;
    uint v_1375;
    bool v_1376;
    bool sc_58;
    float cond_79;
    float v_1377;
    bool v_1378;
    float v_1379;
    float v_1380;
    bool v_1381;
    float v_1382;
    bool v_1383;
    float cond_80;
    bool v_1384;
    bool v_1385;
    float cond_81;
    bool v_1386;
    float v_1387;
    float v_1388;
    float v_1389;
    float v_1390;
    float v_1391;
    float v_1392;
    float v_1393;
    float v_1394;
    bool v_1395;
    float v_1396;
    float cond_82;
    uint v_1397;
    uint v_1398;
    bool v_1399;
    uint v_1400;
    bool v_1401;
    bool sc_59;
    float cond_83;
    float v_1402;
    bool v_1403;
    float v_1404;
    float v_1405;
    float v_1406;
    float v_1407;
    bool v_1408;
    bool v_1409;
    float cond_84;
    float v_1410;
    float v_1411;
    float v_1412;
    bool v_1413;
    float v_1414;
    float v_1415;
    float v_1416;
    float v_1417;
    float v_1418;
    float v_1419;
    float v_1420;
    float v_1421;
    float v_1422;
    float v_1423;
    float v_1424;
    uint v_1425;
    uint v_1426;
    bool v_1427;
    uint v_1428;
    bool v_1429;
    bool sc_60;
    bool v_1430;
    bool sc_61;
    float v_1431;
    float v_1432;
    float v_1433;
    float RcClip_ret_8;
    float v_1434;
    float v_1435;
    float v_1436;
    float v_1437;
    float RcAct_ret_9;
    bool v_1438;
    float v_1439;
    float v_1440;
    float v_1441;
    float v_1442;
    float v_1443;
    float v_1444;
    float v_1445;
    bool v_1446;
    float v_1447;
    float cond_85;
    uint v_1448;
    uint v_1449;
    bool v_1450;
    uint v_1451;
    bool v_1452;
    bool sc_62;
    float cond_86;
    bool v_1453;
    uint v_1454;
    uint v_1455;
    bool v_1456;
    uint v_1457;
    bool v_1458;
    bool sc_63;
    float cond_87;
    float v_1459;
    bool v_1460;
    float v_1461;
    float v_1462;
    bool v_1463;
    float v_1464;
    bool v_1465;
    float cond_88;
    bool v_1466;
    bool v_1467;
    float cond_89;
    bool v_1468;
    float v_1469;
    float v_1470;
    float v_1471;
    float v_1472;
    float v_1473;
    float v_1474;
    float v_1475;
    float v_1476;
    bool v_1477;
    float v_1478;
    float cond_90;
    uint v_1479;
    uint v_1480;
    bool v_1481;
    uint v_1482;
    bool v_1483;
    bool sc_64;
    float cond_91;
    float v_1484;
    bool v_1485;
    float v_1486;
    float v_1487;
    float v_1488;
    float v_1489;
    bool v_1490;
    bool v_1491;
    float cond_92;
    float v_1492;
    float v_1493;
    float v_1494;
    bool v_1495;
    float v_1496;
    float v_1497;
    float v_1498;
    float v_1499;
    float v_1500;
    float v_1501;
    float v_1502;
    float v_1503;
    float v_1504;
    float v_1505;
    uint v_1506;
    uint v_1507;
    uint v_1508;
    uint v_1509;
    uint v_1510;
    uint v_1511;
    float v_1512;
    uint v_1513;
    uint v_1514;
    bool v_1515;
    bool sc_65;
    bool v_1516;
    uint TSize_ret_5;
    bool v_1517;
    bool sc_66;
    bool v_1518;
    bool v_1519;
    bool v_1520;
    uint v_1521;
    uint v_1522;
    uint v_1523;
    uint LoadBits_ret_5;
    bool v_1524;
    uint v_1525;
    uint v_1526;
    uint v_1527;
    uint v_1528;
    uint v_1529;
    uint v_1530;
    uint v_1531;
    uint v_1532;
    uint v_1533;
    uint v_1534;
    uint v_1535;
    uint v_1536;
    uint v_1537;
    uint v_1538;
    uint v_1539;
    uint v_1540;
    uint v_1541;
    uint v_1542;
    uint v_1543;
    uint v_1544;
    uint v_1545;
    uint v_1546;
    uint v_1547;
    bool v_1548;
    uint v_1549;
    uint v_1550;
    uint v_1551;
    float v_1552;
    float HalfToFloat_ret_5;
    bool v_1553;
    bool v_1554;
    float v_1555;
    float v_1556;
    float v_1557;
    uint v_1558;
    uint v_1559;
    float v_1560;
    uint v_1561;
    uint v_1562;
    uint v_1563;
    uint v_1564;
    uint v_1565;
    float v_1566;
    float BitsToFloat_ret_5;
    bool v_1567;
    uint v_1568;
    float v_1569;
    float v_1570;
    uint v_1571;
    uint v_1572;
    uint v_1573;
    uint v_1574;
    bool sc_67;
    bool v_1575;
    uint TSize_ret_6;
    bool v_1576;
    bool sc_68;
    bool v_1577;
    bool v_1578;
    bool v_1579;
    uint v_1580;
    uint v_1581;
    uint v_1582;
    uint LoadBits_ret_6;
    bool v_1583;
    uint v_1584;
    uint v_1585;
    uint v_1586;
    uint v_1587;
    uint v_1588;
    uint v_1589;
    uint v_1590;
    uint v_1591;
    uint v_1592;
    uint v_1593;
    uint v_1594;
    uint v_1595;
    uint v_1596;
    uint v_1597;
    uint v_1598;
    uint v_1599;
    uint v_1600;
    uint v_1601;
    uint v_1602;
    uint v_1603;
    uint v_1604;
    uint v_1605;
    uint v_1606;
    bool v_1607;
    uint v_1608;
    uint v_1609;
    uint v_1610;
    float v_1611;
    float HalfToFloat_ret_6;
    bool v_1612;
    bool v_1613;
    float v_1614;
    float v_1615;
    float v_1616;
    uint v_1617;
    uint v_1618;
    float v_1619;
    uint v_1620;
    uint v_1621;
    uint v_1622;
    uint v_1623;
    uint v_1624;
    float v_1625;
    float BitsToFloat_ret_6;
    bool v_1626;
    uint v_1627;
    float v_1628;
    float v_1629;
    float wbh;
    float rbh;
    float v_1630;
    float v_1631;
    float v_1632;
    float v_1633;
    float v_1634;
    float v_1635;
    bool v_1636;
    uint v_1637;
    uint v_1638;
    bool v_1639;
    uint v_1640;
    bool v_1641;
    bool sc_69;
    bool v_1642;
    bool sc_70;
    float v_1643;
    float v_1644;
    float v_1645;
    float RcClip_ret_9;
    bool v_1646;
    float v_1647;
    float v_1648;
    float v_1649;
    float v_1650;
    float RcAct_ret_10;
    bool v_1651;
    float v_1652;
    float v_1653;
    float v_1654;
    float v_1655;
    float v_1656;
    float v_1657;
    float v_1658;
    bool v_1659;
    float v_1660;
    float cond_93;
    uint v_1661;
    uint v_1662;
    bool v_1663;
    uint v_1664;
    bool v_1665;
    bool sc_71;
    float cond_94;
    bool v_1666;
    uint v_1667;
    uint v_1668;
    bool v_1669;
    uint v_1670;
    bool v_1671;
    bool sc_72;
    float cond_95;
    float v_1672;
    bool v_1673;
    float v_1674;
    float v_1675;
    bool v_1676;
    float v_1677;
    bool v_1678;
    float cond_96;
    bool v_1679;
    bool v_1680;
    float cond_97;
    bool v_1681;
    float v_1682;
    float v_1683;
    float v_1684;
    float v_1685;
    float v_1686;
    float v_1687;
    float v_1688;
    float v_1689;
    bool v_1690;
    float v_1691;
    float cond_98;
    uint v_1692;
    uint v_1693;
    bool v_1694;
    uint v_1695;
    bool v_1696;
    bool sc_73;
    float cond_99;
    float v_1697;
    bool v_1698;
    float v_1699;
    float v_1700;
    float v_1701;
    float v_1702;
    bool v_1703;
    bool v_1704;
    float cond_100;
    float v_1705;
    float v_1706;
    float v_1707;
    bool v_1708;
    float v_1709;
    float v_1710;
    float v_1711;
    float v_1712;
    float v_1713;
    float v_1714;
    float v_1715;
    float v_1716;
    float v_1717;
    float v_1718;
    float v_1719;
    float v_1720;
    float v_1721;
    float v_1722;
    uint v_1723;
    uint v_1724;
    uint v_1725;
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
        v_61 = v_29 * v_14;
        v_62 = v_60 + v_61;
        acc0 = 0.0f;
        kb = 0u;
        while (true) {
            v_63 = kb < v_14;
            if (!(v_63)) {
                break;
            }
            rv = array<float4, 8>{};
            xv = array<float4, 8>{};
            tn = 0u;
            while (true) {
                v_64 = tn < 8u;
                if (!(v_64)) {
                    break;
                }
                v_65 = tn * 8u;
                v_66 = v_65 + v_35;
                v_67 = v_66 * 4u;
                v_68 = kb + v_67;
                v_69 = v_68 < v_14;
                if (v_69) {
                    cond_7 = v_68;
                } else {
                    cond_7 = 0u;
                }
                v_70 = v_52 + cond_7;
                v_71 = v_70 * 4u;
                v_72 = v_71 >> 2u;
                v_73 = RR.data[v_72];
                v_74 = v_72 + 1u;
                v_75 = RR.data[v_74];
                v_76 = v_72 + 2u;
                v_77 = RR.data[v_76];
                v_78 = v_72 + 3u;
                v_79 = RR.data[v_78];
                v_80 = v_62 + cond_7;
                v_81 = v_80 * 4u;
                v_82 = v_81 >> 2u;
                v_83 = RS.data[v_82];
                v_84 = v_82 + 1u;
                v_85 = RS.data[v_84];
                v_86 = v_82 + 2u;
                v_87 = RS.data[v_86];
                v_88 = v_82 + 3u;
                v_89 = RS.data[v_88];
                v_90 = as_type<float>(v_73);
                v_91 = as_type<float>(v_75);
                v_92 = as_type<float>(v_77);
                v_93 = as_type<float>(v_79);
                v_94 = float4(v_90, v_91, v_92, v_93);
                t = tn;
                rv[t] = v_94;
                v_95 = as_type<float>(v_83);
                v_96 = as_type<float>(v_85);
                v_97 = as_type<float>(v_87);
                v_98 = as_type<float>(v_89);
                v_99 = float4(v_95, v_96, v_97, v_98);
                t_1 = tn;
                xv[t_1] = v_99;
                v_100 = tn + 1u;
                tn = v_100;
            }
            acc0_1 = acc0;
            tn_1 = 0u;
            while (true) {
                v_101 = tn_1 < 8u;
                if (!(v_101)) {
                    break;
                }
                v_102 = tn_1 * 8u;
                v_103 = v_102 + v_35;
                v_104 = v_103 * 4u;
                v_105 = kb + v_104;
                t_2 = tn_1;
                v_106 = rv[t_2];
                v_107 = v_106.x;
                t_3 = tn_1;
                v_108 = xv[t_3];
                v_109 = v_108.x;
                v_110 = v_107 * v_109;
                v_111 = acc0_1 + v_110;
                v_112 = rv[t_2];
                v_113 = v_112.y;
                v_114 = xv[t_3];
                v_115 = v_114.y;
                v_116 = v_113 * v_115;
                v_117 = v_111 + v_116;
                v_118 = rv[t_2];
                v_119 = v_118.z;
                v_120 = xv[t_3];
                v_121 = v_120.z;
                v_122 = v_119 * v_121;
                v_123 = v_117 + v_122;
                v_124 = rv[t_2];
                v_125 = v_124.w;
                v_126 = xv[t_3];
                v_127 = v_126.w;
                v_128 = v_125 * v_127;
                v_129 = v_123 + v_128;
                v_130 = v_105 < v_14;
                if (v_130) {
                    cond_8 = v_129;
                } else {
                    cond_8 = acc0_1;
                }
                v_131 = tn_1 + 1u;
                acc0_1 = cond_8;
                tn_1 = v_131;
            }
            v_132 = kb + 256u;
            acc0 = acc0_1;
            kb = v_132;
        }
        acc0_2 = acc0;
    } else {
        acc0_2 = 0.0f;
    }
    v_133 = v_34 * 8u;
    v_134 = v_133 * 8u;
    v_135 = v_134 + v_35;
    sums[v_135] = acc0_2;
    v_136 = v_135 + 8u;
    sums[v_136] = 0.0f;
    v_137 = v_135 + 16u;
    sums[v_137] = 0.0f;
    v_138 = v_135 + 24u;
    sums[v_138] = 0.0f;
    v_139 = v_135 + 32u;
    sums[v_139] = 0.0f;
    v_140 = v_135 + 40u;
    sums[v_140] = 0.0f;
    v_141 = v_135 + 48u;
    sums[v_141] = 0.0f;
    v_142 = v_135 + 56u;
    sums[v_142] = 0.0f;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_143 = v_13 * 8u;
    v_144 = v_31 >= v_143;
    if (v_144) {
        return;
    }
    v_145 = v_38 + v_34;
    v_146 = v_28 * 8u;
    v_147 = v_146 + v_35;
    v_148 = v_145 >= v_14;
    if (v_148) {
        sc_3 = v_148;
    } else {
        v_149 = v_147 >= v_18;
        sc_3 = v_149;
    }
    if (sc_3) {
        return;
    }
    v_150 = rp.seq;
    v_151 = v & 64u;
    v_152 = v_151 != 0u;
    if (v_152) {
        v_153 = rp.lo;
        v_154 = v_153 + v_147;
        v_155 = v_154 * 4u;
        v_156 = v_155 >> 2u;
        v_157 = RL.data[v_156];
        v_158 = as_type<int>(v_157);
        v_159 = int(v_150);
        v_160 = clamp(v_158, 0, v_159);
        v_161 = uint(v_160);
        len = v_161;
    } else {
        len = v_150;
    }
    v_162 = rp.so;
    v_163 = rp.step0;
    v_164 = v_163 == 0u;
    if (v_164) {
        cond_9 = 0u;
    } else {
        v_165 = 5u + v_163;
        v_166 = v_165 - 1u;
        cond_9 = v_166;
    }
    v_167 = cond_9 * v_33;
    v_168 = v_162 + v_167;
    v_169 = v_29 * v_18;
    v_170 = v_169 + v_147;
    v_171 = v_170 * v_14;
    v_172 = v_168 + v_171;
    v_173 = v_172 + v_145;
    v_174 = 5u + v_163;
    v_175 = v_174 * v_33;
    v_176 = v_162 + v_175;
    v_177 = v_176 + v_171;
    v_178 = v_177 + v_145;
    v_179 = v_162 + v_33;
    v_180 = v_179 + v_171;
    v_181 = v_180 + v_145;
    v_182 = 2u * v_33;
    v_183 = v_162 + v_182;
    v_184 = v_183 + v_171;
    v_185 = v_184 + v_145;
    v_186 = 3u * v_33;
    v_187 = v_162 + v_186;
    v_188 = v_187 + v_171;
    v_189 = v_188 + v_145;
    v_190 = v_173 * 4u;
    v_191 = v_190 >> 2u;
    v_192 = RS.data[v_191];
    v_193 = as_type<float>(v_192);
    v_194 = v_163 < len;
    v_195 = !v_194;
    if (v_195) {
        v_196 = v_3 != 1u;
        if (v_196) {
            v_197 = v_178 * 4u;
            v_198 = v_197 >> 2u;
            RS.data[v_198] = v_192;
        }
        return;
    }
    v_199 = v & 2048u;
    v_200 = v_199 != 0u;
    if (v_200) {
        sc_4 = v_200;
    } else {
        if (v_7) {
            v_201 = v_29 == 1u;
            sc_5 = v_201;
        } else {
            sc_5 = v_7;
        }
        sc_4 = sc_5;
    }
    if (sc_4) {
        v_202 = len - 1u;
        v_203 = v_202 - v_163;
        cond_10 = v_203;
    } else {
        cond_10 = v_163;
    }
    v_204 = v & 128u;
    v_205 = v_204 != 0u;
    if (v_205) {
        v_206 = v_147 * v_150;
        v_207 = v_206 + cond_10;
        cond_11 = v_207;
    } else {
        v_208 = cond_10 * v_18;
        v_209 = v_208 + v_147;
        cond_11 = v_209;
    }
    v_210 = rp.xo;
    v_211 = v_29 * v_150;
    v_212 = v_211 * v_18;
    v_213 = v_212 + cond_11;
    v_214 = v_213 * cond_3;
    v_215 = v_214 * v_14;
    v_216 = v_210 + v_215;
    v_217 = v & 16u;
    v_218 = v_217 != 0u;
    v_219 = rp.bo;
    v_220 = v_29 * 2u;
    v_221 = v_220 * cond_3;
    v_222 = v_221 * v_14;
    v_223 = v_219 + v_222;
    rec = array<float, 4>{};
    gi = 0u;
    while (true) {
        v_224 = gi < 4u;
        if (!(v_224)) {
            break;
        }
        v_225 = gi < gates_1;
        if (v_225) {
            v_226 = v_34 * gates_1;
            v_227 = v_226 + gi;
            v_228 = v_227 * 8u;
            v_229 = v_228 + v_35;
            v_230 = v_229 * 8u;
            v_231 = sums[v_230];
            v_232 = v_230 + 1u;
            v_233 = sums[v_232];
            v_234 = v_230 + 2u;
            v_235 = sums[v_234];
            v_236 = v_230 + 3u;
            v_237 = sums[v_236];
            v_238 = v_230 + 4u;
            v_239 = sums[v_238];
            v_240 = v_230 + 5u;
            v_241 = sums[v_240];
            v_242 = v_230 + 6u;
            v_243 = sums[v_242];
            v_244 = v_230 + 7u;
            v_245 = sums[v_244];
            v_246 = v_231 + v_239;
            v_247 = v_235 + v_243;
            v_248 = v_246 + v_247;
            v_249 = v_233 + v_241;
            v_250 = v_237 + v_245;
            v_251 = v_249 + v_250;
            v_252 = v_248 + v_251;
            v_253 = v_252;
        } else {
            v_253 = 0.0f;
        }
        t_4 = gi;
        rec[t_4] = v_253;
        v_254 = gi + 1u;
        gi = v_254;
    }
    if (sc_4) {
        sc_6 = v_7;
    } else {
        sc_6 = sc_4;
    }
    if (sc_6) {
        cond_12 = 3u;
    } else {
        cond_12 = 0u;
    }
    v_255 = rp.actKinds;
    v_256 = 4u * cond_12;
    v_257 = v_256 & 31u;
    v_258 = v_255 >> ((v_257 & 31u));
    v_259 = v_258 & 15u;
    v_260 = cond_12 + 1u;
    v_261 = 4u * v_260;
    v_262 = v_261 & 31u;
    v_263 = v_255 >> ((v_262 & 31u));
    v_264 = v_263 & 15u;
    v_265 = cond_12 + 2u;
    v_266 = 4u * v_265;
    v_267 = v_266 & 31u;
    v_268 = v_255 >> ((v_267 & 31u));
    v_269 = v_268 & 15u;
    while (true) {
        v_270 = cond_12 == 0u;
        if (v_270) {
            v_271 = rp.a0;
            SlotAlpha_ret = v_271;
            break;
        }
        v_272 = cond_12 == 1u;
        if (v_272) {
            v_273 = rp.a1;
            SlotAlpha_ret = v_273;
            break;
        }
        v_274 = cond_12 == 2u;
        if (v_274) {
            v_275 = rp.a2;
            SlotAlpha_ret = v_275;
            break;
        }
        v_276 = cond_12 == 3u;
        if (v_276) {
            v_277 = rp.a3;
            SlotAlpha_ret = v_277;
            break;
        }
        v_278 = cond_12 == 4u;
        if (v_278) {
            v_279 = rp.a4;
            SlotAlpha_ret = v_279;
            break;
        }
        v_280 = rp.a5;
        SlotAlpha_ret = v_280;
        break;
    }
    while (true) {
        if (v_270) {
            v_281 = rp.b0;
            SlotBeta_ret = v_281;
            break;
        }
        v_282 = cond_12 == 1u;
        if (v_282) {
            v_283 = rp.b1;
            SlotBeta_ret = v_283;
            break;
        }
        v_284 = cond_12 == 2u;
        if (v_284) {
            v_285 = rp.b2;
            SlotBeta_ret = v_285;
            break;
        }
        v_286 = cond_12 == 3u;
        if (v_286) {
            v_287 = rp.b3;
            SlotBeta_ret = v_287;
            break;
        }
        v_288 = cond_12 == 4u;
        if (v_288) {
            v_289 = rp.b4;
            SlotBeta_ret = v_289;
            break;
        }
        v_290 = rp.b5;
        SlotBeta_ret = v_290;
        break;
    }
    while (true) {
        v_291 = v_260 == 0u;
        if (v_291) {
            v_292 = rp.a0;
            SlotAlpha_ret_1 = v_292;
            break;
        }
        v_293 = v_260 == 1u;
        if (v_293) {
            v_294 = rp.a1;
            SlotAlpha_ret_1 = v_294;
            break;
        }
        v_295 = v_260 == 2u;
        if (v_295) {
            v_296 = rp.a2;
            SlotAlpha_ret_1 = v_296;
            break;
        }
        v_297 = v_260 == 3u;
        if (v_297) {
            v_298 = rp.a3;
            SlotAlpha_ret_1 = v_298;
            break;
        }
        v_299 = v_260 == 4u;
        if (v_299) {
            v_300 = rp.a4;
            SlotAlpha_ret_1 = v_300;
            break;
        }
        v_301 = rp.a5;
        SlotAlpha_ret_1 = v_301;
        break;
    }
    while (true) {
        if (v_291) {
            v_302 = rp.b0;
            SlotBeta_ret_1 = v_302;
            break;
        }
        v_303 = v_260 == 1u;
        if (v_303) {
            v_304 = rp.b1;
            SlotBeta_ret_1 = v_304;
            break;
        }
        v_305 = v_260 == 2u;
        if (v_305) {
            v_306 = rp.b2;
            SlotBeta_ret_1 = v_306;
            break;
        }
        v_307 = v_260 == 3u;
        if (v_307) {
            v_308 = rp.b3;
            SlotBeta_ret_1 = v_308;
            break;
        }
        v_309 = v_260 == 4u;
        if (v_309) {
            v_310 = rp.b4;
            SlotBeta_ret_1 = v_310;
            break;
        }
        v_311 = rp.b5;
        SlotBeta_ret_1 = v_311;
        break;
    }
    while (true) {
        v_312 = v_265 == 0u;
        if (v_312) {
            v_313 = rp.a0;
            SlotAlpha_ret_2 = v_313;
            break;
        }
        v_314 = v_265 == 1u;
        if (v_314) {
            v_315 = rp.a1;
            SlotAlpha_ret_2 = v_315;
            break;
        }
        v_316 = v_265 == 2u;
        if (v_316) {
            v_317 = rp.a2;
            SlotAlpha_ret_2 = v_317;
            break;
        }
        v_318 = v_265 == 3u;
        if (v_318) {
            v_319 = rp.a3;
            SlotAlpha_ret_2 = v_319;
            break;
        }
        v_320 = v_265 == 4u;
        if (v_320) {
            v_321 = rp.a4;
            SlotAlpha_ret_2 = v_321;
            break;
        }
        v_322 = rp.a5;
        SlotAlpha_ret_2 = v_322;
        break;
    }
    while (true) {
        if (v_312) {
            v_323 = rp.b0;
            SlotBeta_ret_2 = v_323;
            break;
        }
        v_324 = v_265 == 1u;
        if (v_324) {
            v_325 = rp.b1;
            SlotBeta_ret_2 = v_325;
            break;
        }
        v_326 = v_265 == 2u;
        if (v_326) {
            v_327 = rp.b2;
            SlotBeta_ret_2 = v_327;
            break;
        }
        v_328 = v_265 == 3u;
        if (v_328) {
            v_329 = rp.b3;
            SlotBeta_ret_2 = v_329;
            break;
        }
        v_330 = v_265 == 4u;
        if (v_330) {
            v_331 = rp.b4;
            SlotBeta_ret_2 = v_331;
            break;
        }
        v_332 = rp.b5;
        SlotBeta_ret_2 = v_332;
        break;
    }
    pre = array<float, 4>{};
    gi_1 = 0u;
    while (true) {
        v_333 = gi_1 < 4u;
        if (!(v_333)) {
            break;
        }
        v_334 = gi_1 < gates_1;
        if (v_334) {
            v_335 = g0 + gi_1;
            v_336 = v_335 * v_14;
            v_337 = v_216 + v_336;
            v_338 = v_337 + v_145;
            v_339 = v_338 * 4u;
            v_340 = v_339 >> 2u;
            v_341 = RX.data[v_340];
            v_342 = as_type<float>(v_341);
            if (v_218) {
                v_343 = v_223 + v_336;
                v_344 = v_343 + v_145;
                while (true) {
                    v_345 = v_5 == 1u;
                    if (v_345) {
                        sc_7 = v_345;
                    } else {
                        v_346 = v_5 == 2u;
                        sc_7 = v_346;
                    }
                    if (sc_7) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_347 = v_5 == 6u;
                    if (v_347) {
                        sc_8 = v_347;
                    } else {
                        v_348 = v_5 == 7u;
                        sc_8 = v_348;
                    }
                    if (sc_8) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_349 = v_5 == 5u;
                    if (v_349) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_350 = TSize_ret == 4u;
                    if (v_350) {
                        v_351 = v_344 * 4u;
                        v_352 = v_351 >> 2u;
                        v_353 = RB.data[v_352];
                        LoadBits_ret = v_353;
                        break;
                    }
                    v_354 = TSize_ret == 2u;
                    if (v_354) {
                        v_355 = v_344 >> 1u;
                        v_356 = v_355 * 4u;
                        v_357 = v_356 >> 2u;
                        v_358 = RB.data[v_357];
                        v_359 = v_344 & 1u;
                        v_360 = v_359 * 16u;
                        v_361 = v_360 & 31u;
                        v_362 = v_358 >> ((v_361 & 31u));
                        v_363 = v_362 & 65535u;
                        LoadBits_ret = v_363;
                        break;
                    }
                    v_364 = v_344 >> 2u;
                    v_365 = v_364 * 4u;
                    v_366 = v_365 >> 2u;
                    v_367 = RB.data[v_366];
                    v_368 = v_344 & 3u;
                    v_369 = v_368 * 8u;
                    v_370 = v_369 & 31u;
                    v_371 = v_367 >> ((v_370 & 31u));
                    v_372 = v_371 & 255u;
                    LoadBits_ret = v_372;
                    break;
                }
                while (true) {
                    if (v_345) {
                        while (true) {
                            v_373 = LoadBits_ret & 32768u;
                            v_374 = v_373 << 16u;
                            v_375 = LoadBits_ret >> 10u;
                            v_376 = v_375 & 31u;
                            v_377 = LoadBits_ret & 1023u;
                            v_378 = v_376 == 31u;
                            if (v_378) {
                                v_379 = v_374 | 2139095040u;
                                v_380 = v_377 << 13u;
                                v_381 = v_379 | v_380;
                                v_382 = as_type<float>(v_381);
                                HalfToFloat_ret = v_382;
                                break;
                            }
                            v_383 = v_376 == 0u;
                            if (v_383) {
                                v_384 = v_377 == 0u;
                                if (v_384) {
                                    v_385 = as_type<float>(v_374);
                                    HalfToFloat_ret = v_385;
                                    break;
                                }
                                v_386 = float(v_377);
                                v_387 = v_386 * (5.9604645e-08f);
                                v_388 = as_type<uint>(v_387);
                                v_389 = v_388 | v_374;
                                v_390 = as_type<float>(v_389);
                                HalfToFloat_ret = v_390;
                                break;
                            }
                            v_391 = v_376 + 112u;
                            v_392 = v_391 << 23u;
                            v_393 = v_374 | v_392;
                            v_394 = v_377 << 13u;
                            v_395 = v_393 | v_394;
                            v_396 = as_type<float>(v_395);
                            HalfToFloat_ret = v_396;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_397 = v_5 == 2u;
                    if (v_397) {
                        v_398 = LoadBits_ret << 16u;
                        v_399 = as_type<float>(v_398);
                        BitsToFloat_ret = v_399;
                        break;
                    }
                    v_400 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_400;
                    break;
                }
                v_401 = cond_3 * v_14;
                v_402 = v_223 + v_401;
                v_403 = v_402 + v_336;
                v_404 = v_403 + v_145;
                while (true) {
                    if (v_345) {
                        sc_9 = v_345;
                    } else {
                        v_405 = v_5 == 2u;
                        sc_9 = v_405;
                    }
                    if (sc_9) {
                        TSize_ret_1 = 2u;
                        break;
                    }
                    v_406 = v_5 == 6u;
                    if (v_406) {
                        sc_10 = v_406;
                    } else {
                        v_407 = v_5 == 7u;
                        sc_10 = v_407;
                    }
                    if (sc_10) {
                        TSize_ret_1 = 1u;
                        break;
                    }
                    v_408 = v_5 == 5u;
                    if (v_408) {
                        TSize_ret_1 = 8u;
                        break;
                    }
                    TSize_ret_1 = 4u;
                    break;
                }
                while (true) {
                    v_409 = TSize_ret_1 == 4u;
                    if (v_409) {
                        v_410 = v_404 * 4u;
                        v_411 = v_410 >> 2u;
                        v_412 = RB.data[v_411];
                        LoadBits_ret_1 = v_412;
                        break;
                    }
                    v_413 = TSize_ret_1 == 2u;
                    if (v_413) {
                        v_414 = v_404 >> 1u;
                        v_415 = v_414 * 4u;
                        v_416 = v_415 >> 2u;
                        v_417 = RB.data[v_416];
                        v_418 = v_404 & 1u;
                        v_419 = v_418 * 16u;
                        v_420 = v_419 & 31u;
                        v_421 = v_417 >> ((v_420 & 31u));
                        v_422 = v_421 & 65535u;
                        LoadBits_ret_1 = v_422;
                        break;
                    }
                    v_423 = v_404 >> 2u;
                    v_424 = v_423 * 4u;
                    v_425 = v_424 >> 2u;
                    v_426 = RB.data[v_425];
                    v_427 = v_404 & 3u;
                    v_428 = v_427 * 8u;
                    v_429 = v_428 & 31u;
                    v_430 = v_426 >> ((v_429 & 31u));
                    v_431 = v_430 & 255u;
                    LoadBits_ret_1 = v_431;
                    break;
                }
                while (true) {
                    if (v_345) {
                        while (true) {
                            v_432 = LoadBits_ret_1 & 32768u;
                            v_433 = v_432 << 16u;
                            v_434 = LoadBits_ret_1 >> 10u;
                            v_435 = v_434 & 31u;
                            v_436 = LoadBits_ret_1 & 1023u;
                            v_437 = v_435 == 31u;
                            if (v_437) {
                                v_438 = v_433 | 2139095040u;
                                v_439 = v_436 << 13u;
                                v_440 = v_438 | v_439;
                                v_441 = as_type<float>(v_440);
                                HalfToFloat_ret_1 = v_441;
                                break;
                            }
                            v_442 = v_435 == 0u;
                            if (v_442) {
                                v_443 = v_436 == 0u;
                                if (v_443) {
                                    v_444 = as_type<float>(v_433);
                                    HalfToFloat_ret_1 = v_444;
                                    break;
                                }
                                v_445 = float(v_436);
                                v_446 = v_445 * (5.9604645e-08f);
                                v_447 = as_type<uint>(v_446);
                                v_448 = v_447 | v_433;
                                v_449 = as_type<float>(v_448);
                                HalfToFloat_ret_1 = v_449;
                                break;
                            }
                            v_450 = v_435 + 112u;
                            v_451 = v_450 << 23u;
                            v_452 = v_433 | v_451;
                            v_453 = v_436 << 13u;
                            v_454 = v_452 | v_453;
                            v_455 = as_type<float>(v_454);
                            HalfToFloat_ret_1 = v_455;
                            break;
                        }
                        BitsToFloat_ret_1 = HalfToFloat_ret_1;
                        break;
                    }
                    v_456 = v_5 == 2u;
                    if (v_456) {
                        v_457 = LoadBits_ret_1 << 16u;
                        v_458 = as_type<float>(v_457);
                        BitsToFloat_ret_1 = v_458;
                        break;
                    }
                    v_459 = as_type<float>(LoadBits_ret_1);
                    BitsToFloat_ret_1 = v_459;
                    break;
                }
                wb = BitsToFloat_ret;
                rb = BitsToFloat_ret_1;
            } else {
                wb = 0.0f;
                rb = 0.0f;
            }
            t_5 = gi_1;
            v_460 = rec[t_5];
            v_461 = v_342 + v_460;
            v_462 = v_461 + wb;
            v_463 = v_462 + rb;
            v_464 = v_463;
        } else {
            v_464 = 0.0f;
        }
        t_6 = gi_1;
        pre[t_6] = v_464;
        v_465 = gi_1 + 1u;
        gi_1 = v_465;
    }
    v_466 = v_1 == 0u;
    if (v_466) {
        v_467 = pre[0];
        v_468 = rp.clip;
        while (true) {
            v_469 = v_468 > 0.0f;
            if (v_469) {
                v_470 = as_type<uint>(v_467);
                v_471 = v_470 & 2139095040u;
                v_472 = v_471 == 2139095040u;
                if (v_472) {
                    v_473 = v_470 & 8388607u;
                    v_474 = v_473 != 0u;
                    sc_11 = v_474;
                } else {
                    sc_11 = v_472;
                }
                v_475 = !sc_11;
                sc_12 = v_475;
            } else {
                sc_12 = v_469;
            }
            if (sc_12) {
                v_476 = -v_468;
                v_477 = max(v_467, v_476);
                v_478 = min(v_477, v_468);
                RcClip_ret = v_478;
                break;
            }
            RcClip_ret = v_467;
            break;
        }
        while (true) {
            v_479 = v_259 == 0u;
            if (v_479) {
                v_480 = -RcClip_ret;
                v_481 = exp(v_480);
                v_482 = 1.0f + v_481;
                v_483 = 1.0f / v_482;
                RcAct_ret = v_483;
                break;
            }
            v_484 = v_259 == 1u;
            if (v_484) {
                v_485 = abs(RcClip_ret);
                v_486 = min(v_485, 20.0f);
                v_487 = ((-2.0f)) * v_486;
                v_488 = exp(v_487);
                v_489 = 1.0f - v_488;
                v_490 = 1.0f + v_488;
                v_491 = v_489 / v_490;
                v_492 = RcClip_ret < 0.0f;
                if (v_492) {
                    v_493 = -v_491;
                    cond_13 = v_493;
                } else {
                    v_494 = as_type<uint>(RcClip_ret);
                    v_495 = v_494 & 2139095040u;
                    v_496 = v_495 == 2139095040u;
                    if (v_496) {
                        v_497 = v_494 & 8388607u;
                        v_498 = v_497 != 0u;
                        sc_13 = v_498;
                    } else {
                        sc_13 = v_496;
                    }
                    if (sc_13) {
                        cond_14 = RcClip_ret;
                    } else {
                        cond_14 = v_491;
                    }
                    cond_13 = cond_14;
                }
                RcAct_ret = cond_13;
                break;
            }
            v_499 = v_259 == 2u;
            if (v_499) {
                v_500 = as_type<uint>(RcClip_ret);
                v_501 = v_500 & 2139095040u;
                v_502 = v_501 == 2139095040u;
                if (v_502) {
                    v_503 = v_500 & 8388607u;
                    v_504 = v_503 != 0u;
                    sc_14 = v_504;
                } else {
                    sc_14 = v_502;
                }
                if (sc_14) {
                    cond_15 = RcClip_ret;
                } else {
                    v_505 = max(RcClip_ret, 0.0f);
                    cond_15 = v_505;
                }
                RcAct_ret = cond_15;
                break;
            }
            v_506 = v_259 == 3u;
            if (v_506) {
                v_507 = SlotAlpha_ret * RcClip_ret;
                v_508 = v_507 + SlotBeta_ret;
                RcAct_ret = v_508;
                break;
            }
            v_509 = v_259 == 4u;
            if (v_509) {
                v_510 = SlotAlpha_ret * RcClip_ret;
                v_511 = RcClip_ret < 0.0f;
                if (v_511) {
                    cond_16 = v_510;
                } else {
                    cond_16 = RcClip_ret;
                }
                RcAct_ret = cond_16;
                break;
            }
            v_512 = v_259 == 5u;
            if (v_512) {
                v_513 = RcClip_ret > SlotAlpha_ret;
                if (v_513) {
                    cond_17 = RcClip_ret;
                } else {
                    cond_17 = 0.0f;
                }
                RcAct_ret = cond_17;
                break;
            }
            v_514 = v_259 == 6u;
            if (v_514) {
                v_515 = SlotBeta_ret * RcClip_ret;
                v_516 = abs(v_515);
                v_517 = min(v_516, 20.0f);
                v_518 = ((-2.0f)) * v_517;
                v_519 = exp(v_518);
                v_520 = 1.0f - v_519;
                v_521 = 1.0f + v_519;
                v_522 = v_520 / v_521;
                v_523 = v_515 < 0.0f;
                if (v_523) {
                    v_524 = -v_522;
                    cond_18 = v_524;
                } else {
                    v_525 = as_type<uint>(v_515);
                    v_526 = v_525 & 2139095040u;
                    v_527 = v_526 == 2139095040u;
                    if (v_527) {
                        v_528 = v_525 & 8388607u;
                        v_529 = v_528 != 0u;
                        sc_15 = v_529;
                    } else {
                        sc_15 = v_527;
                    }
                    if (sc_15) {
                        cond_19 = v_515;
                    } else {
                        cond_19 = v_522;
                    }
                    cond_18 = cond_19;
                }
                v_530 = SlotAlpha_ret * cond_18;
                RcAct_ret = v_530;
                break;
            }
            v_531 = v_259 == 7u;
            if (v_531) {
                v_532 = SlotAlpha_ret * RcClip_ret;
                v_533 = v_532 + SlotBeta_ret;
                v_534 = max(0.0f, v_533);
                v_535 = min(1.0f, v_534);
                RcAct_ret = v_535;
                break;
            }
            v_536 = v_259 == 8u;
            if (v_536) {
                v_537 = RcClip_ret >= 0.0f;
                if (v_537) {
                    cond_20 = RcClip_ret;
                } else {
                    v_538 = exp(RcClip_ret);
                    v_539 = v_538 - 1.0f;
                    v_540 = SlotAlpha_ret * v_539;
                    cond_20 = v_540;
                }
                RcAct_ret = cond_20;
                break;
            }
            v_541 = v_259 == 9u;
            if (v_541) {
                v_542 = abs(RcClip_ret);
                v_543 = 1.0f + v_542;
                v_544 = RcClip_ret / v_543;
                RcAct_ret = v_544;
                break;
            }
            v_545 = max(RcClip_ret, 0.0f);
            v_546 = abs(RcClip_ret);
            v_547 = -v_546;
            v_548 = exp(v_547);
            v_549 = 1.0f + v_548;
            v_550 = log(v_549);
            v_551 = v_545 + v_550;
            RcAct_ret = v_551;
            break;
        }
        v_552 = v_178 * 4u;
        v_553 = v_552 >> 2u;
        v_554 = as_type<uint>(RcAct_ret);
        RS.data[v_553] = v_554;
    } else {
        if (v_8) {
            v_555 = v_181 * 4u;
            v_556 = v_555 >> 2u;
            v_557 = RS.data[v_556];
            v_558 = as_type<float>(v_557);
            v_559 = v & 32u;
            v_560 = v_559 != 0u;
            if (v_560) {
                v_561 = rp.po;
                v_562 = v_29 * 3u;
                v_563 = v_562 * v_14;
                v_564 = v_561 + v_563;
                v_565 = v_564 + v_145;
                while (true) {
                    v_566 = v_5 == 1u;
                    if (v_566) {
                        sc_16 = v_566;
                    } else {
                        v_567 = v_5 == 2u;
                        sc_16 = v_567;
                    }
                    if (sc_16) {
                        TSize_ret_2 = 2u;
                        break;
                    }
                    v_568 = v_5 == 6u;
                    if (v_568) {
                        sc_17 = v_568;
                    } else {
                        v_569 = v_5 == 7u;
                        sc_17 = v_569;
                    }
                    if (sc_17) {
                        TSize_ret_2 = 1u;
                        break;
                    }
                    v_570 = v_5 == 5u;
                    if (v_570) {
                        TSize_ret_2 = 8u;
                        break;
                    }
                    TSize_ret_2 = 4u;
                    break;
                }
                while (true) {
                    v_571 = TSize_ret_2 == 4u;
                    if (v_571) {
                        v_572 = v_565 * 4u;
                        v_573 = v_572 >> 2u;
                        v_574 = RP.data[v_573];
                        LoadBits_ret_2 = v_574;
                        break;
                    }
                    v_575 = TSize_ret_2 == 2u;
                    if (v_575) {
                        v_576 = v_565 >> 1u;
                        v_577 = v_576 * 4u;
                        v_578 = v_577 >> 2u;
                        v_579 = RP.data[v_578];
                        v_580 = v_565 & 1u;
                        v_581 = v_580 * 16u;
                        v_582 = v_581 & 31u;
                        v_583 = v_579 >> ((v_582 & 31u));
                        v_584 = v_583 & 65535u;
                        LoadBits_ret_2 = v_584;
                        break;
                    }
                    v_585 = v_565 >> 2u;
                    v_586 = v_585 * 4u;
                    v_587 = v_586 >> 2u;
                    v_588 = RP.data[v_587];
                    v_589 = v_565 & 3u;
                    v_590 = v_589 * 8u;
                    v_591 = v_590 & 31u;
                    v_592 = v_588 >> ((v_591 & 31u));
                    v_593 = v_592 & 255u;
                    LoadBits_ret_2 = v_593;
                    break;
                }
                while (true) {
                    if (v_566) {
                        while (true) {
                            v_594 = LoadBits_ret_2 & 32768u;
                            v_595 = v_594 << 16u;
                            v_596 = LoadBits_ret_2 >> 10u;
                            v_597 = v_596 & 31u;
                            v_598 = LoadBits_ret_2 & 1023u;
                            v_599 = v_597 == 31u;
                            if (v_599) {
                                v_600 = v_595 | 2139095040u;
                                v_601 = v_598 << 13u;
                                v_602 = v_600 | v_601;
                                v_603 = as_type<float>(v_602);
                                HalfToFloat_ret_2 = v_603;
                                break;
                            }
                            v_604 = v_597 == 0u;
                            if (v_604) {
                                v_605 = v_598 == 0u;
                                if (v_605) {
                                    v_606 = as_type<float>(v_595);
                                    HalfToFloat_ret_2 = v_606;
                                    break;
                                }
                                v_607 = float(v_598);
                                v_608 = v_607 * (5.9604645e-08f);
                                v_609 = as_type<uint>(v_608);
                                v_610 = v_609 | v_595;
                                v_611 = as_type<float>(v_610);
                                HalfToFloat_ret_2 = v_611;
                                break;
                            }
                            v_612 = v_597 + 112u;
                            v_613 = v_612 << 23u;
                            v_614 = v_595 | v_613;
                            v_615 = v_598 << 13u;
                            v_616 = v_614 | v_615;
                            v_617 = as_type<float>(v_616);
                            HalfToFloat_ret_2 = v_617;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_618 = v_5 == 2u;
                    if (v_618) {
                        v_619 = LoadBits_ret_2 << 16u;
                        v_620 = as_type<float>(v_619);
                        BitsToFloat_ret_2 = v_620;
                        break;
                    }
                    v_621 = as_type<float>(LoadBits_ret_2);
                    BitsToFloat_ret_2 = v_621;
                    break;
                }
                v_622 = v_564 + v_14;
                v_623 = v_622 + v_145;
                while (true) {
                    if (v_566) {
                        sc_18 = v_566;
                    } else {
                        v_624 = v_5 == 2u;
                        sc_18 = v_624;
                    }
                    if (sc_18) {
                        TSize_ret_3 = 2u;
                        break;
                    }
                    v_625 = v_5 == 6u;
                    if (v_625) {
                        sc_19 = v_625;
                    } else {
                        v_626 = v_5 == 7u;
                        sc_19 = v_626;
                    }
                    if (sc_19) {
                        TSize_ret_3 = 1u;
                        break;
                    }
                    v_627 = v_5 == 5u;
                    if (v_627) {
                        TSize_ret_3 = 8u;
                        break;
                    }
                    TSize_ret_3 = 4u;
                    break;
                }
                while (true) {
                    v_628 = TSize_ret_3 == 4u;
                    if (v_628) {
                        v_629 = v_623 * 4u;
                        v_630 = v_629 >> 2u;
                        v_631 = RP.data[v_630];
                        LoadBits_ret_3 = v_631;
                        break;
                    }
                    v_632 = TSize_ret_3 == 2u;
                    if (v_632) {
                        v_633 = v_623 >> 1u;
                        v_634 = v_633 * 4u;
                        v_635 = v_634 >> 2u;
                        v_636 = RP.data[v_635];
                        v_637 = v_623 & 1u;
                        v_638 = v_637 * 16u;
                        v_639 = v_638 & 31u;
                        v_640 = v_636 >> ((v_639 & 31u));
                        v_641 = v_640 & 65535u;
                        LoadBits_ret_3 = v_641;
                        break;
                    }
                    v_642 = v_623 >> 2u;
                    v_643 = v_642 * 4u;
                    v_644 = v_643 >> 2u;
                    v_645 = RP.data[v_644];
                    v_646 = v_623 & 3u;
                    v_647 = v_646 * 8u;
                    v_648 = v_647 & 31u;
                    v_649 = v_645 >> ((v_648 & 31u));
                    v_650 = v_649 & 255u;
                    LoadBits_ret_3 = v_650;
                    break;
                }
                while (true) {
                    if (v_566) {
                        while (true) {
                            v_651 = LoadBits_ret_3 & 32768u;
                            v_652 = v_651 << 16u;
                            v_653 = LoadBits_ret_3 >> 10u;
                            v_654 = v_653 & 31u;
                            v_655 = LoadBits_ret_3 & 1023u;
                            v_656 = v_654 == 31u;
                            if (v_656) {
                                v_657 = v_652 | 2139095040u;
                                v_658 = v_655 << 13u;
                                v_659 = v_657 | v_658;
                                v_660 = as_type<float>(v_659);
                                HalfToFloat_ret_3 = v_660;
                                break;
                            }
                            v_661 = v_654 == 0u;
                            if (v_661) {
                                v_662 = v_655 == 0u;
                                if (v_662) {
                                    v_663 = as_type<float>(v_652);
                                    HalfToFloat_ret_3 = v_663;
                                    break;
                                }
                                v_664 = float(v_655);
                                v_665 = v_664 * (5.9604645e-08f);
                                v_666 = as_type<uint>(v_665);
                                v_667 = v_666 | v_652;
                                v_668 = as_type<float>(v_667);
                                HalfToFloat_ret_3 = v_668;
                                break;
                            }
                            v_669 = v_654 + 112u;
                            v_670 = v_669 << 23u;
                            v_671 = v_652 | v_670;
                            v_672 = v_655 << 13u;
                            v_673 = v_671 | v_672;
                            v_674 = as_type<float>(v_673);
                            HalfToFloat_ret_3 = v_674;
                            break;
                        }
                        BitsToFloat_ret_3 = HalfToFloat_ret_3;
                        break;
                    }
                    v_675 = v_5 == 2u;
                    if (v_675) {
                        v_676 = LoadBits_ret_3 << 16u;
                        v_677 = as_type<float>(v_676);
                        BitsToFloat_ret_3 = v_677;
                        break;
                    }
                    v_678 = as_type<float>(LoadBits_ret_3);
                    BitsToFloat_ret_3 = v_678;
                    break;
                }
                v_679 = 2u * v_14;
                v_680 = v_564 + v_679;
                v_681 = v_680 + v_145;
                while (true) {
                    if (v_566) {
                        sc_20 = v_566;
                    } else {
                        v_682 = v_5 == 2u;
                        sc_20 = v_682;
                    }
                    if (sc_20) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_683 = v_5 == 6u;
                    if (v_683) {
                        sc_21 = v_683;
                    } else {
                        v_684 = v_5 == 7u;
                        sc_21 = v_684;
                    }
                    if (sc_21) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_685 = v_5 == 5u;
                    if (v_685) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_686 = TSize_ret_4 == 4u;
                    if (v_686) {
                        v_687 = v_681 * 4u;
                        v_688 = v_687 >> 2u;
                        v_689 = RP.data[v_688];
                        LoadBits_ret_4 = v_689;
                        break;
                    }
                    v_690 = TSize_ret_4 == 2u;
                    if (v_690) {
                        v_691 = v_681 >> 1u;
                        v_692 = v_691 * 4u;
                        v_693 = v_692 >> 2u;
                        v_694 = RP.data[v_693];
                        v_695 = v_681 & 1u;
                        v_696 = v_695 * 16u;
                        v_697 = v_696 & 31u;
                        v_698 = v_694 >> ((v_697 & 31u));
                        v_699 = v_698 & 65535u;
                        LoadBits_ret_4 = v_699;
                        break;
                    }
                    v_700 = v_681 >> 2u;
                    v_701 = v_700 * 4u;
                    v_702 = v_701 >> 2u;
                    v_703 = RP.data[v_702];
                    v_704 = v_681 & 3u;
                    v_705 = v_704 * 8u;
                    v_706 = v_705 & 31u;
                    v_707 = v_703 >> ((v_706 & 31u));
                    v_708 = v_707 & 255u;
                    LoadBits_ret_4 = v_708;
                    break;
                }
                while (true) {
                    if (v_566) {
                        while (true) {
                            v_709 = LoadBits_ret_4 & 32768u;
                            v_710 = v_709 << 16u;
                            v_711 = LoadBits_ret_4 >> 10u;
                            v_712 = v_711 & 31u;
                            v_713 = LoadBits_ret_4 & 1023u;
                            v_714 = v_712 == 31u;
                            if (v_714) {
                                v_715 = v_710 | 2139095040u;
                                v_716 = v_713 << 13u;
                                v_717 = v_715 | v_716;
                                v_718 = as_type<float>(v_717);
                                HalfToFloat_ret_4 = v_718;
                                break;
                            }
                            v_719 = v_712 == 0u;
                            if (v_719) {
                                v_720 = v_713 == 0u;
                                if (v_720) {
                                    v_721 = as_type<float>(v_710);
                                    HalfToFloat_ret_4 = v_721;
                                    break;
                                }
                                v_722 = float(v_713);
                                v_723 = v_722 * (5.9604645e-08f);
                                v_724 = as_type<uint>(v_723);
                                v_725 = v_724 | v_710;
                                v_726 = as_type<float>(v_725);
                                HalfToFloat_ret_4 = v_726;
                                break;
                            }
                            v_727 = v_712 + 112u;
                            v_728 = v_727 << 23u;
                            v_729 = v_710 | v_728;
                            v_730 = v_713 << 13u;
                            v_731 = v_729 | v_730;
                            v_732 = as_type<float>(v_731);
                            HalfToFloat_ret_4 = v_732;
                            break;
                        }
                        BitsToFloat_ret_4 = HalfToFloat_ret_4;
                        break;
                    }
                    v_733 = v_5 == 2u;
                    if (v_733) {
                        v_734 = LoadBits_ret_4 << 16u;
                        v_735 = as_type<float>(v_734);
                        BitsToFloat_ret_4 = v_735;
                        break;
                    }
                    v_736 = as_type<float>(LoadBits_ret_4);
                    BitsToFloat_ret_4 = v_736;
                    break;
                }
                pi = BitsToFloat_ret_2;
                po = BitsToFloat_ret_3;
                pf = BitsToFloat_ret_4;
            } else {
                pi = 0.0f;
                po = 0.0f;
                pf = 0.0f;
            }
            v_737 = pi * v_558;
            v_738 = pre[0];
            v_739 = v_738 + v_737;
            v_740 = rp.clip;
            while (true) {
                v_741 = v_740 > 0.0f;
                if (v_741) {
                    v_742 = as_type<uint>(v_739);
                    v_743 = v_742 & 2139095040u;
                    v_744 = v_743 == 2139095040u;
                    if (v_744) {
                        v_745 = v_742 & 8388607u;
                        v_746 = v_745 != 0u;
                        sc_22 = v_746;
                    } else {
                        sc_22 = v_744;
                    }
                    v_747 = !sc_22;
                    sc_23 = v_747;
                } else {
                    sc_23 = v_741;
                }
                if (sc_23) {
                    v_748 = -v_740;
                    v_749 = max(v_739, v_748);
                    v_750 = min(v_749, v_740);
                    RcClip_ret_1 = v_750;
                    break;
                }
                RcClip_ret_1 = v_739;
                break;
            }
            while (true) {
                v_751 = v_259 == 0u;
                if (v_751) {
                    v_752 = -RcClip_ret_1;
                    v_753 = exp(v_752);
                    v_754 = 1.0f + v_753;
                    v_755 = 1.0f / v_754;
                    RcAct_ret_1 = v_755;
                    break;
                }
                v_756 = v_259 == 1u;
                if (v_756) {
                    v_757 = abs(RcClip_ret_1);
                    v_758 = min(v_757, 20.0f);
                    v_759 = ((-2.0f)) * v_758;
                    v_760 = exp(v_759);
                    v_761 = 1.0f - v_760;
                    v_762 = 1.0f + v_760;
                    v_763 = v_761 / v_762;
                    v_764 = RcClip_ret_1 < 0.0f;
                    if (v_764) {
                        v_765 = -v_763;
                        cond_21 = v_765;
                    } else {
                        v_766 = as_type<uint>(RcClip_ret_1);
                        v_767 = v_766 & 2139095040u;
                        v_768 = v_767 == 2139095040u;
                        if (v_768) {
                            v_769 = v_766 & 8388607u;
                            v_770 = v_769 != 0u;
                            sc_24 = v_770;
                        } else {
                            sc_24 = v_768;
                        }
                        if (sc_24) {
                            cond_22 = RcClip_ret_1;
                        } else {
                            cond_22 = v_763;
                        }
                        cond_21 = cond_22;
                    }
                    RcAct_ret_1 = cond_21;
                    break;
                }
                v_771 = v_259 == 2u;
                if (v_771) {
                    v_772 = as_type<uint>(RcClip_ret_1);
                    v_773 = v_772 & 2139095040u;
                    v_774 = v_773 == 2139095040u;
                    if (v_774) {
                        v_775 = v_772 & 8388607u;
                        v_776 = v_775 != 0u;
                        sc_25 = v_776;
                    } else {
                        sc_25 = v_774;
                    }
                    if (sc_25) {
                        cond_23 = RcClip_ret_1;
                    } else {
                        v_777 = max(RcClip_ret_1, 0.0f);
                        cond_23 = v_777;
                    }
                    RcAct_ret_1 = cond_23;
                    break;
                }
                v_778 = v_259 == 3u;
                if (v_778) {
                    v_779 = SlotAlpha_ret * RcClip_ret_1;
                    v_780 = v_779 + SlotBeta_ret;
                    RcAct_ret_1 = v_780;
                    break;
                }
                v_781 = v_259 == 4u;
                if (v_781) {
                    v_782 = SlotAlpha_ret * RcClip_ret_1;
                    v_783 = RcClip_ret_1 < 0.0f;
                    if (v_783) {
                        cond_24 = v_782;
                    } else {
                        cond_24 = RcClip_ret_1;
                    }
                    RcAct_ret_1 = cond_24;
                    break;
                }
                v_784 = v_259 == 5u;
                if (v_784) {
                    v_785 = RcClip_ret_1 > SlotAlpha_ret;
                    if (v_785) {
                        cond_25 = RcClip_ret_1;
                    } else {
                        cond_25 = 0.0f;
                    }
                    RcAct_ret_1 = cond_25;
                    break;
                }
                v_786 = v_259 == 6u;
                if (v_786) {
                    v_787 = SlotBeta_ret * RcClip_ret_1;
                    v_788 = abs(v_787);
                    v_789 = min(v_788, 20.0f);
                    v_790 = ((-2.0f)) * v_789;
                    v_791 = exp(v_790);
                    v_792 = 1.0f - v_791;
                    v_793 = 1.0f + v_791;
                    v_794 = v_792 / v_793;
                    v_795 = v_787 < 0.0f;
                    if (v_795) {
                        v_796 = -v_794;
                        cond_26 = v_796;
                    } else {
                        v_797 = as_type<uint>(v_787);
                        v_798 = v_797 & 2139095040u;
                        v_799 = v_798 == 2139095040u;
                        if (v_799) {
                            v_800 = v_797 & 8388607u;
                            v_801 = v_800 != 0u;
                            sc_26 = v_801;
                        } else {
                            sc_26 = v_799;
                        }
                        if (sc_26) {
                            cond_27 = v_787;
                        } else {
                            cond_27 = v_794;
                        }
                        cond_26 = cond_27;
                    }
                    v_802 = SlotAlpha_ret * cond_26;
                    RcAct_ret_1 = v_802;
                    break;
                }
                v_803 = v_259 == 7u;
                if (v_803) {
                    v_804 = SlotAlpha_ret * RcClip_ret_1;
                    v_805 = v_804 + SlotBeta_ret;
                    v_806 = max(0.0f, v_805);
                    v_807 = min(1.0f, v_806);
                    RcAct_ret_1 = v_807;
                    break;
                }
                v_808 = v_259 == 8u;
                if (v_808) {
                    v_809 = RcClip_ret_1 >= 0.0f;
                    if (v_809) {
                        cond_28 = RcClip_ret_1;
                    } else {
                        v_810 = exp(RcClip_ret_1);
                        v_811 = v_810 - 1.0f;
                        v_812 = SlotAlpha_ret * v_811;
                        cond_28 = v_812;
                    }
                    RcAct_ret_1 = cond_28;
                    break;
                }
                v_813 = v_259 == 9u;
                if (v_813) {
                    v_814 = abs(RcClip_ret_1);
                    v_815 = 1.0f + v_814;
                    v_816 = RcClip_ret_1 / v_815;
                    RcAct_ret_1 = v_816;
                    break;
                }
                v_817 = max(RcClip_ret_1, 0.0f);
                v_818 = abs(RcClip_ret_1);
                v_819 = -v_818;
                v_820 = exp(v_819);
                v_821 = 1.0f + v_820;
                v_822 = log(v_821);
                v_823 = v_817 + v_822;
                RcAct_ret_1 = v_823;
                break;
            }
            v_824 = 1.0f - RcAct_ret_1;
            v_825 = v & 8u;
            v_826 = v_825 == 0u;
            if (v_826) {
                v_827 = pf * v_558;
                v_828 = pre[2];
                v_829 = v_828 + v_827;
                while (true) {
                    if (v_741) {
                        v_830 = as_type<uint>(v_829);
                        v_831 = v_830 & 2139095040u;
                        v_832 = v_831 == 2139095040u;
                        if (v_832) {
                            v_833 = v_830 & 8388607u;
                            v_834 = v_833 != 0u;
                            sc_27 = v_834;
                        } else {
                            sc_27 = v_832;
                        }
                        v_835 = !sc_27;
                        sc_28 = v_835;
                    } else {
                        sc_28 = v_741;
                    }
                    if (sc_28) {
                        v_836 = -v_740;
                        v_837 = max(v_829, v_836);
                        v_838 = min(v_837, v_740);
                        RcClip_ret_2 = v_838;
                        break;
                    }
                    RcClip_ret_2 = v_829;
                    break;
                }
                while (true) {
                    if (v_751) {
                        v_839 = -RcClip_ret_2;
                        v_840 = exp(v_839);
                        v_841 = 1.0f + v_840;
                        v_842 = 1.0f / v_841;
                        RcAct_ret_2 = v_842;
                        break;
                    }
                    v_843 = v_259 == 1u;
                    if (v_843) {
                        v_844 = abs(RcClip_ret_2);
                        v_845 = min(v_844, 20.0f);
                        v_846 = ((-2.0f)) * v_845;
                        v_847 = exp(v_846);
                        v_848 = 1.0f - v_847;
                        v_849 = 1.0f + v_847;
                        v_850 = v_848 / v_849;
                        v_851 = RcClip_ret_2 < 0.0f;
                        if (v_851) {
                            v_852 = -v_850;
                            cond_29 = v_852;
                        } else {
                            v_853 = as_type<uint>(RcClip_ret_2);
                            v_854 = v_853 & 2139095040u;
                            v_855 = v_854 == 2139095040u;
                            if (v_855) {
                                v_856 = v_853 & 8388607u;
                                v_857 = v_856 != 0u;
                                sc_29 = v_857;
                            } else {
                                sc_29 = v_855;
                            }
                            if (sc_29) {
                                cond_30 = RcClip_ret_2;
                            } else {
                                cond_30 = v_850;
                            }
                            cond_29 = cond_30;
                        }
                        RcAct_ret_2 = cond_29;
                        break;
                    }
                    v_858 = v_259 == 2u;
                    if (v_858) {
                        v_859 = as_type<uint>(RcClip_ret_2);
                        v_860 = v_859 & 2139095040u;
                        v_861 = v_860 == 2139095040u;
                        if (v_861) {
                            v_862 = v_859 & 8388607u;
                            v_863 = v_862 != 0u;
                            sc_30 = v_863;
                        } else {
                            sc_30 = v_861;
                        }
                        if (sc_30) {
                            cond_31 = RcClip_ret_2;
                        } else {
                            v_864 = max(RcClip_ret_2, 0.0f);
                            cond_31 = v_864;
                        }
                        RcAct_ret_2 = cond_31;
                        break;
                    }
                    v_865 = v_259 == 3u;
                    if (v_865) {
                        v_866 = SlotAlpha_ret * RcClip_ret_2;
                        v_867 = v_866 + SlotBeta_ret;
                        RcAct_ret_2 = v_867;
                        break;
                    }
                    v_868 = v_259 == 4u;
                    if (v_868) {
                        v_869 = SlotAlpha_ret * RcClip_ret_2;
                        v_870 = RcClip_ret_2 < 0.0f;
                        if (v_870) {
                            cond_32 = v_869;
                        } else {
                            cond_32 = RcClip_ret_2;
                        }
                        RcAct_ret_2 = cond_32;
                        break;
                    }
                    v_871 = v_259 == 5u;
                    if (v_871) {
                        v_872 = RcClip_ret_2 > SlotAlpha_ret;
                        if (v_872) {
                            cond_33 = RcClip_ret_2;
                        } else {
                            cond_33 = 0.0f;
                        }
                        RcAct_ret_2 = cond_33;
                        break;
                    }
                    v_873 = v_259 == 6u;
                    if (v_873) {
                        v_874 = SlotBeta_ret * RcClip_ret_2;
                        v_875 = abs(v_874);
                        v_876 = min(v_875, 20.0f);
                        v_877 = ((-2.0f)) * v_876;
                        v_878 = exp(v_877);
                        v_879 = 1.0f - v_878;
                        v_880 = 1.0f + v_878;
                        v_881 = v_879 / v_880;
                        v_882 = v_874 < 0.0f;
                        if (v_882) {
                            v_883 = -v_881;
                            cond_34 = v_883;
                        } else {
                            v_884 = as_type<uint>(v_874);
                            v_885 = v_884 & 2139095040u;
                            v_886 = v_885 == 2139095040u;
                            if (v_886) {
                                v_887 = v_884 & 8388607u;
                                v_888 = v_887 != 0u;
                                sc_31 = v_888;
                            } else {
                                sc_31 = v_886;
                            }
                            if (sc_31) {
                                cond_35 = v_874;
                            } else {
                                cond_35 = v_881;
                            }
                            cond_34 = cond_35;
                        }
                        v_889 = SlotAlpha_ret * cond_34;
                        RcAct_ret_2 = v_889;
                        break;
                    }
                    v_890 = v_259 == 7u;
                    if (v_890) {
                        v_891 = SlotAlpha_ret * RcClip_ret_2;
                        v_892 = v_891 + SlotBeta_ret;
                        v_893 = max(0.0f, v_892);
                        v_894 = min(1.0f, v_893);
                        RcAct_ret_2 = v_894;
                        break;
                    }
                    v_895 = v_259 == 8u;
                    if (v_895) {
                        v_896 = RcClip_ret_2 >= 0.0f;
                        if (v_896) {
                            cond_36 = RcClip_ret_2;
                        } else {
                            v_897 = exp(RcClip_ret_2);
                            v_898 = v_897 - 1.0f;
                            v_899 = SlotAlpha_ret * v_898;
                            cond_36 = v_899;
                        }
                        RcAct_ret_2 = cond_36;
                        break;
                    }
                    v_900 = v_259 == 9u;
                    if (v_900) {
                        v_901 = abs(RcClip_ret_2);
                        v_902 = 1.0f + v_901;
                        v_903 = RcClip_ret_2 / v_902;
                        RcAct_ret_2 = v_903;
                        break;
                    }
                    v_904 = max(RcClip_ret_2, 0.0f);
                    v_905 = abs(RcClip_ret_2);
                    v_906 = -v_905;
                    v_907 = exp(v_906);
                    v_908 = 1.0f + v_907;
                    v_909 = log(v_908);
                    v_910 = v_904 + v_909;
                    RcAct_ret_2 = v_910;
                    break;
                }
                fg = RcAct_ret_2;
            } else {
                fg = v_824;
            }
            v_911 = pre[3];
            while (true) {
                if (v_741) {
                    v_912 = as_type<uint>(v_911);
                    v_913 = v_912 & 2139095040u;
                    v_914 = v_913 == 2139095040u;
                    if (v_914) {
                        v_915 = v_912 & 8388607u;
                        v_916 = v_915 != 0u;
                        sc_32 = v_916;
                    } else {
                        sc_32 = v_914;
                    }
                    v_917 = !sc_32;
                    sc_33 = v_917;
                } else {
                    sc_33 = v_741;
                }
                if (sc_33) {
                    v_918 = -v_740;
                    v_919 = max(v_911, v_918);
                    v_920 = min(v_919, v_740);
                    RcClip_ret_3 = v_920;
                    break;
                }
                RcClip_ret_3 = v_911;
                break;
            }
            while (true) {
                v_921 = v_264 == 0u;
                if (v_921) {
                    v_922 = -RcClip_ret_3;
                    v_923 = exp(v_922);
                    v_924 = 1.0f + v_923;
                    v_925 = 1.0f / v_924;
                    RcAct_ret_3 = v_925;
                    break;
                }
                v_926 = v_264 == 1u;
                if (v_926) {
                    v_927 = abs(RcClip_ret_3);
                    v_928 = min(v_927, 20.0f);
                    v_929 = ((-2.0f)) * v_928;
                    v_930 = exp(v_929);
                    v_931 = 1.0f - v_930;
                    v_932 = 1.0f + v_930;
                    v_933 = v_931 / v_932;
                    v_934 = RcClip_ret_3 < 0.0f;
                    if (v_934) {
                        v_935 = -v_933;
                        cond_37 = v_935;
                    } else {
                        v_936 = as_type<uint>(RcClip_ret_3);
                        v_937 = v_936 & 2139095040u;
                        v_938 = v_937 == 2139095040u;
                        if (v_938) {
                            v_939 = v_936 & 8388607u;
                            v_940 = v_939 != 0u;
                            sc_34 = v_940;
                        } else {
                            sc_34 = v_938;
                        }
                        if (sc_34) {
                            cond_38 = RcClip_ret_3;
                        } else {
                            cond_38 = v_933;
                        }
                        cond_37 = cond_38;
                    }
                    RcAct_ret_3 = cond_37;
                    break;
                }
                v_941 = v_264 == 2u;
                if (v_941) {
                    v_942 = as_type<uint>(RcClip_ret_3);
                    v_943 = v_942 & 2139095040u;
                    v_944 = v_943 == 2139095040u;
                    if (v_944) {
                        v_945 = v_942 & 8388607u;
                        v_946 = v_945 != 0u;
                        sc_35 = v_946;
                    } else {
                        sc_35 = v_944;
                    }
                    if (sc_35) {
                        cond_39 = RcClip_ret_3;
                    } else {
                        v_947 = max(RcClip_ret_3, 0.0f);
                        cond_39 = v_947;
                    }
                    RcAct_ret_3 = cond_39;
                    break;
                }
                v_948 = v_264 == 3u;
                if (v_948) {
                    v_949 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_950 = v_949 + SlotBeta_ret_1;
                    RcAct_ret_3 = v_950;
                    break;
                }
                v_951 = v_264 == 4u;
                if (v_951) {
                    v_952 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_953 = RcClip_ret_3 < 0.0f;
                    if (v_953) {
                        cond_40 = v_952;
                    } else {
                        cond_40 = RcClip_ret_3;
                    }
                    RcAct_ret_3 = cond_40;
                    break;
                }
                v_954 = v_264 == 5u;
                if (v_954) {
                    v_955 = RcClip_ret_3 > SlotAlpha_ret_1;
                    if (v_955) {
                        cond_41 = RcClip_ret_3;
                    } else {
                        cond_41 = 0.0f;
                    }
                    RcAct_ret_3 = cond_41;
                    break;
                }
                v_956 = v_264 == 6u;
                if (v_956) {
                    v_957 = SlotBeta_ret_1 * RcClip_ret_3;
                    v_958 = abs(v_957);
                    v_959 = min(v_958, 20.0f);
                    v_960 = ((-2.0f)) * v_959;
                    v_961 = exp(v_960);
                    v_962 = 1.0f - v_961;
                    v_963 = 1.0f + v_961;
                    v_964 = v_962 / v_963;
                    v_965 = v_957 < 0.0f;
                    if (v_965) {
                        v_966 = -v_964;
                        cond_42 = v_966;
                    } else {
                        v_967 = as_type<uint>(v_957);
                        v_968 = v_967 & 2139095040u;
                        v_969 = v_968 == 2139095040u;
                        if (v_969) {
                            v_970 = v_967 & 8388607u;
                            v_971 = v_970 != 0u;
                            sc_36 = v_971;
                        } else {
                            sc_36 = v_969;
                        }
                        if (sc_36) {
                            cond_43 = v_957;
                        } else {
                            cond_43 = v_964;
                        }
                        cond_42 = cond_43;
                    }
                    v_972 = SlotAlpha_ret_1 * cond_42;
                    RcAct_ret_3 = v_972;
                    break;
                }
                v_973 = v_264 == 7u;
                if (v_973) {
                    v_974 = SlotAlpha_ret_1 * RcClip_ret_3;
                    v_975 = v_974 + SlotBeta_ret_1;
                    v_976 = max(0.0f, v_975);
                    v_977 = min(1.0f, v_976);
                    RcAct_ret_3 = v_977;
                    break;
                }
                v_978 = v_264 == 8u;
                if (v_978) {
                    v_979 = RcClip_ret_3 >= 0.0f;
                    if (v_979) {
                        cond_44 = RcClip_ret_3;
                    } else {
                        v_980 = exp(RcClip_ret_3);
                        v_981 = v_980 - 1.0f;
                        v_982 = SlotAlpha_ret_1 * v_981;
                        cond_44 = v_982;
                    }
                    RcAct_ret_3 = cond_44;
                    break;
                }
                v_983 = v_264 == 9u;
                if (v_983) {
                    v_984 = abs(RcClip_ret_3);
                    v_985 = 1.0f + v_984;
                    v_986 = RcClip_ret_3 / v_985;
                    RcAct_ret_3 = v_986;
                    break;
                }
                v_987 = max(RcClip_ret_3, 0.0f);
                v_988 = abs(RcClip_ret_3);
                v_989 = -v_988;
                v_990 = exp(v_989);
                v_991 = 1.0f + v_990;
                v_992 = log(v_991);
                v_993 = v_987 + v_992;
                RcAct_ret_3 = v_993;
                break;
            }
            v_994 = fg * v_558;
            v_995 = RcAct_ret_1 * RcAct_ret_3;
            v_996 = v_994 + v_995;
            v_997 = po * v_996;
            v_998 = pre[1];
            v_999 = v_998 + v_997;
            while (true) {
                if (v_741) {
                    v_1000 = as_type<uint>(v_999);
                    v_1001 = v_1000 & 2139095040u;
                    v_1002 = v_1001 == 2139095040u;
                    if (v_1002) {
                        v_1003 = v_1000 & 8388607u;
                        v_1004 = v_1003 != 0u;
                        sc_37 = v_1004;
                    } else {
                        sc_37 = v_1002;
                    }
                    v_1005 = !sc_37;
                    sc_38 = v_1005;
                } else {
                    sc_38 = v_741;
                }
                if (sc_38) {
                    v_1006 = -v_740;
                    v_1007 = max(v_999, v_1006);
                    v_1008 = min(v_1007, v_740);
                    RcClip_ret_4 = v_1008;
                    break;
                }
                RcClip_ret_4 = v_999;
                break;
            }
            while (true) {
                if (v_751) {
                    v_1009 = -RcClip_ret_4;
                    v_1010 = exp(v_1009);
                    v_1011 = 1.0f + v_1010;
                    v_1012 = 1.0f / v_1011;
                    RcAct_ret_4 = v_1012;
                    break;
                }
                v_1013 = v_259 == 1u;
                if (v_1013) {
                    v_1014 = abs(RcClip_ret_4);
                    v_1015 = min(v_1014, 20.0f);
                    v_1016 = ((-2.0f)) * v_1015;
                    v_1017 = exp(v_1016);
                    v_1018 = 1.0f - v_1017;
                    v_1019 = 1.0f + v_1017;
                    v_1020 = v_1018 / v_1019;
                    v_1021 = RcClip_ret_4 < 0.0f;
                    if (v_1021) {
                        v_1022 = -v_1020;
                        cond_45 = v_1022;
                    } else {
                        v_1023 = as_type<uint>(RcClip_ret_4);
                        v_1024 = v_1023 & 2139095040u;
                        v_1025 = v_1024 == 2139095040u;
                        if (v_1025) {
                            v_1026 = v_1023 & 8388607u;
                            v_1027 = v_1026 != 0u;
                            sc_39 = v_1027;
                        } else {
                            sc_39 = v_1025;
                        }
                        if (sc_39) {
                            cond_46 = RcClip_ret_4;
                        } else {
                            cond_46 = v_1020;
                        }
                        cond_45 = cond_46;
                    }
                    RcAct_ret_4 = cond_45;
                    break;
                }
                v_1028 = v_259 == 2u;
                if (v_1028) {
                    v_1029 = as_type<uint>(RcClip_ret_4);
                    v_1030 = v_1029 & 2139095040u;
                    v_1031 = v_1030 == 2139095040u;
                    if (v_1031) {
                        v_1032 = v_1029 & 8388607u;
                        v_1033 = v_1032 != 0u;
                        sc_40 = v_1033;
                    } else {
                        sc_40 = v_1031;
                    }
                    if (sc_40) {
                        cond_47 = RcClip_ret_4;
                    } else {
                        v_1034 = max(RcClip_ret_4, 0.0f);
                        cond_47 = v_1034;
                    }
                    RcAct_ret_4 = cond_47;
                    break;
                }
                v_1035 = v_259 == 3u;
                if (v_1035) {
                    v_1036 = SlotAlpha_ret * RcClip_ret_4;
                    v_1037 = v_1036 + SlotBeta_ret;
                    RcAct_ret_4 = v_1037;
                    break;
                }
                v_1038 = v_259 == 4u;
                if (v_1038) {
                    v_1039 = SlotAlpha_ret * RcClip_ret_4;
                    v_1040 = RcClip_ret_4 < 0.0f;
                    if (v_1040) {
                        cond_48 = v_1039;
                    } else {
                        cond_48 = RcClip_ret_4;
                    }
                    RcAct_ret_4 = cond_48;
                    break;
                }
                v_1041 = v_259 == 5u;
                if (v_1041) {
                    v_1042 = RcClip_ret_4 > SlotAlpha_ret;
                    if (v_1042) {
                        cond_49 = RcClip_ret_4;
                    } else {
                        cond_49 = 0.0f;
                    }
                    RcAct_ret_4 = cond_49;
                    break;
                }
                v_1043 = v_259 == 6u;
                if (v_1043) {
                    v_1044 = SlotBeta_ret * RcClip_ret_4;
                    v_1045 = abs(v_1044);
                    v_1046 = min(v_1045, 20.0f);
                    v_1047 = ((-2.0f)) * v_1046;
                    v_1048 = exp(v_1047);
                    v_1049 = 1.0f - v_1048;
                    v_1050 = 1.0f + v_1048;
                    v_1051 = v_1049 / v_1050;
                    v_1052 = v_1044 < 0.0f;
                    if (v_1052) {
                        v_1053 = -v_1051;
                        cond_50 = v_1053;
                    } else {
                        v_1054 = as_type<uint>(v_1044);
                        v_1055 = v_1054 & 2139095040u;
                        v_1056 = v_1055 == 2139095040u;
                        if (v_1056) {
                            v_1057 = v_1054 & 8388607u;
                            v_1058 = v_1057 != 0u;
                            sc_41 = v_1058;
                        } else {
                            sc_41 = v_1056;
                        }
                        if (sc_41) {
                            cond_51 = v_1044;
                        } else {
                            cond_51 = v_1051;
                        }
                        cond_50 = cond_51;
                    }
                    v_1059 = SlotAlpha_ret * cond_50;
                    RcAct_ret_4 = v_1059;
                    break;
                }
                v_1060 = v_259 == 7u;
                if (v_1060) {
                    v_1061 = SlotAlpha_ret * RcClip_ret_4;
                    v_1062 = v_1061 + SlotBeta_ret;
                    v_1063 = max(0.0f, v_1062);
                    v_1064 = min(1.0f, v_1063);
                    RcAct_ret_4 = v_1064;
                    break;
                }
                v_1065 = v_259 == 8u;
                if (v_1065) {
                    v_1066 = RcClip_ret_4 >= 0.0f;
                    if (v_1066) {
                        cond_52 = RcClip_ret_4;
                    } else {
                        v_1067 = exp(RcClip_ret_4);
                        v_1068 = v_1067 - 1.0f;
                        v_1069 = SlotAlpha_ret * v_1068;
                        cond_52 = v_1069;
                    }
                    RcAct_ret_4 = cond_52;
                    break;
                }
                v_1070 = v_259 == 9u;
                if (v_1070) {
                    v_1071 = abs(RcClip_ret_4);
                    v_1072 = 1.0f + v_1071;
                    v_1073 = RcClip_ret_4 / v_1072;
                    RcAct_ret_4 = v_1073;
                    break;
                }
                v_1074 = max(RcClip_ret_4, 0.0f);
                v_1075 = abs(RcClip_ret_4);
                v_1076 = -v_1075;
                v_1077 = exp(v_1076);
                v_1078 = 1.0f + v_1077;
                v_1079 = log(v_1078);
                v_1080 = v_1074 + v_1079;
                RcAct_ret_4 = v_1080;
                break;
            }
            while (true) {
                v_1081 = v_269 == 0u;
                if (v_1081) {
                    v_1082 = -v_996;
                    v_1083 = exp(v_1082);
                    v_1084 = 1.0f + v_1083;
                    v_1085 = 1.0f / v_1084;
                    RcAct_ret_5 = v_1085;
                    break;
                }
                v_1086 = v_269 == 1u;
                if (v_1086) {
                    v_1087 = abs(v_996);
                    v_1088 = min(v_1087, 20.0f);
                    v_1089 = ((-2.0f)) * v_1088;
                    v_1090 = exp(v_1089);
                    v_1091 = 1.0f - v_1090;
                    v_1092 = 1.0f + v_1090;
                    v_1093 = v_1091 / v_1092;
                    v_1094 = v_996 < 0.0f;
                    if (v_1094) {
                        v_1095 = -v_1093;
                        cond_53 = v_1095;
                    } else {
                        v_1096 = as_type<uint>(v_996);
                        v_1097 = v_1096 & 2139095040u;
                        v_1098 = v_1097 == 2139095040u;
                        if (v_1098) {
                            v_1099 = v_1096 & 8388607u;
                            v_1100 = v_1099 != 0u;
                            sc_42 = v_1100;
                        } else {
                            sc_42 = v_1098;
                        }
                        if (sc_42) {
                            cond_54 = v_996;
                        } else {
                            cond_54 = v_1093;
                        }
                        cond_53 = cond_54;
                    }
                    RcAct_ret_5 = cond_53;
                    break;
                }
                v_1101 = v_269 == 2u;
                if (v_1101) {
                    v_1102 = as_type<uint>(v_996);
                    v_1103 = v_1102 & 2139095040u;
                    v_1104 = v_1103 == 2139095040u;
                    if (v_1104) {
                        v_1105 = v_1102 & 8388607u;
                        v_1106 = v_1105 != 0u;
                        sc_43 = v_1106;
                    } else {
                        sc_43 = v_1104;
                    }
                    if (sc_43) {
                        cond_55 = v_996;
                    } else {
                        v_1107 = max(v_996, 0.0f);
                        cond_55 = v_1107;
                    }
                    RcAct_ret_5 = cond_55;
                    break;
                }
                v_1108 = v_269 == 3u;
                if (v_1108) {
                    v_1109 = SlotAlpha_ret_2 * v_996;
                    v_1110 = v_1109 + SlotBeta_ret_2;
                    RcAct_ret_5 = v_1110;
                    break;
                }
                v_1111 = v_269 == 4u;
                if (v_1111) {
                    v_1112 = SlotAlpha_ret_2 * v_996;
                    v_1113 = v_996 < 0.0f;
                    if (v_1113) {
                        cond_56 = v_1112;
                    } else {
                        cond_56 = v_996;
                    }
                    RcAct_ret_5 = cond_56;
                    break;
                }
                v_1114 = v_269 == 5u;
                if (v_1114) {
                    v_1115 = v_996 > SlotAlpha_ret_2;
                    if (v_1115) {
                        cond_57 = v_996;
                    } else {
                        cond_57 = 0.0f;
                    }
                    RcAct_ret_5 = cond_57;
                    break;
                }
                v_1116 = v_269 == 6u;
                if (v_1116) {
                    v_1117 = SlotBeta_ret_2 * v_996;
                    v_1118 = abs(v_1117);
                    v_1119 = min(v_1118, 20.0f);
                    v_1120 = ((-2.0f)) * v_1119;
                    v_1121 = exp(v_1120);
                    v_1122 = 1.0f - v_1121;
                    v_1123 = 1.0f + v_1121;
                    v_1124 = v_1122 / v_1123;
                    v_1125 = v_1117 < 0.0f;
                    if (v_1125) {
                        v_1126 = -v_1124;
                        cond_58 = v_1126;
                    } else {
                        v_1127 = as_type<uint>(v_1117);
                        v_1128 = v_1127 & 2139095040u;
                        v_1129 = v_1128 == 2139095040u;
                        if (v_1129) {
                            v_1130 = v_1127 & 8388607u;
                            v_1131 = v_1130 != 0u;
                            sc_44 = v_1131;
                        } else {
                            sc_44 = v_1129;
                        }
                        if (sc_44) {
                            cond_59 = v_1117;
                        } else {
                            cond_59 = v_1124;
                        }
                        cond_58 = cond_59;
                    }
                    v_1132 = SlotAlpha_ret_2 * cond_58;
                    RcAct_ret_5 = v_1132;
                    break;
                }
                v_1133 = v_269 == 7u;
                if (v_1133) {
                    v_1134 = SlotAlpha_ret_2 * v_996;
                    v_1135 = v_1134 + SlotBeta_ret_2;
                    v_1136 = max(0.0f, v_1135);
                    v_1137 = min(1.0f, v_1136);
                    RcAct_ret_5 = v_1137;
                    break;
                }
                v_1138 = v_269 == 8u;
                if (v_1138) {
                    v_1139 = v_996 >= 0.0f;
                    if (v_1139) {
                        cond_60 = v_996;
                    } else {
                        v_1140 = exp(v_996);
                        v_1141 = v_1140 - 1.0f;
                        v_1142 = SlotAlpha_ret_2 * v_1141;
                        cond_60 = v_1142;
                    }
                    RcAct_ret_5 = cond_60;
                    break;
                }
                v_1143 = v_269 == 9u;
                if (v_1143) {
                    v_1144 = abs(v_996);
                    v_1145 = 1.0f + v_1144;
                    v_1146 = v_996 / v_1145;
                    RcAct_ret_5 = v_1146;
                    break;
                }
                v_1147 = max(v_996, 0.0f);
                v_1148 = abs(v_996);
                v_1149 = -v_1148;
                v_1150 = exp(v_1149);
                v_1151 = 1.0f + v_1150;
                v_1152 = log(v_1151);
                v_1153 = v_1147 + v_1152;
                RcAct_ret_5 = v_1153;
                break;
            }
            v_1154 = RcAct_ret_4 * RcAct_ret_5;
            v_1155 = as_type<uint>(v_996);
            RS.data[v_556] = v_1155;
            v_1156 = v_178 * 4u;
            v_1157 = v_1156 >> 2u;
            v_1158 = as_type<uint>(v_1154);
            RS.data[v_1157] = v_1158;
        } else {
            v_1159 = v_3 == 1u;
            if (v_1159) {
                v_1160 = pre[0];
                v_1161 = rp.clip;
                while (true) {
                    v_1162 = v_1161 > 0.0f;
                    if (v_1162) {
                        v_1163 = as_type<uint>(v_1160);
                        v_1164 = v_1163 & 2139095040u;
                        v_1165 = v_1164 == 2139095040u;
                        if (v_1165) {
                            v_1166 = v_1163 & 8388607u;
                            v_1167 = v_1166 != 0u;
                            sc_45 = v_1167;
                        } else {
                            sc_45 = v_1165;
                        }
                        v_1168 = !sc_45;
                        sc_46 = v_1168;
                    } else {
                        sc_46 = v_1162;
                    }
                    if (sc_46) {
                        v_1169 = -v_1161;
                        v_1170 = max(v_1160, v_1169);
                        v_1171 = min(v_1170, v_1161);
                        RcClip_ret_5 = v_1171;
                        break;
                    }
                    RcClip_ret_5 = v_1160;
                    break;
                }
                while (true) {
                    v_1172 = v_259 == 0u;
                    if (v_1172) {
                        v_1173 = -RcClip_ret_5;
                        v_1174 = exp(v_1173);
                        v_1175 = 1.0f + v_1174;
                        v_1176 = 1.0f / v_1175;
                        RcAct_ret_6 = v_1176;
                        break;
                    }
                    v_1177 = v_259 == 1u;
                    if (v_1177) {
                        v_1178 = abs(RcClip_ret_5);
                        v_1179 = min(v_1178, 20.0f);
                        v_1180 = ((-2.0f)) * v_1179;
                        v_1181 = exp(v_1180);
                        v_1182 = 1.0f - v_1181;
                        v_1183 = 1.0f + v_1181;
                        v_1184 = v_1182 / v_1183;
                        v_1185 = RcClip_ret_5 < 0.0f;
                        if (v_1185) {
                            v_1186 = -v_1184;
                            cond_61 = v_1186;
                        } else {
                            v_1187 = as_type<uint>(RcClip_ret_5);
                            v_1188 = v_1187 & 2139095040u;
                            v_1189 = v_1188 == 2139095040u;
                            if (v_1189) {
                                v_1190 = v_1187 & 8388607u;
                                v_1191 = v_1190 != 0u;
                                sc_47 = v_1191;
                            } else {
                                sc_47 = v_1189;
                            }
                            if (sc_47) {
                                cond_62 = RcClip_ret_5;
                            } else {
                                cond_62 = v_1184;
                            }
                            cond_61 = cond_62;
                        }
                        RcAct_ret_6 = cond_61;
                        break;
                    }
                    v_1192 = v_259 == 2u;
                    if (v_1192) {
                        v_1193 = as_type<uint>(RcClip_ret_5);
                        v_1194 = v_1193 & 2139095040u;
                        v_1195 = v_1194 == 2139095040u;
                        if (v_1195) {
                            v_1196 = v_1193 & 8388607u;
                            v_1197 = v_1196 != 0u;
                            sc_48 = v_1197;
                        } else {
                            sc_48 = v_1195;
                        }
                        if (sc_48) {
                            cond_63 = RcClip_ret_5;
                        } else {
                            v_1198 = max(RcClip_ret_5, 0.0f);
                            cond_63 = v_1198;
                        }
                        RcAct_ret_6 = cond_63;
                        break;
                    }
                    v_1199 = v_259 == 3u;
                    if (v_1199) {
                        v_1200 = SlotAlpha_ret * RcClip_ret_5;
                        v_1201 = v_1200 + SlotBeta_ret;
                        RcAct_ret_6 = v_1201;
                        break;
                    }
                    v_1202 = v_259 == 4u;
                    if (v_1202) {
                        v_1203 = SlotAlpha_ret * RcClip_ret_5;
                        v_1204 = RcClip_ret_5 < 0.0f;
                        if (v_1204) {
                            cond_64 = v_1203;
                        } else {
                            cond_64 = RcClip_ret_5;
                        }
                        RcAct_ret_6 = cond_64;
                        break;
                    }
                    v_1205 = v_259 == 5u;
                    if (v_1205) {
                        v_1206 = RcClip_ret_5 > SlotAlpha_ret;
                        if (v_1206) {
                            cond_65 = RcClip_ret_5;
                        } else {
                            cond_65 = 0.0f;
                        }
                        RcAct_ret_6 = cond_65;
                        break;
                    }
                    v_1207 = v_259 == 6u;
                    if (v_1207) {
                        v_1208 = SlotBeta_ret * RcClip_ret_5;
                        v_1209 = abs(v_1208);
                        v_1210 = min(v_1209, 20.0f);
                        v_1211 = ((-2.0f)) * v_1210;
                        v_1212 = exp(v_1211);
                        v_1213 = 1.0f - v_1212;
                        v_1214 = 1.0f + v_1212;
                        v_1215 = v_1213 / v_1214;
                        v_1216 = v_1208 < 0.0f;
                        if (v_1216) {
                            v_1217 = -v_1215;
                            cond_66 = v_1217;
                        } else {
                            v_1218 = as_type<uint>(v_1208);
                            v_1219 = v_1218 & 2139095040u;
                            v_1220 = v_1219 == 2139095040u;
                            if (v_1220) {
                                v_1221 = v_1218 & 8388607u;
                                v_1222 = v_1221 != 0u;
                                sc_49 = v_1222;
                            } else {
                                sc_49 = v_1220;
                            }
                            if (sc_49) {
                                cond_67 = v_1208;
                            } else {
                                cond_67 = v_1215;
                            }
                            cond_66 = cond_67;
                        }
                        v_1223 = SlotAlpha_ret * cond_66;
                        RcAct_ret_6 = v_1223;
                        break;
                    }
                    v_1224 = v_259 == 7u;
                    if (v_1224) {
                        v_1225 = SlotAlpha_ret * RcClip_ret_5;
                        v_1226 = v_1225 + SlotBeta_ret;
                        v_1227 = max(0.0f, v_1226);
                        v_1228 = min(1.0f, v_1227);
                        RcAct_ret_6 = v_1228;
                        break;
                    }
                    v_1229 = v_259 == 8u;
                    if (v_1229) {
                        v_1230 = RcClip_ret_5 >= 0.0f;
                        if (v_1230) {
                            cond_68 = RcClip_ret_5;
                        } else {
                            v_1231 = exp(RcClip_ret_5);
                            v_1232 = v_1231 - 1.0f;
                            v_1233 = SlotAlpha_ret * v_1232;
                            cond_68 = v_1233;
                        }
                        RcAct_ret_6 = cond_68;
                        break;
                    }
                    v_1234 = v_259 == 9u;
                    if (v_1234) {
                        v_1235 = abs(RcClip_ret_5);
                        v_1236 = 1.0f + v_1235;
                        v_1237 = RcClip_ret_5 / v_1236;
                        RcAct_ret_6 = v_1237;
                        break;
                    }
                    v_1238 = max(RcClip_ret_5, 0.0f);
                    v_1239 = abs(RcClip_ret_5);
                    v_1240 = -v_1239;
                    v_1241 = exp(v_1240);
                    v_1242 = 1.0f + v_1241;
                    v_1243 = log(v_1242);
                    v_1244 = v_1238 + v_1243;
                    RcAct_ret_6 = v_1244;
                    break;
                }
                v_1245 = pre[1];
                while (true) {
                    if (v_1162) {
                        v_1246 = as_type<uint>(v_1245);
                        v_1247 = v_1246 & 2139095040u;
                        v_1248 = v_1247 == 2139095040u;
                        if (v_1248) {
                            v_1249 = v_1246 & 8388607u;
                            v_1250 = v_1249 != 0u;
                            sc_50 = v_1250;
                        } else {
                            sc_50 = v_1248;
                        }
                        v_1251 = !sc_50;
                        sc_51 = v_1251;
                    } else {
                        sc_51 = v_1162;
                    }
                    if (sc_51) {
                        v_1252 = -v_1161;
                        v_1253 = max(v_1245, v_1252);
                        v_1254 = min(v_1253, v_1161);
                        RcClip_ret_6 = v_1254;
                        break;
                    }
                    RcClip_ret_6 = v_1245;
                    break;
                }
                while (true) {
                    if (v_1172) {
                        v_1255 = -RcClip_ret_6;
                        v_1256 = exp(v_1255);
                        v_1257 = 1.0f + v_1256;
                        v_1258 = 1.0f / v_1257;
                        RcAct_ret_7 = v_1258;
                        break;
                    }
                    v_1259 = v_259 == 1u;
                    if (v_1259) {
                        v_1260 = abs(RcClip_ret_6);
                        v_1261 = min(v_1260, 20.0f);
                        v_1262 = ((-2.0f)) * v_1261;
                        v_1263 = exp(v_1262);
                        v_1264 = 1.0f - v_1263;
                        v_1265 = 1.0f + v_1263;
                        v_1266 = v_1264 / v_1265;
                        v_1267 = RcClip_ret_6 < 0.0f;
                        if (v_1267) {
                            v_1268 = -v_1266;
                            cond_69 = v_1268;
                        } else {
                            v_1269 = as_type<uint>(RcClip_ret_6);
                            v_1270 = v_1269 & 2139095040u;
                            v_1271 = v_1270 == 2139095040u;
                            if (v_1271) {
                                v_1272 = v_1269 & 8388607u;
                                v_1273 = v_1272 != 0u;
                                sc_52 = v_1273;
                            } else {
                                sc_52 = v_1271;
                            }
                            if (sc_52) {
                                cond_70 = RcClip_ret_6;
                            } else {
                                cond_70 = v_1266;
                            }
                            cond_69 = cond_70;
                        }
                        RcAct_ret_7 = cond_69;
                        break;
                    }
                    v_1274 = v_259 == 2u;
                    if (v_1274) {
                        v_1275 = as_type<uint>(RcClip_ret_6);
                        v_1276 = v_1275 & 2139095040u;
                        v_1277 = v_1276 == 2139095040u;
                        if (v_1277) {
                            v_1278 = v_1275 & 8388607u;
                            v_1279 = v_1278 != 0u;
                            sc_53 = v_1279;
                        } else {
                            sc_53 = v_1277;
                        }
                        if (sc_53) {
                            cond_71 = RcClip_ret_6;
                        } else {
                            v_1280 = max(RcClip_ret_6, 0.0f);
                            cond_71 = v_1280;
                        }
                        RcAct_ret_7 = cond_71;
                        break;
                    }
                    v_1281 = v_259 == 3u;
                    if (v_1281) {
                        v_1282 = SlotAlpha_ret * RcClip_ret_6;
                        v_1283 = v_1282 + SlotBeta_ret;
                        RcAct_ret_7 = v_1283;
                        break;
                    }
                    v_1284 = v_259 == 4u;
                    if (v_1284) {
                        v_1285 = SlotAlpha_ret * RcClip_ret_6;
                        v_1286 = RcClip_ret_6 < 0.0f;
                        if (v_1286) {
                            cond_72 = v_1285;
                        } else {
                            cond_72 = RcClip_ret_6;
                        }
                        RcAct_ret_7 = cond_72;
                        break;
                    }
                    v_1287 = v_259 == 5u;
                    if (v_1287) {
                        v_1288 = RcClip_ret_6 > SlotAlpha_ret;
                        if (v_1288) {
                            cond_73 = RcClip_ret_6;
                        } else {
                            cond_73 = 0.0f;
                        }
                        RcAct_ret_7 = cond_73;
                        break;
                    }
                    v_1289 = v_259 == 6u;
                    if (v_1289) {
                        v_1290 = SlotBeta_ret * RcClip_ret_6;
                        v_1291 = abs(v_1290);
                        v_1292 = min(v_1291, 20.0f);
                        v_1293 = ((-2.0f)) * v_1292;
                        v_1294 = exp(v_1293);
                        v_1295 = 1.0f - v_1294;
                        v_1296 = 1.0f + v_1294;
                        v_1297 = v_1295 / v_1296;
                        v_1298 = v_1290 < 0.0f;
                        if (v_1298) {
                            v_1299 = -v_1297;
                            cond_74 = v_1299;
                        } else {
                            v_1300 = as_type<uint>(v_1290);
                            v_1301 = v_1300 & 2139095040u;
                            v_1302 = v_1301 == 2139095040u;
                            if (v_1302) {
                                v_1303 = v_1300 & 8388607u;
                                v_1304 = v_1303 != 0u;
                                sc_54 = v_1304;
                            } else {
                                sc_54 = v_1302;
                            }
                            if (sc_54) {
                                cond_75 = v_1290;
                            } else {
                                cond_75 = v_1297;
                            }
                            cond_74 = cond_75;
                        }
                        v_1305 = SlotAlpha_ret * cond_74;
                        RcAct_ret_7 = v_1305;
                        break;
                    }
                    v_1306 = v_259 == 7u;
                    if (v_1306) {
                        v_1307 = SlotAlpha_ret * RcClip_ret_6;
                        v_1308 = v_1307 + SlotBeta_ret;
                        v_1309 = max(0.0f, v_1308);
                        v_1310 = min(1.0f, v_1309);
                        RcAct_ret_7 = v_1310;
                        break;
                    }
                    v_1311 = v_259 == 8u;
                    if (v_1311) {
                        v_1312 = RcClip_ret_6 >= 0.0f;
                        if (v_1312) {
                            cond_76 = RcClip_ret_6;
                        } else {
                            v_1313 = exp(RcClip_ret_6);
                            v_1314 = v_1313 - 1.0f;
                            v_1315 = SlotAlpha_ret * v_1314;
                            cond_76 = v_1315;
                        }
                        RcAct_ret_7 = cond_76;
                        break;
                    }
                    v_1316 = v_259 == 9u;
                    if (v_1316) {
                        v_1317 = abs(RcClip_ret_6);
                        v_1318 = 1.0f + v_1317;
                        v_1319 = RcClip_ret_6 / v_1318;
                        RcAct_ret_7 = v_1319;
                        break;
                    }
                    v_1320 = max(RcClip_ret_6, 0.0f);
                    v_1321 = abs(RcClip_ret_6);
                    v_1322 = -v_1321;
                    v_1323 = exp(v_1322);
                    v_1324 = 1.0f + v_1323;
                    v_1325 = log(v_1324);
                    v_1326 = v_1320 + v_1325;
                    RcAct_ret_7 = v_1326;
                    break;
                }
                v_1327 = RcAct_ret_7 * v_193;
                v_1328 = v_185 * 4u;
                v_1329 = v_1328 >> 2u;
                v_1330 = as_type<uint>(RcAct_ret_6);
                RS.data[v_1329] = v_1330;
                v_1331 = v_189 * 4u;
                v_1332 = v_1331 >> 2u;
                v_1333 = as_type<uint>(v_1327);
                RS.data[v_1332] = v_1333;
            } else {
                if (v_53) {
                    v_1334 = v_185 * 4u;
                    v_1335 = v_1334 >> 2u;
                    v_1336 = RS.data[v_1335];
                    v_1337 = as_type<float>(v_1336);
                    v_1338 = pre[0];
                    z = v_1337;
                    cand = v_1338;
                } else {
                    v_1339 = pre[0];
                    v_1340 = rp.clip;
                    while (true) {
                        v_1341 = v_1340 > 0.0f;
                        if (v_1341) {
                            v_1342 = as_type<uint>(v_1339);
                            v_1343 = v_1342 & 2139095040u;
                            v_1344 = v_1343 == 2139095040u;
                            if (v_1344) {
                                v_1345 = v_1342 & 8388607u;
                                v_1346 = v_1345 != 0u;
                                sc_55 = v_1346;
                            } else {
                                sc_55 = v_1344;
                            }
                            v_1347 = !sc_55;
                            sc_56 = v_1347;
                        } else {
                            sc_56 = v_1341;
                        }
                        if (sc_56) {
                            v_1348 = -v_1340;
                            v_1349 = max(v_1339, v_1348);
                            v_1350 = min(v_1349, v_1340);
                            RcClip_ret_7 = v_1350;
                            break;
                        }
                        RcClip_ret_7 = v_1339;
                        break;
                    }
                    while (true) {
                        v_1351 = v_259 == 0u;
                        if (v_1351) {
                            v_1352 = -RcClip_ret_7;
                            v_1353 = exp(v_1352);
                            v_1354 = 1.0f + v_1353;
                            v_1355 = 1.0f / v_1354;
                            RcAct_ret_8 = v_1355;
                            break;
                        }
                        v_1356 = v_259 == 1u;
                        if (v_1356) {
                            v_1357 = abs(RcClip_ret_7);
                            v_1358 = min(v_1357, 20.0f);
                            v_1359 = ((-2.0f)) * v_1358;
                            v_1360 = exp(v_1359);
                            v_1361 = 1.0f - v_1360;
                            v_1362 = 1.0f + v_1360;
                            v_1363 = v_1361 / v_1362;
                            v_1364 = RcClip_ret_7 < 0.0f;
                            if (v_1364) {
                                v_1365 = -v_1363;
                                cond_77 = v_1365;
                            } else {
                                v_1366 = as_type<uint>(RcClip_ret_7);
                                v_1367 = v_1366 & 2139095040u;
                                v_1368 = v_1367 == 2139095040u;
                                if (v_1368) {
                                    v_1369 = v_1366 & 8388607u;
                                    v_1370 = v_1369 != 0u;
                                    sc_57 = v_1370;
                                } else {
                                    sc_57 = v_1368;
                                }
                                if (sc_57) {
                                    cond_78 = RcClip_ret_7;
                                } else {
                                    cond_78 = v_1363;
                                }
                                cond_77 = cond_78;
                            }
                            RcAct_ret_8 = cond_77;
                            break;
                        }
                        v_1371 = v_259 == 2u;
                        if (v_1371) {
                            v_1372 = as_type<uint>(RcClip_ret_7);
                            v_1373 = v_1372 & 2139095040u;
                            v_1374 = v_1373 == 2139095040u;
                            if (v_1374) {
                                v_1375 = v_1372 & 8388607u;
                                v_1376 = v_1375 != 0u;
                                sc_58 = v_1376;
                            } else {
                                sc_58 = v_1374;
                            }
                            if (sc_58) {
                                cond_79 = RcClip_ret_7;
                            } else {
                                v_1377 = max(RcClip_ret_7, 0.0f);
                                cond_79 = v_1377;
                            }
                            RcAct_ret_8 = cond_79;
                            break;
                        }
                        v_1378 = v_259 == 3u;
                        if (v_1378) {
                            v_1379 = SlotAlpha_ret * RcClip_ret_7;
                            v_1380 = v_1379 + SlotBeta_ret;
                            RcAct_ret_8 = v_1380;
                            break;
                        }
                        v_1381 = v_259 == 4u;
                        if (v_1381) {
                            v_1382 = SlotAlpha_ret * RcClip_ret_7;
                            v_1383 = RcClip_ret_7 < 0.0f;
                            if (v_1383) {
                                cond_80 = v_1382;
                            } else {
                                cond_80 = RcClip_ret_7;
                            }
                            RcAct_ret_8 = cond_80;
                            break;
                        }
                        v_1384 = v_259 == 5u;
                        if (v_1384) {
                            v_1385 = RcClip_ret_7 > SlotAlpha_ret;
                            if (v_1385) {
                                cond_81 = RcClip_ret_7;
                            } else {
                                cond_81 = 0.0f;
                            }
                            RcAct_ret_8 = cond_81;
                            break;
                        }
                        v_1386 = v_259 == 6u;
                        if (v_1386) {
                            v_1387 = SlotBeta_ret * RcClip_ret_7;
                            v_1388 = abs(v_1387);
                            v_1389 = min(v_1388, 20.0f);
                            v_1390 = ((-2.0f)) * v_1389;
                            v_1391 = exp(v_1390);
                            v_1392 = 1.0f - v_1391;
                            v_1393 = 1.0f + v_1391;
                            v_1394 = v_1392 / v_1393;
                            v_1395 = v_1387 < 0.0f;
                            if (v_1395) {
                                v_1396 = -v_1394;
                                cond_82 = v_1396;
                            } else {
                                v_1397 = as_type<uint>(v_1387);
                                v_1398 = v_1397 & 2139095040u;
                                v_1399 = v_1398 == 2139095040u;
                                if (v_1399) {
                                    v_1400 = v_1397 & 8388607u;
                                    v_1401 = v_1400 != 0u;
                                    sc_59 = v_1401;
                                } else {
                                    sc_59 = v_1399;
                                }
                                if (sc_59) {
                                    cond_83 = v_1387;
                                } else {
                                    cond_83 = v_1394;
                                }
                                cond_82 = cond_83;
                            }
                            v_1402 = SlotAlpha_ret * cond_82;
                            RcAct_ret_8 = v_1402;
                            break;
                        }
                        v_1403 = v_259 == 7u;
                        if (v_1403) {
                            v_1404 = SlotAlpha_ret * RcClip_ret_7;
                            v_1405 = v_1404 + SlotBeta_ret;
                            v_1406 = max(0.0f, v_1405);
                            v_1407 = min(1.0f, v_1406);
                            RcAct_ret_8 = v_1407;
                            break;
                        }
                        v_1408 = v_259 == 8u;
                        if (v_1408) {
                            v_1409 = RcClip_ret_7 >= 0.0f;
                            if (v_1409) {
                                cond_84 = RcClip_ret_7;
                            } else {
                                v_1410 = exp(RcClip_ret_7);
                                v_1411 = v_1410 - 1.0f;
                                v_1412 = SlotAlpha_ret * v_1411;
                                cond_84 = v_1412;
                            }
                            RcAct_ret_8 = cond_84;
                            break;
                        }
                        v_1413 = v_259 == 9u;
                        if (v_1413) {
                            v_1414 = abs(RcClip_ret_7);
                            v_1415 = 1.0f + v_1414;
                            v_1416 = RcClip_ret_7 / v_1415;
                            RcAct_ret_8 = v_1416;
                            break;
                        }
                        v_1417 = max(RcClip_ret_7, 0.0f);
                        v_1418 = abs(RcClip_ret_7);
                        v_1419 = -v_1418;
                        v_1420 = exp(v_1419);
                        v_1421 = 1.0f + v_1420;
                        v_1422 = log(v_1421);
                        v_1423 = v_1417 + v_1422;
                        RcAct_ret_8 = v_1423;
                        break;
                    }
                    v_1424 = pre[1];
                    while (true) {
                        if (v_1341) {
                            v_1425 = as_type<uint>(v_1424);
                            v_1426 = v_1425 & 2139095040u;
                            v_1427 = v_1426 == 2139095040u;
                            if (v_1427) {
                                v_1428 = v_1425 & 8388607u;
                                v_1429 = v_1428 != 0u;
                                sc_60 = v_1429;
                            } else {
                                sc_60 = v_1427;
                            }
                            v_1430 = !sc_60;
                            sc_61 = v_1430;
                        } else {
                            sc_61 = v_1341;
                        }
                        if (sc_61) {
                            v_1431 = -v_1340;
                            v_1432 = max(v_1424, v_1431);
                            v_1433 = min(v_1432, v_1340);
                            RcClip_ret_8 = v_1433;
                            break;
                        }
                        RcClip_ret_8 = v_1424;
                        break;
                    }
                    while (true) {
                        if (v_1351) {
                            v_1434 = -RcClip_ret_8;
                            v_1435 = exp(v_1434);
                            v_1436 = 1.0f + v_1435;
                            v_1437 = 1.0f / v_1436;
                            RcAct_ret_9 = v_1437;
                            break;
                        }
                        v_1438 = v_259 == 1u;
                        if (v_1438) {
                            v_1439 = abs(RcClip_ret_8);
                            v_1440 = min(v_1439, 20.0f);
                            v_1441 = ((-2.0f)) * v_1440;
                            v_1442 = exp(v_1441);
                            v_1443 = 1.0f - v_1442;
                            v_1444 = 1.0f + v_1442;
                            v_1445 = v_1443 / v_1444;
                            v_1446 = RcClip_ret_8 < 0.0f;
                            if (v_1446) {
                                v_1447 = -v_1445;
                                cond_85 = v_1447;
                            } else {
                                v_1448 = as_type<uint>(RcClip_ret_8);
                                v_1449 = v_1448 & 2139095040u;
                                v_1450 = v_1449 == 2139095040u;
                                if (v_1450) {
                                    v_1451 = v_1448 & 8388607u;
                                    v_1452 = v_1451 != 0u;
                                    sc_62 = v_1452;
                                } else {
                                    sc_62 = v_1450;
                                }
                                if (sc_62) {
                                    cond_86 = RcClip_ret_8;
                                } else {
                                    cond_86 = v_1445;
                                }
                                cond_85 = cond_86;
                            }
                            RcAct_ret_9 = cond_85;
                            break;
                        }
                        v_1453 = v_259 == 2u;
                        if (v_1453) {
                            v_1454 = as_type<uint>(RcClip_ret_8);
                            v_1455 = v_1454 & 2139095040u;
                            v_1456 = v_1455 == 2139095040u;
                            if (v_1456) {
                                v_1457 = v_1454 & 8388607u;
                                v_1458 = v_1457 != 0u;
                                sc_63 = v_1458;
                            } else {
                                sc_63 = v_1456;
                            }
                            if (sc_63) {
                                cond_87 = RcClip_ret_8;
                            } else {
                                v_1459 = max(RcClip_ret_8, 0.0f);
                                cond_87 = v_1459;
                            }
                            RcAct_ret_9 = cond_87;
                            break;
                        }
                        v_1460 = v_259 == 3u;
                        if (v_1460) {
                            v_1461 = SlotAlpha_ret * RcClip_ret_8;
                            v_1462 = v_1461 + SlotBeta_ret;
                            RcAct_ret_9 = v_1462;
                            break;
                        }
                        v_1463 = v_259 == 4u;
                        if (v_1463) {
                            v_1464 = SlotAlpha_ret * RcClip_ret_8;
                            v_1465 = RcClip_ret_8 < 0.0f;
                            if (v_1465) {
                                cond_88 = v_1464;
                            } else {
                                cond_88 = RcClip_ret_8;
                            }
                            RcAct_ret_9 = cond_88;
                            break;
                        }
                        v_1466 = v_259 == 5u;
                        if (v_1466) {
                            v_1467 = RcClip_ret_8 > SlotAlpha_ret;
                            if (v_1467) {
                                cond_89 = RcClip_ret_8;
                            } else {
                                cond_89 = 0.0f;
                            }
                            RcAct_ret_9 = cond_89;
                            break;
                        }
                        v_1468 = v_259 == 6u;
                        if (v_1468) {
                            v_1469 = SlotBeta_ret * RcClip_ret_8;
                            v_1470 = abs(v_1469);
                            v_1471 = min(v_1470, 20.0f);
                            v_1472 = ((-2.0f)) * v_1471;
                            v_1473 = exp(v_1472);
                            v_1474 = 1.0f - v_1473;
                            v_1475 = 1.0f + v_1473;
                            v_1476 = v_1474 / v_1475;
                            v_1477 = v_1469 < 0.0f;
                            if (v_1477) {
                                v_1478 = -v_1476;
                                cond_90 = v_1478;
                            } else {
                                v_1479 = as_type<uint>(v_1469);
                                v_1480 = v_1479 & 2139095040u;
                                v_1481 = v_1480 == 2139095040u;
                                if (v_1481) {
                                    v_1482 = v_1479 & 8388607u;
                                    v_1483 = v_1482 != 0u;
                                    sc_64 = v_1483;
                                } else {
                                    sc_64 = v_1481;
                                }
                                if (sc_64) {
                                    cond_91 = v_1469;
                                } else {
                                    cond_91 = v_1476;
                                }
                                cond_90 = cond_91;
                            }
                            v_1484 = SlotAlpha_ret * cond_90;
                            RcAct_ret_9 = v_1484;
                            break;
                        }
                        v_1485 = v_259 == 7u;
                        if (v_1485) {
                            v_1486 = SlotAlpha_ret * RcClip_ret_8;
                            v_1487 = v_1486 + SlotBeta_ret;
                            v_1488 = max(0.0f, v_1487);
                            v_1489 = min(1.0f, v_1488);
                            RcAct_ret_9 = v_1489;
                            break;
                        }
                        v_1490 = v_259 == 8u;
                        if (v_1490) {
                            v_1491 = RcClip_ret_8 >= 0.0f;
                            if (v_1491) {
                                cond_92 = RcClip_ret_8;
                            } else {
                                v_1492 = exp(RcClip_ret_8);
                                v_1493 = v_1492 - 1.0f;
                                v_1494 = SlotAlpha_ret * v_1493;
                                cond_92 = v_1494;
                            }
                            RcAct_ret_9 = cond_92;
                            break;
                        }
                        v_1495 = v_259 == 9u;
                        if (v_1495) {
                            v_1496 = abs(RcClip_ret_8);
                            v_1497 = 1.0f + v_1496;
                            v_1498 = RcClip_ret_8 / v_1497;
                            RcAct_ret_9 = v_1498;
                            break;
                        }
                        v_1499 = max(RcClip_ret_8, 0.0f);
                        v_1500 = abs(RcClip_ret_8);
                        v_1501 = -v_1500;
                        v_1502 = exp(v_1501);
                        v_1503 = 1.0f + v_1502;
                        v_1504 = log(v_1503);
                        v_1505 = v_1499 + v_1504;
                        RcAct_ret_9 = v_1505;
                        break;
                    }
                    v_1506 = 2u * v_14;
                    v_1507 = v_216 + v_1506;
                    v_1508 = v_1507 + v_145;
                    v_1509 = v_1508 * 4u;
                    v_1510 = v_1509 >> 2u;
                    v_1511 = RX.data[v_1510];
                    v_1512 = as_type<float>(v_1511);
                    if (v_218) {
                        v_1513 = v_223 + v_1506;
                        v_1514 = v_1513 + v_145;
                        while (true) {
                            v_1515 = v_5 == 1u;
                            if (v_1515) {
                                sc_65 = v_1515;
                            } else {
                                v_1516 = v_5 == 2u;
                                sc_65 = v_1516;
                            }
                            if (sc_65) {
                                TSize_ret_5 = 2u;
                                break;
                            }
                            v_1517 = v_5 == 6u;
                            if (v_1517) {
                                sc_66 = v_1517;
                            } else {
                                v_1518 = v_5 == 7u;
                                sc_66 = v_1518;
                            }
                            if (sc_66) {
                                TSize_ret_5 = 1u;
                                break;
                            }
                            v_1519 = v_5 == 5u;
                            if (v_1519) {
                                TSize_ret_5 = 8u;
                                break;
                            }
                            TSize_ret_5 = 4u;
                            break;
                        }
                        while (true) {
                            v_1520 = TSize_ret_5 == 4u;
                            if (v_1520) {
                                v_1521 = v_1514 * 4u;
                                v_1522 = v_1521 >> 2u;
                                v_1523 = RB.data[v_1522];
                                LoadBits_ret_5 = v_1523;
                                break;
                            }
                            v_1524 = TSize_ret_5 == 2u;
                            if (v_1524) {
                                v_1525 = v_1514 >> 1u;
                                v_1526 = v_1525 * 4u;
                                v_1527 = v_1526 >> 2u;
                                v_1528 = RB.data[v_1527];
                                v_1529 = v_1514 & 1u;
                                v_1530 = v_1529 * 16u;
                                v_1531 = v_1530 & 31u;
                                v_1532 = v_1528 >> ((v_1531 & 31u));
                                v_1533 = v_1532 & 65535u;
                                LoadBits_ret_5 = v_1533;
                                break;
                            }
                            v_1534 = v_1514 >> 2u;
                            v_1535 = v_1534 * 4u;
                            v_1536 = v_1535 >> 2u;
                            v_1537 = RB.data[v_1536];
                            v_1538 = v_1514 & 3u;
                            v_1539 = v_1538 * 8u;
                            v_1540 = v_1539 & 31u;
                            v_1541 = v_1537 >> ((v_1540 & 31u));
                            v_1542 = v_1541 & 255u;
                            LoadBits_ret_5 = v_1542;
                            break;
                        }
                        while (true) {
                            if (v_1515) {
                                while (true) {
                                    v_1543 = LoadBits_ret_5 & 32768u;
                                    v_1544 = v_1543 << 16u;
                                    v_1545 = LoadBits_ret_5 >> 10u;
                                    v_1546 = v_1545 & 31u;
                                    v_1547 = LoadBits_ret_5 & 1023u;
                                    v_1548 = v_1546 == 31u;
                                    if (v_1548) {
                                        v_1549 = v_1544 | 2139095040u;
                                        v_1550 = v_1547 << 13u;
                                        v_1551 = v_1549 | v_1550;
                                        v_1552 = as_type<float>(v_1551);
                                        HalfToFloat_ret_5 = v_1552;
                                        break;
                                    }
                                    v_1553 = v_1546 == 0u;
                                    if (v_1553) {
                                        v_1554 = v_1547 == 0u;
                                        if (v_1554) {
                                            v_1555 = as_type<float>(v_1544);
                                            HalfToFloat_ret_5 = v_1555;
                                            break;
                                        }
                                        v_1556 = float(v_1547);
                                        v_1557 = v_1556 * (5.9604645e-08f);
                                        v_1558 = as_type<uint>(v_1557);
                                        v_1559 = v_1558 | v_1544;
                                        v_1560 = as_type<float>(v_1559);
                                        HalfToFloat_ret_5 = v_1560;
                                        break;
                                    }
                                    v_1561 = v_1546 + 112u;
                                    v_1562 = v_1561 << 23u;
                                    v_1563 = v_1544 | v_1562;
                                    v_1564 = v_1547 << 13u;
                                    v_1565 = v_1563 | v_1564;
                                    v_1566 = as_type<float>(v_1565);
                                    HalfToFloat_ret_5 = v_1566;
                                    break;
                                }
                                BitsToFloat_ret_5 = HalfToFloat_ret_5;
                                break;
                            }
                            v_1567 = v_5 == 2u;
                            if (v_1567) {
                                v_1568 = LoadBits_ret_5 << 16u;
                                v_1569 = as_type<float>(v_1568);
                                BitsToFloat_ret_5 = v_1569;
                                break;
                            }
                            v_1570 = as_type<float>(LoadBits_ret_5);
                            BitsToFloat_ret_5 = v_1570;
                            break;
                        }
                        v_1571 = cond_3 * v_14;
                        v_1572 = v_223 + v_1571;
                        v_1573 = v_1572 + v_1506;
                        v_1574 = v_1573 + v_145;
                        while (true) {
                            if (v_1515) {
                                sc_67 = v_1515;
                            } else {
                                v_1575 = v_5 == 2u;
                                sc_67 = v_1575;
                            }
                            if (sc_67) {
                                TSize_ret_6 = 2u;
                                break;
                            }
                            v_1576 = v_5 == 6u;
                            if (v_1576) {
                                sc_68 = v_1576;
                            } else {
                                v_1577 = v_5 == 7u;
                                sc_68 = v_1577;
                            }
                            if (sc_68) {
                                TSize_ret_6 = 1u;
                                break;
                            }
                            v_1578 = v_5 == 5u;
                            if (v_1578) {
                                TSize_ret_6 = 8u;
                                break;
                            }
                            TSize_ret_6 = 4u;
                            break;
                        }
                        while (true) {
                            v_1579 = TSize_ret_6 == 4u;
                            if (v_1579) {
                                v_1580 = v_1574 * 4u;
                                v_1581 = v_1580 >> 2u;
                                v_1582 = RB.data[v_1581];
                                LoadBits_ret_6 = v_1582;
                                break;
                            }
                            v_1583 = TSize_ret_6 == 2u;
                            if (v_1583) {
                                v_1584 = v_1574 >> 1u;
                                v_1585 = v_1584 * 4u;
                                v_1586 = v_1585 >> 2u;
                                v_1587 = RB.data[v_1586];
                                v_1588 = v_1574 & 1u;
                                v_1589 = v_1588 * 16u;
                                v_1590 = v_1589 & 31u;
                                v_1591 = v_1587 >> ((v_1590 & 31u));
                                v_1592 = v_1591 & 65535u;
                                LoadBits_ret_6 = v_1592;
                                break;
                            }
                            v_1593 = v_1574 >> 2u;
                            v_1594 = v_1593 * 4u;
                            v_1595 = v_1594 >> 2u;
                            v_1596 = RB.data[v_1595];
                            v_1597 = v_1574 & 3u;
                            v_1598 = v_1597 * 8u;
                            v_1599 = v_1598 & 31u;
                            v_1600 = v_1596 >> ((v_1599 & 31u));
                            v_1601 = v_1600 & 255u;
                            LoadBits_ret_6 = v_1601;
                            break;
                        }
                        while (true) {
                            if (v_1515) {
                                while (true) {
                                    v_1602 = LoadBits_ret_6 & 32768u;
                                    v_1603 = v_1602 << 16u;
                                    v_1604 = LoadBits_ret_6 >> 10u;
                                    v_1605 = v_1604 & 31u;
                                    v_1606 = LoadBits_ret_6 & 1023u;
                                    v_1607 = v_1605 == 31u;
                                    if (v_1607) {
                                        v_1608 = v_1603 | 2139095040u;
                                        v_1609 = v_1606 << 13u;
                                        v_1610 = v_1608 | v_1609;
                                        v_1611 = as_type<float>(v_1610);
                                        HalfToFloat_ret_6 = v_1611;
                                        break;
                                    }
                                    v_1612 = v_1605 == 0u;
                                    if (v_1612) {
                                        v_1613 = v_1606 == 0u;
                                        if (v_1613) {
                                            v_1614 = as_type<float>(v_1603);
                                            HalfToFloat_ret_6 = v_1614;
                                            break;
                                        }
                                        v_1615 = float(v_1606);
                                        v_1616 = v_1615 * (5.9604645e-08f);
                                        v_1617 = as_type<uint>(v_1616);
                                        v_1618 = v_1617 | v_1603;
                                        v_1619 = as_type<float>(v_1618);
                                        HalfToFloat_ret_6 = v_1619;
                                        break;
                                    }
                                    v_1620 = v_1605 + 112u;
                                    v_1621 = v_1620 << 23u;
                                    v_1622 = v_1603 | v_1621;
                                    v_1623 = v_1606 << 13u;
                                    v_1624 = v_1622 | v_1623;
                                    v_1625 = as_type<float>(v_1624);
                                    HalfToFloat_ret_6 = v_1625;
                                    break;
                                }
                                BitsToFloat_ret_6 = HalfToFloat_ret_6;
                                break;
                            }
                            v_1626 = v_5 == 2u;
                            if (v_1626) {
                                v_1627 = LoadBits_ret_6 << 16u;
                                v_1628 = as_type<float>(v_1627);
                                BitsToFloat_ret_6 = v_1628;
                                break;
                            }
                            v_1629 = as_type<float>(LoadBits_ret_6);
                            BitsToFloat_ret_6 = v_1629;
                            break;
                        }
                        wbh = BitsToFloat_ret_5;
                        rbh = BitsToFloat_ret_6;
                    } else {
                        wbh = 0.0f;
                        rbh = 0.0f;
                    }
                    v_1630 = rec[2];
                    v_1631 = v_1630 + rbh;
                    v_1632 = RcAct_ret_9 * v_1631;
                    v_1633 = v_1512 + v_1632;
                    v_1634 = v_1633 + wbh;
                    z = RcAct_ret_8;
                    cand = v_1634;
                }
                v_1635 = rp.clip;
                while (true) {
                    v_1636 = v_1635 > 0.0f;
                    if (v_1636) {
                        v_1637 = as_type<uint>(cand);
                        v_1638 = v_1637 & 2139095040u;
                        v_1639 = v_1638 == 2139095040u;
                        if (v_1639) {
                            v_1640 = v_1637 & 8388607u;
                            v_1641 = v_1640 != 0u;
                            sc_69 = v_1641;
                        } else {
                            sc_69 = v_1639;
                        }
                        v_1642 = !sc_69;
                        sc_70 = v_1642;
                    } else {
                        sc_70 = v_1636;
                    }
                    if (sc_70) {
                        v_1643 = -v_1635;
                        v_1644 = max(cand, v_1643);
                        v_1645 = min(v_1644, v_1635);
                        RcClip_ret_9 = v_1645;
                        break;
                    }
                    RcClip_ret_9 = cand;
                    break;
                }
                while (true) {
                    v_1646 = v_264 == 0u;
                    if (v_1646) {
                        v_1647 = -RcClip_ret_9;
                        v_1648 = exp(v_1647);
                        v_1649 = 1.0f + v_1648;
                        v_1650 = 1.0f / v_1649;
                        RcAct_ret_10 = v_1650;
                        break;
                    }
                    v_1651 = v_264 == 1u;
                    if (v_1651) {
                        v_1652 = abs(RcClip_ret_9);
                        v_1653 = min(v_1652, 20.0f);
                        v_1654 = ((-2.0f)) * v_1653;
                        v_1655 = exp(v_1654);
                        v_1656 = 1.0f - v_1655;
                        v_1657 = 1.0f + v_1655;
                        v_1658 = v_1656 / v_1657;
                        v_1659 = RcClip_ret_9 < 0.0f;
                        if (v_1659) {
                            v_1660 = -v_1658;
                            cond_93 = v_1660;
                        } else {
                            v_1661 = as_type<uint>(RcClip_ret_9);
                            v_1662 = v_1661 & 2139095040u;
                            v_1663 = v_1662 == 2139095040u;
                            if (v_1663) {
                                v_1664 = v_1661 & 8388607u;
                                v_1665 = v_1664 != 0u;
                                sc_71 = v_1665;
                            } else {
                                sc_71 = v_1663;
                            }
                            if (sc_71) {
                                cond_94 = RcClip_ret_9;
                            } else {
                                cond_94 = v_1658;
                            }
                            cond_93 = cond_94;
                        }
                        RcAct_ret_10 = cond_93;
                        break;
                    }
                    v_1666 = v_264 == 2u;
                    if (v_1666) {
                        v_1667 = as_type<uint>(RcClip_ret_9);
                        v_1668 = v_1667 & 2139095040u;
                        v_1669 = v_1668 == 2139095040u;
                        if (v_1669) {
                            v_1670 = v_1667 & 8388607u;
                            v_1671 = v_1670 != 0u;
                            sc_72 = v_1671;
                        } else {
                            sc_72 = v_1669;
                        }
                        if (sc_72) {
                            cond_95 = RcClip_ret_9;
                        } else {
                            v_1672 = max(RcClip_ret_9, 0.0f);
                            cond_95 = v_1672;
                        }
                        RcAct_ret_10 = cond_95;
                        break;
                    }
                    v_1673 = v_264 == 3u;
                    if (v_1673) {
                        v_1674 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1675 = v_1674 + SlotBeta_ret_1;
                        RcAct_ret_10 = v_1675;
                        break;
                    }
                    v_1676 = v_264 == 4u;
                    if (v_1676) {
                        v_1677 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1678 = RcClip_ret_9 < 0.0f;
                        if (v_1678) {
                            cond_96 = v_1677;
                        } else {
                            cond_96 = RcClip_ret_9;
                        }
                        RcAct_ret_10 = cond_96;
                        break;
                    }
                    v_1679 = v_264 == 5u;
                    if (v_1679) {
                        v_1680 = RcClip_ret_9 > SlotAlpha_ret_1;
                        if (v_1680) {
                            cond_97 = RcClip_ret_9;
                        } else {
                            cond_97 = 0.0f;
                        }
                        RcAct_ret_10 = cond_97;
                        break;
                    }
                    v_1681 = v_264 == 6u;
                    if (v_1681) {
                        v_1682 = SlotBeta_ret_1 * RcClip_ret_9;
                        v_1683 = abs(v_1682);
                        v_1684 = min(v_1683, 20.0f);
                        v_1685 = ((-2.0f)) * v_1684;
                        v_1686 = exp(v_1685);
                        v_1687 = 1.0f - v_1686;
                        v_1688 = 1.0f + v_1686;
                        v_1689 = v_1687 / v_1688;
                        v_1690 = v_1682 < 0.0f;
                        if (v_1690) {
                            v_1691 = -v_1689;
                            cond_98 = v_1691;
                        } else {
                            v_1692 = as_type<uint>(v_1682);
                            v_1693 = v_1692 & 2139095040u;
                            v_1694 = v_1693 == 2139095040u;
                            if (v_1694) {
                                v_1695 = v_1692 & 8388607u;
                                v_1696 = v_1695 != 0u;
                                sc_73 = v_1696;
                            } else {
                                sc_73 = v_1694;
                            }
                            if (sc_73) {
                                cond_99 = v_1682;
                            } else {
                                cond_99 = v_1689;
                            }
                            cond_98 = cond_99;
                        }
                        v_1697 = SlotAlpha_ret_1 * cond_98;
                        RcAct_ret_10 = v_1697;
                        break;
                    }
                    v_1698 = v_264 == 7u;
                    if (v_1698) {
                        v_1699 = SlotAlpha_ret_1 * RcClip_ret_9;
                        v_1700 = v_1699 + SlotBeta_ret_1;
                        v_1701 = max(0.0f, v_1700);
                        v_1702 = min(1.0f, v_1701);
                        RcAct_ret_10 = v_1702;
                        break;
                    }
                    v_1703 = v_264 == 8u;
                    if (v_1703) {
                        v_1704 = RcClip_ret_9 >= 0.0f;
                        if (v_1704) {
                            cond_100 = RcClip_ret_9;
                        } else {
                            v_1705 = exp(RcClip_ret_9);
                            v_1706 = v_1705 - 1.0f;
                            v_1707 = SlotAlpha_ret_1 * v_1706;
                            cond_100 = v_1707;
                        }
                        RcAct_ret_10 = cond_100;
                        break;
                    }
                    v_1708 = v_264 == 9u;
                    if (v_1708) {
                        v_1709 = abs(RcClip_ret_9);
                        v_1710 = 1.0f + v_1709;
                        v_1711 = RcClip_ret_9 / v_1710;
                        RcAct_ret_10 = v_1711;
                        break;
                    }
                    v_1712 = max(RcClip_ret_9, 0.0f);
                    v_1713 = abs(RcClip_ret_9);
                    v_1714 = -v_1713;
                    v_1715 = exp(v_1714);
                    v_1716 = 1.0f + v_1715;
                    v_1717 = log(v_1716);
                    v_1718 = v_1712 + v_1717;
                    RcAct_ret_10 = v_1718;
                    break;
                }
                v_1719 = 1.0f - z;
                v_1720 = v_1719 * RcAct_ret_10;
                v_1721 = z * v_193;
                v_1722 = v_1720 + v_1721;
                v_1723 = v_178 * 4u;
                v_1724 = v_1723 >> 2u;
                v_1725 = as_type<uint>(v_1722);
                RS.data[v_1724] = v_1725;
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
    array<float, 80> v_1726;
    uint3 v_1727;
    uint3 v_1728;
    v_1726 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1726;
    v_1727 = RcStep_gid;
    v_1728 = RcStep_tid;
    RcStep_1(v_1727, v_1728, rp, RR, RB, RP, RL, RX, RS, sums);
    return;
}

