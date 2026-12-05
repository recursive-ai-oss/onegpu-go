// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct AttnParams_mem {
    uint flags;
    uint batch;
    uint heads;
    uint kvHeads;
    uint qlen;
    uint klen;
    uint hd;
    float scale;
    int causalOff;
    uint klOff;
    uint qo;
    uint qbs;
    uint qhs;
    uint qrs;
    uint ko;
    uint kbs;
    uint khs;
    uint krs;
    uint vo;
    uint vbs;
    uint vhs;
    uint vrs;
    uint oo;
    uint obs;
    uint ohs;
    uint ors;
    uint mo;
    uint mbs;
    uint mhs;
    uint mrs;
    uint rangeKeys;
    uint gridX;
};
struct type_RWByteAddressBuffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(sizeof(AttnParams_mem) == 128, "AttnParams_mem size");
static_assert(__builtin_offsetof(AttnParams_mem, flags) == 0, "AttnParams_mem.flags offset");
static_assert(__builtin_offsetof(AttnParams_mem, batch) == 4, "AttnParams_mem.batch offset");
static_assert(__builtin_offsetof(AttnParams_mem, heads) == 8, "AttnParams_mem.heads offset");
static_assert(__builtin_offsetof(AttnParams_mem, kvHeads) == 12, "AttnParams_mem.kvHeads offset");
static_assert(__builtin_offsetof(AttnParams_mem, qlen) == 16, "AttnParams_mem.qlen offset");
static_assert(__builtin_offsetof(AttnParams_mem, klen) == 20, "AttnParams_mem.klen offset");
static_assert(__builtin_offsetof(AttnParams_mem, hd) == 24, "AttnParams_mem.hd offset");
static_assert(__builtin_offsetof(AttnParams_mem, scale) == 28, "AttnParams_mem.scale offset");
static_assert(__builtin_offsetof(AttnParams_mem, causalOff) == 32, "AttnParams_mem.causalOff offset");
static_assert(__builtin_offsetof(AttnParams_mem, klOff) == 36, "AttnParams_mem.klOff offset");
static_assert(__builtin_offsetof(AttnParams_mem, qo) == 40, "AttnParams_mem.qo offset");
static_assert(__builtin_offsetof(AttnParams_mem, qbs) == 44, "AttnParams_mem.qbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, qhs) == 48, "AttnParams_mem.qhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, qrs) == 52, "AttnParams_mem.qrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ko) == 56, "AttnParams_mem.ko offset");
static_assert(__builtin_offsetof(AttnParams_mem, kbs) == 60, "AttnParams_mem.kbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, khs) == 64, "AttnParams_mem.khs offset");
static_assert(__builtin_offsetof(AttnParams_mem, krs) == 68, "AttnParams_mem.krs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vo) == 72, "AttnParams_mem.vo offset");
static_assert(__builtin_offsetof(AttnParams_mem, vbs) == 76, "AttnParams_mem.vbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vhs) == 80, "AttnParams_mem.vhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, vrs) == 84, "AttnParams_mem.vrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, oo) == 88, "AttnParams_mem.oo offset");
static_assert(__builtin_offsetof(AttnParams_mem, obs) == 92, "AttnParams_mem.obs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ohs) == 96, "AttnParams_mem.ohs offset");
static_assert(__builtin_offsetof(AttnParams_mem, ors) == 100, "AttnParams_mem.ors offset");
static_assert(__builtin_offsetof(AttnParams_mem, mo) == 104, "AttnParams_mem.mo offset");
static_assert(__builtin_offsetof(AttnParams_mem, mbs) == 108, "AttnParams_mem.mbs offset");
static_assert(__builtin_offsetof(AttnParams_mem, mhs) == 112, "AttnParams_mem.mhs offset");
static_assert(__builtin_offsetof(AttnParams_mem, mrs) == 116, "AttnParams_mem.mrs offset");
static_assert(__builtin_offsetof(AttnParams_mem, rangeKeys) == 120, "AttnParams_mem.rangeKeys offset");
static_assert(__builtin_offsetof(AttnParams_mem, gridX) == 124, "AttnParams_mem.gridX offset");
static_assert(__builtin_offsetof(type_RWByteAddressBuffer_mem, data) == 0, "type_RWByteAddressBuffer_mem.data offset");
#endif

kernel void AttnSmallQ(
    constant AttnParams_mem& ap [[buffer(0)]],
    device type_RWByteAddressBuffer_mem& AQ [[buffer(1)]],
    device type_RWByteAddressBuffer_mem& AK [[buffer(2)]],
    device type_RWByteAddressBuffer_mem& AV [[buffer(3)]],
    device type_RWByteAddressBuffer_mem& AM [[buffer(5)]],
    device type_RWByteAddressBuffer_mem& AKL [[buffer(6)]],
    device type_RWByteAddressBuffer_mem& AS [[buffer(7)]],
    uint3 AttnSmallQ_gid_in [[threadgroup_position_in_grid]],
    uint3 AttnSmallQ_tid_in [[thread_position_in_threadgroup]],
    uint gl_SubgroupInvocationID_in [[thread_index_in_simdgroup]])
{
    #pragma clang fp reassociate(off)
    #pragma clang fp contract(off)
    thread array<float, 80> kErfInv = array<float, 80>{};
    threadgroup array<float, 2048> Sc;
    threadgroup array<float, 128> Red;
    threadgroup array<float, 512> Part;
    threadgroup uint BadFlag;
    thread uint3 AttnSmallQ_gid = uint3(AttnSmallQ_gid_in);
    thread uint3 AttnSmallQ_tid = uint3(AttnSmallQ_tid_in);
    thread uint gl_SubgroupInvocationID = uint(gl_SubgroupInvocationID_in);
    array<float, 8> qv;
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
    uint v_17;
    uint v_18;
    uint v_19;
    uint v_20;
    bool v_21;
    uint v_22;
    uint v_23;
    bool v_24;
    uint v_25;
    bool v_26;
    uint v_27;
    bool v_28;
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
    uint i;
    bool v_46;
    uint v_47;
    uint v_48;
    bool v_49;
    uint v_50;
    bool v_51;
    bool sc;
    bool v_52;
    uint TSize_ret;
    bool v_53;
    bool sc_1;
    bool v_54;
    bool v_55;
    bool v_56;
    uint v_57;
    uint v_58;
    uint v_59;
    uint LoadBits_ret;
    bool v_60;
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
    uint v_71;
    uint v_72;
    uint v_73;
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
    bool v_84;
    uint v_85;
    uint v_86;
    uint v_87;
    float v_88;
    float HalfToFloat_ret;
    bool v_89;
    bool v_90;
    float v_91;
    float v_92;
    float v_93;
    uint v_94;
    uint v_95;
    float v_96;
    uint v_97;
    uint v_98;
    uint v_99;
    uint v_100;
    uint v_101;
    float v_102;
    float BitsToFloat_ret;
    bool v_103;
    uint v_104;
    float v_105;
    float v_106;
    float v_107;
    uint t;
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
    int v_119;
    int v_120;
    int v_121;
    uint v_122;
    uint v_123;
    uint lim;
    int v_124;
    int v_125;
    int v_126;
    int v_127;
    int v_128;
    uint v_129;
    uint v_130;
    uint lim_1;
    bool v_131;
    uint v_132;
    uint cond;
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
    bool v_143;
    uint v_144;
    uint v_145;
    uint v_146;
    uint s;
    bool v_147;
    uint v_148;
    uint v_149;
    bool v_150;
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
    float part;
    uint i_1;
    bool v_163;
    uint v_164;
    uint v_165;
    bool v_166;
    uint t_1;
    float v_167;
    uint v_168;
    bool v_169;
    bool sc_2;
    bool v_170;
    uint TSize_ret_1;
    bool v_171;
    bool sc_3;
    bool v_172;
    bool v_173;
    bool v_174;
    uint v_175;
    uint v_176;
    uint v_177;
    uint LoadBits_ret_1;
    bool v_178;
    uint v_179;
    uint v_180;
    uint v_181;
    uint v_182;
    uint v_183;
    uint v_184;
    uint v_185;
    uint v_186;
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
    uint v_201;
    bool v_202;
    uint v_203;
    uint v_204;
    uint v_205;
    float v_206;
    float HalfToFloat_ret_1;
    bool v_207;
    bool v_208;
    float v_209;
    float v_210;
    float v_211;
    uint v_212;
    uint v_213;
    float v_214;
    uint v_215;
    uint v_216;
    uint v_217;
    uint v_218;
    uint v_219;
    float v_220;
    float BitsToFloat_ret_1;
    bool v_221;
    uint v_222;
    float v_223;
    float v_224;
    float v_225;
    float v_226;
    float part_1;
    uint v_227;
    float part_2;
    float part_3;
    uint o;
    bool v_228;
    uint v_229;
    uint v_230;
    float v_231;
    float v_232;
    uint v_233;
    float v_234;
    float v_235;
    bool sc_4;
    uint v_236;
    uint v_237;
    uint v_238;
    uint v_239;
    float v_240;
    float v_241;
    float sc_5;
    uint v_242;
    uint v_243;
    bool v_244;
    uint v_245;
    bool v_246;
    bool sc_6;
    bool sc_7;
    bool v_247;
    uint v_248;
    float stored;
    bool v_249;
    uint v_250;
    float mx;
    uint j;
    bool v_251;
    uint t_2;
    float v_252;
    float v_253;
    uint v_254;
    uint st;
    bool v_255;
    bool v_256;
    float v_257;
    uint v_258;
    float v_259;
    float v_260;
    uint v_261;
    float v_262;
    float ps;
    uint j_1;
    bool v_263;
    uint t_3;
    float v_264;
    uint v_265;
    bool v_266;
    float v_267;
    float v_268;
    float v_269;
    float ps_1;
    float p;
    uint v_270;
    uint st2;
    bool v_271;
    bool v_272;
    float v_273;
    uint v_274;
    float v_275;
    float v_276;
    uint v_277;
    float v_278;
    uint v_279;
    uint v_280;
    float a0;
    float a1;
    float a2;
    float a3;
    uint j_2;
    bool v_281;
    uint t_4;
    float v_282;
    bool v_283;
    float a0_1;
    float a1_1;
    float a2_1;
    float a3_1;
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
    bool v_299;
    uint v_300;
    bool v_301;
    bool sc_8;
    bool v_302;
    uint TSize_ret_2;
    bool v_303;
    bool sc_9;
    bool v_304;
    bool v_305;
    bool v_306;
    uint v_307;
    uint v_308;
    uint v_309;
    uint LoadBits_ret_2;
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
    float HalfToFloat_ret_2;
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
    float BitsToFloat_ret_2;
    bool v_353;
    uint v_354;
    float v_355;
    float v_356;
    float v_357;
    float v_358;
    float a0_2;
    uint v_359;
    bool v_360;
    uint v_361;
    bool v_362;
    bool sc_10;
    bool v_363;
    uint TSize_ret_3;
    bool v_364;
    bool sc_11;
    bool v_365;
    bool v_366;
    bool v_367;
    uint v_368;
    uint v_369;
    uint v_370;
    uint LoadBits_ret_3;
    bool v_371;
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
    uint v_382;
    uint v_383;
    uint v_384;
    uint v_385;
    uint v_386;
    uint v_387;
    uint v_388;
    uint v_389;
    uint v_390;
    uint v_391;
    uint v_392;
    uint v_393;
    uint v_394;
    bool v_395;
    uint v_396;
    uint v_397;
    uint v_398;
    float v_399;
    float HalfToFloat_ret_3;
    bool v_400;
    bool v_401;
    float v_402;
    float v_403;
    float v_404;
    uint v_405;
    uint v_406;
    float v_407;
    uint v_408;
    uint v_409;
    uint v_410;
    uint v_411;
    uint v_412;
    float v_413;
    float BitsToFloat_ret_3;
    bool v_414;
    uint v_415;
    float v_416;
    float v_417;
    float v_418;
    float v_419;
    float a1_2;
    uint v_420;
    bool v_421;
    uint v_422;
    bool v_423;
    bool sc_12;
    bool v_424;
    uint TSize_ret_4;
    bool v_425;
    bool sc_13;
    bool v_426;
    bool v_427;
    bool v_428;
    uint v_429;
    uint v_430;
    uint v_431;
    uint LoadBits_ret_4;
    bool v_432;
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
    uint v_449;
    uint v_450;
    uint v_451;
    uint v_452;
    uint v_453;
    uint v_454;
    uint v_455;
    bool v_456;
    uint v_457;
    uint v_458;
    uint v_459;
    float v_460;
    float HalfToFloat_ret_4;
    bool v_461;
    bool v_462;
    float v_463;
    float v_464;
    float v_465;
    uint v_466;
    uint v_467;
    float v_468;
    uint v_469;
    uint v_470;
    uint v_471;
    uint v_472;
    uint v_473;
    float v_474;
    float BitsToFloat_ret_4;
    bool v_475;
    uint v_476;
    float v_477;
    float v_478;
    float v_479;
    float v_480;
    float a2_2;
    uint v_481;
    bool v_482;
    uint v_483;
    bool v_484;
    bool sc_14;
    bool v_485;
    uint TSize_ret_5;
    bool v_486;
    bool sc_15;
    bool v_487;
    bool v_488;
    bool v_489;
    uint v_490;
    uint v_491;
    uint v_492;
    uint LoadBits_ret_5;
    bool v_493;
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
    uint v_508;
    uint v_509;
    uint v_510;
    uint v_511;
    uint v_512;
    uint v_513;
    uint v_514;
    uint v_515;
    uint v_516;
    bool v_517;
    uint v_518;
    uint v_519;
    uint v_520;
    float v_521;
    float HalfToFloat_ret_5;
    bool v_522;
    bool v_523;
    float v_524;
    float v_525;
    float v_526;
    uint v_527;
    uint v_528;
    float v_529;
    uint v_530;
    uint v_531;
    uint v_532;
    uint v_533;
    uint v_534;
    float v_535;
    float BitsToFloat_ret_5;
    bool v_536;
    uint v_537;
    float v_538;
    float v_539;
    float v_540;
    float v_541;
    float a3_2;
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
    bool v_558;
    float tot;
    uint q;
    bool v_559;
    uint v_560;
    uint v_561;
    float v_562;
    float v_563;
    uint v_564;
    uint v_565;
    uint v_566;
    uint v_567;
    uint v_568;
    uint v_569;
    uint v_570;
    uint v_571;
    uint v_572;
    bool v_573;
    uint cond_1;
    uint v_574;
    uint v_575;
    uint v_576;
    uint v_577;
    uint v_578;
    v = array<float, 80>{0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f};
    kErfInv = v;
    v_1 = AttnSmallQ_gid;
    v_2 = AttnSmallQ_tid;
    while (true) {
        v_3 = v_2.x;
        v_4 = v_1.y;
        v_5 = ap.gridX;
        v_6 = v_4 * v_5;
        v_7 = v_1.x;
        v_8 = v_6 + v_7;
        v_9 = ap.qlen;
        v_10 = v_8 % v_9;
        v_11 = v_8 / v_9;
        v_12 = ap.heads;
        v_13 = v_11 % v_12;
        v_14 = v_11 / v_12;
        v_15 = ap.batch;
        v_16 = v_14 % v_15;
        v_17 = v_14 / v_15;
        v_18 = ap.flags;
        v_19 = v_18 >> 8u;
        v_20 = v_19 & 255u;
        v_21 = v_17 >= v_20;
        if (v_21) {
            break;
        }
        v_22 = v_18 & 3u;
        v_23 = v_18 & 4u;
        v_24 = v_23 != 0u;
        v_25 = v_18 & 8u;
        v_26 = v_25 != 0u;
        v_27 = v_18 & 16u;
        v_28 = v_27 != 0u;
        v_29 = ap.kvHeads;
        v_30 = v_12 / v_29;
        v_31 = v_13 / v_30;
        v_32 = v_3 % 16u;
        v_33 = v_3 / 16u;
        qv = array<float, 8>{};
        v_34 = ap.qo;
        v_35 = ap.qbs;
        v_36 = v_16 * v_35;
        v_37 = v_34 + v_36;
        v_38 = ap.qhs;
        v_39 = v_13 * v_38;
        v_40 = v_37 + v_39;
        v_41 = ap.qrs;
        v_42 = v_10 * v_41;
        v_43 = v_40 + v_42;
        v_44 = v_32 * 8u;
        v_45 = v_43 + v_44;
        i = 0u;
        while (true) {
            v_46 = i < 8u;
            if (!(v_46)) {
                break;
            }
            v_47 = v_44 + i;
            v_48 = ap.hd;
            v_49 = v_47 < v_48;
            if (v_49) {
                v_50 = v_45 + i;
                while (true) {
                    v_51 = v_22 == 1u;
                    if (v_51) {
                        sc = v_51;
                    } else {
                        v_52 = v_22 == 2u;
                        sc = v_52;
                    }
                    if (sc) {
                        TSize_ret = 2u;
                        break;
                    }
                    v_53 = v_22 == 6u;
                    if (v_53) {
                        sc_1 = v_53;
                    } else {
                        v_54 = v_22 == 7u;
                        sc_1 = v_54;
                    }
                    if (sc_1) {
                        TSize_ret = 1u;
                        break;
                    }
                    v_55 = v_22 == 5u;
                    if (v_55) {
                        TSize_ret = 8u;
                        break;
                    }
                    TSize_ret = 4u;
                    break;
                }
                while (true) {
                    v_56 = TSize_ret == 4u;
                    if (v_56) {
                        v_57 = v_50 * 4u;
                        v_58 = v_57 >> 2u;
                        v_59 = AQ.data[v_58];
                        LoadBits_ret = v_59;
                        break;
                    }
                    v_60 = TSize_ret == 2u;
                    if (v_60) {
                        v_61 = v_50 >> 1u;
                        v_62 = v_61 * 4u;
                        v_63 = v_62 >> 2u;
                        v_64 = AQ.data[v_63];
                        v_65 = v_50 & 1u;
                        v_66 = v_65 * 16u;
                        v_67 = v_66 & 31u;
                        v_68 = v_64 >> ((v_67 & 31u));
                        v_69 = v_68 & 65535u;
                        LoadBits_ret = v_69;
                        break;
                    }
                    v_70 = v_50 >> 2u;
                    v_71 = v_70 * 4u;
                    v_72 = v_71 >> 2u;
                    v_73 = AQ.data[v_72];
                    v_74 = v_50 & 3u;
                    v_75 = v_74 * 8u;
                    v_76 = v_75 & 31u;
                    v_77 = v_73 >> ((v_76 & 31u));
                    v_78 = v_77 & 255u;
                    LoadBits_ret = v_78;
                    break;
                }
                while (true) {
                    if (v_51) {
                        while (true) {
                            v_79 = LoadBits_ret & 32768u;
                            v_80 = v_79 << 16u;
                            v_81 = LoadBits_ret >> 10u;
                            v_82 = v_81 & 31u;
                            v_83 = LoadBits_ret & 1023u;
                            v_84 = v_82 == 31u;
                            if (v_84) {
                                v_85 = v_80 | 2139095040u;
                                v_86 = v_83 << 13u;
                                v_87 = v_85 | v_86;
                                v_88 = as_type<float>(v_87);
                                HalfToFloat_ret = v_88;
                                break;
                            }
                            v_89 = v_82 == 0u;
                            if (v_89) {
                                v_90 = v_83 == 0u;
                                if (v_90) {
                                    v_91 = as_type<float>(v_80);
                                    HalfToFloat_ret = v_91;
                                    break;
                                }
                                v_92 = float(v_83);
                                v_93 = v_92 * (5.9604645e-08f);
                                v_94 = as_type<uint>(v_93);
                                v_95 = v_94 | v_80;
                                v_96 = as_type<float>(v_95);
                                HalfToFloat_ret = v_96;
                                break;
                            }
                            v_97 = v_82 + 112u;
                            v_98 = v_97 << 23u;
                            v_99 = v_80 | v_98;
                            v_100 = v_83 << 13u;
                            v_101 = v_99 | v_100;
                            v_102 = as_type<float>(v_101);
                            HalfToFloat_ret = v_102;
                            break;
                        }
                        BitsToFloat_ret = HalfToFloat_ret;
                        break;
                    }
                    v_103 = v_22 == 2u;
                    if (v_103) {
                        v_104 = LoadBits_ret << 16u;
                        v_105 = as_type<float>(v_104);
                        BitsToFloat_ret = v_105;
                        break;
                    }
                    v_106 = as_type<float>(LoadBits_ret);
                    BitsToFloat_ret = v_106;
                    break;
                }
                v_107 = BitsToFloat_ret;
            } else {
                v_107 = 0.0f;
            }
            t = i;
            qv[t] = v_107;
            v_108 = i + 1u;
            i = v_108;
        }
        v_109 = ap.rangeKeys;
        v_110 = v_17 * v_109;
        v_111 = ap.klen;
        v_112 = v_110 + v_109;
        v_113 = min(v_111, v_112);
        if (v_26) {
            v_114 = ap.klOff;
            v_115 = v_114 + v_16;
            v_116 = v_115 * 4u;
            v_117 = v_116 >> 2u;
            v_118 = AKL.data[v_117];
            v_119 = as_type<int>(v_118);
            v_120 = int(v_111);
            v_121 = clamp(v_119, 0, v_120);
            v_122 = uint(v_121);
            v_123 = min(v_113, v_122);
            lim = v_123;
        } else {
            lim = v_113;
        }
        if (v_28) {
            v_124 = int(v_10);
            v_125 = ap.causalOff;
            v_126 = v_124 + v_125;
            v_127 = v_126 + 1;
            v_128 = max(v_127, 0);
            v_129 = uint(v_128);
            v_130 = min(lim, v_129);
            lim_1 = v_130;
        } else {
            lim_1 = lim;
        }
        v_131 = lim_1 > v_110;
        if (v_131) {
            v_132 = lim_1 - v_110;
            cond = v_132;
        } else {
            cond = 0u;
        }
        v_133 = ap.mo;
        v_134 = ap.mbs;
        v_135 = v_16 * v_134;
        v_136 = v_133 + v_135;
        v_137 = ap.mhs;
        v_138 = v_13 * v_137;
        v_139 = v_136 + v_138;
        v_140 = ap.mrs;
        v_141 = v_10 * v_140;
        v_142 = v_139 + v_141;
        v_143 = v_3 == 0u;
        if (v_143) {
            BadFlag = 0u;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_144 = cond + 8u;
        v_145 = v_144 - 1u;
        v_146 = v_145 / 8u;
        s = 0u;
        while (true) {
            v_147 = s < v_146;
            if (!(v_147)) {
                break;
            }
            v_148 = s * 8u;
            v_149 = v_148 + v_33;
            v_150 = v_149 < cond;
            v_151 = v_110 + v_149;
            if (v_150) {
                v_152 = ap.ko;
                v_153 = ap.kbs;
                v_154 = v_16 * v_153;
                v_155 = v_152 + v_154;
                v_156 = ap.khs;
                v_157 = v_31 * v_156;
                v_158 = v_155 + v_157;
                v_159 = ap.krs;
                v_160 = v_151 * v_159;
                v_161 = v_158 + v_160;
                v_162 = v_161 + v_44;
                part = 0.0f;
                i_1 = 0u;
                while (true) {
                    v_163 = i_1 < 8u;
                    if (!(v_163)) {
                        break;
                    }
                    v_164 = v_44 + i_1;
                    v_165 = ap.hd;
                    v_166 = v_164 < v_165;
                    if (v_166) {
                        t_1 = i_1;
                        v_167 = qv[t_1];
                        v_168 = v_162 + i_1;
                        while (true) {
                            v_169 = v_22 == 1u;
                            if (v_169) {
                                sc_2 = v_169;
                            } else {
                                v_170 = v_22 == 2u;
                                sc_2 = v_170;
                            }
                            if (sc_2) {
                                TSize_ret_1 = 2u;
                                break;
                            }
                            v_171 = v_22 == 6u;
                            if (v_171) {
                                sc_3 = v_171;
                            } else {
                                v_172 = v_22 == 7u;
                                sc_3 = v_172;
                            }
                            if (sc_3) {
                                TSize_ret_1 = 1u;
                                break;
                            }
                            v_173 = v_22 == 5u;
                            if (v_173) {
                                TSize_ret_1 = 8u;
                                break;
                            }
                            TSize_ret_1 = 4u;
                            break;
                        }
                        while (true) {
                            v_174 = TSize_ret_1 == 4u;
                            if (v_174) {
                                v_175 = v_168 * 4u;
                                v_176 = v_175 >> 2u;
                                v_177 = AK.data[v_176];
                                LoadBits_ret_1 = v_177;
                                break;
                            }
                            v_178 = TSize_ret_1 == 2u;
                            if (v_178) {
                                v_179 = v_168 >> 1u;
                                v_180 = v_179 * 4u;
                                v_181 = v_180 >> 2u;
                                v_182 = AK.data[v_181];
                                v_183 = v_168 & 1u;
                                v_184 = v_183 * 16u;
                                v_185 = v_184 & 31u;
                                v_186 = v_182 >> ((v_185 & 31u));
                                v_187 = v_186 & 65535u;
                                LoadBits_ret_1 = v_187;
                                break;
                            }
                            v_188 = v_168 >> 2u;
                            v_189 = v_188 * 4u;
                            v_190 = v_189 >> 2u;
                            v_191 = AK.data[v_190];
                            v_192 = v_168 & 3u;
                            v_193 = v_192 * 8u;
                            v_194 = v_193 & 31u;
                            v_195 = v_191 >> ((v_194 & 31u));
                            v_196 = v_195 & 255u;
                            LoadBits_ret_1 = v_196;
                            break;
                        }
                        while (true) {
                            if (v_169) {
                                while (true) {
                                    v_197 = LoadBits_ret_1 & 32768u;
                                    v_198 = v_197 << 16u;
                                    v_199 = LoadBits_ret_1 >> 10u;
                                    v_200 = v_199 & 31u;
                                    v_201 = LoadBits_ret_1 & 1023u;
                                    v_202 = v_200 == 31u;
                                    if (v_202) {
                                        v_203 = v_198 | 2139095040u;
                                        v_204 = v_201 << 13u;
                                        v_205 = v_203 | v_204;
                                        v_206 = as_type<float>(v_205);
                                        HalfToFloat_ret_1 = v_206;
                                        break;
                                    }
                                    v_207 = v_200 == 0u;
                                    if (v_207) {
                                        v_208 = v_201 == 0u;
                                        if (v_208) {
                                            v_209 = as_type<float>(v_198);
                                            HalfToFloat_ret_1 = v_209;
                                            break;
                                        }
                                        v_210 = float(v_201);
                                        v_211 = v_210 * (5.9604645e-08f);
                                        v_212 = as_type<uint>(v_211);
                                        v_213 = v_212 | v_198;
                                        v_214 = as_type<float>(v_213);
                                        HalfToFloat_ret_1 = v_214;
                                        break;
                                    }
                                    v_215 = v_200 + 112u;
                                    v_216 = v_215 << 23u;
                                    v_217 = v_198 | v_216;
                                    v_218 = v_201 << 13u;
                                    v_219 = v_217 | v_218;
                                    v_220 = as_type<float>(v_219);
                                    HalfToFloat_ret_1 = v_220;
                                    break;
                                }
                                BitsToFloat_ret_1 = HalfToFloat_ret_1;
                                break;
                            }
                            v_221 = v_22 == 2u;
                            if (v_221) {
                                v_222 = LoadBits_ret_1 << 16u;
                                v_223 = as_type<float>(v_222);
                                BitsToFloat_ret_1 = v_223;
                                break;
                            }
                            v_224 = as_type<float>(LoadBits_ret_1);
                            BitsToFloat_ret_1 = v_224;
                            break;
                        }
                        v_225 = v_167 * BitsToFloat_ret_1;
                        v_226 = part + v_225;
                        part_1 = v_226;
                    } else {
                        part_1 = part;
                    }
                    v_227 = i_1 + 1u;
                    part = part_1;
                    i_1 = v_227;
                }
                part_2 = part;
            } else {
                part_2 = 0.0f;
            }
            part_3 = part_2;
            o = 1u;
            while (true) {
                v_228 = o < 16u;
                if (!(v_228)) {
                    break;
                }
                v_229 = gl_SubgroupInvocationID;
                v_230 = v_229 ^ o;
                v_231 = simd_shuffle(part_3, ushort(v_230));
                v_232 = part_3 + v_231;
                v_233 = o << 1u;
                part_3 = v_232;
                o = v_233;
            }
            v_234 = ap.scale;
            v_235 = part_3 * v_234;
            if (v_24) {
                sc_4 = v_150;
            } else {
                sc_4 = v_24;
            }
            if (sc_4) {
                v_236 = v_142 + v_151;
                v_237 = v_236 * 4u;
                v_238 = v_237 >> 2u;
                v_239 = AM.data[v_238];
                v_240 = as_type<float>(v_239);
                v_241 = v_235 + v_240;
                sc_5 = v_241;
            } else {
                sc_5 = v_235;
            }
            if (v_150) {
                v_242 = as_type<uint>(sc_5);
                v_243 = v_242 & 2139095040u;
                v_244 = v_243 == 2139095040u;
                if (v_244) {
                    v_245 = v_242 & 8388607u;
                    v_246 = v_245 != 0u;
                    sc_6 = v_246;
                } else {
                    sc_6 = v_244;
                }
                if (sc_6) {
                    sc_7 = sc_6;
                } else {
                    v_247 = v_242 == 2139095040u;
                    sc_7 = v_247;
                }
                if (sc_7) {
                    v_248 = atomic_fetch_or_explicit((threadgroup atomic_uint*)&BadFlag, 1u, memory_order_relaxed);
                    stored = as_type<float>(4286578688u);
                } else {
                    stored = sc_5;
                }
                v_249 = v_32 == 0u;
                if (v_249) {
                    Sc[v_149] = stored;
                }
            }
            v_250 = s + 1u;
            s = v_250;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
        mx = as_type<float>(4286578688u);
        j = v_3;
        while (true) {
            v_251 = j < cond;
            if (!(v_251)) {
                break;
            }
            t_2 = j;
            v_252 = Sc[t_2];
            v_253 = max(mx, v_252);
            v_254 = j + 128u;
            mx = v_253;
            j = v_254;
        }
        Red[v_3] = mx;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        st = 64u;
        while (true) {
            v_255 = st > 0u;
            if (!(v_255)) {
                break;
            }
            v_256 = v_3 < st;
            if (v_256) {
                v_257 = Red[v_3];
                v_258 = v_3 + st;
                v_259 = Red[v_258];
                v_260 = max(v_257, v_259);
                Red[v_3] = v_260;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_261 = st >> 1u;
            st = v_261;
        }
        v_262 = Red[0];
        threadgroup_barrier(mem_flags::mem_threadgroup);
        ps = 0.0f;
        j_1 = v_3;
        while (true) {
            v_263 = j_1 < cond;
            if (!(v_263)) {
                break;
            }
            t_3 = j_1;
            v_264 = Sc[t_3];
            v_265 = as_type<uint>(v_264);
            v_266 = v_265 != 4286578688u;
            if (v_266) {
                v_267 = v_264 - v_262;
                v_268 = exp(v_267);
                v_269 = ps + v_268;
                ps_1 = v_269;
                p = v_268;
            } else {
                ps_1 = ps;
                p = (-1.0f);
            }
            Sc[t_3] = p;
            v_270 = j_1 + 128u;
            ps = ps_1;
            j_1 = v_270;
        }
        Red[v_3] = ps;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        st2 = 64u;
        while (true) {
            v_271 = st2 > 0u;
            if (!(v_271)) {
                break;
            }
            v_272 = v_3 < st2;
            if (v_272) {
                v_273 = Red[v_3];
                v_274 = v_3 + st2;
                v_275 = Red[v_274];
                v_276 = v_273 + v_275;
                Red[v_3] = v_276;
            }
            threadgroup_barrier(mem_flags::mem_threadgroup);
            v_277 = st2 >> 1u;
            st2 = v_277;
        }
        v_278 = Red[0];
        v_279 = v_3 % 32u;
        v_280 = v_3 / 32u;
        a0 = 0.0f;
        a1 = 0.0f;
        a2 = 0.0f;
        a3 = 0.0f;
        j_2 = v_280;
        while (true) {
            v_281 = j_2 < cond;
            if (!(v_281)) {
                break;
            }
            t_4 = j_2;
            v_282 = Sc[t_4];
            v_283 = v_282 < 0.0f;
            if (v_283) {
                a0_1 = a0;
                a1_1 = a1;
                a2_1 = a2;
                a3_1 = a3;
                v_284 = j_2 + 4u;
                a0 = a0_1;
                a1 = a1_1;
                a2 = a2_1;
                a3 = a3_1;
                j_2 = v_284;
                continue;
            }
            v_285 = ap.vo;
            v_286 = ap.vbs;
            v_287 = v_16 * v_286;
            v_288 = v_285 + v_287;
            v_289 = ap.vhs;
            v_290 = v_31 * v_289;
            v_291 = v_288 + v_290;
            v_292 = v_110 + j_2;
            v_293 = ap.vrs;
            v_294 = v_292 * v_293;
            v_295 = v_291 + v_294;
            v_296 = v_279 * 4u;
            v_297 = v_295 + v_296;
            v_298 = ap.hd;
            v_299 = v_296 < v_298;
            if (v_299) {
                v_300 = v_297 + 0u;
                while (true) {
                    v_301 = v_22 == 1u;
                    if (v_301) {
                        sc_8 = v_301;
                    } else {
                        v_302 = v_22 == 2u;
                        sc_8 = v_302;
                    }
                    if (sc_8) {
                        TSize_ret_2 = 2u;
                        break;
                    }
                    v_303 = v_22 == 6u;
                    if (v_303) {
                        sc_9 = v_303;
                    } else {
                        v_304 = v_22 == 7u;
                        sc_9 = v_304;
                    }
                    if (sc_9) {
                        TSize_ret_2 = 1u;
                        break;
                    }
                    v_305 = v_22 == 5u;
                    if (v_305) {
                        TSize_ret_2 = 8u;
                        break;
                    }
                    TSize_ret_2 = 4u;
                    break;
                }
                while (true) {
                    v_306 = TSize_ret_2 == 4u;
                    if (v_306) {
                        v_307 = v_300 * 4u;
                        v_308 = v_307 >> 2u;
                        v_309 = AV.data[v_308];
                        LoadBits_ret_2 = v_309;
                        break;
                    }
                    v_310 = TSize_ret_2 == 2u;
                    if (v_310) {
                        v_311 = v_300 >> 1u;
                        v_312 = v_311 * 4u;
                        v_313 = v_312 >> 2u;
                        v_314 = AV.data[v_313];
                        v_315 = v_300 & 1u;
                        v_316 = v_315 * 16u;
                        v_317 = v_316 & 31u;
                        v_318 = v_314 >> ((v_317 & 31u));
                        v_319 = v_318 & 65535u;
                        LoadBits_ret_2 = v_319;
                        break;
                    }
                    v_320 = v_300 >> 2u;
                    v_321 = v_320 * 4u;
                    v_322 = v_321 >> 2u;
                    v_323 = AV.data[v_322];
                    v_324 = v_300 & 3u;
                    v_325 = v_324 * 8u;
                    v_326 = v_325 & 31u;
                    v_327 = v_323 >> ((v_326 & 31u));
                    v_328 = v_327 & 255u;
                    LoadBits_ret_2 = v_328;
                    break;
                }
                while (true) {
                    if (v_301) {
                        while (true) {
                            v_329 = LoadBits_ret_2 & 32768u;
                            v_330 = v_329 << 16u;
                            v_331 = LoadBits_ret_2 >> 10u;
                            v_332 = v_331 & 31u;
                            v_333 = LoadBits_ret_2 & 1023u;
                            v_334 = v_332 == 31u;
                            if (v_334) {
                                v_335 = v_330 | 2139095040u;
                                v_336 = v_333 << 13u;
                                v_337 = v_335 | v_336;
                                v_338 = as_type<float>(v_337);
                                HalfToFloat_ret_2 = v_338;
                                break;
                            }
                            v_339 = v_332 == 0u;
                            if (v_339) {
                                v_340 = v_333 == 0u;
                                if (v_340) {
                                    v_341 = as_type<float>(v_330);
                                    HalfToFloat_ret_2 = v_341;
                                    break;
                                }
                                v_342 = float(v_333);
                                v_343 = v_342 * (5.9604645e-08f);
                                v_344 = as_type<uint>(v_343);
                                v_345 = v_344 | v_330;
                                v_346 = as_type<float>(v_345);
                                HalfToFloat_ret_2 = v_346;
                                break;
                            }
                            v_347 = v_332 + 112u;
                            v_348 = v_347 << 23u;
                            v_349 = v_330 | v_348;
                            v_350 = v_333 << 13u;
                            v_351 = v_349 | v_350;
                            v_352 = as_type<float>(v_351);
                            HalfToFloat_ret_2 = v_352;
                            break;
                        }
                        BitsToFloat_ret_2 = HalfToFloat_ret_2;
                        break;
                    }
                    v_353 = v_22 == 2u;
                    if (v_353) {
                        v_354 = LoadBits_ret_2 << 16u;
                        v_355 = as_type<float>(v_354);
                        BitsToFloat_ret_2 = v_355;
                        break;
                    }
                    v_356 = as_type<float>(LoadBits_ret_2);
                    BitsToFloat_ret_2 = v_356;
                    break;
                }
                v_357 = v_282 * BitsToFloat_ret_2;
                v_358 = a0 + v_357;
                a0_2 = v_358;
            } else {
                a0_2 = a0;
            }
            v_359 = v_296 + 1u;
            v_360 = v_359 < v_298;
            if (v_360) {
                v_361 = v_297 + 1u;
                while (true) {
                    v_362 = v_22 == 1u;
                    if (v_362) {
                        sc_10 = v_362;
                    } else {
                        v_363 = v_22 == 2u;
                        sc_10 = v_363;
                    }
                    if (sc_10) {
                        TSize_ret_3 = 2u;
                        break;
                    }
                    v_364 = v_22 == 6u;
                    if (v_364) {
                        sc_11 = v_364;
                    } else {
                        v_365 = v_22 == 7u;
                        sc_11 = v_365;
                    }
                    if (sc_11) {
                        TSize_ret_3 = 1u;
                        break;
                    }
                    v_366 = v_22 == 5u;
                    if (v_366) {
                        TSize_ret_3 = 8u;
                        break;
                    }
                    TSize_ret_3 = 4u;
                    break;
                }
                while (true) {
                    v_367 = TSize_ret_3 == 4u;
                    if (v_367) {
                        v_368 = v_361 * 4u;
                        v_369 = v_368 >> 2u;
                        v_370 = AV.data[v_369];
                        LoadBits_ret_3 = v_370;
                        break;
                    }
                    v_371 = TSize_ret_3 == 2u;
                    if (v_371) {
                        v_372 = v_361 >> 1u;
                        v_373 = v_372 * 4u;
                        v_374 = v_373 >> 2u;
                        v_375 = AV.data[v_374];
                        v_376 = v_361 & 1u;
                        v_377 = v_376 * 16u;
                        v_378 = v_377 & 31u;
                        v_379 = v_375 >> ((v_378 & 31u));
                        v_380 = v_379 & 65535u;
                        LoadBits_ret_3 = v_380;
                        break;
                    }
                    v_381 = v_361 >> 2u;
                    v_382 = v_381 * 4u;
                    v_383 = v_382 >> 2u;
                    v_384 = AV.data[v_383];
                    v_385 = v_361 & 3u;
                    v_386 = v_385 * 8u;
                    v_387 = v_386 & 31u;
                    v_388 = v_384 >> ((v_387 & 31u));
                    v_389 = v_388 & 255u;
                    LoadBits_ret_3 = v_389;
                    break;
                }
                while (true) {
                    if (v_362) {
                        while (true) {
                            v_390 = LoadBits_ret_3 & 32768u;
                            v_391 = v_390 << 16u;
                            v_392 = LoadBits_ret_3 >> 10u;
                            v_393 = v_392 & 31u;
                            v_394 = LoadBits_ret_3 & 1023u;
                            v_395 = v_393 == 31u;
                            if (v_395) {
                                v_396 = v_391 | 2139095040u;
                                v_397 = v_394 << 13u;
                                v_398 = v_396 | v_397;
                                v_399 = as_type<float>(v_398);
                                HalfToFloat_ret_3 = v_399;
                                break;
                            }
                            v_400 = v_393 == 0u;
                            if (v_400) {
                                v_401 = v_394 == 0u;
                                if (v_401) {
                                    v_402 = as_type<float>(v_391);
                                    HalfToFloat_ret_3 = v_402;
                                    break;
                                }
                                v_403 = float(v_394);
                                v_404 = v_403 * (5.9604645e-08f);
                                v_405 = as_type<uint>(v_404);
                                v_406 = v_405 | v_391;
                                v_407 = as_type<float>(v_406);
                                HalfToFloat_ret_3 = v_407;
                                break;
                            }
                            v_408 = v_393 + 112u;
                            v_409 = v_408 << 23u;
                            v_410 = v_391 | v_409;
                            v_411 = v_394 << 13u;
                            v_412 = v_410 | v_411;
                            v_413 = as_type<float>(v_412);
                            HalfToFloat_ret_3 = v_413;
                            break;
                        }
                        BitsToFloat_ret_3 = HalfToFloat_ret_3;
                        break;
                    }
                    v_414 = v_22 == 2u;
                    if (v_414) {
                        v_415 = LoadBits_ret_3 << 16u;
                        v_416 = as_type<float>(v_415);
                        BitsToFloat_ret_3 = v_416;
                        break;
                    }
                    v_417 = as_type<float>(LoadBits_ret_3);
                    BitsToFloat_ret_3 = v_417;
                    break;
                }
                v_418 = v_282 * BitsToFloat_ret_3;
                v_419 = a1 + v_418;
                a1_2 = v_419;
            } else {
                a1_2 = a1;
            }
            v_420 = v_296 + 2u;
            v_421 = v_420 < v_298;
            if (v_421) {
                v_422 = v_297 + 2u;
                while (true) {
                    v_423 = v_22 == 1u;
                    if (v_423) {
                        sc_12 = v_423;
                    } else {
                        v_424 = v_22 == 2u;
                        sc_12 = v_424;
                    }
                    if (sc_12) {
                        TSize_ret_4 = 2u;
                        break;
                    }
                    v_425 = v_22 == 6u;
                    if (v_425) {
                        sc_13 = v_425;
                    } else {
                        v_426 = v_22 == 7u;
                        sc_13 = v_426;
                    }
                    if (sc_13) {
                        TSize_ret_4 = 1u;
                        break;
                    }
                    v_427 = v_22 == 5u;
                    if (v_427) {
                        TSize_ret_4 = 8u;
                        break;
                    }
                    TSize_ret_4 = 4u;
                    break;
                }
                while (true) {
                    v_428 = TSize_ret_4 == 4u;
                    if (v_428) {
                        v_429 = v_422 * 4u;
                        v_430 = v_429 >> 2u;
                        v_431 = AV.data[v_430];
                        LoadBits_ret_4 = v_431;
                        break;
                    }
                    v_432 = TSize_ret_4 == 2u;
                    if (v_432) {
                        v_433 = v_422 >> 1u;
                        v_434 = v_433 * 4u;
                        v_435 = v_434 >> 2u;
                        v_436 = AV.data[v_435];
                        v_437 = v_422 & 1u;
                        v_438 = v_437 * 16u;
                        v_439 = v_438 & 31u;
                        v_440 = v_436 >> ((v_439 & 31u));
                        v_441 = v_440 & 65535u;
                        LoadBits_ret_4 = v_441;
                        break;
                    }
                    v_442 = v_422 >> 2u;
                    v_443 = v_442 * 4u;
                    v_444 = v_443 >> 2u;
                    v_445 = AV.data[v_444];
                    v_446 = v_422 & 3u;
                    v_447 = v_446 * 8u;
                    v_448 = v_447 & 31u;
                    v_449 = v_445 >> ((v_448 & 31u));
                    v_450 = v_449 & 255u;
                    LoadBits_ret_4 = v_450;
                    break;
                }
                while (true) {
                    if (v_423) {
                        while (true) {
                            v_451 = LoadBits_ret_4 & 32768u;
                            v_452 = v_451 << 16u;
                            v_453 = LoadBits_ret_4 >> 10u;
                            v_454 = v_453 & 31u;
                            v_455 = LoadBits_ret_4 & 1023u;
                            v_456 = v_454 == 31u;
                            if (v_456) {
                                v_457 = v_452 | 2139095040u;
                                v_458 = v_455 << 13u;
                                v_459 = v_457 | v_458;
                                v_460 = as_type<float>(v_459);
                                HalfToFloat_ret_4 = v_460;
                                break;
                            }
                            v_461 = v_454 == 0u;
                            if (v_461) {
                                v_462 = v_455 == 0u;
                                if (v_462) {
                                    v_463 = as_type<float>(v_452);
                                    HalfToFloat_ret_4 = v_463;
                                    break;
                                }
                                v_464 = float(v_455);
                                v_465 = v_464 * (5.9604645e-08f);
                                v_466 = as_type<uint>(v_465);
                                v_467 = v_466 | v_452;
                                v_468 = as_type<float>(v_467);
                                HalfToFloat_ret_4 = v_468;
                                break;
                            }
                            v_469 = v_454 + 112u;
                            v_470 = v_469 << 23u;
                            v_471 = v_452 | v_470;
                            v_472 = v_455 << 13u;
                            v_473 = v_471 | v_472;
                            v_474 = as_type<float>(v_473);
                            HalfToFloat_ret_4 = v_474;
                            break;
                        }
                        BitsToFloat_ret_4 = HalfToFloat_ret_4;
                        break;
                    }
                    v_475 = v_22 == 2u;
                    if (v_475) {
                        v_476 = LoadBits_ret_4 << 16u;
                        v_477 = as_type<float>(v_476);
                        BitsToFloat_ret_4 = v_477;
                        break;
                    }
                    v_478 = as_type<float>(LoadBits_ret_4);
                    BitsToFloat_ret_4 = v_478;
                    break;
                }
                v_479 = v_282 * BitsToFloat_ret_4;
                v_480 = a2 + v_479;
                a2_2 = v_480;
            } else {
                a2_2 = a2;
            }
            v_481 = v_296 + 3u;
            v_482 = v_481 < v_298;
            if (v_482) {
                v_483 = v_297 + 3u;
                while (true) {
                    v_484 = v_22 == 1u;
                    if (v_484) {
                        sc_14 = v_484;
                    } else {
                        v_485 = v_22 == 2u;
                        sc_14 = v_485;
                    }
                    if (sc_14) {
                        TSize_ret_5 = 2u;
                        break;
                    }
                    v_486 = v_22 == 6u;
                    if (v_486) {
                        sc_15 = v_486;
                    } else {
                        v_487 = v_22 == 7u;
                        sc_15 = v_487;
                    }
                    if (sc_15) {
                        TSize_ret_5 = 1u;
                        break;
                    }
                    v_488 = v_22 == 5u;
                    if (v_488) {
                        TSize_ret_5 = 8u;
                        break;
                    }
                    TSize_ret_5 = 4u;
                    break;
                }
                while (true) {
                    v_489 = TSize_ret_5 == 4u;
                    if (v_489) {
                        v_490 = v_483 * 4u;
                        v_491 = v_490 >> 2u;
                        v_492 = AV.data[v_491];
                        LoadBits_ret_5 = v_492;
                        break;
                    }
                    v_493 = TSize_ret_5 == 2u;
                    if (v_493) {
                        v_494 = v_483 >> 1u;
                        v_495 = v_494 * 4u;
                        v_496 = v_495 >> 2u;
                        v_497 = AV.data[v_496];
                        v_498 = v_483 & 1u;
                        v_499 = v_498 * 16u;
                        v_500 = v_499 & 31u;
                        v_501 = v_497 >> ((v_500 & 31u));
                        v_502 = v_501 & 65535u;
                        LoadBits_ret_5 = v_502;
                        break;
                    }
                    v_503 = v_483 >> 2u;
                    v_504 = v_503 * 4u;
                    v_505 = v_504 >> 2u;
                    v_506 = AV.data[v_505];
                    v_507 = v_483 & 3u;
                    v_508 = v_507 * 8u;
                    v_509 = v_508 & 31u;
                    v_510 = v_506 >> ((v_509 & 31u));
                    v_511 = v_510 & 255u;
                    LoadBits_ret_5 = v_511;
                    break;
                }
                while (true) {
                    if (v_484) {
                        while (true) {
                            v_512 = LoadBits_ret_5 & 32768u;
                            v_513 = v_512 << 16u;
                            v_514 = LoadBits_ret_5 >> 10u;
                            v_515 = v_514 & 31u;
                            v_516 = LoadBits_ret_5 & 1023u;
                            v_517 = v_515 == 31u;
                            if (v_517) {
                                v_518 = v_513 | 2139095040u;
                                v_519 = v_516 << 13u;
                                v_520 = v_518 | v_519;
                                v_521 = as_type<float>(v_520);
                                HalfToFloat_ret_5 = v_521;
                                break;
                            }
                            v_522 = v_515 == 0u;
                            if (v_522) {
                                v_523 = v_516 == 0u;
                                if (v_523) {
                                    v_524 = as_type<float>(v_513);
                                    HalfToFloat_ret_5 = v_524;
                                    break;
                                }
                                v_525 = float(v_516);
                                v_526 = v_525 * (5.9604645e-08f);
                                v_527 = as_type<uint>(v_526);
                                v_528 = v_527 | v_513;
                                v_529 = as_type<float>(v_528);
                                HalfToFloat_ret_5 = v_529;
                                break;
                            }
                            v_530 = v_515 + 112u;
                            v_531 = v_530 << 23u;
                            v_532 = v_513 | v_531;
                            v_533 = v_516 << 13u;
                            v_534 = v_532 | v_533;
                            v_535 = as_type<float>(v_534);
                            HalfToFloat_ret_5 = v_535;
                            break;
                        }
                        BitsToFloat_ret_5 = HalfToFloat_ret_5;
                        break;
                    }
                    v_536 = v_22 == 2u;
                    if (v_536) {
                        v_537 = LoadBits_ret_5 << 16u;
                        v_538 = as_type<float>(v_537);
                        BitsToFloat_ret_5 = v_538;
                        break;
                    }
                    v_539 = as_type<float>(LoadBits_ret_5);
                    BitsToFloat_ret_5 = v_539;
                    break;
                }
                v_540 = v_282 * BitsToFloat_ret_5;
                v_541 = a3 + v_540;
                a3_2 = v_541;
            } else {
                a3_2 = a3;
            }
            a0_1 = a0_2;
            a1_1 = a1_2;
            a2_1 = a2_2;
            a3_1 = a3_2;
            v_284 = j_2 + 4u;
            a0 = a0_1;
            a1 = a1_1;
            a2 = a2_1;
            a3 = a3_1;
            j_2 = v_284;
        }
        v_542 = v_280 * 128u;
        v_543 = v_279 * 4u;
        v_544 = v_542 + v_543;
        Part[v_544] = a0;
        v_545 = v_544 + 1u;
        Part[v_545] = a1;
        v_546 = v_544 + 2u;
        Part[v_546] = a2;
        v_547 = v_544 + 3u;
        Part[v_547] = a3;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        v_548 = v_17 * v_15;
        v_549 = v_548 * v_12;
        v_550 = v_16 * v_12;
        v_551 = v_549 + v_550;
        v_552 = v_551 + v_13;
        v_553 = v_552 * v_9;
        v_554 = v_553 + v_10;
        v_555 = ap.hd;
        v_556 = v_555 + 2u;
        v_557 = v_554 * v_556;
        v_558 = v_3 < v_555;
        if (v_558) {
            tot = 0.0f;
            q = 0u;
            while (true) {
                v_559 = q < 4u;
                if (!(v_559)) {
                    break;
                }
                v_560 = q * 128u;
                v_561 = v_560 + v_3;
                v_562 = Part[v_561];
                v_563 = tot + v_562;
                v_564 = q + 1u;
                tot = v_563;
                q = v_564;
            }
            v_565 = v_557 + 2u;
            v_566 = v_565 + v_3;
            v_567 = v_566 * 4u;
            v_568 = v_567 >> 2u;
            v_569 = as_type<uint>(tot);
            AS.data[v_568] = v_569;
        }
        if (v_143) {
            v_570 = v_557 * 4u;
            v_571 = v_570 >> 2u;
            v_572 = BadFlag;
            v_573 = v_572 != 0u;
            if (v_573) {
                cond_1 = 2143289344u;
            } else {
                v_574 = as_type<uint>(v_262);
                cond_1 = v_574;
            }
            AS.data[v_571] = cond_1;
            v_575 = v_557 + 1u;
            v_576 = v_575 * 4u;
            v_577 = v_576 >> 2u;
            v_578 = as_type<uint>(v_278);
            AS.data[v_577] = v_578;
        }
        break;
    }
    return;
}

