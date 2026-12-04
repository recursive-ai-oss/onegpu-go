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

kernel void RsResize(
    constant ResizeParams_mem& rp [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& RX [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& RO [[buffer(2)]],
    uint3 RsResize_gid_in [[threadgroup_position_in_grid]],
    uint3 RsResize_tid_in [[thread_position_in_threadgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread uint3 RsResize_gid = uint3(RsResize_gid_in);
    thread uint3 RsResize_tid = uint3(RsResize_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    uint v_9;
    uint v_10;
    bool v_11;
    bool sc;
    bool v_12;
    uint TSize_ret;
    bool v_13;
    bool sc_1;
    bool v_14;
    bool v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    uint v_21;
    uint v_22;
    bool v_23;
    bool v_24;
    uint v_25;
    uint v_26;
    uint v_27;
    uint cond;
    uint word;
    uint l;
    bool v_28;
    uint v_29;
    int v_30;
    int v_31;
    int v_32;
    bool v_33;
    bool sc_2;
    int v_34;
    bool v_35;
    uint word_1;
    uint v_36;
    uint v_37;
    uint v_38;
    uint v_39;
    uint v_40;
    uint v_41;
    uint v_42;
    uint v_43;
    uint v_44;
    float v_45;
    float v_46;
    uint v_47;
    bool v_48;
    float v_49;
    float v_50;
    float v_51;
    float SourceCoord_ret;
    bool v_52;
    bool v_53;
    float v_54;
    float v_55;
    float v_56;
    bool v_57;
    bool v_58;
    float v_59;
    float v_60;
    float v_61;
    float v_62;
    float v_63;
    float v_64;
    bool v_65;
    float v_66;
    float v_67;
    float v_68;
    float v_69;
    float v_70;
    float v_71;
    float v_72;
    float v_73;
    float v_74;
    float v_75;
    float v_76;
    float v_77;
    uint v_78;
    float v_79;
    float v_80;
    float v_81;
    float v_82;
    float v_83;
    float SourceCoord_ret_1;
    bool v_84;
    bool v_85;
    float v_86;
    float v_87;
    float v_88;
    bool v_89;
    bool v_90;
    float v_91;
    float v_92;
    float v_93;
    float v_94;
    float v_95;
    float v_96;
    bool v_97;
    float v_98;
    float v_99;
    float v_100;
    float v_101;
    float v_102;
    float v_103;
    float v_104;
    float v_105;
    float v_106;
    float v_107;
    float v_108;
    float v_109;
    uint v_110;
    bool v_111;
    float v_112;
    uint v_113;
    bool v_114;
    float v_115;
    bool v_116;
    float cond_1;
    float v_117;
    float v_118;
    float i;
    bool v_119;
    float v_120;
    float v_121;
    float i_1;
    bool v_122;
    float i_2;
    float v_123;
    bool v_124;
    bool v_125;
    uint NearestIndex_ret;
    uint v_126;
    float v_127;
    bool v_128;
    uint v_129;
    float v_130;
    float v_131;
    bool v_132;
    float cond_2;
    float v_133;
    float v_134;
    float i_3;
    bool v_135;
    float v_136;
    float v_137;
    float i_4;
    bool v_138;
    float i_5;
    float v_139;
    bool v_140;
    bool v_141;
    uint NearestIndex_ret_1;
    uint v_142;
    float v_143;
    bool v_144;
    uint v_145;
    bool sc_3;
    bool v_146;
    uint TSize_ret_1;
    bool v_147;
    bool sc_4;
    bool v_148;
    bool v_149;
    uint v_150;
    uint v_151;
    uint v_152;
    uint v_153;
    uint v_154;
    uint v_155;
    bool v_156;
    uint v_157;
    uint v_158;
    uint v_159;
    uint LoadBits_ret;
    bool v_160;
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
    uint v_175;
    uint v_176;
    uint v_177;
    uint v_178;
    uint OneResize_ret;
    float v_179;
    uint v_180;
    float v_181;
    float v_182;
    uint v_183;
    uint v_184;
    bool v_185;
    uint v_186;
    bool v_187;
    bool sc_5;
    float xc;
    float v_188;
    uint v_189;
    uint v_190;
    uint v_191;
    float v_192;
    float v_193;
    uint v_194;
    float v_195;
    float v_196;
    uint v_197;
    uint v_198;
    bool v_199;
    uint v_200;
    bool v_201;
    bool sc_6;
    float xc_1;
    float v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    float v_206;
    bool v_207;
    uint v_208;
    uint v_209;
    uint v_210;
    uint v_211;
    uint v_212;
    uint v_213;
    bool sc_7;
    bool v_214;
    uint TSize_ret_2;
    bool v_215;
    bool sc_8;
    bool v_216;
    bool v_217;
    bool v_218;
    uint v_219;
    uint v_220;
    uint v_221;
    uint LoadBits_ret_1;
    bool v_222;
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
    uint v_234;
    uint v_235;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    uint v_240;
    uint v_241;
    uint v_242;
    uint v_243;
    uint v_244;
    uint v_245;
    bool v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    float v_250;
    float HalfToFloat_ret;
    bool v_251;
    bool v_252;
    float v_253;
    float v_254;
    float v_255;
    uint v_256;
    uint v_257;
    float v_258;
    uint v_259;
    uint v_260;
    uint v_261;
    uint v_262;
    uint v_263;
    float v_264;
    float BitsToFloat_ret;
    bool v_265;
    uint v_266;
    float v_267;
    float v_268;
    uint v_269;
    bool sc_9;
    bool v_270;
    uint TSize_ret_3;
    bool v_271;
    bool sc_10;
    bool v_272;
    bool v_273;
    bool v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    uint LoadBits_ret_2;
    bool v_278;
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
    uint v_301;
    bool v_302;
    uint v_303;
    uint v_304;
    uint v_305;
    float v_306;
    float HalfToFloat_ret_1;
    bool v_307;
    bool v_308;
    float v_309;
    float v_310;
    float v_311;
    uint v_312;
    uint v_313;
    float v_314;
    uint v_315;
    uint v_316;
    uint v_317;
    uint v_318;
    uint v_319;
    float v_320;
    float BitsToFloat_ret_1;
    bool v_321;
    uint v_322;
    float v_323;
    float v_324;
    float v_325;
    bool v_326;
    float cond_3;
    float v_327;
    bool v_328;
    float cond_4;
    float v_329;
    float v_330;
    float res;
    bool v_331;
    uint v_332;
    uint v_333;
    uint v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    bool sc_11;
    bool v_338;
    uint TSize_ret_4;
    bool v_339;
    bool sc_12;
    bool v_340;
    bool v_341;
    bool v_342;
    uint v_343;
    uint v_344;
    uint v_345;
    uint LoadBits_ret_3;
    bool v_346;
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
    uint v_359;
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
    bool v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    float v_374;
    float HalfToFloat_ret_2;
    bool v_375;
    bool v_376;
    float v_377;
    float v_378;
    float v_379;
    uint v_380;
    uint v_381;
    float v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    float v_388;
    float BitsToFloat_ret_2;
    bool v_389;
    uint v_390;
    float v_391;
    float v_392;
    uint v_393;
    bool sc_13;
    bool v_394;
    uint TSize_ret_5;
    bool v_395;
    bool sc_14;
    bool v_396;
    bool v_397;
    bool v_398;
    uint v_399;
    uint v_400;
    uint v_401;
    uint LoadBits_ret_4;
    bool v_402;
    uint v_403;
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
    bool v_426;
    uint v_427;
    uint v_428;
    uint v_429;
    float v_430;
    float HalfToFloat_ret_3;
    bool v_431;
    bool v_432;
    float v_433;
    float v_434;
    float v_435;
    uint v_436;
    uint v_437;
    float v_438;
    uint v_439;
    uint v_440;
    uint v_441;
    uint v_442;
    uint v_443;
    float v_444;
    float BitsToFloat_ret_3;
    bool v_445;
    uint v_446;
    float v_447;
    float v_448;
    float v_449;
    bool v_450;
    float cond_5;
    float v_451;
    bool v_452;
    float cond_6;
    float v_453;
    float v_454;
    float res_1;
    uint v_455;
    uint v_456;
    uint v_457;
    uint v_458;
    uint v_459;
    uint v_460;
    bool sc_15;
    bool v_461;
    uint TSize_ret_6;
    bool v_462;
    bool sc_16;
    bool v_463;
    bool v_464;
    bool v_465;
    uint v_466;
    uint v_467;
    uint v_468;
    uint LoadBits_ret_5;
    bool v_469;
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
    uint v_488;
    uint v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    bool v_493;
    uint v_494;
    uint v_495;
    uint v_496;
    float v_497;
    float HalfToFloat_ret_4;
    bool v_498;
    bool v_499;
    float v_500;
    float v_501;
    float v_502;
    uint v_503;
    uint v_504;
    float v_505;
    uint v_506;
    uint v_507;
    uint v_508;
    uint v_509;
    uint v_510;
    float v_511;
    float BitsToFloat_ret_4;
    bool v_512;
    uint v_513;
    float v_514;
    float v_515;
    uint v_516;
    bool sc_17;
    bool v_517;
    uint TSize_ret_7;
    bool v_518;
    bool sc_18;
    bool v_519;
    bool v_520;
    bool v_521;
    uint v_522;
    uint v_523;
    uint v_524;
    uint LoadBits_ret_6;
    bool v_525;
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
    uint v_550;
    uint v_551;
    uint v_552;
    float v_553;
    float HalfToFloat_ret_5;
    bool v_554;
    bool v_555;
    float v_556;
    float v_557;
    float v_558;
    uint v_559;
    uint v_560;
    float v_561;
    uint v_562;
    uint v_563;
    uint v_564;
    uint v_565;
    uint v_566;
    float v_567;
    float BitsToFloat_ret_5;
    bool v_568;
    uint v_569;
    float v_570;
    float v_571;
    float v_572;
    bool v_573;
    float cond_7;
    float v_574;
    bool v_575;
    float cond_8;
    float v_576;
    float v_577;
    uint v_578;
    uint v_579;
    uint v_580;
    uint v_581;
    bool sc_19;
    bool v_582;
    uint TSize_ret_8;
    bool v_583;
    bool sc_20;
    bool v_584;
    bool v_585;
    bool v_586;
    uint v_587;
    uint v_588;
    uint v_589;
    uint LoadBits_ret_7;
    bool v_590;
    uint v_591;
    uint v_592;
    uint v_593;
    uint v_594;
    uint v_595;
    uint v_596;
    uint v_597;
    uint v_598;
    uint v_599;
    uint v_600;
    uint v_601;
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
    uint v_613;
    bool v_614;
    uint v_615;
    uint v_616;
    uint v_617;
    float v_618;
    float HalfToFloat_ret_6;
    bool v_619;
    bool v_620;
    float v_621;
    float v_622;
    float v_623;
    uint v_624;
    uint v_625;
    float v_626;
    uint v_627;
    uint v_628;
    uint v_629;
    uint v_630;
    uint v_631;
    float v_632;
    float BitsToFloat_ret_6;
    bool v_633;
    uint v_634;
    float v_635;
    float v_636;
    uint v_637;
    bool sc_21;
    bool v_638;
    uint TSize_ret_9;
    bool v_639;
    bool sc_22;
    bool v_640;
    bool v_641;
    bool v_642;
    uint v_643;
    uint v_644;
    uint v_645;
    uint LoadBits_ret_8;
    bool v_646;
    uint v_647;
    uint v_648;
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
    uint v_661;
    uint v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint v_666;
    uint v_667;
    uint v_668;
    uint v_669;
    bool v_670;
    uint v_671;
    uint v_672;
    uint v_673;
    float v_674;
    float HalfToFloat_ret_7;
    bool v_675;
    bool v_676;
    float v_677;
    float v_678;
    float v_679;
    uint v_680;
    uint v_681;
    float v_682;
    uint v_683;
    uint v_684;
    uint v_685;
    uint v_686;
    uint v_687;
    float v_688;
    float BitsToFloat_ret_7;
    bool v_689;
    uint v_690;
    float v_691;
    float v_692;
    float cond_9;
    float v_693;
    float cond_10;
    float v_694;
    float v_695;
    float v_696;
    float v_697;
    float v_698;
    float v_699;
    uint v_700;
    uint v_701;
    uint v_702;
    uint v_703;
    bool v_704;
    uint v_705;
    uint FloatToHalf_ret;
    bool v_706;
    uint v_707;
    bool v_708;
    uint v_709;
    bool v_710;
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
    bool v_722;
    bool sc_23;
    bool v_723;
    uint v_724;
    bool v_725;
    bool sc_24;
    uint v_726;
    uint q;
    uint v_727;
    uint v_728;
    uint v_729;
    uint v_730;
    uint v_731;
    uint v_732;
    uint v_733;
    bool v_734;
    bool sc_25;
    bool v_735;
    uint v_736;
    bool v_737;
    bool sc_26;
    uint v_738;
    uint q_1;
    uint v_739;
    uint FloatToBits_ret;
    bool v_740;
    uint v_741;
    uint v_742;
    bool v_743;
    uint v_744;
    bool v_745;
    bool sc_27;
    uint v_746;
    uint v_747;
    uint v_748;
    uint FloatToBF16_ret;
    uint v_749;
    uint v_750;
    uint v_751;
    uint v_752;
    uint v_753;
    uint v_754;
    uint v_755;
    uint v_756;
    bool v_757;
    uint cond_11;
    uint v_758;
    uint v_759;
    uint v_760;
    uint v_761;
    uint v_762;
    uint v_763;
    uint v_764;
    uint cond_12;
    uint v_765;
    uint v_766;
    v = RsResize_gid;
    v_1 = RsResize_tid;
    while (true) {
        v_2 = rp.gridX;
        v_3 = v.y;
        v_4 = v_3 * v_2;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_6 * 256u;
        v_8 = v_1.x;
        v_9 = v_7 + v_8;
        v_10 = rp.t;
        while (true) {
            v_11 = v_10 == 1u;
            if (v_11) {
                sc = v_11;
            } else {
                v_12 = v_10 == 2u;
                sc = v_12;
            }
            if (sc) {
                TSize_ret = 2u;
                break;
            }
            v_13 = v_10 == 6u;
            if (v_13) {
                sc_1 = v_13;
            } else {
                v_14 = v_10 == 7u;
                sc_1 = v_14;
            }
            if (sc_1) {
                TSize_ret = 1u;
                break;
            }
            v_15 = v_10 == 5u;
            if (v_15) {
                TSize_ret = 8u;
                break;
            }
            TSize_ret = 4u;
            break;
        }
        v_16 = 4u / TSize_ret;
        v_17 = rp.ooff;
        v_18 = v_17 / v_16;
        v_19 = v_9 + v_18;
        v_20 = v_19 * v_16;
        v_21 = rp.n;
        v_22 = v_17 + v_21;
        v_23 = v_20 >= v_22;
        if (v_23) {
            break;
        }
        v_24 = v_16 > 1u;
        if (v_24) {
            v_25 = v_19 * 4u;
            v_26 = v_25 >> 2u;
            v_27 = RO.data[v_26];
            cond = v_27;
        } else {
            cond = 0u;
        }
        word = cond;
        l = 0u;
        while (true) {
            v_28 = l < v_16;
            if (!(v_28)) {
                break;
            }
            v_29 = v_20 + l;
            v_30 = int(v_29);
            v_31 = int(v_17);
            v_32 = v_30 - v_31;
            v_33 = v_32 < 0;
            if (v_33) {
                sc_2 = v_33;
            } else {
                v_34 = int(v_21);
                v_35 = v_32 >= v_34;
                sc_2 = v_35;
            }
            if (sc_2) {
                word_1 = word;
                v_36 = l + 1u;
                word = word_1;
                l = v_36;
                continue;
            }
            v_37 = uint(v_32);
            while (true) {
                v_38 = rp.ow;
                v_39 = v_37 % v_38;
                v_40 = v_37 / v_38;
                v_41 = rp.oh;
                v_42 = v_40 % v_41;
                v_43 = v_40 / v_41;
                v_44 = rp.h;
                v_45 = rp.sh;
                while (true) {
                    v_46 = float(v_42);
                    v_47 = rp.coord;
                    v_48 = v_47 == 0u;
                    if (v_48) {
                        v_49 = v_46 + 0.5f;
                        v_50 = precise::divide(v_49, v_45);
                        v_51 = v_50 - 0.5f;
                        SourceCoord_ret = v_51;
                        break;
                    }
                    v_52 = v_47 == 1u;
                    if (v_52) {
                        v_53 = v_41 <= 1u;
                        if (v_53) {
                            SourceCoord_ret = 0.0f;
                            break;
                        }
                        v_54 = v_46 + 0.5f;
                        v_55 = precise::divide(v_54, v_45);
                        v_56 = v_55 - 0.5f;
                        SourceCoord_ret = v_56;
                        break;
                    }
                    v_57 = v_47 == 2u;
                    if (v_57) {
                        v_58 = v_41 <= 1u;
                        if (v_58) {
                            SourceCoord_ret = 0.0f;
                            break;
                        }
                        v_59 = float(v_44);
                        v_60 = v_59 - 1.0f;
                        v_61 = v_46 * v_60;
                        v_62 = float(v_41);
                        v_63 = v_62 - 1.0f;
                        v_64 = v_61 / v_63;
                        SourceCoord_ret = v_64;
                        break;
                    }
                    v_65 = v_47 == 3u;
                    if (v_65) {
                        v_66 = v_46 / v_45;
                        SourceCoord_ret = v_66;
                        break;
                    }
                    v_67 = float(v_44);
                    v_68 = v_45 * v_67;
                    v_69 = float(v_41);
                    v_70 = precise::divide(v_69, v_68);
                    v_71 = precise::divide(v_67, 2.0f);
                    v_72 = 1.0f - v_70;
                    v_73 = v_71 * v_72;
                    v_74 = v_46 + 0.5f;
                    v_75 = precise::divide(v_74, v_45);
                    v_76 = v_75 - 0.5f;
                    v_77 = v_73 + v_76;
                    SourceCoord_ret = v_77;
                    break;
                }
                v_78 = rp.w;
                v_79 = rp.sw;
                while (true) {
                    v_80 = float(v_39);
                    if (v_48) {
                        v_81 = v_80 + 0.5f;
                        v_82 = precise::divide(v_81, v_79);
                        v_83 = v_82 - 0.5f;
                        SourceCoord_ret_1 = v_83;
                        break;
                    }
                    v_84 = v_47 == 1u;
                    if (v_84) {
                        v_85 = v_38 <= 1u;
                        if (v_85) {
                            SourceCoord_ret_1 = 0.0f;
                            break;
                        }
                        v_86 = v_80 + 0.5f;
                        v_87 = precise::divide(v_86, v_79);
                        v_88 = v_87 - 0.5f;
                        SourceCoord_ret_1 = v_88;
                        break;
                    }
                    v_89 = v_47 == 2u;
                    if (v_89) {
                        v_90 = v_38 <= 1u;
                        if (v_90) {
                            SourceCoord_ret_1 = 0.0f;
                            break;
                        }
                        v_91 = float(v_78);
                        v_92 = v_91 - 1.0f;
                        v_93 = v_80 * v_92;
                        v_94 = float(v_38);
                        v_95 = v_94 - 1.0f;
                        v_96 = v_93 / v_95;
                        SourceCoord_ret_1 = v_96;
                        break;
                    }
                    v_97 = v_47 == 3u;
                    if (v_97) {
                        v_98 = v_80 / v_79;
                        SourceCoord_ret_1 = v_98;
                        break;
                    }
                    v_99 = float(v_78);
                    v_100 = v_79 * v_99;
                    v_101 = float(v_38);
                    v_102 = precise::divide(v_101, v_100);
                    v_103 = precise::divide(v_99, 2.0f);
                    v_104 = 1.0f - v_102;
                    v_105 = v_103 * v_104;
                    v_106 = v_80 + 0.5f;
                    v_107 = precise::divide(v_106, v_79);
                    v_108 = v_107 - 0.5f;
                    v_109 = v_105 + v_108;
                    SourceCoord_ret_1 = v_109;
                    break;
                }
                v_110 = rp.mode;
                v_111 = v_110 == 0u;
                if (v_111) {
                    while (true) {
                        v_112 = floor(SourceCoord_ret);
                        v_113 = rp.nearest;
                        v_114 = v_113 == 0u;
                        if (v_114) {
                            v_115 = v_112 + 0.5f;
                            v_116 = SourceCoord_ret == v_115;
                            if (v_116) {
                                cond_1 = v_112;
                            } else {
                                v_117 = SourceCoord_ret + 0.5f;
                                v_118 = floor(v_117);
                                cond_1 = v_118;
                            }
                            i = cond_1;
                        } else {
                            v_119 = v_113 == 1u;
                            if (v_119) {
                                v_120 = SourceCoord_ret + 0.5f;
                                v_121 = floor(v_120);
                                i_1 = v_121;
                            } else {
                                v_122 = v_113 == 2u;
                                if (v_122) {
                                    i_2 = v_112;
                                } else {
                                    v_123 = ceil(SourceCoord_ret);
                                    i_2 = v_123;
                                }
                                i_1 = i_2;
                            }
                            i = i_1;
                        }
                        v_124 = i >= 0.0f;
                        v_125 = !v_124;
                        if (v_125) {
                            NearestIndex_ret = 0u;
                            break;
                        }
                        v_126 = v_44 - 1u;
                        v_127 = float(v_126);
                        v_128 = i > v_127;
                        if (v_128) {
                            NearestIndex_ret = v_126;
                            break;
                        }
                        v_129 = uint(i);
                        NearestIndex_ret = v_129;
                        break;
                    }
                    while (true) {
                        v_130 = floor(SourceCoord_ret_1);
                        if (v_114) {
                            v_131 = v_130 + 0.5f;
                            v_132 = SourceCoord_ret_1 == v_131;
                            if (v_132) {
                                cond_2 = v_130;
                            } else {
                                v_133 = SourceCoord_ret_1 + 0.5f;
                                v_134 = floor(v_133);
                                cond_2 = v_134;
                            }
                            i_3 = cond_2;
                        } else {
                            v_135 = v_113 == 1u;
                            if (v_135) {
                                v_136 = SourceCoord_ret_1 + 0.5f;
                                v_137 = floor(v_136);
                                i_4 = v_137;
                            } else {
                                v_138 = v_113 == 2u;
                                if (v_138) {
                                    i_5 = v_130;
                                } else {
                                    v_139 = ceil(SourceCoord_ret_1);
                                    i_5 = v_139;
                                }
                                i_4 = i_5;
                            }
                            i_3 = i_4;
                        }
                        v_140 = i_3 >= 0.0f;
                        v_141 = !v_140;
                        if (v_141) {
                            NearestIndex_ret_1 = 0u;
                            break;
                        }
                        v_142 = v_78 - 1u;
                        v_143 = float(v_142);
                        v_144 = i_3 > v_143;
                        if (v_144) {
                            NearestIndex_ret_1 = v_142;
                            break;
                        }
                        v_145 = uint(i_3);
                        NearestIndex_ret_1 = v_145;
                        break;
                    }
                    while (true) {
                        if (v_11) {
                            sc_3 = v_11;
                        } else {
                            v_146 = v_10 == 2u;
                            sc_3 = v_146;
                        }
                        if (sc_3) {
                            TSize_ret_1 = 2u;
                            break;
                        }
                        v_147 = v_10 == 6u;
                        if (v_147) {
                            sc_4 = v_147;
                        } else {
                            v_148 = v_10 == 7u;
                            sc_4 = v_148;
                        }
                        if (sc_4) {
                            TSize_ret_1 = 1u;
                            break;
                        }
                        v_149 = v_10 == 5u;
                        if (v_149) {
                            TSize_ret_1 = 8u;
                            break;
                        }
                        TSize_ret_1 = 4u;
                        break;
                    }
                    v_150 = rp.xoff;
                    v_151 = v_43 * v_44;
                    v_152 = v_151 + NearestIndex_ret;
                    v_153 = v_152 * v_78;
                    v_154 = v_150 + v_153;
                    v_155 = v_154 + NearestIndex_ret_1;
                    while (true) {
                        v_156 = TSize_ret_1 == 4u;
                        if (v_156) {
                            v_157 = v_155 * 4u;
                            v_158 = v_157 >> 2u;
                            v_159 = RX.data[v_158];
                            LoadBits_ret = v_159;
                            break;
                        }
                        v_160 = TSize_ret_1 == 2u;
                        if (v_160) {
                            v_161 = v_155 >> 1u;
                            v_162 = v_161 * 4u;
                            v_163 = v_162 >> 2u;
                            v_164 = RX.data[v_163];
                            v_165 = v_155 & 1u;
                            v_166 = v_165 * 16u;
                            v_167 = v_166 & 31u;
                            v_168 = v_164 >> ((v_167 & 31u));
                            v_169 = v_168 & 65535u;
                            LoadBits_ret = v_169;
                            break;
                        }
                        v_170 = v_155 >> 2u;
                        v_171 = v_170 * 4u;
                        v_172 = v_171 >> 2u;
                        v_173 = RX.data[v_172];
                        v_174 = v_155 & 3u;
                        v_175 = v_174 * 8u;
                        v_176 = v_175 & 31u;
                        v_177 = v_173 >> ((v_176 & 31u));
                        v_178 = v_177 & 255u;
                        LoadBits_ret = v_178;
                        break;
                    }
                    OneResize_ret = LoadBits_ret;
                    break;
                }
                v_179 = max(SourceCoord_ret, 0.0f);
                v_180 = v_44 - 1u;
                v_181 = float(v_180);
                v_182 = min(v_179, v_181);
                v_183 = as_type<uint>(SourceCoord_ret);
                v_184 = v_183 & 2139095040u;
                v_185 = v_184 == 2139095040u;
                if (v_185) {
                    v_186 = v_183 & 8388607u;
                    v_187 = v_186 != 0u;
                    sc_5 = v_187;
                } else {
                    sc_5 = v_185;
                }
                if (sc_5) {
                    xc = 0.0f;
                } else {
                    xc = v_182;
                }
                v_188 = floor(xc);
                v_189 = uint(v_188);
                v_190 = v_189 + 1u;
                v_191 = min(v_190, v_180);
                v_192 = xc - v_188;
                v_193 = max(SourceCoord_ret_1, 0.0f);
                v_194 = v_78 - 1u;
                v_195 = float(v_194);
                v_196 = min(v_193, v_195);
                v_197 = as_type<uint>(SourceCoord_ret_1);
                v_198 = v_197 & 2139095040u;
                v_199 = v_198 == 2139095040u;
                if (v_199) {
                    v_200 = v_197 & 8388607u;
                    v_201 = v_200 != 0u;
                    sc_6 = v_201;
                } else {
                    sc_6 = v_199;
                }
                if (sc_6) {
                    xc_1 = 0.0f;
                } else {
                    xc_1 = v_196;
                }
                v_202 = floor(xc_1);
                v_203 = uint(v_202);
                v_204 = v_203 + 1u;
                v_205 = min(v_204, v_194);
                v_206 = xc_1 - v_202;
                v_207 = v_192 == 0.0f;
                if (v_207) {
                    v_208 = rp.xoff;
                    v_209 = v_43 * v_44;
                    v_210 = v_209 + v_189;
                    v_211 = v_210 * v_78;
                    v_212 = v_208 + v_211;
                    v_213 = v_212 + v_203;
                    while (true) {
                        if (v_11) {
                            sc_7 = v_11;
                        } else {
                            v_214 = v_10 == 2u;
                            sc_7 = v_214;
                        }
                        if (sc_7) {
                            TSize_ret_2 = 2u;
                            break;
                        }
                        v_215 = v_10 == 6u;
                        if (v_215) {
                            sc_8 = v_215;
                        } else {
                            v_216 = v_10 == 7u;
                            sc_8 = v_216;
                        }
                        if (sc_8) {
                            TSize_ret_2 = 1u;
                            break;
                        }
                        v_217 = v_10 == 5u;
                        if (v_217) {
                            TSize_ret_2 = 8u;
                            break;
                        }
                        TSize_ret_2 = 4u;
                        break;
                    }
                    while (true) {
                        v_218 = TSize_ret_2 == 4u;
                        if (v_218) {
                            v_219 = v_213 * 4u;
                            v_220 = v_219 >> 2u;
                            v_221 = RX.data[v_220];
                            LoadBits_ret_1 = v_221;
                            break;
                        }
                        v_222 = TSize_ret_2 == 2u;
                        if (v_222) {
                            v_223 = v_213 >> 1u;
                            v_224 = v_223 * 4u;
                            v_225 = v_224 >> 2u;
                            v_226 = RX.data[v_225];
                            v_227 = v_213 & 1u;
                            v_228 = v_227 * 16u;
                            v_229 = v_228 & 31u;
                            v_230 = v_226 >> ((v_229 & 31u));
                            v_231 = v_230 & 65535u;
                            LoadBits_ret_1 = v_231;
                            break;
                        }
                        v_232 = v_213 >> 2u;
                        v_233 = v_232 * 4u;
                        v_234 = v_233 >> 2u;
                        v_235 = RX.data[v_234];
                        v_236 = v_213 & 3u;
                        v_237 = v_236 * 8u;
                        v_238 = v_237 & 31u;
                        v_239 = v_235 >> ((v_238 & 31u));
                        v_240 = v_239 & 255u;
                        LoadBits_ret_1 = v_240;
                        break;
                    }
                    while (true) {
                        if (v_11) {
                            while (true) {
                                v_241 = LoadBits_ret_1 & 32768u;
                                v_242 = v_241 << 16u;
                                v_243 = LoadBits_ret_1 >> 10u;
                                v_244 = v_243 & 31u;
                                v_245 = LoadBits_ret_1 & 1023u;
                                v_246 = v_244 == 31u;
                                if (v_246) {
                                    v_247 = v_242 | 2139095040u;
                                    v_248 = v_245 << 13u;
                                    v_249 = v_247 | v_248;
                                    v_250 = as_type<float>(v_249);
                                    HalfToFloat_ret = v_250;
                                    break;
                                }
                                v_251 = v_244 == 0u;
                                if (v_251) {
                                    v_252 = v_245 == 0u;
                                    if (v_252) {
                                        v_253 = as_type<float>(v_242);
                                        HalfToFloat_ret = v_253;
                                        break;
                                    }
                                    v_254 = float(v_245);
                                    v_255 = v_254 * (5.9604645e-08f);
                                    v_256 = as_type<uint>(v_255);
                                    v_257 = v_256 | v_242;
                                    v_258 = as_type<float>(v_257);
                                    HalfToFloat_ret = v_258;
                                    break;
                                }
                                v_259 = v_244 + 112u;
                                v_260 = v_259 << 23u;
                                v_261 = v_242 | v_260;
                                v_262 = v_245 << 13u;
                                v_263 = v_261 | v_262;
                                v_264 = as_type<float>(v_263);
                                HalfToFloat_ret = v_264;
                                break;
                            }
                            BitsToFloat_ret = HalfToFloat_ret;
                            break;
                        }
                        v_265 = v_10 == 2u;
                        if (v_265) {
                            v_266 = LoadBits_ret_1 << 16u;
                            v_267 = as_type<float>(v_266);
                            BitsToFloat_ret = v_267;
                            break;
                        }
                        v_268 = as_type<float>(LoadBits_ret_1);
                        BitsToFloat_ret = v_268;
                        break;
                    }
                    v_269 = v_212 + v_205;
                    while (true) {
                        if (v_11) {
                            sc_9 = v_11;
                        } else {
                            v_270 = v_10 == 2u;
                            sc_9 = v_270;
                        }
                        if (sc_9) {
                            TSize_ret_3 = 2u;
                            break;
                        }
                        v_271 = v_10 == 6u;
                        if (v_271) {
                            sc_10 = v_271;
                        } else {
                            v_272 = v_10 == 7u;
                            sc_10 = v_272;
                        }
                        if (sc_10) {
                            TSize_ret_3 = 1u;
                            break;
                        }
                        v_273 = v_10 == 5u;
                        if (v_273) {
                            TSize_ret_3 = 8u;
                            break;
                        }
                        TSize_ret_3 = 4u;
                        break;
                    }
                    while (true) {
                        v_274 = TSize_ret_3 == 4u;
                        if (v_274) {
                            v_275 = v_269 * 4u;
                            v_276 = v_275 >> 2u;
                            v_277 = RX.data[v_276];
                            LoadBits_ret_2 = v_277;
                            break;
                        }
                        v_278 = TSize_ret_3 == 2u;
                        if (v_278) {
                            v_279 = v_269 >> 1u;
                            v_280 = v_279 * 4u;
                            v_281 = v_280 >> 2u;
                            v_282 = RX.data[v_281];
                            v_283 = v_269 & 1u;
                            v_284 = v_283 * 16u;
                            v_285 = v_284 & 31u;
                            v_286 = v_282 >> ((v_285 & 31u));
                            v_287 = v_286 & 65535u;
                            LoadBits_ret_2 = v_287;
                            break;
                        }
                        v_288 = v_269 >> 2u;
                        v_289 = v_288 * 4u;
                        v_290 = v_289 >> 2u;
                        v_291 = RX.data[v_290];
                        v_292 = v_269 & 3u;
                        v_293 = v_292 * 8u;
                        v_294 = v_293 & 31u;
                        v_295 = v_291 >> ((v_294 & 31u));
                        v_296 = v_295 & 255u;
                        LoadBits_ret_2 = v_296;
                        break;
                    }
                    while (true) {
                        if (v_11) {
                            while (true) {
                                v_297 = LoadBits_ret_2 & 32768u;
                                v_298 = v_297 << 16u;
                                v_299 = LoadBits_ret_2 >> 10u;
                                v_300 = v_299 & 31u;
                                v_301 = LoadBits_ret_2 & 1023u;
                                v_302 = v_300 == 31u;
                                if (v_302) {
                                    v_303 = v_298 | 2139095040u;
                                    v_304 = v_301 << 13u;
                                    v_305 = v_303 | v_304;
                                    v_306 = as_type<float>(v_305);
                                    HalfToFloat_ret_1 = v_306;
                                    break;
                                }
                                v_307 = v_300 == 0u;
                                if (v_307) {
                                    v_308 = v_301 == 0u;
                                    if (v_308) {
                                        v_309 = as_type<float>(v_298);
                                        HalfToFloat_ret_1 = v_309;
                                        break;
                                    }
                                    v_310 = float(v_301);
                                    v_311 = v_310 * (5.9604645e-08f);
                                    v_312 = as_type<uint>(v_311);
                                    v_313 = v_312 | v_298;
                                    v_314 = as_type<float>(v_313);
                                    HalfToFloat_ret_1 = v_314;
                                    break;
                                }
                                v_315 = v_300 + 112u;
                                v_316 = v_315 << 23u;
                                v_317 = v_298 | v_316;
                                v_318 = v_301 << 13u;
                                v_319 = v_317 | v_318;
                                v_320 = as_type<float>(v_319);
                                HalfToFloat_ret_1 = v_320;
                                break;
                            }
                            BitsToFloat_ret_1 = HalfToFloat_ret_1;
                            break;
                        }
                        v_321 = v_10 == 2u;
                        if (v_321) {
                            v_322 = LoadBits_ret_2 << 16u;
                            v_323 = as_type<float>(v_322);
                            BitsToFloat_ret_1 = v_323;
                            break;
                        }
                        v_324 = as_type<float>(LoadBits_ret_2);
                        BitsToFloat_ret_1 = v_324;
                        break;
                    }
                    v_325 = 1.0f - v_206;
                    v_326 = v_325 == 0.0f;
                    if (v_326) {
                        cond_3 = 0.0f;
                    } else {
                        v_327 = BitsToFloat_ret * v_325;
                        cond_3 = v_327;
                    }
                    v_328 = v_206 == 0.0f;
                    if (v_328) {
                        cond_4 = 0.0f;
                    } else {
                        v_329 = BitsToFloat_ret_1 * v_206;
                        cond_4 = v_329;
                    }
                    v_330 = cond_3 + cond_4;
                    res = v_330;
                } else {
                    v_331 = v_192 == 1.0f;
                    if (v_331) {
                        v_332 = rp.xoff;
                        v_333 = v_43 * v_44;
                        v_334 = v_333 + v_191;
                        v_335 = v_334 * v_78;
                        v_336 = v_332 + v_335;
                        v_337 = v_336 + v_203;
                        while (true) {
                            if (v_11) {
                                sc_11 = v_11;
                            } else {
                                v_338 = v_10 == 2u;
                                sc_11 = v_338;
                            }
                            if (sc_11) {
                                TSize_ret_4 = 2u;
                                break;
                            }
                            v_339 = v_10 == 6u;
                            if (v_339) {
                                sc_12 = v_339;
                            } else {
                                v_340 = v_10 == 7u;
                                sc_12 = v_340;
                            }
                            if (sc_12) {
                                TSize_ret_4 = 1u;
                                break;
                            }
                            v_341 = v_10 == 5u;
                            if (v_341) {
                                TSize_ret_4 = 8u;
                                break;
                            }
                            TSize_ret_4 = 4u;
                            break;
                        }
                        while (true) {
                            v_342 = TSize_ret_4 == 4u;
                            if (v_342) {
                                v_343 = v_337 * 4u;
                                v_344 = v_343 >> 2u;
                                v_345 = RX.data[v_344];
                                LoadBits_ret_3 = v_345;
                                break;
                            }
                            v_346 = TSize_ret_4 == 2u;
                            if (v_346) {
                                v_347 = v_337 >> 1u;
                                v_348 = v_347 * 4u;
                                v_349 = v_348 >> 2u;
                                v_350 = RX.data[v_349];
                                v_351 = v_337 & 1u;
                                v_352 = v_351 * 16u;
                                v_353 = v_352 & 31u;
                                v_354 = v_350 >> ((v_353 & 31u));
                                v_355 = v_354 & 65535u;
                                LoadBits_ret_3 = v_355;
                                break;
                            }
                            v_356 = v_337 >> 2u;
                            v_357 = v_356 * 4u;
                            v_358 = v_357 >> 2u;
                            v_359 = RX.data[v_358];
                            v_360 = v_337 & 3u;
                            v_361 = v_360 * 8u;
                            v_362 = v_361 & 31u;
                            v_363 = v_359 >> ((v_362 & 31u));
                            v_364 = v_363 & 255u;
                            LoadBits_ret_3 = v_364;
                            break;
                        }
                        while (true) {
                            if (v_11) {
                                while (true) {
                                    v_365 = LoadBits_ret_3 & 32768u;
                                    v_366 = v_365 << 16u;
                                    v_367 = LoadBits_ret_3 >> 10u;
                                    v_368 = v_367 & 31u;
                                    v_369 = LoadBits_ret_3 & 1023u;
                                    v_370 = v_368 == 31u;
                                    if (v_370) {
                                        v_371 = v_366 | 2139095040u;
                                        v_372 = v_369 << 13u;
                                        v_373 = v_371 | v_372;
                                        v_374 = as_type<float>(v_373);
                                        HalfToFloat_ret_2 = v_374;
                                        break;
                                    }
                                    v_375 = v_368 == 0u;
                                    if (v_375) {
                                        v_376 = v_369 == 0u;
                                        if (v_376) {
                                            v_377 = as_type<float>(v_366);
                                            HalfToFloat_ret_2 = v_377;
                                            break;
                                        }
                                        v_378 = float(v_369);
                                        v_379 = v_378 * (5.9604645e-08f);
                                        v_380 = as_type<uint>(v_379);
                                        v_381 = v_380 | v_366;
                                        v_382 = as_type<float>(v_381);
                                        HalfToFloat_ret_2 = v_382;
                                        break;
                                    }
                                    v_383 = v_368 + 112u;
                                    v_384 = v_383 << 23u;
                                    v_385 = v_366 | v_384;
                                    v_386 = v_369 << 13u;
                                    v_387 = v_385 | v_386;
                                    v_388 = as_type<float>(v_387);
                                    HalfToFloat_ret_2 = v_388;
                                    break;
                                }
                                BitsToFloat_ret_2 = HalfToFloat_ret_2;
                                break;
                            }
                            v_389 = v_10 == 2u;
                            if (v_389) {
                                v_390 = LoadBits_ret_3 << 16u;
                                v_391 = as_type<float>(v_390);
                                BitsToFloat_ret_2 = v_391;
                                break;
                            }
                            v_392 = as_type<float>(LoadBits_ret_3);
                            BitsToFloat_ret_2 = v_392;
                            break;
                        }
                        v_393 = v_336 + v_205;
                        while (true) {
                            if (v_11) {
                                sc_13 = v_11;
                            } else {
                                v_394 = v_10 == 2u;
                                sc_13 = v_394;
                            }
                            if (sc_13) {
                                TSize_ret_5 = 2u;
                                break;
                            }
                            v_395 = v_10 == 6u;
                            if (v_395) {
                                sc_14 = v_395;
                            } else {
                                v_396 = v_10 == 7u;
                                sc_14 = v_396;
                            }
                            if (sc_14) {
                                TSize_ret_5 = 1u;
                                break;
                            }
                            v_397 = v_10 == 5u;
                            if (v_397) {
                                TSize_ret_5 = 8u;
                                break;
                            }
                            TSize_ret_5 = 4u;
                            break;
                        }
                        while (true) {
                            v_398 = TSize_ret_5 == 4u;
                            if (v_398) {
                                v_399 = v_393 * 4u;
                                v_400 = v_399 >> 2u;
                                v_401 = RX.data[v_400];
                                LoadBits_ret_4 = v_401;
                                break;
                            }
                            v_402 = TSize_ret_5 == 2u;
                            if (v_402) {
                                v_403 = v_393 >> 1u;
                                v_404 = v_403 * 4u;
                                v_405 = v_404 >> 2u;
                                v_406 = RX.data[v_405];
                                v_407 = v_393 & 1u;
                                v_408 = v_407 * 16u;
                                v_409 = v_408 & 31u;
                                v_410 = v_406 >> ((v_409 & 31u));
                                v_411 = v_410 & 65535u;
                                LoadBits_ret_4 = v_411;
                                break;
                            }
                            v_412 = v_393 >> 2u;
                            v_413 = v_412 * 4u;
                            v_414 = v_413 >> 2u;
                            v_415 = RX.data[v_414];
                            v_416 = v_393 & 3u;
                            v_417 = v_416 * 8u;
                            v_418 = v_417 & 31u;
                            v_419 = v_415 >> ((v_418 & 31u));
                            v_420 = v_419 & 255u;
                            LoadBits_ret_4 = v_420;
                            break;
                        }
                        while (true) {
                            if (v_11) {
                                while (true) {
                                    v_421 = LoadBits_ret_4 & 32768u;
                                    v_422 = v_421 << 16u;
                                    v_423 = LoadBits_ret_4 >> 10u;
                                    v_424 = v_423 & 31u;
                                    v_425 = LoadBits_ret_4 & 1023u;
                                    v_426 = v_424 == 31u;
                                    if (v_426) {
                                        v_427 = v_422 | 2139095040u;
                                        v_428 = v_425 << 13u;
                                        v_429 = v_427 | v_428;
                                        v_430 = as_type<float>(v_429);
                                        HalfToFloat_ret_3 = v_430;
                                        break;
                                    }
                                    v_431 = v_424 == 0u;
                                    if (v_431) {
                                        v_432 = v_425 == 0u;
                                        if (v_432) {
                                            v_433 = as_type<float>(v_422);
                                            HalfToFloat_ret_3 = v_433;
                                            break;
                                        }
                                        v_434 = float(v_425);
                                        v_435 = v_434 * (5.9604645e-08f);
                                        v_436 = as_type<uint>(v_435);
                                        v_437 = v_436 | v_422;
                                        v_438 = as_type<float>(v_437);
                                        HalfToFloat_ret_3 = v_438;
                                        break;
                                    }
                                    v_439 = v_424 + 112u;
                                    v_440 = v_439 << 23u;
                                    v_441 = v_422 | v_440;
                                    v_442 = v_425 << 13u;
                                    v_443 = v_441 | v_442;
                                    v_444 = as_type<float>(v_443);
                                    HalfToFloat_ret_3 = v_444;
                                    break;
                                }
                                BitsToFloat_ret_3 = HalfToFloat_ret_3;
                                break;
                            }
                            v_445 = v_10 == 2u;
                            if (v_445) {
                                v_446 = LoadBits_ret_4 << 16u;
                                v_447 = as_type<float>(v_446);
                                BitsToFloat_ret_3 = v_447;
                                break;
                            }
                            v_448 = as_type<float>(LoadBits_ret_4);
                            BitsToFloat_ret_3 = v_448;
                            break;
                        }
                        v_449 = 1.0f - v_206;
                        v_450 = v_449 == 0.0f;
                        if (v_450) {
                            cond_5 = 0.0f;
                        } else {
                            v_451 = BitsToFloat_ret_2 * v_449;
                            cond_5 = v_451;
                        }
                        v_452 = v_206 == 0.0f;
                        if (v_452) {
                            cond_6 = 0.0f;
                        } else {
                            v_453 = BitsToFloat_ret_3 * v_206;
                            cond_6 = v_453;
                        }
                        v_454 = cond_5 + cond_6;
                        res_1 = v_454;
                    } else {
                        v_455 = rp.xoff;
                        v_456 = v_43 * v_44;
                        v_457 = v_456 + v_189;
                        v_458 = v_457 * v_78;
                        v_459 = v_455 + v_458;
                        v_460 = v_459 + v_203;
                        while (true) {
                            if (v_11) {
                                sc_15 = v_11;
                            } else {
                                v_461 = v_10 == 2u;
                                sc_15 = v_461;
                            }
                            if (sc_15) {
                                TSize_ret_6 = 2u;
                                break;
                            }
                            v_462 = v_10 == 6u;
                            if (v_462) {
                                sc_16 = v_462;
                            } else {
                                v_463 = v_10 == 7u;
                                sc_16 = v_463;
                            }
                            if (sc_16) {
                                TSize_ret_6 = 1u;
                                break;
                            }
                            v_464 = v_10 == 5u;
                            if (v_464) {
                                TSize_ret_6 = 8u;
                                break;
                            }
                            TSize_ret_6 = 4u;
                            break;
                        }
                        while (true) {
                            v_465 = TSize_ret_6 == 4u;
                            if (v_465) {
                                v_466 = v_460 * 4u;
                                v_467 = v_466 >> 2u;
                                v_468 = RX.data[v_467];
                                LoadBits_ret_5 = v_468;
                                break;
                            }
                            v_469 = TSize_ret_6 == 2u;
                            if (v_469) {
                                v_470 = v_460 >> 1u;
                                v_471 = v_470 * 4u;
                                v_472 = v_471 >> 2u;
                                v_473 = RX.data[v_472];
                                v_474 = v_460 & 1u;
                                v_475 = v_474 * 16u;
                                v_476 = v_475 & 31u;
                                v_477 = v_473 >> ((v_476 & 31u));
                                v_478 = v_477 & 65535u;
                                LoadBits_ret_5 = v_478;
                                break;
                            }
                            v_479 = v_460 >> 2u;
                            v_480 = v_479 * 4u;
                            v_481 = v_480 >> 2u;
                            v_482 = RX.data[v_481];
                            v_483 = v_460 & 3u;
                            v_484 = v_483 * 8u;
                            v_485 = v_484 & 31u;
                            v_486 = v_482 >> ((v_485 & 31u));
                            v_487 = v_486 & 255u;
                            LoadBits_ret_5 = v_487;
                            break;
                        }
                        while (true) {
                            if (v_11) {
                                while (true) {
                                    v_488 = LoadBits_ret_5 & 32768u;
                                    v_489 = v_488 << 16u;
                                    v_490 = LoadBits_ret_5 >> 10u;
                                    v_491 = v_490 & 31u;
                                    v_492 = LoadBits_ret_5 & 1023u;
                                    v_493 = v_491 == 31u;
                                    if (v_493) {
                                        v_494 = v_489 | 2139095040u;
                                        v_495 = v_492 << 13u;
                                        v_496 = v_494 | v_495;
                                        v_497 = as_type<float>(v_496);
                                        HalfToFloat_ret_4 = v_497;
                                        break;
                                    }
                                    v_498 = v_491 == 0u;
                                    if (v_498) {
                                        v_499 = v_492 == 0u;
                                        if (v_499) {
                                            v_500 = as_type<float>(v_489);
                                            HalfToFloat_ret_4 = v_500;
                                            break;
                                        }
                                        v_501 = float(v_492);
                                        v_502 = v_501 * (5.9604645e-08f);
                                        v_503 = as_type<uint>(v_502);
                                        v_504 = v_503 | v_489;
                                        v_505 = as_type<float>(v_504);
                                        HalfToFloat_ret_4 = v_505;
                                        break;
                                    }
                                    v_506 = v_491 + 112u;
                                    v_507 = v_506 << 23u;
                                    v_508 = v_489 | v_507;
                                    v_509 = v_492 << 13u;
                                    v_510 = v_508 | v_509;
                                    v_511 = as_type<float>(v_510);
                                    HalfToFloat_ret_4 = v_511;
                                    break;
                                }
                                BitsToFloat_ret_4 = HalfToFloat_ret_4;
                                break;
                            }
                            v_512 = v_10 == 2u;
                            if (v_512) {
                                v_513 = LoadBits_ret_5 << 16u;
                                v_514 = as_type<float>(v_513);
                                BitsToFloat_ret_4 = v_514;
                                break;
                            }
                            v_515 = as_type<float>(LoadBits_ret_5);
                            BitsToFloat_ret_4 = v_515;
                            break;
                        }
                        v_516 = v_459 + v_205;
                        while (true) {
                            if (v_11) {
                                sc_17 = v_11;
                            } else {
                                v_517 = v_10 == 2u;
                                sc_17 = v_517;
                            }
                            if (sc_17) {
                                TSize_ret_7 = 2u;
                                break;
                            }
                            v_518 = v_10 == 6u;
                            if (v_518) {
                                sc_18 = v_518;
                            } else {
                                v_519 = v_10 == 7u;
                                sc_18 = v_519;
                            }
                            if (sc_18) {
                                TSize_ret_7 = 1u;
                                break;
                            }
                            v_520 = v_10 == 5u;
                            if (v_520) {
                                TSize_ret_7 = 8u;
                                break;
                            }
                            TSize_ret_7 = 4u;
                            break;
                        }
                        while (true) {
                            v_521 = TSize_ret_7 == 4u;
                            if (v_521) {
                                v_522 = v_516 * 4u;
                                v_523 = v_522 >> 2u;
                                v_524 = RX.data[v_523];
                                LoadBits_ret_6 = v_524;
                                break;
                            }
                            v_525 = TSize_ret_7 == 2u;
                            if (v_525) {
                                v_526 = v_516 >> 1u;
                                v_527 = v_526 * 4u;
                                v_528 = v_527 >> 2u;
                                v_529 = RX.data[v_528];
                                v_530 = v_516 & 1u;
                                v_531 = v_530 * 16u;
                                v_532 = v_531 & 31u;
                                v_533 = v_529 >> ((v_532 & 31u));
                                v_534 = v_533 & 65535u;
                                LoadBits_ret_6 = v_534;
                                break;
                            }
                            v_535 = v_516 >> 2u;
                            v_536 = v_535 * 4u;
                            v_537 = v_536 >> 2u;
                            v_538 = RX.data[v_537];
                            v_539 = v_516 & 3u;
                            v_540 = v_539 * 8u;
                            v_541 = v_540 & 31u;
                            v_542 = v_538 >> ((v_541 & 31u));
                            v_543 = v_542 & 255u;
                            LoadBits_ret_6 = v_543;
                            break;
                        }
                        while (true) {
                            if (v_11) {
                                while (true) {
                                    v_544 = LoadBits_ret_6 & 32768u;
                                    v_545 = v_544 << 16u;
                                    v_546 = LoadBits_ret_6 >> 10u;
                                    v_547 = v_546 & 31u;
                                    v_548 = LoadBits_ret_6 & 1023u;
                                    v_549 = v_547 == 31u;
                                    if (v_549) {
                                        v_550 = v_545 | 2139095040u;
                                        v_551 = v_548 << 13u;
                                        v_552 = v_550 | v_551;
                                        v_553 = as_type<float>(v_552);
                                        HalfToFloat_ret_5 = v_553;
                                        break;
                                    }
                                    v_554 = v_547 == 0u;
                                    if (v_554) {
                                        v_555 = v_548 == 0u;
                                        if (v_555) {
                                            v_556 = as_type<float>(v_545);
                                            HalfToFloat_ret_5 = v_556;
                                            break;
                                        }
                                        v_557 = float(v_548);
                                        v_558 = v_557 * (5.9604645e-08f);
                                        v_559 = as_type<uint>(v_558);
                                        v_560 = v_559 | v_545;
                                        v_561 = as_type<float>(v_560);
                                        HalfToFloat_ret_5 = v_561;
                                        break;
                                    }
                                    v_562 = v_547 + 112u;
                                    v_563 = v_562 << 23u;
                                    v_564 = v_545 | v_563;
                                    v_565 = v_548 << 13u;
                                    v_566 = v_564 | v_565;
                                    v_567 = as_type<float>(v_566);
                                    HalfToFloat_ret_5 = v_567;
                                    break;
                                }
                                BitsToFloat_ret_5 = HalfToFloat_ret_5;
                                break;
                            }
                            v_568 = v_10 == 2u;
                            if (v_568) {
                                v_569 = LoadBits_ret_6 << 16u;
                                v_570 = as_type<float>(v_569);
                                BitsToFloat_ret_5 = v_570;
                                break;
                            }
                            v_571 = as_type<float>(LoadBits_ret_6);
                            BitsToFloat_ret_5 = v_571;
                            break;
                        }
                        v_572 = 1.0f - v_206;
                        v_573 = v_572 == 0.0f;
                        if (v_573) {
                            cond_7 = 0.0f;
                        } else {
                            v_574 = BitsToFloat_ret_4 * v_572;
                            cond_7 = v_574;
                        }
                        v_575 = v_206 == 0.0f;
                        if (v_575) {
                            cond_8 = 0.0f;
                        } else {
                            v_576 = BitsToFloat_ret_5 * v_206;
                            cond_8 = v_576;
                        }
                        v_577 = cond_7 + cond_8;
                        v_578 = v_456 + v_191;
                        v_579 = v_578 * v_78;
                        v_580 = v_455 + v_579;
                        v_581 = v_580 + v_203;
                        while (true) {
                            if (v_11) {
                                sc_19 = v_11;
                            } else {
                                v_582 = v_10 == 2u;
                                sc_19 = v_582;
                            }
                            if (sc_19) {
                                TSize_ret_8 = 2u;
                                break;
                            }
                            v_583 = v_10 == 6u;
                            if (v_583) {
                                sc_20 = v_583;
                            } else {
                                v_584 = v_10 == 7u;
                                sc_20 = v_584;
                            }
                            if (sc_20) {
                                TSize_ret_8 = 1u;
                                break;
                            }
                            v_585 = v_10 == 5u;
                            if (v_585) {
                                TSize_ret_8 = 8u;
                                break;
                            }
                            TSize_ret_8 = 4u;
                            break;
                        }
                        while (true) {
                            v_586 = TSize_ret_8 == 4u;
                            if (v_586) {
                                v_587 = v_581 * 4u;
                                v_588 = v_587 >> 2u;
                                v_589 = RX.data[v_588];
                                LoadBits_ret_7 = v_589;
                                break;
                            }
                            v_590 = TSize_ret_8 == 2u;
                            if (v_590) {
                                v_591 = v_581 >> 1u;
                                v_592 = v_591 * 4u;
                                v_593 = v_592 >> 2u;
                                v_594 = RX.data[v_593];
                                v_595 = v_581 & 1u;
                                v_596 = v_595 * 16u;
                                v_597 = v_596 & 31u;
                                v_598 = v_594 >> ((v_597 & 31u));
                                v_599 = v_598 & 65535u;
                                LoadBits_ret_7 = v_599;
                                break;
                            }
                            v_600 = v_581 >> 2u;
                            v_601 = v_600 * 4u;
                            v_602 = v_601 >> 2u;
                            v_603 = RX.data[v_602];
                            v_604 = v_581 & 3u;
                            v_605 = v_604 * 8u;
                            v_606 = v_605 & 31u;
                            v_607 = v_603 >> ((v_606 & 31u));
                            v_608 = v_607 & 255u;
                            LoadBits_ret_7 = v_608;
                            break;
                        }
                        while (true) {
                            if (v_11) {
                                while (true) {
                                    v_609 = LoadBits_ret_7 & 32768u;
                                    v_610 = v_609 << 16u;
                                    v_611 = LoadBits_ret_7 >> 10u;
                                    v_612 = v_611 & 31u;
                                    v_613 = LoadBits_ret_7 & 1023u;
                                    v_614 = v_612 == 31u;
                                    if (v_614) {
                                        v_615 = v_610 | 2139095040u;
                                        v_616 = v_613 << 13u;
                                        v_617 = v_615 | v_616;
                                        v_618 = as_type<float>(v_617);
                                        HalfToFloat_ret_6 = v_618;
                                        break;
                                    }
                                    v_619 = v_612 == 0u;
                                    if (v_619) {
                                        v_620 = v_613 == 0u;
                                        if (v_620) {
                                            v_621 = as_type<float>(v_610);
                                            HalfToFloat_ret_6 = v_621;
                                            break;
                                        }
                                        v_622 = float(v_613);
                                        v_623 = v_622 * (5.9604645e-08f);
                                        v_624 = as_type<uint>(v_623);
                                        v_625 = v_624 | v_610;
                                        v_626 = as_type<float>(v_625);
                                        HalfToFloat_ret_6 = v_626;
                                        break;
                                    }
                                    v_627 = v_612 + 112u;
                                    v_628 = v_627 << 23u;
                                    v_629 = v_610 | v_628;
                                    v_630 = v_613 << 13u;
                                    v_631 = v_629 | v_630;
                                    v_632 = as_type<float>(v_631);
                                    HalfToFloat_ret_6 = v_632;
                                    break;
                                }
                                BitsToFloat_ret_6 = HalfToFloat_ret_6;
                                break;
                            }
                            v_633 = v_10 == 2u;
                            if (v_633) {
                                v_634 = LoadBits_ret_7 << 16u;
                                v_635 = as_type<float>(v_634);
                                BitsToFloat_ret_6 = v_635;
                                break;
                            }
                            v_636 = as_type<float>(LoadBits_ret_7);
                            BitsToFloat_ret_6 = v_636;
                            break;
                        }
                        v_637 = v_580 + v_205;
                        while (true) {
                            if (v_11) {
                                sc_21 = v_11;
                            } else {
                                v_638 = v_10 == 2u;
                                sc_21 = v_638;
                            }
                            if (sc_21) {
                                TSize_ret_9 = 2u;
                                break;
                            }
                            v_639 = v_10 == 6u;
                            if (v_639) {
                                sc_22 = v_639;
                            } else {
                                v_640 = v_10 == 7u;
                                sc_22 = v_640;
                            }
                            if (sc_22) {
                                TSize_ret_9 = 1u;
                                break;
                            }
                            v_641 = v_10 == 5u;
                            if (v_641) {
                                TSize_ret_9 = 8u;
                                break;
                            }
                            TSize_ret_9 = 4u;
                            break;
                        }
                        while (true) {
                            v_642 = TSize_ret_9 == 4u;
                            if (v_642) {
                                v_643 = v_637 * 4u;
                                v_644 = v_643 >> 2u;
                                v_645 = RX.data[v_644];
                                LoadBits_ret_8 = v_645;
                                break;
                            }
                            v_646 = TSize_ret_9 == 2u;
                            if (v_646) {
                                v_647 = v_637 >> 1u;
                                v_648 = v_647 * 4u;
                                v_649 = v_648 >> 2u;
                                v_650 = RX.data[v_649];
                                v_651 = v_637 & 1u;
                                v_652 = v_651 * 16u;
                                v_653 = v_652 & 31u;
                                v_654 = v_650 >> ((v_653 & 31u));
                                v_655 = v_654 & 65535u;
                                LoadBits_ret_8 = v_655;
                                break;
                            }
                            v_656 = v_637 >> 2u;
                            v_657 = v_656 * 4u;
                            v_658 = v_657 >> 2u;
                            v_659 = RX.data[v_658];
                            v_660 = v_637 & 3u;
                            v_661 = v_660 * 8u;
                            v_662 = v_661 & 31u;
                            v_663 = v_659 >> ((v_662 & 31u));
                            v_664 = v_663 & 255u;
                            LoadBits_ret_8 = v_664;
                            break;
                        }
                        while (true) {
                            if (v_11) {
                                while (true) {
                                    v_665 = LoadBits_ret_8 & 32768u;
                                    v_666 = v_665 << 16u;
                                    v_667 = LoadBits_ret_8 >> 10u;
                                    v_668 = v_667 & 31u;
                                    v_669 = LoadBits_ret_8 & 1023u;
                                    v_670 = v_668 == 31u;
                                    if (v_670) {
                                        v_671 = v_666 | 2139095040u;
                                        v_672 = v_669 << 13u;
                                        v_673 = v_671 | v_672;
                                        v_674 = as_type<float>(v_673);
                                        HalfToFloat_ret_7 = v_674;
                                        break;
                                    }
                                    v_675 = v_668 == 0u;
                                    if (v_675) {
                                        v_676 = v_669 == 0u;
                                        if (v_676) {
                                            v_677 = as_type<float>(v_666);
                                            HalfToFloat_ret_7 = v_677;
                                            break;
                                        }
                                        v_678 = float(v_669);
                                        v_679 = v_678 * (5.9604645e-08f);
                                        v_680 = as_type<uint>(v_679);
                                        v_681 = v_680 | v_666;
                                        v_682 = as_type<float>(v_681);
                                        HalfToFloat_ret_7 = v_682;
                                        break;
                                    }
                                    v_683 = v_668 + 112u;
                                    v_684 = v_683 << 23u;
                                    v_685 = v_666 | v_684;
                                    v_686 = v_669 << 13u;
                                    v_687 = v_685 | v_686;
                                    v_688 = as_type<float>(v_687);
                                    HalfToFloat_ret_7 = v_688;
                                    break;
                                }
                                BitsToFloat_ret_7 = HalfToFloat_ret_7;
                                break;
                            }
                            v_689 = v_10 == 2u;
                            if (v_689) {
                                v_690 = LoadBits_ret_8 << 16u;
                                v_691 = as_type<float>(v_690);
                                BitsToFloat_ret_7 = v_691;
                                break;
                            }
                            v_692 = as_type<float>(LoadBits_ret_8);
                            BitsToFloat_ret_7 = v_692;
                            break;
                        }
                        if (v_573) {
                            cond_9 = 0.0f;
                        } else {
                            v_693 = BitsToFloat_ret_6 * v_572;
                            cond_9 = v_693;
                        }
                        if (v_575) {
                            cond_10 = 0.0f;
                        } else {
                            v_694 = BitsToFloat_ret_7 * v_206;
                            cond_10 = v_694;
                        }
                        v_695 = cond_9 + cond_10;
                        v_696 = 1.0f - v_192;
                        v_697 = v_577 * v_696;
                        v_698 = v_695 * v_192;
                        v_699 = v_697 + v_698;
                        res_1 = v_699;
                    }
                    res = res_1;
                }
                while (true) {
                    if (v_11) {
                        while (true) {
                            v_700 = as_type<uint>(res);
                            v_701 = v_700 >> 16u;
                            v_702 = v_701 & 32768u;
                            v_703 = v_700 & 2147483647u;
                            v_704 = v_703 > 2139095040u;
                            if (v_704) {
                                v_705 = v_702 | 32256u;
                                FloatToHalf_ret = v_705;
                                break;
                            }
                            v_706 = v_703 >= 1199566848u;
                            if (v_706) {
                                v_707 = v_702 | 31744u;
                                FloatToHalf_ret = v_707;
                                break;
                            }
                            v_708 = v_703 < 855638017u;
                            if (v_708) {
                                FloatToHalf_ret = v_702;
                                break;
                            }
                            v_709 = v_703 >> 23u;
                            v_710 = v_709 < 113u;
                            if (v_710) {
                                v_711 = v_703 & 8388607u;
                                v_712 = v_711 | 8388608u;
                                v_713 = 126u - v_709;
                                v_714 = v_713 & 31u;
                                v_715 = v_712 >> ((v_714 & 31u));
                                v_716 = 1u << ((v_714 & 31u));
                                v_717 = v_716 - 1u;
                                v_718 = v_712 & v_717;
                                v_719 = v_713 - 1u;
                                v_720 = v_719 & 31u;
                                v_721 = 1u << ((v_720 & 31u));
                                v_722 = v_718 > v_721;
                                if (v_722) {
                                    sc_23 = v_722;
                                } else {
                                    v_723 = v_718 == v_721;
                                    if (v_723) {
                                        v_724 = v_715 & 1u;
                                        v_725 = v_724 != 0u;
                                        sc_24 = v_725;
                                    } else {
                                        sc_24 = v_723;
                                    }
                                    sc_23 = sc_24;
                                }
                                if (sc_23) {
                                    v_726 = v_715 + 1u;
                                    q = v_726;
                                } else {
                                    q = v_715;
                                }
                                v_727 = v_702 | q;
                                FloatToHalf_ret = v_727;
                                break;
                            }
                            v_728 = v_703 & 8388607u;
                            v_729 = v_709 - 112u;
                            v_730 = v_729 << 10u;
                            v_731 = v_728 >> 13u;
                            v_732 = v_730 | v_731;
                            v_733 = v_728 & 8191u;
                            v_734 = v_733 > 4096u;
                            if (v_734) {
                                sc_25 = v_734;
                            } else {
                                v_735 = v_733 == 4096u;
                                if (v_735) {
                                    v_736 = v_732 & 1u;
                                    v_737 = v_736 != 0u;
                                    sc_26 = v_737;
                                } else {
                                    sc_26 = v_735;
                                }
                                sc_25 = sc_26;
                            }
                            if (sc_25) {
                                v_738 = v_732 + 1u;
                                q_1 = v_738;
                            } else {
                                q_1 = v_732;
                            }
                            v_739 = v_702 | q_1;
                            FloatToHalf_ret = v_739;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_740 = v_10 == 2u;
                    if (v_740) {
                        while (true) {
                            v_741 = as_type<uint>(res);
                            v_742 = v_741 & 2139095040u;
                            v_743 = v_742 == 2139095040u;
                            if (v_743) {
                                v_744 = v_741 & 8388607u;
                                v_745 = v_744 != 0u;
                                sc_27 = v_745;
                            } else {
                                sc_27 = v_743;
                            }
                            if (sc_27) {
                                v_746 = v_741 >> 16u;
                                v_747 = v_746 | 64u;
                                v_748 = v_747 & 65535u;
                                FloatToBF16_ret = v_748;
                                break;
                            }
                            v_749 = v_741 + 32767u;
                            v_750 = v_741 >> 16u;
                            v_751 = v_750 & 1u;
                            v_752 = v_749 + v_751;
                            v_753 = v_752 >> 16u;
                            FloatToBF16_ret = v_753;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_754 = as_type<uint>(res);
                    FloatToBits_ret = v_754;
                    break;
                }
                OneResize_ret = FloatToBits_ret;
                break;
            }
            if (v_24) {
                v_755 = TSize_ret * 8u;
                v_756 = l * v_755;
                v_757 = TSize_ret == 2u;
                if (v_757) {
                    cond_11 = 65535u;
                } else {
                    cond_11 = 255u;
                }
                v_758 = v_756 & 31u;
                v_759 = cond_11 << ((v_758 & 31u));
                v_760 = ~v_759;
                v_761 = word & v_760;
                v_762 = OneResize_ret << ((v_758 & 31u));
                v_763 = v_762 & v_759;
                v_764 = v_761 | v_763;
                cond_12 = v_764;
            } else {
                cond_12 = OneResize_ret;
            }
            word_1 = cond_12;
            v_36 = l + 1u;
            word = word_1;
            l = v_36;
        }
        v_765 = v_19 * 4u;
        v_766 = v_765 >> 2u;
        RO.data[v_766] = word;
        break;
    }
    return;
}

