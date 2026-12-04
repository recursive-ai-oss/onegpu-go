// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct NormParams_mem {
    uint ty;
    uint xoff;
    uint ooff;
    uint rows;
    uint len;
    uint rms;
    uint hasScale;
    uint hasBias;
    uint soff;
    uint boff;
    float eps;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(NormParams_mem) == 48, "NormParams_mem size");
static_assert(__builtin_offsetof(NormParams_mem, ty) == 0, "NormParams_mem.ty offset");
static_assert(__builtin_offsetof(NormParams_mem, xoff) == 4, "NormParams_mem.xoff offset");
static_assert(__builtin_offsetof(NormParams_mem, ooff) == 8, "NormParams_mem.ooff offset");
static_assert(__builtin_offsetof(NormParams_mem, rows) == 12, "NormParams_mem.rows offset");
static_assert(__builtin_offsetof(NormParams_mem, len) == 16, "NormParams_mem.len offset");
static_assert(__builtin_offsetof(NormParams_mem, rms) == 20, "NormParams_mem.rms offset");
static_assert(__builtin_offsetof(NormParams_mem, hasScale) == 24, "NormParams_mem.hasScale offset");
static_assert(__builtin_offsetof(NormParams_mem, hasBias) == 28, "NormParams_mem.hasBias offset");
static_assert(__builtin_offsetof(NormParams_mem, soff) == 32, "NormParams_mem.soff offset");
static_assert(__builtin_offsetof(NormParams_mem, boff) == 36, "NormParams_mem.boff offset");
static_assert(__builtin_offsetof(NormParams_mem, eps) == 40, "NormParams_mem.eps offset");
static_assert(__builtin_offsetof(NormParams_mem, gridX) == 44, "NormParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void NmNorm(
    constant NormParams_mem& np [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& NX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& NS [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& NO [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& NB [[buffer(4)]],
    uint3 NmNorm_gid_in [[threadgroup_position_in_grid]],
    uint3 NmNorm_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 256> nsh;
    thread uint3 NmNorm_gid = uint3(NmNorm_gid_in);
    thread uint3 NmNorm_tid = uint3(NmNorm_tid_in);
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
    bool v_10;
    uint v_11;
    float v_12;
    uint v_13;
    bool v_14;
    float s;
    uint k;
    bool v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    bool v_21;
    bool sc;
    bool v_22;
    uint TSize_ret;
    bool v_23;
    bool sc_1;
    bool v_24;
    bool v_25;
    bool v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint LoadBits_ret;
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
    uint v_53;
    bool v_54;
    uint v_55;
    uint v_56;
    uint v_57;
    float v_58;
    float HalfToFloat_ret;
    bool v_59;
    bool v_60;
    float v_61;
    float v_62;
    float v_63;
    uint v_64;
    uint v_65;
    float v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    float v_72;
    float BitsToFloat_ret;
    bool v_73;
    uint v_74;
    float v_75;
    float v_76;
    float v_77;
    uint v_78;
    uint s_1;
    bool v_79;
    bool v_80;
    float v_81;
    uint v_82;
    float v_83;
    float v_84;
    uint v_85;
    float v_86;
    float v_87;
    float mean;
    float q;
    uint k_1;
    bool v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    bool v_94;
    bool sc_2;
    bool v_95;
    uint TSize_ret_1;
    bool v_96;
    bool sc_3;
    bool v_97;
    bool v_98;
    bool v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint LoadBits_ret_1;
    bool v_103;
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
    uint v_126;
    bool v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    float v_131;
    float HalfToFloat_ret_1;
    bool v_132;
    bool v_133;
    float v_134;
    float v_135;
    float v_136;
    uint v_137;
    uint v_138;
    float v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    uint v_144;
    float v_145;
    float BitsToFloat_ret_1;
    bool v_146;
    uint v_147;
    float v_148;
    float v_149;
    bool v_150;
    float cond;
    float v_151;
    float v_152;
    float v_153;
    uint v_154;
    uint s_2;
    bool v_155;
    bool v_156;
    float v_157;
    uint v_158;
    float v_159;
    float v_160;
    uint v_161;
    float v_162;
    float v_163;
    float v_164;
    float v_165;
    float v_166;
    float v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    bool v_172;
    bool sc_4;
    bool v_173;
    uint TSize_ret_2;
    bool v_174;
    bool sc_5;
    bool v_175;
    bool v_176;
    bool v_177;
    uint v_178;
    uint k_2;
    bool v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    bool sc_6;
    bool v_183;
    uint TSize_ret_3;
    bool v_184;
    bool sc_7;
    bool v_185;
    bool v_186;
    bool v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint LoadBits_ret_2;
    bool v_191;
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
    uint v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    bool v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    float v_219;
    float HalfToFloat_ret_2;
    bool v_220;
    bool v_221;
    float v_222;
    float v_223;
    float v_224;
    uint v_225;
    uint v_226;
    float v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    float v_233;
    float BitsToFloat_ret_2;
    bool v_234;
    uint v_235;
    float v_236;
    float v_237;
    bool v_238;
    float cond_1;
    float v_239;
    float v_240;
    uint v_241;
    bool v_242;
    uint v_243;
    uint v_244;
    bool sc_8;
    bool v_245;
    uint TSize_ret_4;
    bool v_246;
    bool sc_9;
    bool v_247;
    bool v_248;
    bool v_249;
    uint v_250;
    uint v_251;
    uint v_252;
    uint LoadBits_ret_3;
    bool v_253;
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
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    bool v_277;
    uint v_278;
    uint v_279;
    uint v_280;
    float v_281;
    float HalfToFloat_ret_3;
    bool v_282;
    bool v_283;
    float v_284;
    float v_285;
    float v_286;
    uint v_287;
    uint v_288;
    float v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    uint v_294;
    float v_295;
    float BitsToFloat_ret_3;
    bool v_296;
    uint v_297;
    float v_298;
    float v_299;
    float v_300;
    float y;
    uint v_301;
    bool v_302;
    bool sc_10;
    uint v_303;
    uint v_304;
    bool sc_11;
    bool v_305;
    uint TSize_ret_5;
    bool v_306;
    bool sc_12;
    bool v_307;
    bool v_308;
    bool v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    uint LoadBits_ret_4;
    bool v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    uint v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    uint v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    bool v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    float v_341;
    float HalfToFloat_ret_4;
    bool v_342;
    bool v_343;
    float v_344;
    float v_345;
    float v_346;
    uint v_347;
    uint v_348;
    float v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    float v_355;
    float BitsToFloat_ret_4;
    bool v_356;
    uint v_357;
    float v_358;
    float v_359;
    float v_360;
    float y_1;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    bool v_365;
    uint v_366;
    uint FloatToHalf_ret;
    bool v_367;
    uint v_368;
    bool v_369;
    uint v_370;
    bool v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    uint v_382;
    bool v_383;
    bool sc_13;
    bool v_384;
    uint v_385;
    bool v_386;
    bool sc_14;
    uint v_387;
    uint q_1;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    bool v_395;
    bool sc_15;
    bool v_396;
    uint v_397;
    bool v_398;
    bool sc_16;
    uint v_399;
    uint q_2;
    uint v_400;
    uint FloatToBits_ret;
    bool v_401;
    uint v_402;
    uint v_403;
    bool v_404;
    uint v_405;
    bool v_406;
    bool sc_17;
    uint v_407;
    uint v_408;
    uint v_409;
    uint FloatToBF16_ret;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    uint v_417;
    bool sc_18;
    bool v_418;
    uint TSize_ret_6;
    bool v_419;
    bool sc_19;
    bool v_420;
    bool v_421;
    bool v_422;
    uint v_423;
    uint v_424;
    uint v_425;
    uint LoadBits_ret_5;
    bool v_426;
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
    uint v_441;
    uint v_442;
    uint v_443;
    uint v_444;
    uint v_445;
    uint v_446;
    uint v_447;
    uint v_448;
    uint v_449;
    bool v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    float v_454;
    float HalfToFloat_ret_5;
    bool v_455;
    bool v_456;
    float v_457;
    float v_458;
    float v_459;
    uint v_460;
    uint v_461;
    float v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    uint v_466;
    uint v_467;
    float v_468;
    float BitsToFloat_ret_5;
    bool v_469;
    uint v_470;
    float v_471;
    float v_472;
    float cond_2;
    float v_473;
    float v_474;
    uint v_475;
    uint v_476;
    bool sc_20;
    bool v_477;
    uint TSize_ret_7;
    bool v_478;
    bool sc_21;
    bool v_479;
    bool v_480;
    bool v_481;
    uint v_482;
    uint v_483;
    uint v_484;
    uint LoadBits_ret_6;
    bool v_485;
    uint v_486;
    uint v_487;
    uint v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint v_492;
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
    bool v_509;
    uint v_510;
    uint v_511;
    uint v_512;
    float v_513;
    float HalfToFloat_ret_6;
    bool v_514;
    bool v_515;
    float v_516;
    float v_517;
    float v_518;
    uint v_519;
    uint v_520;
    float v_521;
    uint v_522;
    uint v_523;
    uint v_524;
    uint v_525;
    uint v_526;
    float v_527;
    float BitsToFloat_ret_6;
    bool v_528;
    uint v_529;
    float v_530;
    float v_531;
    float v_532;
    float y_2;
    bool sc_22;
    uint v_533;
    uint v_534;
    bool sc_23;
    bool v_535;
    uint TSize_ret_8;
    bool v_536;
    bool sc_24;
    bool v_537;
    bool v_538;
    bool v_539;
    uint v_540;
    uint v_541;
    uint v_542;
    uint LoadBits_ret_7;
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
    uint v_555;
    uint v_556;
    uint v_557;
    uint v_558;
    uint v_559;
    uint v_560;
    uint v_561;
    uint v_562;
    uint v_563;
    uint v_564;
    uint v_565;
    uint v_566;
    bool v_567;
    uint v_568;
    uint v_569;
    uint v_570;
    float v_571;
    float HalfToFloat_ret_7;
    bool v_572;
    bool v_573;
    float v_574;
    float v_575;
    float v_576;
    uint v_577;
    uint v_578;
    float v_579;
    uint v_580;
    uint v_581;
    uint v_582;
    uint v_583;
    uint v_584;
    float v_585;
    float BitsToFloat_ret_7;
    bool v_586;
    uint v_587;
    float v_588;
    float v_589;
    float v_590;
    float y_3;
    uint v_591;
    uint v_592;
    uint v_593;
    uint v_594;
    bool v_595;
    uint v_596;
    uint FloatToHalf_ret_1;
    bool v_597;
    uint v_598;
    bool v_599;
    uint v_600;
    bool v_601;
    uint v_602;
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
    bool v_613;
    bool sc_25;
    bool v_614;
    uint v_615;
    bool v_616;
    bool sc_26;
    uint v_617;
    uint q_3;
    uint v_618;
    uint v_619;
    uint v_620;
    uint v_621;
    uint v_622;
    uint v_623;
    uint v_624;
    bool v_625;
    bool sc_27;
    bool v_626;
    uint v_627;
    bool v_628;
    bool sc_28;
    uint v_629;
    uint q_4;
    uint v_630;
    uint FloatToBits_ret_1;
    bool v_631;
    uint v_632;
    uint v_633;
    bool v_634;
    uint v_635;
    bool v_636;
    bool sc_29;
    uint v_637;
    uint v_638;
    uint v_639;
    uint FloatToBF16_ret_1;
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
    uint k_3;
    bool v_652;
    uint v_653;
    uint v_654;
    uint v_655;
    uint v_656;
    uint v_657;
    uint v_658;
    bool sc_30;
    bool v_659;
    uint TSize_ret_9;
    bool v_660;
    bool sc_31;
    bool v_661;
    bool v_662;
    bool v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    uint LoadBits_ret_8;
    bool v_667;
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
    uint v_685;
    uint v_686;
    uint v_687;
    uint v_688;
    uint v_689;
    uint v_690;
    bool v_691;
    uint v_692;
    uint v_693;
    uint v_694;
    float v_695;
    float HalfToFloat_ret_8;
    bool v_696;
    bool v_697;
    float v_698;
    float v_699;
    float v_700;
    uint v_701;
    uint v_702;
    float v_703;
    uint v_704;
    uint v_705;
    uint v_706;
    uint v_707;
    uint v_708;
    float v_709;
    float BitsToFloat_ret_8;
    bool v_710;
    uint v_711;
    float v_712;
    float v_713;
    bool v_714;
    float cond_3;
    float v_715;
    float v_716;
    uint v_717;
    bool v_718;
    uint v_719;
    uint v_720;
    bool sc_32;
    bool v_721;
    uint TSize_ret_10;
    bool v_722;
    bool sc_33;
    bool v_723;
    bool v_724;
    bool v_725;
    uint v_726;
    uint v_727;
    uint v_728;
    uint LoadBits_ret_9;
    bool v_729;
    uint v_730;
    uint v_731;
    uint v_732;
    uint v_733;
    uint v_734;
    uint v_735;
    uint v_736;
    uint v_737;
    uint v_738;
    uint v_739;
    uint v_740;
    uint v_741;
    uint v_742;
    uint v_743;
    uint v_744;
    uint v_745;
    uint v_746;
    uint v_747;
    uint v_748;
    uint v_749;
    uint v_750;
    uint v_751;
    uint v_752;
    bool v_753;
    uint v_754;
    uint v_755;
    uint v_756;
    float v_757;
    float HalfToFloat_ret_9;
    bool v_758;
    bool v_759;
    float v_760;
    float v_761;
    float v_762;
    uint v_763;
    uint v_764;
    float v_765;
    uint v_766;
    uint v_767;
    uint v_768;
    uint v_769;
    uint v_770;
    float v_771;
    float BitsToFloat_ret_9;
    bool v_772;
    uint v_773;
    float v_774;
    float v_775;
    float v_776;
    float y_4;
    uint v_777;
    bool v_778;
    bool sc_34;
    uint v_779;
    uint v_780;
    bool sc_35;
    bool v_781;
    uint TSize_ret_11;
    bool v_782;
    bool sc_36;
    bool v_783;
    bool v_784;
    bool v_785;
    uint v_786;
    uint v_787;
    uint v_788;
    uint LoadBits_ret_10;
    bool v_789;
    uint v_790;
    uint v_791;
    uint v_792;
    uint v_793;
    uint v_794;
    uint v_795;
    uint v_796;
    uint v_797;
    uint v_798;
    uint v_799;
    uint v_800;
    uint v_801;
    uint v_802;
    uint v_803;
    uint v_804;
    uint v_805;
    uint v_806;
    uint v_807;
    uint v_808;
    uint v_809;
    uint v_810;
    uint v_811;
    uint v_812;
    bool v_813;
    uint v_814;
    uint v_815;
    uint v_816;
    float v_817;
    float HalfToFloat_ret_10;
    bool v_818;
    bool v_819;
    float v_820;
    float v_821;
    float v_822;
    uint v_823;
    uint v_824;
    float v_825;
    uint v_826;
    uint v_827;
    uint v_828;
    uint v_829;
    uint v_830;
    float v_831;
    float BitsToFloat_ret_10;
    bool v_832;
    uint v_833;
    float v_834;
    float v_835;
    float v_836;
    float y_5;
    uint v_837;
    uint v_838;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = NmNorm_gid;
    v_2 = NmNorm_tid;
    while (true) {
        v_3 = v_1.y;
        v_4 = np.gridX;
        v_5 = v_3 * v_4;
        v_6 = v_1.x;
        v_7 = v_5 + v_6;
        v_8 = v_2.x;
        v_9 = np.rows;
        v_10 = v_7 >= v_9;
        if (v_10) {
            break;
        }
        v_11 = np.len;
        v_12 = float(v_11);
        v_13 = np.rms;
        v_14 = v_13 == 0u;
        if (v_14) {
            s = 0.0f;
            k = v_8;
            while (true) {
                v_15 = k < v_11;
                if (!(v_15)) {
                    break;
                }
                v_16 = np.ty;
                v_17 = np.xoff;
                v_18 = v_7 * v_11;
                v_19 = v_17 + v_18;
                v_20 = v_19 + k;
                while (true) {
                    v_21 = v_16 == 1u;
                    if (v_21) {
                        sc = v_21;
                    } else {
                        v_22 = v_16 == 2u;
                        sc = v_22;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_23 = v_16 == 6u;
                    if (v_23) {
                        sc_1 = v_23;
                    } else {
                        v_24 = v_16 == 7u;
                        sc_1 = v_24;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_25 = v_16 == 5u;
                    if (v_25) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_26 = TSize_ret == 4u;
                    if (v_26) {
                        v_27 = v_20 * 4u;
                        v_28 = v_27 >> 2u;
                        v_29 = NX.data[v_28];
                        LoadBits_ret = v_29;
                        break;
                    }
                    v_30 = TSize_ret == 2u;
                    if (v_30) {
                        v_31 = v_20 >> 1u;
                        v_32 = v_31 * 4u;
                        v_33 = v_32 >> 2u;
                        v_34 = NX.data[v_33];
                        v_35 = v_20 & 1u;
                        v_36 = v_35 * 16u;
                        v_37 = v_36 & 31u;
                        v_38 = v_34 >> ((v_37 & 31u));
                        v_39 = v_38 & 65535u;
                        LoadBits_ret = v_39;
                        break;
                    }
                    v_40 = v_20 >> 2u;
                    v_41 = v_40 * 4u;
                    v_42 = v_41 >> 2u;
                    v_43 = NX.data[v_42];
                    v_44 = v_20 & 3u;
                    v_45 = v_44 * 8u;
                    v_46 = v_45 & 31u;
                    v_47 = v_43 >> ((v_46 & 31u));
                    v_48 = v_47 & 255u;
                    LoadBits_ret = v_48;
                    break;
                }
                while (true) {
                    if (v_21) {
                        while (true) {
                            v_49 = LoadBits_ret & 32768u;
                            v_50 = v_49 << 16u;
                            v_51 = LoadBits_ret >> 10u;
                            v_52 = v_51 & 31u;
                            v_53 = LoadBits_ret & 1023u;
                            v_54 = v_52 == 31u;
                            if (v_54) {
                                v_55 = v_50 | 2139095040u;
                                v_56 = v_53 << 13u;
                                v_57 = v_55 | v_56;
                                v_58 = as_type<float>(v_57);
                                HalfToFloat_ret = v_58;
                                break;
                            }
                            v_59 = v_52 == 0u;
                            if (v_59) {
                                v_60 = v_53 == 0u;
                                if (v_60) {
                                    v_61 = as_type<float>(v_50);
                                    HalfToFloat_ret = v_61;
                                    break;
                                }
                                v_62 = float(v_53);
                                v_63 = v_62 * (5.9604645e-08f);
                                v_64 = as_type<uint>(v_63);
                                v_65 = v_64 | v_50;
                                v_66 = as_type<float>(v_65);
                                HalfToFloat_ret = v_66;
                                break;
                            }
                            v_67 = v_52 + 112u;
                            v_68 = v_67 << 23u;
                            v_69 = v_50 | v_68;
                            v_70 = v_53 << 13u;
                            v_71 = v_69 | v_70;
                            v_72 = as_type<float>(v_71);
                            HalfToFloat_ret = v_72;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_73 = v_16 == 2u;
                    if (v_73) {
                        v_74 = LoadBits_ret << 16u;
                        v_75 = as_type<float>(v_74);
                        BitsToFloat_ret = v_75;
                        break;
                    }
                    v_76 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_76;
                    break;
                }
                v_77 = s + BitsToFloat_ret;
                v_78 = k + 256u;
                s = v_77;
                k = v_78;
            }
            nsh[v_8] = s;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s_1 = 128u;
            while (true) {
                v_79 = s_1 > 0u;
                if (!(v_79)) {
                    break;
                }
                v_80 = v_8 < s_1;
                if (v_80) {
                    v_81 = nsh[v_8];
                    v_82 = v_8 + s_1;
                    v_83 = nsh[v_82];
                    v_84 = v_81 + v_83;
                    nsh[v_8] = v_84;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_85 = s_1 >> 1u;
                s_1 = v_85;
            }
            v_86 = nsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_87 = v_86 / v_12;
            mean = v_87;
        } else {
            mean = 0.0f;
        }
        q = 0.0f;
        k_1 = v_8;
        while (true) {
            v_88 = k_1 < v_11;
            if (!(v_88)) {
                break;
            }
            v_89 = np.ty;
            v_90 = np.xoff;
            v_91 = v_7 * v_11;
            v_92 = v_90 + v_91;
            v_93 = v_92 + k_1;
            while (true) {
                v_94 = v_89 == 1u;
                if (v_94) {
                    sc_2 = v_94;
                } else {
                    v_95 = v_89 == 2u;
                    sc_2 = v_95;
                }
                if (sc_2) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_96 = v_89 == 6u;
                if (v_96) {
                    sc_3 = v_96;
                } else {
                    v_97 = v_89 == 7u;
                    sc_3 = v_97;
                }
                if (sc_3) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_98 = v_89 == 5u;
                if (v_98) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_99 = TSize_ret_1 == 4u;
                if (v_99) {
                    v_100 = v_93 * 4u;
                    v_101 = v_100 >> 2u;
                    v_102 = NX.data[v_101];
                    LoadBits_ret_1 = v_102;
                    break;
                }
                v_103 = TSize_ret_1 == 2u;
                if (v_103) {
                    v_104 = v_93 >> 1u;
                    v_105 = v_104 * 4u;
                    v_106 = v_105 >> 2u;
                    v_107 = NX.data[v_106];
                    v_108 = v_93 & 1u;
                    v_109 = v_108 * 16u;
                    v_110 = v_109 & 31u;
                    v_111 = v_107 >> ((v_110 & 31u));
                    v_112 = v_111 & 65535u;
                    LoadBits_ret_1 = v_112;
                    break;
                }
                v_113 = v_93 >> 2u;
                v_114 = v_113 * 4u;
                v_115 = v_114 >> 2u;
                v_116 = NX.data[v_115];
                v_117 = v_93 & 3u;
                v_118 = v_117 * 8u;
                v_119 = v_118 & 31u;
                v_120 = v_116 >> ((v_119 & 31u));
                v_121 = v_120 & 255u;
                LoadBits_ret_1 = v_121;
                break;
            }
            while (true) {
                if (v_94) {
                    while (true) {
                        v_122 = LoadBits_ret_1 & 32768u;
                        v_123 = v_122 << 16u;
                        v_124 = LoadBits_ret_1 >> 10u;
                        v_125 = v_124 & 31u;
                        v_126 = LoadBits_ret_1 & 1023u;
                        v_127 = v_125 == 31u;
                        if (v_127) {
                            v_128 = v_123 | 2139095040u;
                            v_129 = v_126 << 13u;
                            v_130 = v_128 | v_129;
                            v_131 = as_type<float>(v_130);
                            HalfToFloat_ret_1 = v_131;
                            break;
                        }
                        v_132 = v_125 == 0u;
                        if (v_132) {
                            v_133 = v_126 == 0u;
                            if (v_133) {
                                v_134 = as_type<float>(v_123);
                                HalfToFloat_ret_1 = v_134;
                                break;
                            }
                            v_135 = float(v_126);
                            v_136 = v_135 * (5.9604645e-08f);
                            v_137 = as_type<uint>(v_136);
                            v_138 = v_137 | v_123;
                            v_139 = as_type<float>(v_138);
                            HalfToFloat_ret_1 = v_139;
                            break;
                        }
                        v_140 = v_125 + 112u;
                        v_141 = v_140 << 23u;
                        v_142 = v_123 | v_141;
                        v_143 = v_126 << 13u;
                        v_144 = v_142 | v_143;
                        v_145 = as_type<float>(v_144);
                        HalfToFloat_ret_1 = v_145;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_146 = v_89 == 2u;
                if (v_146) {
                    v_147 = LoadBits_ret_1 << 16u;
                    v_148 = as_type<float>(v_147);
                    BitsToFloat_ret_1 = v_148;
                    break;
                }
                v_149 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_149;
                break;
            }
            v_150 = v_13 != 0u;
            if (v_150) {
                cond = BitsToFloat_ret_1;
            } else {
                v_151 = BitsToFloat_ret_1 - mean;
                cond = v_151;
            }
            v_152 = cond * cond;
            v_153 = q + v_152;
            v_154 = k_1 + 256u;
            q = v_153;
            k_1 = v_154;
        }
        nsh[v_8] = q;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s_2 = 128u;
        while (true) {
            v_155 = s_2 > 0u;
            if (!(v_155)) {
                break;
            }
            v_156 = v_8 < s_2;
            if (v_156) {
                v_157 = nsh[v_8];
                v_158 = v_8 + s_2;
                v_159 = nsh[v_158];
                v_160 = v_157 + v_159;
                nsh[v_8] = v_160;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_161 = s_2 >> 1u;
            s_2 = v_161;
        }
        v_162 = nsh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_163 = v_162 / v_12;
        v_164 = np.eps;
        v_165 = v_163 + v_164;
        v_166 = sqrt(v_165);
        v_167 = 1.0f / v_166;
        v_168 = np.ooff;
        v_169 = v_7 * v_11;
        v_170 = v_168 + v_169;
        v_171 = np.ty;
        while (true) {
            v_172 = v_171 == 1u;
            if (v_172) {
                sc_4 = v_172;
            } else {
                v_173 = v_171 == 2u;
                sc_4 = v_173;
            }
            if (sc_4) {
                TSize_ret_2 = 2u;
                break;
            }
            v_174 = v_171 == 6u;
            if (v_174) {
                sc_5 = v_174;
            } else {
                v_175 = v_171 == 7u;
                sc_5 = v_175;
            }
            if (sc_5) {
                TSize_ret_2 = 1u;
                break;
            }
            v_176 = v_171 == 5u;
            if (v_176) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        v_177 = TSize_ret_2 == 2u;
        if (v_177) {
            v_178 = 2u * v_8;
            k_2 = v_178;
            while (true) {
                v_179 = k_2 < v_11;
                if (!(v_179)) {
                    break;
                }
                v_180 = np.xoff;
                v_181 = v_180 + v_169;
                v_182 = v_181 + k_2;
                while (true) {
                    if (v_172) {
                        sc_6 = v_172;
                    } else {
                        v_183 = v_171 == 2u;
                        sc_6 = v_183;
                    }
                    if (sc_6) {
                        TSize_ret_3 = 2u;
                        break;
                    }
                    v_184 = v_171 == 6u;
                    if (v_184) {
                        sc_7 = v_184;
                    } else {
                        v_185 = v_171 == 7u;
                        sc_7 = v_185;
                    }
                    if (sc_7) {
                        TSize_ret_3 = 1u;
                        break;
                    }
                    v_186 = v_171 == 5u;
                    if (v_186) {
                        TSize_ret_3 = 8u;
                        break;
                    }
                    TSize_ret_3 = 4u;
                    break;
                }
                while (true) {
                    v_187 = TSize_ret_3 == 4u;
                    if (v_187) {
                        v_188 = v_182 * 4u;
                        v_189 = v_188 >> 2u;
                        v_190 = NX.data[v_189];
                        LoadBits_ret_2 = v_190;
                        break;
                    }
                    v_191 = TSize_ret_3 == 2u;
                    if (v_191) {
                        v_192 = v_182 >> 1u;
                        v_193 = v_192 * 4u;
                        v_194 = v_193 >> 2u;
                        v_195 = NX.data[v_194];
                        v_196 = v_182 & 1u;
                        v_197 = v_196 * 16u;
                        v_198 = v_197 & 31u;
                        v_199 = v_195 >> ((v_198 & 31u));
                        v_200 = v_199 & 65535u;
                        LoadBits_ret_2 = v_200;
                        break;
                    }
                    v_201 = v_182 >> 2u;
                    v_202 = v_201 * 4u;
                    v_203 = v_202 >> 2u;
                    v_204 = NX.data[v_203];
                    v_205 = v_182 & 3u;
                    v_206 = v_205 * 8u;
                    v_207 = v_206 & 31u;
                    v_208 = v_204 >> ((v_207 & 31u));
                    v_209 = v_208 & 255u;
                    LoadBits_ret_2 = v_209;
                    break;
                }
                while (true) {
                    if (v_172) {
                        while (true) {
                            v_210 = LoadBits_ret_2 & 32768u;
                            v_211 = v_210 << 16u;
                            v_212 = LoadBits_ret_2 >> 10u;
                            v_213 = v_212 & 31u;
                            v_214 = LoadBits_ret_2 & 1023u;
                            v_215 = v_213 == 31u;
                            if (v_215) {
                                v_216 = v_211 | 2139095040u;
                                v_217 = v_214 << 13u;
                                v_218 = v_216 | v_217;
                                v_219 = as_type<float>(v_218);
                                HalfToFloat_ret_2 = v_219;
                                break;
                            }
                            v_220 = v_213 == 0u;
                            if (v_220) {
                                v_221 = v_214 == 0u;
                                if (v_221) {
                                    v_222 = as_type<float>(v_211);
                                    HalfToFloat_ret_2 = v_222;
                                    break;
                                }
                                v_223 = float(v_214);
                                v_224 = v_223 * (5.9604645e-08f);
                                v_225 = as_type<uint>(v_224);
                                v_226 = v_225 | v_211;
                                v_227 = as_type<float>(v_226);
                                HalfToFloat_ret_2 = v_227;
                                break;
                            }
                            v_228 = v_213 + 112u;
                            v_229 = v_228 << 23u;
                            v_230 = v_211 | v_229;
                            v_231 = v_214 << 13u;
                            v_232 = v_230 | v_231;
                            v_233 = as_type<float>(v_232);
                            HalfToFloat_ret_2 = v_233;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_234 = v_171 == 2u;
                    if (v_234) {
                        v_235 = LoadBits_ret_2 << 16u;
                        v_236 = as_type<float>(v_235);
                        BitsToFloat_ret_2 = v_236;
                        break;
                    }
                    v_237 = as_type<float>(LoadBits_ret_2);
                    BitsToFloat_ret_2 = v_237;
                    break;
                }
                v_238 = v_13 != 0u;
                if (v_238) {
                    cond_1 = BitsToFloat_ret_2;
                } else {
                    v_239 = BitsToFloat_ret_2 - mean;
                    cond_1 = v_239;
                }
                v_240 = cond_1 * v_167;
                v_241 = np.hasScale;
                v_242 = v_241 != 0u;
                if (v_242) {
                    v_243 = np.soff;
                    v_244 = v_243 + k_2;
                    while (true) {
                        if (v_172) {
                            sc_8 = v_172;
                        } else {
                            v_245 = v_171 == 2u;
                            sc_8 = v_245;
                        }
                        if (sc_8) {
                            TSize_ret_4 = 2u;
                            break;
                        }
                        v_246 = v_171 == 6u;
                        if (v_246) {
                            sc_9 = v_246;
                        } else {
                            v_247 = v_171 == 7u;
                            sc_9 = v_247;
                        }
                        if (sc_9) {
                            TSize_ret_4 = 1u;
                            break;
                        }
                        v_248 = v_171 == 5u;
                        if (v_248) {
                            TSize_ret_4 = 8u;
                            break;
                        }
                        TSize_ret_4 = 4u;
                        break;
                    }
                    while (true) {
                        v_249 = TSize_ret_4 == 4u;
                        if (v_249) {
                            v_250 = v_244 * 4u;
                            v_251 = v_250 >> 2u;
                            v_252 = NS.data[v_251];
                            LoadBits_ret_3 = v_252;
                            break;
                        }
                        v_253 = TSize_ret_4 == 2u;
                        if (v_253) {
                            v_254 = v_244 >> 1u;
                            v_255 = v_254 * 4u;
                            v_256 = v_255 >> 2u;
                            v_257 = NS.data[v_256];
                            v_258 = v_244 & 1u;
                            v_259 = v_258 * 16u;
                            v_260 = v_259 & 31u;
                            v_261 = v_257 >> ((v_260 & 31u));
                            v_262 = v_261 & 65535u;
                            LoadBits_ret_3 = v_262;
                            break;
                        }
                        v_263 = v_244 >> 2u;
                        v_264 = v_263 * 4u;
                        v_265 = v_264 >> 2u;
                        v_266 = NS.data[v_265];
                        v_267 = v_244 & 3u;
                        v_268 = v_267 * 8u;
                        v_269 = v_268 & 31u;
                        v_270 = v_266 >> ((v_269 & 31u));
                        v_271 = v_270 & 255u;
                        LoadBits_ret_3 = v_271;
                        break;
                    }
                    while (true) {
                        if (v_172) {
                            while (true) {
                                v_272 = LoadBits_ret_3 & 32768u;
                                v_273 = v_272 << 16u;
                                v_274 = LoadBits_ret_3 >> 10u;
                                v_275 = v_274 & 31u;
                                v_276 = LoadBits_ret_3 & 1023u;
                                v_277 = v_275 == 31u;
                                if (v_277) {
                                    v_278 = v_273 | 2139095040u;
                                    v_279 = v_276 << 13u;
                                    v_280 = v_278 | v_279;
                                    v_281 = as_type<float>(v_280);
                                    HalfToFloat_ret_3 = v_281;
                                    break;
                                }
                                v_282 = v_275 == 0u;
                                if (v_282) {
                                    v_283 = v_276 == 0u;
                                    if (v_283) {
                                        v_284 = as_type<float>(v_273);
                                        HalfToFloat_ret_3 = v_284;
                                        break;
                                    }
                                    v_285 = float(v_276);
                                    v_286 = v_285 * (5.9604645e-08f);
                                    v_287 = as_type<uint>(v_286);
                                    v_288 = v_287 | v_273;
                                    v_289 = as_type<float>(v_288);
                                    HalfToFloat_ret_3 = v_289;
                                    break;
                                }
                                v_290 = v_275 + 112u;
                                v_291 = v_290 << 23u;
                                v_292 = v_273 | v_291;
                                v_293 = v_276 << 13u;
                                v_294 = v_292 | v_293;
                                v_295 = as_type<float>(v_294);
                                HalfToFloat_ret_3 = v_295;
                                break;
                            }
                            BitsToFloat_ret_3 = HalfToFloat_ret_3;
                            break;
                        }
                        v_296 = v_171 == 2u;
                        if (v_296) {
                            v_297 = LoadBits_ret_3 << 16u;
                            v_298 = as_type<float>(v_297);
                            BitsToFloat_ret_3 = v_298;
                            break;
                        }
                        v_299 = as_type<float>(LoadBits_ret_3);
                        BitsToFloat_ret_3 = v_299;
                        break;
                    }
                    v_300 = v_240 * BitsToFloat_ret_3;
                    y = v_300;
                } else {
                    y = v_240;
                }
                v_301 = np.hasBias;
                v_302 = v_301 != 0u;
                if (v_302) {
                    sc_10 = v_14;
                } else {
                    sc_10 = v_302;
                }
                if (sc_10) {
                    v_303 = np.boff;
                    v_304 = v_303 + k_2;
                    while (true) {
                        if (v_172) {
                            sc_11 = v_172;
                        } else {
                            v_305 = v_171 == 2u;
                            sc_11 = v_305;
                        }
                        if (sc_11) {
                            TSize_ret_5 = 2u;
                            break;
                        }
                        v_306 = v_171 == 6u;
                        if (v_306) {
                            sc_12 = v_306;
                        } else {
                            v_307 = v_171 == 7u;
                            sc_12 = v_307;
                        }
                        if (sc_12) {
                            TSize_ret_5 = 1u;
                            break;
                        }
                        v_308 = v_171 == 5u;
                        if (v_308) {
                            TSize_ret_5 = 8u;
                            break;
                        }
                        TSize_ret_5 = 4u;
                        break;
                    }
                    while (true) {
                        v_309 = TSize_ret_5 == 4u;
                        if (v_309) {
                            v_310 = v_304 * 4u;
                            v_311 = v_310 >> 2u;
                            v_312 = NB.data[v_311];
                            LoadBits_ret_4 = v_312;
                            break;
                        }
                        v_313 = TSize_ret_5 == 2u;
                        if (v_313) {
                            v_314 = v_304 >> 1u;
                            v_315 = v_314 * 4u;
                            v_316 = v_315 >> 2u;
                            v_317 = NB.data[v_316];
                            v_318 = v_304 & 1u;
                            v_319 = v_318 * 16u;
                            v_320 = v_319 & 31u;
                            v_321 = v_317 >> ((v_320 & 31u));
                            v_322 = v_321 & 65535u;
                            LoadBits_ret_4 = v_322;
                            break;
                        }
                        v_323 = v_304 >> 2u;
                        v_324 = v_323 * 4u;
                        v_325 = v_324 >> 2u;
                        v_326 = NB.data[v_325];
                        v_327 = v_304 & 3u;
                        v_328 = v_327 * 8u;
                        v_329 = v_328 & 31u;
                        v_330 = v_326 >> ((v_329 & 31u));
                        v_331 = v_330 & 255u;
                        LoadBits_ret_4 = v_331;
                        break;
                    }
                    while (true) {
                        if (v_172) {
                            while (true) {
                                v_332 = LoadBits_ret_4 & 32768u;
                                v_333 = v_332 << 16u;
                                v_334 = LoadBits_ret_4 >> 10u;
                                v_335 = v_334 & 31u;
                                v_336 = LoadBits_ret_4 & 1023u;
                                v_337 = v_335 == 31u;
                                if (v_337) {
                                    v_338 = v_333 | 2139095040u;
                                    v_339 = v_336 << 13u;
                                    v_340 = v_338 | v_339;
                                    v_341 = as_type<float>(v_340);
                                    HalfToFloat_ret_4 = v_341;
                                    break;
                                }
                                v_342 = v_335 == 0u;
                                if (v_342) {
                                    v_343 = v_336 == 0u;
                                    if (v_343) {
                                        v_344 = as_type<float>(v_333);
                                        HalfToFloat_ret_4 = v_344;
                                        break;
                                    }
                                    v_345 = float(v_336);
                                    v_346 = v_345 * (5.9604645e-08f);
                                    v_347 = as_type<uint>(v_346);
                                    v_348 = v_347 | v_333;
                                    v_349 = as_type<float>(v_348);
                                    HalfToFloat_ret_4 = v_349;
                                    break;
                                }
                                v_350 = v_335 + 112u;
                                v_351 = v_350 << 23u;
                                v_352 = v_333 | v_351;
                                v_353 = v_336 << 13u;
                                v_354 = v_352 | v_353;
                                v_355 = as_type<float>(v_354);
                                HalfToFloat_ret_4 = v_355;
                                break;
                            }
                            BitsToFloat_ret_4 = HalfToFloat_ret_4;
                            break;
                        }
                        v_356 = v_171 == 2u;
                        if (v_356) {
                            v_357 = LoadBits_ret_4 << 16u;
                            v_358 = as_type<float>(v_357);
                            BitsToFloat_ret_4 = v_358;
                            break;
                        }
                        v_359 = as_type<float>(LoadBits_ret_4);
                        BitsToFloat_ret_4 = v_359;
                        break;
                    }
                    v_360 = y + BitsToFloat_ret_4;
                    y_1 = v_360;
                } else {
                    y_1 = y;
                }
                while (true) {
                    if (v_172) {
                        while (true) {
                            v_361 = as_type<uint>(y_1);
                            v_362 = v_361 >> 16u;
                            v_363 = v_362 & 32768u;
                            v_364 = v_361 & 2147483647u;
                            v_365 = v_364 > 2139095040u;
                            if (v_365) {
                                v_366 = v_363 | 32256u;
                                FloatToHalf_ret = v_366;
                                break;
                            }
                            v_367 = v_364 >= 1199566848u;
                            if (v_367) {
                                v_368 = v_363 | 31744u;
                                FloatToHalf_ret = v_368;
                                break;
                            }
                            v_369 = v_364 < 855638017u;
                            if (v_369) {
                                FloatToHalf_ret = v_363;
                                break;
                            }
                            v_370 = v_364 >> 23u;
                            v_371 = v_370 < 113u;
                            if (v_371) {
                                v_372 = v_364 & 8388607u;
                                v_373 = v_372 | 8388608u;
                                v_374 = 126u - v_370;
                                v_375 = v_374 & 31u;
                                v_376 = v_373 >> ((v_375 & 31u));
                                v_377 = 1u << ((v_375 & 31u));
                                v_378 = v_377 - 1u;
                                v_379 = v_373 & v_378;
                                v_380 = v_374 - 1u;
                                v_381 = v_380 & 31u;
                                v_382 = 1u << ((v_381 & 31u));
                                v_383 = v_379 > v_382;
                                if (v_383) {
                                    sc_13 = v_383;
                                } else {
                                    v_384 = v_379 == v_382;
                                    if (v_384) {
                                        v_385 = v_376 & 1u;
                                        v_386 = v_385 != 0u;
                                        sc_14 = v_386;
                                    } else {
                                        sc_14 = v_384;
                                    }
                                    sc_13 = sc_14;
                                }
                                if (sc_13) {
                                    v_387 = v_376 + 1u;
                                    q_1 = v_387;
                                } else {
                                    q_1 = v_376;
                                }
                                v_388 = v_363 | q_1;
                                FloatToHalf_ret = v_388;
                                break;
                            }
                            v_389 = v_364 & 8388607u;
                            v_390 = v_370 - 112u;
                            v_391 = v_390 << 10u;
                            v_392 = v_389 >> 13u;
                            v_393 = v_391 | v_392;
                            v_394 = v_389 & 8191u;
                            v_395 = v_394 > 4096u;
                            if (v_395) {
                                sc_15 = v_395;
                            } else {
                                v_396 = v_394 == 4096u;
                                if (v_396) {
                                    v_397 = v_393 & 1u;
                                    v_398 = v_397 != 0u;
                                    sc_16 = v_398;
                                } else {
                                    sc_16 = v_396;
                                }
                                sc_15 = sc_16;
                            }
                            if (sc_15) {
                                v_399 = v_393 + 1u;
                                q_2 = v_399;
                            } else {
                                q_2 = v_393;
                            }
                            v_400 = v_363 | q_2;
                            FloatToHalf_ret = v_400;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_401 = v_171 == 2u;
                    if (v_401) {
                        while (true) {
                            v_402 = as_type<uint>(y_1);
                            v_403 = v_402 & 2139095040u;
                            v_404 = v_403 == 2139095040u;
                            if (v_404) {
                                v_405 = v_402 & 8388607u;
                                v_406 = v_405 != 0u;
                                sc_17 = v_406;
                            } else {
                                sc_17 = v_404;
                            }
                            if (sc_17) {
                                v_407 = v_402 >> 16u;
                                v_408 = v_407 | 64u;
                                v_409 = v_408 & 65535u;
                                FloatToBF16_ret = v_409;
                                break;
                            }
                            v_410 = v_402 + 32767u;
                            v_411 = v_402 >> 16u;
                            v_412 = v_411 & 1u;
                            v_413 = v_410 + v_412;
                            v_414 = v_413 >> 16u;
                            FloatToBF16_ret = v_414;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_415 = as_type<uint>(y_1);
                    FloatToBits_ret = v_415;
                    break;
                }
                v_416 = k_2 + 1u;
                v_417 = v_181 + v_416;
                while (true) {
                    if (v_172) {
                        sc_18 = v_172;
                    } else {
                        v_418 = v_171 == 2u;
                        sc_18 = v_418;
                    }
                    if (sc_18) {
                        TSize_ret_6 = 2u;
                        break;
                    }
                    v_419 = v_171 == 6u;
                    if (v_419) {
                        sc_19 = v_419;
                    } else {
                        v_420 = v_171 == 7u;
                        sc_19 = v_420;
                    }
                    if (sc_19) {
                        TSize_ret_6 = 1u;
                        break;
                    }
                    v_421 = v_171 == 5u;
                    if (v_421) {
                        TSize_ret_6 = 8u;
                        break;
                    }
                    TSize_ret_6 = 4u;
                    break;
                }
                while (true) {
                    v_422 = TSize_ret_6 == 4u;
                    if (v_422) {
                        v_423 = v_417 * 4u;
                        v_424 = v_423 >> 2u;
                        v_425 = NX.data[v_424];
                        LoadBits_ret_5 = v_425;
                        break;
                    }
                    v_426 = TSize_ret_6 == 2u;
                    if (v_426) {
                        v_427 = v_417 >> 1u;
                        v_428 = v_427 * 4u;
                        v_429 = v_428 >> 2u;
                        v_430 = NX.data[v_429];
                        v_431 = v_417 & 1u;
                        v_432 = v_431 * 16u;
                        v_433 = v_432 & 31u;
                        v_434 = v_430 >> ((v_433 & 31u));
                        v_435 = v_434 & 65535u;
                        LoadBits_ret_5 = v_435;
                        break;
                    }
                    v_436 = v_417 >> 2u;
                    v_437 = v_436 * 4u;
                    v_438 = v_437 >> 2u;
                    v_439 = NX.data[v_438];
                    v_440 = v_417 & 3u;
                    v_441 = v_440 * 8u;
                    v_442 = v_441 & 31u;
                    v_443 = v_439 >> ((v_442 & 31u));
                    v_444 = v_443 & 255u;
                    LoadBits_ret_5 = v_444;
                    break;
                }
                while (true) {
                    if (v_172) {
                        while (true) {
                            v_445 = LoadBits_ret_5 & 32768u;
                            v_446 = v_445 << 16u;
                            v_447 = LoadBits_ret_5 >> 10u;
                            v_448 = v_447 & 31u;
                            v_449 = LoadBits_ret_5 & 1023u;
                            v_450 = v_448 == 31u;
                            if (v_450) {
                                v_451 = v_446 | 2139095040u;
                                v_452 = v_449 << 13u;
                                v_453 = v_451 | v_452;
                                v_454 = as_type<float>(v_453);
                                HalfToFloat_ret_5 = v_454;
                                break;
                            }
                            v_455 = v_448 == 0u;
                            if (v_455) {
                                v_456 = v_449 == 0u;
                                if (v_456) {
                                    v_457 = as_type<float>(v_446);
                                    HalfToFloat_ret_5 = v_457;
                                    break;
                                }
                                v_458 = float(v_449);
                                v_459 = v_458 * (5.9604645e-08f);
                                v_460 = as_type<uint>(v_459);
                                v_461 = v_460 | v_446;
                                v_462 = as_type<float>(v_461);
                                HalfToFloat_ret_5 = v_462;
                                break;
                            }
                            v_463 = v_448 + 112u;
                            v_464 = v_463 << 23u;
                            v_465 = v_446 | v_464;
                            v_466 = v_449 << 13u;
                            v_467 = v_465 | v_466;
                            v_468 = as_type<float>(v_467);
                            HalfToFloat_ret_5 = v_468;
                            break;
                        }
                        BitsToFloat_ret_5 = HalfToFloat_ret_5;
                        break;
                    }
                    v_469 = v_171 == 2u;
                    if (v_469) {
                        v_470 = LoadBits_ret_5 << 16u;
                        v_471 = as_type<float>(v_470);
                        BitsToFloat_ret_5 = v_471;
                        break;
                    }
                    v_472 = as_type<float>(LoadBits_ret_5);
                    BitsToFloat_ret_5 = v_472;
                    break;
                }
                if (v_238) {
                    cond_2 = BitsToFloat_ret_5;
                } else {
                    v_473 = BitsToFloat_ret_5 - mean;
                    cond_2 = v_473;
                }
                v_474 = cond_2 * v_167;
                if (v_242) {
                    v_475 = np.soff;
                    v_476 = v_475 + v_416;
                    while (true) {
                        if (v_172) {
                            sc_20 = v_172;
                        } else {
                            v_477 = v_171 == 2u;
                            sc_20 = v_477;
                        }
                        if (sc_20) {
                            TSize_ret_7 = 2u;
                            break;
                        }
                        v_478 = v_171 == 6u;
                        if (v_478) {
                            sc_21 = v_478;
                        } else {
                            v_479 = v_171 == 7u;
                            sc_21 = v_479;
                        }
                        if (sc_21) {
                            TSize_ret_7 = 1u;
                            break;
                        }
                        v_480 = v_171 == 5u;
                        if (v_480) {
                            TSize_ret_7 = 8u;
                            break;
                        }
                        TSize_ret_7 = 4u;
                        break;
                    }
                    while (true) {
                        v_481 = TSize_ret_7 == 4u;
                        if (v_481) {
                            v_482 = v_476 * 4u;
                            v_483 = v_482 >> 2u;
                            v_484 = NS.data[v_483];
                            LoadBits_ret_6 = v_484;
                            break;
                        }
                        v_485 = TSize_ret_7 == 2u;
                        if (v_485) {
                            v_486 = v_476 >> 1u;
                            v_487 = v_486 * 4u;
                            v_488 = v_487 >> 2u;
                            v_489 = NS.data[v_488];
                            v_490 = v_476 & 1u;
                            v_491 = v_490 * 16u;
                            v_492 = v_491 & 31u;
                            v_493 = v_489 >> ((v_492 & 31u));
                            v_494 = v_493 & 65535u;
                            LoadBits_ret_6 = v_494;
                            break;
                        }
                        v_495 = v_476 >> 2u;
                        v_496 = v_495 * 4u;
                        v_497 = v_496 >> 2u;
                        v_498 = NS.data[v_497];
                        v_499 = v_476 & 3u;
                        v_500 = v_499 * 8u;
                        v_501 = v_500 & 31u;
                        v_502 = v_498 >> ((v_501 & 31u));
                        v_503 = v_502 & 255u;
                        LoadBits_ret_6 = v_503;
                        break;
                    }
                    while (true) {
                        if (v_172) {
                            while (true) {
                                v_504 = LoadBits_ret_6 & 32768u;
                                v_505 = v_504 << 16u;
                                v_506 = LoadBits_ret_6 >> 10u;
                                v_507 = v_506 & 31u;
                                v_508 = LoadBits_ret_6 & 1023u;
                                v_509 = v_507 == 31u;
                                if (v_509) {
                                    v_510 = v_505 | 2139095040u;
                                    v_511 = v_508 << 13u;
                                    v_512 = v_510 | v_511;
                                    v_513 = as_type<float>(v_512);
                                    HalfToFloat_ret_6 = v_513;
                                    break;
                                }
                                v_514 = v_507 == 0u;
                                if (v_514) {
                                    v_515 = v_508 == 0u;
                                    if (v_515) {
                                        v_516 = as_type<float>(v_505);
                                        HalfToFloat_ret_6 = v_516;
                                        break;
                                    }
                                    v_517 = float(v_508);
                                    v_518 = v_517 * (5.9604645e-08f);
                                    v_519 = as_type<uint>(v_518);
                                    v_520 = v_519 | v_505;
                                    v_521 = as_type<float>(v_520);
                                    HalfToFloat_ret_6 = v_521;
                                    break;
                                }
                                v_522 = v_507 + 112u;
                                v_523 = v_522 << 23u;
                                v_524 = v_505 | v_523;
                                v_525 = v_508 << 13u;
                                v_526 = v_524 | v_525;
                                v_527 = as_type<float>(v_526);
                                HalfToFloat_ret_6 = v_527;
                                break;
                            }
                            BitsToFloat_ret_6 = HalfToFloat_ret_6;
                            break;
                        }
                        v_528 = v_171 == 2u;
                        if (v_528) {
                            v_529 = LoadBits_ret_6 << 16u;
                            v_530 = as_type<float>(v_529);
                            BitsToFloat_ret_6 = v_530;
                            break;
                        }
                        v_531 = as_type<float>(LoadBits_ret_6);
                        BitsToFloat_ret_6 = v_531;
                        break;
                    }
                    v_532 = v_474 * BitsToFloat_ret_6;
                    y_2 = v_532;
                } else {
                    y_2 = v_474;
                }
                if (v_302) {
                    sc_22 = v_14;
                } else {
                    sc_22 = v_302;
                }
                if (sc_22) {
                    v_533 = np.boff;
                    v_534 = v_533 + v_416;
                    while (true) {
                        if (v_172) {
                            sc_23 = v_172;
                        } else {
                            v_535 = v_171 == 2u;
                            sc_23 = v_535;
                        }
                        if (sc_23) {
                            TSize_ret_8 = 2u;
                            break;
                        }
                        v_536 = v_171 == 6u;
                        if (v_536) {
                            sc_24 = v_536;
                        } else {
                            v_537 = v_171 == 7u;
                            sc_24 = v_537;
                        }
                        if (sc_24) {
                            TSize_ret_8 = 1u;
                            break;
                        }
                        v_538 = v_171 == 5u;
                        if (v_538) {
                            TSize_ret_8 = 8u;
                            break;
                        }
                        TSize_ret_8 = 4u;
                        break;
                    }
                    while (true) {
                        v_539 = TSize_ret_8 == 4u;
                        if (v_539) {
                            v_540 = v_534 * 4u;
                            v_541 = v_540 >> 2u;
                            v_542 = NB.data[v_541];
                            LoadBits_ret_7 = v_542;
                            break;
                        }
                        v_543 = TSize_ret_8 == 2u;
                        if (v_543) {
                            v_544 = v_534 >> 1u;
                            v_545 = v_544 * 4u;
                            v_546 = v_545 >> 2u;
                            v_547 = NB.data[v_546];
                            v_548 = v_534 & 1u;
                            v_549 = v_548 * 16u;
                            v_550 = v_549 & 31u;
                            v_551 = v_547 >> ((v_550 & 31u));
                            v_552 = v_551 & 65535u;
                            LoadBits_ret_7 = v_552;
                            break;
                        }
                        v_553 = v_534 >> 2u;
                        v_554 = v_553 * 4u;
                        v_555 = v_554 >> 2u;
                        v_556 = NB.data[v_555];
                        v_557 = v_534 & 3u;
                        v_558 = v_557 * 8u;
                        v_559 = v_558 & 31u;
                        v_560 = v_556 >> ((v_559 & 31u));
                        v_561 = v_560 & 255u;
                        LoadBits_ret_7 = v_561;
                        break;
                    }
                    while (true) {
                        if (v_172) {
                            while (true) {
                                v_562 = LoadBits_ret_7 & 32768u;
                                v_563 = v_562 << 16u;
                                v_564 = LoadBits_ret_7 >> 10u;
                                v_565 = v_564 & 31u;
                                v_566 = LoadBits_ret_7 & 1023u;
                                v_567 = v_565 == 31u;
                                if (v_567) {
                                    v_568 = v_563 | 2139095040u;
                                    v_569 = v_566 << 13u;
                                    v_570 = v_568 | v_569;
                                    v_571 = as_type<float>(v_570);
                                    HalfToFloat_ret_7 = v_571;
                                    break;
                                }
                                v_572 = v_565 == 0u;
                                if (v_572) {
                                    v_573 = v_566 == 0u;
                                    if (v_573) {
                                        v_574 = as_type<float>(v_563);
                                        HalfToFloat_ret_7 = v_574;
                                        break;
                                    }
                                    v_575 = float(v_566);
                                    v_576 = v_575 * (5.9604645e-08f);
                                    v_577 = as_type<uint>(v_576);
                                    v_578 = v_577 | v_563;
                                    v_579 = as_type<float>(v_578);
                                    HalfToFloat_ret_7 = v_579;
                                    break;
                                }
                                v_580 = v_565 + 112u;
                                v_581 = v_580 << 23u;
                                v_582 = v_563 | v_581;
                                v_583 = v_566 << 13u;
                                v_584 = v_582 | v_583;
                                v_585 = as_type<float>(v_584);
                                HalfToFloat_ret_7 = v_585;
                                break;
                            }
                            BitsToFloat_ret_7 = HalfToFloat_ret_7;
                            break;
                        }
                        v_586 = v_171 == 2u;
                        if (v_586) {
                            v_587 = LoadBits_ret_7 << 16u;
                            v_588 = as_type<float>(v_587);
                            BitsToFloat_ret_7 = v_588;
                            break;
                        }
                        v_589 = as_type<float>(LoadBits_ret_7);
                        BitsToFloat_ret_7 = v_589;
                        break;
                    }
                    v_590 = y_2 + BitsToFloat_ret_7;
                    y_3 = v_590;
                } else {
                    y_3 = y_2;
                }
                while (true) {
                    if (v_172) {
                        while (true) {
                            v_591 = as_type<uint>(y_3);
                            v_592 = v_591 >> 16u;
                            v_593 = v_592 & 32768u;
                            v_594 = v_591 & 2147483647u;
                            v_595 = v_594 > 2139095040u;
                            if (v_595) {
                                v_596 = v_593 | 32256u;
                                FloatToHalf_ret_1 = v_596;
                                break;
                            }
                            v_597 = v_594 >= 1199566848u;
                            if (v_597) {
                                v_598 = v_593 | 31744u;
                                FloatToHalf_ret_1 = v_598;
                                break;
                            }
                            v_599 = v_594 < 855638017u;
                            if (v_599) {
                                FloatToHalf_ret_1 = v_593;
                                break;
                            }
                            v_600 = v_594 >> 23u;
                            v_601 = v_600 < 113u;
                            if (v_601) {
                                v_602 = v_594 & 8388607u;
                                v_603 = v_602 | 8388608u;
                                v_604 = 126u - v_600;
                                v_605 = v_604 & 31u;
                                v_606 = v_603 >> ((v_605 & 31u));
                                v_607 = 1u << ((v_605 & 31u));
                                v_608 = v_607 - 1u;
                                v_609 = v_603 & v_608;
                                v_610 = v_604 - 1u;
                                v_611 = v_610 & 31u;
                                v_612 = 1u << ((v_611 & 31u));
                                v_613 = v_609 > v_612;
                                if (v_613) {
                                    sc_25 = v_613;
                                } else {
                                    v_614 = v_609 == v_612;
                                    if (v_614) {
                                        v_615 = v_606 & 1u;
                                        v_616 = v_615 != 0u;
                                        sc_26 = v_616;
                                    } else {
                                        sc_26 = v_614;
                                    }
                                    sc_25 = sc_26;
                                }
                                if (sc_25) {
                                    v_617 = v_606 + 1u;
                                    q_3 = v_617;
                                } else {
                                    q_3 = v_606;
                                }
                                v_618 = v_593 | q_3;
                                FloatToHalf_ret_1 = v_618;
                                break;
                            }
                            v_619 = v_594 & 8388607u;
                            v_620 = v_600 - 112u;
                            v_621 = v_620 << 10u;
                            v_622 = v_619 >> 13u;
                            v_623 = v_621 | v_622;
                            v_624 = v_619 & 8191u;
                            v_625 = v_624 > 4096u;
                            if (v_625) {
                                sc_27 = v_625;
                            } else {
                                v_626 = v_624 == 4096u;
                                if (v_626) {
                                    v_627 = v_623 & 1u;
                                    v_628 = v_627 != 0u;
                                    sc_28 = v_628;
                                } else {
                                    sc_28 = v_626;
                                }
                                sc_27 = sc_28;
                            }
                            if (sc_27) {
                                v_629 = v_623 + 1u;
                                q_4 = v_629;
                            } else {
                                q_4 = v_623;
                            }
                            v_630 = v_593 | q_4;
                            FloatToHalf_ret_1 = v_630;
                            break;
                        }
                        FloatToBits_ret_1 = FloatToHalf_ret_1;
                        break;
                    }
                    v_631 = v_171 == 2u;
                    if (v_631) {
                        while (true) {
                            v_632 = as_type<uint>(y_3);
                            v_633 = v_632 & 2139095040u;
                            v_634 = v_633 == 2139095040u;
                            if (v_634) {
                                v_635 = v_632 & 8388607u;
                                v_636 = v_635 != 0u;
                                sc_29 = v_636;
                            } else {
                                sc_29 = v_634;
                            }
                            if (sc_29) {
                                v_637 = v_632 >> 16u;
                                v_638 = v_637 | 64u;
                                v_639 = v_638 & 65535u;
                                FloatToBF16_ret_1 = v_639;
                                break;
                            }
                            v_640 = v_632 + 32767u;
                            v_641 = v_632 >> 16u;
                            v_642 = v_641 & 1u;
                            v_643 = v_640 + v_642;
                            v_644 = v_643 >> 16u;
                            FloatToBF16_ret_1 = v_644;
                            break;
                        }
                        FloatToBits_ret_1 = FloatToBF16_ret_1;
                        break;
                    }
                    v_645 = as_type<uint>(y_3);
                    FloatToBits_ret_1 = v_645;
                    break;
                }
                v_646 = v_170 + k_2;
                v_647 = v_646 * 2u;
                v_648 = v_647 >> 2u;
                v_649 = FloatToBits_ret_1 << 16u;
                v_650 = FloatToBits_ret | v_649;
                NO.data[v_648] = v_650;
                v_651 = k_2 + 512u;
                k_2 = v_651;
            }
            break;
        }
        k_3 = v_8;
        while (true) {
            v_652 = k_3 < v_11;
            if (!(v_652)) {
                break;
            }
            v_653 = v_170 + k_3;
            v_654 = v_653 * 4u;
            v_655 = v_654 >> 2u;
            v_656 = np.xoff;
            v_657 = v_656 + v_169;
            v_658 = v_657 + k_3;
            while (true) {
                if (v_172) {
                    sc_30 = v_172;
                } else {
                    v_659 = v_171 == 2u;
                    sc_30 = v_659;
                }
                if (sc_30) {
                    TSize_ret_9 = 2u;
                    break;
                }
                v_660 = v_171 == 6u;
                if (v_660) {
                    sc_31 = v_660;
                } else {
                    v_661 = v_171 == 7u;
                    sc_31 = v_661;
                }
                if (sc_31) {
                    TSize_ret_9 = 1u;
                    break;
                }
                v_662 = v_171 == 5u;
                if (v_662) {
                    TSize_ret_9 = 8u;
                    break;
                }
                TSize_ret_9 = 4u;
                break;
            }
            while (true) {
                v_663 = TSize_ret_9 == 4u;
                if (v_663) {
                    v_664 = v_658 * 4u;
                    v_665 = v_664 >> 2u;
                    v_666 = NX.data[v_665];
                    LoadBits_ret_8 = v_666;
                    break;
                }
                v_667 = TSize_ret_9 == 2u;
                if (v_667) {
                    v_668 = v_658 >> 1u;
                    v_669 = v_668 * 4u;
                    v_670 = v_669 >> 2u;
                    v_671 = NX.data[v_670];
                    v_672 = v_658 & 1u;
                    v_673 = v_672 * 16u;
                    v_674 = v_673 & 31u;
                    v_675 = v_671 >> ((v_674 & 31u));
                    v_676 = v_675 & 65535u;
                    LoadBits_ret_8 = v_676;
                    break;
                }
                v_677 = v_658 >> 2u;
                v_678 = v_677 * 4u;
                v_679 = v_678 >> 2u;
                v_680 = NX.data[v_679];
                v_681 = v_658 & 3u;
                v_682 = v_681 * 8u;
                v_683 = v_682 & 31u;
                v_684 = v_680 >> ((v_683 & 31u));
                v_685 = v_684 & 255u;
                LoadBits_ret_8 = v_685;
                break;
            }
            while (true) {
                if (v_172) {
                    while (true) {
                        v_686 = LoadBits_ret_8 & 32768u;
                        v_687 = v_686 << 16u;
                        v_688 = LoadBits_ret_8 >> 10u;
                        v_689 = v_688 & 31u;
                        v_690 = LoadBits_ret_8 & 1023u;
                        v_691 = v_689 == 31u;
                        if (v_691) {
                            v_692 = v_687 | 2139095040u;
                            v_693 = v_690 << 13u;
                            v_694 = v_692 | v_693;
                            v_695 = as_type<float>(v_694);
                            HalfToFloat_ret_8 = v_695;
                            break;
                        }
                        v_696 = v_689 == 0u;
                        if (v_696) {
                            v_697 = v_690 == 0u;
                            if (v_697) {
                                v_698 = as_type<float>(v_687);
                                HalfToFloat_ret_8 = v_698;
                                break;
                            }
                            v_699 = float(v_690);
                            v_700 = v_699 * (5.9604645e-08f);
                            v_701 = as_type<uint>(v_700);
                            v_702 = v_701 | v_687;
                            v_703 = as_type<float>(v_702);
                            HalfToFloat_ret_8 = v_703;
                            break;
                        }
                        v_704 = v_689 + 112u;
                        v_705 = v_704 << 23u;
                        v_706 = v_687 | v_705;
                        v_707 = v_690 << 13u;
                        v_708 = v_706 | v_707;
                        v_709 = as_type<float>(v_708);
                        HalfToFloat_ret_8 = v_709;
                        break;
                    }
                    BitsToFloat_ret_8 = HalfToFloat_ret_8;
                    break;
                }
                v_710 = v_171 == 2u;
                if (v_710) {
                    v_711 = LoadBits_ret_8 << 16u;
                    v_712 = as_type<float>(v_711);
                    BitsToFloat_ret_8 = v_712;
                    break;
                }
                v_713 = as_type<float>(LoadBits_ret_8);
                BitsToFloat_ret_8 = v_713;
                break;
            }
            v_714 = v_13 != 0u;
            if (v_714) {
                cond_3 = BitsToFloat_ret_8;
            } else {
                v_715 = BitsToFloat_ret_8 - mean;
                cond_3 = v_715;
            }
            v_716 = cond_3 * v_167;
            v_717 = np.hasScale;
            v_718 = v_717 != 0u;
            if (v_718) {
                v_719 = np.soff;
                v_720 = v_719 + k_3;
                while (true) {
                    if (v_172) {
                        sc_32 = v_172;
                    } else {
                        v_721 = v_171 == 2u;
                        sc_32 = v_721;
                    }
                    if (sc_32) {
                        TSize_ret_10 = 2u;
                        break;
                    }
                    v_722 = v_171 == 6u;
                    if (v_722) {
                        sc_33 = v_722;
                    } else {
                        v_723 = v_171 == 7u;
                        sc_33 = v_723;
                    }
                    if (sc_33) {
                        TSize_ret_10 = 1u;
                        break;
                    }
                    v_724 = v_171 == 5u;
                    if (v_724) {
                        TSize_ret_10 = 8u;
                        break;
                    }
                    TSize_ret_10 = 4u;
                    break;
                }
                while (true) {
                    v_725 = TSize_ret_10 == 4u;
                    if (v_725) {
                        v_726 = v_720 * 4u;
                        v_727 = v_726 >> 2u;
                        v_728 = NS.data[v_727];
                        LoadBits_ret_9 = v_728;
                        break;
                    }
                    v_729 = TSize_ret_10 == 2u;
                    if (v_729) {
                        v_730 = v_720 >> 1u;
                        v_731 = v_730 * 4u;
                        v_732 = v_731 >> 2u;
                        v_733 = NS.data[v_732];
                        v_734 = v_720 & 1u;
                        v_735 = v_734 * 16u;
                        v_736 = v_735 & 31u;
                        v_737 = v_733 >> ((v_736 & 31u));
                        v_738 = v_737 & 65535u;
                        LoadBits_ret_9 = v_738;
                        break;
                    }
                    v_739 = v_720 >> 2u;
                    v_740 = v_739 * 4u;
                    v_741 = v_740 >> 2u;
                    v_742 = NS.data[v_741];
                    v_743 = v_720 & 3u;
                    v_744 = v_743 * 8u;
                    v_745 = v_744 & 31u;
                    v_746 = v_742 >> ((v_745 & 31u));
                    v_747 = v_746 & 255u;
                    LoadBits_ret_9 = v_747;
                    break;
                }
                while (true) {
                    if (v_172) {
                        while (true) {
                            v_748 = LoadBits_ret_9 & 32768u;
                            v_749 = v_748 << 16u;
                            v_750 = LoadBits_ret_9 >> 10u;
                            v_751 = v_750 & 31u;
                            v_752 = LoadBits_ret_9 & 1023u;
                            v_753 = v_751 == 31u;
                            if (v_753) {
                                v_754 = v_749 | 2139095040u;
                                v_755 = v_752 << 13u;
                                v_756 = v_754 | v_755;
                                v_757 = as_type<float>(v_756);
                                HalfToFloat_ret_9 = v_757;
                                break;
                            }
                            v_758 = v_751 == 0u;
                            if (v_758) {
                                v_759 = v_752 == 0u;
                                if (v_759) {
                                    v_760 = as_type<float>(v_749);
                                    HalfToFloat_ret_9 = v_760;
                                    break;
                                }
                                v_761 = float(v_752);
                                v_762 = v_761 * (5.9604645e-08f);
                                v_763 = as_type<uint>(v_762);
                                v_764 = v_763 | v_749;
                                v_765 = as_type<float>(v_764);
                                HalfToFloat_ret_9 = v_765;
                                break;
                            }
                            v_766 = v_751 + 112u;
                            v_767 = v_766 << 23u;
                            v_768 = v_749 | v_767;
                            v_769 = v_752 << 13u;
                            v_770 = v_768 | v_769;
                            v_771 = as_type<float>(v_770);
                            HalfToFloat_ret_9 = v_771;
                            break;
                        }
                        BitsToFloat_ret_9 = HalfToFloat_ret_9;
                        break;
                    }
                    v_772 = v_171 == 2u;
                    if (v_772) {
                        v_773 = LoadBits_ret_9 << 16u;
                        v_774 = as_type<float>(v_773);
                        BitsToFloat_ret_9 = v_774;
                        break;
                    }
                    v_775 = as_type<float>(LoadBits_ret_9);
                    BitsToFloat_ret_9 = v_775;
                    break;
                }
                v_776 = v_716 * BitsToFloat_ret_9;
                y_4 = v_776;
            } else {
                y_4 = v_716;
            }
            v_777 = np.hasBias;
            v_778 = v_777 != 0u;
            if (v_778) {
                sc_34 = v_14;
            } else {
                sc_34 = v_778;
            }
            if (sc_34) {
                v_779 = np.boff;
                v_780 = v_779 + k_3;
                while (true) {
                    if (v_172) {
                        sc_35 = v_172;
                    } else {
                        v_781 = v_171 == 2u;
                        sc_35 = v_781;
                    }
                    if (sc_35) {
                        TSize_ret_11 = 2u;
                        break;
                    }
                    v_782 = v_171 == 6u;
                    if (v_782) {
                        sc_36 = v_782;
                    } else {
                        v_783 = v_171 == 7u;
                        sc_36 = v_783;
                    }
                    if (sc_36) {
                        TSize_ret_11 = 1u;
                        break;
                    }
                    v_784 = v_171 == 5u;
                    if (v_784) {
                        TSize_ret_11 = 8u;
                        break;
                    }
                    TSize_ret_11 = 4u;
                    break;
                }
                while (true) {
                    v_785 = TSize_ret_11 == 4u;
                    if (v_785) {
                        v_786 = v_780 * 4u;
                        v_787 = v_786 >> 2u;
                        v_788 = NB.data[v_787];
                        LoadBits_ret_10 = v_788;
                        break;
                    }
                    v_789 = TSize_ret_11 == 2u;
                    if (v_789) {
                        v_790 = v_780 >> 1u;
                        v_791 = v_790 * 4u;
                        v_792 = v_791 >> 2u;
                        v_793 = NB.data[v_792];
                        v_794 = v_780 & 1u;
                        v_795 = v_794 * 16u;
                        v_796 = v_795 & 31u;
                        v_797 = v_793 >> ((v_796 & 31u));
                        v_798 = v_797 & 65535u;
                        LoadBits_ret_10 = v_798;
                        break;
                    }
                    v_799 = v_780 >> 2u;
                    v_800 = v_799 * 4u;
                    v_801 = v_800 >> 2u;
                    v_802 = NB.data[v_801];
                    v_803 = v_780 & 3u;
                    v_804 = v_803 * 8u;
                    v_805 = v_804 & 31u;
                    v_806 = v_802 >> ((v_805 & 31u));
                    v_807 = v_806 & 255u;
                    LoadBits_ret_10 = v_807;
                    break;
                }
                while (true) {
                    if (v_172) {
                        while (true) {
                            v_808 = LoadBits_ret_10 & 32768u;
                            v_809 = v_808 << 16u;
                            v_810 = LoadBits_ret_10 >> 10u;
                            v_811 = v_810 & 31u;
                            v_812 = LoadBits_ret_10 & 1023u;
                            v_813 = v_811 == 31u;
                            if (v_813) {
                                v_814 = v_809 | 2139095040u;
                                v_815 = v_812 << 13u;
                                v_816 = v_814 | v_815;
                                v_817 = as_type<float>(v_816);
                                HalfToFloat_ret_10 = v_817;
                                break;
                            }
                            v_818 = v_811 == 0u;
                            if (v_818) {
                                v_819 = v_812 == 0u;
                                if (v_819) {
                                    v_820 = as_type<float>(v_809);
                                    HalfToFloat_ret_10 = v_820;
                                    break;
                                }
                                v_821 = float(v_812);
                                v_822 = v_821 * (5.9604645e-08f);
                                v_823 = as_type<uint>(v_822);
                                v_824 = v_823 | v_809;
                                v_825 = as_type<float>(v_824);
                                HalfToFloat_ret_10 = v_825;
                                break;
                            }
                            v_826 = v_811 + 112u;
                            v_827 = v_826 << 23u;
                            v_828 = v_809 | v_827;
                            v_829 = v_812 << 13u;
                            v_830 = v_828 | v_829;
                            v_831 = as_type<float>(v_830);
                            HalfToFloat_ret_10 = v_831;
                            break;
                        }
                        BitsToFloat_ret_10 = HalfToFloat_ret_10;
                        break;
                    }
                    v_832 = v_171 == 2u;
                    if (v_832) {
                        v_833 = LoadBits_ret_10 << 16u;
                        v_834 = as_type<float>(v_833);
                        BitsToFloat_ret_10 = v_834;
                        break;
                    }
                    v_835 = as_type<float>(LoadBits_ret_10);
                    BitsToFloat_ret_10 = v_835;
                    break;
                }
                v_836 = y_4 + BitsToFloat_ret_10;
                y_5 = v_836;
            } else {
                y_5 = y_4;
            }
            v_837 = as_type<uint>(y_5);
            NO.data[v_655] = v_837;
            v_838 = k_3 + 256u;
            k_3 = v_838;
        }
        break;
    }
    return;
}

