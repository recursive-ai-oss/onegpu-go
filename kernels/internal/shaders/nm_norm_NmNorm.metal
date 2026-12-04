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
    bool v_9;
    uint v_10;
    float v_11;
    uint v_12;
    bool v_13;
    float s;
    uint k;
    bool v_14;
    uint v_15;
    uint v_16;
    uint v_17;
    uint v_18;
    uint v_19;
    bool v_20;
    bool sc;
    bool v_21;
    uint TSize_ret;
    bool v_22;
    bool sc_1;
    bool v_23;
    bool v_24;
    bool v_25;
    uint v_26;
    uint v_27;
    uint v_28;
    uint LoadBits_ret;
    bool v_29;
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
    uint v_51;
    uint v_52;
    bool v_53;
    uint v_54;
    uint v_55;
    uint v_56;
    float v_57;
    float HalfToFloat_ret;
    bool v_58;
    bool v_59;
    float v_60;
    float v_61;
    float v_62;
    uint v_63;
    uint v_64;
    float v_65;
    uint v_66;
    uint v_67;
    uint v_68;
    uint v_69;
    uint v_70;
    float v_71;
    float BitsToFloat_ret;
    bool v_72;
    uint v_73;
    float v_74;
    float v_75;
    float v_76;
    uint v_77;
    uint s_1;
    bool v_78;
    bool v_79;
    float v_80;
    uint v_81;
    float v_82;
    float v_83;
    uint v_84;
    float v_85;
    float v_86;
    float mean;
    float q;
    uint k_1;
    bool v_87;
    uint v_88;
    uint v_89;
    uint v_90;
    uint v_91;
    uint v_92;
    bool v_93;
    bool sc_2;
    bool v_94;
    uint TSize_ret_1;
    bool v_95;
    bool sc_3;
    bool v_96;
    bool v_97;
    bool v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    uint LoadBits_ret_1;
    bool v_102;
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
    uint v_124;
    uint v_125;
    bool v_126;
    uint v_127;
    uint v_128;
    uint v_129;
    float v_130;
    float HalfToFloat_ret_1;
    bool v_131;
    bool v_132;
    float v_133;
    float v_134;
    float v_135;
    uint v_136;
    uint v_137;
    float v_138;
    uint v_139;
    uint v_140;
    uint v_141;
    uint v_142;
    uint v_143;
    float v_144;
    float BitsToFloat_ret_1;
    bool v_145;
    uint v_146;
    float v_147;
    float v_148;
    bool v_149;
    float cond;
    float v_150;
    float v_151;
    float v_152;
    uint v_153;
    uint s_2;
    bool v_154;
    bool v_155;
    float v_156;
    uint v_157;
    float v_158;
    float v_159;
    uint v_160;
    float v_161;
    float v_162;
    float v_163;
    float v_164;
    float v_165;
    float v_166;
    uint v_167;
    uint v_168;
    uint v_169;
    uint v_170;
    bool v_171;
    bool sc_4;
    bool v_172;
    uint TSize_ret_2;
    bool v_173;
    bool sc_5;
    bool v_174;
    bool v_175;
    bool v_176;
    uint v_177;
    uint k_2;
    bool v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    bool sc_6;
    bool v_182;
    uint TSize_ret_3;
    bool v_183;
    bool sc_7;
    bool v_184;
    bool v_185;
    bool v_186;
    uint v_187;
    uint v_188;
    uint v_189;
    uint LoadBits_ret_2;
    bool v_190;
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
    uint v_212;
    uint v_213;
    bool v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    float v_218;
    float HalfToFloat_ret_2;
    bool v_219;
    bool v_220;
    float v_221;
    float v_222;
    float v_223;
    uint v_224;
    uint v_225;
    float v_226;
    uint v_227;
    uint v_228;
    uint v_229;
    uint v_230;
    uint v_231;
    float v_232;
    float BitsToFloat_ret_2;
    bool v_233;
    uint v_234;
    float v_235;
    float v_236;
    bool v_237;
    float cond_1;
    float v_238;
    float v_239;
    uint v_240;
    bool v_241;
    uint v_242;
    uint v_243;
    bool sc_8;
    bool v_244;
    uint TSize_ret_4;
    bool v_245;
    bool sc_9;
    bool v_246;
    bool v_247;
    bool v_248;
    uint v_249;
    uint v_250;
    uint v_251;
    uint LoadBits_ret_3;
    bool v_252;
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
    uint v_274;
    uint v_275;
    bool v_276;
    uint v_277;
    uint v_278;
    uint v_279;
    float v_280;
    float HalfToFloat_ret_3;
    bool v_281;
    bool v_282;
    float v_283;
    float v_284;
    float v_285;
    uint v_286;
    uint v_287;
    float v_288;
    uint v_289;
    uint v_290;
    uint v_291;
    uint v_292;
    uint v_293;
    float v_294;
    float BitsToFloat_ret_3;
    bool v_295;
    uint v_296;
    float v_297;
    float v_298;
    float v_299;
    float y;
    uint v_300;
    bool v_301;
    bool sc_10;
    uint v_302;
    uint v_303;
    bool sc_11;
    bool v_304;
    uint TSize_ret_5;
    bool v_305;
    bool sc_12;
    bool v_306;
    bool v_307;
    bool v_308;
    uint v_309;
    uint v_310;
    uint v_311;
    uint LoadBits_ret_4;
    bool v_312;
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
    uint v_334;
    uint v_335;
    bool v_336;
    uint v_337;
    uint v_338;
    uint v_339;
    float v_340;
    float HalfToFloat_ret_4;
    bool v_341;
    bool v_342;
    float v_343;
    float v_344;
    float v_345;
    uint v_346;
    uint v_347;
    float v_348;
    uint v_349;
    uint v_350;
    uint v_351;
    uint v_352;
    uint v_353;
    float v_354;
    float BitsToFloat_ret_4;
    bool v_355;
    uint v_356;
    float v_357;
    float v_358;
    float v_359;
    float y_1;
    uint v_360;
    uint v_361;
    uint v_362;
    uint v_363;
    bool v_364;
    uint v_365;
    uint FloatToHalf_ret;
    bool v_366;
    uint v_367;
    bool v_368;
    uint v_369;
    bool v_370;
    uint v_371;
    uint v_372;
    uint v_373;
    uint v_374;
    uint v_375;
    uint v_376;
    uint v_377;
    uint v_378;
    uint v_379;
    uint v_380;
    uint v_381;
    bool v_382;
    bool sc_13;
    bool v_383;
    uint v_384;
    bool v_385;
    bool sc_14;
    uint v_386;
    uint q_1;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    bool v_394;
    bool sc_15;
    bool v_395;
    uint v_396;
    bool v_397;
    bool sc_16;
    uint v_398;
    uint q_2;
    uint v_399;
    uint FloatToBits_ret;
    bool v_400;
    uint v_401;
    uint v_402;
    bool v_403;
    uint v_404;
    bool v_405;
    bool sc_17;
    uint v_406;
    uint v_407;
    uint v_408;
    uint FloatToBF16_ret;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    uint v_413;
    uint v_414;
    uint v_415;
    uint v_416;
    bool sc_18;
    bool v_417;
    uint TSize_ret_6;
    bool v_418;
    bool sc_19;
    bool v_419;
    bool v_420;
    bool v_421;
    uint v_422;
    uint v_423;
    uint v_424;
    uint LoadBits_ret_5;
    bool v_425;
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
    uint v_447;
    uint v_448;
    bool v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    float v_453;
    float HalfToFloat_ret_5;
    bool v_454;
    bool v_455;
    float v_456;
    float v_457;
    float v_458;
    uint v_459;
    uint v_460;
    float v_461;
    uint v_462;
    uint v_463;
    uint v_464;
    uint v_465;
    uint v_466;
    float v_467;
    float BitsToFloat_ret_5;
    bool v_468;
    uint v_469;
    float v_470;
    float v_471;
    float cond_2;
    float v_472;
    float v_473;
    uint v_474;
    uint v_475;
    bool sc_20;
    bool v_476;
    uint TSize_ret_7;
    bool v_477;
    bool sc_21;
    bool v_478;
    bool v_479;
    bool v_480;
    uint v_481;
    uint v_482;
    uint v_483;
    uint LoadBits_ret_6;
    bool v_484;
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
    uint v_506;
    uint v_507;
    bool v_508;
    uint v_509;
    uint v_510;
    uint v_511;
    float v_512;
    float HalfToFloat_ret_6;
    bool v_513;
    bool v_514;
    float v_515;
    float v_516;
    float v_517;
    uint v_518;
    uint v_519;
    float v_520;
    uint v_521;
    uint v_522;
    uint v_523;
    uint v_524;
    uint v_525;
    float v_526;
    float BitsToFloat_ret_6;
    bool v_527;
    uint v_528;
    float v_529;
    float v_530;
    float v_531;
    float y_2;
    bool sc_22;
    uint v_532;
    uint v_533;
    bool sc_23;
    bool v_534;
    uint TSize_ret_8;
    bool v_535;
    bool sc_24;
    bool v_536;
    bool v_537;
    bool v_538;
    uint v_539;
    uint v_540;
    uint v_541;
    uint LoadBits_ret_7;
    bool v_542;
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
    uint v_564;
    uint v_565;
    bool v_566;
    uint v_567;
    uint v_568;
    uint v_569;
    float v_570;
    float HalfToFloat_ret_7;
    bool v_571;
    bool v_572;
    float v_573;
    float v_574;
    float v_575;
    uint v_576;
    uint v_577;
    float v_578;
    uint v_579;
    uint v_580;
    uint v_581;
    uint v_582;
    uint v_583;
    float v_584;
    float BitsToFloat_ret_7;
    bool v_585;
    uint v_586;
    float v_587;
    float v_588;
    float v_589;
    float y_3;
    uint v_590;
    uint v_591;
    uint v_592;
    uint v_593;
    bool v_594;
    uint v_595;
    uint FloatToHalf_ret_1;
    bool v_596;
    uint v_597;
    bool v_598;
    uint v_599;
    bool v_600;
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
    bool v_612;
    bool sc_25;
    bool v_613;
    uint v_614;
    bool v_615;
    bool sc_26;
    uint v_616;
    uint q_3;
    uint v_617;
    uint v_618;
    uint v_619;
    uint v_620;
    uint v_621;
    uint v_622;
    uint v_623;
    bool v_624;
    bool sc_27;
    bool v_625;
    uint v_626;
    bool v_627;
    bool sc_28;
    uint v_628;
    uint q_4;
    uint v_629;
    uint FloatToBits_ret_1;
    bool v_630;
    uint v_631;
    uint v_632;
    bool v_633;
    uint v_634;
    bool v_635;
    bool sc_29;
    uint v_636;
    uint v_637;
    uint v_638;
    uint FloatToBF16_ret_1;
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
    uint v_649;
    uint v_650;
    uint k_3;
    bool v_651;
    uint v_652;
    uint v_653;
    uint v_654;
    uint v_655;
    uint v_656;
    uint v_657;
    bool sc_30;
    bool v_658;
    uint TSize_ret_9;
    bool v_659;
    bool sc_31;
    bool v_660;
    bool v_661;
    bool v_662;
    uint v_663;
    uint v_664;
    uint v_665;
    uint LoadBits_ret_8;
    bool v_666;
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
    uint v_688;
    uint v_689;
    bool v_690;
    uint v_691;
    uint v_692;
    uint v_693;
    float v_694;
    float HalfToFloat_ret_8;
    bool v_695;
    bool v_696;
    float v_697;
    float v_698;
    float v_699;
    uint v_700;
    uint v_701;
    float v_702;
    uint v_703;
    uint v_704;
    uint v_705;
    uint v_706;
    uint v_707;
    float v_708;
    float BitsToFloat_ret_8;
    bool v_709;
    uint v_710;
    float v_711;
    float v_712;
    bool v_713;
    float cond_3;
    float v_714;
    float v_715;
    uint v_716;
    bool v_717;
    uint v_718;
    uint v_719;
    bool sc_32;
    bool v_720;
    uint TSize_ret_10;
    bool v_721;
    bool sc_33;
    bool v_722;
    bool v_723;
    bool v_724;
    uint v_725;
    uint v_726;
    uint v_727;
    uint LoadBits_ret_9;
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
    float HalfToFloat_ret_9;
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
    float BitsToFloat_ret_9;
    bool v_771;
    uint v_772;
    float v_773;
    float v_774;
    float v_775;
    float y_4;
    uint v_776;
    bool v_777;
    bool sc_34;
    uint v_778;
    uint v_779;
    bool sc_35;
    bool v_780;
    uint TSize_ret_11;
    bool v_781;
    bool sc_36;
    bool v_782;
    bool v_783;
    bool v_784;
    uint v_785;
    uint v_786;
    uint v_787;
    uint LoadBits_ret_10;
    bool v_788;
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
    uint v_810;
    uint v_811;
    bool v_812;
    uint v_813;
    uint v_814;
    uint v_815;
    float v_816;
    float HalfToFloat_ret_10;
    bool v_817;
    bool v_818;
    float v_819;
    float v_820;
    float v_821;
    uint v_822;
    uint v_823;
    float v_824;
    uint v_825;
    uint v_826;
    uint v_827;
    uint v_828;
    uint v_829;
    float v_830;
    float BitsToFloat_ret_10;
    bool v_831;
    uint v_832;
    float v_833;
    float v_834;
    float v_835;
    float y_5;
    uint v_836;
    uint v_837;
    v = NmNorm_gid;
    v_1 = NmNorm_tid;
    while (true) {
        v_2 = v.y;
        v_3 = np.gridX;
        v_4 = v_2 * v_3;
        v_5 = v.x;
        v_6 = v_4 + v_5;
        v_7 = v_1.x;
        v_8 = np.rows;
        v_9 = v_6 >= v_8;
        if (v_9) {
            break;
        }
        v_10 = np.len;
        v_11 = float(v_10);
        v_12 = np.rms;
        v_13 = v_12 == 0u;
        if (v_13) {
            s = 0.0f;
            k = v_7;
            while (true) {
                v_14 = k < v_10;
                if (!(v_14)) {
                    break;
                }
                v_15 = np.ty;
                v_16 = np.xoff;
                v_17 = v_6 * v_10;
                v_18 = v_16 + v_17;
                v_19 = v_18 + k;
                while (true) {
                    v_20 = v_15 == 1u;
                    if (v_20) {
                        sc = v_20;
                    } else {
                        v_21 = v_15 == 2u;
                        sc = v_21;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_22 = v_15 == 6u;
                    if (v_22) {
                        sc_1 = v_22;
                    } else {
                        v_23 = v_15 == 7u;
                        sc_1 = v_23;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_24 = v_15 == 5u;
                    if (v_24) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_25 = TSize_ret == 4u;
                    if (v_25) {
                        v_26 = v_19 * 4u;
                        v_27 = v_26 >> 2u;
                        v_28 = NX.data[v_27];
                        LoadBits_ret = v_28;
                        break;
                    }
                    v_29 = TSize_ret == 2u;
                    if (v_29) {
                        v_30 = v_19 >> 1u;
                        v_31 = v_30 * 4u;
                        v_32 = v_31 >> 2u;
                        v_33 = NX.data[v_32];
                        v_34 = v_19 & 1u;
                        v_35 = v_34 * 16u;
                        v_36 = v_35 & 31u;
                        v_37 = v_33 >> ((v_36 & 31u));
                        v_38 = v_37 & 65535u;
                        LoadBits_ret = v_38;
                        break;
                    }
                    v_39 = v_19 >> 2u;
                    v_40 = v_39 * 4u;
                    v_41 = v_40 >> 2u;
                    v_42 = NX.data[v_41];
                    v_43 = v_19 & 3u;
                    v_44 = v_43 * 8u;
                    v_45 = v_44 & 31u;
                    v_46 = v_42 >> ((v_45 & 31u));
                    v_47 = v_46 & 255u;
                    LoadBits_ret = v_47;
                    break;
                }
                while (true) {
                    if (v_20) {
                        while (true) {
                            v_48 = LoadBits_ret & 32768u;
                            v_49 = v_48 << 16u;
                            v_50 = LoadBits_ret >> 10u;
                            v_51 = v_50 & 31u;
                            v_52 = LoadBits_ret & 1023u;
                            v_53 = v_51 == 31u;
                            if (v_53) {
                                v_54 = v_49 | 2139095040u;
                                v_55 = v_52 << 13u;
                                v_56 = v_54 | v_55;
                                v_57 = as_type<float>(v_56);
                                HalfToFloat_ret = v_57;
                                break;
                            }
                            v_58 = v_51 == 0u;
                            if (v_58) {
                                v_59 = v_52 == 0u;
                                if (v_59) {
                                    v_60 = as_type<float>(v_49);
                                    HalfToFloat_ret = v_60;
                                    break;
                                }
                                v_61 = float(v_52);
                                v_62 = v_61 * (5.9604645e-08f);
                                v_63 = as_type<uint>(v_62);
                                v_64 = v_63 | v_49;
                                v_65 = as_type<float>(v_64);
                                HalfToFloat_ret = v_65;
                                break;
                            }
                            v_66 = v_51 + 112u;
                            v_67 = v_66 << 23u;
                            v_68 = v_49 | v_67;
                            v_69 = v_52 << 13u;
                            v_70 = v_68 | v_69;
                            v_71 = as_type<float>(v_70);
                            HalfToFloat_ret = v_71;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_72 = v_15 == 2u;
                    if (v_72) {
                        v_73 = LoadBits_ret << 16u;
                        v_74 = as_type<float>(v_73);
                        BitsToFloat_ret = v_74;
                        break;
                    }
                    v_75 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_75;
                    break;
                }
                v_76 = s + BitsToFloat_ret;
                v_77 = k + 256u;
                s = v_76;
                k = v_77;
            }
            nsh[v_7] = s;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            s_1 = 128u;
            while (true) {
                v_78 = s_1 > 0u;
                if (!(v_78)) {
                    break;
                }
                v_79 = v_7 < s_1;
                if (v_79) {
                    v_80 = nsh[v_7];
                    v_81 = v_7 + s_1;
                    v_82 = nsh[v_81];
                    v_83 = v_80 + v_82;
                    nsh[v_7] = v_83;
                }
                threadgroup_barrier(mem_flags::mem_threadgroup);
                v_84 = s_1 >> 1u;
                s_1 = v_84;
            }
            v_85 = nsh[0];
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_86 = v_85 / v_11;
            mean = v_86;
        } else {
            mean = 0.0f;
        }
        q = 0.0f;
        k_1 = v_7;
        while (true) {
            v_87 = k_1 < v_10;
            if (!(v_87)) {
                break;
            }
            v_88 = np.ty;
            v_89 = np.xoff;
            v_90 = v_6 * v_10;
            v_91 = v_89 + v_90;
            v_92 = v_91 + k_1;
            while (true) {
                v_93 = v_88 == 1u;
                if (v_93) {
                    sc_2 = v_93;
                } else {
                    v_94 = v_88 == 2u;
                    sc_2 = v_94;
                }
                if (sc_2) {
                    TSize_ret_1 = 2u;
                    break;
                }
                v_95 = v_88 == 6u;
                if (v_95) {
                    sc_3 = v_95;
                } else {
                    v_96 = v_88 == 7u;
                    sc_3 = v_96;
                }
                if (sc_3) {
                    TSize_ret_1 = 1u;
                    break;
                }
                v_97 = v_88 == 5u;
                if (v_97) {
                    TSize_ret_1 = 8u;
                    break;
                }
                TSize_ret_1 = 4u;
                break;
            }
            while (true) {
                v_98 = TSize_ret_1 == 4u;
                if (v_98) {
                    v_99 = v_92 * 4u;
                    v_100 = v_99 >> 2u;
                    v_101 = NX.data[v_100];
                    LoadBits_ret_1 = v_101;
                    break;
                }
                v_102 = TSize_ret_1 == 2u;
                if (v_102) {
                    v_103 = v_92 >> 1u;
                    v_104 = v_103 * 4u;
                    v_105 = v_104 >> 2u;
                    v_106 = NX.data[v_105];
                    v_107 = v_92 & 1u;
                    v_108 = v_107 * 16u;
                    v_109 = v_108 & 31u;
                    v_110 = v_106 >> ((v_109 & 31u));
                    v_111 = v_110 & 65535u;
                    LoadBits_ret_1 = v_111;
                    break;
                }
                v_112 = v_92 >> 2u;
                v_113 = v_112 * 4u;
                v_114 = v_113 >> 2u;
                v_115 = NX.data[v_114];
                v_116 = v_92 & 3u;
                v_117 = v_116 * 8u;
                v_118 = v_117 & 31u;
                v_119 = v_115 >> ((v_118 & 31u));
                v_120 = v_119 & 255u;
                LoadBits_ret_1 = v_120;
                break;
            }
            while (true) {
                if (v_93) {
                    while (true) {
                        v_121 = LoadBits_ret_1 & 32768u;
                        v_122 = v_121 << 16u;
                        v_123 = LoadBits_ret_1 >> 10u;
                        v_124 = v_123 & 31u;
                        v_125 = LoadBits_ret_1 & 1023u;
                        v_126 = v_124 == 31u;
                        if (v_126) {
                            v_127 = v_122 | 2139095040u;
                            v_128 = v_125 << 13u;
                            v_129 = v_127 | v_128;
                            v_130 = as_type<float>(v_129);
                            HalfToFloat_ret_1 = v_130;
                            break;
                        }
                        v_131 = v_124 == 0u;
                        if (v_131) {
                            v_132 = v_125 == 0u;
                            if (v_132) {
                                v_133 = as_type<float>(v_122);
                                HalfToFloat_ret_1 = v_133;
                                break;
                            }
                            v_134 = float(v_125);
                            v_135 = v_134 * (5.9604645e-08f);
                            v_136 = as_type<uint>(v_135);
                            v_137 = v_136 | v_122;
                            v_138 = as_type<float>(v_137);
                            HalfToFloat_ret_1 = v_138;
                            break;
                        }
                        v_139 = v_124 + 112u;
                        v_140 = v_139 << 23u;
                        v_141 = v_122 | v_140;
                        v_142 = v_125 << 13u;
                        v_143 = v_141 | v_142;
                        v_144 = as_type<float>(v_143);
                        HalfToFloat_ret_1 = v_144;
                        break;
                    }
                    BitsToFloat_ret_1 = HalfToFloat_ret_1;
                    break;
                }
                v_145 = v_88 == 2u;
                if (v_145) {
                    v_146 = LoadBits_ret_1 << 16u;
                    v_147 = as_type<float>(v_146);
                    BitsToFloat_ret_1 = v_147;
                    break;
                }
                v_148 = as_type<float>(LoadBits_ret_1);
                BitsToFloat_ret_1 = v_148;
                break;
            }
            v_149 = v_12 != 0u;
            if (v_149) {
                cond = BitsToFloat_ret_1;
            } else {
                v_150 = BitsToFloat_ret_1 - mean;
                cond = v_150;
            }
            v_151 = cond * cond;
            v_152 = q + v_151;
            v_153 = k_1 + 256u;
            q = v_152;
            k_1 = v_153;
        }
        nsh[v_7] = q;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        s_2 = 128u;
        while (true) {
            v_154 = s_2 > 0u;
            if (!(v_154)) {
                break;
            }
            v_155 = v_7 < s_2;
            if (v_155) {
                v_156 = nsh[v_7];
                v_157 = v_7 + s_2;
                v_158 = nsh[v_157];
                v_159 = v_156 + v_158;
                nsh[v_7] = v_159;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_160 = s_2 >> 1u;
            s_2 = v_160;
        }
        v_161 = nsh[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_162 = v_161 / v_11;
        v_163 = np.eps;
        v_164 = v_162 + v_163;
        v_165 = sqrt(v_164);
        v_166 = 1.0f / v_165;
        v_167 = np.ooff;
        v_168 = v_6 * v_10;
        v_169 = v_167 + v_168;
        v_170 = np.ty;
        while (true) {
            v_171 = v_170 == 1u;
            if (v_171) {
                sc_4 = v_171;
            } else {
                v_172 = v_170 == 2u;
                sc_4 = v_172;
            }
            if (sc_4) {
                TSize_ret_2 = 2u;
                break;
            }
            v_173 = v_170 == 6u;
            if (v_173) {
                sc_5 = v_173;
            } else {
                v_174 = v_170 == 7u;
                sc_5 = v_174;
            }
            if (sc_5) {
                TSize_ret_2 = 1u;
                break;
            }
            v_175 = v_170 == 5u;
            if (v_175) {
                TSize_ret_2 = 8u;
                break;
            }
            TSize_ret_2 = 4u;
            break;
        }
        v_176 = TSize_ret_2 == 2u;
        if (v_176) {
            v_177 = 2u * v_7;
            k_2 = v_177;
            while (true) {
                v_178 = k_2 < v_10;
                if (!(v_178)) {
                    break;
                }
                v_179 = np.xoff;
                v_180 = v_179 + v_168;
                v_181 = v_180 + k_2;
                while (true) {
                    if (v_171) {
                        sc_6 = v_171;
                    } else {
                        v_182 = v_170 == 2u;
                        sc_6 = v_182;
                    }
                    if (sc_6) {
                        TSize_ret_3 = 2u;
                        break;
                    }
                    v_183 = v_170 == 6u;
                    if (v_183) {
                        sc_7 = v_183;
                    } else {
                        v_184 = v_170 == 7u;
                        sc_7 = v_184;
                    }
                    if (sc_7) {
                        TSize_ret_3 = 1u;
                        break;
                    }
                    v_185 = v_170 == 5u;
                    if (v_185) {
                        TSize_ret_3 = 8u;
                        break;
                    }
                    TSize_ret_3 = 4u;
                    break;
                }
                while (true) {
                    v_186 = TSize_ret_3 == 4u;
                    if (v_186) {
                        v_187 = v_181 * 4u;
                        v_188 = v_187 >> 2u;
                        v_189 = NX.data[v_188];
                        LoadBits_ret_2 = v_189;
                        break;
                    }
                    v_190 = TSize_ret_3 == 2u;
                    if (v_190) {
                        v_191 = v_181 >> 1u;
                        v_192 = v_191 * 4u;
                        v_193 = v_192 >> 2u;
                        v_194 = NX.data[v_193];
                        v_195 = v_181 & 1u;
                        v_196 = v_195 * 16u;
                        v_197 = v_196 & 31u;
                        v_198 = v_194 >> ((v_197 & 31u));
                        v_199 = v_198 & 65535u;
                        LoadBits_ret_2 = v_199;
                        break;
                    }
                    v_200 = v_181 >> 2u;
                    v_201 = v_200 * 4u;
                    v_202 = v_201 >> 2u;
                    v_203 = NX.data[v_202];
                    v_204 = v_181 & 3u;
                    v_205 = v_204 * 8u;
                    v_206 = v_205 & 31u;
                    v_207 = v_203 >> ((v_206 & 31u));
                    v_208 = v_207 & 255u;
                    LoadBits_ret_2 = v_208;
                    break;
                }
                while (true) {
                    if (v_171) {
                        while (true) {
                            v_209 = LoadBits_ret_2 & 32768u;
                            v_210 = v_209 << 16u;
                            v_211 = LoadBits_ret_2 >> 10u;
                            v_212 = v_211 & 31u;
                            v_213 = LoadBits_ret_2 & 1023u;
                            v_214 = v_212 == 31u;
                            if (v_214) {
                                v_215 = v_210 | 2139095040u;
                                v_216 = v_213 << 13u;
                                v_217 = v_215 | v_216;
                                v_218 = as_type<float>(v_217);
                                HalfToFloat_ret_2 = v_218;
                                break;
                            }
                            v_219 = v_212 == 0u;
                            if (v_219) {
                                v_220 = v_213 == 0u;
                                if (v_220) {
                                    v_221 = as_type<float>(v_210);
                                    HalfToFloat_ret_2 = v_221;
                                    break;
                                }
                                v_222 = float(v_213);
                                v_223 = v_222 * (5.9604645e-08f);
                                v_224 = as_type<uint>(v_223);
                                v_225 = v_224 | v_210;
                                v_226 = as_type<float>(v_225);
                                HalfToFloat_ret_2 = v_226;
                                break;
                            }
                            v_227 = v_212 + 112u;
                            v_228 = v_227 << 23u;
                            v_229 = v_210 | v_228;
                            v_230 = v_213 << 13u;
                            v_231 = v_229 | v_230;
                            v_232 = as_type<float>(v_231);
                            HalfToFloat_ret_2 = v_232;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_233 = v_170 == 2u;
                    if (v_233) {
                        v_234 = LoadBits_ret_2 << 16u;
                        v_235 = as_type<float>(v_234);
                        BitsToFloat_ret_2 = v_235;
                        break;
                    }
                    v_236 = as_type<float>(LoadBits_ret_2);
                    BitsToFloat_ret_2 = v_236;
                    break;
                }
                v_237 = v_12 != 0u;
                if (v_237) {
                    cond_1 = BitsToFloat_ret_2;
                } else {
                    v_238 = BitsToFloat_ret_2 - mean;
                    cond_1 = v_238;
                }
                v_239 = cond_1 * v_166;
                v_240 = np.hasScale;
                v_241 = v_240 != 0u;
                if (v_241) {
                    v_242 = np.soff;
                    v_243 = v_242 + k_2;
                    while (true) {
                        if (v_171) {
                            sc_8 = v_171;
                        } else {
                            v_244 = v_170 == 2u;
                            sc_8 = v_244;
                        }
                        if (sc_8) {
                            TSize_ret_4 = 2u;
                            break;
                        }
                        v_245 = v_170 == 6u;
                        if (v_245) {
                            sc_9 = v_245;
                        } else {
                            v_246 = v_170 == 7u;
                            sc_9 = v_246;
                        }
                        if (sc_9) {
                            TSize_ret_4 = 1u;
                            break;
                        }
                        v_247 = v_170 == 5u;
                        if (v_247) {
                            TSize_ret_4 = 8u;
                            break;
                        }
                        TSize_ret_4 = 4u;
                        break;
                    }
                    while (true) {
                        v_248 = TSize_ret_4 == 4u;
                        if (v_248) {
                            v_249 = v_243 * 4u;
                            v_250 = v_249 >> 2u;
                            v_251 = NS.data[v_250];
                            LoadBits_ret_3 = v_251;
                            break;
                        }
                        v_252 = TSize_ret_4 == 2u;
                        if (v_252) {
                            v_253 = v_243 >> 1u;
                            v_254 = v_253 * 4u;
                            v_255 = v_254 >> 2u;
                            v_256 = NS.data[v_255];
                            v_257 = v_243 & 1u;
                            v_258 = v_257 * 16u;
                            v_259 = v_258 & 31u;
                            v_260 = v_256 >> ((v_259 & 31u));
                            v_261 = v_260 & 65535u;
                            LoadBits_ret_3 = v_261;
                            break;
                        }
                        v_262 = v_243 >> 2u;
                        v_263 = v_262 * 4u;
                        v_264 = v_263 >> 2u;
                        v_265 = NS.data[v_264];
                        v_266 = v_243 & 3u;
                        v_267 = v_266 * 8u;
                        v_268 = v_267 & 31u;
                        v_269 = v_265 >> ((v_268 & 31u));
                        v_270 = v_269 & 255u;
                        LoadBits_ret_3 = v_270;
                        break;
                    }
                    while (true) {
                        if (v_171) {
                            while (true) {
                                v_271 = LoadBits_ret_3 & 32768u;
                                v_272 = v_271 << 16u;
                                v_273 = LoadBits_ret_3 >> 10u;
                                v_274 = v_273 & 31u;
                                v_275 = LoadBits_ret_3 & 1023u;
                                v_276 = v_274 == 31u;
                                if (v_276) {
                                    v_277 = v_272 | 2139095040u;
                                    v_278 = v_275 << 13u;
                                    v_279 = v_277 | v_278;
                                    v_280 = as_type<float>(v_279);
                                    HalfToFloat_ret_3 = v_280;
                                    break;
                                }
                                v_281 = v_274 == 0u;
                                if (v_281) {
                                    v_282 = v_275 == 0u;
                                    if (v_282) {
                                        v_283 = as_type<float>(v_272);
                                        HalfToFloat_ret_3 = v_283;
                                        break;
                                    }
                                    v_284 = float(v_275);
                                    v_285 = v_284 * (5.9604645e-08f);
                                    v_286 = as_type<uint>(v_285);
                                    v_287 = v_286 | v_272;
                                    v_288 = as_type<float>(v_287);
                                    HalfToFloat_ret_3 = v_288;
                                    break;
                                }
                                v_289 = v_274 + 112u;
                                v_290 = v_289 << 23u;
                                v_291 = v_272 | v_290;
                                v_292 = v_275 << 13u;
                                v_293 = v_291 | v_292;
                                v_294 = as_type<float>(v_293);
                                HalfToFloat_ret_3 = v_294;
                                break;
                            }
                            BitsToFloat_ret_3 = HalfToFloat_ret_3;
                            break;
                        }
                        v_295 = v_170 == 2u;
                        if (v_295) {
                            v_296 = LoadBits_ret_3 << 16u;
                            v_297 = as_type<float>(v_296);
                            BitsToFloat_ret_3 = v_297;
                            break;
                        }
                        v_298 = as_type<float>(LoadBits_ret_3);
                        BitsToFloat_ret_3 = v_298;
                        break;
                    }
                    v_299 = v_239 * BitsToFloat_ret_3;
                    y = v_299;
                } else {
                    y = v_239;
                }
                v_300 = np.hasBias;
                v_301 = v_300 != 0u;
                if (v_301) {
                    sc_10 = v_13;
                } else {
                    sc_10 = v_301;
                }
                if (sc_10) {
                    v_302 = np.boff;
                    v_303 = v_302 + k_2;
                    while (true) {
                        if (v_171) {
                            sc_11 = v_171;
                        } else {
                            v_304 = v_170 == 2u;
                            sc_11 = v_304;
                        }
                        if (sc_11) {
                            TSize_ret_5 = 2u;
                            break;
                        }
                        v_305 = v_170 == 6u;
                        if (v_305) {
                            sc_12 = v_305;
                        } else {
                            v_306 = v_170 == 7u;
                            sc_12 = v_306;
                        }
                        if (sc_12) {
                            TSize_ret_5 = 1u;
                            break;
                        }
                        v_307 = v_170 == 5u;
                        if (v_307) {
                            TSize_ret_5 = 8u;
                            break;
                        }
                        TSize_ret_5 = 4u;
                        break;
                    }
                    while (true) {
                        v_308 = TSize_ret_5 == 4u;
                        if (v_308) {
                            v_309 = v_303 * 4u;
                            v_310 = v_309 >> 2u;
                            v_311 = NB.data[v_310];
                            LoadBits_ret_4 = v_311;
                            break;
                        }
                        v_312 = TSize_ret_5 == 2u;
                        if (v_312) {
                            v_313 = v_303 >> 1u;
                            v_314 = v_313 * 4u;
                            v_315 = v_314 >> 2u;
                            v_316 = NB.data[v_315];
                            v_317 = v_303 & 1u;
                            v_318 = v_317 * 16u;
                            v_319 = v_318 & 31u;
                            v_320 = v_316 >> ((v_319 & 31u));
                            v_321 = v_320 & 65535u;
                            LoadBits_ret_4 = v_321;
                            break;
                        }
                        v_322 = v_303 >> 2u;
                        v_323 = v_322 * 4u;
                        v_324 = v_323 >> 2u;
                        v_325 = NB.data[v_324];
                        v_326 = v_303 & 3u;
                        v_327 = v_326 * 8u;
                        v_328 = v_327 & 31u;
                        v_329 = v_325 >> ((v_328 & 31u));
                        v_330 = v_329 & 255u;
                        LoadBits_ret_4 = v_330;
                        break;
                    }
                    while (true) {
                        if (v_171) {
                            while (true) {
                                v_331 = LoadBits_ret_4 & 32768u;
                                v_332 = v_331 << 16u;
                                v_333 = LoadBits_ret_4 >> 10u;
                                v_334 = v_333 & 31u;
                                v_335 = LoadBits_ret_4 & 1023u;
                                v_336 = v_334 == 31u;
                                if (v_336) {
                                    v_337 = v_332 | 2139095040u;
                                    v_338 = v_335 << 13u;
                                    v_339 = v_337 | v_338;
                                    v_340 = as_type<float>(v_339);
                                    HalfToFloat_ret_4 = v_340;
                                    break;
                                }
                                v_341 = v_334 == 0u;
                                if (v_341) {
                                    v_342 = v_335 == 0u;
                                    if (v_342) {
                                        v_343 = as_type<float>(v_332);
                                        HalfToFloat_ret_4 = v_343;
                                        break;
                                    }
                                    v_344 = float(v_335);
                                    v_345 = v_344 * (5.9604645e-08f);
                                    v_346 = as_type<uint>(v_345);
                                    v_347 = v_346 | v_332;
                                    v_348 = as_type<float>(v_347);
                                    HalfToFloat_ret_4 = v_348;
                                    break;
                                }
                                v_349 = v_334 + 112u;
                                v_350 = v_349 << 23u;
                                v_351 = v_332 | v_350;
                                v_352 = v_335 << 13u;
                                v_353 = v_351 | v_352;
                                v_354 = as_type<float>(v_353);
                                HalfToFloat_ret_4 = v_354;
                                break;
                            }
                            BitsToFloat_ret_4 = HalfToFloat_ret_4;
                            break;
                        }
                        v_355 = v_170 == 2u;
                        if (v_355) {
                            v_356 = LoadBits_ret_4 << 16u;
                            v_357 = as_type<float>(v_356);
                            BitsToFloat_ret_4 = v_357;
                            break;
                        }
                        v_358 = as_type<float>(LoadBits_ret_4);
                        BitsToFloat_ret_4 = v_358;
                        break;
                    }
                    v_359 = y + BitsToFloat_ret_4;
                    y_1 = v_359;
                } else {
                    y_1 = y;
                }
                while (true) {
                    if (v_171) {
                        while (true) {
                            v_360 = as_type<uint>(y_1);
                            v_361 = v_360 >> 16u;
                            v_362 = v_361 & 32768u;
                            v_363 = v_360 & 2147483647u;
                            v_364 = v_363 > 2139095040u;
                            if (v_364) {
                                v_365 = v_362 | 32256u;
                                FloatToHalf_ret = v_365;
                                break;
                            }
                            v_366 = v_363 >= 1199566848u;
                            if (v_366) {
                                v_367 = v_362 | 31744u;
                                FloatToHalf_ret = v_367;
                                break;
                            }
                            v_368 = v_363 < 855638017u;
                            if (v_368) {
                                FloatToHalf_ret = v_362;
                                break;
                            }
                            v_369 = v_363 >> 23u;
                            v_370 = v_369 < 113u;
                            if (v_370) {
                                v_371 = v_363 & 8388607u;
                                v_372 = v_371 | 8388608u;
                                v_373 = 126u - v_369;
                                v_374 = v_373 & 31u;
                                v_375 = v_372 >> ((v_374 & 31u));
                                v_376 = 1u << ((v_374 & 31u));
                                v_377 = v_376 - 1u;
                                v_378 = v_372 & v_377;
                                v_379 = v_373 - 1u;
                                v_380 = v_379 & 31u;
                                v_381 = 1u << ((v_380 & 31u));
                                v_382 = v_378 > v_381;
                                if (v_382) {
                                    sc_13 = v_382;
                                } else {
                                    v_383 = v_378 == v_381;
                                    if (v_383) {
                                        v_384 = v_375 & 1u;
                                        v_385 = v_384 != 0u;
                                        sc_14 = v_385;
                                    } else {
                                        sc_14 = v_383;
                                    }
                                    sc_13 = sc_14;
                                }
                                if (sc_13) {
                                    v_386 = v_375 + 1u;
                                    q_1 = v_386;
                                } else {
                                    q_1 = v_375;
                                }
                                v_387 = v_362 | q_1;
                                FloatToHalf_ret = v_387;
                                break;
                            }
                            v_388 = v_363 & 8388607u;
                            v_389 = v_369 - 112u;
                            v_390 = v_389 << 10u;
                            v_391 = v_388 >> 13u;
                            v_392 = v_390 | v_391;
                            v_393 = v_388 & 8191u;
                            v_394 = v_393 > 4096u;
                            if (v_394) {
                                sc_15 = v_394;
                            } else {
                                v_395 = v_393 == 4096u;
                                if (v_395) {
                                    v_396 = v_392 & 1u;
                                    v_397 = v_396 != 0u;
                                    sc_16 = v_397;
                                } else {
                                    sc_16 = v_395;
                                }
                                sc_15 = sc_16;
                            }
                            if (sc_15) {
                                v_398 = v_392 + 1u;
                                q_2 = v_398;
                            } else {
                                q_2 = v_392;
                            }
                            v_399 = v_362 | q_2;
                            FloatToHalf_ret = v_399;
                            break;
                        }
                        FloatToBits_ret = FloatToHalf_ret;
                        break;
                    }
                    v_400 = v_170 == 2u;
                    if (v_400) {
                        while (true) {
                            v_401 = as_type<uint>(y_1);
                            v_402 = v_401 & 2139095040u;
                            v_403 = v_402 == 2139095040u;
                            if (v_403) {
                                v_404 = v_401 & 8388607u;
                                v_405 = v_404 != 0u;
                                sc_17 = v_405;
                            } else {
                                sc_17 = v_403;
                            }
                            if (sc_17) {
                                v_406 = v_401 >> 16u;
                                v_407 = v_406 | 64u;
                                v_408 = v_407 & 65535u;
                                FloatToBF16_ret = v_408;
                                break;
                            }
                            v_409 = v_401 + 32767u;
                            v_410 = v_401 >> 16u;
                            v_411 = v_410 & 1u;
                            v_412 = v_409 + v_411;
                            v_413 = v_412 >> 16u;
                            FloatToBF16_ret = v_413;
                            break;
                        }
                        FloatToBits_ret = FloatToBF16_ret;
                        break;
                    }
                    v_414 = as_type<uint>(y_1);
                    FloatToBits_ret = v_414;
                    break;
                }
                v_415 = k_2 + 1u;
                v_416 = v_180 + v_415;
                while (true) {
                    if (v_171) {
                        sc_18 = v_171;
                    } else {
                        v_417 = v_170 == 2u;
                        sc_18 = v_417;
                    }
                    if (sc_18) {
                        TSize_ret_6 = 2u;
                        break;
                    }
                    v_418 = v_170 == 6u;
                    if (v_418) {
                        sc_19 = v_418;
                    } else {
                        v_419 = v_170 == 7u;
                        sc_19 = v_419;
                    }
                    if (sc_19) {
                        TSize_ret_6 = 1u;
                        break;
                    }
                    v_420 = v_170 == 5u;
                    if (v_420) {
                        TSize_ret_6 = 8u;
                        break;
                    }
                    TSize_ret_6 = 4u;
                    break;
                }
                while (true) {
                    v_421 = TSize_ret_6 == 4u;
                    if (v_421) {
                        v_422 = v_416 * 4u;
                        v_423 = v_422 >> 2u;
                        v_424 = NX.data[v_423];
                        LoadBits_ret_5 = v_424;
                        break;
                    }
                    v_425 = TSize_ret_6 == 2u;
                    if (v_425) {
                        v_426 = v_416 >> 1u;
                        v_427 = v_426 * 4u;
                        v_428 = v_427 >> 2u;
                        v_429 = NX.data[v_428];
                        v_430 = v_416 & 1u;
                        v_431 = v_430 * 16u;
                        v_432 = v_431 & 31u;
                        v_433 = v_429 >> ((v_432 & 31u));
                        v_434 = v_433 & 65535u;
                        LoadBits_ret_5 = v_434;
                        break;
                    }
                    v_435 = v_416 >> 2u;
                    v_436 = v_435 * 4u;
                    v_437 = v_436 >> 2u;
                    v_438 = NX.data[v_437];
                    v_439 = v_416 & 3u;
                    v_440 = v_439 * 8u;
                    v_441 = v_440 & 31u;
                    v_442 = v_438 >> ((v_441 & 31u));
                    v_443 = v_442 & 255u;
                    LoadBits_ret_5 = v_443;
                    break;
                }
                while (true) {
                    if (v_171) {
                        while (true) {
                            v_444 = LoadBits_ret_5 & 32768u;
                            v_445 = v_444 << 16u;
                            v_446 = LoadBits_ret_5 >> 10u;
                            v_447 = v_446 & 31u;
                            v_448 = LoadBits_ret_5 & 1023u;
                            v_449 = v_447 == 31u;
                            if (v_449) {
                                v_450 = v_445 | 2139095040u;
                                v_451 = v_448 << 13u;
                                v_452 = v_450 | v_451;
                                v_453 = as_type<float>(v_452);
                                HalfToFloat_ret_5 = v_453;
                                break;
                            }
                            v_454 = v_447 == 0u;
                            if (v_454) {
                                v_455 = v_448 == 0u;
                                if (v_455) {
                                    v_456 = as_type<float>(v_445);
                                    HalfToFloat_ret_5 = v_456;
                                    break;
                                }
                                v_457 = float(v_448);
                                v_458 = v_457 * (5.9604645e-08f);
                                v_459 = as_type<uint>(v_458);
                                v_460 = v_459 | v_445;
                                v_461 = as_type<float>(v_460);
                                HalfToFloat_ret_5 = v_461;
                                break;
                            }
                            v_462 = v_447 + 112u;
                            v_463 = v_462 << 23u;
                            v_464 = v_445 | v_463;
                            v_465 = v_448 << 13u;
                            v_466 = v_464 | v_465;
                            v_467 = as_type<float>(v_466);
                            HalfToFloat_ret_5 = v_467;
                            break;
                        }
                        BitsToFloat_ret_5 = HalfToFloat_ret_5;
                        break;
                    }
                    v_468 = v_170 == 2u;
                    if (v_468) {
                        v_469 = LoadBits_ret_5 << 16u;
                        v_470 = as_type<float>(v_469);
                        BitsToFloat_ret_5 = v_470;
                        break;
                    }
                    v_471 = as_type<float>(LoadBits_ret_5);
                    BitsToFloat_ret_5 = v_471;
                    break;
                }
                if (v_237) {
                    cond_2 = BitsToFloat_ret_5;
                } else {
                    v_472 = BitsToFloat_ret_5 - mean;
                    cond_2 = v_472;
                }
                v_473 = cond_2 * v_166;
                if (v_241) {
                    v_474 = np.soff;
                    v_475 = v_474 + v_415;
                    while (true) {
                        if (v_171) {
                            sc_20 = v_171;
                        } else {
                            v_476 = v_170 == 2u;
                            sc_20 = v_476;
                        }
                        if (sc_20) {
                            TSize_ret_7 = 2u;
                            break;
                        }
                        v_477 = v_170 == 6u;
                        if (v_477) {
                            sc_21 = v_477;
                        } else {
                            v_478 = v_170 == 7u;
                            sc_21 = v_478;
                        }
                        if (sc_21) {
                            TSize_ret_7 = 1u;
                            break;
                        }
                        v_479 = v_170 == 5u;
                        if (v_479) {
                            TSize_ret_7 = 8u;
                            break;
                        }
                        TSize_ret_7 = 4u;
                        break;
                    }
                    while (true) {
                        v_480 = TSize_ret_7 == 4u;
                        if (v_480) {
                            v_481 = v_475 * 4u;
                            v_482 = v_481 >> 2u;
                            v_483 = NS.data[v_482];
                            LoadBits_ret_6 = v_483;
                            break;
                        }
                        v_484 = TSize_ret_7 == 2u;
                        if (v_484) {
                            v_485 = v_475 >> 1u;
                            v_486 = v_485 * 4u;
                            v_487 = v_486 >> 2u;
                            v_488 = NS.data[v_487];
                            v_489 = v_475 & 1u;
                            v_490 = v_489 * 16u;
                            v_491 = v_490 & 31u;
                            v_492 = v_488 >> ((v_491 & 31u));
                            v_493 = v_492 & 65535u;
                            LoadBits_ret_6 = v_493;
                            break;
                        }
                        v_494 = v_475 >> 2u;
                        v_495 = v_494 * 4u;
                        v_496 = v_495 >> 2u;
                        v_497 = NS.data[v_496];
                        v_498 = v_475 & 3u;
                        v_499 = v_498 * 8u;
                        v_500 = v_499 & 31u;
                        v_501 = v_497 >> ((v_500 & 31u));
                        v_502 = v_501 & 255u;
                        LoadBits_ret_6 = v_502;
                        break;
                    }
                    while (true) {
                        if (v_171) {
                            while (true) {
                                v_503 = LoadBits_ret_6 & 32768u;
                                v_504 = v_503 << 16u;
                                v_505 = LoadBits_ret_6 >> 10u;
                                v_506 = v_505 & 31u;
                                v_507 = LoadBits_ret_6 & 1023u;
                                v_508 = v_506 == 31u;
                                if (v_508) {
                                    v_509 = v_504 | 2139095040u;
                                    v_510 = v_507 << 13u;
                                    v_511 = v_509 | v_510;
                                    v_512 = as_type<float>(v_511);
                                    HalfToFloat_ret_6 = v_512;
                                    break;
                                }
                                v_513 = v_506 == 0u;
                                if (v_513) {
                                    v_514 = v_507 == 0u;
                                    if (v_514) {
                                        v_515 = as_type<float>(v_504);
                                        HalfToFloat_ret_6 = v_515;
                                        break;
                                    }
                                    v_516 = float(v_507);
                                    v_517 = v_516 * (5.9604645e-08f);
                                    v_518 = as_type<uint>(v_517);
                                    v_519 = v_518 | v_504;
                                    v_520 = as_type<float>(v_519);
                                    HalfToFloat_ret_6 = v_520;
                                    break;
                                }
                                v_521 = v_506 + 112u;
                                v_522 = v_521 << 23u;
                                v_523 = v_504 | v_522;
                                v_524 = v_507 << 13u;
                                v_525 = v_523 | v_524;
                                v_526 = as_type<float>(v_525);
                                HalfToFloat_ret_6 = v_526;
                                break;
                            }
                            BitsToFloat_ret_6 = HalfToFloat_ret_6;
                            break;
                        }
                        v_527 = v_170 == 2u;
                        if (v_527) {
                            v_528 = LoadBits_ret_6 << 16u;
                            v_529 = as_type<float>(v_528);
                            BitsToFloat_ret_6 = v_529;
                            break;
                        }
                        v_530 = as_type<float>(LoadBits_ret_6);
                        BitsToFloat_ret_6 = v_530;
                        break;
                    }
                    v_531 = v_473 * BitsToFloat_ret_6;
                    y_2 = v_531;
                } else {
                    y_2 = v_473;
                }
                if (v_301) {
                    sc_22 = v_13;
                } else {
                    sc_22 = v_301;
                }
                if (sc_22) {
                    v_532 = np.boff;
                    v_533 = v_532 + v_415;
                    while (true) {
                        if (v_171) {
                            sc_23 = v_171;
                        } else {
                            v_534 = v_170 == 2u;
                            sc_23 = v_534;
                        }
                        if (sc_23) {
                            TSize_ret_8 = 2u;
                            break;
                        }
                        v_535 = v_170 == 6u;
                        if (v_535) {
                            sc_24 = v_535;
                        } else {
                            v_536 = v_170 == 7u;
                            sc_24 = v_536;
                        }
                        if (sc_24) {
                            TSize_ret_8 = 1u;
                            break;
                        }
                        v_537 = v_170 == 5u;
                        if (v_537) {
                            TSize_ret_8 = 8u;
                            break;
                        }
                        TSize_ret_8 = 4u;
                        break;
                    }
                    while (true) {
                        v_538 = TSize_ret_8 == 4u;
                        if (v_538) {
                            v_539 = v_533 * 4u;
                            v_540 = v_539 >> 2u;
                            v_541 = NB.data[v_540];
                            LoadBits_ret_7 = v_541;
                            break;
                        }
                        v_542 = TSize_ret_8 == 2u;
                        if (v_542) {
                            v_543 = v_533 >> 1u;
                            v_544 = v_543 * 4u;
                            v_545 = v_544 >> 2u;
                            v_546 = NB.data[v_545];
                            v_547 = v_533 & 1u;
                            v_548 = v_547 * 16u;
                            v_549 = v_548 & 31u;
                            v_550 = v_546 >> ((v_549 & 31u));
                            v_551 = v_550 & 65535u;
                            LoadBits_ret_7 = v_551;
                            break;
                        }
                        v_552 = v_533 >> 2u;
                        v_553 = v_552 * 4u;
                        v_554 = v_553 >> 2u;
                        v_555 = NB.data[v_554];
                        v_556 = v_533 & 3u;
                        v_557 = v_556 * 8u;
                        v_558 = v_557 & 31u;
                        v_559 = v_555 >> ((v_558 & 31u));
                        v_560 = v_559 & 255u;
                        LoadBits_ret_7 = v_560;
                        break;
                    }
                    while (true) {
                        if (v_171) {
                            while (true) {
                                v_561 = LoadBits_ret_7 & 32768u;
                                v_562 = v_561 << 16u;
                                v_563 = LoadBits_ret_7 >> 10u;
                                v_564 = v_563 & 31u;
                                v_565 = LoadBits_ret_7 & 1023u;
                                v_566 = v_564 == 31u;
                                if (v_566) {
                                    v_567 = v_562 | 2139095040u;
                                    v_568 = v_565 << 13u;
                                    v_569 = v_567 | v_568;
                                    v_570 = as_type<float>(v_569);
                                    HalfToFloat_ret_7 = v_570;
                                    break;
                                }
                                v_571 = v_564 == 0u;
                                if (v_571) {
                                    v_572 = v_565 == 0u;
                                    if (v_572) {
                                        v_573 = as_type<float>(v_562);
                                        HalfToFloat_ret_7 = v_573;
                                        break;
                                    }
                                    v_574 = float(v_565);
                                    v_575 = v_574 * (5.9604645e-08f);
                                    v_576 = as_type<uint>(v_575);
                                    v_577 = v_576 | v_562;
                                    v_578 = as_type<float>(v_577);
                                    HalfToFloat_ret_7 = v_578;
                                    break;
                                }
                                v_579 = v_564 + 112u;
                                v_580 = v_579 << 23u;
                                v_581 = v_562 | v_580;
                                v_582 = v_565 << 13u;
                                v_583 = v_581 | v_582;
                                v_584 = as_type<float>(v_583);
                                HalfToFloat_ret_7 = v_584;
                                break;
                            }
                            BitsToFloat_ret_7 = HalfToFloat_ret_7;
                            break;
                        }
                        v_585 = v_170 == 2u;
                        if (v_585) {
                            v_586 = LoadBits_ret_7 << 16u;
                            v_587 = as_type<float>(v_586);
                            BitsToFloat_ret_7 = v_587;
                            break;
                        }
                        v_588 = as_type<float>(LoadBits_ret_7);
                        BitsToFloat_ret_7 = v_588;
                        break;
                    }
                    v_589 = y_2 + BitsToFloat_ret_7;
                    y_3 = v_589;
                } else {
                    y_3 = y_2;
                }
                while (true) {
                    if (v_171) {
                        while (true) {
                            v_590 = as_type<uint>(y_3);
                            v_591 = v_590 >> 16u;
                            v_592 = v_591 & 32768u;
                            v_593 = v_590 & 2147483647u;
                            v_594 = v_593 > 2139095040u;
                            if (v_594) {
                                v_595 = v_592 | 32256u;
                                FloatToHalf_ret_1 = v_595;
                                break;
                            }
                            v_596 = v_593 >= 1199566848u;
                            if (v_596) {
                                v_597 = v_592 | 31744u;
                                FloatToHalf_ret_1 = v_597;
                                break;
                            }
                            v_598 = v_593 < 855638017u;
                            if (v_598) {
                                FloatToHalf_ret_1 = v_592;
                                break;
                            }
                            v_599 = v_593 >> 23u;
                            v_600 = v_599 < 113u;
                            if (v_600) {
                                v_601 = v_593 & 8388607u;
                                v_602 = v_601 | 8388608u;
                                v_603 = 126u - v_599;
                                v_604 = v_603 & 31u;
                                v_605 = v_602 >> ((v_604 & 31u));
                                v_606 = 1u << ((v_604 & 31u));
                                v_607 = v_606 - 1u;
                                v_608 = v_602 & v_607;
                                v_609 = v_603 - 1u;
                                v_610 = v_609 & 31u;
                                v_611 = 1u << ((v_610 & 31u));
                                v_612 = v_608 > v_611;
                                if (v_612) {
                                    sc_25 = v_612;
                                } else {
                                    v_613 = v_608 == v_611;
                                    if (v_613) {
                                        v_614 = v_605 & 1u;
                                        v_615 = v_614 != 0u;
                                        sc_26 = v_615;
                                    } else {
                                        sc_26 = v_613;
                                    }
                                    sc_25 = sc_26;
                                }
                                if (sc_25) {
                                    v_616 = v_605 + 1u;
                                    q_3 = v_616;
                                } else {
                                    q_3 = v_605;
                                }
                                v_617 = v_592 | q_3;
                                FloatToHalf_ret_1 = v_617;
                                break;
                            }
                            v_618 = v_593 & 8388607u;
                            v_619 = v_599 - 112u;
                            v_620 = v_619 << 10u;
                            v_621 = v_618 >> 13u;
                            v_622 = v_620 | v_621;
                            v_623 = v_618 & 8191u;
                            v_624 = v_623 > 4096u;
                            if (v_624) {
                                sc_27 = v_624;
                            } else {
                                v_625 = v_623 == 4096u;
                                if (v_625) {
                                    v_626 = v_622 & 1u;
                                    v_627 = v_626 != 0u;
                                    sc_28 = v_627;
                                } else {
                                    sc_28 = v_625;
                                }
                                sc_27 = sc_28;
                            }
                            if (sc_27) {
                                v_628 = v_622 + 1u;
                                q_4 = v_628;
                            } else {
                                q_4 = v_622;
                            }
                            v_629 = v_592 | q_4;
                            FloatToHalf_ret_1 = v_629;
                            break;
                        }
                        FloatToBits_ret_1 = FloatToHalf_ret_1;
                        break;
                    }
                    v_630 = v_170 == 2u;
                    if (v_630) {
                        while (true) {
                            v_631 = as_type<uint>(y_3);
                            v_632 = v_631 & 2139095040u;
                            v_633 = v_632 == 2139095040u;
                            if (v_633) {
                                v_634 = v_631 & 8388607u;
                                v_635 = v_634 != 0u;
                                sc_29 = v_635;
                            } else {
                                sc_29 = v_633;
                            }
                            if (sc_29) {
                                v_636 = v_631 >> 16u;
                                v_637 = v_636 | 64u;
                                v_638 = v_637 & 65535u;
                                FloatToBF16_ret_1 = v_638;
                                break;
                            }
                            v_639 = v_631 + 32767u;
                            v_640 = v_631 >> 16u;
                            v_641 = v_640 & 1u;
                            v_642 = v_639 + v_641;
                            v_643 = v_642 >> 16u;
                            FloatToBF16_ret_1 = v_643;
                            break;
                        }
                        FloatToBits_ret_1 = FloatToBF16_ret_1;
                        break;
                    }
                    v_644 = as_type<uint>(y_3);
                    FloatToBits_ret_1 = v_644;
                    break;
                }
                v_645 = v_169 + k_2;
                v_646 = v_645 * 2u;
                v_647 = v_646 >> 2u;
                v_648 = FloatToBits_ret_1 << 16u;
                v_649 = FloatToBits_ret | v_648;
                NO.data[v_647] = v_649;
                v_650 = k_2 + 512u;
                k_2 = v_650;
            }
            break;
        }
        k_3 = v_7;
        while (true) {
            v_651 = k_3 < v_10;
            if (!(v_651)) {
                break;
            }
            v_652 = v_169 + k_3;
            v_653 = v_652 * 4u;
            v_654 = v_653 >> 2u;
            v_655 = np.xoff;
            v_656 = v_655 + v_168;
            v_657 = v_656 + k_3;
            while (true) {
                if (v_171) {
                    sc_30 = v_171;
                } else {
                    v_658 = v_170 == 2u;
                    sc_30 = v_658;
                }
                if (sc_30) {
                    TSize_ret_9 = 2u;
                    break;
                }
                v_659 = v_170 == 6u;
                if (v_659) {
                    sc_31 = v_659;
                } else {
                    v_660 = v_170 == 7u;
                    sc_31 = v_660;
                }
                if (sc_31) {
                    TSize_ret_9 = 1u;
                    break;
                }
                v_661 = v_170 == 5u;
                if (v_661) {
                    TSize_ret_9 = 8u;
                    break;
                }
                TSize_ret_9 = 4u;
                break;
            }
            while (true) {
                v_662 = TSize_ret_9 == 4u;
                if (v_662) {
                    v_663 = v_657 * 4u;
                    v_664 = v_663 >> 2u;
                    v_665 = NX.data[v_664];
                    LoadBits_ret_8 = v_665;
                    break;
                }
                v_666 = TSize_ret_9 == 2u;
                if (v_666) {
                    v_667 = v_657 >> 1u;
                    v_668 = v_667 * 4u;
                    v_669 = v_668 >> 2u;
                    v_670 = NX.data[v_669];
                    v_671 = v_657 & 1u;
                    v_672 = v_671 * 16u;
                    v_673 = v_672 & 31u;
                    v_674 = v_670 >> ((v_673 & 31u));
                    v_675 = v_674 & 65535u;
                    LoadBits_ret_8 = v_675;
                    break;
                }
                v_676 = v_657 >> 2u;
                v_677 = v_676 * 4u;
                v_678 = v_677 >> 2u;
                v_679 = NX.data[v_678];
                v_680 = v_657 & 3u;
                v_681 = v_680 * 8u;
                v_682 = v_681 & 31u;
                v_683 = v_679 >> ((v_682 & 31u));
                v_684 = v_683 & 255u;
                LoadBits_ret_8 = v_684;
                break;
            }
            while (true) {
                if (v_171) {
                    while (true) {
                        v_685 = LoadBits_ret_8 & 32768u;
                        v_686 = v_685 << 16u;
                        v_687 = LoadBits_ret_8 >> 10u;
                        v_688 = v_687 & 31u;
                        v_689 = LoadBits_ret_8 & 1023u;
                        v_690 = v_688 == 31u;
                        if (v_690) {
                            v_691 = v_686 | 2139095040u;
                            v_692 = v_689 << 13u;
                            v_693 = v_691 | v_692;
                            v_694 = as_type<float>(v_693);
                            HalfToFloat_ret_8 = v_694;
                            break;
                        }
                        v_695 = v_688 == 0u;
                        if (v_695) {
                            v_696 = v_689 == 0u;
                            if (v_696) {
                                v_697 = as_type<float>(v_686);
                                HalfToFloat_ret_8 = v_697;
                                break;
                            }
                            v_698 = float(v_689);
                            v_699 = v_698 * (5.9604645e-08f);
                            v_700 = as_type<uint>(v_699);
                            v_701 = v_700 | v_686;
                            v_702 = as_type<float>(v_701);
                            HalfToFloat_ret_8 = v_702;
                            break;
                        }
                        v_703 = v_688 + 112u;
                        v_704 = v_703 << 23u;
                        v_705 = v_686 | v_704;
                        v_706 = v_689 << 13u;
                        v_707 = v_705 | v_706;
                        v_708 = as_type<float>(v_707);
                        HalfToFloat_ret_8 = v_708;
                        break;
                    }
                    BitsToFloat_ret_8 = HalfToFloat_ret_8;
                    break;
                }
                v_709 = v_170 == 2u;
                if (v_709) {
                    v_710 = LoadBits_ret_8 << 16u;
                    v_711 = as_type<float>(v_710);
                    BitsToFloat_ret_8 = v_711;
                    break;
                }
                v_712 = as_type<float>(LoadBits_ret_8);
                BitsToFloat_ret_8 = v_712;
                break;
            }
            v_713 = v_12 != 0u;
            if (v_713) {
                cond_3 = BitsToFloat_ret_8;
            } else {
                v_714 = BitsToFloat_ret_8 - mean;
                cond_3 = v_714;
            }
            v_715 = cond_3 * v_166;
            v_716 = np.hasScale;
            v_717 = v_716 != 0u;
            if (v_717) {
                v_718 = np.soff;
                v_719 = v_718 + k_3;
                while (true) {
                    if (v_171) {
                        sc_32 = v_171;
                    } else {
                        v_720 = v_170 == 2u;
                        sc_32 = v_720;
                    }
                    if (sc_32) {
                        TSize_ret_10 = 2u;
                        break;
                    }
                    v_721 = v_170 == 6u;
                    if (v_721) {
                        sc_33 = v_721;
                    } else {
                        v_722 = v_170 == 7u;
                        sc_33 = v_722;
                    }
                    if (sc_33) {
                        TSize_ret_10 = 1u;
                        break;
                    }
                    v_723 = v_170 == 5u;
                    if (v_723) {
                        TSize_ret_10 = 8u;
                        break;
                    }
                    TSize_ret_10 = 4u;
                    break;
                }
                while (true) {
                    v_724 = TSize_ret_10 == 4u;
                    if (v_724) {
                        v_725 = v_719 * 4u;
                        v_726 = v_725 >> 2u;
                        v_727 = NS.data[v_726];
                        LoadBits_ret_9 = v_727;
                        break;
                    }
                    v_728 = TSize_ret_10 == 2u;
                    if (v_728) {
                        v_729 = v_719 >> 1u;
                        v_730 = v_729 * 4u;
                        v_731 = v_730 >> 2u;
                        v_732 = NS.data[v_731];
                        v_733 = v_719 & 1u;
                        v_734 = v_733 * 16u;
                        v_735 = v_734 & 31u;
                        v_736 = v_732 >> ((v_735 & 31u));
                        v_737 = v_736 & 65535u;
                        LoadBits_ret_9 = v_737;
                        break;
                    }
                    v_738 = v_719 >> 2u;
                    v_739 = v_738 * 4u;
                    v_740 = v_739 >> 2u;
                    v_741 = NS.data[v_740];
                    v_742 = v_719 & 3u;
                    v_743 = v_742 * 8u;
                    v_744 = v_743 & 31u;
                    v_745 = v_741 >> ((v_744 & 31u));
                    v_746 = v_745 & 255u;
                    LoadBits_ret_9 = v_746;
                    break;
                }
                while (true) {
                    if (v_171) {
                        while (true) {
                            v_747 = LoadBits_ret_9 & 32768u;
                            v_748 = v_747 << 16u;
                            v_749 = LoadBits_ret_9 >> 10u;
                            v_750 = v_749 & 31u;
                            v_751 = LoadBits_ret_9 & 1023u;
                            v_752 = v_750 == 31u;
                            if (v_752) {
                                v_753 = v_748 | 2139095040u;
                                v_754 = v_751 << 13u;
                                v_755 = v_753 | v_754;
                                v_756 = as_type<float>(v_755);
                                HalfToFloat_ret_9 = v_756;
                                break;
                            }
                            v_757 = v_750 == 0u;
                            if (v_757) {
                                v_758 = v_751 == 0u;
                                if (v_758) {
                                    v_759 = as_type<float>(v_748);
                                    HalfToFloat_ret_9 = v_759;
                                    break;
                                }
                                v_760 = float(v_751);
                                v_761 = v_760 * (5.9604645e-08f);
                                v_762 = as_type<uint>(v_761);
                                v_763 = v_762 | v_748;
                                v_764 = as_type<float>(v_763);
                                HalfToFloat_ret_9 = v_764;
                                break;
                            }
                            v_765 = v_750 + 112u;
                            v_766 = v_765 << 23u;
                            v_767 = v_748 | v_766;
                            v_768 = v_751 << 13u;
                            v_769 = v_767 | v_768;
                            v_770 = as_type<float>(v_769);
                            HalfToFloat_ret_9 = v_770;
                            break;
                        }
                        BitsToFloat_ret_9 = HalfToFloat_ret_9;
                        break;
                    }
                    v_771 = v_170 == 2u;
                    if (v_771) {
                        v_772 = LoadBits_ret_9 << 16u;
                        v_773 = as_type<float>(v_772);
                        BitsToFloat_ret_9 = v_773;
                        break;
                    }
                    v_774 = as_type<float>(LoadBits_ret_9);
                    BitsToFloat_ret_9 = v_774;
                    break;
                }
                v_775 = v_715 * BitsToFloat_ret_9;
                y_4 = v_775;
            } else {
                y_4 = v_715;
            }
            v_776 = np.hasBias;
            v_777 = v_776 != 0u;
            if (v_777) {
                sc_34 = v_13;
            } else {
                sc_34 = v_777;
            }
            if (sc_34) {
                v_778 = np.boff;
                v_779 = v_778 + k_3;
                while (true) {
                    if (v_171) {
                        sc_35 = v_171;
                    } else {
                        v_780 = v_170 == 2u;
                        sc_35 = v_780;
                    }
                    if (sc_35) {
                        TSize_ret_11 = 2u;
                        break;
                    }
                    v_781 = v_170 == 6u;
                    if (v_781) {
                        sc_36 = v_781;
                    } else {
                        v_782 = v_170 == 7u;
                        sc_36 = v_782;
                    }
                    if (sc_36) {
                        TSize_ret_11 = 1u;
                        break;
                    }
                    v_783 = v_170 == 5u;
                    if (v_783) {
                        TSize_ret_11 = 8u;
                        break;
                    }
                    TSize_ret_11 = 4u;
                    break;
                }
                while (true) {
                    v_784 = TSize_ret_11 == 4u;
                    if (v_784) {
                        v_785 = v_779 * 4u;
                        v_786 = v_785 >> 2u;
                        v_787 = NB.data[v_786];
                        LoadBits_ret_10 = v_787;
                        break;
                    }
                    v_788 = TSize_ret_11 == 2u;
                    if (v_788) {
                        v_789 = v_779 >> 1u;
                        v_790 = v_789 * 4u;
                        v_791 = v_790 >> 2u;
                        v_792 = NB.data[v_791];
                        v_793 = v_779 & 1u;
                        v_794 = v_793 * 16u;
                        v_795 = v_794 & 31u;
                        v_796 = v_792 >> ((v_795 & 31u));
                        v_797 = v_796 & 65535u;
                        LoadBits_ret_10 = v_797;
                        break;
                    }
                    v_798 = v_779 >> 2u;
                    v_799 = v_798 * 4u;
                    v_800 = v_799 >> 2u;
                    v_801 = NB.data[v_800];
                    v_802 = v_779 & 3u;
                    v_803 = v_802 * 8u;
                    v_804 = v_803 & 31u;
                    v_805 = v_801 >> ((v_804 & 31u));
                    v_806 = v_805 & 255u;
                    LoadBits_ret_10 = v_806;
                    break;
                }
                while (true) {
                    if (v_171) {
                        while (true) {
                            v_807 = LoadBits_ret_10 & 32768u;
                            v_808 = v_807 << 16u;
                            v_809 = LoadBits_ret_10 >> 10u;
                            v_810 = v_809 & 31u;
                            v_811 = LoadBits_ret_10 & 1023u;
                            v_812 = v_810 == 31u;
                            if (v_812) {
                                v_813 = v_808 | 2139095040u;
                                v_814 = v_811 << 13u;
                                v_815 = v_813 | v_814;
                                v_816 = as_type<float>(v_815);
                                HalfToFloat_ret_10 = v_816;
                                break;
                            }
                            v_817 = v_810 == 0u;
                            if (v_817) {
                                v_818 = v_811 == 0u;
                                if (v_818) {
                                    v_819 = as_type<float>(v_808);
                                    HalfToFloat_ret_10 = v_819;
                                    break;
                                }
                                v_820 = float(v_811);
                                v_821 = v_820 * (5.9604645e-08f);
                                v_822 = as_type<uint>(v_821);
                                v_823 = v_822 | v_808;
                                v_824 = as_type<float>(v_823);
                                HalfToFloat_ret_10 = v_824;
                                break;
                            }
                            v_825 = v_810 + 112u;
                            v_826 = v_825 << 23u;
                            v_827 = v_808 | v_826;
                            v_828 = v_811 << 13u;
                            v_829 = v_827 | v_828;
                            v_830 = as_type<float>(v_829);
                            HalfToFloat_ret_10 = v_830;
                            break;
                        }
                        BitsToFloat_ret_10 = HalfToFloat_ret_10;
                        break;
                    }
                    v_831 = v_170 == 2u;
                    if (v_831) {
                        v_832 = LoadBits_ret_10 << 16u;
                        v_833 = as_type<float>(v_832);
                        BitsToFloat_ret_10 = v_833;
                        break;
                    }
                    v_834 = as_type<float>(LoadBits_ret_10);
                    BitsToFloat_ret_10 = v_834;
                    break;
                }
                v_835 = y_4 + BitsToFloat_ret_10;
                y_5 = v_835;
            } else {
                y_5 = y_4;
            }
            v_836 = as_type<uint>(y_5);
            NO.data[v_654] = v_836;
            v_837 = k_3 + 256u;
            k_3 = v_837;
        }
        break;
    }
    return;
}

