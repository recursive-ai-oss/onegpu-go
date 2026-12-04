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

kernel void GemmCoopF32(
    constant GemmParams_mem& gp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& GA [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& GB [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& GC [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& GBias [[buffer(4)]],
    uint3 GemmCoopF32_gid_in [[threadgroup_position_in_grid]],
    uint3 GemmCoopF32_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1280> As;
    threadgroup array<float, 1088> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 GemmCoopF32_gid = uint3(GemmCoopF32_gid_in);
    thread uint3 GemmCoopF32_tid = uint3(GemmCoopF32_tid_in);
    CoopMatrix_float_16x16_Acc acc00;
    CoopMatrix_float_16x16_Acc acc01;
    CoopMatrix_float_16x16_Acc acc10;
    CoopMatrix_float_16x16_Acc acc11;
    CoopMatrix_float_16x16_A a0;
    CoopMatrix_float_16x16_A a1;
    CoopMatrix_float_16x16_B b0;
    CoopMatrix_float_16x16_B b1;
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
    bool v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    uint v_24;
    bool v_25;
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
    uint v_37;
    uint k0;
    uint v_38;
    bool v_39;
    uint i;
    bool v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint cond;
    uint v_44;
    uint v_45;
    uint cond_1;
    uint v_46;
    uint v_47;
    uint v_48;
    uint v_49;
    uint v_50;
    bool v_51;
    bool v_52;
    bool sc;
    uint v_53;
    uint v_54;
    uint v_55;
    uint cond_2;
    uint v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    float v_63;
    float av;
    uint v_64;
    uint v_65;
    uint v_66;
    uint cond_3;
    uint v_67;
    uint v_68;
    uint cond_4;
    uint v_69;
    uint v_70;
    uint v_71;
    uint v_72;
    uint v_73;
    bool v_74;
    bool v_75;
    bool sc_1;
    uint v_76;
    uint v_77;
    uint v_78;
    uint cond_5;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint v_83;
    uint v_84;
    uint v_85;
    float v_86;
    float bv;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    CoopMatrix_float_16x16_A v_92;
    uint v_93;
    uint v_94;
    CoopMatrix_float_16x16_A v_95;
    uint v_96;
    CoopMatrix_float_16x16_B v_97;
    uint v_98;
    CoopMatrix_float_16x16_B v_99;
    CoopMatrix_float_16x16_A v_100;
    CoopMatrix_float_16x16_B v_101;
    CoopMatrix_float_16x16_Acc v_102;
    CoopMatrix_float_16x16_Acc v_103;
    CoopMatrix_float_16x16_A v_104;
    CoopMatrix_float_16x16_B v_105;
    CoopMatrix_float_16x16_Acc v_106;
    CoopMatrix_float_16x16_Acc v_107;
    CoopMatrix_float_16x16_A v_108;
    CoopMatrix_float_16x16_B v_109;
    CoopMatrix_float_16x16_Acc v_110;
    CoopMatrix_float_16x16_Acc v_111;
    CoopMatrix_float_16x16_A v_112;
    CoopMatrix_float_16x16_B v_113;
    CoopMatrix_float_16x16_Acc v_114;
    CoopMatrix_float_16x16_Acc v_115;
    uint v_116;
    uint v_117;
    CoopMatrix_float_16x16_Acc v_118;
    float ApplyUnary_ret;
    uint i_1;
    bool v_119;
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
    uint v_132;
    uint v_133;
    uint v_134;
    uint v_135;
    uint v_136;
    bool v_137;
    uint v_138;
    bool v_139;
    bool sc_2;
    uint v_140;
    uint v_141;
    float v_142;
    uint v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    float v_147;
    float v_148;
    float v_149;
    bool v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    float v_154;
    float v_155;
    float v_156;
    float v_157;
    uint v_158;
    bool v_159;
    uint v_160;
    uint v_161;
    bool v_162;
    uint cond_6;
    uint v_163;
    uint v_164;
    uint v_165;
    uint v_166;
    float v_167;
    float v_168;
    float v_169;
    uint v_170;
    bool v_171;
    float v_172;
    float v_173;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_174;
    uint v_175;
    float v_176;
    uint v_177;
    uint v_178;
    float v_179;
    float v_180;
    float v_181;
    float v_182;
    float v_183;
    float v_184;
    float v_185;
    float v_186;
    float v_187;
    float v_188;
    float v_189;
    float v_190;
    bool v_191;
    float v_192;
    float cond_7;
    uint v_193;
    uint v_194;
    bool v_195;
    uint v_196;
    bool v_197;
    bool sc_3;
    float cond_8;
    float v_198;
    bool v_199;
    bool v_200;
    float cond_9;
    float ErfF_ret;
    float v_201;
    float v_202;
    float t;
    float s;
    uint n;
    bool v_203;
    float s_1;
    float v_204;
    uint t_1;
    float v_205;
    float v_206;
    float v_207;
    float v_208;
    bool v_209;
    uint v_210;
    float v_211;
    float v_212;
    float v_213;
    float v_214;
    bool v_215;
    float v_216;
    float cond_10;
    float v_217;
    float v_218;
    float v_219;
    float v_220;
    uint v_221;
    uint v_222;
    bool v_223;
    uint v_224;
    bool v_225;
    bool sc_4;
    float cond_11;
    float v_226;
    float v_227;
    float v_228;
    bool v_229;
    bool v_230;
    float cond_12;
    float ErfF_ret_1;
    float v_231;
    float v_232;
    float t_2;
    float s_2;
    uint n_1;
    bool v_233;
    float s_3;
    float v_234;
    uint t_3;
    float v_235;
    float v_236;
    float v_237;
    float v_238;
    bool v_239;
    uint v_240;
    float v_241;
    float v_242;
    float v_243;
    float v_244;
    bool v_245;
    float v_246;
    float cond_13;
    float v_247;
    float v_248;
    float v_249;
    float v_250;
    float v_251;
    float v_252;
    float v_253;
    float v_254;
    float v_255;
    float v_256;
    float v_257;
    float v_258;
    float v_259;
    float v_260;
    float v_261;
    bool v_262;
    float v_263;
    float cond_14;
    uint v_264;
    uint v_265;
    bool v_266;
    uint v_267;
    bool v_268;
    bool sc_5;
    float cond_15;
    float v_269;
    float v_270;
    float v_271;
    float v_272;
    float v_273;
    float v_274;
    float v_275;
    float v_276;
    float v_277;
    float v_278;
    float v_279;
    float v_280;
    float v_281;
    float v_282;
    float v_283;
    float v_284;
    float v_285;
    float v_286;
    bool v_287;
    float cond_16;
    float v_288;
    float ApplyUnary_ret_2;
    float ApplyUnary_ret_3;
    float v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    float ApplyUnary_ret_4;
    uint v_293;
    CoopMatrix_float_16x16_Acc v_294;
    float ApplyUnary_ret_5;
    uint i_2;
    bool v_295;
    uint v_296;
    uint v_297;
    uint v_298;
    uint v_299;
    uint v_300;
    uint v_301;
    uint v_302;
    uint v_303;
    uint v_304;
    uint v_305;
    uint v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint v_312;
    uint v_313;
    bool v_314;
    uint v_315;
    bool v_316;
    bool sc_6;
    uint v_317;
    uint v_318;
    float v_319;
    uint v_320;
    uint v_321;
    uint v_322;
    uint v_323;
    float v_324;
    float v_325;
    float v_326;
    bool v_327;
    uint v_328;
    uint v_329;
    uint v_330;
    float v_331;
    float v_332;
    float v_333;
    float v_334;
    uint v_335;
    bool v_336;
    uint v_337;
    uint v_338;
    bool v_339;
    uint cond_17;
    uint v_340;
    uint v_341;
    uint v_342;
    uint v_343;
    float v_344;
    float v_345;
    float v_346;
    uint v_347;
    bool v_348;
    float v_349;
    float v_350;
    float ApplyUnary_ret_6;
    bool ApplyUnary_returned_1;
    uint v_351;
    uint v_352;
    float v_353;
    uint v_354;
    uint v_355;
    float v_356;
    float v_357;
    float v_358;
    float v_359;
    float v_360;
    float v_361;
    float v_362;
    float v_363;
    float v_364;
    float v_365;
    float v_366;
    float v_367;
    bool v_368;
    float v_369;
    float cond_18;
    uint v_370;
    uint v_371;
    bool v_372;
    uint v_373;
    bool v_374;
    bool sc_7;
    float cond_19;
    float v_375;
    bool v_376;
    bool v_377;
    float cond_20;
    float ErfF_ret_2;
    float v_378;
    float v_379;
    float t_4;
    float s_4;
    uint n_2;
    bool v_380;
    float s_5;
    float v_381;
    uint t_5;
    float v_382;
    float v_383;
    float v_384;
    float v_385;
    bool v_386;
    uint v_387;
    float v_388;
    float v_389;
    float v_390;
    float v_391;
    bool v_392;
    float v_393;
    float cond_21;
    float v_394;
    float v_395;
    float v_396;
    float v_397;
    uint v_398;
    uint v_399;
    bool v_400;
    uint v_401;
    bool v_402;
    bool sc_8;
    float cond_22;
    float v_403;
    float v_404;
    float v_405;
    bool v_406;
    bool v_407;
    float cond_23;
    float ErfF_ret_3;
    float v_408;
    float v_409;
    float t_6;
    float s_6;
    uint n_3;
    bool v_410;
    float s_7;
    float v_411;
    uint t_7;
    float v_412;
    float v_413;
    float v_414;
    float v_415;
    bool v_416;
    uint v_417;
    float v_418;
    float v_419;
    float v_420;
    float v_421;
    bool v_422;
    float v_423;
    float cond_24;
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
    float v_438;
    bool v_439;
    float v_440;
    float cond_25;
    uint v_441;
    uint v_442;
    bool v_443;
    uint v_444;
    bool v_445;
    bool sc_9;
    float cond_26;
    float v_446;
    float v_447;
    float v_448;
    float v_449;
    float v_450;
    float v_451;
    float v_452;
    float v_453;
    float v_454;
    float v_455;
    float v_456;
    float v_457;
    float v_458;
    float v_459;
    float v_460;
    float v_461;
    float v_462;
    float v_463;
    bool v_464;
    float cond_27;
    float v_465;
    float ApplyUnary_ret_7;
    float ApplyUnary_ret_8;
    float v_466;
    uint v_467;
    uint v_468;
    uint v_469;
    float ApplyUnary_ret_9;
    uint v_470;
    CoopMatrix_float_16x16_Acc v_471;
    float ApplyUnary_ret_10;
    uint i_3;
    bool v_472;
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
    uint v_488;
    uint v_489;
    uint v_490;
    bool v_491;
    uint v_492;
    bool v_493;
    bool sc_10;
    uint v_494;
    uint v_495;
    float v_496;
    uint v_497;
    uint v_498;
    uint v_499;
    uint v_500;
    float v_501;
    float v_502;
    float v_503;
    bool v_504;
    uint v_505;
    uint v_506;
    uint v_507;
    float v_508;
    float v_509;
    float v_510;
    float v_511;
    uint v_512;
    bool v_513;
    uint v_514;
    uint v_515;
    bool v_516;
    uint cond_28;
    uint v_517;
    uint v_518;
    uint v_519;
    uint v_520;
    float v_521;
    float v_522;
    float v_523;
    uint v_524;
    bool v_525;
    float v_526;
    float v_527;
    float ApplyUnary_ret_11;
    bool ApplyUnary_returned_2;
    uint v_528;
    uint v_529;
    float v_530;
    uint v_531;
    uint v_532;
    float v_533;
    float v_534;
    float v_535;
    float v_536;
    float v_537;
    float v_538;
    float v_539;
    float v_540;
    float v_541;
    float v_542;
    float v_543;
    float v_544;
    bool v_545;
    float v_546;
    float cond_29;
    uint v_547;
    uint v_548;
    bool v_549;
    uint v_550;
    bool v_551;
    bool sc_11;
    float cond_30;
    float v_552;
    bool v_553;
    bool v_554;
    float cond_31;
    float ErfF_ret_4;
    float v_555;
    float v_556;
    float t_8;
    float s_8;
    uint n_4;
    bool v_557;
    float s_9;
    float v_558;
    uint t_9;
    float v_559;
    float v_560;
    float v_561;
    float v_562;
    bool v_563;
    uint v_564;
    float v_565;
    float v_566;
    float v_567;
    float v_568;
    bool v_569;
    float v_570;
    float cond_32;
    float v_571;
    float v_572;
    float v_573;
    float v_574;
    uint v_575;
    uint v_576;
    bool v_577;
    uint v_578;
    bool v_579;
    bool sc_12;
    float cond_33;
    float v_580;
    float v_581;
    float v_582;
    bool v_583;
    bool v_584;
    float cond_34;
    float ErfF_ret_5;
    float v_585;
    float v_586;
    float t_10;
    float s_10;
    uint n_5;
    bool v_587;
    float s_11;
    float v_588;
    uint t_11;
    float v_589;
    float v_590;
    float v_591;
    float v_592;
    bool v_593;
    uint v_594;
    float v_595;
    float v_596;
    float v_597;
    float v_598;
    bool v_599;
    float v_600;
    float cond_35;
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
    float v_615;
    bool v_616;
    float v_617;
    float cond_36;
    uint v_618;
    uint v_619;
    bool v_620;
    uint v_621;
    bool v_622;
    bool sc_13;
    float cond_37;
    float v_623;
    float v_624;
    float v_625;
    float v_626;
    float v_627;
    float v_628;
    float v_629;
    float v_630;
    float v_631;
    float v_632;
    float v_633;
    float v_634;
    float v_635;
    float v_636;
    float v_637;
    float v_638;
    float v_639;
    float v_640;
    bool v_641;
    float cond_38;
    float v_642;
    float ApplyUnary_ret_12;
    float ApplyUnary_ret_13;
    float v_643;
    uint v_644;
    uint v_645;
    uint v_646;
    float ApplyUnary_ret_14;
    uint v_647;
    CoopMatrix_float_16x16_Acc v_648;
    float ApplyUnary_ret_15;
    uint i_4;
    bool v_649;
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
    uint v_661;
    uint v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    uint v_667;
    uint v_668;
    bool v_669;
    uint v_670;
    bool v_671;
    bool sc_14;
    uint v_672;
    uint v_673;
    float v_674;
    uint v_675;
    uint v_676;
    uint v_677;
    uint v_678;
    float v_679;
    float v_680;
    float v_681;
    bool v_682;
    uint v_683;
    uint v_684;
    uint v_685;
    float v_686;
    float v_687;
    float v_688;
    float v_689;
    uint v_690;
    bool v_691;
    uint v_692;
    uint v_693;
    bool v_694;
    uint cond_39;
    uint v_695;
    uint v_696;
    uint v_697;
    uint v_698;
    float v_699;
    float v_700;
    float v_701;
    uint v_702;
    bool v_703;
    float v_704;
    float v_705;
    float ApplyUnary_ret_16;
    bool ApplyUnary_returned_3;
    uint v_706;
    uint v_707;
    float v_708;
    uint v_709;
    uint v_710;
    float v_711;
    float v_712;
    float v_713;
    float v_714;
    float v_715;
    float v_716;
    float v_717;
    float v_718;
    float v_719;
    float v_720;
    float v_721;
    float v_722;
    bool v_723;
    float v_724;
    float cond_40;
    uint v_725;
    uint v_726;
    bool v_727;
    uint v_728;
    bool v_729;
    bool sc_15;
    float cond_41;
    float v_730;
    bool v_731;
    bool v_732;
    float cond_42;
    float ErfF_ret_6;
    float v_733;
    float v_734;
    float t_12;
    float s_12;
    uint n_6;
    bool v_735;
    float s_13;
    float v_736;
    uint t_13;
    float v_737;
    float v_738;
    float v_739;
    float v_740;
    bool v_741;
    uint v_742;
    float v_743;
    float v_744;
    float v_745;
    float v_746;
    bool v_747;
    float v_748;
    float cond_43;
    float v_749;
    float v_750;
    float v_751;
    float v_752;
    uint v_753;
    uint v_754;
    bool v_755;
    uint v_756;
    bool v_757;
    bool sc_16;
    float cond_44;
    float v_758;
    float v_759;
    float v_760;
    bool v_761;
    bool v_762;
    float cond_45;
    float ErfF_ret_7;
    float v_763;
    float v_764;
    float t_14;
    float s_14;
    uint n_7;
    bool v_765;
    float s_15;
    float v_766;
    uint t_15;
    float v_767;
    float v_768;
    float v_769;
    float v_770;
    bool v_771;
    uint v_772;
    float v_773;
    float v_774;
    float v_775;
    float v_776;
    bool v_777;
    float v_778;
    float cond_46;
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
    float v_792;
    float v_793;
    bool v_794;
    float v_795;
    float cond_47;
    uint v_796;
    uint v_797;
    bool v_798;
    uint v_799;
    bool v_800;
    bool sc_17;
    float cond_48;
    float v_801;
    float v_802;
    float v_803;
    float v_804;
    float v_805;
    float v_806;
    float v_807;
    float v_808;
    float v_809;
    float v_810;
    float v_811;
    float v_812;
    float v_813;
    float v_814;
    float v_815;
    float v_816;
    float v_817;
    float v_818;
    bool v_819;
    float cond_49;
    float v_820;
    float ApplyUnary_ret_17;
    float ApplyUnary_ret_18;
    float v_821;
    uint v_822;
    uint v_823;
    uint v_824;
    float ApplyUnary_ret_19;
    uint v_825;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = GemmCoopF32_gid;
    v_2 = GemmCoopF32_tid;
    v_3 = v_2.x;
    while (true) {
        v_4 = v_1.y;
        v_5 = gp.gridX;
        v_6 = v_4 * v_5;
        v_7 = v_1.x;
        v_8 = v_6 + v_7;
        v_9 = gp.tilesM;
        v_10 = gp.tilesN;
        v_11 = v_9 * v_10;
        v_12 = v_8 / v_11;
        v_13 = v_8 % v_11;
        v_14 = v_13 / v_10;
        v_15 = v_13 % v_10;
        v_16 = gp.batch;
        v_17 = v_12 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_3 / 32u;
        v_19 = v_18 / 2u;
        v_20 = v_18 % 2u;
        v_21 = gp.flags;
        v_22 = v_21 & 1u;
        v_23 = v_22 != 0u;
        v_24 = v_21 & 2u;
        v_25 = v_24 != 0u;
        v_26 = gp.oa;
        v_27 = gp.sa;
        v_28 = v_12 * v_27;
        v_29 = v_26 + v_28;
        v_30 = gp.ob;
        v_31 = gp.sb;
        v_32 = v_12 * v_31;
        v_33 = v_30 + v_32;
        v_34 = gp.oc;
        v_35 = gp.sc;
        v_36 = v_12 * v_35;
        v_37 = v_34 + v_36;
        acc00 = coopZero_CoopMatrix_float_16x16_Acc();
        acc01 = coopZero_CoopMatrix_float_16x16_Acc();
        acc10 = coopZero_CoopMatrix_float_16x16_Acc();
        acc11 = coopZero_CoopMatrix_float_16x16_Acc();
        k0 = 0u;
        while (true) {
            v_38 = gp.k;
            v_39 = k0 < v_38;
            if (!(v_39)) {
                break;
            }
            i = 0u;
            while (true) {
                v_40 = i < 8u;
                if (!(v_40)) {
                    break;
                }
                v_41 = i * 128u;
                v_42 = v_3 + v_41;
                if (v_23) {
                    v_43 = v_42 % 64u;
                    cond = v_43;
                } else {
                    v_44 = v_42 / 16u;
                    cond = v_44;
                }
                if (v_23) {
                    v_45 = v_42 / 64u;
                    cond_1 = v_45;
                } else {
                    v_46 = v_42 % 16u;
                    cond_1 = v_46;
                }
                v_47 = v_14 * 64u;
                v_48 = v_47 + cond;
                v_49 = k0 + cond_1;
                v_50 = gp.m;
                v_51 = v_48 < v_50;
                if (v_51) {
                    v_52 = v_49 < v_38;
                    sc = v_52;
                } else {
                    sc = v_51;
                }
                if (sc) {
                    if (v_23) {
                        v_53 = gp.lda;
                        v_54 = v_49 * v_53;
                        v_55 = v_54 + v_48;
                        cond_2 = v_55;
                    } else {
                        v_56 = gp.lda;
                        v_57 = v_48 * v_56;
                        v_58 = v_57 + v_49;
                        cond_2 = v_58;
                    }
                    v_59 = v_29 + cond_2;
                    v_60 = v_59 * 4u;
                    v_61 = v_60 >> 2u;
                    v_62 = GA.data[v_61];
                    v_63 = as_type<float>(v_62);
                    av = v_63;
                } else {
                    av = 0.0f;
                }
                v_64 = cond * 20u;
                v_65 = v_64 + cond_1;
                As[v_65] = av;
                if (v_25) {
                    v_66 = v_42 % 16u;
                    cond_3 = v_66;
                } else {
                    v_67 = v_42 / 64u;
                    cond_3 = v_67;
                }
                if (v_25) {
                    v_68 = v_42 / 16u;
                    cond_4 = v_68;
                } else {
                    v_69 = v_42 % 64u;
                    cond_4 = v_69;
                }
                v_70 = v_15 * 64u;
                v_71 = v_70 + cond_4;
                v_72 = k0 + cond_3;
                v_73 = gp.n;
                v_74 = v_71 < v_73;
                if (v_74) {
                    v_75 = v_72 < v_38;
                    sc_1 = v_75;
                } else {
                    sc_1 = v_74;
                }
                if (sc_1) {
                    if (v_25) {
                        v_76 = gp.ldb;
                        v_77 = v_71 * v_76;
                        v_78 = v_77 + v_72;
                        cond_5 = v_78;
                    } else {
                        v_79 = gp.ldb;
                        v_80 = v_72 * v_79;
                        v_81 = v_80 + v_71;
                        cond_5 = v_81;
                    }
                    v_82 = v_33 + cond_5;
                    v_83 = v_82 * 4u;
                    v_84 = v_83 >> 2u;
                    v_85 = GB.data[v_84];
                    v_86 = as_type<float>(v_85);
                    bv = v_86;
                } else {
                    bv = 0.0f;
                }
                v_87 = cond_3 * 68u;
                v_88 = v_87 + cond_4;
                Bs[v_88] = bv;
                v_89 = i + 1u;
                i = v_89;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            a0 = coopZero_CoopMatrix_float_16x16_A();
            a1 = coopZero_CoopMatrix_float_16x16_A();
            b0 = coopZero_CoopMatrix_float_16x16_B();
            b1 = coopZero_CoopMatrix_float_16x16_B();
            v_90 = v_19 * 32u;
            v_91 = v_90 * 20u;
            for (uint i1 = 0; i1 < 2; i1++) {
                for (uint j2 = 0; j2 < 2; j2++) {
                    simdgroup_load(v_92.t[i1 * 2 + j2], &(As[v_91]) + (i1 * 8) * 20u + j2 * 8, ulong(20u));
                }
            }
            a0 = v_92;
            v_93 = v_90 + 16u;
            v_94 = v_93 * 20u;
            for (uint i3 = 0; i3 < 2; i3++) {
                for (uint j4 = 0; j4 < 2; j4++) {
                    simdgroup_load(v_95.t[i3 * 2 + j4], &(As[v_94]) + (i3 * 8) * 20u + j4 * 8, ulong(20u));
                }
            }
            a1 = v_95;
            v_96 = v_20 * 32u;
            for (uint i5 = 0; i5 < 2; i5++) {
                for (uint j6 = 0; j6 < 2; j6++) {
                    simdgroup_load(v_97.t[i5 * 2 + j6], &(Bs[v_96]) + (i5 * 8) * 68u + j6 * 8, ulong(68u));
                }
            }
            b0 = v_97;
            v_98 = v_96 + 16u;
            for (uint i7 = 0; i7 < 2; i7++) {
                for (uint j8 = 0; j8 < 2; j8++) {
                    simdgroup_load(v_99.t[i7 * 2 + j8], &(Bs[v_98]) + (i7 * 8) * 68u + j8 * 8, ulong(68u));
                }
            }
            b1 = v_99;
            v_100 = a0;
            v_101 = b0;
            v_102 = acc00;
            for (uint i9 = 0; i9 < 2; i9++) {
                for (uint j10 = 0; j10 < 2; j10++) {
                    auto acc = v_102.t[i9 * 2 + j10];
                    for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_100.t[i9 * 2 + k11], v_101.t[k11 * 2 + j10], acc);
                    v_103.t[i9 * 2 + j10] = acc;
                }
            }
            acc00 = v_103;
            v_104 = a0;
            v_105 = b1;
            v_106 = acc01;
            for (uint i12 = 0; i12 < 2; i12++) {
                for (uint j13 = 0; j13 < 2; j13++) {
                    auto acc = v_106.t[i12 * 2 + j13];
                    for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_104.t[i12 * 2 + k14], v_105.t[k14 * 2 + j13], acc);
                    v_107.t[i12 * 2 + j13] = acc;
                }
            }
            acc01 = v_107;
            v_108 = a1;
            v_109 = b0;
            v_110 = acc10;
            for (uint i15 = 0; i15 < 2; i15++) {
                for (uint j16 = 0; j16 < 2; j16++) {
                    auto acc = v_110.t[i15 * 2 + j16];
                    for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_108.t[i15 * 2 + k17], v_109.t[k17 * 2 + j16], acc);
                    v_111.t[i15 * 2 + j16] = acc;
                }
            }
            acc10 = v_111;
            v_112 = a1;
            v_113 = b1;
            v_114 = acc11;
            for (uint i18 = 0; i18 < 2; i18++) {
                for (uint j19 = 0; j19 < 2; j19++) {
                    auto acc = v_114.t[i18 * 2 + j19];
                    for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_112.t[i18 * 2 + k20], v_113.t[k20 * 2 + j19], acc);
                    v_115.t[i18 * 2 + j19] = acc;
                }
            }
            acc11 = v_115;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_116 = k0 + 16u;
            k0 = v_116;
        }
        v_117 = v_18 * 256u;
        v_118 = acc00;
        for (uint i21 = 0; i21 < 2; i21++) {
            for (uint j22 = 0; j22 < 2; j22++) {
                simdgroup_store(v_118.t[i21 * 2 + j22], &(Cs[v_117]) + (i21 * 8) * 16u + j22 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_119 = i_1 < 8u;
            if (!(v_119)) {
                break;
            }
            v_120 = i_1 * 128u;
            v_121 = v_3 + v_120;
            v_122 = v_121 / 256u;
            v_123 = v_121 % 256u;
            v_124 = v_122 / 2u;
            v_125 = v_124 * 32u;
            v_126 = v_123 / 16u;
            v_127 = v_125 + v_126;
            v_128 = v_122 % 2u;
            v_129 = v_128 * 32u;
            v_130 = v_123 % 16u;
            v_131 = v_129 + v_130;
            v_132 = v_14 * 64u;
            v_133 = v_132 + v_127;
            v_134 = v_15 * 64u;
            v_135 = v_134 + v_131;
            v_136 = gp.m;
            v_137 = v_133 < v_136;
            if (v_137) {
                v_138 = gp.n;
                v_139 = v_135 < v_138;
                sc_2 = v_139;
            } else {
                sc_2 = v_137;
            }
            if (sc_2) {
                v_140 = v_122 * 256u;
                v_141 = v_140 + v_123;
                v_142 = Cs[v_141];
                v_143 = gp.ldc;
                v_144 = v_133 * v_143;
                v_145 = v_37 + v_144;
                v_146 = v_145 + v_135;
                v_147 = gp.alpha;
                v_148 = v_147 * v_142;
                v_149 = gp.beta;
                v_150 = v_149 != 0.0f;
                if (v_150) {
                    v_151 = v_146 * 4u;
                    v_152 = v_151 >> 2u;
                    v_153 = GC.data[v_152];
                    v_154 = as_type<float>(v_153);
                    v_155 = v_149 * v_154;
                    v_156 = v_148 + v_155;
                    v_157 = v_156;
                } else {
                    v_157 = v_148;
                }
                v_158 = gp.hasBias;
                v_159 = v_158 != 0u;
                if (v_159) {
                    v_160 = gp.biasOff;
                    v_161 = gp.biasRow;
                    v_162 = v_161 != 0u;
                    if (v_162) {
                        cond_6 = v_133;
                    } else {
                        cond_6 = v_135;
                    }
                    v_163 = v_160 + cond_6;
                    v_164 = v_163 * 4u;
                    v_165 = v_164 >> 2u;
                    v_166 = GBias.data[v_165];
                    v_167 = as_type<float>(v_166);
                    v_168 = v_157 + v_167;
                    v_169 = v_168;
                } else {
                    v_169 = v_157;
                }
                v_170 = gp.act;
                v_171 = v_170 != 255u;
                if (v_171) {
                    v_172 = gp.p0;
                    v_173 = gp.p1;
                    while (true) {
                        switch (v_170) {
                        default:
                        {
                            ApplyUnary_ret_1 = ApplyUnary_ret;
                            ApplyUnary_returned = false;
                            break;
                        }
                        case 1u:
                        {
                            v_174 = as_type<uint>(v_169);
                            v_175 = v_174 ^ 2147483648u;
                            v_176 = as_type<float>(v_175);
                            ApplyUnary_ret_1 = v_176;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 2u:
                        {
                            v_177 = as_type<uint>(v_169);
                            v_178 = v_177 & 2147483647u;
                            v_179 = as_type<float>(v_178);
                            ApplyUnary_ret_1 = v_179;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 3u:
                        {
                            v_180 = sqrt(v_169);
                            ApplyUnary_ret_1 = v_180;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 4u:
                        {
                            v_181 = 1.0f / v_169;
                            ApplyUnary_ret_1 = v_181;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 5u:
                        {
                            v_182 = exp(v_169);
                            ApplyUnary_ret_1 = v_182;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 6u:
                        {
                            v_183 = log(v_169);
                            ApplyUnary_ret_1 = v_183;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 7u:
                        {
                            v_184 = abs(v_169);
                            v_185 = min(v_184, 20.0f);
                            v_186 = ((-2.0f)) * v_185;
                            v_187 = exp(v_186);
                            v_188 = 1.0f - v_187;
                            v_189 = 1.0f + v_187;
                            v_190 = v_188 / v_189;
                            v_191 = v_169 < 0.0f;
                            if (v_191) {
                                v_192 = -v_190;
                                cond_7 = v_192;
                            } else {
                                v_193 = as_type<uint>(v_169);
                                v_194 = v_193 & 2139095040u;
                                v_195 = v_194 == 2139095040u;
                                if (v_195) {
                                    v_196 = v_193 & 8388607u;
                                    v_197 = v_196 != 0u;
                                    sc_3 = v_197;
                                } else {
                                    sc_3 = v_195;
                                }
                                if (sc_3) {
                                    cond_8 = v_169;
                                } else {
                                    cond_8 = v_190;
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
                                v_198 = abs(v_169);
                                v_199 = v_198 >= 3.9f;
                                if (v_199) {
                                    v_200 = v_169 < 0.0f;
                                    if (v_200) {
                                        cond_9 = (-1.0f);
                                    } else {
                                        cond_9 = 1.0f;
                                    }
                                    ErfF_ret = cond_9;
                                    break;
                                }
                                v_201 = v_198 * v_198;
                                v_202 = 2.0f * v_201;
                                t = v_198;
                                s = v_198;
                                n = 0u;
                                while (true) {
                                    v_203 = n < 80u;
                                    if (!(v_203)) {
                                        s_1 = s;
                                        break;
                                    }
                                    v_204 = t * v_202;
                                    t_1 = n;
                                    v_205 = kErfInv[t_1];
                                    v_206 = v_204 * v_205;
                                    v_207 = s + v_206;
                                    v_208 = v_207 * (1e-08f);
                                    v_209 = v_206 < v_208;
                                    if (v_209) {
                                        s_1 = v_207;
                                        break;
                                    }
                                    v_210 = n + 1u;
                                    t = v_206;
                                    s = v_207;
                                    n = v_210;
                                }
                                v_211 = -v_201;
                                v_212 = exp(v_211);
                                v_213 = 1.1283792f * v_212;
                                v_214 = v_213 * s_1;
                                v_215 = v_169 < 0.0f;
                                if (v_215) {
                                    v_216 = -v_214;
                                    cond_10 = v_216;
                                } else {
                                    cond_10 = v_214;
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
                            v_217 = -v_169;
                            v_218 = exp(v_217);
                            v_219 = 1.0f + v_218;
                            v_220 = 1.0f / v_219;
                            ApplyUnary_ret_1 = v_220;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 10u:
                        {
                            v_221 = as_type<uint>(v_169);
                            v_222 = v_221 & 2139095040u;
                            v_223 = v_222 == 2139095040u;
                            if (v_223) {
                                v_224 = v_221 & 8388607u;
                                v_225 = v_224 != 0u;
                                sc_4 = v_225;
                            } else {
                                sc_4 = v_223;
                            }
                            if (sc_4) {
                                cond_11 = v_169;
                            } else {
                                v_226 = max(v_169, 0.0f);
                                cond_11 = v_226;
                            }
                            ApplyUnary_ret_1 = cond_11;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 11u:
                        {
                            v_227 = v_169 * 0.70710677f;
                            while (true) {
                                v_228 = abs(v_227);
                                v_229 = v_228 >= 3.9f;
                                if (v_229) {
                                    v_230 = v_227 < 0.0f;
                                    if (v_230) {
                                        cond_12 = (-1.0f);
                                    } else {
                                        cond_12 = 1.0f;
                                    }
                                    ErfF_ret_1 = cond_12;
                                    break;
                                }
                                v_231 = v_228 * v_228;
                                v_232 = 2.0f * v_231;
                                t_2 = v_228;
                                s_2 = v_228;
                                n_1 = 0u;
                                while (true) {
                                    v_233 = n_1 < 80u;
                                    if (!(v_233)) {
                                        s_3 = s_2;
                                        break;
                                    }
                                    v_234 = t_2 * v_232;
                                    t_3 = n_1;
                                    v_235 = kErfInv[t_3];
                                    v_236 = v_234 * v_235;
                                    v_237 = s_2 + v_236;
                                    v_238 = v_237 * (1e-08f);
                                    v_239 = v_236 < v_238;
                                    if (v_239) {
                                        s_3 = v_237;
                                        break;
                                    }
                                    v_240 = n_1 + 1u;
                                    t_2 = v_236;
                                    s_2 = v_237;
                                    n_1 = v_240;
                                }
                                v_241 = -v_231;
                                v_242 = exp(v_241);
                                v_243 = 1.1283792f * v_242;
                                v_244 = v_243 * s_3;
                                v_245 = v_227 < 0.0f;
                                if (v_245) {
                                    v_246 = -v_244;
                                    cond_13 = v_246;
                                } else {
                                    cond_13 = v_244;
                                }
                                ErfF_ret_1 = cond_13;
                                break;
                            }
                            v_247 = 1.0f + ErfF_ret_1;
                            v_248 = v_169 * 0.5f;
                            v_249 = v_248 * v_247;
                            ApplyUnary_ret_1 = v_249;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 12u:
                        {
                            v_250 = v_169 * v_169;
                            v_251 = v_250 * v_169;
                            v_252 = 0.044715f * v_251;
                            v_253 = v_169 + v_252;
                            v_254 = 0.7978846f * v_253;
                            v_255 = abs(v_254);
                            v_256 = min(v_255, 20.0f);
                            v_257 = ((-2.0f)) * v_256;
                            v_258 = exp(v_257);
                            v_259 = 1.0f - v_258;
                            v_260 = 1.0f + v_258;
                            v_261 = v_259 / v_260;
                            v_262 = v_254 < 0.0f;
                            if (v_262) {
                                v_263 = -v_261;
                                cond_14 = v_263;
                            } else {
                                v_264 = as_type<uint>(v_254);
                                v_265 = v_264 & 2139095040u;
                                v_266 = v_265 == 2139095040u;
                                if (v_266) {
                                    v_267 = v_264 & 8388607u;
                                    v_268 = v_267 != 0u;
                                    sc_5 = v_268;
                                } else {
                                    sc_5 = v_266;
                                }
                                if (sc_5) {
                                    cond_15 = v_254;
                                } else {
                                    cond_15 = v_261;
                                }
                                cond_14 = cond_15;
                            }
                            v_269 = 1.0f + cond_14;
                            v_270 = 0.5f * v_169;
                            v_271 = v_270 * v_269;
                            ApplyUnary_ret_1 = v_271;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 13u:
                        {
                            v_272 = -v_169;
                            v_273 = exp(v_272);
                            v_274 = 1.0f + v_273;
                            v_275 = v_169 / v_274;
                            ApplyUnary_ret_1 = v_275;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 14u:
                        {
                            v_276 = v_172 * v_169;
                            v_277 = v_276 + v_173;
                            v_278 = min(1.0f, v_277);
                            v_279 = max(0.0f, v_278);
                            ApplyUnary_ret_1 = v_279;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 15u:
                        {
                            v_280 = precise::divide(v_169, 6.0f);
                            v_281 = v_280 + 0.5f;
                            v_282 = min(1.0f, v_281);
                            v_283 = max(0.0f, v_282);
                            v_284 = v_169 * v_283;
                            ApplyUnary_ret_1 = v_284;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 16u:
                        {
                            v_285 = max(v_169, v_172);
                            v_286 = min(v_285, v_173);
                            ApplyUnary_ret_1 = v_286;
                            ApplyUnary_returned = true;
                            break;
                        }
                        case 17u:
                        {
                            v_287 = v_169 >= 0.0f;
                            if (v_287) {
                                cond_16 = v_169;
                            } else {
                                v_288 = v_172 * v_169;
                                cond_16 = v_288;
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
                        ApplyUnary_ret_2 = v_169;
                        break;
                    }
                    ApplyUnary_ret_3 = ApplyUnary_ret_2;
                    v_289 = ApplyUnary_ret_2;
                } else {
                    ApplyUnary_ret_3 = ApplyUnary_ret;
                    v_289 = v_169;
                }
                v_290 = v_146 * 4u;
                v_291 = v_290 >> 2u;
                v_292 = as_type<uint>(v_289);
                GC.data[v_291] = v_292;
                ApplyUnary_ret_4 = ApplyUnary_ret_3;
            } else {
                ApplyUnary_ret_4 = ApplyUnary_ret;
            }
            v_293 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_4;
            i_1 = v_293;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_294 = acc01;
        for (uint i23 = 0; i23 < 2; i23++) {
            for (uint j24 = 0; j24 < 2; j24++) {
                simdgroup_store(v_294.t[i23 * 2 + j24], &(Cs[v_117]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret_5 = 0.0f;
        i_2 = 0u;
        while (true) {
            v_295 = i_2 < 8u;
            if (!(v_295)) {
                break;
            }
            v_296 = i_2 * 128u;
            v_297 = v_3 + v_296;
            v_298 = v_297 / 256u;
            v_299 = v_297 % 256u;
            v_300 = v_298 / 2u;
            v_301 = v_300 * 32u;
            v_302 = v_299 / 16u;
            v_303 = v_301 + v_302;
            v_304 = v_298 % 2u;
            v_305 = v_304 * 32u;
            v_306 = v_305 + 16u;
            v_307 = v_299 % 16u;
            v_308 = v_306 + v_307;
            v_309 = v_14 * 64u;
            v_310 = v_309 + v_303;
            v_311 = v_15 * 64u;
            v_312 = v_311 + v_308;
            v_313 = gp.m;
            v_314 = v_310 < v_313;
            if (v_314) {
                v_315 = gp.n;
                v_316 = v_312 < v_315;
                sc_6 = v_316;
            } else {
                sc_6 = v_314;
            }
            if (sc_6) {
                v_317 = v_298 * 256u;
                v_318 = v_317 + v_299;
                v_319 = Cs[v_318];
                v_320 = gp.ldc;
                v_321 = v_310 * v_320;
                v_322 = v_37 + v_321;
                v_323 = v_322 + v_312;
                v_324 = gp.alpha;
                v_325 = v_324 * v_319;
                v_326 = gp.beta;
                v_327 = v_326 != 0.0f;
                if (v_327) {
                    v_328 = v_323 * 4u;
                    v_329 = v_328 >> 2u;
                    v_330 = GC.data[v_329];
                    v_331 = as_type<float>(v_330);
                    v_332 = v_326 * v_331;
                    v_333 = v_325 + v_332;
                    v_334 = v_333;
                } else {
                    v_334 = v_325;
                }
                v_335 = gp.hasBias;
                v_336 = v_335 != 0u;
                if (v_336) {
                    v_337 = gp.biasOff;
                    v_338 = gp.biasRow;
                    v_339 = v_338 != 0u;
                    if (v_339) {
                        cond_17 = v_310;
                    } else {
                        cond_17 = v_312;
                    }
                    v_340 = v_337 + cond_17;
                    v_341 = v_340 * 4u;
                    v_342 = v_341 >> 2u;
                    v_343 = GBias.data[v_342];
                    v_344 = as_type<float>(v_343);
                    v_345 = v_334 + v_344;
                    v_346 = v_345;
                } else {
                    v_346 = v_334;
                }
                v_347 = gp.act;
                v_348 = v_347 != 255u;
                if (v_348) {
                    v_349 = gp.p0;
                    v_350 = gp.p1;
                    while (true) {
                        switch (v_347) {
                        default:
                        {
                            ApplyUnary_ret_6 = ApplyUnary_ret_5;
                            ApplyUnary_returned_1 = false;
                            break;
                        }
                        case 1u:
                        {
                            v_351 = as_type<uint>(v_346);
                            v_352 = v_351 ^ 2147483648u;
                            v_353 = as_type<float>(v_352);
                            ApplyUnary_ret_6 = v_353;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 2u:
                        {
                            v_354 = as_type<uint>(v_346);
                            v_355 = v_354 & 2147483647u;
                            v_356 = as_type<float>(v_355);
                            ApplyUnary_ret_6 = v_356;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 3u:
                        {
                            v_357 = sqrt(v_346);
                            ApplyUnary_ret_6 = v_357;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 4u:
                        {
                            v_358 = 1.0f / v_346;
                            ApplyUnary_ret_6 = v_358;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 5u:
                        {
                            v_359 = exp(v_346);
                            ApplyUnary_ret_6 = v_359;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 6u:
                        {
                            v_360 = log(v_346);
                            ApplyUnary_ret_6 = v_360;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 7u:
                        {
                            v_361 = abs(v_346);
                            v_362 = min(v_361, 20.0f);
                            v_363 = ((-2.0f)) * v_362;
                            v_364 = exp(v_363);
                            v_365 = 1.0f - v_364;
                            v_366 = 1.0f + v_364;
                            v_367 = v_365 / v_366;
                            v_368 = v_346 < 0.0f;
                            if (v_368) {
                                v_369 = -v_367;
                                cond_18 = v_369;
                            } else {
                                v_370 = as_type<uint>(v_346);
                                v_371 = v_370 & 2139095040u;
                                v_372 = v_371 == 2139095040u;
                                if (v_372) {
                                    v_373 = v_370 & 8388607u;
                                    v_374 = v_373 != 0u;
                                    sc_7 = v_374;
                                } else {
                                    sc_7 = v_372;
                                }
                                if (sc_7) {
                                    cond_19 = v_346;
                                } else {
                                    cond_19 = v_367;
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
                                v_375 = abs(v_346);
                                v_376 = v_375 >= 3.9f;
                                if (v_376) {
                                    v_377 = v_346 < 0.0f;
                                    if (v_377) {
                                        cond_20 = (-1.0f);
                                    } else {
                                        cond_20 = 1.0f;
                                    }
                                    ErfF_ret_2 = cond_20;
                                    break;
                                }
                                v_378 = v_375 * v_375;
                                v_379 = 2.0f * v_378;
                                t_4 = v_375;
                                s_4 = v_375;
                                n_2 = 0u;
                                while (true) {
                                    v_380 = n_2 < 80u;
                                    if (!(v_380)) {
                                        s_5 = s_4;
                                        break;
                                    }
                                    v_381 = t_4 * v_379;
                                    t_5 = n_2;
                                    v_382 = kErfInv[t_5];
                                    v_383 = v_381 * v_382;
                                    v_384 = s_4 + v_383;
                                    v_385 = v_384 * (1e-08f);
                                    v_386 = v_383 < v_385;
                                    if (v_386) {
                                        s_5 = v_384;
                                        break;
                                    }
                                    v_387 = n_2 + 1u;
                                    t_4 = v_383;
                                    s_4 = v_384;
                                    n_2 = v_387;
                                }
                                v_388 = -v_378;
                                v_389 = exp(v_388);
                                v_390 = 1.1283792f * v_389;
                                v_391 = v_390 * s_5;
                                v_392 = v_346 < 0.0f;
                                if (v_392) {
                                    v_393 = -v_391;
                                    cond_21 = v_393;
                                } else {
                                    cond_21 = v_391;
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
                            v_394 = -v_346;
                            v_395 = exp(v_394);
                            v_396 = 1.0f + v_395;
                            v_397 = 1.0f / v_396;
                            ApplyUnary_ret_6 = v_397;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 10u:
                        {
                            v_398 = as_type<uint>(v_346);
                            v_399 = v_398 & 2139095040u;
                            v_400 = v_399 == 2139095040u;
                            if (v_400) {
                                v_401 = v_398 & 8388607u;
                                v_402 = v_401 != 0u;
                                sc_8 = v_402;
                            } else {
                                sc_8 = v_400;
                            }
                            if (sc_8) {
                                cond_22 = v_346;
                            } else {
                                v_403 = max(v_346, 0.0f);
                                cond_22 = v_403;
                            }
                            ApplyUnary_ret_6 = cond_22;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 11u:
                        {
                            v_404 = v_346 * 0.70710677f;
                            while (true) {
                                v_405 = abs(v_404);
                                v_406 = v_405 >= 3.9f;
                                if (v_406) {
                                    v_407 = v_404 < 0.0f;
                                    if (v_407) {
                                        cond_23 = (-1.0f);
                                    } else {
                                        cond_23 = 1.0f;
                                    }
                                    ErfF_ret_3 = cond_23;
                                    break;
                                }
                                v_408 = v_405 * v_405;
                                v_409 = 2.0f * v_408;
                                t_6 = v_405;
                                s_6 = v_405;
                                n_3 = 0u;
                                while (true) {
                                    v_410 = n_3 < 80u;
                                    if (!(v_410)) {
                                        s_7 = s_6;
                                        break;
                                    }
                                    v_411 = t_6 * v_409;
                                    t_7 = n_3;
                                    v_412 = kErfInv[t_7];
                                    v_413 = v_411 * v_412;
                                    v_414 = s_6 + v_413;
                                    v_415 = v_414 * (1e-08f);
                                    v_416 = v_413 < v_415;
                                    if (v_416) {
                                        s_7 = v_414;
                                        break;
                                    }
                                    v_417 = n_3 + 1u;
                                    t_6 = v_413;
                                    s_6 = v_414;
                                    n_3 = v_417;
                                }
                                v_418 = -v_408;
                                v_419 = exp(v_418);
                                v_420 = 1.1283792f * v_419;
                                v_421 = v_420 * s_7;
                                v_422 = v_404 < 0.0f;
                                if (v_422) {
                                    v_423 = -v_421;
                                    cond_24 = v_423;
                                } else {
                                    cond_24 = v_421;
                                }
                                ErfF_ret_3 = cond_24;
                                break;
                            }
                            v_424 = 1.0f + ErfF_ret_3;
                            v_425 = v_346 * 0.5f;
                            v_426 = v_425 * v_424;
                            ApplyUnary_ret_6 = v_426;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 12u:
                        {
                            v_427 = v_346 * v_346;
                            v_428 = v_427 * v_346;
                            v_429 = 0.044715f * v_428;
                            v_430 = v_346 + v_429;
                            v_431 = 0.7978846f * v_430;
                            v_432 = abs(v_431);
                            v_433 = min(v_432, 20.0f);
                            v_434 = ((-2.0f)) * v_433;
                            v_435 = exp(v_434);
                            v_436 = 1.0f - v_435;
                            v_437 = 1.0f + v_435;
                            v_438 = v_436 / v_437;
                            v_439 = v_431 < 0.0f;
                            if (v_439) {
                                v_440 = -v_438;
                                cond_25 = v_440;
                            } else {
                                v_441 = as_type<uint>(v_431);
                                v_442 = v_441 & 2139095040u;
                                v_443 = v_442 == 2139095040u;
                                if (v_443) {
                                    v_444 = v_441 & 8388607u;
                                    v_445 = v_444 != 0u;
                                    sc_9 = v_445;
                                } else {
                                    sc_9 = v_443;
                                }
                                if (sc_9) {
                                    cond_26 = v_431;
                                } else {
                                    cond_26 = v_438;
                                }
                                cond_25 = cond_26;
                            }
                            v_446 = 1.0f + cond_25;
                            v_447 = 0.5f * v_346;
                            v_448 = v_447 * v_446;
                            ApplyUnary_ret_6 = v_448;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 13u:
                        {
                            v_449 = -v_346;
                            v_450 = exp(v_449);
                            v_451 = 1.0f + v_450;
                            v_452 = v_346 / v_451;
                            ApplyUnary_ret_6 = v_452;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 14u:
                        {
                            v_453 = v_349 * v_346;
                            v_454 = v_453 + v_350;
                            v_455 = min(1.0f, v_454);
                            v_456 = max(0.0f, v_455);
                            ApplyUnary_ret_6 = v_456;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 15u:
                        {
                            v_457 = precise::divide(v_346, 6.0f);
                            v_458 = v_457 + 0.5f;
                            v_459 = min(1.0f, v_458);
                            v_460 = max(0.0f, v_459);
                            v_461 = v_346 * v_460;
                            ApplyUnary_ret_6 = v_461;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 16u:
                        {
                            v_462 = max(v_346, v_349);
                            v_463 = min(v_462, v_350);
                            ApplyUnary_ret_6 = v_463;
                            ApplyUnary_returned_1 = true;
                            break;
                        }
                        case 17u:
                        {
                            v_464 = v_346 >= 0.0f;
                            if (v_464) {
                                cond_27 = v_346;
                            } else {
                                v_465 = v_349 * v_346;
                                cond_27 = v_465;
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
                        ApplyUnary_ret_7 = v_346;
                        break;
                    }
                    ApplyUnary_ret_8 = ApplyUnary_ret_7;
                    v_466 = ApplyUnary_ret_7;
                } else {
                    ApplyUnary_ret_8 = ApplyUnary_ret_5;
                    v_466 = v_346;
                }
                v_467 = v_323 * 4u;
                v_468 = v_467 >> 2u;
                v_469 = as_type<uint>(v_466);
                GC.data[v_468] = v_469;
                ApplyUnary_ret_9 = ApplyUnary_ret_8;
            } else {
                ApplyUnary_ret_9 = ApplyUnary_ret_5;
            }
            v_470 = i_2 + 1u;
            ApplyUnary_ret_5 = ApplyUnary_ret_9;
            i_2 = v_470;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_471 = acc10;
        for (uint i25 = 0; i25 < 2; i25++) {
            for (uint j26 = 0; j26 < 2; j26++) {
                simdgroup_store(v_471.t[i25 * 2 + j26], &(Cs[v_117]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret_10 = 0.0f;
        i_3 = 0u;
        while (true) {
            v_472 = i_3 < 8u;
            if (!(v_472)) {
                break;
            }
            v_473 = i_3 * 128u;
            v_474 = v_3 + v_473;
            v_475 = v_474 / 256u;
            v_476 = v_474 % 256u;
            v_477 = v_475 / 2u;
            v_478 = v_477 * 32u;
            v_479 = v_478 + 16u;
            v_480 = v_476 / 16u;
            v_481 = v_479 + v_480;
            v_482 = v_475 % 2u;
            v_483 = v_482 * 32u;
            v_484 = v_476 % 16u;
            v_485 = v_483 + v_484;
            v_486 = v_14 * 64u;
            v_487 = v_486 + v_481;
            v_488 = v_15 * 64u;
            v_489 = v_488 + v_485;
            v_490 = gp.m;
            v_491 = v_487 < v_490;
            if (v_491) {
                v_492 = gp.n;
                v_493 = v_489 < v_492;
                sc_10 = v_493;
            } else {
                sc_10 = v_491;
            }
            if (sc_10) {
                v_494 = v_475 * 256u;
                v_495 = v_494 + v_476;
                v_496 = Cs[v_495];
                v_497 = gp.ldc;
                v_498 = v_487 * v_497;
                v_499 = v_37 + v_498;
                v_500 = v_499 + v_489;
                v_501 = gp.alpha;
                v_502 = v_501 * v_496;
                v_503 = gp.beta;
                v_504 = v_503 != 0.0f;
                if (v_504) {
                    v_505 = v_500 * 4u;
                    v_506 = v_505 >> 2u;
                    v_507 = GC.data[v_506];
                    v_508 = as_type<float>(v_507);
                    v_509 = v_503 * v_508;
                    v_510 = v_502 + v_509;
                    v_511 = v_510;
                } else {
                    v_511 = v_502;
                }
                v_512 = gp.hasBias;
                v_513 = v_512 != 0u;
                if (v_513) {
                    v_514 = gp.biasOff;
                    v_515 = gp.biasRow;
                    v_516 = v_515 != 0u;
                    if (v_516) {
                        cond_28 = v_487;
                    } else {
                        cond_28 = v_489;
                    }
                    v_517 = v_514 + cond_28;
                    v_518 = v_517 * 4u;
                    v_519 = v_518 >> 2u;
                    v_520 = GBias.data[v_519];
                    v_521 = as_type<float>(v_520);
                    v_522 = v_511 + v_521;
                    v_523 = v_522;
                } else {
                    v_523 = v_511;
                }
                v_524 = gp.act;
                v_525 = v_524 != 255u;
                if (v_525) {
                    v_526 = gp.p0;
                    v_527 = gp.p1;
                    while (true) {
                        switch (v_524) {
                        default:
                        {
                            ApplyUnary_ret_11 = ApplyUnary_ret_10;
                            ApplyUnary_returned_2 = false;
                            break;
                        }
                        case 1u:
                        {
                            v_528 = as_type<uint>(v_523);
                            v_529 = v_528 ^ 2147483648u;
                            v_530 = as_type<float>(v_529);
                            ApplyUnary_ret_11 = v_530;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 2u:
                        {
                            v_531 = as_type<uint>(v_523);
                            v_532 = v_531 & 2147483647u;
                            v_533 = as_type<float>(v_532);
                            ApplyUnary_ret_11 = v_533;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 3u:
                        {
                            v_534 = sqrt(v_523);
                            ApplyUnary_ret_11 = v_534;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 4u:
                        {
                            v_535 = 1.0f / v_523;
                            ApplyUnary_ret_11 = v_535;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 5u:
                        {
                            v_536 = exp(v_523);
                            ApplyUnary_ret_11 = v_536;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 6u:
                        {
                            v_537 = log(v_523);
                            ApplyUnary_ret_11 = v_537;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 7u:
                        {
                            v_538 = abs(v_523);
                            v_539 = min(v_538, 20.0f);
                            v_540 = ((-2.0f)) * v_539;
                            v_541 = exp(v_540);
                            v_542 = 1.0f - v_541;
                            v_543 = 1.0f + v_541;
                            v_544 = v_542 / v_543;
                            v_545 = v_523 < 0.0f;
                            if (v_545) {
                                v_546 = -v_544;
                                cond_29 = v_546;
                            } else {
                                v_547 = as_type<uint>(v_523);
                                v_548 = v_547 & 2139095040u;
                                v_549 = v_548 == 2139095040u;
                                if (v_549) {
                                    v_550 = v_547 & 8388607u;
                                    v_551 = v_550 != 0u;
                                    sc_11 = v_551;
                                } else {
                                    sc_11 = v_549;
                                }
                                if (sc_11) {
                                    cond_30 = v_523;
                                } else {
                                    cond_30 = v_544;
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
                                v_552 = abs(v_523);
                                v_553 = v_552 >= 3.9f;
                                if (v_553) {
                                    v_554 = v_523 < 0.0f;
                                    if (v_554) {
                                        cond_31 = (-1.0f);
                                    } else {
                                        cond_31 = 1.0f;
                                    }
                                    ErfF_ret_4 = cond_31;
                                    break;
                                }
                                v_555 = v_552 * v_552;
                                v_556 = 2.0f * v_555;
                                t_8 = v_552;
                                s_8 = v_552;
                                n_4 = 0u;
                                while (true) {
                                    v_557 = n_4 < 80u;
                                    if (!(v_557)) {
                                        s_9 = s_8;
                                        break;
                                    }
                                    v_558 = t_8 * v_556;
                                    t_9 = n_4;
                                    v_559 = kErfInv[t_9];
                                    v_560 = v_558 * v_559;
                                    v_561 = s_8 + v_560;
                                    v_562 = v_561 * (1e-08f);
                                    v_563 = v_560 < v_562;
                                    if (v_563) {
                                        s_9 = v_561;
                                        break;
                                    }
                                    v_564 = n_4 + 1u;
                                    t_8 = v_560;
                                    s_8 = v_561;
                                    n_4 = v_564;
                                }
                                v_565 = -v_555;
                                v_566 = exp(v_565);
                                v_567 = 1.1283792f * v_566;
                                v_568 = v_567 * s_9;
                                v_569 = v_523 < 0.0f;
                                if (v_569) {
                                    v_570 = -v_568;
                                    cond_32 = v_570;
                                } else {
                                    cond_32 = v_568;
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
                            v_571 = -v_523;
                            v_572 = exp(v_571);
                            v_573 = 1.0f + v_572;
                            v_574 = 1.0f / v_573;
                            ApplyUnary_ret_11 = v_574;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 10u:
                        {
                            v_575 = as_type<uint>(v_523);
                            v_576 = v_575 & 2139095040u;
                            v_577 = v_576 == 2139095040u;
                            if (v_577) {
                                v_578 = v_575 & 8388607u;
                                v_579 = v_578 != 0u;
                                sc_12 = v_579;
                            } else {
                                sc_12 = v_577;
                            }
                            if (sc_12) {
                                cond_33 = v_523;
                            } else {
                                v_580 = max(v_523, 0.0f);
                                cond_33 = v_580;
                            }
                            ApplyUnary_ret_11 = cond_33;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 11u:
                        {
                            v_581 = v_523 * 0.70710677f;
                            while (true) {
                                v_582 = abs(v_581);
                                v_583 = v_582 >= 3.9f;
                                if (v_583) {
                                    v_584 = v_581 < 0.0f;
                                    if (v_584) {
                                        cond_34 = (-1.0f);
                                    } else {
                                        cond_34 = 1.0f;
                                    }
                                    ErfF_ret_5 = cond_34;
                                    break;
                                }
                                v_585 = v_582 * v_582;
                                v_586 = 2.0f * v_585;
                                t_10 = v_582;
                                s_10 = v_582;
                                n_5 = 0u;
                                while (true) {
                                    v_587 = n_5 < 80u;
                                    if (!(v_587)) {
                                        s_11 = s_10;
                                        break;
                                    }
                                    v_588 = t_10 * v_586;
                                    t_11 = n_5;
                                    v_589 = kErfInv[t_11];
                                    v_590 = v_588 * v_589;
                                    v_591 = s_10 + v_590;
                                    v_592 = v_591 * (1e-08f);
                                    v_593 = v_590 < v_592;
                                    if (v_593) {
                                        s_11 = v_591;
                                        break;
                                    }
                                    v_594 = n_5 + 1u;
                                    t_10 = v_590;
                                    s_10 = v_591;
                                    n_5 = v_594;
                                }
                                v_595 = -v_585;
                                v_596 = exp(v_595);
                                v_597 = 1.1283792f * v_596;
                                v_598 = v_597 * s_11;
                                v_599 = v_581 < 0.0f;
                                if (v_599) {
                                    v_600 = -v_598;
                                    cond_35 = v_600;
                                } else {
                                    cond_35 = v_598;
                                }
                                ErfF_ret_5 = cond_35;
                                break;
                            }
                            v_601 = 1.0f + ErfF_ret_5;
                            v_602 = v_523 * 0.5f;
                            v_603 = v_602 * v_601;
                            ApplyUnary_ret_11 = v_603;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 12u:
                        {
                            v_604 = v_523 * v_523;
                            v_605 = v_604 * v_523;
                            v_606 = 0.044715f * v_605;
                            v_607 = v_523 + v_606;
                            v_608 = 0.7978846f * v_607;
                            v_609 = abs(v_608);
                            v_610 = min(v_609, 20.0f);
                            v_611 = ((-2.0f)) * v_610;
                            v_612 = exp(v_611);
                            v_613 = 1.0f - v_612;
                            v_614 = 1.0f + v_612;
                            v_615 = v_613 / v_614;
                            v_616 = v_608 < 0.0f;
                            if (v_616) {
                                v_617 = -v_615;
                                cond_36 = v_617;
                            } else {
                                v_618 = as_type<uint>(v_608);
                                v_619 = v_618 & 2139095040u;
                                v_620 = v_619 == 2139095040u;
                                if (v_620) {
                                    v_621 = v_618 & 8388607u;
                                    v_622 = v_621 != 0u;
                                    sc_13 = v_622;
                                } else {
                                    sc_13 = v_620;
                                }
                                if (sc_13) {
                                    cond_37 = v_608;
                                } else {
                                    cond_37 = v_615;
                                }
                                cond_36 = cond_37;
                            }
                            v_623 = 1.0f + cond_36;
                            v_624 = 0.5f * v_523;
                            v_625 = v_624 * v_623;
                            ApplyUnary_ret_11 = v_625;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 13u:
                        {
                            v_626 = -v_523;
                            v_627 = exp(v_626);
                            v_628 = 1.0f + v_627;
                            v_629 = v_523 / v_628;
                            ApplyUnary_ret_11 = v_629;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 14u:
                        {
                            v_630 = v_526 * v_523;
                            v_631 = v_630 + v_527;
                            v_632 = min(1.0f, v_631);
                            v_633 = max(0.0f, v_632);
                            ApplyUnary_ret_11 = v_633;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 15u:
                        {
                            v_634 = precise::divide(v_523, 6.0f);
                            v_635 = v_634 + 0.5f;
                            v_636 = min(1.0f, v_635);
                            v_637 = max(0.0f, v_636);
                            v_638 = v_523 * v_637;
                            ApplyUnary_ret_11 = v_638;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 16u:
                        {
                            v_639 = max(v_523, v_526);
                            v_640 = min(v_639, v_527);
                            ApplyUnary_ret_11 = v_640;
                            ApplyUnary_returned_2 = true;
                            break;
                        }
                        case 17u:
                        {
                            v_641 = v_523 >= 0.0f;
                            if (v_641) {
                                cond_38 = v_523;
                            } else {
                                v_642 = v_526 * v_523;
                                cond_38 = v_642;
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
                        ApplyUnary_ret_12 = v_523;
                        break;
                    }
                    ApplyUnary_ret_13 = ApplyUnary_ret_12;
                    v_643 = ApplyUnary_ret_12;
                } else {
                    ApplyUnary_ret_13 = ApplyUnary_ret_10;
                    v_643 = v_523;
                }
                v_644 = v_500 * 4u;
                v_645 = v_644 >> 2u;
                v_646 = as_type<uint>(v_643);
                GC.data[v_645] = v_646;
                ApplyUnary_ret_14 = ApplyUnary_ret_13;
            } else {
                ApplyUnary_ret_14 = ApplyUnary_ret_10;
            }
            v_647 = i_3 + 1u;
            ApplyUnary_ret_10 = ApplyUnary_ret_14;
            i_3 = v_647;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_648 = acc11;
        for (uint i27 = 0; i27 < 2; i27++) {
            for (uint j28 = 0; j28 < 2; j28++) {
                simdgroup_store(v_648.t[i27 * 2 + j28], &(Cs[v_117]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret_15 = 0.0f;
        i_4 = 0u;
        while (true) {
            v_649 = i_4 < 8u;
            if (!(v_649)) {
                break;
            }
            v_650 = i_4 * 128u;
            v_651 = v_3 + v_650;
            v_652 = v_651 / 256u;
            v_653 = v_651 % 256u;
            v_654 = v_652 / 2u;
            v_655 = v_654 * 32u;
            v_656 = v_655 + 16u;
            v_657 = v_653 / 16u;
            v_658 = v_656 + v_657;
            v_659 = v_652 % 2u;
            v_660 = v_659 * 32u;
            v_661 = v_660 + 16u;
            v_662 = v_653 % 16u;
            v_663 = v_661 + v_662;
            v_664 = v_14 * 64u;
            v_665 = v_664 + v_658;
            v_666 = v_15 * 64u;
            v_667 = v_666 + v_663;
            v_668 = gp.m;
            v_669 = v_665 < v_668;
            if (v_669) {
                v_670 = gp.n;
                v_671 = v_667 < v_670;
                sc_14 = v_671;
            } else {
                sc_14 = v_669;
            }
            if (sc_14) {
                v_672 = v_652 * 256u;
                v_673 = v_672 + v_653;
                v_674 = Cs[v_673];
                v_675 = gp.ldc;
                v_676 = v_665 * v_675;
                v_677 = v_37 + v_676;
                v_678 = v_677 + v_667;
                v_679 = gp.alpha;
                v_680 = v_679 * v_674;
                v_681 = gp.beta;
                v_682 = v_681 != 0.0f;
                if (v_682) {
                    v_683 = v_678 * 4u;
                    v_684 = v_683 >> 2u;
                    v_685 = GC.data[v_684];
                    v_686 = as_type<float>(v_685);
                    v_687 = v_681 * v_686;
                    v_688 = v_680 + v_687;
                    v_689 = v_688;
                } else {
                    v_689 = v_680;
                }
                v_690 = gp.hasBias;
                v_691 = v_690 != 0u;
                if (v_691) {
                    v_692 = gp.biasOff;
                    v_693 = gp.biasRow;
                    v_694 = v_693 != 0u;
                    if (v_694) {
                        cond_39 = v_665;
                    } else {
                        cond_39 = v_667;
                    }
                    v_695 = v_692 + cond_39;
                    v_696 = v_695 * 4u;
                    v_697 = v_696 >> 2u;
                    v_698 = GBias.data[v_697];
                    v_699 = as_type<float>(v_698);
                    v_700 = v_689 + v_699;
                    v_701 = v_700;
                } else {
                    v_701 = v_689;
                }
                v_702 = gp.act;
                v_703 = v_702 != 255u;
                if (v_703) {
                    v_704 = gp.p0;
                    v_705 = gp.p1;
                    while (true) {
                        switch (v_702) {
                        default:
                        {
                            ApplyUnary_ret_16 = ApplyUnary_ret_15;
                            ApplyUnary_returned_3 = false;
                            break;
                        }
                        case 1u:
                        {
                            v_706 = as_type<uint>(v_701);
                            v_707 = v_706 ^ 2147483648u;
                            v_708 = as_type<float>(v_707);
                            ApplyUnary_ret_16 = v_708;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 2u:
                        {
                            v_709 = as_type<uint>(v_701);
                            v_710 = v_709 & 2147483647u;
                            v_711 = as_type<float>(v_710);
                            ApplyUnary_ret_16 = v_711;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 3u:
                        {
                            v_712 = sqrt(v_701);
                            ApplyUnary_ret_16 = v_712;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 4u:
                        {
                            v_713 = 1.0f / v_701;
                            ApplyUnary_ret_16 = v_713;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 5u:
                        {
                            v_714 = exp(v_701);
                            ApplyUnary_ret_16 = v_714;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 6u:
                        {
                            v_715 = log(v_701);
                            ApplyUnary_ret_16 = v_715;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 7u:
                        {
                            v_716 = abs(v_701);
                            v_717 = min(v_716, 20.0f);
                            v_718 = ((-2.0f)) * v_717;
                            v_719 = exp(v_718);
                            v_720 = 1.0f - v_719;
                            v_721 = 1.0f + v_719;
                            v_722 = v_720 / v_721;
                            v_723 = v_701 < 0.0f;
                            if (v_723) {
                                v_724 = -v_722;
                                cond_40 = v_724;
                            } else {
                                v_725 = as_type<uint>(v_701);
                                v_726 = v_725 & 2139095040u;
                                v_727 = v_726 == 2139095040u;
                                if (v_727) {
                                    v_728 = v_725 & 8388607u;
                                    v_729 = v_728 != 0u;
                                    sc_15 = v_729;
                                } else {
                                    sc_15 = v_727;
                                }
                                if (sc_15) {
                                    cond_41 = v_701;
                                } else {
                                    cond_41 = v_722;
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
                                v_730 = abs(v_701);
                                v_731 = v_730 >= 3.9f;
                                if (v_731) {
                                    v_732 = v_701 < 0.0f;
                                    if (v_732) {
                                        cond_42 = (-1.0f);
                                    } else {
                                        cond_42 = 1.0f;
                                    }
                                    ErfF_ret_6 = cond_42;
                                    break;
                                }
                                v_733 = v_730 * v_730;
                                v_734 = 2.0f * v_733;
                                t_12 = v_730;
                                s_12 = v_730;
                                n_6 = 0u;
                                while (true) {
                                    v_735 = n_6 < 80u;
                                    if (!(v_735)) {
                                        s_13 = s_12;
                                        break;
                                    }
                                    v_736 = t_12 * v_734;
                                    t_13 = n_6;
                                    v_737 = kErfInv[t_13];
                                    v_738 = v_736 * v_737;
                                    v_739 = s_12 + v_738;
                                    v_740 = v_739 * (1e-08f);
                                    v_741 = v_738 < v_740;
                                    if (v_741) {
                                        s_13 = v_739;
                                        break;
                                    }
                                    v_742 = n_6 + 1u;
                                    t_12 = v_738;
                                    s_12 = v_739;
                                    n_6 = v_742;
                                }
                                v_743 = -v_733;
                                v_744 = exp(v_743);
                                v_745 = 1.1283792f * v_744;
                                v_746 = v_745 * s_13;
                                v_747 = v_701 < 0.0f;
                                if (v_747) {
                                    v_748 = -v_746;
                                    cond_43 = v_748;
                                } else {
                                    cond_43 = v_746;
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
                            v_749 = -v_701;
                            v_750 = exp(v_749);
                            v_751 = 1.0f + v_750;
                            v_752 = 1.0f / v_751;
                            ApplyUnary_ret_16 = v_752;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 10u:
                        {
                            v_753 = as_type<uint>(v_701);
                            v_754 = v_753 & 2139095040u;
                            v_755 = v_754 == 2139095040u;
                            if (v_755) {
                                v_756 = v_753 & 8388607u;
                                v_757 = v_756 != 0u;
                                sc_16 = v_757;
                            } else {
                                sc_16 = v_755;
                            }
                            if (sc_16) {
                                cond_44 = v_701;
                            } else {
                                v_758 = max(v_701, 0.0f);
                                cond_44 = v_758;
                            }
                            ApplyUnary_ret_16 = cond_44;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 11u:
                        {
                            v_759 = v_701 * 0.70710677f;
                            while (true) {
                                v_760 = abs(v_759);
                                v_761 = v_760 >= 3.9f;
                                if (v_761) {
                                    v_762 = v_759 < 0.0f;
                                    if (v_762) {
                                        cond_45 = (-1.0f);
                                    } else {
                                        cond_45 = 1.0f;
                                    }
                                    ErfF_ret_7 = cond_45;
                                    break;
                                }
                                v_763 = v_760 * v_760;
                                v_764 = 2.0f * v_763;
                                t_14 = v_760;
                                s_14 = v_760;
                                n_7 = 0u;
                                while (true) {
                                    v_765 = n_7 < 80u;
                                    if (!(v_765)) {
                                        s_15 = s_14;
                                        break;
                                    }
                                    v_766 = t_14 * v_764;
                                    t_15 = n_7;
                                    v_767 = kErfInv[t_15];
                                    v_768 = v_766 * v_767;
                                    v_769 = s_14 + v_768;
                                    v_770 = v_769 * (1e-08f);
                                    v_771 = v_768 < v_770;
                                    if (v_771) {
                                        s_15 = v_769;
                                        break;
                                    }
                                    v_772 = n_7 + 1u;
                                    t_14 = v_768;
                                    s_14 = v_769;
                                    n_7 = v_772;
                                }
                                v_773 = -v_763;
                                v_774 = exp(v_773);
                                v_775 = 1.1283792f * v_774;
                                v_776 = v_775 * s_15;
                                v_777 = v_759 < 0.0f;
                                if (v_777) {
                                    v_778 = -v_776;
                                    cond_46 = v_778;
                                } else {
                                    cond_46 = v_776;
                                }
                                ErfF_ret_7 = cond_46;
                                break;
                            }
                            v_779 = 1.0f + ErfF_ret_7;
                            v_780 = v_701 * 0.5f;
                            v_781 = v_780 * v_779;
                            ApplyUnary_ret_16 = v_781;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 12u:
                        {
                            v_782 = v_701 * v_701;
                            v_783 = v_782 * v_701;
                            v_784 = 0.044715f * v_783;
                            v_785 = v_701 + v_784;
                            v_786 = 0.7978846f * v_785;
                            v_787 = abs(v_786);
                            v_788 = min(v_787, 20.0f);
                            v_789 = ((-2.0f)) * v_788;
                            v_790 = exp(v_789);
                            v_791 = 1.0f - v_790;
                            v_792 = 1.0f + v_790;
                            v_793 = v_791 / v_792;
                            v_794 = v_786 < 0.0f;
                            if (v_794) {
                                v_795 = -v_793;
                                cond_47 = v_795;
                            } else {
                                v_796 = as_type<uint>(v_786);
                                v_797 = v_796 & 2139095040u;
                                v_798 = v_797 == 2139095040u;
                                if (v_798) {
                                    v_799 = v_796 & 8388607u;
                                    v_800 = v_799 != 0u;
                                    sc_17 = v_800;
                                } else {
                                    sc_17 = v_798;
                                }
                                if (sc_17) {
                                    cond_48 = v_786;
                                } else {
                                    cond_48 = v_793;
                                }
                                cond_47 = cond_48;
                            }
                            v_801 = 1.0f + cond_47;
                            v_802 = 0.5f * v_701;
                            v_803 = v_802 * v_801;
                            ApplyUnary_ret_16 = v_803;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 13u:
                        {
                            v_804 = -v_701;
                            v_805 = exp(v_804);
                            v_806 = 1.0f + v_805;
                            v_807 = v_701 / v_806;
                            ApplyUnary_ret_16 = v_807;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 14u:
                        {
                            v_808 = v_704 * v_701;
                            v_809 = v_808 + v_705;
                            v_810 = min(1.0f, v_809);
                            v_811 = max(0.0f, v_810);
                            ApplyUnary_ret_16 = v_811;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 15u:
                        {
                            v_812 = precise::divide(v_701, 6.0f);
                            v_813 = v_812 + 0.5f;
                            v_814 = min(1.0f, v_813);
                            v_815 = max(0.0f, v_814);
                            v_816 = v_701 * v_815;
                            ApplyUnary_ret_16 = v_816;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 16u:
                        {
                            v_817 = max(v_701, v_704);
                            v_818 = min(v_817, v_705);
                            ApplyUnary_ret_16 = v_818;
                            ApplyUnary_returned_3 = true;
                            break;
                        }
                        case 17u:
                        {
                            v_819 = v_701 >= 0.0f;
                            if (v_819) {
                                cond_49 = v_701;
                            } else {
                                v_820 = v_704 * v_701;
                                cond_49 = v_820;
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
                        ApplyUnary_ret_17 = v_701;
                        break;
                    }
                    ApplyUnary_ret_18 = ApplyUnary_ret_17;
                    v_821 = ApplyUnary_ret_17;
                } else {
                    ApplyUnary_ret_18 = ApplyUnary_ret_15;
                    v_821 = v_701;
                }
                v_822 = v_678 * 4u;
                v_823 = v_822 >> 2u;
                v_824 = as_type<uint>(v_821);
                GC.data[v_823] = v_824;
                ApplyUnary_ret_19 = ApplyUnary_ret_18;
            } else {
                ApplyUnary_ret_19 = ApplyUnary_ret_15;
            }
            v_825 = i_4 + 1u;
            ApplyUnary_ret_15 = ApplyUnary_ret_19;
            i_4 = v_825;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        break;
    }
    return;
}

