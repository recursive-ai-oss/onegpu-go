// OneShader: Metal Shading Language 3.1 or newer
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
struct CoopMatrix_bfloat_16x16_A {
    simdgroup_matrix<bfloat, 8, 8> t[4];
};
struct CoopMatrix_bfloat_16x16_B {
    simdgroup_matrix<bfloat, 8, 8> t[4];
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

CoopMatrix_bfloat_16x16_A coopZero_CoopMatrix_bfloat_16x16_A()
{
    CoopMatrix_bfloat_16x16_A r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<bfloat, 8, 8>(bfloat(0.0f));
    return r;
}

CoopMatrix_bfloat_16x16_B coopZero_CoopMatrix_bfloat_16x16_B()
{
    CoopMatrix_bfloat_16x16_B r;
    for (uint i = 0; i < 4; i++) r.t[i] = make_filled_simdgroup_matrix<bfloat, 8, 8>(bfloat(0.0f));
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
    threadgroup array<bfloat, 2560>& As,
    threadgroup array<bfloat, 2304>& Bs,
    threadgroup array<float, 1024>& Cs)
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    CoopMatrix_float_16x16_Acc acc00;
    CoopMatrix_float_16x16_Acc acc01;
    CoopMatrix_float_16x16_Acc acc10;
    CoopMatrix_float_16x16_Acc acc11;
    CoopMatrix_bfloat_16x16_A a0;
    CoopMatrix_bfloat_16x16_A a1;
    CoopMatrix_bfloat_16x16_B b0;
    CoopMatrix_bfloat_16x16_B b1;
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
    bfloat v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    float v_73;
    bfloat v_74;
    uint v_75;
    uint v_76;
    uint v_77;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    bool v_82;
    uint v_83;
    bool v_84;
    bool sc_1;
    uint v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    bool v_94;
    uint v_95;
    uint cond_1;
    uint lo_1;
    uint hi_1;
    uint v_96;
    float v_97;
    bfloat v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    float v_102;
    bfloat v_103;
    uint v_104;
    uint v_105;
    uint v_106;
    uint h;
    bool v_107;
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
    bool v_118;
    bool v_119;
    bool sc_2;
    uint v_120;
    uint v_121;
    uint cond_2;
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
    uint v_132;
    uint v_133;
    uint bits;
    uint v_134;
    float v_135;
    bfloat v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    bool v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    bool v_147;
    uint v_148;
    bool v_149;
    bool sc_3;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    uint v_156;
    uint v_157;
    uint v_158;
    bool v_159;
    uint v_160;
    uint cond_3;
    uint lo_2;
    uint hi_2;
    uint v_161;
    float v_162;
    bfloat v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    float v_167;
    bfloat v_168;
    uint v_169;
    uint v_170;
    uint v_171;
    uint v_172;
    uint v_173;
    uint v_174;
    uint v_175;
    uint v_176;
    bool v_177;
    bool v_178;
    bool sc_4;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    bool v_187;
    uint v_188;
    uint cond_4;
    uint lo_3;
    uint hi_3;
    uint v_189;
    float v_190;
    bfloat v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    float v_195;
    bfloat v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    uint h_1;
    bool v_200;
    uint v_201;
    uint v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    uint v_207;
    uint v_208;
    uint v_209;
    bool v_210;
    uint v_211;
    bool v_212;
    bool sc_5;
    uint v_213;
    uint v_214;
    uint cond_5;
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
    uint bits_1;
    uint v_227;
    float v_228;
    bfloat v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    uint s;
    bool v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    CoopMatrix_bfloat_16x16_A v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    CoopMatrix_bfloat_16x16_A v_243;
    uint v_244;
    uint v_245;
    uint v_246;
    CoopMatrix_bfloat_16x16_B v_247;
    uint v_248;
    CoopMatrix_bfloat_16x16_B v_249;
    CoopMatrix_bfloat_16x16_A v_250;
    CoopMatrix_bfloat_16x16_B v_251;
    CoopMatrix_float_16x16_Acc v_252;
    CoopMatrix_float_16x16_Acc v_253;
    CoopMatrix_bfloat_16x16_A v_254;
    CoopMatrix_bfloat_16x16_B v_255;
    CoopMatrix_float_16x16_Acc v_256;
    CoopMatrix_float_16x16_Acc v_257;
    CoopMatrix_bfloat_16x16_A v_258;
    CoopMatrix_bfloat_16x16_B v_259;
    CoopMatrix_float_16x16_Acc v_260;
    CoopMatrix_float_16x16_Acc v_261;
    CoopMatrix_bfloat_16x16_A v_262;
    CoopMatrix_bfloat_16x16_B v_263;
    CoopMatrix_float_16x16_Acc v_264;
    CoopMatrix_float_16x16_Acc v_265;
    uint v_266;
    uint v_267;
    uint v_268;
    CoopMatrix_float_16x16_Acc v_269;
    float ApplyUnary_ret;
    uint i_1;
    bool v_270;
    uint v_271;
    uint v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    uint v_276;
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
    bool v_288;
    uint v_289;
    bool v_290;
    bool sc_6;
    uint v_291;
    uint v_292;
    float v_293;
    uint v_294;
    uint v_295;
    uint v_296;
    uint v_297;
    float v_298;
    float v_299;
    float v_300;
    bool v_301;
    uint v_302;
    uint v_303;
    uint v_304;
    float v_305;
    float v_306;
    float v_307;
    float v_308;
    uint v_309;
    bool v_310;
    uint v_311;
    uint v_312;
    bool v_313;
    uint cond_6;
    uint v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    float v_318;
    float v_319;
    float v_320;
    uint v_321;
    bool v_322;
    float v_323;
    float v_324;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_325;
    uint v_326;
    float v_327;
    uint v_328;
    uint v_329;
    float v_330;
    float v_331;
    float v_332;
    float v_333;
    float v_334;
    float v_335;
    float v_336;
    float v_337;
    float v_338;
    float v_339;
    float v_340;
    float v_341;
    bool v_342;
    float v_343;
    float cond_7;
    uint v_344;
    uint v_345;
    bool v_346;
    uint v_347;
    bool v_348;
    bool sc_7;
    float cond_8;
    float v_349;
    bool v_350;
    bool v_351;
    float cond_9;
    float ErfF_ret;
    float v_352;
    float v_353;
    float t_1;
    float s_1;
    uint n;
    bool v_354;
    float s_2;
    float v_355;
    uint t_2;
    float v_356;
    float v_357;
    float v_358;
    float v_359;
    bool v_360;
    uint v_361;
    float v_362;
    float v_363;
    float v_364;
    float v_365;
    bool v_366;
    float v_367;
    float cond_10;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    uint v_372;
    uint v_373;
    bool v_374;
    uint v_375;
    bool v_376;
    bool sc_8;
    float cond_11;
    float v_377;
    float v_378;
    float v_379;
    bool v_380;
    bool v_381;
    float cond_12;
    float ErfF_ret_1;
    float v_382;
    float v_383;
    float t_3;
    float s_3;
    uint n_1;
    bool v_384;
    float s_4;
    float v_385;
    uint t_4;
    float v_386;
    float v_387;
    float v_388;
    float v_389;
    bool v_390;
    uint v_391;
    float v_392;
    float v_393;
    float v_394;
    float v_395;
    bool v_396;
    float v_397;
    float cond_13;
    float v_398;
    float v_399;
    float v_400;
    float v_401;
    float v_402;
    float v_403;
    float v_404;
    float v_405;
    float v_406;
    float v_407;
    float v_408;
    float v_409;
    float v_410;
    float v_411;
    float v_412;
    bool v_413;
    float v_414;
    float cond_14;
    uint v_415;
    uint v_416;
    bool v_417;
    uint v_418;
    bool v_419;
    bool sc_9;
    float cond_15;
    float v_420;
    float v_421;
    float v_422;
    float v_423;
    float v_424;
    float v_425;
    float v_426;
    float v_427;
    float v_428;
    float v_429;
    float v_430;
    float v_431;
    float v_432;
    float v_433;
    float v_434;
    float v_435;
    float v_436;
    float v_437;
    bool v_438;
    float cond_16;
    float v_439;
    float ApplyUnary_ret_2;
    float ApplyUnary_ret_3;
    float v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    float ApplyUnary_ret_4;
    uint v_444;
    CoopMatrix_float_16x16_Acc v_445;
    float ApplyUnary_ret_5;
    uint i_2;
    bool v_446;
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
    uint v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    bool v_465;
    uint v_466;
    bool v_467;
    bool sc_10;
    uint v_468;
    uint v_469;
    float v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    uint v_474;
    float v_475;
    float v_476;
    float v_477;
    bool v_478;
    uint v_479;
    uint v_480;
    uint v_481;
    float v_482;
    float v_483;
    float v_484;
    float v_485;
    uint v_486;
    bool v_487;
    uint v_488;
    uint v_489;
    bool v_490;
    uint cond_17;
    uint v_491;
    uint v_492;
    uint v_493;
    uint v_494;
    float v_495;
    float v_496;
    float v_497;
    uint v_498;
    bool v_499;
    float v_500;
    float v_501;
    float ApplyUnary_ret_6;
    bool ApplyUnary_returned_1;
    uint v_502;
    uint v_503;
    float v_504;
    uint v_505;
    uint v_506;
    float v_507;
    float v_508;
    float v_509;
    float v_510;
    float v_511;
    float v_512;
    float v_513;
    float v_514;
    float v_515;
    float v_516;
    float v_517;
    float v_518;
    bool v_519;
    float v_520;
    float cond_18;
    uint v_521;
    uint v_522;
    bool v_523;
    uint v_524;
    bool v_525;
    bool sc_11;
    float cond_19;
    float v_526;
    bool v_527;
    bool v_528;
    float cond_20;
    float ErfF_ret_2;
    float v_529;
    float v_530;
    float t_5;
    float s_5;
    uint n_2;
    bool v_531;
    float s_6;
    float v_532;
    uint t_6;
    float v_533;
    float v_534;
    float v_535;
    float v_536;
    bool v_537;
    uint v_538;
    float v_539;
    float v_540;
    float v_541;
    float v_542;
    bool v_543;
    float v_544;
    float cond_21;
    float v_545;
    float v_546;
    float v_547;
    float v_548;
    uint v_549;
    uint v_550;
    bool v_551;
    uint v_552;
    bool v_553;
    bool sc_12;
    float cond_22;
    float v_554;
    float v_555;
    float v_556;
    bool v_557;
    bool v_558;
    float cond_23;
    float ErfF_ret_3;
    float v_559;
    float v_560;
    float t_7;
    float s_7;
    uint n_3;
    bool v_561;
    float s_8;
    float v_562;
    uint t_8;
    float v_563;
    float v_564;
    float v_565;
    float v_566;
    bool v_567;
    uint v_568;
    float v_569;
    float v_570;
    float v_571;
    float v_572;
    bool v_573;
    float v_574;
    float cond_24;
    float v_575;
    float v_576;
    float v_577;
    float v_578;
    float v_579;
    float v_580;
    float v_581;
    float v_582;
    float v_583;
    float v_584;
    float v_585;
    float v_586;
    float v_587;
    float v_588;
    float v_589;
    bool v_590;
    float v_591;
    float cond_25;
    uint v_592;
    uint v_593;
    bool v_594;
    uint v_595;
    bool v_596;
    bool sc_13;
    float cond_26;
    float v_597;
    float v_598;
    float v_599;
    float v_600;
    float v_601;
    float v_602;
    float v_603;
    float v_604;
    float v_605;
    float v_606;
    float v_607;
    float v_608;
    float v_609;
    float v_610;
    float v_611;
    float v_612;
    float v_613;
    float v_614;
    bool v_615;
    float cond_27;
    float v_616;
    float ApplyUnary_ret_7;
    float ApplyUnary_ret_8;
    float v_617;
    uint v_618;
    uint v_619;
    uint v_620;
    float ApplyUnary_ret_9;
    uint v_621;
    CoopMatrix_float_16x16_Acc v_622;
    float ApplyUnary_ret_10;
    uint i_3;
    bool v_623;
    uint v_624;
    uint v_625;
    uint v_626;
    uint v_627;
    uint v_628;
    uint v_629;
    uint v_630;
    uint v_631;
    uint v_632;
    uint v_633;
    uint v_634;
    uint v_635;
    uint v_636;
    uint v_637;
    uint v_638;
    uint v_639;
    uint v_640;
    uint v_641;
    bool v_642;
    uint v_643;
    bool v_644;
    bool sc_14;
    uint v_645;
    uint v_646;
    float v_647;
    uint v_648;
    uint v_649;
    uint v_650;
    uint v_651;
    float v_652;
    float v_653;
    float v_654;
    bool v_655;
    uint v_656;
    uint v_657;
    uint v_658;
    float v_659;
    float v_660;
    float v_661;
    float v_662;
    uint v_663;
    bool v_664;
    uint v_665;
    uint v_666;
    bool v_667;
    uint cond_28;
    uint v_668;
    uint v_669;
    uint v_670;
    uint v_671;
    float v_672;
    float v_673;
    float v_674;
    uint v_675;
    bool v_676;
    float v_677;
    float v_678;
    float ApplyUnary_ret_11;
    bool ApplyUnary_returned_2;
    uint v_679;
    uint v_680;
    float v_681;
    uint v_682;
    uint v_683;
    float v_684;
    float v_685;
    float v_686;
    float v_687;
    float v_688;
    float v_689;
    float v_690;
    float v_691;
    float v_692;
    float v_693;
    float v_694;
    float v_695;
    bool v_696;
    float v_697;
    float cond_29;
    uint v_698;
    uint v_699;
    bool v_700;
    uint v_701;
    bool v_702;
    bool sc_15;
    float cond_30;
    float v_703;
    bool v_704;
    bool v_705;
    float cond_31;
    float ErfF_ret_4;
    float v_706;
    float v_707;
    float t_9;
    float s_9;
    uint n_4;
    bool v_708;
    float s_10;
    float v_709;
    uint t_10;
    float v_710;
    float v_711;
    float v_712;
    float v_713;
    bool v_714;
    uint v_715;
    float v_716;
    float v_717;
    float v_718;
    float v_719;
    bool v_720;
    float v_721;
    float cond_32;
    float v_722;
    float v_723;
    float v_724;
    float v_725;
    uint v_726;
    uint v_727;
    bool v_728;
    uint v_729;
    bool v_730;
    bool sc_16;
    float cond_33;
    float v_731;
    float v_732;
    float v_733;
    bool v_734;
    bool v_735;
    float cond_34;
    float ErfF_ret_5;
    float v_736;
    float v_737;
    float t_11;
    float s_11;
    uint n_5;
    bool v_738;
    float s_12;
    float v_739;
    uint t_12;
    float v_740;
    float v_741;
    float v_742;
    float v_743;
    bool v_744;
    uint v_745;
    float v_746;
    float v_747;
    float v_748;
    float v_749;
    bool v_750;
    float v_751;
    float cond_35;
    float v_752;
    float v_753;
    float v_754;
    float v_755;
    float v_756;
    float v_757;
    float v_758;
    float v_759;
    float v_760;
    float v_761;
    float v_762;
    float v_763;
    float v_764;
    float v_765;
    float v_766;
    bool v_767;
    float v_768;
    float cond_36;
    uint v_769;
    uint v_770;
    bool v_771;
    uint v_772;
    bool v_773;
    bool sc_17;
    float cond_37;
    float v_774;
    float v_775;
    float v_776;
    float v_777;
    float v_778;
    float v_779;
    float v_780;
    float v_781;
    float v_782;
    float v_783;
    float v_784;
    float v_785;
    float v_786;
    float v_787;
    float v_788;
    float v_789;
    float v_790;
    float v_791;
    bool v_792;
    float cond_38;
    float v_793;
    float ApplyUnary_ret_12;
    float ApplyUnary_ret_13;
    float v_794;
    uint v_795;
    uint v_796;
    uint v_797;
    float ApplyUnary_ret_14;
    uint v_798;
    CoopMatrix_float_16x16_Acc v_799;
    float ApplyUnary_ret_15;
    uint i_4;
    bool v_800;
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
    uint v_813;
    uint v_814;
    uint v_815;
    uint v_816;
    uint v_817;
    uint v_818;
    uint v_819;
    bool v_820;
    uint v_821;
    bool v_822;
    bool sc_18;
    uint v_823;
    uint v_824;
    float v_825;
    uint v_826;
    uint v_827;
    uint v_828;
    uint v_829;
    float v_830;
    float v_831;
    float v_832;
    bool v_833;
    uint v_834;
    uint v_835;
    uint v_836;
    float v_837;
    float v_838;
    float v_839;
    float v_840;
    uint v_841;
    bool v_842;
    uint v_843;
    uint v_844;
    bool v_845;
    uint cond_39;
    uint v_846;
    uint v_847;
    uint v_848;
    uint v_849;
    float v_850;
    float v_851;
    float v_852;
    uint v_853;
    bool v_854;
    float v_855;
    float v_856;
    float ApplyUnary_ret_16;
    bool ApplyUnary_returned_3;
    uint v_857;
    uint v_858;
    float v_859;
    uint v_860;
    uint v_861;
    float v_862;
    float v_863;
    float v_864;
    float v_865;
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
    float cond_40;
    uint v_876;
    uint v_877;
    bool v_878;
    uint v_879;
    bool v_880;
    bool sc_19;
    float cond_41;
    float v_881;
    bool v_882;
    bool v_883;
    float cond_42;
    float ErfF_ret_6;
    float v_884;
    float v_885;
    float t_13;
    float s_13;
    uint n_6;
    bool v_886;
    float s_14;
    float v_887;
    uint t_14;
    float v_888;
    float v_889;
    float v_890;
    float v_891;
    bool v_892;
    uint v_893;
    float v_894;
    float v_895;
    float v_896;
    float v_897;
    bool v_898;
    float v_899;
    float cond_43;
    float v_900;
    float v_901;
    float v_902;
    float v_903;
    uint v_904;
    uint v_905;
    bool v_906;
    uint v_907;
    bool v_908;
    bool sc_20;
    float cond_44;
    float v_909;
    float v_910;
    float v_911;
    bool v_912;
    bool v_913;
    float cond_45;
    float ErfF_ret_7;
    float v_914;
    float v_915;
    float t_15;
    float s_15;
    uint n_7;
    bool v_916;
    float s_16;
    float v_917;
    uint t_16;
    float v_918;
    float v_919;
    float v_920;
    float v_921;
    bool v_922;
    uint v_923;
    float v_924;
    float v_925;
    float v_926;
    float v_927;
    bool v_928;
    float v_929;
    float cond_46;
    float v_930;
    float v_931;
    float v_932;
    float v_933;
    float v_934;
    float v_935;
    float v_936;
    float v_937;
    float v_938;
    float v_939;
    float v_940;
    float v_941;
    float v_942;
    float v_943;
    float v_944;
    bool v_945;
    float v_946;
    float cond_47;
    uint v_947;
    uint v_948;
    bool v_949;
    uint v_950;
    bool v_951;
    bool sc_21;
    float cond_48;
    float v_952;
    float v_953;
    float v_954;
    float v_955;
    float v_956;
    float v_957;
    float v_958;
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
    bool v_970;
    float cond_49;
    float v_971;
    float ApplyUnary_ret_17;
    float ApplyUnary_ret_18;
    float v_972;
    uint v_973;
    uint v_974;
    uint v_975;
    float ApplyUnary_ret_19;
    uint v_976;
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
            v_44 = i < 8u;
            if (!(v_44)) {
                break;
            }
            v_45 = i * 128u;
            v_46 = t + v_45;
            if (v_37) {
                v_47 = !v_19;
                if (v_47) {
                    v_48 = v_46 / 16u;
                    v_49 = v_46 % 16u;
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
                    v_69 = bfloat(v_68);
                    v_70 = v_48 * 40u;
                    v_71 = v_70 + v_50;
                    As[v_71] = v_69;
                    v_72 = hi << 16u;
                    v_73 = as_type<float>(v_72);
                    v_74 = bfloat(v_73);
                    v_75 = v_71 + 1u;
                    As[v_75] = v_74;
                } else {
                    v_76 = v_46 / 32u;
                    v_77 = v_46 % 32u;
                    v_78 = v_77 * 2u;
                    v_79 = k0 + v_76;
                    v_80 = v_10 * 64u;
                    v_81 = v_80 + v_78;
                    v_82 = v_79 < v_42;
                    if (v_82) {
                        v_83 = gp.m;
                        v_84 = v_81 < v_83;
                        sc_1 = v_84;
                    } else {
                        sc_1 = v_82;
                    }
                    if (sc_1) {
                        v_85 = v_79 * v_34;
                        v_86 = v_25 + v_85;
                        v_87 = v_86 + v_81;
                        v_88 = v_87 * 2u;
                        v_89 = v_88 >> 2u;
                        v_90 = GA.data[v_89];
                        v_91 = v_90 & 65535u;
                        v_92 = v_81 + 1u;
                        v_93 = gp.m;
                        v_94 = v_92 < v_93;
                        if (v_94) {
                            v_95 = v_90 >> 16u;
                            cond_1 = v_95;
                        } else {
                            cond_1 = 0u;
                        }
                        lo_1 = v_91;
                        hi_1 = cond_1;
                    } else {
                        lo_1 = 0u;
                        hi_1 = 0u;
                    }
                    v_96 = lo_1 << 16u;
                    v_97 = as_type<float>(v_96);
                    v_98 = bfloat(v_97);
                    v_99 = v_78 * 40u;
                    v_100 = v_99 + v_76;
                    As[v_100] = v_98;
                    v_101 = hi_1 << 16u;
                    v_102 = as_type<float>(v_101);
                    v_103 = bfloat(v_102);
                    v_104 = v_78 + 1u;
                    v_105 = v_104 * 40u;
                    v_106 = v_105 + v_76;
                    As[v_106] = v_103;
                }
            } else {
                h = 0u;
                while (true) {
                    v_107 = h < 2u;
                    if (!(v_107)) {
                        break;
                    }
                    v_108 = i * 2u;
                    v_109 = v_108 + h;
                    v_110 = v_109 * 128u;
                    v_111 = t + v_110;
                    v_112 = v_111 / 32u;
                    v_113 = v_111 % 32u;
                    v_114 = v_10 * 64u;
                    v_115 = v_114 + v_112;
                    v_116 = k0 + v_113;
                    v_117 = gp.m;
                    v_118 = v_115 < v_117;
                    if (v_118) {
                        v_119 = v_116 < v_42;
                        sc_2 = v_119;
                    } else {
                        sc_2 = v_118;
                    }
                    if (sc_2) {
                        if (v_19) {
                            v_120 = v_116 * v_34;
                            v_121 = v_120 + v_115;
                            cond_2 = v_121;
                        } else {
                            v_122 = v_115 * v_34;
                            v_123 = v_122 + v_116;
                            cond_2 = v_123;
                        }
                        v_124 = v_25 + cond_2;
                        while (true) {
                            v_125 = v_124 >> 1u;
                            v_126 = v_125 * 4u;
                            v_127 = v_126 >> 2u;
                            v_128 = GA.data[v_127];
                            v_129 = v_124 & 1u;
                            v_130 = v_129 * 16u;
                            v_131 = v_130 & 31u;
                            v_132 = v_128 >> ((v_131 & 31u));
                            v_133 = v_132 & 65535u;
                            break;
                        }
                        bits = v_133;
                    } else {
                        bits = 0u;
                    }
                    v_134 = bits << 16u;
                    v_135 = as_type<float>(v_134);
                    v_136 = bfloat(v_135);
                    v_137 = v_112 * 40u;
                    v_138 = v_137 + v_113;
                    As[v_138] = v_136;
                    v_139 = h + 1u;
                    h = v_139;
                }
            }
            if (v_41) {
                v_140 = !v_21;
                if (v_140) {
                    v_141 = v_46 / 32u;
                    v_142 = v_46 % 32u;
                    v_143 = v_142 * 2u;
                    v_144 = k0 + v_141;
                    v_145 = v_11 * 64u;
                    v_146 = v_145 + v_143;
                    v_147 = v_144 < v_42;
                    if (v_147) {
                        v_148 = gp.n;
                        v_149 = v_146 < v_148;
                        sc_3 = v_149;
                    } else {
                        sc_3 = v_147;
                    }
                    if (sc_3) {
                        v_150 = v_144 * v_38;
                        v_151 = v_29 + v_150;
                        v_152 = v_151 + v_146;
                        v_153 = v_152 * 2u;
                        v_154 = v_153 >> 2u;
                        v_155 = GB.data[v_154];
                        v_156 = v_155 & 65535u;
                        v_157 = v_146 + 1u;
                        v_158 = gp.n;
                        v_159 = v_157 < v_158;
                        if (v_159) {
                            v_160 = v_155 >> 16u;
                            cond_3 = v_160;
                        } else {
                            cond_3 = 0u;
                        }
                        lo_2 = v_156;
                        hi_2 = cond_3;
                    } else {
                        lo_2 = 0u;
                        hi_2 = 0u;
                    }
                    v_161 = lo_2 << 16u;
                    v_162 = as_type<float>(v_161);
                    v_163 = bfloat(v_162);
                    v_164 = v_141 * 72u;
                    v_165 = v_164 + v_143;
                    Bs[v_165] = v_163;
                    v_166 = hi_2 << 16u;
                    v_167 = as_type<float>(v_166);
                    v_168 = bfloat(v_167);
                    v_169 = v_165 + 1u;
                    Bs[v_169] = v_168;
                } else {
                    v_170 = v_46 / 16u;
                    v_171 = v_46 % 16u;
                    v_172 = v_171 * 2u;
                    v_173 = v_11 * 64u;
                    v_174 = v_173 + v_170;
                    v_175 = k0 + v_172;
                    v_176 = gp.n;
                    v_177 = v_174 < v_176;
                    if (v_177) {
                        v_178 = v_175 < v_42;
                        sc_4 = v_178;
                    } else {
                        sc_4 = v_177;
                    }
                    if (sc_4) {
                        v_179 = v_174 * v_38;
                        v_180 = v_29 + v_179;
                        v_181 = v_180 + v_175;
                        v_182 = v_181 * 2u;
                        v_183 = v_182 >> 2u;
                        v_184 = GB.data[v_183];
                        v_185 = v_184 & 65535u;
                        v_186 = v_175 + 1u;
                        v_187 = v_186 < v_42;
                        if (v_187) {
                            v_188 = v_184 >> 16u;
                            cond_4 = v_188;
                        } else {
                            cond_4 = 0u;
                        }
                        lo_3 = v_185;
                        hi_3 = cond_4;
                    } else {
                        lo_3 = 0u;
                        hi_3 = 0u;
                    }
                    v_189 = lo_3 << 16u;
                    v_190 = as_type<float>(v_189);
                    v_191 = bfloat(v_190);
                    v_192 = v_172 * 72u;
                    v_193 = v_192 + v_170;
                    Bs[v_193] = v_191;
                    v_194 = hi_3 << 16u;
                    v_195 = as_type<float>(v_194);
                    v_196 = bfloat(v_195);
                    v_197 = v_172 + 1u;
                    v_198 = v_197 * 72u;
                    v_199 = v_198 + v_170;
                    Bs[v_199] = v_196;
                }
            } else {
                h_1 = 0u;
                while (true) {
                    v_200 = h_1 < 2u;
                    if (!(v_200)) {
                        break;
                    }
                    v_201 = i * 2u;
                    v_202 = v_201 + h_1;
                    v_203 = v_202 * 128u;
                    v_204 = t + v_203;
                    v_205 = v_204 / 64u;
                    v_206 = v_204 % 64u;
                    v_207 = k0 + v_205;
                    v_208 = v_11 * 64u;
                    v_209 = v_208 + v_206;
                    v_210 = v_207 < v_42;
                    if (v_210) {
                        v_211 = gp.n;
                        v_212 = v_209 < v_211;
                        sc_5 = v_212;
                    } else {
                        sc_5 = v_210;
                    }
                    if (sc_5) {
                        if (v_21) {
                            v_213 = v_209 * v_38;
                            v_214 = v_213 + v_207;
                            cond_5 = v_214;
                        } else {
                            v_215 = v_207 * v_38;
                            v_216 = v_215 + v_209;
                            cond_5 = v_216;
                        }
                        v_217 = v_29 + cond_5;
                        while (true) {
                            v_218 = v_217 >> 1u;
                            v_219 = v_218 * 4u;
                            v_220 = v_219 >> 2u;
                            v_221 = GB.data[v_220];
                            v_222 = v_217 & 1u;
                            v_223 = v_222 * 16u;
                            v_224 = v_223 & 31u;
                            v_225 = v_221 >> ((v_224 & 31u));
                            v_226 = v_225 & 65535u;
                            break;
                        }
                        bits_1 = v_226;
                    } else {
                        bits_1 = 0u;
                    }
                    v_227 = bits_1 << 16u;
                    v_228 = as_type<float>(v_227);
                    v_229 = bfloat(v_228);
                    v_230 = v_205 * 72u;
                    v_231 = v_230 + v_206;
                    Bs[v_231] = v_229;
                    v_232 = h_1 + 1u;
                    h_1 = v_232;
                }
            }
            v_233 = i + 1u;
            i = v_233;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s = 0u;
        while (true) {
            v_234 = s < 2u;
            if (!(v_234)) {
                break;
            }
            a0 = coopZero_CoopMatrix_bfloat_16x16_A();
            a1 = coopZero_CoopMatrix_bfloat_16x16_A();
            b0 = coopZero_CoopMatrix_bfloat_16x16_B();
            b1 = coopZero_CoopMatrix_bfloat_16x16_B();
            v_235 = v_15 * 32u;
            v_236 = v_235 * 40u;
            v_237 = s * 16u;
            v_238 = v_236 + v_237;
            for (uint i1 = 0; i1 < 2; i1++) {
                for (uint j2 = 0; j2 < 2; j2++) {
                    simdgroup_load(v_239.t[i1 * 2 + j2], &(As[v_238]) + (i1 * 8) * 40u + j2 * 8, ulong(40u));
                }
            }
            a0 = v_239;
            v_240 = v_235 + 16u;
            v_241 = v_240 * 40u;
            v_242 = v_241 + v_237;
            for (uint i3 = 0; i3 < 2; i3++) {
                for (uint j4 = 0; j4 < 2; j4++) {
                    simdgroup_load(v_243.t[i3 * 2 + j4], &(As[v_242]) + (i3 * 8) * 40u + j4 * 8, ulong(40u));
                }
            }
            a1 = v_243;
            v_244 = v_237 * 72u;
            v_245 = v_16 * 32u;
            v_246 = v_244 + v_245;
            for (uint i5 = 0; i5 < 2; i5++) {
                for (uint j6 = 0; j6 < 2; j6++) {
                    simdgroup_load(v_247.t[i5 * 2 + j6], &(Bs[v_246]) + (i5 * 8) * 72u + j6 * 8, ulong(72u));
                }
            }
            b0 = v_247;
            v_248 = v_246 + 16u;
            for (uint i7 = 0; i7 < 2; i7++) {
                for (uint j8 = 0; j8 < 2; j8++) {
                    simdgroup_load(v_249.t[i7 * 2 + j8], &(Bs[v_248]) + (i7 * 8) * 72u + j8 * 8, ulong(72u));
                }
            }
            b1 = v_249;
            v_250 = a0;
            v_251 = b0;
            v_252 = acc00;
            for (uint i9 = 0; i9 < 2; i9++) {
                for (uint j10 = 0; j10 < 2; j10++) {
                    auto acc = v_252.t[i9 * 2 + j10];
                    for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_250.t[i9 * 2 + k11], v_251.t[k11 * 2 + j10], acc);
                    v_253.t[i9 * 2 + j10] = acc;
                }
            }
            acc00 = v_253;
            v_254 = a0;
            v_255 = b1;
            v_256 = acc01;
            for (uint i12 = 0; i12 < 2; i12++) {
                for (uint j13 = 0; j13 < 2; j13++) {
                    auto acc = v_256.t[i12 * 2 + j13];
                    for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_254.t[i12 * 2 + k14], v_255.t[k14 * 2 + j13], acc);
                    v_257.t[i12 * 2 + j13] = acc;
                }
            }
            acc01 = v_257;
            v_258 = a1;
            v_259 = b0;
            v_260 = acc10;
            for (uint i15 = 0; i15 < 2; i15++) {
                for (uint j16 = 0; j16 < 2; j16++) {
                    auto acc = v_260.t[i15 * 2 + j16];
                    for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_258.t[i15 * 2 + k17], v_259.t[k17 * 2 + j16], acc);
                    v_261.t[i15 * 2 + j16] = acc;
                }
            }
            acc10 = v_261;
            v_262 = a1;
            v_263 = b1;
            v_264 = acc11;
            for (uint i18 = 0; i18 < 2; i18++) {
                for (uint j19 = 0; j19 < 2; j19++) {
                    auto acc = v_264.t[i18 * 2 + j19];
                    for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_262.t[i18 * 2 + k20], v_263.t[k20 * 2 + j19], acc);
                    v_265.t[i18 * 2 + j19] = acc;
                }
            }
            acc11 = v_265;
            v_266 = s + 1u;
            s = v_266;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_267 = k0 + 32u;
        k0 = v_267;
    }
    v_268 = v_14 * 256u;
    v_269 = acc00;
    for (uint i21 = 0; i21 < 2; i21++) {
        for (uint j22 = 0; j22 < 2; j22++) {
            simdgroup_store(v_269.t[i21 * 2 + j22], &(Cs[v_268]) + (i21 * 8) * 16u + j22 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret = 0.0f;
    i_1 = 0u;
    while (true) {
        v_270 = i_1 < 8u;
        if (!(v_270)) {
            break;
        }
        v_271 = i_1 * 128u;
        v_272 = t + v_271;
        v_273 = v_272 / 256u;
        v_274 = v_272 % 256u;
        v_275 = v_273 / 2u;
        v_276 = v_275 * 32u;
        v_277 = v_274 / 16u;
        v_278 = v_276 + v_277;
        v_279 = v_273 % 2u;
        v_280 = v_279 * 32u;
        v_281 = v_274 % 16u;
        v_282 = v_280 + v_281;
        v_283 = v_10 * 64u;
        v_284 = v_283 + v_278;
        v_285 = v_11 * 64u;
        v_286 = v_285 + v_282;
        v_287 = gp.m;
        v_288 = v_284 < v_287;
        if (v_288) {
            v_289 = gp.n;
            v_290 = v_286 < v_289;
            sc_6 = v_290;
        } else {
            sc_6 = v_288;
        }
        if (sc_6) {
            v_291 = v_273 * 256u;
            v_292 = v_291 + v_274;
            v_293 = Cs[v_292];
            v_294 = gp.ldc;
            v_295 = v_284 * v_294;
            v_296 = v_33 + v_295;
            v_297 = v_296 + v_286;
            v_298 = gp.alpha;
            v_299 = v_298 * v_293;
            v_300 = gp.beta;
            v_301 = v_300 != 0.0f;
            if (v_301) {
                v_302 = v_297 * 4u;
                v_303 = v_302 >> 2u;
                v_304 = GC.data[v_303];
                v_305 = as_type<float>(v_304);
                v_306 = v_300 * v_305;
                v_307 = v_299 + v_306;
                v_308 = v_307;
            } else {
                v_308 = v_299;
            }
            v_309 = gp.hasBias;
            v_310 = v_309 != 0u;
            if (v_310) {
                v_311 = gp.biasOff;
                v_312 = gp.biasRow;
                v_313 = v_312 != 0u;
                if (v_313) {
                    cond_6 = v_284;
                } else {
                    cond_6 = v_286;
                }
                v_314 = v_311 + cond_6;
                v_315 = v_314 * 4u;
                v_316 = v_315 >> 2u;
                v_317 = GBias.data[v_316];
                v_318 = as_type<float>(v_317);
                v_319 = v_308 + v_318;
                v_320 = v_319;
            } else {
                v_320 = v_308;
            }
            v_321 = gp.act;
            v_322 = v_321 != 255u;
            if (v_322) {
                v_323 = gp.p0;
                v_324 = gp.p1;
                while (true) {
                    switch (v_321) {
                    default:
                    {
                        ApplyUnary_ret_1 = ApplyUnary_ret;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_325 = as_type<uint>(v_320);
                        v_326 = v_325 ^ 2147483648u;
                        v_327 = as_type<float>(v_326);
                        ApplyUnary_ret_1 = v_327;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_328 = as_type<uint>(v_320);
                        v_329 = v_328 & 2147483647u;
                        v_330 = as_type<float>(v_329);
                        ApplyUnary_ret_1 = v_330;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_331 = sqrt(v_320);
                        ApplyUnary_ret_1 = v_331;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_332 = 1.0f / v_320;
                        ApplyUnary_ret_1 = v_332;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_333 = exp(v_320);
                        ApplyUnary_ret_1 = v_333;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_334 = log(v_320);
                        ApplyUnary_ret_1 = v_334;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_335 = abs(v_320);
                        v_336 = min(v_335, 20.0f);
                        v_337 = ((-2.0f)) * v_336;
                        v_338 = exp(v_337);
                        v_339 = 1.0f - v_338;
                        v_340 = 1.0f + v_338;
                        v_341 = v_339 / v_340;
                        v_342 = v_320 < 0.0f;
                        if (v_342) {
                            v_343 = -v_341;
                            cond_7 = v_343;
                        } else {
                            v_344 = as_type<uint>(v_320);
                            v_345 = v_344 & 2139095040u;
                            v_346 = v_345 == 2139095040u;
                            if (v_346) {
                                v_347 = v_344 & 8388607u;
                                v_348 = v_347 != 0u;
                                sc_7 = v_348;
                            } else {
                                sc_7 = v_346;
                            }
                            if (sc_7) {
                                cond_8 = v_320;
                            } else {
                                cond_8 = v_341;
                            }
                            cond_7 = cond_8;
                        }
                        ApplyUnary_ret_1 = cond_7;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_349 = abs(v_320);
                            v_350 = v_349 >= 3.9f;
                            if (v_350) {
                                v_351 = v_320 < 0.0f;
                                if (v_351) {
                                    cond_9 = (-1.0f);
                                } else {
                                    cond_9 = 1.0f;
                                }
                                ErfF_ret = cond_9;
                                break;
                            }
                            v_352 = v_349 * v_349;
                            v_353 = 2.0f * v_352;
                            t_1 = v_349;
                            s_1 = v_349;
                            n = 0u;
                            while (true) {
                                v_354 = n < 80u;
                                if (!(v_354)) {
                                    s_2 = s_1;
                                    break;
                                }
                                v_355 = t_1 * v_353;
                                t_2 = n;
                                v_356 = kErfInv[t_2];
                                v_357 = v_355 * v_356;
                                v_358 = s_1 + v_357;
                                v_359 = v_358 * (1e-08f);
                                v_360 = v_357 < v_359;
                                if (v_360) {
                                    s_2 = v_358;
                                    break;
                                }
                                v_361 = n + 1u;
                                t_1 = v_357;
                                s_1 = v_358;
                                n = v_361;
                            }
                            v_362 = -v_352;
                            v_363 = exp(v_362);
                            v_364 = 1.1283792f * v_363;
                            v_365 = v_364 * s_2;
                            v_366 = v_320 < 0.0f;
                            if (v_366) {
                                v_367 = -v_365;
                                cond_10 = v_367;
                            } else {
                                cond_10 = v_365;
                            }
                            ErfF_ret = cond_10;
                            break;
                        }
                        ApplyUnary_ret_1 = ErfF_ret;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 9u:
                    {
                        v_368 = -v_320;
                        v_369 = exp(v_368);
                        v_370 = 1.0f + v_369;
                        v_371 = 1.0f / v_370;
                        ApplyUnary_ret_1 = v_371;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_372 = as_type<uint>(v_320);
                        v_373 = v_372 & 2139095040u;
                        v_374 = v_373 == 2139095040u;
                        if (v_374) {
                            v_375 = v_372 & 8388607u;
                            v_376 = v_375 != 0u;
                            sc_8 = v_376;
                        } else {
                            sc_8 = v_374;
                        }
                        if (sc_8) {
                            cond_11 = v_320;
                        } else {
                            v_377 = max(v_320, 0.0f);
                            cond_11 = v_377;
                        }
                        ApplyUnary_ret_1 = cond_11;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_378 = v_320 * 0.70710677f;
                        while (true) {
                            v_379 = abs(v_378);
                            v_380 = v_379 >= 3.9f;
                            if (v_380) {
                                v_381 = v_378 < 0.0f;
                                if (v_381) {
                                    cond_12 = (-1.0f);
                                } else {
                                    cond_12 = 1.0f;
                                }
                                ErfF_ret_1 = cond_12;
                                break;
                            }
                            v_382 = v_379 * v_379;
                            v_383 = 2.0f * v_382;
                            t_3 = v_379;
                            s_3 = v_379;
                            n_1 = 0u;
                            while (true) {
                                v_384 = n_1 < 80u;
                                if (!(v_384)) {
                                    s_4 = s_3;
                                    break;
                                }
                                v_385 = t_3 * v_383;
                                t_4 = n_1;
                                v_386 = kErfInv[t_4];
                                v_387 = v_385 * v_386;
                                v_388 = s_3 + v_387;
                                v_389 = v_388 * (1e-08f);
                                v_390 = v_387 < v_389;
                                if (v_390) {
                                    s_4 = v_388;
                                    break;
                                }
                                v_391 = n_1 + 1u;
                                t_3 = v_387;
                                s_3 = v_388;
                                n_1 = v_391;
                            }
                            v_392 = -v_382;
                            v_393 = exp(v_392);
                            v_394 = 1.1283792f * v_393;
                            v_395 = v_394 * s_4;
                            v_396 = v_378 < 0.0f;
                            if (v_396) {
                                v_397 = -v_395;
                                cond_13 = v_397;
                            } else {
                                cond_13 = v_395;
                            }
                            ErfF_ret_1 = cond_13;
                            break;
                        }
                        v_398 = 1.0f + ErfF_ret_1;
                        v_399 = v_320 * 0.5f;
                        v_400 = v_399 * v_398;
                        ApplyUnary_ret_1 = v_400;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_401 = v_320 * v_320;
                        v_402 = v_401 * v_320;
                        v_403 = 0.044715f * v_402;
                        v_404 = v_320 + v_403;
                        v_405 = 0.7978846f * v_404;
                        v_406 = abs(v_405);
                        v_407 = min(v_406, 20.0f);
                        v_408 = ((-2.0f)) * v_407;
                        v_409 = exp(v_408);
                        v_410 = 1.0f - v_409;
                        v_411 = 1.0f + v_409;
                        v_412 = v_410 / v_411;
                        v_413 = v_405 < 0.0f;
                        if (v_413) {
                            v_414 = -v_412;
                            cond_14 = v_414;
                        } else {
                            v_415 = as_type<uint>(v_405);
                            v_416 = v_415 & 2139095040u;
                            v_417 = v_416 == 2139095040u;
                            if (v_417) {
                                v_418 = v_415 & 8388607u;
                                v_419 = v_418 != 0u;
                                sc_9 = v_419;
                            } else {
                                sc_9 = v_417;
                            }
                            if (sc_9) {
                                cond_15 = v_405;
                            } else {
                                cond_15 = v_412;
                            }
                            cond_14 = cond_15;
                        }
                        v_420 = 1.0f + cond_14;
                        v_421 = 0.5f * v_320;
                        v_422 = v_421 * v_420;
                        ApplyUnary_ret_1 = v_422;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_423 = -v_320;
                        v_424 = exp(v_423);
                        v_425 = 1.0f + v_424;
                        v_426 = v_320 / v_425;
                        ApplyUnary_ret_1 = v_426;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_427 = v_323 * v_320;
                        v_428 = v_427 + v_324;
                        v_429 = min(1.0f, v_428);
                        v_430 = max(0.0f, v_429);
                        ApplyUnary_ret_1 = v_430;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_431 = precise::divide(v_320, 6.0f);
                        v_432 = v_431 + 0.5f;
                        v_433 = min(1.0f, v_432);
                        v_434 = max(0.0f, v_433);
                        v_435 = v_320 * v_434;
                        ApplyUnary_ret_1 = v_435;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_436 = max(v_320, v_323);
                        v_437 = min(v_436, v_324);
                        ApplyUnary_ret_1 = v_437;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_438 = v_320 >= 0.0f;
                        if (v_438) {
                            cond_16 = v_320;
                        } else {
                            v_439 = v_323 * v_320;
                            cond_16 = v_439;
                        }
                        ApplyUnary_ret_1 = cond_16;
                        ApplyUnary_returned = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned) {
                        ApplyUnary_ret_2 = ApplyUnary_ret_1;
                        break;
                    }
                    ApplyUnary_ret_2 = v_320;
                    break;
                }
                ApplyUnary_ret_3 = ApplyUnary_ret_2;
                v_440 = ApplyUnary_ret_2;
            } else {
                ApplyUnary_ret_3 = ApplyUnary_ret;
                v_440 = v_320;
            }
            v_441 = v_297 * 4u;
            v_442 = v_441 >> 2u;
            v_443 = as_type<uint>(v_440);
            GC.data[v_442] = v_443;
            ApplyUnary_ret_4 = ApplyUnary_ret_3;
        } else {
            ApplyUnary_ret_4 = ApplyUnary_ret;
        }
        v_444 = i_1 + 1u;
        ApplyUnary_ret = ApplyUnary_ret_4;
        i_1 = v_444;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_445 = acc01;
    for (uint i23 = 0; i23 < 2; i23++) {
        for (uint j24 = 0; j24 < 2; j24++) {
            simdgroup_store(v_445.t[i23 * 2 + j24], &(Cs[v_268]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_5 = 0.0f;
    i_2 = 0u;
    while (true) {
        v_446 = i_2 < 8u;
        if (!(v_446)) {
            break;
        }
        v_447 = i_2 * 128u;
        v_448 = t + v_447;
        v_449 = v_448 / 256u;
        v_450 = v_448 % 256u;
        v_451 = v_449 / 2u;
        v_452 = v_451 * 32u;
        v_453 = v_450 / 16u;
        v_454 = v_452 + v_453;
        v_455 = v_449 % 2u;
        v_456 = v_455 * 32u;
        v_457 = v_456 + 16u;
        v_458 = v_450 % 16u;
        v_459 = v_457 + v_458;
        v_460 = v_10 * 64u;
        v_461 = v_460 + v_454;
        v_462 = v_11 * 64u;
        v_463 = v_462 + v_459;
        v_464 = gp.m;
        v_465 = v_461 < v_464;
        if (v_465) {
            v_466 = gp.n;
            v_467 = v_463 < v_466;
            sc_10 = v_467;
        } else {
            sc_10 = v_465;
        }
        if (sc_10) {
            v_468 = v_449 * 256u;
            v_469 = v_468 + v_450;
            v_470 = Cs[v_469];
            v_471 = gp.ldc;
            v_472 = v_461 * v_471;
            v_473 = v_33 + v_472;
            v_474 = v_473 + v_463;
            v_475 = gp.alpha;
            v_476 = v_475 * v_470;
            v_477 = gp.beta;
            v_478 = v_477 != 0.0f;
            if (v_478) {
                v_479 = v_474 * 4u;
                v_480 = v_479 >> 2u;
                v_481 = GC.data[v_480];
                v_482 = as_type<float>(v_481);
                v_483 = v_477 * v_482;
                v_484 = v_476 + v_483;
                v_485 = v_484;
            } else {
                v_485 = v_476;
            }
            v_486 = gp.hasBias;
            v_487 = v_486 != 0u;
            if (v_487) {
                v_488 = gp.biasOff;
                v_489 = gp.biasRow;
                v_490 = v_489 != 0u;
                if (v_490) {
                    cond_17 = v_461;
                } else {
                    cond_17 = v_463;
                }
                v_491 = v_488 + cond_17;
                v_492 = v_491 * 4u;
                v_493 = v_492 >> 2u;
                v_494 = GBias.data[v_493];
                v_495 = as_type<float>(v_494);
                v_496 = v_485 + v_495;
                v_497 = v_496;
            } else {
                v_497 = v_485;
            }
            v_498 = gp.act;
            v_499 = v_498 != 255u;
            if (v_499) {
                v_500 = gp.p0;
                v_501 = gp.p1;
                while (true) {
                    switch (v_498) {
                    default:
                    {
                        ApplyUnary_ret_6 = ApplyUnary_ret_5;
                        ApplyUnary_returned_1 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_502 = as_type<uint>(v_497);
                        v_503 = v_502 ^ 2147483648u;
                        v_504 = as_type<float>(v_503);
                        ApplyUnary_ret_6 = v_504;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_505 = as_type<uint>(v_497);
                        v_506 = v_505 & 2147483647u;
                        v_507 = as_type<float>(v_506);
                        ApplyUnary_ret_6 = v_507;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_508 = sqrt(v_497);
                        ApplyUnary_ret_6 = v_508;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_509 = 1.0f / v_497;
                        ApplyUnary_ret_6 = v_509;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_510 = exp(v_497);
                        ApplyUnary_ret_6 = v_510;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_511 = log(v_497);
                        ApplyUnary_ret_6 = v_511;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_512 = abs(v_497);
                        v_513 = min(v_512, 20.0f);
                        v_514 = ((-2.0f)) * v_513;
                        v_515 = exp(v_514);
                        v_516 = 1.0f - v_515;
                        v_517 = 1.0f + v_515;
                        v_518 = v_516 / v_517;
                        v_519 = v_497 < 0.0f;
                        if (v_519) {
                            v_520 = -v_518;
                            cond_18 = v_520;
                        } else {
                            v_521 = as_type<uint>(v_497);
                            v_522 = v_521 & 2139095040u;
                            v_523 = v_522 == 2139095040u;
                            if (v_523) {
                                v_524 = v_521 & 8388607u;
                                v_525 = v_524 != 0u;
                                sc_11 = v_525;
                            } else {
                                sc_11 = v_523;
                            }
                            if (sc_11) {
                                cond_19 = v_497;
                            } else {
                                cond_19 = v_518;
                            }
                            cond_18 = cond_19;
                        }
                        ApplyUnary_ret_6 = cond_18;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_526 = abs(v_497);
                            v_527 = v_526 >= 3.9f;
                            if (v_527) {
                                v_528 = v_497 < 0.0f;
                                if (v_528) {
                                    cond_20 = (-1.0f);
                                } else {
                                    cond_20 = 1.0f;
                                }
                                ErfF_ret_2 = cond_20;
                                break;
                            }
                            v_529 = v_526 * v_526;
                            v_530 = 2.0f * v_529;
                            t_5 = v_526;
                            s_5 = v_526;
                            n_2 = 0u;
                            while (true) {
                                v_531 = n_2 < 80u;
                                if (!(v_531)) {
                                    s_6 = s_5;
                                    break;
                                }
                                v_532 = t_5 * v_530;
                                t_6 = n_2;
                                v_533 = kErfInv[t_6];
                                v_534 = v_532 * v_533;
                                v_535 = s_5 + v_534;
                                v_536 = v_535 * (1e-08f);
                                v_537 = v_534 < v_536;
                                if (v_537) {
                                    s_6 = v_535;
                                    break;
                                }
                                v_538 = n_2 + 1u;
                                t_5 = v_534;
                                s_5 = v_535;
                                n_2 = v_538;
                            }
                            v_539 = -v_529;
                            v_540 = exp(v_539);
                            v_541 = 1.1283792f * v_540;
                            v_542 = v_541 * s_6;
                            v_543 = v_497 < 0.0f;
                            if (v_543) {
                                v_544 = -v_542;
                                cond_21 = v_544;
                            } else {
                                cond_21 = v_542;
                            }
                            ErfF_ret_2 = cond_21;
                            break;
                        }
                        ApplyUnary_ret_6 = ErfF_ret_2;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 9u:
                    {
                        v_545 = -v_497;
                        v_546 = exp(v_545);
                        v_547 = 1.0f + v_546;
                        v_548 = 1.0f / v_547;
                        ApplyUnary_ret_6 = v_548;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_549 = as_type<uint>(v_497);
                        v_550 = v_549 & 2139095040u;
                        v_551 = v_550 == 2139095040u;
                        if (v_551) {
                            v_552 = v_549 & 8388607u;
                            v_553 = v_552 != 0u;
                            sc_12 = v_553;
                        } else {
                            sc_12 = v_551;
                        }
                        if (sc_12) {
                            cond_22 = v_497;
                        } else {
                            v_554 = max(v_497, 0.0f);
                            cond_22 = v_554;
                        }
                        ApplyUnary_ret_6 = cond_22;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_555 = v_497 * 0.70710677f;
                        while (true) {
                            v_556 = abs(v_555);
                            v_557 = v_556 >= 3.9f;
                            if (v_557) {
                                v_558 = v_555 < 0.0f;
                                if (v_558) {
                                    cond_23 = (-1.0f);
                                } else {
                                    cond_23 = 1.0f;
                                }
                                ErfF_ret_3 = cond_23;
                                break;
                            }
                            v_559 = v_556 * v_556;
                            v_560 = 2.0f * v_559;
                            t_7 = v_556;
                            s_7 = v_556;
                            n_3 = 0u;
                            while (true) {
                                v_561 = n_3 < 80u;
                                if (!(v_561)) {
                                    s_8 = s_7;
                                    break;
                                }
                                v_562 = t_7 * v_560;
                                t_8 = n_3;
                                v_563 = kErfInv[t_8];
                                v_564 = v_562 * v_563;
                                v_565 = s_7 + v_564;
                                v_566 = v_565 * (1e-08f);
                                v_567 = v_564 < v_566;
                                if (v_567) {
                                    s_8 = v_565;
                                    break;
                                }
                                v_568 = n_3 + 1u;
                                t_7 = v_564;
                                s_7 = v_565;
                                n_3 = v_568;
                            }
                            v_569 = -v_559;
                            v_570 = exp(v_569);
                            v_571 = 1.1283792f * v_570;
                            v_572 = v_571 * s_8;
                            v_573 = v_555 < 0.0f;
                            if (v_573) {
                                v_574 = -v_572;
                                cond_24 = v_574;
                            } else {
                                cond_24 = v_572;
                            }
                            ErfF_ret_3 = cond_24;
                            break;
                        }
                        v_575 = 1.0f + ErfF_ret_3;
                        v_576 = v_497 * 0.5f;
                        v_577 = v_576 * v_575;
                        ApplyUnary_ret_6 = v_577;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_578 = v_497 * v_497;
                        v_579 = v_578 * v_497;
                        v_580 = 0.044715f * v_579;
                        v_581 = v_497 + v_580;
                        v_582 = 0.7978846f * v_581;
                        v_583 = abs(v_582);
                        v_584 = min(v_583, 20.0f);
                        v_585 = ((-2.0f)) * v_584;
                        v_586 = exp(v_585);
                        v_587 = 1.0f - v_586;
                        v_588 = 1.0f + v_586;
                        v_589 = v_587 / v_588;
                        v_590 = v_582 < 0.0f;
                        if (v_590) {
                            v_591 = -v_589;
                            cond_25 = v_591;
                        } else {
                            v_592 = as_type<uint>(v_582);
                            v_593 = v_592 & 2139095040u;
                            v_594 = v_593 == 2139095040u;
                            if (v_594) {
                                v_595 = v_592 & 8388607u;
                                v_596 = v_595 != 0u;
                                sc_13 = v_596;
                            } else {
                                sc_13 = v_594;
                            }
                            if (sc_13) {
                                cond_26 = v_582;
                            } else {
                                cond_26 = v_589;
                            }
                            cond_25 = cond_26;
                        }
                        v_597 = 1.0f + cond_25;
                        v_598 = 0.5f * v_497;
                        v_599 = v_598 * v_597;
                        ApplyUnary_ret_6 = v_599;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_600 = -v_497;
                        v_601 = exp(v_600);
                        v_602 = 1.0f + v_601;
                        v_603 = v_497 / v_602;
                        ApplyUnary_ret_6 = v_603;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_604 = v_500 * v_497;
                        v_605 = v_604 + v_501;
                        v_606 = min(1.0f, v_605);
                        v_607 = max(0.0f, v_606);
                        ApplyUnary_ret_6 = v_607;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_608 = precise::divide(v_497, 6.0f);
                        v_609 = v_608 + 0.5f;
                        v_610 = min(1.0f, v_609);
                        v_611 = max(0.0f, v_610);
                        v_612 = v_497 * v_611;
                        ApplyUnary_ret_6 = v_612;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_613 = max(v_497, v_500);
                        v_614 = min(v_613, v_501);
                        ApplyUnary_ret_6 = v_614;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_615 = v_497 >= 0.0f;
                        if (v_615) {
                            cond_27 = v_497;
                        } else {
                            v_616 = v_500 * v_497;
                            cond_27 = v_616;
                        }
                        ApplyUnary_ret_6 = cond_27;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned_1) {
                        ApplyUnary_ret_7 = ApplyUnary_ret_6;
                        break;
                    }
                    ApplyUnary_ret_7 = v_497;
                    break;
                }
                ApplyUnary_ret_8 = ApplyUnary_ret_7;
                v_617 = ApplyUnary_ret_7;
            } else {
                ApplyUnary_ret_8 = ApplyUnary_ret_5;
                v_617 = v_497;
            }
            v_618 = v_474 * 4u;
            v_619 = v_618 >> 2u;
            v_620 = as_type<uint>(v_617);
            GC.data[v_619] = v_620;
            ApplyUnary_ret_9 = ApplyUnary_ret_8;
        } else {
            ApplyUnary_ret_9 = ApplyUnary_ret_5;
        }
        v_621 = i_2 + 1u;
        ApplyUnary_ret_5 = ApplyUnary_ret_9;
        i_2 = v_621;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_622 = acc10;
    for (uint i25 = 0; i25 < 2; i25++) {
        for (uint j26 = 0; j26 < 2; j26++) {
            simdgroup_store(v_622.t[i25 * 2 + j26], &(Cs[v_268]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_10 = 0.0f;
    i_3 = 0u;
    while (true) {
        v_623 = i_3 < 8u;
        if (!(v_623)) {
            break;
        }
        v_624 = i_3 * 128u;
        v_625 = t + v_624;
        v_626 = v_625 / 256u;
        v_627 = v_625 % 256u;
        v_628 = v_626 / 2u;
        v_629 = v_628 * 32u;
        v_630 = v_629 + 16u;
        v_631 = v_627 / 16u;
        v_632 = v_630 + v_631;
        v_633 = v_626 % 2u;
        v_634 = v_633 * 32u;
        v_635 = v_627 % 16u;
        v_636 = v_634 + v_635;
        v_637 = v_10 * 64u;
        v_638 = v_637 + v_632;
        v_639 = v_11 * 64u;
        v_640 = v_639 + v_636;
        v_641 = gp.m;
        v_642 = v_638 < v_641;
        if (v_642) {
            v_643 = gp.n;
            v_644 = v_640 < v_643;
            sc_14 = v_644;
        } else {
            sc_14 = v_642;
        }
        if (sc_14) {
            v_645 = v_626 * 256u;
            v_646 = v_645 + v_627;
            v_647 = Cs[v_646];
            v_648 = gp.ldc;
            v_649 = v_638 * v_648;
            v_650 = v_33 + v_649;
            v_651 = v_650 + v_640;
            v_652 = gp.alpha;
            v_653 = v_652 * v_647;
            v_654 = gp.beta;
            v_655 = v_654 != 0.0f;
            if (v_655) {
                v_656 = v_651 * 4u;
                v_657 = v_656 >> 2u;
                v_658 = GC.data[v_657];
                v_659 = as_type<float>(v_658);
                v_660 = v_654 * v_659;
                v_661 = v_653 + v_660;
                v_662 = v_661;
            } else {
                v_662 = v_653;
            }
            v_663 = gp.hasBias;
            v_664 = v_663 != 0u;
            if (v_664) {
                v_665 = gp.biasOff;
                v_666 = gp.biasRow;
                v_667 = v_666 != 0u;
                if (v_667) {
                    cond_28 = v_638;
                } else {
                    cond_28 = v_640;
                }
                v_668 = v_665 + cond_28;
                v_669 = v_668 * 4u;
                v_670 = v_669 >> 2u;
                v_671 = GBias.data[v_670];
                v_672 = as_type<float>(v_671);
                v_673 = v_662 + v_672;
                v_674 = v_673;
            } else {
                v_674 = v_662;
            }
            v_675 = gp.act;
            v_676 = v_675 != 255u;
            if (v_676) {
                v_677 = gp.p0;
                v_678 = gp.p1;
                while (true) {
                    switch (v_675) {
                    default:
                    {
                        ApplyUnary_ret_11 = ApplyUnary_ret_10;
                        ApplyUnary_returned_2 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_679 = as_type<uint>(v_674);
                        v_680 = v_679 ^ 2147483648u;
                        v_681 = as_type<float>(v_680);
                        ApplyUnary_ret_11 = v_681;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_682 = as_type<uint>(v_674);
                        v_683 = v_682 & 2147483647u;
                        v_684 = as_type<float>(v_683);
                        ApplyUnary_ret_11 = v_684;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_685 = sqrt(v_674);
                        ApplyUnary_ret_11 = v_685;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_686 = 1.0f / v_674;
                        ApplyUnary_ret_11 = v_686;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_687 = exp(v_674);
                        ApplyUnary_ret_11 = v_687;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_688 = log(v_674);
                        ApplyUnary_ret_11 = v_688;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_689 = abs(v_674);
                        v_690 = min(v_689, 20.0f);
                        v_691 = ((-2.0f)) * v_690;
                        v_692 = exp(v_691);
                        v_693 = 1.0f - v_692;
                        v_694 = 1.0f + v_692;
                        v_695 = v_693 / v_694;
                        v_696 = v_674 < 0.0f;
                        if (v_696) {
                            v_697 = -v_695;
                            cond_29 = v_697;
                        } else {
                            v_698 = as_type<uint>(v_674);
                            v_699 = v_698 & 2139095040u;
                            v_700 = v_699 == 2139095040u;
                            if (v_700) {
                                v_701 = v_698 & 8388607u;
                                v_702 = v_701 != 0u;
                                sc_15 = v_702;
                            } else {
                                sc_15 = v_700;
                            }
                            if (sc_15) {
                                cond_30 = v_674;
                            } else {
                                cond_30 = v_695;
                            }
                            cond_29 = cond_30;
                        }
                        ApplyUnary_ret_11 = cond_29;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_703 = abs(v_674);
                            v_704 = v_703 >= 3.9f;
                            if (v_704) {
                                v_705 = v_674 < 0.0f;
                                if (v_705) {
                                    cond_31 = (-1.0f);
                                } else {
                                    cond_31 = 1.0f;
                                }
                                ErfF_ret_4 = cond_31;
                                break;
                            }
                            v_706 = v_703 * v_703;
                            v_707 = 2.0f * v_706;
                            t_9 = v_703;
                            s_9 = v_703;
                            n_4 = 0u;
                            while (true) {
                                v_708 = n_4 < 80u;
                                if (!(v_708)) {
                                    s_10 = s_9;
                                    break;
                                }
                                v_709 = t_9 * v_707;
                                t_10 = n_4;
                                v_710 = kErfInv[t_10];
                                v_711 = v_709 * v_710;
                                v_712 = s_9 + v_711;
                                v_713 = v_712 * (1e-08f);
                                v_714 = v_711 < v_713;
                                if (v_714) {
                                    s_10 = v_712;
                                    break;
                                }
                                v_715 = n_4 + 1u;
                                t_9 = v_711;
                                s_9 = v_712;
                                n_4 = v_715;
                            }
                            v_716 = -v_706;
                            v_717 = exp(v_716);
                            v_718 = 1.1283792f * v_717;
                            v_719 = v_718 * s_10;
                            v_720 = v_674 < 0.0f;
                            if (v_720) {
                                v_721 = -v_719;
                                cond_32 = v_721;
                            } else {
                                cond_32 = v_719;
                            }
                            ErfF_ret_4 = cond_32;
                            break;
                        }
                        ApplyUnary_ret_11 = ErfF_ret_4;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 9u:
                    {
                        v_722 = -v_674;
                        v_723 = exp(v_722);
                        v_724 = 1.0f + v_723;
                        v_725 = 1.0f / v_724;
                        ApplyUnary_ret_11 = v_725;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_726 = as_type<uint>(v_674);
                        v_727 = v_726 & 2139095040u;
                        v_728 = v_727 == 2139095040u;
                        if (v_728) {
                            v_729 = v_726 & 8388607u;
                            v_730 = v_729 != 0u;
                            sc_16 = v_730;
                        } else {
                            sc_16 = v_728;
                        }
                        if (sc_16) {
                            cond_33 = v_674;
                        } else {
                            v_731 = max(v_674, 0.0f);
                            cond_33 = v_731;
                        }
                        ApplyUnary_ret_11 = cond_33;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_732 = v_674 * 0.70710677f;
                        while (true) {
                            v_733 = abs(v_732);
                            v_734 = v_733 >= 3.9f;
                            if (v_734) {
                                v_735 = v_732 < 0.0f;
                                if (v_735) {
                                    cond_34 = (-1.0f);
                                } else {
                                    cond_34 = 1.0f;
                                }
                                ErfF_ret_5 = cond_34;
                                break;
                            }
                            v_736 = v_733 * v_733;
                            v_737 = 2.0f * v_736;
                            t_11 = v_733;
                            s_11 = v_733;
                            n_5 = 0u;
                            while (true) {
                                v_738 = n_5 < 80u;
                                if (!(v_738)) {
                                    s_12 = s_11;
                                    break;
                                }
                                v_739 = t_11 * v_737;
                                t_12 = n_5;
                                v_740 = kErfInv[t_12];
                                v_741 = v_739 * v_740;
                                v_742 = s_11 + v_741;
                                v_743 = v_742 * (1e-08f);
                                v_744 = v_741 < v_743;
                                if (v_744) {
                                    s_12 = v_742;
                                    break;
                                }
                                v_745 = n_5 + 1u;
                                t_11 = v_741;
                                s_11 = v_742;
                                n_5 = v_745;
                            }
                            v_746 = -v_736;
                            v_747 = exp(v_746);
                            v_748 = 1.1283792f * v_747;
                            v_749 = v_748 * s_12;
                            v_750 = v_732 < 0.0f;
                            if (v_750) {
                                v_751 = -v_749;
                                cond_35 = v_751;
                            } else {
                                cond_35 = v_749;
                            }
                            ErfF_ret_5 = cond_35;
                            break;
                        }
                        v_752 = 1.0f + ErfF_ret_5;
                        v_753 = v_674 * 0.5f;
                        v_754 = v_753 * v_752;
                        ApplyUnary_ret_11 = v_754;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_755 = v_674 * v_674;
                        v_756 = v_755 * v_674;
                        v_757 = 0.044715f * v_756;
                        v_758 = v_674 + v_757;
                        v_759 = 0.7978846f * v_758;
                        v_760 = abs(v_759);
                        v_761 = min(v_760, 20.0f);
                        v_762 = ((-2.0f)) * v_761;
                        v_763 = exp(v_762);
                        v_764 = 1.0f - v_763;
                        v_765 = 1.0f + v_763;
                        v_766 = v_764 / v_765;
                        v_767 = v_759 < 0.0f;
                        if (v_767) {
                            v_768 = -v_766;
                            cond_36 = v_768;
                        } else {
                            v_769 = as_type<uint>(v_759);
                            v_770 = v_769 & 2139095040u;
                            v_771 = v_770 == 2139095040u;
                            if (v_771) {
                                v_772 = v_769 & 8388607u;
                                v_773 = v_772 != 0u;
                                sc_17 = v_773;
                            } else {
                                sc_17 = v_771;
                            }
                            if (sc_17) {
                                cond_37 = v_759;
                            } else {
                                cond_37 = v_766;
                            }
                            cond_36 = cond_37;
                        }
                        v_774 = 1.0f + cond_36;
                        v_775 = 0.5f * v_674;
                        v_776 = v_775 * v_774;
                        ApplyUnary_ret_11 = v_776;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_777 = -v_674;
                        v_778 = exp(v_777);
                        v_779 = 1.0f + v_778;
                        v_780 = v_674 / v_779;
                        ApplyUnary_ret_11 = v_780;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_781 = v_677 * v_674;
                        v_782 = v_781 + v_678;
                        v_783 = min(1.0f, v_782);
                        v_784 = max(0.0f, v_783);
                        ApplyUnary_ret_11 = v_784;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_785 = precise::divide(v_674, 6.0f);
                        v_786 = v_785 + 0.5f;
                        v_787 = min(1.0f, v_786);
                        v_788 = max(0.0f, v_787);
                        v_789 = v_674 * v_788;
                        ApplyUnary_ret_11 = v_789;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_790 = max(v_674, v_677);
                        v_791 = min(v_790, v_678);
                        ApplyUnary_ret_11 = v_791;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_792 = v_674 >= 0.0f;
                        if (v_792) {
                            cond_38 = v_674;
                        } else {
                            v_793 = v_677 * v_674;
                            cond_38 = v_793;
                        }
                        ApplyUnary_ret_11 = cond_38;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned_2) {
                        ApplyUnary_ret_12 = ApplyUnary_ret_11;
                        break;
                    }
                    ApplyUnary_ret_12 = v_674;
                    break;
                }
                ApplyUnary_ret_13 = ApplyUnary_ret_12;
                v_794 = ApplyUnary_ret_12;
            } else {
                ApplyUnary_ret_13 = ApplyUnary_ret_10;
                v_794 = v_674;
            }
            v_795 = v_651 * 4u;
            v_796 = v_795 >> 2u;
            v_797 = as_type<uint>(v_794);
            GC.data[v_796] = v_797;
            ApplyUnary_ret_14 = ApplyUnary_ret_13;
        } else {
            ApplyUnary_ret_14 = ApplyUnary_ret_10;
        }
        v_798 = i_3 + 1u;
        ApplyUnary_ret_10 = ApplyUnary_ret_14;
        i_3 = v_798;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_799 = acc11;
    for (uint i27 = 0; i27 < 2; i27++) {
        for (uint j28 = 0; j28 < 2; j28++) {
            simdgroup_store(v_799.t[i27 * 2 + j28], &(Cs[v_268]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_15 = 0.0f;
    i_4 = 0u;
    while (true) {
        v_800 = i_4 < 8u;
        if (!(v_800)) {
            break;
        }
        v_801 = i_4 * 128u;
        v_802 = t + v_801;
        v_803 = v_802 / 256u;
        v_804 = v_802 % 256u;
        v_805 = v_803 / 2u;
        v_806 = v_805 * 32u;
        v_807 = v_806 + 16u;
        v_808 = v_804 / 16u;
        v_809 = v_807 + v_808;
        v_810 = v_803 % 2u;
        v_811 = v_810 * 32u;
        v_812 = v_811 + 16u;
        v_813 = v_804 % 16u;
        v_814 = v_812 + v_813;
        v_815 = v_10 * 64u;
        v_816 = v_815 + v_809;
        v_817 = v_11 * 64u;
        v_818 = v_817 + v_814;
        v_819 = gp.m;
        v_820 = v_816 < v_819;
        if (v_820) {
            v_821 = gp.n;
            v_822 = v_818 < v_821;
            sc_18 = v_822;
        } else {
            sc_18 = v_820;
        }
        if (sc_18) {
            v_823 = v_803 * 256u;
            v_824 = v_823 + v_804;
            v_825 = Cs[v_824];
            v_826 = gp.ldc;
            v_827 = v_816 * v_826;
            v_828 = v_33 + v_827;
            v_829 = v_828 + v_818;
            v_830 = gp.alpha;
            v_831 = v_830 * v_825;
            v_832 = gp.beta;
            v_833 = v_832 != 0.0f;
            if (v_833) {
                v_834 = v_829 * 4u;
                v_835 = v_834 >> 2u;
                v_836 = GC.data[v_835];
                v_837 = as_type<float>(v_836);
                v_838 = v_832 * v_837;
                v_839 = v_831 + v_838;
                v_840 = v_839;
            } else {
                v_840 = v_831;
            }
            v_841 = gp.hasBias;
            v_842 = v_841 != 0u;
            if (v_842) {
                v_843 = gp.biasOff;
                v_844 = gp.biasRow;
                v_845 = v_844 != 0u;
                if (v_845) {
                    cond_39 = v_816;
                } else {
                    cond_39 = v_818;
                }
                v_846 = v_843 + cond_39;
                v_847 = v_846 * 4u;
                v_848 = v_847 >> 2u;
                v_849 = GBias.data[v_848];
                v_850 = as_type<float>(v_849);
                v_851 = v_840 + v_850;
                v_852 = v_851;
            } else {
                v_852 = v_840;
            }
            v_853 = gp.act;
            v_854 = v_853 != 255u;
            if (v_854) {
                v_855 = gp.p0;
                v_856 = gp.p1;
                while (true) {
                    switch (v_853) {
                    default:
                    {
                        ApplyUnary_ret_16 = ApplyUnary_ret_15;
                        ApplyUnary_returned_3 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_857 = as_type<uint>(v_852);
                        v_858 = v_857 ^ 2147483648u;
                        v_859 = as_type<float>(v_858);
                        ApplyUnary_ret_16 = v_859;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_860 = as_type<uint>(v_852);
                        v_861 = v_860 & 2147483647u;
                        v_862 = as_type<float>(v_861);
                        ApplyUnary_ret_16 = v_862;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_863 = sqrt(v_852);
                        ApplyUnary_ret_16 = v_863;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_864 = 1.0f / v_852;
                        ApplyUnary_ret_16 = v_864;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_865 = exp(v_852);
                        ApplyUnary_ret_16 = v_865;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_866 = log(v_852);
                        ApplyUnary_ret_16 = v_866;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_867 = abs(v_852);
                        v_868 = min(v_867, 20.0f);
                        v_869 = ((-2.0f)) * v_868;
                        v_870 = exp(v_869);
                        v_871 = 1.0f - v_870;
                        v_872 = 1.0f + v_870;
                        v_873 = v_871 / v_872;
                        v_874 = v_852 < 0.0f;
                        if (v_874) {
                            v_875 = -v_873;
                            cond_40 = v_875;
                        } else {
                            v_876 = as_type<uint>(v_852);
                            v_877 = v_876 & 2139095040u;
                            v_878 = v_877 == 2139095040u;
                            if (v_878) {
                                v_879 = v_876 & 8388607u;
                                v_880 = v_879 != 0u;
                                sc_19 = v_880;
                            } else {
                                sc_19 = v_878;
                            }
                            if (sc_19) {
                                cond_41 = v_852;
                            } else {
                                cond_41 = v_873;
                            }
                            cond_40 = cond_41;
                        }
                        ApplyUnary_ret_16 = cond_40;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 8u:
                    {
                        while (true) {
                            v_881 = abs(v_852);
                            v_882 = v_881 >= 3.9f;
                            if (v_882) {
                                v_883 = v_852 < 0.0f;
                                if (v_883) {
                                    cond_42 = (-1.0f);
                                } else {
                                    cond_42 = 1.0f;
                                }
                                ErfF_ret_6 = cond_42;
                                break;
                            }
                            v_884 = v_881 * v_881;
                            v_885 = 2.0f * v_884;
                            t_13 = v_881;
                            s_13 = v_881;
                            n_6 = 0u;
                            while (true) {
                                v_886 = n_6 < 80u;
                                if (!(v_886)) {
                                    s_14 = s_13;
                                    break;
                                }
                                v_887 = t_13 * v_885;
                                t_14 = n_6;
                                v_888 = kErfInv[t_14];
                                v_889 = v_887 * v_888;
                                v_890 = s_13 + v_889;
                                v_891 = v_890 * (1e-08f);
                                v_892 = v_889 < v_891;
                                if (v_892) {
                                    s_14 = v_890;
                                    break;
                                }
                                v_893 = n_6 + 1u;
                                t_13 = v_889;
                                s_13 = v_890;
                                n_6 = v_893;
                            }
                            v_894 = -v_884;
                            v_895 = exp(v_894);
                            v_896 = 1.1283792f * v_895;
                            v_897 = v_896 * s_14;
                            v_898 = v_852 < 0.0f;
                            if (v_898) {
                                v_899 = -v_897;
                                cond_43 = v_899;
                            } else {
                                cond_43 = v_897;
                            }
                            ErfF_ret_6 = cond_43;
                            break;
                        }
                        ApplyUnary_ret_16 = ErfF_ret_6;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 9u:
                    {
                        v_900 = -v_852;
                        v_901 = exp(v_900);
                        v_902 = 1.0f + v_901;
                        v_903 = 1.0f / v_902;
                        ApplyUnary_ret_16 = v_903;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_904 = as_type<uint>(v_852);
                        v_905 = v_904 & 2139095040u;
                        v_906 = v_905 == 2139095040u;
                        if (v_906) {
                            v_907 = v_904 & 8388607u;
                            v_908 = v_907 != 0u;
                            sc_20 = v_908;
                        } else {
                            sc_20 = v_906;
                        }
                        if (sc_20) {
                            cond_44 = v_852;
                        } else {
                            v_909 = max(v_852, 0.0f);
                            cond_44 = v_909;
                        }
                        ApplyUnary_ret_16 = cond_44;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_910 = v_852 * 0.70710677f;
                        while (true) {
                            v_911 = abs(v_910);
                            v_912 = v_911 >= 3.9f;
                            if (v_912) {
                                v_913 = v_910 < 0.0f;
                                if (v_913) {
                                    cond_45 = (-1.0f);
                                } else {
                                    cond_45 = 1.0f;
                                }
                                ErfF_ret_7 = cond_45;
                                break;
                            }
                            v_914 = v_911 * v_911;
                            v_915 = 2.0f * v_914;
                            t_15 = v_911;
                            s_15 = v_911;
                            n_7 = 0u;
                            while (true) {
                                v_916 = n_7 < 80u;
                                if (!(v_916)) {
                                    s_16 = s_15;
                                    break;
                                }
                                v_917 = t_15 * v_915;
                                t_16 = n_7;
                                v_918 = kErfInv[t_16];
                                v_919 = v_917 * v_918;
                                v_920 = s_15 + v_919;
                                v_921 = v_920 * (1e-08f);
                                v_922 = v_919 < v_921;
                                if (v_922) {
                                    s_16 = v_920;
                                    break;
                                }
                                v_923 = n_7 + 1u;
                                t_15 = v_919;
                                s_15 = v_920;
                                n_7 = v_923;
                            }
                            v_924 = -v_914;
                            v_925 = exp(v_924);
                            v_926 = 1.1283792f * v_925;
                            v_927 = v_926 * s_16;
                            v_928 = v_910 < 0.0f;
                            if (v_928) {
                                v_929 = -v_927;
                                cond_46 = v_929;
                            } else {
                                cond_46 = v_927;
                            }
                            ErfF_ret_7 = cond_46;
                            break;
                        }
                        v_930 = 1.0f + ErfF_ret_7;
                        v_931 = v_852 * 0.5f;
                        v_932 = v_931 * v_930;
                        ApplyUnary_ret_16 = v_932;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_933 = v_852 * v_852;
                        v_934 = v_933 * v_852;
                        v_935 = 0.044715f * v_934;
                        v_936 = v_852 + v_935;
                        v_937 = 0.7978846f * v_936;
                        v_938 = abs(v_937);
                        v_939 = min(v_938, 20.0f);
                        v_940 = ((-2.0f)) * v_939;
                        v_941 = exp(v_940);
                        v_942 = 1.0f - v_941;
                        v_943 = 1.0f + v_941;
                        v_944 = v_942 / v_943;
                        v_945 = v_937 < 0.0f;
                        if (v_945) {
                            v_946 = -v_944;
                            cond_47 = v_946;
                        } else {
                            v_947 = as_type<uint>(v_937);
                            v_948 = v_947 & 2139095040u;
                            v_949 = v_948 == 2139095040u;
                            if (v_949) {
                                v_950 = v_947 & 8388607u;
                                v_951 = v_950 != 0u;
                                sc_21 = v_951;
                            } else {
                                sc_21 = v_949;
                            }
                            if (sc_21) {
                                cond_48 = v_937;
                            } else {
                                cond_48 = v_944;
                            }
                            cond_47 = cond_48;
                        }
                        v_952 = 1.0f + cond_47;
                        v_953 = 0.5f * v_852;
                        v_954 = v_953 * v_952;
                        ApplyUnary_ret_16 = v_954;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_955 = -v_852;
                        v_956 = exp(v_955);
                        v_957 = 1.0f + v_956;
                        v_958 = v_852 / v_957;
                        ApplyUnary_ret_16 = v_958;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_959 = v_855 * v_852;
                        v_960 = v_959 + v_856;
                        v_961 = min(1.0f, v_960);
                        v_962 = max(0.0f, v_961);
                        ApplyUnary_ret_16 = v_962;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_963 = precise::divide(v_852, 6.0f);
                        v_964 = v_963 + 0.5f;
                        v_965 = min(1.0f, v_964);
                        v_966 = max(0.0f, v_965);
                        v_967 = v_852 * v_966;
                        ApplyUnary_ret_16 = v_967;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_968 = max(v_852, v_855);
                        v_969 = min(v_968, v_856);
                        ApplyUnary_ret_16 = v_969;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_970 = v_852 >= 0.0f;
                        if (v_970) {
                            cond_49 = v_852;
                        } else {
                            v_971 = v_855 * v_852;
                            cond_49 = v_971;
                        }
                        ApplyUnary_ret_16 = cond_49;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    }
                    if (ApplyUnary_returned_3) {
                        ApplyUnary_ret_17 = ApplyUnary_ret_16;
                        break;
                    }
                    ApplyUnary_ret_17 = v_852;
                    break;
                }
                ApplyUnary_ret_18 = ApplyUnary_ret_17;
                v_972 = ApplyUnary_ret_17;
            } else {
                ApplyUnary_ret_18 = ApplyUnary_ret_15;
                v_972 = v_852;
            }
            v_973 = v_829 * 4u;
            v_974 = v_973 >> 2u;
            v_975 = as_type<uint>(v_972);
            GC.data[v_974] = v_975;
            ApplyUnary_ret_19 = ApplyUnary_ret_18;
        } else {
            ApplyUnary_ret_19 = ApplyUnary_ret_15;
        }
        v_976 = i_4 + 1u;
        ApplyUnary_ret_15 = ApplyUnary_ret_19;
        i_4 = v_976;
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
    threadgroup array<bfloat, 2560> As;
    threadgroup array<bfloat, 2304> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 GemmCoopBF16_gid = uint3(GemmCoopBF16_gid_in);
    thread uint3 GemmCoopBF16_tid = uint3(GemmCoopBF16_tid_in);
    array<float, 80> v_977;
    uint3 v_978;
    uint3 v_979;
    uint v_980;
    v_977 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_977;
    v_978 = GemmCoopBF16_gid;
    v_979 = GemmCoopBF16_tid;
    v_980 = v_979.x;
    GemmCoopMain(v_978, v_980, kErfInv, gp, GA, GB, GC, GBias, As, Bs, Cs);
    return;
}

