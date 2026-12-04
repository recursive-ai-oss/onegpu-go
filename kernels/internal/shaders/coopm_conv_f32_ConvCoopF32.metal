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
struct CoopMatrix_float_16x16_A {
    simdgroup_matrix<float, 8, 8> t[4];
};
struct CoopMatrix_float_16x16_B {
    simdgroup_matrix<float, 8, 8> t[4];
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

kernel void ConvCoopF32(
    constant ConvCoopParams_mem& cp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& CX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& CW [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& CB [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& CR [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(5)]],
    uint3 ConvCoopF32_gid_in [[threadgroup_position_in_grid]],
    uint3 ConvCoopF32_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 1280> As;
    threadgroup array<float, 1088> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 ConvCoopF32_gid = uint3(ConvCoopF32_gid_in);
    thread uint3 ConvCoopF32_tid = uint3(ConvCoopF32_tid_in);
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
    uint v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint v_29;
    uint v_30;
    uint k0;
    uint v_31;
    bool v_32;
    uint i;
    bool v_33;
    uint v_34;
    uint v_35;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    bool v_42;
    bool v_43;
    bool sc;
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
    uint v_54;
    uint v_55;
    uint v_56;
    int v_57;
    uint v_58;
    int v_59;
    int v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    int v_66;
    uint v_67;
    int v_68;
    int v_69;
    bool v_70;
    uint v_71;
    int v_72;
    bool v_73;
    bool sc_1;
    bool v_74;
    bool sc_2;
    uint v_75;
    int v_76;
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
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    uint v_93;
    uint v_94;
    float v_95;
    float av;
    float av_1;
    uint v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    bool v_103;
    bool v_104;
    bool sc_4;
    uint v_105;
    uint v_106;
    uint v_107;
    uint v_108;
    uint v_109;
    uint v_110;
    uint v_111;
    uint v_112;
    uint v_113;
    float v_114;
    float bv;
    uint v_115;
    uint v_116;
    uint v_117;
    uint v_118;
    uint v_119;
    CoopMatrix_float_16x16_A v_120;
    uint v_121;
    uint v_122;
    CoopMatrix_float_16x16_A v_123;
    uint v_124;
    CoopMatrix_float_16x16_B v_125;
    uint v_126;
    CoopMatrix_float_16x16_B v_127;
    CoopMatrix_float_16x16_A v_128;
    CoopMatrix_float_16x16_B v_129;
    CoopMatrix_float_16x16_Acc v_130;
    CoopMatrix_float_16x16_Acc v_131;
    CoopMatrix_float_16x16_A v_132;
    CoopMatrix_float_16x16_B v_133;
    CoopMatrix_float_16x16_Acc v_134;
    CoopMatrix_float_16x16_Acc v_135;
    CoopMatrix_float_16x16_A v_136;
    CoopMatrix_float_16x16_B v_137;
    CoopMatrix_float_16x16_Acc v_138;
    CoopMatrix_float_16x16_Acc v_139;
    CoopMatrix_float_16x16_A v_140;
    CoopMatrix_float_16x16_B v_141;
    CoopMatrix_float_16x16_Acc v_142;
    CoopMatrix_float_16x16_Acc v_143;
    uint v_144;
    uint v_145;
    CoopMatrix_float_16x16_Acc v_146;
    float ApplyUnary_ret;
    uint i_1;
    bool v_147;
    uint v_148;
    uint v_149;
    uint v_150;
    uint v_151;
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
    bool v_165;
    bool v_166;
    bool sc_5;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    float v_171;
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
    bool v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    float v_188;
    float v_189;
    float y;
    uint v_190;
    bool v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    float v_197;
    float v_198;
    float y_1;
    uint v_199;
    float v_200;
    float v_201;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_202;
    uint v_203;
    float v_204;
    uint v_205;
    uint v_206;
    float v_207;
    float v_208;
    float v_209;
    float v_210;
    float v_211;
    float v_212;
    float v_213;
    float v_214;
    float v_215;
    float v_216;
    float v_217;
    float v_218;
    bool v_219;
    float v_220;
    float cond;
    uint v_221;
    uint v_222;
    bool v_223;
    uint v_224;
    bool v_225;
    bool sc_6;
    float cond_1;
    float v_226;
    bool v_227;
    bool v_228;
    float cond_2;
    float ErfF_ret;
    float v_229;
    float v_230;
    float t;
    float s;
    uint n;
    bool v_231;
    float s_1;
    float v_232;
    uint t_1;
    float v_233;
    float v_234;
    float v_235;
    float v_236;
    bool v_237;
    uint v_238;
    float v_239;
    float v_240;
    float v_241;
    float v_242;
    bool v_243;
    float v_244;
    float cond_3;
    float v_245;
    float v_246;
    float v_247;
    float v_248;
    uint v_249;
    uint v_250;
    bool v_251;
    uint v_252;
    bool v_253;
    bool sc_7;
    float cond_4;
    float v_254;
    float v_255;
    float v_256;
    bool v_257;
    bool v_258;
    float cond_5;
    float ErfF_ret_1;
    float v_259;
    float v_260;
    float t_2;
    float s_2;
    uint n_1;
    bool v_261;
    float s_3;
    float v_262;
    uint t_3;
    float v_263;
    float v_264;
    float v_265;
    float v_266;
    bool v_267;
    uint v_268;
    float v_269;
    float v_270;
    float v_271;
    float v_272;
    bool v_273;
    float v_274;
    float cond_6;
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
    float v_287;
    float v_288;
    float v_289;
    bool v_290;
    float v_291;
    float cond_7;
    uint v_292;
    uint v_293;
    bool v_294;
    uint v_295;
    bool v_296;
    bool sc_8;
    float cond_8;
    float v_297;
    float v_298;
    float v_299;
    float v_300;
    float v_301;
    float v_302;
    float v_303;
    float v_304;
    float v_305;
    float v_306;
    float v_307;
    float v_308;
    float v_309;
    float v_310;
    float v_311;
    float v_312;
    float v_313;
    float v_314;
    bool v_315;
    float cond_9;
    float v_316;
    float ApplyUnary_ret_2;
    uint v_317;
    uint v_318;
    uint v_319;
    uint v_320;
    uint v_321;
    float ApplyUnary_ret_3;
    uint v_322;
    CoopMatrix_float_16x16_Acc v_323;
    float ApplyUnary_ret_4;
    uint i_2;
    bool v_324;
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
    uint v_337;
    uint v_338;
    uint v_339;
    uint v_340;
    uint v_341;
    uint v_342;
    bool v_343;
    bool v_344;
    bool sc_9;
    uint v_345;
    uint v_346;
    uint v_347;
    uint v_348;
    float v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    uint v_357;
    uint v_358;
    uint v_359;
    bool v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    uint v_364;
    uint v_365;
    float v_366;
    float v_367;
    float y_2;
    uint v_368;
    bool v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    float v_375;
    float v_376;
    float y_3;
    uint v_377;
    float v_378;
    float v_379;
    float ApplyUnary_ret_5;
    bool ApplyUnary_returned_1;
    uint v_380;
    uint v_381;
    float v_382;
    uint v_383;
    uint v_384;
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
    bool v_397;
    float v_398;
    float cond_10;
    uint v_399;
    uint v_400;
    bool v_401;
    uint v_402;
    bool v_403;
    bool sc_10;
    float cond_11;
    float v_404;
    bool v_405;
    bool v_406;
    float cond_12;
    float ErfF_ret_2;
    float v_407;
    float v_408;
    float t_4;
    float s_4;
    uint n_2;
    bool v_409;
    float s_5;
    float v_410;
    uint t_5;
    float v_411;
    float v_412;
    float v_413;
    float v_414;
    bool v_415;
    uint v_416;
    float v_417;
    float v_418;
    float v_419;
    float v_420;
    bool v_421;
    float v_422;
    float cond_13;
    float v_423;
    float v_424;
    float v_425;
    float v_426;
    uint v_427;
    uint v_428;
    bool v_429;
    uint v_430;
    bool v_431;
    bool sc_11;
    float cond_14;
    float v_432;
    float v_433;
    float v_434;
    bool v_435;
    bool v_436;
    float cond_15;
    float ErfF_ret_3;
    float v_437;
    float v_438;
    float t_6;
    float s_6;
    uint n_3;
    bool v_439;
    float s_7;
    float v_440;
    uint t_7;
    float v_441;
    float v_442;
    float v_443;
    float v_444;
    bool v_445;
    uint v_446;
    float v_447;
    float v_448;
    float v_449;
    float v_450;
    bool v_451;
    float v_452;
    float cond_16;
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
    float v_464;
    float v_465;
    float v_466;
    float v_467;
    bool v_468;
    float v_469;
    float cond_17;
    uint v_470;
    uint v_471;
    bool v_472;
    uint v_473;
    bool v_474;
    bool sc_12;
    float cond_18;
    float v_475;
    float v_476;
    float v_477;
    float v_478;
    float v_479;
    float v_480;
    float v_481;
    float v_482;
    float v_483;
    float v_484;
    float v_485;
    float v_486;
    float v_487;
    float v_488;
    float v_489;
    float v_490;
    float v_491;
    float v_492;
    bool v_493;
    float cond_19;
    float v_494;
    float ApplyUnary_ret_6;
    uint v_495;
    uint v_496;
    uint v_497;
    uint v_498;
    uint v_499;
    float ApplyUnary_ret_7;
    uint v_500;
    CoopMatrix_float_16x16_Acc v_501;
    float ApplyUnary_ret_8;
    uint i_3;
    bool v_502;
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
    uint v_518;
    uint v_519;
    uint v_520;
    bool v_521;
    bool v_522;
    bool sc_13;
    uint v_523;
    uint v_524;
    uint v_525;
    uint v_526;
    float v_527;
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
    bool v_538;
    uint v_539;
    uint v_540;
    uint v_541;
    uint v_542;
    uint v_543;
    float v_544;
    float v_545;
    float y_4;
    uint v_546;
    bool v_547;
    uint v_548;
    uint v_549;
    uint v_550;
    uint v_551;
    uint v_552;
    float v_553;
    float v_554;
    float y_5;
    uint v_555;
    float v_556;
    float v_557;
    float ApplyUnary_ret_9;
    bool ApplyUnary_returned_2;
    uint v_558;
    uint v_559;
    float v_560;
    uint v_561;
    uint v_562;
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
    bool v_575;
    float v_576;
    float cond_20;
    uint v_577;
    uint v_578;
    bool v_579;
    uint v_580;
    bool v_581;
    bool sc_14;
    float cond_21;
    float v_582;
    bool v_583;
    bool v_584;
    float cond_22;
    float ErfF_ret_4;
    float v_585;
    float v_586;
    float t_8;
    float s_8;
    uint n_4;
    bool v_587;
    float s_9;
    float v_588;
    uint t_9;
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
    float cond_23;
    float v_601;
    float v_602;
    float v_603;
    float v_604;
    uint v_605;
    uint v_606;
    bool v_607;
    uint v_608;
    bool v_609;
    bool sc_15;
    float cond_24;
    float v_610;
    float v_611;
    float v_612;
    bool v_613;
    bool v_614;
    float cond_25;
    float ErfF_ret_5;
    float v_615;
    float v_616;
    float t_10;
    float s_10;
    uint n_5;
    bool v_617;
    float s_11;
    float v_618;
    uint t_11;
    float v_619;
    float v_620;
    float v_621;
    float v_622;
    bool v_623;
    uint v_624;
    float v_625;
    float v_626;
    float v_627;
    float v_628;
    bool v_629;
    float v_630;
    float cond_26;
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
    float v_641;
    float v_642;
    float v_643;
    float v_644;
    float v_645;
    bool v_646;
    float v_647;
    float cond_27;
    uint v_648;
    uint v_649;
    bool v_650;
    uint v_651;
    bool v_652;
    bool sc_16;
    float cond_28;
    float v_653;
    float v_654;
    float v_655;
    float v_656;
    float v_657;
    float v_658;
    float v_659;
    float v_660;
    float v_661;
    float v_662;
    float v_663;
    float v_664;
    float v_665;
    float v_666;
    float v_667;
    float v_668;
    float v_669;
    float v_670;
    bool v_671;
    float cond_29;
    float v_672;
    float ApplyUnary_ret_10;
    uint v_673;
    uint v_674;
    uint v_675;
    uint v_676;
    uint v_677;
    float ApplyUnary_ret_11;
    uint v_678;
    CoopMatrix_float_16x16_Acc v_679;
    float ApplyUnary_ret_12;
    uint i_4;
    bool v_680;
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
    uint v_691;
    uint v_692;
    uint v_693;
    uint v_694;
    uint v_695;
    uint v_696;
    uint v_697;
    uint v_698;
    uint v_699;
    bool v_700;
    bool v_701;
    bool sc_17;
    uint v_702;
    uint v_703;
    uint v_704;
    uint v_705;
    float v_706;
    uint v_707;
    uint v_708;
    uint v_709;
    uint v_710;
    uint v_711;
    uint v_712;
    uint v_713;
    uint v_714;
    uint v_715;
    uint v_716;
    bool v_717;
    uint v_718;
    uint v_719;
    uint v_720;
    uint v_721;
    uint v_722;
    float v_723;
    float v_724;
    float y_6;
    uint v_725;
    bool v_726;
    uint v_727;
    uint v_728;
    uint v_729;
    uint v_730;
    uint v_731;
    float v_732;
    float v_733;
    float y_7;
    uint v_734;
    float v_735;
    float v_736;
    float ApplyUnary_ret_13;
    bool ApplyUnary_returned_3;
    uint v_737;
    uint v_738;
    float v_739;
    uint v_740;
    uint v_741;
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
    float cond_30;
    uint v_756;
    uint v_757;
    bool v_758;
    uint v_759;
    bool v_760;
    bool sc_18;
    float cond_31;
    float v_761;
    bool v_762;
    bool v_763;
    float cond_32;
    float ErfF_ret_6;
    float v_764;
    float v_765;
    float t_12;
    float s_12;
    uint n_6;
    bool v_766;
    float s_13;
    float v_767;
    uint t_13;
    float v_768;
    float v_769;
    float v_770;
    float v_771;
    bool v_772;
    uint v_773;
    float v_774;
    float v_775;
    float v_776;
    float v_777;
    bool v_778;
    float v_779;
    float cond_33;
    float v_780;
    float v_781;
    float v_782;
    float v_783;
    uint v_784;
    uint v_785;
    bool v_786;
    uint v_787;
    bool v_788;
    bool sc_19;
    float cond_34;
    float v_789;
    float v_790;
    float v_791;
    bool v_792;
    bool v_793;
    float cond_35;
    float ErfF_ret_7;
    float v_794;
    float v_795;
    float t_14;
    float s_14;
    uint n_7;
    bool v_796;
    float s_15;
    float v_797;
    uint t_15;
    float v_798;
    float v_799;
    float v_800;
    float v_801;
    bool v_802;
    uint v_803;
    float v_804;
    float v_805;
    float v_806;
    float v_807;
    bool v_808;
    float v_809;
    float cond_36;
    float v_810;
    float v_811;
    float v_812;
    float v_813;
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
    bool v_825;
    float v_826;
    float cond_37;
    uint v_827;
    uint v_828;
    bool v_829;
    uint v_830;
    bool v_831;
    bool sc_20;
    float cond_38;
    float v_832;
    float v_833;
    float v_834;
    float v_835;
    float v_836;
    float v_837;
    float v_838;
    float v_839;
    float v_840;
    float v_841;
    float v_842;
    float v_843;
    float v_844;
    float v_845;
    float v_846;
    float v_847;
    float v_848;
    float v_849;
    bool v_850;
    float cond_39;
    float v_851;
    float ApplyUnary_ret_14;
    uint v_852;
    uint v_853;
    uint v_854;
    uint v_855;
    uint v_856;
    float ApplyUnary_ret_15;
    uint v_857;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = ConvCoopF32_gid;
    v_2 = ConvCoopF32_tid;
    v_3 = v_2.x;
    while (true) {
        v_4 = v_1.y;
        v_5 = cp.gridX;
        v_6 = v_4 * v_5;
        v_7 = v_1.x;
        v_8 = v_6 + v_7;
        v_9 = cp.tilesM;
        v_10 = cp.tilesN;
        v_11 = v_9 * v_10;
        v_12 = v_8 / v_11;
        v_13 = v_8 % v_11;
        v_14 = v_13 / v_10;
        v_15 = v_13 % v_10;
        v_16 = cp.groups;
        v_17 = v_12 >= v_16;
        if (v_17) {
            break;
        }
        v_18 = v_3 / 32u;
        v_19 = v_18 / 2u;
        v_20 = v_18 % 2u;
        v_21 = cp.cin;
        v_22 = v_21 / v_16;
        v_23 = cp.cout;
        v_24 = v_23 / v_16;
        v_25 = cp.kh;
        v_26 = cp.kw;
        v_27 = v_25 * v_26;
        v_28 = cp.oh;
        v_29 = cp.ow;
        v_30 = v_28 * v_29;
        acc00 = coopZero_CoopMatrix_float_16x16_Acc();
        acc01 = coopZero_CoopMatrix_float_16x16_Acc();
        acc10 = coopZero_CoopMatrix_float_16x16_Acc();
        acc11 = coopZero_CoopMatrix_float_16x16_Acc();
        k0 = 0u;
        while (true) {
            v_31 = cp.k;
            v_32 = k0 < v_31;
            if (!(v_32)) {
                break;
            }
            i = 0u;
            while (true) {
                v_33 = i < 8u;
                if (!(v_33)) {
                    break;
                }
                v_34 = i * 128u;
                v_35 = v_3 + v_34;
                v_36 = v_35 % 64u;
                v_37 = v_35 / 64u;
                v_38 = v_14 * 64u;
                v_39 = v_38 + v_36;
                v_40 = k0 + v_37;
                v_41 = cp.m;
                v_42 = v_39 < v_41;
                if (v_42) {
                    v_43 = v_40 < v_31;
                    sc = v_43;
                } else {
                    sc = v_42;
                }
                if (sc) {
                    v_44 = v_39 / v_30;
                    v_45 = v_39 % v_30;
                    v_46 = v_45 / v_29;
                    v_47 = v_45 % v_29;
                    v_48 = v_40 / v_27;
                    v_49 = v_40 % v_27;
                    v_50 = v_49 / v_26;
                    v_51 = v_49 % v_26;
                    v_52 = cp.sh;
                    v_53 = v_46 * v_52;
                    v_54 = cp.dh;
                    v_55 = v_50 * v_54;
                    v_56 = v_53 + v_55;
                    v_57 = int(v_56);
                    v_58 = cp.pt;
                    v_59 = int(v_58);
                    v_60 = v_57 - v_59;
                    v_61 = cp.sw;
                    v_62 = v_47 * v_61;
                    v_63 = cp.dw;
                    v_64 = v_51 * v_63;
                    v_65 = v_62 + v_64;
                    v_66 = int(v_65);
                    v_67 = cp.pl;
                    v_68 = int(v_67);
                    v_69 = v_66 - v_68;
                    v_70 = v_60 >= 0;
                    if (v_70) {
                        v_71 = cp.h;
                        v_72 = int(v_71);
                        v_73 = v_60 < v_72;
                        sc_1 = v_73;
                    } else {
                        sc_1 = v_70;
                    }
                    if (sc_1) {
                        v_74 = v_69 >= 0;
                        sc_2 = v_74;
                    } else {
                        sc_2 = sc_1;
                    }
                    if (sc_2) {
                        v_75 = cp.w;
                        v_76 = int(v_75);
                        v_77 = v_69 < v_76;
                        sc_3 = v_77;
                    } else {
                        sc_3 = sc_2;
                    }
                    if (sc_3) {
                        v_78 = cp.xoff;
                        v_79 = v_44 * v_21;
                        v_80 = v_12 * v_22;
                        v_81 = v_79 + v_80;
                        v_82 = v_81 + v_48;
                        v_83 = cp.h;
                        v_84 = v_82 * v_83;
                        v_85 = uint(v_60);
                        v_86 = v_84 + v_85;
                        v_87 = cp.w;
                        v_88 = v_86 * v_87;
                        v_89 = v_78 + v_88;
                        v_90 = uint(v_69);
                        v_91 = v_89 + v_90;
                        v_92 = v_91 * 4u;
                        v_93 = v_92 >> 2u;
                        v_94 = CX.data[v_93];
                        v_95 = as_type<float>(v_94);
                        av = v_95;
                    } else {
                        av = 0.0f;
                    }
                    av_1 = av;
                } else {
                    av_1 = 0.0f;
                }
                v_96 = v_36 * 20u;
                v_97 = v_96 + v_37;
                As[v_97] = av_1;
                v_98 = v_35 % 16u;
                v_99 = v_35 / 16u;
                v_100 = v_15 * 64u;
                v_101 = v_100 + v_99;
                v_102 = k0 + v_98;
                v_103 = v_101 < v_24;
                if (v_103) {
                    v_104 = v_102 < v_31;
                    sc_4 = v_104;
                } else {
                    sc_4 = v_103;
                }
                if (sc_4) {
                    v_105 = cp.woff;
                    v_106 = v_12 * v_24;
                    v_107 = v_106 + v_101;
                    v_108 = v_107 * v_31;
                    v_109 = v_105 + v_108;
                    v_110 = v_109 + v_102;
                    v_111 = v_110 * 4u;
                    v_112 = v_111 >> 2u;
                    v_113 = CW.data[v_112];
                    v_114 = as_type<float>(v_113);
                    bv = v_114;
                } else {
                    bv = 0.0f;
                }
                v_115 = v_98 * 68u;
                v_116 = v_115 + v_99;
                Bs[v_116] = bv;
                v_117 = i + 1u;
                i = v_117;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            a0 = coopZero_CoopMatrix_float_16x16_A();
            a1 = coopZero_CoopMatrix_float_16x16_A();
            b0 = coopZero_CoopMatrix_float_16x16_B();
            b1 = coopZero_CoopMatrix_float_16x16_B();
            v_118 = v_19 * 32u;
            v_119 = v_118 * 20u;
            for (uint i1 = 0; i1 < 2; i1++) {
                for (uint j2 = 0; j2 < 2; j2++) {
                    simdgroup_load(v_120.t[i1 * 2 + j2], &(As[v_119]) + (i1 * 8) * 20u + j2 * 8, ulong(20u));
                }
            }
            a0 = v_120;
            v_121 = v_118 + 16u;
            v_122 = v_121 * 20u;
            for (uint i3 = 0; i3 < 2; i3++) {
                for (uint j4 = 0; j4 < 2; j4++) {
                    simdgroup_load(v_123.t[i3 * 2 + j4], &(As[v_122]) + (i3 * 8) * 20u + j4 * 8, ulong(20u));
                }
            }
            a1 = v_123;
            v_124 = v_20 * 32u;
            for (uint i5 = 0; i5 < 2; i5++) {
                for (uint j6 = 0; j6 < 2; j6++) {
                    simdgroup_load(v_125.t[i5 * 2 + j6], &(Bs[v_124]) + (i5 * 8) * 68u + j6 * 8, ulong(68u));
                }
            }
            b0 = v_125;
            v_126 = v_124 + 16u;
            for (uint i7 = 0; i7 < 2; i7++) {
                for (uint j8 = 0; j8 < 2; j8++) {
                    simdgroup_load(v_127.t[i7 * 2 + j8], &(Bs[v_126]) + (i7 * 8) * 68u + j8 * 8, ulong(68u));
                }
            }
            b1 = v_127;
            v_128 = a0;
            v_129 = b0;
            v_130 = acc00;
            for (uint i9 = 0; i9 < 2; i9++) {
                for (uint j10 = 0; j10 < 2; j10++) {
                    auto acc = v_130.t[i9 * 2 + j10];
                    for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_128.t[i9 * 2 + k11], v_129.t[k11 * 2 + j10], acc);
                    v_131.t[i9 * 2 + j10] = acc;
                }
            }
            acc00 = v_131;
            v_132 = a0;
            v_133 = b1;
            v_134 = acc01;
            for (uint i12 = 0; i12 < 2; i12++) {
                for (uint j13 = 0; j13 < 2; j13++) {
                    auto acc = v_134.t[i12 * 2 + j13];
                    for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_132.t[i12 * 2 + k14], v_133.t[k14 * 2 + j13], acc);
                    v_135.t[i12 * 2 + j13] = acc;
                }
            }
            acc01 = v_135;
            v_136 = a1;
            v_137 = b0;
            v_138 = acc10;
            for (uint i15 = 0; i15 < 2; i15++) {
                for (uint j16 = 0; j16 < 2; j16++) {
                    auto acc = v_138.t[i15 * 2 + j16];
                    for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_136.t[i15 * 2 + k17], v_137.t[k17 * 2 + j16], acc);
                    v_139.t[i15 * 2 + j16] = acc;
                }
            }
            acc10 = v_139;
            v_140 = a1;
            v_141 = b1;
            v_142 = acc11;
            for (uint i18 = 0; i18 < 2; i18++) {
                for (uint j19 = 0; j19 < 2; j19++) {
                    auto acc = v_142.t[i18 * 2 + j19];
                    for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_140.t[i18 * 2 + k20], v_141.t[k20 * 2 + j19], acc);
                    v_143.t[i18 * 2 + j19] = acc;
                }
            }
            acc11 = v_143;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_144 = k0 + 16u;
            k0 = v_144;
        }
        v_145 = v_18 * 256u;
        v_146 = acc00;
        for (uint i21 = 0; i21 < 2; i21++) {
            for (uint j22 = 0; j22 < 2; j22++) {
                simdgroup_store(v_146.t[i21 * 2 + j22], &(Cs[v_145]) + (i21 * 8) * 16u + j22 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret = 0.0f;
        i_1 = 0u;
        while (true) {
            v_147 = i_1 < 8u;
            if (!(v_147)) {
                break;
            }
            v_148 = i_1 * 128u;
            v_149 = v_3 + v_148;
            v_150 = v_149 / 256u;
            v_151 = v_149 % 256u;
            v_152 = v_151 % 16u;
            v_153 = v_151 / 16u;
            v_154 = v_14 * 64u;
            v_155 = v_150 / 2u;
            v_156 = v_155 * 32u;
            v_157 = v_154 + v_156;
            v_158 = v_157 + v_152;
            v_159 = v_15 * 64u;
            v_160 = v_150 % 2u;
            v_161 = v_160 * 32u;
            v_162 = v_159 + v_161;
            v_163 = v_162 + v_153;
            v_164 = cp.m;
            v_165 = v_158 < v_164;
            if (v_165) {
                v_166 = v_163 < v_24;
                sc_5 = v_166;
            } else {
                sc_5 = v_165;
            }
            if (sc_5) {
                v_167 = v_150 * 256u;
                v_168 = v_152 * 16u;
                v_169 = v_167 + v_168;
                v_170 = v_169 + v_153;
                v_171 = Cs[v_170];
                v_172 = v_158 / v_30;
                v_173 = v_158 % v_30;
                v_174 = v_12 * v_24;
                v_175 = v_174 + v_163;
                v_176 = v_172 * v_23;
                v_177 = v_176 + v_175;
                v_178 = v_177 * v_30;
                v_179 = v_178 + v_173;
                v_180 = cp.flags;
                v_181 = v_180 & 1u;
                v_182 = v_181 != 0u;
                if (v_182) {
                    v_183 = cp.boff;
                    v_184 = v_183 + v_175;
                    v_185 = v_184 * 4u;
                    v_186 = v_185 >> 2u;
                    v_187 = CB.data[v_186];
                    v_188 = as_type<float>(v_187);
                    v_189 = v_171 + v_188;
                    y = v_189;
                } else {
                    y = v_171;
                }
                v_190 = v_180 & 2u;
                v_191 = v_190 != 0u;
                if (v_191) {
                    v_192 = cp.roff;
                    v_193 = v_192 + v_179;
                    v_194 = v_193 * 4u;
                    v_195 = v_194 >> 2u;
                    v_196 = CR.data[v_195];
                    v_197 = as_type<float>(v_196);
                    v_198 = y + v_197;
                    y_1 = v_198;
                } else {
                    y_1 = y;
                }
                v_199 = cp.act;
                v_200 = cp.p0;
                v_201 = cp.p1;
                while (true) {
                    switch (v_199) {
                    default:
                    {
                        ApplyUnary_ret_1 = ApplyUnary_ret;
                        ApplyUnary_returned = false;
                        break;
                    }
                    case 1u:
                    {
                        v_202 = as_type<uint>(y_1);
                        v_203 = v_202 ^ 2147483648u;
                        v_204 = as_type<float>(v_203);
                        ApplyUnary_ret_1 = v_204;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 2u:
                    {
                        v_205 = as_type<uint>(y_1);
                        v_206 = v_205 & 2147483647u;
                        v_207 = as_type<float>(v_206);
                        ApplyUnary_ret_1 = v_207;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 3u:
                    {
                        v_208 = sqrt(y_1);
                        ApplyUnary_ret_1 = v_208;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 4u:
                    {
                        v_209 = 1.0f / y_1;
                        ApplyUnary_ret_1 = v_209;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 5u:
                    {
                        v_210 = exp(y_1);
                        ApplyUnary_ret_1 = v_210;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 6u:
                    {
                        v_211 = log(y_1);
                        ApplyUnary_ret_1 = v_211;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 7u:
                    {
                        v_212 = abs(y_1);
                        v_213 = min(v_212, 20.0f);
                        v_214 = ((-2.0f)) * v_213;
                        v_215 = exp(v_214);
                        v_216 = 1.0f - v_215;
                        v_217 = 1.0f + v_215;
                        v_218 = v_216 / v_217;
                        v_219 = y_1 < 0.0f;
                        if (v_219) {
                            v_220 = -v_218;
                            cond = v_220;
                        } else {
                            v_221 = as_type<uint>(y_1);
                            v_222 = v_221 & 2139095040u;
                            v_223 = v_222 == 2139095040u;
                            if (v_223) {
                                v_224 = v_221 & 8388607u;
                                v_225 = v_224 != 0u;
                                sc_6 = v_225;
                            } else {
                                sc_6 = v_223;
                            }
                            if (sc_6) {
                                cond_1 = y_1;
                            } else {
                                cond_1 = v_218;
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
                            v_226 = abs(y_1);
                            v_227 = v_226 >= 3.9f;
                            if (v_227) {
                                v_228 = y_1 < 0.0f;
                                if (v_228) {
                                    cond_2 = (-1.0f);
                                } else {
                                    cond_2 = 1.0f;
                                }
                                ErfF_ret = cond_2;
                                break;
                            }
                            v_229 = v_226 * v_226;
                            v_230 = 2.0f * v_229;
                            t = v_226;
                            s = v_226;
                            n = 0u;
                            while (true) {
                                v_231 = n < 80u;
                                if (!(v_231)) {
                                    s_1 = s;
                                    break;
                                }
                                v_232 = t * v_230;
                                t_1 = n;
                                v_233 = kErfInv[t_1];
                                v_234 = v_232 * v_233;
                                v_235 = s + v_234;
                                v_236 = v_235 * (1e-08f);
                                v_237 = v_234 < v_236;
                                if (v_237) {
                                    s_1 = v_235;
                                    break;
                                }
                                v_238 = n + 1u;
                                t = v_234;
                                s = v_235;
                                n = v_238;
                            }
                            v_239 = -v_229;
                            v_240 = exp(v_239);
                            v_241 = 1.1283792f * v_240;
                            v_242 = v_241 * s_1;
                            v_243 = y_1 < 0.0f;
                            if (v_243) {
                                v_244 = -v_242;
                                cond_3 = v_244;
                            } else {
                                cond_3 = v_242;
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
                        v_245 = -y_1;
                        v_246 = exp(v_245);
                        v_247 = 1.0f + v_246;
                        v_248 = 1.0f / v_247;
                        ApplyUnary_ret_1 = v_248;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 10u:
                    {
                        v_249 = as_type<uint>(y_1);
                        v_250 = v_249 & 2139095040u;
                        v_251 = v_250 == 2139095040u;
                        if (v_251) {
                            v_252 = v_249 & 8388607u;
                            v_253 = v_252 != 0u;
                            sc_7 = v_253;
                        } else {
                            sc_7 = v_251;
                        }
                        if (sc_7) {
                            cond_4 = y_1;
                        } else {
                            v_254 = max(y_1, 0.0f);
                            cond_4 = v_254;
                        }
                        ApplyUnary_ret_1 = cond_4;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 11u:
                    {
                        v_255 = y_1 * 0.70710677f;
                        while (true) {
                            v_256 = abs(v_255);
                            v_257 = v_256 >= 3.9f;
                            if (v_257) {
                                v_258 = v_255 < 0.0f;
                                if (v_258) {
                                    cond_5 = (-1.0f);
                                } else {
                                    cond_5 = 1.0f;
                                }
                                ErfF_ret_1 = cond_5;
                                break;
                            }
                            v_259 = v_256 * v_256;
                            v_260 = 2.0f * v_259;
                            t_2 = v_256;
                            s_2 = v_256;
                            n_1 = 0u;
                            while (true) {
                                v_261 = n_1 < 80u;
                                if (!(v_261)) {
                                    s_3 = s_2;
                                    break;
                                }
                                v_262 = t_2 * v_260;
                                t_3 = n_1;
                                v_263 = kErfInv[t_3];
                                v_264 = v_262 * v_263;
                                v_265 = s_2 + v_264;
                                v_266 = v_265 * (1e-08f);
                                v_267 = v_264 < v_266;
                                if (v_267) {
                                    s_3 = v_265;
                                    break;
                                }
                                v_268 = n_1 + 1u;
                                t_2 = v_264;
                                s_2 = v_265;
                                n_1 = v_268;
                            }
                            v_269 = -v_259;
                            v_270 = exp(v_269);
                            v_271 = 1.1283792f * v_270;
                            v_272 = v_271 * s_3;
                            v_273 = v_255 < 0.0f;
                            if (v_273) {
                                v_274 = -v_272;
                                cond_6 = v_274;
                            } else {
                                cond_6 = v_272;
                            }
                            ErfF_ret_1 = cond_6;
                            break;
                        }
                        v_275 = 1.0f + ErfF_ret_1;
                        v_276 = y_1 * 0.5f;
                        v_277 = v_276 * v_275;
                        ApplyUnary_ret_1 = v_277;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 12u:
                    {
                        v_278 = y_1 * y_1;
                        v_279 = v_278 * y_1;
                        v_280 = 0.044715f * v_279;
                        v_281 = y_1 + v_280;
                        v_282 = 0.7978846f * v_281;
                        v_283 = abs(v_282);
                        v_284 = min(v_283, 20.0f);
                        v_285 = ((-2.0f)) * v_284;
                        v_286 = exp(v_285);
                        v_287 = 1.0f - v_286;
                        v_288 = 1.0f + v_286;
                        v_289 = v_287 / v_288;
                        v_290 = v_282 < 0.0f;
                        if (v_290) {
                            v_291 = -v_289;
                            cond_7 = v_291;
                        } else {
                            v_292 = as_type<uint>(v_282);
                            v_293 = v_292 & 2139095040u;
                            v_294 = v_293 == 2139095040u;
                            if (v_294) {
                                v_295 = v_292 & 8388607u;
                                v_296 = v_295 != 0u;
                                sc_8 = v_296;
                            } else {
                                sc_8 = v_294;
                            }
                            if (sc_8) {
                                cond_8 = v_282;
                            } else {
                                cond_8 = v_289;
                            }
                            cond_7 = cond_8;
                        }
                        v_297 = 1.0f + cond_7;
                        v_298 = 0.5f * y_1;
                        v_299 = v_298 * v_297;
                        ApplyUnary_ret_1 = v_299;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 13u:
                    {
                        v_300 = -y_1;
                        v_301 = exp(v_300);
                        v_302 = 1.0f + v_301;
                        v_303 = y_1 / v_302;
                        ApplyUnary_ret_1 = v_303;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 14u:
                    {
                        v_304 = v_200 * y_1;
                        v_305 = v_304 + v_201;
                        v_306 = min(1.0f, v_305);
                        v_307 = max(0.0f, v_306);
                        ApplyUnary_ret_1 = v_307;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 15u:
                    {
                        v_308 = precise::divide(y_1, 6.0f);
                        v_309 = v_308 + 0.5f;
                        v_310 = min(1.0f, v_309);
                        v_311 = max(0.0f, v_310);
                        v_312 = y_1 * v_311;
                        ApplyUnary_ret_1 = v_312;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 16u:
                    {
                        v_313 = max(y_1, v_200);
                        v_314 = min(v_313, v_201);
                        ApplyUnary_ret_1 = v_314;
                        ApplyUnary_returned = true;
                        break;
                    }
                    case 17u:
                    {
                        v_315 = y_1 >= 0.0f;
                        if (v_315) {
                            cond_9 = y_1;
                        } else {
                            v_316 = v_200 * y_1;
                            cond_9 = v_316;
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
                v_317 = cp.ooff;
                v_318 = v_317 + v_179;
                v_319 = v_318 * 4u;
                v_320 = v_319 >> 2u;
                v_321 = as_type<uint>(ApplyUnary_ret_2);
                CO.data[v_320] = v_321;
                ApplyUnary_ret_3 = ApplyUnary_ret_2;
            } else {
                ApplyUnary_ret_3 = ApplyUnary_ret;
            }
            v_322 = i_1 + 1u;
            ApplyUnary_ret = ApplyUnary_ret_3;
            i_1 = v_322;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_323 = acc01;
        for (uint i23 = 0; i23 < 2; i23++) {
            for (uint j24 = 0; j24 < 2; j24++) {
                simdgroup_store(v_323.t[i23 * 2 + j24], &(Cs[v_145]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret_4 = 0.0f;
        i_2 = 0u;
        while (true) {
            v_324 = i_2 < 8u;
            if (!(v_324)) {
                break;
            }
            v_325 = i_2 * 128u;
            v_326 = v_3 + v_325;
            v_327 = v_326 / 256u;
            v_328 = v_326 % 256u;
            v_329 = v_328 % 16u;
            v_330 = v_328 / 16u;
            v_331 = v_14 * 64u;
            v_332 = v_327 / 2u;
            v_333 = v_332 * 32u;
            v_334 = v_331 + v_333;
            v_335 = v_334 + v_329;
            v_336 = v_15 * 64u;
            v_337 = v_327 % 2u;
            v_338 = v_337 * 32u;
            v_339 = v_336 + v_338;
            v_340 = v_339 + 16u;
            v_341 = v_340 + v_330;
            v_342 = cp.m;
            v_343 = v_335 < v_342;
            if (v_343) {
                v_344 = v_341 < v_24;
                sc_9 = v_344;
            } else {
                sc_9 = v_343;
            }
            if (sc_9) {
                v_345 = v_327 * 256u;
                v_346 = v_329 * 16u;
                v_347 = v_345 + v_346;
                v_348 = v_347 + v_330;
                v_349 = Cs[v_348];
                v_350 = v_335 / v_30;
                v_351 = v_335 % v_30;
                v_352 = v_12 * v_24;
                v_353 = v_352 + v_341;
                v_354 = v_350 * v_23;
                v_355 = v_354 + v_353;
                v_356 = v_355 * v_30;
                v_357 = v_356 + v_351;
                v_358 = cp.flags;
                v_359 = v_358 & 1u;
                v_360 = v_359 != 0u;
                if (v_360) {
                    v_361 = cp.boff;
                    v_362 = v_361 + v_353;
                    v_363 = v_362 * 4u;
                    v_364 = v_363 >> 2u;
                    v_365 = CB.data[v_364];
                    v_366 = as_type<float>(v_365);
                    v_367 = v_349 + v_366;
                    y_2 = v_367;
                } else {
                    y_2 = v_349;
                }
                v_368 = v_358 & 2u;
                v_369 = v_368 != 0u;
                if (v_369) {
                    v_370 = cp.roff;
                    v_371 = v_370 + v_357;
                    v_372 = v_371 * 4u;
                    v_373 = v_372 >> 2u;
                    v_374 = CR.data[v_373];
                    v_375 = as_type<float>(v_374);
                    v_376 = y_2 + v_375;
                    y_3 = v_376;
                } else {
                    y_3 = y_2;
                }
                v_377 = cp.act;
                v_378 = cp.p0;
                v_379 = cp.p1;
                while (true) {
                    switch (v_377) {
                    default:
                    {
                        ApplyUnary_ret_5 = ApplyUnary_ret_4;
                        ApplyUnary_returned_1 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_380 = as_type<uint>(y_3);
                        v_381 = v_380 ^ 2147483648u;
                        v_382 = as_type<float>(v_381);
                        ApplyUnary_ret_5 = v_382;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_383 = as_type<uint>(y_3);
                        v_384 = v_383 & 2147483647u;
                        v_385 = as_type<float>(v_384);
                        ApplyUnary_ret_5 = v_385;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_386 = sqrt(y_3);
                        ApplyUnary_ret_5 = v_386;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_387 = 1.0f / y_3;
                        ApplyUnary_ret_5 = v_387;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_388 = exp(y_3);
                        ApplyUnary_ret_5 = v_388;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_389 = log(y_3);
                        ApplyUnary_ret_5 = v_389;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_390 = abs(y_3);
                        v_391 = min(v_390, 20.0f);
                        v_392 = ((-2.0f)) * v_391;
                        v_393 = exp(v_392);
                        v_394 = 1.0f - v_393;
                        v_395 = 1.0f + v_393;
                        v_396 = v_394 / v_395;
                        v_397 = y_3 < 0.0f;
                        if (v_397) {
                            v_398 = -v_396;
                            cond_10 = v_398;
                        } else {
                            v_399 = as_type<uint>(y_3);
                            v_400 = v_399 & 2139095040u;
                            v_401 = v_400 == 2139095040u;
                            if (v_401) {
                                v_402 = v_399 & 8388607u;
                                v_403 = v_402 != 0u;
                                sc_10 = v_403;
                            } else {
                                sc_10 = v_401;
                            }
                            if (sc_10) {
                                cond_11 = y_3;
                            } else {
                                cond_11 = v_396;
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
                            v_404 = abs(y_3);
                            v_405 = v_404 >= 3.9f;
                            if (v_405) {
                                v_406 = y_3 < 0.0f;
                                if (v_406) {
                                    cond_12 = (-1.0f);
                                } else {
                                    cond_12 = 1.0f;
                                }
                                ErfF_ret_2 = cond_12;
                                break;
                            }
                            v_407 = v_404 * v_404;
                            v_408 = 2.0f * v_407;
                            t_4 = v_404;
                            s_4 = v_404;
                            n_2 = 0u;
                            while (true) {
                                v_409 = n_2 < 80u;
                                if (!(v_409)) {
                                    s_5 = s_4;
                                    break;
                                }
                                v_410 = t_4 * v_408;
                                t_5 = n_2;
                                v_411 = kErfInv[t_5];
                                v_412 = v_410 * v_411;
                                v_413 = s_4 + v_412;
                                v_414 = v_413 * (1e-08f);
                                v_415 = v_412 < v_414;
                                if (v_415) {
                                    s_5 = v_413;
                                    break;
                                }
                                v_416 = n_2 + 1u;
                                t_4 = v_412;
                                s_4 = v_413;
                                n_2 = v_416;
                            }
                            v_417 = -v_407;
                            v_418 = exp(v_417);
                            v_419 = 1.1283792f * v_418;
                            v_420 = v_419 * s_5;
                            v_421 = y_3 < 0.0f;
                            if (v_421) {
                                v_422 = -v_420;
                                cond_13 = v_422;
                            } else {
                                cond_13 = v_420;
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
                        v_423 = -y_3;
                        v_424 = exp(v_423);
                        v_425 = 1.0f + v_424;
                        v_426 = 1.0f / v_425;
                        ApplyUnary_ret_5 = v_426;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_427 = as_type<uint>(y_3);
                        v_428 = v_427 & 2139095040u;
                        v_429 = v_428 == 2139095040u;
                        if (v_429) {
                            v_430 = v_427 & 8388607u;
                            v_431 = v_430 != 0u;
                            sc_11 = v_431;
                        } else {
                            sc_11 = v_429;
                        }
                        if (sc_11) {
                            cond_14 = y_3;
                        } else {
                            v_432 = max(y_3, 0.0f);
                            cond_14 = v_432;
                        }
                        ApplyUnary_ret_5 = cond_14;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_433 = y_3 * 0.70710677f;
                        while (true) {
                            v_434 = abs(v_433);
                            v_435 = v_434 >= 3.9f;
                            if (v_435) {
                                v_436 = v_433 < 0.0f;
                                if (v_436) {
                                    cond_15 = (-1.0f);
                                } else {
                                    cond_15 = 1.0f;
                                }
                                ErfF_ret_3 = cond_15;
                                break;
                            }
                            v_437 = v_434 * v_434;
                            v_438 = 2.0f * v_437;
                            t_6 = v_434;
                            s_6 = v_434;
                            n_3 = 0u;
                            while (true) {
                                v_439 = n_3 < 80u;
                                if (!(v_439)) {
                                    s_7 = s_6;
                                    break;
                                }
                                v_440 = t_6 * v_438;
                                t_7 = n_3;
                                v_441 = kErfInv[t_7];
                                v_442 = v_440 * v_441;
                                v_443 = s_6 + v_442;
                                v_444 = v_443 * (1e-08f);
                                v_445 = v_442 < v_444;
                                if (v_445) {
                                    s_7 = v_443;
                                    break;
                                }
                                v_446 = n_3 + 1u;
                                t_6 = v_442;
                                s_6 = v_443;
                                n_3 = v_446;
                            }
                            v_447 = -v_437;
                            v_448 = exp(v_447);
                            v_449 = 1.1283792f * v_448;
                            v_450 = v_449 * s_7;
                            v_451 = v_433 < 0.0f;
                            if (v_451) {
                                v_452 = -v_450;
                                cond_16 = v_452;
                            } else {
                                cond_16 = v_450;
                            }
                            ErfF_ret_3 = cond_16;
                            break;
                        }
                        v_453 = 1.0f + ErfF_ret_3;
                        v_454 = y_3 * 0.5f;
                        v_455 = v_454 * v_453;
                        ApplyUnary_ret_5 = v_455;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_456 = y_3 * y_3;
                        v_457 = v_456 * y_3;
                        v_458 = 0.044715f * v_457;
                        v_459 = y_3 + v_458;
                        v_460 = 0.7978846f * v_459;
                        v_461 = abs(v_460);
                        v_462 = min(v_461, 20.0f);
                        v_463 = ((-2.0f)) * v_462;
                        v_464 = exp(v_463);
                        v_465 = 1.0f - v_464;
                        v_466 = 1.0f + v_464;
                        v_467 = v_465 / v_466;
                        v_468 = v_460 < 0.0f;
                        if (v_468) {
                            v_469 = -v_467;
                            cond_17 = v_469;
                        } else {
                            v_470 = as_type<uint>(v_460);
                            v_471 = v_470 & 2139095040u;
                            v_472 = v_471 == 2139095040u;
                            if (v_472) {
                                v_473 = v_470 & 8388607u;
                                v_474 = v_473 != 0u;
                                sc_12 = v_474;
                            } else {
                                sc_12 = v_472;
                            }
                            if (sc_12) {
                                cond_18 = v_460;
                            } else {
                                cond_18 = v_467;
                            }
                            cond_17 = cond_18;
                        }
                        v_475 = 1.0f + cond_17;
                        v_476 = 0.5f * y_3;
                        v_477 = v_476 * v_475;
                        ApplyUnary_ret_5 = v_477;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_478 = -y_3;
                        v_479 = exp(v_478);
                        v_480 = 1.0f + v_479;
                        v_481 = y_3 / v_480;
                        ApplyUnary_ret_5 = v_481;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_482 = v_378 * y_3;
                        v_483 = v_482 + v_379;
                        v_484 = min(1.0f, v_483);
                        v_485 = max(0.0f, v_484);
                        ApplyUnary_ret_5 = v_485;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_486 = precise::divide(y_3, 6.0f);
                        v_487 = v_486 + 0.5f;
                        v_488 = min(1.0f, v_487);
                        v_489 = max(0.0f, v_488);
                        v_490 = y_3 * v_489;
                        ApplyUnary_ret_5 = v_490;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_491 = max(y_3, v_378);
                        v_492 = min(v_491, v_379);
                        ApplyUnary_ret_5 = v_492;
                        ApplyUnary_returned_1 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_493 = y_3 >= 0.0f;
                        if (v_493) {
                            cond_19 = y_3;
                        } else {
                            v_494 = v_378 * y_3;
                            cond_19 = v_494;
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
                v_495 = cp.ooff;
                v_496 = v_495 + v_357;
                v_497 = v_496 * 4u;
                v_498 = v_497 >> 2u;
                v_499 = as_type<uint>(ApplyUnary_ret_6);
                CO.data[v_498] = v_499;
                ApplyUnary_ret_7 = ApplyUnary_ret_6;
            } else {
                ApplyUnary_ret_7 = ApplyUnary_ret_4;
            }
            v_500 = i_2 + 1u;
            ApplyUnary_ret_4 = ApplyUnary_ret_7;
            i_2 = v_500;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_501 = acc10;
        for (uint i25 = 0; i25 < 2; i25++) {
            for (uint j26 = 0; j26 < 2; j26++) {
                simdgroup_store(v_501.t[i25 * 2 + j26], &(Cs[v_145]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret_8 = 0.0f;
        i_3 = 0u;
        while (true) {
            v_502 = i_3 < 8u;
            if (!(v_502)) {
                break;
            }
            v_503 = i_3 * 128u;
            v_504 = v_3 + v_503;
            v_505 = v_504 / 256u;
            v_506 = v_504 % 256u;
            v_507 = v_506 % 16u;
            v_508 = v_506 / 16u;
            v_509 = v_14 * 64u;
            v_510 = v_505 / 2u;
            v_511 = v_510 * 32u;
            v_512 = v_509 + v_511;
            v_513 = v_512 + 16u;
            v_514 = v_513 + v_507;
            v_515 = v_15 * 64u;
            v_516 = v_505 % 2u;
            v_517 = v_516 * 32u;
            v_518 = v_515 + v_517;
            v_519 = v_518 + v_508;
            v_520 = cp.m;
            v_521 = v_514 < v_520;
            if (v_521) {
                v_522 = v_519 < v_24;
                sc_13 = v_522;
            } else {
                sc_13 = v_521;
            }
            if (sc_13) {
                v_523 = v_505 * 256u;
                v_524 = v_507 * 16u;
                v_525 = v_523 + v_524;
                v_526 = v_525 + v_508;
                v_527 = Cs[v_526];
                v_528 = v_514 / v_30;
                v_529 = v_514 % v_30;
                v_530 = v_12 * v_24;
                v_531 = v_530 + v_519;
                v_532 = v_528 * v_23;
                v_533 = v_532 + v_531;
                v_534 = v_533 * v_30;
                v_535 = v_534 + v_529;
                v_536 = cp.flags;
                v_537 = v_536 & 1u;
                v_538 = v_537 != 0u;
                if (v_538) {
                    v_539 = cp.boff;
                    v_540 = v_539 + v_531;
                    v_541 = v_540 * 4u;
                    v_542 = v_541 >> 2u;
                    v_543 = CB.data[v_542];
                    v_544 = as_type<float>(v_543);
                    v_545 = v_527 + v_544;
                    y_4 = v_545;
                } else {
                    y_4 = v_527;
                }
                v_546 = v_536 & 2u;
                v_547 = v_546 != 0u;
                if (v_547) {
                    v_548 = cp.roff;
                    v_549 = v_548 + v_535;
                    v_550 = v_549 * 4u;
                    v_551 = v_550 >> 2u;
                    v_552 = CR.data[v_551];
                    v_553 = as_type<float>(v_552);
                    v_554 = y_4 + v_553;
                    y_5 = v_554;
                } else {
                    y_5 = y_4;
                }
                v_555 = cp.act;
                v_556 = cp.p0;
                v_557 = cp.p1;
                while (true) {
                    switch (v_555) {
                    default:
                    {
                        ApplyUnary_ret_9 = ApplyUnary_ret_8;
                        ApplyUnary_returned_2 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_558 = as_type<uint>(y_5);
                        v_559 = v_558 ^ 2147483648u;
                        v_560 = as_type<float>(v_559);
                        ApplyUnary_ret_9 = v_560;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_561 = as_type<uint>(y_5);
                        v_562 = v_561 & 2147483647u;
                        v_563 = as_type<float>(v_562);
                        ApplyUnary_ret_9 = v_563;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_564 = sqrt(y_5);
                        ApplyUnary_ret_9 = v_564;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_565 = 1.0f / y_5;
                        ApplyUnary_ret_9 = v_565;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_566 = exp(y_5);
                        ApplyUnary_ret_9 = v_566;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_567 = log(y_5);
                        ApplyUnary_ret_9 = v_567;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_568 = abs(y_5);
                        v_569 = min(v_568, 20.0f);
                        v_570 = ((-2.0f)) * v_569;
                        v_571 = exp(v_570);
                        v_572 = 1.0f - v_571;
                        v_573 = 1.0f + v_571;
                        v_574 = v_572 / v_573;
                        v_575 = y_5 < 0.0f;
                        if (v_575) {
                            v_576 = -v_574;
                            cond_20 = v_576;
                        } else {
                            v_577 = as_type<uint>(y_5);
                            v_578 = v_577 & 2139095040u;
                            v_579 = v_578 == 2139095040u;
                            if (v_579) {
                                v_580 = v_577 & 8388607u;
                                v_581 = v_580 != 0u;
                                sc_14 = v_581;
                            } else {
                                sc_14 = v_579;
                            }
                            if (sc_14) {
                                cond_21 = y_5;
                            } else {
                                cond_21 = v_574;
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
                            v_582 = abs(y_5);
                            v_583 = v_582 >= 3.9f;
                            if (v_583) {
                                v_584 = y_5 < 0.0f;
                                if (v_584) {
                                    cond_22 = (-1.0f);
                                } else {
                                    cond_22 = 1.0f;
                                }
                                ErfF_ret_4 = cond_22;
                                break;
                            }
                            v_585 = v_582 * v_582;
                            v_586 = 2.0f * v_585;
                            t_8 = v_582;
                            s_8 = v_582;
                            n_4 = 0u;
                            while (true) {
                                v_587 = n_4 < 80u;
                                if (!(v_587)) {
                                    s_9 = s_8;
                                    break;
                                }
                                v_588 = t_8 * v_586;
                                t_9 = n_4;
                                v_589 = kErfInv[t_9];
                                v_590 = v_588 * v_589;
                                v_591 = s_8 + v_590;
                                v_592 = v_591 * (1e-08f);
                                v_593 = v_590 < v_592;
                                if (v_593) {
                                    s_9 = v_591;
                                    break;
                                }
                                v_594 = n_4 + 1u;
                                t_8 = v_590;
                                s_8 = v_591;
                                n_4 = v_594;
                            }
                            v_595 = -v_585;
                            v_596 = exp(v_595);
                            v_597 = 1.1283792f * v_596;
                            v_598 = v_597 * s_9;
                            v_599 = y_5 < 0.0f;
                            if (v_599) {
                                v_600 = -v_598;
                                cond_23 = v_600;
                            } else {
                                cond_23 = v_598;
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
                        v_601 = -y_5;
                        v_602 = exp(v_601);
                        v_603 = 1.0f + v_602;
                        v_604 = 1.0f / v_603;
                        ApplyUnary_ret_9 = v_604;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_605 = as_type<uint>(y_5);
                        v_606 = v_605 & 2139095040u;
                        v_607 = v_606 == 2139095040u;
                        if (v_607) {
                            v_608 = v_605 & 8388607u;
                            v_609 = v_608 != 0u;
                            sc_15 = v_609;
                        } else {
                            sc_15 = v_607;
                        }
                        if (sc_15) {
                            cond_24 = y_5;
                        } else {
                            v_610 = max(y_5, 0.0f);
                            cond_24 = v_610;
                        }
                        ApplyUnary_ret_9 = cond_24;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_611 = y_5 * 0.70710677f;
                        while (true) {
                            v_612 = abs(v_611);
                            v_613 = v_612 >= 3.9f;
                            if (v_613) {
                                v_614 = v_611 < 0.0f;
                                if (v_614) {
                                    cond_25 = (-1.0f);
                                } else {
                                    cond_25 = 1.0f;
                                }
                                ErfF_ret_5 = cond_25;
                                break;
                            }
                            v_615 = v_612 * v_612;
                            v_616 = 2.0f * v_615;
                            t_10 = v_612;
                            s_10 = v_612;
                            n_5 = 0u;
                            while (true) {
                                v_617 = n_5 < 80u;
                                if (!(v_617)) {
                                    s_11 = s_10;
                                    break;
                                }
                                v_618 = t_10 * v_616;
                                t_11 = n_5;
                                v_619 = kErfInv[t_11];
                                v_620 = v_618 * v_619;
                                v_621 = s_10 + v_620;
                                v_622 = v_621 * (1e-08f);
                                v_623 = v_620 < v_622;
                                if (v_623) {
                                    s_11 = v_621;
                                    break;
                                }
                                v_624 = n_5 + 1u;
                                t_10 = v_620;
                                s_10 = v_621;
                                n_5 = v_624;
                            }
                            v_625 = -v_615;
                            v_626 = exp(v_625);
                            v_627 = 1.1283792f * v_626;
                            v_628 = v_627 * s_11;
                            v_629 = v_611 < 0.0f;
                            if (v_629) {
                                v_630 = -v_628;
                                cond_26 = v_630;
                            } else {
                                cond_26 = v_628;
                            }
                            ErfF_ret_5 = cond_26;
                            break;
                        }
                        v_631 = 1.0f + ErfF_ret_5;
                        v_632 = y_5 * 0.5f;
                        v_633 = v_632 * v_631;
                        ApplyUnary_ret_9 = v_633;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_634 = y_5 * y_5;
                        v_635 = v_634 * y_5;
                        v_636 = 0.044715f * v_635;
                        v_637 = y_5 + v_636;
                        v_638 = 0.7978846f * v_637;
                        v_639 = abs(v_638);
                        v_640 = min(v_639, 20.0f);
                        v_641 = ((-2.0f)) * v_640;
                        v_642 = exp(v_641);
                        v_643 = 1.0f - v_642;
                        v_644 = 1.0f + v_642;
                        v_645 = v_643 / v_644;
                        v_646 = v_638 < 0.0f;
                        if (v_646) {
                            v_647 = -v_645;
                            cond_27 = v_647;
                        } else {
                            v_648 = as_type<uint>(v_638);
                            v_649 = v_648 & 2139095040u;
                            v_650 = v_649 == 2139095040u;
                            if (v_650) {
                                v_651 = v_648 & 8388607u;
                                v_652 = v_651 != 0u;
                                sc_16 = v_652;
                            } else {
                                sc_16 = v_650;
                            }
                            if (sc_16) {
                                cond_28 = v_638;
                            } else {
                                cond_28 = v_645;
                            }
                            cond_27 = cond_28;
                        }
                        v_653 = 1.0f + cond_27;
                        v_654 = 0.5f * y_5;
                        v_655 = v_654 * v_653;
                        ApplyUnary_ret_9 = v_655;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_656 = -y_5;
                        v_657 = exp(v_656);
                        v_658 = 1.0f + v_657;
                        v_659 = y_5 / v_658;
                        ApplyUnary_ret_9 = v_659;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_660 = v_556 * y_5;
                        v_661 = v_660 + v_557;
                        v_662 = min(1.0f, v_661);
                        v_663 = max(0.0f, v_662);
                        ApplyUnary_ret_9 = v_663;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_664 = precise::divide(y_5, 6.0f);
                        v_665 = v_664 + 0.5f;
                        v_666 = min(1.0f, v_665);
                        v_667 = max(0.0f, v_666);
                        v_668 = y_5 * v_667;
                        ApplyUnary_ret_9 = v_668;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_669 = max(y_5, v_556);
                        v_670 = min(v_669, v_557);
                        ApplyUnary_ret_9 = v_670;
                        ApplyUnary_returned_2 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_671 = y_5 >= 0.0f;
                        if (v_671) {
                            cond_29 = y_5;
                        } else {
                            v_672 = v_556 * y_5;
                            cond_29 = v_672;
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
                v_673 = cp.ooff;
                v_674 = v_673 + v_535;
                v_675 = v_674 * 4u;
                v_676 = v_675 >> 2u;
                v_677 = as_type<uint>(ApplyUnary_ret_10);
                CO.data[v_676] = v_677;
                ApplyUnary_ret_11 = ApplyUnary_ret_10;
            } else {
                ApplyUnary_ret_11 = ApplyUnary_ret_8;
            }
            v_678 = i_3 + 1u;
            ApplyUnary_ret_8 = ApplyUnary_ret_11;
            i_3 = v_678;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_679 = acc11;
        for (uint i27 = 0; i27 < 2; i27++) {
            for (uint j28 = 0; j28 < 2; j28++) {
                simdgroup_store(v_679.t[i27 * 2 + j28], &(Cs[v_145]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ApplyUnary_ret_12 = 0.0f;
        i_4 = 0u;
        while (true) {
            v_680 = i_4 < 8u;
            if (!(v_680)) {
                break;
            }
            v_681 = i_4 * 128u;
            v_682 = v_3 + v_681;
            v_683 = v_682 / 256u;
            v_684 = v_682 % 256u;
            v_685 = v_684 % 16u;
            v_686 = v_684 / 16u;
            v_687 = v_14 * 64u;
            v_688 = v_683 / 2u;
            v_689 = v_688 * 32u;
            v_690 = v_687 + v_689;
            v_691 = v_690 + 16u;
            v_692 = v_691 + v_685;
            v_693 = v_15 * 64u;
            v_694 = v_683 % 2u;
            v_695 = v_694 * 32u;
            v_696 = v_693 + v_695;
            v_697 = v_696 + 16u;
            v_698 = v_697 + v_686;
            v_699 = cp.m;
            v_700 = v_692 < v_699;
            if (v_700) {
                v_701 = v_698 < v_24;
                sc_17 = v_701;
            } else {
                sc_17 = v_700;
            }
            if (sc_17) {
                v_702 = v_683 * 256u;
                v_703 = v_685 * 16u;
                v_704 = v_702 + v_703;
                v_705 = v_704 + v_686;
                v_706 = Cs[v_705];
                v_707 = v_692 / v_30;
                v_708 = v_692 % v_30;
                v_709 = v_12 * v_24;
                v_710 = v_709 + v_698;
                v_711 = v_707 * v_23;
                v_712 = v_711 + v_710;
                v_713 = v_712 * v_30;
                v_714 = v_713 + v_708;
                v_715 = cp.flags;
                v_716 = v_715 & 1u;
                v_717 = v_716 != 0u;
                if (v_717) {
                    v_718 = cp.boff;
                    v_719 = v_718 + v_710;
                    v_720 = v_719 * 4u;
                    v_721 = v_720 >> 2u;
                    v_722 = CB.data[v_721];
                    v_723 = as_type<float>(v_722);
                    v_724 = v_706 + v_723;
                    y_6 = v_724;
                } else {
                    y_6 = v_706;
                }
                v_725 = v_715 & 2u;
                v_726 = v_725 != 0u;
                if (v_726) {
                    v_727 = cp.roff;
                    v_728 = v_727 + v_714;
                    v_729 = v_728 * 4u;
                    v_730 = v_729 >> 2u;
                    v_731 = CR.data[v_730];
                    v_732 = as_type<float>(v_731);
                    v_733 = y_6 + v_732;
                    y_7 = v_733;
                } else {
                    y_7 = y_6;
                }
                v_734 = cp.act;
                v_735 = cp.p0;
                v_736 = cp.p1;
                while (true) {
                    switch (v_734) {
                    default:
                    {
                        ApplyUnary_ret_13 = ApplyUnary_ret_12;
                        ApplyUnary_returned_3 = false;
                        break;
                    }
                    case 1u:
                    {
                        v_737 = as_type<uint>(y_7);
                        v_738 = v_737 ^ 2147483648u;
                        v_739 = as_type<float>(v_738);
                        ApplyUnary_ret_13 = v_739;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 2u:
                    {
                        v_740 = as_type<uint>(y_7);
                        v_741 = v_740 & 2147483647u;
                        v_742 = as_type<float>(v_741);
                        ApplyUnary_ret_13 = v_742;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 3u:
                    {
                        v_743 = sqrt(y_7);
                        ApplyUnary_ret_13 = v_743;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 4u:
                    {
                        v_744 = 1.0f / y_7;
                        ApplyUnary_ret_13 = v_744;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 5u:
                    {
                        v_745 = exp(y_7);
                        ApplyUnary_ret_13 = v_745;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 6u:
                    {
                        v_746 = log(y_7);
                        ApplyUnary_ret_13 = v_746;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 7u:
                    {
                        v_747 = abs(y_7);
                        v_748 = min(v_747, 20.0f);
                        v_749 = ((-2.0f)) * v_748;
                        v_750 = exp(v_749);
                        v_751 = 1.0f - v_750;
                        v_752 = 1.0f + v_750;
                        v_753 = v_751 / v_752;
                        v_754 = y_7 < 0.0f;
                        if (v_754) {
                            v_755 = -v_753;
                            cond_30 = v_755;
                        } else {
                            v_756 = as_type<uint>(y_7);
                            v_757 = v_756 & 2139095040u;
                            v_758 = v_757 == 2139095040u;
                            if (v_758) {
                                v_759 = v_756 & 8388607u;
                                v_760 = v_759 != 0u;
                                sc_18 = v_760;
                            } else {
                                sc_18 = v_758;
                            }
                            if (sc_18) {
                                cond_31 = y_7;
                            } else {
                                cond_31 = v_753;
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
                            v_761 = abs(y_7);
                            v_762 = v_761 >= 3.9f;
                            if (v_762) {
                                v_763 = y_7 < 0.0f;
                                if (v_763) {
                                    cond_32 = (-1.0f);
                                } else {
                                    cond_32 = 1.0f;
                                }
                                ErfF_ret_6 = cond_32;
                                break;
                            }
                            v_764 = v_761 * v_761;
                            v_765 = 2.0f * v_764;
                            t_12 = v_761;
                            s_12 = v_761;
                            n_6 = 0u;
                            while (true) {
                                v_766 = n_6 < 80u;
                                if (!(v_766)) {
                                    s_13 = s_12;
                                    break;
                                }
                                v_767 = t_12 * v_765;
                                t_13 = n_6;
                                v_768 = kErfInv[t_13];
                                v_769 = v_767 * v_768;
                                v_770 = s_12 + v_769;
                                v_771 = v_770 * (1e-08f);
                                v_772 = v_769 < v_771;
                                if (v_772) {
                                    s_13 = v_770;
                                    break;
                                }
                                v_773 = n_6 + 1u;
                                t_12 = v_769;
                                s_12 = v_770;
                                n_6 = v_773;
                            }
                            v_774 = -v_764;
                            v_775 = exp(v_774);
                            v_776 = 1.1283792f * v_775;
                            v_777 = v_776 * s_13;
                            v_778 = y_7 < 0.0f;
                            if (v_778) {
                                v_779 = -v_777;
                                cond_33 = v_779;
                            } else {
                                cond_33 = v_777;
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
                        v_780 = -y_7;
                        v_781 = exp(v_780);
                        v_782 = 1.0f + v_781;
                        v_783 = 1.0f / v_782;
                        ApplyUnary_ret_13 = v_783;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 10u:
                    {
                        v_784 = as_type<uint>(y_7);
                        v_785 = v_784 & 2139095040u;
                        v_786 = v_785 == 2139095040u;
                        if (v_786) {
                            v_787 = v_784 & 8388607u;
                            v_788 = v_787 != 0u;
                            sc_19 = v_788;
                        } else {
                            sc_19 = v_786;
                        }
                        if (sc_19) {
                            cond_34 = y_7;
                        } else {
                            v_789 = max(y_7, 0.0f);
                            cond_34 = v_789;
                        }
                        ApplyUnary_ret_13 = cond_34;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 11u:
                    {
                        v_790 = y_7 * 0.70710677f;
                        while (true) {
                            v_791 = abs(v_790);
                            v_792 = v_791 >= 3.9f;
                            if (v_792) {
                                v_793 = v_790 < 0.0f;
                                if (v_793) {
                                    cond_35 = (-1.0f);
                                } else {
                                    cond_35 = 1.0f;
                                }
                                ErfF_ret_7 = cond_35;
                                break;
                            }
                            v_794 = v_791 * v_791;
                            v_795 = 2.0f * v_794;
                            t_14 = v_791;
                            s_14 = v_791;
                            n_7 = 0u;
                            while (true) {
                                v_796 = n_7 < 80u;
                                if (!(v_796)) {
                                    s_15 = s_14;
                                    break;
                                }
                                v_797 = t_14 * v_795;
                                t_15 = n_7;
                                v_798 = kErfInv[t_15];
                                v_799 = v_797 * v_798;
                                v_800 = s_14 + v_799;
                                v_801 = v_800 * (1e-08f);
                                v_802 = v_799 < v_801;
                                if (v_802) {
                                    s_15 = v_800;
                                    break;
                                }
                                v_803 = n_7 + 1u;
                                t_14 = v_799;
                                s_14 = v_800;
                                n_7 = v_803;
                            }
                            v_804 = -v_794;
                            v_805 = exp(v_804);
                            v_806 = 1.1283792f * v_805;
                            v_807 = v_806 * s_15;
                            v_808 = v_790 < 0.0f;
                            if (v_808) {
                                v_809 = -v_807;
                                cond_36 = v_809;
                            } else {
                                cond_36 = v_807;
                            }
                            ErfF_ret_7 = cond_36;
                            break;
                        }
                        v_810 = 1.0f + ErfF_ret_7;
                        v_811 = y_7 * 0.5f;
                        v_812 = v_811 * v_810;
                        ApplyUnary_ret_13 = v_812;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 12u:
                    {
                        v_813 = y_7 * y_7;
                        v_814 = v_813 * y_7;
                        v_815 = 0.044715f * v_814;
                        v_816 = y_7 + v_815;
                        v_817 = 0.7978846f * v_816;
                        v_818 = abs(v_817);
                        v_819 = min(v_818, 20.0f);
                        v_820 = ((-2.0f)) * v_819;
                        v_821 = exp(v_820);
                        v_822 = 1.0f - v_821;
                        v_823 = 1.0f + v_821;
                        v_824 = v_822 / v_823;
                        v_825 = v_817 < 0.0f;
                        if (v_825) {
                            v_826 = -v_824;
                            cond_37 = v_826;
                        } else {
                            v_827 = as_type<uint>(v_817);
                            v_828 = v_827 & 2139095040u;
                            v_829 = v_828 == 2139095040u;
                            if (v_829) {
                                v_830 = v_827 & 8388607u;
                                v_831 = v_830 != 0u;
                                sc_20 = v_831;
                            } else {
                                sc_20 = v_829;
                            }
                            if (sc_20) {
                                cond_38 = v_817;
                            } else {
                                cond_38 = v_824;
                            }
                            cond_37 = cond_38;
                        }
                        v_832 = 1.0f + cond_37;
                        v_833 = 0.5f * y_7;
                        v_834 = v_833 * v_832;
                        ApplyUnary_ret_13 = v_834;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 13u:
                    {
                        v_835 = -y_7;
                        v_836 = exp(v_835);
                        v_837 = 1.0f + v_836;
                        v_838 = y_7 / v_837;
                        ApplyUnary_ret_13 = v_838;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 14u:
                    {
                        v_839 = v_735 * y_7;
                        v_840 = v_839 + v_736;
                        v_841 = min(1.0f, v_840);
                        v_842 = max(0.0f, v_841);
                        ApplyUnary_ret_13 = v_842;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 15u:
                    {
                        v_843 = precise::divide(y_7, 6.0f);
                        v_844 = v_843 + 0.5f;
                        v_845 = min(1.0f, v_844);
                        v_846 = max(0.0f, v_845);
                        v_847 = y_7 * v_846;
                        ApplyUnary_ret_13 = v_847;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 16u:
                    {
                        v_848 = max(y_7, v_735);
                        v_849 = min(v_848, v_736);
                        ApplyUnary_ret_13 = v_849;
                        ApplyUnary_returned_3 = true;
                        break;
                    }
                    case 17u:
                    {
                        v_850 = y_7 >= 0.0f;
                        if (v_850) {
                            cond_39 = y_7;
                        } else {
                            v_851 = v_735 * y_7;
                            cond_39 = v_851;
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
                v_852 = cp.ooff;
                v_853 = v_852 + v_714;
                v_854 = v_853 * 4u;
                v_855 = v_854 >> 2u;
                v_856 = as_type<uint>(ApplyUnary_ret_14);
                CO.data[v_855] = v_856;
                ApplyUnary_ret_15 = ApplyUnary_ret_14;
            } else {
                ApplyUnary_ret_15 = ApplyUnary_ret_12;
            }
            v_857 = i_4 + 1u;
            ApplyUnary_ret_12 = ApplyUnary_ret_15;
            i_4 = v_857;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        break;
    }
    return;
}

