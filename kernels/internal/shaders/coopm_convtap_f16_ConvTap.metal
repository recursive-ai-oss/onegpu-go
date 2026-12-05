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
struct CX_buffer_mem {
    half data[1];
};
struct CW_buffer_mem {
    half data[1];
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
static_assert(__builtin_offsetof(CX_buffer_mem, data) == 0, "CX_buffer_mem.data offset");
static_assert(__builtin_offsetof(CW_buffer_mem, data) == 0, "CW_buffer_mem.data offset");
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
    device CX_buffer_mem& CX,
    device CW_buffer_mem& CW,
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
    array<half, 8> av;
    array<half, 8> bv;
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
    uint v_38;
    bool v_39;
    uint v_40;
    uint cond;
    uint v_41;
    uint cond_1;
    uint v_42;
    uint v_43;
    uint v_44;
    int v_45;
    uint v_46;
    int v_47;
    int v_48;
    uint v_49;
    uint v_50;
    uint v_51;
    int v_52;
    uint v_53;
    int v_54;
    int v_55;
    uint v_56;
    uint v_57;
    bool v_58;
    uint v_59;
    uint v_60;
    uint v_61;
    uint v_62;
    uint v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    bool v_71;
    bool v_72;
    bool sc;
    int v_73;
    bool v_74;
    bool sc_1;
    bool v_75;
    bool sc_2;
    int v_76;
    bool v_77;
    bool sc_3;
    uint v_78;
    uint v_79;
    uint v_80;
    uint v_81;
    uint v_82;
    uint j;
    bool v_83;
    uint v_84;
    bool v_85;
    bool sc_4;
    uint v_86;
    uint v_87;
    half v_88;
    half xv;
    uint t_1;
    bool v_89;
    bool sc_5;
    uint v_90;
    uint v_91;
    half v_92;
    half wv;
    uint t_2;
    uint v_93;
    uint j_1;
    bool v_94;
    uint t_3;
    half v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    uint t_4;
    half v_99;
    uint v_100;
    uint v_101;
    uint v_102;
    uint v_103;
    bool v_104;
    uint ky;
    uint kx;
    bool v_105;
    uint chunk;
    uint tap;
    uint ky_1;
    uint kx_1;
    uint chunk_1;
    uint tap_1;
    uint ky_2;
    uint kx_2;
    uint chunk_2;
    uint tap_2;
    uint ky_3;
    uint kx_3;
    uint s;
    bool v_106;
    uint v_107;
    bool v_108;
    uint v_109;
    uint v_110;
    int v_111;
    int v_112;
    uint v_113;
    uint v_114;
    int v_115;
    int v_116;
    bool v_117;
    bool sc_6;
    int v_118;
    bool v_119;
    bool sc_7;
    bool v_120;
    bool sc_8;
    int v_121;
    bool v_122;
    bool sc_9;
    uint v_123;
    uint v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    uint j_2;
    bool v_128;
    uint v_129;
    uint v_130;
    uint v_131;
    bool v_132;
    bool sc_10;
    uint v_133;
    uint v_134;
    half v_135;
    half xv_1;
    uint t_5;
    bool v_136;
    bool sc_11;
    uint v_137;
    uint v_138;
    uint v_139;
    half v_140;
    half wv_1;
    uint t_6;
    uint v_141;
    uint v_142;
    uint v_143;
    bool v_144;
    uint v_145;
    uint ky_4;
    uint kx_4;
    bool v_146;
    uint v_147;
    uint chunk_3;
    uint tap_3;
    uint ky_5;
    uint kx_5;
    uint chunk_4;
    uint tap_4;
    uint ky_6;
    uint kx_6;
    uint v_148;
    uint v_149;
    CoopMatrix_half_16x16_A v_150;
    uint v_151;
    uint v_152;
    CoopMatrix_half_16x16_A v_153;
    uint v_154;
    CoopMatrix_half_16x16_B v_155;
    uint v_156;
    CoopMatrix_half_16x16_B v_157;
    CoopMatrix_half_16x16_A v_158;
    CoopMatrix_half_16x16_B v_159;
    CoopMatrix_float_16x16_Acc v_160;
    CoopMatrix_float_16x16_Acc v_161;
    CoopMatrix_half_16x16_A v_162;
    CoopMatrix_half_16x16_B v_163;
    CoopMatrix_float_16x16_Acc v_164;
    CoopMatrix_float_16x16_Acc v_165;
    CoopMatrix_half_16x16_A v_166;
    CoopMatrix_half_16x16_B v_167;
    CoopMatrix_float_16x16_Acc v_168;
    CoopMatrix_float_16x16_Acc v_169;
    CoopMatrix_half_16x16_A v_170;
    CoopMatrix_half_16x16_B v_171;
    CoopMatrix_float_16x16_Acc v_172;
    CoopMatrix_float_16x16_Acc v_173;
    uint j_3;
    bool v_174;
    uint t_7;
    half v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint t_8;
    half v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    CoopMatrix_float_16x16_Acc v_185;
    float ApplyUnary_ret;
    uint i;
    bool v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    uint v_192;
    uint v_193;
    uint v_194;
    uint v_195;
    uint v_196;
    uint v_197;
    uint v_198;
    uint v_199;
    uint v_200;
    bool v_201;
    bool v_202;
    bool sc_12;
    uint v_203;
    uint v_204;
    uint v_205;
    uint v_206;
    float v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    uint v_216;
    bool v_217;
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
    uint v_229;
    uint v_230;
    uint v_231;
    uint v_232;
    uint v_233;
    bool v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    float v_238;
    float HalfToFloat_ret;
    bool v_239;
    bool v_240;
    float v_241;
    float v_242;
    float v_243;
    uint v_244;
    uint v_245;
    float v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    float v_252;
    float v_253;
    float y;
    uint v_254;
    bool v_255;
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
    bool v_272;
    uint v_273;
    uint v_274;
    uint v_275;
    float v_276;
    float HalfToFloat_ret_1;
    bool v_277;
    bool v_278;
    float v_279;
    float v_280;
    float v_281;
    uint v_282;
    uint v_283;
    float v_284;
    uint v_285;
    uint v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    float v_290;
    float v_291;
    float y_1;
    uint v_292;
    float v_293;
    float v_294;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_295;
    uint v_296;
    float v_297;
    uint v_298;
    uint v_299;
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
    bool v_312;
    float v_313;
    float cond_2;
    uint v_314;
    uint v_315;
    bool v_316;
    uint v_317;
    bool v_318;
    bool sc_13;
    float cond_3;
    float v_319;
    bool v_320;
    bool v_321;
    float cond_4;
    float ErfF_ret;
    float v_322;
    float v_323;
    float t_9;
    float s_1;
    uint n;
    bool v_324;
    float s_2;
    float v_325;
    uint t_10;
    float v_326;
    float v_327;
    float v_328;
    float v_329;
    bool v_330;
    uint v_331;
    float v_332;
    float v_333;
    float v_334;
    float v_335;
    bool v_336;
    float v_337;
    float cond_5;
    float v_338;
    float v_339;
    float v_340;
    float v_341;
    uint v_342;
    uint v_343;
    bool v_344;
    uint v_345;
    bool v_346;
    bool sc_14;
    float cond_6;
    float v_347;
    float v_348;
    float v_349;
    bool v_350;
    bool v_351;
    float cond_7;
    float ErfF_ret_1;
    float v_352;
    float v_353;
    float t_11;
    float s_3;
    uint n_1;
    bool v_354;
    float s_4;
    float v_355;
    uint t_12;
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
    float cond_8;
    float v_368;
    float v_369;
    float v_370;
    float v_371;
    float v_372;
    float v_373;
    float v_374;
    float v_375;
    float v_376;
    float v_377;
    float v_378;
    float v_379;
    float v_380;
    float v_381;
    float v_382;
    bool v_383;
    float v_384;
    float cond_9;
    uint v_385;
    uint v_386;
    bool v_387;
    uint v_388;
    bool v_389;
    bool sc_15;
    float cond_10;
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
    float v_404;
    float v_405;
    float v_406;
    float v_407;
    bool v_408;
    float cond_11;
    float v_409;
    float ApplyUnary_ret_2;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    bool v_416;
    uint v_417;
    uint FloatToHalf_ret;
    bool v_418;
    uint v_419;
    bool v_420;
    uint v_421;
    bool v_422;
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
    bool v_434;
    bool sc_16;
    bool v_435;
    uint v_436;
    bool v_437;
    bool sc_17;
    uint v_438;
    uint q;
    uint v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    uint v_444;
    uint v_445;
    bool v_446;
    bool sc_18;
    bool v_447;
    uint v_448;
    bool v_449;
    bool sc_19;
    uint v_450;
    uint q_1;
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
    float ApplyUnary_ret_3;
    uint v_464;
    CoopMatrix_float_16x16_Acc v_465;
    float ApplyUnary_ret_4;
    uint i_1;
    bool v_466;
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
    bool v_482;
    bool v_483;
    bool sc_20;
    uint v_484;
    uint v_485;
    uint v_486;
    uint v_487;
    float v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    uint v_493;
    uint v_494;
    uint v_495;
    uint v_496;
    uint v_497;
    bool v_498;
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
    bool v_515;
    uint v_516;
    uint v_517;
    uint v_518;
    float v_519;
    float HalfToFloat_ret_2;
    bool v_520;
    bool v_521;
    float v_522;
    float v_523;
    float v_524;
    uint v_525;
    uint v_526;
    float v_527;
    uint v_528;
    uint v_529;
    uint v_530;
    uint v_531;
    uint v_532;
    float v_533;
    float v_534;
    float y_2;
    uint v_535;
    bool v_536;
    uint v_537;
    uint v_538;
    uint v_539;
    uint v_540;
    uint v_541;
    uint v_542;
    uint v_543;
    uint v_544;
    uint v_545;
    uint v_546;
    uint v_547;
    uint v_548;
    uint v_549;
    uint v_550;
    uint v_551;
    uint v_552;
    bool v_553;
    uint v_554;
    uint v_555;
    uint v_556;
    float v_557;
    float HalfToFloat_ret_3;
    bool v_558;
    bool v_559;
    float v_560;
    float v_561;
    float v_562;
    uint v_563;
    uint v_564;
    float v_565;
    uint v_566;
    uint v_567;
    uint v_568;
    uint v_569;
    uint v_570;
    float v_571;
    float v_572;
    float y_3;
    uint v_573;
    float v_574;
    float v_575;
    float ApplyUnary_ret_5;
    bool ApplyUnary_returned_1;
    uint v_576;
    uint v_577;
    float v_578;
    uint v_579;
    uint v_580;
    float v_581;
    float v_582;
    float v_583;
    float v_584;
    float v_585;
    float v_586;
    float v_587;
    float v_588;
    float v_589;
    float v_590;
    float v_591;
    float v_592;
    bool v_593;
    float v_594;
    float cond_12;
    uint v_595;
    uint v_596;
    bool v_597;
    uint v_598;
    bool v_599;
    bool sc_21;
    float cond_13;
    float v_600;
    bool v_601;
    bool v_602;
    float cond_14;
    float ErfF_ret_2;
    float v_603;
    float v_604;
    float t_13;
    float s_5;
    uint n_2;
    bool v_605;
    float s_6;
    float v_606;
    uint t_14;
    float v_607;
    float v_608;
    float v_609;
    float v_610;
    bool v_611;
    uint v_612;
    float v_613;
    float v_614;
    float v_615;
    float v_616;
    bool v_617;
    float v_618;
    float cond_15;
    float v_619;
    float v_620;
    float v_621;
    float v_622;
    uint v_623;
    uint v_624;
    bool v_625;
    uint v_626;
    bool v_627;
    bool sc_22;
    float cond_16;
    float v_628;
    float v_629;
    float v_630;
    bool v_631;
    bool v_632;
    float cond_17;
    float ErfF_ret_3;
    float v_633;
    float v_634;
    float t_15;
    float s_7;
    uint n_3;
    bool v_635;
    float s_8;
    float v_636;
    uint t_16;
    float v_637;
    float v_638;
    float v_639;
    float v_640;
    bool v_641;
    uint v_642;
    float v_643;
    float v_644;
    float v_645;
    float v_646;
    bool v_647;
    float v_648;
    float cond_18;
    float v_649;
    float v_650;
    float v_651;
    float v_652;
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
    bool v_664;
    float v_665;
    float cond_19;
    uint v_666;
    uint v_667;
    bool v_668;
    uint v_669;
    bool v_670;
    bool sc_23;
    float cond_20;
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
    float v_683;
    float v_684;
    float v_685;
    float v_686;
    float v_687;
    float v_688;
    bool v_689;
    float cond_21;
    float v_690;
    float ApplyUnary_ret_6;
    uint v_691;
    uint v_692;
    uint v_693;
    uint v_694;
    uint v_695;
    uint v_696;
    bool v_697;
    uint v_698;
    uint FloatToHalf_ret_1;
    bool v_699;
    uint v_700;
    bool v_701;
    uint v_702;
    bool v_703;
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
    uint v_714;
    bool v_715;
    bool sc_24;
    bool v_716;
    uint v_717;
    bool v_718;
    bool sc_25;
    uint v_719;
    uint q_2;
    uint v_720;
    uint v_721;
    uint v_722;
    uint v_723;
    uint v_724;
    uint v_725;
    uint v_726;
    bool v_727;
    bool sc_26;
    bool v_728;
    uint v_729;
    bool v_730;
    bool sc_27;
    uint v_731;
    uint q_3;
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
    float ApplyUnary_ret_7;
    uint v_745;
    CoopMatrix_float_16x16_Acc v_746;
    float ApplyUnary_ret_8;
    uint i_2;
    bool v_747;
    uint v_748;
    uint v_749;
    uint v_750;
    uint v_751;
    uint v_752;
    uint v_753;
    uint v_754;
    uint v_755;
    uint v_756;
    uint v_757;
    uint v_758;
    uint v_759;
    uint v_760;
    uint v_761;
    uint v_762;
    bool v_763;
    bool v_764;
    bool sc_28;
    uint v_765;
    uint v_766;
    uint v_767;
    uint v_768;
    float v_769;
    uint v_770;
    uint v_771;
    uint v_772;
    uint v_773;
    uint v_774;
    uint v_775;
    uint v_776;
    uint v_777;
    uint v_778;
    bool v_779;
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
    uint v_793;
    uint v_794;
    uint v_795;
    bool v_796;
    uint v_797;
    uint v_798;
    uint v_799;
    float v_800;
    float HalfToFloat_ret_4;
    bool v_801;
    bool v_802;
    float v_803;
    float v_804;
    float v_805;
    uint v_806;
    uint v_807;
    float v_808;
    uint v_809;
    uint v_810;
    uint v_811;
    uint v_812;
    uint v_813;
    float v_814;
    float v_815;
    float y_4;
    uint v_816;
    bool v_817;
    uint v_818;
    uint v_819;
    uint v_820;
    uint v_821;
    uint v_822;
    uint v_823;
    uint v_824;
    uint v_825;
    uint v_826;
    uint v_827;
    uint v_828;
    uint v_829;
    uint v_830;
    uint v_831;
    uint v_832;
    uint v_833;
    bool v_834;
    uint v_835;
    uint v_836;
    uint v_837;
    float v_838;
    float HalfToFloat_ret_5;
    bool v_839;
    bool v_840;
    float v_841;
    float v_842;
    float v_843;
    uint v_844;
    uint v_845;
    float v_846;
    uint v_847;
    uint v_848;
    uint v_849;
    uint v_850;
    uint v_851;
    float v_852;
    float v_853;
    float y_5;
    uint v_854;
    float v_855;
    float v_856;
    float ApplyUnary_ret_9;
    bool ApplyUnary_returned_2;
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
    float cond_22;
    uint v_876;
    uint v_877;
    bool v_878;
    uint v_879;
    bool v_880;
    bool sc_29;
    float cond_23;
    float v_881;
    bool v_882;
    bool v_883;
    float cond_24;
    float ErfF_ret_4;
    float v_884;
    float v_885;
    float t_17;
    float s_9;
    uint n_4;
    bool v_886;
    float s_10;
    float v_887;
    uint t_18;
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
    float cond_25;
    float v_900;
    float v_901;
    float v_902;
    float v_903;
    uint v_904;
    uint v_905;
    bool v_906;
    uint v_907;
    bool v_908;
    bool sc_30;
    float cond_26;
    float v_909;
    float v_910;
    float v_911;
    bool v_912;
    bool v_913;
    float cond_27;
    float ErfF_ret_5;
    float v_914;
    float v_915;
    float t_19;
    float s_11;
    uint n_5;
    bool v_916;
    float s_12;
    float v_917;
    uint t_20;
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
    float cond_28;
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
    float cond_29;
    uint v_947;
    uint v_948;
    bool v_949;
    uint v_950;
    bool v_951;
    bool sc_31;
    float cond_30;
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
    float cond_31;
    float v_971;
    float ApplyUnary_ret_10;
    uint v_972;
    uint v_973;
    uint v_974;
    uint v_975;
    uint v_976;
    uint v_977;
    bool v_978;
    uint v_979;
    uint FloatToHalf_ret_2;
    bool v_980;
    uint v_981;
    bool v_982;
    uint v_983;
    bool v_984;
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
    bool v_996;
    bool sc_32;
    bool v_997;
    uint v_998;
    bool v_999;
    bool sc_33;
    uint v_1000;
    uint q_4;
    uint v_1001;
    uint v_1002;
    uint v_1003;
    uint v_1004;
    uint v_1005;
    uint v_1006;
    uint v_1007;
    bool v_1008;
    bool sc_34;
    bool v_1009;
    uint v_1010;
    bool v_1011;
    bool sc_35;
    uint v_1012;
    uint q_5;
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
    uint v_1023;
    uint v_1024;
    uint v_1025;
    float ApplyUnary_ret_11;
    uint v_1026;
    CoopMatrix_float_16x16_Acc v_1027;
    float ApplyUnary_ret_12;
    uint i_3;
    bool v_1028;
    uint v_1029;
    uint v_1030;
    uint v_1031;
    uint v_1032;
    uint v_1033;
    uint v_1034;
    uint v_1035;
    uint v_1036;
    uint v_1037;
    uint v_1038;
    uint v_1039;
    uint v_1040;
    uint v_1041;
    uint v_1042;
    uint v_1043;
    uint v_1044;
    bool v_1045;
    bool v_1046;
    bool sc_36;
    uint v_1047;
    uint v_1048;
    uint v_1049;
    uint v_1050;
    float v_1051;
    uint v_1052;
    uint v_1053;
    uint v_1054;
    uint v_1055;
    uint v_1056;
    uint v_1057;
    uint v_1058;
    uint v_1059;
    uint v_1060;
    bool v_1061;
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
    uint v_1077;
    bool v_1078;
    uint v_1079;
    uint v_1080;
    uint v_1081;
    float v_1082;
    float HalfToFloat_ret_6;
    bool v_1083;
    bool v_1084;
    float v_1085;
    float v_1086;
    float v_1087;
    uint v_1088;
    uint v_1089;
    float v_1090;
    uint v_1091;
    uint v_1092;
    uint v_1093;
    uint v_1094;
    uint v_1095;
    float v_1096;
    float v_1097;
    float y_6;
    uint v_1098;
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
    bool v_1116;
    uint v_1117;
    uint v_1118;
    uint v_1119;
    float v_1120;
    float HalfToFloat_ret_7;
    bool v_1121;
    bool v_1122;
    float v_1123;
    float v_1124;
    float v_1125;
    uint v_1126;
    uint v_1127;
    float v_1128;
    uint v_1129;
    uint v_1130;
    uint v_1131;
    uint v_1132;
    uint v_1133;
    float v_1134;
    float v_1135;
    float y_7;
    uint v_1136;
    float v_1137;
    float v_1138;
    float ApplyUnary_ret_13;
    bool ApplyUnary_returned_3;
    uint v_1139;
    uint v_1140;
    float v_1141;
    uint v_1142;
    uint v_1143;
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
    float v_1155;
    bool v_1156;
    float v_1157;
    float cond_32;
    uint v_1158;
    uint v_1159;
    bool v_1160;
    uint v_1161;
    bool v_1162;
    bool sc_37;
    float cond_33;
    float v_1163;
    bool v_1164;
    bool v_1165;
    float cond_34;
    float ErfF_ret_6;
    float v_1166;
    float v_1167;
    float t_21;
    float s_13;
    uint n_6;
    bool v_1168;
    float s_14;
    float v_1169;
    uint t_22;
    float v_1170;
    float v_1171;
    float v_1172;
    float v_1173;
    bool v_1174;
    uint v_1175;
    float v_1176;
    float v_1177;
    float v_1178;
    float v_1179;
    bool v_1180;
    float v_1181;
    float cond_35;
    float v_1182;
    float v_1183;
    float v_1184;
    float v_1185;
    uint v_1186;
    uint v_1187;
    bool v_1188;
    uint v_1189;
    bool v_1190;
    bool sc_38;
    float cond_36;
    float v_1191;
    float v_1192;
    float v_1193;
    bool v_1194;
    bool v_1195;
    float cond_37;
    float ErfF_ret_7;
    float v_1196;
    float v_1197;
    float t_23;
    float s_15;
    uint n_7;
    bool v_1198;
    float s_16;
    float v_1199;
    uint t_24;
    float v_1200;
    float v_1201;
    float v_1202;
    float v_1203;
    bool v_1204;
    uint v_1205;
    float v_1206;
    float v_1207;
    float v_1208;
    float v_1209;
    bool v_1210;
    float v_1211;
    float cond_38;
    float v_1212;
    float v_1213;
    float v_1214;
    float v_1215;
    float v_1216;
    float v_1217;
    float v_1218;
    float v_1219;
    float v_1220;
    float v_1221;
    float v_1222;
    float v_1223;
    float v_1224;
    float v_1225;
    float v_1226;
    bool v_1227;
    float v_1228;
    float cond_39;
    uint v_1229;
    uint v_1230;
    bool v_1231;
    uint v_1232;
    bool v_1233;
    bool sc_39;
    float cond_40;
    float v_1234;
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
    float v_1246;
    float v_1247;
    float v_1248;
    float v_1249;
    float v_1250;
    float v_1251;
    bool v_1252;
    float cond_41;
    float v_1253;
    float ApplyUnary_ret_14;
    uint v_1254;
    uint v_1255;
    uint v_1256;
    uint v_1257;
    uint v_1258;
    uint v_1259;
    bool v_1260;
    uint v_1261;
    uint FloatToHalf_ret_3;
    bool v_1262;
    uint v_1263;
    bool v_1264;
    uint v_1265;
    bool v_1266;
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
    bool v_1278;
    bool sc_40;
    bool v_1279;
    uint v_1280;
    bool v_1281;
    bool sc_41;
    uint v_1282;
    uint q_6;
    uint v_1283;
    uint v_1284;
    uint v_1285;
    uint v_1286;
    uint v_1287;
    uint v_1288;
    uint v_1289;
    bool v_1290;
    bool sc_42;
    bool v_1291;
    uint v_1292;
    bool v_1293;
    bool sc_43;
    uint v_1294;
    uint q_7;
    uint v_1295;
    uint v_1296;
    uint v_1297;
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
    float ApplyUnary_ret_15;
    uint v_1308;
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
    v_27 = cp.h;
    v_28 = cp.w;
    v_29 = v_27 * v_28;
    v_30 = v_18 + 15u;
    v_31 = v_30 / 16u;
    v_32 = v_31 * v_23;
    v_33 = t % 64u;
    v_34 = t / 64u;
    v_35 = v_34 * 8u;
    v_36 = v_10 * 64u;
    v_37 = v_36 + v_33;
    v_38 = cp.m;
    v_39 = v_37 < v_38;
    if (v_39) {
        v_40 = v_37 / v_26;
        cond = v_40;
    } else {
        cond = 0u;
    }
    if (v_39) {
        v_41 = v_37 % v_26;
        cond_1 = v_41;
    } else {
        cond_1 = 0u;
    }
    v_42 = cond_1 / v_25;
    v_43 = cp.sh;
    v_44 = v_42 * v_43;
    v_45 = int(v_44);
    v_46 = cp.pt;
    v_47 = int(v_46);
    v_48 = v_45 - v_47;
    v_49 = cond_1 % v_25;
    v_50 = cp.sw;
    v_51 = v_49 * v_50;
    v_52 = int(v_51);
    v_53 = cp.pl;
    v_54 = int(v_53);
    v_55 = v_52 - v_54;
    v_56 = v_11 * 64u;
    v_57 = v_56 + v_33;
    v_58 = v_57 < v_20;
    v_59 = cp.xoff;
    v_60 = cond * v_17;
    v_61 = v_8 * v_18;
    v_62 = v_60 + v_61;
    v_63 = v_62 * v_29;
    v_64 = v_59 + v_63;
    v_65 = cp.woff;
    v_66 = v_8 * v_20;
    v_67 = v_66 + v_57;
    v_68 = v_18 * v_23;
    v_69 = v_67 * v_68;
    v_70 = v_65 + v_69;
    acc00 = coopZero_CoopMatrix_float_16x16_Acc();
    acc01 = coopZero_CoopMatrix_float_16x16_Acc();
    acc10 = coopZero_CoopMatrix_float_16x16_Acc();
    acc11 = coopZero_CoopMatrix_float_16x16_Acc();
    av = array<half, 8>{};
    bv = array<half, 8>{};
    v_71 = v_32 > 0u;
    if (v_71) {
        if (v_39) {
            v_72 = v_48 >= 0;
            sc = v_72;
        } else {
            sc = v_39;
        }
        if (sc) {
            v_73 = int(v_27);
            v_74 = v_48 < v_73;
            sc_1 = v_74;
        } else {
            sc_1 = sc;
        }
        if (sc_1) {
            v_75 = v_55 >= 0;
            sc_2 = v_75;
        } else {
            sc_2 = sc_1;
        }
        if (sc_2) {
            v_76 = int(v_28);
            v_77 = v_55 < v_76;
            sc_3 = v_77;
        } else {
            sc_3 = sc_2;
        }
        v_78 = uint(v_48);
        v_79 = v_78 * v_28;
        v_80 = v_64 + v_79;
        v_81 = uint(v_55);
        v_82 = v_80 + v_81;
        j = 0u;
        while (true) {
            v_83 = j < 8u;
            if (!(v_83)) {
                break;
            }
            v_84 = v_35 + j;
            if (sc_3) {
                v_85 = v_84 < v_18;
                sc_4 = v_85;
            } else {
                sc_4 = sc_3;
            }
            if (sc_4) {
                v_86 = v_84 * v_29;
                v_87 = v_82 + v_86;
                v_88 = CX.data[v_87];
                xv = v_88;
            } else {
                xv = half(0.0f);
            }
            t_1 = j;
            av[t_1] = xv;
            if (v_58) {
                v_89 = v_84 < v_18;
                sc_5 = v_89;
            } else {
                sc_5 = v_58;
            }
            if (sc_5) {
                v_90 = v_84 * v_23;
                v_91 = v_70 + v_90;
                v_92 = CW.data[v_91];
                wv = v_92;
            } else {
                wv = half(0.0f);
            }
            t_2 = j;
            bv[t_2] = wv;
            v_93 = j + 1u;
            j = v_93;
        }
        j_1 = 0u;
        while (true) {
            v_94 = j_1 < 8u;
            if (!(v_94)) {
                break;
            }
            t_3 = j_1;
            v_95 = av[t_3];
            v_96 = v_33 * 20u;
            v_97 = v_96 + v_35;
            v_98 = v_97 + j_1;
            As[v_98] = v_95;
            t_4 = j_1;
            v_99 = bv[t_4];
            v_100 = v_35 + j_1;
            v_101 = v_100 * 68u;
            v_102 = v_101 + v_33;
            Bs[v_102] = v_99;
            v_103 = j_1 + 1u;
            j_1 = v_103;
        }
        v_104 = 1u == v_22;
        if (v_104) {
            ky = 1u;
            kx = 0u;
        } else {
            ky = 0u;
            kx = 1u;
        }
        v_105 = 1u == v_23;
        if (v_105) {
            chunk = 1u;
            tap = 0u;
            ky_1 = 0u;
            kx_1 = 0u;
        } else {
            chunk = 0u;
            tap = 1u;
            ky_1 = ky;
            kx_1 = kx;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        chunk_1 = chunk;
        tap_1 = tap;
        ky_2 = ky_1;
        kx_2 = kx_1;
    } else {
        chunk_1 = 0u;
        tap_1 = 0u;
        ky_2 = 0u;
        kx_2 = 0u;
    }
    chunk_2 = chunk_1;
    tap_2 = tap_1;
    ky_3 = ky_2;
    kx_3 = kx_2;
    s = 0u;
    while (true) {
        v_106 = s < v_32;
        if (!(v_106)) {
            break;
        }
        v_107 = s + 1u;
        v_108 = v_107 < v_32;
        if (v_108) {
            v_109 = cp.dh;
            v_110 = ky_3 * v_109;
            v_111 = int(v_110);
            v_112 = v_48 + v_111;
            v_113 = cp.dw;
            v_114 = kx_3 * v_113;
            v_115 = int(v_114);
            v_116 = v_55 + v_115;
            if (v_39) {
                v_117 = v_112 >= 0;
                sc_6 = v_117;
            } else {
                sc_6 = v_39;
            }
            if (sc_6) {
                v_118 = int(v_27);
                v_119 = v_112 < v_118;
                sc_7 = v_119;
            } else {
                sc_7 = sc_6;
            }
            if (sc_7) {
                v_120 = v_116 >= 0;
                sc_8 = v_120;
            } else {
                sc_8 = sc_7;
            }
            if (sc_8) {
                v_121 = int(v_28);
                v_122 = v_116 < v_121;
                sc_9 = v_122;
            } else {
                sc_9 = sc_8;
            }
            v_123 = uint(v_112);
            v_124 = v_123 * v_28;
            v_125 = v_64 + v_124;
            v_126 = uint(v_116);
            v_127 = v_125 + v_126;
            j_2 = 0u;
            while (true) {
                v_128 = j_2 < 8u;
                if (!(v_128)) {
                    break;
                }
                v_129 = chunk_2 * 16u;
                v_130 = v_129 + v_35;
                v_131 = v_130 + j_2;
                if (sc_9) {
                    v_132 = v_131 < v_18;
                    sc_10 = v_132;
                } else {
                    sc_10 = sc_9;
                }
                if (sc_10) {
                    v_133 = v_131 * v_29;
                    v_134 = v_127 + v_133;
                    v_135 = CX.data[v_134];
                    xv_1 = v_135;
                } else {
                    xv_1 = half(0.0f);
                }
                t_5 = j_2;
                av[t_5] = xv_1;
                if (v_58) {
                    v_136 = v_131 < v_18;
                    sc_11 = v_136;
                } else {
                    sc_11 = v_58;
                }
                if (sc_11) {
                    v_137 = v_131 * v_23;
                    v_138 = v_70 + v_137;
                    v_139 = v_138 + tap_2;
                    v_140 = CW.data[v_139];
                    wv_1 = v_140;
                } else {
                    wv_1 = half(0.0f);
                }
                t_6 = j_2;
                bv[t_6] = wv_1;
                v_141 = j_2 + 1u;
                j_2 = v_141;
            }
            v_142 = tap_2 + 1u;
            v_143 = kx_3 + 1u;
            v_144 = v_143 == v_22;
            if (v_144) {
                v_145 = ky_3 + 1u;
                ky_4 = v_145;
                kx_4 = 0u;
            } else {
                ky_4 = ky_3;
                kx_4 = v_143;
            }
            v_146 = v_142 == v_23;
            if (v_146) {
                v_147 = chunk_2 + 1u;
                chunk_3 = v_147;
                tap_3 = 0u;
                ky_5 = 0u;
                kx_5 = 0u;
            } else {
                chunk_3 = chunk_2;
                tap_3 = v_142;
                ky_5 = ky_4;
                kx_5 = kx_4;
            }
            chunk_4 = chunk_3;
            tap_4 = tap_3;
            ky_6 = ky_5;
            kx_6 = kx_5;
        } else {
            chunk_4 = chunk_2;
            tap_4 = tap_2;
            ky_6 = ky_3;
            kx_6 = kx_3;
        }
        a0 = coopZero_CoopMatrix_half_16x16_A();
        a1 = coopZero_CoopMatrix_half_16x16_A();
        b0 = coopZero_CoopMatrix_half_16x16_B();
        b1 = coopZero_CoopMatrix_half_16x16_B();
        v_148 = v_15 * 32u;
        v_149 = v_148 * 20u;
        for (uint i1 = 0; i1 < 2; i1++) {
            for (uint j2 = 0; j2 < 2; j2++) {
                simdgroup_load(v_150.t[i1 * 2 + j2], &(As[v_149]) + (i1 * 8) * 20u + j2 * 8, ulong(20u));
            }
        }
        a0 = v_150;
        v_151 = v_148 + 16u;
        v_152 = v_151 * 20u;
        for (uint i3 = 0; i3 < 2; i3++) {
            for (uint j4 = 0; j4 < 2; j4++) {
                simdgroup_load(v_153.t[i3 * 2 + j4], &(As[v_152]) + (i3 * 8) * 20u + j4 * 8, ulong(20u));
            }
        }
        a1 = v_153;
        v_154 = v_16 * 32u;
        for (uint i5 = 0; i5 < 2; i5++) {
            for (uint j6 = 0; j6 < 2; j6++) {
                simdgroup_load(v_155.t[i5 * 2 + j6], &(Bs[v_154]) + (i5 * 8) * 68u + j6 * 8, ulong(68u));
            }
        }
        b0 = v_155;
        v_156 = v_154 + 16u;
        for (uint i7 = 0; i7 < 2; i7++) {
            for (uint j8 = 0; j8 < 2; j8++) {
                simdgroup_load(v_157.t[i7 * 2 + j8], &(Bs[v_156]) + (i7 * 8) * 68u + j8 * 8, ulong(68u));
            }
        }
        b1 = v_157;
        v_158 = a0;
        v_159 = b0;
        v_160 = acc00;
        for (uint i9 = 0; i9 < 2; i9++) {
            for (uint j10 = 0; j10 < 2; j10++) {
                auto acc = v_160.t[i9 * 2 + j10];
                for (uint k11 = 0; k11 < 2; k11++) simdgroup_multiply_accumulate(acc, v_158.t[i9 * 2 + k11], v_159.t[k11 * 2 + j10], acc);
                v_161.t[i9 * 2 + j10] = acc;
            }
        }
        acc00 = v_161;
        v_162 = a0;
        v_163 = b1;
        v_164 = acc01;
        for (uint i12 = 0; i12 < 2; i12++) {
            for (uint j13 = 0; j13 < 2; j13++) {
                auto acc = v_164.t[i12 * 2 + j13];
                for (uint k14 = 0; k14 < 2; k14++) simdgroup_multiply_accumulate(acc, v_162.t[i12 * 2 + k14], v_163.t[k14 * 2 + j13], acc);
                v_165.t[i12 * 2 + j13] = acc;
            }
        }
        acc01 = v_165;
        v_166 = a1;
        v_167 = b0;
        v_168 = acc10;
        for (uint i15 = 0; i15 < 2; i15++) {
            for (uint j16 = 0; j16 < 2; j16++) {
                auto acc = v_168.t[i15 * 2 + j16];
                for (uint k17 = 0; k17 < 2; k17++) simdgroup_multiply_accumulate(acc, v_166.t[i15 * 2 + k17], v_167.t[k17 * 2 + j16], acc);
                v_169.t[i15 * 2 + j16] = acc;
            }
        }
        acc10 = v_169;
        v_170 = a1;
        v_171 = b1;
        v_172 = acc11;
        for (uint i18 = 0; i18 < 2; i18++) {
            for (uint j19 = 0; j19 < 2; j19++) {
                auto acc = v_172.t[i18 * 2 + j19];
                for (uint k20 = 0; k20 < 2; k20++) simdgroup_multiply_accumulate(acc, v_170.t[i18 * 2 + k20], v_171.t[k20 * 2 + j19], acc);
                v_173.t[i18 * 2 + j19] = acc;
            }
        }
        acc11 = v_173;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        if (v_108) {
            j_3 = 0u;
            while (true) {
                v_174 = j_3 < 8u;
                if (!(v_174)) {
                    break;
                }
                t_7 = j_3;
                v_175 = av[t_7];
                v_176 = v_33 * 20u;
                v_177 = v_176 + v_35;
                v_178 = v_177 + j_3;
                As[v_178] = v_175;
                t_8 = j_3;
                v_179 = bv[t_8];
                v_180 = v_35 + j_3;
                v_181 = v_180 * 68u;
                v_182 = v_181 + v_33;
                Bs[v_182] = v_179;
                v_183 = j_3 + 1u;
                j_3 = v_183;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
        }
        chunk_2 = chunk_4;
        tap_2 = tap_4;
        ky_3 = ky_6;
        kx_3 = kx_6;
        s = v_107;
    }
    v_184 = v_14 * 256u;
    v_185 = acc00;
    for (uint i21 = 0; i21 < 2; i21++) {
        for (uint j22 = 0; j22 < 2; j22++) {
            simdgroup_store(v_185.t[i21 * 2 + j22], &(Cs[v_184]) + (i21 * 8) * 16u + j22 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret = 0.0f;
    i = 0u;
    while (true) {
        v_186 = i < 8u;
        if (!(v_186)) {
            break;
        }
        v_187 = i * 128u;
        v_188 = t + v_187;
        v_189 = v_188 / 256u;
        v_190 = v_188 % 256u;
        v_191 = v_190 % 16u;
        v_192 = v_190 / 16u;
        v_193 = v_189 / 2u;
        v_194 = v_193 * 32u;
        v_195 = v_36 + v_194;
        v_196 = v_195 + v_191;
        v_197 = v_189 % 2u;
        v_198 = v_197 * 32u;
        v_199 = v_56 + v_198;
        v_200 = v_199 + v_192;
        v_201 = v_196 < v_38;
        if (v_201) {
            v_202 = v_200 < v_20;
            sc_12 = v_202;
        } else {
            sc_12 = v_201;
        }
        if (sc_12) {
            v_203 = v_189 * 256u;
            v_204 = v_191 * 16u;
            v_205 = v_203 + v_204;
            v_206 = v_205 + v_192;
            v_207 = Cs[v_206];
            v_208 = v_196 / v_26;
            v_209 = v_196 % v_26;
            v_210 = v_66 + v_200;
            v_211 = v_208 * v_19;
            v_212 = v_211 + v_210;
            v_213 = v_212 * v_26;
            v_214 = v_213 + v_209;
            v_215 = cp.flags;
            v_216 = v_215 & 1u;
            v_217 = v_216 != 0u;
            if (v_217) {
                v_218 = cp.boff;
                v_219 = v_218 + v_210;
                while (true) {
                    break;
                }
                while (true) {
                    v_220 = v_219 >> 1u;
                    v_221 = v_220 * 4u;
                    v_222 = v_221 >> 2u;
                    v_223 = CB.data[v_222];
                    v_224 = v_219 & 1u;
                    v_225 = v_224 * 16u;
                    v_226 = v_225 & 31u;
                    v_227 = v_223 >> ((v_226 & 31u));
                    v_228 = v_227 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_229 = v_228 & 32768u;
                        v_230 = v_229 << 16u;
                        v_231 = v_228 >> 10u;
                        v_232 = v_231 & 31u;
                        v_233 = v_228 & 1023u;
                        v_234 = v_232 == 31u;
                        if (v_234) {
                            v_235 = v_230 | 2139095040u;
                            v_236 = v_233 << 13u;
                            v_237 = v_235 | v_236;
                            v_238 = as_type<float>(v_237);
                            HalfToFloat_ret = v_238;
                            break;
                        }
                        v_239 = v_232 == 0u;
                        if (v_239) {
                            v_240 = v_233 == 0u;
                            if (v_240) {
                                v_241 = as_type<float>(v_230);
                                HalfToFloat_ret = v_241;
                                break;
                            }
                            v_242 = float(v_233);
                            v_243 = v_242 * (5.9604645e-08f);
                            v_244 = as_type<uint>(v_243);
                            v_245 = v_244 | v_230;
                            v_246 = as_type<float>(v_245);
                            HalfToFloat_ret = v_246;
                            break;
                        }
                        v_247 = v_232 + 112u;
                        v_248 = v_247 << 23u;
                        v_249 = v_230 | v_248;
                        v_250 = v_233 << 13u;
                        v_251 = v_249 | v_250;
                        v_252 = as_type<float>(v_251);
                        HalfToFloat_ret = v_252;
                        break;
                    }
                    break;
                }
                v_253 = v_207 + HalfToFloat_ret;
                y = v_253;
            } else {
                y = v_207;
            }
            v_254 = v_215 & 2u;
            v_255 = v_254 != 0u;
            if (v_255) {
                v_256 = cp.roff;
                v_257 = v_256 + v_214;
                while (true) {
                    break;
                }
                while (true) {
                    v_258 = v_257 >> 1u;
                    v_259 = v_258 * 4u;
                    v_260 = v_259 >> 2u;
                    v_261 = CR.data[v_260];
                    v_262 = v_257 & 1u;
                    v_263 = v_262 * 16u;
                    v_264 = v_263 & 31u;
                    v_265 = v_261 >> ((v_264 & 31u));
                    v_266 = v_265 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_267 = v_266 & 32768u;
                        v_268 = v_267 << 16u;
                        v_269 = v_266 >> 10u;
                        v_270 = v_269 & 31u;
                        v_271 = v_266 & 1023u;
                        v_272 = v_270 == 31u;
                        if (v_272) {
                            v_273 = v_268 | 2139095040u;
                            v_274 = v_271 << 13u;
                            v_275 = v_273 | v_274;
                            v_276 = as_type<float>(v_275);
                            HalfToFloat_ret_1 = v_276;
                            break;
                        }
                        v_277 = v_270 == 0u;
                        if (v_277) {
                            v_278 = v_271 == 0u;
                            if (v_278) {
                                v_279 = as_type<float>(v_268);
                                HalfToFloat_ret_1 = v_279;
                                break;
                            }
                            v_280 = float(v_271);
                            v_281 = v_280 * (5.9604645e-08f);
                            v_282 = as_type<uint>(v_281);
                            v_283 = v_282 | v_268;
                            v_284 = as_type<float>(v_283);
                            HalfToFloat_ret_1 = v_284;
                            break;
                        }
                        v_285 = v_270 + 112u;
                        v_286 = v_285 << 23u;
                        v_287 = v_268 | v_286;
                        v_288 = v_271 << 13u;
                        v_289 = v_287 | v_288;
                        v_290 = as_type<float>(v_289);
                        HalfToFloat_ret_1 = v_290;
                        break;
                    }
                    break;
                }
                v_291 = y + HalfToFloat_ret_1;
                y_1 = v_291;
            } else {
                y_1 = y;
            }
            v_292 = cp.act;
            v_293 = cp.p0;
            v_294 = cp.p1;
            while (true) {
                switch (v_292) {
                default:
                {
                    ApplyUnary_ret_1 = ApplyUnary_ret;
                    ApplyUnary_returned = false;
                    break;
                }
                case 1u:
                {
                    v_295 = as_type<uint>(y_1);
                    v_296 = v_295 ^ 2147483648u;
                    v_297 = as_type<float>(v_296);
                    ApplyUnary_ret_1 = v_297;
                    ApplyUnary_returned = true;
                    break;
                }
                case 2u:
                {
                    v_298 = as_type<uint>(y_1);
                    v_299 = v_298 & 2147483647u;
                    v_300 = as_type<float>(v_299);
                    ApplyUnary_ret_1 = v_300;
                    ApplyUnary_returned = true;
                    break;
                }
                case 3u:
                {
                    v_301 = sqrt(y_1);
                    ApplyUnary_ret_1 = v_301;
                    ApplyUnary_returned = true;
                    break;
                }
                case 4u:
                {
                    v_302 = 1.0f / y_1;
                    ApplyUnary_ret_1 = v_302;
                    ApplyUnary_returned = true;
                    break;
                }
                case 5u:
                {
                    v_303 = exp(y_1);
                    ApplyUnary_ret_1 = v_303;
                    ApplyUnary_returned = true;
                    break;
                }
                case 6u:
                {
                    v_304 = log(y_1);
                    ApplyUnary_ret_1 = v_304;
                    ApplyUnary_returned = true;
                    break;
                }
                case 7u:
                {
                    v_305 = abs(y_1);
                    v_306 = min(v_305, 20.0f);
                    v_307 = ((-2.0f)) * v_306;
                    v_308 = exp(v_307);
                    v_309 = 1.0f - v_308;
                    v_310 = 1.0f + v_308;
                    v_311 = v_309 / v_310;
                    v_312 = y_1 < 0.0f;
                    if (v_312) {
                        v_313 = -v_311;
                        cond_2 = v_313;
                    } else {
                        v_314 = as_type<uint>(y_1);
                        v_315 = v_314 & 2139095040u;
                        v_316 = v_315 == 2139095040u;
                        if (v_316) {
                            v_317 = v_314 & 8388607u;
                            v_318 = v_317 != 0u;
                            sc_13 = v_318;
                        } else {
                            sc_13 = v_316;
                        }
                        if (sc_13) {
                            cond_3 = y_1;
                        } else {
                            cond_3 = v_311;
                        }
                        cond_2 = cond_3;
                    }
                    ApplyUnary_ret_1 = cond_2;
                    ApplyUnary_returned = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_319 = abs(y_1);
                        v_320 = v_319 >= 3.9f;
                        if (v_320) {
                            v_321 = y_1 < 0.0f;
                            if (v_321) {
                                cond_4 = (-1.0f);
                            } else {
                                cond_4 = 1.0f;
                            }
                            ErfF_ret = cond_4;
                            break;
                        }
                        v_322 = v_319 * v_319;
                        v_323 = 2.0f * v_322;
                        t_9 = v_319;
                        s_1 = v_319;
                        n = 0u;
                        while (true) {
                            v_324 = n < 80u;
                            if (!(v_324)) {
                                s_2 = s_1;
                                break;
                            }
                            v_325 = t_9 * v_323;
                            t_10 = n;
                            v_326 = kErfInv[t_10];
                            v_327 = v_325 * v_326;
                            v_328 = s_1 + v_327;
                            v_329 = v_328 * (1e-08f);
                            v_330 = v_327 < v_329;
                            if (v_330) {
                                s_2 = v_328;
                                break;
                            }
                            v_331 = n + 1u;
                            t_9 = v_327;
                            s_1 = v_328;
                            n = v_331;
                        }
                        v_332 = -v_322;
                        v_333 = exp(v_332);
                        v_334 = 1.1283792f * v_333;
                        v_335 = v_334 * s_2;
                        v_336 = y_1 < 0.0f;
                        if (v_336) {
                            v_337 = -v_335;
                            cond_5 = v_337;
                        } else {
                            cond_5 = v_335;
                        }
                        ErfF_ret = cond_5;
                        break;
                    }
                    ApplyUnary_ret_1 = ErfF_ret;
                    ApplyUnary_returned = true;
                    break;
                }
                case 9u:
                {
                    v_338 = -y_1;
                    v_339 = exp(v_338);
                    v_340 = 1.0f + v_339;
                    v_341 = 1.0f / v_340;
                    ApplyUnary_ret_1 = v_341;
                    ApplyUnary_returned = true;
                    break;
                }
                case 10u:
                {
                    v_342 = as_type<uint>(y_1);
                    v_343 = v_342 & 2139095040u;
                    v_344 = v_343 == 2139095040u;
                    if (v_344) {
                        v_345 = v_342 & 8388607u;
                        v_346 = v_345 != 0u;
                        sc_14 = v_346;
                    } else {
                        sc_14 = v_344;
                    }
                    if (sc_14) {
                        cond_6 = y_1;
                    } else {
                        v_347 = max(y_1, 0.0f);
                        cond_6 = v_347;
                    }
                    ApplyUnary_ret_1 = cond_6;
                    ApplyUnary_returned = true;
                    break;
                }
                case 11u:
                {
                    v_348 = y_1 * 0.70710677f;
                    while (true) {
                        v_349 = abs(v_348);
                        v_350 = v_349 >= 3.9f;
                        if (v_350) {
                            v_351 = v_348 < 0.0f;
                            if (v_351) {
                                cond_7 = (-1.0f);
                            } else {
                                cond_7 = 1.0f;
                            }
                            ErfF_ret_1 = cond_7;
                            break;
                        }
                        v_352 = v_349 * v_349;
                        v_353 = 2.0f * v_352;
                        t_11 = v_349;
                        s_3 = v_349;
                        n_1 = 0u;
                        while (true) {
                            v_354 = n_1 < 80u;
                            if (!(v_354)) {
                                s_4 = s_3;
                                break;
                            }
                            v_355 = t_11 * v_353;
                            t_12 = n_1;
                            v_356 = kErfInv[t_12];
                            v_357 = v_355 * v_356;
                            v_358 = s_3 + v_357;
                            v_359 = v_358 * (1e-08f);
                            v_360 = v_357 < v_359;
                            if (v_360) {
                                s_4 = v_358;
                                break;
                            }
                            v_361 = n_1 + 1u;
                            t_11 = v_357;
                            s_3 = v_358;
                            n_1 = v_361;
                        }
                        v_362 = -v_352;
                        v_363 = exp(v_362);
                        v_364 = 1.1283792f * v_363;
                        v_365 = v_364 * s_4;
                        v_366 = v_348 < 0.0f;
                        if (v_366) {
                            v_367 = -v_365;
                            cond_8 = v_367;
                        } else {
                            cond_8 = v_365;
                        }
                        ErfF_ret_1 = cond_8;
                        break;
                    }
                    v_368 = 1.0f + ErfF_ret_1;
                    v_369 = y_1 * 0.5f;
                    v_370 = v_369 * v_368;
                    ApplyUnary_ret_1 = v_370;
                    ApplyUnary_returned = true;
                    break;
                }
                case 12u:
                {
                    v_371 = y_1 * y_1;
                    v_372 = v_371 * y_1;
                    v_373 = 0.044715f * v_372;
                    v_374 = y_1 + v_373;
                    v_375 = 0.7978846f * v_374;
                    v_376 = abs(v_375);
                    v_377 = min(v_376, 20.0f);
                    v_378 = ((-2.0f)) * v_377;
                    v_379 = exp(v_378);
                    v_380 = 1.0f - v_379;
                    v_381 = 1.0f + v_379;
                    v_382 = v_380 / v_381;
                    v_383 = v_375 < 0.0f;
                    if (v_383) {
                        v_384 = -v_382;
                        cond_9 = v_384;
                    } else {
                        v_385 = as_type<uint>(v_375);
                        v_386 = v_385 & 2139095040u;
                        v_387 = v_386 == 2139095040u;
                        if (v_387) {
                            v_388 = v_385 & 8388607u;
                            v_389 = v_388 != 0u;
                            sc_15 = v_389;
                        } else {
                            sc_15 = v_387;
                        }
                        if (sc_15) {
                            cond_10 = v_375;
                        } else {
                            cond_10 = v_382;
                        }
                        cond_9 = cond_10;
                    }
                    v_390 = 1.0f + cond_9;
                    v_391 = 0.5f * y_1;
                    v_392 = v_391 * v_390;
                    ApplyUnary_ret_1 = v_392;
                    ApplyUnary_returned = true;
                    break;
                }
                case 13u:
                {
                    v_393 = -y_1;
                    v_394 = exp(v_393);
                    v_395 = 1.0f + v_394;
                    v_396 = y_1 / v_395;
                    ApplyUnary_ret_1 = v_396;
                    ApplyUnary_returned = true;
                    break;
                }
                case 14u:
                {
                    v_397 = v_293 * y_1;
                    v_398 = v_397 + v_294;
                    v_399 = min(1.0f, v_398);
                    v_400 = max(0.0f, v_399);
                    ApplyUnary_ret_1 = v_400;
                    ApplyUnary_returned = true;
                    break;
                }
                case 15u:
                {
                    v_401 = precise::divide(y_1, 6.0f);
                    v_402 = v_401 + 0.5f;
                    v_403 = min(1.0f, v_402);
                    v_404 = max(0.0f, v_403);
                    v_405 = y_1 * v_404;
                    ApplyUnary_ret_1 = v_405;
                    ApplyUnary_returned = true;
                    break;
                }
                case 16u:
                {
                    v_406 = max(y_1, v_293);
                    v_407 = min(v_406, v_294);
                    ApplyUnary_ret_1 = v_407;
                    ApplyUnary_returned = true;
                    break;
                }
                case 17u:
                {
                    v_408 = y_1 >= 0.0f;
                    if (v_408) {
                        cond_11 = y_1;
                    } else {
                        v_409 = v_293 * y_1;
                        cond_11 = v_409;
                    }
                    ApplyUnary_ret_1 = cond_11;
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
            v_410 = cp.ooff;
            v_411 = v_410 + v_214;
            while (true) {
                while (true) {
                    v_412 = as_type<uint>(ApplyUnary_ret_2);
                    v_413 = v_412 >> 16u;
                    v_414 = v_413 & 32768u;
                    v_415 = v_412 & 2147483647u;
                    v_416 = v_415 > 2139095040u;
                    if (v_416) {
                        v_417 = v_414 | 32256u;
                        FloatToHalf_ret = v_417;
                        break;
                    }
                    v_418 = v_415 >= 1199566848u;
                    if (v_418) {
                        v_419 = v_414 | 31744u;
                        FloatToHalf_ret = v_419;
                        break;
                    }
                    v_420 = v_415 < 855638017u;
                    if (v_420) {
                        FloatToHalf_ret = v_414;
                        break;
                    }
                    v_421 = v_415 >> 23u;
                    v_422 = v_421 < 113u;
                    if (v_422) {
                        v_423 = v_415 & 8388607u;
                        v_424 = v_423 | 8388608u;
                        v_425 = 126u - v_421;
                        v_426 = v_425 & 31u;
                        v_427 = v_424 >> ((v_426 & 31u));
                        v_428 = 1u << ((v_426 & 31u));
                        v_429 = v_428 - 1u;
                        v_430 = v_424 & v_429;
                        v_431 = v_425 - 1u;
                        v_432 = v_431 & 31u;
                        v_433 = 1u << ((v_432 & 31u));
                        v_434 = v_430 > v_433;
                        if (v_434) {
                            sc_16 = v_434;
                        } else {
                            v_435 = v_430 == v_433;
                            if (v_435) {
                                v_436 = v_427 & 1u;
                                v_437 = v_436 != 0u;
                                sc_17 = v_437;
                            } else {
                                sc_17 = v_435;
                            }
                            sc_16 = sc_17;
                        }
                        if (sc_16) {
                            v_438 = v_427 + 1u;
                            q = v_438;
                        } else {
                            q = v_427;
                        }
                        v_439 = v_414 | q;
                        FloatToHalf_ret = v_439;
                        break;
                    }
                    v_440 = v_415 & 8388607u;
                    v_441 = v_421 - 112u;
                    v_442 = v_441 << 10u;
                    v_443 = v_440 >> 13u;
                    v_444 = v_442 | v_443;
                    v_445 = v_440 & 8191u;
                    v_446 = v_445 > 4096u;
                    if (v_446) {
                        sc_18 = v_446;
                    } else {
                        v_447 = v_445 == 4096u;
                        if (v_447) {
                            v_448 = v_444 & 1u;
                            v_449 = v_448 != 0u;
                            sc_19 = v_449;
                        } else {
                            sc_19 = v_447;
                        }
                        sc_18 = sc_19;
                    }
                    if (sc_18) {
                        v_450 = v_444 + 1u;
                        q_1 = v_450;
                    } else {
                        q_1 = v_444;
                    }
                    v_451 = v_414 | q_1;
                    FloatToHalf_ret = v_451;
                    break;
                }
                break;
            }
            v_452 = v_411 & 1u;
            v_453 = v_452 * 16u;
            v_454 = v_411 >> 1u;
            v_455 = v_454 * 4u;
            v_456 = v_455 >> 2u;
            v_457 = v_453 & 31u;
            v_458 = 65535u << ((v_457 & 31u));
            v_459 = ~v_458;
            v_460 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_456]), v_459, memory_order_relaxed);
            v_461 = FloatToHalf_ret & 65535u;
            v_462 = v_461 << ((v_457 & 31u));
            v_463 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_456]), v_462, memory_order_relaxed);
            ApplyUnary_ret_3 = ApplyUnary_ret_2;
        } else {
            ApplyUnary_ret_3 = ApplyUnary_ret;
        }
        v_464 = i + 1u;
        ApplyUnary_ret = ApplyUnary_ret_3;
        i = v_464;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_465 = acc01;
    for (uint i23 = 0; i23 < 2; i23++) {
        for (uint j24 = 0; j24 < 2; j24++) {
            simdgroup_store(v_465.t[i23 * 2 + j24], &(Cs[v_184]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_4 = 0.0f;
    i_1 = 0u;
    while (true) {
        v_466 = i_1 < 8u;
        if (!(v_466)) {
            break;
        }
        v_467 = i_1 * 128u;
        v_468 = t + v_467;
        v_469 = v_468 / 256u;
        v_470 = v_468 % 256u;
        v_471 = v_470 % 16u;
        v_472 = v_470 / 16u;
        v_473 = v_469 / 2u;
        v_474 = v_473 * 32u;
        v_475 = v_36 + v_474;
        v_476 = v_475 + v_471;
        v_477 = v_469 % 2u;
        v_478 = v_477 * 32u;
        v_479 = v_56 + v_478;
        v_480 = v_479 + 16u;
        v_481 = v_480 + v_472;
        v_482 = v_476 < v_38;
        if (v_482) {
            v_483 = v_481 < v_20;
            sc_20 = v_483;
        } else {
            sc_20 = v_482;
        }
        if (sc_20) {
            v_484 = v_469 * 256u;
            v_485 = v_471 * 16u;
            v_486 = v_484 + v_485;
            v_487 = v_486 + v_472;
            v_488 = Cs[v_487];
            v_489 = v_476 / v_26;
            v_490 = v_476 % v_26;
            v_491 = v_66 + v_481;
            v_492 = v_489 * v_19;
            v_493 = v_492 + v_491;
            v_494 = v_493 * v_26;
            v_495 = v_494 + v_490;
            v_496 = cp.flags;
            v_497 = v_496 & 1u;
            v_498 = v_497 != 0u;
            if (v_498) {
                v_499 = cp.boff;
                v_500 = v_499 + v_491;
                while (true) {
                    break;
                }
                while (true) {
                    v_501 = v_500 >> 1u;
                    v_502 = v_501 * 4u;
                    v_503 = v_502 >> 2u;
                    v_504 = CB.data[v_503];
                    v_505 = v_500 & 1u;
                    v_506 = v_505 * 16u;
                    v_507 = v_506 & 31u;
                    v_508 = v_504 >> ((v_507 & 31u));
                    v_509 = v_508 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_510 = v_509 & 32768u;
                        v_511 = v_510 << 16u;
                        v_512 = v_509 >> 10u;
                        v_513 = v_512 & 31u;
                        v_514 = v_509 & 1023u;
                        v_515 = v_513 == 31u;
                        if (v_515) {
                            v_516 = v_511 | 2139095040u;
                            v_517 = v_514 << 13u;
                            v_518 = v_516 | v_517;
                            v_519 = as_type<float>(v_518);
                            HalfToFloat_ret_2 = v_519;
                            break;
                        }
                        v_520 = v_513 == 0u;
                        if (v_520) {
                            v_521 = v_514 == 0u;
                            if (v_521) {
                                v_522 = as_type<float>(v_511);
                                HalfToFloat_ret_2 = v_522;
                                break;
                            }
                            v_523 = float(v_514);
                            v_524 = v_523 * (5.9604645e-08f);
                            v_525 = as_type<uint>(v_524);
                            v_526 = v_525 | v_511;
                            v_527 = as_type<float>(v_526);
                            HalfToFloat_ret_2 = v_527;
                            break;
                        }
                        v_528 = v_513 + 112u;
                        v_529 = v_528 << 23u;
                        v_530 = v_511 | v_529;
                        v_531 = v_514 << 13u;
                        v_532 = v_530 | v_531;
                        v_533 = as_type<float>(v_532);
                        HalfToFloat_ret_2 = v_533;
                        break;
                    }
                    break;
                }
                v_534 = v_488 + HalfToFloat_ret_2;
                y_2 = v_534;
            } else {
                y_2 = v_488;
            }
            v_535 = v_496 & 2u;
            v_536 = v_535 != 0u;
            if (v_536) {
                v_537 = cp.roff;
                v_538 = v_537 + v_495;
                while (true) {
                    break;
                }
                while (true) {
                    v_539 = v_538 >> 1u;
                    v_540 = v_539 * 4u;
                    v_541 = v_540 >> 2u;
                    v_542 = CR.data[v_541];
                    v_543 = v_538 & 1u;
                    v_544 = v_543 * 16u;
                    v_545 = v_544 & 31u;
                    v_546 = v_542 >> ((v_545 & 31u));
                    v_547 = v_546 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_548 = v_547 & 32768u;
                        v_549 = v_548 << 16u;
                        v_550 = v_547 >> 10u;
                        v_551 = v_550 & 31u;
                        v_552 = v_547 & 1023u;
                        v_553 = v_551 == 31u;
                        if (v_553) {
                            v_554 = v_549 | 2139095040u;
                            v_555 = v_552 << 13u;
                            v_556 = v_554 | v_555;
                            v_557 = as_type<float>(v_556);
                            HalfToFloat_ret_3 = v_557;
                            break;
                        }
                        v_558 = v_551 == 0u;
                        if (v_558) {
                            v_559 = v_552 == 0u;
                            if (v_559) {
                                v_560 = as_type<float>(v_549);
                                HalfToFloat_ret_3 = v_560;
                                break;
                            }
                            v_561 = float(v_552);
                            v_562 = v_561 * (5.9604645e-08f);
                            v_563 = as_type<uint>(v_562);
                            v_564 = v_563 | v_549;
                            v_565 = as_type<float>(v_564);
                            HalfToFloat_ret_3 = v_565;
                            break;
                        }
                        v_566 = v_551 + 112u;
                        v_567 = v_566 << 23u;
                        v_568 = v_549 | v_567;
                        v_569 = v_552 << 13u;
                        v_570 = v_568 | v_569;
                        v_571 = as_type<float>(v_570);
                        HalfToFloat_ret_3 = v_571;
                        break;
                    }
                    break;
                }
                v_572 = y_2 + HalfToFloat_ret_3;
                y_3 = v_572;
            } else {
                y_3 = y_2;
            }
            v_573 = cp.act;
            v_574 = cp.p0;
            v_575 = cp.p1;
            while (true) {
                switch (v_573) {
                default:
                {
                    ApplyUnary_ret_5 = ApplyUnary_ret_4;
                    ApplyUnary_returned_1 = false;
                    break;
                }
                case 1u:
                {
                    v_576 = as_type<uint>(y_3);
                    v_577 = v_576 ^ 2147483648u;
                    v_578 = as_type<float>(v_577);
                    ApplyUnary_ret_5 = v_578;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 2u:
                {
                    v_579 = as_type<uint>(y_3);
                    v_580 = v_579 & 2147483647u;
                    v_581 = as_type<float>(v_580);
                    ApplyUnary_ret_5 = v_581;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 3u:
                {
                    v_582 = sqrt(y_3);
                    ApplyUnary_ret_5 = v_582;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 4u:
                {
                    v_583 = 1.0f / y_3;
                    ApplyUnary_ret_5 = v_583;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 5u:
                {
                    v_584 = exp(y_3);
                    ApplyUnary_ret_5 = v_584;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 6u:
                {
                    v_585 = log(y_3);
                    ApplyUnary_ret_5 = v_585;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 7u:
                {
                    v_586 = abs(y_3);
                    v_587 = min(v_586, 20.0f);
                    v_588 = ((-2.0f)) * v_587;
                    v_589 = exp(v_588);
                    v_590 = 1.0f - v_589;
                    v_591 = 1.0f + v_589;
                    v_592 = v_590 / v_591;
                    v_593 = y_3 < 0.0f;
                    if (v_593) {
                        v_594 = -v_592;
                        cond_12 = v_594;
                    } else {
                        v_595 = as_type<uint>(y_3);
                        v_596 = v_595 & 2139095040u;
                        v_597 = v_596 == 2139095040u;
                        if (v_597) {
                            v_598 = v_595 & 8388607u;
                            v_599 = v_598 != 0u;
                            sc_21 = v_599;
                        } else {
                            sc_21 = v_597;
                        }
                        if (sc_21) {
                            cond_13 = y_3;
                        } else {
                            cond_13 = v_592;
                        }
                        cond_12 = cond_13;
                    }
                    ApplyUnary_ret_5 = cond_12;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_600 = abs(y_3);
                        v_601 = v_600 >= 3.9f;
                        if (v_601) {
                            v_602 = y_3 < 0.0f;
                            if (v_602) {
                                cond_14 = (-1.0f);
                            } else {
                                cond_14 = 1.0f;
                            }
                            ErfF_ret_2 = cond_14;
                            break;
                        }
                        v_603 = v_600 * v_600;
                        v_604 = 2.0f * v_603;
                        t_13 = v_600;
                        s_5 = v_600;
                        n_2 = 0u;
                        while (true) {
                            v_605 = n_2 < 80u;
                            if (!(v_605)) {
                                s_6 = s_5;
                                break;
                            }
                            v_606 = t_13 * v_604;
                            t_14 = n_2;
                            v_607 = kErfInv[t_14];
                            v_608 = v_606 * v_607;
                            v_609 = s_5 + v_608;
                            v_610 = v_609 * (1e-08f);
                            v_611 = v_608 < v_610;
                            if (v_611) {
                                s_6 = v_609;
                                break;
                            }
                            v_612 = n_2 + 1u;
                            t_13 = v_608;
                            s_5 = v_609;
                            n_2 = v_612;
                        }
                        v_613 = -v_603;
                        v_614 = exp(v_613);
                        v_615 = 1.1283792f * v_614;
                        v_616 = v_615 * s_6;
                        v_617 = y_3 < 0.0f;
                        if (v_617) {
                            v_618 = -v_616;
                            cond_15 = v_618;
                        } else {
                            cond_15 = v_616;
                        }
                        ErfF_ret_2 = cond_15;
                        break;
                    }
                    ApplyUnary_ret_5 = ErfF_ret_2;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 9u:
                {
                    v_619 = -y_3;
                    v_620 = exp(v_619);
                    v_621 = 1.0f + v_620;
                    v_622 = 1.0f / v_621;
                    ApplyUnary_ret_5 = v_622;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 10u:
                {
                    v_623 = as_type<uint>(y_3);
                    v_624 = v_623 & 2139095040u;
                    v_625 = v_624 == 2139095040u;
                    if (v_625) {
                        v_626 = v_623 & 8388607u;
                        v_627 = v_626 != 0u;
                        sc_22 = v_627;
                    } else {
                        sc_22 = v_625;
                    }
                    if (sc_22) {
                        cond_16 = y_3;
                    } else {
                        v_628 = max(y_3, 0.0f);
                        cond_16 = v_628;
                    }
                    ApplyUnary_ret_5 = cond_16;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 11u:
                {
                    v_629 = y_3 * 0.70710677f;
                    while (true) {
                        v_630 = abs(v_629);
                        v_631 = v_630 >= 3.9f;
                        if (v_631) {
                            v_632 = v_629 < 0.0f;
                            if (v_632) {
                                cond_17 = (-1.0f);
                            } else {
                                cond_17 = 1.0f;
                            }
                            ErfF_ret_3 = cond_17;
                            break;
                        }
                        v_633 = v_630 * v_630;
                        v_634 = 2.0f * v_633;
                        t_15 = v_630;
                        s_7 = v_630;
                        n_3 = 0u;
                        while (true) {
                            v_635 = n_3 < 80u;
                            if (!(v_635)) {
                                s_8 = s_7;
                                break;
                            }
                            v_636 = t_15 * v_634;
                            t_16 = n_3;
                            v_637 = kErfInv[t_16];
                            v_638 = v_636 * v_637;
                            v_639 = s_7 + v_638;
                            v_640 = v_639 * (1e-08f);
                            v_641 = v_638 < v_640;
                            if (v_641) {
                                s_8 = v_639;
                                break;
                            }
                            v_642 = n_3 + 1u;
                            t_15 = v_638;
                            s_7 = v_639;
                            n_3 = v_642;
                        }
                        v_643 = -v_633;
                        v_644 = exp(v_643);
                        v_645 = 1.1283792f * v_644;
                        v_646 = v_645 * s_8;
                        v_647 = v_629 < 0.0f;
                        if (v_647) {
                            v_648 = -v_646;
                            cond_18 = v_648;
                        } else {
                            cond_18 = v_646;
                        }
                        ErfF_ret_3 = cond_18;
                        break;
                    }
                    v_649 = 1.0f + ErfF_ret_3;
                    v_650 = y_3 * 0.5f;
                    v_651 = v_650 * v_649;
                    ApplyUnary_ret_5 = v_651;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 12u:
                {
                    v_652 = y_3 * y_3;
                    v_653 = v_652 * y_3;
                    v_654 = 0.044715f * v_653;
                    v_655 = y_3 + v_654;
                    v_656 = 0.7978846f * v_655;
                    v_657 = abs(v_656);
                    v_658 = min(v_657, 20.0f);
                    v_659 = ((-2.0f)) * v_658;
                    v_660 = exp(v_659);
                    v_661 = 1.0f - v_660;
                    v_662 = 1.0f + v_660;
                    v_663 = v_661 / v_662;
                    v_664 = v_656 < 0.0f;
                    if (v_664) {
                        v_665 = -v_663;
                        cond_19 = v_665;
                    } else {
                        v_666 = as_type<uint>(v_656);
                        v_667 = v_666 & 2139095040u;
                        v_668 = v_667 == 2139095040u;
                        if (v_668) {
                            v_669 = v_666 & 8388607u;
                            v_670 = v_669 != 0u;
                            sc_23 = v_670;
                        } else {
                            sc_23 = v_668;
                        }
                        if (sc_23) {
                            cond_20 = v_656;
                        } else {
                            cond_20 = v_663;
                        }
                        cond_19 = cond_20;
                    }
                    v_671 = 1.0f + cond_19;
                    v_672 = 0.5f * y_3;
                    v_673 = v_672 * v_671;
                    ApplyUnary_ret_5 = v_673;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 13u:
                {
                    v_674 = -y_3;
                    v_675 = exp(v_674);
                    v_676 = 1.0f + v_675;
                    v_677 = y_3 / v_676;
                    ApplyUnary_ret_5 = v_677;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 14u:
                {
                    v_678 = v_574 * y_3;
                    v_679 = v_678 + v_575;
                    v_680 = min(1.0f, v_679);
                    v_681 = max(0.0f, v_680);
                    ApplyUnary_ret_5 = v_681;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 15u:
                {
                    v_682 = precise::divide(y_3, 6.0f);
                    v_683 = v_682 + 0.5f;
                    v_684 = min(1.0f, v_683);
                    v_685 = max(0.0f, v_684);
                    v_686 = y_3 * v_685;
                    ApplyUnary_ret_5 = v_686;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 16u:
                {
                    v_687 = max(y_3, v_574);
                    v_688 = min(v_687, v_575);
                    ApplyUnary_ret_5 = v_688;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 17u:
                {
                    v_689 = y_3 >= 0.0f;
                    if (v_689) {
                        cond_21 = y_3;
                    } else {
                        v_690 = v_574 * y_3;
                        cond_21 = v_690;
                    }
                    ApplyUnary_ret_5 = cond_21;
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
            v_691 = cp.ooff;
            v_692 = v_691 + v_495;
            while (true) {
                while (true) {
                    v_693 = as_type<uint>(ApplyUnary_ret_6);
                    v_694 = v_693 >> 16u;
                    v_695 = v_694 & 32768u;
                    v_696 = v_693 & 2147483647u;
                    v_697 = v_696 > 2139095040u;
                    if (v_697) {
                        v_698 = v_695 | 32256u;
                        FloatToHalf_ret_1 = v_698;
                        break;
                    }
                    v_699 = v_696 >= 1199566848u;
                    if (v_699) {
                        v_700 = v_695 | 31744u;
                        FloatToHalf_ret_1 = v_700;
                        break;
                    }
                    v_701 = v_696 < 855638017u;
                    if (v_701) {
                        FloatToHalf_ret_1 = v_695;
                        break;
                    }
                    v_702 = v_696 >> 23u;
                    v_703 = v_702 < 113u;
                    if (v_703) {
                        v_704 = v_696 & 8388607u;
                        v_705 = v_704 | 8388608u;
                        v_706 = 126u - v_702;
                        v_707 = v_706 & 31u;
                        v_708 = v_705 >> ((v_707 & 31u));
                        v_709 = 1u << ((v_707 & 31u));
                        v_710 = v_709 - 1u;
                        v_711 = v_705 & v_710;
                        v_712 = v_706 - 1u;
                        v_713 = v_712 & 31u;
                        v_714 = 1u << ((v_713 & 31u));
                        v_715 = v_711 > v_714;
                        if (v_715) {
                            sc_24 = v_715;
                        } else {
                            v_716 = v_711 == v_714;
                            if (v_716) {
                                v_717 = v_708 & 1u;
                                v_718 = v_717 != 0u;
                                sc_25 = v_718;
                            } else {
                                sc_25 = v_716;
                            }
                            sc_24 = sc_25;
                        }
                        if (sc_24) {
                            v_719 = v_708 + 1u;
                            q_2 = v_719;
                        } else {
                            q_2 = v_708;
                        }
                        v_720 = v_695 | q_2;
                        FloatToHalf_ret_1 = v_720;
                        break;
                    }
                    v_721 = v_696 & 8388607u;
                    v_722 = v_702 - 112u;
                    v_723 = v_722 << 10u;
                    v_724 = v_721 >> 13u;
                    v_725 = v_723 | v_724;
                    v_726 = v_721 & 8191u;
                    v_727 = v_726 > 4096u;
                    if (v_727) {
                        sc_26 = v_727;
                    } else {
                        v_728 = v_726 == 4096u;
                        if (v_728) {
                            v_729 = v_725 & 1u;
                            v_730 = v_729 != 0u;
                            sc_27 = v_730;
                        } else {
                            sc_27 = v_728;
                        }
                        sc_26 = sc_27;
                    }
                    if (sc_26) {
                        v_731 = v_725 + 1u;
                        q_3 = v_731;
                    } else {
                        q_3 = v_725;
                    }
                    v_732 = v_695 | q_3;
                    FloatToHalf_ret_1 = v_732;
                    break;
                }
                break;
            }
            v_733 = v_692 & 1u;
            v_734 = v_733 * 16u;
            v_735 = v_692 >> 1u;
            v_736 = v_735 * 4u;
            v_737 = v_736 >> 2u;
            v_738 = v_734 & 31u;
            v_739 = 65535u << ((v_738 & 31u));
            v_740 = ~v_739;
            v_741 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_737]), v_740, memory_order_relaxed);
            v_742 = FloatToHalf_ret_1 & 65535u;
            v_743 = v_742 << ((v_738 & 31u));
            v_744 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_737]), v_743, memory_order_relaxed);
            ApplyUnary_ret_7 = ApplyUnary_ret_6;
        } else {
            ApplyUnary_ret_7 = ApplyUnary_ret_4;
        }
        v_745 = i_1 + 1u;
        ApplyUnary_ret_4 = ApplyUnary_ret_7;
        i_1 = v_745;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_746 = acc10;
    for (uint i25 = 0; i25 < 2; i25++) {
        for (uint j26 = 0; j26 < 2; j26++) {
            simdgroup_store(v_746.t[i25 * 2 + j26], &(Cs[v_184]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_8 = 0.0f;
    i_2 = 0u;
    while (true) {
        v_747 = i_2 < 8u;
        if (!(v_747)) {
            break;
        }
        v_748 = i_2 * 128u;
        v_749 = t + v_748;
        v_750 = v_749 / 256u;
        v_751 = v_749 % 256u;
        v_752 = v_751 % 16u;
        v_753 = v_751 / 16u;
        v_754 = v_750 / 2u;
        v_755 = v_754 * 32u;
        v_756 = v_36 + v_755;
        v_757 = v_756 + 16u;
        v_758 = v_757 + v_752;
        v_759 = v_750 % 2u;
        v_760 = v_759 * 32u;
        v_761 = v_56 + v_760;
        v_762 = v_761 + v_753;
        v_763 = v_758 < v_38;
        if (v_763) {
            v_764 = v_762 < v_20;
            sc_28 = v_764;
        } else {
            sc_28 = v_763;
        }
        if (sc_28) {
            v_765 = v_750 * 256u;
            v_766 = v_752 * 16u;
            v_767 = v_765 + v_766;
            v_768 = v_767 + v_753;
            v_769 = Cs[v_768];
            v_770 = v_758 / v_26;
            v_771 = v_758 % v_26;
            v_772 = v_66 + v_762;
            v_773 = v_770 * v_19;
            v_774 = v_773 + v_772;
            v_775 = v_774 * v_26;
            v_776 = v_775 + v_771;
            v_777 = cp.flags;
            v_778 = v_777 & 1u;
            v_779 = v_778 != 0u;
            if (v_779) {
                v_780 = cp.boff;
                v_781 = v_780 + v_772;
                while (true) {
                    break;
                }
                while (true) {
                    v_782 = v_781 >> 1u;
                    v_783 = v_782 * 4u;
                    v_784 = v_783 >> 2u;
                    v_785 = CB.data[v_784];
                    v_786 = v_781 & 1u;
                    v_787 = v_786 * 16u;
                    v_788 = v_787 & 31u;
                    v_789 = v_785 >> ((v_788 & 31u));
                    v_790 = v_789 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_791 = v_790 & 32768u;
                        v_792 = v_791 << 16u;
                        v_793 = v_790 >> 10u;
                        v_794 = v_793 & 31u;
                        v_795 = v_790 & 1023u;
                        v_796 = v_794 == 31u;
                        if (v_796) {
                            v_797 = v_792 | 2139095040u;
                            v_798 = v_795 << 13u;
                            v_799 = v_797 | v_798;
                            v_800 = as_type<float>(v_799);
                            HalfToFloat_ret_4 = v_800;
                            break;
                        }
                        v_801 = v_794 == 0u;
                        if (v_801) {
                            v_802 = v_795 == 0u;
                            if (v_802) {
                                v_803 = as_type<float>(v_792);
                                HalfToFloat_ret_4 = v_803;
                                break;
                            }
                            v_804 = float(v_795);
                            v_805 = v_804 * (5.9604645e-08f);
                            v_806 = as_type<uint>(v_805);
                            v_807 = v_806 | v_792;
                            v_808 = as_type<float>(v_807);
                            HalfToFloat_ret_4 = v_808;
                            break;
                        }
                        v_809 = v_794 + 112u;
                        v_810 = v_809 << 23u;
                        v_811 = v_792 | v_810;
                        v_812 = v_795 << 13u;
                        v_813 = v_811 | v_812;
                        v_814 = as_type<float>(v_813);
                        HalfToFloat_ret_4 = v_814;
                        break;
                    }
                    break;
                }
                v_815 = v_769 + HalfToFloat_ret_4;
                y_4 = v_815;
            } else {
                y_4 = v_769;
            }
            v_816 = v_777 & 2u;
            v_817 = v_816 != 0u;
            if (v_817) {
                v_818 = cp.roff;
                v_819 = v_818 + v_776;
                while (true) {
                    break;
                }
                while (true) {
                    v_820 = v_819 >> 1u;
                    v_821 = v_820 * 4u;
                    v_822 = v_821 >> 2u;
                    v_823 = CR.data[v_822];
                    v_824 = v_819 & 1u;
                    v_825 = v_824 * 16u;
                    v_826 = v_825 & 31u;
                    v_827 = v_823 >> ((v_826 & 31u));
                    v_828 = v_827 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_829 = v_828 & 32768u;
                        v_830 = v_829 << 16u;
                        v_831 = v_828 >> 10u;
                        v_832 = v_831 & 31u;
                        v_833 = v_828 & 1023u;
                        v_834 = v_832 == 31u;
                        if (v_834) {
                            v_835 = v_830 | 2139095040u;
                            v_836 = v_833 << 13u;
                            v_837 = v_835 | v_836;
                            v_838 = as_type<float>(v_837);
                            HalfToFloat_ret_5 = v_838;
                            break;
                        }
                        v_839 = v_832 == 0u;
                        if (v_839) {
                            v_840 = v_833 == 0u;
                            if (v_840) {
                                v_841 = as_type<float>(v_830);
                                HalfToFloat_ret_5 = v_841;
                                break;
                            }
                            v_842 = float(v_833);
                            v_843 = v_842 * (5.9604645e-08f);
                            v_844 = as_type<uint>(v_843);
                            v_845 = v_844 | v_830;
                            v_846 = as_type<float>(v_845);
                            HalfToFloat_ret_5 = v_846;
                            break;
                        }
                        v_847 = v_832 + 112u;
                        v_848 = v_847 << 23u;
                        v_849 = v_830 | v_848;
                        v_850 = v_833 << 13u;
                        v_851 = v_849 | v_850;
                        v_852 = as_type<float>(v_851);
                        HalfToFloat_ret_5 = v_852;
                        break;
                    }
                    break;
                }
                v_853 = y_4 + HalfToFloat_ret_5;
                y_5 = v_853;
            } else {
                y_5 = y_4;
            }
            v_854 = cp.act;
            v_855 = cp.p0;
            v_856 = cp.p1;
            while (true) {
                switch (v_854) {
                default:
                {
                    ApplyUnary_ret_9 = ApplyUnary_ret_8;
                    ApplyUnary_returned_2 = false;
                    break;
                }
                case 1u:
                {
                    v_857 = as_type<uint>(y_5);
                    v_858 = v_857 ^ 2147483648u;
                    v_859 = as_type<float>(v_858);
                    ApplyUnary_ret_9 = v_859;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 2u:
                {
                    v_860 = as_type<uint>(y_5);
                    v_861 = v_860 & 2147483647u;
                    v_862 = as_type<float>(v_861);
                    ApplyUnary_ret_9 = v_862;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 3u:
                {
                    v_863 = sqrt(y_5);
                    ApplyUnary_ret_9 = v_863;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 4u:
                {
                    v_864 = 1.0f / y_5;
                    ApplyUnary_ret_9 = v_864;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 5u:
                {
                    v_865 = exp(y_5);
                    ApplyUnary_ret_9 = v_865;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 6u:
                {
                    v_866 = log(y_5);
                    ApplyUnary_ret_9 = v_866;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 7u:
                {
                    v_867 = abs(y_5);
                    v_868 = min(v_867, 20.0f);
                    v_869 = ((-2.0f)) * v_868;
                    v_870 = exp(v_869);
                    v_871 = 1.0f - v_870;
                    v_872 = 1.0f + v_870;
                    v_873 = v_871 / v_872;
                    v_874 = y_5 < 0.0f;
                    if (v_874) {
                        v_875 = -v_873;
                        cond_22 = v_875;
                    } else {
                        v_876 = as_type<uint>(y_5);
                        v_877 = v_876 & 2139095040u;
                        v_878 = v_877 == 2139095040u;
                        if (v_878) {
                            v_879 = v_876 & 8388607u;
                            v_880 = v_879 != 0u;
                            sc_29 = v_880;
                        } else {
                            sc_29 = v_878;
                        }
                        if (sc_29) {
                            cond_23 = y_5;
                        } else {
                            cond_23 = v_873;
                        }
                        cond_22 = cond_23;
                    }
                    ApplyUnary_ret_9 = cond_22;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_881 = abs(y_5);
                        v_882 = v_881 >= 3.9f;
                        if (v_882) {
                            v_883 = y_5 < 0.0f;
                            if (v_883) {
                                cond_24 = (-1.0f);
                            } else {
                                cond_24 = 1.0f;
                            }
                            ErfF_ret_4 = cond_24;
                            break;
                        }
                        v_884 = v_881 * v_881;
                        v_885 = 2.0f * v_884;
                        t_17 = v_881;
                        s_9 = v_881;
                        n_4 = 0u;
                        while (true) {
                            v_886 = n_4 < 80u;
                            if (!(v_886)) {
                                s_10 = s_9;
                                break;
                            }
                            v_887 = t_17 * v_885;
                            t_18 = n_4;
                            v_888 = kErfInv[t_18];
                            v_889 = v_887 * v_888;
                            v_890 = s_9 + v_889;
                            v_891 = v_890 * (1e-08f);
                            v_892 = v_889 < v_891;
                            if (v_892) {
                                s_10 = v_890;
                                break;
                            }
                            v_893 = n_4 + 1u;
                            t_17 = v_889;
                            s_9 = v_890;
                            n_4 = v_893;
                        }
                        v_894 = -v_884;
                        v_895 = exp(v_894);
                        v_896 = 1.1283792f * v_895;
                        v_897 = v_896 * s_10;
                        v_898 = y_5 < 0.0f;
                        if (v_898) {
                            v_899 = -v_897;
                            cond_25 = v_899;
                        } else {
                            cond_25 = v_897;
                        }
                        ErfF_ret_4 = cond_25;
                        break;
                    }
                    ApplyUnary_ret_9 = ErfF_ret_4;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 9u:
                {
                    v_900 = -y_5;
                    v_901 = exp(v_900);
                    v_902 = 1.0f + v_901;
                    v_903 = 1.0f / v_902;
                    ApplyUnary_ret_9 = v_903;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 10u:
                {
                    v_904 = as_type<uint>(y_5);
                    v_905 = v_904 & 2139095040u;
                    v_906 = v_905 == 2139095040u;
                    if (v_906) {
                        v_907 = v_904 & 8388607u;
                        v_908 = v_907 != 0u;
                        sc_30 = v_908;
                    } else {
                        sc_30 = v_906;
                    }
                    if (sc_30) {
                        cond_26 = y_5;
                    } else {
                        v_909 = max(y_5, 0.0f);
                        cond_26 = v_909;
                    }
                    ApplyUnary_ret_9 = cond_26;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 11u:
                {
                    v_910 = y_5 * 0.70710677f;
                    while (true) {
                        v_911 = abs(v_910);
                        v_912 = v_911 >= 3.9f;
                        if (v_912) {
                            v_913 = v_910 < 0.0f;
                            if (v_913) {
                                cond_27 = (-1.0f);
                            } else {
                                cond_27 = 1.0f;
                            }
                            ErfF_ret_5 = cond_27;
                            break;
                        }
                        v_914 = v_911 * v_911;
                        v_915 = 2.0f * v_914;
                        t_19 = v_911;
                        s_11 = v_911;
                        n_5 = 0u;
                        while (true) {
                            v_916 = n_5 < 80u;
                            if (!(v_916)) {
                                s_12 = s_11;
                                break;
                            }
                            v_917 = t_19 * v_915;
                            t_20 = n_5;
                            v_918 = kErfInv[t_20];
                            v_919 = v_917 * v_918;
                            v_920 = s_11 + v_919;
                            v_921 = v_920 * (1e-08f);
                            v_922 = v_919 < v_921;
                            if (v_922) {
                                s_12 = v_920;
                                break;
                            }
                            v_923 = n_5 + 1u;
                            t_19 = v_919;
                            s_11 = v_920;
                            n_5 = v_923;
                        }
                        v_924 = -v_914;
                        v_925 = exp(v_924);
                        v_926 = 1.1283792f * v_925;
                        v_927 = v_926 * s_12;
                        v_928 = v_910 < 0.0f;
                        if (v_928) {
                            v_929 = -v_927;
                            cond_28 = v_929;
                        } else {
                            cond_28 = v_927;
                        }
                        ErfF_ret_5 = cond_28;
                        break;
                    }
                    v_930 = 1.0f + ErfF_ret_5;
                    v_931 = y_5 * 0.5f;
                    v_932 = v_931 * v_930;
                    ApplyUnary_ret_9 = v_932;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 12u:
                {
                    v_933 = y_5 * y_5;
                    v_934 = v_933 * y_5;
                    v_935 = 0.044715f * v_934;
                    v_936 = y_5 + v_935;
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
                        cond_29 = v_946;
                    } else {
                        v_947 = as_type<uint>(v_937);
                        v_948 = v_947 & 2139095040u;
                        v_949 = v_948 == 2139095040u;
                        if (v_949) {
                            v_950 = v_947 & 8388607u;
                            v_951 = v_950 != 0u;
                            sc_31 = v_951;
                        } else {
                            sc_31 = v_949;
                        }
                        if (sc_31) {
                            cond_30 = v_937;
                        } else {
                            cond_30 = v_944;
                        }
                        cond_29 = cond_30;
                    }
                    v_952 = 1.0f + cond_29;
                    v_953 = 0.5f * y_5;
                    v_954 = v_953 * v_952;
                    ApplyUnary_ret_9 = v_954;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 13u:
                {
                    v_955 = -y_5;
                    v_956 = exp(v_955);
                    v_957 = 1.0f + v_956;
                    v_958 = y_5 / v_957;
                    ApplyUnary_ret_9 = v_958;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 14u:
                {
                    v_959 = v_855 * y_5;
                    v_960 = v_959 + v_856;
                    v_961 = min(1.0f, v_960);
                    v_962 = max(0.0f, v_961);
                    ApplyUnary_ret_9 = v_962;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 15u:
                {
                    v_963 = precise::divide(y_5, 6.0f);
                    v_964 = v_963 + 0.5f;
                    v_965 = min(1.0f, v_964);
                    v_966 = max(0.0f, v_965);
                    v_967 = y_5 * v_966;
                    ApplyUnary_ret_9 = v_967;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 16u:
                {
                    v_968 = max(y_5, v_855);
                    v_969 = min(v_968, v_856);
                    ApplyUnary_ret_9 = v_969;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 17u:
                {
                    v_970 = y_5 >= 0.0f;
                    if (v_970) {
                        cond_31 = y_5;
                    } else {
                        v_971 = v_855 * y_5;
                        cond_31 = v_971;
                    }
                    ApplyUnary_ret_9 = cond_31;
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
            v_972 = cp.ooff;
            v_973 = v_972 + v_776;
            while (true) {
                while (true) {
                    v_974 = as_type<uint>(ApplyUnary_ret_10);
                    v_975 = v_974 >> 16u;
                    v_976 = v_975 & 32768u;
                    v_977 = v_974 & 2147483647u;
                    v_978 = v_977 > 2139095040u;
                    if (v_978) {
                        v_979 = v_976 | 32256u;
                        FloatToHalf_ret_2 = v_979;
                        break;
                    }
                    v_980 = v_977 >= 1199566848u;
                    if (v_980) {
                        v_981 = v_976 | 31744u;
                        FloatToHalf_ret_2 = v_981;
                        break;
                    }
                    v_982 = v_977 < 855638017u;
                    if (v_982) {
                        FloatToHalf_ret_2 = v_976;
                        break;
                    }
                    v_983 = v_977 >> 23u;
                    v_984 = v_983 < 113u;
                    if (v_984) {
                        v_985 = v_977 & 8388607u;
                        v_986 = v_985 | 8388608u;
                        v_987 = 126u - v_983;
                        v_988 = v_987 & 31u;
                        v_989 = v_986 >> ((v_988 & 31u));
                        v_990 = 1u << ((v_988 & 31u));
                        v_991 = v_990 - 1u;
                        v_992 = v_986 & v_991;
                        v_993 = v_987 - 1u;
                        v_994 = v_993 & 31u;
                        v_995 = 1u << ((v_994 & 31u));
                        v_996 = v_992 > v_995;
                        if (v_996) {
                            sc_32 = v_996;
                        } else {
                            v_997 = v_992 == v_995;
                            if (v_997) {
                                v_998 = v_989 & 1u;
                                v_999 = v_998 != 0u;
                                sc_33 = v_999;
                            } else {
                                sc_33 = v_997;
                            }
                            sc_32 = sc_33;
                        }
                        if (sc_32) {
                            v_1000 = v_989 + 1u;
                            q_4 = v_1000;
                        } else {
                            q_4 = v_989;
                        }
                        v_1001 = v_976 | q_4;
                        FloatToHalf_ret_2 = v_1001;
                        break;
                    }
                    v_1002 = v_977 & 8388607u;
                    v_1003 = v_983 - 112u;
                    v_1004 = v_1003 << 10u;
                    v_1005 = v_1002 >> 13u;
                    v_1006 = v_1004 | v_1005;
                    v_1007 = v_1002 & 8191u;
                    v_1008 = v_1007 > 4096u;
                    if (v_1008) {
                        sc_34 = v_1008;
                    } else {
                        v_1009 = v_1007 == 4096u;
                        if (v_1009) {
                            v_1010 = v_1006 & 1u;
                            v_1011 = v_1010 != 0u;
                            sc_35 = v_1011;
                        } else {
                            sc_35 = v_1009;
                        }
                        sc_34 = sc_35;
                    }
                    if (sc_34) {
                        v_1012 = v_1006 + 1u;
                        q_5 = v_1012;
                    } else {
                        q_5 = v_1006;
                    }
                    v_1013 = v_976 | q_5;
                    FloatToHalf_ret_2 = v_1013;
                    break;
                }
                break;
            }
            v_1014 = v_973 & 1u;
            v_1015 = v_1014 * 16u;
            v_1016 = v_973 >> 1u;
            v_1017 = v_1016 * 4u;
            v_1018 = v_1017 >> 2u;
            v_1019 = v_1015 & 31u;
            v_1020 = 65535u << ((v_1019 & 31u));
            v_1021 = ~v_1020;
            v_1022 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_1018]), v_1021, memory_order_relaxed);
            v_1023 = FloatToHalf_ret_2 & 65535u;
            v_1024 = v_1023 << ((v_1019 & 31u));
            v_1025 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_1018]), v_1024, memory_order_relaxed);
            ApplyUnary_ret_11 = ApplyUnary_ret_10;
        } else {
            ApplyUnary_ret_11 = ApplyUnary_ret_8;
        }
        v_1026 = i_2 + 1u;
        ApplyUnary_ret_8 = ApplyUnary_ret_11;
        i_2 = v_1026;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_1027 = acc11;
    for (uint i27 = 0; i27 < 2; i27++) {
        for (uint j28 = 0; j28 < 2; j28++) {
            simdgroup_store(v_1027.t[i27 * 2 + j28], &(Cs[v_184]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_12 = 0.0f;
    i_3 = 0u;
    while (true) {
        v_1028 = i_3 < 8u;
        if (!(v_1028)) {
            break;
        }
        v_1029 = i_3 * 128u;
        v_1030 = t + v_1029;
        v_1031 = v_1030 / 256u;
        v_1032 = v_1030 % 256u;
        v_1033 = v_1032 % 16u;
        v_1034 = v_1032 / 16u;
        v_1035 = v_1031 / 2u;
        v_1036 = v_1035 * 32u;
        v_1037 = v_36 + v_1036;
        v_1038 = v_1037 + 16u;
        v_1039 = v_1038 + v_1033;
        v_1040 = v_1031 % 2u;
        v_1041 = v_1040 * 32u;
        v_1042 = v_56 + v_1041;
        v_1043 = v_1042 + 16u;
        v_1044 = v_1043 + v_1034;
        v_1045 = v_1039 < v_38;
        if (v_1045) {
            v_1046 = v_1044 < v_20;
            sc_36 = v_1046;
        } else {
            sc_36 = v_1045;
        }
        if (sc_36) {
            v_1047 = v_1031 * 256u;
            v_1048 = v_1033 * 16u;
            v_1049 = v_1047 + v_1048;
            v_1050 = v_1049 + v_1034;
            v_1051 = Cs[v_1050];
            v_1052 = v_1039 / v_26;
            v_1053 = v_1039 % v_26;
            v_1054 = v_66 + v_1044;
            v_1055 = v_1052 * v_19;
            v_1056 = v_1055 + v_1054;
            v_1057 = v_1056 * v_26;
            v_1058 = v_1057 + v_1053;
            v_1059 = cp.flags;
            v_1060 = v_1059 & 1u;
            v_1061 = v_1060 != 0u;
            if (v_1061) {
                v_1062 = cp.boff;
                v_1063 = v_1062 + v_1054;
                while (true) {
                    break;
                }
                while (true) {
                    v_1064 = v_1063 >> 1u;
                    v_1065 = v_1064 * 4u;
                    v_1066 = v_1065 >> 2u;
                    v_1067 = CB.data[v_1066];
                    v_1068 = v_1063 & 1u;
                    v_1069 = v_1068 * 16u;
                    v_1070 = v_1069 & 31u;
                    v_1071 = v_1067 >> ((v_1070 & 31u));
                    v_1072 = v_1071 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_1073 = v_1072 & 32768u;
                        v_1074 = v_1073 << 16u;
                        v_1075 = v_1072 >> 10u;
                        v_1076 = v_1075 & 31u;
                        v_1077 = v_1072 & 1023u;
                        v_1078 = v_1076 == 31u;
                        if (v_1078) {
                            v_1079 = v_1074 | 2139095040u;
                            v_1080 = v_1077 << 13u;
                            v_1081 = v_1079 | v_1080;
                            v_1082 = as_type<float>(v_1081);
                            HalfToFloat_ret_6 = v_1082;
                            break;
                        }
                        v_1083 = v_1076 == 0u;
                        if (v_1083) {
                            v_1084 = v_1077 == 0u;
                            if (v_1084) {
                                v_1085 = as_type<float>(v_1074);
                                HalfToFloat_ret_6 = v_1085;
                                break;
                            }
                            v_1086 = float(v_1077);
                            v_1087 = v_1086 * (5.9604645e-08f);
                            v_1088 = as_type<uint>(v_1087);
                            v_1089 = v_1088 | v_1074;
                            v_1090 = as_type<float>(v_1089);
                            HalfToFloat_ret_6 = v_1090;
                            break;
                        }
                        v_1091 = v_1076 + 112u;
                        v_1092 = v_1091 << 23u;
                        v_1093 = v_1074 | v_1092;
                        v_1094 = v_1077 << 13u;
                        v_1095 = v_1093 | v_1094;
                        v_1096 = as_type<float>(v_1095);
                        HalfToFloat_ret_6 = v_1096;
                        break;
                    }
                    break;
                }
                v_1097 = v_1051 + HalfToFloat_ret_6;
                y_6 = v_1097;
            } else {
                y_6 = v_1051;
            }
            v_1098 = v_1059 & 2u;
            v_1099 = v_1098 != 0u;
            if (v_1099) {
                v_1100 = cp.roff;
                v_1101 = v_1100 + v_1058;
                while (true) {
                    break;
                }
                while (true) {
                    v_1102 = v_1101 >> 1u;
                    v_1103 = v_1102 * 4u;
                    v_1104 = v_1103 >> 2u;
                    v_1105 = CR.data[v_1104];
                    v_1106 = v_1101 & 1u;
                    v_1107 = v_1106 * 16u;
                    v_1108 = v_1107 & 31u;
                    v_1109 = v_1105 >> ((v_1108 & 31u));
                    v_1110 = v_1109 & 65535u;
                    break;
                }
                while (true) {
                    while (true) {
                        v_1111 = v_1110 & 32768u;
                        v_1112 = v_1111 << 16u;
                        v_1113 = v_1110 >> 10u;
                        v_1114 = v_1113 & 31u;
                        v_1115 = v_1110 & 1023u;
                        v_1116 = v_1114 == 31u;
                        if (v_1116) {
                            v_1117 = v_1112 | 2139095040u;
                            v_1118 = v_1115 << 13u;
                            v_1119 = v_1117 | v_1118;
                            v_1120 = as_type<float>(v_1119);
                            HalfToFloat_ret_7 = v_1120;
                            break;
                        }
                        v_1121 = v_1114 == 0u;
                        if (v_1121) {
                            v_1122 = v_1115 == 0u;
                            if (v_1122) {
                                v_1123 = as_type<float>(v_1112);
                                HalfToFloat_ret_7 = v_1123;
                                break;
                            }
                            v_1124 = float(v_1115);
                            v_1125 = v_1124 * (5.9604645e-08f);
                            v_1126 = as_type<uint>(v_1125);
                            v_1127 = v_1126 | v_1112;
                            v_1128 = as_type<float>(v_1127);
                            HalfToFloat_ret_7 = v_1128;
                            break;
                        }
                        v_1129 = v_1114 + 112u;
                        v_1130 = v_1129 << 23u;
                        v_1131 = v_1112 | v_1130;
                        v_1132 = v_1115 << 13u;
                        v_1133 = v_1131 | v_1132;
                        v_1134 = as_type<float>(v_1133);
                        HalfToFloat_ret_7 = v_1134;
                        break;
                    }
                    break;
                }
                v_1135 = y_6 + HalfToFloat_ret_7;
                y_7 = v_1135;
            } else {
                y_7 = y_6;
            }
            v_1136 = cp.act;
            v_1137 = cp.p0;
            v_1138 = cp.p1;
            while (true) {
                switch (v_1136) {
                default:
                {
                    ApplyUnary_ret_13 = ApplyUnary_ret_12;
                    ApplyUnary_returned_3 = false;
                    break;
                }
                case 1u:
                {
                    v_1139 = as_type<uint>(y_7);
                    v_1140 = v_1139 ^ 2147483648u;
                    v_1141 = as_type<float>(v_1140);
                    ApplyUnary_ret_13 = v_1141;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 2u:
                {
                    v_1142 = as_type<uint>(y_7);
                    v_1143 = v_1142 & 2147483647u;
                    v_1144 = as_type<float>(v_1143);
                    ApplyUnary_ret_13 = v_1144;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 3u:
                {
                    v_1145 = sqrt(y_7);
                    ApplyUnary_ret_13 = v_1145;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 4u:
                {
                    v_1146 = 1.0f / y_7;
                    ApplyUnary_ret_13 = v_1146;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 5u:
                {
                    v_1147 = exp(y_7);
                    ApplyUnary_ret_13 = v_1147;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 6u:
                {
                    v_1148 = log(y_7);
                    ApplyUnary_ret_13 = v_1148;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 7u:
                {
                    v_1149 = abs(y_7);
                    v_1150 = min(v_1149, 20.0f);
                    v_1151 = ((-2.0f)) * v_1150;
                    v_1152 = exp(v_1151);
                    v_1153 = 1.0f - v_1152;
                    v_1154 = 1.0f + v_1152;
                    v_1155 = v_1153 / v_1154;
                    v_1156 = y_7 < 0.0f;
                    if (v_1156) {
                        v_1157 = -v_1155;
                        cond_32 = v_1157;
                    } else {
                        v_1158 = as_type<uint>(y_7);
                        v_1159 = v_1158 & 2139095040u;
                        v_1160 = v_1159 == 2139095040u;
                        if (v_1160) {
                            v_1161 = v_1158 & 8388607u;
                            v_1162 = v_1161 != 0u;
                            sc_37 = v_1162;
                        } else {
                            sc_37 = v_1160;
                        }
                        if (sc_37) {
                            cond_33 = y_7;
                        } else {
                            cond_33 = v_1155;
                        }
                        cond_32 = cond_33;
                    }
                    ApplyUnary_ret_13 = cond_32;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 8u:
                {
                    while (true) {
                        v_1163 = abs(y_7);
                        v_1164 = v_1163 >= 3.9f;
                        if (v_1164) {
                            v_1165 = y_7 < 0.0f;
                            if (v_1165) {
                                cond_34 = (-1.0f);
                            } else {
                                cond_34 = 1.0f;
                            }
                            ErfF_ret_6 = cond_34;
                            break;
                        }
                        v_1166 = v_1163 * v_1163;
                        v_1167 = 2.0f * v_1166;
                        t_21 = v_1163;
                        s_13 = v_1163;
                        n_6 = 0u;
                        while (true) {
                            v_1168 = n_6 < 80u;
                            if (!(v_1168)) {
                                s_14 = s_13;
                                break;
                            }
                            v_1169 = t_21 * v_1167;
                            t_22 = n_6;
                            v_1170 = kErfInv[t_22];
                            v_1171 = v_1169 * v_1170;
                            v_1172 = s_13 + v_1171;
                            v_1173 = v_1172 * (1e-08f);
                            v_1174 = v_1171 < v_1173;
                            if (v_1174) {
                                s_14 = v_1172;
                                break;
                            }
                            v_1175 = n_6 + 1u;
                            t_21 = v_1171;
                            s_13 = v_1172;
                            n_6 = v_1175;
                        }
                        v_1176 = -v_1166;
                        v_1177 = exp(v_1176);
                        v_1178 = 1.1283792f * v_1177;
                        v_1179 = v_1178 * s_14;
                        v_1180 = y_7 < 0.0f;
                        if (v_1180) {
                            v_1181 = -v_1179;
                            cond_35 = v_1181;
                        } else {
                            cond_35 = v_1179;
                        }
                        ErfF_ret_6 = cond_35;
                        break;
                    }
                    ApplyUnary_ret_13 = ErfF_ret_6;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 9u:
                {
                    v_1182 = -y_7;
                    v_1183 = exp(v_1182);
                    v_1184 = 1.0f + v_1183;
                    v_1185 = 1.0f / v_1184;
                    ApplyUnary_ret_13 = v_1185;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 10u:
                {
                    v_1186 = as_type<uint>(y_7);
                    v_1187 = v_1186 & 2139095040u;
                    v_1188 = v_1187 == 2139095040u;
                    if (v_1188) {
                        v_1189 = v_1186 & 8388607u;
                        v_1190 = v_1189 != 0u;
                        sc_38 = v_1190;
                    } else {
                        sc_38 = v_1188;
                    }
                    if (sc_38) {
                        cond_36 = y_7;
                    } else {
                        v_1191 = max(y_7, 0.0f);
                        cond_36 = v_1191;
                    }
                    ApplyUnary_ret_13 = cond_36;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 11u:
                {
                    v_1192 = y_7 * 0.70710677f;
                    while (true) {
                        v_1193 = abs(v_1192);
                        v_1194 = v_1193 >= 3.9f;
                        if (v_1194) {
                            v_1195 = v_1192 < 0.0f;
                            if (v_1195) {
                                cond_37 = (-1.0f);
                            } else {
                                cond_37 = 1.0f;
                            }
                            ErfF_ret_7 = cond_37;
                            break;
                        }
                        v_1196 = v_1193 * v_1193;
                        v_1197 = 2.0f * v_1196;
                        t_23 = v_1193;
                        s_15 = v_1193;
                        n_7 = 0u;
                        while (true) {
                            v_1198 = n_7 < 80u;
                            if (!(v_1198)) {
                                s_16 = s_15;
                                break;
                            }
                            v_1199 = t_23 * v_1197;
                            t_24 = n_7;
                            v_1200 = kErfInv[t_24];
                            v_1201 = v_1199 * v_1200;
                            v_1202 = s_15 + v_1201;
                            v_1203 = v_1202 * (1e-08f);
                            v_1204 = v_1201 < v_1203;
                            if (v_1204) {
                                s_16 = v_1202;
                                break;
                            }
                            v_1205 = n_7 + 1u;
                            t_23 = v_1201;
                            s_15 = v_1202;
                            n_7 = v_1205;
                        }
                        v_1206 = -v_1196;
                        v_1207 = exp(v_1206);
                        v_1208 = 1.1283792f * v_1207;
                        v_1209 = v_1208 * s_16;
                        v_1210 = v_1192 < 0.0f;
                        if (v_1210) {
                            v_1211 = -v_1209;
                            cond_38 = v_1211;
                        } else {
                            cond_38 = v_1209;
                        }
                        ErfF_ret_7 = cond_38;
                        break;
                    }
                    v_1212 = 1.0f + ErfF_ret_7;
                    v_1213 = y_7 * 0.5f;
                    v_1214 = v_1213 * v_1212;
                    ApplyUnary_ret_13 = v_1214;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 12u:
                {
                    v_1215 = y_7 * y_7;
                    v_1216 = v_1215 * y_7;
                    v_1217 = 0.044715f * v_1216;
                    v_1218 = y_7 + v_1217;
                    v_1219 = 0.7978846f * v_1218;
                    v_1220 = abs(v_1219);
                    v_1221 = min(v_1220, 20.0f);
                    v_1222 = ((-2.0f)) * v_1221;
                    v_1223 = exp(v_1222);
                    v_1224 = 1.0f - v_1223;
                    v_1225 = 1.0f + v_1223;
                    v_1226 = v_1224 / v_1225;
                    v_1227 = v_1219 < 0.0f;
                    if (v_1227) {
                        v_1228 = -v_1226;
                        cond_39 = v_1228;
                    } else {
                        v_1229 = as_type<uint>(v_1219);
                        v_1230 = v_1229 & 2139095040u;
                        v_1231 = v_1230 == 2139095040u;
                        if (v_1231) {
                            v_1232 = v_1229 & 8388607u;
                            v_1233 = v_1232 != 0u;
                            sc_39 = v_1233;
                        } else {
                            sc_39 = v_1231;
                        }
                        if (sc_39) {
                            cond_40 = v_1219;
                        } else {
                            cond_40 = v_1226;
                        }
                        cond_39 = cond_40;
                    }
                    v_1234 = 1.0f + cond_39;
                    v_1235 = 0.5f * y_7;
                    v_1236 = v_1235 * v_1234;
                    ApplyUnary_ret_13 = v_1236;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 13u:
                {
                    v_1237 = -y_7;
                    v_1238 = exp(v_1237);
                    v_1239 = 1.0f + v_1238;
                    v_1240 = y_7 / v_1239;
                    ApplyUnary_ret_13 = v_1240;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 14u:
                {
                    v_1241 = v_1137 * y_7;
                    v_1242 = v_1241 + v_1138;
                    v_1243 = min(1.0f, v_1242);
                    v_1244 = max(0.0f, v_1243);
                    ApplyUnary_ret_13 = v_1244;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 15u:
                {
                    v_1245 = precise::divide(y_7, 6.0f);
                    v_1246 = v_1245 + 0.5f;
                    v_1247 = min(1.0f, v_1246);
                    v_1248 = max(0.0f, v_1247);
                    v_1249 = y_7 * v_1248;
                    ApplyUnary_ret_13 = v_1249;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 16u:
                {
                    v_1250 = max(y_7, v_1137);
                    v_1251 = min(v_1250, v_1138);
                    ApplyUnary_ret_13 = v_1251;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 17u:
                {
                    v_1252 = y_7 >= 0.0f;
                    if (v_1252) {
                        cond_41 = y_7;
                    } else {
                        v_1253 = v_1137 * y_7;
                        cond_41 = v_1253;
                    }
                    ApplyUnary_ret_13 = cond_41;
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
            v_1254 = cp.ooff;
            v_1255 = v_1254 + v_1058;
            while (true) {
                while (true) {
                    v_1256 = as_type<uint>(ApplyUnary_ret_14);
                    v_1257 = v_1256 >> 16u;
                    v_1258 = v_1257 & 32768u;
                    v_1259 = v_1256 & 2147483647u;
                    v_1260 = v_1259 > 2139095040u;
                    if (v_1260) {
                        v_1261 = v_1258 | 32256u;
                        FloatToHalf_ret_3 = v_1261;
                        break;
                    }
                    v_1262 = v_1259 >= 1199566848u;
                    if (v_1262) {
                        v_1263 = v_1258 | 31744u;
                        FloatToHalf_ret_3 = v_1263;
                        break;
                    }
                    v_1264 = v_1259 < 855638017u;
                    if (v_1264) {
                        FloatToHalf_ret_3 = v_1258;
                        break;
                    }
                    v_1265 = v_1259 >> 23u;
                    v_1266 = v_1265 < 113u;
                    if (v_1266) {
                        v_1267 = v_1259 & 8388607u;
                        v_1268 = v_1267 | 8388608u;
                        v_1269 = 126u - v_1265;
                        v_1270 = v_1269 & 31u;
                        v_1271 = v_1268 >> ((v_1270 & 31u));
                        v_1272 = 1u << ((v_1270 & 31u));
                        v_1273 = v_1272 - 1u;
                        v_1274 = v_1268 & v_1273;
                        v_1275 = v_1269 - 1u;
                        v_1276 = v_1275 & 31u;
                        v_1277 = 1u << ((v_1276 & 31u));
                        v_1278 = v_1274 > v_1277;
                        if (v_1278) {
                            sc_40 = v_1278;
                        } else {
                            v_1279 = v_1274 == v_1277;
                            if (v_1279) {
                                v_1280 = v_1271 & 1u;
                                v_1281 = v_1280 != 0u;
                                sc_41 = v_1281;
                            } else {
                                sc_41 = v_1279;
                            }
                            sc_40 = sc_41;
                        }
                        if (sc_40) {
                            v_1282 = v_1271 + 1u;
                            q_6 = v_1282;
                        } else {
                            q_6 = v_1271;
                        }
                        v_1283 = v_1258 | q_6;
                        FloatToHalf_ret_3 = v_1283;
                        break;
                    }
                    v_1284 = v_1259 & 8388607u;
                    v_1285 = v_1265 - 112u;
                    v_1286 = v_1285 << 10u;
                    v_1287 = v_1284 >> 13u;
                    v_1288 = v_1286 | v_1287;
                    v_1289 = v_1284 & 8191u;
                    v_1290 = v_1289 > 4096u;
                    if (v_1290) {
                        sc_42 = v_1290;
                    } else {
                        v_1291 = v_1289 == 4096u;
                        if (v_1291) {
                            v_1292 = v_1288 & 1u;
                            v_1293 = v_1292 != 0u;
                            sc_43 = v_1293;
                        } else {
                            sc_43 = v_1291;
                        }
                        sc_42 = sc_43;
                    }
                    if (sc_42) {
                        v_1294 = v_1288 + 1u;
                        q_7 = v_1294;
                    } else {
                        q_7 = v_1288;
                    }
                    v_1295 = v_1258 | q_7;
                    FloatToHalf_ret_3 = v_1295;
                    break;
                }
                break;
            }
            v_1296 = v_1255 & 1u;
            v_1297 = v_1296 * 16u;
            v_1298 = v_1255 >> 1u;
            v_1299 = v_1298 * 4u;
            v_1300 = v_1299 >> 2u;
            v_1301 = v_1297 & 31u;
            v_1302 = 65535u << ((v_1301 & 31u));
            v_1303 = ~v_1302;
            v_1304 = atomic_fetch_and_explicit((device atomic_uint*)&(CO.data[v_1300]), v_1303, memory_order_relaxed);
            v_1305 = FloatToHalf_ret_3 & 65535u;
            v_1306 = v_1305 << ((v_1301 & 31u));
            v_1307 = atomic_fetch_or_explicit((device atomic_uint*)&(CO.data[v_1300]), v_1306, memory_order_relaxed);
            ApplyUnary_ret_15 = ApplyUnary_ret_14;
        } else {
            ApplyUnary_ret_15 = ApplyUnary_ret_12;
        }
        v_1308 = i_3 + 1u;
        ApplyUnary_ret_12 = ApplyUnary_ret_15;
        i_3 = v_1308;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    return;
}

kernel void ConvTap(
    constant ConvCoopParams_mem& cp [[buffer(0)]],
    device CX_buffer_mem& CX [[buffer(1)]],
    device CW_buffer_mem& CW [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& CB [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& CR [[buffer(4)]],
    device type_RWByteAddressBuffer_mem& CO [[buffer(5)]],
    uint3 ConvTap_gid_in [[threadgroup_position_in_grid]],
    uint3 ConvTap_tid_in [[thread_position_in_threadgroup]])
{
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<half, 1280> As;
    threadgroup array<half, 1088> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 ConvTap_gid = uint3(ConvTap_gid_in);
    thread uint3 ConvTap_tid = uint3(ConvTap_tid_in);
    array<float, 80> v_1309;
    uint3 v_1310;
    uint3 v_1311;
    uint v_1312;
    v_1309 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_1309;
    v_1310 = ConvTap_gid;
    v_1311 = ConvTap_tid;
    v_1312 = v_1311.x;
    ConvCoopMain(v_1310, v_1312, kErfInv, cp, CX, CW, CB, CR, CO, As, Bs, Cs);
    return;
}

