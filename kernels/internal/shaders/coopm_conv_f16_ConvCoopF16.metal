// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct ConvCoopParams_mem {
    uint m;
    uint k;
    uint tilesM;
    uint tilesN;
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
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};
struct CoopMatrix_float_16x16_Acc {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_half_16x16_A {
    simdgroup_matrix<half, 8, 8> t[4];
};
struct CoopMatrix_half_16x16_B {
    simdgroup_matrix<half, 8, 8> t[4];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(ConvCoopParams_mem) == 120, "ConvCoopParams_mem size");
static_assert(__builtin_offsetof(ConvCoopParams_mem, m) == 0, "ConvCoopParams_mem.m offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, k) == 4, "ConvCoopParams_mem.k offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, tilesM) == 8, "ConvCoopParams_mem.tilesM offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, tilesN) == 12, "ConvCoopParams_mem.tilesN offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, cin) == 16, "ConvCoopParams_mem.cin offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, h) == 20, "ConvCoopParams_mem.h offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, w) == 24, "ConvCoopParams_mem.w offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, cout) == 28, "ConvCoopParams_mem.cout offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, kh) == 32, "ConvCoopParams_mem.kh offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, kw) == 36, "ConvCoopParams_mem.kw offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, sh) == 40, "ConvCoopParams_mem.sh offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, sw) == 44, "ConvCoopParams_mem.sw offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, dh) == 48, "ConvCoopParams_mem.dh offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, dw) == 52, "ConvCoopParams_mem.dw offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, pt) == 56, "ConvCoopParams_mem.pt offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, pl) == 60, "ConvCoopParams_mem.pl offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, groups) == 64, "ConvCoopParams_mem.groups offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, oh) == 68, "ConvCoopParams_mem.oh offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, ow) == 72, "ConvCoopParams_mem.ow offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, batch) == 76, "ConvCoopParams_mem.batch offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, xoff) == 80, "ConvCoopParams_mem.xoff offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, woff) == 84, "ConvCoopParams_mem.woff offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, boff) == 88, "ConvCoopParams_mem.boff offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, roff) == 92, "ConvCoopParams_mem.roff offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, ooff) == 96, "ConvCoopParams_mem.ooff offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, act) == 100, "ConvCoopParams_mem.act offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, p0) == 104, "ConvCoopParams_mem.p0 offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, p1) == 108, "ConvCoopParams_mem.p1 offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, flags) == 112, "ConvCoopParams_mem.flags offset");
static_assert(__builtin_offsetof(ConvCoopParams_mem, gridX) == 116, "ConvCoopParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

CoopMatrix_float_16x16_Acc coopZero_CoopMatrix_float_16x16_Acc()
{
    CoopMatrix_float_16x16_Acc r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    return r;
}

CoopMatrix_half_16x16_A coopZero_CoopMatrix_half_16x16_A()
{
    CoopMatrix_half_16x16_A r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<half, 8, 8>(half(0.0f));
    return r;
}

CoopMatrix_half_16x16_B coopZero_CoopMatrix_half_16x16_B()
{
    CoopMatrix_half_16x16_B r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<half, 8, 8>(half(0.0f));
    return r;
}

void ConvCoopMain(
    uint3 gid,
    uint t,
    thread array<float, 80>& kErfInv,
    constant ConvCoopParams_mem& cp,
    device type_RWByteAddressBuffer_mem& CX,
    device type_RWByteAddressBuffer_mem& CW,
    device type_RWByteAddressBuffer_mem& CB,
    device type_RWByteAddressBuffer_mem& CR,
    device type_RWByteAddressBuffer_mem& CO,
    threadgroup array<half, 1280>& As,
    threadgroup array<half, 1088>& Bs,
    threadgroup array<float, 1024>& Cs)
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    CoopMatrix_float_16x16_Acc acc00;
    CoopMatrix_float_16x16_Acc acc01;
    CoopMatrix_float_16x16_Acc acc10;
    CoopMatrix_float_16x16_Acc acc11;
    CoopMatrix_half_16x16_A a0;
    CoopMatrix_half_16x16_A a1;
    CoopMatrix_half_16x16_B b0;
    CoopMatrix_half_16x16_B b1;
    uint v;
    uint v_1;
    uint v_2;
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
    bool v_13;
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
    uint k0;
    uint v_27;
    bool v_28;
    uint i;
    bool v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    bool v_38;
    bool v_39;
    bool sc;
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
    int v_53;
    uint v_54;
    int v_55;
    int v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    int v_62;
    uint v_63;
    int v_64;
    int v_65;
    bool v_66;
    uint v_67;
    int v_68;
    bool v_69;
    bool sc_1;
    bool v_70;
    bool sc_2;
    uint v_71;
    int v_72;
    bool v_73;
    bool sc_3;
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
    uint v_93;
    uint v_94;
    uint v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    bool v_102;
    uint v_103;
    uint v_104;
    uint v_105;
    float v_106;
    float HalfToFloat_ret;
    bool v_107;
    bool v_108;
    float v_109;
    float v_110;
    float v_111;
    uint v_112;
    uint v_113;
    float v_114;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    float v_120;
    half v_121;
    half av;
    half av_1;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    bool v_129;
    bool v_130;
    bool sc_4;
    uint v_131;
    uint v_132;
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
    uint v_144;
    uint v_145;
    uint v_146;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    bool v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    float v_155;
    float HalfToFloat_ret_1;
    bool v_156;
    bool v_157;
    float v_158;
    float v_159;
    float v_160;
    uint v_161;
    uint v_162;
    float v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    float v_169;
    half v_170;
    half bv;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    CoopMatrix_half_16x16_A v_176;
    uint v_177;
    uint v_178;
    CoopMatrix_half_16x16_A v_179;
    uint v_180;
    CoopMatrix_half_16x16_B v_181;
    uint v_182;
    CoopMatrix_half_16x16_B v_183;
    CoopMatrix_half_16x16_A v_184;
    CoopMatrix_half_16x16_B v_185;
    CoopMatrix_float_16x16_Acc v_186;
    CoopMatrix_float_16x16_Acc v_187;
    CoopMatrix_half_16x16_A v_188;
    CoopMatrix_half_16x16_B v_189;
    CoopMatrix_float_16x16_Acc v_190;
    CoopMatrix_float_16x16_Acc v_191;
    CoopMatrix_half_16x16_A v_192;
    CoopMatrix_half_16x16_B v_193;
    CoopMatrix_float_16x16_Acc v_194;
    CoopMatrix_float_16x16_Acc v_195;
    CoopMatrix_half_16x16_A v_196;
    CoopMatrix_half_16x16_B v_197;
    CoopMatrix_float_16x16_Acc v_198;
    CoopMatrix_float_16x16_Acc v_199;
    uint v_200;
    uint v_201;
    CoopMatrix_float_16x16_Acc v_202;
    float ApplyUnary_ret;
    uint i_1;
    bool v_203;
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
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    uint v_220;
    bool v_221;
    bool v_222;
    bool sc_5;
    uint v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    float v_227;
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
    bool v_238;
    uint v_239;
    uint v_240;
    uint v_241;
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
    bool v_255;
    uint v_256;
    uint v_257;
    uint v_258;
    float v_259;
    float HalfToFloat_ret_2;
    bool v_260;
    bool v_261;
    float v_262;
    float v_263;
    float v_264;
    uint v_265;
    uint v_266;
    float v_267;
    uint v_268;
    uint v_269;
    uint v_270;
    uint v_271;
    uint v_272;
    float v_273;
    float v_274;
    float y;
    uint v_275;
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
    bool v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    float v_297;
    float HalfToFloat_ret_3;
    bool v_298;
    bool v_299;
    float v_300;
    float v_301;
    float v_302;
    uint v_303;
    uint v_304;
    float v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    float v_311;
    float v_312;
    float y_1;
    uint v_313;
    float v_314;
    float v_315;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_316;
    uint v_317;
    float v_318;
    uint v_319;
    uint v_320;
    float v_321;
    float v_322;
    float v_323;
    float v_324;
    float v_325;
    float v_326;
    float v_327;
    float v_328;
    float v_329;
    float v_330;
    float v_331;
    float v_332;
    bool v_333;
    float v_334;
    float cond;
    uint v_335;
    uint v_336;
    bool v_337;
    uint v_338;
    bool v_339;
    bool sc_6;
    float cond_1;
    float v_340;
    bool v_341;
    bool v_342;
    float cond_2;
    float ErfF_ret;
    float v_343;
    float v_344;
    float t_1;
    float s;
    uint n;
    bool v_345;
    float s_1;
    float v_346;
    uint t_2;
    float v_347;
    float v_348;
    float v_349;
    float v_350;
    bool v_351;
    uint v_352;
    float v_353;
    float v_354;
    float v_355;
    float v_356;
    bool v_357;
    float v_358;
    float cond_3;
    float v_359;
    float v_360;
    float v_361;
    float v_362;
    uint v_363;
    uint v_364;
    bool v_365;
    uint v_366;
    bool v_367;
    bool sc_7;
    float cond_4;
    float v_368;
    float v_369;
    float v_370;
    bool v_371;
    bool v_372;
    float cond_5;
    float ErfF_ret_1;
    float v_373;
    float v_374;
    float t_3;
    float s_2;
    uint n_1;
    bool v_375;
    float s_3;
    float v_376;
    uint t_4;
    float v_377;
    float v_378;
    float v_379;
    float v_380;
    bool v_381;
    uint v_382;
    float v_383;
    float v_384;
    float v_385;
    float v_386;
    bool v_387;
    float v_388;
    float cond_6;
    float v_389;
    float v_390;
    float v_391;
    float v_392;
    float v_393;
    float v_394;
    float v_395;
    float v_396;
    float v_397;
    float v_398;
    float v_399;
    float v_400;
    float v_401;
    float v_402;
    float v_403;
    bool v_404;
    float v_405;
    float cond_7;
    uint v_406;
    uint v_407;
    bool v_408;
    uint v_409;
    bool v_410;
    bool sc_8;
    float cond_8;
    float v_411;
    float v_412;
    float v_413;
    float v_414;
    float v_415;
    float v_416;
    float v_417;
    float v_418;
    float v_419;
    float v_420;
    float v_421;
    float v_422;
    float v_423;
    float v_424;
    float v_425;
    float v_426;
    float v_427;
    float v_428;
    bool v_429;
    float cond_9;
    float v_430;
    float ApplyUnary_ret_2;
    uint v_431;
    uint v_432;
    uint v_433;
    uint v_434;
    bool v_435;
    uint v_436;
    uint FloatToHalf_ret;
    bool v_437;
    uint v_438;
    bool v_439;
    uint v_440;
    bool v_441;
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
    bool v_453;
    bool sc_9;
    bool v_454;
    uint v_455;
    bool v_456;
    bool sc_10;
    uint v_457;
    uint q;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    bool v_465;
    bool sc_11;
    bool v_466;
    uint v_467;
    bool v_468;
    bool sc_12;
    uint v_469;
    uint q_1;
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
    float ApplyUnary_ret_3;
    uint v_485;
    CoopMatrix_float_16x16_Acc v_486;
    float ApplyUnary_ret_4;
    uint i_2;
    bool v_487;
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
    bool v_506;
    bool v_507;
    bool sc_13;
    uint v_508;
    uint v_509;
    uint v_510;
    uint v_511;
    float v_512;
    uint v_513;
    uint v_514;
    uint v_515;
    uint v_516;
    uint v_517;
    uint v_518;
    uint v_519;
    uint v_520;
    uint v_521;
    uint v_522;
    bool v_523;
    uint v_524;
    uint v_525;
    uint v_526;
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
    uint v_538;
    uint v_539;
    bool v_540;
    uint v_541;
    uint v_542;
    uint v_543;
    float v_544;
    float HalfToFloat_ret_4;
    bool v_545;
    bool v_546;
    float v_547;
    float v_548;
    float v_549;
    uint v_550;
    uint v_551;
    float v_552;
    uint v_553;
    uint v_554;
    uint v_555;
    uint v_556;
    uint v_557;
    float v_558;
    float v_559;
    float y_2;
    uint v_560;
    bool v_561;
    uint v_562;
    uint v_563;
    uint v_564;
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
    bool v_578;
    uint v_579;
    uint v_580;
    uint v_581;
    float v_582;
    float HalfToFloat_ret_5;
    bool v_583;
    bool v_584;
    float v_585;
    float v_586;
    float v_587;
    uint v_588;
    uint v_589;
    float v_590;
    uint v_591;
    uint v_592;
    uint v_593;
    uint v_594;
    uint v_595;
    float v_596;
    float v_597;
    float y_3;
    uint v_598;
    float v_599;
    float v_600;
    float ApplyUnary_ret_5;
    bool ApplyUnary_returned_1;
    uint v_601;
    uint v_602;
    float v_603;
    uint v_604;
    uint v_605;
    float v_606;
    float v_607;
    float v_608;
    float v_609;
    float v_610;
    float v_611;
    float v_612;
    float v_613;
    float v_614;
    float v_615;
    float v_616;
    float v_617;
    bool v_618;
    float v_619;
    float cond_10;
    uint v_620;
    uint v_621;
    bool v_622;
    uint v_623;
    bool v_624;
    bool sc_14;
    float cond_11;
    float v_625;
    bool v_626;
    bool v_627;
    float cond_12;
    float ErfF_ret_2;
    float v_628;
    float v_629;
    float t_5;
    float s_4;
    uint n_2;
    bool v_630;
    float s_5;
    float v_631;
    uint t_6;
    float v_632;
    float v_633;
    float v_634;
    float v_635;
    bool v_636;
    uint v_637;
    float v_638;
    float v_639;
    float v_640;
    float v_641;
    bool v_642;
    float v_643;
    float cond_13;
    float v_644;
    float v_645;
    float v_646;
    float v_647;
    uint v_648;
    uint v_649;
    bool v_650;
    uint v_651;
    bool v_652;
    bool sc_15;
    float cond_14;
    float v_653;
    float v_654;
    float v_655;
    bool v_656;
    bool v_657;
    float cond_15;
    float ErfF_ret_3;
    float v_658;
    float v_659;
    float t_7;
    float s_6;
    uint n_3;
    bool v_660;
    float s_7;
    float v_661;
    uint t_8;
    float v_662;
    float v_663;
    float v_664;
    float v_665;
    bool v_666;
    uint v_667;
    float v_668;
    float v_669;
    float v_670;
    float v_671;
    bool v_672;
    float v_673;
    float cond_16;
    float v_674;
    float v_675;
    float v_676;
    float v_677;
    float v_678;
    float v_679;
    float v_680;
    float v_681;
    float v_682;
    float v_683;
    float v_684;
    float v_685;
    float v_686;
    float v_687;
    float v_688;
    bool v_689;
    float v_690;
    float cond_17;
    uint v_691;
    uint v_692;
    bool v_693;
    uint v_694;
    bool v_695;
    bool sc_16;
    float cond_18;
    float v_696;
    float v_697;
    float v_698;
    float v_699;
    float v_700;
    float v_701;
    float v_702;
    float v_703;
    float v_704;
    float v_705;
    float v_706;
    float v_707;
    float v_708;
    float v_709;
    float v_710;
    float v_711;
    float v_712;
    float v_713;
    bool v_714;
    float cond_19;
    float v_715;
    float ApplyUnary_ret_6;
    uint v_716;
    uint v_717;
    uint v_718;
    uint v_719;
    bool v_720;
    uint v_721;
    uint FloatToHalf_ret_1;
    bool v_722;
    uint v_723;
    bool v_724;
    uint v_725;
    bool v_726;
    uint v_727;
    uint v_728;
    uint v_729;
    uint v_730;
    uint v_731;
    uint v_732;
    uint v_733;
    uint v_734;
    uint v_735;
    uint v_736;
    uint v_737;
    bool v_738;
    bool sc_17;
    bool v_739;
    uint v_740;
    bool v_741;
    bool sc_18;
    uint v_742;
    uint q_2;
    uint v_743;
    uint v_744;
    uint v_745;
    uint v_746;
    uint v_747;
    uint v_748;
    uint v_749;
    bool v_750;
    bool sc_19;
    bool v_751;
    uint v_752;
    bool v_753;
    bool sc_20;
    uint v_754;
    uint q_3;
    uint v_755;
    uint v_756;
    uint v_757;
    uint v_758;
    uint v_759;
    uint v_760;
    uint v_761;
    uint v_762;
    uint v_763;
    uint v_764;
    uint v_765;
    uint v_766;
    uint v_767;
    uint v_768;
    uint v_769;
    float ApplyUnary_ret_7;
    uint v_770;
    CoopMatrix_float_16x16_Acc v_771;
    float ApplyUnary_ret_8;
    uint i_3;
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
    bool v_791;
    bool v_792;
    bool sc_21;
    uint v_793;
    uint v_794;
    uint v_795;
    uint v_796;
    float v_797;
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
    bool v_808;
    uint v_809;
    uint v_810;
    uint v_811;
    uint v_812;
    uint v_813;
    uint v_814;
    uint v_815;
    uint v_816;
    uint v_817;
    uint v_818;
    uint v_819;
    uint v_820;
    uint v_821;
    uint v_822;
    uint v_823;
    uint v_824;
    bool v_825;
    uint v_826;
    uint v_827;
    uint v_828;
    float v_829;
    float HalfToFloat_ret_6;
    bool v_830;
    bool v_831;
    float v_832;
    float v_833;
    float v_834;
    uint v_835;
    uint v_836;
    float v_837;
    uint v_838;
    uint v_839;
    uint v_840;
    uint v_841;
    uint v_842;
    float v_843;
    float v_844;
    float y_4;
    uint v_845;
    bool v_846;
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
    bool v_863;
    uint v_864;
    uint v_865;
    uint v_866;
    float v_867;
    float HalfToFloat_ret_7;
    bool v_868;
    bool v_869;
    float v_870;
    float v_871;
    float v_872;
    uint v_873;
    uint v_874;
    float v_875;
    uint v_876;
    uint v_877;
    uint v_878;
    uint v_879;
    uint v_880;
    float v_881;
    float v_882;
    float y_5;
    uint v_883;
    float v_884;
    float v_885;
    float ApplyUnary_ret_9;
    bool ApplyUnary_returned_2;
    uint v_886;
    uint v_887;
    float v_888;
    uint v_889;
    uint v_890;
    float v_891;
    float v_892;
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
    bool v_903;
    float v_904;
    float cond_20;
    uint v_905;
    uint v_906;
    bool v_907;
    uint v_908;
    bool v_909;
    bool sc_22;
    float cond_21;
    float v_910;
    bool v_911;
    bool v_912;
    float cond_22;
    float ErfF_ret_4;
    float v_913;
    float v_914;
    float t_9;
    float s_8;
    uint n_4;
    bool v_915;
    float s_9;
    float v_916;
    uint t_10;
    float v_917;
    float v_918;
    float v_919;
    float v_920;
    bool v_921;
    uint v_922;
    float v_923;
    float v_924;
    float v_925;
    float v_926;
    bool v_927;
    float v_928;
    float cond_23;
    float v_929;
    float v_930;
    float v_931;
    float v_932;
    uint v_933;
    uint v_934;
    bool v_935;
    uint v_936;
    bool v_937;
    bool sc_23;
    float cond_24;
    float v_938;
    float v_939;
    float v_940;
    bool v_941;
    bool v_942;
    float cond_25;
    float ErfF_ret_5;
    float v_943;
    float v_944;
    float t_11;
    float s_10;
    uint n_5;
    bool v_945;
    float s_11;
    float v_946;
    uint t_12;
    float v_947;
    float v_948;
    float v_949;
    float v_950;
    bool v_951;
    uint v_952;
    float v_953;
    float v_954;
    float v_955;
    float v_956;
    bool v_957;
    float v_958;
    float cond_26;
    float v_959;
    float v_960;
    float v_961;
    float v_962;
    float v_963;
    float v_964;
    float v_965;
    float v_966;
    float v_967;
    float v_968;
    float v_969;
    float v_970;
    float v_971;
    float v_972;
    float v_973;
    bool v_974;
    float v_975;
    float cond_27;
    uint v_976;
    uint v_977;
    bool v_978;
    uint v_979;
    bool v_980;
    bool sc_24;
    float cond_28;
    float v_981;
    float v_982;
    float v_983;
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
    bool v_999;
    float cond_29;
    float v_1000;
    float ApplyUnary_ret_10;
    uint v_1001;
    uint v_1002;
    uint v_1003;
    uint v_1004;
    bool v_1005;
    uint v_1006;
    uint FloatToHalf_ret_2;
    bool v_1007;
    uint v_1008;
    bool v_1009;
    uint v_1010;
    bool v_1011;
    uint v_1012;
    uint v_1013;
    uint v_1014;
    uint v_1015;
    uint v_1016;
    uint v_1017;
    uint v_1018;
    uint v_1019;
    uint v_1020;
    uint v_1021;
    uint v_1022;
    bool v_1023;
    bool sc_25;
    bool v_1024;
    uint v_1025;
    bool v_1026;
    bool sc_26;
    uint v_1027;
    uint q_4;
    uint v_1028;
    uint v_1029;
    uint v_1030;
    uint v_1031;
    uint v_1032;
    uint v_1033;
    uint v_1034;
    bool v_1035;
    bool sc_27;
    bool v_1036;
    uint v_1037;
    bool v_1038;
    bool sc_28;
    uint v_1039;
    uint q_5;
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
    float ApplyUnary_ret_11;
    uint v_1055;
    CoopMatrix_float_16x16_Acc v_1056;
    float ApplyUnary_ret_12;
    uint i_4;
    bool v_1057;
    uint v_1058;
    uint v_1059;
    uint v_1060;
    uint v_1061;
    uint v_1062;
    uint v_1063;
    uint v_1064;
    uint v_1065;
    uint v_1066;
    uint v_1067;
    uint v_1068;
    uint v_1069;
    uint v_1070;
    uint v_1071;
    uint v_1072;
    uint v_1073;
    uint v_1074;
    uint v_1075;
    uint v_1076;
    bool v_1077;
    bool v_1078;
    bool sc_29;
    uint v_1079;
    uint v_1080;
    uint v_1081;
    uint v_1082;
    float v_1083;
    uint v_1084;
    uint v_1085;
    uint v_1086;
    uint v_1087;
    uint v_1088;
    uint v_1089;
    uint v_1090;
    uint v_1091;
    uint v_1092;
    uint v_1093;
    bool v_1094;
    uint v_1095;
    uint v_1096;
    uint v_1097;
    uint v_1098;
    uint v_1099;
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
    bool v_1111;
    uint v_1112;
    uint v_1113;
    uint v_1114;
    float v_1115;
    float HalfToFloat_ret_8;
    bool v_1116;
    bool v_1117;
    float v_1118;
    float v_1119;
    float v_1120;
    uint v_1121;
    uint v_1122;
    float v_1123;
    uint v_1124;
    uint v_1125;
    uint v_1126;
    uint v_1127;
    uint v_1128;
    float v_1129;
    float v_1130;
    float y_6;
    uint v_1131;
    bool v_1132;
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
    uint v_1145;
    uint v_1146;
    uint v_1147;
    uint v_1148;
    bool v_1149;
    uint v_1150;
    uint v_1151;
    uint v_1152;
    float v_1153;
    float HalfToFloat_ret_9;
    bool v_1154;
    bool v_1155;
    float v_1156;
    float v_1157;
    float v_1158;
    uint v_1159;
    uint v_1160;
    float v_1161;
    uint v_1162;
    uint v_1163;
    uint v_1164;
    uint v_1165;
    uint v_1166;
    float v_1167;
    float v_1168;
    float y_7;
    uint v_1169;
    float v_1170;
    float v_1171;
    float ApplyUnary_ret_13;
    bool ApplyUnary_returned_3;
    uint v_1172;
    uint v_1173;
    float v_1174;
    uint v_1175;
    uint v_1176;
    float v_1177;
    float v_1178;
    float v_1179;
    float v_1180;
    float v_1181;
    float v_1182;
    float v_1183;
    float v_1184;
    float v_1185;
    float v_1186;
    float v_1187;
    float v_1188;
    bool v_1189;
    float v_1190;
    float cond_30;
    uint v_1191;
    uint v_1192;
    bool v_1193;
    uint v_1194;
    bool v_1195;
    bool sc_30;
    float cond_31;
    float v_1196;
    bool v_1197;
    bool v_1198;
    float cond_32;
    float ErfF_ret_6;
    float v_1199;
    float v_1200;
    float t_13;
    float s_12;
    uint n_6;
    bool v_1201;
    float s_13;
    float v_1202;
    uint t_14;
    float v_1203;
    float v_1204;
    float v_1205;
    float v_1206;
    bool v_1207;
    uint v_1208;
    float v_1209;
    float v_1210;
    float v_1211;
    float v_1212;
    bool v_1213;
    float v_1214;
    float cond_33;
    float v_1215;
    float v_1216;
    float v_1217;
    float v_1218;
    uint v_1219;
    uint v_1220;
    bool v_1221;
    uint v_1222;
    bool v_1223;
    bool sc_31;
    float cond_34;
    float v_1224;
    float v_1225;
    float v_1226;
    bool v_1227;
    bool v_1228;
    float cond_35;
    float ErfF_ret_7;
    float v_1229;
    float v_1230;
    float t_15;
    float s_14;
    uint n_7;
    bool v_1231;
    float s_15;
    float v_1232;
    uint t_16;
    float v_1233;
    float v_1234;
    float v_1235;
    float v_1236;
    bool v_1237;
    uint v_1238;
    float v_1239;
    float v_1240;
    float v_1241;
    float v_1242;
    bool v_1243;
    float v_1244;
    float cond_36;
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
    bool v_1260;
    float v_1261;
    float cond_37;
    uint v_1262;
    uint v_1263;
    bool v_1264;
    uint v_1265;
    bool v_1266;
    bool sc_32;
    float cond_38;
    float v_1267;
    float v_1268;
    float v_1269;
    float v_1270;
    float v_1271;
    float v_1272;
    float v_1273;
    float v_1274;
    float v_1275;
    float v_1276;
    float v_1277;
    float v_1278;
    float v_1279;
    float v_1280;
    float v_1281;
    float v_1282;
    float v_1283;
    float v_1284;
    bool v_1285;
    float cond_39;
    float v_1286;
    float ApplyUnary_ret_14;
    uint v_1287;
    uint v_1288;
    uint v_1289;
    uint v_1290;
    bool v_1291;
    uint v_1292;
    uint FloatToHalf_ret_3;
    bool v_1293;
    uint v_1294;
    bool v_1295;
    uint v_1296;
    bool v_1297;
    uint v_1298;
    uint v_1299;
    uint v_1300;
    uint v_1301;
    uint v_1302;
    uint v_1303;
    uint v_1304;
    uint v_1305;
    uint v_1306;
    uint v_1307;
    uint v_1308;
    bool v_1309;
    bool sc_33;
    bool v_1310;
    uint v_1311;
    bool v_1312;
    bool sc_34;
    uint v_1313;
    uint q_6;
    uint v_1314;
    uint v_1315;
    uint v_1316;
    uint v_1317;
    uint v_1318;
    uint v_1319;
    uint v_1320;
    bool v_1321;
    bool sc_35;
    bool v_1322;
    uint v_1323;
    bool v_1324;
    bool sc_36;
    uint v_1325;
    uint q_7;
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
    uint v_1339;
    uint v_1340;
    float ApplyUnary_ret_15;
    uint v_1341;
    v = gid.y;
    v_1 = cp.gridX;
    v_2 = v * v_1;
    v_3 = gid.x;
    v_4 = v_2 + v_3;
    v_5 = cp.tilesM;
    v_6 = cp.tilesN;
    v_7 = v_5 * v_6;
    v_8 = v_4 / v_7;
    v_9 = v_4 % v_7;
    v_10 = v_9 / v_6;
    v_11 = v_9 % v_6;
    v_12 = cp.groups;
    v_13 = v_8 >= v_12;
    if (v_13) {
        return;
    }
    v_14 = t / 32u;
    v_15 = v_14 / 2u;
    v_16 = v_14 % 2u;
    v_17 = cp.cin;
    v_18 = v_17 / v_12;
    v_19 = cp.cout;
    v_20 = v_19 / v_12;
    v_21 = cp.kh;
    v_22 = cp.kw;
    v_23 = v_21 * v_22;
    v_24 = cp.oh;
    v_25 = cp.ow;
    v_26 = v_24 * v_25;
    acc00 = coopZero_CoopMatrix_float_16x16_Acc();
    acc01 = coopZero_CoopMatrix_float_16x16_Acc();
    acc10 = coopZero_CoopMatrix_float_16x16_Acc();
    acc11 = coopZero_CoopMatrix_float_16x16_Acc();
    k0 = 0u;
    while (true) {
        v_27 = cp.k;
        v_28 = k0 < v_27;
        if (!(v_28)) {
            break;
        }
        i = 0u;
        while (true) {
            v_29 = i < 8u;
            if (!(v_29)) {
                break;
            }
            v_30 = i * 128u;
            v_31 = t + v_30;
            v_32 = v_31 % 64u;
            v_33 = v_31 / 64u;
            v_34 = v_10 * 64u;
            v_35 = v_34 + v_32;
            v_36 = k0 + v_33;
            v_37 = cp.m;
            v_38 = v_35 < v_37;
            if (v_38) {
                v_39 = v_36 < v_27;
                sc = v_39;
            } else {
                sc = v_38;
            }
            if (sc) {
                v_40 = v_35 / v_26;
                v_41 = v_35 % v_26;
                v_42 = v_41 / v_25;
                v_43 = v_41 % v_25;
                v_44 = v_36 / v_23;
                v_45 = v_36 % v_23;
                v_46 = v_45 / v_22;
                v_47 = v_45 % v_22;
                v_48 = cp.sh;
                v_49 = v_42 * v_48;
                v_50 = cp.dh;
                v_51 = v_46 * v_50;
                v_52 = v_49 + v_51;
                v_53 = int(v_52);
                v_54 = cp.pt;
                v_55 = int(v_54);
                v_56 = v_53 - v_55;
                v_57 = cp.sw;
                v_58 = v_43 * v_57;
                v_59 = cp.dw;
                v_60 = v_47 * v_59;
                v_61 = v_58 + v_60;
                v_62 = int(v_61);
                v_63 = cp.pl;
                v_64 = int(v_63);
                v_65 = v_62 - v_64;
                v_66 = v_56 >= 0;
                if (v_66) {
                    v_67 = cp.h;
                    v_68 = int(v_67);
                    v_69 = v_56 < v_68;
                    sc_1 = v_69;
                } else {
                    sc_1 = v_66;
                }
                if (sc_1) {
                    v_70 = v_65 >= 0;
                    sc_2 = v_70;
                } else {
                    sc_2 = sc_1;
                }
                if (sc_2) {
                    v_71 = cp.w;
                    v_72 = int(v_71);
                    v_73 = v_65 < v_72;
                    sc_3 = v_73;
                } else {
                    sc_3 = sc_2;
                }
                if (sc_3) {
                    v_74 = cp.xoff;
                    v_75 = v_40 * v_17;
                    v_76 = v_8 * v_18;
                    v_77 = v_75 + v_76;
                    v_78 = v_77 + v_44;
                    v_79 = cp.h;
                    v_80 = v_78 * v_79;
                    v_81 = uint(v_56);
                    v_82 = v_80 + v_81;
                    v_83 = cp.w;
                    v_84 = v_82 * v_83;
                    v_85 = v_74 + v_84;
                    v_86 = uint(v_65);
                    v_87 = v_85 + v_86;
                    while (true) {
                        break;
                    }
                    while (true) {
                        v_88 = v_87 >> 1u;
                        v_89 = v_88 * 4u;
                        v_90 = v_89 >> 2u;
                        v_91 = CX.data[v_90];
                        v_92 = v_87 & 1u;
                        v_93 = v_92 * 16u;
                        v_94 = v_93 & 31u;
                        v_95 = v_91 >> ((v_94 & 31u));
                        v_96 = v_95 & 65535u;
                        break;
                    }
                    while (true) {
                        while (true) {
                            v_97 = v_96 & 32768u;
                            v_98 = v_97 << 16u;
                            v_99 = v_96 >> 10u;
                            v_100 = v_99 & 31u;
                            v_101 = v_96 & 1023u;
                            v_102 = v_100 == 31u;
                            if (v_102) {
                                v_103 = v_98 | 2139095040u;
                                v_104 = v_101 << 13u;
                                v_105 = v_103 | v_104;
                                v_106 = as_type<float>(v_105);
                                HalfToFloat_ret = v_106;
                                break;
                            }
                            v_107 = v_100 == 0u;
                            if (v_107) {
                                v_108 = v_101 == 0u;
                                if (v_108) {
                                    v_109 = as_type<float>(v_98);
                                    HalfToFloat_ret = v_109;
                                    break;
                                }
                                v_110 = float(v_101);
                                v_111 = v_110 * (5.9604645e-08f);
                                v_112 = as_type<uint>(v_111);
                                v_113 = v_112 | v_98;
                                v_114 = as_type<float>(v_113);
                                HalfToFloat_ret = v_114;
                                break;
                            }
                            v_115 = v_100 + 112u;
                            v_116 = v_115 << 23u;
                            v_117 = v_98 | v_116;
                            v_118 = v_101 << 13u;
                            v_119 = v_117 | v_118;
                            v_120 = as_type<float>(v_119);
                            HalfToFloat_ret = v_120;
                            break;
                        }
                        break;
                    }
                    v_121 = half(HalfToFloat_ret);
                    av = v_121;
                } else {
                    av = half(0.0f);
                }
                av_1 = av;
            } else {
                av_1 = half(0.0f);
            }
            v_122 = v_32 * 20u;
            v_123 = v_122 + v_33;
            As[v_123] = av_1;
            v_124 = v_31 % 16u;
            v_125 = v_31 / 16u;
            v_126 = v_11 * 64u;
            v_127 = v_126 + v_125;
            v_128 = k0 + v_124;
            v_129 = v_127 < v_20;
            if (v_129) {
                v_130 = v_128 < v_27;
                sc_4 = v_130;
            } else {
                sc_4 = v_129;
            }
            if (sc_4) {
                v_131 = cp.woff;
                v_132 = v_8 * v_20;
                v_133 = v_132 + v_127;
                v_134 = v_133 * v_27;
                v_135 = v_131 + v_134;
                v_136 = v_135 + v_128;
                while (true) {
                    break;
                }
                while (true) {
                    v_137 = v_136 >> 1u;
                    v_138 = v_137 * 4u;
                    v_139 = v_138 >> 2u;
                    v_140 = CW.data[v_139];
                    v_141 = v_136 & 1u;
                    v_142 = v_141 * 16u;
                    v_143 = v_142 & 31u;
                    v_144 = v_140 >> ((v_143 & 31u));
                    v_145 = v_144 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_146 = v_145 & 32768u;
                        v_147 = v_146 << 16u;
                        v_148 = v_145 >> 10u;
                        v_149 = v_148 & 31u;
                        v_150 = v_145 & 1023u;
                        v_151 = v_149 == 31u;
                        if (v_151) {
                            v_152 = v_147 | 2139095040u;
                            v_153 = v_150 << 13u;
                            v_154 = v_152 | v_153;
                            v_155 = as_type<float>(v_154);
                            HalfToFloat_ret_1 = v_155;
                            break;
                        }
                        v_156 = v_149 == 0u;
                        if (v_156) {
                            v_157 = v_150 == 0u;
                            if (v_157) {
                                v_158 = as_type<float>(v_147);
                                HalfToFloat_ret_1 = v_158;
                                break;
                            }
                            v_159 = float(v_150);
                            v_160 = v_159 * (5.9604645e-08f);
                            v_161 = as_type<uint>(v_160);
                            v_162 = v_161 | v_147;
                            v_163 = as_type<float>(v_162);
                            HalfToFloat_ret_1 = v_163;
                            break;
                        }
                        v_164 = v_149 + 112u;
                        v_165 = v_164 << 23u;
                        v_166 = v_147 | v_165;
                        v_167 = v_150 << 13u;
                        v_168 = v_166 | v_167;
                        v_169 = as_type<float>(v_168);
                        HalfToFloat_ret_1 = v_169;
                        break;
                    }
                    break;
                }
                v_170 = half(HalfToFloat_ret_1);
                bv = v_170;
            } else {
                bv = half(0.0f);
            }
            v_171 = v_124 * 68u;
            v_172 = v_171 + v_125;
            Bs[v_172] = bv;
            v_173 = i + 1u;
            i = v_173;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        a0 = coopZero_CoopMatrix_half_16x16_A();
        a1 = coopZero_CoopMatrix_half_16x16_A();
        b0 = coopZero_CoopMatrix_half_16x16_B();
        b1 = coopZero_CoopMatrix_half_16x16_B();
        v_174 = v_15 * 32u;
        v_175 = v_174 * 20u;
        for (uint i1 = 0; i1 < 2; i1++) {
            for (uint j2 = 0; j2 < 2; j2++) {
                simdgroup_load(v_176.t[i1 * 2 + j2], &(As[v_175]) + (i1 * 8) * 20u + j2 * 8, ulong(20u));
            }
        }
        a0 = v_176;
        v_177 = v_174 + 16u;
        v_178 = v_177 * 20u;
        for (uint i3 = 0; i3 < 2; i3++) {
            for (uint j4 = 0; j4 < 2; j4++) {
                simdgroup_load(v_179.t[i3 * 2 + j4], &(As[v_178]) + (i3 * 8) * 20u + j4 * 8, ulong(20u));
            }
        }
        a1 = v_179;
        v_180 = v_16 * 32u;
        for (uint i5 = 0; i5 < 2; i5++) {
            for (uint j6 = 0; j6 < 2; j6++) {
                simdgroup_load(v_181.t[i5 * 2 + j6], &(Bs[v_180]) + (i5 * 8) * 68u + j6 * 8, ulong(68u));
            }
        }
        b0 = v_181;
        v_182 = v_180 + 16u;
        for (uint i7 = 0; i7 < 2; i7++) {
            for (uint j8 = 0; j8 < 2; j8++) {
                simdgroup_load(v_183.t[i7 * 2 + j8], &(Bs[v_182]) + (i7 * 8) * 68u + j8 * 8, ulong(68u));
            }
        }
        b1 = v_183;
        v_184 = a0;
        v_185 = b0;
        v_186 = acc00;
        for (uint i9 = 0; i9 < 2; i9++) {
            for (uint j10 = 0; j10 < 2; j10++) {
                auto acc = v_186.t[i9 * 2 + j10];
                for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_184.t[i9 * 2 + k11], v_185.t[k11 * 2 + j10], acc);
                v_187.t[i9 * 2 + j10] = acc;
            }
        }
        acc00 = v_187;
        v_188 = a0;
        v_189 = b1;
        v_190 = acc01;
        for (uint i12 = 0; i12 < 2; i12++) {
            for (uint j13 = 0; j13 < 2; j13++) {
                auto acc = v_190.t[i12 * 2 + j13];
                for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_188.t[i12 * 2 + k14], v_189.t[k14 * 2 + j13], acc);
                v_191.t[i12 * 2 + j13] = acc;
            }
        }
        acc01 = v_191;
        v_192 = a1;
        v_193 = b0;
        v_194 = acc10;
        for (uint i15 = 0; i15 < 2; i15++) {
            for (uint j16 = 0; j16 < 2; j16++) {
                auto acc = v_194.t[i15 * 2 + j16];
                for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_192.t[i15 * 2 + k17], v_193.t[k17 * 2 + j16], acc);
                v_195.t[i15 * 2 + j16] = acc;
            }
        }
        acc10 = v_195;
        v_196 = a1;
        v_197 = b1;
        v_198 = acc11;
        for (uint i18 = 0; i18 < 2; i18++) {
            for (uint j19 = 0; j19 < 2; j19++) {
                auto acc = v_198.t[i18 * 2 + j19];
                for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_196.t[i18 * 2 + k20], v_197.t[k20 * 2 + j19], acc);
                v_199.t[i18 * 2 + j19] = acc;
            }
        }
        acc11 = v_199;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_200 = k0 + 16u;
        k0 = v_200;
    }
    v_201 = v_14 * 256u;
    v_202 = acc00;
    for (uint i21 = 0; i21 < 2; i21++) {
        for (uint j22 = 0; j22 < 2; j22++) {
            simdgroup_store(v_202.t[i21 * 2 + j22], &(Cs[v_201]) + (i21 * 8) * 16u + j22 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret = 0.0f;
    i_1 = 0u;
    while (true) {
        v_203 = i_1 < 8u;
        if (!(v_203)) {
            break;
        }
        v_204 = i_1 * 128u;
        v_205 = t + v_204;
        v_206 = v_205 / 256u;
        v_207 = v_205 % 256u;
        v_208 = v_207 % 16u;
        v_209 = v_207 / 16u;
        v_210 = v_10 * 64u;
        v_211 = v_206 / 2u;
        v_212 = v_211 * 32u;
        v_213 = v_210 + v_212;
        v_214 = v_213 + v_208;
        v_215 = v_11 * 64u;
        v_216 = v_206 % 2u;
        v_217 = v_216 * 32u;
        v_218 = v_215 + v_217;
        v_219 = v_218 + v_209;
        v_220 = cp.m;
        v_221 = v_214 < v_220;
        if (v_221) {
            v_222 = v_219 < v_20;
            sc_5 = v_222;
        } else {
            sc_5 = v_221;
        }
        if (sc_5) {
            v_223 = v_206 * 256u;
            v_224 = v_208 * 16u;
            v_225 = v_223 + v_224;
            v_226 = v_225 + v_209;
            v_227 = Cs[v_226];
            v_228 = v_214 / v_26;
            v_229 = v_214 % v_26;
            v_230 = v_8 * v_20;
            v_231 = v_230 + v_219;
            v_232 = v_228 * v_19;
            v_233 = v_232 + v_231;
            v_234 = v_233 * v_26;
            v_235 = v_234 + v_229;
            v_236 = cp.flags;
            v_237 = v_236 & 1u;
            v_238 = v_237 != 0u;
            if (v_238) {
                v_239 = cp.boff;
                v_240 = v_239 + v_231;
                while (true) {
                    break;
                }
                while (true) {
                    v_241 = v_240 >> 1u;
                    v_242 = v_241 * 4u;
                    v_243 = v_242 >> 2u;
                    v_244 = CB.data[v_243];
                    v_245 = v_240 & 1u;
                    v_246 = v_245 * 16u;
                    v_247 = v_246 & 31u;
                    v_248 = v_244 >> ((v_247 & 31u));
                    v_249 = v_248 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_250 = v_249 & 32768u;
                        v_251 = v_250 << 16u;
                        v_252 = v_249 >> 10u;
                        v_253 = v_252 & 31u;
                        v_254 = v_249 & 1023u;
                        v_255 = v_253 == 31u;
                        if (v_255) {
                            v_256 = v_251 | 2139095040u;
                            v_257 = v_254 << 13u;
                            v_258 = v_256 | v_257;
                            v_259 = as_type<float>(v_258);
                            HalfToFloat_ret_2 = v_259;
                            break;
                        }
                        v_260 = v_253 == 0u;
                        if (v_260) {
                            v_261 = v_254 == 0u;
                            if (v_261) {
                                v_262 = as_type<float>(v_251);
                                HalfToFloat_ret_2 = v_262;
                                break;
                            }
                            v_263 = float(v_254);
                            v_264 = v_263 * (5.9604645e-08f);
                            v_265 = as_type<uint>(v_264);
                            v_266 = v_265 | v_251;
                            v_267 = as_type<float>(v_266);
                            HalfToFloat_ret_2 = v_267;
                            break;
                        }
                        v_268 = v_253 + 112u;
                        v_269 = v_268 << 23u;
                        v_270 = v_251 | v_269;
                        v_271 = v_254 << 13u;
                        v_272 = v_270 | v_271;
                        v_273 = as_type<float>(v_272);
                        HalfToFloat_ret_2 = v_273;
                        break;
                    }
                    break;
                }
                v_274 = v_227 + HalfToFloat_ret_2;
                y = v_274;
            } else {
                y = v_227;
            }
            v_275 = v_236 & 2u;
            v_276 = v_275 != 0u;
            if (v_276) {
                v_277 = cp.roff;
                v_278 = v_277 + v_235;
                while (true) {
                    break;
                }
                while (true) {
                    v_279 = v_278 >> 1u;
                    v_280 = v_279 * 4u;
                    v_281 = v_280 >> 2u;
                    v_282 = CR.data[v_281];
                    v_283 = v_278 & 1u;
                    v_284 = v_283 * 16u;
                    v_285 = v_284 & 31u;
                    v_286 = v_282 >> ((v_285 & 31u));
                    v_287 = v_286 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_288 = v_287 & 32768u;
                        v_289 = v_288 << 16u;
                        v_290 = v_287 >> 10u;
                        v_291 = v_290 & 31u;
                        v_292 = v_287 & 1023u;
                        v_293 = v_291 == 31u;
                        if (v_293) {
                            v_294 = v_289 | 2139095040u;
                            v_295 = v_292 << 13u;
                            v_296 = v_294 | v_295;
                            v_297 = as_type<float>(v_296);
                            HalfToFloat_ret_3 = v_297;
                            break;
                        }
                        v_298 = v_291 == 0u;
                        if (v_298) {
                            v_299 = v_292 == 0u;
                            if (v_299) {
                                v_300 = as_type<float>(v_289);
                                HalfToFloat_ret_3 = v_300;
                                break;
                            }
                            v_301 = float(v_292);
                            v_302 = v_301 * (5.9604645e-08f);
                            v_303 = as_type<uint>(v_302);
                            v_304 = v_303 | v_289;
                            v_305 = as_type<float>(v_304);
                            HalfToFloat_ret_3 = v_305;
                            break;
                        }
                        v_306 = v_291 + 112u;
                        v_307 = v_306 << 23u;
                        v_308 = v_289 | v_307;
                        v_309 = v_292 << 13u;
                        v_310 = v_308 | v_309;
                        v_311 = as_type<float>(v_310);
                        HalfToFloat_ret_3 = v_311;
                        break;
                    }
                    break;
                }
                v_312 = y + HalfToFloat_ret_3;
                y_1 = v_312;
            } else {
                y_1 = y;
            }
            v_313 = cp.act;
            v_314 = cp.p0;
            v_315 = cp.p1;
            while (true) {
                switch (v_313) {
                default:
                {
                    ApplyUnary_ret_1 = ApplyUnary_ret;
                    ApplyUnary_returned = false;
                    break;
                }
                case 1u:
                {
                    v_316 = as_type<uint>(y_1);
                    v_317 = v_316 ^ 2147483648u;
                    v_318 = as_type<float>(v_317);
                    ApplyUnary_ret_1 = v_318;
                    ApplyUnary_returned = true;
                    break;
                }
                case 2u:
                {
                    v_319 = as_type<uint>(y_1);
                    v_320 = v_319 & 2147483647u;
                    v_321 = as_type<float>(v_320);
                    ApplyUnary_ret_1 = v_321;
                    ApplyUnary_returned = true;
                    break;
                }
                case 3u:
                {
                    v_322 = sqrt(y_1);
                    ApplyUnary_ret_1 = v_322;
                    ApplyUnary_returned = true;
                    break;
                }
                case 4u:
                {
                    v_323 = 1.0f / y_1;
                    ApplyUnary_ret_1 = v_323;
                    ApplyUnary_returned = true;
                    break;
                }
                case 5u:
                {
                    v_324 = exp(y_1);
                    ApplyUnary_ret_1 = v_324;
                    ApplyUnary_returned = true;
                    break;
                }
                case 6u:
                {
                    v_325 = log(y_1);
                    ApplyUnary_ret_1 = v_325;
                    ApplyUnary_returned = true;
                    break;
                }
                case 7u:
                {
                    v_326 = abs(y_1);
                    v_327 = min(v_326, 20.0f);
                    v_328 = ((-2.0f)) * v_327;
                    v_329 = exp(v_328);
                    v_330 = 1.0f - v_329;
                    v_331 = 1.0f + v_329;
                    v_332 = v_330 / v_331;
                    v_333 = y_1 < 0.0f;
                    if (v_333) {
                        v_334 = -v_332;
                        cond = v_334;
                    } else {
                        v_335 = as_type<uint>(y_1);
                        v_336 = v_335 & 2139095040u;
                        v_337 = v_336 == 2139095040u;
                        if (v_337) {
                            v_338 = v_335 & 8388607u;
                            v_339 = v_338 != 0u;
                            sc_6 = v_339;
                        } else {
                            sc_6 = v_337;
                        }
                        if (sc_6) {
                            cond_1 = y_1;
                        } else {
                            cond_1 = v_332;
                        }
                        cond = cond_1;
                    }
                    ApplyUnary_ret_1 = cond;
                    ApplyUnary_returned = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_340 = abs(y_1);
                        v_341 = v_340 >= 3.9f;
                        if (v_341) {
                            v_342 = y_1 < 0.0f;
                            if (v_342) {
                                cond_2 = (-1.0f);
                            } else {
                                cond_2 = 1.0f;
                            }
                            ErfF_ret = cond_2;
                            break;
                        }
                        v_343 = v_340 * v_340;
                        v_344 = 2.0f * v_343;
                        t_1 = v_340;
                        s = v_340;
                        n = 0u;
                        while (true) {
                            v_345 = n < 80u;
                            if (!(v_345)) {
                                s_1 = s;
                                break;
                            }
                            v_346 = t_1 * v_344;
                            t_2 = n;
                            v_347 = kErfInv[t_2];
                            v_348 = v_346 * v_347;
                            v_349 = s + v_348;
                            v_350 = v_349 * (1e-08f);
                            v_351 = v_348 < v_350;
                            if (v_351) {
                                s_1 = v_349;
                                break;
                            }
                            v_352 = n + 1u;
                            t_1 = v_348;
                            s = v_349;
                            n = v_352;
                        }
                        v_353 = -v_343;
                        v_354 = exp(v_353);
                        v_355 = 1.1283792f * v_354;
                        v_356 = v_355 * s_1;
                        v_357 = y_1 < 0.0f;
                        if (v_357) {
                            v_358 = -v_356;
                            cond_3 = v_358;
                        } else {
                            cond_3 = v_356;
                        }
                        ErfF_ret = cond_3;
                        break;
                    }
                    ApplyUnary_ret_1 = ErfF_ret;
                    ApplyUnary_returned = true;
                    break;
                }
                case 9u:
                {
                    v_359 = -y_1;
                    v_360 = exp(v_359);
                    v_361 = 1.0f + v_360;
                    v_362 = 1.0f / v_361;
                    ApplyUnary_ret_1 = v_362;
                    ApplyUnary_returned = true;
                    break;
                }
                case 10u:
                {
                    v_363 = as_type<uint>(y_1);
                    v_364 = v_363 & 2139095040u;
                    v_365 = v_364 == 2139095040u;
                    if (v_365) {
                        v_366 = v_363 & 8388607u;
                        v_367 = v_366 != 0u;
                        sc_7 = v_367;
                    } else {
                        sc_7 = v_365;
                    }
                    if (sc_7) {
                        cond_4 = y_1;
                    } else {
                        v_368 = max(y_1, 0.0f);
                        cond_4 = v_368;
                    }
                    ApplyUnary_ret_1 = cond_4;
                    ApplyUnary_returned = true;
                    break;
                }
                case 11u:
                {
                    v_369 = y_1 * 0.70710677f;
                    while (true) {
                        v_370 = abs(v_369);
                        v_371 = v_370 >= 3.9f;
                        if (v_371) {
                            v_372 = v_369 < 0.0f;
                            if (v_372) {
                                cond_5 = (-1.0f);
                            } else {
                                cond_5 = 1.0f;
                            }
                            ErfF_ret_1 = cond_5;
                            break;
                        }
                        v_373 = v_370 * v_370;
                        v_374 = 2.0f * v_373;
                        t_3 = v_370;
                        s_2 = v_370;
                        n_1 = 0u;
                        while (true) {
                            v_375 = n_1 < 80u;
                            if (!(v_375)) {
                                s_3 = s_2;
                                break;
                            }
                            v_376 = t_3 * v_374;
                            t_4 = n_1;
                            v_377 = kErfInv[t_4];
                            v_378 = v_376 * v_377;
                            v_379 = s_2 + v_378;
                            v_380 = v_379 * (1e-08f);
                            v_381 = v_378 < v_380;
                            if (v_381) {
                                s_3 = v_379;
                                break;
                            }
                            v_382 = n_1 + 1u;
                            t_3 = v_378;
                            s_2 = v_379;
                            n_1 = v_382;
                        }
                        v_383 = -v_373;
                        v_384 = exp(v_383);
                        v_385 = 1.1283792f * v_384;
                        v_386 = v_385 * s_3;
                        v_387 = v_369 < 0.0f;
                        if (v_387) {
                            v_388 = -v_386;
                            cond_6 = v_388;
                        } else {
                            cond_6 = v_386;
                        }
                        ErfF_ret_1 = cond_6;
                        break;
                    }
                    v_389 = 1.0f + ErfF_ret_1;
                    v_390 = y_1 * 0.5f;
                    v_391 = v_390 * v_389;
                    ApplyUnary_ret_1 = v_391;
                    ApplyUnary_returned = true;
                    break;
                }
                case 12u:
                {
                    v_392 = y_1 * y_1;
                    v_393 = v_392 * y_1;
                    v_394 = 0.044715f * v_393;
                    v_395 = y_1 + v_394;
                    v_396 = 0.7978846f * v_395;
                    v_397 = abs(v_396);
                    v_398 = min(v_397, 20.0f);
                    v_399 = ((-2.0f)) * v_398;
                    v_400 = exp(v_399);
                    v_401 = 1.0f - v_400;
                    v_402 = 1.0f + v_400;
                    v_403 = v_401 / v_402;
                    v_404 = v_396 < 0.0f;
                    if (v_404) {
                        v_405 = -v_403;
                        cond_7 = v_405;
                    } else {
                        v_406 = as_type<uint>(v_396);
                        v_407 = v_406 & 2139095040u;
                        v_408 = v_407 == 2139095040u;
                        if (v_408) {
                            v_409 = v_406 & 8388607u;
                            v_410 = v_409 != 0u;
                            sc_8 = v_410;
                        } else {
                            sc_8 = v_408;
                        }
                        if (sc_8) {
                            cond_8 = v_396;
                        } else {
                            cond_8 = v_403;
                        }
                        cond_7 = cond_8;
                    }
                    v_411 = 1.0f + cond_7;
                    v_412 = 0.5f * y_1;
                    v_413 = v_412 * v_411;
                    ApplyUnary_ret_1 = v_413;
                    ApplyUnary_returned = true;
                    break;
                }
                case 13u:
                {
                    v_414 = -y_1;
                    v_415 = exp(v_414);
                    v_416 = 1.0f + v_415;
                    v_417 = y_1 / v_416;
                    ApplyUnary_ret_1 = v_417;
                    ApplyUnary_returned = true;
                    break;
                }
                case 14u:
                {
                    v_418 = v_314 * y_1;
                    v_419 = v_418 + v_315;
                    v_420 = min(1.0f, v_419);
                    v_421 = max(0.0f, v_420);
                    ApplyUnary_ret_1 = v_421;
                    ApplyUnary_returned = true;
                    break;
                }
                case 15u:
                {
                    v_422 = precise::divide(y_1, 6.0f);
                    v_423 = v_422 + 0.5f;
                    v_424 = min(1.0f, v_423);
                    v_425 = max(0.0f, v_424);
                    v_426 = y_1 * v_425;
                    ApplyUnary_ret_1 = v_426;
                    ApplyUnary_returned = true;
                    break;
                }
                case 16u:
                {
                    v_427 = max(y_1, v_314);
                    v_428 = min(v_427, v_315);
                    ApplyUnary_ret_1 = v_428;
                    ApplyUnary_returned = true;
                    break;
                }
                case 17u:
                {
                    v_429 = y_1 >= 0.0f;
                    if (v_429) {
                        cond_9 = y_1;
                    } else {
                        v_430 = v_314 * y_1;
                        cond_9 = v_430;
                    }
                    ApplyUnary_ret_1 = cond_9;
                    ApplyUnary_returned = true;
                    break;
                }
                }
                if (ApplyUnary_returned) {
                    ApplyUnary_ret_2 = ApplyUnary_ret_1;
                    break;
                }
                ApplyUnary_ret_2 = y_1;
                break;
            }
            while (true) {
                while (true) {
                    v_431 = as_type<uint>(ApplyUnary_ret_2);
                    v_432 = v_431 >> 16u;
                    v_433 = v_432 & 32768u;
                    v_434 = v_431 & 2147483647u;
                    v_435 = v_434 > 2139095040u;
                    if (v_435) {
                        v_436 = v_433 | 32256u;
                        FloatToHalf_ret = v_436;
                        break;
                    }
                    v_437 = v_434 >= 1199566848u;
                    if (v_437) {
                        v_438 = v_433 | 31744u;
                        FloatToHalf_ret = v_438;
                        break;
                    }
                    v_439 = v_434 < 855638017u;
                    if (v_439) {
                        FloatToHalf_ret = v_433;
                        break;
                    }
                    v_440 = v_434 >> 23u;
                    v_441 = v_440 < 113u;
                    if (v_441) {
                        v_442 = v_434 & 8388607u;
                        v_443 = v_442 | 8388608u;
                        v_444 = 126u - v_440;
                        v_445 = v_444 & 31u;
                        v_446 = v_443 >> ((v_445 & 31u));
                        v_447 = 1u << ((v_445 & 31u));
                        v_448 = v_447 - 1u;
                        v_449 = v_443 & v_448;
                        v_450 = v_444 - 1u;
                        v_451 = v_450 & 31u;
                        v_452 = 1u << ((v_451 & 31u));
                        v_453 = v_449 > v_452;
                        if (v_453) {
                            sc_9 = v_453;
                        } else {
                            v_454 = v_449 == v_452;
                            if (v_454) {
                                v_455 = v_446 & 1u;
                                v_456 = v_455 != 0u;
                                sc_10 = v_456;
                            } else {
                                sc_10 = v_454;
                            }
                            sc_9 = sc_10;
                        }
                        if (sc_9) {
                            v_457 = v_446 + 1u;
                            q = v_457;
                        } else {
                            q = v_446;
                        }
                        v_458 = v_433 | q;
                        FloatToHalf_ret = v_458;
                        break;
                    }
                    v_459 = v_434 & 8388607u;
                    v_460 = v_440 - 112u;
                    v_461 = v_460 << 10u;
                    v_462 = v_459 >> 13u;
                    v_463 = v_461 | v_462;
                    v_464 = v_459 & 8191u;
                    v_465 = v_464 > 4096u;
                    if (v_465) {
                        sc_11 = v_465;
                    } else {
                        v_466 = v_464 == 4096u;
                        if (v_466) {
                            v_467 = v_463 & 1u;
                            v_468 = v_467 != 0u;
                            sc_12 = v_468;
                        } else {
                            sc_12 = v_466;
                        }
                        sc_11 = sc_12;
                    }
                    if (sc_11) {
                        v_469 = v_463 + 1u;
                        q_1 = v_469;
                    } else {
                        q_1 = v_463;
                    }
                    v_470 = v_433 | q_1;
                    FloatToHalf_ret = v_470;
                    break;
                }
                break;
            }
            v_471 = cp.ooff;
            v_472 = v_471 + v_235;
            v_473 = v_472 & 1u;
            v_474 = v_473 * 16u;
            v_475 = v_472 >> 1u;
            v_476 = v_475 * 4u;
            v_477 = v_476 >> 2u;
            v_478 = v_474 & 31u;
            v_479 = 65535u << ((v_478 & 31u));
            v_480 = ~v_479;
            v_481 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_477]), v_480, memory_order_relaxed);
            v_482 = FloatToHalf_ret & 65535u;
            v_483 = v_482 << ((v_478 & 31u));
            v_484 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_477]), v_483, memory_order_relaxed);
            ApplyUnary_ret_3 = ApplyUnary_ret_2;
        } else {
            ApplyUnary_ret_3 = ApplyUnary_ret;
        }
        v_485 = i_1 + 1u;
        ApplyUnary_ret = ApplyUnary_ret_3;
        i_1 = v_485;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_486 = acc01;
    for (uint i23 = 0; i23 < 2; i23++) {
        for (uint j24 = 0; j24 < 2; j24++) {
            simdgroup_store(v_486.t[i23 * 2 + j24], &(Cs[v_201]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_4 = 0.0f;
    i_2 = 0u;
    while (true) {
        v_487 = i_2 < 8u;
        if (!(v_487)) {
            break;
        }
        v_488 = i_2 * 128u;
        v_489 = t + v_488;
        v_490 = v_489 / 256u;
        v_491 = v_489 % 256u;
        v_492 = v_491 % 16u;
        v_493 = v_491 / 16u;
        v_494 = v_10 * 64u;
        v_495 = v_490 / 2u;
        v_496 = v_495 * 32u;
        v_497 = v_494 + v_496;
        v_498 = v_497 + v_492;
        v_499 = v_11 * 64u;
        v_500 = v_490 % 2u;
        v_501 = v_500 * 32u;
        v_502 = v_499 + v_501;
        v_503 = v_502 + 16u;
        v_504 = v_503 + v_493;
        v_505 = cp.m;
        v_506 = v_498 < v_505;
        if (v_506) {
            v_507 = v_504 < v_20;
            sc_13 = v_507;
        } else {
            sc_13 = v_506;
        }
        if (sc_13) {
            v_508 = v_490 * 256u;
            v_509 = v_492 * 16u;
            v_510 = v_508 + v_509;
            v_511 = v_510 + v_493;
            v_512 = Cs[v_511];
            v_513 = v_498 / v_26;
            v_514 = v_498 % v_26;
            v_515 = v_8 * v_20;
            v_516 = v_515 + v_504;
            v_517 = v_513 * v_19;
            v_518 = v_517 + v_516;
            v_519 = v_518 * v_26;
            v_520 = v_519 + v_514;
            v_521 = cp.flags;
            v_522 = v_521 & 1u;
            v_523 = v_522 != 0u;
            if (v_523) {
                v_524 = cp.boff;
                v_525 = v_524 + v_516;
                while (true) {
                    break;
                }
                while (true) {
                    v_526 = v_525 >> 1u;
                    v_527 = v_526 * 4u;
                    v_528 = v_527 >> 2u;
                    v_529 = CB.data[v_528];
                    v_530 = v_525 & 1u;
                    v_531 = v_530 * 16u;
                    v_532 = v_531 & 31u;
                    v_533 = v_529 >> ((v_532 & 31u));
                    v_534 = v_533 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_535 = v_534 & 32768u;
                        v_536 = v_535 << 16u;
                        v_537 = v_534 >> 10u;
                        v_538 = v_537 & 31u;
                        v_539 = v_534 & 1023u;
                        v_540 = v_538 == 31u;
                        if (v_540) {
                            v_541 = v_536 | 2139095040u;
                            v_542 = v_539 << 13u;
                            v_543 = v_541 | v_542;
                            v_544 = as_type<float>(v_543);
                            HalfToFloat_ret_4 = v_544;
                            break;
                        }
                        v_545 = v_538 == 0u;
                        if (v_545) {
                            v_546 = v_539 == 0u;
                            if (v_546) {
                                v_547 = as_type<float>(v_536);
                                HalfToFloat_ret_4 = v_547;
                                break;
                            }
                            v_548 = float(v_539);
                            v_549 = v_548 * (5.9604645e-08f);
                            v_550 = as_type<uint>(v_549);
                            v_551 = v_550 | v_536;
                            v_552 = as_type<float>(v_551);
                            HalfToFloat_ret_4 = v_552;
                            break;
                        }
                        v_553 = v_538 + 112u;
                        v_554 = v_553 << 23u;
                        v_555 = v_536 | v_554;
                        v_556 = v_539 << 13u;
                        v_557 = v_555 | v_556;
                        v_558 = as_type<float>(v_557);
                        HalfToFloat_ret_4 = v_558;
                        break;
                    }
                    break;
                }
                v_559 = v_512 + HalfToFloat_ret_4;
                y_2 = v_559;
            } else {
                y_2 = v_512;
            }
            v_560 = v_521 & 2u;
            v_561 = v_560 != 0u;
            if (v_561) {
                v_562 = cp.roff;
                v_563 = v_562 + v_520;
                while (true) {
                    break;
                }
                while (true) {
                    v_564 = v_563 >> 1u;
                    v_565 = v_564 * 4u;
                    v_566 = v_565 >> 2u;
                    v_567 = CR.data[v_566];
                    v_568 = v_563 & 1u;
                    v_569 = v_568 * 16u;
                    v_570 = v_569 & 31u;
                    v_571 = v_567 >> ((v_570 & 31u));
                    v_572 = v_571 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_573 = v_572 & 32768u;
                        v_574 = v_573 << 16u;
                        v_575 = v_572 >> 10u;
                        v_576 = v_575 & 31u;
                        v_577 = v_572 & 1023u;
                        v_578 = v_576 == 31u;
                        if (v_578) {
                            v_579 = v_574 | 2139095040u;
                            v_580 = v_577 << 13u;
                            v_581 = v_579 | v_580;
                            v_582 = as_type<float>(v_581);
                            HalfToFloat_ret_5 = v_582;
                            break;
                        }
                        v_583 = v_576 == 0u;
                        if (v_583) {
                            v_584 = v_577 == 0u;
                            if (v_584) {
                                v_585 = as_type<float>(v_574);
                                HalfToFloat_ret_5 = v_585;
                                break;
                            }
                            v_586 = float(v_577);
                            v_587 = v_586 * (5.9604645e-08f);
                            v_588 = as_type<uint>(v_587);
                            v_589 = v_588 | v_574;
                            v_590 = as_type<float>(v_589);
                            HalfToFloat_ret_5 = v_590;
                            break;
                        }
                        v_591 = v_576 + 112u;
                        v_592 = v_591 << 23u;
                        v_593 = v_574 | v_592;
                        v_594 = v_577 << 13u;
                        v_595 = v_593 | v_594;
                        v_596 = as_type<float>(v_595);
                        HalfToFloat_ret_5 = v_596;
                        break;
                    }
                    break;
                }
                v_597 = y_2 + HalfToFloat_ret_5;
                y_3 = v_597;
            } else {
                y_3 = y_2;
            }
            v_598 = cp.act;
            v_599 = cp.p0;
            v_600 = cp.p1;
            while (true) {
                switch (v_598) {
                default:
                {
                    ApplyUnary_ret_5 = ApplyUnary_ret_4;
                    ApplyUnary_returned_1 = false;
                    break;
                }
                case 1u:
                {
                    v_601 = as_type<uint>(y_3);
                    v_602 = v_601 ^ 2147483648u;
                    v_603 = as_type<float>(v_602);
                    ApplyUnary_ret_5 = v_603;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 2u:
                {
                    v_604 = as_type<uint>(y_3);
                    v_605 = v_604 & 2147483647u;
                    v_606 = as_type<float>(v_605);
                    ApplyUnary_ret_5 = v_606;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 3u:
                {
                    v_607 = sqrt(y_3);
                    ApplyUnary_ret_5 = v_607;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 4u:
                {
                    v_608 = 1.0f / y_3;
                    ApplyUnary_ret_5 = v_608;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 5u:
                {
                    v_609 = exp(y_3);
                    ApplyUnary_ret_5 = v_609;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 6u:
                {
                    v_610 = log(y_3);
                    ApplyUnary_ret_5 = v_610;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 7u:
                {
                    v_611 = abs(y_3);
                    v_612 = min(v_611, 20.0f);
                    v_613 = ((-2.0f)) * v_612;
                    v_614 = exp(v_613);
                    v_615 = 1.0f - v_614;
                    v_616 = 1.0f + v_614;
                    v_617 = v_615 / v_616;
                    v_618 = y_3 < 0.0f;
                    if (v_618) {
                        v_619 = -v_617;
                        cond_10 = v_619;
                    } else {
                        v_620 = as_type<uint>(y_3);
                        v_621 = v_620 & 2139095040u;
                        v_622 = v_621 == 2139095040u;
                        if (v_622) {
                            v_623 = v_620 & 8388607u;
                            v_624 = v_623 != 0u;
                            sc_14 = v_624;
                        } else {
                            sc_14 = v_622;
                        }
                        if (sc_14) {
                            cond_11 = y_3;
                        } else {
                            cond_11 = v_617;
                        }
                        cond_10 = cond_11;
                    }
                    ApplyUnary_ret_5 = cond_10;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_625 = abs(y_3);
                        v_626 = v_625 >= 3.9f;
                        if (v_626) {
                            v_627 = y_3 < 0.0f;
                            if (v_627) {
                                cond_12 = (-1.0f);
                            } else {
                                cond_12 = 1.0f;
                            }
                            ErfF_ret_2 = cond_12;
                            break;
                        }
                        v_628 = v_625 * v_625;
                        v_629 = 2.0f * v_628;
                        t_5 = v_625;
                        s_4 = v_625;
                        n_2 = 0u;
                        while (true) {
                            v_630 = n_2 < 80u;
                            if (!(v_630)) {
                                s_5 = s_4;
                                break;
                            }
                            v_631 = t_5 * v_629;
                            t_6 = n_2;
                            v_632 = kErfInv[t_6];
                            v_633 = v_631 * v_632;
                            v_634 = s_4 + v_633;
                            v_635 = v_634 * (1e-08f);
                            v_636 = v_633 < v_635;
                            if (v_636) {
                                s_5 = v_634;
                                break;
                            }
                            v_637 = n_2 + 1u;
                            t_5 = v_633;
                            s_4 = v_634;
                            n_2 = v_637;
                        }
                        v_638 = -v_628;
                        v_639 = exp(v_638);
                        v_640 = 1.1283792f * v_639;
                        v_641 = v_640 * s_5;
                        v_642 = y_3 < 0.0f;
                        if (v_642) {
                            v_643 = -v_641;
                            cond_13 = v_643;
                        } else {
                            cond_13 = v_641;
                        }
                        ErfF_ret_2 = cond_13;
                        break;
                    }
                    ApplyUnary_ret_5 = ErfF_ret_2;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 9u:
                {
                    v_644 = -y_3;
                    v_645 = exp(v_644);
                    v_646 = 1.0f + v_645;
                    v_647 = 1.0f / v_646;
                    ApplyUnary_ret_5 = v_647;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 10u:
                {
                    v_648 = as_type<uint>(y_3);
                    v_649 = v_648 & 2139095040u;
                    v_650 = v_649 == 2139095040u;
                    if (v_650) {
                        v_651 = v_648 & 8388607u;
                        v_652 = v_651 != 0u;
                        sc_15 = v_652;
                    } else {
                        sc_15 = v_650;
                    }
                    if (sc_15) {
                        cond_14 = y_3;
                    } else {
                        v_653 = max(y_3, 0.0f);
                        cond_14 = v_653;
                    }
                    ApplyUnary_ret_5 = cond_14;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 11u:
                {
                    v_654 = y_3 * 0.70710677f;
                    while (true) {
                        v_655 = abs(v_654);
                        v_656 = v_655 >= 3.9f;
                        if (v_656) {
                            v_657 = v_654 < 0.0f;
                            if (v_657) {
                                cond_15 = (-1.0f);
                            } else {
                                cond_15 = 1.0f;
                            }
                            ErfF_ret_3 = cond_15;
                            break;
                        }
                        v_658 = v_655 * v_655;
                        v_659 = 2.0f * v_658;
                        t_7 = v_655;
                        s_6 = v_655;
                        n_3 = 0u;
                        while (true) {
                            v_660 = n_3 < 80u;
                            if (!(v_660)) {
                                s_7 = s_6;
                                break;
                            }
                            v_661 = t_7 * v_659;
                            t_8 = n_3;
                            v_662 = kErfInv[t_8];
                            v_663 = v_661 * v_662;
                            v_664 = s_6 + v_663;
                            v_665 = v_664 * (1e-08f);
                            v_666 = v_663 < v_665;
                            if (v_666) {
                                s_7 = v_664;
                                break;
                            }
                            v_667 = n_3 + 1u;
                            t_7 = v_663;
                            s_6 = v_664;
                            n_3 = v_667;
                        }
                        v_668 = -v_658;
                        v_669 = exp(v_668);
                        v_670 = 1.1283792f * v_669;
                        v_671 = v_670 * s_7;
                        v_672 = v_654 < 0.0f;
                        if (v_672) {
                            v_673 = -v_671;
                            cond_16 = v_673;
                        } else {
                            cond_16 = v_671;
                        }
                        ErfF_ret_3 = cond_16;
                        break;
                    }
                    v_674 = 1.0f + ErfF_ret_3;
                    v_675 = y_3 * 0.5f;
                    v_676 = v_675 * v_674;
                    ApplyUnary_ret_5 = v_676;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 12u:
                {
                    v_677 = y_3 * y_3;
                    v_678 = v_677 * y_3;
                    v_679 = 0.044715f * v_678;
                    v_680 = y_3 + v_679;
                    v_681 = 0.7978846f * v_680;
                    v_682 = abs(v_681);
                    v_683 = min(v_682, 20.0f);
                    v_684 = ((-2.0f)) * v_683;
                    v_685 = exp(v_684);
                    v_686 = 1.0f - v_685;
                    v_687 = 1.0f + v_685;
                    v_688 = v_686 / v_687;
                    v_689 = v_681 < 0.0f;
                    if (v_689) {
                        v_690 = -v_688;
                        cond_17 = v_690;
                    } else {
                        v_691 = as_type<uint>(v_681);
                        v_692 = v_691 & 2139095040u;
                        v_693 = v_692 == 2139095040u;
                        if (v_693) {
                            v_694 = v_691 & 8388607u;
                            v_695 = v_694 != 0u;
                            sc_16 = v_695;
                        } else {
                            sc_16 = v_693;
                        }
                        if (sc_16) {
                            cond_18 = v_681;
                        } else {
                            cond_18 = v_688;
                        }
                        cond_17 = cond_18;
                    }
                    v_696 = 1.0f + cond_17;
                    v_697 = 0.5f * y_3;
                    v_698 = v_697 * v_696;
                    ApplyUnary_ret_5 = v_698;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 13u:
                {
                    v_699 = -y_3;
                    v_700 = exp(v_699);
                    v_701 = 1.0f + v_700;
                    v_702 = y_3 / v_701;
                    ApplyUnary_ret_5 = v_702;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 14u:
                {
                    v_703 = v_599 * y_3;
                    v_704 = v_703 + v_600;
                    v_705 = min(1.0f, v_704);
                    v_706 = max(0.0f, v_705);
                    ApplyUnary_ret_5 = v_706;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 15u:
                {
                    v_707 = precise::divide(y_3, 6.0f);
                    v_708 = v_707 + 0.5f;
                    v_709 = min(1.0f, v_708);
                    v_710 = max(0.0f, v_709);
                    v_711 = y_3 * v_710;
                    ApplyUnary_ret_5 = v_711;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 16u:
                {
                    v_712 = max(y_3, v_599);
                    v_713 = min(v_712, v_600);
                    ApplyUnary_ret_5 = v_713;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 17u:
                {
                    v_714 = y_3 >= 0.0f;
                    if (v_714) {
                        cond_19 = y_3;
                    } else {
                        v_715 = v_599 * y_3;
                        cond_19 = v_715;
                    }
                    ApplyUnary_ret_5 = cond_19;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                }
                if (ApplyUnary_returned_1) {
                    ApplyUnary_ret_6 = ApplyUnary_ret_5;
                    break;
                }
                ApplyUnary_ret_6 = y_3;
                break;
            }
            while (true) {
                while (true) {
                    v_716 = as_type<uint>(ApplyUnary_ret_6);
                    v_717 = v_716 >> 16u;
                    v_718 = v_717 & 32768u;
                    v_719 = v_716 & 2147483647u;
                    v_720 = v_719 > 2139095040u;
                    if (v_720) {
                        v_721 = v_718 | 32256u;
                        FloatToHalf_ret_1 = v_721;
                        break;
                    }
                    v_722 = v_719 >= 1199566848u;
                    if (v_722) {
                        v_723 = v_718 | 31744u;
                        FloatToHalf_ret_1 = v_723;
                        break;
                    }
                    v_724 = v_719 < 855638017u;
                    if (v_724) {
                        FloatToHalf_ret_1 = v_718;
                        break;
                    }
                    v_725 = v_719 >> 23u;
                    v_726 = v_725 < 113u;
                    if (v_726) {
                        v_727 = v_719 & 8388607u;
                        v_728 = v_727 | 8388608u;
                        v_729 = 126u - v_725;
                        v_730 = v_729 & 31u;
                        v_731 = v_728 >> ((v_730 & 31u));
                        v_732 = 1u << ((v_730 & 31u));
                        v_733 = v_732 - 1u;
                        v_734 = v_728 & v_733;
                        v_735 = v_729 - 1u;
                        v_736 = v_735 & 31u;
                        v_737 = 1u << ((v_736 & 31u));
                        v_738 = v_734 > v_737;
                        if (v_738) {
                            sc_17 = v_738;
                        } else {
                            v_739 = v_734 == v_737;
                            if (v_739) {
                                v_740 = v_731 & 1u;
                                v_741 = v_740 != 0u;
                                sc_18 = v_741;
                            } else {
                                sc_18 = v_739;
                            }
                            sc_17 = sc_18;
                        }
                        if (sc_17) {
                            v_742 = v_731 + 1u;
                            q_2 = v_742;
                        } else {
                            q_2 = v_731;
                        }
                        v_743 = v_718 | q_2;
                        FloatToHalf_ret_1 = v_743;
                        break;
                    }
                    v_744 = v_719 & 8388607u;
                    v_745 = v_725 - 112u;
                    v_746 = v_745 << 10u;
                    v_747 = v_744 >> 13u;
                    v_748 = v_746 | v_747;
                    v_749 = v_744 & 8191u;
                    v_750 = v_749 > 4096u;
                    if (v_750) {
                        sc_19 = v_750;
                    } else {
                        v_751 = v_749 == 4096u;
                        if (v_751) {
                            v_752 = v_748 & 1u;
                            v_753 = v_752 != 0u;
                            sc_20 = v_753;
                        } else {
                            sc_20 = v_751;
                        }
                        sc_19 = sc_20;
                    }
                    if (sc_19) {
                        v_754 = v_748 + 1u;
                        q_3 = v_754;
                    } else {
                        q_3 = v_748;
                    }
                    v_755 = v_718 | q_3;
                    FloatToHalf_ret_1 = v_755;
                    break;
                }
                break;
            }
            v_756 = cp.ooff;
            v_757 = v_756 + v_520;
            v_758 = v_757 & 1u;
            v_759 = v_758 * 16u;
            v_760 = v_757 >> 1u;
            v_761 = v_760 * 4u;
            v_762 = v_761 >> 2u;
            v_763 = v_759 & 31u;
            v_764 = 65535u << ((v_763 & 31u));
            v_765 = ~v_764;
            v_766 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_762]), v_765, memory_order_relaxed);
            v_767 = FloatToHalf_ret_1 & 65535u;
            v_768 = v_767 << ((v_763 & 31u));
            v_769 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_762]), v_768, memory_order_relaxed);
            ApplyUnary_ret_7 = ApplyUnary_ret_6;
        } else {
            ApplyUnary_ret_7 = ApplyUnary_ret_4;
        }
        v_770 = i_2 + 1u;
        ApplyUnary_ret_4 = ApplyUnary_ret_7;
        i_2 = v_770;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_771 = acc10;
    for (uint i25 = 0; i25 < 2; i25++) {
        for (uint j26 = 0; j26 < 2; j26++) {
            simdgroup_store(v_771.t[i25 * 2 + j26], &(Cs[v_201]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_8 = 0.0f;
    i_3 = 0u;
    while (true) {
        v_772 = i_3 < 8u;
        if (!(v_772)) {
            break;
        }
        v_773 = i_3 * 128u;
        v_774 = t + v_773;
        v_775 = v_774 / 256u;
        v_776 = v_774 % 256u;
        v_777 = v_776 % 16u;
        v_778 = v_776 / 16u;
        v_779 = v_10 * 64u;
        v_780 = v_775 / 2u;
        v_781 = v_780 * 32u;
        v_782 = v_779 + v_781;
        v_783 = v_782 + 16u;
        v_784 = v_783 + v_777;
        v_785 = v_11 * 64u;
        v_786 = v_775 % 2u;
        v_787 = v_786 * 32u;
        v_788 = v_785 + v_787;
        v_789 = v_788 + v_778;
        v_790 = cp.m;
        v_791 = v_784 < v_790;
        if (v_791) {
            v_792 = v_789 < v_20;
            sc_21 = v_792;
        } else {
            sc_21 = v_791;
        }
        if (sc_21) {
            v_793 = v_775 * 256u;
            v_794 = v_777 * 16u;
            v_795 = v_793 + v_794;
            v_796 = v_795 + v_778;
            v_797 = Cs[v_796];
            v_798 = v_784 / v_26;
            v_799 = v_784 % v_26;
            v_800 = v_8 * v_20;
            v_801 = v_800 + v_789;
            v_802 = v_798 * v_19;
            v_803 = v_802 + v_801;
            v_804 = v_803 * v_26;
            v_805 = v_804 + v_799;
            v_806 = cp.flags;
            v_807 = v_806 & 1u;
            v_808 = v_807 != 0u;
            if (v_808) {
                v_809 = cp.boff;
                v_810 = v_809 + v_801;
                while (true) {
                    break;
                }
                while (true) {
                    v_811 = v_810 >> 1u;
                    v_812 = v_811 * 4u;
                    v_813 = v_812 >> 2u;
                    v_814 = CB.data[v_813];
                    v_815 = v_810 & 1u;
                    v_816 = v_815 * 16u;
                    v_817 = v_816 & 31u;
                    v_818 = v_814 >> ((v_817 & 31u));
                    v_819 = v_818 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_820 = v_819 & 32768u;
                        v_821 = v_820 << 16u;
                        v_822 = v_819 >> 10u;
                        v_823 = v_822 & 31u;
                        v_824 = v_819 & 1023u;
                        v_825 = v_823 == 31u;
                        if (v_825) {
                            v_826 = v_821 | 2139095040u;
                            v_827 = v_824 << 13u;
                            v_828 = v_826 | v_827;
                            v_829 = as_type<float>(v_828);
                            HalfToFloat_ret_6 = v_829;
                            break;
                        }
                        v_830 = v_823 == 0u;
                        if (v_830) {
                            v_831 = v_824 == 0u;
                            if (v_831) {
                                v_832 = as_type<float>(v_821);
                                HalfToFloat_ret_6 = v_832;
                                break;
                            }
                            v_833 = float(v_824);
                            v_834 = v_833 * (5.9604645e-08f);
                            v_835 = as_type<uint>(v_834);
                            v_836 = v_835 | v_821;
                            v_837 = as_type<float>(v_836);
                            HalfToFloat_ret_6 = v_837;
                            break;
                        }
                        v_838 = v_823 + 112u;
                        v_839 = v_838 << 23u;
                        v_840 = v_821 | v_839;
                        v_841 = v_824 << 13u;
                        v_842 = v_840 | v_841;
                        v_843 = as_type<float>(v_842);
                        HalfToFloat_ret_6 = v_843;
                        break;
                    }
                    break;
                }
                v_844 = v_797 + HalfToFloat_ret_6;
                y_4 = v_844;
            } else {
                y_4 = v_797;
            }
            v_845 = v_806 & 2u;
            v_846 = v_845 != 0u;
            if (v_846) {
                v_847 = cp.roff;
                v_848 = v_847 + v_805;
                while (true) {
                    break;
                }
                while (true) {
                    v_849 = v_848 >> 1u;
                    v_850 = v_849 * 4u;
                    v_851 = v_850 >> 2u;
                    v_852 = CR.data[v_851];
                    v_853 = v_848 & 1u;
                    v_854 = v_853 * 16u;
                    v_855 = v_854 & 31u;
                    v_856 = v_852 >> ((v_855 & 31u));
                    v_857 = v_856 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_858 = v_857 & 32768u;
                        v_859 = v_858 << 16u;
                        v_860 = v_857 >> 10u;
                        v_861 = v_860 & 31u;
                        v_862 = v_857 & 1023u;
                        v_863 = v_861 == 31u;
                        if (v_863) {
                            v_864 = v_859 | 2139095040u;
                            v_865 = v_862 << 13u;
                            v_866 = v_864 | v_865;
                            v_867 = as_type<float>(v_866);
                            HalfToFloat_ret_7 = v_867;
                            break;
                        }
                        v_868 = v_861 == 0u;
                        if (v_868) {
                            v_869 = v_862 == 0u;
                            if (v_869) {
                                v_870 = as_type<float>(v_859);
                                HalfToFloat_ret_7 = v_870;
                                break;
                            }
                            v_871 = float(v_862);
                            v_872 = v_871 * (5.9604645e-08f);
                            v_873 = as_type<uint>(v_872);
                            v_874 = v_873 | v_859;
                            v_875 = as_type<float>(v_874);
                            HalfToFloat_ret_7 = v_875;
                            break;
                        }
                        v_876 = v_861 + 112u;
                        v_877 = v_876 << 23u;
                        v_878 = v_859 | v_877;
                        v_879 = v_862 << 13u;
                        v_880 = v_878 | v_879;
                        v_881 = as_type<float>(v_880);
                        HalfToFloat_ret_7 = v_881;
                        break;
                    }
                    break;
                }
                v_882 = y_4 + HalfToFloat_ret_7;
                y_5 = v_882;
            } else {
                y_5 = y_4;
            }
            v_883 = cp.act;
            v_884 = cp.p0;
            v_885 = cp.p1;
            while (true) {
                switch (v_883) {
                default:
                {
                    ApplyUnary_ret_9 = ApplyUnary_ret_8;
                    ApplyUnary_returned_2 = false;
                    break;
                }
                case 1u:
                {
                    v_886 = as_type<uint>(y_5);
                    v_887 = v_886 ^ 2147483648u;
                    v_888 = as_type<float>(v_887);
                    ApplyUnary_ret_9 = v_888;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 2u:
                {
                    v_889 = as_type<uint>(y_5);
                    v_890 = v_889 & 2147483647u;
                    v_891 = as_type<float>(v_890);
                    ApplyUnary_ret_9 = v_891;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 3u:
                {
                    v_892 = sqrt(y_5);
                    ApplyUnary_ret_9 = v_892;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 4u:
                {
                    v_893 = 1.0f / y_5;
                    ApplyUnary_ret_9 = v_893;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 5u:
                {
                    v_894 = exp(y_5);
                    ApplyUnary_ret_9 = v_894;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 6u:
                {
                    v_895 = log(y_5);
                    ApplyUnary_ret_9 = v_895;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 7u:
                {
                    v_896 = abs(y_5);
                    v_897 = min(v_896, 20.0f);
                    v_898 = ((-2.0f)) * v_897;
                    v_899 = exp(v_898);
                    v_900 = 1.0f - v_899;
                    v_901 = 1.0f + v_899;
                    v_902 = v_900 / v_901;
                    v_903 = y_5 < 0.0f;
                    if (v_903) {
                        v_904 = -v_902;
                        cond_20 = v_904;
                    } else {
                        v_905 = as_type<uint>(y_5);
                        v_906 = v_905 & 2139095040u;
                        v_907 = v_906 == 2139095040u;
                        if (v_907) {
                            v_908 = v_905 & 8388607u;
                            v_909 = v_908 != 0u;
                            sc_22 = v_909;
                        } else {
                            sc_22 = v_907;
                        }
                        if (sc_22) {
                            cond_21 = y_5;
                        } else {
                            cond_21 = v_902;
                        }
                        cond_20 = cond_21;
                    }
                    ApplyUnary_ret_9 = cond_20;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_910 = abs(y_5);
                        v_911 = v_910 >= 3.9f;
                        if (v_911) {
                            v_912 = y_5 < 0.0f;
                            if (v_912) {
                                cond_22 = (-1.0f);
                            } else {
                                cond_22 = 1.0f;
                            }
                            ErfF_ret_4 = cond_22;
                            break;
                        }
                        v_913 = v_910 * v_910;
                        v_914 = 2.0f * v_913;
                        t_9 = v_910;
                        s_8 = v_910;
                        n_4 = 0u;
                        while (true) {
                            v_915 = n_4 < 80u;
                            if (!(v_915)) {
                                s_9 = s_8;
                                break;
                            }
                            v_916 = t_9 * v_914;
                            t_10 = n_4;
                            v_917 = kErfInv[t_10];
                            v_918 = v_916 * v_917;
                            v_919 = s_8 + v_918;
                            v_920 = v_919 * (1e-08f);
                            v_921 = v_918 < v_920;
                            if (v_921) {
                                s_9 = v_919;
                                break;
                            }
                            v_922 = n_4 + 1u;
                            t_9 = v_918;
                            s_8 = v_919;
                            n_4 = v_922;
                        }
                        v_923 = -v_913;
                        v_924 = exp(v_923);
                        v_925 = 1.1283792f * v_924;
                        v_926 = v_925 * s_9;
                        v_927 = y_5 < 0.0f;
                        if (v_927) {
                            v_928 = -v_926;
                            cond_23 = v_928;
                        } else {
                            cond_23 = v_926;
                        }
                        ErfF_ret_4 = cond_23;
                        break;
                    }
                    ApplyUnary_ret_9 = ErfF_ret_4;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 9u:
                {
                    v_929 = -y_5;
                    v_930 = exp(v_929);
                    v_931 = 1.0f + v_930;
                    v_932 = 1.0f / v_931;
                    ApplyUnary_ret_9 = v_932;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 10u:
                {
                    v_933 = as_type<uint>(y_5);
                    v_934 = v_933 & 2139095040u;
                    v_935 = v_934 == 2139095040u;
                    if (v_935) {
                        v_936 = v_933 & 8388607u;
                        v_937 = v_936 != 0u;
                        sc_23 = v_937;
                    } else {
                        sc_23 = v_935;
                    }
                    if (sc_23) {
                        cond_24 = y_5;
                    } else {
                        v_938 = max(y_5, 0.0f);
                        cond_24 = v_938;
                    }
                    ApplyUnary_ret_9 = cond_24;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 11u:
                {
                    v_939 = y_5 * 0.70710677f;
                    while (true) {
                        v_940 = abs(v_939);
                        v_941 = v_940 >= 3.9f;
                        if (v_941) {
                            v_942 = v_939 < 0.0f;
                            if (v_942) {
                                cond_25 = (-1.0f);
                            } else {
                                cond_25 = 1.0f;
                            }
                            ErfF_ret_5 = cond_25;
                            break;
                        }
                        v_943 = v_940 * v_940;
                        v_944 = 2.0f * v_943;
                        t_11 = v_940;
                        s_10 = v_940;
                        n_5 = 0u;
                        while (true) {
                            v_945 = n_5 < 80u;
                            if (!(v_945)) {
                                s_11 = s_10;
                                break;
                            }
                            v_946 = t_11 * v_944;
                            t_12 = n_5;
                            v_947 = kErfInv[t_12];
                            v_948 = v_946 * v_947;
                            v_949 = s_10 + v_948;
                            v_950 = v_949 * (1e-08f);
                            v_951 = v_948 < v_950;
                            if (v_951) {
                                s_11 = v_949;
                                break;
                            }
                            v_952 = n_5 + 1u;
                            t_11 = v_948;
                            s_10 = v_949;
                            n_5 = v_952;
                        }
                        v_953 = -v_943;
                        v_954 = exp(v_953);
                        v_955 = 1.1283792f * v_954;
                        v_956 = v_955 * s_11;
                        v_957 = v_939 < 0.0f;
                        if (v_957) {
                            v_958 = -v_956;
                            cond_26 = v_958;
                        } else {
                            cond_26 = v_956;
                        }
                        ErfF_ret_5 = cond_26;
                        break;
                    }
                    v_959 = 1.0f + ErfF_ret_5;
                    v_960 = y_5 * 0.5f;
                    v_961 = v_960 * v_959;
                    ApplyUnary_ret_9 = v_961;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 12u:
                {
                    v_962 = y_5 * y_5;
                    v_963 = v_962 * y_5;
                    v_964 = 0.044715f * v_963;
                    v_965 = y_5 + v_964;
                    v_966 = 0.7978846f * v_965;
                    v_967 = abs(v_966);
                    v_968 = min(v_967, 20.0f);
                    v_969 = ((-2.0f)) * v_968;
                    v_970 = exp(v_969);
                    v_971 = 1.0f - v_970;
                    v_972 = 1.0f + v_970;
                    v_973 = v_971 / v_972;
                    v_974 = v_966 < 0.0f;
                    if (v_974) {
                        v_975 = -v_973;
                        cond_27 = v_975;
                    } else {
                        v_976 = as_type<uint>(v_966);
                        v_977 = v_976 & 2139095040u;
                        v_978 = v_977 == 2139095040u;
                        if (v_978) {
                            v_979 = v_976 & 8388607u;
                            v_980 = v_979 != 0u;
                            sc_24 = v_980;
                        } else {
                            sc_24 = v_978;
                        }
                        if (sc_24) {
                            cond_28 = v_966;
                        } else {
                            cond_28 = v_973;
                        }
                        cond_27 = cond_28;
                    }
                    v_981 = 1.0f + cond_27;
                    v_982 = 0.5f * y_5;
                    v_983 = v_982 * v_981;
                    ApplyUnary_ret_9 = v_983;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 13u:
                {
                    v_984 = -y_5;
                    v_985 = exp(v_984);
                    v_986 = 1.0f + v_985;
                    v_987 = y_5 / v_986;
                    ApplyUnary_ret_9 = v_987;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 14u:
                {
                    v_988 = v_884 * y_5;
                    v_989 = v_988 + v_885;
                    v_990 = min(1.0f, v_989);
                    v_991 = max(0.0f, v_990);
                    ApplyUnary_ret_9 = v_991;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 15u:
                {
                    v_992 = precise::divide(y_5, 6.0f);
                    v_993 = v_992 + 0.5f;
                    v_994 = min(1.0f, v_993);
                    v_995 = max(0.0f, v_994);
                    v_996 = y_5 * v_995;
                    ApplyUnary_ret_9 = v_996;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 16u:
                {
                    v_997 = max(y_5, v_884);
                    v_998 = min(v_997, v_885);
                    ApplyUnary_ret_9 = v_998;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 17u:
                {
                    v_999 = y_5 >= 0.0f;
                    if (v_999) {
                        cond_29 = y_5;
                    } else {
                        v_1000 = v_884 * y_5;
                        cond_29 = v_1000;
                    }
                    ApplyUnary_ret_9 = cond_29;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                }
                if (ApplyUnary_returned_2) {
                    ApplyUnary_ret_10 = ApplyUnary_ret_9;
                    break;
                }
                ApplyUnary_ret_10 = y_5;
                break;
            }
            while (true) {
                while (true) {
                    v_1001 = as_type<uint>(ApplyUnary_ret_10);
                    v_1002 = v_1001 >> 16u;
                    v_1003 = v_1002 & 32768u;
                    v_1004 = v_1001 & 2147483647u;
                    v_1005 = v_1004 > 2139095040u;
                    if (v_1005) {
                        v_1006 = v_1003 | 32256u;
                        FloatToHalf_ret_2 = v_1006;
                        break;
                    }
                    v_1007 = v_1004 >= 1199566848u;
                    if (v_1007) {
                        v_1008 = v_1003 | 31744u;
                        FloatToHalf_ret_2 = v_1008;
                        break;
                    }
                    v_1009 = v_1004 < 855638017u;
                    if (v_1009) {
                        FloatToHalf_ret_2 = v_1003;
                        break;
                    }
                    v_1010 = v_1004 >> 23u;
                    v_1011 = v_1010 < 113u;
                    if (v_1011) {
                        v_1012 = v_1004 & 8388607u;
                        v_1013 = v_1012 | 8388608u;
                        v_1014 = 126u - v_1010;
                        v_1015 = v_1014 & 31u;
                        v_1016 = v_1013 >> ((v_1015 & 31u));
                        v_1017 = 1u << ((v_1015 & 31u));
                        v_1018 = v_1017 - 1u;
                        v_1019 = v_1013 & v_1018;
                        v_1020 = v_1014 - 1u;
                        v_1021 = v_1020 & 31u;
                        v_1022 = 1u << ((v_1021 & 31u));
                        v_1023 = v_1019 > v_1022;
                        if (v_1023) {
                            sc_25 = v_1023;
                        } else {
                            v_1024 = v_1019 == v_1022;
                            if (v_1024) {
                                v_1025 = v_1016 & 1u;
                                v_1026 = v_1025 != 0u;
                                sc_26 = v_1026;
                            } else {
                                sc_26 = v_1024;
                            }
                            sc_25 = sc_26;
                        }
                        if (sc_25) {
                            v_1027 = v_1016 + 1u;
                            q_4 = v_1027;
                        } else {
                            q_4 = v_1016;
                        }
                        v_1028 = v_1003 | q_4;
                        FloatToHalf_ret_2 = v_1028;
                        break;
                    }
                    v_1029 = v_1004 & 8388607u;
                    v_1030 = v_1010 - 112u;
                    v_1031 = v_1030 << 10u;
                    v_1032 = v_1029 >> 13u;
                    v_1033 = v_1031 | v_1032;
                    v_1034 = v_1029 & 8191u;
                    v_1035 = v_1034 > 4096u;
                    if (v_1035) {
                        sc_27 = v_1035;
                    } else {
                        v_1036 = v_1034 == 4096u;
                        if (v_1036) {
                            v_1037 = v_1033 & 1u;
                            v_1038 = v_1037 != 0u;
                            sc_28 = v_1038;
                        } else {
                            sc_28 = v_1036;
                        }
                        sc_27 = sc_28;
                    }
                    if (sc_27) {
                        v_1039 = v_1033 + 1u;
                        q_5 = v_1039;
                    } else {
                        q_5 = v_1033;
                    }
                    v_1040 = v_1003 | q_5;
                    FloatToHalf_ret_2 = v_1040;
                    break;
                }
                break;
            }
            v_1041 = cp.ooff;
            v_1042 = v_1041 + v_805;
            v_1043 = v_1042 & 1u;
            v_1044 = v_1043 * 16u;
            v_1045 = v_1042 >> 1u;
            v_1046 = v_1045 * 4u;
            v_1047 = v_1046 >> 2u;
            v_1048 = v_1044 & 31u;
            v_1049 = 65535u << ((v_1048 & 31u));
            v_1050 = ~v_1049;
            v_1051 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_1047]), v_1050, memory_order_relaxed);
            v_1052 = FloatToHalf_ret_2 & 65535u;
            v_1053 = v_1052 << ((v_1048 & 31u));
            v_1054 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_1047]), v_1053, memory_order_relaxed);
            ApplyUnary_ret_11 = ApplyUnary_ret_10;
        } else {
            ApplyUnary_ret_11 = ApplyUnary_ret_8;
        }
        v_1055 = i_3 + 1u;
        ApplyUnary_ret_8 = ApplyUnary_ret_11;
        i_3 = v_1055;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_1056 = acc11;
    for (uint i27 = 0; i27 < 2; i27++) {
        for (uint j28 = 0; j28 < 2; j28++) {
            simdgroup_store(v_1056.t[i27 * 2 + j28], &(Cs[v_201]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_12 = 0.0f;
    i_4 = 0u;
    while (true) {
        v_1057 = i_4 < 8u;
        if (!(v_1057)) {
            break;
        }
        v_1058 = i_4 * 128u;
        v_1059 = t + v_1058;
        v_1060 = v_1059 / 256u;
        v_1061 = v_1059 % 256u;
        v_1062 = v_1061 % 16u;
        v_1063 = v_1061 / 16u;
        v_1064 = v_10 * 64u;
        v_1065 = v_1060 / 2u;
        v_1066 = v_1065 * 32u;
        v_1067 = v_1064 + v_1066;
        v_1068 = v_1067 + 16u;
        v_1069 = v_1068 + v_1062;
        v_1070 = v_11 * 64u;
        v_1071 = v_1060 % 2u;
        v_1072 = v_1071 * 32u;
        v_1073 = v_1070 + v_1072;
        v_1074 = v_1073 + 16u;
        v_1075 = v_1074 + v_1063;
        v_1076 = cp.m;
        v_1077 = v_1069 < v_1076;
        if (v_1077) {
            v_1078 = v_1075 < v_20;
            sc_29 = v_1078;
        } else {
            sc_29 = v_1077;
        }
        if (sc_29) {
            v_1079 = v_1060 * 256u;
            v_1080 = v_1062 * 16u;
            v_1081 = v_1079 + v_1080;
            v_1082 = v_1081 + v_1063;
            v_1083 = Cs[v_1082];
            v_1084 = v_1069 / v_26;
            v_1085 = v_1069 % v_26;
            v_1086 = v_8 * v_20;
            v_1087 = v_1086 + v_1075;
            v_1088 = v_1084 * v_19;
            v_1089 = v_1088 + v_1087;
            v_1090 = v_1089 * v_26;
            v_1091 = v_1090 + v_1085;
            v_1092 = cp.flags;
            v_1093 = v_1092 & 1u;
            v_1094 = v_1093 != 0u;
            if (v_1094) {
                v_1095 = cp.boff;
                v_1096 = v_1095 + v_1087;
                while (true) {
                    break;
                }
                while (true) {
                    v_1097 = v_1096 >> 1u;
                    v_1098 = v_1097 * 4u;
                    v_1099 = v_1098 >> 2u;
                    v_1100 = CB.data[v_1099];
                    v_1101 = v_1096 & 1u;
                    v_1102 = v_1101 * 16u;
                    v_1103 = v_1102 & 31u;
                    v_1104 = v_1100 >> ((v_1103 & 31u));
                    v_1105 = v_1104 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_1106 = v_1105 & 32768u;
                        v_1107 = v_1106 << 16u;
                        v_1108 = v_1105 >> 10u;
                        v_1109 = v_1108 & 31u;
                        v_1110 = v_1105 & 1023u;
                        v_1111 = v_1109 == 31u;
                        if (v_1111) {
                            v_1112 = v_1107 | 2139095040u;
                            v_1113 = v_1110 << 13u;
                            v_1114 = v_1112 | v_1113;
                            v_1115 = as_type<float>(v_1114);
                            HalfToFloat_ret_8 = v_1115;
                            break;
                        }
                        v_1116 = v_1109 == 0u;
                        if (v_1116) {
                            v_1117 = v_1110 == 0u;
                            if (v_1117) {
                                v_1118 = as_type<float>(v_1107);
                                HalfToFloat_ret_8 = v_1118;
                                break;
                            }
                            v_1119 = float(v_1110);
                            v_1120 = v_1119 * (5.9604645e-08f);
                            v_1121 = as_type<uint>(v_1120);
                            v_1122 = v_1121 | v_1107;
                            v_1123 = as_type<float>(v_1122);
                            HalfToFloat_ret_8 = v_1123;
                            break;
                        }
                        v_1124 = v_1109 + 112u;
                        v_1125 = v_1124 << 23u;
                        v_1126 = v_1107 | v_1125;
                        v_1127 = v_1110 << 13u;
                        v_1128 = v_1126 | v_1127;
                        v_1129 = as_type<float>(v_1128);
                        HalfToFloat_ret_8 = v_1129;
                        break;
                    }
                    break;
                }
                v_1130 = v_1083 + HalfToFloat_ret_8;
                y_6 = v_1130;
            } else {
                y_6 = v_1083;
            }
            v_1131 = v_1092 & 2u;
            v_1132 = v_1131 != 0u;
            if (v_1132) {
                v_1133 = cp.roff;
                v_1134 = v_1133 + v_1091;
                while (true) {
                    break;
                }
                while (true) {
                    v_1135 = v_1134 >> 1u;
                    v_1136 = v_1135 * 4u;
                    v_1137 = v_1136 >> 2u;
                    v_1138 = CR.data[v_1137];
                    v_1139 = v_1134 & 1u;
                    v_1140 = v_1139 * 16u;
                    v_1141 = v_1140 & 31u;
                    v_1142 = v_1138 >> ((v_1141 & 31u));
                    v_1143 = v_1142 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_1144 = v_1143 & 32768u;
                        v_1145 = v_1144 << 16u;
                        v_1146 = v_1143 >> 10u;
                        v_1147 = v_1146 & 31u;
                        v_1148 = v_1143 & 1023u;
                        v_1149 = v_1147 == 31u;
                        if (v_1149) {
                            v_1150 = v_1145 | 2139095040u;
                            v_1151 = v_1148 << 13u;
                            v_1152 = v_1150 | v_1151;
                            v_1153 = as_type<float>(v_1152);
                            HalfToFloat_ret_9 = v_1153;
                            break;
                        }
                        v_1154 = v_1147 == 0u;
                        if (v_1154) {
                            v_1155 = v_1148 == 0u;
                            if (v_1155) {
                                v_1156 = as_type<float>(v_1145);
                                HalfToFloat_ret_9 = v_1156;
                                break;
                            }
                            v_1157 = float(v_1148);
                            v_1158 = v_1157 * (5.9604645e-08f);
                            v_1159 = as_type<uint>(v_1158);
                            v_1160 = v_1159 | v_1145;
                            v_1161 = as_type<float>(v_1160);
                            HalfToFloat_ret_9 = v_1161;
                            break;
                        }
                        v_1162 = v_1147 + 112u;
                        v_1163 = v_1162 << 23u;
                        v_1164 = v_1145 | v_1163;
                        v_1165 = v_1148 << 13u;
                        v_1166 = v_1164 | v_1165;
                        v_1167 = as_type<float>(v_1166);
                        HalfToFloat_ret_9 = v_1167;
                        break;
                    }
                    break;
                }
                v_1168 = y_6 + HalfToFloat_ret_9;
                y_7 = v_1168;
            } else {
                y_7 = y_6;
            }
            v_1169 = cp.act;
            v_1170 = cp.p0;
            v_1171 = cp.p1;
            while (true) {
                switch (v_1169) {
                default:
                {
                    ApplyUnary_ret_13 = ApplyUnary_ret_12;
                    ApplyUnary_returned_3 = false;
                    break;
                }
                case 1u:
                {
                    v_1172 = as_type<uint>(y_7);
                    v_1173 = v_1172 ^ 2147483648u;
                    v_1174 = as_type<float>(v_1173);
                    ApplyUnary_ret_13 = v_1174;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 2u:
                {
                    v_1175 = as_type<uint>(y_7);
                    v_1176 = v_1175 & 2147483647u;
                    v_1177 = as_type<float>(v_1176);
                    ApplyUnary_ret_13 = v_1177;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 3u:
                {
                    v_1178 = sqrt(y_7);
                    ApplyUnary_ret_13 = v_1178;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 4u:
                {
                    v_1179 = 1.0f / y_7;
                    ApplyUnary_ret_13 = v_1179;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 5u:
                {
                    v_1180 = exp(y_7);
                    ApplyUnary_ret_13 = v_1180;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 6u:
                {
                    v_1181 = log(y_7);
                    ApplyUnary_ret_13 = v_1181;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 7u:
                {
                    v_1182 = abs(y_7);
                    v_1183 = min(v_1182, 20.0f);
                    v_1184 = ((-2.0f)) * v_1183;
                    v_1185 = exp(v_1184);
                    v_1186 = 1.0f - v_1185;
                    v_1187 = 1.0f + v_1185;
                    v_1188 = v_1186 / v_1187;
                    v_1189 = y_7 < 0.0f;
                    if (v_1189) {
                        v_1190 = -v_1188;
                        cond_30 = v_1190;
                    } else {
                        v_1191 = as_type<uint>(y_7);
                        v_1192 = v_1191 & 2139095040u;
                        v_1193 = v_1192 == 2139095040u;
                        if (v_1193) {
                            v_1194 = v_1191 & 8388607u;
                            v_1195 = v_1194 != 0u;
                            sc_30 = v_1195;
                        } else {
                            sc_30 = v_1193;
                        }
                        if (sc_30) {
                            cond_31 = y_7;
                        } else {
                            cond_31 = v_1188;
                        }
                        cond_30 = cond_31;
                    }
                    ApplyUnary_ret_13 = cond_30;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_1196 = abs(y_7);
                        v_1197 = v_1196 >= 3.9f;
                        if (v_1197) {
                            v_1198 = y_7 < 0.0f;
                            if (v_1198) {
                                cond_32 = (-1.0f);
                            } else {
                                cond_32 = 1.0f;
                            }
                            ErfF_ret_6 = cond_32;
                            break;
                        }
                        v_1199 = v_1196 * v_1196;
                        v_1200 = 2.0f * v_1199;
                        t_13 = v_1196;
                        s_12 = v_1196;
                        n_6 = 0u;
                        while (true) {
                            v_1201 = n_6 < 80u;
                            if (!(v_1201)) {
                                s_13 = s_12;
                                break;
                            }
                            v_1202 = t_13 * v_1200;
                            t_14 = n_6;
                            v_1203 = kErfInv[t_14];
                            v_1204 = v_1202 * v_1203;
                            v_1205 = s_12 + v_1204;
                            v_1206 = v_1205 * (1e-08f);
                            v_1207 = v_1204 < v_1206;
                            if (v_1207) {
                                s_13 = v_1205;
                                break;
                            }
                            v_1208 = n_6 + 1u;
                            t_13 = v_1204;
                            s_12 = v_1205;
                            n_6 = v_1208;
                        }
                        v_1209 = -v_1199;
                        v_1210 = exp(v_1209);
                        v_1211 = 1.1283792f * v_1210;
                        v_1212 = v_1211 * s_13;
                        v_1213 = y_7 < 0.0f;
                        if (v_1213) {
                            v_1214 = -v_1212;
                            cond_33 = v_1214;
                        } else {
                            cond_33 = v_1212;
                        }
                        ErfF_ret_6 = cond_33;
                        break;
                    }
                    ApplyUnary_ret_13 = ErfF_ret_6;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 9u:
                {
                    v_1215 = -y_7;
                    v_1216 = exp(v_1215);
                    v_1217 = 1.0f + v_1216;
                    v_1218 = 1.0f / v_1217;
                    ApplyUnary_ret_13 = v_1218;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 10u:
                {
                    v_1219 = as_type<uint>(y_7);
                    v_1220 = v_1219 & 2139095040u;
                    v_1221 = v_1220 == 2139095040u;
                    if (v_1221) {
                        v_1222 = v_1219 & 8388607u;
                        v_1223 = v_1222 != 0u;
                        sc_31 = v_1223;
                    } else {
                        sc_31 = v_1221;
                    }
                    if (sc_31) {
                        cond_34 = y_7;
                    } else {
                        v_1224 = max(y_7, 0.0f);
                        cond_34 = v_1224;
                    }
                    ApplyUnary_ret_13 = cond_34;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 11u:
                {
                    v_1225 = y_7 * 0.70710677f;
                    while (true) {
                        v_1226 = abs(v_1225);
                        v_1227 = v_1226 >= 3.9f;
                        if (v_1227) {
                            v_1228 = v_1225 < 0.0f;
                            if (v_1228) {
                                cond_35 = (-1.0f);
                            } else {
                                cond_35 = 1.0f;
                            }
                            ErfF_ret_7 = cond_35;
                            break;
                        }
                        v_1229 = v_1226 * v_1226;
                        v_1230 = 2.0f * v_1229;
                        t_15 = v_1226;
                        s_14 = v_1226;
                        n_7 = 0u;
                        while (true) {
                            v_1231 = n_7 < 80u;
                            if (!(v_1231)) {
                                s_15 = s_14;
                                break;
                            }
                            v_1232 = t_15 * v_1230;
                            t_16 = n_7;
                            v_1233 = kErfInv[t_16];
                            v_1234 = v_1232 * v_1233;
                            v_1235 = s_14 + v_1234;
                            v_1236 = v_1235 * (1e-08f);
                            v_1237 = v_1234 < v_1236;
                            if (v_1237) {
                                s_15 = v_1235;
                                break;
                            }
                            v_1238 = n_7 + 1u;
                            t_15 = v_1234;
                            s_14 = v_1235;
                            n_7 = v_1238;
                        }
                        v_1239 = -v_1229;
                        v_1240 = exp(v_1239);
                        v_1241 = 1.1283792f * v_1240;
                        v_1242 = v_1241 * s_15;
                        v_1243 = v_1225 < 0.0f;
                        if (v_1243) {
                            v_1244 = -v_1242;
                            cond_36 = v_1244;
                        } else {
                            cond_36 = v_1242;
                        }
                        ErfF_ret_7 = cond_36;
                        break;
                    }
                    v_1245 = 1.0f + ErfF_ret_7;
                    v_1246 = y_7 * 0.5f;
                    v_1247 = v_1246 * v_1245;
                    ApplyUnary_ret_13 = v_1247;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 12u:
                {
                    v_1248 = y_7 * y_7;
                    v_1249 = v_1248 * y_7;
                    v_1250 = 0.044715f * v_1249;
                    v_1251 = y_7 + v_1250;
                    v_1252 = 0.7978846f * v_1251;
                    v_1253 = abs(v_1252);
                    v_1254 = min(v_1253, 20.0f);
                    v_1255 = ((-2.0f)) * v_1254;
                    v_1256 = exp(v_1255);
                    v_1257 = 1.0f - v_1256;
                    v_1258 = 1.0f + v_1256;
                    v_1259 = v_1257 / v_1258;
                    v_1260 = v_1252 < 0.0f;
                    if (v_1260) {
                        v_1261 = -v_1259;
                        cond_37 = v_1261;
                    } else {
                        v_1262 = as_type<uint>(v_1252);
                        v_1263 = v_1262 & 2139095040u;
                        v_1264 = v_1263 == 2139095040u;
                        if (v_1264) {
                            v_1265 = v_1262 & 8388607u;
                            v_1266 = v_1265 != 0u;
                            sc_32 = v_1266;
                        } else {
                            sc_32 = v_1264;
                        }
                        if (sc_32) {
                            cond_38 = v_1252;
                        } else {
                            cond_38 = v_1259;
                        }
                        cond_37 = cond_38;
                    }
                    v_1267 = 1.0f + cond_37;
                    v_1268 = 0.5f * y_7;
                    v_1269 = v_1268 * v_1267;
                    ApplyUnary_ret_13 = v_1269;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 13u:
                {
                    v_1270 = -y_7;
                    v_1271 = exp(v_1270);
                    v_1272 = 1.0f + v_1271;
                    v_1273 = y_7 / v_1272;
                    ApplyUnary_ret_13 = v_1273;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 14u:
                {
                    v_1274 = v_1170 * y_7;
                    v_1275 = v_1274 + v_1171;
                    v_1276 = min(1.0f, v_1275);
                    v_1277 = max(0.0f, v_1276);
                    ApplyUnary_ret_13 = v_1277;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 15u:
                {
                    v_1278 = precise::divide(y_7, 6.0f);
                    v_1279 = v_1278 + 0.5f;
                    v_1280 = min(1.0f, v_1279);
                    v_1281 = max(0.0f, v_1280);
                    v_1282 = y_7 * v_1281;
                    ApplyUnary_ret_13 = v_1282;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 16u:
                {
                    v_1283 = max(y_7, v_1170);
                    v_1284 = min(v_1283, v_1171);
                    ApplyUnary_ret_13 = v_1284;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 17u:
                {
                    v_1285 = y_7 >= 0.0f;
                    if (v_1285) {
                        cond_39 = y_7;
                    } else {
                        v_1286 = v_1170 * y_7;
                        cond_39 = v_1286;
                    }
                    ApplyUnary_ret_13 = cond_39;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                }
                if (ApplyUnary_returned_3) {
                    ApplyUnary_ret_14 = ApplyUnary_ret_13;
                    break;
                }
                ApplyUnary_ret_14 = y_7;
                break;
            }
            while (true) {
                while (true) {
                    v_1287 = as_type<uint>(ApplyUnary_ret_14);
                    v_1288 = v_1287 >> 16u;
                    v_1289 = v_1288 & 32768u;
                    v_1290 = v_1287 & 2147483647u;
                    v_1291 = v_1290 > 2139095040u;
                    if (v_1291) {
                        v_1292 = v_1289 | 32256u;
                        FloatToHalf_ret_3 = v_1292;
                        break;
                    }
                    v_1293 = v_1290 >= 1199566848u;
                    if (v_1293) {
                        v_1294 = v_1289 | 31744u;
                        FloatToHalf_ret_3 = v_1294;
                        break;
                    }
                    v_1295 = v_1290 < 855638017u;
                    if (v_1295) {
                        FloatToHalf_ret_3 = v_1289;
                        break;
                    }
                    v_1296 = v_1290 >> 23u;
                    v_1297 = v_1296 < 113u;
                    if (v_1297) {
                        v_1298 = v_1290 & 8388607u;
                        v_1299 = v_1298 | 8388608u;
                        v_1300 = 126u - v_1296;
                        v_1301 = v_1300 & 31u;
                        v_1302 = v_1299 >> ((v_1301 & 31u));
                        v_1303 = 1u << ((v_1301 & 31u));
                        v_1304 = v_1303 - 1u;
                        v_1305 = v_1299 & v_1304;
                        v_1306 = v_1300 - 1u;
                        v_1307 = v_1306 & 31u;
                        v_1308 = 1u << ((v_1307 & 31u));
                        v_1309 = v_1305 > v_1308;
                        if (v_1309) {
                            sc_33 = v_1309;
                        } else {
                            v_1310 = v_1305 == v_1308;
                            if (v_1310) {
                                v_1311 = v_1302 & 1u;
                                v_1312 = v_1311 != 0u;
                                sc_34 = v_1312;
                            } else {
                                sc_34 = v_1310;
                            }
                            sc_33 = sc_34;
                        }
                        if (sc_33) {
                            v_1313 = v_1302 + 1u;
                            q_6 = v_1313;
                        } else {
                            q_6 = v_1302;
                        }
                        v_1314 = v_1289 | q_6;
                        FloatToHalf_ret_3 = v_1314;
                        break;
                    }
                    v_1315 = v_1290 & 8388607u;
                    v_1316 = v_1296 - 112u;
                    v_1317 = v_1316 << 10u;
                    v_1318 = v_1315 >> 13u;
                    v_1319 = v_1317 | v_1318;
                    v_1320 = v_1315 & 8191u;
                    v_1321 = v_1320 > 4096u;
                    if (v_1321) {
                        sc_35 = v_1321;
                    } else {
                        v_1322 = v_1320 == 4096u;
                        if (v_1322) {
                            v_1323 = v_1319 & 1u;
                            v_1324 = v_1323 != 0u;
                            sc_36 = v_1324;
                        } else {
                            sc_36 = v_1322;
                        }
                        sc_35 = sc_36;
                    }
                    if (sc_35) {
                        v_1325 = v_1319 + 1u;
                        q_7 = v_1325;
                    } else {
                        q_7 = v_1319;
                    }
                    v_1326 = v_1289 | q_7;
                    FloatToHalf_ret_3 = v_1326;
                    break;
                }
                break;
            }
            v_1327 = cp.ooff;
            v_1328 = v_1327 + v_1091;
            v_1329 = v_1328 & 1u;
            v_1330 = v_1329 * 16u;
            v_1331 = v_1328 >> 1u;
            v_1332 = v_1331 * 4u;
            v_1333 = v_1332 >> 2u;
            v_1334 = v_1330 & 31u;
            v_1335 = 65535u << ((v_1334 & 31u));
            v_1336 = ~v_1335;
            v_1337 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_1333]), v_1336, memory_order_relaxed);
            v_1338 = FloatToHalf_ret_3 & 65535u;
            v_1339 = v_1338 << ((v_1334 & 31u));
            v_1340 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_1333]), v_1339, memory_order_relaxed);
            ApplyUnary_ret_15 = ApplyUnary_ret_14;
        } else {
            ApplyUnary_ret_15 = ApplyUnary_ret_12;
        }
        v_1341 = i_4 + 1u;
        ApplyUnary_ret_12 = ApplyUnary_ret_15;
        i_4 = v_1341;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    return;
}

kernel void ConvCoopF16(
    constant ConvCoopParams_mem& cp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CW [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& CB [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& CR [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(5)]],
    uint3 ConvCoopF16_gid_in [[threadgroup_position_in_grid]],
    uint3 ConvCoopF16_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<half, 1280> As;
    threadgroup array<half, 1088> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 ConvCoopF16_gid = uint3(ConvCoopF16_gid_in);
    thread uint3 ConvCoopF16_tid = uint3(ConvCoopF16_tid_in);
    array<float, 80> v_1342;
    uint3 v_1343;
    uint3 v_1344;
    uint v_1345;
    v_1342 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1342;
    v_1343 = ConvCoopF16_gid;
    v_1344 = ConvCoopF16_tid;
    v_1345 = v_1344.x;
    ConvCoopMain(v_1343, v_1345, kErfInv, cp, CX, CW, CB, CR, CO, As, Bs, Cs);
    return;
}

