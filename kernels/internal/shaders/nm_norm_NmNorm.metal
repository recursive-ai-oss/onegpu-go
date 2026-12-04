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
    threadgroup array<float, 256> nsh;
    thread uint3 NmNorm_gid = uint3(NmNorm_gid_in);
    thread uint3 NmNorm_tid = uint3(NmNorm_tid_in);
    uint3 v;
    uint3 v_1;
    uint v_2;
    uint v_3;
    uint v_4;
    uint v_5;
    uint v_6;
    uint v_7;
    uint v_8;
    float v_9;
    uint v_10;
    bool v_11;
    float s;
    uint k;
    bool v_12;
    uint v_13;
    uint v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    bool v_18;
    bool sc;
    bool v_19;
    uint TSize_ret;
    bool v_20;
    bool sc_1;
    bool v_21;
    bool v_22;
    bool v_23;
    uint v_24;
    uint v_25;
    uint v_26;
    uint LoadBits_ret;
    bool v_27;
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
    bool v_51;
    uint v_52;
    uint v_53;
    uint v_54;
    float v_55;
    float HalfToFloat_ret;
    bool v_56;
    bool v_57;
    float v_58;
    float v_59;
    float v_60;
    uint v_61;
    uint v_62;
    float v_63;
    uint v_64;
    uint v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    float v_69;
    float BitsToFloat_ret;
    bool v_70;
    uint v_71;
    float v_72;
    float v_73;
    float v_74;
    uint v_75;
    uint s_1;
    bool v_76;
    bool v_77;
    float v_78;
    uint v_79;
    float v_80;
    float v_81;
    uint v_82;
    float v_83;
    float v_84;
    float mean;
    float q;
    uint k_1;
    bool v_85;
    uint v_86;
    uint v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    bool v_91;
    bool sc_2;
    bool v_92;
    uint TSize_ret_1;
    bool v_93;
    bool sc_3;
    bool v_94;
    bool v_95;
    bool v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint LoadBits_ret_1;
    bool v_100;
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
    uint v_117;
    uint v_118;
    uint v_119;
    uint v_120;
    uint v_121;
    uint v_122;
    uint v_123;
    bool v_124;
    uint v_125;
    uint v_126;
    uint v_127;
    float v_128;
    float HalfToFloat_ret_1;
    bool v_129;
    bool v_130;
    float v_131;
    float v_132;
    float v_133;
    uint v_134;
    uint v_135;
    float v_136;
    uint v_137;
    uint v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    float v_142;
    float BitsToFloat_ret_1;
    bool v_143;
    uint v_144;
    float v_145;
    float v_146;
    bool v_147;
    float cond;
    float v_148;
    float v_149;
    float v_150;
    uint v_151;
    uint s_2;
    bool v_152;
    bool v_153;
    float v_154;
    uint v_155;
    float v_156;
    float v_157;
    uint v_158;
    float v_159;
    float v_160;
    float v_161;
    float v_162;
    float v_163;
    float v_164;
    uint v_165;
    uint v_166;
    uint v_167;
    uint v_168;
    bool v_169;
    bool sc_4;
    bool v_170;
    uint TSize_ret_2;
    bool v_171;
    bool sc_5;
    bool v_172;
    bool v_173;
    bool v_174;
    uint v_175;
    uint k_2;
    bool v_176;
    uint v_177;
    uint v_178;
    uint v_179;
    bool sc_6;
    bool v_180;
    uint TSize_ret_3;
    bool v_181;
    bool sc_7;
    bool v_182;
    bool v_183;
    bool v_184;
    uint v_185;
    uint v_186;
    uint v_187;
    uint LoadBits_ret_2;
    bool v_188;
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
    bool v_212;
    uint v_213;
    uint v_214;
    uint v_215;
    float v_216;
    float HalfToFloat_ret_2;
    bool v_217;
    bool v_218;
    float v_219;
    float v_220;
    float v_221;
    uint v_222;
    uint v_223;
    float v_224;
    uint v_225;
    uint v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    float v_230;
    float BitsToFloat_ret_2;
    bool v_231;
    uint v_232;
    float v_233;
    float v_234;
    bool v_235;
    float cond_1;
    float v_236;
    float v_237;
    uint v_238;
    bool v_239;
    uint v_240;
    uint v_241;
    bool sc_8;
    bool v_242;
    uint TSize_ret_4;
    bool v_243;
    bool sc_9;
    bool v_244;
    bool v_245;
    bool v_246;
    uint v_247;
    uint v_248;
    uint v_249;
    uint LoadBits_ret_3;
    bool v_250;
    uint v_251;
    uint v_252;
    uint v_253;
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
    bool v_274;
    uint v_275;
    uint v_276;
    uint v_277;
    float v_278;
    float HalfToFloat_ret_3;
    bool v_279;
    bool v_280;
    float v_281;
    float v_282;
    float v_283;
    uint v_284;
    uint v_285;
    float v_286;
    uint v_287;
    uint v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    float v_292;
    float BitsToFloat_ret_3;
    bool v_293;
    uint v_294;
    float v_295;
    float v_296;
    float v_297;
    float y;
    uint v_298;
    bool v_299;
    bool sc_10;
    uint v_300;
    uint v_301;
    bool sc_11;
    bool v_302;
    uint TSize_ret_5;
    bool v_303;
    bool sc_12;
    bool v_304;
    bool v_305;
    bool v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint LoadBits_ret_4;
    bool v_310;
    uint v_311;
    uint v_312;
    uint v_313;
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
    bool v_334;
    uint v_335;
    uint v_336;
    uint v_337;
    float v_338;
    float HalfToFloat_ret_4;
    bool v_339;
    bool v_340;
    float v_341;
    float v_342;
    float v_343;
    uint v_344;
    uint v_345;
    float v_346;
    uint v_347;
    uint v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    float v_352;
    float BitsToFloat_ret_4;
    bool v_353;
    uint v_354;
    float v_355;
    float v_356;
    float v_357;
    float y_1;
    uint v_358;
    uint v_359;
    uint v_360;
    uint v_361;
    bool v_362;
    uint v_363;
    uint FloatToHalf_ret;
    bool v_364;
    uint v_365;
    bool v_366;
    uint v_367;
    bool v_368;
    uint v_369;
    uint v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    bool v_380;
    bool sc_13;
    bool v_381;
    uint v_382;
    bool v_383;
    bool sc_14;
    uint v_384;
    uint q_1;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    bool v_392;
    bool sc_15;
    bool v_393;
    uint v_394;
    bool v_395;
    bool sc_16;
    uint v_396;
    uint q_2;
    uint v_397;
    uint FloatToBits_ret;
    bool v_398;
    uint v_399;
    uint v_400;
    bool v_401;
    uint v_402;
    bool v_403;
    bool sc_17;
    uint v_404;
    uint v_405;
    uint v_406;
    uint FloatToBF16_ret;
    uint v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    bool sc_18;
    bool v_415;
    uint TSize_ret_6;
    bool v_416;
    bool sc_19;
    bool v_417;
    bool v_418;
    bool v_419;
    uint v_420;
    uint v_421;
    uint v_422;
    uint LoadBits_ret_5;
    bool v_423;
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
    bool v_447;
    uint v_448;
    uint v_449;
    uint v_450;
    float v_451;
    float HalfToFloat_ret_5;
    bool v_452;
    bool v_453;
    float v_454;
    float v_455;
    float v_456;
    uint v_457;
    uint v_458;
    float v_459;
    uint v_460;
    uint v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    float v_465;
    float BitsToFloat_ret_5;
    bool v_466;
    uint v_467;
    float v_468;
    float v_469;
    float cond_2;
    float v_470;
    float v_471;
    uint v_472;
    uint v_473;
    bool sc_20;
    bool v_474;
    uint TSize_ret_7;
    bool v_475;
    bool sc_21;
    bool v_476;
    bool v_477;
    bool v_478;
    uint v_479;
    uint v_480;
    uint v_481;
    uint LoadBits_ret_6;
    bool v_482;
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
    uint v_507;
    uint v_508;
    uint v_509;
    float v_510;
    float HalfToFloat_ret_6;
    bool v_511;
    bool v_512;
    float v_513;
    float v_514;
    float v_515;
    uint v_516;
    uint v_517;
    float v_518;
    uint v_519;
    uint v_520;
    uint v_521;
    uint v_522;
    uint v_523;
    float v_524;
    float BitsToFloat_ret_6;
    bool v_525;
    uint v_526;
    float v_527;
    float v_528;
    float v_529;
    float y_2;
    bool sc_22;
    uint v_530;
    uint v_531;
    bool sc_23;
    bool v_532;
    uint TSize_ret_8;
    bool v_533;
    bool sc_24;
    bool v_534;
    bool v_535;
    bool v_536;
    uint v_537;
    uint v_538;
    uint v_539;
    uint LoadBits_ret_7;
    bool v_540;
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
    bool v_564;
    uint v_565;
    uint v_566;
    uint v_567;
    float v_568;
    float HalfToFloat_ret_7;
    bool v_569;
    bool v_570;
    float v_571;
    float v_572;
    float v_573;
    uint v_574;
    uint v_575;
    float v_576;
    uint v_577;
    uint v_578;
    uint v_579;
    uint v_580;
    uint v_581;
    float v_582;
    float BitsToFloat_ret_7;
    bool v_583;
    uint v_584;
    float v_585;
    float v_586;
    float v_587;
    float y_3;
    uint v_588;
    uint v_589;
    uint v_590;
    uint v_591;
    bool v_592;
    uint v_593;
    uint FloatToHalf_ret_1;
    bool v_594;
    uint v_595;
    bool v_596;
    uint v_597;
    bool v_598;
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
    bool v_610;
    bool sc_25;
    bool v_611;
    uint v_612;
    bool v_613;
    bool sc_26;
    uint v_614;
    uint q_3;
    uint v_615;
    uint v_616;
    uint v_617;
    uint v_618;
    uint v_619;
    uint v_620;
    uint v_621;
    bool v_622;
    bool sc_27;
    bool v_623;
    uint v_624;
    bool v_625;
    bool sc_28;
    uint v_626;
    uint q_4;
    uint v_627;
    uint FloatToBits_ret_1;
    bool v_628;
    uint v_629;
    uint v_630;
    bool v_631;
    uint v_632;
    bool v_633;
    bool sc_29;
    uint v_634;
    uint v_635;
    uint v_636;
    uint FloatToBF16_ret_1;
    uint v_637;
    uint v_638;
    uint v_639;
    uint v_640;
    uint v_641;
    uint v_642;
    uint v_643;
    uint v_644;
    uint v_645;
    uint v_646;
    uint v_647;
    uint v_648;
    uint k_3;
    bool v_649;
    uint v_650;
    uint v_651;
    uint v_652;
    uint v_653;
    uint v_654;
    uint v_655;
    bool sc_30;
    bool v_656;
    uint TSize_ret_9;
    bool v_657;
    bool sc_31;
    bool v_658;
    bool v_659;
    bool v_660;
    uint v_661;
    uint v_662;
    uint v_663;
    uint LoadBits_ret_8;
    bool v_664;
    uint v_665;
    uint v_666;
    uint v_667;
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
    bool v_688;
    uint v_689;
    uint v_690;
    uint v_691;
    float v_692;
    float HalfToFloat_ret_8;
    bool v_693;
    bool v_694;
    float v_695;
    float v_696;
    float v_697;
    uint v_698;
    uint v_699;
    float v_700;
    uint v_701;
    uint v_702;
    uint v_703;
    uint v_704;
    uint v_705;
    float v_706;
    float BitsToFloat_ret_8;
    bool v_707;
    uint v_708;
    float v_709;
    float v_710;
    bool v_711;
    float cond_3;
    float v_712;
    float v_713;
    uint v_714;
    bool v_715;
    uint v_716;
    uint v_717;
    bool sc_32;
    bool v_718;
    uint TSize_ret_10;
    bool v_719;
    bool sc_33;
    bool v_720;
    bool v_721;
    bool v_722;
    uint v_723;
    uint v_724;
    uint v_725;
    uint LoadBits_ret_9;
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
    bool v_750;
    uint v_751;
    uint v_752;
    uint v_753;
    float v_754;
    float HalfToFloat_ret_9;
    bool v_755;
    bool v_756;
    float v_757;
    float v_758;
    float v_759;
    uint v_760;
    uint v_761;
    float v_762;
    uint v_763;
    uint v_764;
    uint v_765;
    uint v_766;
    uint v_767;
    float v_768;
    float BitsToFloat_ret_9;
    bool v_769;
    uint v_770;
    float v_771;
    float v_772;
    float v_773;
    float y_4;
    uint v_774;
    bool v_775;
    bool sc_34;
    uint v_776;
    uint v_777;
    bool sc_35;
    bool v_778;
    uint TSize_ret_11;
    bool v_779;
    bool sc_36;
    bool v_780;
    bool v_781;
    bool v_782;
    uint v_783;
    uint v_784;
    uint v_785;
    uint LoadBits_ret_10;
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
    float HalfToFloat_ret_10;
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
    float BitsToFloat_ret_10;
    bool v_829;
    uint v_830;
    float v_831;
    float v_832;
    float v_833;
    float y_5;
    uint v_834;
    uint v_835;
    v = NmNorm_gid;
    v_1 = NmNorm_tid;
    while (true) {
        v_2 = v.y;
        v_3 = np.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = np.len;
        v_9 = float(v_8);
        v_10 = np.rms;
        v_11 = v_10 == 0u;
        if (v_11) {
            s = 0.0f;
            k = v_7;
            while (true) {
                v_12 = k < v_8;
                if (!(v_12)) {
                    break;
                }
                v_13 = np.ty;
                v_14 = np.xoff;
                v_15 = v_6 * v_8;
                v_16 = v_14 + v_15;
                v_17 = v_16 + k;
                while (true) {
                    v_18 = v_13 == 1u;
                    if (v_18) {
                        sc = v_18;
                    } else {
                        v_19 = v_13 == 2u;
                        sc = v_19;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_20 = v_13 == 6u;
                    if (v_20) {
                        sc_1 = v_20;
                    } else {
                        v_21 = v_13 == 7u;
                        sc_1 = v_21;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_22 = v_13 == 5u;
                    if (v_22) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_23 = TSize_ret == 4u;
                    if (v_23) {
                        v_24 = v_17 * 4u;
                        v_25 = v_24 >> 2u;
                        v_26 = NX.data[v_25];
                        LoadBits_ret = v_26;
                        break;
                    }
                    v_27 = TSize_ret == 2u;
                    if (v_27) {
                        v_28 = v_17 >> 1u;
                        v_29 = v_28 * 4u;
                        v_30 = v_29 >> 2u;
                        v_31 = NX.data[v_30];
                        v_32 = v_17 & 1u;
                        v_33 = v_32 * 16u;
                        v_34 = v_33 & 31u;
                        v_35 = v_31 >> ((v_34 & 31u));
                        v_36 = v_35 & 65535u;
                        LoadBits_ret = v_36;
                        break;
                    }
                    v_37 = v_17 >> 2u;
                    v_38 = v_37 * 4u;
                    v_39 = v_38 >> 2u;
                    v_40 = NX.data[v_39];
                    v_41 = v_17 & 3u;
                    v_42 = v_41 * 8u;
                    v_43 = v_42 & 31u;
                    v_44 = v_40 >> ((v_43 & 31u));
                    v_45 = v_44 & 255u;
                    LoadBits_ret = v_45;
                    break;
                }
                while (true) {
                    if (v_18) {
                        while (true) {
                            v_46 = LoadBits_ret & 32768u;
                            v_47 = v_46 << 16u;
                            v_48 = LoadBits_ret >> 10u;
                            v_49 = v_48 & 31u;
                            v_50 = LoadBits_ret & 1023u;
                            v_51 = v_49 == 31u;
                            if (v_51) {
                                v_52 = v_47 | 2139095040u;
                                v_53 = v_50 << 13u;
                                v_54 = v_52 | v_53;
                                v_55 = as_type<float>(v_54);
                                HalfToFloat_ret = v_55;
                                break;
                            }
                            v_56 = v_49 == 0u;
                            if (v_56) {
                                v_57 = v_50 == 0u;
                                if (v_57) {
                                    v_58 = as_type<float>(v_47);
                                    HalfToFloat_ret = v_58;
                                    break;
                                }
                                v_59 = float(v_50);
                                v_60 = v_59 * (5.9604645e-08f);
                                v_61 = as_type<uint>(v_60);
                                v_62 = v_61 | v_47;
                                v_63 = as_type<float>(v_62);
                                HalfToFloat_ret = v_63;
                                break;
                            }
                            v_64 = v_49 + 112u;
                            v_65 = v_64 << 23u;
                            v_66 = v_47 | v_65;
                            v_67 = v_50 << 13u;
                            v_68 = v_66 | v_67;
                            v_69 = as_type<float>(v_68);
                            HalfToFloat_ret = v_69;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_70 = v_13 == 2u;
                    if (v_70) {
                        v_71 = LoadBits_ret << 16u;
                        v_72 = as_type<float>(v_71);
                        BitsToFloat_ret = v_72;
                        break;
                    }
                    v_73 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_73;
                    break;
                }
                v_74 = s + BitsToFloat_ret;
                v_75 = k + 256u;
                s = v_74;
                k = v_75;
            }
            nsh[v_7] = s;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s_1 = 128u;
            while (true) {
                v_76 = s_1 > 0u;
                if (!(v_76)) {
                    break;
                }
                v_77 = v_7 < s_1;
                if (v_77) {
                    v_78 = nsh[v_7];
                    v_79 = v_7 + s_1;
                    v_80 = nsh[v_79];
                    v_81 = v_78 + v_80;
                    nsh[v_7] = v_81;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_82 = s_1 >> 1u;
                s_1 = v_82;
            }
            v_83 = nsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_84 = v_83 / v_9;
            mean = v_84;
        } else {
            mean = 0.0f;
        }
        q = 0.0f;
        k_1 = v_7;
        while (true) {
            v_85 = k_1 < v_8;
            if (!(v_85)) {
                break;
            }
            v_86 = np.ty;
            v_87 = np.xoff;
            v_88 = v_6 * v_8;
            v_89 = v_87 + v_88;
            v_90 = v_89 + k_1;
            while (true) {
                v_91 = v_86 == 1u;
                if (v_91) {
                    sc_2 = v_91;
                } else {
                    v_92 = v_86 == 2u;
                    sc_2 = v_92;
                }
                if (sc_2) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_93 = v_86 == 6u;
                if (v_93) {
                    sc_3 = v_93;
                } else {
                    v_94 = v_86 == 7u;
                    sc_3 = v_94;
                }
                if (sc_3) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_95 = v_86 == 5u;
                if (v_95) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_96 = TSize_ret_1 == 4u;
                if (v_96) {
                    v_97 = v_90 * 4u;
                    v_98 = v_97 >> 2u;
                    v_99 = NX.data[v_98];
                    LoadBits_ret_1 = v_99;
                    break;
                }
                v_100 = TSize_ret_1 == 2u;
                if (v_100) {
                    v_101 = v_90 >> 1u;
                    v_102 = v_101 * 4u;
                    v_103 = v_102 >> 2u;
                    v_104 = NX.data[v_103];
                    v_105 = v_90 & 1u;
                    v_106 = v_105 * 16u;
                    v_107 = v_106 & 31u;
                    v_108 = v_104 >> ((v_107 & 31u));
                    v_109 = v_108 & 65535u;
                    LoadBits_ret_1 = v_109;
                    break;
                }
                v_110 = v_90 >> 2u;
                v_111 = v_110 * 4u;
                v_112 = v_111 >> 2u;
                v_113 = NX.data[v_112];
                v_114 = v_90 & 3u;
                v_115 = v_114 * 8u;
                v_116 = v_115 & 31u;
                v_117 = v_113 >> ((v_116 & 31u));
                v_118 = v_117 & 255u;
                LoadBits_ret_1 = v_118;
                break;
            }
            while (true) {
                if (v_91) {
                    while (true) {
                        v_119 = LoadBits_ret_1 & 32768u;
                        v_120 = v_119 << 16u;
                        v_121 = LoadBits_ret_1 >> 10u;
                        v_122 = v_121 & 31u;
                        v_123 = LoadBits_ret_1 & 1023u;
                        v_124 = v_122 == 31u;
                        if (v_124) {
                            v_125 = v_120 | 2139095040u;
                            v_126 = v_123 << 13u;
                            v_127 = v_125 | v_126;
                            v_128 = as_type<float>(v_127);
                            HalfToFloat_ret_1 = v_128;
                            break;
                        }
                        v_129 = v_122 == 0u;
                        if (v_129) {
                            v_130 = v_123 == 0u;
                            if (v_130) {
                                v_131 = as_type<float>(v_120);
                                HalfToFloat_ret_1 = v_131;
                                break;
                            }
                            v_132 = float(v_123);
                            v_133 = v_132 * (5.9604645e-08f);
                            v_134 = as_type<uint>(v_133);
                            v_135 = v_134 | v_120;
                            v_136 = as_type<float>(v_135);
                            HalfToFloat_ret_1 = v_136;
                            break;
                        }
                        v_137 = v_122 + 112u;
                        v_138 = v_137 << 23u;
                        v_139 = v_120 | v_138;
                        v_140 = v_123 << 13u;
                        v_141 = v_139 | v_140;
                        v_142 = as_type<float>(v_141);
                        HalfToFloat_ret_1 = v_142;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_143 = v_86 == 2u;
                if (v_143) {
                    v_144 = LoadBits_ret_1 << 16u;
                    v_145 = as_type<float>(v_144);
                    BitsToFloat_ret_1 = v_145;
                    break;
                }
                v_146 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_146;
                break;
            }
            v_147 = v_10 != 0u;
            if (v_147) {
                cond = BitsToFloat_ret_1;
            } else {
                v_148 = BitsToFloat_ret_1 - mean;
                cond = v_148;
            }
            v_149 = cond * cond;
            v_150 = q + v_149;
            v_151 = k_1 + 256u;
            q = v_150;
            k_1 = v_151;
        }
        nsh[v_7] = q;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s_2 = 128u;
        while (true) {
            v_152 = s_2 > 0u;
            if (!(v_152)) {
                break;
            }
            v_153 = v_7 < s_2;
            if (v_153) {
                v_154 = nsh[v_7];
                v_155 = v_7 + s_2;
                v_156 = nsh[v_155];
                v_157 = v_154 + v_156;
                nsh[v_7] = v_157;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_158 = s_2 >> 1u;
            s_2 = v_158;
        }
        v_159 = nsh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_160 = v_159 / v_9;
        v_161 = np.eps;
        v_162 = v_160 + v_161;
        v_163 = sqrt(v_162);
        v_164 = 1.0f / v_163;
        v_165 = np.ooff;
        v_166 = v_6 * v_8;
        v_167 = v_165 + v_166;
        v_168 = np.ty;
        while (true) {
            v_169 = v_168 == 1u;
            if (v_169) {
                sc_4 = v_169;
            } else {
                v_170 = v_168 == 2u;
                sc_4 = v_170;
            }
            if (sc_4) {
                TSize_ret_2 = 2u;
                break;
            }
            v_171 = v_168 == 6u;
            if (v_171) {
                sc_5 = v_171;
            } else {
                v_172 = v_168 == 7u;
                sc_5 = v_172;
            }
            if (sc_5) {
                TSize_ret_2 = 1u;
                break;
            }
            v_173 = v_168 == 5u;
            if (v_173) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        v_174 = TSize_ret_2 == 2u;
        if (v_174) {
            v_175 = 2u * v_7;
            k_2 = v_175;
            while (true) {
                v_176 = k_2 < v_8;
                if (!(v_176)) {
                    break;
                }
                v_177 = np.xoff;
                v_178 = v_177 + v_166;
                v_179 = v_178 + k_2;
                while (true) {
                    if (v_169) {
                        sc_6 = v_169;
                    } else {
                        v_180 = v_168 == 2u;
                        sc_6 = v_180;
                    }
                    if (sc_6) {
                        TSize_ret_3 = 2u;
                        break;
                    }
                    v_181 = v_168 == 6u;
                    if (v_181) {
                        sc_7 = v_181;
                    } else {
                        v_182 = v_168 == 7u;
                        sc_7 = v_182;
                    }
                    if (sc_7) {
                        TSize_ret_3 = 1u;
                        break;
                    }
                    v_183 = v_168 == 5u;
                    if (v_183) {
                        TSize_ret_3 = 8u;
                        break;
                    }
                    TSize_ret_3 = 4u;
                    break;
                }
                while (true) {
                    v_184 = TSize_ret_3 == 4u;
                    if (v_184) {
                        v_185 = v_179 * 4u;
                        v_186 = v_185 >> 2u;
                        v_187 = NX.data[v_186];
                        LoadBits_ret_2 = v_187;
                        break;
                    }
                    v_188 = TSize_ret_3 == 2u;
                    if (v_188) {
                        v_189 = v_179 >> 1u;
                        v_190 = v_189 * 4u;
                        v_191 = v_190 >> 2u;
                        v_192 = NX.data[v_191];
                        v_193 = v_179 & 1u;
                        v_194 = v_193 * 16u;
                        v_195 = v_194 & 31u;
                        v_196 = v_192 >> ((v_195 & 31u));
                        v_197 = v_196 & 65535u;
                        LoadBits_ret_2 = v_197;
                        break;
                    }
                    v_198 = v_179 >> 2u;
                    v_199 = v_198 * 4u;
                    v_200 = v_199 >> 2u;
                    v_201 = NX.data[v_200];
                    v_202 = v_179 & 3u;
                    v_203 = v_202 * 8u;
                    v_204 = v_203 & 31u;
                    v_205 = v_201 >> ((v_204 & 31u));
                    v_206 = v_205 & 255u;
                    LoadBits_ret_2 = v_206;
                    break;
                }
                while (true) {
                    if (v_169) {
                        while (true) {
                            v_207 = LoadBits_ret_2 & 32768u;
                            v_208 = v_207 << 16u;
                            v_209 = LoadBits_ret_2 >> 10u;
                            v_210 = v_209 & 31u;
                            v_211 = LoadBits_ret_2 & 1023u;
                            v_212 = v_210 == 31u;
                            if (v_212) {
                                v_213 = v_208 | 2139095040u;
                                v_214 = v_211 << 13u;
                                v_215 = v_213 | v_214;
                                v_216 = as_type<float>(v_215);
                                HalfToFloat_ret_2 = v_216;
                                break;
                            }
                            v_217 = v_210 == 0u;
                            if (v_217) {
                                v_218 = v_211 == 0u;
                                if (v_218) {
                                    v_219 = as_type<float>(v_208);
                                    HalfToFloat_ret_2 = v_219;
                                    break;
                                }
                                v_220 = float(v_211);
                                v_221 = v_220 * (5.9604645e-08f);
                                v_222 = as_type<uint>(v_221);
                                v_223 = v_222 | v_208;
                                v_224 = as_type<float>(v_223);
                                HalfToFloat_ret_2 = v_224;
                                break;
                            }
                            v_225 = v_210 + 112u;
                            v_226 = v_225 << 23u;
                            v_227 = v_208 | v_226;
                            v_228 = v_211 << 13u;
                            v_229 = v_227 | v_228;
                            v_230 = as_type<float>(v_229);
                            HalfToFloat_ret_2 = v_230;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_231 = v_168 == 2u;
                    if (v_231) {
                        v_232 = LoadBits_ret_2 << 16u;
                        v_233 = as_type<float>(v_232);
                        BitsToFloat_ret_2 = v_233;
                        break;
                    }
                    v_234 = as_type<float>(LoadBits_ret_2);
                    BitsToFloat_ret_2 = v_234;
                    break;
                }
                v_235 = v_10 != 0u;
                if (v_235) {
                    cond_1 = BitsToFloat_ret_2;
                } else {
                    v_236 = BitsToFloat_ret_2 - mean;
                    cond_1 = v_236;
                }
                v_237 = cond_1 * v_164;
                v_238 = np.hasScale;
                v_239 = v_238 != 0u;
                if (v_239) {
                    v_240 = np.soff;
                    v_241 = v_240 + k_2;
                    while (true) {
                        if (v_169) {
                            sc_8 = v_169;
                        } else {
                            v_242 = v_168 == 2u;
                            sc_8 = v_242;
                        }
                        if (sc_8) {
                            TSize_ret_4 = 2u;
                            break;
                        }
                        v_243 = v_168 == 6u;
                        if (v_243) {
                            sc_9 = v_243;
                        } else {
                            v_244 = v_168 == 7u;
                            sc_9 = v_244;
                        }
                        if (sc_9) {
                            TSize_ret_4 = 1u;
                            break;
                        }
                        v_245 = v_168 == 5u;
                        if (v_245) {
                            TSize_ret_4 = 8u;
                            break;
                        }
                        TSize_ret_4 = 4u;
                        break;
                    }
                    while (true) {
                        v_246 = TSize_ret_4 == 4u;
                        if (v_246) {
                            v_247 = v_241 * 4u;
                            v_248 = v_247 >> 2u;
                            v_249 = NS.data[v_248];
                            LoadBits_ret_3 = v_249;
                            break;
                        }
                        v_250 = TSize_ret_4 == 2u;
                        if (v_250) {
                            v_251 = v_241 >> 1u;
                            v_252 = v_251 * 4u;
                            v_253 = v_252 >> 2u;
                            v_254 = NS.data[v_253];
                            v_255 = v_241 & 1u;
                            v_256 = v_255 * 16u;
                            v_257 = v_256 & 31u;
                            v_258 = v_254 >> ((v_257 & 31u));
                            v_259 = v_258 & 65535u;
                            LoadBits_ret_3 = v_259;
                            break;
                        }
                        v_260 = v_241 >> 2u;
                        v_261 = v_260 * 4u;
                        v_262 = v_261 >> 2u;
                        v_263 = NS.data[v_262];
                        v_264 = v_241 & 3u;
                        v_265 = v_264 * 8u;
                        v_266 = v_265 & 31u;
                        v_267 = v_263 >> ((v_266 & 31u));
                        v_268 = v_267 & 255u;
                        LoadBits_ret_3 = v_268;
                        break;
                    }
                    while (true) {
                        if (v_169) {
                            while (true) {
                                v_269 = LoadBits_ret_3 & 32768u;
                                v_270 = v_269 << 16u;
                                v_271 = LoadBits_ret_3 >> 10u;
                                v_272 = v_271 & 31u;
                                v_273 = LoadBits_ret_3 & 1023u;
                                v_274 = v_272 == 31u;
                                if (v_274) {
                                    v_275 = v_270 | 2139095040u;
                                    v_276 = v_273 << 13u;
                                    v_277 = v_275 | v_276;
                                    v_278 = as_type<float>(v_277);
                                    HalfToFloat_ret_3 = v_278;
                                    break;
                                }
                                v_279 = v_272 == 0u;
                                if (v_279) {
                                    v_280 = v_273 == 0u;
                                    if (v_280) {
                                        v_281 = as_type<float>(v_270);
                                        HalfToFloat_ret_3 = v_281;
                                        break;
                                    }
                                    v_282 = float(v_273);
                                    v_283 = v_282 * (5.9604645e-08f);
                                    v_284 = as_type<uint>(v_283);
                                    v_285 = v_284 | v_270;
                                    v_286 = as_type<float>(v_285);
                                    HalfToFloat_ret_3 = v_286;
                                    break;
                                }
                                v_287 = v_272 + 112u;
                                v_288 = v_287 << 23u;
                                v_289 = v_270 | v_288;
                                v_290 = v_273 << 13u;
                                v_291 = v_289 | v_290;
                                v_292 = as_type<float>(v_291);
                                HalfToFloat_ret_3 = v_292;
                                break;
                            }
                            BitsToFloat_ret_3 = HalfToFloat_ret_3;
                            break;
                        }
                        v_293 = v_168 == 2u;
                        if (v_293) {
                            v_294 = LoadBits_ret_3 << 16u;
                            v_295 = as_type<float>(v_294);
                            BitsToFloat_ret_3 = v_295;
                            break;
                        }
                        v_296 = as_type<float>(LoadBits_ret_3);
                        BitsToFloat_ret_3 = v_296;
                        break;
                    }
                    v_297 = v_237 * BitsToFloat_ret_3;
                    y = v_297;
                } else {
                    y = v_237;
                }
                v_298 = np.hasBias;
                v_299 = v_298 != 0u;
                if (v_299) {
                    sc_10 = v_11;
                } else {
                    sc_10 = v_299;
                }
                if (sc_10) {
                    v_300 = np.boff;
                    v_301 = v_300 + k_2;
                    while (true) {
                        if (v_169) {
                            sc_11 = v_169;
                        } else {
                            v_302 = v_168 == 2u;
                            sc_11 = v_302;
                        }
                        if (sc_11) {
                            TSize_ret_5 = 2u;
                            break;
                        }
                        v_303 = v_168 == 6u;
                        if (v_303) {
                            sc_12 = v_303;
                        } else {
                            v_304 = v_168 == 7u;
                            sc_12 = v_304;
                        }
                        if (sc_12) {
                            TSize_ret_5 = 1u;
                            break;
                        }
                        v_305 = v_168 == 5u;
                        if (v_305) {
                            TSize_ret_5 = 8u;
                            break;
                        }
                        TSize_ret_5 = 4u;
                        break;
                    }
                    while (true) {
                        v_306 = TSize_ret_5 == 4u;
                        if (v_306) {
                            v_307 = v_301 * 4u;
                            v_308 = v_307 >> 2u;
                            v_309 = NB.data[v_308];
                            LoadBits_ret_4 = v_309;
                            break;
                        }
                        v_310 = TSize_ret_5 == 2u;
                        if (v_310) {
                            v_311 = v_301 >> 1u;
                            v_312 = v_311 * 4u;
                            v_313 = v_312 >> 2u;
                            v_314 = NB.data[v_313];
                            v_315 = v_301 & 1u;
                            v_316 = v_315 * 16u;
                            v_317 = v_316 & 31u;
                            v_318 = v_314 >> ((v_317 & 31u));
                            v_319 = v_318 & 65535u;
                            LoadBits_ret_4 = v_319;
                            break;
                        }
                        v_320 = v_301 >> 2u;
                        v_321 = v_320 * 4u;
                        v_322 = v_321 >> 2u;
                        v_323 = NB.data[v_322];
                        v_324 = v_301 & 3u;
                        v_325 = v_324 * 8u;
                        v_326 = v_325 & 31u;
                        v_327 = v_323 >> ((v_326 & 31u));
                        v_328 = v_327 & 255u;
                        LoadBits_ret_4 = v_328;
                        break;
                    }
                    while (true) {
                        if (v_169) {
                            while (true) {
                                v_329 = LoadBits_ret_4 & 32768u;
                                v_330 = v_329 << 16u;
                                v_331 = LoadBits_ret_4 >> 10u;
                                v_332 = v_331 & 31u;
                                v_333 = LoadBits_ret_4 & 1023u;
                                v_334 = v_332 == 31u;
                                if (v_334) {
                                    v_335 = v_330 | 2139095040u;
                                    v_336 = v_333 << 13u;
                                    v_337 = v_335 | v_336;
                                    v_338 = as_type<float>(v_337);
                                    HalfToFloat_ret_4 = v_338;
                                    break;
                                }
                                v_339 = v_332 == 0u;
                                if (v_339) {
                                    v_340 = v_333 == 0u;
                                    if (v_340) {
                                        v_341 = as_type<float>(v_330);
                                        HalfToFloat_ret_4 = v_341;
                                        break;
                                    }
                                    v_342 = float(v_333);
                                    v_343 = v_342 * (5.9604645e-08f);
                                    v_344 = as_type<uint>(v_343);
                                    v_345 = v_344 | v_330;
                                    v_346 = as_type<float>(v_345);
                                    HalfToFloat_ret_4 = v_346;
                                    break;
                                }
                                v_347 = v_332 + 112u;
                                v_348 = v_347 << 23u;
                                v_349 = v_330 | v_348;
                                v_350 = v_333 << 13u;
                                v_351 = v_349 | v_350;
                                v_352 = as_type<float>(v_351);
                                HalfToFloat_ret_4 = v_352;
                                break;
                            }
                            BitsToFloat_ret_4 = HalfToFloat_ret_4;
                            break;
                        }
                        v_353 = v_168 == 2u;
                        if (v_353) {
                            v_354 = LoadBits_ret_4 << 16u;
                            v_355 = as_type<float>(v_354);
                            BitsToFloat_ret_4 = v_355;
                            break;
                        }
                        v_356 = as_type<float>(LoadBits_ret_4);
                        BitsToFloat_ret_4 = v_356;
                        break;
                    }
                    v_357 = y + BitsToFloat_ret_4;
                    y_1 = v_357;
                } else {
                    y_1 = y;
                }
                while (true) {
                    if (v_169) {
                        while (true) {
                            v_358 = as_type<uint>(y_1);
                            v_359 = v_358 >> 16u;
                            v_360 = v_359 & 32768u;
                            v_361 = v_358 & 2147483647u;
                            v_362 = v_361 > 2139095040u;
                            if (v_362) {
                                v_363 = v_360 | 32256u;
                                FloatToHalf_ret = v_363;
                                break;
                            }
                            v_364 = v_361 >= 1199566848u;
                            if (v_364) {
                                v_365 = v_360 | 31744u;
                                FloatToHalf_ret = v_365;
                                break;
                            }
                            v_366 = v_361 < 855638017u;
                            if (v_366) {
                                FloatToHalf_ret = v_360;
                                break;
                            }
                            v_367 = v_361 >> 23u;
                            v_368 = v_367 < 113u;
                            if (v_368) {
                                v_369 = v_361 & 8388607u;
                                v_370 = v_369 | 8388608u;
                                v_371 = 126u - v_367;
                                v_372 = v_371 & 31u;
                                v_373 = v_370 >> ((v_372 & 31u));
                                v_374 = 1u << ((v_372 & 31u));
                                v_375 = v_374 - 1u;
                                v_376 = v_370 & v_375;
                                v_377 = v_371 - 1u;
                                v_378 = v_377 & 31u;
                                v_379 = 1u << ((v_378 & 31u));
                                v_380 = v_376 > v_379;
                                if (v_380) {
                                    sc_13 = v_380;
                                } else {
                                    v_381 = v_376 == v_379;
                                    if (v_381) {
                                        v_382 = v_373 & 1u;
                                        v_383 = v_382 != 0u;
                                        sc_14 = v_383;
                                    } else {
                                        sc_14 = v_381;
                                    }
                                    sc_13 = sc_14;
                                }
                                if (sc_13) {
                                    v_384 = v_373 + 1u;
                                    q_1 = v_384;
                                } else {
                                    q_1 = v_373;
                                }
                                v_385 = v_360 | q_1;
                                FloatToHalf_ret = v_385;
                                break;
                            }
                            v_386 = v_361 & 8388607u;
                            v_387 = v_367 - 112u;
                            v_388 = v_387 << 10u;
                            v_389 = v_386 >> 13u;
                            v_390 = v_388 | v_389;
                            v_391 = v_386 & 8191u;
                            v_392 = v_391 > 4096u;
                            if (v_392) {
                                sc_15 = v_392;
                            } else {
                                v_393 = v_391 == 4096u;
                                if (v_393) {
                                    v_394 = v_390 & 1u;
                                    v_395 = v_394 != 0u;
                                    sc_16 = v_395;
                                } else {
                                    sc_16 = v_393;
                                }
                                sc_15 = sc_16;
                            }
                            if (sc_15) {
                                v_396 = v_390 + 1u;
                                q_2 = v_396;
                            } else {
                                q_2 = v_390;
                            }
                            v_397 = v_360 | q_2;
                            FloatToHalf_ret = v_397;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_398 = v_168 == 2u;
                    if (v_398) {
                        while (true) {
                            v_399 = as_type<uint>(y_1);
                            v_400 = v_399 & 2139095040u;
                            v_401 = v_400 == 2139095040u;
                            if (v_401) {
                                v_402 = v_399 & 8388607u;
                                v_403 = v_402 != 0u;
                                sc_17 = v_403;
                            } else {
                                sc_17 = v_401;
                            }
                            if (sc_17) {
                                v_404 = v_399 >> 16u;
                                v_405 = v_404 | 64u;
                                v_406 = v_405 & 65535u;
                                FloatToBF16_ret = v_406;
                                break;
                            }
                            v_407 = v_399 + 32767u;
                            v_408 = v_399 >> 16u;
                            v_409 = v_408 & 1u;
                            v_410 = v_407 + v_409;
                            v_411 = v_410 >> 16u;
                            FloatToBF16_ret = v_411;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_412 = as_type<uint>(y_1);
                    FloatToBits_ret = v_412;
                    break;
                }
                v_413 = k_2 + 1u;
                v_414 = v_178 + v_413;
                while (true) {
                    if (v_169) {
                        sc_18 = v_169;
                    } else {
                        v_415 = v_168 == 2u;
                        sc_18 = v_415;
                    }
                    if (sc_18) {
                        TSize_ret_6 = 2u;
                        break;
                    }
                    v_416 = v_168 == 6u;
                    if (v_416) {
                        sc_19 = v_416;
                    } else {
                        v_417 = v_168 == 7u;
                        sc_19 = v_417;
                    }
                    if (sc_19) {
                        TSize_ret_6 = 1u;
                        break;
                    }
                    v_418 = v_168 == 5u;
                    if (v_418) {
                        TSize_ret_6 = 8u;
                        break;
                    }
                    TSize_ret_6 = 4u;
                    break;
                }
                while (true) {
                    v_419 = TSize_ret_6 == 4u;
                    if (v_419) {
                        v_420 = v_414 * 4u;
                        v_421 = v_420 >> 2u;
                        v_422 = NX.data[v_421];
                        LoadBits_ret_5 = v_422;
                        break;
                    }
                    v_423 = TSize_ret_6 == 2u;
                    if (v_423) {
                        v_424 = v_414 >> 1u;
                        v_425 = v_424 * 4u;
                        v_426 = v_425 >> 2u;
                        v_427 = NX.data[v_426];
                        v_428 = v_414 & 1u;
                        v_429 = v_428 * 16u;
                        v_430 = v_429 & 31u;
                        v_431 = v_427 >> ((v_430 & 31u));
                        v_432 = v_431 & 65535u;
                        LoadBits_ret_5 = v_432;
                        break;
                    }
                    v_433 = v_414 >> 2u;
                    v_434 = v_433 * 4u;
                    v_435 = v_434 >> 2u;
                    v_436 = NX.data[v_435];
                    v_437 = v_414 & 3u;
                    v_438 = v_437 * 8u;
                    v_439 = v_438 & 31u;
                    v_440 = v_436 >> ((v_439 & 31u));
                    v_441 = v_440 & 255u;
                    LoadBits_ret_5 = v_441;
                    break;
                }
                while (true) {
                    if (v_169) {
                        while (true) {
                            v_442 = LoadBits_ret_5 & 32768u;
                            v_443 = v_442 << 16u;
                            v_444 = LoadBits_ret_5 >> 10u;
                            v_445 = v_444 & 31u;
                            v_446 = LoadBits_ret_5 & 1023u;
                            v_447 = v_445 == 31u;
                            if (v_447) {
                                v_448 = v_443 | 2139095040u;
                                v_449 = v_446 << 13u;
                                v_450 = v_448 | v_449;
                                v_451 = as_type<float>(v_450);
                                HalfToFloat_ret_5 = v_451;
                                break;
                            }
                            v_452 = v_445 == 0u;
                            if (v_452) {
                                v_453 = v_446 == 0u;
                                if (v_453) {
                                    v_454 = as_type<float>(v_443);
                                    HalfToFloat_ret_5 = v_454;
                                    break;
                                }
                                v_455 = float(v_446);
                                v_456 = v_455 * (5.9604645e-08f);
                                v_457 = as_type<uint>(v_456);
                                v_458 = v_457 | v_443;
                                v_459 = as_type<float>(v_458);
                                HalfToFloat_ret_5 = v_459;
                                break;
                            }
                            v_460 = v_445 + 112u;
                            v_461 = v_460 << 23u;
                            v_462 = v_443 | v_461;
                            v_463 = v_446 << 13u;
                            v_464 = v_462 | v_463;
                            v_465 = as_type<float>(v_464);
                            HalfToFloat_ret_5 = v_465;
                            break;
                        }
                        BitsToFloat_ret_5 = HalfToFloat_ret_5;
                        break;
                    }
                    v_466 = v_168 == 2u;
                    if (v_466) {
                        v_467 = LoadBits_ret_5 << 16u;
                        v_468 = as_type<float>(v_467);
                        BitsToFloat_ret_5 = v_468;
                        break;
                    }
                    v_469 = as_type<float>(LoadBits_ret_5);
                    BitsToFloat_ret_5 = v_469;
                    break;
                }
                if (v_235) {
                    cond_2 = BitsToFloat_ret_5;
                } else {
                    v_470 = BitsToFloat_ret_5 - mean;
                    cond_2 = v_470;
                }
                v_471 = cond_2 * v_164;
                if (v_239) {
                    v_472 = np.soff;
                    v_473 = v_472 + v_413;
                    while (true) {
                        if (v_169) {
                            sc_20 = v_169;
                        } else {
                            v_474 = v_168 == 2u;
                            sc_20 = v_474;
                        }
                        if (sc_20) {
                            TSize_ret_7 = 2u;
                            break;
                        }
                        v_475 = v_168 == 6u;
                        if (v_475) {
                            sc_21 = v_475;
                        } else {
                            v_476 = v_168 == 7u;
                            sc_21 = v_476;
                        }
                        if (sc_21) {
                            TSize_ret_7 = 1u;
                            break;
                        }
                        v_477 = v_168 == 5u;
                        if (v_477) {
                            TSize_ret_7 = 8u;
                            break;
                        }
                        TSize_ret_7 = 4u;
                        break;
                    }
                    while (true) {
                        v_478 = TSize_ret_7 == 4u;
                        if (v_478) {
                            v_479 = v_473 * 4u;
                            v_480 = v_479 >> 2u;
                            v_481 = NS.data[v_480];
                            LoadBits_ret_6 = v_481;
                            break;
                        }
                        v_482 = TSize_ret_7 == 2u;
                        if (v_482) {
                            v_483 = v_473 >> 1u;
                            v_484 = v_483 * 4u;
                            v_485 = v_484 >> 2u;
                            v_486 = NS.data[v_485];
                            v_487 = v_473 & 1u;
                            v_488 = v_487 * 16u;
                            v_489 = v_488 & 31u;
                            v_490 = v_486 >> ((v_489 & 31u));
                            v_491 = v_490 & 65535u;
                            LoadBits_ret_6 = v_491;
                            break;
                        }
                        v_492 = v_473 >> 2u;
                        v_493 = v_492 * 4u;
                        v_494 = v_493 >> 2u;
                        v_495 = NS.data[v_494];
                        v_496 = v_473 & 3u;
                        v_497 = v_496 * 8u;
                        v_498 = v_497 & 31u;
                        v_499 = v_495 >> ((v_498 & 31u));
                        v_500 = v_499 & 255u;
                        LoadBits_ret_6 = v_500;
                        break;
                    }
                    while (true) {
                        if (v_169) {
                            while (true) {
                                v_501 = LoadBits_ret_6 & 32768u;
                                v_502 = v_501 << 16u;
                                v_503 = LoadBits_ret_6 >> 10u;
                                v_504 = v_503 & 31u;
                                v_505 = LoadBits_ret_6 & 1023u;
                                v_506 = v_504 == 31u;
                                if (v_506) {
                                    v_507 = v_502 | 2139095040u;
                                    v_508 = v_505 << 13u;
                                    v_509 = v_507 | v_508;
                                    v_510 = as_type<float>(v_509);
                                    HalfToFloat_ret_6 = v_510;
                                    break;
                                }
                                v_511 = v_504 == 0u;
                                if (v_511) {
                                    v_512 = v_505 == 0u;
                                    if (v_512) {
                                        v_513 = as_type<float>(v_502);
                                        HalfToFloat_ret_6 = v_513;
                                        break;
                                    }
                                    v_514 = float(v_505);
                                    v_515 = v_514 * (5.9604645e-08f);
                                    v_516 = as_type<uint>(v_515);
                                    v_517 = v_516 | v_502;
                                    v_518 = as_type<float>(v_517);
                                    HalfToFloat_ret_6 = v_518;
                                    break;
                                }
                                v_519 = v_504 + 112u;
                                v_520 = v_519 << 23u;
                                v_521 = v_502 | v_520;
                                v_522 = v_505 << 13u;
                                v_523 = v_521 | v_522;
                                v_524 = as_type<float>(v_523);
                                HalfToFloat_ret_6 = v_524;
                                break;
                            }
                            BitsToFloat_ret_6 = HalfToFloat_ret_6;
                            break;
                        }
                        v_525 = v_168 == 2u;
                        if (v_525) {
                            v_526 = LoadBits_ret_6 << 16u;
                            v_527 = as_type<float>(v_526);
                            BitsToFloat_ret_6 = v_527;
                            break;
                        }
                        v_528 = as_type<float>(LoadBits_ret_6);
                        BitsToFloat_ret_6 = v_528;
                        break;
                    }
                    v_529 = v_471 * BitsToFloat_ret_6;
                    y_2 = v_529;
                } else {
                    y_2 = v_471;
                }
                if (v_299) {
                    sc_22 = v_11;
                } else {
                    sc_22 = v_299;
                }
                if (sc_22) {
                    v_530 = np.boff;
                    v_531 = v_530 + v_413;
                    while (true) {
                        if (v_169) {
                            sc_23 = v_169;
                        } else {
                            v_532 = v_168 == 2u;
                            sc_23 = v_532;
                        }
                        if (sc_23) {
                            TSize_ret_8 = 2u;
                            break;
                        }
                        v_533 = v_168 == 6u;
                        if (v_533) {
                            sc_24 = v_533;
                        } else {
                            v_534 = v_168 == 7u;
                            sc_24 = v_534;
                        }
                        if (sc_24) {
                            TSize_ret_8 = 1u;
                            break;
                        }
                        v_535 = v_168 == 5u;
                        if (v_535) {
                            TSize_ret_8 = 8u;
                            break;
                        }
                        TSize_ret_8 = 4u;
                        break;
                    }
                    while (true) {
                        v_536 = TSize_ret_8 == 4u;
                        if (v_536) {
                            v_537 = v_531 * 4u;
                            v_538 = v_537 >> 2u;
                            v_539 = NB.data[v_538];
                            LoadBits_ret_7 = v_539;
                            break;
                        }
                        v_540 = TSize_ret_8 == 2u;
                        if (v_540) {
                            v_541 = v_531 >> 1u;
                            v_542 = v_541 * 4u;
                            v_543 = v_542 >> 2u;
                            v_544 = NB.data[v_543];
                            v_545 = v_531 & 1u;
                            v_546 = v_545 * 16u;
                            v_547 = v_546 & 31u;
                            v_548 = v_544 >> ((v_547 & 31u));
                            v_549 = v_548 & 65535u;
                            LoadBits_ret_7 = v_549;
                            break;
                        }
                        v_550 = v_531 >> 2u;
                        v_551 = v_550 * 4u;
                        v_552 = v_551 >> 2u;
                        v_553 = NB.data[v_552];
                        v_554 = v_531 & 3u;
                        v_555 = v_554 * 8u;
                        v_556 = v_555 & 31u;
                        v_557 = v_553 >> ((v_556 & 31u));
                        v_558 = v_557 & 255u;
                        LoadBits_ret_7 = v_558;
                        break;
                    }
                    while (true) {
                        if (v_169) {
                            while (true) {
                                v_559 = LoadBits_ret_7 & 32768u;
                                v_560 = v_559 << 16u;
                                v_561 = LoadBits_ret_7 >> 10u;
                                v_562 = v_561 & 31u;
                                v_563 = LoadBits_ret_7 & 1023u;
                                v_564 = v_562 == 31u;
                                if (v_564) {
                                    v_565 = v_560 | 2139095040u;
                                    v_566 = v_563 << 13u;
                                    v_567 = v_565 | v_566;
                                    v_568 = as_type<float>(v_567);
                                    HalfToFloat_ret_7 = v_568;
                                    break;
                                }
                                v_569 = v_562 == 0u;
                                if (v_569) {
                                    v_570 = v_563 == 0u;
                                    if (v_570) {
                                        v_571 = as_type<float>(v_560);
                                        HalfToFloat_ret_7 = v_571;
                                        break;
                                    }
                                    v_572 = float(v_563);
                                    v_573 = v_572 * (5.9604645e-08f);
                                    v_574 = as_type<uint>(v_573);
                                    v_575 = v_574 | v_560;
                                    v_576 = as_type<float>(v_575);
                                    HalfToFloat_ret_7 = v_576;
                                    break;
                                }
                                v_577 = v_562 + 112u;
                                v_578 = v_577 << 23u;
                                v_579 = v_560 | v_578;
                                v_580 = v_563 << 13u;
                                v_581 = v_579 | v_580;
                                v_582 = as_type<float>(v_581);
                                HalfToFloat_ret_7 = v_582;
                                break;
                            }
                            BitsToFloat_ret_7 = HalfToFloat_ret_7;
                            break;
                        }
                        v_583 = v_168 == 2u;
                        if (v_583) {
                            v_584 = LoadBits_ret_7 << 16u;
                            v_585 = as_type<float>(v_584);
                            BitsToFloat_ret_7 = v_585;
                            break;
                        }
                        v_586 = as_type<float>(LoadBits_ret_7);
                        BitsToFloat_ret_7 = v_586;
                        break;
                    }
                    v_587 = y_2 + BitsToFloat_ret_7;
                    y_3 = v_587;
                } else {
                    y_3 = y_2;
                }
                while (true) {
                    if (v_169) {
                        while (true) {
                            v_588 = as_type<uint>(y_3);
                            v_589 = v_588 >> 16u;
                            v_590 = v_589 & 32768u;
                            v_591 = v_588 & 2147483647u;
                            v_592 = v_591 > 2139095040u;
                            if (v_592) {
                                v_593 = v_590 | 32256u;
                                FloatToHalf_ret_1 = v_593;
                                break;
                            }
                            v_594 = v_591 >= 1199566848u;
                            if (v_594) {
                                v_595 = v_590 | 31744u;
                                FloatToHalf_ret_1 = v_595;
                                break;
                            }
                            v_596 = v_591 < 855638017u;
                            if (v_596) {
                                FloatToHalf_ret_1 = v_590;
                                break;
                            }
                            v_597 = v_591 >> 23u;
                            v_598 = v_597 < 113u;
                            if (v_598) {
                                v_599 = v_591 & 8388607u;
                                v_600 = v_599 | 8388608u;
                                v_601 = 126u - v_597;
                                v_602 = v_601 & 31u;
                                v_603 = v_600 >> ((v_602 & 31u));
                                v_604 = 1u << ((v_602 & 31u));
                                v_605 = v_604 - 1u;
                                v_606 = v_600 & v_605;
                                v_607 = v_601 - 1u;
                                v_608 = v_607 & 31u;
                                v_609 = 1u << ((v_608 & 31u));
                                v_610 = v_606 > v_609;
                                if (v_610) {
                                    sc_25 = v_610;
                                } else {
                                    v_611 = v_606 == v_609;
                                    if (v_611) {
                                        v_612 = v_603 & 1u;
                                        v_613 = v_612 != 0u;
                                        sc_26 = v_613;
                                    } else {
                                        sc_26 = v_611;
                                    }
                                    sc_25 = sc_26;
                                }
                                if (sc_25) {
                                    v_614 = v_603 + 1u;
                                    q_3 = v_614;
                                } else {
                                    q_3 = v_603;
                                }
                                v_615 = v_590 | q_3;
                                FloatToHalf_ret_1 = v_615;
                                break;
                            }
                            v_616 = v_591 & 8388607u;
                            v_617 = v_597 - 112u;
                            v_618 = v_617 << 10u;
                            v_619 = v_616 >> 13u;
                            v_620 = v_618 | v_619;
                            v_621 = v_616 & 8191u;
                            v_622 = v_621 > 4096u;
                            if (v_622) {
                                sc_27 = v_622;
                            } else {
                                v_623 = v_621 == 4096u;
                                if (v_623) {
                                    v_624 = v_620 & 1u;
                                    v_625 = v_624 != 0u;
                                    sc_28 = v_625;
                                } else {
                                    sc_28 = v_623;
                                }
                                sc_27 = sc_28;
                            }
                            if (sc_27) {
                                v_626 = v_620 + 1u;
                                q_4 = v_626;
                            } else {
                                q_4 = v_620;
                            }
                            v_627 = v_590 | q_4;
                            FloatToHalf_ret_1 = v_627;
                            break;
                        }
                        FloatToBits_ret_1 = FloatToHalf_ret_1;
                        break;
                    }
                    v_628 = v_168 == 2u;
                    if (v_628) {
                        while (true) {
                            v_629 = as_type<uint>(y_3);
                            v_630 = v_629 & 2139095040u;
                            v_631 = v_630 == 2139095040u;
                            if (v_631) {
                                v_632 = v_629 & 8388607u;
                                v_633 = v_632 != 0u;
                                sc_29 = v_633;
                            } else {
                                sc_29 = v_631;
                            }
                            if (sc_29) {
                                v_634 = v_629 >> 16u;
                                v_635 = v_634 | 64u;
                                v_636 = v_635 & 65535u;
                                FloatToBF16_ret_1 = v_636;
                                break;
                            }
                            v_637 = v_629 + 32767u;
                            v_638 = v_629 >> 16u;
                            v_639 = v_638 & 1u;
                            v_640 = v_637 + v_639;
                            v_641 = v_640 >> 16u;
                            FloatToBF16_ret_1 = v_641;
                            break;
                        }
                        FloatToBits_ret_1 = FloatToBF16_ret_1;
                        break;
                    }
                    v_642 = as_type<uint>(y_3);
                    FloatToBits_ret_1 = v_642;
                    break;
                }
                v_643 = v_167 + k_2;
                v_644 = v_643 * 2u;
                v_645 = v_644 >> 2u;
                v_646 = FloatToBits_ret_1 << 16u;
                v_647 = FloatToBits_ret | v_646;
                NO.data[v_645] = v_647;
                v_648 = k_2 + 512u;
                k_2 = v_648;
            }
            break;
        }
        k_3 = v_7;
        while (true) {
            v_649 = k_3 < v_8;
            if (!(v_649)) {
                break;
            }
            v_650 = v_167 + k_3;
            v_651 = v_650 * 4u;
            v_652 = v_651 >> 2u;
            v_653 = np.xoff;
            v_654 = v_653 + v_166;
            v_655 = v_654 + k_3;
            while (true) {
                if (v_169) {
                    sc_30 = v_169;
                } else {
                    v_656 = v_168 == 2u;
                    sc_30 = v_656;
                }
                if (sc_30) {
                    TSize_ret_9 = 2u;
                    break;
                }
                v_657 = v_168 == 6u;
                if (v_657) {
                    sc_31 = v_657;
                } else {
                    v_658 = v_168 == 7u;
                    sc_31 = v_658;
                }
                if (sc_31) {
                    TSize_ret_9 = 1u;
                    break;
                }
                v_659 = v_168 == 5u;
                if (v_659) {
                    TSize_ret_9 = 8u;
                    break;
                }
                TSize_ret_9 = 4u;
                break;
            }
            while (true) {
                v_660 = TSize_ret_9 == 4u;
                if (v_660) {
                    v_661 = v_655 * 4u;
                    v_662 = v_661 >> 2u;
                    v_663 = NX.data[v_662];
                    LoadBits_ret_8 = v_663;
                    break;
                }
                v_664 = TSize_ret_9 == 2u;
                if (v_664) {
                    v_665 = v_655 >> 1u;
                    v_666 = v_665 * 4u;
                    v_667 = v_666 >> 2u;
                    v_668 = NX.data[v_667];
                    v_669 = v_655 & 1u;
                    v_670 = v_669 * 16u;
                    v_671 = v_670 & 31u;
                    v_672 = v_668 >> ((v_671 & 31u));
                    v_673 = v_672 & 65535u;
                    LoadBits_ret_8 = v_673;
                    break;
                }
                v_674 = v_655 >> 2u;
                v_675 = v_674 * 4u;
                v_676 = v_675 >> 2u;
                v_677 = NX.data[v_676];
                v_678 = v_655 & 3u;
                v_679 = v_678 * 8u;
                v_680 = v_679 & 31u;
                v_681 = v_677 >> ((v_680 & 31u));
                v_682 = v_681 & 255u;
                LoadBits_ret_8 = v_682;
                break;
            }
            while (true) {
                if (v_169) {
                    while (true) {
                        v_683 = LoadBits_ret_8 & 32768u;
                        v_684 = v_683 << 16u;
                        v_685 = LoadBits_ret_8 >> 10u;
                        v_686 = v_685 & 31u;
                        v_687 = LoadBits_ret_8 & 1023u;
                        v_688 = v_686 == 31u;
                        if (v_688) {
                            v_689 = v_684 | 2139095040u;
                            v_690 = v_687 << 13u;
                            v_691 = v_689 | v_690;
                            v_692 = as_type<float>(v_691);
                            HalfToFloat_ret_8 = v_692;
                            break;
                        }
                        v_693 = v_686 == 0u;
                        if (v_693) {
                            v_694 = v_687 == 0u;
                            if (v_694) {
                                v_695 = as_type<float>(v_684);
                                HalfToFloat_ret_8 = v_695;
                                break;
                            }
                            v_696 = float(v_687);
                            v_697 = v_696 * (5.9604645e-08f);
                            v_698 = as_type<uint>(v_697);
                            v_699 = v_698 | v_684;
                            v_700 = as_type<float>(v_699);
                            HalfToFloat_ret_8 = v_700;
                            break;
                        }
                        v_701 = v_686 + 112u;
                        v_702 = v_701 << 23u;
                        v_703 = v_684 | v_702;
                        v_704 = v_687 << 13u;
                        v_705 = v_703 | v_704;
                        v_706 = as_type<float>(v_705);
                        HalfToFloat_ret_8 = v_706;
                        break;
                    }
                    BitsToFloat_ret_8 = HalfToFloat_ret_8;
                    break;
                }
                v_707 = v_168 == 2u;
                if (v_707) {
                    v_708 = LoadBits_ret_8 << 16u;
                    v_709 = as_type<float>(v_708);
                    BitsToFloat_ret_8 = v_709;
                    break;
                }
                v_710 = as_type<float>(LoadBits_ret_8);
                BitsToFloat_ret_8 = v_710;
                break;
            }
            v_711 = v_10 != 0u;
            if (v_711) {
                cond_3 = BitsToFloat_ret_8;
            } else {
                v_712 = BitsToFloat_ret_8 - mean;
                cond_3 = v_712;
            }
            v_713 = cond_3 * v_164;
            v_714 = np.hasScale;
            v_715 = v_714 != 0u;
            if (v_715) {
                v_716 = np.soff;
                v_717 = v_716 + k_3;
                while (true) {
                    if (v_169) {
                        sc_32 = v_169;
                    } else {
                        v_718 = v_168 == 2u;
                        sc_32 = v_718;
                    }
                    if (sc_32) {
                        TSize_ret_10 = 2u;
                        break;
                    }
                    v_719 = v_168 == 6u;
                    if (v_719) {
                        sc_33 = v_719;
                    } else {
                        v_720 = v_168 == 7u;
                        sc_33 = v_720;
                    }
                    if (sc_33) {
                        TSize_ret_10 = 1u;
                        break;
                    }
                    v_721 = v_168 == 5u;
                    if (v_721) {
                        TSize_ret_10 = 8u;
                        break;
                    }
                    TSize_ret_10 = 4u;
                    break;
                }
                while (true) {
                    v_722 = TSize_ret_10 == 4u;
                    if (v_722) {
                        v_723 = v_717 * 4u;
                        v_724 = v_723 >> 2u;
                        v_725 = NS.data[v_724];
                        LoadBits_ret_9 = v_725;
                        break;
                    }
                    v_726 = TSize_ret_10 == 2u;
                    if (v_726) {
                        v_727 = v_717 >> 1u;
                        v_728 = v_727 * 4u;
                        v_729 = v_728 >> 2u;
                        v_730 = NS.data[v_729];
                        v_731 = v_717 & 1u;
                        v_732 = v_731 * 16u;
                        v_733 = v_732 & 31u;
                        v_734 = v_730 >> ((v_733 & 31u));
                        v_735 = v_734 & 65535u;
                        LoadBits_ret_9 = v_735;
                        break;
                    }
                    v_736 = v_717 >> 2u;
                    v_737 = v_736 * 4u;
                    v_738 = v_737 >> 2u;
                    v_739 = NS.data[v_738];
                    v_740 = v_717 & 3u;
                    v_741 = v_740 * 8u;
                    v_742 = v_741 & 31u;
                    v_743 = v_739 >> ((v_742 & 31u));
                    v_744 = v_743 & 255u;
                    LoadBits_ret_9 = v_744;
                    break;
                }
                while (true) {
                    if (v_169) {
                        while (true) {
                            v_745 = LoadBits_ret_9 & 32768u;
                            v_746 = v_745 << 16u;
                            v_747 = LoadBits_ret_9 >> 10u;
                            v_748 = v_747 & 31u;
                            v_749 = LoadBits_ret_9 & 1023u;
                            v_750 = v_748 == 31u;
                            if (v_750) {
                                v_751 = v_746 | 2139095040u;
                                v_752 = v_749 << 13u;
                                v_753 = v_751 | v_752;
                                v_754 = as_type<float>(v_753);
                                HalfToFloat_ret_9 = v_754;
                                break;
                            }
                            v_755 = v_748 == 0u;
                            if (v_755) {
                                v_756 = v_749 == 0u;
                                if (v_756) {
                                    v_757 = as_type<float>(v_746);
                                    HalfToFloat_ret_9 = v_757;
                                    break;
                                }
                                v_758 = float(v_749);
                                v_759 = v_758 * (5.9604645e-08f);
                                v_760 = as_type<uint>(v_759);
                                v_761 = v_760 | v_746;
                                v_762 = as_type<float>(v_761);
                                HalfToFloat_ret_9 = v_762;
                                break;
                            }
                            v_763 = v_748 + 112u;
                            v_764 = v_763 << 23u;
                            v_765 = v_746 | v_764;
                            v_766 = v_749 << 13u;
                            v_767 = v_765 | v_766;
                            v_768 = as_type<float>(v_767);
                            HalfToFloat_ret_9 = v_768;
                            break;
                        }
                        BitsToFloat_ret_9 = HalfToFloat_ret_9;
                        break;
                    }
                    v_769 = v_168 == 2u;
                    if (v_769) {
                        v_770 = LoadBits_ret_9 << 16u;
                        v_771 = as_type<float>(v_770);
                        BitsToFloat_ret_9 = v_771;
                        break;
                    }
                    v_772 = as_type<float>(LoadBits_ret_9);
                    BitsToFloat_ret_9 = v_772;
                    break;
                }
                v_773 = v_713 * BitsToFloat_ret_9;
                y_4 = v_773;
            } else {
                y_4 = v_713;
            }
            v_774 = np.hasBias;
            v_775 = v_774 != 0u;
            if (v_775) {
                sc_34 = v_11;
            } else {
                sc_34 = v_775;
            }
            if (sc_34) {
                v_776 = np.boff;
                v_777 = v_776 + k_3;
                while (true) {
                    if (v_169) {
                        sc_35 = v_169;
                    } else {
                        v_778 = v_168 == 2u;
                        sc_35 = v_778;
                    }
                    if (sc_35) {
                        TSize_ret_11 = 2u;
                        break;
                    }
                    v_779 = v_168 == 6u;
                    if (v_779) {
                        sc_36 = v_779;
                    } else {
                        v_780 = v_168 == 7u;
                        sc_36 = v_780;
                    }
                    if (sc_36) {
                        TSize_ret_11 = 1u;
                        break;
                    }
                    v_781 = v_168 == 5u;
                    if (v_781) {
                        TSize_ret_11 = 8u;
                        break;
                    }
                    TSize_ret_11 = 4u;
                    break;
                }
                while (true) {
                    v_782 = TSize_ret_11 == 4u;
                    if (v_782) {
                        v_783 = v_777 * 4u;
                        v_784 = v_783 >> 2u;
                        v_785 = NB.data[v_784];
                        LoadBits_ret_10 = v_785;
                        break;
                    }
                    v_786 = TSize_ret_11 == 2u;
                    if (v_786) {
                        v_787 = v_777 >> 1u;
                        v_788 = v_787 * 4u;
                        v_789 = v_788 >> 2u;
                        v_790 = NB.data[v_789];
                        v_791 = v_777 & 1u;
                        v_792 = v_791 * 16u;
                        v_793 = v_792 & 31u;
                        v_794 = v_790 >> ((v_793 & 31u));
                        v_795 = v_794 & 65535u;
                        LoadBits_ret_10 = v_795;
                        break;
                    }
                    v_796 = v_777 >> 2u;
                    v_797 = v_796 * 4u;
                    v_798 = v_797 >> 2u;
                    v_799 = NB.data[v_798];
                    v_800 = v_777 & 3u;
                    v_801 = v_800 * 8u;
                    v_802 = v_801 & 31u;
                    v_803 = v_799 >> ((v_802 & 31u));
                    v_804 = v_803 & 255u;
                    LoadBits_ret_10 = v_804;
                    break;
                }
                while (true) {
                    if (v_169) {
                        while (true) {
                            v_805 = LoadBits_ret_10 & 32768u;
                            v_806 = v_805 << 16u;
                            v_807 = LoadBits_ret_10 >> 10u;
                            v_808 = v_807 & 31u;
                            v_809 = LoadBits_ret_10 & 1023u;
                            v_810 = v_808 == 31u;
                            if (v_810) {
                                v_811 = v_806 | 2139095040u;
                                v_812 = v_809 << 13u;
                                v_813 = v_811 | v_812;
                                v_814 = as_type<float>(v_813);
                                HalfToFloat_ret_10 = v_814;
                                break;
                            }
                            v_815 = v_808 == 0u;
                            if (v_815) {
                                v_816 = v_809 == 0u;
                                if (v_816) {
                                    v_817 = as_type<float>(v_806);
                                    HalfToFloat_ret_10 = v_817;
                                    break;
                                }
                                v_818 = float(v_809);
                                v_819 = v_818 * (5.9604645e-08f);
                                v_820 = as_type<uint>(v_819);
                                v_821 = v_820 | v_806;
                                v_822 = as_type<float>(v_821);
                                HalfToFloat_ret_10 = v_822;
                                break;
                            }
                            v_823 = v_808 + 112u;
                            v_824 = v_823 << 23u;
                            v_825 = v_806 | v_824;
                            v_826 = v_809 << 13u;
                            v_827 = v_825 | v_826;
                            v_828 = as_type<float>(v_827);
                            HalfToFloat_ret_10 = v_828;
                            break;
                        }
                        BitsToFloat_ret_10 = HalfToFloat_ret_10;
                        break;
                    }
                    v_829 = v_168 == 2u;
                    if (v_829) {
                        v_830 = LoadBits_ret_10 << 16u;
                        v_831 = as_type<float>(v_830);
                        BitsToFloat_ret_10 = v_831;
                        break;
                    }
                    v_832 = as_type<float>(LoadBits_ret_10);
                    BitsToFloat_ret_10 = v_832;
                    break;
                }
                v_833 = y_4 + BitsToFloat_ret_10;
                y_5 = v_833;
            } else {
                y_5 = y_4;
            }
            v_834 = as_type<uint>(y_5);
            NO.data[v_652] = v_834;
            v_835 = k_3 + 256u;
            k_3 = v_835;
        }
        break;
    }
    return;
}

