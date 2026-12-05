// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct GemmParams_mem {
    uint ty;
    uint m;
    uint n;
    uint k;
    uint batch;
    uint flags;
    float alpha;
    float beta;
    uint lda;
    uint ldb;
    uint ldc;
    uint oa;
    uint ob;
    uint oc;
    uint sa;
    uint sb;
    uint sc;
    uint hasBias;
    uint biasOff;
    uint biasRow;
    uint act;
    float p0;
    float p1;
    uint gridX;
    uint tilesM;
    uint tilesN;
    uint pad0;
    uint pad1;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};
struct CoopMatrix_float_16x16_Acc {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_float_16x16_A {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_float_16x16_B {
    simdgroup_matrix<float, 8, 8> t[4];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(GemmParams_mem) == 112, "GemmParams_mem size");
static_assert(__builtin_offsetof(GemmParams_mem, ty) == 0, "GemmParams_mem.ty offset");
static_assert(__builtin_offsetof(GemmParams_mem, m) == 4, "GemmParams_mem.m offset");
static_assert(__builtin_offsetof(GemmParams_mem, n) == 8, "GemmParams_mem.n offset");
static_assert(__builtin_offsetof(GemmParams_mem, k) == 12, "GemmParams_mem.k offset");
static_assert(__builtin_offsetof(GemmParams_mem, batch) == 16, "GemmParams_mem.batch offset");
static_assert(__builtin_offsetof(GemmParams_mem, flags) == 20, "GemmParams_mem.flags offset");
static_assert(__builtin_offsetof(GemmParams_mem, alpha) == 24, "GemmParams_mem.alpha offset");
static_assert(__builtin_offsetof(GemmParams_mem, beta) == 28, "GemmParams_mem.beta offset");
static_assert(__builtin_offsetof(GemmParams_mem, lda) == 32, "GemmParams_mem.lda offset");
static_assert(__builtin_offsetof(GemmParams_mem, ldb) == 36, "GemmParams_mem.ldb offset");
static_assert(__builtin_offsetof(GemmParams_mem, ldc) == 40, "GemmParams_mem.ldc offset");
static_assert(__builtin_offsetof(GemmParams_mem, oa) == 44, "GemmParams_mem.oa offset");
static_assert(__builtin_offsetof(GemmParams_mem, ob) == 48, "GemmParams_mem.ob offset");
static_assert(__builtin_offsetof(GemmParams_mem, oc) == 52, "GemmParams_mem.oc offset");
static_assert(__builtin_offsetof(GemmParams_mem, sa) == 56, "GemmParams_mem.sa offset");
static_assert(__builtin_offsetof(GemmParams_mem, sb) == 60, "GemmParams_mem.sb offset");
static_assert(__builtin_offsetof(GemmParams_mem, sc) == 64, "GemmParams_mem.sc offset");
static_assert(__builtin_offsetof(GemmParams_mem, hasBias) == 68, "GemmParams_mem.hasBias offset");
static_assert(__builtin_offsetof(GemmParams_mem, biasOff) == 72, "GemmParams_mem.biasOff offset");
static_assert(__builtin_offsetof(GemmParams_mem, biasRow) == 76, "GemmParams_mem.biasRow offset");
static_assert(__builtin_offsetof(GemmParams_mem, act) == 80, "GemmParams_mem.act offset");
static_assert(__builtin_offsetof(GemmParams_mem, p0) == 84, "GemmParams_mem.p0 offset");
static_assert(__builtin_offsetof(GemmParams_mem, p1) == 88, "GemmParams_mem.p1 offset");
static_assert(__builtin_offsetof(GemmParams_mem, gridX) == 92, "GemmParams_mem.gridX offset");
static_assert(__builtin_offsetof(GemmParams_mem, tilesM) == 96, "GemmParams_mem.tilesM offset");
static_assert(__builtin_offsetof(GemmParams_mem, tilesN) == 100, "GemmParams_mem.tilesN offset");
static_assert(__builtin_offsetof(GemmParams_mem, pad0) == 104, "GemmParams_mem.pad0 offset");
static_assert(__builtin_offsetof(GemmParams_mem, pad1) == 108, "GemmParams_mem.pad1 offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

CoopMatrix_float_16x16_Acc coopZero_CoopMatrix_float_16x16_Acc()
{
    CoopMatrix_float_16x16_Acc r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    return r;
}

CoopMatrix_float_16x16_A coopZero_CoopMatrix_float_16x16_A()
{
    CoopMatrix_float_16x16_A r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    return r;
}

CoopMatrix_float_16x16_B coopZero_CoopMatrix_float_16x16_B()
{
    CoopMatrix_float_16x16_B r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<float, 8, 8>(0.0f);
    return r;
}

void GemmCoopMain(
    uint3 gid,
    uint t,
    thread array<float, 80>& kErfInv,
    constant GemmParams_mem& gp,
    device type_RWByteAddressBuffer_mem& GA,
    device type_RWByteAddressBuffer_mem& GB,
    device type_RWByteAddressBuffer_mem& GC,
    device type_RWByteAddressBuffer_mem& GBias,
    threadgroup array<float, 1280>& As,
    threadgroup array<float, 1088>& Bs,
    threadgroup array<float, 1024>& Cs)
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    CoopMatrix_float_16x16_Acc acc00;
    CoopMatrix_float_16x16_Acc acc01;
    CoopMatrix_float_16x16_Acc acc10;
    CoopMatrix_float_16x16_Acc acc11;
    CoopMatrix_float_16x16_A a0;
    CoopMatrix_float_16x16_A a1;
    CoopMatrix_float_16x16_B b0;
    CoopMatrix_float_16x16_B b1;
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
    bool v_19;
    uint v_20;
    bool v_21;
    uint v_22;
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint v_31;
    uint v_32;
    uint v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    bool v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    bool v_41;
    uint k0;
    uint v_42;
    bool v_43;
    uint i;
    bool v_44;
    uint v_45;
    uint v_46;
    bool v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    bool v_55;
    bool v_56;
    bool sc;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    bool v_65;
    uint v_66;
    uint cond;
    uint lo;
    uint hi;
    uint v_67;
    float v_68;
    uint v_69;
    uint v_70;
    uint v_71;
    float v_72;
    uint v_73;
    uint v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    bool v_80;
    uint v_81;
    bool v_82;
    bool sc_1;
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
    uint cond_1;
    uint lo_1;
    uint hi_1;
    uint v_94;
    float v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    float v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint h;
    bool v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint cond_2;
    uint v_109;
    uint v_110;
    uint cond_3;
    uint v_111;
    uint v_112;
    uint v_113;
    uint v_114;
    uint v_115;
    bool v_116;
    bool v_117;
    bool sc_2;
    uint v_118;
    uint v_119;
    uint cond_4;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    uint bits;
    uint v_132;
    float v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    bool v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    bool v_144;
    uint v_145;
    bool v_146;
    bool sc_3;
    uint v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    bool v_156;
    uint v_157;
    uint cond_5;
    uint lo_2;
    uint hi_2;
    uint v_158;
    float v_159;
    uint v_160;
    uint v_161;
    uint v_162;
    float v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    bool v_172;
    bool v_173;
    bool sc_4;
    uint v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    bool v_182;
    uint v_183;
    uint cond_6;
    uint lo_3;
    uint hi_3;
    uint v_184;
    float v_185;
    uint v_186;
    uint v_187;
    uint v_188;
    float v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint h_1;
    bool v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    uint cond_7;
    uint v_199;
    uint v_200;
    uint cond_8;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    bool v_206;
    bool v_207;
    bool sc_5;
    uint v_208;
    uint v_209;
    uint cond_9;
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
    uint v_221;
    uint bits_1;
    uint v_222;
    float v_223;
    uint v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    CoopMatrix_float_16x16_A v_230;
    uint v_231;
    uint v_232;
    CoopMatrix_float_16x16_A v_233;
    uint v_234;
    CoopMatrix_float_16x16_B v_235;
    uint v_236;
    CoopMatrix_float_16x16_B v_237;
    CoopMatrix_float_16x16_A v_238;
    CoopMatrix_float_16x16_B v_239;
    CoopMatrix_float_16x16_Acc v_240;
    CoopMatrix_float_16x16_Acc v_241;
    CoopMatrix_float_16x16_A v_242;
    CoopMatrix_float_16x16_B v_243;
    CoopMatrix_float_16x16_Acc v_244;
    CoopMatrix_float_16x16_Acc v_245;
    CoopMatrix_float_16x16_A v_246;
    CoopMatrix_float_16x16_B v_247;
    CoopMatrix_float_16x16_Acc v_248;
    CoopMatrix_float_16x16_Acc v_249;
    CoopMatrix_float_16x16_A v_250;
    CoopMatrix_float_16x16_B v_251;
    CoopMatrix_float_16x16_Acc v_252;
    CoopMatrix_float_16x16_Acc v_253;
    uint v_254;
    uint v_255;
    CoopMatrix_float_16x16_Acc v_256;
    float ApplyUnary_ret;
    uint i_1;
    bool v_257;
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
    bool v_275;
    uint v_276;
    bool v_277;
    bool sc_6;
    uint v_278;
    uint v_279;
    float v_280;
    uint v_281;
    uint v_282;
    uint v_283;
    uint v_284;
    float v_285;
    float v_286;
    float v_287;
    bool v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    float v_292;
    float v_293;
    float v_294;
    float v_295;
    uint v_296;
    bool v_297;
    uint v_298;
    uint v_299;
    bool v_300;
    uint cond_10;
    uint v_301;
    uint v_302;
    uint v_303;
    uint v_304;
    float v_305;
    float v_306;
    float v_307;
    uint v_308;
    bool v_309;
    float v_310;
    float v_311;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_312;
    uint v_313;
    float v_314;
    uint v_315;
    uint v_316;
    float v_317;
    float v_318;
    float v_319;
    float v_320;
    float v_321;
    float v_322;
    float v_323;
    float v_324;
    float v_325;
    float v_326;
    float v_327;
    float v_328;
    bool v_329;
    float v_330;
    float cond_11;
    uint v_331;
    uint v_332;
    bool v_333;
    uint v_334;
    bool v_335;
    bool sc_7;
    float cond_12;
    float v_336;
    bool v_337;
    bool v_338;
    float cond_13;
    float ErfF_ret;
    float v_339;
    float v_340;
    float t_1;
    float s;
    uint n;
    bool v_341;
    float s_1;
    float v_342;
    uint t_2;
    float v_343;
    float v_344;
    float v_345;
    float v_346;
    bool v_347;
    uint v_348;
    float v_349;
    float v_350;
    float v_351;
    float v_352;
    bool v_353;
    float v_354;
    float cond_14;
    float v_355;
    float v_356;
    float v_357;
    float v_358;
    uint v_359;
    uint v_360;
    bool v_361;
    uint v_362;
    bool v_363;
    bool sc_8;
    float cond_15;
    float v_364;
    float v_365;
    float v_366;
    bool v_367;
    bool v_368;
    float cond_16;
    float ErfF_ret_1;
    float v_369;
    float v_370;
    float t_3;
    float s_2;
    uint n_1;
    bool v_371;
    float s_3;
    float v_372;
    uint t_4;
    float v_373;
    float v_374;
    float v_375;
    float v_376;
    bool v_377;
    uint v_378;
    float v_379;
    float v_380;
    float v_381;
    float v_382;
    bool v_383;
    float v_384;
    float cond_17;
    float v_385;
    float v_386;
    float v_387;
    float v_388;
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
    bool v_400;
    float v_401;
    float cond_18;
    uint v_402;
    uint v_403;
    bool v_404;
    uint v_405;
    bool v_406;
    bool sc_9;
    float cond_19;
    float v_407;
    float v_408;
    float v_409;
    float v_410;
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
    bool v_425;
    float cond_20;
    float v_426;
    float ApplyUnary_ret_2;
    float ApplyUnary_ret_3;
    float v_427;
    uint v_428;
    uint v_429;
    uint v_430;
    float ApplyUnary_ret_4;
    uint v_431;
    CoopMatrix_float_16x16_Acc v_432;
    float ApplyUnary_ret_5;
    uint i_2;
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
    bool v_452;
    uint v_453;
    bool v_454;
    bool sc_10;
    uint v_455;
    uint v_456;
    float v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    float v_462;
    float v_463;
    float v_464;
    bool v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    float v_469;
    float v_470;
    float v_471;
    float v_472;
    uint v_473;
    bool v_474;
    uint v_475;
    uint v_476;
    bool v_477;
    uint cond_21;
    uint v_478;
    uint v_479;
    uint v_480;
    uint v_481;
    float v_482;
    float v_483;
    float v_484;
    uint v_485;
    bool v_486;
    float v_487;
    float v_488;
    float ApplyUnary_ret_6;
    bool ApplyUnary_returned_1;
    uint v_489;
    uint v_490;
    float v_491;
    uint v_492;
    uint v_493;
    float v_494;
    float v_495;
    float v_496;
    float v_497;
    float v_498;
    float v_499;
    float v_500;
    float v_501;
    float v_502;
    float v_503;
    float v_504;
    float v_505;
    bool v_506;
    float v_507;
    float cond_22;
    uint v_508;
    uint v_509;
    bool v_510;
    uint v_511;
    bool v_512;
    bool sc_11;
    float cond_23;
    float v_513;
    bool v_514;
    bool v_515;
    float cond_24;
    float ErfF_ret_2;
    float v_516;
    float v_517;
    float t_5;
    float s_4;
    uint n_2;
    bool v_518;
    float s_5;
    float v_519;
    uint t_6;
    float v_520;
    float v_521;
    float v_522;
    float v_523;
    bool v_524;
    uint v_525;
    float v_526;
    float v_527;
    float v_528;
    float v_529;
    bool v_530;
    float v_531;
    float cond_25;
    float v_532;
    float v_533;
    float v_534;
    float v_535;
    uint v_536;
    uint v_537;
    bool v_538;
    uint v_539;
    bool v_540;
    bool sc_12;
    float cond_26;
    float v_541;
    float v_542;
    float v_543;
    bool v_544;
    bool v_545;
    float cond_27;
    float ErfF_ret_3;
    float v_546;
    float v_547;
    float t_7;
    float s_6;
    uint n_3;
    bool v_548;
    float s_7;
    float v_549;
    uint t_8;
    float v_550;
    float v_551;
    float v_552;
    float v_553;
    bool v_554;
    uint v_555;
    float v_556;
    float v_557;
    float v_558;
    float v_559;
    bool v_560;
    float v_561;
    float cond_28;
    float v_562;
    float v_563;
    float v_564;
    float v_565;
    float v_566;
    float v_567;
    float v_568;
    float v_569;
    float v_570;
    float v_571;
    float v_572;
    float v_573;
    float v_574;
    float v_575;
    float v_576;
    bool v_577;
    float v_578;
    float cond_29;
    uint v_579;
    uint v_580;
    bool v_581;
    uint v_582;
    bool v_583;
    bool sc_13;
    float cond_30;
    float v_584;
    float v_585;
    float v_586;
    float v_587;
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
    bool v_602;
    float cond_31;
    float v_603;
    float ApplyUnary_ret_7;
    float ApplyUnary_ret_8;
    float v_604;
    uint v_605;
    uint v_606;
    uint v_607;
    float ApplyUnary_ret_9;
    uint v_608;
    CoopMatrix_float_16x16_Acc v_609;
    float ApplyUnary_ret_10;
    uint i_3;
    bool v_610;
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
    uint v_626;
    uint v_627;
    uint v_628;
    bool v_629;
    uint v_630;
    bool v_631;
    bool sc_14;
    uint v_632;
    uint v_633;
    float v_634;
    uint v_635;
    uint v_636;
    uint v_637;
    uint v_638;
    float v_639;
    float v_640;
    float v_641;
    bool v_642;
    uint v_643;
    uint v_644;
    uint v_645;
    float v_646;
    float v_647;
    float v_648;
    float v_649;
    uint v_650;
    bool v_651;
    uint v_652;
    uint v_653;
    bool v_654;
    uint cond_32;
    uint v_655;
    uint v_656;
    uint v_657;
    uint v_658;
    float v_659;
    float v_660;
    float v_661;
    uint v_662;
    bool v_663;
    float v_664;
    float v_665;
    float ApplyUnary_ret_11;
    bool ApplyUnary_returned_2;
    uint v_666;
    uint v_667;
    float v_668;
    uint v_669;
    uint v_670;
    float v_671;
    float v_672;
    float v_673;
    float v_674;
    float v_675;
    float v_676;
    float v_677;
    float v_678;
    float v_679;
    float v_680;
    float v_681;
    float v_682;
    bool v_683;
    float v_684;
    float cond_33;
    uint v_685;
    uint v_686;
    bool v_687;
    uint v_688;
    bool v_689;
    bool sc_15;
    float cond_34;
    float v_690;
    bool v_691;
    bool v_692;
    float cond_35;
    float ErfF_ret_4;
    float v_693;
    float v_694;
    float t_9;
    float s_8;
    uint n_4;
    bool v_695;
    float s_9;
    float v_696;
    uint t_10;
    float v_697;
    float v_698;
    float v_699;
    float v_700;
    bool v_701;
    uint v_702;
    float v_703;
    float v_704;
    float v_705;
    float v_706;
    bool v_707;
    float v_708;
    float cond_36;
    float v_709;
    float v_710;
    float v_711;
    float v_712;
    uint v_713;
    uint v_714;
    bool v_715;
    uint v_716;
    bool v_717;
    bool sc_16;
    float cond_37;
    float v_718;
    float v_719;
    float v_720;
    bool v_721;
    bool v_722;
    float cond_38;
    float ErfF_ret_5;
    float v_723;
    float v_724;
    float t_11;
    float s_10;
    uint n_5;
    bool v_725;
    float s_11;
    float v_726;
    uint t_12;
    float v_727;
    float v_728;
    float v_729;
    float v_730;
    bool v_731;
    uint v_732;
    float v_733;
    float v_734;
    float v_735;
    float v_736;
    bool v_737;
    float v_738;
    float cond_39;
    float v_739;
    float v_740;
    float v_741;
    float v_742;
    float v_743;
    float v_744;
    float v_745;
    float v_746;
    float v_747;
    float v_748;
    float v_749;
    float v_750;
    float v_751;
    float v_752;
    float v_753;
    bool v_754;
    float v_755;
    float cond_40;
    uint v_756;
    uint v_757;
    bool v_758;
    uint v_759;
    bool v_760;
    bool sc_17;
    float cond_41;
    float v_761;
    float v_762;
    float v_763;
    float v_764;
    float v_765;
    float v_766;
    float v_767;
    float v_768;
    float v_769;
    float v_770;
    float v_771;
    float v_772;
    float v_773;
    float v_774;
    float v_775;
    float v_776;
    float v_777;
    float v_778;
    bool v_779;
    float cond_42;
    float v_780;
    float ApplyUnary_ret_12;
    float ApplyUnary_ret_13;
    float v_781;
    uint v_782;
    uint v_783;
    uint v_784;
    float ApplyUnary_ret_14;
    uint v_785;
    CoopMatrix_float_16x16_Acc v_786;
    float ApplyUnary_ret_15;
    uint i_4;
    bool v_787;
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
    bool v_807;
    uint v_808;
    bool v_809;
    bool sc_18;
    uint v_810;
    uint v_811;
    float v_812;
    uint v_813;
    uint v_814;
    uint v_815;
    uint v_816;
    float v_817;
    float v_818;
    float v_819;
    bool v_820;
    uint v_821;
    uint v_822;
    uint v_823;
    float v_824;
    float v_825;
    float v_826;
    float v_827;
    uint v_828;
    bool v_829;
    uint v_830;
    uint v_831;
    bool v_832;
    uint cond_43;
    uint v_833;
    uint v_834;
    uint v_835;
    uint v_836;
    float v_837;
    float v_838;
    float v_839;
    uint v_840;
    bool v_841;
    float v_842;
    float v_843;
    float ApplyUnary_ret_16;
    bool ApplyUnary_returned_3;
    uint v_844;
    uint v_845;
    float v_846;
    uint v_847;
    uint v_848;
    float v_849;
    float v_850;
    float v_851;
    float v_852;
    float v_853;
    float v_854;
    float v_855;
    float v_856;
    float v_857;
    float v_858;
    float v_859;
    float v_860;
    bool v_861;
    float v_862;
    float cond_44;
    uint v_863;
    uint v_864;
    bool v_865;
    uint v_866;
    bool v_867;
    bool sc_19;
    float cond_45;
    float v_868;
    bool v_869;
    bool v_870;
    float cond_46;
    float ErfF_ret_6;
    float v_871;
    float v_872;
    float t_13;
    float s_12;
    uint n_6;
    bool v_873;
    float s_13;
    float v_874;
    uint t_14;
    float v_875;
    float v_876;
    float v_877;
    float v_878;
    bool v_879;
    uint v_880;
    float v_881;
    float v_882;
    float v_883;
    float v_884;
    bool v_885;
    float v_886;
    float cond_47;
    float v_887;
    float v_888;
    float v_889;
    float v_890;
    uint v_891;
    uint v_892;
    bool v_893;
    uint v_894;
    bool v_895;
    bool sc_20;
    float cond_48;
    float v_896;
    float v_897;
    float v_898;
    bool v_899;
    bool v_900;
    float cond_49;
    float ErfF_ret_7;
    float v_901;
    float v_902;
    float t_15;
    float s_14;
    uint n_7;
    bool v_903;
    float s_15;
    float v_904;
    uint t_16;
    float v_905;
    float v_906;
    float v_907;
    float v_908;
    bool v_909;
    uint v_910;
    float v_911;
    float v_912;
    float v_913;
    float v_914;
    bool v_915;
    float v_916;
    float cond_50;
    float v_917;
    float v_918;
    float v_919;
    float v_920;
    float v_921;
    float v_922;
    float v_923;
    float v_924;
    float v_925;
    float v_926;
    float v_927;
    float v_928;
    float v_929;
    float v_930;
    float v_931;
    bool v_932;
    float v_933;
    float cond_51;
    uint v_934;
    uint v_935;
    bool v_936;
    uint v_937;
    bool v_938;
    bool sc_21;
    float cond_52;
    float v_939;
    float v_940;
    float v_941;
    float v_942;
    float v_943;
    float v_944;
    float v_945;
    float v_946;
    float v_947;
    float v_948;
    float v_949;
    float v_950;
    float v_951;
    float v_952;
    float v_953;
    float v_954;
    float v_955;
    float v_956;
    bool v_957;
    float cond_53;
    float v_958;
    float ApplyUnary_ret_17;
    float ApplyUnary_ret_18;
    float v_959;
    uint v_960;
    uint v_961;
    uint v_962;
    float ApplyUnary_ret_19;
    uint v_963;
    v = gid.y;
    v_1 = gp.gridX;
    v_2 = v * v_1;
    v_3 = gid.x;
    v_4 = v_2 + v_3;
    v_5 = gp.tilesM;
    v_6 = gp.tilesN;
    v_7 = v_5 * v_6;
    v_8 = v_4 / v_7;
    v_9 = v_4 % v_7;
    v_10 = v_9 / v_6;
    v_11 = v_9 % v_6;
    v_12 = gp.batch;
    v_13 = v_8 >= v_12;
    if (v_13) {
        return;
    }
    v_14 = t / 32u;
    v_15 = v_14 / 2u;
    v_16 = v_14 % 2u;
    v_17 = gp.flags;
    v_18 = v_17 & 1u;
    v_19 = v_18 != 0u;
    v_20 = v_17 & 2u;
    v_21 = v_20 != 0u;
    v_22 = gp.oa;
    v_23 = gp.sa;
    v_24 = v_8 * v_23;
    v_25 = v_22 + v_24;
    v_26 = gp.ob;
    v_27 = gp.sb;
    v_28 = v_8 * v_27;
    v_29 = v_26 + v_28;
    v_30 = gp.oc;
    v_31 = gp.sc;
    v_32 = v_8 * v_31;
    v_33 = v_30 + v_32;
    acc00 = coopZero_CoopMatrix_float_16x16_Acc();
    acc01 = coopZero_CoopMatrix_float_16x16_Acc();
    acc10 = coopZero_CoopMatrix_float_16x16_Acc();
    acc11 = coopZero_CoopMatrix_float_16x16_Acc();
    v_34 = gp.lda;
    v_35 = v_34 | v_25;
    v_36 = v_35 & 1u;
    v_37 = v_36 == 0u;
    v_38 = gp.ldb;
    v_39 = v_38 | v_29;
    v_40 = v_39 & 1u;
    v_41 = v_40 == 0u;
    k0 = 0u;
    while (true) {
        v_42 = gp.k;
        v_43 = k0 < v_42;
        if (!(v_43)) {
            break;
        }
        i = 0u;
        while (true) {
            v_44 = i < 4u;
            if (!(v_44)) {
                break;
            }
            v_45 = i * 128u;
            v_46 = t + v_45;
            if (v_37) {
                v_47 = !v_19;
                if (v_47) {
                    v_48 = v_46 / 8u;
                    v_49 = v_46 % 8u;
                    v_50 = v_49 * 2u;
                    v_51 = v_10 * 64u;
                    v_52 = v_51 + v_48;
                    v_53 = k0 + v_50;
                    v_54 = gp.m;
                    v_55 = v_52 < v_54;
                    if (v_55) {
                        v_56 = v_53 < v_42;
                        sc = v_56;
                    } else {
                        sc = v_55;
                    }
                    if (sc) {
                        v_57 = v_52 * v_34;
                        v_58 = v_25 + v_57;
                        v_59 = v_58 + v_53;
                        v_60 = v_59 * 2u;
                        v_61 = v_60 >> 2u;
                        v_62 = GA.data[v_61];
                        v_63 = v_62 & 65535u;
                        v_64 = v_53 + 1u;
                        v_65 = v_64 < v_42;
                        if (v_65) {
                            v_66 = v_62 >> 16u;
                            cond = v_66;
                        } else {
                            cond = 0u;
                        }
                        lo = v_63;
                        hi = cond;
                    } else {
                        lo = 0u;
                        hi = 0u;
                    }
                    v_67 = lo << 16u;
                    v_68 = as_type<float>(v_67);
                    v_69 = v_48 * 20u;
                    v_70 = v_69 + v_50;
                    As[v_70] = v_68;
                    v_71 = hi << 16u;
                    v_72 = as_type<float>(v_71);
                    v_73 = v_70 + 1u;
                    As[v_73] = v_72;
                } else {
                    v_74 = v_46 / 32u;
                    v_75 = v_46 % 32u;
                    v_76 = v_75 * 2u;
                    v_77 = k0 + v_74;
                    v_78 = v_10 * 64u;
                    v_79 = v_78 + v_76;
                    v_80 = v_77 < v_42;
                    if (v_80) {
                        v_81 = gp.m;
                        v_82 = v_79 < v_81;
                        sc_1 = v_82;
                    } else {
                        sc_1 = v_80;
                    }
                    if (sc_1) {
                        v_83 = v_77 * v_34;
                        v_84 = v_25 + v_83;
                        v_85 = v_84 + v_79;
                        v_86 = v_85 * 2u;
                        v_87 = v_86 >> 2u;
                        v_88 = GA.data[v_87];
                        v_89 = v_88 & 65535u;
                        v_90 = v_79 + 1u;
                        v_91 = gp.m;
                        v_92 = v_90 < v_91;
                        if (v_92) {
                            v_93 = v_88 >> 16u;
                            cond_1 = v_93;
                        } else {
                            cond_1 = 0u;
                        }
                        lo_1 = v_89;
                        hi_1 = cond_1;
                    } else {
                        lo_1 = 0u;
                        hi_1 = 0u;
                    }
                    v_94 = lo_1 << 16u;
                    v_95 = as_type<float>(v_94);
                    v_96 = v_76 * 20u;
                    v_97 = v_96 + v_74;
                    As[v_97] = v_95;
                    v_98 = hi_1 << 16u;
                    v_99 = as_type<float>(v_98);
                    v_100 = v_76 + 1u;
                    v_101 = v_100 * 20u;
                    v_102 = v_101 + v_74;
                    As[v_102] = v_99;
                }
            } else {
                h = 0u;
                while (true) {
                    v_103 = h < 2u;
                    if (!(v_103)) {
                        break;
                    }
                    v_104 = i * 2u;
                    v_105 = v_104 + h;
                    v_106 = v_105 * 128u;
                    v_107 = t + v_106;
                    if (v_19) {
                        v_108 = v_107 % 64u;
                        cond_2 = v_108;
                    } else {
                        v_109 = v_107 / 16u;
                        cond_2 = v_109;
                    }
                    if (v_19) {
                        v_110 = v_107 / 64u;
                        cond_3 = v_110;
                    } else {
                        v_111 = v_107 % 16u;
                        cond_3 = v_111;
                    }
                    v_112 = v_10 * 64u;
                    v_113 = v_112 + cond_2;
                    v_114 = k0 + cond_3;
                    v_115 = gp.m;
                    v_116 = v_113 < v_115;
                    if (v_116) {
                        v_117 = v_114 < v_42;
                        sc_2 = v_117;
                    } else {
                        sc_2 = v_116;
                    }
                    if (sc_2) {
                        if (v_19) {
                            v_118 = v_114 * v_34;
                            v_119 = v_118 + v_113;
                            cond_4 = v_119;
                        } else {
                            v_120 = v_113 * v_34;
                            v_121 = v_120 + v_114;
                            cond_4 = v_121;
                        }
                        v_122 = v_25 + cond_4;
                        while (true) {
                            v_123 = v_122 >> 1u;
                            v_124 = v_123 * 4u;
                            v_125 = v_124 >> 2u;
                            v_126 = GA.data[v_125];
                            v_127 = v_122 & 1u;
                            v_128 = v_127 * 16u;
                            v_129 = v_128 & 31u;
                            v_130 = v_126 >> ((v_129 & 31u));
                            v_131 = v_130 & 65535u;
                            break;
                        }
                        bits = v_131;
                    } else {
                        bits = 0u;
                    }
                    v_132 = bits << 16u;
                    v_133 = as_type<float>(v_132);
                    v_134 = cond_2 * 20u;
                    v_135 = v_134 + cond_3;
                    As[v_135] = v_133;
                    v_136 = h + 1u;
                    h = v_136;
                }
            }
            if (v_41) {
                v_137 = !v_21;
                if (v_137) {
                    v_138 = v_46 / 32u;
                    v_139 = v_46 % 32u;
                    v_140 = v_139 * 2u;
                    v_141 = k0 + v_138;
                    v_142 = v_11 * 64u;
                    v_143 = v_142 + v_140;
                    v_144 = v_141 < v_42;
                    if (v_144) {
                        v_145 = gp.n;
                        v_146 = v_143 < v_145;
                        sc_3 = v_146;
                    } else {
                        sc_3 = v_144;
                    }
                    if (sc_3) {
                        v_147 = v_141 * v_38;
                        v_148 = v_29 + v_147;
                        v_149 = v_148 + v_143;
                        v_150 = v_149 * 2u;
                        v_151 = v_150 >> 2u;
                        v_152 = GB.data[v_151];
                        v_153 = v_152 & 65535u;
                        v_154 = v_143 + 1u;
                        v_155 = gp.n;
                        v_156 = v_154 < v_155;
                        if (v_156) {
                            v_157 = v_152 >> 16u;
                            cond_5 = v_157;
                        } else {
                            cond_5 = 0u;
                        }
                        lo_2 = v_153;
                        hi_2 = cond_5;
                    } else {
                        lo_2 = 0u;
                        hi_2 = 0u;
                    }
                    v_158 = lo_2 << 16u;
                    v_159 = as_type<float>(v_158);
                    v_160 = v_138 * 68u;
                    v_161 = v_160 + v_140;
                    Bs[v_161] = v_159;
                    v_162 = hi_2 << 16u;
                    v_163 = as_type<float>(v_162);
                    v_164 = v_161 + 1u;
                    Bs[v_164] = v_163;
                } else {
                    v_165 = v_46 / 8u;
                    v_166 = v_46 % 8u;
                    v_167 = v_166 * 2u;
                    v_168 = v_11 * 64u;
                    v_169 = v_168 + v_165;
                    v_170 = k0 + v_167;
                    v_171 = gp.n;
                    v_172 = v_169 < v_171;
                    if (v_172) {
                        v_173 = v_170 < v_42;
                        sc_4 = v_173;
                    } else {
                        sc_4 = v_172;
                    }
                    if (sc_4) {
                        v_174 = v_169 * v_38;
                        v_175 = v_29 + v_174;
                        v_176 = v_175 + v_170;
                        v_177 = v_176 * 2u;
                        v_178 = v_177 >> 2u;
                        v_179 = GB.data[v_178];
                        v_180 = v_179 & 65535u;
                        v_181 = v_170 + 1u;
                        v_182 = v_181 < v_42;
                        if (v_182) {
                            v_183 = v_179 >> 16u;
                            cond_6 = v_183;
                        } else {
                            cond_6 = 0u;
                        }
                        lo_3 = v_180;
                        hi_3 = cond_6;
                    } else {
                        lo_3 = 0u;
                        hi_3 = 0u;
                    }
                    v_184 = lo_3 << 16u;
                    v_185 = as_type<float>(v_184);
                    v_186 = v_167 * 68u;
                    v_187 = v_186 + v_165;
                    Bs[v_187] = v_185;
                    v_188 = hi_3 << 16u;
                    v_189 = as_type<float>(v_188);
                    v_190 = v_167 + 1u;
                    v_191 = v_190 * 68u;
                    v_192 = v_191 + v_165;
                    Bs[v_192] = v_189;
                }
            } else {
                h_1 = 0u;
                while (true) {
                    v_193 = h_1 < 2u;
                    if (!(v_193)) {
                        break;
                    }
                    v_194 = i * 2u;
                    v_195 = v_194 + h_1;
                    v_196 = v_195 * 128u;
                    v_197 = t + v_196;
                    if (v_21) {
                        v_198 = v_197 % 16u;
                        cond_7 = v_198;
                    } else {
                        v_199 = v_197 / 64u;
                        cond_7 = v_199;
                    }
                    if (v_21) {
                        v_200 = v_197 / 16u;
                        cond_8 = v_200;
                    } else {
                        v_201 = v_197 % 64u;
                        cond_8 = v_201;
                    }
                    v_202 = v_11 * 64u;
                    v_203 = v_202 + cond_8;
                    v_204 = k0 + cond_7;
                    v_205 = gp.n;
                    v_206 = v_203 < v_205;
                    if (v_206) {
                        v_207 = v_204 < v_42;
                        sc_5 = v_207;
                    } else {
                        sc_5 = v_206;
                    }
                    if (sc_5) {
                        if (v_21) {
                            v_208 = v_203 * v_38;
                            v_209 = v_208 + v_204;
                            cond_9 = v_209;
                        } else {
                            v_210 = v_204 * v_38;
                            v_211 = v_210 + v_203;
                            cond_9 = v_211;
                        }
                        v_212 = v_29 + cond_9;
                        while (true) {
                            v_213 = v_212 >> 1u;
                            v_214 = v_213 * 4u;
                            v_215 = v_214 >> 2u;
                            v_216 = GB.data[v_215];
                            v_217 = v_212 & 1u;
                            v_218 = v_217 * 16u;
                            v_219 = v_218 & 31u;
                            v_220 = v_216 >> ((v_219 & 31u));
                            v_221 = v_220 & 65535u;
                            break;
                        }
                        bits_1 = v_221;
                    } else {
                        bits_1 = 0u;
                    }
                    v_222 = bits_1 << 16u;
                    v_223 = as_type<float>(v_222);
                    v_224 = cond_7 * 68u;
                    v_225 = v_224 + cond_8;
                    Bs[v_225] = v_223;
                    v_226 = h_1 + 1u;
                    h_1 = v_226;
                }
            }
            v_227 = i + 1u;
            i = v_227;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        a0 = coopZero_CoopMatrix_float_16x16_A();
        a1 = coopZero_CoopMatrix_float_16x16_A();
        b0 = coopZero_CoopMatrix_float_16x16_B();
        b1 = coopZero_CoopMatrix_float_16x16_B();
        v_228 = v_15 * 32u;
        v_229 = v_228 * 20u;
        for (uint i1 = 0; i1 < 2; i1++) {
            for (uint j2 = 0; j2 < 2; j2++) {
                simdgroup_load(v_230.t[i1 * 2 + j2], &(As[v_229]) + (i1 * 8) * 20u + j2 * 8, ulong(20u));
            }
        }
        a0 = v_230;
        v_231 = v_228 + 16u;
        v_232 = v_231 * 20u;
        for (uint i3 = 0; i3 < 2; i3++) {
            for (uint j4 = 0; j4 < 2; j4++) {
                simdgroup_load(v_233.t[i3 * 2 + j4], &(As[v_232]) + (i3 * 8) * 20u + j4 * 8, ulong(20u));
            }
        }
        a1 = v_233;
        v_234 = v_16 * 32u;
        for (uint i5 = 0; i5 < 2; i5++) {
            for (uint j6 = 0; j6 < 2; j6++) {
                simdgroup_load(v_235.t[i5 * 2 + j6], &(Bs[v_234]) + (i5 * 8) * 68u + j6 * 8, ulong(68u));
            }
        }
        b0 = v_235;
        v_236 = v_234 + 16u;
        for (uint i7 = 0; i7 < 2; i7++) {
            for (uint j8 = 0; j8 < 2; j8++) {
                simdgroup_load(v_237.t[i7 * 2 + j8], &(Bs[v_236]) + (i7 * 8) * 68u + j8 * 8, ulong(68u));
            }
        }
        b1 = v_237;
        v_238 = a0;
        v_239 = b0;
        v_240 = acc00;
        for (uint i9 = 0; i9 < 2; i9++) {
            for (uint j10 = 0; j10 < 2; j10++) {
                auto acc = v_240.t[i9 * 2 + j10];
                for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_238.t[i9 * 2 + k11], v_239.t[k11 * 2 + j10], acc);
                v_241.t[i9 * 2 + j10] = acc;
            }
        }
        acc00 = v_241;
        v_242 = a0;
        v_243 = b1;
        v_244 = acc01;
        for (uint i12 = 0; i12 < 2; i12++) {
            for (uint j13 = 0; j13 < 2; j13++) {
                auto acc = v_244.t[i12 * 2 + j13];
                for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_242.t[i12 * 2 + k14], v_243.t[k14 * 2 + j13], acc);
                v_245.t[i12 * 2 + j13] = acc;
            }
        }
        acc01 = v_245;
        v_246 = a1;
        v_247 = b0;
        v_248 = acc10;
        for (uint i15 = 0; i15 < 2; i15++) {
            for (uint j16 = 0; j16 < 2; j16++) {
                auto acc = v_248.t[i15 * 2 + j16];
                for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_246.t[i15 * 2 + k17], v_247.t[k17 * 2 + j16], acc);
                v_249.t[i15 * 2 + j16] = acc;
            }
        }
        acc10 = v_249;
        v_250 = a1;
        v_251 = b1;
        v_252 = acc11;
        for (uint i18 = 0; i18 < 2; i18++) {
            for (uint j19 = 0; j19 < 2; j19++) {
                auto acc = v_252.t[i18 * 2 + j19];
                for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_250.t[i18 * 2 + k20], v_251.t[k20 * 2 + j19], acc);
                v_253.t[i18 * 2 + j19] = acc;
            }
        }
        acc11 = v_253;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_254 = k0 + 16u;
        k0 = v_254;
    }
    v_255 = v_14 * 256u;
    v_256 = acc00;
    for (uint i21 = 0; i21 < 2; i21++) {
        for (uint j22 = 0; j22 < 2; j22++) {
            simdgroup_store(v_256.t[i21 * 2 + j22], &(Cs[v_255]) + (i21 * 8) * 16u + j22 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret = 0.0f;
    i_1 = 0u;
    while (true) {
        v_257 = i_1 < 8u;
        if (!(v_257)) {
            break;
        }
        v_258 = i_1 * 128u;
        v_259 = t + v_258;
        v_260 = v_259 / 256u;
        v_261 = v_259 % 256u;
        v_262 = v_260 / 2u;
        v_263 = v_262 * 32u;
        v_264 = v_261 / 16u;
        v_265 = v_263 + v_264;
        v_266 = v_260 % 2u;
        v_267 = v_266 * 32u;
        v_268 = v_261 % 16u;
        v_269 = v_267 + v_268;
        v_270 = v_10 * 64u;
        v_271 = v_270 + v_265;
        v_272 = v_11 * 64u;
        v_273 = v_272 + v_269;
        v_274 = gp.m;
        v_275 = v_271 < v_274;
        if (v_275) {
            v_276 = gp.n;
            v_277 = v_273 < v_276;
            sc_6 = v_277;
        } else {
            sc_6 = v_275;
        }
        if (sc_6) {
            v_278 = v_260 * 256u;
            v_279 = v_278 + v_261;
            v_280 = Cs[v_279];
            v_281 = gp.ldc;
            v_282 = v_271 * v_281;
            v_283 = v_33 + v_282;
            v_284 = v_283 + v_273;
            v_285 = gp.alpha;
            v_286 = v_285 * v_280;
            v_287 = gp.beta;
            v_288 = v_287 != 0.0f;
            if (v_288) {
                v_289 = v_284 * 4u;
                v_290 = v_289 >> 2u;
                v_291 = GC.data[v_290];
                v_292 = as_type<float>(v_291);
                v_293 = v_287 * v_292;
                v_294 = v_286 + v_293;
                v_295 = v_294;
            } else {
                v_295 = v_286;
            }
            v_296 = gp.hasBias;
            v_297 = v_296 != 0u;
            if (v_297) {
                v_298 = gp.biasOff;
                v_299 = gp.biasRow;
                v_300 = v_299 != 0u;
                if (v_300) {
                    cond_10 = v_271;
                } else {
                    cond_10 = v_273;
                }
                v_301 = v_298 + cond_10;
                v_302 = v_301 * 4u;
                v_303 = v_302 >> 2u;
                v_304 = GBias.data[v_303];
                v_305 = as_type<float>(v_304);
                v_306 = v_295 + v_305;
                v_307 = v_306;
            } else {
                v_307 = v_295;
            }
            v_308 = gp.act;
            v_309 = v_308 != 255u;
            if (v_309) {
                v_310 = gp.p0;
                v_311 = gp.p1;
                while (true) {
                    switch (v_308) {
                    default:
                    {
                        ApplyUnary_ret_1 = ApplyUnary_ret;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_312 = as_type<uint>(v_307);
                        v_313 = v_312 ^ 2147483648u;
                        v_314 = as_type<float>(v_313);
                        ApplyUnary_ret_1 = v_314;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_315 = as_type<uint>(v_307);
                        v_316 = v_315 & 2147483647u;
                        v_317 = as_type<float>(v_316);
                        ApplyUnary_ret_1 = v_317;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_318 = sqrt(v_307);
                        ApplyUnary_ret_1 = v_318;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_319 = 1.0f / v_307;
                        ApplyUnary_ret_1 = v_319;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_320 = exp(v_307);
                        ApplyUnary_ret_1 = v_320;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_321 = log(v_307);
                        ApplyUnary_ret_1 = v_321;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_322 = abs(v_307);
                        v_323 = min(v_322, 20.0f);
                        v_324 = ((-2.0f)) * v_323;
                        v_325 = exp(v_324);
                        v_326 = 1.0f - v_325;
                        v_327 = 1.0f + v_325;
                        v_328 = v_326 / v_327;
                        v_329 = v_307 < 0.0f;
                        if (v_329) {
                            v_330 = -v_328;
                            cond_11 = v_330;
                        } else {
                            v_331 = as_type<uint>(v_307);
                            v_332 = v_331 & 2139095040u;
                            v_333 = v_332 == 2139095040u;
                            if (v_333) {
                                v_334 = v_331 & 8388607u;
                                v_335 = v_334 != 0u;
                                sc_7 = v_335;
                            } else {
                                sc_7 = v_333;
                            }
                            if (sc_7) {
                                cond_12 = v_307;
                            } else {
                                cond_12 = v_328;
                            }
                            cond_11 = cond_12;
                        }
                        ApplyUnary_ret_1 = cond_11;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_336 = abs(v_307);
                            v_337 = v_336 >= 3.9f;
                            if (v_337) {
                                v_338 = v_307 < 0.0f;
                                if (v_338) {
                                    cond_13 = (-1.0f);
                                } else {
                                    cond_13 = 1.0f;
                                }
                                ErfF_ret = cond_13;
                                break;
                            }
                            v_339 = v_336 * v_336;
                            v_340 = 2.0f * v_339;
                            t_1 = v_336;
                            s = v_336;
                            n = 0u;
                            while (true) {
                                v_341 = n < 80u;
                                if (!(v_341)) {
                                    s_1 = s;
                                    break;
                                }
                                v_342 = t_1 * v_340;
                                t_2 = n;
                                v_343 = kErfInv[t_2];
                                v_344 = v_342 * v_343;
                                v_345 = s + v_344;
                                v_346 = v_345 * (1e-08f);
                                v_347 = v_344 < v_346;
                                if (v_347) {
                                    s_1 = v_345;
                                    break;
                                }
                                v_348 = n + 1u;
                                t_1 = v_344;
                                s = v_345;
                                n = v_348;
                            }
                            v_349 = -v_339;
                            v_350 = exp(v_349);
                            v_351 = 1.1283792f * v_350;
                            v_352 = v_351 * s_1;
                            v_353 = v_307 < 0.0f;
                            if (v_353) {
                                v_354 = -v_352;
                                cond_14 = v_354;
                            } else {
                                cond_14 = v_352;
                            }
                            ErfF_ret = cond_14;
                            break;
                        }
                        ApplyUnary_ret_1 = ErfF_ret;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 9u:
                    {
                        v_355 = -v_307;
                        v_356 = exp(v_355);
                        v_357 = 1.0f + v_356;
                        v_358 = 1.0f / v_357;
                        ApplyUnary_ret_1 = v_358;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_359 = as_type<uint>(v_307);
                        v_360 = v_359 & 2139095040u;
                        v_361 = v_360 == 2139095040u;
                        if (v_361) {
                            v_362 = v_359 & 8388607u;
                            v_363 = v_362 != 0u;
                            sc_8 = v_363;
                        } else {
                            sc_8 = v_361;
                        }
                        if (sc_8) {
                            cond_15 = v_307;
                        } else {
                            v_364 = max(v_307, 0.0f);
                            cond_15 = v_364;
                        }
                        ApplyUnary_ret_1 = cond_15;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_365 = v_307 * 0.70710677f;
                        while (true) {
                            v_366 = abs(v_365);
                            v_367 = v_366 >= 3.9f;
                            if (v_367) {
                                v_368 = v_365 < 0.0f;
                                if (v_368) {
                                    cond_16 = (-1.0f);
                                } else {
                                    cond_16 = 1.0f;
                                }
                                ErfF_ret_1 = cond_16;
                                break;
                            }
                            v_369 = v_366 * v_366;
                            v_370 = 2.0f * v_369;
                            t_3 = v_366;
                            s_2 = v_366;
                            n_1 = 0u;
                            while (true) {
                                v_371 = n_1 < 80u;
                                if (!(v_371)) {
                                    s_3 = s_2;
                                    break;
                                }
                                v_372 = t_3 * v_370;
                                t_4 = n_1;
                                v_373 = kErfInv[t_4];
                                v_374 = v_372 * v_373;
                                v_375 = s_2 + v_374;
                                v_376 = v_375 * (1e-08f);
                                v_377 = v_374 < v_376;
                                if (v_377) {
                                    s_3 = v_375;
                                    break;
                                }
                                v_378 = n_1 + 1u;
                                t_3 = v_374;
                                s_2 = v_375;
                                n_1 = v_378;
                            }
                            v_379 = -v_369;
                            v_380 = exp(v_379);
                            v_381 = 1.1283792f * v_380;
                            v_382 = v_381 * s_3;
                            v_383 = v_365 < 0.0f;
                            if (v_383) {
                                v_384 = -v_382;
                                cond_17 = v_384;
                            } else {
                                cond_17 = v_382;
                            }
                            ErfF_ret_1 = cond_17;
                            break;
                        }
                        v_385 = 1.0f + ErfF_ret_1;
                        v_386 = v_307 * 0.5f;
                        v_387 = v_386 * v_385;
                        ApplyUnary_ret_1 = v_387;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_388 = v_307 * v_307;
                        v_389 = v_388 * v_307;
                        v_390 = 0.044715f * v_389;
                        v_391 = v_307 + v_390;
                        v_392 = 0.7978846f * v_391;
                        v_393 = abs(v_392);
                        v_394 = min(v_393, 20.0f);
                        v_395 = ((-2.0f)) * v_394;
                        v_396 = exp(v_395);
                        v_397 = 1.0f - v_396;
                        v_398 = 1.0f + v_396;
                        v_399 = v_397 / v_398;
                        v_400 = v_392 < 0.0f;
                        if (v_400) {
                            v_401 = -v_399;
                            cond_18 = v_401;
                        } else {
                            v_402 = as_type<uint>(v_392);
                            v_403 = v_402 & 2139095040u;
                            v_404 = v_403 == 2139095040u;
                            if (v_404) {
                                v_405 = v_402 & 8388607u;
                                v_406 = v_405 != 0u;
                                sc_9 = v_406;
                            } else {
                                sc_9 = v_404;
                            }
                            if (sc_9) {
                                cond_19 = v_392;
                            } else {
                                cond_19 = v_399;
                            }
                            cond_18 = cond_19;
                        }
                        v_407 = 1.0f + cond_18;
                        v_408 = 0.5f * v_307;
                        v_409 = v_408 * v_407;
                        ApplyUnary_ret_1 = v_409;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_410 = -v_307;
                        v_411 = exp(v_410);
                        v_412 = 1.0f + v_411;
                        v_413 = v_307 / v_412;
                        ApplyUnary_ret_1 = v_413;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_414 = v_310 * v_307;
                        v_415 = v_414 + v_311;
                        v_416 = min(1.0f, v_415);
                        v_417 = max(0.0f, v_416);
                        ApplyUnary_ret_1 = v_417;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_418 = precise::divide(v_307, 6.0f);
                        v_419 = v_418 + 0.5f;
                        v_420 = min(1.0f, v_419);
                        v_421 = max(0.0f, v_420);
                        v_422 = v_307 * v_421;
                        ApplyUnary_ret_1 = v_422;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_423 = max(v_307, v_310);
                        v_424 = min(v_423, v_311);
                        ApplyUnary_ret_1 = v_424;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_425 = v_307 >= 0.0f;
                        if (v_425) {
                            cond_20 = v_307;
                        } else {
                            v_426 = v_310 * v_307;
                            cond_20 = v_426;
                        }
                        ApplyUnary_ret_1 = cond_20;
                        ApplyUnary_returned = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned) {
                        ApplyUnary_ret_2 = ApplyUnary_ret_1;
                        break;
                    }
                    ApplyUnary_ret_2 = v_307;
                    break;
                }
                ApplyUnary_ret_3 = ApplyUnary_ret_2;
                v_427 = ApplyUnary_ret_2;
            } else {
                ApplyUnary_ret_3 = ApplyUnary_ret;
                v_427 = v_307;
            }
            v_428 = v_284 * 4u;
            v_429 = v_428 >> 2u;
            v_430 = as_type<uint>(v_427);
            GC.data[v_429] = v_430;
            ApplyUnary_ret_4 = ApplyUnary_ret_3;
        } else {
            ApplyUnary_ret_4 = ApplyUnary_ret;
        }
        v_431 = i_1 + 1u;
        ApplyUnary_ret = ApplyUnary_ret_4;
        i_1 = v_431;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_432 = acc01;
    for (uint i23 = 0; i23 < 2; i23++) {
        for (uint j24 = 0; j24 < 2; j24++) {
            simdgroup_store(v_432.t[i23 * 2 + j24], &(Cs[v_255]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_5 = 0.0f;
    i_2 = 0u;
    while (true) {
        v_433 = i_2 < 8u;
        if (!(v_433)) {
            break;
        }
        v_434 = i_2 * 128u;
        v_435 = t + v_434;
        v_436 = v_435 / 256u;
        v_437 = v_435 % 256u;
        v_438 = v_436 / 2u;
        v_439 = v_438 * 32u;
        v_440 = v_437 / 16u;
        v_441 = v_439 + v_440;
        v_442 = v_436 % 2u;
        v_443 = v_442 * 32u;
        v_444 = v_443 + 16u;
        v_445 = v_437 % 16u;
        v_446 = v_444 + v_445;
        v_447 = v_10 * 64u;
        v_448 = v_447 + v_441;
        v_449 = v_11 * 64u;
        v_450 = v_449 + v_446;
        v_451 = gp.m;
        v_452 = v_448 < v_451;
        if (v_452) {
            v_453 = gp.n;
            v_454 = v_450 < v_453;
            sc_10 = v_454;
        } else {
            sc_10 = v_452;
        }
        if (sc_10) {
            v_455 = v_436 * 256u;
            v_456 = v_455 + v_437;
            v_457 = Cs[v_456];
            v_458 = gp.ldc;
            v_459 = v_448 * v_458;
            v_460 = v_33 + v_459;
            v_461 = v_460 + v_450;
            v_462 = gp.alpha;
            v_463 = v_462 * v_457;
            v_464 = gp.beta;
            v_465 = v_464 != 0.0f;
            if (v_465) {
                v_466 = v_461 * 4u;
                v_467 = v_466 >> 2u;
                v_468 = GC.data[v_467];
                v_469 = as_type<float>(v_468);
                v_470 = v_464 * v_469;
                v_471 = v_463 + v_470;
                v_472 = v_471;
            } else {
                v_472 = v_463;
            }
            v_473 = gp.hasBias;
            v_474 = v_473 != 0u;
            if (v_474) {
                v_475 = gp.biasOff;
                v_476 = gp.biasRow;
                v_477 = v_476 != 0u;
                if (v_477) {
                    cond_21 = v_448;
                } else {
                    cond_21 = v_450;
                }
                v_478 = v_475 + cond_21;
                v_479 = v_478 * 4u;
                v_480 = v_479 >> 2u;
                v_481 = GBias.data[v_480];
                v_482 = as_type<float>(v_481);
                v_483 = v_472 + v_482;
                v_484 = v_483;
            } else {
                v_484 = v_472;
            }
            v_485 = gp.act;
            v_486 = v_485 != 255u;
            if (v_486) {
                v_487 = gp.p0;
                v_488 = gp.p1;
                while (true) {
                    switch (v_485) {
                    default:
                    {
                        ApplyUnary_ret_6 = ApplyUnary_ret_5;
                        ApplyUnary_returned_1 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_489 = as_type<uint>(v_484);
                        v_490 = v_489 ^ 2147483648u;
                        v_491 = as_type<float>(v_490);
                        ApplyUnary_ret_6 = v_491;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_492 = as_type<uint>(v_484);
                        v_493 = v_492 & 2147483647u;
                        v_494 = as_type<float>(v_493);
                        ApplyUnary_ret_6 = v_494;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_495 = sqrt(v_484);
                        ApplyUnary_ret_6 = v_495;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_496 = 1.0f / v_484;
                        ApplyUnary_ret_6 = v_496;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_497 = exp(v_484);
                        ApplyUnary_ret_6 = v_497;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_498 = log(v_484);
                        ApplyUnary_ret_6 = v_498;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_499 = abs(v_484);
                        v_500 = min(v_499, 20.0f);
                        v_501 = ((-2.0f)) * v_500;
                        v_502 = exp(v_501);
                        v_503 = 1.0f - v_502;
                        v_504 = 1.0f + v_502;
                        v_505 = v_503 / v_504;
                        v_506 = v_484 < 0.0f;
                        if (v_506) {
                            v_507 = -v_505;
                            cond_22 = v_507;
                        } else {
                            v_508 = as_type<uint>(v_484);
                            v_509 = v_508 & 2139095040u;
                            v_510 = v_509 == 2139095040u;
                            if (v_510) {
                                v_511 = v_508 & 8388607u;
                                v_512 = v_511 != 0u;
                                sc_11 = v_512;
                            } else {
                                sc_11 = v_510;
                            }
                            if (sc_11) {
                                cond_23 = v_484;
                            } else {
                                cond_23 = v_505;
                            }
                            cond_22 = cond_23;
                        }
                        ApplyUnary_ret_6 = cond_22;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_513 = abs(v_484);
                            v_514 = v_513 >= 3.9f;
                            if (v_514) {
                                v_515 = v_484 < 0.0f;
                                if (v_515) {
                                    cond_24 = (-1.0f);
                                } else {
                                    cond_24 = 1.0f;
                                }
                                ErfF_ret_2 = cond_24;
                                break;
                            }
                            v_516 = v_513 * v_513;
                            v_517 = 2.0f * v_516;
                            t_5 = v_513;
                            s_4 = v_513;
                            n_2 = 0u;
                            while (true) {
                                v_518 = n_2 < 80u;
                                if (!(v_518)) {
                                    s_5 = s_4;
                                    break;
                                }
                                v_519 = t_5 * v_517;
                                t_6 = n_2;
                                v_520 = kErfInv[t_6];
                                v_521 = v_519 * v_520;
                                v_522 = s_4 + v_521;
                                v_523 = v_522 * (1e-08f);
                                v_524 = v_521 < v_523;
                                if (v_524) {
                                    s_5 = v_522;
                                    break;
                                }
                                v_525 = n_2 + 1u;
                                t_5 = v_521;
                                s_4 = v_522;
                                n_2 = v_525;
                            }
                            v_526 = -v_516;
                            v_527 = exp(v_526);
                            v_528 = 1.1283792f * v_527;
                            v_529 = v_528 * s_5;
                            v_530 = v_484 < 0.0f;
                            if (v_530) {
                                v_531 = -v_529;
                                cond_25 = v_531;
                            } else {
                                cond_25 = v_529;
                            }
                            ErfF_ret_2 = cond_25;
                            break;
                        }
                        ApplyUnary_ret_6 = ErfF_ret_2;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 9u:
                    {
                        v_532 = -v_484;
                        v_533 = exp(v_532);
                        v_534 = 1.0f + v_533;
                        v_535 = 1.0f / v_534;
                        ApplyUnary_ret_6 = v_535;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_536 = as_type<uint>(v_484);
                        v_537 = v_536 & 2139095040u;
                        v_538 = v_537 == 2139095040u;
                        if (v_538) {
                            v_539 = v_536 & 8388607u;
                            v_540 = v_539 != 0u;
                            sc_12 = v_540;
                        } else {
                            sc_12 = v_538;
                        }
                        if (sc_12) {
                            cond_26 = v_484;
                        } else {
                            v_541 = max(v_484, 0.0f);
                            cond_26 = v_541;
                        }
                        ApplyUnary_ret_6 = cond_26;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_542 = v_484 * 0.70710677f;
                        while (true) {
                            v_543 = abs(v_542);
                            v_544 = v_543 >= 3.9f;
                            if (v_544) {
                                v_545 = v_542 < 0.0f;
                                if (v_545) {
                                    cond_27 = (-1.0f);
                                } else {
                                    cond_27 = 1.0f;
                                }
                                ErfF_ret_3 = cond_27;
                                break;
                            }
                            v_546 = v_543 * v_543;
                            v_547 = 2.0f * v_546;
                            t_7 = v_543;
                            s_6 = v_543;
                            n_3 = 0u;
                            while (true) {
                                v_548 = n_3 < 80u;
                                if (!(v_548)) {
                                    s_7 = s_6;
                                    break;
                                }
                                v_549 = t_7 * v_547;
                                t_8 = n_3;
                                v_550 = kErfInv[t_8];
                                v_551 = v_549 * v_550;
                                v_552 = s_6 + v_551;
                                v_553 = v_552 * (1e-08f);
                                v_554 = v_551 < v_553;
                                if (v_554) {
                                    s_7 = v_552;
                                    break;
                                }
                                v_555 = n_3 + 1u;
                                t_7 = v_551;
                                s_6 = v_552;
                                n_3 = v_555;
                            }
                            v_556 = -v_546;
                            v_557 = exp(v_556);
                            v_558 = 1.1283792f * v_557;
                            v_559 = v_558 * s_7;
                            v_560 = v_542 < 0.0f;
                            if (v_560) {
                                v_561 = -v_559;
                                cond_28 = v_561;
                            } else {
                                cond_28 = v_559;
                            }
                            ErfF_ret_3 = cond_28;
                            break;
                        }
                        v_562 = 1.0f + ErfF_ret_3;
                        v_563 = v_484 * 0.5f;
                        v_564 = v_563 * v_562;
                        ApplyUnary_ret_6 = v_564;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_565 = v_484 * v_484;
                        v_566 = v_565 * v_484;
                        v_567 = 0.044715f * v_566;
                        v_568 = v_484 + v_567;
                        v_569 = 0.7978846f * v_568;
                        v_570 = abs(v_569);
                        v_571 = min(v_570, 20.0f);
                        v_572 = ((-2.0f)) * v_571;
                        v_573 = exp(v_572);
                        v_574 = 1.0f - v_573;
                        v_575 = 1.0f + v_573;
                        v_576 = v_574 / v_575;
                        v_577 = v_569 < 0.0f;
                        if (v_577) {
                            v_578 = -v_576;
                            cond_29 = v_578;
                        } else {
                            v_579 = as_type<uint>(v_569);
                            v_580 = v_579 & 2139095040u;
                            v_581 = v_580 == 2139095040u;
                            if (v_581) {
                                v_582 = v_579 & 8388607u;
                                v_583 = v_582 != 0u;
                                sc_13 = v_583;
                            } else {
                                sc_13 = v_581;
                            }
                            if (sc_13) {
                                cond_30 = v_569;
                            } else {
                                cond_30 = v_576;
                            }
                            cond_29 = cond_30;
                        }
                        v_584 = 1.0f + cond_29;
                        v_585 = 0.5f * v_484;
                        v_586 = v_585 * v_584;
                        ApplyUnary_ret_6 = v_586;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_587 = -v_484;
                        v_588 = exp(v_587);
                        v_589 = 1.0f + v_588;
                        v_590 = v_484 / v_589;
                        ApplyUnary_ret_6 = v_590;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_591 = v_487 * v_484;
                        v_592 = v_591 + v_488;
                        v_593 = min(1.0f, v_592);
                        v_594 = max(0.0f, v_593);
                        ApplyUnary_ret_6 = v_594;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_595 = precise::divide(v_484, 6.0f);
                        v_596 = v_595 + 0.5f;
                        v_597 = min(1.0f, v_596);
                        v_598 = max(0.0f, v_597);
                        v_599 = v_484 * v_598;
                        ApplyUnary_ret_6 = v_599;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_600 = max(v_484, v_487);
                        v_601 = min(v_600, v_488);
                        ApplyUnary_ret_6 = v_601;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_602 = v_484 >= 0.0f;
                        if (v_602) {
                            cond_31 = v_484;
                        } else {
                            v_603 = v_487 * v_484;
                            cond_31 = v_603;
                        }
                        ApplyUnary_ret_6 = cond_31;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned_1) {
                        ApplyUnary_ret_7 = ApplyUnary_ret_6;
                        break;
                    }
                    ApplyUnary_ret_7 = v_484;
                    break;
                }
                ApplyUnary_ret_8 = ApplyUnary_ret_7;
                v_604 = ApplyUnary_ret_7;
            } else {
                ApplyUnary_ret_8 = ApplyUnary_ret_5;
                v_604 = v_484;
            }
            v_605 = v_461 * 4u;
            v_606 = v_605 >> 2u;
            v_607 = as_type<uint>(v_604);
            GC.data[v_606] = v_607;
            ApplyUnary_ret_9 = ApplyUnary_ret_8;
        } else {
            ApplyUnary_ret_9 = ApplyUnary_ret_5;
        }
        v_608 = i_2 + 1u;
        ApplyUnary_ret_5 = ApplyUnary_ret_9;
        i_2 = v_608;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_609 = acc10;
    for (uint i25 = 0; i25 < 2; i25++) {
        for (uint j26 = 0; j26 < 2; j26++) {
            simdgroup_store(v_609.t[i25 * 2 + j26], &(Cs[v_255]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_10 = 0.0f;
    i_3 = 0u;
    while (true) {
        v_610 = i_3 < 8u;
        if (!(v_610)) {
            break;
        }
        v_611 = i_3 * 128u;
        v_612 = t + v_611;
        v_613 = v_612 / 256u;
        v_614 = v_612 % 256u;
        v_615 = v_613 / 2u;
        v_616 = v_615 * 32u;
        v_617 = v_616 + 16u;
        v_618 = v_614 / 16u;
        v_619 = v_617 + v_618;
        v_620 = v_613 % 2u;
        v_621 = v_620 * 32u;
        v_622 = v_614 % 16u;
        v_623 = v_621 + v_622;
        v_624 = v_10 * 64u;
        v_625 = v_624 + v_619;
        v_626 = v_11 * 64u;
        v_627 = v_626 + v_623;
        v_628 = gp.m;
        v_629 = v_625 < v_628;
        if (v_629) {
            v_630 = gp.n;
            v_631 = v_627 < v_630;
            sc_14 = v_631;
        } else {
            sc_14 = v_629;
        }
        if (sc_14) {
            v_632 = v_613 * 256u;
            v_633 = v_632 + v_614;
            v_634 = Cs[v_633];
            v_635 = gp.ldc;
            v_636 = v_625 * v_635;
            v_637 = v_33 + v_636;
            v_638 = v_637 + v_627;
            v_639 = gp.alpha;
            v_640 = v_639 * v_634;
            v_641 = gp.beta;
            v_642 = v_641 != 0.0f;
            if (v_642) {
                v_643 = v_638 * 4u;
                v_644 = v_643 >> 2u;
                v_645 = GC.data[v_644];
                v_646 = as_type<float>(v_645);
                v_647 = v_641 * v_646;
                v_648 = v_640 + v_647;
                v_649 = v_648;
            } else {
                v_649 = v_640;
            }
            v_650 = gp.hasBias;
            v_651 = v_650 != 0u;
            if (v_651) {
                v_652 = gp.biasOff;
                v_653 = gp.biasRow;
                v_654 = v_653 != 0u;
                if (v_654) {
                    cond_32 = v_625;
                } else {
                    cond_32 = v_627;
                }
                v_655 = v_652 + cond_32;
                v_656 = v_655 * 4u;
                v_657 = v_656 >> 2u;
                v_658 = GBias.data[v_657];
                v_659 = as_type<float>(v_658);
                v_660 = v_649 + v_659;
                v_661 = v_660;
            } else {
                v_661 = v_649;
            }
            v_662 = gp.act;
            v_663 = v_662 != 255u;
            if (v_663) {
                v_664 = gp.p0;
                v_665 = gp.p1;
                while (true) {
                    switch (v_662) {
                    default:
                    {
                        ApplyUnary_ret_11 = ApplyUnary_ret_10;
                        ApplyUnary_returned_2 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_666 = as_type<uint>(v_661);
                        v_667 = v_666 ^ 2147483648u;
                        v_668 = as_type<float>(v_667);
                        ApplyUnary_ret_11 = v_668;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_669 = as_type<uint>(v_661);
                        v_670 = v_669 & 2147483647u;
                        v_671 = as_type<float>(v_670);
                        ApplyUnary_ret_11 = v_671;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_672 = sqrt(v_661);
                        ApplyUnary_ret_11 = v_672;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_673 = 1.0f / v_661;
                        ApplyUnary_ret_11 = v_673;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_674 = exp(v_661);
                        ApplyUnary_ret_11 = v_674;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_675 = log(v_661);
                        ApplyUnary_ret_11 = v_675;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_676 = abs(v_661);
                        v_677 = min(v_676, 20.0f);
                        v_678 = ((-2.0f)) * v_677;
                        v_679 = exp(v_678);
                        v_680 = 1.0f - v_679;
                        v_681 = 1.0f + v_679;
                        v_682 = v_680 / v_681;
                        v_683 = v_661 < 0.0f;
                        if (v_683) {
                            v_684 = -v_682;
                            cond_33 = v_684;
                        } else {
                            v_685 = as_type<uint>(v_661);
                            v_686 = v_685 & 2139095040u;
                            v_687 = v_686 == 2139095040u;
                            if (v_687) {
                                v_688 = v_685 & 8388607u;
                                v_689 = v_688 != 0u;
                                sc_15 = v_689;
                            } else {
                                sc_15 = v_687;
                            }
                            if (sc_15) {
                                cond_34 = v_661;
                            } else {
                                cond_34 = v_682;
                            }
                            cond_33 = cond_34;
                        }
                        ApplyUnary_ret_11 = cond_33;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_690 = abs(v_661);
                            v_691 = v_690 >= 3.9f;
                            if (v_691) {
                                v_692 = v_661 < 0.0f;
                                if (v_692) {
                                    cond_35 = (-1.0f);
                                } else {
                                    cond_35 = 1.0f;
                                }
                                ErfF_ret_4 = cond_35;
                                break;
                            }
                            v_693 = v_690 * v_690;
                            v_694 = 2.0f * v_693;
                            t_9 = v_690;
                            s_8 = v_690;
                            n_4 = 0u;
                            while (true) {
                                v_695 = n_4 < 80u;
                                if (!(v_695)) {
                                    s_9 = s_8;
                                    break;
                                }
                                v_696 = t_9 * v_694;
                                t_10 = n_4;
                                v_697 = kErfInv[t_10];
                                v_698 = v_696 * v_697;
                                v_699 = s_8 + v_698;
                                v_700 = v_699 * (1e-08f);
                                v_701 = v_698 < v_700;
                                if (v_701) {
                                    s_9 = v_699;
                                    break;
                                }
                                v_702 = n_4 + 1u;
                                t_9 = v_698;
                                s_8 = v_699;
                                n_4 = v_702;
                            }
                            v_703 = -v_693;
                            v_704 = exp(v_703);
                            v_705 = 1.1283792f * v_704;
                            v_706 = v_705 * s_9;
                            v_707 = v_661 < 0.0f;
                            if (v_707) {
                                v_708 = -v_706;
                                cond_36 = v_708;
                            } else {
                                cond_36 = v_706;
                            }
                            ErfF_ret_4 = cond_36;
                            break;
                        }
                        ApplyUnary_ret_11 = ErfF_ret_4;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 9u:
                    {
                        v_709 = -v_661;
                        v_710 = exp(v_709);
                        v_711 = 1.0f + v_710;
                        v_712 = 1.0f / v_711;
                        ApplyUnary_ret_11 = v_712;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_713 = as_type<uint>(v_661);
                        v_714 = v_713 & 2139095040u;
                        v_715 = v_714 == 2139095040u;
                        if (v_715) {
                            v_716 = v_713 & 8388607u;
                            v_717 = v_716 != 0u;
                            sc_16 = v_717;
                        } else {
                            sc_16 = v_715;
                        }
                        if (sc_16) {
                            cond_37 = v_661;
                        } else {
                            v_718 = max(v_661, 0.0f);
                            cond_37 = v_718;
                        }
                        ApplyUnary_ret_11 = cond_37;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_719 = v_661 * 0.70710677f;
                        while (true) {
                            v_720 = abs(v_719);
                            v_721 = v_720 >= 3.9f;
                            if (v_721) {
                                v_722 = v_719 < 0.0f;
                                if (v_722) {
                                    cond_38 = (-1.0f);
                                } else {
                                    cond_38 = 1.0f;
                                }
                                ErfF_ret_5 = cond_38;
                                break;
                            }
                            v_723 = v_720 * v_720;
                            v_724 = 2.0f * v_723;
                            t_11 = v_720;
                            s_10 = v_720;
                            n_5 = 0u;
                            while (true) {
                                v_725 = n_5 < 80u;
                                if (!(v_725)) {
                                    s_11 = s_10;
                                    break;
                                }
                                v_726 = t_11 * v_724;
                                t_12 = n_5;
                                v_727 = kErfInv[t_12];
                                v_728 = v_726 * v_727;
                                v_729 = s_10 + v_728;
                                v_730 = v_729 * (1e-08f);
                                v_731 = v_728 < v_730;
                                if (v_731) {
                                    s_11 = v_729;
                                    break;
                                }
                                v_732 = n_5 + 1u;
                                t_11 = v_728;
                                s_10 = v_729;
                                n_5 = v_732;
                            }
                            v_733 = -v_723;
                            v_734 = exp(v_733);
                            v_735 = 1.1283792f * v_734;
                            v_736 = v_735 * s_11;
                            v_737 = v_719 < 0.0f;
                            if (v_737) {
                                v_738 = -v_736;
                                cond_39 = v_738;
                            } else {
                                cond_39 = v_736;
                            }
                            ErfF_ret_5 = cond_39;
                            break;
                        }
                        v_739 = 1.0f + ErfF_ret_5;
                        v_740 = v_661 * 0.5f;
                        v_741 = v_740 * v_739;
                        ApplyUnary_ret_11 = v_741;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_742 = v_661 * v_661;
                        v_743 = v_742 * v_661;
                        v_744 = 0.044715f * v_743;
                        v_745 = v_661 + v_744;
                        v_746 = 0.7978846f * v_745;
                        v_747 = abs(v_746);
                        v_748 = min(v_747, 20.0f);
                        v_749 = ((-2.0f)) * v_748;
                        v_750 = exp(v_749);
                        v_751 = 1.0f - v_750;
                        v_752 = 1.0f + v_750;
                        v_753 = v_751 / v_752;
                        v_754 = v_746 < 0.0f;
                        if (v_754) {
                            v_755 = -v_753;
                            cond_40 = v_755;
                        } else {
                            v_756 = as_type<uint>(v_746);
                            v_757 = v_756 & 2139095040u;
                            v_758 = v_757 == 2139095040u;
                            if (v_758) {
                                v_759 = v_756 & 8388607u;
                                v_760 = v_759 != 0u;
                                sc_17 = v_760;
                            } else {
                                sc_17 = v_758;
                            }
                            if (sc_17) {
                                cond_41 = v_746;
                            } else {
                                cond_41 = v_753;
                            }
                            cond_40 = cond_41;
                        }
                        v_761 = 1.0f + cond_40;
                        v_762 = 0.5f * v_661;
                        v_763 = v_762 * v_761;
                        ApplyUnary_ret_11 = v_763;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_764 = -v_661;
                        v_765 = exp(v_764);
                        v_766 = 1.0f + v_765;
                        v_767 = v_661 / v_766;
                        ApplyUnary_ret_11 = v_767;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_768 = v_664 * v_661;
                        v_769 = v_768 + v_665;
                        v_770 = min(1.0f, v_769);
                        v_771 = max(0.0f, v_770);
                        ApplyUnary_ret_11 = v_771;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_772 = precise::divide(v_661, 6.0f);
                        v_773 = v_772 + 0.5f;
                        v_774 = min(1.0f, v_773);
                        v_775 = max(0.0f, v_774);
                        v_776 = v_661 * v_775;
                        ApplyUnary_ret_11 = v_776;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_777 = max(v_661, v_664);
                        v_778 = min(v_777, v_665);
                        ApplyUnary_ret_11 = v_778;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_779 = v_661 >= 0.0f;
                        if (v_779) {
                            cond_42 = v_661;
                        } else {
                            v_780 = v_664 * v_661;
                            cond_42 = v_780;
                        }
                        ApplyUnary_ret_11 = cond_42;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned_2) {
                        ApplyUnary_ret_12 = ApplyUnary_ret_11;
                        break;
                    }
                    ApplyUnary_ret_12 = v_661;
                    break;
                }
                ApplyUnary_ret_13 = ApplyUnary_ret_12;
                v_781 = ApplyUnary_ret_12;
            } else {
                ApplyUnary_ret_13 = ApplyUnary_ret_10;
                v_781 = v_661;
            }
            v_782 = v_638 * 4u;
            v_783 = v_782 >> 2u;
            v_784 = as_type<uint>(v_781);
            GC.data[v_783] = v_784;
            ApplyUnary_ret_14 = ApplyUnary_ret_13;
        } else {
            ApplyUnary_ret_14 = ApplyUnary_ret_10;
        }
        v_785 = i_3 + 1u;
        ApplyUnary_ret_10 = ApplyUnary_ret_14;
        i_3 = v_785;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_786 = acc11;
    for (uint i27 = 0; i27 < 2; i27++) {
        for (uint j28 = 0; j28 < 2; j28++) {
            simdgroup_store(v_786.t[i27 * 2 + j28], &(Cs[v_255]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_15 = 0.0f;
    i_4 = 0u;
    while (true) {
        v_787 = i_4 < 8u;
        if (!(v_787)) {
            break;
        }
        v_788 = i_4 * 128u;
        v_789 = t + v_788;
        v_790 = v_789 / 256u;
        v_791 = v_789 % 256u;
        v_792 = v_790 / 2u;
        v_793 = v_792 * 32u;
        v_794 = v_793 + 16u;
        v_795 = v_791 / 16u;
        v_796 = v_794 + v_795;
        v_797 = v_790 % 2u;
        v_798 = v_797 * 32u;
        v_799 = v_798 + 16u;
        v_800 = v_791 % 16u;
        v_801 = v_799 + v_800;
        v_802 = v_10 * 64u;
        v_803 = v_802 + v_796;
        v_804 = v_11 * 64u;
        v_805 = v_804 + v_801;
        v_806 = gp.m;
        v_807 = v_803 < v_806;
        if (v_807) {
            v_808 = gp.n;
            v_809 = v_805 < v_808;
            sc_18 = v_809;
        } else {
            sc_18 = v_807;
        }
        if (sc_18) {
            v_810 = v_790 * 256u;
            v_811 = v_810 + v_791;
            v_812 = Cs[v_811];
            v_813 = gp.ldc;
            v_814 = v_803 * v_813;
            v_815 = v_33 + v_814;
            v_816 = v_815 + v_805;
            v_817 = gp.alpha;
            v_818 = v_817 * v_812;
            v_819 = gp.beta;
            v_820 = v_819 != 0.0f;
            if (v_820) {
                v_821 = v_816 * 4u;
                v_822 = v_821 >> 2u;
                v_823 = GC.data[v_822];
                v_824 = as_type<float>(v_823);
                v_825 = v_819 * v_824;
                v_826 = v_818 + v_825;
                v_827 = v_826;
            } else {
                v_827 = v_818;
            }
            v_828 = gp.hasBias;
            v_829 = v_828 != 0u;
            if (v_829) {
                v_830 = gp.biasOff;
                v_831 = gp.biasRow;
                v_832 = v_831 != 0u;
                if (v_832) {
                    cond_43 = v_803;
                } else {
                    cond_43 = v_805;
                }
                v_833 = v_830 + cond_43;
                v_834 = v_833 * 4u;
                v_835 = v_834 >> 2u;
                v_836 = GBias.data[v_835];
                v_837 = as_type<float>(v_836);
                v_838 = v_827 + v_837;
                v_839 = v_838;
            } else {
                v_839 = v_827;
            }
            v_840 = gp.act;
            v_841 = v_840 != 255u;
            if (v_841) {
                v_842 = gp.p0;
                v_843 = gp.p1;
                while (true) {
                    switch (v_840) {
                    default:
                    {
                        ApplyUnary_ret_16 = ApplyUnary_ret_15;
                        ApplyUnary_returned_3 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_844 = as_type<uint>(v_839);
                        v_845 = v_844 ^ 2147483648u;
                        v_846 = as_type<float>(v_845);
                        ApplyUnary_ret_16 = v_846;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_847 = as_type<uint>(v_839);
                        v_848 = v_847 & 2147483647u;
                        v_849 = as_type<float>(v_848);
                        ApplyUnary_ret_16 = v_849;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_850 = sqrt(v_839);
                        ApplyUnary_ret_16 = v_850;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_851 = 1.0f / v_839;
                        ApplyUnary_ret_16 = v_851;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_852 = exp(v_839);
                        ApplyUnary_ret_16 = v_852;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_853 = log(v_839);
                        ApplyUnary_ret_16 = v_853;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_854 = abs(v_839);
                        v_855 = min(v_854, 20.0f);
                        v_856 = ((-2.0f)) * v_855;
                        v_857 = exp(v_856);
                        v_858 = 1.0f - v_857;
                        v_859 = 1.0f + v_857;
                        v_860 = v_858 / v_859;
                        v_861 = v_839 < 0.0f;
                        if (v_861) {
                            v_862 = -v_860;
                            cond_44 = v_862;
                        } else {
                            v_863 = as_type<uint>(v_839);
                            v_864 = v_863 & 2139095040u;
                            v_865 = v_864 == 2139095040u;
                            if (v_865) {
                                v_866 = v_863 & 8388607u;
                                v_867 = v_866 != 0u;
                                sc_19 = v_867;
                            } else {
                                sc_19 = v_865;
                            }
                            if (sc_19) {
                                cond_45 = v_839;
                            } else {
                                cond_45 = v_860;
                            }
                            cond_44 = cond_45;
                        }
                        ApplyUnary_ret_16 = cond_44;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_868 = abs(v_839);
                            v_869 = v_868 >= 3.9f;
                            if (v_869) {
                                v_870 = v_839 < 0.0f;
                                if (v_870) {
                                    cond_46 = (-1.0f);
                                } else {
                                    cond_46 = 1.0f;
                                }
                                ErfF_ret_6 = cond_46;
                                break;
                            }
                            v_871 = v_868 * v_868;
                            v_872 = 2.0f * v_871;
                            t_13 = v_868;
                            s_12 = v_868;
                            n_6 = 0u;
                            while (true) {
                                v_873 = n_6 < 80u;
                                if (!(v_873)) {
                                    s_13 = s_12;
                                    break;
                                }
                                v_874 = t_13 * v_872;
                                t_14 = n_6;
                                v_875 = kErfInv[t_14];
                                v_876 = v_874 * v_875;
                                v_877 = s_12 + v_876;
                                v_878 = v_877 * (1e-08f);
                                v_879 = v_876 < v_878;
                                if (v_879) {
                                    s_13 = v_877;
                                    break;
                                }
                                v_880 = n_6 + 1u;
                                t_13 = v_876;
                                s_12 = v_877;
                                n_6 = v_880;
                            }
                            v_881 = -v_871;
                            v_882 = exp(v_881);
                            v_883 = 1.1283792f * v_882;
                            v_884 = v_883 * s_13;
                            v_885 = v_839 < 0.0f;
                            if (v_885) {
                                v_886 = -v_884;
                                cond_47 = v_886;
                            } else {
                                cond_47 = v_884;
                            }
                            ErfF_ret_6 = cond_47;
                            break;
                        }
                        ApplyUnary_ret_16 = ErfF_ret_6;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 9u:
                    {
                        v_887 = -v_839;
                        v_888 = exp(v_887);
                        v_889 = 1.0f + v_888;
                        v_890 = 1.0f / v_889;
                        ApplyUnary_ret_16 = v_890;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_891 = as_type<uint>(v_839);
                        v_892 = v_891 & 2139095040u;
                        v_893 = v_892 == 2139095040u;
                        if (v_893) {
                            v_894 = v_891 & 8388607u;
                            v_895 = v_894 != 0u;
                            sc_20 = v_895;
                        } else {
                            sc_20 = v_893;
                        }
                        if (sc_20) {
                            cond_48 = v_839;
                        } else {
                            v_896 = max(v_839, 0.0f);
                            cond_48 = v_896;
                        }
                        ApplyUnary_ret_16 = cond_48;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_897 = v_839 * 0.70710677f;
                        while (true) {
                            v_898 = abs(v_897);
                            v_899 = v_898 >= 3.9f;
                            if (v_899) {
                                v_900 = v_897 < 0.0f;
                                if (v_900) {
                                    cond_49 = (-1.0f);
                                } else {
                                    cond_49 = 1.0f;
                                }
                                ErfF_ret_7 = cond_49;
                                break;
                            }
                            v_901 = v_898 * v_898;
                            v_902 = 2.0f * v_901;
                            t_15 = v_898;
                            s_14 = v_898;
                            n_7 = 0u;
                            while (true) {
                                v_903 = n_7 < 80u;
                                if (!(v_903)) {
                                    s_15 = s_14;
                                    break;
                                }
                                v_904 = t_15 * v_902;
                                t_16 = n_7;
                                v_905 = kErfInv[t_16];
                                v_906 = v_904 * v_905;
                                v_907 = s_14 + v_906;
                                v_908 = v_907 * (1e-08f);
                                v_909 = v_906 < v_908;
                                if (v_909) {
                                    s_15 = v_907;
                                    break;
                                }
                                v_910 = n_7 + 1u;
                                t_15 = v_906;
                                s_14 = v_907;
                                n_7 = v_910;
                            }
                            v_911 = -v_901;
                            v_912 = exp(v_911);
                            v_913 = 1.1283792f * v_912;
                            v_914 = v_913 * s_15;
                            v_915 = v_897 < 0.0f;
                            if (v_915) {
                                v_916 = -v_914;
                                cond_50 = v_916;
                            } else {
                                cond_50 = v_914;
                            }
                            ErfF_ret_7 = cond_50;
                            break;
                        }
                        v_917 = 1.0f + ErfF_ret_7;
                        v_918 = v_839 * 0.5f;
                        v_919 = v_918 * v_917;
                        ApplyUnary_ret_16 = v_919;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_920 = v_839 * v_839;
                        v_921 = v_920 * v_839;
                        v_922 = 0.044715f * v_921;
                        v_923 = v_839 + v_922;
                        v_924 = 0.7978846f * v_923;
                        v_925 = abs(v_924);
                        v_926 = min(v_925, 20.0f);
                        v_927 = ((-2.0f)) * v_926;
                        v_928 = exp(v_927);
                        v_929 = 1.0f - v_928;
                        v_930 = 1.0f + v_928;
                        v_931 = v_929 / v_930;
                        v_932 = v_924 < 0.0f;
                        if (v_932) {
                            v_933 = -v_931;
                            cond_51 = v_933;
                        } else {
                            v_934 = as_type<uint>(v_924);
                            v_935 = v_934 & 2139095040u;
                            v_936 = v_935 == 2139095040u;
                            if (v_936) {
                                v_937 = v_934 & 8388607u;
                                v_938 = v_937 != 0u;
                                sc_21 = v_938;
                            } else {
                                sc_21 = v_936;
                            }
                            if (sc_21) {
                                cond_52 = v_924;
                            } else {
                                cond_52 = v_931;
                            }
                            cond_51 = cond_52;
                        }
                        v_939 = 1.0f + cond_51;
                        v_940 = 0.5f * v_839;
                        v_941 = v_940 * v_939;
                        ApplyUnary_ret_16 = v_941;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_942 = -v_839;
                        v_943 = exp(v_942);
                        v_944 = 1.0f + v_943;
                        v_945 = v_839 / v_944;
                        ApplyUnary_ret_16 = v_945;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_946 = v_842 * v_839;
                        v_947 = v_946 + v_843;
                        v_948 = min(1.0f, v_947);
                        v_949 = max(0.0f, v_948);
                        ApplyUnary_ret_16 = v_949;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_950 = precise::divide(v_839, 6.0f);
                        v_951 = v_950 + 0.5f;
                        v_952 = min(1.0f, v_951);
                        v_953 = max(0.0f, v_952);
                        v_954 = v_839 * v_953;
                        ApplyUnary_ret_16 = v_954;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_955 = max(v_839, v_842);
                        v_956 = min(v_955, v_843);
                        ApplyUnary_ret_16 = v_956;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_957 = v_839 >= 0.0f;
                        if (v_957) {
                            cond_53 = v_839;
                        } else {
                            v_958 = v_842 * v_839;
                            cond_53 = v_958;
                        }
                        ApplyUnary_ret_16 = cond_53;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned_3) {
                        ApplyUnary_ret_17 = ApplyUnary_ret_16;
                        break;
                    }
                    ApplyUnary_ret_17 = v_839;
                    break;
                }
                ApplyUnary_ret_18 = ApplyUnary_ret_17;
                v_959 = ApplyUnary_ret_17;
            } else {
                ApplyUnary_ret_18 = ApplyUnary_ret_15;
                v_959 = v_839;
            }
            v_960 = v_816 * 4u;
            v_961 = v_960 >> 2u;
            v_962 = as_type<uint>(v_959);
            GC.data[v_961] = v_962;
            ApplyUnary_ret_19 = ApplyUnary_ret_18;
        } else {
            ApplyUnary_ret_19 = ApplyUnary_ret_15;
        }
        v_963 = i_4 + 1u;
        ApplyUnary_ret_15 = ApplyUnary_ret_19;
        i_4 = v_963;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    return;
}

kernel void GemmCoopBF16(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(4)]],
    uint3 GemmCoopBF16_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmCoopBF16_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1280> As;
    threadgroup array<float, 1088> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 GemmCoopBF16_gid = uint3(GemmCoopBF16_gid_in);
    thread uint3 GemmCoopBF16_tid = uint3(GemmCoopBF16_tid_in);
    array<float, 80> v_964;
    uint3 v_965;
    uint3 v_966;
    uint v_967;
    v_964 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_964;
    v_965 = GemmCoopBF16_gid;
    v_966 = GemmCoopBF16_tid;
    v_967 = v_966.x;
    GemmCoopMain(v_965, v_967, kErfInv, gp, GA, GB, GC, GBias, As, Bs, Cs);
    return;
}

