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
    float data[1];
};
struct CW_buffer_mem {
    float data[1];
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
    array<float, 8> av;
    array<float, 8> bv;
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
    float v_88;
    float xv;
    uint t_1;
    bool v_89;
    bool sc_5;
    uint v_90;
    uint v_91;
    float v_92;
    float wv;
    uint t_2;
    uint v_93;
    uint j_1;
    bool v_94;
    uint t_3;
    float v_95;
    uint v_96;
    uint v_97;
    uint v_98;
    uint t_4;
    float v_99;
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
    float v_135;
    float xv_1;
    uint t_5;
    bool v_136;
    bool sc_11;
    uint v_137;
    uint v_138;
    uint v_139;
    float v_140;
    float wv_1;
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
    CoopMatrix_float_16x16_A v_150;
    uint v_151;
    uint v_152;
    CoopMatrix_float_16x16_A v_153;
    uint v_154;
    CoopMatrix_float_16x16_B v_155;
    uint v_156;
    CoopMatrix_float_16x16_B v_157;
    CoopMatrix_float_16x16_A v_158;
    CoopMatrix_float_16x16_B v_159;
    CoopMatrix_float_16x16_Acc v_160;
    CoopMatrix_float_16x16_Acc v_161;
    CoopMatrix_float_16x16_A v_162;
    CoopMatrix_float_16x16_B v_163;
    CoopMatrix_float_16x16_Acc v_164;
    CoopMatrix_float_16x16_Acc v_165;
    CoopMatrix_float_16x16_A v_166;
    CoopMatrix_float_16x16_B v_167;
    CoopMatrix_float_16x16_Acc v_168;
    CoopMatrix_float_16x16_Acc v_169;
    CoopMatrix_float_16x16_A v_170;
    CoopMatrix_float_16x16_B v_171;
    CoopMatrix_float_16x16_Acc v_172;
    CoopMatrix_float_16x16_Acc v_173;
    uint j_3;
    bool v_174;
    uint t_7;
    float v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint t_8;
    float v_179;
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
    float v_223;
    float v_224;
    float y;
    uint v_225;
    bool v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    float v_232;
    float v_233;
    float y_1;
    uint v_234;
    float v_235;
    float v_236;
    float ApplyUnary_ret_1;
    bool ApplyUnary_returned;
    uint v_237;
    uint v_238;
    float v_239;
    uint v_240;
    uint v_241;
    float v_242;
    float v_243;
    float v_244;
    float v_245;
    float v_246;
    float v_247;
    float v_248;
    float v_249;
    float v_250;
    float v_251;
    float v_252;
    float v_253;
    bool v_254;
    float v_255;
    float cond_2;
    uint v_256;
    uint v_257;
    bool v_258;
    uint v_259;
    bool v_260;
    bool sc_13;
    float cond_3;
    float v_261;
    bool v_262;
    bool v_263;
    float cond_4;
    float ErfF_ret;
    float v_264;
    float v_265;
    float t_9;
    float s_1;
    uint n;
    bool v_266;
    float s_2;
    float v_267;
    uint t_10;
    float v_268;
    float v_269;
    float v_270;
    float v_271;
    bool v_272;
    uint v_273;
    float v_274;
    float v_275;
    float v_276;
    float v_277;
    bool v_278;
    float v_279;
    float cond_5;
    float v_280;
    float v_281;
    float v_282;
    float v_283;
    uint v_284;
    uint v_285;
    bool v_286;
    uint v_287;
    bool v_288;
    bool sc_14;
    float cond_6;
    float v_289;
    float v_290;
    float v_291;
    bool v_292;
    bool v_293;
    float cond_7;
    float ErfF_ret_1;
    float v_294;
    float v_295;
    float t_11;
    float s_3;
    uint n_1;
    bool v_296;
    float s_4;
    float v_297;
    uint t_12;
    float v_298;
    float v_299;
    float v_300;
    float v_301;
    bool v_302;
    uint v_303;
    float v_304;
    float v_305;
    float v_306;
    float v_307;
    bool v_308;
    float v_309;
    float cond_8;
    float v_310;
    float v_311;
    float v_312;
    float v_313;
    float v_314;
    float v_315;
    float v_316;
    float v_317;
    float v_318;
    float v_319;
    float v_320;
    float v_321;
    float v_322;
    float v_323;
    float v_324;
    bool v_325;
    float v_326;
    float cond_9;
    uint v_327;
    uint v_328;
    bool v_329;
    uint v_330;
    bool v_331;
    bool sc_15;
    float cond_10;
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
    float v_342;
    float v_343;
    float v_344;
    float v_345;
    float v_346;
    float v_347;
    float v_348;
    float v_349;
    bool v_350;
    float cond_11;
    float v_351;
    float ApplyUnary_ret_2;
    uint v_352;
    uint v_353;
    uint v_354;
    uint v_355;
    uint v_356;
    float ApplyUnary_ret_3;
    uint v_357;
    CoopMatrix_float_16x16_Acc v_358;
    float ApplyUnary_ret_4;
    uint i_1;
    bool v_359;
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
    bool v_375;
    bool v_376;
    bool sc_16;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    float v_381;
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    bool v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    uint v_395;
    uint v_396;
    float v_397;
    float v_398;
    float y_2;
    uint v_399;
    bool v_400;
    uint v_401;
    uint v_402;
    uint v_403;
    uint v_404;
    uint v_405;
    float v_406;
    float v_407;
    float y_3;
    uint v_408;
    float v_409;
    float v_410;
    float ApplyUnary_ret_5;
    bool ApplyUnary_returned_1;
    uint v_411;
    uint v_412;
    float v_413;
    uint v_414;
    uint v_415;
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
    bool v_428;
    float v_429;
    float cond_12;
    uint v_430;
    uint v_431;
    bool v_432;
    uint v_433;
    bool v_434;
    bool sc_17;
    float cond_13;
    float v_435;
    bool v_436;
    bool v_437;
    float cond_14;
    float ErfF_ret_2;
    float v_438;
    float v_439;
    float t_13;
    float s_5;
    uint n_2;
    bool v_440;
    float s_6;
    float v_441;
    uint t_14;
    float v_442;
    float v_443;
    float v_444;
    float v_445;
    bool v_446;
    uint v_447;
    float v_448;
    float v_449;
    float v_450;
    float v_451;
    bool v_452;
    float v_453;
    float cond_15;
    float v_454;
    float v_455;
    float v_456;
    float v_457;
    uint v_458;
    uint v_459;
    bool v_460;
    uint v_461;
    bool v_462;
    bool sc_18;
    float cond_16;
    float v_463;
    float v_464;
    float v_465;
    bool v_466;
    bool v_467;
    float cond_17;
    float ErfF_ret_3;
    float v_468;
    float v_469;
    float t_15;
    float s_7;
    uint n_3;
    bool v_470;
    float s_8;
    float v_471;
    uint t_16;
    float v_472;
    float v_473;
    float v_474;
    float v_475;
    bool v_476;
    uint v_477;
    float v_478;
    float v_479;
    float v_480;
    float v_481;
    bool v_482;
    float v_483;
    float cond_18;
    float v_484;
    float v_485;
    float v_486;
    float v_487;
    float v_488;
    float v_489;
    float v_490;
    float v_491;
    float v_492;
    float v_493;
    float v_494;
    float v_495;
    float v_496;
    float v_497;
    float v_498;
    bool v_499;
    float v_500;
    float cond_19;
    uint v_501;
    uint v_502;
    bool v_503;
    uint v_504;
    bool v_505;
    bool sc_19;
    float cond_20;
    float v_506;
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
    float v_519;
    float v_520;
    float v_521;
    float v_522;
    float v_523;
    bool v_524;
    float cond_21;
    float v_525;
    float ApplyUnary_ret_6;
    uint v_526;
    uint v_527;
    uint v_528;
    uint v_529;
    uint v_530;
    float ApplyUnary_ret_7;
    uint v_531;
    CoopMatrix_float_16x16_Acc v_532;
    float ApplyUnary_ret_8;
    uint i_2;
    bool v_533;
    uint v_534;
    uint v_535;
    uint v_536;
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
    bool v_549;
    bool v_550;
    bool sc_20;
    uint v_551;
    uint v_552;
    uint v_553;
    uint v_554;
    float v_555;
    uint v_556;
    uint v_557;
    uint v_558;
    uint v_559;
    uint v_560;
    uint v_561;
    uint v_562;
    uint v_563;
    uint v_564;
    bool v_565;
    uint v_566;
    uint v_567;
    uint v_568;
    uint v_569;
    uint v_570;
    float v_571;
    float v_572;
    float y_4;
    uint v_573;
    bool v_574;
    uint v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    float v_580;
    float v_581;
    float y_5;
    uint v_582;
    float v_583;
    float v_584;
    float ApplyUnary_ret_9;
    bool ApplyUnary_returned_2;
    uint v_585;
    uint v_586;
    float v_587;
    uint v_588;
    uint v_589;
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
    float v_603;
    float cond_22;
    uint v_604;
    uint v_605;
    bool v_606;
    uint v_607;
    bool v_608;
    bool sc_21;
    float cond_23;
    float v_609;
    bool v_610;
    bool v_611;
    float cond_24;
    float ErfF_ret_4;
    float v_612;
    float v_613;
    float t_17;
    float s_9;
    uint n_4;
    bool v_614;
    float s_10;
    float v_615;
    uint t_18;
    float v_616;
    float v_617;
    float v_618;
    float v_619;
    bool v_620;
    uint v_621;
    float v_622;
    float v_623;
    float v_624;
    float v_625;
    bool v_626;
    float v_627;
    float cond_25;
    float v_628;
    float v_629;
    float v_630;
    float v_631;
    uint v_632;
    uint v_633;
    bool v_634;
    uint v_635;
    bool v_636;
    bool sc_22;
    float cond_26;
    float v_637;
    float v_638;
    float v_639;
    bool v_640;
    bool v_641;
    float cond_27;
    float ErfF_ret_5;
    float v_642;
    float v_643;
    float t_19;
    float s_11;
    uint n_5;
    bool v_644;
    float s_12;
    float v_645;
    uint t_20;
    float v_646;
    float v_647;
    float v_648;
    float v_649;
    bool v_650;
    uint v_651;
    float v_652;
    float v_653;
    float v_654;
    float v_655;
    bool v_656;
    float v_657;
    float cond_28;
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
    float v_671;
    float v_672;
    bool v_673;
    float v_674;
    float cond_29;
    uint v_675;
    uint v_676;
    bool v_677;
    uint v_678;
    bool v_679;
    bool sc_23;
    float cond_30;
    float v_680;
    float v_681;
    float v_682;
    float v_683;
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
    float v_696;
    float v_697;
    bool v_698;
    float cond_31;
    float v_699;
    float ApplyUnary_ret_10;
    uint v_700;
    uint v_701;
    uint v_702;
    uint v_703;
    uint v_704;
    float ApplyUnary_ret_11;
    uint v_705;
    CoopMatrix_float_16x16_Acc v_706;
    float ApplyUnary_ret_12;
    uint i_3;
    bool v_707;
    uint v_708;
    uint v_709;
    uint v_710;
    uint v_711;
    uint v_712;
    uint v_713;
    uint v_714;
    uint v_715;
    uint v_716;
    uint v_717;
    uint v_718;
    uint v_719;
    uint v_720;
    uint v_721;
    uint v_722;
    uint v_723;
    bool v_724;
    bool v_725;
    bool sc_24;
    uint v_726;
    uint v_727;
    uint v_728;
    uint v_729;
    float v_730;
    uint v_731;
    uint v_732;
    uint v_733;
    uint v_734;
    uint v_735;
    uint v_736;
    uint v_737;
    uint v_738;
    uint v_739;
    bool v_740;
    uint v_741;
    uint v_742;
    uint v_743;
    uint v_744;
    uint v_745;
    float v_746;
    float v_747;
    float y_6;
    uint v_748;
    bool v_749;
    uint v_750;
    uint v_751;
    uint v_752;
    uint v_753;
    uint v_754;
    float v_755;
    float v_756;
    float y_7;
    uint v_757;
    float v_758;
    float v_759;
    float ApplyUnary_ret_13;
    bool ApplyUnary_returned_3;
    uint v_760;
    uint v_761;
    float v_762;
    uint v_763;
    uint v_764;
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
    bool v_777;
    float v_778;
    float cond_32;
    uint v_779;
    uint v_780;
    bool v_781;
    uint v_782;
    bool v_783;
    bool sc_25;
    float cond_33;
    float v_784;
    bool v_785;
    bool v_786;
    float cond_34;
    float ErfF_ret_6;
    float v_787;
    float v_788;
    float t_21;
    float s_13;
    uint n_6;
    bool v_789;
    float s_14;
    float v_790;
    uint t_22;
    float v_791;
    float v_792;
    float v_793;
    float v_794;
    bool v_795;
    uint v_796;
    float v_797;
    float v_798;
    float v_799;
    float v_800;
    bool v_801;
    float v_802;
    float cond_35;
    float v_803;
    float v_804;
    float v_805;
    float v_806;
    uint v_807;
    uint v_808;
    bool v_809;
    uint v_810;
    bool v_811;
    bool sc_26;
    float cond_36;
    float v_812;
    float v_813;
    float v_814;
    bool v_815;
    bool v_816;
    float cond_37;
    float ErfF_ret_7;
    float v_817;
    float v_818;
    float t_23;
    float s_15;
    uint n_7;
    bool v_819;
    float s_16;
    float v_820;
    uint t_24;
    float v_821;
    float v_822;
    float v_823;
    float v_824;
    bool v_825;
    uint v_826;
    float v_827;
    float v_828;
    float v_829;
    float v_830;
    bool v_831;
    float v_832;
    float cond_38;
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
    bool v_848;
    float v_849;
    float cond_39;
    uint v_850;
    uint v_851;
    bool v_852;
    uint v_853;
    bool v_854;
    bool sc_27;
    float cond_40;
    float v_855;
    float v_856;
    float v_857;
    float v_858;
    float v_859;
    float v_860;
    float v_861;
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
    bool v_873;
    float cond_41;
    float v_874;
    float ApplyUnary_ret_14;
    uint v_875;
    uint v_876;
    uint v_877;
    uint v_878;
    uint v_879;
    float ApplyUnary_ret_15;
    uint v_880;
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
    av = array<float, 8>{};
    bv = array<float, 8>{};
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
                xv = 0.0f;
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
                wv = 0.0f;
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
                    xv_1 = 0.0f;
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
                    wv_1 = 0.0f;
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
        a0 = coopZero_CoopMatrix_float_16x16_A();
        a1 = coopZero_CoopMatrix_float_16x16_A();
        b0 = coopZero_CoopMatrix_float_16x16_B();
        b1 = coopZero_CoopMatrix_float_16x16_B();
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
                    v_220 = v_219 * 4u;
                    v_221 = v_220 >> 2u;
                    v_222 = CB.data[v_221];
                    break;
                }
                while (true) {
                    v_223 = as_type<float>(v_222);
                    break;
                }
                v_224 = v_207 + v_223;
                y = v_224;
            } else {
                y = v_207;
            }
            v_225 = v_215 & 2u;
            v_226 = v_225 != 0u;
            if (v_226) {
                v_227 = cp.roff;
                v_228 = v_227 + v_214;
                while (true) {
                    break;
                }
                while (true) {
                    v_229 = v_228 * 4u;
                    v_230 = v_229 >> 2u;
                    v_231 = CR.data[v_230];
                    break;
                }
                while (true) {
                    v_232 = as_type<float>(v_231);
                    break;
                }
                v_233 = y + v_232;
                y_1 = v_233;
            } else {
                y_1 = y;
            }
            v_234 = cp.act;
            v_235 = cp.p0;
            v_236 = cp.p1;
            while (true) {
                switch (v_234) {
                default:
                {
                    ApplyUnary_ret_1 = ApplyUnary_ret;
                    ApplyUnary_returned = false;
                    break;
                }
                case 1u:
                {
                    v_237 = as_type<uint>(y_1);
                    v_238 = v_237 ^ 2147483648u;
                    v_239 = as_type<float>(v_238);
                    ApplyUnary_ret_1 = v_239;
                    ApplyUnary_returned = true;
                    break;
                }
                case 2u:
                {
                    v_240 = as_type<uint>(y_1);
                    v_241 = v_240 & 2147483647u;
                    v_242 = as_type<float>(v_241);
                    ApplyUnary_ret_1 = v_242;
                    ApplyUnary_returned = true;
                    break;
                }
                case 3u:
                {
                    v_243 = sqrt(y_1);
                    ApplyUnary_ret_1 = v_243;
                    ApplyUnary_returned = true;
                    break;
                }
                case 4u:
                {
                    v_244 = 1.0f / y_1;
                    ApplyUnary_ret_1 = v_244;
                    ApplyUnary_returned = true;
                    break;
                }
                case 5u:
                {
                    v_245 = exp(y_1);
                    ApplyUnary_ret_1 = v_245;
                    ApplyUnary_returned = true;
                    break;
                }
                case 6u:
                {
                    v_246 = log(y_1);
                    ApplyUnary_ret_1 = v_246;
                    ApplyUnary_returned = true;
                    break;
                }
                case 7u:
                {
                    v_247 = abs(y_1);
                    v_248 = min(v_247, 20.0f);
                    v_249 = ((-2.0f)) * v_248;
                    v_250 = exp(v_249);
                    v_251 = 1.0f - v_250;
                    v_252 = 1.0f + v_250;
                    v_253 = v_251 / v_252;
                    v_254 = y_1 < 0.0f;
                    if (v_254) {
                        v_255 = -v_253;
                        cond_2 = v_255;
                    } else {
                        v_256 = as_type<uint>(y_1);
                        v_257 = v_256 & 2139095040u;
                        v_258 = v_257 == 2139095040u;
                        if (v_258) {
                            v_259 = v_256 & 8388607u;
                            v_260 = v_259 != 0u;
                            sc_13 = v_260;
                        } else {
                            sc_13 = v_258;
                        }
                        if (sc_13) {
                            cond_3 = y_1;
                        } else {
                            cond_3 = v_253;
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
                        v_261 = abs(y_1);
                        v_262 = v_261 >= 3.9f;
                        if (v_262) {
                            v_263 = y_1 < 0.0f;
                            if (v_263) {
                                cond_4 = (-1.0f);
                            } else {
                                cond_4 = 1.0f;
                            }
                            ErfF_ret = cond_4;
                            break;
                        }
                        v_264 = v_261 * v_261;
                        v_265 = 2.0f * v_264;
                        t_9 = v_261;
                        s_1 = v_261;
                        n = 0u;
                        while (true) {
                            v_266 = n < 80u;
                            if (!(v_266)) {
                                s_2 = s_1;
                                break;
                            }
                            v_267 = t_9 * v_265;
                            t_10 = n;
                            v_268 = kErfInv[t_10];
                            v_269 = v_267 * v_268;
                            v_270 = s_1 + v_269;
                            v_271 = v_270 * (1e-08f);
                            v_272 = v_269 < v_271;
                            if (v_272) {
                                s_2 = v_270;
                                break;
                            }
                            v_273 = n + 1u;
                            t_9 = v_269;
                            s_1 = v_270;
                            n = v_273;
                        }
                        v_274 = -v_264;
                        v_275 = exp(v_274);
                        v_276 = 1.1283792f * v_275;
                        v_277 = v_276 * s_2;
                        v_278 = y_1 < 0.0f;
                        if (v_278) {
                            v_279 = -v_277;
                            cond_5 = v_279;
                        } else {
                            cond_5 = v_277;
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
                    v_280 = -y_1;
                    v_281 = exp(v_280);
                    v_282 = 1.0f + v_281;
                    v_283 = 1.0f / v_282;
                    ApplyUnary_ret_1 = v_283;
                    ApplyUnary_returned = true;
                    break;
                }
                case 10u:
                {
                    v_284 = as_type<uint>(y_1);
                    v_285 = v_284 & 2139095040u;
                    v_286 = v_285 == 2139095040u;
                    if (v_286) {
                        v_287 = v_284 & 8388607u;
                        v_288 = v_287 != 0u;
                        sc_14 = v_288;
                    } else {
                        sc_14 = v_286;
                    }
                    if (sc_14) {
                        cond_6 = y_1;
                    } else {
                        v_289 = max(y_1, 0.0f);
                        cond_6 = v_289;
                    }
                    ApplyUnary_ret_1 = cond_6;
                    ApplyUnary_returned = true;
                    break;
                }
                case 11u:
                {
                    v_290 = y_1 * 0.70710677f;
                    while (true) {
                        v_291 = abs(v_290);
                        v_292 = v_291 >= 3.9f;
                        if (v_292) {
                            v_293 = v_290 < 0.0f;
                            if (v_293) {
                                cond_7 = (-1.0f);
                            } else {
                                cond_7 = 1.0f;
                            }
                            ErfF_ret_1 = cond_7;
                            break;
                        }
                        v_294 = v_291 * v_291;
                        v_295 = 2.0f * v_294;
                        t_11 = v_291;
                        s_3 = v_291;
                        n_1 = 0u;
                        while (true) {
                            v_296 = n_1 < 80u;
                            if (!(v_296)) {
                                s_4 = s_3;
                                break;
                            }
                            v_297 = t_11 * v_295;
                            t_12 = n_1;
                            v_298 = kErfInv[t_12];
                            v_299 = v_297 * v_298;
                            v_300 = s_3 + v_299;
                            v_301 = v_300 * (1e-08f);
                            v_302 = v_299 < v_301;
                            if (v_302) {
                                s_4 = v_300;
                                break;
                            }
                            v_303 = n_1 + 1u;
                            t_11 = v_299;
                            s_3 = v_300;
                            n_1 = v_303;
                        }
                        v_304 = -v_294;
                        v_305 = exp(v_304);
                        v_306 = 1.1283792f * v_305;
                        v_307 = v_306 * s_4;
                        v_308 = v_290 < 0.0f;
                        if (v_308) {
                            v_309 = -v_307;
                            cond_8 = v_309;
                        } else {
                            cond_8 = v_307;
                        }
                        ErfF_ret_1 = cond_8;
                        break;
                    }
                    v_310 = 1.0f + ErfF_ret_1;
                    v_311 = y_1 * 0.5f;
                    v_312 = v_311 * v_310;
                    ApplyUnary_ret_1 = v_312;
                    ApplyUnary_returned = true;
                    break;
                }
                case 12u:
                {
                    v_313 = y_1 * y_1;
                    v_314 = v_313 * y_1;
                    v_315 = 0.044715f * v_314;
                    v_316 = y_1 + v_315;
                    v_317 = 0.7978846f * v_316;
                    v_318 = abs(v_317);
                    v_319 = min(v_318, 20.0f);
                    v_320 = ((-2.0f)) * v_319;
                    v_321 = exp(v_320);
                    v_322 = 1.0f - v_321;
                    v_323 = 1.0f + v_321;
                    v_324 = v_322 / v_323;
                    v_325 = v_317 < 0.0f;
                    if (v_325) {
                        v_326 = -v_324;
                        cond_9 = v_326;
                    } else {
                        v_327 = as_type<uint>(v_317);
                        v_328 = v_327 & 2139095040u;
                        v_329 = v_328 == 2139095040u;
                        if (v_329) {
                            v_330 = v_327 & 8388607u;
                            v_331 = v_330 != 0u;
                            sc_15 = v_331;
                        } else {
                            sc_15 = v_329;
                        }
                        if (sc_15) {
                            cond_10 = v_317;
                        } else {
                            cond_10 = v_324;
                        }
                        cond_9 = cond_10;
                    }
                    v_332 = 1.0f + cond_9;
                    v_333 = 0.5f * y_1;
                    v_334 = v_333 * v_332;
                    ApplyUnary_ret_1 = v_334;
                    ApplyUnary_returned = true;
                    break;
                }
                case 13u:
                {
                    v_335 = -y_1;
                    v_336 = exp(v_335);
                    v_337 = 1.0f + v_336;
                    v_338 = y_1 / v_337;
                    ApplyUnary_ret_1 = v_338;
                    ApplyUnary_returned = true;
                    break;
                }
                case 14u:
                {
                    v_339 = v_235 * y_1;
                    v_340 = v_339 + v_236;
                    v_341 = min(1.0f, v_340);
                    v_342 = max(0.0f, v_341);
                    ApplyUnary_ret_1 = v_342;
                    ApplyUnary_returned = true;
                    break;
                }
                case 15u:
                {
                    v_343 = precise::divide(y_1, 6.0f);
                    v_344 = v_343 + 0.5f;
                    v_345 = min(1.0f, v_344);
                    v_346 = max(0.0f, v_345);
                    v_347 = y_1 * v_346;
                    ApplyUnary_ret_1 = v_347;
                    ApplyUnary_returned = true;
                    break;
                }
                case 16u:
                {
                    v_348 = max(y_1, v_235);
                    v_349 = min(v_348, v_236);
                    ApplyUnary_ret_1 = v_349;
                    ApplyUnary_returned = true;
                    break;
                }
                case 17u:
                {
                    v_350 = y_1 >= 0.0f;
                    if (v_350) {
                        cond_11 = y_1;
                    } else {
                        v_351 = v_235 * y_1;
                        cond_11 = v_351;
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
            v_352 = cp.ooff;
            v_353 = v_352 + v_214;
            v_354 = v_353 * 4u;
            v_355 = v_354 >> 2u;
            v_356 = as_type<uint>(ApplyUnary_ret_2);
            CO.data[v_355] = v_356;
            ApplyUnary_ret_3 = ApplyUnary_ret_2;
        } else {
            ApplyUnary_ret_3 = ApplyUnary_ret;
        }
        v_357 = i + 1u;
        ApplyUnary_ret = ApplyUnary_ret_3;
        i = v_357;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_358 = acc01;
    for (uint i23 = 0; i23 < 2; i23++) {
        for (uint j24 = 0; j24 < 2; j24++) {
            simdgroup_store(v_358.t[i23 * 2 + j24], &(Cs[v_184]) + (i23 * 8) * 16u + j24 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_4 = 0.0f;
    i_1 = 0u;
    while (true) {
        v_359 = i_1 < 8u;
        if (!(v_359)) {
            break;
        }
        v_360 = i_1 * 128u;
        v_361 = t + v_360;
        v_362 = v_361 / 256u;
        v_363 = v_361 % 256u;
        v_364 = v_363 % 16u;
        v_365 = v_363 / 16u;
        v_366 = v_362 / 2u;
        v_367 = v_366 * 32u;
        v_368 = v_36 + v_367;
        v_369 = v_368 + v_364;
        v_370 = v_362 % 2u;
        v_371 = v_370 * 32u;
        v_372 = v_56 + v_371;
        v_373 = v_372 + 16u;
        v_374 = v_373 + v_365;
        v_375 = v_369 < v_38;
        if (v_375) {
            v_376 = v_374 < v_20;
            sc_16 = v_376;
        } else {
            sc_16 = v_375;
        }
        if (sc_16) {
            v_377 = v_362 * 256u;
            v_378 = v_364 * 16u;
            v_379 = v_377 + v_378;
            v_380 = v_379 + v_365;
            v_381 = Cs[v_380];
            v_382 = v_369 / v_26;
            v_383 = v_369 % v_26;
            v_384 = v_66 + v_374;
            v_385 = v_382 * v_19;
            v_386 = v_385 + v_384;
            v_387 = v_386 * v_26;
            v_388 = v_387 + v_383;
            v_389 = cp.flags;
            v_390 = v_389 & 1u;
            v_391 = v_390 != 0u;
            if (v_391) {
                v_392 = cp.boff;
                v_393 = v_392 + v_384;
                while (true) {
                    break;
                }
                while (true) {
                    v_394 = v_393 * 4u;
                    v_395 = v_394 >> 2u;
                    v_396 = CB.data[v_395];
                    break;
                }
                while (true) {
                    v_397 = as_type<float>(v_396);
                    break;
                }
                v_398 = v_381 + v_397;
                y_2 = v_398;
            } else {
                y_2 = v_381;
            }
            v_399 = v_389 & 2u;
            v_400 = v_399 != 0u;
            if (v_400) {
                v_401 = cp.roff;
                v_402 = v_401 + v_388;
                while (true) {
                    break;
                }
                while (true) {
                    v_403 = v_402 * 4u;
                    v_404 = v_403 >> 2u;
                    v_405 = CR.data[v_404];
                    break;
                }
                while (true) {
                    v_406 = as_type<float>(v_405);
                    break;
                }
                v_407 = y_2 + v_406;
                y_3 = v_407;
            } else {
                y_3 = y_2;
            }
            v_408 = cp.act;
            v_409 = cp.p0;
            v_410 = cp.p1;
            while (true) {
                switch (v_408) {
                default:
                {
                    ApplyUnary_ret_5 = ApplyUnary_ret_4;
                    ApplyUnary_returned_1 = false;
                    break;
                }
                case 1u:
                {
                    v_411 = as_type<uint>(y_3);
                    v_412 = v_411 ^ 2147483648u;
                    v_413 = as_type<float>(v_412);
                    ApplyUnary_ret_5 = v_413;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 2u:
                {
                    v_414 = as_type<uint>(y_3);
                    v_415 = v_414 & 2147483647u;
                    v_416 = as_type<float>(v_415);
                    ApplyUnary_ret_5 = v_416;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 3u:
                {
                    v_417 = sqrt(y_3);
                    ApplyUnary_ret_5 = v_417;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 4u:
                {
                    v_418 = 1.0f / y_3;
                    ApplyUnary_ret_5 = v_418;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 5u:
                {
                    v_419 = exp(y_3);
                    ApplyUnary_ret_5 = v_419;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 6u:
                {
                    v_420 = log(y_3);
                    ApplyUnary_ret_5 = v_420;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 7u:
                {
                    v_421 = abs(y_3);
                    v_422 = min(v_421, 20.0f);
                    v_423 = ((-2.0f)) * v_422;
                    v_424 = exp(v_423);
                    v_425 = 1.0f - v_424;
                    v_426 = 1.0f + v_424;
                    v_427 = v_425 / v_426;
                    v_428 = y_3 < 0.0f;
                    if (v_428) {
                        v_429 = -v_427;
                        cond_12 = v_429;
                    } else {
                        v_430 = as_type<uint>(y_3);
                        v_431 = v_430 & 2139095040u;
                        v_432 = v_431 == 2139095040u;
                        if (v_432) {
                            v_433 = v_430 & 8388607u;
                            v_434 = v_433 != 0u;
                            sc_17 = v_434;
                        } else {
                            sc_17 = v_432;
                        }
                        if (sc_17) {
                            cond_13 = y_3;
                        } else {
                            cond_13 = v_427;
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
                        v_435 = abs(y_3);
                        v_436 = v_435 >= 3.9f;
                        if (v_436) {
                            v_437 = y_3 < 0.0f;
                            if (v_437) {
                                cond_14 = (-1.0f);
                            } else {
                                cond_14 = 1.0f;
                            }
                            ErfF_ret_2 = cond_14;
                            break;
                        }
                        v_438 = v_435 * v_435;
                        v_439 = 2.0f * v_438;
                        t_13 = v_435;
                        s_5 = v_435;
                        n_2 = 0u;
                        while (true) {
                            v_440 = n_2 < 80u;
                            if (!(v_440)) {
                                s_6 = s_5;
                                break;
                            }
                            v_441 = t_13 * v_439;
                            t_14 = n_2;
                            v_442 = kErfInv[t_14];
                            v_443 = v_441 * v_442;
                            v_444 = s_5 + v_443;
                            v_445 = v_444 * (1e-08f);
                            v_446 = v_443 < v_445;
                            if (v_446) {
                                s_6 = v_444;
                                break;
                            }
                            v_447 = n_2 + 1u;
                            t_13 = v_443;
                            s_5 = v_444;
                            n_2 = v_447;
                        }
                        v_448 = -v_438;
                        v_449 = exp(v_448);
                        v_450 = 1.1283792f * v_449;
                        v_451 = v_450 * s_6;
                        v_452 = y_3 < 0.0f;
                        if (v_452) {
                            v_453 = -v_451;
                            cond_15 = v_453;
                        } else {
                            cond_15 = v_451;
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
                    v_454 = -y_3;
                    v_455 = exp(v_454);
                    v_456 = 1.0f + v_455;
                    v_457 = 1.0f / v_456;
                    ApplyUnary_ret_5 = v_457;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 10u:
                {
                    v_458 = as_type<uint>(y_3);
                    v_459 = v_458 & 2139095040u;
                    v_460 = v_459 == 2139095040u;
                    if (v_460) {
                        v_461 = v_458 & 8388607u;
                        v_462 = v_461 != 0u;
                        sc_18 = v_462;
                    } else {
                        sc_18 = v_460;
                    }
                    if (sc_18) {
                        cond_16 = y_3;
                    } else {
                        v_463 = max(y_3, 0.0f);
                        cond_16 = v_463;
                    }
                    ApplyUnary_ret_5 = cond_16;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 11u:
                {
                    v_464 = y_3 * 0.70710677f;
                    while (true) {
                        v_465 = abs(v_464);
                        v_466 = v_465 >= 3.9f;
                        if (v_466) {
                            v_467 = v_464 < 0.0f;
                            if (v_467) {
                                cond_17 = (-1.0f);
                            } else {
                                cond_17 = 1.0f;
                            }
                            ErfF_ret_3 = cond_17;
                            break;
                        }
                        v_468 = v_465 * v_465;
                        v_469 = 2.0f * v_468;
                        t_15 = v_465;
                        s_7 = v_465;
                        n_3 = 0u;
                        while (true) {
                            v_470 = n_3 < 80u;
                            if (!(v_470)) {
                                s_8 = s_7;
                                break;
                            }
                            v_471 = t_15 * v_469;
                            t_16 = n_3;
                            v_472 = kErfInv[t_16];
                            v_473 = v_471 * v_472;
                            v_474 = s_7 + v_473;
                            v_475 = v_474 * (1e-08f);
                            v_476 = v_473 < v_475;
                            if (v_476) {
                                s_8 = v_474;
                                break;
                            }
                            v_477 = n_3 + 1u;
                            t_15 = v_473;
                            s_7 = v_474;
                            n_3 = v_477;
                        }
                        v_478 = -v_468;
                        v_479 = exp(v_478);
                        v_480 = 1.1283792f * v_479;
                        v_481 = v_480 * s_8;
                        v_482 = v_464 < 0.0f;
                        if (v_482) {
                            v_483 = -v_481;
                            cond_18 = v_483;
                        } else {
                            cond_18 = v_481;
                        }
                        ErfF_ret_3 = cond_18;
                        break;
                    }
                    v_484 = 1.0f + ErfF_ret_3;
                    v_485 = y_3 * 0.5f;
                    v_486 = v_485 * v_484;
                    ApplyUnary_ret_5 = v_486;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 12u:
                {
                    v_487 = y_3 * y_3;
                    v_488 = v_487 * y_3;
                    v_489 = 0.044715f * v_488;
                    v_490 = y_3 + v_489;
                    v_491 = 0.7978846f * v_490;
                    v_492 = abs(v_491);
                    v_493 = min(v_492, 20.0f);
                    v_494 = ((-2.0f)) * v_493;
                    v_495 = exp(v_494);
                    v_496 = 1.0f - v_495;
                    v_497 = 1.0f + v_495;
                    v_498 = v_496 / v_497;
                    v_499 = v_491 < 0.0f;
                    if (v_499) {
                        v_500 = -v_498;
                        cond_19 = v_500;
                    } else {
                        v_501 = as_type<uint>(v_491);
                        v_502 = v_501 & 2139095040u;
                        v_503 = v_502 == 2139095040u;
                        if (v_503) {
                            v_504 = v_501 & 8388607u;
                            v_505 = v_504 != 0u;
                            sc_19 = v_505;
                        } else {
                            sc_19 = v_503;
                        }
                        if (sc_19) {
                            cond_20 = v_491;
                        } else {
                            cond_20 = v_498;
                        }
                        cond_19 = cond_20;
                    }
                    v_506 = 1.0f + cond_19;
                    v_507 = 0.5f * y_3;
                    v_508 = v_507 * v_506;
                    ApplyUnary_ret_5 = v_508;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 13u:
                {
                    v_509 = -y_3;
                    v_510 = exp(v_509);
                    v_511 = 1.0f + v_510;
                    v_512 = y_3 / v_511;
                    ApplyUnary_ret_5 = v_512;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 14u:
                {
                    v_513 = v_409 * y_3;
                    v_514 = v_513 + v_410;
                    v_515 = min(1.0f, v_514);
                    v_516 = max(0.0f, v_515);
                    ApplyUnary_ret_5 = v_516;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 15u:
                {
                    v_517 = precise::divide(y_3, 6.0f);
                    v_518 = v_517 + 0.5f;
                    v_519 = min(1.0f, v_518);
                    v_520 = max(0.0f, v_519);
                    v_521 = y_3 * v_520;
                    ApplyUnary_ret_5 = v_521;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 16u:
                {
                    v_522 = max(y_3, v_409);
                    v_523 = min(v_522, v_410);
                    ApplyUnary_ret_5 = v_523;
                    ApplyUnary_returned_1 = true;
                    break;
                }
                case 17u:
                {
                    v_524 = y_3 >= 0.0f;
                    if (v_524) {
                        cond_21 = y_3;
                    } else {
                        v_525 = v_409 * y_3;
                        cond_21 = v_525;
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
            v_526 = cp.ooff;
            v_527 = v_526 + v_388;
            v_528 = v_527 * 4u;
            v_529 = v_528 >> 2u;
            v_530 = as_type<uint>(ApplyUnary_ret_6);
            CO.data[v_529] = v_530;
            ApplyUnary_ret_7 = ApplyUnary_ret_6;
        } else {
            ApplyUnary_ret_7 = ApplyUnary_ret_4;
        }
        v_531 = i_1 + 1u;
        ApplyUnary_ret_4 = ApplyUnary_ret_7;
        i_1 = v_531;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_532 = acc10;
    for (uint i25 = 0; i25 < 2; i25++) {
        for (uint j26 = 0; j26 < 2; j26++) {
            simdgroup_store(v_532.t[i25 * 2 + j26], &(Cs[v_184]) + (i25 * 8) * 16u + j26 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_8 = 0.0f;
    i_2 = 0u;
    while (true) {
        v_533 = i_2 < 8u;
        if (!(v_533)) {
            break;
        }
        v_534 = i_2 * 128u;
        v_535 = t + v_534;
        v_536 = v_535 / 256u;
        v_537 = v_535 % 256u;
        v_538 = v_537 % 16u;
        v_539 = v_537 / 16u;
        v_540 = v_536 / 2u;
        v_541 = v_540 * 32u;
        v_542 = v_36 + v_541;
        v_543 = v_542 + 16u;
        v_544 = v_543 + v_538;
        v_545 = v_536 % 2u;
        v_546 = v_545 * 32u;
        v_547 = v_56 + v_546;
        v_548 = v_547 + v_539;
        v_549 = v_544 < v_38;
        if (v_549) {
            v_550 = v_548 < v_20;
            sc_20 = v_550;
        } else {
            sc_20 = v_549;
        }
        if (sc_20) {
            v_551 = v_536 * 256u;
            v_552 = v_538 * 16u;
            v_553 = v_551 + v_552;
            v_554 = v_553 + v_539;
            v_555 = Cs[v_554];
            v_556 = v_544 / v_26;
            v_557 = v_544 % v_26;
            v_558 = v_66 + v_548;
            v_559 = v_556 * v_19;
            v_560 = v_559 + v_558;
            v_561 = v_560 * v_26;
            v_562 = v_561 + v_557;
            v_563 = cp.flags;
            v_564 = v_563 & 1u;
            v_565 = v_564 != 0u;
            if (v_565) {
                v_566 = cp.boff;
                v_567 = v_566 + v_558;
                while (true) {
                    break;
                }
                while (true) {
                    v_568 = v_567 * 4u;
                    v_569 = v_568 >> 2u;
                    v_570 = CB.data[v_569];
                    break;
                }
                while (true) {
                    v_571 = as_type<float>(v_570);
                    break;
                }
                v_572 = v_555 + v_571;
                y_4 = v_572;
            } else {
                y_4 = v_555;
            }
            v_573 = v_563 & 2u;
            v_574 = v_573 != 0u;
            if (v_574) {
                v_575 = cp.roff;
                v_576 = v_575 + v_562;
                while (true) {
                    break;
                }
                while (true) {
                    v_577 = v_576 * 4u;
                    v_578 = v_577 >> 2u;
                    v_579 = CR.data[v_578];
                    break;
                }
                while (true) {
                    v_580 = as_type<float>(v_579);
                    break;
                }
                v_581 = y_4 + v_580;
                y_5 = v_581;
            } else {
                y_5 = y_4;
            }
            v_582 = cp.act;
            v_583 = cp.p0;
            v_584 = cp.p1;
            while (true) {
                switch (v_582) {
                default:
                {
                    ApplyUnary_ret_9 = ApplyUnary_ret_8;
                    ApplyUnary_returned_2 = false;
                    break;
                }
                case 1u:
                {
                    v_585 = as_type<uint>(y_5);
                    v_586 = v_585 ^ 2147483648u;
                    v_587 = as_type<float>(v_586);
                    ApplyUnary_ret_9 = v_587;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 2u:
                {
                    v_588 = as_type<uint>(y_5);
                    v_589 = v_588 & 2147483647u;
                    v_590 = as_type<float>(v_589);
                    ApplyUnary_ret_9 = v_590;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 3u:
                {
                    v_591 = sqrt(y_5);
                    ApplyUnary_ret_9 = v_591;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 4u:
                {
                    v_592 = 1.0f / y_5;
                    ApplyUnary_ret_9 = v_592;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 5u:
                {
                    v_593 = exp(y_5);
                    ApplyUnary_ret_9 = v_593;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 6u:
                {
                    v_594 = log(y_5);
                    ApplyUnary_ret_9 = v_594;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 7u:
                {
                    v_595 = abs(y_5);
                    v_596 = min(v_595, 20.0f);
                    v_597 = ((-2.0f)) * v_596;
                    v_598 = exp(v_597);
                    v_599 = 1.0f - v_598;
                    v_600 = 1.0f + v_598;
                    v_601 = v_599 / v_600;
                    v_602 = y_5 < 0.0f;
                    if (v_602) {
                        v_603 = -v_601;
                        cond_22 = v_603;
                    } else {
                        v_604 = as_type<uint>(y_5);
                        v_605 = v_604 & 2139095040u;
                        v_606 = v_605 == 2139095040u;
                        if (v_606) {
                            v_607 = v_604 & 8388607u;
                            v_608 = v_607 != 0u;
                            sc_21 = v_608;
                        } else {
                            sc_21 = v_606;
                        }
                        if (sc_21) {
                            cond_23 = y_5;
                        } else {
                            cond_23 = v_601;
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
                        v_609 = abs(y_5);
                        v_610 = v_609 >= 3.9f;
                        if (v_610) {
                            v_611 = y_5 < 0.0f;
                            if (v_611) {
                                cond_24 = (-1.0f);
                            } else {
                                cond_24 = 1.0f;
                            }
                            ErfF_ret_4 = cond_24;
                            break;
                        }
                        v_612 = v_609 * v_609;
                        v_613 = 2.0f * v_612;
                        t_17 = v_609;
                        s_9 = v_609;
                        n_4 = 0u;
                        while (true) {
                            v_614 = n_4 < 80u;
                            if (!(v_614)) {
                                s_10 = s_9;
                                break;
                            }
                            v_615 = t_17 * v_613;
                            t_18 = n_4;
                            v_616 = kErfInv[t_18];
                            v_617 = v_615 * v_616;
                            v_618 = s_9 + v_617;
                            v_619 = v_618 * (1e-08f);
                            v_620 = v_617 < v_619;
                            if (v_620) {
                                s_10 = v_618;
                                break;
                            }
                            v_621 = n_4 + 1u;
                            t_17 = v_617;
                            s_9 = v_618;
                            n_4 = v_621;
                        }
                        v_622 = -v_612;
                        v_623 = exp(v_622);
                        v_624 = 1.1283792f * v_623;
                        v_625 = v_624 * s_10;
                        v_626 = y_5 < 0.0f;
                        if (v_626) {
                            v_627 = -v_625;
                            cond_25 = v_627;
                        } else {
                            cond_25 = v_625;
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
                    v_628 = -y_5;
                    v_629 = exp(v_628);
                    v_630 = 1.0f + v_629;
                    v_631 = 1.0f / v_630;
                    ApplyUnary_ret_9 = v_631;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 10u:
                {
                    v_632 = as_type<uint>(y_5);
                    v_633 = v_632 & 2139095040u;
                    v_634 = v_633 == 2139095040u;
                    if (v_634) {
                        v_635 = v_632 & 8388607u;
                        v_636 = v_635 != 0u;
                        sc_22 = v_636;
                    } else {
                        sc_22 = v_634;
                    }
                    if (sc_22) {
                        cond_26 = y_5;
                    } else {
                        v_637 = max(y_5, 0.0f);
                        cond_26 = v_637;
                    }
                    ApplyUnary_ret_9 = cond_26;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 11u:
                {
                    v_638 = y_5 * 0.70710677f;
                    while (true) {
                        v_639 = abs(v_638);
                        v_640 = v_639 >= 3.9f;
                        if (v_640) {
                            v_641 = v_638 < 0.0f;
                            if (v_641) {
                                cond_27 = (-1.0f);
                            } else {
                                cond_27 = 1.0f;
                            }
                            ErfF_ret_5 = cond_27;
                            break;
                        }
                        v_642 = v_639 * v_639;
                        v_643 = 2.0f * v_642;
                        t_19 = v_639;
                        s_11 = v_639;
                        n_5 = 0u;
                        while (true) {
                            v_644 = n_5 < 80u;
                            if (!(v_644)) {
                                s_12 = s_11;
                                break;
                            }
                            v_645 = t_19 * v_643;
                            t_20 = n_5;
                            v_646 = kErfInv[t_20];
                            v_647 = v_645 * v_646;
                            v_648 = s_11 + v_647;
                            v_649 = v_648 * (1e-08f);
                            v_650 = v_647 < v_649;
                            if (v_650) {
                                s_12 = v_648;
                                break;
                            }
                            v_651 = n_5 + 1u;
                            t_19 = v_647;
                            s_11 = v_648;
                            n_5 = v_651;
                        }
                        v_652 = -v_642;
                        v_653 = exp(v_652);
                        v_654 = 1.1283792f * v_653;
                        v_655 = v_654 * s_12;
                        v_656 = v_638 < 0.0f;
                        if (v_656) {
                            v_657 = -v_655;
                            cond_28 = v_657;
                        } else {
                            cond_28 = v_655;
                        }
                        ErfF_ret_5 = cond_28;
                        break;
                    }
                    v_658 = 1.0f + ErfF_ret_5;
                    v_659 = y_5 * 0.5f;
                    v_660 = v_659 * v_658;
                    ApplyUnary_ret_9 = v_660;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 12u:
                {
                    v_661 = y_5 * y_5;
                    v_662 = v_661 * y_5;
                    v_663 = 0.044715f * v_662;
                    v_664 = y_5 + v_663;
                    v_665 = 0.7978846f * v_664;
                    v_666 = abs(v_665);
                    v_667 = min(v_666, 20.0f);
                    v_668 = ((-2.0f)) * v_667;
                    v_669 = exp(v_668);
                    v_670 = 1.0f - v_669;
                    v_671 = 1.0f + v_669;
                    v_672 = v_670 / v_671;
                    v_673 = v_665 < 0.0f;
                    if (v_673) {
                        v_674 = -v_672;
                        cond_29 = v_674;
                    } else {
                        v_675 = as_type<uint>(v_665);
                        v_676 = v_675 & 2139095040u;
                        v_677 = v_676 == 2139095040u;
                        if (v_677) {
                            v_678 = v_675 & 8388607u;
                            v_679 = v_678 != 0u;
                            sc_23 = v_679;
                        } else {
                            sc_23 = v_677;
                        }
                        if (sc_23) {
                            cond_30 = v_665;
                        } else {
                            cond_30 = v_672;
                        }
                        cond_29 = cond_30;
                    }
                    v_680 = 1.0f + cond_29;
                    v_681 = 0.5f * y_5;
                    v_682 = v_681 * v_680;
                    ApplyUnary_ret_9 = v_682;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 13u:
                {
                    v_683 = -y_5;
                    v_684 = exp(v_683);
                    v_685 = 1.0f + v_684;
                    v_686 = y_5 / v_685;
                    ApplyUnary_ret_9 = v_686;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 14u:
                {
                    v_687 = v_583 * y_5;
                    v_688 = v_687 + v_584;
                    v_689 = min(1.0f, v_688);
                    v_690 = max(0.0f, v_689);
                    ApplyUnary_ret_9 = v_690;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 15u:
                {
                    v_691 = precise::divide(y_5, 6.0f);
                    v_692 = v_691 + 0.5f;
                    v_693 = min(1.0f, v_692);
                    v_694 = max(0.0f, v_693);
                    v_695 = y_5 * v_694;
                    ApplyUnary_ret_9 = v_695;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 16u:
                {
                    v_696 = max(y_5, v_583);
                    v_697 = min(v_696, v_584);
                    ApplyUnary_ret_9 = v_697;
                    ApplyUnary_returned_2 = true;
                    break;
                }
                case 17u:
                {
                    v_698 = y_5 >= 0.0f;
                    if (v_698) {
                        cond_31 = y_5;
                    } else {
                        v_699 = v_583 * y_5;
                        cond_31 = v_699;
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
            v_700 = cp.ooff;
            v_701 = v_700 + v_562;
            v_702 = v_701 * 4u;
            v_703 = v_702 >> 2u;
            v_704 = as_type<uint>(ApplyUnary_ret_10);
            CO.data[v_703] = v_704;
            ApplyUnary_ret_11 = ApplyUnary_ret_10;
        } else {
            ApplyUnary_ret_11 = ApplyUnary_ret_8;
        }
        v_705 = i_2 + 1u;
        ApplyUnary_ret_8 = ApplyUnary_ret_11;
        i_2 = v_705;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    v_706 = acc11;
    for (uint i27 = 0; i27 < 2; i27++) {
        for (uint j28 = 0; j28 < 2; j28++) {
            simdgroup_store(v_706.t[i27 * 2 + j28], &(Cs[v_184]) + (i27 * 8) * 16u + j28 * 8, ulong(16u));
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    ApplyUnary_ret_12 = 0.0f;
    i_3 = 0u;
    while (true) {
        v_707 = i_3 < 8u;
        if (!(v_707)) {
            break;
        }
        v_708 = i_3 * 128u;
        v_709 = t + v_708;
        v_710 = v_709 / 256u;
        v_711 = v_709 % 256u;
        v_712 = v_711 % 16u;
        v_713 = v_711 / 16u;
        v_714 = v_710 / 2u;
        v_715 = v_714 * 32u;
        v_716 = v_36 + v_715;
        v_717 = v_716 + 16u;
        v_718 = v_717 + v_712;
        v_719 = v_710 % 2u;
        v_720 = v_719 * 32u;
        v_721 = v_56 + v_720;
        v_722 = v_721 + 16u;
        v_723 = v_722 + v_713;
        v_724 = v_718 < v_38;
        if (v_724) {
            v_725 = v_723 < v_20;
            sc_24 = v_725;
        } else {
            sc_24 = v_724;
        }
        if (sc_24) {
            v_726 = v_710 * 256u;
            v_727 = v_712 * 16u;
            v_728 = v_726 + v_727;
            v_729 = v_728 + v_713;
            v_730 = Cs[v_729];
            v_731 = v_718 / v_26;
            v_732 = v_718 % v_26;
            v_733 = v_66 + v_723;
            v_734 = v_731 * v_19;
            v_735 = v_734 + v_733;
            v_736 = v_735 * v_26;
            v_737 = v_736 + v_732;
            v_738 = cp.flags;
            v_739 = v_738 & 1u;
            v_740 = v_739 != 0u;
            if (v_740) {
                v_741 = cp.boff;
                v_742 = v_741 + v_733;
                while (true) {
                    break;
                }
                while (true) {
                    v_743 = v_742 * 4u;
                    v_744 = v_743 >> 2u;
                    v_745 = CB.data[v_744];
                    break;
                }
                while (true) {
                    v_746 = as_type<float>(v_745);
                    break;
                }
                v_747 = v_730 + v_746;
                y_6 = v_747;
            } else {
                y_6 = v_730;
            }
            v_748 = v_738 & 2u;
            v_749 = v_748 != 0u;
            if (v_749) {
                v_750 = cp.roff;
                v_751 = v_750 + v_737;
                while (true) {
                    break;
                }
                while (true) {
                    v_752 = v_751 * 4u;
                    v_753 = v_752 >> 2u;
                    v_754 = CR.data[v_753];
                    break;
                }
                while (true) {
                    v_755 = as_type<float>(v_754);
                    break;
                }
                v_756 = y_6 + v_755;
                y_7 = v_756;
            } else {
                y_7 = y_6;
            }
            v_757 = cp.act;
            v_758 = cp.p0;
            v_759 = cp.p1;
            while (true) {
                switch (v_757) {
                default:
                {
                    ApplyUnary_ret_13 = ApplyUnary_ret_12;
                    ApplyUnary_returned_3 = false;
                    break;
                }
                case 1u:
                {
                    v_760 = as_type<uint>(y_7);
                    v_761 = v_760 ^ 2147483648u;
                    v_762 = as_type<float>(v_761);
                    ApplyUnary_ret_13 = v_762;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 2u:
                {
                    v_763 = as_type<uint>(y_7);
                    v_764 = v_763 & 2147483647u;
                    v_765 = as_type<float>(v_764);
                    ApplyUnary_ret_13 = v_765;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 3u:
                {
                    v_766 = sqrt(y_7);
                    ApplyUnary_ret_13 = v_766;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 4u:
                {
                    v_767 = 1.0f / y_7;
                    ApplyUnary_ret_13 = v_767;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 5u:
                {
                    v_768 = exp(y_7);
                    ApplyUnary_ret_13 = v_768;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 6u:
                {
                    v_769 = log(y_7);
                    ApplyUnary_ret_13 = v_769;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 7u:
                {
                    v_770 = abs(y_7);
                    v_771 = min(v_770, 20.0f);
                    v_772 = ((-2.0f)) * v_771;
                    v_773 = exp(v_772);
                    v_774 = 1.0f - v_773;
                    v_775 = 1.0f + v_773;
                    v_776 = v_774 / v_775;
                    v_777 = y_7 < 0.0f;
                    if (v_777) {
                        v_778 = -v_776;
                        cond_32 = v_778;
                    } else {
                        v_779 = as_type<uint>(y_7);
                        v_780 = v_779 & 2139095040u;
                        v_781 = v_780 == 2139095040u;
                        if (v_781) {
                            v_782 = v_779 & 8388607u;
                            v_783 = v_782 != 0u;
                            sc_25 = v_783;
                        } else {
                            sc_25 = v_781;
                        }
                        if (sc_25) {
                            cond_33 = y_7;
                        } else {
                            cond_33 = v_776;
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
                        v_784 = abs(y_7);
                        v_785 = v_784 >= 3.9f;
                        if (v_785) {
                            v_786 = y_7 < 0.0f;
                            if (v_786) {
                                cond_34 = (-1.0f);
                            } else {
                                cond_34 = 1.0f;
                            }
                            ErfF_ret_6 = cond_34;
                            break;
                        }
                        v_787 = v_784 * v_784;
                        v_788 = 2.0f * v_787;
                        t_21 = v_784;
                        s_13 = v_784;
                        n_6 = 0u;
                        while (true) {
                            v_789 = n_6 < 80u;
                            if (!(v_789)) {
                                s_14 = s_13;
                                break;
                            }
                            v_790 = t_21 * v_788;
                            t_22 = n_6;
                            v_791 = kErfInv[t_22];
                            v_792 = v_790 * v_791;
                            v_793 = s_13 + v_792;
                            v_794 = v_793 * (1e-08f);
                            v_795 = v_792 < v_794;
                            if (v_795) {
                                s_14 = v_793;
                                break;
                            }
                            v_796 = n_6 + 1u;
                            t_21 = v_792;
                            s_13 = v_793;
                            n_6 = v_796;
                        }
                        v_797 = -v_787;
                        v_798 = exp(v_797);
                        v_799 = 1.1283792f * v_798;
                        v_800 = v_799 * s_14;
                        v_801 = y_7 < 0.0f;
                        if (v_801) {
                            v_802 = -v_800;
                            cond_35 = v_802;
                        } else {
                            cond_35 = v_800;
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
                    v_803 = -y_7;
                    v_804 = exp(v_803);
                    v_805 = 1.0f + v_804;
                    v_806 = 1.0f / v_805;
                    ApplyUnary_ret_13 = v_806;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 10u:
                {
                    v_807 = as_type<uint>(y_7);
                    v_808 = v_807 & 2139095040u;
                    v_809 = v_808 == 2139095040u;
                    if (v_809) {
                        v_810 = v_807 & 8388607u;
                        v_811 = v_810 != 0u;
                        sc_26 = v_811;
                    } else {
                        sc_26 = v_809;
                    }
                    if (sc_26) {
                        cond_36 = y_7;
                    } else {
                        v_812 = max(y_7, 0.0f);
                        cond_36 = v_812;
                    }
                    ApplyUnary_ret_13 = cond_36;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 11u:
                {
                    v_813 = y_7 * 0.70710677f;
                    while (true) {
                        v_814 = abs(v_813);
                        v_815 = v_814 >= 3.9f;
                        if (v_815) {
                            v_816 = v_813 < 0.0f;
                            if (v_816) {
                                cond_37 = (-1.0f);
                            } else {
                                cond_37 = 1.0f;
                            }
                            ErfF_ret_7 = cond_37;
                            break;
                        }
                        v_817 = v_814 * v_814;
                        v_818 = 2.0f * v_817;
                        t_23 = v_814;
                        s_15 = v_814;
                        n_7 = 0u;
                        while (true) {
                            v_819 = n_7 < 80u;
                            if (!(v_819)) {
                                s_16 = s_15;
                                break;
                            }
                            v_820 = t_23 * v_818;
                            t_24 = n_7;
                            v_821 = kErfInv[t_24];
                            v_822 = v_820 * v_821;
                            v_823 = s_15 + v_822;
                            v_824 = v_823 * (1e-08f);
                            v_825 = v_822 < v_824;
                            if (v_825) {
                                s_16 = v_823;
                                break;
                            }
                            v_826 = n_7 + 1u;
                            t_23 = v_822;
                            s_15 = v_823;
                            n_7 = v_826;
                        }
                        v_827 = -v_817;
                        v_828 = exp(v_827);
                        v_829 = 1.1283792f * v_828;
                        v_830 = v_829 * s_16;
                        v_831 = v_813 < 0.0f;
                        if (v_831) {
                            v_832 = -v_830;
                            cond_38 = v_832;
                        } else {
                            cond_38 = v_830;
                        }
                        ErfF_ret_7 = cond_38;
                        break;
                    }
                    v_833 = 1.0f + ErfF_ret_7;
                    v_834 = y_7 * 0.5f;
                    v_835 = v_834 * v_833;
                    ApplyUnary_ret_13 = v_835;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 12u:
                {
                    v_836 = y_7 * y_7;
                    v_837 = v_836 * y_7;
                    v_838 = 0.044715f * v_837;
                    v_839 = y_7 + v_838;
                    v_840 = 0.7978846f * v_839;
                    v_841 = abs(v_840);
                    v_842 = min(v_841, 20.0f);
                    v_843 = ((-2.0f)) * v_842;
                    v_844 = exp(v_843);
                    v_845 = 1.0f - v_844;
                    v_846 = 1.0f + v_844;
                    v_847 = v_845 / v_846;
                    v_848 = v_840 < 0.0f;
                    if (v_848) {
                        v_849 = -v_847;
                        cond_39 = v_849;
                    } else {
                        v_850 = as_type<uint>(v_840);
                        v_851 = v_850 & 2139095040u;
                        v_852 = v_851 == 2139095040u;
                        if (v_852) {
                            v_853 = v_850 & 8388607u;
                            v_854 = v_853 != 0u;
                            sc_27 = v_854;
                        } else {
                            sc_27 = v_852;
                        }
                        if (sc_27) {
                            cond_40 = v_840;
                        } else {
                            cond_40 = v_847;
                        }
                        cond_39 = cond_40;
                    }
                    v_855 = 1.0f + cond_39;
                    v_856 = 0.5f * y_7;
                    v_857 = v_856 * v_855;
                    ApplyUnary_ret_13 = v_857;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 13u:
                {
                    v_858 = -y_7;
                    v_859 = exp(v_858);
                    v_860 = 1.0f + v_859;
                    v_861 = y_7 / v_860;
                    ApplyUnary_ret_13 = v_861;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 14u:
                {
                    v_862 = v_758 * y_7;
                    v_863 = v_862 + v_759;
                    v_864 = min(1.0f, v_863);
                    v_865 = max(0.0f, v_864);
                    ApplyUnary_ret_13 = v_865;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 15u:
                {
                    v_866 = precise::divide(y_7, 6.0f);
                    v_867 = v_866 + 0.5f;
                    v_868 = min(1.0f, v_867);
                    v_869 = max(0.0f, v_868);
                    v_870 = y_7 * v_869;
                    ApplyUnary_ret_13 = v_870;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 16u:
                {
                    v_871 = max(y_7, v_758);
                    v_872 = min(v_871, v_759);
                    ApplyUnary_ret_13 = v_872;
                    ApplyUnary_returned_3 = true;
                    break;
                }
                case 17u:
                {
                    v_873 = y_7 >= 0.0f;
                    if (v_873) {
                        cond_41 = y_7;
                    } else {
                        v_874 = v_758 * y_7;
                        cond_41 = v_874;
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
            v_875 = cp.ooff;
            v_876 = v_875 + v_737;
            v_877 = v_876 * 4u;
            v_878 = v_877 >> 2u;
            v_879 = as_type<uint>(ApplyUnary_ret_14);
            CO.data[v_878] = v_879;
            ApplyUnary_ret_15 = ApplyUnary_ret_14;
        } else {
            ApplyUnary_ret_15 = ApplyUnary_ret_12;
        }
        v_880 = i_3 + 1u;
        ApplyUnary_ret_12 = ApplyUnary_ret_15;
        i_3 = v_880;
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
    threadgroup array<float, 1280> As;
    threadgroup array<float, 1088> Bs;
    threadgroup array<float, 1024> Cs;
    thread uint3 ConvTap_gid = uint3(ConvTap_gid_in);
    thread uint3 ConvTap_tid = uint3(ConvTap_tid_in);
    array<float, 80> v_881;
    uint3 v_882;
    uint3 v_883;
    uint v_884;
    v_881 = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v_881;
    v_882 = ConvTap_gid;
    v_883 = ConvTap_tid;
    v_884 = v_883.x;
    ConvCoopMain(v_882, v_884, kErfInv, cp, CX, CW, CB, CR, CO, As, Bs, Cs);
    return;
}

