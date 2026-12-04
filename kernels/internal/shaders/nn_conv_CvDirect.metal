// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ConvParams_mem {
    uint n;
    uint t;
    uint mode;
    uint gridX;
    uint cin;
    uint h;
    uint w;
    uint cout;
    uint kh;
    uint kw;
    uint sh;
    uint sw;
    uint dh;
    uint dw;
    uint pt;
    uint pl;
    uint groups;
    uint oh;
    uint ow;
    uint batch;
    uint xoff;
    uint woff;
    uint boff;
    uint roff;
    uint ooff;
    uint act;
    float p0;
    float p1;
    uint flags;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ConvParams_mem) == 116, "ConvParams_mem size");
static_assert(__builtin_offsetof(ConvParams_mem, n) == 0, "ConvParams_mem.n offset");
static_assert(__builtin_offsetof(ConvParams_mem, t) == 4, "ConvParams_mem.t offset");
static_assert(__builtin_offsetof(ConvParams_mem, mode) == 8, "ConvParams_mem.mode offset");
static_assert(__builtin_offsetof(ConvParams_mem, gridX) == 12, "ConvParams_mem.gridX offset");
static_assert(__builtin_offsetof(ConvParams_mem, cin) == 16, "ConvParams_mem.cin offset");
static_assert(__builtin_offsetof(ConvParams_mem, h) == 20, "ConvParams_mem.h offset");
static_assert(__builtin_offsetof(ConvParams_mem, w) == 24, "ConvParams_mem.w offset");
static_assert(__builtin_offsetof(ConvParams_mem, cout) == 28, "ConvParams_mem.cout offset");
static_assert(__builtin_offsetof(ConvParams_mem, kh) == 32, "ConvParams_mem.kh offset");
static_assert(__builtin_offsetof(ConvParams_mem, kw) == 36, "ConvParams_mem.kw offset");
static_assert(__builtin_offsetof(ConvParams_mem, sh) == 40, "ConvParams_mem.sh offset");
static_assert(__builtin_offsetof(ConvParams_mem, sw) == 44, "ConvParams_mem.sw offset");
static_assert(__builtin_offsetof(ConvParams_mem, dh) == 48, "ConvParams_mem.dh offset");
static_assert(__builtin_offsetof(ConvParams_mem, dw) == 52, "ConvParams_mem.dw offset");
static_assert(__builtin_offsetof(ConvParams_mem, pt) == 56, "ConvParams_mem.pt offset");
static_assert(__builtin_offsetof(ConvParams_mem, pl) == 60, "ConvParams_mem.pl offset");
static_assert(__builtin_offsetof(ConvParams_mem, groups) == 64, "ConvParams_mem.groups offset");
static_assert(__builtin_offsetof(ConvParams_mem, oh) == 68, "ConvParams_mem.oh offset");
static_assert(__builtin_offsetof(ConvParams_mem, ow) == 72, "ConvParams_mem.ow offset");
static_assert(__builtin_offsetof(ConvParams_mem, batch) == 76, "ConvParams_mem.batch offset");
static_assert(__builtin_offsetof(ConvParams_mem, xoff) == 80, "ConvParams_mem.xoff offset");
static_assert(__builtin_offsetof(ConvParams_mem, woff) == 84, "ConvParams_mem.woff offset");
static_assert(__builtin_offsetof(ConvParams_mem, boff) == 88, "ConvParams_mem.boff offset");
static_assert(__builtin_offsetof(ConvParams_mem, roff) == 92, "ConvParams_mem.roff offset");
static_assert(__builtin_offsetof(ConvParams_mem, ooff) == 96, "ConvParams_mem.ooff offset");
static_assert(__builtin_offsetof(ConvParams_mem, act) == 100, "ConvParams_mem.act offset");
static_assert(__builtin_offsetof(ConvParams_mem, p0) == 104, "ConvParams_mem.p0 offset");
static_assert(__builtin_offsetof(ConvParams_mem, p1) == 108, "ConvParams_mem.p1 offset");
static_assert(__builtin_offsetof(ConvParams_mem, flags) == 112, "ConvParams_mem.flags offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

void CvDirect_1(
    uint3 gid,
    uint3 tid,
    thread array<float, 80>& kErfInv,
    constant ConvParams_mem& cp,
    device type_RWByteAddressBuffer_mem& CX,
    device type_RWByteAddressBuffer_mem& CW,
    device type_RWByteAddressBuffer_mem& CB,
    device type_RWByteAddressBuffer_mem& CR,
    device type_RWByteAddressBuffer_mem& CO)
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
    uint v_7;
    uint v_8;
    bool v_9;
    uint v_10;
    bool v_11;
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
    uint v_24;
    uint v_25;
    bool v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    float total;
    float block;
    uint terms;
    uint c;
    bool v_32;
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
    float total_1;
    float block_1;
    uint terms_1;
    uint ky;
    bool v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    int v_57;
    uint v_58;
    int v_59;
    int v_60;
    bool v_61;
    bool sc;
    int v_62;
    bool v_63;
    float total_2;
    float block_2;
    uint terms_2;
    uint v_64;
    float total_3;
    float block_3;
    uint terms_3;
    uint kx;
    bool v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    int v_71;
    uint v_72;
    int v_73;
    int v_74;
    bool v_75;
    bool sc_1;
    int v_76;
    bool v_77;
    float total_4;
    float block_4;
    uint terms_4;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    bool v_84;
    bool sc_2;
    bool v_85;
    uint TSize_ret;
    bool v_86;
    bool sc_3;
    bool v_87;
    bool v_88;
    bool v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint LoadBits_ret;
    bool v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    uint v_98;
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
    bool v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    float v_121;
    float HalfToFloat_ret;
    bool v_122;
    bool v_123;
    float v_124;
    float v_125;
    float v_126;
    uint v_127;
    uint v_128;
    float v_129;
    uint v_130;
    uint v_131;
    uint v_132;
    uint v_133;
    uint v_134;
    float v_135;
    float BitsToFloat_ret;
    bool v_136;
    uint v_137;
    float v_138;
    float v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    bool sc_4;
    bool v_143;
    uint TSize_ret_1;
    bool v_144;
    bool sc_5;
    bool v_145;
    bool v_146;
    bool v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint LoadBits_ret_1;
    bool v_151;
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
    bool v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    float v_179;
    float HalfToFloat_ret_1;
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
    float BitsToFloat_ret_1;
    bool v_194;
    uint v_195;
    float v_196;
    float v_197;
    float v_198;
    float v_199;
    uint v_200;
    bool v_201;
    float v_202;
    float total_5;
    float block_5;
    uint terms_5;
    uint v_203;
    float total_6;
    float block_6;
    uint v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    float total_7;
    float block_7;
    uint terms_6;
    uint c_1;
    bool v_210;
    uint v_211;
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
    uint v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    float total_8;
    float block_8;
    uint terms_7;
    uint ky_1;
    bool v_229;
    uint v_230;
    uint v_231;
    int v_232;
    uint v_233;
    uint v_234;
    int v_235;
    int v_236;
    bool v_237;
    bool sc_6;
    uint v_238;
    uint v_239;
    uint v_240;
    bool v_241;
    float total_9;
    float block_9;
    uint terms_8;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    bool v_246;
    float total_10;
    float block_10;
    uint terms_9;
    uint kx_1;
    bool v_247;
    uint v_248;
    uint v_249;
    int v_250;
    uint v_251;
    uint v_252;
    int v_253;
    int v_254;
    bool v_255;
    bool sc_7;
    uint v_256;
    uint v_257;
    uint v_258;
    bool v_259;
    float total_11;
    float block_11;
    uint terms_10;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    bool v_264;
    uint v_265;
    uint v_266;
    uint v_267;
    bool v_268;
    bool sc_8;
    bool v_269;
    uint TSize_ret_2;
    bool v_270;
    bool sc_9;
    bool v_271;
    bool v_272;
    bool v_273;
    uint v_274;
    uint v_275;
    uint v_276;
    uint LoadBits_ret_2;
    bool v_277;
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
    uint v_300;
    bool v_301;
    uint v_302;
    uint v_303;
    uint v_304;
    float v_305;
    float HalfToFloat_ret_2;
    bool v_306;
    bool v_307;
    float v_308;
    float v_309;
    float v_310;
    uint v_311;
    uint v_312;
    float v_313;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    float v_319;
    float BitsToFloat_ret_2;
    bool v_320;
    uint v_321;
    float v_322;
    float v_323;
    uint v_324;
    uint v_325;
    uint v_326;
    bool sc_10;
    bool v_327;
    uint TSize_ret_3;
    bool v_328;
    bool sc_11;
    bool v_329;
    bool v_330;
    bool v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint LoadBits_ret_3;
    bool v_335;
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
    uint v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    bool v_359;
    uint v_360;
    uint v_361;
    uint v_362;
    float v_363;
    float HalfToFloat_ret_3;
    bool v_364;
    bool v_365;
    float v_366;
    float v_367;
    float v_368;
    uint v_369;
    uint v_370;
    float v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    float v_377;
    float BitsToFloat_ret_3;
    bool v_378;
    uint v_379;
    float v_380;
    float v_381;
    float v_382;
    float v_383;
    uint v_384;
    bool v_385;
    float v_386;
    float total_12;
    float block_12;
    uint terms_11;
    uint v_387;
    float v_388;
    uint v_389;
    uint v_390;
    bool v_391;
    uint v_392;
    uint v_393;
    bool v_394;
    bool sc_12;
    bool v_395;
    uint TSize_ret_4;
    bool v_396;
    bool sc_13;
    bool v_397;
    bool v_398;
    bool v_399;
    uint v_400;
    uint v_401;
    uint v_402;
    uint LoadBits_ret_4;
    bool v_403;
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
    uint v_429;
    uint v_430;
    float v_431;
    float HalfToFloat_ret_4;
    bool v_432;
    bool v_433;
    float v_434;
    float v_435;
    float v_436;
    uint v_437;
    uint v_438;
    float v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    uint v_444;
    float v_445;
    float BitsToFloat_ret_4;
    bool v_446;
    uint v_447;
    float v_448;
    float v_449;
    float v_450;
    float y;
    uint v_451;
    bool v_452;
    uint v_453;
    uint v_454;
    bool v_455;
    bool sc_14;
    bool v_456;
    uint TSize_ret_5;
    bool v_457;
    bool sc_15;
    bool v_458;
    bool v_459;
    bool v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    uint LoadBits_ret_5;
    bool v_464;
    uint v_465;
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
    uint v_477;
    uint v_478;
    uint v_479;
    uint v_480;
    uint v_481;
    uint v_482;
    uint v_483;
    uint v_484;
    uint v_485;
    uint v_486;
    uint v_487;
    bool v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    float v_492;
    float HalfToFloat_ret_5;
    bool v_493;
    bool v_494;
    float v_495;
    float v_496;
    float v_497;
    uint v_498;
    uint v_499;
    float v_500;
    uint v_501;
    uint v_502;
    uint v_503;
    uint v_504;
    uint v_505;
    float v_506;
    float BitsToFloat_ret_5;
    bool v_507;
    uint v_508;
    float v_509;
    float v_510;
    float v_511;
    float y_1;
    uint v_512;
    float v_513;
    float v_514;
    float ApplyUnary_ret;
    bool ApplyUnary_returned;
    uint v_515;
    uint v_516;
    float v_517;
    uint v_518;
    uint v_519;
    float v_520;
    float v_521;
    float v_522;
    float v_523;
    float v_524;
    float v_525;
    float v_526;
    float v_527;
    float v_528;
    float v_529;
    float v_530;
    float v_531;
    bool v_532;
    float v_533;
    float cond;
    uint v_534;
    uint v_535;
    bool v_536;
    uint v_537;
    bool v_538;
    bool sc_16;
    float cond_1;
    float v_539;
    bool v_540;
    bool v_541;
    float cond_2;
    float ErfF_ret;
    float v_542;
    float v_543;
    float t;
    float s;
    uint n;
    bool v_544;
    float s_1;
    float v_545;
    uint t_1;
    float v_546;
    float v_547;
    float v_548;
    float v_549;
    bool v_550;
    uint v_551;
    float v_552;
    float v_553;
    float v_554;
    float v_555;
    bool v_556;
    float v_557;
    float cond_3;
    float v_558;
    float v_559;
    float v_560;
    float v_561;
    uint v_562;
    uint v_563;
    bool v_564;
    uint v_565;
    bool v_566;
    bool sc_17;
    float cond_4;
    float v_567;
    float v_568;
    float v_569;
    bool v_570;
    bool v_571;
    float cond_5;
    float ErfF_ret_1;
    float v_572;
    float v_573;
    float t_2;
    float s_2;
    uint n_1;
    bool v_574;
    float s_3;
    float v_575;
    uint t_3;
    float v_576;
    float v_577;
    float v_578;
    float v_579;
    bool v_580;
    uint v_581;
    float v_582;
    float v_583;
    float v_584;
    float v_585;
    bool v_586;
    float v_587;
    float cond_6;
    float v_588;
    float v_589;
    float v_590;
    float v_591;
    float v_592;
    float v_593;
    float v_594;
    float v_595;
    float v_596;
    float v_597;
    float v_598;
    float v_599;
    float v_600;
    float v_601;
    float v_602;
    bool v_603;
    float v_604;
    float cond_7;
    uint v_605;
    uint v_606;
    bool v_607;
    uint v_608;
    bool v_609;
    bool sc_18;
    float cond_8;
    float v_610;
    float v_611;
    float v_612;
    float v_613;
    float v_614;
    float v_615;
    float v_616;
    float v_617;
    float v_618;
    float v_619;
    float v_620;
    float v_621;
    float v_622;
    float v_623;
    float v_624;
    float v_625;
    float v_626;
    float v_627;
    bool v_628;
    float cond_9;
    float v_629;
    float ApplyUnary_ret_1;
    uint v_630;
    uint v_631;
    uint v_632;
    uint v_633;
    uint v_634;
    uint v_635;
    uint v_636;
    bool v_637;
    uint v_638;
    uint v_639;
    uint v_640;
    float ApplyUnary_ret_2;
    uint word;
    uint l;
    bool v_641;
    uint v_642;
    int v_643;
    int v_644;
    int v_645;
    bool v_646;
    bool sc_19;
    int v_647;
    bool v_648;
    float ApplyUnary_ret_3;
    uint word_1;
    uint v_649;
    uint v_650;
    uint v_651;
    uint v_652;
    uint v_653;
    uint v_654;
    uint v_655;
    uint v_656;
    uint v_657;
    uint v_658;
    uint v_659;
    uint v_660;
    bool v_661;
    uint v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    float total_13;
    float block_13;
    uint terms_12;
    uint c_2;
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
    float total_14;
    float block_14;
    uint terms_13;
    uint ky_2;
    bool v_686;
    uint v_687;
    uint v_688;
    uint v_689;
    uint v_690;
    uint v_691;
    int v_692;
    uint v_693;
    int v_694;
    int v_695;
    bool v_696;
    bool sc_20;
    int v_697;
    bool v_698;
    float total_15;
    float block_15;
    uint terms_14;
    uint v_699;
    float total_16;
    float block_16;
    uint terms_15;
    uint kx_2;
    bool v_700;
    uint v_701;
    uint v_702;
    uint v_703;
    uint v_704;
    uint v_705;
    int v_706;
    uint v_707;
    int v_708;
    int v_709;
    bool v_710;
    bool sc_21;
    int v_711;
    bool v_712;
    float total_17;
    float block_17;
    uint terms_16;
    uint v_713;
    uint v_714;
    uint v_715;
    uint v_716;
    uint v_717;
    uint v_718;
    bool v_719;
    bool sc_22;
    bool v_720;
    uint TSize_ret_6;
    bool v_721;
    bool sc_23;
    bool v_722;
    bool v_723;
    bool v_724;
    uint v_725;
    uint v_726;
    uint v_727;
    uint LoadBits_ret_6;
    bool v_728;
    uint v_729;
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
    bool v_752;
    uint v_753;
    uint v_754;
    uint v_755;
    float v_756;
    float HalfToFloat_ret_6;
    bool v_757;
    bool v_758;
    float v_759;
    float v_760;
    float v_761;
    uint v_762;
    uint v_763;
    float v_764;
    uint v_765;
    uint v_766;
    uint v_767;
    uint v_768;
    uint v_769;
    float v_770;
    float BitsToFloat_ret_6;
    bool v_771;
    uint v_772;
    float v_773;
    float v_774;
    uint v_775;
    uint v_776;
    uint v_777;
    bool sc_24;
    bool v_778;
    uint TSize_ret_7;
    bool v_779;
    bool sc_25;
    bool v_780;
    bool v_781;
    bool v_782;
    uint v_783;
    uint v_784;
    uint v_785;
    uint LoadBits_ret_7;
    bool v_786;
    uint v_787;
    uint v_788;
    uint v_789;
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
    bool v_810;
    uint v_811;
    uint v_812;
    uint v_813;
    float v_814;
    float HalfToFloat_ret_7;
    bool v_815;
    bool v_816;
    float v_817;
    float v_818;
    float v_819;
    uint v_820;
    uint v_821;
    float v_822;
    uint v_823;
    uint v_824;
    uint v_825;
    uint v_826;
    uint v_827;
    float v_828;
    float BitsToFloat_ret_7;
    bool v_829;
    uint v_830;
    float v_831;
    float v_832;
    float v_833;
    float v_834;
    uint v_835;
    bool v_836;
    float v_837;
    float total_18;
    float block_18;
    uint terms_17;
    uint v_838;
    float total_19;
    float block_19;
    uint v_839;
    uint v_840;
    uint v_841;
    uint v_842;
    uint v_843;
    uint v_844;
    float total_20;
    float block_20;
    uint terms_18;
    uint c_3;
    bool v_845;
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
    uint v_860;
    uint v_861;
    uint v_862;
    uint v_863;
    float total_21;
    float block_21;
    uint terms_19;
    uint ky_3;
    bool v_864;
    uint v_865;
    uint v_866;
    int v_867;
    uint v_868;
    uint v_869;
    int v_870;
    int v_871;
    bool v_872;
    bool sc_26;
    uint v_873;
    uint v_874;
    uint v_875;
    bool v_876;
    float total_22;
    float block_22;
    uint terms_20;
    uint v_877;
    uint v_878;
    uint v_879;
    uint v_880;
    bool v_881;
    float total_23;
    float block_23;
    uint terms_21;
    uint kx_3;
    bool v_882;
    uint v_883;
    uint v_884;
    int v_885;
    uint v_886;
    uint v_887;
    int v_888;
    int v_889;
    bool v_890;
    bool sc_27;
    uint v_891;
    uint v_892;
    uint v_893;
    bool v_894;
    float total_24;
    float block_24;
    uint terms_22;
    uint v_895;
    uint v_896;
    uint v_897;
    uint v_898;
    bool v_899;
    uint v_900;
    uint v_901;
    uint v_902;
    bool v_903;
    bool sc_28;
    bool v_904;
    uint TSize_ret_8;
    bool v_905;
    bool sc_29;
    bool v_906;
    bool v_907;
    bool v_908;
    uint v_909;
    uint v_910;
    uint v_911;
    uint LoadBits_ret_8;
    bool v_912;
    uint v_913;
    uint v_914;
    uint v_915;
    uint v_916;
    uint v_917;
    uint v_918;
    uint v_919;
    uint v_920;
    uint v_921;
    uint v_922;
    uint v_923;
    uint v_924;
    uint v_925;
    uint v_926;
    uint v_927;
    uint v_928;
    uint v_929;
    uint v_930;
    uint v_931;
    uint v_932;
    uint v_933;
    uint v_934;
    uint v_935;
    bool v_936;
    uint v_937;
    uint v_938;
    uint v_939;
    float v_940;
    float HalfToFloat_ret_8;
    bool v_941;
    bool v_942;
    float v_943;
    float v_944;
    float v_945;
    uint v_946;
    uint v_947;
    float v_948;
    uint v_949;
    uint v_950;
    uint v_951;
    uint v_952;
    uint v_953;
    float v_954;
    float BitsToFloat_ret_8;
    bool v_955;
    uint v_956;
    float v_957;
    float v_958;
    uint v_959;
    uint v_960;
    uint v_961;
    bool sc_30;
    bool v_962;
    uint TSize_ret_9;
    bool v_963;
    bool sc_31;
    bool v_964;
    bool v_965;
    bool v_966;
    uint v_967;
    uint v_968;
    uint v_969;
    uint LoadBits_ret_9;
    bool v_970;
    uint v_971;
    uint v_972;
    uint v_973;
    uint v_974;
    uint v_975;
    uint v_976;
    uint v_977;
    uint v_978;
    uint v_979;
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
    bool v_994;
    uint v_995;
    uint v_996;
    uint v_997;
    float v_998;
    float HalfToFloat_ret_9;
    bool v_999;
    bool v_1000;
    float v_1001;
    float v_1002;
    float v_1003;
    uint v_1004;
    uint v_1005;
    float v_1006;
    uint v_1007;
    uint v_1008;
    uint v_1009;
    uint v_1010;
    uint v_1011;
    float v_1012;
    float BitsToFloat_ret_9;
    bool v_1013;
    uint v_1014;
    float v_1015;
    float v_1016;
    float v_1017;
    float v_1018;
    uint v_1019;
    bool v_1020;
    float v_1021;
    float total_25;
    float block_25;
    uint terms_23;
    uint v_1022;
    float v_1023;
    uint v_1024;
    uint v_1025;
    bool v_1026;
    uint v_1027;
    uint v_1028;
    bool v_1029;
    bool sc_32;
    bool v_1030;
    uint TSize_ret_10;
    bool v_1031;
    bool sc_33;
    bool v_1032;
    bool v_1033;
    bool v_1034;
    uint v_1035;
    uint v_1036;
    uint v_1037;
    uint LoadBits_ret_10;
    bool v_1038;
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
    uint v_1059;
    uint v_1060;
    uint v_1061;
    bool v_1062;
    uint v_1063;
    uint v_1064;
    uint v_1065;
    float v_1066;
    float HalfToFloat_ret_10;
    bool v_1067;
    bool v_1068;
    float v_1069;
    float v_1070;
    float v_1071;
    uint v_1072;
    uint v_1073;
    float v_1074;
    uint v_1075;
    uint v_1076;
    uint v_1077;
    uint v_1078;
    uint v_1079;
    float v_1080;
    float BitsToFloat_ret_10;
    bool v_1081;
    uint v_1082;
    float v_1083;
    float v_1084;
    float v_1085;
    float y_2;
    uint v_1086;
    bool v_1087;
    uint v_1088;
    uint v_1089;
    bool v_1090;
    bool sc_34;
    bool v_1091;
    uint TSize_ret_11;
    bool v_1092;
    bool sc_35;
    bool v_1093;
    bool v_1094;
    bool v_1095;
    uint v_1096;
    uint v_1097;
    uint v_1098;
    uint LoadBits_ret_11;
    bool v_1099;
    uint v_1100;
    uint v_1101;
    uint v_1102;
    uint v_1103;
    uint v_1104;
    uint v_1105;
    uint v_1106;
    uint v_1107;
    uint v_1108;
    uint v_1109;
    uint v_1110;
    uint v_1111;
    uint v_1112;
    uint v_1113;
    uint v_1114;
    uint v_1115;
    uint v_1116;
    uint v_1117;
    uint v_1118;
    uint v_1119;
    uint v_1120;
    uint v_1121;
    uint v_1122;
    bool v_1123;
    uint v_1124;
    uint v_1125;
    uint v_1126;
    float v_1127;
    float HalfToFloat_ret_11;
    bool v_1128;
    bool v_1129;
    float v_1130;
    float v_1131;
    float v_1132;
    uint v_1133;
    uint v_1134;
    float v_1135;
    uint v_1136;
    uint v_1137;
    uint v_1138;
    uint v_1139;
    uint v_1140;
    float v_1141;
    float BitsToFloat_ret_11;
    bool v_1142;
    uint v_1143;
    float v_1144;
    float v_1145;
    float v_1146;
    float y_3;
    uint v_1147;
    float v_1148;
    float v_1149;
    float ApplyUnary_ret_4;
    bool ApplyUnary_returned_1;
    uint v_1150;
    uint v_1151;
    float v_1152;
    uint v_1153;
    uint v_1154;
    float v_1155;
    float v_1156;
    float v_1157;
    float v_1158;
    float v_1159;
    float v_1160;
    float v_1161;
    float v_1162;
    float v_1163;
    float v_1164;
    float v_1165;
    float v_1166;
    bool v_1167;
    float v_1168;
    float cond_10;
    uint v_1169;
    uint v_1170;
    bool v_1171;
    uint v_1172;
    bool v_1173;
    bool sc_36;
    float cond_11;
    float v_1174;
    bool v_1175;
    bool v_1176;
    float cond_12;
    float ErfF_ret_2;
    float v_1177;
    float v_1178;
    float t_4;
    float s_4;
    uint n_2;
    bool v_1179;
    float s_5;
    float v_1180;
    uint t_5;
    float v_1181;
    float v_1182;
    float v_1183;
    float v_1184;
    bool v_1185;
    uint v_1186;
    float v_1187;
    float v_1188;
    float v_1189;
    float v_1190;
    bool v_1191;
    float v_1192;
    float cond_13;
    float v_1193;
    float v_1194;
    float v_1195;
    float v_1196;
    uint v_1197;
    uint v_1198;
    bool v_1199;
    uint v_1200;
    bool v_1201;
    bool sc_37;
    float cond_14;
    float v_1202;
    float v_1203;
    float v_1204;
    bool v_1205;
    bool v_1206;
    float cond_15;
    float ErfF_ret_3;
    float v_1207;
    float v_1208;
    float t_6;
    float s_6;
    uint n_3;
    bool v_1209;
    float s_7;
    float v_1210;
    uint t_7;
    float v_1211;
    float v_1212;
    float v_1213;
    float v_1214;
    bool v_1215;
    uint v_1216;
    float v_1217;
    float v_1218;
    float v_1219;
    float v_1220;
    bool v_1221;
    float v_1222;
    float cond_16;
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
    float v_1234;
    float v_1235;
    float v_1236;
    float v_1237;
    bool v_1238;
    float v_1239;
    float cond_17;
    uint v_1240;
    uint v_1241;
    bool v_1242;
    uint v_1243;
    bool v_1244;
    bool sc_38;
    float cond_18;
    float v_1245;
    float v_1246;
    float v_1247;
    float v_1248;
    float v_1249;
    float v_1250;
    float v_1251;
    float v_1252;
    float v_1253;
    float v_1254;
    float v_1255;
    float v_1256;
    float v_1257;
    float v_1258;
    float v_1259;
    float v_1260;
    float v_1261;
    float v_1262;
    bool v_1263;
    float cond_19;
    float v_1264;
    float ApplyUnary_ret_5;
    uint v_1265;
    uint v_1266;
    uint v_1267;
    uint v_1268;
    bool v_1269;
    uint v_1270;
    uint FloatToHalf_ret;
    bool v_1271;
    uint v_1272;
    bool v_1273;
    uint v_1274;
    bool v_1275;
    uint v_1276;
    uint v_1277;
    uint v_1278;
    uint v_1279;
    uint v_1280;
    uint v_1281;
    uint v_1282;
    uint v_1283;
    uint v_1284;
    uint v_1285;
    uint v_1286;
    bool v_1287;
    bool sc_39;
    bool v_1288;
    uint v_1289;
    bool v_1290;
    bool sc_40;
    uint v_1291;
    uint q;
    uint v_1292;
    uint v_1293;
    uint v_1294;
    uint v_1295;
    uint v_1296;
    uint v_1297;
    uint v_1298;
    bool v_1299;
    bool sc_41;
    bool v_1300;
    uint v_1301;
    bool v_1302;
    bool sc_42;
    uint v_1303;
    uint q_1;
    uint v_1304;
    uint v_1305;
    uint v_1306;
    uint v_1307;
    uint v_1308;
    uint v_1309;
    uint v_1310;
    uint v_1311;
    uint v_1312;
    v = cp.gridX;
    v_1 = gid.y;
    v_2 = v_1 * v;
    v_3 = gid.x;
    v_4 = v_2 + v_3;
    v_5 = v_4 * 256u;
    v_6 = tid.x;
    v_7 = v_5 + v_6;
    v_8 = cp.t;
    v_9 = v_8 == 0u;
    if (v_9) {
        v_10 = cp.n;
        v_11 = v_7 >= v_10;
        if (v_11) {
            return;
        }
        v_12 = cp.ooff;
        v_13 = v_12 + v_7;
        v_14 = v_13 * 4u;
        v_15 = v_14 >> 2u;
        v_16 = cp.ow;
        v_17 = v_7 % v_16;
        v_18 = v_7 / v_16;
        v_19 = cp.oh;
        v_20 = v_18 % v_19;
        v_21 = v_18 / v_19;
        v_22 = cp.cout;
        v_23 = v_21 % v_22;
        v_24 = v_21 / v_22;
        v_25 = cp.mode;
        v_26 = v_25 == 0u;
        if (v_26) {
            v_27 = cp.cin;
            v_28 = cp.groups;
            v_29 = v_27 / v_28;
            v_30 = v_22 / v_28;
            v_31 = v_23 / v_30;
            total = 0.0f;
            block = 0.0f;
            terms = 0u;
            c = 0u;
            while (true) {
                v_32 = c < v_29;
                if (!(v_32)) {
                    break;
                }
                v_33 = cp.xoff;
                v_34 = v_24 * v_27;
                v_35 = v_31 * v_29;
                v_36 = v_34 + v_35;
                v_37 = v_36 + c;
                v_38 = cp.h;
                v_39 = v_37 * v_38;
                v_40 = cp.w;
                v_41 = v_39 * v_40;
                v_42 = v_33 + v_41;
                v_43 = cp.woff;
                v_44 = v_23 * v_29;
                v_45 = v_44 + c;
                v_46 = cp.kh;
                v_47 = v_45 * v_46;
                v_48 = cp.kw;
                v_49 = v_47 * v_48;
                v_50 = v_43 + v_49;
                total_1 = total;
                block_1 = block;
                terms_1 = terms;
                ky = 0u;
                while (true) {
                    v_51 = ky < v_46;
                    if (!(v_51)) {
                        break;
                    }
                    v_52 = cp.sh;
                    v_53 = v_20 * v_52;
                    v_54 = cp.dh;
                    v_55 = ky * v_54;
                    v_56 = v_53 + v_55;
                    v_57 = int(v_56);
                    v_58 = cp.pt;
                    v_59 = int(v_58);
                    v_60 = v_57 - v_59;
                    v_61 = v_60 < 0;
                    if (v_61) {
                        sc = v_61;
                    } else {
                        v_62 = int(v_38);
                        v_63 = v_60 >= v_62;
                        sc = v_63;
                    }
                    if (sc) {
                        total_2 = total_1;
                        block_2 = block_1;
                        terms_2 = terms_1;
                        v_64 = ky + 1u;
                        total_1 = total_2;
                        block_1 = block_2;
                        terms_1 = terms_2;
                        ky = v_64;
                        continue;
                    }
                    total_3 = total_1;
                    block_3 = block_1;
                    terms_3 = terms_1;
                    kx = 0u;
                    while (true) {
                        v_65 = kx < v_48;
                        if (!(v_65)) {
                            break;
                        }
                        v_66 = cp.sw;
                        v_67 = v_17 * v_66;
                        v_68 = cp.dw;
                        v_69 = kx * v_68;
                        v_70 = v_67 + v_69;
                        v_71 = int(v_70);
                        v_72 = cp.pl;
                        v_73 = int(v_72);
                        v_74 = v_71 - v_73;
                        v_75 = v_74 < 0;
                        if (v_75) {
                            sc_1 = v_75;
                        } else {
                            v_76 = int(v_40);
                            v_77 = v_74 >= v_76;
                            sc_1 = v_77;
                        }
                        if (sc_1) {
                            total_4 = total_3;
                            block_4 = block_3;
                            terms_4 = terms_3;
                            v_78 = kx + 1u;
                            total_3 = total_4;
                            block_3 = block_4;
                            terms_3 = terms_4;
                            kx = v_78;
                            continue;
                        }
                        v_79 = uint(v_60);
                        v_80 = v_79 * v_40;
                        v_81 = v_42 + v_80;
                        v_82 = uint(v_74);
                        v_83 = v_81 + v_82;
                        while (true) {
                            v_84 = v_8 == 1u;
                            if (v_84) {
                                sc_2 = v_84;
                            } else {
                                v_85 = v_8 == 2u;
                                sc_2 = v_85;
                            }
                            if (sc_2) {
                                TSize_ret = 2u;
                                break;
                            }
                            v_86 = v_8 == 6u;
                            if (v_86) {
                                sc_3 = v_86;
                            } else {
                                v_87 = v_8 == 7u;
                                sc_3 = v_87;
                            }
                            if (sc_3) {
                                TSize_ret = 1u;
                                break;
                            }
                            v_88 = v_8 == 5u;
                            if (v_88) {
                                TSize_ret = 8u;
                                break;
                            }
                            TSize_ret = 4u;
                            break;
                        }
                        while (true) {
                            v_89 = TSize_ret == 4u;
                            if (v_89) {
                                v_90 = v_83 * 4u;
                                v_91 = v_90 >> 2u;
                                v_92 = CX.data[v_91];
                                LoadBits_ret = v_92;
                                break;
                            }
                            v_93 = TSize_ret == 2u;
                            if (v_93) {
                                v_94 = v_83 >> 1u;
                                v_95 = v_94 * 4u;
                                v_96 = v_95 >> 2u;
                                v_97 = CX.data[v_96];
                                v_98 = v_83 & 1u;
                                v_99 = v_98 * 16u;
                                v_100 = v_99 & 31u;
                                v_101 = v_97 >> ((v_100 & 31u));
                                v_102 = v_101 & 65535u;
                                LoadBits_ret = v_102;
                                break;
                            }
                            v_103 = v_83 >> 2u;
                            v_104 = v_103 * 4u;
                            v_105 = v_104 >> 2u;
                            v_106 = CX.data[v_105];
                            v_107 = v_83 & 3u;
                            v_108 = v_107 * 8u;
                            v_109 = v_108 & 31u;
                            v_110 = v_106 >> ((v_109 & 31u));
                            v_111 = v_110 & 255u;
                            LoadBits_ret = v_111;
                            break;
                        }
                        while (true) {
                            if (v_84) {
                                while (true) {
                                    v_112 = LoadBits_ret & 32768u;
                                    v_113 = v_112 << 16u;
                                    v_114 = LoadBits_ret >> 10u;
                                    v_115 = v_114 & 31u;
                                    v_116 = LoadBits_ret & 1023u;
                                    v_117 = v_115 == 31u;
                                    if (v_117) {
                                        v_118 = v_113 | 2139095040u;
                                        v_119 = v_116 << 13u;
                                        v_120 = v_118 | v_119;
                                        v_121 = as_type<float>(v_120);
                                        HalfToFloat_ret = v_121;
                                        break;
                                    }
                                    v_122 = v_115 == 0u;
                                    if (v_122) {
                                        v_123 = v_116 == 0u;
                                        if (v_123) {
                                            v_124 = as_type<float>(v_113);
                                            HalfToFloat_ret = v_124;
                                            break;
                                        }
                                        v_125 = float(v_116);
                                        v_126 = v_125 * (5.9604645e-08f);
                                        v_127 = as_type<uint>(v_126);
                                        v_128 = v_127 | v_113;
                                        v_129 = as_type<float>(v_128);
                                        HalfToFloat_ret = v_129;
                                        break;
                                    }
                                    v_130 = v_115 + 112u;
                                    v_131 = v_130 << 23u;
                                    v_132 = v_113 | v_131;
                                    v_133 = v_116 << 13u;
                                    v_134 = v_132 | v_133;
                                    v_135 = as_type<float>(v_134);
                                    HalfToFloat_ret = v_135;
                                    break;
                                }
                                BitsToFloat_ret = HalfToFloat_ret;
                                break;
                            }
                            v_136 = v_8 == 2u;
                            if (v_136) {
                                v_137 = LoadBits_ret << 16u;
                                v_138 = as_type<float>(v_137);
                                BitsToFloat_ret = v_138;
                                break;
                            }
                            v_139 = as_type<float>(LoadBits_ret);
                            BitsToFloat_ret = v_139;
                            break;
                        }
                        v_140 = ky * v_48;
                        v_141 = v_50 + v_140;
                        v_142 = v_141 + kx;
                        while (true) {
                            if (v_84) {
                                sc_4 = v_84;
                            } else {
                                v_143 = v_8 == 2u;
                                sc_4 = v_143;
                            }
                            if (sc_4) {
                                TSize_ret_1 = 2u;
                                break;
                            }
                            v_144 = v_8 == 6u;
                            if (v_144) {
                                sc_5 = v_144;
                            } else {
                                v_145 = v_8 == 7u;
                                sc_5 = v_145;
                            }
                            if (sc_5) {
                                TSize_ret_1 = 1u;
                                break;
                            }
                            v_146 = v_8 == 5u;
                            if (v_146) {
                                TSize_ret_1 = 8u;
                                break;
                            }
                            TSize_ret_1 = 4u;
                            break;
                        }
                        while (true) {
                            v_147 = TSize_ret_1 == 4u;
                            if (v_147) {
                                v_148 = v_142 * 4u;
                                v_149 = v_148 >> 2u;
                                v_150 = CW.data[v_149];
                                LoadBits_ret_1 = v_150;
                                break;
                            }
                            v_151 = TSize_ret_1 == 2u;
                            if (v_151) {
                                v_152 = v_142 >> 1u;
                                v_153 = v_152 * 4u;
                                v_154 = v_153 >> 2u;
                                v_155 = CW.data[v_154];
                                v_156 = v_142 & 1u;
                                v_157 = v_156 * 16u;
                                v_158 = v_157 & 31u;
                                v_159 = v_155 >> ((v_158 & 31u));
                                v_160 = v_159 & 65535u;
                                LoadBits_ret_1 = v_160;
                                break;
                            }
                            v_161 = v_142 >> 2u;
                            v_162 = v_161 * 4u;
                            v_163 = v_162 >> 2u;
                            v_164 = CW.data[v_163];
                            v_165 = v_142 & 3u;
                            v_166 = v_165 * 8u;
                            v_167 = v_166 & 31u;
                            v_168 = v_164 >> ((v_167 & 31u));
                            v_169 = v_168 & 255u;
                            LoadBits_ret_1 = v_169;
                            break;
                        }
                        while (true) {
                            if (v_84) {
                                while (true) {
                                    v_170 = LoadBits_ret_1 & 32768u;
                                    v_171 = v_170 << 16u;
                                    v_172 = LoadBits_ret_1 >> 10u;
                                    v_173 = v_172 & 31u;
                                    v_174 = LoadBits_ret_1 & 1023u;
                                    v_175 = v_173 == 31u;
                                    if (v_175) {
                                        v_176 = v_171 | 2139095040u;
                                        v_177 = v_174 << 13u;
                                        v_178 = v_176 | v_177;
                                        v_179 = as_type<float>(v_178);
                                        HalfToFloat_ret_1 = v_179;
                                        break;
                                    }
                                    v_180 = v_173 == 0u;
                                    if (v_180) {
                                        v_181 = v_174 == 0u;
                                        if (v_181) {
                                            v_182 = as_type<float>(v_171);
                                            HalfToFloat_ret_1 = v_182;
                                            break;
                                        }
                                        v_183 = float(v_174);
                                        v_184 = v_183 * (5.9604645e-08f);
                                        v_185 = as_type<uint>(v_184);
                                        v_186 = v_185 | v_171;
                                        v_187 = as_type<float>(v_186);
                                        HalfToFloat_ret_1 = v_187;
                                        break;
                                    }
                                    v_188 = v_173 + 112u;
                                    v_189 = v_188 << 23u;
                                    v_190 = v_171 | v_189;
                                    v_191 = v_174 << 13u;
                                    v_192 = v_190 | v_191;
                                    v_193 = as_type<float>(v_192);
                                    HalfToFloat_ret_1 = v_193;
                                    break;
                                }
                                BitsToFloat_ret_1 = HalfToFloat_ret_1;
                                break;
                            }
                            v_194 = v_8 == 2u;
                            if (v_194) {
                                v_195 = LoadBits_ret_1 << 16u;
                                v_196 = as_type<float>(v_195);
                                BitsToFloat_ret_1 = v_196;
                                break;
                            }
                            v_197 = as_type<float>(LoadBits_ret_1);
                            BitsToFloat_ret_1 = v_197;
                            break;
                        }
                        v_198 = BitsToFloat_ret * BitsToFloat_ret_1;
                        v_199 = block_3 + v_198;
                        v_200 = terms_3 + 1u;
                        v_201 = v_200 == 32u;
                        if (v_201) {
                            v_202 = total_3 + v_199;
                            total_5 = v_202;
                            block_5 = 0.0f;
                            terms_5 = 0u;
                        } else {
                            total_5 = total_3;
                            block_5 = v_199;
                            terms_5 = v_200;
                        }
                        total_4 = total_5;
                        block_4 = block_5;
                        terms_4 = terms_5;
                        v_78 = kx + 1u;
                        total_3 = total_4;
                        block_3 = block_4;
                        terms_3 = terms_4;
                        kx = v_78;
                    }
                    total_2 = total_3;
                    block_2 = block_3;
                    terms_2 = terms_3;
                    v_64 = ky + 1u;
                    total_1 = total_2;
                    block_1 = block_2;
                    terms_1 = terms_2;
                    ky = v_64;
                }
                v_203 = c + 1u;
                total = total_1;
                block = block_1;
                terms = terms_1;
                c = v_203;
            }
            total_6 = total;
            block_6 = block;
        } else {
            v_204 = cp.cin;
            v_205 = cp.groups;
            v_206 = v_204 / v_205;
            v_207 = v_22 / v_205;
            v_208 = v_23 / v_207;
            v_209 = v_23 % v_207;
            total_7 = 0.0f;
            block_7 = 0.0f;
            terms_6 = 0u;
            c_1 = 0u;
            while (true) {
                v_210 = c_1 < v_206;
                if (!(v_210)) {
                    break;
                }
                v_211 = v_208 * v_206;
                v_212 = v_211 + c_1;
                v_213 = cp.xoff;
                v_214 = v_24 * v_204;
                v_215 = v_214 + v_212;
                v_216 = cp.h;
                v_217 = v_215 * v_216;
                v_218 = cp.w;
                v_219 = v_217 * v_218;
                v_220 = v_213 + v_219;
                v_221 = cp.woff;
                v_222 = v_212 * v_207;
                v_223 = v_222 + v_209;
                v_224 = cp.kh;
                v_225 = v_223 * v_224;
                v_226 = cp.kw;
                v_227 = v_225 * v_226;
                v_228 = v_221 + v_227;
                total_8 = total_7;
                block_8 = block_7;
                terms_7 = terms_6;
                ky_1 = 0u;
                while (true) {
                    v_229 = ky_1 < v_224;
                    if (!(v_229)) {
                        break;
                    }
                    v_230 = cp.pt;
                    v_231 = v_20 + v_230;
                    v_232 = int(v_231);
                    v_233 = cp.dh;
                    v_234 = ky_1 * v_233;
                    v_235 = int(v_234);
                    v_236 = v_232 - v_235;
                    v_237 = v_236 < 0;
                    if (v_237) {
                        sc_6 = v_237;
                    } else {
                        v_238 = uint(v_236);
                        v_239 = cp.sh;
                        v_240 = v_238 % v_239;
                        v_241 = v_240 != 0u;
                        sc_6 = v_241;
                    }
                    if (sc_6) {
                        total_9 = total_8;
                        block_9 = block_8;
                        terms_8 = terms_7;
                        v_242 = ky_1 + 1u;
                        total_8 = total_9;
                        block_8 = block_9;
                        terms_7 = terms_8;
                        ky_1 = v_242;
                        continue;
                    }
                    v_243 = uint(v_236);
                    v_244 = cp.sh;
                    v_245 = v_243 / v_244;
                    v_246 = v_245 >= v_216;
                    if (v_246) {
                        total_9 = total_8;
                        block_9 = block_8;
                        terms_8 = terms_7;
                        v_242 = ky_1 + 1u;
                        total_8 = total_9;
                        block_8 = block_9;
                        terms_7 = terms_8;
                        ky_1 = v_242;
                        continue;
                    }
                    total_10 = total_8;
                    block_10 = block_8;
                    terms_9 = terms_7;
                    kx_1 = 0u;
                    while (true) {
                        v_247 = kx_1 < v_226;
                        if (!(v_247)) {
                            break;
                        }
                        v_248 = cp.pl;
                        v_249 = v_17 + v_248;
                        v_250 = int(v_249);
                        v_251 = cp.dw;
                        v_252 = kx_1 * v_251;
                        v_253 = int(v_252);
                        v_254 = v_250 - v_253;
                        v_255 = v_254 < 0;
                        if (v_255) {
                            sc_7 = v_255;
                        } else {
                            v_256 = uint(v_254);
                            v_257 = cp.sw;
                            v_258 = v_256 % v_257;
                            v_259 = v_258 != 0u;
                            sc_7 = v_259;
                        }
                        if (sc_7) {
                            total_11 = total_10;
                            block_11 = block_10;
                            terms_10 = terms_9;
                            v_260 = kx_1 + 1u;
                            total_10 = total_11;
                            block_10 = block_11;
                            terms_9 = terms_10;
                            kx_1 = v_260;
                            continue;
                        }
                        v_261 = uint(v_254);
                        v_262 = cp.sw;
                        v_263 = v_261 / v_262;
                        v_264 = v_263 >= v_218;
                        if (v_264) {
                            total_11 = total_10;
                            block_11 = block_10;
                            terms_10 = terms_9;
                            v_260 = kx_1 + 1u;
                            total_10 = total_11;
                            block_10 = block_11;
                            terms_9 = terms_10;
                            kx_1 = v_260;
                            continue;
                        }
                        v_265 = v_245 * v_218;
                        v_266 = v_220 + v_265;
                        v_267 = v_266 + v_263;
                        while (true) {
                            v_268 = v_8 == 1u;
                            if (v_268) {
                                sc_8 = v_268;
                            } else {
                                v_269 = v_8 == 2u;
                                sc_8 = v_269;
                            }
                            if (sc_8) {
                                TSize_ret_2 = 2u;
                                break;
                            }
                            v_270 = v_8 == 6u;
                            if (v_270) {
                                sc_9 = v_270;
                            } else {
                                v_271 = v_8 == 7u;
                                sc_9 = v_271;
                            }
                            if (sc_9) {
                                TSize_ret_2 = 1u;
                                break;
                            }
                            v_272 = v_8 == 5u;
                            if (v_272) {
                                TSize_ret_2 = 8u;
                                break;
                            }
                            TSize_ret_2 = 4u;
                            break;
                        }
                        while (true) {
                            v_273 = TSize_ret_2 == 4u;
                            if (v_273) {
                                v_274 = v_267 * 4u;
                                v_275 = v_274 >> 2u;
                                v_276 = CX.data[v_275];
                                LoadBits_ret_2 = v_276;
                                break;
                            }
                            v_277 = TSize_ret_2 == 2u;
                            if (v_277) {
                                v_278 = v_267 >> 1u;
                                v_279 = v_278 * 4u;
                                v_280 = v_279 >> 2u;
                                v_281 = CX.data[v_280];
                                v_282 = v_267 & 1u;
                                v_283 = v_282 * 16u;
                                v_284 = v_283 & 31u;
                                v_285 = v_281 >> ((v_284 & 31u));
                                v_286 = v_285 & 65535u;
                                LoadBits_ret_2 = v_286;
                                break;
                            }
                            v_287 = v_267 >> 2u;
                            v_288 = v_287 * 4u;
                            v_289 = v_288 >> 2u;
                            v_290 = CX.data[v_289];
                            v_291 = v_267 & 3u;
                            v_292 = v_291 * 8u;
                            v_293 = v_292 & 31u;
                            v_294 = v_290 >> ((v_293 & 31u));
                            v_295 = v_294 & 255u;
                            LoadBits_ret_2 = v_295;
                            break;
                        }
                        while (true) {
                            if (v_268) {
                                while (true) {
                                    v_296 = LoadBits_ret_2 & 32768u;
                                    v_297 = v_296 << 16u;
                                    v_298 = LoadBits_ret_2 >> 10u;
                                    v_299 = v_298 & 31u;
                                    v_300 = LoadBits_ret_2 & 1023u;
                                    v_301 = v_299 == 31u;
                                    if (v_301) {
                                        v_302 = v_297 | 2139095040u;
                                        v_303 = v_300 << 13u;
                                        v_304 = v_302 | v_303;
                                        v_305 = as_type<float>(v_304);
                                        HalfToFloat_ret_2 = v_305;
                                        break;
                                    }
                                    v_306 = v_299 == 0u;
                                    if (v_306) {
                                        v_307 = v_300 == 0u;
                                        if (v_307) {
                                            v_308 = as_type<float>(v_297);
                                            HalfToFloat_ret_2 = v_308;
                                            break;
                                        }
                                        v_309 = float(v_300);
                                        v_310 = v_309 * (5.9604645e-08f);
                                        v_311 = as_type<uint>(v_310);
                                        v_312 = v_311 | v_297;
                                        v_313 = as_type<float>(v_312);
                                        HalfToFloat_ret_2 = v_313;
                                        break;
                                    }
                                    v_314 = v_299 + 112u;
                                    v_315 = v_314 << 23u;
                                    v_316 = v_297 | v_315;
                                    v_317 = v_300 << 13u;
                                    v_318 = v_316 | v_317;
                                    v_319 = as_type<float>(v_318);
                                    HalfToFloat_ret_2 = v_319;
                                    break;
                                }
                                BitsToFloat_ret_2 = HalfToFloat_ret_2;
                                break;
                            }
                            v_320 = v_8 == 2u;
                            if (v_320) {
                                v_321 = LoadBits_ret_2 << 16u;
                                v_322 = as_type<float>(v_321);
                                BitsToFloat_ret_2 = v_322;
                                break;
                            }
                            v_323 = as_type<float>(LoadBits_ret_2);
                            BitsToFloat_ret_2 = v_323;
                            break;
                        }
                        v_324 = ky_1 * v_226;
                        v_325 = v_228 + v_324;
                        v_326 = v_325 + kx_1;
                        while (true) {
                            if (v_268) {
                                sc_10 = v_268;
                            } else {
                                v_327 = v_8 == 2u;
                                sc_10 = v_327;
                            }
                            if (sc_10) {
                                TSize_ret_3 = 2u;
                                break;
                            }
                            v_328 = v_8 == 6u;
                            if (v_328) {
                                sc_11 = v_328;
                            } else {
                                v_329 = v_8 == 7u;
                                sc_11 = v_329;
                            }
                            if (sc_11) {
                                TSize_ret_3 = 1u;
                                break;
                            }
                            v_330 = v_8 == 5u;
                            if (v_330) {
                                TSize_ret_3 = 8u;
                                break;
                            }
                            TSize_ret_3 = 4u;
                            break;
                        }
                        while (true) {
                            v_331 = TSize_ret_3 == 4u;
                            if (v_331) {
                                v_332 = v_326 * 4u;
                                v_333 = v_332 >> 2u;
                                v_334 = CW.data[v_333];
                                LoadBits_ret_3 = v_334;
                                break;
                            }
                            v_335 = TSize_ret_3 == 2u;
                            if (v_335) {
                                v_336 = v_326 >> 1u;
                                v_337 = v_336 * 4u;
                                v_338 = v_337 >> 2u;
                                v_339 = CW.data[v_338];
                                v_340 = v_326 & 1u;
                                v_341 = v_340 * 16u;
                                v_342 = v_341 & 31u;
                                v_343 = v_339 >> ((v_342 & 31u));
                                v_344 = v_343 & 65535u;
                                LoadBits_ret_3 = v_344;
                                break;
                            }
                            v_345 = v_326 >> 2u;
                            v_346 = v_345 * 4u;
                            v_347 = v_346 >> 2u;
                            v_348 = CW.data[v_347];
                            v_349 = v_326 & 3u;
                            v_350 = v_349 * 8u;
                            v_351 = v_350 & 31u;
                            v_352 = v_348 >> ((v_351 & 31u));
                            v_353 = v_352 & 255u;
                            LoadBits_ret_3 = v_353;
                            break;
                        }
                        while (true) {
                            if (v_268) {
                                while (true) {
                                    v_354 = LoadBits_ret_3 & 32768u;
                                    v_355 = v_354 << 16u;
                                    v_356 = LoadBits_ret_3 >> 10u;
                                    v_357 = v_356 & 31u;
                                    v_358 = LoadBits_ret_3 & 1023u;
                                    v_359 = v_357 == 31u;
                                    if (v_359) {
                                        v_360 = v_355 | 2139095040u;
                                        v_361 = v_358 << 13u;
                                        v_362 = v_360 | v_361;
                                        v_363 = as_type<float>(v_362);
                                        HalfToFloat_ret_3 = v_363;
                                        break;
                                    }
                                    v_364 = v_357 == 0u;
                                    if (v_364) {
                                        v_365 = v_358 == 0u;
                                        if (v_365) {
                                            v_366 = as_type<float>(v_355);
                                            HalfToFloat_ret_3 = v_366;
                                            break;
                                        }
                                        v_367 = float(v_358);
                                        v_368 = v_367 * (5.9604645e-08f);
                                        v_369 = as_type<uint>(v_368);
                                        v_370 = v_369 | v_355;
                                        v_371 = as_type<float>(v_370);
                                        HalfToFloat_ret_3 = v_371;
                                        break;
                                    }
                                    v_372 = v_357 + 112u;
                                    v_373 = v_372 << 23u;
                                    v_374 = v_355 | v_373;
                                    v_375 = v_358 << 13u;
                                    v_376 = v_374 | v_375;
                                    v_377 = as_type<float>(v_376);
                                    HalfToFloat_ret_3 = v_377;
                                    break;
                                }
                                BitsToFloat_ret_3 = HalfToFloat_ret_3;
                                break;
                            }
                            v_378 = v_8 == 2u;
                            if (v_378) {
                                v_379 = LoadBits_ret_3 << 16u;
                                v_380 = as_type<float>(v_379);
                                BitsToFloat_ret_3 = v_380;
                                break;
                            }
                            v_381 = as_type<float>(LoadBits_ret_3);
                            BitsToFloat_ret_3 = v_381;
                            break;
                        }
                        v_382 = BitsToFloat_ret_2 * BitsToFloat_ret_3;
                        v_383 = block_10 + v_382;
                        v_384 = terms_9 + 1u;
                        v_385 = v_384 == 32u;
                        if (v_385) {
                            v_386 = total_10 + v_383;
                            total_12 = v_386;
                            block_12 = 0.0f;
                            terms_11 = 0u;
                        } else {
                            total_12 = total_10;
                            block_12 = v_383;
                            terms_11 = v_384;
                        }
                        total_11 = total_12;
                        block_11 = block_12;
                        terms_10 = terms_11;
                        v_260 = kx_1 + 1u;
                        total_10 = total_11;
                        block_10 = block_11;
                        terms_9 = terms_10;
                        kx_1 = v_260;
                    }
                    total_9 = total_10;
                    block_9 = block_10;
                    terms_8 = terms_9;
                    v_242 = ky_1 + 1u;
                    total_8 = total_9;
                    block_8 = block_9;
                    terms_7 = terms_8;
                    ky_1 = v_242;
                }
                v_387 = c_1 + 1u;
                total_7 = total_8;
                block_7 = block_8;
                terms_6 = terms_7;
                c_1 = v_387;
            }
            total_6 = total_7;
            block_6 = block_7;
        }
        v_388 = total_6 + block_6;
        v_389 = cp.flags;
        v_390 = v_389 & 1u;
        v_391 = v_390 != 0u;
        if (v_391) {
            v_392 = cp.boff;
            v_393 = v_392 + v_23;
            while (true) {
                v_394 = v_8 == 1u;
                if (v_394) {
                    sc_12 = v_394;
                } else {
                    v_395 = v_8 == 2u;
                    sc_12 = v_395;
                }
                if (sc_12) {
                    TSize_ret_4 = 2u;
                    break;
                }
                v_396 = v_8 == 6u;
                if (v_396) {
                    sc_13 = v_396;
                } else {
                    v_397 = v_8 == 7u;
                    sc_13 = v_397;
                }
                if (sc_13) {
                    TSize_ret_4 = 1u;
                    break;
                }
                v_398 = v_8 == 5u;
                if (v_398) {
                    TSize_ret_4 = 8u;
                    break;
                }
                TSize_ret_4 = 4u;
                break;
            }
            while (true) {
                v_399 = TSize_ret_4 == 4u;
                if (v_399) {
                    v_400 = v_393 * 4u;
                    v_401 = v_400 >> 2u;
                    v_402 = CB.data[v_401];
                    LoadBits_ret_4 = v_402;
                    break;
                }
                v_403 = TSize_ret_4 == 2u;
                if (v_403) {
                    v_404 = v_393 >> 1u;
                    v_405 = v_404 * 4u;
                    v_406 = v_405 >> 2u;
                    v_407 = CB.data[v_406];
                    v_408 = v_393 & 1u;
                    v_409 = v_408 * 16u;
                    v_410 = v_409 & 31u;
                    v_411 = v_407 >> ((v_410 & 31u));
                    v_412 = v_411 & 65535u;
                    LoadBits_ret_4 = v_412;
                    break;
                }
                v_413 = v_393 >> 2u;
                v_414 = v_413 * 4u;
                v_415 = v_414 >> 2u;
                v_416 = CB.data[v_415];
                v_417 = v_393 & 3u;
                v_418 = v_417 * 8u;
                v_419 = v_418 & 31u;
                v_420 = v_416 >> ((v_419 & 31u));
                v_421 = v_420 & 255u;
                LoadBits_ret_4 = v_421;
                break;
            }
            while (true) {
                if (v_394) {
                    while (true) {
                        v_422 = LoadBits_ret_4 & 32768u;
                        v_423 = v_422 << 16u;
                        v_424 = LoadBits_ret_4 >> 10u;
                        v_425 = v_424 & 31u;
                        v_426 = LoadBits_ret_4 & 1023u;
                        v_427 = v_425 == 31u;
                        if (v_427) {
                            v_428 = v_423 | 2139095040u;
                            v_429 = v_426 << 13u;
                            v_430 = v_428 | v_429;
                            v_431 = as_type<float>(v_430);
                            HalfToFloat_ret_4 = v_431;
                            break;
                        }
                        v_432 = v_425 == 0u;
                        if (v_432) {
                            v_433 = v_426 == 0u;
                            if (v_433) {
                                v_434 = as_type<float>(v_423);
                                HalfToFloat_ret_4 = v_434;
                                break;
                            }
                            v_435 = float(v_426);
                            v_436 = v_435 * (5.9604645e-08f);
                            v_437 = as_type<uint>(v_436);
                            v_438 = v_437 | v_423;
                            v_439 = as_type<float>(v_438);
                            HalfToFloat_ret_4 = v_439;
                            break;
                        }
                        v_440 = v_425 + 112u;
                        v_441 = v_440 << 23u;
                        v_442 = v_423 | v_441;
                        v_443 = v_426 << 13u;
                        v_444 = v_442 | v_443;
                        v_445 = as_type<float>(v_444);
                        HalfToFloat_ret_4 = v_445;
                        break;
                    }
                    BitsToFloat_ret_4 = HalfToFloat_ret_4;
                    break;
                }
                v_446 = v_8 == 2u;
                if (v_446) {
                    v_447 = LoadBits_ret_4 << 16u;
                    v_448 = as_type<float>(v_447);
                    BitsToFloat_ret_4 = v_448;
                    break;
                }
                v_449 = as_type<float>(LoadBits_ret_4);
                BitsToFloat_ret_4 = v_449;
                break;
            }
            v_450 = v_388 + BitsToFloat_ret_4;
            y = v_450;
        } else {
            y = v_388;
        }
        v_451 = v_389 & 2u;
        v_452 = v_451 != 0u;
        if (v_452) {
            v_453 = cp.roff;
            v_454 = v_453 + v_7;
            while (true) {
                v_455 = v_8 == 1u;
                if (v_455) {
                    sc_14 = v_455;
                } else {
                    v_456 = v_8 == 2u;
                    sc_14 = v_456;
                }
                if (sc_14) {
                    TSize_ret_5 = 2u;
                    break;
                }
                v_457 = v_8 == 6u;
                if (v_457) {
                    sc_15 = v_457;
                } else {
                    v_458 = v_8 == 7u;
                    sc_15 = v_458;
                }
                if (sc_15) {
                    TSize_ret_5 = 1u;
                    break;
                }
                v_459 = v_8 == 5u;
                if (v_459) {
                    TSize_ret_5 = 8u;
                    break;
                }
                TSize_ret_5 = 4u;
                break;
            }
            while (true) {
                v_460 = TSize_ret_5 == 4u;
                if (v_460) {
                    v_461 = v_454 * 4u;
                    v_462 = v_461 >> 2u;
                    v_463 = CR.data[v_462];
                    LoadBits_ret_5 = v_463;
                    break;
                }
                v_464 = TSize_ret_5 == 2u;
                if (v_464) {
                    v_465 = v_454 >> 1u;
                    v_466 = v_465 * 4u;
                    v_467 = v_466 >> 2u;
                    v_468 = CR.data[v_467];
                    v_469 = v_454 & 1u;
                    v_470 = v_469 * 16u;
                    v_471 = v_470 & 31u;
                    v_472 = v_468 >> ((v_471 & 31u));
                    v_473 = v_472 & 65535u;
                    LoadBits_ret_5 = v_473;
                    break;
                }
                v_474 = v_454 >> 2u;
                v_475 = v_474 * 4u;
                v_476 = v_475 >> 2u;
                v_477 = CR.data[v_476];
                v_478 = v_454 & 3u;
                v_479 = v_478 * 8u;
                v_480 = v_479 & 31u;
                v_481 = v_477 >> ((v_480 & 31u));
                v_482 = v_481 & 255u;
                LoadBits_ret_5 = v_482;
                break;
            }
            while (true) {
                if (v_455) {
                    while (true) {
                        v_483 = LoadBits_ret_5 & 32768u;
                        v_484 = v_483 << 16u;
                        v_485 = LoadBits_ret_5 >> 10u;
                        v_486 = v_485 & 31u;
                        v_487 = LoadBits_ret_5 & 1023u;
                        v_488 = v_486 == 31u;
                        if (v_488) {
                            v_489 = v_484 | 2139095040u;
                            v_490 = v_487 << 13u;
                            v_491 = v_489 | v_490;
                            v_492 = as_type<float>(v_491);
                            HalfToFloat_ret_5 = v_492;
                            break;
                        }
                        v_493 = v_486 == 0u;
                        if (v_493) {
                            v_494 = v_487 == 0u;
                            if (v_494) {
                                v_495 = as_type<float>(v_484);
                                HalfToFloat_ret_5 = v_495;
                                break;
                            }
                            v_496 = float(v_487);
                            v_497 = v_496 * (5.9604645e-08f);
                            v_498 = as_type<uint>(v_497);
                            v_499 = v_498 | v_484;
                            v_500 = as_type<float>(v_499);
                            HalfToFloat_ret_5 = v_500;
                            break;
                        }
                        v_501 = v_486 + 112u;
                        v_502 = v_501 << 23u;
                        v_503 = v_484 | v_502;
                        v_504 = v_487 << 13u;
                        v_505 = v_503 | v_504;
                        v_506 = as_type<float>(v_505);
                        HalfToFloat_ret_5 = v_506;
                        break;
                    }
                    BitsToFloat_ret_5 = HalfToFloat_ret_5;
                    break;
                }
                v_507 = v_8 == 2u;
                if (v_507) {
                    v_508 = LoadBits_ret_5 << 16u;
                    v_509 = as_type<float>(v_508);
                    BitsToFloat_ret_5 = v_509;
                    break;
                }
                v_510 = as_type<float>(LoadBits_ret_5);
                BitsToFloat_ret_5 = v_510;
                break;
            }
            v_511 = y + BitsToFloat_ret_5;
            y_1 = v_511;
        } else {
            y_1 = y;
        }
        v_512 = cp.act;
        v_513 = cp.p0;
        v_514 = cp.p1;
        while (true) {
            switch (v_512) {
            default:
            {
                ApplyUnary_ret = 0.0f;
                ApplyUnary_returned = false;
                break;
            }
            case 1u:
            {
                v_515 = as_type<uint>(y_1);
                v_516 = v_515 ^ 2147483648u;
                v_517 = as_type<float>(v_516);
                ApplyUnary_ret = v_517;
                ApplyUnary_returned = true;
                break;
            }
            case 2u:
            {
                v_518 = as_type<uint>(y_1);
                v_519 = v_518 & 2147483647u;
                v_520 = as_type<float>(v_519);
                ApplyUnary_ret = v_520;
                ApplyUnary_returned = true;
                break;
            }
            case 3u:
            {
                v_521 = sqrt(y_1);
                ApplyUnary_ret = v_521;
                ApplyUnary_returned = true;
                break;
            }
            case 4u:
            {
                v_522 = 1.0f / y_1;
                ApplyUnary_ret = v_522;
                ApplyUnary_returned = true;
                break;
            }
            case 5u:
            {
                v_523 = exp(y_1);
                ApplyUnary_ret = v_523;
                ApplyUnary_returned = true;
                break;
            }
            case 6u:
            {
                v_524 = log(y_1);
                ApplyUnary_ret = v_524;
                ApplyUnary_returned = true;
                break;
            }
            case 7u:
            {
                v_525 = abs(y_1);
                v_526 = min(v_525, 20.0f);
                v_527 = ((-2.0f)) * v_526;
                v_528 = exp(v_527);
                v_529 = 1.0f - v_528;
                v_530 = 1.0f + v_528;
                v_531 = v_529 / v_530;
                v_532 = y_1 < 0.0f;
                if (v_532) {
                    v_533 = -v_531;
                    cond = v_533;
                } else {
                    v_534 = as_type<uint>(y_1);
                    v_535 = v_534 & 2139095040u;
                    v_536 = v_535 == 2139095040u;
                    if (v_536) {
                        v_537 = v_534 & 8388607u;
                        v_538 = v_537 != 0u;
                        sc_16 = v_538;
                    } else {
                        sc_16 = v_536;
                    }
                    if (sc_16) {
                        cond_1 = y_1;
                    } else {
                        cond_1 = v_531;
                    }
                    cond = cond_1;
                }
                ApplyUnary_ret = cond;
                ApplyUnary_returned = true;
                break;
            }
            case 8u:
            {
                while (true) {
                    v_539 = abs(y_1);
                    v_540 = v_539 >= 3.9f;
                    if (v_540) {
                        v_541 = y_1 < 0.0f;
                        if (v_541) {
                            cond_2 = (-1.0f);
                        } else {
                            cond_2 = 1.0f;
                        }
                        ErfF_ret = cond_2;
                        break;
                    }
                    v_542 = v_539 * v_539;
                    v_543 = 2.0f * v_542;
                    t = v_539;
                    s = v_539;
                    n = 0u;
                    while (true) {
                        v_544 = n < 80u;
                        if (!(v_544)) {
                            s_1 = s;
                            break;
                        }
                        v_545 = t * v_543;
                        t_1 = n;
                        v_546 = kErfInv[t_1];
                        v_547 = v_545 * v_546;
                        v_548 = s + v_547;
                        v_549 = v_548 * (1e-08f);
                        v_550 = v_547 < v_549;
                        if (v_550) {
                            s_1 = v_548;
                            break;
                        }
                        v_551 = n + 1u;
                        t = v_547;
                        s = v_548;
                        n = v_551;
                    }
                    v_552 = -v_542;
                    v_553 = exp(v_552);
                    v_554 = 1.1283792f * v_553;
                    v_555 = v_554 * s_1;
                    v_556 = y_1 < 0.0f;
                    if (v_556) {
                        v_557 = -v_555;
                        cond_3 = v_557;
                    } else {
                        cond_3 = v_555;
                    }
                    ErfF_ret = cond_3;
                    break;
                }
                ApplyUnary_ret = ErfF_ret;
                ApplyUnary_returned = true;
                break;
            }
            case 9u:
            {
                v_558 = -y_1;
                v_559 = exp(v_558);
                v_560 = 1.0f + v_559;
                v_561 = 1.0f / v_560;
                ApplyUnary_ret = v_561;
                ApplyUnary_returned = true;
                break;
            }
            case 10u:
            {
                v_562 = as_type<uint>(y_1);
                v_563 = v_562 & 2139095040u;
                v_564 = v_563 == 2139095040u;
                if (v_564) {
                    v_565 = v_562 & 8388607u;
                    v_566 = v_565 != 0u;
                    sc_17 = v_566;
                } else {
                    sc_17 = v_564;
                }
                if (sc_17) {
                    cond_4 = y_1;
                } else {
                    v_567 = max(y_1, 0.0f);
                    cond_4 = v_567;
                }
                ApplyUnary_ret = cond_4;
                ApplyUnary_returned = true;
                break;
            }
            case 11u:
            {
                v_568 = y_1 * 0.70710677f;
                while (true) {
                    v_569 = abs(v_568);
                    v_570 = v_569 >= 3.9f;
                    if (v_570) {
                        v_571 = v_568 < 0.0f;
                        if (v_571) {
                            cond_5 = (-1.0f);
                        } else {
                            cond_5 = 1.0f;
                        }
                        ErfF_ret_1 = cond_5;
                        break;
                    }
                    v_572 = v_569 * v_569;
                    v_573 = 2.0f * v_572;
                    t_2 = v_569;
                    s_2 = v_569;
                    n_1 = 0u;
                    while (true) {
                        v_574 = n_1 < 80u;
                        if (!(v_574)) {
                            s_3 = s_2;
                            break;
                        }
                        v_575 = t_2 * v_573;
                        t_3 = n_1;
                        v_576 = kErfInv[t_3];
                        v_577 = v_575 * v_576;
                        v_578 = s_2 + v_577;
                        v_579 = v_578 * (1e-08f);
                        v_580 = v_577 < v_579;
                        if (v_580) {
                            s_3 = v_578;
                            break;
                        }
                        v_581 = n_1 + 1u;
                        t_2 = v_577;
                        s_2 = v_578;
                        n_1 = v_581;
                    }
                    v_582 = -v_572;
                    v_583 = exp(v_582);
                    v_584 = 1.1283792f * v_583;
                    v_585 = v_584 * s_3;
                    v_586 = v_568 < 0.0f;
                    if (v_586) {
                        v_587 = -v_585;
                        cond_6 = v_587;
                    } else {
                        cond_6 = v_585;
                    }
                    ErfF_ret_1 = cond_6;
                    break;
                }
                v_588 = 1.0f + ErfF_ret_1;
                v_589 = y_1 * 0.5f;
                v_590 = v_589 * v_588;
                ApplyUnary_ret = v_590;
                ApplyUnary_returned = true;
                break;
            }
            case 12u:
            {
                v_591 = y_1 * y_1;
                v_592 = v_591 * y_1;
                v_593 = 0.044715f * v_592;
                v_594 = y_1 + v_593;
                v_595 = 0.7978846f * v_594;
                v_596 = abs(v_595);
                v_597 = min(v_596, 20.0f);
                v_598 = ((-2.0f)) * v_597;
                v_599 = exp(v_598);
                v_600 = 1.0f - v_599;
                v_601 = 1.0f + v_599;
                v_602 = v_600 / v_601;
                v_603 = v_595 < 0.0f;
                if (v_603) {
                    v_604 = -v_602;
                    cond_7 = v_604;
                } else {
                    v_605 = as_type<uint>(v_595);
                    v_606 = v_605 & 2139095040u;
                    v_607 = v_606 == 2139095040u;
                    if (v_607) {
                        v_608 = v_605 & 8388607u;
                        v_609 = v_608 != 0u;
                        sc_18 = v_609;
                    } else {
                        sc_18 = v_607;
                    }
                    if (sc_18) {
                        cond_8 = v_595;
                    } else {
                        cond_8 = v_602;
                    }
                    cond_7 = cond_8;
                }
                v_610 = 1.0f + cond_7;
                v_611 = 0.5f * y_1;
                v_612 = v_611 * v_610;
                ApplyUnary_ret = v_612;
                ApplyUnary_returned = true;
                break;
            }
            case 13u:
            {
                v_613 = -y_1;
                v_614 = exp(v_613);
                v_615 = 1.0f + v_614;
                v_616 = y_1 / v_615;
                ApplyUnary_ret = v_616;
                ApplyUnary_returned = true;
                break;
            }
            case 14u:
            {
                v_617 = v_513 * y_1;
                v_618 = v_617 + v_514;
                v_619 = min(1.0f, v_618);
                v_620 = max(0.0f, v_619);
                ApplyUnary_ret = v_620;
                ApplyUnary_returned = true;
                break;
            }
            case 15u:
            {
                v_621 = precise::divide(y_1, 6.0f);
                v_622 = v_621 + 0.5f;
                v_623 = min(1.0f, v_622);
                v_624 = max(0.0f, v_623);
                v_625 = y_1 * v_624;
                ApplyUnary_ret = v_625;
                ApplyUnary_returned = true;
                break;
            }
            case 16u:
            {
                v_626 = max(y_1, v_513);
                v_627 = min(v_626, v_514);
                ApplyUnary_ret = v_627;
                ApplyUnary_returned = true;
                break;
            }
            case 17u:
            {
                v_628 = y_1 >= 0.0f;
                if (v_628) {
                    cond_9 = y_1;
                } else {
                    v_629 = v_513 * y_1;
                    cond_9 = v_629;
                }
                ApplyUnary_ret = cond_9;
                ApplyUnary_returned = true;
                break;
            }
            }
            if (ApplyUnary_returned) {
                ApplyUnary_ret_1 = ApplyUnary_ret;
                break;
            }
            ApplyUnary_ret_1 = y_1;
            break;
        }
        v_630 = as_type<uint>(ApplyUnary_ret_1);
        CO.data[v_15] = v_630;
        return;
    }
    v_631 = cp.ooff;
    v_632 = v_631 / 2u;
    v_633 = v_7 + v_632;
    v_634 = v_633 * 2u;
    v_635 = cp.n;
    v_636 = v_631 + v_635;
    v_637 = v_634 >= v_636;
    if (v_637) {
        return;
    }
    v_638 = v_633 * 4u;
    v_639 = v_638 >> 2u;
    v_640 = CO.data[v_639];
    ApplyUnary_ret_2 = 0.0f;
    word = v_640;
    l = 0u;
    while (true) {
        v_641 = l < 2u;
        if (!(v_641)) {
            break;
        }
        v_642 = v_634 + l;
        v_643 = int(v_642);
        v_644 = int(v_631);
        v_645 = v_643 - v_644;
        v_646 = v_645 < 0;
        if (v_646) {
            sc_19 = v_646;
        } else {
            v_647 = int(v_635);
            v_648 = v_645 >= v_647;
            sc_19 = v_648;
        }
        if (sc_19) {
            ApplyUnary_ret_3 = ApplyUnary_ret_2;
            word_1 = word;
            v_649 = l + 1u;
            ApplyUnary_ret_2 = ApplyUnary_ret_3;
            word = word_1;
            l = v_649;
            continue;
        }
        v_650 = uint(v_645);
        v_651 = cp.ow;
        v_652 = v_650 % v_651;
        v_653 = v_650 / v_651;
        v_654 = cp.oh;
        v_655 = v_653 % v_654;
        v_656 = v_653 / v_654;
        v_657 = cp.cout;
        v_658 = v_656 % v_657;
        v_659 = v_656 / v_657;
        v_660 = cp.mode;
        v_661 = v_660 == 0u;
        if (v_661) {
            v_662 = cp.cin;
            v_663 = cp.groups;
            v_664 = v_662 / v_663;
            v_665 = v_657 / v_663;
            v_666 = v_658 / v_665;
            total_13 = 0.0f;
            block_13 = 0.0f;
            terms_12 = 0u;
            c_2 = 0u;
            while (true) {
                v_667 = c_2 < v_664;
                if (!(v_667)) {
                    break;
                }
                v_668 = cp.xoff;
                v_669 = v_659 * v_662;
                v_670 = v_666 * v_664;
                v_671 = v_669 + v_670;
                v_672 = v_671 + c_2;
                v_673 = cp.h;
                v_674 = v_672 * v_673;
                v_675 = cp.w;
                v_676 = v_674 * v_675;
                v_677 = v_668 + v_676;
                v_678 = cp.woff;
                v_679 = v_658 * v_664;
                v_680 = v_679 + c_2;
                v_681 = cp.kh;
                v_682 = v_680 * v_681;
                v_683 = cp.kw;
                v_684 = v_682 * v_683;
                v_685 = v_678 + v_684;
                total_14 = total_13;
                block_14 = block_13;
                terms_13 = terms_12;
                ky_2 = 0u;
                while (true) {
                    v_686 = ky_2 < v_681;
                    if (!(v_686)) {
                        break;
                    }
                    v_687 = cp.sh;
                    v_688 = v_655 * v_687;
                    v_689 = cp.dh;
                    v_690 = ky_2 * v_689;
                    v_691 = v_688 + v_690;
                    v_692 = int(v_691);
                    v_693 = cp.pt;
                    v_694 = int(v_693);
                    v_695 = v_692 - v_694;
                    v_696 = v_695 < 0;
                    if (v_696) {
                        sc_20 = v_696;
                    } else {
                        v_697 = int(v_673);
                        v_698 = v_695 >= v_697;
                        sc_20 = v_698;
                    }
                    if (sc_20) {
                        total_15 = total_14;
                        block_15 = block_14;
                        terms_14 = terms_13;
                        v_699 = ky_2 + 1u;
                        total_14 = total_15;
                        block_14 = block_15;
                        terms_13 = terms_14;
                        ky_2 = v_699;
                        continue;
                    }
                    total_16 = total_14;
                    block_16 = block_14;
                    terms_15 = terms_13;
                    kx_2 = 0u;
                    while (true) {
                        v_700 = kx_2 < v_683;
                        if (!(v_700)) {
                            break;
                        }
                        v_701 = cp.sw;
                        v_702 = v_652 * v_701;
                        v_703 = cp.dw;
                        v_704 = kx_2 * v_703;
                        v_705 = v_702 + v_704;
                        v_706 = int(v_705);
                        v_707 = cp.pl;
                        v_708 = int(v_707);
                        v_709 = v_706 - v_708;
                        v_710 = v_709 < 0;
                        if (v_710) {
                            sc_21 = v_710;
                        } else {
                            v_711 = int(v_675);
                            v_712 = v_709 >= v_711;
                            sc_21 = v_712;
                        }
                        if (sc_21) {
                            total_17 = total_16;
                            block_17 = block_16;
                            terms_16 = terms_15;
                            v_713 = kx_2 + 1u;
                            total_16 = total_17;
                            block_16 = block_17;
                            terms_15 = terms_16;
                            kx_2 = v_713;
                            continue;
                        }
                        v_714 = uint(v_695);
                        v_715 = v_714 * v_675;
                        v_716 = v_677 + v_715;
                        v_717 = uint(v_709);
                        v_718 = v_716 + v_717;
                        while (true) {
                            v_719 = v_8 == 1u;
                            if (v_719) {
                                sc_22 = v_719;
                            } else {
                                v_720 = v_8 == 2u;
                                sc_22 = v_720;
                            }
                            if (sc_22) {
                                TSize_ret_6 = 2u;
                                break;
                            }
                            v_721 = v_8 == 6u;
                            if (v_721) {
                                sc_23 = v_721;
                            } else {
                                v_722 = v_8 == 7u;
                                sc_23 = v_722;
                            }
                            if (sc_23) {
                                TSize_ret_6 = 1u;
                                break;
                            }
                            v_723 = v_8 == 5u;
                            if (v_723) {
                                TSize_ret_6 = 8u;
                                break;
                            }
                            TSize_ret_6 = 4u;
                            break;
                        }
                        while (true) {
                            v_724 = TSize_ret_6 == 4u;
                            if (v_724) {
                                v_725 = v_718 * 4u;
                                v_726 = v_725 >> 2u;
                                v_727 = CX.data[v_726];
                                LoadBits_ret_6 = v_727;
                                break;
                            }
                            v_728 = TSize_ret_6 == 2u;
                            if (v_728) {
                                v_729 = v_718 >> 1u;
                                v_730 = v_729 * 4u;
                                v_731 = v_730 >> 2u;
                                v_732 = CX.data[v_731];
                                v_733 = v_718 & 1u;
                                v_734 = v_733 * 16u;
                                v_735 = v_734 & 31u;
                                v_736 = v_732 >> ((v_735 & 31u));
                                v_737 = v_736 & 65535u;
                                LoadBits_ret_6 = v_737;
                                break;
                            }
                            v_738 = v_718 >> 2u;
                            v_739 = v_738 * 4u;
                            v_740 = v_739 >> 2u;
                            v_741 = CX.data[v_740];
                            v_742 = v_718 & 3u;
                            v_743 = v_742 * 8u;
                            v_744 = v_743 & 31u;
                            v_745 = v_741 >> ((v_744 & 31u));
                            v_746 = v_745 & 255u;
                            LoadBits_ret_6 = v_746;
                            break;
                        }
                        while (true) {
                            if (v_719) {
                                while (true) {
                                    v_747 = LoadBits_ret_6 & 32768u;
                                    v_748 = v_747 << 16u;
                                    v_749 = LoadBits_ret_6 >> 10u;
                                    v_750 = v_749 & 31u;
                                    v_751 = LoadBits_ret_6 & 1023u;
                                    v_752 = v_750 == 31u;
                                    if (v_752) {
                                        v_753 = v_748 | 2139095040u;
                                        v_754 = v_751 << 13u;
                                        v_755 = v_753 | v_754;
                                        v_756 = as_type<float>(v_755);
                                        HalfToFloat_ret_6 = v_756;
                                        break;
                                    }
                                    v_757 = v_750 == 0u;
                                    if (v_757) {
                                        v_758 = v_751 == 0u;
                                        if (v_758) {
                                            v_759 = as_type<float>(v_748);
                                            HalfToFloat_ret_6 = v_759;
                                            break;
                                        }
                                        v_760 = float(v_751);
                                        v_761 = v_760 * (5.9604645e-08f);
                                        v_762 = as_type<uint>(v_761);
                                        v_763 = v_762 | v_748;
                                        v_764 = as_type<float>(v_763);
                                        HalfToFloat_ret_6 = v_764;
                                        break;
                                    }
                                    v_765 = v_750 + 112u;
                                    v_766 = v_765 << 23u;
                                    v_767 = v_748 | v_766;
                                    v_768 = v_751 << 13u;
                                    v_769 = v_767 | v_768;
                                    v_770 = as_type<float>(v_769);
                                    HalfToFloat_ret_6 = v_770;
                                    break;
                                }
                                BitsToFloat_ret_6 = HalfToFloat_ret_6;
                                break;
                            }
                            v_771 = v_8 == 2u;
                            if (v_771) {
                                v_772 = LoadBits_ret_6 << 16u;
                                v_773 = as_type<float>(v_772);
                                BitsToFloat_ret_6 = v_773;
                                break;
                            }
                            v_774 = as_type<float>(LoadBits_ret_6);
                            BitsToFloat_ret_6 = v_774;
                            break;
                        }
                        v_775 = ky_2 * v_683;
                        v_776 = v_685 + v_775;
                        v_777 = v_776 + kx_2;
                        while (true) {
                            if (v_719) {
                                sc_24 = v_719;
                            } else {
                                v_778 = v_8 == 2u;
                                sc_24 = v_778;
                            }
                            if (sc_24) {
                                TSize_ret_7 = 2u;
                                break;
                            }
                            v_779 = v_8 == 6u;
                            if (v_779) {
                                sc_25 = v_779;
                            } else {
                                v_780 = v_8 == 7u;
                                sc_25 = v_780;
                            }
                            if (sc_25) {
                                TSize_ret_7 = 1u;
                                break;
                            }
                            v_781 = v_8 == 5u;
                            if (v_781) {
                                TSize_ret_7 = 8u;
                                break;
                            }
                            TSize_ret_7 = 4u;
                            break;
                        }
                        while (true) {
                            v_782 = TSize_ret_7 == 4u;
                            if (v_782) {
                                v_783 = v_777 * 4u;
                                v_784 = v_783 >> 2u;
                                v_785 = CW.data[v_784];
                                LoadBits_ret_7 = v_785;
                                break;
                            }
                            v_786 = TSize_ret_7 == 2u;
                            if (v_786) {
                                v_787 = v_777 >> 1u;
                                v_788 = v_787 * 4u;
                                v_789 = v_788 >> 2u;
                                v_790 = CW.data[v_789];
                                v_791 = v_777 & 1u;
                                v_792 = v_791 * 16u;
                                v_793 = v_792 & 31u;
                                v_794 = v_790 >> ((v_793 & 31u));
                                v_795 = v_794 & 65535u;
                                LoadBits_ret_7 = v_795;
                                break;
                            }
                            v_796 = v_777 >> 2u;
                            v_797 = v_796 * 4u;
                            v_798 = v_797 >> 2u;
                            v_799 = CW.data[v_798];
                            v_800 = v_777 & 3u;
                            v_801 = v_800 * 8u;
                            v_802 = v_801 & 31u;
                            v_803 = v_799 >> ((v_802 & 31u));
                            v_804 = v_803 & 255u;
                            LoadBits_ret_7 = v_804;
                            break;
                        }
                        while (true) {
                            if (v_719) {
                                while (true) {
                                    v_805 = LoadBits_ret_7 & 32768u;
                                    v_806 = v_805 << 16u;
                                    v_807 = LoadBits_ret_7 >> 10u;
                                    v_808 = v_807 & 31u;
                                    v_809 = LoadBits_ret_7 & 1023u;
                                    v_810 = v_808 == 31u;
                                    if (v_810) {
                                        v_811 = v_806 | 2139095040u;
                                        v_812 = v_809 << 13u;
                                        v_813 = v_811 | v_812;
                                        v_814 = as_type<float>(v_813);
                                        HalfToFloat_ret_7 = v_814;
                                        break;
                                    }
                                    v_815 = v_808 == 0u;
                                    if (v_815) {
                                        v_816 = v_809 == 0u;
                                        if (v_816) {
                                            v_817 = as_type<float>(v_806);
                                            HalfToFloat_ret_7 = v_817;
                                            break;
                                        }
                                        v_818 = float(v_809);
                                        v_819 = v_818 * (5.9604645e-08f);
                                        v_820 = as_type<uint>(v_819);
                                        v_821 = v_820 | v_806;
                                        v_822 = as_type<float>(v_821);
                                        HalfToFloat_ret_7 = v_822;
                                        break;
                                    }
                                    v_823 = v_808 + 112u;
                                    v_824 = v_823 << 23u;
                                    v_825 = v_806 | v_824;
                                    v_826 = v_809 << 13u;
                                    v_827 = v_825 | v_826;
                                    v_828 = as_type<float>(v_827);
                                    HalfToFloat_ret_7 = v_828;
                                    break;
                                }
                                BitsToFloat_ret_7 = HalfToFloat_ret_7;
                                break;
                            }
                            v_829 = v_8 == 2u;
                            if (v_829) {
                                v_830 = LoadBits_ret_7 << 16u;
                                v_831 = as_type<float>(v_830);
                                BitsToFloat_ret_7 = v_831;
                                break;
                            }
                            v_832 = as_type<float>(LoadBits_ret_7);
                            BitsToFloat_ret_7 = v_832;
                            break;
                        }
                        v_833 = BitsToFloat_ret_6 * BitsToFloat_ret_7;
                        v_834 = block_16 + v_833;
                        v_835 = terms_15 + 1u;
                        v_836 = v_835 == 32u;
                        if (v_836) {
                            v_837 = total_16 + v_834;
                            total_18 = v_837;
                            block_18 = 0.0f;
                            terms_17 = 0u;
                        } else {
                            total_18 = total_16;
                            block_18 = v_834;
                            terms_17 = v_835;
                        }
                        total_17 = total_18;
                        block_17 = block_18;
                        terms_16 = terms_17;
                        v_713 = kx_2 + 1u;
                        total_16 = total_17;
                        block_16 = block_17;
                        terms_15 = terms_16;
                        kx_2 = v_713;
                    }
                    total_15 = total_16;
                    block_15 = block_16;
                    terms_14 = terms_15;
                    v_699 = ky_2 + 1u;
                    total_14 = total_15;
                    block_14 = block_15;
                    terms_13 = terms_14;
                    ky_2 = v_699;
                }
                v_838 = c_2 + 1u;
                total_13 = total_14;
                block_13 = block_14;
                terms_12 = terms_13;
                c_2 = v_838;
            }
            total_19 = total_13;
            block_19 = block_13;
        } else {
            v_839 = cp.cin;
            v_840 = cp.groups;
            v_841 = v_839 / v_840;
            v_842 = v_657 / v_840;
            v_843 = v_658 / v_842;
            v_844 = v_658 % v_842;
            total_20 = 0.0f;
            block_20 = 0.0f;
            terms_18 = 0u;
            c_3 = 0u;
            while (true) {
                v_845 = c_3 < v_841;
                if (!(v_845)) {
                    break;
                }
                v_846 = v_843 * v_841;
                v_847 = v_846 + c_3;
                v_848 = cp.xoff;
                v_849 = v_659 * v_839;
                v_850 = v_849 + v_847;
                v_851 = cp.h;
                v_852 = v_850 * v_851;
                v_853 = cp.w;
                v_854 = v_852 * v_853;
                v_855 = v_848 + v_854;
                v_856 = cp.woff;
                v_857 = v_847 * v_842;
                v_858 = v_857 + v_844;
                v_859 = cp.kh;
                v_860 = v_858 * v_859;
                v_861 = cp.kw;
                v_862 = v_860 * v_861;
                v_863 = v_856 + v_862;
                total_21 = total_20;
                block_21 = block_20;
                terms_19 = terms_18;
                ky_3 = 0u;
                while (true) {
                    v_864 = ky_3 < v_859;
                    if (!(v_864)) {
                        break;
                    }
                    v_865 = cp.pt;
                    v_866 = v_655 + v_865;
                    v_867 = int(v_866);
                    v_868 = cp.dh;
                    v_869 = ky_3 * v_868;
                    v_870 = int(v_869);
                    v_871 = v_867 - v_870;
                    v_872 = v_871 < 0;
                    if (v_872) {
                        sc_26 = v_872;
                    } else {
                        v_873 = uint(v_871);
                        v_874 = cp.sh;
                        v_875 = v_873 % v_874;
                        v_876 = v_875 != 0u;
                        sc_26 = v_876;
                    }
                    if (sc_26) {
                        total_22 = total_21;
                        block_22 = block_21;
                        terms_20 = terms_19;
                        v_877 = ky_3 + 1u;
                        total_21 = total_22;
                        block_21 = block_22;
                        terms_19 = terms_20;
                        ky_3 = v_877;
                        continue;
                    }
                    v_878 = uint(v_871);
                    v_879 = cp.sh;
                    v_880 = v_878 / v_879;
                    v_881 = v_880 >= v_851;
                    if (v_881) {
                        total_22 = total_21;
                        block_22 = block_21;
                        terms_20 = terms_19;
                        v_877 = ky_3 + 1u;
                        total_21 = total_22;
                        block_21 = block_22;
                        terms_19 = terms_20;
                        ky_3 = v_877;
                        continue;
                    }
                    total_23 = total_21;
                    block_23 = block_21;
                    terms_21 = terms_19;
                    kx_3 = 0u;
                    while (true) {
                        v_882 = kx_3 < v_861;
                        if (!(v_882)) {
                            break;
                        }
                        v_883 = cp.pl;
                        v_884 = v_652 + v_883;
                        v_885 = int(v_884);
                        v_886 = cp.dw;
                        v_887 = kx_3 * v_886;
                        v_888 = int(v_887);
                        v_889 = v_885 - v_888;
                        v_890 = v_889 < 0;
                        if (v_890) {
                            sc_27 = v_890;
                        } else {
                            v_891 = uint(v_889);
                            v_892 = cp.sw;
                            v_893 = v_891 % v_892;
                            v_894 = v_893 != 0u;
                            sc_27 = v_894;
                        }
                        if (sc_27) {
                            total_24 = total_23;
                            block_24 = block_23;
                            terms_22 = terms_21;
                            v_895 = kx_3 + 1u;
                            total_23 = total_24;
                            block_23 = block_24;
                            terms_21 = terms_22;
                            kx_3 = v_895;
                            continue;
                        }
                        v_896 = uint(v_889);
                        v_897 = cp.sw;
                        v_898 = v_896 / v_897;
                        v_899 = v_898 >= v_853;
                        if (v_899) {
                            total_24 = total_23;
                            block_24 = block_23;
                            terms_22 = terms_21;
                            v_895 = kx_3 + 1u;
                            total_23 = total_24;
                            block_23 = block_24;
                            terms_21 = terms_22;
                            kx_3 = v_895;
                            continue;
                        }
                        v_900 = v_880 * v_853;
                        v_901 = v_855 + v_900;
                        v_902 = v_901 + v_898;
                        while (true) {
                            v_903 = v_8 == 1u;
                            if (v_903) {
                                sc_28 = v_903;
                            } else {
                                v_904 = v_8 == 2u;
                                sc_28 = v_904;
                            }
                            if (sc_28) {
                                TSize_ret_8 = 2u;
                                break;
                            }
                            v_905 = v_8 == 6u;
                            if (v_905) {
                                sc_29 = v_905;
                            } else {
                                v_906 = v_8 == 7u;
                                sc_29 = v_906;
                            }
                            if (sc_29) {
                                TSize_ret_8 = 1u;
                                break;
                            }
                            v_907 = v_8 == 5u;
                            if (v_907) {
                                TSize_ret_8 = 8u;
                                break;
                            }
                            TSize_ret_8 = 4u;
                            break;
                        }
                        while (true) {
                            v_908 = TSize_ret_8 == 4u;
                            if (v_908) {
                                v_909 = v_902 * 4u;
                                v_910 = v_909 >> 2u;
                                v_911 = CX.data[v_910];
                                LoadBits_ret_8 = v_911;
                                break;
                            }
                            v_912 = TSize_ret_8 == 2u;
                            if (v_912) {
                                v_913 = v_902 >> 1u;
                                v_914 = v_913 * 4u;
                                v_915 = v_914 >> 2u;
                                v_916 = CX.data[v_915];
                                v_917 = v_902 & 1u;
                                v_918 = v_917 * 16u;
                                v_919 = v_918 & 31u;
                                v_920 = v_916 >> ((v_919 & 31u));
                                v_921 = v_920 & 65535u;
                                LoadBits_ret_8 = v_921;
                                break;
                            }
                            v_922 = v_902 >> 2u;
                            v_923 = v_922 * 4u;
                            v_924 = v_923 >> 2u;
                            v_925 = CX.data[v_924];
                            v_926 = v_902 & 3u;
                            v_927 = v_926 * 8u;
                            v_928 = v_927 & 31u;
                            v_929 = v_925 >> ((v_928 & 31u));
                            v_930 = v_929 & 255u;
                            LoadBits_ret_8 = v_930;
                            break;
                        }
                        while (true) {
                            if (v_903) {
                                while (true) {
                                    v_931 = LoadBits_ret_8 & 32768u;
                                    v_932 = v_931 << 16u;
                                    v_933 = LoadBits_ret_8 >> 10u;
                                    v_934 = v_933 & 31u;
                                    v_935 = LoadBits_ret_8 & 1023u;
                                    v_936 = v_934 == 31u;
                                    if (v_936) {
                                        v_937 = v_932 | 2139095040u;
                                        v_938 = v_935 << 13u;
                                        v_939 = v_937 | v_938;
                                        v_940 = as_type<float>(v_939);
                                        HalfToFloat_ret_8 = v_940;
                                        break;
                                    }
                                    v_941 = v_934 == 0u;
                                    if (v_941) {
                                        v_942 = v_935 == 0u;
                                        if (v_942) {
                                            v_943 = as_type<float>(v_932);
                                            HalfToFloat_ret_8 = v_943;
                                            break;
                                        }
                                        v_944 = float(v_935);
                                        v_945 = v_944 * (5.9604645e-08f);
                                        v_946 = as_type<uint>(v_945);
                                        v_947 = v_946 | v_932;
                                        v_948 = as_type<float>(v_947);
                                        HalfToFloat_ret_8 = v_948;
                                        break;
                                    }
                                    v_949 = v_934 + 112u;
                                    v_950 = v_949 << 23u;
                                    v_951 = v_932 | v_950;
                                    v_952 = v_935 << 13u;
                                    v_953 = v_951 | v_952;
                                    v_954 = as_type<float>(v_953);
                                    HalfToFloat_ret_8 = v_954;
                                    break;
                                }
                                BitsToFloat_ret_8 = HalfToFloat_ret_8;
                                break;
                            }
                            v_955 = v_8 == 2u;
                            if (v_955) {
                                v_956 = LoadBits_ret_8 << 16u;
                                v_957 = as_type<float>(v_956);
                                BitsToFloat_ret_8 = v_957;
                                break;
                            }
                            v_958 = as_type<float>(LoadBits_ret_8);
                            BitsToFloat_ret_8 = v_958;
                            break;
                        }
                        v_959 = ky_3 * v_861;
                        v_960 = v_863 + v_959;
                        v_961 = v_960 + kx_3;
                        while (true) {
                            if (v_903) {
                                sc_30 = v_903;
                            } else {
                                v_962 = v_8 == 2u;
                                sc_30 = v_962;
                            }
                            if (sc_30) {
                                TSize_ret_9 = 2u;
                                break;
                            }
                            v_963 = v_8 == 6u;
                            if (v_963) {
                                sc_31 = v_963;
                            } else {
                                v_964 = v_8 == 7u;
                                sc_31 = v_964;
                            }
                            if (sc_31) {
                                TSize_ret_9 = 1u;
                                break;
                            }
                            v_965 = v_8 == 5u;
                            if (v_965) {
                                TSize_ret_9 = 8u;
                                break;
                            }
                            TSize_ret_9 = 4u;
                            break;
                        }
                        while (true) {
                            v_966 = TSize_ret_9 == 4u;
                            if (v_966) {
                                v_967 = v_961 * 4u;
                                v_968 = v_967 >> 2u;
                                v_969 = CW.data[v_968];
                                LoadBits_ret_9 = v_969;
                                break;
                            }
                            v_970 = TSize_ret_9 == 2u;
                            if (v_970) {
                                v_971 = v_961 >> 1u;
                                v_972 = v_971 * 4u;
                                v_973 = v_972 >> 2u;
                                v_974 = CW.data[v_973];
                                v_975 = v_961 & 1u;
                                v_976 = v_975 * 16u;
                                v_977 = v_976 & 31u;
                                v_978 = v_974 >> ((v_977 & 31u));
                                v_979 = v_978 & 65535u;
                                LoadBits_ret_9 = v_979;
                                break;
                            }
                            v_980 = v_961 >> 2u;
                            v_981 = v_980 * 4u;
                            v_982 = v_981 >> 2u;
                            v_983 = CW.data[v_982];
                            v_984 = v_961 & 3u;
                            v_985 = v_984 * 8u;
                            v_986 = v_985 & 31u;
                            v_987 = v_983 >> ((v_986 & 31u));
                            v_988 = v_987 & 255u;
                            LoadBits_ret_9 = v_988;
                            break;
                        }
                        while (true) {
                            if (v_903) {
                                while (true) {
                                    v_989 = LoadBits_ret_9 & 32768u;
                                    v_990 = v_989 << 16u;
                                    v_991 = LoadBits_ret_9 >> 10u;
                                    v_992 = v_991 & 31u;
                                    v_993 = LoadBits_ret_9 & 1023u;
                                    v_994 = v_992 == 31u;
                                    if (v_994) {
                                        v_995 = v_990 | 2139095040u;
                                        v_996 = v_993 << 13u;
                                        v_997 = v_995 | v_996;
                                        v_998 = as_type<float>(v_997);
                                        HalfToFloat_ret_9 = v_998;
                                        break;
                                    }
                                    v_999 = v_992 == 0u;
                                    if (v_999) {
                                        v_1000 = v_993 == 0u;
                                        if (v_1000) {
                                            v_1001 = as_type<float>(v_990);
                                            HalfToFloat_ret_9 = v_1001;
                                            break;
                                        }
                                        v_1002 = float(v_993);
                                        v_1003 = v_1002 * (5.9604645e-08f);
                                        v_1004 = as_type<uint>(v_1003);
                                        v_1005 = v_1004 | v_990;
                                        v_1006 = as_type<float>(v_1005);
                                        HalfToFloat_ret_9 = v_1006;
                                        break;
                                    }
                                    v_1007 = v_992 + 112u;
                                    v_1008 = v_1007 << 23u;
                                    v_1009 = v_990 | v_1008;
                                    v_1010 = v_993 << 13u;
                                    v_1011 = v_1009 | v_1010;
                                    v_1012 = as_type<float>(v_1011);
                                    HalfToFloat_ret_9 = v_1012;
                                    break;
                                }
                                BitsToFloat_ret_9 = HalfToFloat_ret_9;
                                break;
                            }
                            v_1013 = v_8 == 2u;
                            if (v_1013) {
                                v_1014 = LoadBits_ret_9 << 16u;
                                v_1015 = as_type<float>(v_1014);
                                BitsToFloat_ret_9 = v_1015;
                                break;
                            }
                            v_1016 = as_type<float>(LoadBits_ret_9);
                            BitsToFloat_ret_9 = v_1016;
                            break;
                        }
                        v_1017 = BitsToFloat_ret_8 * BitsToFloat_ret_9;
                        v_1018 = block_23 + v_1017;
                        v_1019 = terms_21 + 1u;
                        v_1020 = v_1019 == 32u;
                        if (v_1020) {
                            v_1021 = total_23 + v_1018;
                            total_25 = v_1021;
                            block_25 = 0.0f;
                            terms_23 = 0u;
                        } else {
                            total_25 = total_23;
                            block_25 = v_1018;
                            terms_23 = v_1019;
                        }
                        total_24 = total_25;
                        block_24 = block_25;
                        terms_22 = terms_23;
                        v_895 = kx_3 + 1u;
                        total_23 = total_24;
                        block_23 = block_24;
                        terms_21 = terms_22;
                        kx_3 = v_895;
                    }
                    total_22 = total_23;
                    block_22 = block_23;
                    terms_20 = terms_21;
                    v_877 = ky_3 + 1u;
                    total_21 = total_22;
                    block_21 = block_22;
                    terms_19 = terms_20;
                    ky_3 = v_877;
                }
                v_1022 = c_3 + 1u;
                total_20 = total_21;
                block_20 = block_21;
                terms_18 = terms_19;
                c_3 = v_1022;
            }
            total_19 = total_20;
            block_19 = block_20;
        }
        v_1023 = total_19 + block_19;
        v_1024 = cp.flags;
        v_1025 = v_1024 & 1u;
        v_1026 = v_1025 != 0u;
        if (v_1026) {
            v_1027 = cp.boff;
            v_1028 = v_1027 + v_658;
            while (true) {
                v_1029 = v_8 == 1u;
                if (v_1029) {
                    sc_32 = v_1029;
                } else {
                    v_1030 = v_8 == 2u;
                    sc_32 = v_1030;
                }
                if (sc_32) {
                    TSize_ret_10 = 2u;
                    break;
                }
                v_1031 = v_8 == 6u;
                if (v_1031) {
                    sc_33 = v_1031;
                } else {
                    v_1032 = v_8 == 7u;
                    sc_33 = v_1032;
                }
                if (sc_33) {
                    TSize_ret_10 = 1u;
                    break;
                }
                v_1033 = v_8 == 5u;
                if (v_1033) {
                    TSize_ret_10 = 8u;
                    break;
                }
                TSize_ret_10 = 4u;
                break;
            }
            while (true) {
                v_1034 = TSize_ret_10 == 4u;
                if (v_1034) {
                    v_1035 = v_1028 * 4u;
                    v_1036 = v_1035 >> 2u;
                    v_1037 = CB.data[v_1036];
                    LoadBits_ret_10 = v_1037;
                    break;
                }
                v_1038 = TSize_ret_10 == 2u;
                if (v_1038) {
                    v_1039 = v_1028 >> 1u;
                    v_1040 = v_1039 * 4u;
                    v_1041 = v_1040 >> 2u;
                    v_1042 = CB.data[v_1041];
                    v_1043 = v_1028 & 1u;
                    v_1044 = v_1043 * 16u;
                    v_1045 = v_1044 & 31u;
                    v_1046 = v_1042 >> ((v_1045 & 31u));
                    v_1047 = v_1046 & 65535u;
                    LoadBits_ret_10 = v_1047;
                    break;
                }
                v_1048 = v_1028 >> 2u;
                v_1049 = v_1048 * 4u;
                v_1050 = v_1049 >> 2u;
                v_1051 = CB.data[v_1050];
                v_1052 = v_1028 & 3u;
                v_1053 = v_1052 * 8u;
                v_1054 = v_1053 & 31u;
                v_1055 = v_1051 >> ((v_1054 & 31u));
                v_1056 = v_1055 & 255u;
                LoadBits_ret_10 = v_1056;
                break;
            }
            while (true) {
                if (v_1029) {
                    while (true) {
                        v_1057 = LoadBits_ret_10 & 32768u;
                        v_1058 = v_1057 << 16u;
                        v_1059 = LoadBits_ret_10 >> 10u;
                        v_1060 = v_1059 & 31u;
                        v_1061 = LoadBits_ret_10 & 1023u;
                        v_1062 = v_1060 == 31u;
                        if (v_1062) {
                            v_1063 = v_1058 | 2139095040u;
                            v_1064 = v_1061 << 13u;
                            v_1065 = v_1063 | v_1064;
                            v_1066 = as_type<float>(v_1065);
                            HalfToFloat_ret_10 = v_1066;
                            break;
                        }
                        v_1067 = v_1060 == 0u;
                        if (v_1067) {
                            v_1068 = v_1061 == 0u;
                            if (v_1068) {
                                v_1069 = as_type<float>(v_1058);
                                HalfToFloat_ret_10 = v_1069;
                                break;
                            }
                            v_1070 = float(v_1061);
                            v_1071 = v_1070 * (5.9604645e-08f);
                            v_1072 = as_type<uint>(v_1071);
                            v_1073 = v_1072 | v_1058;
                            v_1074 = as_type<float>(v_1073);
                            HalfToFloat_ret_10 = v_1074;
                            break;
                        }
                        v_1075 = v_1060 + 112u;
                        v_1076 = v_1075 << 23u;
                        v_1077 = v_1058 | v_1076;
                        v_1078 = v_1061 << 13u;
                        v_1079 = v_1077 | v_1078;
                        v_1080 = as_type<float>(v_1079);
                        HalfToFloat_ret_10 = v_1080;
                        break;
                    }
                    BitsToFloat_ret_10 = HalfToFloat_ret_10;
                    break;
                }
                v_1081 = v_8 == 2u;
                if (v_1081) {
                    v_1082 = LoadBits_ret_10 << 16u;
                    v_1083 = as_type<float>(v_1082);
                    BitsToFloat_ret_10 = v_1083;
                    break;
                }
                v_1084 = as_type<float>(LoadBits_ret_10);
                BitsToFloat_ret_10 = v_1084;
                break;
            }
            v_1085 = v_1023 + BitsToFloat_ret_10;
            y_2 = v_1085;
        } else {
            y_2 = v_1023;
        }
        v_1086 = v_1024 & 2u;
        v_1087 = v_1086 != 0u;
        if (v_1087) {
            v_1088 = cp.roff;
            v_1089 = v_1088 + v_650;
            while (true) {
                v_1090 = v_8 == 1u;
                if (v_1090) {
                    sc_34 = v_1090;
                } else {
                    v_1091 = v_8 == 2u;
                    sc_34 = v_1091;
                }
                if (sc_34) {
                    TSize_ret_11 = 2u;
                    break;
                }
                v_1092 = v_8 == 6u;
                if (v_1092) {
                    sc_35 = v_1092;
                } else {
                    v_1093 = v_8 == 7u;
                    sc_35 = v_1093;
                }
                if (sc_35) {
                    TSize_ret_11 = 1u;
                    break;
                }
                v_1094 = v_8 == 5u;
                if (v_1094) {
                    TSize_ret_11 = 8u;
                    break;
                }
                TSize_ret_11 = 4u;
                break;
            }
            while (true) {
                v_1095 = TSize_ret_11 == 4u;
                if (v_1095) {
                    v_1096 = v_1089 * 4u;
                    v_1097 = v_1096 >> 2u;
                    v_1098 = CR.data[v_1097];
                    LoadBits_ret_11 = v_1098;
                    break;
                }
                v_1099 = TSize_ret_11 == 2u;
                if (v_1099) {
                    v_1100 = v_1089 >> 1u;
                    v_1101 = v_1100 * 4u;
                    v_1102 = v_1101 >> 2u;
                    v_1103 = CR.data[v_1102];
                    v_1104 = v_1089 & 1u;
                    v_1105 = v_1104 * 16u;
                    v_1106 = v_1105 & 31u;
                    v_1107 = v_1103 >> ((v_1106 & 31u));
                    v_1108 = v_1107 & 65535u;
                    LoadBits_ret_11 = v_1108;
                    break;
                }
                v_1109 = v_1089 >> 2u;
                v_1110 = v_1109 * 4u;
                v_1111 = v_1110 >> 2u;
                v_1112 = CR.data[v_1111];
                v_1113 = v_1089 & 3u;
                v_1114 = v_1113 * 8u;
                v_1115 = v_1114 & 31u;
                v_1116 = v_1112 >> ((v_1115 & 31u));
                v_1117 = v_1116 & 255u;
                LoadBits_ret_11 = v_1117;
                break;
            }
            while (true) {
                if (v_1090) {
                    while (true) {
                        v_1118 = LoadBits_ret_11 & 32768u;
                        v_1119 = v_1118 << 16u;
                        v_1120 = LoadBits_ret_11 >> 10u;
                        v_1121 = v_1120 & 31u;
                        v_1122 = LoadBits_ret_11 & 1023u;
                        v_1123 = v_1121 == 31u;
                        if (v_1123) {
                            v_1124 = v_1119 | 2139095040u;
                            v_1125 = v_1122 << 13u;
                            v_1126 = v_1124 | v_1125;
                            v_1127 = as_type<float>(v_1126);
                            HalfToFloat_ret_11 = v_1127;
                            break;
                        }
                        v_1128 = v_1121 == 0u;
                        if (v_1128) {
                            v_1129 = v_1122 == 0u;
                            if (v_1129) {
                                v_1130 = as_type<float>(v_1119);
                                HalfToFloat_ret_11 = v_1130;
                                break;
                            }
                            v_1131 = float(v_1122);
                            v_1132 = v_1131 * (5.9604645e-08f);
                            v_1133 = as_type<uint>(v_1132);
                            v_1134 = v_1133 | v_1119;
                            v_1135 = as_type<float>(v_1134);
                            HalfToFloat_ret_11 = v_1135;
                            break;
                        }
                        v_1136 = v_1121 + 112u;
                        v_1137 = v_1136 << 23u;
                        v_1138 = v_1119 | v_1137;
                        v_1139 = v_1122 << 13u;
                        v_1140 = v_1138 | v_1139;
                        v_1141 = as_type<float>(v_1140);
                        HalfToFloat_ret_11 = v_1141;
                        break;
                    }
                    BitsToFloat_ret_11 = HalfToFloat_ret_11;
                    break;
                }
                v_1142 = v_8 == 2u;
                if (v_1142) {
                    v_1143 = LoadBits_ret_11 << 16u;
                    v_1144 = as_type<float>(v_1143);
                    BitsToFloat_ret_11 = v_1144;
                    break;
                }
                v_1145 = as_type<float>(LoadBits_ret_11);
                BitsToFloat_ret_11 = v_1145;
                break;
            }
            v_1146 = y_2 + BitsToFloat_ret_11;
            y_3 = v_1146;
        } else {
            y_3 = y_2;
        }
        v_1147 = cp.act;
        v_1148 = cp.p0;
        v_1149 = cp.p1;
        while (true) {
            switch (v_1147) {
            default:
            {
                ApplyUnary_ret_4 = ApplyUnary_ret_2;
                ApplyUnary_returned_1 = false;
                break;
            }
            case 1u:
            {
                v_1150 = as_type<uint>(y_3);
                v_1151 = v_1150 ^ 2147483648u;
                v_1152 = as_type<float>(v_1151);
                ApplyUnary_ret_4 = v_1152;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 2u:
            {
                v_1153 = as_type<uint>(y_3);
                v_1154 = v_1153 & 2147483647u;
                v_1155 = as_type<float>(v_1154);
                ApplyUnary_ret_4 = v_1155;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 3u:
            {
                v_1156 = sqrt(y_3);
                ApplyUnary_ret_4 = v_1156;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 4u:
            {
                v_1157 = 1.0f / y_3;
                ApplyUnary_ret_4 = v_1157;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 5u:
            {
                v_1158 = exp(y_3);
                ApplyUnary_ret_4 = v_1158;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 6u:
            {
                v_1159 = log(y_3);
                ApplyUnary_ret_4 = v_1159;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 7u:
            {
                v_1160 = abs(y_3);
                v_1161 = min(v_1160, 20.0f);
                v_1162 = ((-2.0f)) * v_1161;
                v_1163 = exp(v_1162);
                v_1164 = 1.0f - v_1163;
                v_1165 = 1.0f + v_1163;
                v_1166 = v_1164 / v_1165;
                v_1167 = y_3 < 0.0f;
                if (v_1167) {
                    v_1168 = -v_1166;
                    cond_10 = v_1168;
                } else {
                    v_1169 = as_type<uint>(y_3);
                    v_1170 = v_1169 & 2139095040u;
                    v_1171 = v_1170 == 2139095040u;
                    if (v_1171) {
                        v_1172 = v_1169 & 8388607u;
                        v_1173 = v_1172 != 0u;
                        sc_36 = v_1173;
                    } else {
                        sc_36 = v_1171;
                    }
                    if (sc_36) {
                        cond_11 = y_3;
                    } else {
                        cond_11 = v_1166;
                    }
                    cond_10 = cond_11;
                }
                ApplyUnary_ret_4 = cond_10;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 8u:
            {
                while (true) {
                    v_1174 = abs(y_3);
                    v_1175 = v_1174 >= 3.9f;
                    if (v_1175) {
                        v_1176 = y_3 < 0.0f;
                        if (v_1176) {
                            cond_12 = (-1.0f);
                        } else {
                            cond_12 = 1.0f;
                        }
                        ErfF_ret_2 = cond_12;
                        break;
                    }
                    v_1177 = v_1174 * v_1174;
                    v_1178 = 2.0f * v_1177;
                    t_4 = v_1174;
                    s_4 = v_1174;
                    n_2 = 0u;
                    while (true) {
                        v_1179 = n_2 < 80u;
                        if (!(v_1179)) {
                            s_5 = s_4;
                            break;
                        }
                        v_1180 = t_4 * v_1178;
                        t_5 = n_2;
                        v_1181 = kErfInv[t_5];
                        v_1182 = v_1180 * v_1181;
                        v_1183 = s_4 + v_1182;
                        v_1184 = v_1183 * (1e-08f);
                        v_1185 = v_1182 < v_1184;
                        if (v_1185) {
                            s_5 = v_1183;
                            break;
                        }
                        v_1186 = n_2 + 1u;
                        t_4 = v_1182;
                        s_4 = v_1183;
                        n_2 = v_1186;
                    }
                    v_1187 = -v_1177;
                    v_1188 = exp(v_1187);
                    v_1189 = 1.1283792f * v_1188;
                    v_1190 = v_1189 * s_5;
                    v_1191 = y_3 < 0.0f;
                    if (v_1191) {
                        v_1192 = -v_1190;
                        cond_13 = v_1192;
                    } else {
                        cond_13 = v_1190;
                    }
                    ErfF_ret_2 = cond_13;
                    break;
                }
                ApplyUnary_ret_4 = ErfF_ret_2;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 9u:
            {
                v_1193 = -y_3;
                v_1194 = exp(v_1193);
                v_1195 = 1.0f + v_1194;
                v_1196 = 1.0f / v_1195;
                ApplyUnary_ret_4 = v_1196;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 10u:
            {
                v_1197 = as_type<uint>(y_3);
                v_1198 = v_1197 & 2139095040u;
                v_1199 = v_1198 == 2139095040u;
                if (v_1199) {
                    v_1200 = v_1197 & 8388607u;
                    v_1201 = v_1200 != 0u;
                    sc_37 = v_1201;
                } else {
                    sc_37 = v_1199;
                }
                if (sc_37) {
                    cond_14 = y_3;
                } else {
                    v_1202 = max(y_3, 0.0f);
                    cond_14 = v_1202;
                }
                ApplyUnary_ret_4 = cond_14;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 11u:
            {
                v_1203 = y_3 * 0.70710677f;
                while (true) {
                    v_1204 = abs(v_1203);
                    v_1205 = v_1204 >= 3.9f;
                    if (v_1205) {
                        v_1206 = v_1203 < 0.0f;
                        if (v_1206) {
                            cond_15 = (-1.0f);
                        } else {
                            cond_15 = 1.0f;
                        }
                        ErfF_ret_3 = cond_15;
                        break;
                    }
                    v_1207 = v_1204 * v_1204;
                    v_1208 = 2.0f * v_1207;
                    t_6 = v_1204;
                    s_6 = v_1204;
                    n_3 = 0u;
                    while (true) {
                        v_1209 = n_3 < 80u;
                        if (!(v_1209)) {
                            s_7 = s_6;
                            break;
                        }
                        v_1210 = t_6 * v_1208;
                        t_7 = n_3;
                        v_1211 = kErfInv[t_7];
                        v_1212 = v_1210 * v_1211;
                        v_1213 = s_6 + v_1212;
                        v_1214 = v_1213 * (1e-08f);
                        v_1215 = v_1212 < v_1214;
                        if (v_1215) {
                            s_7 = v_1213;
                            break;
                        }
                        v_1216 = n_3 + 1u;
                        t_6 = v_1212;
                        s_6 = v_1213;
                        n_3 = v_1216;
                    }
                    v_1217 = -v_1207;
                    v_1218 = exp(v_1217);
                    v_1219 = 1.1283792f * v_1218;
                    v_1220 = v_1219 * s_7;
                    v_1221 = v_1203 < 0.0f;
                    if (v_1221) {
                        v_1222 = -v_1220;
                        cond_16 = v_1222;
                    } else {
                        cond_16 = v_1220;
                    }
                    ErfF_ret_3 = cond_16;
                    break;
                }
                v_1223 = 1.0f + ErfF_ret_3;
                v_1224 = y_3 * 0.5f;
                v_1225 = v_1224 * v_1223;
                ApplyUnary_ret_4 = v_1225;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 12u:
            {
                v_1226 = y_3 * y_3;
                v_1227 = v_1226 * y_3;
                v_1228 = 0.044715f * v_1227;
                v_1229 = y_3 + v_1228;
                v_1230 = 0.7978846f * v_1229;
                v_1231 = abs(v_1230);
                v_1232 = min(v_1231, 20.0f);
                v_1233 = ((-2.0f)) * v_1232;
                v_1234 = exp(v_1233);
                v_1235 = 1.0f - v_1234;
                v_1236 = 1.0f + v_1234;
                v_1237 = v_1235 / v_1236;
                v_1238 = v_1230 < 0.0f;
                if (v_1238) {
                    v_1239 = -v_1237;
                    cond_17 = v_1239;
                } else {
                    v_1240 = as_type<uint>(v_1230);
                    v_1241 = v_1240 & 2139095040u;
                    v_1242 = v_1241 == 2139095040u;
                    if (v_1242) {
                        v_1243 = v_1240 & 8388607u;
                        v_1244 = v_1243 != 0u;
                        sc_38 = v_1244;
                    } else {
                        sc_38 = v_1242;
                    }
                    if (sc_38) {
                        cond_18 = v_1230;
                    } else {
                        cond_18 = v_1237;
                    }
                    cond_17 = cond_18;
                }
                v_1245 = 1.0f + cond_17;
                v_1246 = 0.5f * y_3;
                v_1247 = v_1246 * v_1245;
                ApplyUnary_ret_4 = v_1247;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 13u:
            {
                v_1248 = -y_3;
                v_1249 = exp(v_1248);
                v_1250 = 1.0f + v_1249;
                v_1251 = y_3 / v_1250;
                ApplyUnary_ret_4 = v_1251;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 14u:
            {
                v_1252 = v_1148 * y_3;
                v_1253 = v_1252 + v_1149;
                v_1254 = min(1.0f, v_1253);
                v_1255 = max(0.0f, v_1254);
                ApplyUnary_ret_4 = v_1255;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 15u:
            {
                v_1256 = precise::divide(y_3, 6.0f);
                v_1257 = v_1256 + 0.5f;
                v_1258 = min(1.0f, v_1257);
                v_1259 = max(0.0f, v_1258);
                v_1260 = y_3 * v_1259;
                ApplyUnary_ret_4 = v_1260;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 16u:
            {
                v_1261 = max(y_3, v_1148);
                v_1262 = min(v_1261, v_1149);
                ApplyUnary_ret_4 = v_1262;
                ApplyUnary_returned_1 = true;
                break;
            }
            case 17u:
            {
                v_1263 = y_3 >= 0.0f;
                if (v_1263) {
                    cond_19 = y_3;
                } else {
                    v_1264 = v_1148 * y_3;
                    cond_19 = v_1264;
                }
                ApplyUnary_ret_4 = cond_19;
                ApplyUnary_returned_1 = true;
                break;
            }
            }
            if (ApplyUnary_returned_1) {
                ApplyUnary_ret_5 = ApplyUnary_ret_4;
                break;
            }
            ApplyUnary_ret_5 = y_3;
            break;
        }
        while (true) {
            v_1265 = as_type<uint>(ApplyUnary_ret_5);
            v_1266 = v_1265 >> 16u;
            v_1267 = v_1266 & 32768u;
            v_1268 = v_1265 & 2147483647u;
            v_1269 = v_1268 > 2139095040u;
            if (v_1269) {
                v_1270 = v_1267 | 32256u;
                FloatToHalf_ret = v_1270;
                break;
            }
            v_1271 = v_1268 >= 1199566848u;
            if (v_1271) {
                v_1272 = v_1267 | 31744u;
                FloatToHalf_ret = v_1272;
                break;
            }
            v_1273 = v_1268 < 855638017u;
            if (v_1273) {
                FloatToHalf_ret = v_1267;
                break;
            }
            v_1274 = v_1268 >> 23u;
            v_1275 = v_1274 < 113u;
            if (v_1275) {
                v_1276 = v_1268 & 8388607u;
                v_1277 = v_1276 | 8388608u;
                v_1278 = 126u - v_1274;
                v_1279 = v_1278 & 31u;
                v_1280 = v_1277 >> ((v_1279 & 31u));
                v_1281 = 1u << ((v_1279 & 31u));
                v_1282 = v_1281 - 1u;
                v_1283 = v_1277 & v_1282;
                v_1284 = v_1278 - 1u;
                v_1285 = v_1284 & 31u;
                v_1286 = 1u << ((v_1285 & 31u));
                v_1287 = v_1283 > v_1286;
                if (v_1287) {
                    sc_39 = v_1287;
                } else {
                    v_1288 = v_1283 == v_1286;
                    if (v_1288) {
                        v_1289 = v_1280 & 1u;
                        v_1290 = v_1289 != 0u;
                        sc_40 = v_1290;
                    } else {
                        sc_40 = v_1288;
                    }
                    sc_39 = sc_40;
                }
                if (sc_39) {
                    v_1291 = v_1280 + 1u;
                    q = v_1291;
                } else {
                    q = v_1280;
                }
                v_1292 = v_1267 | q;
                FloatToHalf_ret = v_1292;
                break;
            }
            v_1293 = v_1268 & 8388607u;
            v_1294 = v_1274 - 112u;
            v_1295 = v_1294 << 10u;
            v_1296 = v_1293 >> 13u;
            v_1297 = v_1295 | v_1296;
            v_1298 = v_1293 & 8191u;
            v_1299 = v_1298 > 4096u;
            if (v_1299) {
                sc_41 = v_1299;
            } else {
                v_1300 = v_1298 == 4096u;
                if (v_1300) {
                    v_1301 = v_1297 & 1u;
                    v_1302 = v_1301 != 0u;
                    sc_42 = v_1302;
                } else {
                    sc_42 = v_1300;
                }
                sc_41 = sc_42;
            }
            if (sc_41) {
                v_1303 = v_1297 + 1u;
                q_1 = v_1303;
            } else {
                q_1 = v_1297;
            }
            v_1304 = v_1267 | q_1;
            FloatToHalf_ret = v_1304;
            break;
        }
        v_1305 = l * 16u;
        v_1306 = v_1305 & 31u;
        v_1307 = 65535u << ((v_1306 & 31u));
        v_1308 = ~v_1307;
        v_1309 = word & v_1308;
        v_1310 = FloatToHalf_ret << ((v_1306 & 31u));
        v_1311 = v_1310 & v_1307;
        v_1312 = v_1309 | v_1311;
        ApplyUnary_ret_3 = ApplyUnary_ret_5;
        word_1 = v_1312;
        v_649 = l + 1u;
        ApplyUnary_ret_2 = ApplyUnary_ret_3;
        word = word_1;
        l = v_649;
    }
    CO.data[v_639] = word;
    return;
}

kernel void CvDirect(
    constant ConvParams_mem& cp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CW [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& CB [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& CR [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(5)]],
    uint3 CvDirect_gid_in [[threadgroup_position_in_grid]],
    uint3 CvDirect_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    thread uint3 CvDirect_gid = uint3(CvDirect_gid_in);
    thread uint3 CvDirect_tid = uint3(CvDirect_tid_in);
    array<float, 80> v_1313;
    uint3 v_1314;
    uint3 v_1315;
    v_1313 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1313;
    v_1314 = CvDirect_gid;
    v_1315 = CvDirect_tid;
    CvDirect_1(v_1314, v_1315, kErfInv, cp, CX, CW, CB, CR, CO);
    return;
}

