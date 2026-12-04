// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ResizeParams_mem {
    uint n;
    uint t;
    uint mode;
    uint gridX;
    uint h;
    uint w;
    uint oh;
    uint ow;
    uint coord;
    uint nearest;
    float sh;
    float sw;
    uint xoff;
    uint ooff;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ResizeParams_mem) == 56, "ResizeParams_mem size");
static_assert(__builtin_offsetof(ResizeParams_mem, n) == 0, "ResizeParams_mem.n offset");
static_assert(__builtin_offsetof(ResizeParams_mem, t) == 4, "ResizeParams_mem.t offset");
static_assert(__builtin_offsetof(ResizeParams_mem, mode) == 8, "ResizeParams_mem.mode offset");
static_assert(__builtin_offsetof(ResizeParams_mem, gridX) == 12, "ResizeParams_mem.gridX offset");
static_assert(__builtin_offsetof(ResizeParams_mem, h) == 16, "ResizeParams_mem.h offset");
static_assert(__builtin_offsetof(ResizeParams_mem, w) == 20, "ResizeParams_mem.w offset");
static_assert(__builtin_offsetof(ResizeParams_mem, oh) == 24, "ResizeParams_mem.oh offset");
static_assert(__builtin_offsetof(ResizeParams_mem, ow) == 28, "ResizeParams_mem.ow offset");
static_assert(__builtin_offsetof(ResizeParams_mem, coord) == 32, "ResizeParams_mem.coord offset");
static_assert(__builtin_offsetof(ResizeParams_mem, nearest) == 36, "ResizeParams_mem.nearest offset");
static_assert(__builtin_offsetof(ResizeParams_mem, sh) == 40, "ResizeParams_mem.sh offset");
static_assert(__builtin_offsetof(ResizeParams_mem, sw) == 44, "ResizeParams_mem.sw offset");
static_assert(__builtin_offsetof(ResizeParams_mem, xoff) == 48, "ResizeParams_mem.xoff offset");
static_assert(__builtin_offsetof(ResizeParams_mem, ooff) == 52, "ResizeParams_mem.ooff offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

uint OneResize(
    uint e,
    constant ResizeParams_mem& rp,
    device type_RWByteAddressBuffer_mem& RX)
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    uint v;
    uint v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    float v_7;
    float v_8;
    uint v_9;
    bool v_10;
    float v_11;
    uint v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    bool v_18;
    bool sc;
    bool v_19;
    bool sc_1;
    bool v_20;
    bool sc_2;
    bool v_21;
    float v_22;
    float DivExact_ret;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint q;
    uint r;
    uint i;
    bool v_27;
    uint v_28;
    bool v_29;
    uint v_30;
    uint v_31;
    uint q_1;
    uint r_1;
    uint v_32;
    uint v_33;
    int v_34;
    int v_35;
    int v_36;
    int v_37;
    bool v_38;
    int e_1;
    uint shift;
    int v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    uint v_45;
    uint v_46;
    uint v_47;
    bool v_48;
    bool sc_3;
    bool v_49;
    bool v_50;
    bool sc_4;
    uint v_51;
    bool v_52;
    bool sc_5;
    uint v_53;
    uint m;
    bool v_54;
    int v_55;
    int e_2;
    uint m_1;
    bool v_56;
    bool sc_6;
    bool v_57;
    float v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    float v_66;
    float v_67;
    float SourceCoord_ret;
    bool v_68;
    bool v_69;
    float v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    bool v_77;
    bool sc_7;
    bool v_78;
    bool sc_8;
    bool v_79;
    bool sc_9;
    bool v_80;
    float v_81;
    float DivExact_ret_1;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    uint q_2;
    uint r_2;
    uint i_1;
    bool v_86;
    uint v_87;
    bool v_88;
    uint v_89;
    uint v_90;
    uint q_3;
    uint r_3;
    uint v_91;
    uint v_92;
    int v_93;
    int v_94;
    int v_95;
    int v_96;
    bool v_97;
    int e_3;
    uint shift_1;
    int v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    bool v_107;
    bool sc_10;
    bool v_108;
    bool v_109;
    bool sc_11;
    uint v_110;
    bool v_111;
    bool sc_12;
    uint v_112;
    uint m_2;
    bool v_113;
    int v_114;
    int e_4;
    uint m_3;
    bool v_115;
    bool sc_13;
    bool v_116;
    float v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    float v_125;
    float v_126;
    bool v_127;
    bool v_128;
    float v_129;
    float v_130;
    float v_131;
    float v_132;
    float v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    bool v_140;
    bool sc_14;
    bool v_141;
    bool sc_15;
    bool v_142;
    bool sc_16;
    bool v_143;
    float v_144;
    float DivExact_ret_2;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint q_4;
    uint r_4;
    uint i_2;
    bool v_149;
    uint v_150;
    bool v_151;
    uint v_152;
    uint v_153;
    uint q_5;
    uint r_5;
    uint v_154;
    uint v_155;
    int v_156;
    int v_157;
    int v_158;
    int v_159;
    bool v_160;
    int e_5;
    uint shift_2;
    int v_161;
    uint v_162;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    bool v_170;
    bool sc_17;
    bool v_171;
    bool v_172;
    bool sc_18;
    uint v_173;
    bool v_174;
    bool sc_19;
    uint v_175;
    uint m_4;
    bool v_176;
    int v_177;
    int e_6;
    uint m_5;
    bool v_178;
    bool sc_20;
    bool v_179;
    float v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    float v_188;
    bool v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    bool v_196;
    bool sc_21;
    bool v_197;
    bool sc_22;
    bool v_198;
    bool sc_23;
    bool v_199;
    float v_200;
    float DivExact_ret_3;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint q_6;
    uint r_6;
    uint i_3;
    bool v_205;
    uint v_206;
    bool v_207;
    uint v_208;
    uint v_209;
    uint q_7;
    uint r_7;
    uint v_210;
    uint v_211;
    int v_212;
    int v_213;
    int v_214;
    int v_215;
    bool v_216;
    int e_7;
    uint shift_3;
    int v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint v_222;
    uint v_223;
    uint v_224;
    uint v_225;
    bool v_226;
    bool sc_24;
    bool v_227;
    bool v_228;
    bool sc_25;
    uint v_229;
    bool v_230;
    bool sc_26;
    uint v_231;
    uint m_6;
    bool v_232;
    int v_233;
    int e_8;
    uint m_7;
    bool v_234;
    bool sc_27;
    bool v_235;
    float v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    float v_244;
    float v_245;
    float v_246;
    float v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint v_253;
    bool v_254;
    bool sc_28;
    bool v_255;
    bool sc_29;
    bool v_256;
    bool sc_30;
    bool v_257;
    float v_258;
    float DivExact_ret_4;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint q_8;
    uint r_8;
    uint i_4;
    bool v_263;
    uint v_264;
    bool v_265;
    uint v_266;
    uint v_267;
    uint q_9;
    uint r_9;
    uint v_268;
    uint v_269;
    int v_270;
    int v_271;
    int v_272;
    int v_273;
    bool v_274;
    int e_9;
    uint shift_4;
    int v_275;
    uint v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    bool v_284;
    bool sc_31;
    bool v_285;
    bool v_286;
    bool sc_32;
    uint v_287;
    bool v_288;
    bool sc_33;
    uint v_289;
    uint m_8;
    bool v_290;
    int v_291;
    int e_10;
    uint m_9;
    bool v_292;
    bool sc_34;
    bool v_293;
    float v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    uint v_301;
    float v_302;
    float v_303;
    float v_304;
    float v_305;
    float v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    bool v_313;
    bool sc_35;
    bool v_314;
    bool sc_36;
    bool v_315;
    bool sc_37;
    bool v_316;
    float v_317;
    float DivExact_ret_5;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint q_10;
    uint r_10;
    uint i_5;
    bool v_322;
    uint v_323;
    bool v_324;
    uint v_325;
    uint v_326;
    uint q_11;
    uint r_11;
    uint v_327;
    uint v_328;
    int v_329;
    int v_330;
    int v_331;
    int v_332;
    bool v_333;
    int e_11;
    uint shift_5;
    int v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    bool v_343;
    bool sc_38;
    bool v_344;
    bool v_345;
    bool sc_39;
    uint v_346;
    bool v_347;
    bool sc_40;
    uint v_348;
    uint m_10;
    bool v_349;
    int v_350;
    int e_12;
    uint m_11;
    bool v_351;
    bool sc_41;
    bool v_352;
    float v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    uint v_360;
    float v_361;
    float v_362;
    float v_363;
    uint v_364;
    float v_365;
    float v_366;
    float v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    bool v_374;
    bool sc_42;
    bool v_375;
    bool sc_43;
    bool v_376;
    bool sc_44;
    bool v_377;
    float v_378;
    float DivExact_ret_6;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    uint q_12;
    uint r_12;
    uint i_6;
    bool v_383;
    uint v_384;
    bool v_385;
    uint v_386;
    uint v_387;
    uint q_13;
    uint r_13;
    uint v_388;
    uint v_389;
    int v_390;
    int v_391;
    int v_392;
    int v_393;
    bool v_394;
    int e_13;
    uint shift_6;
    int v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    uint v_399;
    uint v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    bool v_404;
    bool sc_45;
    bool v_405;
    bool v_406;
    bool sc_46;
    uint v_407;
    bool v_408;
    bool sc_47;
    uint v_409;
    uint m_12;
    bool v_410;
    int v_411;
    int e_14;
    uint m_13;
    bool v_412;
    bool sc_48;
    bool v_413;
    float v_414;
    uint v_415;
    uint v_416;
    uint v_417;
    uint v_418;
    uint v_419;
    uint v_420;
    uint v_421;
    float v_422;
    float v_423;
    float SourceCoord_ret_1;
    bool v_424;
    bool v_425;
    float v_426;
    uint v_427;
    uint v_428;
    uint v_429;
    uint v_430;
    uint v_431;
    uint v_432;
    bool v_433;
    bool sc_49;
    bool v_434;
    bool sc_50;
    bool v_435;
    bool sc_51;
    bool v_436;
    float v_437;
    float DivExact_ret_7;
    uint v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    uint q_14;
    uint r_14;
    uint i_7;
    bool v_442;
    uint v_443;
    bool v_444;
    uint v_445;
    uint v_446;
    uint q_15;
    uint r_15;
    uint v_447;
    uint v_448;
    int v_449;
    int v_450;
    int v_451;
    int v_452;
    bool v_453;
    int e_15;
    uint shift_7;
    int v_454;
    uint v_455;
    uint v_456;
    uint v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    bool v_463;
    bool sc_52;
    bool v_464;
    bool v_465;
    bool sc_53;
    uint v_466;
    bool v_467;
    bool sc_54;
    uint v_468;
    uint m_14;
    bool v_469;
    int v_470;
    int e_16;
    uint m_15;
    bool v_471;
    bool sc_55;
    bool v_472;
    float v_473;
    uint v_474;
    uint v_475;
    uint v_476;
    uint v_477;
    uint v_478;
    uint v_479;
    uint v_480;
    float v_481;
    float v_482;
    bool v_483;
    bool v_484;
    float v_485;
    float v_486;
    float v_487;
    float v_488;
    float v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    uint v_493;
    uint v_494;
    uint v_495;
    bool v_496;
    bool sc_56;
    bool v_497;
    bool sc_57;
    bool v_498;
    bool sc_58;
    bool v_499;
    float v_500;
    float DivExact_ret_8;
    uint v_501;
    uint v_502;
    uint v_503;
    uint v_504;
    uint q_16;
    uint r_16;
    uint i_8;
    bool v_505;
    uint v_506;
    bool v_507;
    uint v_508;
    uint v_509;
    uint q_17;
    uint r_17;
    uint v_510;
    uint v_511;
    int v_512;
    int v_513;
    int v_514;
    int v_515;
    bool v_516;
    int e_17;
    uint shift_8;
    int v_517;
    uint v_518;
    uint v_519;
    uint v_520;
    uint v_521;
    uint v_522;
    uint v_523;
    uint v_524;
    uint v_525;
    bool v_526;
    bool sc_59;
    bool v_527;
    bool v_528;
    bool sc_60;
    uint v_529;
    bool v_530;
    bool sc_61;
    uint v_531;
    uint m_16;
    bool v_532;
    int v_533;
    int e_18;
    uint m_17;
    bool v_534;
    bool sc_62;
    bool v_535;
    float v_536;
    uint v_537;
    uint v_538;
    uint v_539;
    uint v_540;
    uint v_541;
    uint v_542;
    uint v_543;
    float v_544;
    bool v_545;
    uint v_546;
    uint v_547;
    uint v_548;
    uint v_549;
    uint v_550;
    uint v_551;
    bool v_552;
    bool sc_63;
    bool v_553;
    bool sc_64;
    bool v_554;
    bool sc_65;
    bool v_555;
    float v_556;
    float DivExact_ret_9;
    uint v_557;
    uint v_558;
    uint v_559;
    uint v_560;
    uint q_18;
    uint r_18;
    uint i_9;
    bool v_561;
    uint v_562;
    bool v_563;
    uint v_564;
    uint v_565;
    uint q_19;
    uint r_19;
    uint v_566;
    uint v_567;
    int v_568;
    int v_569;
    int v_570;
    int v_571;
    bool v_572;
    int e_19;
    uint shift_9;
    int v_573;
    uint v_574;
    uint v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    uint v_580;
    uint v_581;
    bool v_582;
    bool sc_66;
    bool v_583;
    bool v_584;
    bool sc_67;
    uint v_585;
    bool v_586;
    bool sc_68;
    uint v_587;
    uint m_18;
    bool v_588;
    int v_589;
    int e_20;
    uint m_19;
    bool v_590;
    bool sc_69;
    bool v_591;
    float v_592;
    uint v_593;
    uint v_594;
    uint v_595;
    uint v_596;
    uint v_597;
    uint v_598;
    uint v_599;
    float v_600;
    float v_601;
    float v_602;
    float v_603;
    uint v_604;
    uint v_605;
    uint v_606;
    uint v_607;
    uint v_608;
    uint v_609;
    bool v_610;
    bool sc_70;
    bool v_611;
    bool sc_71;
    bool v_612;
    bool sc_72;
    bool v_613;
    float v_614;
    float DivExact_ret_10;
    uint v_615;
    uint v_616;
    uint v_617;
    uint v_618;
    uint q_20;
    uint r_20;
    uint i_10;
    bool v_619;
    uint v_620;
    bool v_621;
    uint v_622;
    uint v_623;
    uint q_21;
    uint r_21;
    uint v_624;
    uint v_625;
    int v_626;
    int v_627;
    int v_628;
    int v_629;
    bool v_630;
    int e_21;
    uint shift_10;
    int v_631;
    uint v_632;
    uint v_633;
    uint v_634;
    uint v_635;
    uint v_636;
    uint v_637;
    uint v_638;
    uint v_639;
    bool v_640;
    bool sc_73;
    bool v_641;
    bool v_642;
    bool sc_74;
    uint v_643;
    bool v_644;
    bool sc_75;
    uint v_645;
    uint m_20;
    bool v_646;
    int v_647;
    int e_22;
    uint m_21;
    bool v_648;
    bool sc_76;
    bool v_649;
    float v_650;
    uint v_651;
    uint v_652;
    uint v_653;
    uint v_654;
    uint v_655;
    uint v_656;
    uint v_657;
    float v_658;
    float v_659;
    float v_660;
    float v_661;
    float v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    uint v_667;
    uint v_668;
    bool v_669;
    bool sc_77;
    bool v_670;
    bool sc_78;
    bool v_671;
    bool sc_79;
    bool v_672;
    float v_673;
    float DivExact_ret_11;
    uint v_674;
    uint v_675;
    uint v_676;
    uint v_677;
    uint q_22;
    uint r_22;
    uint i_11;
    bool v_678;
    uint v_679;
    bool v_680;
    uint v_681;
    uint v_682;
    uint q_23;
    uint r_23;
    uint v_683;
    uint v_684;
    int v_685;
    int v_686;
    int v_687;
    int v_688;
    bool v_689;
    int e_23;
    uint shift_11;
    int v_690;
    uint v_691;
    uint v_692;
    uint v_693;
    uint v_694;
    uint v_695;
    uint v_696;
    uint v_697;
    uint v_698;
    bool v_699;
    bool sc_80;
    bool v_700;
    bool v_701;
    bool sc_81;
    uint v_702;
    bool v_703;
    bool sc_82;
    uint v_704;
    uint m_22;
    bool v_705;
    int v_706;
    int e_24;
    uint m_23;
    bool v_707;
    bool sc_83;
    bool v_708;
    float v_709;
    uint v_710;
    uint v_711;
    uint v_712;
    uint v_713;
    uint v_714;
    uint v_715;
    uint v_716;
    float v_717;
    float v_718;
    float v_719;
    uint v_720;
    bool v_721;
    float v_722;
    uint v_723;
    bool v_724;
    float v_725;
    bool v_726;
    float cond;
    float v_727;
    float v_728;
    float i_12;
    bool v_729;
    float v_730;
    float v_731;
    float i_13;
    bool v_732;
    float i_14;
    float v_733;
    bool v_734;
    bool v_735;
    uint NearestIndex_ret;
    uint v_736;
    float v_737;
    bool v_738;
    uint v_739;
    float v_740;
    float v_741;
    bool v_742;
    float cond_1;
    float v_743;
    float v_744;
    float i_15;
    bool v_745;
    float v_746;
    float v_747;
    float i_16;
    bool v_748;
    float i_17;
    float v_749;
    bool v_750;
    bool v_751;
    uint NearestIndex_ret_1;
    uint v_752;
    float v_753;
    bool v_754;
    uint v_755;
    uint v_756;
    bool v_757;
    bool sc_84;
    bool v_758;
    uint TSize_ret;
    bool v_759;
    bool sc_85;
    bool v_760;
    bool v_761;
    uint v_762;
    uint v_763;
    uint v_764;
    uint v_765;
    uint v_766;
    uint v_767;
    bool v_768;
    uint v_769;
    uint v_770;
    uint v_771;
    uint LoadBits_ret;
    bool v_772;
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
    float v_791;
    uint v_792;
    float v_793;
    float v_794;
    uint v_795;
    uint v_796;
    bool v_797;
    uint v_798;
    bool v_799;
    bool sc_86;
    float xc;
    float v_800;
    uint v_801;
    uint v_802;
    uint v_803;
    float v_804;
    float v_805;
    uint v_806;
    float v_807;
    float v_808;
    uint v_809;
    uint v_810;
    bool v_811;
    uint v_812;
    bool v_813;
    bool sc_87;
    float xc_1;
    float v_814;
    uint v_815;
    uint v_816;
    uint v_817;
    float v_818;
    bool v_819;
    uint v_820;
    uint v_821;
    uint v_822;
    uint v_823;
    uint v_824;
    uint v_825;
    uint v_826;
    bool v_827;
    bool sc_88;
    bool v_828;
    uint TSize_ret_1;
    bool v_829;
    bool sc_89;
    bool v_830;
    bool v_831;
    bool v_832;
    uint v_833;
    uint v_834;
    uint v_835;
    uint LoadBits_ret_1;
    bool v_836;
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
    uint v_847;
    uint v_848;
    uint v_849;
    uint v_850;
    uint v_851;
    uint v_852;
    uint v_853;
    uint v_854;
    uint v_855;
    uint v_856;
    uint v_857;
    uint v_858;
    uint v_859;
    bool v_860;
    uint v_861;
    uint v_862;
    uint v_863;
    float v_864;
    float HalfToFloat_ret;
    bool v_865;
    bool v_866;
    float v_867;
    float v_868;
    float v_869;
    uint v_870;
    uint v_871;
    float v_872;
    uint v_873;
    uint v_874;
    uint v_875;
    uint v_876;
    uint v_877;
    float v_878;
    float BitsToFloat_ret;
    bool v_879;
    uint v_880;
    float v_881;
    float v_882;
    uint v_883;
    bool sc_90;
    bool v_884;
    uint TSize_ret_2;
    bool v_885;
    bool sc_91;
    bool v_886;
    bool v_887;
    bool v_888;
    uint v_889;
    uint v_890;
    uint v_891;
    uint LoadBits_ret_2;
    bool v_892;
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
    uint v_904;
    uint v_905;
    uint v_906;
    uint v_907;
    uint v_908;
    uint v_909;
    uint v_910;
    uint v_911;
    uint v_912;
    uint v_913;
    uint v_914;
    uint v_915;
    bool v_916;
    uint v_917;
    uint v_918;
    uint v_919;
    float v_920;
    float HalfToFloat_ret_1;
    bool v_921;
    bool v_922;
    float v_923;
    float v_924;
    float v_925;
    uint v_926;
    uint v_927;
    float v_928;
    uint v_929;
    uint v_930;
    uint v_931;
    uint v_932;
    uint v_933;
    float v_934;
    float BitsToFloat_ret_1;
    bool v_935;
    uint v_936;
    float v_937;
    float v_938;
    float v_939;
    bool v_940;
    uint v_941;
    uint v_942;
    bool v_943;
    float WTap_ret;
    float v_944;
    float ra;
    bool v_945;
    uint v_946;
    uint v_947;
    bool v_948;
    float WTap_ret_1;
    float v_949;
    float rb;
    uint v_950;
    uint v_951;
    uint v_952;
    bool v_953;
    uint v_954;
    bool v_955;
    bool sc_92;
    uint v_956;
    bool v_957;
    bool sc_93;
    bool sc_94;
    uint v_958;
    bool v_959;
    bool sc_95;
    float WSum_ret;
    bool sc_96;
    bool v_960;
    float cond_2;
    float cond_3;
    float v_961;
    float res;
    bool v_962;
    uint v_963;
    uint v_964;
    uint v_965;
    uint v_966;
    uint v_967;
    uint v_968;
    uint v_969;
    bool v_970;
    bool sc_97;
    bool v_971;
    uint TSize_ret_3;
    bool v_972;
    bool sc_98;
    bool v_973;
    bool v_974;
    bool v_975;
    uint v_976;
    uint v_977;
    uint v_978;
    uint LoadBits_ret_3;
    bool v_979;
    uint v_980;
    uint v_981;
    uint v_982;
    uint v_983;
    uint v_984;
    uint v_985;
    uint v_986;
    uint v_987;
    uint v_988;
    uint v_989;
    uint v_990;
    uint v_991;
    uint v_992;
    uint v_993;
    uint v_994;
    uint v_995;
    uint v_996;
    uint v_997;
    uint v_998;
    uint v_999;
    uint v_1000;
    uint v_1001;
    uint v_1002;
    bool v_1003;
    uint v_1004;
    uint v_1005;
    uint v_1006;
    float v_1007;
    float HalfToFloat_ret_2;
    bool v_1008;
    bool v_1009;
    float v_1010;
    float v_1011;
    float v_1012;
    uint v_1013;
    uint v_1014;
    float v_1015;
    uint v_1016;
    uint v_1017;
    uint v_1018;
    uint v_1019;
    uint v_1020;
    float v_1021;
    float BitsToFloat_ret_2;
    bool v_1022;
    uint v_1023;
    float v_1024;
    float v_1025;
    uint v_1026;
    bool sc_99;
    bool v_1027;
    uint TSize_ret_4;
    bool v_1028;
    bool sc_100;
    bool v_1029;
    bool v_1030;
    bool v_1031;
    uint v_1032;
    uint v_1033;
    uint v_1034;
    uint LoadBits_ret_4;
    bool v_1035;
    uint v_1036;
    uint v_1037;
    uint v_1038;
    uint v_1039;
    uint v_1040;
    uint v_1041;
    uint v_1042;
    uint v_1043;
    uint v_1044;
    uint v_1045;
    uint v_1046;
    uint v_1047;
    uint v_1048;
    uint v_1049;
    uint v_1050;
    uint v_1051;
    uint v_1052;
    uint v_1053;
    uint v_1054;
    uint v_1055;
    uint v_1056;
    uint v_1057;
    uint v_1058;
    bool v_1059;
    uint v_1060;
    uint v_1061;
    uint v_1062;
    float v_1063;
    float HalfToFloat_ret_3;
    bool v_1064;
    bool v_1065;
    float v_1066;
    float v_1067;
    float v_1068;
    uint v_1069;
    uint v_1070;
    float v_1071;
    uint v_1072;
    uint v_1073;
    uint v_1074;
    uint v_1075;
    uint v_1076;
    float v_1077;
    float BitsToFloat_ret_3;
    bool v_1078;
    uint v_1079;
    float v_1080;
    float v_1081;
    float v_1082;
    bool v_1083;
    uint v_1084;
    uint v_1085;
    bool v_1086;
    float WTap_ret_2;
    float v_1087;
    float ra_1;
    bool v_1088;
    uint v_1089;
    uint v_1090;
    bool v_1091;
    float WTap_ret_3;
    float v_1092;
    float rb_1;
    uint v_1093;
    uint v_1094;
    uint v_1095;
    bool v_1096;
    uint v_1097;
    bool v_1098;
    bool sc_101;
    uint v_1099;
    bool v_1100;
    bool sc_102;
    bool sc_103;
    uint v_1101;
    bool v_1102;
    bool sc_104;
    float WSum_ret_1;
    bool sc_105;
    bool v_1103;
    float cond_4;
    float cond_5;
    float v_1104;
    float res_1;
    uint v_1105;
    uint v_1106;
    uint v_1107;
    uint v_1108;
    uint v_1109;
    uint v_1110;
    uint v_1111;
    bool v_1112;
    bool sc_106;
    bool v_1113;
    uint TSize_ret_5;
    bool v_1114;
    bool sc_107;
    bool v_1115;
    bool v_1116;
    bool v_1117;
    uint v_1118;
    uint v_1119;
    uint v_1120;
    uint LoadBits_ret_5;
    bool v_1121;
    uint v_1122;
    uint v_1123;
    uint v_1124;
    uint v_1125;
    uint v_1126;
    uint v_1127;
    uint v_1128;
    uint v_1129;
    uint v_1130;
    uint v_1131;
    uint v_1132;
    uint v_1133;
    uint v_1134;
    uint v_1135;
    uint v_1136;
    uint v_1137;
    uint v_1138;
    uint v_1139;
    uint v_1140;
    uint v_1141;
    uint v_1142;
    uint v_1143;
    uint v_1144;
    bool v_1145;
    uint v_1146;
    uint v_1147;
    uint v_1148;
    float v_1149;
    float HalfToFloat_ret_4;
    bool v_1150;
    bool v_1151;
    float v_1152;
    float v_1153;
    float v_1154;
    uint v_1155;
    uint v_1156;
    float v_1157;
    uint v_1158;
    uint v_1159;
    uint v_1160;
    uint v_1161;
    uint v_1162;
    float v_1163;
    float BitsToFloat_ret_4;
    bool v_1164;
    uint v_1165;
    float v_1166;
    float v_1167;
    uint v_1168;
    bool sc_108;
    bool v_1169;
    uint TSize_ret_6;
    bool v_1170;
    bool sc_109;
    bool v_1171;
    bool v_1172;
    bool v_1173;
    uint v_1174;
    uint v_1175;
    uint v_1176;
    uint LoadBits_ret_6;
    bool v_1177;
    uint v_1178;
    uint v_1179;
    uint v_1180;
    uint v_1181;
    uint v_1182;
    uint v_1183;
    uint v_1184;
    uint v_1185;
    uint v_1186;
    uint v_1187;
    uint v_1188;
    uint v_1189;
    uint v_1190;
    uint v_1191;
    uint v_1192;
    uint v_1193;
    uint v_1194;
    uint v_1195;
    uint v_1196;
    uint v_1197;
    uint v_1198;
    uint v_1199;
    uint v_1200;
    bool v_1201;
    uint v_1202;
    uint v_1203;
    uint v_1204;
    float v_1205;
    float HalfToFloat_ret_5;
    bool v_1206;
    bool v_1207;
    float v_1208;
    float v_1209;
    float v_1210;
    uint v_1211;
    uint v_1212;
    float v_1213;
    uint v_1214;
    uint v_1215;
    uint v_1216;
    uint v_1217;
    uint v_1218;
    float v_1219;
    float BitsToFloat_ret_5;
    bool v_1220;
    uint v_1221;
    float v_1222;
    float v_1223;
    float v_1224;
    bool v_1225;
    uint v_1226;
    uint v_1227;
    bool v_1228;
    float WTap_ret_4;
    float v_1229;
    float ra_2;
    bool v_1230;
    uint v_1231;
    uint v_1232;
    bool v_1233;
    float WTap_ret_5;
    float v_1234;
    float rb_2;
    uint v_1235;
    uint v_1236;
    uint v_1237;
    bool v_1238;
    uint v_1239;
    bool v_1240;
    bool sc_110;
    uint v_1241;
    bool v_1242;
    bool sc_111;
    bool sc_112;
    uint v_1243;
    bool v_1244;
    bool sc_113;
    float WSum_ret_2;
    bool sc_114;
    bool v_1245;
    float cond_6;
    float cond_7;
    float v_1246;
    uint v_1247;
    uint v_1248;
    uint v_1249;
    uint v_1250;
    bool sc_115;
    bool v_1251;
    uint TSize_ret_7;
    bool v_1252;
    bool sc_116;
    bool v_1253;
    bool v_1254;
    bool v_1255;
    uint v_1256;
    uint v_1257;
    uint v_1258;
    uint LoadBits_ret_7;
    bool v_1259;
    uint v_1260;
    uint v_1261;
    uint v_1262;
    uint v_1263;
    uint v_1264;
    uint v_1265;
    uint v_1266;
    uint v_1267;
    uint v_1268;
    uint v_1269;
    uint v_1270;
    uint v_1271;
    uint v_1272;
    uint v_1273;
    uint v_1274;
    uint v_1275;
    uint v_1276;
    uint v_1277;
    uint v_1278;
    uint v_1279;
    uint v_1280;
    uint v_1281;
    uint v_1282;
    bool v_1283;
    uint v_1284;
    uint v_1285;
    uint v_1286;
    float v_1287;
    float HalfToFloat_ret_6;
    bool v_1288;
    bool v_1289;
    float v_1290;
    float v_1291;
    float v_1292;
    uint v_1293;
    uint v_1294;
    float v_1295;
    uint v_1296;
    uint v_1297;
    uint v_1298;
    uint v_1299;
    uint v_1300;
    float v_1301;
    float BitsToFloat_ret_6;
    bool v_1302;
    uint v_1303;
    float v_1304;
    float v_1305;
    uint v_1306;
    bool sc_117;
    bool v_1307;
    uint TSize_ret_8;
    bool v_1308;
    bool sc_118;
    bool v_1309;
    bool v_1310;
    bool v_1311;
    uint v_1312;
    uint v_1313;
    uint v_1314;
    uint LoadBits_ret_8;
    bool v_1315;
    uint v_1316;
    uint v_1317;
    uint v_1318;
    uint v_1319;
    uint v_1320;
    uint v_1321;
    uint v_1322;
    uint v_1323;
    uint v_1324;
    uint v_1325;
    uint v_1326;
    uint v_1327;
    uint v_1328;
    uint v_1329;
    uint v_1330;
    uint v_1331;
    uint v_1332;
    uint v_1333;
    uint v_1334;
    uint v_1335;
    uint v_1336;
    uint v_1337;
    uint v_1338;
    bool v_1339;
    uint v_1340;
    uint v_1341;
    uint v_1342;
    float v_1343;
    float HalfToFloat_ret_7;
    bool v_1344;
    bool v_1345;
    float v_1346;
    float v_1347;
    float v_1348;
    uint v_1349;
    uint v_1350;
    float v_1351;
    uint v_1352;
    uint v_1353;
    uint v_1354;
    uint v_1355;
    uint v_1356;
    float v_1357;
    float BitsToFloat_ret_7;
    bool v_1358;
    uint v_1359;
    float v_1360;
    float v_1361;
    uint v_1362;
    uint v_1363;
    bool v_1364;
    float WTap_ret_6;
    float v_1365;
    float ra_3;
    uint v_1366;
    uint v_1367;
    bool v_1368;
    float WTap_ret_7;
    float v_1369;
    float rb_3;
    uint v_1370;
    uint v_1371;
    uint v_1372;
    bool v_1373;
    uint v_1374;
    bool v_1375;
    bool sc_119;
    uint v_1376;
    bool v_1377;
    bool sc_120;
    bool sc_121;
    uint v_1378;
    bool v_1379;
    bool sc_122;
    float WSum_ret_3;
    bool sc_123;
    bool v_1380;
    float cond_8;
    float cond_9;
    float v_1381;
    float v_1382;
    uint v_1383;
    uint v_1384;
    bool v_1385;
    float WTap_ret_8;
    float v_1386;
    uint v_1387;
    uint v_1388;
    bool v_1389;
    float WTap_ret_9;
    float v_1390;
    uint v_1391;
    uint v_1392;
    uint v_1393;
    bool v_1394;
    uint v_1395;
    bool v_1396;
    bool sc_124;
    uint v_1397;
    bool v_1398;
    bool sc_125;
    bool sc_126;
    uint v_1399;
    bool v_1400;
    bool sc_127;
    float WSum_ret_4;
    bool sc_128;
    bool v_1401;
    float cond_10;
    float cond_11;
    float v_1402;
    uint v_1403;
    bool v_1404;
    uint v_1405;
    uint v_1406;
    uint v_1407;
    uint v_1408;
    bool v_1409;
    uint v_1410;
    uint FloatToHalf_ret;
    bool v_1411;
    uint v_1412;
    bool v_1413;
    uint v_1414;
    bool v_1415;
    uint v_1416;
    uint v_1417;
    uint v_1418;
    uint v_1419;
    uint v_1420;
    uint v_1421;
    uint v_1422;
    uint v_1423;
    uint v_1424;
    uint v_1425;
    uint v_1426;
    bool v_1427;
    bool sc_129;
    bool v_1428;
    uint v_1429;
    bool v_1430;
    bool sc_130;
    uint v_1431;
    uint q_24;
    uint v_1432;
    uint v_1433;
    uint v_1434;
    uint v_1435;
    uint v_1436;
    uint v_1437;
    uint v_1438;
    bool v_1439;
    bool sc_131;
    bool v_1440;
    uint v_1441;
    bool v_1442;
    bool sc_132;
    uint v_1443;
    uint q_25;
    uint v_1444;
    uint FloatToBits_ret;
    bool v_1445;
    uint v_1446;
    uint v_1447;
    bool v_1448;
    uint v_1449;
    bool v_1450;
    bool sc_133;
    uint v_1451;
    uint v_1452;
    uint v_1453;
    uint FloatToBF16_ret;
    uint v_1454;
    uint v_1455;
    uint v_1456;
    uint v_1457;
    uint v_1458;
    uint v_1459;
    v = rp.ow;
    v_1 = e % v;
    v_2 = e / v;
    v_3 = rp.oh;
    v_4 = v_2 % v_3;
    v_5 = v_2 / v_3;
    v_6 = rp.h;
    v_7 = rp.sh;
    while (true) {
        v_8 = float(v_4);
        v_9 = rp.coord;
        v_10 = v_9 == 0u;
        if (v_10) {
            v_11 = v_8 + 0.5f;
            while (true) {
                v_12 = as_type<uint>(v_11);
                v_13 = as_type<uint>(v_7);
                v_14 = v_12 >> 23u;
                v_15 = v_14 & 255u;
                v_16 = v_13 >> 23u;
                v_17 = v_16 & 255u;
                v_18 = v_15 == 0u;
                if (v_18) {
                    sc = v_18;
                } else {
                    v_19 = v_15 == 255u;
                    sc = v_19;
                }
                if (sc) {
                    sc_1 = sc;
                } else {
                    v_20 = v_17 == 0u;
                    sc_1 = v_20;
                }
                if (sc_1) {
                    sc_2 = sc_1;
                } else {
                    v_21 = v_17 == 255u;
                    sc_2 = v_21;
                }
                if (sc_2) {
                    v_22 = v_11 / v_7;
                    DivExact_ret = v_22;
                    break;
                }
                v_23 = v_12 & 8388607u;
                v_24 = v_23 | 8388608u;
                v_25 = v_13 & 8388607u;
                v_26 = v_25 | 8388608u;
                q = 0u;
                r = v_24;
                i = 0u;
                while (true) {
                    v_27 = i < 27u;
                    if (!(v_27)) {
                        break;
                    }
                    v_28 = q << 1u;
                    v_29 = r >= v_26;
                    if (v_29) {
                        v_30 = v_28 | 1u;
                        v_31 = r - v_26;
                        q_1 = v_30;
                        r_1 = v_31;
                    } else {
                        q_1 = v_28;
                        r_1 = r;
                    }
                    v_32 = r_1 << 1u;
                    v_33 = i + 1u;
                    q = q_1;
                    r = v_32;
                    i = v_33;
                }
                v_34 = int(v_15);
                v_35 = int(v_17);
                v_36 = v_34 - v_35;
                v_37 = v_36 + 127;
                v_38 = q >= 67108864u;
                if (v_38) {
                    e_1 = v_37;
                    shift = 3u;
                } else {
                    v_39 = v_37 - 1;
                    e_1 = v_39;
                    shift = 2u;
                }
                v_40 = shift & 31u;
                v_41 = q >> ((v_40 & 31u));
                v_42 = 1u << ((v_40 & 31u));
                v_43 = v_42 - 1u;
                v_44 = q & v_43;
                v_45 = shift - 1u;
                v_46 = v_45 & 31u;
                v_47 = 1u << ((v_46 & 31u));
                v_48 = v_44 > v_47;
                if (v_48) {
                    sc_3 = v_48;
                } else {
                    v_49 = v_44 == v_47;
                    if (v_49) {
                        v_50 = r != 0u;
                        if (v_50) {
                            sc_4 = v_50;
                        } else {
                            v_51 = v_41 & 1u;
                            v_52 = v_51 != 0u;
                            sc_4 = v_52;
                        }
                        sc_5 = sc_4;
                    } else {
                        sc_5 = v_49;
                    }
                    sc_3 = sc_5;
                }
                if (sc_3) {
                    v_53 = v_41 + 1u;
                    m = v_53;
                } else {
                    m = v_41;
                }
                v_54 = m == 16777216u;
                if (v_54) {
                    v_55 = e_1 + 1;
                    e_2 = v_55;
                    m_1 = 8388608u;
                } else {
                    e_2 = e_1;
                    m_1 = m;
                }
                v_56 = e_2 <= 0;
                if (v_56) {
                    sc_6 = v_56;
                } else {
                    v_57 = e_2 >= 255;
                    sc_6 = v_57;
                }
                if (sc_6) {
                    v_58 = v_11 / v_7;
                    DivExact_ret = v_58;
                    break;
                }
                v_59 = v_12 ^ v_13;
                v_60 = v_59 & 2147483648u;
                v_61 = uint(e_2);
                v_62 = v_61 << 23u;
                v_63 = v_60 | v_62;
                v_64 = m_1 & 8388607u;
                v_65 = v_63 | v_64;
                v_66 = as_type<float>(v_65);
                DivExact_ret = v_66;
                break;
            }
            v_67 = DivExact_ret - 0.5f;
            SourceCoord_ret = v_67;
            break;
        }
        v_68 = v_9 == 1u;
        if (v_68) {
            v_69 = v_3 <= 1u;
            if (v_69) {
                SourceCoord_ret = 0.0f;
                break;
            }
            v_70 = v_8 + 0.5f;
            while (true) {
                v_71 = as_type<uint>(v_70);
                v_72 = as_type<uint>(v_7);
                v_73 = v_71 >> 23u;
                v_74 = v_73 & 255u;
                v_75 = v_72 >> 23u;
                v_76 = v_75 & 255u;
                v_77 = v_74 == 0u;
                if (v_77) {
                    sc_7 = v_77;
                } else {
                    v_78 = v_74 == 255u;
                    sc_7 = v_78;
                }
                if (sc_7) {
                    sc_8 = sc_7;
                } else {
                    v_79 = v_76 == 0u;
                    sc_8 = v_79;
                }
                if (sc_8) {
                    sc_9 = sc_8;
                } else {
                    v_80 = v_76 == 255u;
                    sc_9 = v_80;
                }
                if (sc_9) {
                    v_81 = v_70 / v_7;
                    DivExact_ret_1 = v_81;
                    break;
                }
                v_82 = v_71 & 8388607u;
                v_83 = v_82 | 8388608u;
                v_84 = v_72 & 8388607u;
                v_85 = v_84 | 8388608u;
                q_2 = 0u;
                r_2 = v_83;
                i_1 = 0u;
                while (true) {
                    v_86 = i_1 < 27u;
                    if (!(v_86)) {
                        break;
                    }
                    v_87 = q_2 << 1u;
                    v_88 = r_2 >= v_85;
                    if (v_88) {
                        v_89 = v_87 | 1u;
                        v_90 = r_2 - v_85;
                        q_3 = v_89;
                        r_3 = v_90;
                    } else {
                        q_3 = v_87;
                        r_3 = r_2;
                    }
                    v_91 = r_3 << 1u;
                    v_92 = i_1 + 1u;
                    q_2 = q_3;
                    r_2 = v_91;
                    i_1 = v_92;
                }
                v_93 = int(v_74);
                v_94 = int(v_76);
                v_95 = v_93 - v_94;
                v_96 = v_95 + 127;
                v_97 = q_2 >= 67108864u;
                if (v_97) {
                    e_3 = v_96;
                    shift_1 = 3u;
                } else {
                    v_98 = v_96 - 1;
                    e_3 = v_98;
                    shift_1 = 2u;
                }
                v_99 = shift_1 & 31u;
                v_100 = q_2 >> ((v_99 & 31u));
                v_101 = 1u << ((v_99 & 31u));
                v_102 = v_101 - 1u;
                v_103 = q_2 & v_102;
                v_104 = shift_1 - 1u;
                v_105 = v_104 & 31u;
                v_106 = 1u << ((v_105 & 31u));
                v_107 = v_103 > v_106;
                if (v_107) {
                    sc_10 = v_107;
                } else {
                    v_108 = v_103 == v_106;
                    if (v_108) {
                        v_109 = r_2 != 0u;
                        if (v_109) {
                            sc_11 = v_109;
                        } else {
                            v_110 = v_100 & 1u;
                            v_111 = v_110 != 0u;
                            sc_11 = v_111;
                        }
                        sc_12 = sc_11;
                    } else {
                        sc_12 = v_108;
                    }
                    sc_10 = sc_12;
                }
                if (sc_10) {
                    v_112 = v_100 + 1u;
                    m_2 = v_112;
                } else {
                    m_2 = v_100;
                }
                v_113 = m_2 == 16777216u;
                if (v_113) {
                    v_114 = e_3 + 1;
                    e_4 = v_114;
                    m_3 = 8388608u;
                } else {
                    e_4 = e_3;
                    m_3 = m_2;
                }
                v_115 = e_4 <= 0;
                if (v_115) {
                    sc_13 = v_115;
                } else {
                    v_116 = e_4 >= 255;
                    sc_13 = v_116;
                }
                if (sc_13) {
                    v_117 = v_70 / v_7;
                    DivExact_ret_1 = v_117;
                    break;
                }
                v_118 = v_71 ^ v_72;
                v_119 = v_118 & 2147483648u;
                v_120 = uint(e_4);
                v_121 = v_120 << 23u;
                v_122 = v_119 | v_121;
                v_123 = m_3 & 8388607u;
                v_124 = v_122 | v_123;
                v_125 = as_type<float>(v_124);
                DivExact_ret_1 = v_125;
                break;
            }
            v_126 = DivExact_ret_1 - 0.5f;
            SourceCoord_ret = v_126;
            break;
        }
        v_127 = v_9 == 2u;
        if (v_127) {
            v_128 = v_3 <= 1u;
            if (v_128) {
                SourceCoord_ret = 0.0f;
                break;
            }
            v_129 = float(v_6);
            v_130 = v_129 - 1.0f;
            v_131 = v_8 * v_130;
            v_132 = float(v_3);
            v_133 = v_132 - 1.0f;
            while (true) {
                v_134 = as_type<uint>(v_131);
                v_135 = as_type<uint>(v_133);
                v_136 = v_134 >> 23u;
                v_137 = v_136 & 255u;
                v_138 = v_135 >> 23u;
                v_139 = v_138 & 255u;
                v_140 = v_137 == 0u;
                if (v_140) {
                    sc_14 = v_140;
                } else {
                    v_141 = v_137 == 255u;
                    sc_14 = v_141;
                }
                if (sc_14) {
                    sc_15 = sc_14;
                } else {
                    v_142 = v_139 == 0u;
                    sc_15 = v_142;
                }
                if (sc_15) {
                    sc_16 = sc_15;
                } else {
                    v_143 = v_139 == 255u;
                    sc_16 = v_143;
                }
                if (sc_16) {
                    v_144 = v_131 / v_133;
                    DivExact_ret_2 = v_144;
                    break;
                }
                v_145 = v_134 & 8388607u;
                v_146 = v_145 | 8388608u;
                v_147 = v_135 & 8388607u;
                v_148 = v_147 | 8388608u;
                q_4 = 0u;
                r_4 = v_146;
                i_2 = 0u;
                while (true) {
                    v_149 = i_2 < 27u;
                    if (!(v_149)) {
                        break;
                    }
                    v_150 = q_4 << 1u;
                    v_151 = r_4 >= v_148;
                    if (v_151) {
                        v_152 = v_150 | 1u;
                        v_153 = r_4 - v_148;
                        q_5 = v_152;
                        r_5 = v_153;
                    } else {
                        q_5 = v_150;
                        r_5 = r_4;
                    }
                    v_154 = r_5 << 1u;
                    v_155 = i_2 + 1u;
                    q_4 = q_5;
                    r_4 = v_154;
                    i_2 = v_155;
                }
                v_156 = int(v_137);
                v_157 = int(v_139);
                v_158 = v_156 - v_157;
                v_159 = v_158 + 127;
                v_160 = q_4 >= 67108864u;
                if (v_160) {
                    e_5 = v_159;
                    shift_2 = 3u;
                } else {
                    v_161 = v_159 - 1;
                    e_5 = v_161;
                    shift_2 = 2u;
                }
                v_162 = shift_2 & 31u;
                v_163 = q_4 >> ((v_162 & 31u));
                v_164 = 1u << ((v_162 & 31u));
                v_165 = v_164 - 1u;
                v_166 = q_4 & v_165;
                v_167 = shift_2 - 1u;
                v_168 = v_167 & 31u;
                v_169 = 1u << ((v_168 & 31u));
                v_170 = v_166 > v_169;
                if (v_170) {
                    sc_17 = v_170;
                } else {
                    v_171 = v_166 == v_169;
                    if (v_171) {
                        v_172 = r_4 != 0u;
                        if (v_172) {
                            sc_18 = v_172;
                        } else {
                            v_173 = v_163 & 1u;
                            v_174 = v_173 != 0u;
                            sc_18 = v_174;
                        }
                        sc_19 = sc_18;
                    } else {
                        sc_19 = v_171;
                    }
                    sc_17 = sc_19;
                }
                if (sc_17) {
                    v_175 = v_163 + 1u;
                    m_4 = v_175;
                } else {
                    m_4 = v_163;
                }
                v_176 = m_4 == 16777216u;
                if (v_176) {
                    v_177 = e_5 + 1;
                    e_6 = v_177;
                    m_5 = 8388608u;
                } else {
                    e_6 = e_5;
                    m_5 = m_4;
                }
                v_178 = e_6 <= 0;
                if (v_178) {
                    sc_20 = v_178;
                } else {
                    v_179 = e_6 >= 255;
                    sc_20 = v_179;
                }
                if (sc_20) {
                    v_180 = v_131 / v_133;
                    DivExact_ret_2 = v_180;
                    break;
                }
                v_181 = v_134 ^ v_135;
                v_182 = v_181 & 2147483648u;
                v_183 = uint(e_6);
                v_184 = v_183 << 23u;
                v_185 = v_182 | v_184;
                v_186 = m_5 & 8388607u;
                v_187 = v_185 | v_186;
                v_188 = as_type<float>(v_187);
                DivExact_ret_2 = v_188;
                break;
            }
            SourceCoord_ret = DivExact_ret_2;
            break;
        }
        v_189 = v_9 == 3u;
        if (v_189) {
            while (true) {
                v_190 = as_type<uint>(v_8);
                v_191 = as_type<uint>(v_7);
                v_192 = v_190 >> 23u;
                v_193 = v_192 & 255u;
                v_194 = v_191 >> 23u;
                v_195 = v_194 & 255u;
                v_196 = v_193 == 0u;
                if (v_196) {
                    sc_21 = v_196;
                } else {
                    v_197 = v_193 == 255u;
                    sc_21 = v_197;
                }
                if (sc_21) {
                    sc_22 = sc_21;
                } else {
                    v_198 = v_195 == 0u;
                    sc_22 = v_198;
                }
                if (sc_22) {
                    sc_23 = sc_22;
                } else {
                    v_199 = v_195 == 255u;
                    sc_23 = v_199;
                }
                if (sc_23) {
                    v_200 = v_8 / v_7;
                    DivExact_ret_3 = v_200;
                    break;
                }
                v_201 = v_190 & 8388607u;
                v_202 = v_201 | 8388608u;
                v_203 = v_191 & 8388607u;
                v_204 = v_203 | 8388608u;
                q_6 = 0u;
                r_6 = v_202;
                i_3 = 0u;
                while (true) {
                    v_205 = i_3 < 27u;
                    if (!(v_205)) {
                        break;
                    }
                    v_206 = q_6 << 1u;
                    v_207 = r_6 >= v_204;
                    if (v_207) {
                        v_208 = v_206 | 1u;
                        v_209 = r_6 - v_204;
                        q_7 = v_208;
                        r_7 = v_209;
                    } else {
                        q_7 = v_206;
                        r_7 = r_6;
                    }
                    v_210 = r_7 << 1u;
                    v_211 = i_3 + 1u;
                    q_6 = q_7;
                    r_6 = v_210;
                    i_3 = v_211;
                }
                v_212 = int(v_193);
                v_213 = int(v_195);
                v_214 = v_212 - v_213;
                v_215 = v_214 + 127;
                v_216 = q_6 >= 67108864u;
                if (v_216) {
                    e_7 = v_215;
                    shift_3 = 3u;
                } else {
                    v_217 = v_215 - 1;
                    e_7 = v_217;
                    shift_3 = 2u;
                }
                v_218 = shift_3 & 31u;
                v_219 = q_6 >> ((v_218 & 31u));
                v_220 = 1u << ((v_218 & 31u));
                v_221 = v_220 - 1u;
                v_222 = q_6 & v_221;
                v_223 = shift_3 - 1u;
                v_224 = v_223 & 31u;
                v_225 = 1u << ((v_224 & 31u));
                v_226 = v_222 > v_225;
                if (v_226) {
                    sc_24 = v_226;
                } else {
                    v_227 = v_222 == v_225;
                    if (v_227) {
                        v_228 = r_6 != 0u;
                        if (v_228) {
                            sc_25 = v_228;
                        } else {
                            v_229 = v_219 & 1u;
                            v_230 = v_229 != 0u;
                            sc_25 = v_230;
                        }
                        sc_26 = sc_25;
                    } else {
                        sc_26 = v_227;
                    }
                    sc_24 = sc_26;
                }
                if (sc_24) {
                    v_231 = v_219 + 1u;
                    m_6 = v_231;
                } else {
                    m_6 = v_219;
                }
                v_232 = m_6 == 16777216u;
                if (v_232) {
                    v_233 = e_7 + 1;
                    e_8 = v_233;
                    m_7 = 8388608u;
                } else {
                    e_8 = e_7;
                    m_7 = m_6;
                }
                v_234 = e_8 <= 0;
                if (v_234) {
                    sc_27 = v_234;
                } else {
                    v_235 = e_8 >= 255;
                    sc_27 = v_235;
                }
                if (sc_27) {
                    v_236 = v_8 / v_7;
                    DivExact_ret_3 = v_236;
                    break;
                }
                v_237 = v_190 ^ v_191;
                v_238 = v_237 & 2147483648u;
                v_239 = uint(e_8);
                v_240 = v_239 << 23u;
                v_241 = v_238 | v_240;
                v_242 = m_7 & 8388607u;
                v_243 = v_241 | v_242;
                v_244 = as_type<float>(v_243);
                DivExact_ret_3 = v_244;
                break;
            }
            SourceCoord_ret = DivExact_ret_3;
            break;
        }
        v_245 = float(v_6);
        v_246 = v_7 * v_245;
        v_247 = float(v_3);
        while (true) {
            v_248 = as_type<uint>(v_247);
            v_249 = as_type<uint>(v_246);
            v_250 = v_248 >> 23u;
            v_251 = v_250 & 255u;
            v_252 = v_249 >> 23u;
            v_253 = v_252 & 255u;
            v_254 = v_251 == 0u;
            if (v_254) {
                sc_28 = v_254;
            } else {
                v_255 = v_251 == 255u;
                sc_28 = v_255;
            }
            if (sc_28) {
                sc_29 = sc_28;
            } else {
                v_256 = v_253 == 0u;
                sc_29 = v_256;
            }
            if (sc_29) {
                sc_30 = sc_29;
            } else {
                v_257 = v_253 == 255u;
                sc_30 = v_257;
            }
            if (sc_30) {
                v_258 = v_247 / v_246;
                DivExact_ret_4 = v_258;
                break;
            }
            v_259 = v_248 & 8388607u;
            v_260 = v_259 | 8388608u;
            v_261 = v_249 & 8388607u;
            v_262 = v_261 | 8388608u;
            q_8 = 0u;
            r_8 = v_260;
            i_4 = 0u;
            while (true) {
                v_263 = i_4 < 27u;
                if (!(v_263)) {
                    break;
                }
                v_264 = q_8 << 1u;
                v_265 = r_8 >= v_262;
                if (v_265) {
                    v_266 = v_264 | 1u;
                    v_267 = r_8 - v_262;
                    q_9 = v_266;
                    r_9 = v_267;
                } else {
                    q_9 = v_264;
                    r_9 = r_8;
                }
                v_268 = r_9 << 1u;
                v_269 = i_4 + 1u;
                q_8 = q_9;
                r_8 = v_268;
                i_4 = v_269;
            }
            v_270 = int(v_251);
            v_271 = int(v_253);
            v_272 = v_270 - v_271;
            v_273 = v_272 + 127;
            v_274 = q_8 >= 67108864u;
            if (v_274) {
                e_9 = v_273;
                shift_4 = 3u;
            } else {
                v_275 = v_273 - 1;
                e_9 = v_275;
                shift_4 = 2u;
            }
            v_276 = shift_4 & 31u;
            v_277 = q_8 >> ((v_276 & 31u));
            v_278 = 1u << ((v_276 & 31u));
            v_279 = v_278 - 1u;
            v_280 = q_8 & v_279;
            v_281 = shift_4 - 1u;
            v_282 = v_281 & 31u;
            v_283 = 1u << ((v_282 & 31u));
            v_284 = v_280 > v_283;
            if (v_284) {
                sc_31 = v_284;
            } else {
                v_285 = v_280 == v_283;
                if (v_285) {
                    v_286 = r_8 != 0u;
                    if (v_286) {
                        sc_32 = v_286;
                    } else {
                        v_287 = v_277 & 1u;
                        v_288 = v_287 != 0u;
                        sc_32 = v_288;
                    }
                    sc_33 = sc_32;
                } else {
                    sc_33 = v_285;
                }
                sc_31 = sc_33;
            }
            if (sc_31) {
                v_289 = v_277 + 1u;
                m_8 = v_289;
            } else {
                m_8 = v_277;
            }
            v_290 = m_8 == 16777216u;
            if (v_290) {
                v_291 = e_9 + 1;
                e_10 = v_291;
                m_9 = 8388608u;
            } else {
                e_10 = e_9;
                m_9 = m_8;
            }
            v_292 = e_10 <= 0;
            if (v_292) {
                sc_34 = v_292;
            } else {
                v_293 = e_10 >= 255;
                sc_34 = v_293;
            }
            if (sc_34) {
                v_294 = v_247 / v_246;
                DivExact_ret_4 = v_294;
                break;
            }
            v_295 = v_248 ^ v_249;
            v_296 = v_295 & 2147483648u;
            v_297 = uint(e_10);
            v_298 = v_297 << 23u;
            v_299 = v_296 | v_298;
            v_300 = m_9 & 8388607u;
            v_301 = v_299 | v_300;
            v_302 = as_type<float>(v_301);
            DivExact_ret_4 = v_302;
            break;
        }
        v_303 = precise::divide(v_245, 2.0f);
        v_304 = 1.0f - DivExact_ret_4;
        v_305 = v_303 * v_304;
        v_306 = v_8 + 0.5f;
        while (true) {
            v_307 = as_type<uint>(v_306);
            v_308 = as_type<uint>(v_7);
            v_309 = v_307 >> 23u;
            v_310 = v_309 & 255u;
            v_311 = v_308 >> 23u;
            v_312 = v_311 & 255u;
            v_313 = v_310 == 0u;
            if (v_313) {
                sc_35 = v_313;
            } else {
                v_314 = v_310 == 255u;
                sc_35 = v_314;
            }
            if (sc_35) {
                sc_36 = sc_35;
            } else {
                v_315 = v_312 == 0u;
                sc_36 = v_315;
            }
            if (sc_36) {
                sc_37 = sc_36;
            } else {
                v_316 = v_312 == 255u;
                sc_37 = v_316;
            }
            if (sc_37) {
                v_317 = v_306 / v_7;
                DivExact_ret_5 = v_317;
                break;
            }
            v_318 = v_307 & 8388607u;
            v_319 = v_318 | 8388608u;
            v_320 = v_308 & 8388607u;
            v_321 = v_320 | 8388608u;
            q_10 = 0u;
            r_10 = v_319;
            i_5 = 0u;
            while (true) {
                v_322 = i_5 < 27u;
                if (!(v_322)) {
                    break;
                }
                v_323 = q_10 << 1u;
                v_324 = r_10 >= v_321;
                if (v_324) {
                    v_325 = v_323 | 1u;
                    v_326 = r_10 - v_321;
                    q_11 = v_325;
                    r_11 = v_326;
                } else {
                    q_11 = v_323;
                    r_11 = r_10;
                }
                v_327 = r_11 << 1u;
                v_328 = i_5 + 1u;
                q_10 = q_11;
                r_10 = v_327;
                i_5 = v_328;
            }
            v_329 = int(v_310);
            v_330 = int(v_312);
            v_331 = v_329 - v_330;
            v_332 = v_331 + 127;
            v_333 = q_10 >= 67108864u;
            if (v_333) {
                e_11 = v_332;
                shift_5 = 3u;
            } else {
                v_334 = v_332 - 1;
                e_11 = v_334;
                shift_5 = 2u;
            }
            v_335 = shift_5 & 31u;
            v_336 = q_10 >> ((v_335 & 31u));
            v_337 = 1u << ((v_335 & 31u));
            v_338 = v_337 - 1u;
            v_339 = q_10 & v_338;
            v_340 = shift_5 - 1u;
            v_341 = v_340 & 31u;
            v_342 = 1u << ((v_341 & 31u));
            v_343 = v_339 > v_342;
            if (v_343) {
                sc_38 = v_343;
            } else {
                v_344 = v_339 == v_342;
                if (v_344) {
                    v_345 = r_10 != 0u;
                    if (v_345) {
                        sc_39 = v_345;
                    } else {
                        v_346 = v_336 & 1u;
                        v_347 = v_346 != 0u;
                        sc_39 = v_347;
                    }
                    sc_40 = sc_39;
                } else {
                    sc_40 = v_344;
                }
                sc_38 = sc_40;
            }
            if (sc_38) {
                v_348 = v_336 + 1u;
                m_10 = v_348;
            } else {
                m_10 = v_336;
            }
            v_349 = m_10 == 16777216u;
            if (v_349) {
                v_350 = e_11 + 1;
                e_12 = v_350;
                m_11 = 8388608u;
            } else {
                e_12 = e_11;
                m_11 = m_10;
            }
            v_351 = e_12 <= 0;
            if (v_351) {
                sc_41 = v_351;
            } else {
                v_352 = e_12 >= 255;
                sc_41 = v_352;
            }
            if (sc_41) {
                v_353 = v_306 / v_7;
                DivExact_ret_5 = v_353;
                break;
            }
            v_354 = v_307 ^ v_308;
            v_355 = v_354 & 2147483648u;
            v_356 = uint(e_12);
            v_357 = v_356 << 23u;
            v_358 = v_355 | v_357;
            v_359 = m_11 & 8388607u;
            v_360 = v_358 | v_359;
            v_361 = as_type<float>(v_360);
            DivExact_ret_5 = v_361;
            break;
        }
        v_362 = DivExact_ret_5 - 0.5f;
        v_363 = v_305 + v_362;
        SourceCoord_ret = v_363;
        break;
    }
    v_364 = rp.w;
    v_365 = rp.sw;
    while (true) {
        v_366 = float(v_1);
        if (v_10) {
            v_367 = v_366 + 0.5f;
            while (true) {
                v_368 = as_type<uint>(v_367);
                v_369 = as_type<uint>(v_365);
                v_370 = v_368 >> 23u;
                v_371 = v_370 & 255u;
                v_372 = v_369 >> 23u;
                v_373 = v_372 & 255u;
                v_374 = v_371 == 0u;
                if (v_374) {
                    sc_42 = v_374;
                } else {
                    v_375 = v_371 == 255u;
                    sc_42 = v_375;
                }
                if (sc_42) {
                    sc_43 = sc_42;
                } else {
                    v_376 = v_373 == 0u;
                    sc_43 = v_376;
                }
                if (sc_43) {
                    sc_44 = sc_43;
                } else {
                    v_377 = v_373 == 255u;
                    sc_44 = v_377;
                }
                if (sc_44) {
                    v_378 = v_367 / v_365;
                    DivExact_ret_6 = v_378;
                    break;
                }
                v_379 = v_368 & 8388607u;
                v_380 = v_379 | 8388608u;
                v_381 = v_369 & 8388607u;
                v_382 = v_381 | 8388608u;
                q_12 = 0u;
                r_12 = v_380;
                i_6 = 0u;
                while (true) {
                    v_383 = i_6 < 27u;
                    if (!(v_383)) {
                        break;
                    }
                    v_384 = q_12 << 1u;
                    v_385 = r_12 >= v_382;
                    if (v_385) {
                        v_386 = v_384 | 1u;
                        v_387 = r_12 - v_382;
                        q_13 = v_386;
                        r_13 = v_387;
                    } else {
                        q_13 = v_384;
                        r_13 = r_12;
                    }
                    v_388 = r_13 << 1u;
                    v_389 = i_6 + 1u;
                    q_12 = q_13;
                    r_12 = v_388;
                    i_6 = v_389;
                }
                v_390 = int(v_371);
                v_391 = int(v_373);
                v_392 = v_390 - v_391;
                v_393 = v_392 + 127;
                v_394 = q_12 >= 67108864u;
                if (v_394) {
                    e_13 = v_393;
                    shift_6 = 3u;
                } else {
                    v_395 = v_393 - 1;
                    e_13 = v_395;
                    shift_6 = 2u;
                }
                v_396 = shift_6 & 31u;
                v_397 = q_12 >> ((v_396 & 31u));
                v_398 = 1u << ((v_396 & 31u));
                v_399 = v_398 - 1u;
                v_400 = q_12 & v_399;
                v_401 = shift_6 - 1u;
                v_402 = v_401 & 31u;
                v_403 = 1u << ((v_402 & 31u));
                v_404 = v_400 > v_403;
                if (v_404) {
                    sc_45 = v_404;
                } else {
                    v_405 = v_400 == v_403;
                    if (v_405) {
                        v_406 = r_12 != 0u;
                        if (v_406) {
                            sc_46 = v_406;
                        } else {
                            v_407 = v_397 & 1u;
                            v_408 = v_407 != 0u;
                            sc_46 = v_408;
                        }
                        sc_47 = sc_46;
                    } else {
                        sc_47 = v_405;
                    }
                    sc_45 = sc_47;
                }
                if (sc_45) {
                    v_409 = v_397 + 1u;
                    m_12 = v_409;
                } else {
                    m_12 = v_397;
                }
                v_410 = m_12 == 16777216u;
                if (v_410) {
                    v_411 = e_13 + 1;
                    e_14 = v_411;
                    m_13 = 8388608u;
                } else {
                    e_14 = e_13;
                    m_13 = m_12;
                }
                v_412 = e_14 <= 0;
                if (v_412) {
                    sc_48 = v_412;
                } else {
                    v_413 = e_14 >= 255;
                    sc_48 = v_413;
                }
                if (sc_48) {
                    v_414 = v_367 / v_365;
                    DivExact_ret_6 = v_414;
                    break;
                }
                v_415 = v_368 ^ v_369;
                v_416 = v_415 & 2147483648u;
                v_417 = uint(e_14);
                v_418 = v_417 << 23u;
                v_419 = v_416 | v_418;
                v_420 = m_13 & 8388607u;
                v_421 = v_419 | v_420;
                v_422 = as_type<float>(v_421);
                DivExact_ret_6 = v_422;
                break;
            }
            v_423 = DivExact_ret_6 - 0.5f;
            SourceCoord_ret_1 = v_423;
            break;
        }
        v_424 = v_9 == 1u;
        if (v_424) {
            v_425 = v <= 1u;
            if (v_425) {
                SourceCoord_ret_1 = 0.0f;
                break;
            }
            v_426 = v_366 + 0.5f;
            while (true) {
                v_427 = as_type<uint>(v_426);
                v_428 = as_type<uint>(v_365);
                v_429 = v_427 >> 23u;
                v_430 = v_429 & 255u;
                v_431 = v_428 >> 23u;
                v_432 = v_431 & 255u;
                v_433 = v_430 == 0u;
                if (v_433) {
                    sc_49 = v_433;
                } else {
                    v_434 = v_430 == 255u;
                    sc_49 = v_434;
                }
                if (sc_49) {
                    sc_50 = sc_49;
                } else {
                    v_435 = v_432 == 0u;
                    sc_50 = v_435;
                }
                if (sc_50) {
                    sc_51 = sc_50;
                } else {
                    v_436 = v_432 == 255u;
                    sc_51 = v_436;
                }
                if (sc_51) {
                    v_437 = v_426 / v_365;
                    DivExact_ret_7 = v_437;
                    break;
                }
                v_438 = v_427 & 8388607u;
                v_439 = v_438 | 8388608u;
                v_440 = v_428 & 8388607u;
                v_441 = v_440 | 8388608u;
                q_14 = 0u;
                r_14 = v_439;
                i_7 = 0u;
                while (true) {
                    v_442 = i_7 < 27u;
                    if (!(v_442)) {
                        break;
                    }
                    v_443 = q_14 << 1u;
                    v_444 = r_14 >= v_441;
                    if (v_444) {
                        v_445 = v_443 | 1u;
                        v_446 = r_14 - v_441;
                        q_15 = v_445;
                        r_15 = v_446;
                    } else {
                        q_15 = v_443;
                        r_15 = r_14;
                    }
                    v_447 = r_15 << 1u;
                    v_448 = i_7 + 1u;
                    q_14 = q_15;
                    r_14 = v_447;
                    i_7 = v_448;
                }
                v_449 = int(v_430);
                v_450 = int(v_432);
                v_451 = v_449 - v_450;
                v_452 = v_451 + 127;
                v_453 = q_14 >= 67108864u;
                if (v_453) {
                    e_15 = v_452;
                    shift_7 = 3u;
                } else {
                    v_454 = v_452 - 1;
                    e_15 = v_454;
                    shift_7 = 2u;
                }
                v_455 = shift_7 & 31u;
                v_456 = q_14 >> ((v_455 & 31u));
                v_457 = 1u << ((v_455 & 31u));
                v_458 = v_457 - 1u;
                v_459 = q_14 & v_458;
                v_460 = shift_7 - 1u;
                v_461 = v_460 & 31u;
                v_462 = 1u << ((v_461 & 31u));
                v_463 = v_459 > v_462;
                if (v_463) {
                    sc_52 = v_463;
                } else {
                    v_464 = v_459 == v_462;
                    if (v_464) {
                        v_465 = r_14 != 0u;
                        if (v_465) {
                            sc_53 = v_465;
                        } else {
                            v_466 = v_456 & 1u;
                            v_467 = v_466 != 0u;
                            sc_53 = v_467;
                        }
                        sc_54 = sc_53;
                    } else {
                        sc_54 = v_464;
                    }
                    sc_52 = sc_54;
                }
                if (sc_52) {
                    v_468 = v_456 + 1u;
                    m_14 = v_468;
                } else {
                    m_14 = v_456;
                }
                v_469 = m_14 == 16777216u;
                if (v_469) {
                    v_470 = e_15 + 1;
                    e_16 = v_470;
                    m_15 = 8388608u;
                } else {
                    e_16 = e_15;
                    m_15 = m_14;
                }
                v_471 = e_16 <= 0;
                if (v_471) {
                    sc_55 = v_471;
                } else {
                    v_472 = e_16 >= 255;
                    sc_55 = v_472;
                }
                if (sc_55) {
                    v_473 = v_426 / v_365;
                    DivExact_ret_7 = v_473;
                    break;
                }
                v_474 = v_427 ^ v_428;
                v_475 = v_474 & 2147483648u;
                v_476 = uint(e_16);
                v_477 = v_476 << 23u;
                v_478 = v_475 | v_477;
                v_479 = m_15 & 8388607u;
                v_480 = v_478 | v_479;
                v_481 = as_type<float>(v_480);
                DivExact_ret_7 = v_481;
                break;
            }
            v_482 = DivExact_ret_7 - 0.5f;
            SourceCoord_ret_1 = v_482;
            break;
        }
        v_483 = v_9 == 2u;
        if (v_483) {
            v_484 = v <= 1u;
            if (v_484) {
                SourceCoord_ret_1 = 0.0f;
                break;
            }
            v_485 = float(v_364);
            v_486 = v_485 - 1.0f;
            v_487 = v_366 * v_486;
            v_488 = float(v);
            v_489 = v_488 - 1.0f;
            while (true) {
                v_490 = as_type<uint>(v_487);
                v_491 = as_type<uint>(v_489);
                v_492 = v_490 >> 23u;
                v_493 = v_492 & 255u;
                v_494 = v_491 >> 23u;
                v_495 = v_494 & 255u;
                v_496 = v_493 == 0u;
                if (v_496) {
                    sc_56 = v_496;
                } else {
                    v_497 = v_493 == 255u;
                    sc_56 = v_497;
                }
                if (sc_56) {
                    sc_57 = sc_56;
                } else {
                    v_498 = v_495 == 0u;
                    sc_57 = v_498;
                }
                if (sc_57) {
                    sc_58 = sc_57;
                } else {
                    v_499 = v_495 == 255u;
                    sc_58 = v_499;
                }
                if (sc_58) {
                    v_500 = v_487 / v_489;
                    DivExact_ret_8 = v_500;
                    break;
                }
                v_501 = v_490 & 8388607u;
                v_502 = v_501 | 8388608u;
                v_503 = v_491 & 8388607u;
                v_504 = v_503 | 8388608u;
                q_16 = 0u;
                r_16 = v_502;
                i_8 = 0u;
                while (true) {
                    v_505 = i_8 < 27u;
                    if (!(v_505)) {
                        break;
                    }
                    v_506 = q_16 << 1u;
                    v_507 = r_16 >= v_504;
                    if (v_507) {
                        v_508 = v_506 | 1u;
                        v_509 = r_16 - v_504;
                        q_17 = v_508;
                        r_17 = v_509;
                    } else {
                        q_17 = v_506;
                        r_17 = r_16;
                    }
                    v_510 = r_17 << 1u;
                    v_511 = i_8 + 1u;
                    q_16 = q_17;
                    r_16 = v_510;
                    i_8 = v_511;
                }
                v_512 = int(v_493);
                v_513 = int(v_495);
                v_514 = v_512 - v_513;
                v_515 = v_514 + 127;
                v_516 = q_16 >= 67108864u;
                if (v_516) {
                    e_17 = v_515;
                    shift_8 = 3u;
                } else {
                    v_517 = v_515 - 1;
                    e_17 = v_517;
                    shift_8 = 2u;
                }
                v_518 = shift_8 & 31u;
                v_519 = q_16 >> ((v_518 & 31u));
                v_520 = 1u << ((v_518 & 31u));
                v_521 = v_520 - 1u;
                v_522 = q_16 & v_521;
                v_523 = shift_8 - 1u;
                v_524 = v_523 & 31u;
                v_525 = 1u << ((v_524 & 31u));
                v_526 = v_522 > v_525;
                if (v_526) {
                    sc_59 = v_526;
                } else {
                    v_527 = v_522 == v_525;
                    if (v_527) {
                        v_528 = r_16 != 0u;
                        if (v_528) {
                            sc_60 = v_528;
                        } else {
                            v_529 = v_519 & 1u;
                            v_530 = v_529 != 0u;
                            sc_60 = v_530;
                        }
                        sc_61 = sc_60;
                    } else {
                        sc_61 = v_527;
                    }
                    sc_59 = sc_61;
                }
                if (sc_59) {
                    v_531 = v_519 + 1u;
                    m_16 = v_531;
                } else {
                    m_16 = v_519;
                }
                v_532 = m_16 == 16777216u;
                if (v_532) {
                    v_533 = e_17 + 1;
                    e_18 = v_533;
                    m_17 = 8388608u;
                } else {
                    e_18 = e_17;
                    m_17 = m_16;
                }
                v_534 = e_18 <= 0;
                if (v_534) {
                    sc_62 = v_534;
                } else {
                    v_535 = e_18 >= 255;
                    sc_62 = v_535;
                }
                if (sc_62) {
                    v_536 = v_487 / v_489;
                    DivExact_ret_8 = v_536;
                    break;
                }
                v_537 = v_490 ^ v_491;
                v_538 = v_537 & 2147483648u;
                v_539 = uint(e_18);
                v_540 = v_539 << 23u;
                v_541 = v_538 | v_540;
                v_542 = m_17 & 8388607u;
                v_543 = v_541 | v_542;
                v_544 = as_type<float>(v_543);
                DivExact_ret_8 = v_544;
                break;
            }
            SourceCoord_ret_1 = DivExact_ret_8;
            break;
        }
        v_545 = v_9 == 3u;
        if (v_545) {
            while (true) {
                v_546 = as_type<uint>(v_366);
                v_547 = as_type<uint>(v_365);
                v_548 = v_546 >> 23u;
                v_549 = v_548 & 255u;
                v_550 = v_547 >> 23u;
                v_551 = v_550 & 255u;
                v_552 = v_549 == 0u;
                if (v_552) {
                    sc_63 = v_552;
                } else {
                    v_553 = v_549 == 255u;
                    sc_63 = v_553;
                }
                if (sc_63) {
                    sc_64 = sc_63;
                } else {
                    v_554 = v_551 == 0u;
                    sc_64 = v_554;
                }
                if (sc_64) {
                    sc_65 = sc_64;
                } else {
                    v_555 = v_551 == 255u;
                    sc_65 = v_555;
                }
                if (sc_65) {
                    v_556 = v_366 / v_365;
                    DivExact_ret_9 = v_556;
                    break;
                }
                v_557 = v_546 & 8388607u;
                v_558 = v_557 | 8388608u;
                v_559 = v_547 & 8388607u;
                v_560 = v_559 | 8388608u;
                q_18 = 0u;
                r_18 = v_558;
                i_9 = 0u;
                while (true) {
                    v_561 = i_9 < 27u;
                    if (!(v_561)) {
                        break;
                    }
                    v_562 = q_18 << 1u;
                    v_563 = r_18 >= v_560;
                    if (v_563) {
                        v_564 = v_562 | 1u;
                        v_565 = r_18 - v_560;
                        q_19 = v_564;
                        r_19 = v_565;
                    } else {
                        q_19 = v_562;
                        r_19 = r_18;
                    }
                    v_566 = r_19 << 1u;
                    v_567 = i_9 + 1u;
                    q_18 = q_19;
                    r_18 = v_566;
                    i_9 = v_567;
                }
                v_568 = int(v_549);
                v_569 = int(v_551);
                v_570 = v_568 - v_569;
                v_571 = v_570 + 127;
                v_572 = q_18 >= 67108864u;
                if (v_572) {
                    e_19 = v_571;
                    shift_9 = 3u;
                } else {
                    v_573 = v_571 - 1;
                    e_19 = v_573;
                    shift_9 = 2u;
                }
                v_574 = shift_9 & 31u;
                v_575 = q_18 >> ((v_574 & 31u));
                v_576 = 1u << ((v_574 & 31u));
                v_577 = v_576 - 1u;
                v_578 = q_18 & v_577;
                v_579 = shift_9 - 1u;
                v_580 = v_579 & 31u;
                v_581 = 1u << ((v_580 & 31u));
                v_582 = v_578 > v_581;
                if (v_582) {
                    sc_66 = v_582;
                } else {
                    v_583 = v_578 == v_581;
                    if (v_583) {
                        v_584 = r_18 != 0u;
                        if (v_584) {
                            sc_67 = v_584;
                        } else {
                            v_585 = v_575 & 1u;
                            v_586 = v_585 != 0u;
                            sc_67 = v_586;
                        }
                        sc_68 = sc_67;
                    } else {
                        sc_68 = v_583;
                    }
                    sc_66 = sc_68;
                }
                if (sc_66) {
                    v_587 = v_575 + 1u;
                    m_18 = v_587;
                } else {
                    m_18 = v_575;
                }
                v_588 = m_18 == 16777216u;
                if (v_588) {
                    v_589 = e_19 + 1;
                    e_20 = v_589;
                    m_19 = 8388608u;
                } else {
                    e_20 = e_19;
                    m_19 = m_18;
                }
                v_590 = e_20 <= 0;
                if (v_590) {
                    sc_69 = v_590;
                } else {
                    v_591 = e_20 >= 255;
                    sc_69 = v_591;
                }
                if (sc_69) {
                    v_592 = v_366 / v_365;
                    DivExact_ret_9 = v_592;
                    break;
                }
                v_593 = v_546 ^ v_547;
                v_594 = v_593 & 2147483648u;
                v_595 = uint(e_20);
                v_596 = v_595 << 23u;
                v_597 = v_594 | v_596;
                v_598 = m_19 & 8388607u;
                v_599 = v_597 | v_598;
                v_600 = as_type<float>(v_599);
                DivExact_ret_9 = v_600;
                break;
            }
            SourceCoord_ret_1 = DivExact_ret_9;
            break;
        }
        v_601 = float(v_364);
        v_602 = v_365 * v_601;
        v_603 = float(v);
        while (true) {
            v_604 = as_type<uint>(v_603);
            v_605 = as_type<uint>(v_602);
            v_606 = v_604 >> 23u;
            v_607 = v_606 & 255u;
            v_608 = v_605 >> 23u;
            v_609 = v_608 & 255u;
            v_610 = v_607 == 0u;
            if (v_610) {
                sc_70 = v_610;
            } else {
                v_611 = v_607 == 255u;
                sc_70 = v_611;
            }
            if (sc_70) {
                sc_71 = sc_70;
            } else {
                v_612 = v_609 == 0u;
                sc_71 = v_612;
            }
            if (sc_71) {
                sc_72 = sc_71;
            } else {
                v_613 = v_609 == 255u;
                sc_72 = v_613;
            }
            if (sc_72) {
                v_614 = v_603 / v_602;
                DivExact_ret_10 = v_614;
                break;
            }
            v_615 = v_604 & 8388607u;
            v_616 = v_615 | 8388608u;
            v_617 = v_605 & 8388607u;
            v_618 = v_617 | 8388608u;
            q_20 = 0u;
            r_20 = v_616;
            i_10 = 0u;
            while (true) {
                v_619 = i_10 < 27u;
                if (!(v_619)) {
                    break;
                }
                v_620 = q_20 << 1u;
                v_621 = r_20 >= v_618;
                if (v_621) {
                    v_622 = v_620 | 1u;
                    v_623 = r_20 - v_618;
                    q_21 = v_622;
                    r_21 = v_623;
                } else {
                    q_21 = v_620;
                    r_21 = r_20;
                }
                v_624 = r_21 << 1u;
                v_625 = i_10 + 1u;
                q_20 = q_21;
                r_20 = v_624;
                i_10 = v_625;
            }
            v_626 = int(v_607);
            v_627 = int(v_609);
            v_628 = v_626 - v_627;
            v_629 = v_628 + 127;
            v_630 = q_20 >= 67108864u;
            if (v_630) {
                e_21 = v_629;
                shift_10 = 3u;
            } else {
                v_631 = v_629 - 1;
                e_21 = v_631;
                shift_10 = 2u;
            }
            v_632 = shift_10 & 31u;
            v_633 = q_20 >> ((v_632 & 31u));
            v_634 = 1u << ((v_632 & 31u));
            v_635 = v_634 - 1u;
            v_636 = q_20 & v_635;
            v_637 = shift_10 - 1u;
            v_638 = v_637 & 31u;
            v_639 = 1u << ((v_638 & 31u));
            v_640 = v_636 > v_639;
            if (v_640) {
                sc_73 = v_640;
            } else {
                v_641 = v_636 == v_639;
                if (v_641) {
                    v_642 = r_20 != 0u;
                    if (v_642) {
                        sc_74 = v_642;
                    } else {
                        v_643 = v_633 & 1u;
                        v_644 = v_643 != 0u;
                        sc_74 = v_644;
                    }
                    sc_75 = sc_74;
                } else {
                    sc_75 = v_641;
                }
                sc_73 = sc_75;
            }
            if (sc_73) {
                v_645 = v_633 + 1u;
                m_20 = v_645;
            } else {
                m_20 = v_633;
            }
            v_646 = m_20 == 16777216u;
            if (v_646) {
                v_647 = e_21 + 1;
                e_22 = v_647;
                m_21 = 8388608u;
            } else {
                e_22 = e_21;
                m_21 = m_20;
            }
            v_648 = e_22 <= 0;
            if (v_648) {
                sc_76 = v_648;
            } else {
                v_649 = e_22 >= 255;
                sc_76 = v_649;
            }
            if (sc_76) {
                v_650 = v_603 / v_602;
                DivExact_ret_10 = v_650;
                break;
            }
            v_651 = v_604 ^ v_605;
            v_652 = v_651 & 2147483648u;
            v_653 = uint(e_22);
            v_654 = v_653 << 23u;
            v_655 = v_652 | v_654;
            v_656 = m_21 & 8388607u;
            v_657 = v_655 | v_656;
            v_658 = as_type<float>(v_657);
            DivExact_ret_10 = v_658;
            break;
        }
        v_659 = precise::divide(v_601, 2.0f);
        v_660 = 1.0f - DivExact_ret_10;
        v_661 = v_659 * v_660;
        v_662 = v_366 + 0.5f;
        while (true) {
            v_663 = as_type<uint>(v_662);
            v_664 = as_type<uint>(v_365);
            v_665 = v_663 >> 23u;
            v_666 = v_665 & 255u;
            v_667 = v_664 >> 23u;
            v_668 = v_667 & 255u;
            v_669 = v_666 == 0u;
            if (v_669) {
                sc_77 = v_669;
            } else {
                v_670 = v_666 == 255u;
                sc_77 = v_670;
            }
            if (sc_77) {
                sc_78 = sc_77;
            } else {
                v_671 = v_668 == 0u;
                sc_78 = v_671;
            }
            if (sc_78) {
                sc_79 = sc_78;
            } else {
                v_672 = v_668 == 255u;
                sc_79 = v_672;
            }
            if (sc_79) {
                v_673 = v_662 / v_365;
                DivExact_ret_11 = v_673;
                break;
            }
            v_674 = v_663 & 8388607u;
            v_675 = v_674 | 8388608u;
            v_676 = v_664 & 8388607u;
            v_677 = v_676 | 8388608u;
            q_22 = 0u;
            r_22 = v_675;
            i_11 = 0u;
            while (true) {
                v_678 = i_11 < 27u;
                if (!(v_678)) {
                    break;
                }
                v_679 = q_22 << 1u;
                v_680 = r_22 >= v_677;
                if (v_680) {
                    v_681 = v_679 | 1u;
                    v_682 = r_22 - v_677;
                    q_23 = v_681;
                    r_23 = v_682;
                } else {
                    q_23 = v_679;
                    r_23 = r_22;
                }
                v_683 = r_23 << 1u;
                v_684 = i_11 + 1u;
                q_22 = q_23;
                r_22 = v_683;
                i_11 = v_684;
            }
            v_685 = int(v_666);
            v_686 = int(v_668);
            v_687 = v_685 - v_686;
            v_688 = v_687 + 127;
            v_689 = q_22 >= 67108864u;
            if (v_689) {
                e_23 = v_688;
                shift_11 = 3u;
            } else {
                v_690 = v_688 - 1;
                e_23 = v_690;
                shift_11 = 2u;
            }
            v_691 = shift_11 & 31u;
            v_692 = q_22 >> ((v_691 & 31u));
            v_693 = 1u << ((v_691 & 31u));
            v_694 = v_693 - 1u;
            v_695 = q_22 & v_694;
            v_696 = shift_11 - 1u;
            v_697 = v_696 & 31u;
            v_698 = 1u << ((v_697 & 31u));
            v_699 = v_695 > v_698;
            if (v_699) {
                sc_80 = v_699;
            } else {
                v_700 = v_695 == v_698;
                if (v_700) {
                    v_701 = r_22 != 0u;
                    if (v_701) {
                        sc_81 = v_701;
                    } else {
                        v_702 = v_692 & 1u;
                        v_703 = v_702 != 0u;
                        sc_81 = v_703;
                    }
                    sc_82 = sc_81;
                } else {
                    sc_82 = v_700;
                }
                sc_80 = sc_82;
            }
            if (sc_80) {
                v_704 = v_692 + 1u;
                m_22 = v_704;
            } else {
                m_22 = v_692;
            }
            v_705 = m_22 == 16777216u;
            if (v_705) {
                v_706 = e_23 + 1;
                e_24 = v_706;
                m_23 = 8388608u;
            } else {
                e_24 = e_23;
                m_23 = m_22;
            }
            v_707 = e_24 <= 0;
            if (v_707) {
                sc_83 = v_707;
            } else {
                v_708 = e_24 >= 255;
                sc_83 = v_708;
            }
            if (sc_83) {
                v_709 = v_662 / v_365;
                DivExact_ret_11 = v_709;
                break;
            }
            v_710 = v_663 ^ v_664;
            v_711 = v_710 & 2147483648u;
            v_712 = uint(e_24);
            v_713 = v_712 << 23u;
            v_714 = v_711 | v_713;
            v_715 = m_23 & 8388607u;
            v_716 = v_714 | v_715;
            v_717 = as_type<float>(v_716);
            DivExact_ret_11 = v_717;
            break;
        }
        v_718 = DivExact_ret_11 - 0.5f;
        v_719 = v_661 + v_718;
        SourceCoord_ret_1 = v_719;
        break;
    }
    v_720 = rp.mode;
    v_721 = v_720 == 0u;
    if (v_721) {
        while (true) {
            v_722 = floor(SourceCoord_ret);
            v_723 = rp.nearest;
            v_724 = v_723 == 0u;
            if (v_724) {
                v_725 = v_722 + 0.5f;
                v_726 = SourceCoord_ret == v_725;
                if (v_726) {
                    cond = v_722;
                } else {
                    v_727 = SourceCoord_ret + 0.5f;
                    v_728 = floor(v_727);
                    cond = v_728;
                }
                i_12 = cond;
            } else {
                v_729 = v_723 == 1u;
                if (v_729) {
                    v_730 = SourceCoord_ret + 0.5f;
                    v_731 = floor(v_730);
                    i_13 = v_731;
                } else {
                    v_732 = v_723 == 2u;
                    if (v_732) {
                        i_14 = v_722;
                    } else {
                        v_733 = ceil(SourceCoord_ret);
                        i_14 = v_733;
                    }
                    i_13 = i_14;
                }
                i_12 = i_13;
            }
            v_734 = i_12 >= 0.0f;
            v_735 = !v_734;
            if (v_735) {
                NearestIndex_ret = 0u;
                break;
            }
            v_736 = v_6 - 1u;
            v_737 = float(v_736);
            v_738 = i_12 > v_737;
            if (v_738) {
                NearestIndex_ret = v_736;
                break;
            }
            v_739 = uint(i_12);
            NearestIndex_ret = v_739;
            break;
        }
        while (true) {
            v_740 = floor(SourceCoord_ret_1);
            if (v_724) {
                v_741 = v_740 + 0.5f;
                v_742 = SourceCoord_ret_1 == v_741;
                if (v_742) {
                    cond_1 = v_740;
                } else {
                    v_743 = SourceCoord_ret_1 + 0.5f;
                    v_744 = floor(v_743);
                    cond_1 = v_744;
                }
                i_15 = cond_1;
            } else {
                v_745 = v_723 == 1u;
                if (v_745) {
                    v_746 = SourceCoord_ret_1 + 0.5f;
                    v_747 = floor(v_746);
                    i_16 = v_747;
                } else {
                    v_748 = v_723 == 2u;
                    if (v_748) {
                        i_17 = v_740;
                    } else {
                        v_749 = ceil(SourceCoord_ret_1);
                        i_17 = v_749;
                    }
                    i_16 = i_17;
                }
                i_15 = i_16;
            }
            v_750 = i_15 >= 0.0f;
            v_751 = !v_750;
            if (v_751) {
                NearestIndex_ret_1 = 0u;
                break;
            }
            v_752 = v_364 - 1u;
            v_753 = float(v_752);
            v_754 = i_15 > v_753;
            if (v_754) {
                NearestIndex_ret_1 = v_752;
                break;
            }
            v_755 = uint(i_15);
            NearestIndex_ret_1 = v_755;
            break;
        }
        v_756 = rp.t;
        while (true) {
            v_757 = v_756 == 1u;
            if (v_757) {
                sc_84 = v_757;
            } else {
                v_758 = v_756 == 2u;
                sc_84 = v_758;
            }
            if (sc_84) {
                TSize_ret = 2u;
                break;
            }
            v_759 = v_756 == 6u;
            if (v_759) {
                sc_85 = v_759;
            } else {
                v_760 = v_756 == 7u;
                sc_85 = v_760;
            }
            if (sc_85) {
                TSize_ret = 1u;
                break;
            }
            v_761 = v_756 == 5u;
            if (v_761) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_762 = rp.xoff;
        v_763 = v_5 * v_6;
        v_764 = v_763 + NearestIndex_ret;
        v_765 = v_764 * v_364;
        v_766 = v_762 + v_765;
        v_767 = v_766 + NearestIndex_ret_1;
        while (true) {
            v_768 = TSize_ret == 4u;
            if (v_768) {
                v_769 = v_767 * 4u;
                v_770 = v_769 >> 2u;
                v_771 = RX.data[v_770];
                LoadBits_ret = v_771;
                break;
            }
            v_772 = TSize_ret == 2u;
            if (v_772) {
                v_773 = v_767 >> 1u;
                v_774 = v_773 * 4u;
                v_775 = v_774 >> 2u;
                v_776 = RX.data[v_775];
                v_777 = v_767 & 1u;
                v_778 = v_777 * 16u;
                v_779 = v_778 & 31u;
                v_780 = v_776 >> ((v_779 & 31u));
                v_781 = v_780 & 65535u;
                LoadBits_ret = v_781;
                break;
            }
            v_782 = v_767 >> 2u;
            v_783 = v_782 * 4u;
            v_784 = v_783 >> 2u;
            v_785 = RX.data[v_784];
            v_786 = v_767 & 3u;
            v_787 = v_786 * 8u;
            v_788 = v_787 & 31u;
            v_789 = v_785 >> ((v_788 & 31u));
            v_790 = v_789 & 255u;
            LoadBits_ret = v_790;
            break;
        }
        return LoadBits_ret;
    }
    v_791 = max(SourceCoord_ret, 0.0f);
    v_792 = v_6 - 1u;
    v_793 = float(v_792);
    v_794 = min(v_791, v_793);
    v_795 = as_type<uint>(SourceCoord_ret);
    v_796 = v_795 & 2139095040u;
    v_797 = v_796 == 2139095040u;
    if (v_797) {
        v_798 = v_795 & 8388607u;
        v_799 = v_798 != 0u;
        sc_86 = v_799;
    } else {
        sc_86 = v_797;
    }
    if (sc_86) {
        xc = 0.0f;
    } else {
        xc = v_794;
    }
    v_800 = floor(xc);
    v_801 = uint(v_800);
    v_802 = v_801 + 1u;
    v_803 = min(v_802, v_792);
    v_804 = xc - v_800;
    v_805 = max(SourceCoord_ret_1, 0.0f);
    v_806 = v_364 - 1u;
    v_807 = float(v_806);
    v_808 = min(v_805, v_807);
    v_809 = as_type<uint>(SourceCoord_ret_1);
    v_810 = v_809 & 2139095040u;
    v_811 = v_810 == 2139095040u;
    if (v_811) {
        v_812 = v_809 & 8388607u;
        v_813 = v_812 != 0u;
        sc_87 = v_813;
    } else {
        sc_87 = v_811;
    }
    if (sc_87) {
        xc_1 = 0.0f;
    } else {
        xc_1 = v_808;
    }
    v_814 = floor(xc_1);
    v_815 = uint(v_814);
    v_816 = v_815 + 1u;
    v_817 = min(v_816, v_806);
    v_818 = xc_1 - v_814;
    v_819 = v_804 == 0.0f;
    if (v_819) {
        v_820 = rp.t;
        v_821 = rp.xoff;
        v_822 = v_5 * v_6;
        v_823 = v_822 + v_801;
        v_824 = v_823 * v_364;
        v_825 = v_821 + v_824;
        v_826 = v_825 + v_815;
        while (true) {
            v_827 = v_820 == 1u;
            if (v_827) {
                sc_88 = v_827;
            } else {
                v_828 = v_820 == 2u;
                sc_88 = v_828;
            }
            if (sc_88) {
                TSize_ret_1 = 2u;
                break;
            }
            v_829 = v_820 == 6u;
            if (v_829) {
                sc_89 = v_829;
            } else {
                v_830 = v_820 == 7u;
                sc_89 = v_830;
            }
            if (sc_89) {
                TSize_ret_1 = 1u;
                break;
            }
            v_831 = v_820 == 5u;
            if (v_831) {
                TSize_ret_1 = 8u;
                break;
            }
            TSize_ret_1 = 4u;
            break;
        }
        while (true) {
            v_832 = TSize_ret_1 == 4u;
            if (v_832) {
                v_833 = v_826 * 4u;
                v_834 = v_833 >> 2u;
                v_835 = RX.data[v_834];
                LoadBits_ret_1 = v_835;
                break;
            }
            v_836 = TSize_ret_1 == 2u;
            if (v_836) {
                v_837 = v_826 >> 1u;
                v_838 = v_837 * 4u;
                v_839 = v_838 >> 2u;
                v_840 = RX.data[v_839];
                v_841 = v_826 & 1u;
                v_842 = v_841 * 16u;
                v_843 = v_842 & 31u;
                v_844 = v_840 >> ((v_843 & 31u));
                v_845 = v_844 & 65535u;
                LoadBits_ret_1 = v_845;
                break;
            }
            v_846 = v_826 >> 2u;
            v_847 = v_846 * 4u;
            v_848 = v_847 >> 2u;
            v_849 = RX.data[v_848];
            v_850 = v_826 & 3u;
            v_851 = v_850 * 8u;
            v_852 = v_851 & 31u;
            v_853 = v_849 >> ((v_852 & 31u));
            v_854 = v_853 & 255u;
            LoadBits_ret_1 = v_854;
            break;
        }
        while (true) {
            if (v_827) {
                while (true) {
                    v_855 = LoadBits_ret_1 & 32768u;
                    v_856 = v_855 << 16u;
                    v_857 = LoadBits_ret_1 >> 10u;
                    v_858 = v_857 & 31u;
                    v_859 = LoadBits_ret_1 & 1023u;
                    v_860 = v_858 == 31u;
                    if (v_860) {
                        v_861 = v_856 | 2139095040u;
                        v_862 = v_859 << 13u;
                        v_863 = v_861 | v_862;
                        v_864 = as_type<float>(v_863);
                        HalfToFloat_ret = v_864;
                        break;
                    }
                    v_865 = v_858 == 0u;
                    if (v_865) {
                        v_866 = v_859 == 0u;
                        if (v_866) {
                            v_867 = as_type<float>(v_856);
                            HalfToFloat_ret = v_867;
                            break;
                        }
                        v_868 = float(v_859);
                        v_869 = v_868 * (5.9604645e-08f);
                        v_870 = as_type<uint>(v_869);
                        v_871 = v_870 | v_856;
                        v_872 = as_type<float>(v_871);
                        HalfToFloat_ret = v_872;
                        break;
                    }
                    v_873 = v_858 + 112u;
                    v_874 = v_873 << 23u;
                    v_875 = v_856 | v_874;
                    v_876 = v_859 << 13u;
                    v_877 = v_875 | v_876;
                    v_878 = as_type<float>(v_877);
                    HalfToFloat_ret = v_878;
                    break;
                }
                BitsToFloat_ret = HalfToFloat_ret;
                break;
            }
            v_879 = v_820 == 2u;
            if (v_879) {
                v_880 = LoadBits_ret_1 << 16u;
                v_881 = as_type<float>(v_880);
                BitsToFloat_ret = v_881;
                break;
            }
            v_882 = as_type<float>(LoadBits_ret_1);
            BitsToFloat_ret = v_882;
            break;
        }
        v_883 = v_825 + v_817;
        while (true) {
            if (v_827) {
                sc_90 = v_827;
            } else {
                v_884 = v_820 == 2u;
                sc_90 = v_884;
            }
            if (sc_90) {
                TSize_ret_2 = 2u;
                break;
            }
            v_885 = v_820 == 6u;
            if (v_885) {
                sc_91 = v_885;
            } else {
                v_886 = v_820 == 7u;
                sc_91 = v_886;
            }
            if (sc_91) {
                TSize_ret_2 = 1u;
                break;
            }
            v_887 = v_820 == 5u;
            if (v_887) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        while (true) {
            v_888 = TSize_ret_2 == 4u;
            if (v_888) {
                v_889 = v_883 * 4u;
                v_890 = v_889 >> 2u;
                v_891 = RX.data[v_890];
                LoadBits_ret_2 = v_891;
                break;
            }
            v_892 = TSize_ret_2 == 2u;
            if (v_892) {
                v_893 = v_883 >> 1u;
                v_894 = v_893 * 4u;
                v_895 = v_894 >> 2u;
                v_896 = RX.data[v_895];
                v_897 = v_883 & 1u;
                v_898 = v_897 * 16u;
                v_899 = v_898 & 31u;
                v_900 = v_896 >> ((v_899 & 31u));
                v_901 = v_900 & 65535u;
                LoadBits_ret_2 = v_901;
                break;
            }
            v_902 = v_883 >> 2u;
            v_903 = v_902 * 4u;
            v_904 = v_903 >> 2u;
            v_905 = RX.data[v_904];
            v_906 = v_883 & 3u;
            v_907 = v_906 * 8u;
            v_908 = v_907 & 31u;
            v_909 = v_905 >> ((v_908 & 31u));
            v_910 = v_909 & 255u;
            LoadBits_ret_2 = v_910;
            break;
        }
        while (true) {
            if (v_827) {
                while (true) {
                    v_911 = LoadBits_ret_2 & 32768u;
                    v_912 = v_911 << 16u;
                    v_913 = LoadBits_ret_2 >> 10u;
                    v_914 = v_913 & 31u;
                    v_915 = LoadBits_ret_2 & 1023u;
                    v_916 = v_914 == 31u;
                    if (v_916) {
                        v_917 = v_912 | 2139095040u;
                        v_918 = v_915 << 13u;
                        v_919 = v_917 | v_918;
                        v_920 = as_type<float>(v_919);
                        HalfToFloat_ret_1 = v_920;
                        break;
                    }
                    v_921 = v_914 == 0u;
                    if (v_921) {
                        v_922 = v_915 == 0u;
                        if (v_922) {
                            v_923 = as_type<float>(v_912);
                            HalfToFloat_ret_1 = v_923;
                            break;
                        }
                        v_924 = float(v_915);
                        v_925 = v_924 * (5.9604645e-08f);
                        v_926 = as_type<uint>(v_925);
                        v_927 = v_926 | v_912;
                        v_928 = as_type<float>(v_927);
                        HalfToFloat_ret_1 = v_928;
                        break;
                    }
                    v_929 = v_914 + 112u;
                    v_930 = v_929 << 23u;
                    v_931 = v_912 | v_930;
                    v_932 = v_915 << 13u;
                    v_933 = v_931 | v_932;
                    v_934 = as_type<float>(v_933);
                    HalfToFloat_ret_1 = v_934;
                    break;
                }
                BitsToFloat_ret_1 = HalfToFloat_ret_1;
                break;
            }
            v_935 = v_820 == 2u;
            if (v_935) {
                v_936 = LoadBits_ret_2 << 16u;
                v_937 = as_type<float>(v_936);
                BitsToFloat_ret_1 = v_937;
                break;
            }
            v_938 = as_type<float>(LoadBits_ret_2);
            BitsToFloat_ret_1 = v_938;
            break;
        }
        v_939 = 1.0f - v_818;
        v_940 = v_939 != 0.0f;
        if (v_940) {
            while (true) {
                v_941 = as_type<uint>(BitsToFloat_ret);
                v_942 = v_941 & 2139095040u;
                v_943 = v_942 == 2139095040u;
                if (v_943) {
                    WTap_ret = BitsToFloat_ret;
                    break;
                }
                v_944 = BitsToFloat_ret * v_939;
                WTap_ret = v_944;
                break;
            }
            ra = WTap_ret;
        } else {
            ra = 0.0f;
        }
        v_945 = v_818 != 0.0f;
        if (v_945) {
            while (true) {
                v_946 = as_type<uint>(BitsToFloat_ret_1);
                v_947 = v_946 & 2139095040u;
                v_948 = v_947 == 2139095040u;
                if (v_948) {
                    WTap_ret_1 = BitsToFloat_ret_1;
                    break;
                }
                v_949 = BitsToFloat_ret_1 * v_818;
                WTap_ret_1 = v_949;
                break;
            }
            rb = WTap_ret_1;
        } else {
            rb = 0.0f;
        }
        while (true) {
            v_950 = as_type<uint>(ra);
            v_951 = as_type<uint>(rb);
            v_952 = v_950 & 2139095040u;
            v_953 = v_952 == 2139095040u;
            v_954 = v_951 & 2139095040u;
            v_955 = v_954 == 2139095040u;
            if (v_953) {
                sc_92 = v_953;
            } else {
                sc_92 = v_955;
            }
            if (sc_92) {
                if (v_953) {
                    v_956 = v_950 & 8388607u;
                    v_957 = v_956 != 0u;
                    sc_93 = v_957;
                } else {
                    sc_93 = v_953;
                }
                if (sc_93) {
                    sc_94 = sc_93;
                } else {
                    if (v_955) {
                        v_958 = v_951 & 8388607u;
                        v_959 = v_958 != 0u;
                        sc_95 = v_959;
                    } else {
                        sc_95 = v_955;
                    }
                    sc_94 = sc_95;
                }
                if (sc_94) {
                    WSum_ret = as_type<float>(2143289344u);
                    break;
                }
                if (v_953) {
                    sc_96 = v_955;
                } else {
                    sc_96 = v_953;
                }
                if (sc_96) {
                    v_960 = v_950 == v_951;
                    if (v_960) {
                        cond_2 = ra;
                    } else {
                        cond_2 = as_type<float>(2143289344u);
                    }
                    WSum_ret = cond_2;
                    break;
                }
                if (v_953) {
                    cond_3 = ra;
                } else {
                    cond_3 = rb;
                }
                WSum_ret = cond_3;
                break;
            }
            v_961 = ra + rb;
            WSum_ret = v_961;
            break;
        }
        res = WSum_ret;
    } else {
        v_962 = v_804 == 1.0f;
        if (v_962) {
            v_963 = rp.t;
            v_964 = rp.xoff;
            v_965 = v_5 * v_6;
            v_966 = v_965 + v_803;
            v_967 = v_966 * v_364;
            v_968 = v_964 + v_967;
            v_969 = v_968 + v_815;
            while (true) {
                v_970 = v_963 == 1u;
                if (v_970) {
                    sc_97 = v_970;
                } else {
                    v_971 = v_963 == 2u;
                    sc_97 = v_971;
                }
                if (sc_97) {
                    TSize_ret_3 = 2u;
                    break;
                }
                v_972 = v_963 == 6u;
                if (v_972) {
                    sc_98 = v_972;
                } else {
                    v_973 = v_963 == 7u;
                    sc_98 = v_973;
                }
                if (sc_98) {
                    TSize_ret_3 = 1u;
                    break;
                }
                v_974 = v_963 == 5u;
                if (v_974) {
                    TSize_ret_3 = 8u;
                    break;
                }
                TSize_ret_3 = 4u;
                break;
            }
            while (true) {
                v_975 = TSize_ret_3 == 4u;
                if (v_975) {
                    v_976 = v_969 * 4u;
                    v_977 = v_976 >> 2u;
                    v_978 = RX.data[v_977];
                    LoadBits_ret_3 = v_978;
                    break;
                }
                v_979 = TSize_ret_3 == 2u;
                if (v_979) {
                    v_980 = v_969 >> 1u;
                    v_981 = v_980 * 4u;
                    v_982 = v_981 >> 2u;
                    v_983 = RX.data[v_982];
                    v_984 = v_969 & 1u;
                    v_985 = v_984 * 16u;
                    v_986 = v_985 & 31u;
                    v_987 = v_983 >> ((v_986 & 31u));
                    v_988 = v_987 & 65535u;
                    LoadBits_ret_3 = v_988;
                    break;
                }
                v_989 = v_969 >> 2u;
                v_990 = v_989 * 4u;
                v_991 = v_990 >> 2u;
                v_992 = RX.data[v_991];
                v_993 = v_969 & 3u;
                v_994 = v_993 * 8u;
                v_995 = v_994 & 31u;
                v_996 = v_992 >> ((v_995 & 31u));
                v_997 = v_996 & 255u;
                LoadBits_ret_3 = v_997;
                break;
            }
            while (true) {
                if (v_970) {
                    while (true) {
                        v_998 = LoadBits_ret_3 & 32768u;
                        v_999 = v_998 << 16u;
                        v_1000 = LoadBits_ret_3 >> 10u;
                        v_1001 = v_1000 & 31u;
                        v_1002 = LoadBits_ret_3 & 1023u;
                        v_1003 = v_1001 == 31u;
                        if (v_1003) {
                            v_1004 = v_999 | 2139095040u;
                            v_1005 = v_1002 << 13u;
                            v_1006 = v_1004 | v_1005;
                            v_1007 = as_type<float>(v_1006);
                            HalfToFloat_ret_2 = v_1007;
                            break;
                        }
                        v_1008 = v_1001 == 0u;
                        if (v_1008) {
                            v_1009 = v_1002 == 0u;
                            if (v_1009) {
                                v_1010 = as_type<float>(v_999);
                                HalfToFloat_ret_2 = v_1010;
                                break;
                            }
                            v_1011 = float(v_1002);
                            v_1012 = v_1011 * (5.9604645e-08f);
                            v_1013 = as_type<uint>(v_1012);
                            v_1014 = v_1013 | v_999;
                            v_1015 = as_type<float>(v_1014);
                            HalfToFloat_ret_2 = v_1015;
                            break;
                        }
                        v_1016 = v_1001 + 112u;
                        v_1017 = v_1016 << 23u;
                        v_1018 = v_999 | v_1017;
                        v_1019 = v_1002 << 13u;
                        v_1020 = v_1018 | v_1019;
                        v_1021 = as_type<float>(v_1020);
                        HalfToFloat_ret_2 = v_1021;
                        break;
                    }
                    BitsToFloat_ret_2 = HalfToFloat_ret_2;
                    break;
                }
                v_1022 = v_963 == 2u;
                if (v_1022) {
                    v_1023 = LoadBits_ret_3 << 16u;
                    v_1024 = as_type<float>(v_1023);
                    BitsToFloat_ret_2 = v_1024;
                    break;
                }
                v_1025 = as_type<float>(LoadBits_ret_3);
                BitsToFloat_ret_2 = v_1025;
                break;
            }
            v_1026 = v_968 + v_817;
            while (true) {
                if (v_970) {
                    sc_99 = v_970;
                } else {
                    v_1027 = v_963 == 2u;
                    sc_99 = v_1027;
                }
                if (sc_99) {
                    TSize_ret_4 = 2u;
                    break;
                }
                v_1028 = v_963 == 6u;
                if (v_1028) {
                    sc_100 = v_1028;
                } else {
                    v_1029 = v_963 == 7u;
                    sc_100 = v_1029;
                }
                if (sc_100) {
                    TSize_ret_4 = 1u;
                    break;
                }
                v_1030 = v_963 == 5u;
                if (v_1030) {
                    TSize_ret_4 = 8u;
                    break;
                }
                TSize_ret_4 = 4u;
                break;
            }
            while (true) {
                v_1031 = TSize_ret_4 == 4u;
                if (v_1031) {
                    v_1032 = v_1026 * 4u;
                    v_1033 = v_1032 >> 2u;
                    v_1034 = RX.data[v_1033];
                    LoadBits_ret_4 = v_1034;
                    break;
                }
                v_1035 = TSize_ret_4 == 2u;
                if (v_1035) {
                    v_1036 = v_1026 >> 1u;
                    v_1037 = v_1036 * 4u;
                    v_1038 = v_1037 >> 2u;
                    v_1039 = RX.data[v_1038];
                    v_1040 = v_1026 & 1u;
                    v_1041 = v_1040 * 16u;
                    v_1042 = v_1041 & 31u;
                    v_1043 = v_1039 >> ((v_1042 & 31u));
                    v_1044 = v_1043 & 65535u;
                    LoadBits_ret_4 = v_1044;
                    break;
                }
                v_1045 = v_1026 >> 2u;
                v_1046 = v_1045 * 4u;
                v_1047 = v_1046 >> 2u;
                v_1048 = RX.data[v_1047];
                v_1049 = v_1026 & 3u;
                v_1050 = v_1049 * 8u;
                v_1051 = v_1050 & 31u;
                v_1052 = v_1048 >> ((v_1051 & 31u));
                v_1053 = v_1052 & 255u;
                LoadBits_ret_4 = v_1053;
                break;
            }
            while (true) {
                if (v_970) {
                    while (true) {
                        v_1054 = LoadBits_ret_4 & 32768u;
                        v_1055 = v_1054 << 16u;
                        v_1056 = LoadBits_ret_4 >> 10u;
                        v_1057 = v_1056 & 31u;
                        v_1058 = LoadBits_ret_4 & 1023u;
                        v_1059 = v_1057 == 31u;
                        if (v_1059) {
                            v_1060 = v_1055 | 2139095040u;
                            v_1061 = v_1058 << 13u;
                            v_1062 = v_1060 | v_1061;
                            v_1063 = as_type<float>(v_1062);
                            HalfToFloat_ret_3 = v_1063;
                            break;
                        }
                        v_1064 = v_1057 == 0u;
                        if (v_1064) {
                            v_1065 = v_1058 == 0u;
                            if (v_1065) {
                                v_1066 = as_type<float>(v_1055);
                                HalfToFloat_ret_3 = v_1066;
                                break;
                            }
                            v_1067 = float(v_1058);
                            v_1068 = v_1067 * (5.9604645e-08f);
                            v_1069 = as_type<uint>(v_1068);
                            v_1070 = v_1069 | v_1055;
                            v_1071 = as_type<float>(v_1070);
                            HalfToFloat_ret_3 = v_1071;
                            break;
                        }
                        v_1072 = v_1057 + 112u;
                        v_1073 = v_1072 << 23u;
                        v_1074 = v_1055 | v_1073;
                        v_1075 = v_1058 << 13u;
                        v_1076 = v_1074 | v_1075;
                        v_1077 = as_type<float>(v_1076);
                        HalfToFloat_ret_3 = v_1077;
                        break;
                    }
                    BitsToFloat_ret_3 = HalfToFloat_ret_3;
                    break;
                }
                v_1078 = v_963 == 2u;
                if (v_1078) {
                    v_1079 = LoadBits_ret_4 << 16u;
                    v_1080 = as_type<float>(v_1079);
                    BitsToFloat_ret_3 = v_1080;
                    break;
                }
                v_1081 = as_type<float>(LoadBits_ret_4);
                BitsToFloat_ret_3 = v_1081;
                break;
            }
            v_1082 = 1.0f - v_818;
            v_1083 = v_1082 != 0.0f;
            if (v_1083) {
                while (true) {
                    v_1084 = as_type<uint>(BitsToFloat_ret_2);
                    v_1085 = v_1084 & 2139095040u;
                    v_1086 = v_1085 == 2139095040u;
                    if (v_1086) {
                        WTap_ret_2 = BitsToFloat_ret_2;
                        break;
                    }
                    v_1087 = BitsToFloat_ret_2 * v_1082;
                    WTap_ret_2 = v_1087;
                    break;
                }
                ra_1 = WTap_ret_2;
            } else {
                ra_1 = 0.0f;
            }
            v_1088 = v_818 != 0.0f;
            if (v_1088) {
                while (true) {
                    v_1089 = as_type<uint>(BitsToFloat_ret_3);
                    v_1090 = v_1089 & 2139095040u;
                    v_1091 = v_1090 == 2139095040u;
                    if (v_1091) {
                        WTap_ret_3 = BitsToFloat_ret_3;
                        break;
                    }
                    v_1092 = BitsToFloat_ret_3 * v_818;
                    WTap_ret_3 = v_1092;
                    break;
                }
                rb_1 = WTap_ret_3;
            } else {
                rb_1 = 0.0f;
            }
            while (true) {
                v_1093 = as_type<uint>(ra_1);
                v_1094 = as_type<uint>(rb_1);
                v_1095 = v_1093 & 2139095040u;
                v_1096 = v_1095 == 2139095040u;
                v_1097 = v_1094 & 2139095040u;
                v_1098 = v_1097 == 2139095040u;
                if (v_1096) {
                    sc_101 = v_1096;
                } else {
                    sc_101 = v_1098;
                }
                if (sc_101) {
                    if (v_1096) {
                        v_1099 = v_1093 & 8388607u;
                        v_1100 = v_1099 != 0u;
                        sc_102 = v_1100;
                    } else {
                        sc_102 = v_1096;
                    }
                    if (sc_102) {
                        sc_103 = sc_102;
                    } else {
                        if (v_1098) {
                            v_1101 = v_1094 & 8388607u;
                            v_1102 = v_1101 != 0u;
                            sc_104 = v_1102;
                        } else {
                            sc_104 = v_1098;
                        }
                        sc_103 = sc_104;
                    }
                    if (sc_103) {
                        WSum_ret_1 = as_type<float>(2143289344u);
                        break;
                    }
                    if (v_1096) {
                        sc_105 = v_1098;
                    } else {
                        sc_105 = v_1096;
                    }
                    if (sc_105) {
                        v_1103 = v_1093 == v_1094;
                        if (v_1103) {
                            cond_4 = ra_1;
                        } else {
                            cond_4 = as_type<float>(2143289344u);
                        }
                        WSum_ret_1 = cond_4;
                        break;
                    }
                    if (v_1096) {
                        cond_5 = ra_1;
                    } else {
                        cond_5 = rb_1;
                    }
                    WSum_ret_1 = cond_5;
                    break;
                }
                v_1104 = ra_1 + rb_1;
                WSum_ret_1 = v_1104;
                break;
            }
            res_1 = WSum_ret_1;
        } else {
            v_1105 = rp.t;
            v_1106 = rp.xoff;
            v_1107 = v_5 * v_6;
            v_1108 = v_1107 + v_801;
            v_1109 = v_1108 * v_364;
            v_1110 = v_1106 + v_1109;
            v_1111 = v_1110 + v_815;
            while (true) {
                v_1112 = v_1105 == 1u;
                if (v_1112) {
                    sc_106 = v_1112;
                } else {
                    v_1113 = v_1105 == 2u;
                    sc_106 = v_1113;
                }
                if (sc_106) {
                    TSize_ret_5 = 2u;
                    break;
                }
                v_1114 = v_1105 == 6u;
                if (v_1114) {
                    sc_107 = v_1114;
                } else {
                    v_1115 = v_1105 == 7u;
                    sc_107 = v_1115;
                }
                if (sc_107) {
                    TSize_ret_5 = 1u;
                    break;
                }
                v_1116 = v_1105 == 5u;
                if (v_1116) {
                    TSize_ret_5 = 8u;
                    break;
                }
                TSize_ret_5 = 4u;
                break;
            }
            while (true) {
                v_1117 = TSize_ret_5 == 4u;
                if (v_1117) {
                    v_1118 = v_1111 * 4u;
                    v_1119 = v_1118 >> 2u;
                    v_1120 = RX.data[v_1119];
                    LoadBits_ret_5 = v_1120;
                    break;
                }
                v_1121 = TSize_ret_5 == 2u;
                if (v_1121) {
                    v_1122 = v_1111 >> 1u;
                    v_1123 = v_1122 * 4u;
                    v_1124 = v_1123 >> 2u;
                    v_1125 = RX.data[v_1124];
                    v_1126 = v_1111 & 1u;
                    v_1127 = v_1126 * 16u;
                    v_1128 = v_1127 & 31u;
                    v_1129 = v_1125 >> ((v_1128 & 31u));
                    v_1130 = v_1129 & 65535u;
                    LoadBits_ret_5 = v_1130;
                    break;
                }
                v_1131 = v_1111 >> 2u;
                v_1132 = v_1131 * 4u;
                v_1133 = v_1132 >> 2u;
                v_1134 = RX.data[v_1133];
                v_1135 = v_1111 & 3u;
                v_1136 = v_1135 * 8u;
                v_1137 = v_1136 & 31u;
                v_1138 = v_1134 >> ((v_1137 & 31u));
                v_1139 = v_1138 & 255u;
                LoadBits_ret_5 = v_1139;
                break;
            }
            while (true) {
                if (v_1112) {
                    while (true) {
                        v_1140 = LoadBits_ret_5 & 32768u;
                        v_1141 = v_1140 << 16u;
                        v_1142 = LoadBits_ret_5 >> 10u;
                        v_1143 = v_1142 & 31u;
                        v_1144 = LoadBits_ret_5 & 1023u;
                        v_1145 = v_1143 == 31u;
                        if (v_1145) {
                            v_1146 = v_1141 | 2139095040u;
                            v_1147 = v_1144 << 13u;
                            v_1148 = v_1146 | v_1147;
                            v_1149 = as_type<float>(v_1148);
                            HalfToFloat_ret_4 = v_1149;
                            break;
                        }
                        v_1150 = v_1143 == 0u;
                        if (v_1150) {
                            v_1151 = v_1144 == 0u;
                            if (v_1151) {
                                v_1152 = as_type<float>(v_1141);
                                HalfToFloat_ret_4 = v_1152;
                                break;
                            }
                            v_1153 = float(v_1144);
                            v_1154 = v_1153 * (5.9604645e-08f);
                            v_1155 = as_type<uint>(v_1154);
                            v_1156 = v_1155 | v_1141;
                            v_1157 = as_type<float>(v_1156);
                            HalfToFloat_ret_4 = v_1157;
                            break;
                        }
                        v_1158 = v_1143 + 112u;
                        v_1159 = v_1158 << 23u;
                        v_1160 = v_1141 | v_1159;
                        v_1161 = v_1144 << 13u;
                        v_1162 = v_1160 | v_1161;
                        v_1163 = as_type<float>(v_1162);
                        HalfToFloat_ret_4 = v_1163;
                        break;
                    }
                    BitsToFloat_ret_4 = HalfToFloat_ret_4;
                    break;
                }
                v_1164 = v_1105 == 2u;
                if (v_1164) {
                    v_1165 = LoadBits_ret_5 << 16u;
                    v_1166 = as_type<float>(v_1165);
                    BitsToFloat_ret_4 = v_1166;
                    break;
                }
                v_1167 = as_type<float>(LoadBits_ret_5);
                BitsToFloat_ret_4 = v_1167;
                break;
            }
            v_1168 = v_1110 + v_817;
            while (true) {
                if (v_1112) {
                    sc_108 = v_1112;
                } else {
                    v_1169 = v_1105 == 2u;
                    sc_108 = v_1169;
                }
                if (sc_108) {
                    TSize_ret_6 = 2u;
                    break;
                }
                v_1170 = v_1105 == 6u;
                if (v_1170) {
                    sc_109 = v_1170;
                } else {
                    v_1171 = v_1105 == 7u;
                    sc_109 = v_1171;
                }
                if (sc_109) {
                    TSize_ret_6 = 1u;
                    break;
                }
                v_1172 = v_1105 == 5u;
                if (v_1172) {
                    TSize_ret_6 = 8u;
                    break;
                }
                TSize_ret_6 = 4u;
                break;
            }
            while (true) {
                v_1173 = TSize_ret_6 == 4u;
                if (v_1173) {
                    v_1174 = v_1168 * 4u;
                    v_1175 = v_1174 >> 2u;
                    v_1176 = RX.data[v_1175];
                    LoadBits_ret_6 = v_1176;
                    break;
                }
                v_1177 = TSize_ret_6 == 2u;
                if (v_1177) {
                    v_1178 = v_1168 >> 1u;
                    v_1179 = v_1178 * 4u;
                    v_1180 = v_1179 >> 2u;
                    v_1181 = RX.data[v_1180];
                    v_1182 = v_1168 & 1u;
                    v_1183 = v_1182 * 16u;
                    v_1184 = v_1183 & 31u;
                    v_1185 = v_1181 >> ((v_1184 & 31u));
                    v_1186 = v_1185 & 65535u;
                    LoadBits_ret_6 = v_1186;
                    break;
                }
                v_1187 = v_1168 >> 2u;
                v_1188 = v_1187 * 4u;
                v_1189 = v_1188 >> 2u;
                v_1190 = RX.data[v_1189];
                v_1191 = v_1168 & 3u;
                v_1192 = v_1191 * 8u;
                v_1193 = v_1192 & 31u;
                v_1194 = v_1190 >> ((v_1193 & 31u));
                v_1195 = v_1194 & 255u;
                LoadBits_ret_6 = v_1195;
                break;
            }
            while (true) {
                if (v_1112) {
                    while (true) {
                        v_1196 = LoadBits_ret_6 & 32768u;
                        v_1197 = v_1196 << 16u;
                        v_1198 = LoadBits_ret_6 >> 10u;
                        v_1199 = v_1198 & 31u;
                        v_1200 = LoadBits_ret_6 & 1023u;
                        v_1201 = v_1199 == 31u;
                        if (v_1201) {
                            v_1202 = v_1197 | 2139095040u;
                            v_1203 = v_1200 << 13u;
                            v_1204 = v_1202 | v_1203;
                            v_1205 = as_type<float>(v_1204);
                            HalfToFloat_ret_5 = v_1205;
                            break;
                        }
                        v_1206 = v_1199 == 0u;
                        if (v_1206) {
                            v_1207 = v_1200 == 0u;
                            if (v_1207) {
                                v_1208 = as_type<float>(v_1197);
                                HalfToFloat_ret_5 = v_1208;
                                break;
                            }
                            v_1209 = float(v_1200);
                            v_1210 = v_1209 * (5.9604645e-08f);
                            v_1211 = as_type<uint>(v_1210);
                            v_1212 = v_1211 | v_1197;
                            v_1213 = as_type<float>(v_1212);
                            HalfToFloat_ret_5 = v_1213;
                            break;
                        }
                        v_1214 = v_1199 + 112u;
                        v_1215 = v_1214 << 23u;
                        v_1216 = v_1197 | v_1215;
                        v_1217 = v_1200 << 13u;
                        v_1218 = v_1216 | v_1217;
                        v_1219 = as_type<float>(v_1218);
                        HalfToFloat_ret_5 = v_1219;
                        break;
                    }
                    BitsToFloat_ret_5 = HalfToFloat_ret_5;
                    break;
                }
                v_1220 = v_1105 == 2u;
                if (v_1220) {
                    v_1221 = LoadBits_ret_6 << 16u;
                    v_1222 = as_type<float>(v_1221);
                    BitsToFloat_ret_5 = v_1222;
                    break;
                }
                v_1223 = as_type<float>(LoadBits_ret_6);
                BitsToFloat_ret_5 = v_1223;
                break;
            }
            v_1224 = 1.0f - v_818;
            v_1225 = v_1224 != 0.0f;
            if (v_1225) {
                while (true) {
                    v_1226 = as_type<uint>(BitsToFloat_ret_4);
                    v_1227 = v_1226 & 2139095040u;
                    v_1228 = v_1227 == 2139095040u;
                    if (v_1228) {
                        WTap_ret_4 = BitsToFloat_ret_4;
                        break;
                    }
                    v_1229 = BitsToFloat_ret_4 * v_1224;
                    WTap_ret_4 = v_1229;
                    break;
                }
                ra_2 = WTap_ret_4;
            } else {
                ra_2 = 0.0f;
            }
            v_1230 = v_818 != 0.0f;
            if (v_1230) {
                while (true) {
                    v_1231 = as_type<uint>(BitsToFloat_ret_5);
                    v_1232 = v_1231 & 2139095040u;
                    v_1233 = v_1232 == 2139095040u;
                    if (v_1233) {
                        WTap_ret_5 = BitsToFloat_ret_5;
                        break;
                    }
                    v_1234 = BitsToFloat_ret_5 * v_818;
                    WTap_ret_5 = v_1234;
                    break;
                }
                rb_2 = WTap_ret_5;
            } else {
                rb_2 = 0.0f;
            }
            while (true) {
                v_1235 = as_type<uint>(ra_2);
                v_1236 = as_type<uint>(rb_2);
                v_1237 = v_1235 & 2139095040u;
                v_1238 = v_1237 == 2139095040u;
                v_1239 = v_1236 & 2139095040u;
                v_1240 = v_1239 == 2139095040u;
                if (v_1238) {
                    sc_110 = v_1238;
                } else {
                    sc_110 = v_1240;
                }
                if (sc_110) {
                    if (v_1238) {
                        v_1241 = v_1235 & 8388607u;
                        v_1242 = v_1241 != 0u;
                        sc_111 = v_1242;
                    } else {
                        sc_111 = v_1238;
                    }
                    if (sc_111) {
                        sc_112 = sc_111;
                    } else {
                        if (v_1240) {
                            v_1243 = v_1236 & 8388607u;
                            v_1244 = v_1243 != 0u;
                            sc_113 = v_1244;
                        } else {
                            sc_113 = v_1240;
                        }
                        sc_112 = sc_113;
                    }
                    if (sc_112) {
                        WSum_ret_2 = as_type<float>(2143289344u);
                        break;
                    }
                    if (v_1238) {
                        sc_114 = v_1240;
                    } else {
                        sc_114 = v_1238;
                    }
                    if (sc_114) {
                        v_1245 = v_1235 == v_1236;
                        if (v_1245) {
                            cond_6 = ra_2;
                        } else {
                            cond_6 = as_type<float>(2143289344u);
                        }
                        WSum_ret_2 = cond_6;
                        break;
                    }
                    if (v_1238) {
                        cond_7 = ra_2;
                    } else {
                        cond_7 = rb_2;
                    }
                    WSum_ret_2 = cond_7;
                    break;
                }
                v_1246 = ra_2 + rb_2;
                WSum_ret_2 = v_1246;
                break;
            }
            v_1247 = v_1107 + v_803;
            v_1248 = v_1247 * v_364;
            v_1249 = v_1106 + v_1248;
            v_1250 = v_1249 + v_815;
            while (true) {
                if (v_1112) {
                    sc_115 = v_1112;
                } else {
                    v_1251 = v_1105 == 2u;
                    sc_115 = v_1251;
                }
                if (sc_115) {
                    TSize_ret_7 = 2u;
                    break;
                }
                v_1252 = v_1105 == 6u;
                if (v_1252) {
                    sc_116 = v_1252;
                } else {
                    v_1253 = v_1105 == 7u;
                    sc_116 = v_1253;
                }
                if (sc_116) {
                    TSize_ret_7 = 1u;
                    break;
                }
                v_1254 = v_1105 == 5u;
                if (v_1254) {
                    TSize_ret_7 = 8u;
                    break;
                }
                TSize_ret_7 = 4u;
                break;
            }
            while (true) {
                v_1255 = TSize_ret_7 == 4u;
                if (v_1255) {
                    v_1256 = v_1250 * 4u;
                    v_1257 = v_1256 >> 2u;
                    v_1258 = RX.data[v_1257];
                    LoadBits_ret_7 = v_1258;
                    break;
                }
                v_1259 = TSize_ret_7 == 2u;
                if (v_1259) {
                    v_1260 = v_1250 >> 1u;
                    v_1261 = v_1260 * 4u;
                    v_1262 = v_1261 >> 2u;
                    v_1263 = RX.data[v_1262];
                    v_1264 = v_1250 & 1u;
                    v_1265 = v_1264 * 16u;
                    v_1266 = v_1265 & 31u;
                    v_1267 = v_1263 >> ((v_1266 & 31u));
                    v_1268 = v_1267 & 65535u;
                    LoadBits_ret_7 = v_1268;
                    break;
                }
                v_1269 = v_1250 >> 2u;
                v_1270 = v_1269 * 4u;
                v_1271 = v_1270 >> 2u;
                v_1272 = RX.data[v_1271];
                v_1273 = v_1250 & 3u;
                v_1274 = v_1273 * 8u;
                v_1275 = v_1274 & 31u;
                v_1276 = v_1272 >> ((v_1275 & 31u));
                v_1277 = v_1276 & 255u;
                LoadBits_ret_7 = v_1277;
                break;
            }
            while (true) {
                if (v_1112) {
                    while (true) {
                        v_1278 = LoadBits_ret_7 & 32768u;
                        v_1279 = v_1278 << 16u;
                        v_1280 = LoadBits_ret_7 >> 10u;
                        v_1281 = v_1280 & 31u;
                        v_1282 = LoadBits_ret_7 & 1023u;
                        v_1283 = v_1281 == 31u;
                        if (v_1283) {
                            v_1284 = v_1279 | 2139095040u;
                            v_1285 = v_1282 << 13u;
                            v_1286 = v_1284 | v_1285;
                            v_1287 = as_type<float>(v_1286);
                            HalfToFloat_ret_6 = v_1287;
                            break;
                        }
                        v_1288 = v_1281 == 0u;
                        if (v_1288) {
                            v_1289 = v_1282 == 0u;
                            if (v_1289) {
                                v_1290 = as_type<float>(v_1279);
                                HalfToFloat_ret_6 = v_1290;
                                break;
                            }
                            v_1291 = float(v_1282);
                            v_1292 = v_1291 * (5.9604645e-08f);
                            v_1293 = as_type<uint>(v_1292);
                            v_1294 = v_1293 | v_1279;
                            v_1295 = as_type<float>(v_1294);
                            HalfToFloat_ret_6 = v_1295;
                            break;
                        }
                        v_1296 = v_1281 + 112u;
                        v_1297 = v_1296 << 23u;
                        v_1298 = v_1279 | v_1297;
                        v_1299 = v_1282 << 13u;
                        v_1300 = v_1298 | v_1299;
                        v_1301 = as_type<float>(v_1300);
                        HalfToFloat_ret_6 = v_1301;
                        break;
                    }
                    BitsToFloat_ret_6 = HalfToFloat_ret_6;
                    break;
                }
                v_1302 = v_1105 == 2u;
                if (v_1302) {
                    v_1303 = LoadBits_ret_7 << 16u;
                    v_1304 = as_type<float>(v_1303);
                    BitsToFloat_ret_6 = v_1304;
                    break;
                }
                v_1305 = as_type<float>(LoadBits_ret_7);
                BitsToFloat_ret_6 = v_1305;
                break;
            }
            v_1306 = v_1249 + v_817;
            while (true) {
                if (v_1112) {
                    sc_117 = v_1112;
                } else {
                    v_1307 = v_1105 == 2u;
                    sc_117 = v_1307;
                }
                if (sc_117) {
                    TSize_ret_8 = 2u;
                    break;
                }
                v_1308 = v_1105 == 6u;
                if (v_1308) {
                    sc_118 = v_1308;
                } else {
                    v_1309 = v_1105 == 7u;
                    sc_118 = v_1309;
                }
                if (sc_118) {
                    TSize_ret_8 = 1u;
                    break;
                }
                v_1310 = v_1105 == 5u;
                if (v_1310) {
                    TSize_ret_8 = 8u;
                    break;
                }
                TSize_ret_8 = 4u;
                break;
            }
            while (true) {
                v_1311 = TSize_ret_8 == 4u;
                if (v_1311) {
                    v_1312 = v_1306 * 4u;
                    v_1313 = v_1312 >> 2u;
                    v_1314 = RX.data[v_1313];
                    LoadBits_ret_8 = v_1314;
                    break;
                }
                v_1315 = TSize_ret_8 == 2u;
                if (v_1315) {
                    v_1316 = v_1306 >> 1u;
                    v_1317 = v_1316 * 4u;
                    v_1318 = v_1317 >> 2u;
                    v_1319 = RX.data[v_1318];
                    v_1320 = v_1306 & 1u;
                    v_1321 = v_1320 * 16u;
                    v_1322 = v_1321 & 31u;
                    v_1323 = v_1319 >> ((v_1322 & 31u));
                    v_1324 = v_1323 & 65535u;
                    LoadBits_ret_8 = v_1324;
                    break;
                }
                v_1325 = v_1306 >> 2u;
                v_1326 = v_1325 * 4u;
                v_1327 = v_1326 >> 2u;
                v_1328 = RX.data[v_1327];
                v_1329 = v_1306 & 3u;
                v_1330 = v_1329 * 8u;
                v_1331 = v_1330 & 31u;
                v_1332 = v_1328 >> ((v_1331 & 31u));
                v_1333 = v_1332 & 255u;
                LoadBits_ret_8 = v_1333;
                break;
            }
            while (true) {
                if (v_1112) {
                    while (true) {
                        v_1334 = LoadBits_ret_8 & 32768u;
                        v_1335 = v_1334 << 16u;
                        v_1336 = LoadBits_ret_8 >> 10u;
                        v_1337 = v_1336 & 31u;
                        v_1338 = LoadBits_ret_8 & 1023u;
                        v_1339 = v_1337 == 31u;
                        if (v_1339) {
                            v_1340 = v_1335 | 2139095040u;
                            v_1341 = v_1338 << 13u;
                            v_1342 = v_1340 | v_1341;
                            v_1343 = as_type<float>(v_1342);
                            HalfToFloat_ret_7 = v_1343;
                            break;
                        }
                        v_1344 = v_1337 == 0u;
                        if (v_1344) {
                            v_1345 = v_1338 == 0u;
                            if (v_1345) {
                                v_1346 = as_type<float>(v_1335);
                                HalfToFloat_ret_7 = v_1346;
                                break;
                            }
                            v_1347 = float(v_1338);
                            v_1348 = v_1347 * (5.9604645e-08f);
                            v_1349 = as_type<uint>(v_1348);
                            v_1350 = v_1349 | v_1335;
                            v_1351 = as_type<float>(v_1350);
                            HalfToFloat_ret_7 = v_1351;
                            break;
                        }
                        v_1352 = v_1337 + 112u;
                        v_1353 = v_1352 << 23u;
                        v_1354 = v_1335 | v_1353;
                        v_1355 = v_1338 << 13u;
                        v_1356 = v_1354 | v_1355;
                        v_1357 = as_type<float>(v_1356);
                        HalfToFloat_ret_7 = v_1357;
                        break;
                    }
                    BitsToFloat_ret_7 = HalfToFloat_ret_7;
                    break;
                }
                v_1358 = v_1105 == 2u;
                if (v_1358) {
                    v_1359 = LoadBits_ret_8 << 16u;
                    v_1360 = as_type<float>(v_1359);
                    BitsToFloat_ret_7 = v_1360;
                    break;
                }
                v_1361 = as_type<float>(LoadBits_ret_8);
                BitsToFloat_ret_7 = v_1361;
                break;
            }
            if (v_1225) {
                while (true) {
                    v_1362 = as_type<uint>(BitsToFloat_ret_6);
                    v_1363 = v_1362 & 2139095040u;
                    v_1364 = v_1363 == 2139095040u;
                    if (v_1364) {
                        WTap_ret_6 = BitsToFloat_ret_6;
                        break;
                    }
                    v_1365 = BitsToFloat_ret_6 * v_1224;
                    WTap_ret_6 = v_1365;
                    break;
                }
                ra_3 = WTap_ret_6;
            } else {
                ra_3 = 0.0f;
            }
            if (v_1230) {
                while (true) {
                    v_1366 = as_type<uint>(BitsToFloat_ret_7);
                    v_1367 = v_1366 & 2139095040u;
                    v_1368 = v_1367 == 2139095040u;
                    if (v_1368) {
                        WTap_ret_7 = BitsToFloat_ret_7;
                        break;
                    }
                    v_1369 = BitsToFloat_ret_7 * v_818;
                    WTap_ret_7 = v_1369;
                    break;
                }
                rb_3 = WTap_ret_7;
            } else {
                rb_3 = 0.0f;
            }
            while (true) {
                v_1370 = as_type<uint>(ra_3);
                v_1371 = as_type<uint>(rb_3);
                v_1372 = v_1370 & 2139095040u;
                v_1373 = v_1372 == 2139095040u;
                v_1374 = v_1371 & 2139095040u;
                v_1375 = v_1374 == 2139095040u;
                if (v_1373) {
                    sc_119 = v_1373;
                } else {
                    sc_119 = v_1375;
                }
                if (sc_119) {
                    if (v_1373) {
                        v_1376 = v_1370 & 8388607u;
                        v_1377 = v_1376 != 0u;
                        sc_120 = v_1377;
                    } else {
                        sc_120 = v_1373;
                    }
                    if (sc_120) {
                        sc_121 = sc_120;
                    } else {
                        if (v_1375) {
                            v_1378 = v_1371 & 8388607u;
                            v_1379 = v_1378 != 0u;
                            sc_122 = v_1379;
                        } else {
                            sc_122 = v_1375;
                        }
                        sc_121 = sc_122;
                    }
                    if (sc_121) {
                        WSum_ret_3 = as_type<float>(2143289344u);
                        break;
                    }
                    if (v_1373) {
                        sc_123 = v_1375;
                    } else {
                        sc_123 = v_1373;
                    }
                    if (sc_123) {
                        v_1380 = v_1370 == v_1371;
                        if (v_1380) {
                            cond_8 = ra_3;
                        } else {
                            cond_8 = as_type<float>(2143289344u);
                        }
                        WSum_ret_3 = cond_8;
                        break;
                    }
                    if (v_1373) {
                        cond_9 = ra_3;
                    } else {
                        cond_9 = rb_3;
                    }
                    WSum_ret_3 = cond_9;
                    break;
                }
                v_1381 = ra_3 + rb_3;
                WSum_ret_3 = v_1381;
                break;
            }
            v_1382 = 1.0f - v_804;
            while (true) {
                v_1383 = as_type<uint>(WSum_ret_2);
                v_1384 = v_1383 & 2139095040u;
                v_1385 = v_1384 == 2139095040u;
                if (v_1385) {
                    WTap_ret_8 = WSum_ret_2;
                    break;
                }
                v_1386 = WSum_ret_2 * v_1382;
                WTap_ret_8 = v_1386;
                break;
            }
            while (true) {
                v_1387 = as_type<uint>(WSum_ret_3);
                v_1388 = v_1387 & 2139095040u;
                v_1389 = v_1388 == 2139095040u;
                if (v_1389) {
                    WTap_ret_9 = WSum_ret_3;
                    break;
                }
                v_1390 = WSum_ret_3 * v_804;
                WTap_ret_9 = v_1390;
                break;
            }
            while (true) {
                v_1391 = as_type<uint>(WTap_ret_8);
                v_1392 = as_type<uint>(WTap_ret_9);
                v_1393 = v_1391 & 2139095040u;
                v_1394 = v_1393 == 2139095040u;
                v_1395 = v_1392 & 2139095040u;
                v_1396 = v_1395 == 2139095040u;
                if (v_1394) {
                    sc_124 = v_1394;
                } else {
                    sc_124 = v_1396;
                }
                if (sc_124) {
                    if (v_1394) {
                        v_1397 = v_1391 & 8388607u;
                        v_1398 = v_1397 != 0u;
                        sc_125 = v_1398;
                    } else {
                        sc_125 = v_1394;
                    }
                    if (sc_125) {
                        sc_126 = sc_125;
                    } else {
                        if (v_1396) {
                            v_1399 = v_1392 & 8388607u;
                            v_1400 = v_1399 != 0u;
                            sc_127 = v_1400;
                        } else {
                            sc_127 = v_1396;
                        }
                        sc_126 = sc_127;
                    }
                    if (sc_126) {
                        WSum_ret_4 = as_type<float>(2143289344u);
                        break;
                    }
                    if (v_1394) {
                        sc_128 = v_1396;
                    } else {
                        sc_128 = v_1394;
                    }
                    if (sc_128) {
                        v_1401 = v_1391 == v_1392;
                        if (v_1401) {
                            cond_10 = WTap_ret_8;
                        } else {
                            cond_10 = as_type<float>(2143289344u);
                        }
                        WSum_ret_4 = cond_10;
                        break;
                    }
                    if (v_1394) {
                        cond_11 = WTap_ret_8;
                    } else {
                        cond_11 = WTap_ret_9;
                    }
                    WSum_ret_4 = cond_11;
                    break;
                }
                v_1402 = WTap_ret_8 + WTap_ret_9;
                WSum_ret_4 = v_1402;
                break;
            }
            res_1 = WSum_ret_4;
        }
        res = res_1;
    }
    v_1403 = rp.t;
    while (true) {
        v_1404 = v_1403 == 1u;
        if (v_1404) {
            while (true) {
                v_1405 = as_type<uint>(res);
                v_1406 = v_1405 >> 16u;
                v_1407 = v_1406 & 32768u;
                v_1408 = v_1405 & 2147483647u;
                v_1409 = v_1408 > 2139095040u;
                if (v_1409) {
                    v_1410 = v_1407 | 32256u;
                    FloatToHalf_ret = v_1410;
                    break;
                }
                v_1411 = v_1408 >= 1199566848u;
                if (v_1411) {
                    v_1412 = v_1407 | 31744u;
                    FloatToHalf_ret = v_1412;
                    break;
                }
                v_1413 = v_1408 < 855638017u;
                if (v_1413) {
                    FloatToHalf_ret = v_1407;
                    break;
                }
                v_1414 = v_1408 >> 23u;
                v_1415 = v_1414 < 113u;
                if (v_1415) {
                    v_1416 = v_1408 & 8388607u;
                    v_1417 = v_1416 | 8388608u;
                    v_1418 = 126u - v_1414;
                    v_1419 = v_1418 & 31u;
                    v_1420 = v_1417 >> ((v_1419 & 31u));
                    v_1421 = 1u << ((v_1419 & 31u));
                    v_1422 = v_1421 - 1u;
                    v_1423 = v_1417 & v_1422;
                    v_1424 = v_1418 - 1u;
                    v_1425 = v_1424 & 31u;
                    v_1426 = 1u << ((v_1425 & 31u));
                    v_1427 = v_1423 > v_1426;
                    if (v_1427) {
                        sc_129 = v_1427;
                    } else {
                        v_1428 = v_1423 == v_1426;
                        if (v_1428) {
                            v_1429 = v_1420 & 1u;
                            v_1430 = v_1429 != 0u;
                            sc_130 = v_1430;
                        } else {
                            sc_130 = v_1428;
                        }
                        sc_129 = sc_130;
                    }
                    if (sc_129) {
                        v_1431 = v_1420 + 1u;
                        q_24 = v_1431;
                    } else {
                        q_24 = v_1420;
                    }
                    v_1432 = v_1407 | q_24;
                    FloatToHalf_ret = v_1432;
                    break;
                }
                v_1433 = v_1408 & 8388607u;
                v_1434 = v_1414 - 112u;
                v_1435 = v_1434 << 10u;
                v_1436 = v_1433 >> 13u;
                v_1437 = v_1435 | v_1436;
                v_1438 = v_1433 & 8191u;
                v_1439 = v_1438 > 4096u;
                if (v_1439) {
                    sc_131 = v_1439;
                } else {
                    v_1440 = v_1438 == 4096u;
                    if (v_1440) {
                        v_1441 = v_1437 & 1u;
                        v_1442 = v_1441 != 0u;
                        sc_132 = v_1442;
                    } else {
                        sc_132 = v_1440;
                    }
                    sc_131 = sc_132;
                }
                if (sc_131) {
                    v_1443 = v_1437 + 1u;
                    q_25 = v_1443;
                } else {
                    q_25 = v_1437;
                }
                v_1444 = v_1407 | q_25;
                FloatToHalf_ret = v_1444;
                break;
            }
            FloatToBits_ret = FloatToHalf_ret;
            break;
        }
        v_1445 = v_1403 == 2u;
        if (v_1445) {
            while (true) {
                v_1446 = as_type<uint>(res);
                v_1447 = v_1446 & 2139095040u;
                v_1448 = v_1447 == 2139095040u;
                if (v_1448) {
                    v_1449 = v_1446 & 8388607u;
                    v_1450 = v_1449 != 0u;
                    sc_133 = v_1450;
                } else {
                    sc_133 = v_1448;
                }
                if (sc_133) {
                    v_1451 = v_1446 >> 16u;
                    v_1452 = v_1451 | 64u;
                    v_1453 = v_1452 & 65535u;
                    FloatToBF16_ret = v_1453;
                    break;
                }
                v_1454 = v_1446 + 32767u;
                v_1455 = v_1446 >> 16u;
                v_1456 = v_1455 & 1u;
                v_1457 = v_1454 + v_1456;
                v_1458 = v_1457 >> 16u;
                FloatToBF16_ret = v_1458;
                break;
            }
            FloatToBits_ret = FloatToBF16_ret;
            break;
        }
        v_1459 = as_type<uint>(res);
        FloatToBits_ret = v_1459;
        break;
    }
    return FloatToBits_ret;
}

kernel void RsResize(
    constant ResizeParams_mem& rp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RO [[buffer(2)]],
    uint3 RsResize_gid_in [[threadgroup_position_in_grid]],
    uint3 RsResize_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 RsResize_gid = uint3(RsResize_gid_in);
    thread uint3 RsResize_tid = uint3(RsResize_tid_in);
    array<float, 80> v_1460;
    uint3 v_1461;
    uint3 v_1462;
    uint v_1463;
    uint v_1464;
    uint v_1465;
    uint v_1466;
    uint v_1467;
    uint v_1468;
    uint v_1469;
    uint v_1470;
    uint v_1471;
    bool v_1472;
    bool sc_134;
    bool v_1473;
    uint TSize_ret_9;
    bool v_1474;
    bool sc_135;
    bool v_1475;
    bool v_1476;
    uint v_1477;
    uint v_1478;
    uint v_1479;
    uint v_1480;
    uint v_1481;
    uint v_1482;
    uint v_1483;
    bool v_1484;
    bool v_1485;
    uint v_1486;
    uint v_1487;
    uint v_1488;
    uint cond_12;
    uint word;
    uint l;
    bool v_1489;
    uint v_1490;
    int v_1491;
    int v_1492;
    int v_1493;
    bool v_1494;
    bool sc_136;
    int v_1495;
    bool v_1496;
    uint word_1;
    uint v_1497;
    uint v_1498;
    uint v_1499;
    uint v_1500;
    uint v_1501;
    bool v_1502;
    uint cond_13;
    uint v_1503;
    uint v_1504;
    uint v_1505;
    uint v_1506;
    uint v_1507;
    uint v_1508;
    uint v_1509;
    uint cond_14;
    uint v_1510;
    uint v_1511;
    v_1460 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1460;
    v_1461 = RsResize_gid;
    v_1462 = RsResize_tid;
    while (true) {
        v_1463 = rp.gridX;
        v_1464 = v_1461.y;
        v_1465 = v_1464 * v_1463;
        v_1466 = v_1461.x;
        v_1467 = v_1465 + v_1466;
        v_1468 = v_1467 * 256u;
        v_1469 = v_1462.x;
        v_1470 = v_1468 + v_1469;
        v_1471 = rp.t;
        while (true) {
            v_1472 = v_1471 == 1u;
            if (v_1472) {
                sc_134 = v_1472;
            } else {
                v_1473 = v_1471 == 2u;
                sc_134 = v_1473;
            }
            if (sc_134) {
                TSize_ret_9 = 2u;
                break;
            }
            v_1474 = v_1471 == 6u;
            if (v_1474) {
                sc_135 = v_1474;
            } else {
                v_1475 = v_1471 == 7u;
                sc_135 = v_1475;
            }
            if (sc_135) {
                TSize_ret_9 = 1u;
                break;
            }
            v_1476 = v_1471 == 5u;
            if (v_1476) {
                TSize_ret_9 = 8u;
                break;
            }
            TSize_ret_9 = 4u;
            break;
        }
        v_1477 = 4u / TSize_ret_9;
        v_1478 = rp.ooff;
        v_1479 = v_1478 / v_1477;
        v_1480 = v_1470 + v_1479;
        v_1481 = v_1480 * v_1477;
        v_1482 = rp.n;
        v_1483 = v_1478 + v_1482;
        v_1484 = v_1481 >= v_1483;
        if (v_1484) {
            break;
        }
        v_1485 = v_1477 > 1u;
        if (v_1485) {
            v_1486 = v_1480 * 4u;
            v_1487 = v_1486 >> 2u;
            v_1488 = RO.data[v_1487];
            cond_12 = v_1488;
        } else {
            cond_12 = 0u;
        }
        word = cond_12;
        l = 0u;
        while (true) {
            v_1489 = l < v_1477;
            if (!(v_1489)) {
                break;
            }
            v_1490 = v_1481 + l;
            v_1491 = int(v_1490);
            v_1492 = int(v_1478);
            v_1493 = v_1491 - v_1492;
            v_1494 = v_1493 < 0;
            if (v_1494) {
                sc_136 = v_1494;
            } else {
                v_1495 = int(v_1482);
                v_1496 = v_1493 >= v_1495;
                sc_136 = v_1496;
            }
            if (sc_136) {
                word_1 = word;
                v_1497 = l + 1u;
                word = word_1;
                l = v_1497;
                continue;
            }
            v_1498 = uint(v_1493);
            v_1499 = OneResize(v_1498, rp, RX);
            if (v_1485) {
                v_1500 = TSize_ret_9 * 8u;
                v_1501 = l * v_1500;
                v_1502 = TSize_ret_9 == 2u;
                if (v_1502) {
                    cond_13 = 65535u;
                } else {
                    cond_13 = 255u;
                }
                v_1503 = v_1501 & 31u;
                v_1504 = cond_13 << ((v_1503 & 31u));
                v_1505 = ~v_1504;
                v_1506 = word & v_1505;
                v_1507 = v_1499 << ((v_1503 & 31u));
                v_1508 = v_1507 & v_1504;
                v_1509 = v_1506 | v_1508;
                cond_14 = v_1509;
            } else {
                cond_14 = v_1499;
            }
            word_1 = cond_14;
            v_1497 = l + 1u;
            word = word_1;
            l = v_1497;
        }
        v_1510 = v_1480 * 4u;
        v_1511 = v_1510 >> 2u;
        RO.data[v_1511] = word;
        break;
    }
    return;
}

