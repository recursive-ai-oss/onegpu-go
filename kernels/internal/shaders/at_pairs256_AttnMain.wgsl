enable subgroups;
diagnostic(off, subgroup_uniformity);

var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(7) var<uniform> ap: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> AQ: array<u32>;
@group(0) @binding(1) var<storage, read_write> AK: array<u32>;
@group(0) @binding(2) var<storage, read_write> AV: array<u32>;
@group(0) @binding(3) var<storage, read_write> AO: array<atomic<u32>>;
@group(0) @binding(4) var<storage, read_write> AM: array<u32>;
@group(0) @binding(5) var<storage, read_write> AKL: array<u32>;
@group(0) @binding(6) var<storage, read_write> AS: array<u32>;
var<workgroup> Ks: array<f32, 2048>;
var<workgroup> Vs: array<f32, 2048>;

@compute @workgroup_size(64, 1, 1)
fn AttnMain(@builtin(workgroup_id) a_AttnMain_gid: vec3<u32>, @builtin(local_invocation_id) a_AttnMain_tid: vec3<u32>, @builtin(subgroup_invocation_id) a_gl_SubgroupInvocationID: u32) {
  var l0_qv: array<f32, 128>;
  var l1_acc: array<f32, 129>;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: u32;
  var p8: f32;
  var p9: f32;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: f32;
  var p14: f32;
  var p15: bool;
  var p16: u32;
  var p17: bool;
  var p18: bool;
  var p19: u32;
  var p20: bool;
  var p21: bool;
  var p22: u32;
  var p23: u32;
  var p24: u32;
  var p25: bool;
  var p26: f32;
  var p27: f32;
  var p28: bool;
  var p29: u32;
  var p30: bool;
  var p31: bool;
  var p32: u32;
  var p33: bool;
  var p34: bool;
  var p35: u32;
  var p36: u32;
  var p37: u32;
  var p38: f32;
  var p39: f32;
  var p40: bool;
  var p41: u32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: bool;
  var p46: bool;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: f32;
  var p51: f32;
  var p52: bool;
  var p53: u32;
  var p54: bool;
  var p55: bool;
  var p56: u32;
  var p57: bool;
  var p58: bool;
  var p59: u32;
  var p60: u32;
  var p61: u32;
  var p62: f32;
  var p63: f32;
  var p64: u32;
  var p65: u32;
  var p66: u32;
  var p67: u32;
  var p68: f32;
  var p69: f32;
  var p70: bool;
  var p71: u32;
  var p72: f32;
  var p73: u32;
  var p74: f32;
  var p75: bool;
  var p76: bool;
  var p77: u32;
  var p78: f32;
  var p79: f32;
  var p80: u32;
  var p81: f32;
  var p82: f32;
  var p83: bool;
  var p84: bool;
  var p85: bool;
  var p86: bool;
  var p87: u32;
  var p88: u32;
  var p89: f32;
  var p90: f32;
  var p91: bool;
  var p92: bool;
  var p93: u32;
  var p94: u32;
  var p95: f32;
  var p96: f32;
  var p97: f32;
  var p98: f32;
  var p99: bool;
  var p100: bool;
  var p101: bool;
  var p102: u32;
  var p103: u32;
  var p104: f32;
  var p105: f32;
  var p106: f32;
  var v165: bool;
  var v276: bool;
  var v450: u32;
  var v517: bool;
  let v106 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v106;
  let v107 = a_AttnMain_gid;
  let v108 = a_AttnMain_tid;
  loop {
    let v109 = v108[0];
    let v110 = v107[1];
    let v111 = ap[7][3];
    let v112 = v110 * v111;
    let v113 = v107[0];
    let v114 = v112 + v113;
    let v115 = ap[1][0];
    let v116 = v115 + 32u;
    let v117 = v116 - 1u;
    let v118 = v117 / 32u;
    let v119 = v114 % v118;
    let v120 = v114 / v118;
    let v121 = ap[0][2];
    let v122 = v120 % v121;
    let v123 = v120 / v121;
    let v124 = ap[0][1];
    let v125 = v123 % v124;
    let v126 = v123 / v124;
    let v127 = ap[0][0];
    let v128 = v127 >> 8u;
    let v129 = v128 & 255u;
    let v130 = (v126 >= v129);
    if v130 {
      break;
    }
    let v131 = v127 & 3u;
    let v132 = v127 & 4u;
    let v133 = (v132 != 0u);
    let v134 = v127 & 8u;
    let v135 = (v134 != 0u);
    let v136 = v127 & 16u;
    let v137 = (v136 != 0u);
    let v138 = v127 & 32u;
    let v139 = (v138 != 0u);
    let v140 = v109 & 1u;
    let v141 = v119 * 32u;
    let v142 = v109 >> 1u;
    let v143 = v141 + v142;
    let v144 = (v143 < v115);
    let v145 = v140 * 128u;
    let v146 = ap[0][3];
    let v147 = v121 / v146;
    let v148 = v122 / v147;
    l0_qv = array<f32, 128>();
    let v149 = ap[2][2];
    let v150 = ap[2][3];
    let v151 = v125 * v150;
    let v152 = v149 + v151;
    let v153 = ap[3][0];
    let v154 = v122 * v153;
    let v155 = v152 + v154;
    let v156 = ap[3][1];
    let v157 = v143 * v156;
    let v158 = v155 + v157;
    p3 = 0u;
    loop {
      let v159 = (p3 < 128u);
      if !(v159) {
        break;
      }
      if v144 {
        let v160 = v145 + p3;
        let v161 = ap[1][2];
        let v162 = (v160 < v161);
        p99 = v162;
      } else {
        p99 = v144;
      }
      if p99 {
        let v163 = v158 + v145;
        let v164 = v163 + p3;
        loop {
          v165 = (v131 == 1u);
          if v165 {
            p100 = v165;
          } else {
            let v166 = (v131 == 2u);
            p100 = v166;
          }
          if p100 {
            p102 = 2u;
            break;
          }
          let v167 = (v131 == 6u);
          if v167 {
            p101 = v167;
          } else {
            let v168 = (v131 == 7u);
            p101 = v168;
          }
          if p101 {
            p102 = 1u;
            break;
          }
          let v169 = (v131 == 5u);
          if v169 {
            p102 = 8u;
            break;
          }
          p102 = 4u;
          break;
        }
        loop {
          let v170 = (p102 == 4u);
          if v170 {
            let v171 = v164 * 4u;
            let v172 = v171 >> 2u;
            let v173 = AQ[(v172 * 4u) >> 2u];
            p103 = v173;
            break;
          }
          let v174 = (p102 == 2u);
          if v174 {
            let v175 = v164 >> 1u;
            let v176 = v175 * 4u;
            let v177 = v176 >> 2u;
            let v178 = AQ[(v177 * 4u) >> 2u];
            let v179 = v164 & 1u;
            let v180 = v179 * 16u;
            let v181 = v180 & 31u;
            let v182 = v178 >> v181;
            let v183 = v182 & 65535u;
            p103 = v183;
            break;
          }
          let v184 = v164 >> 2u;
          let v185 = v184 * 4u;
          let v186 = v185 >> 2u;
          let v187 = AQ[(v186 * 4u) >> 2u];
          let v188 = v164 & 3u;
          let v189 = v188 * 8u;
          let v190 = v189 & 31u;
          let v191 = v187 >> v190;
          let v192 = v191 & 255u;
          p103 = v192;
          break;
        }
        loop {
          if v165 {
            loop {
              let v193 = p103 & 32768u;
              let v194 = v193 << 16u;
              let v195 = p103 >> 10u;
              let v196 = v195 & 31u;
              let v197 = p103 & 1023u;
              let v198 = (v196 == 31u);
              if v198 {
                let v199 = v194 | 2139095040u;
                let v200 = v197 << 13u;
                let v201 = v199 | v200;
                let v202 = bitcast<f32>(v201);
                p104 = v202;
                break;
              }
              let v203 = (v196 == 0u);
              if v203 {
                let v204 = (v197 == 0u);
                if v204 {
                  let v205 = bitcast<f32>(v194);
                  p104 = v205;
                  break;
                }
                let v206 = f32(v197);
                let v207 = v206 * 5.9604645E-8f;
                let v208 = bitcast<u32>(v207);
                let v209 = v208 | v194;
                let v210 = bitcast<f32>(v209);
                p104 = v210;
                break;
              }
              let v211 = v196 + 112u;
              let v212 = v211 << 23u;
              let v213 = v194 | v212;
              let v214 = v197 << 13u;
              let v215 = v213 | v214;
              let v216 = bitcast<f32>(v215);
              p104 = v216;
              break;
            }
            p105 = p104;
            break;
          }
          let v217 = (v131 == 2u);
          if v217 {
            let v218 = p103 << 16u;
            let v219 = bitcast<f32>(v218);
            p105 = v219;
            break;
          }
          let v220 = bitcast<f32>(p103);
          p105 = v220;
          break;
        }
        p106 = p105;
      } else {
        p106 = 0.0f;
      }
      l0_qv[p3] = p106;
      continuing {
        let v221 = p3 + 1u;
        p3 = v221;
      }
    }
    let v222 = ap[7][2];
    let v223 = v126 * v222;
    let v224 = ap[1][1];
    let v225 = v223 + v222;
    let v226 = min(v224, v225);
    if v135 {
      let v227 = ap[2][1];
      let v228 = v227 + v125;
      let v229 = v228 * 4u;
      let v230 = v229 >> 2u;
      let v231 = AKL[(v230 * 4u) >> 2u];
      let v232 = bitcast<i32>(v231);
      let v233 = i32(v224);
      let v234 = clamp(v232, 0i, v233);
      let v235 = u32(v234);
      let v236 = min(v226, v235);
      p4 = v236;
    } else {
      p4 = v226;
    }
    if v137 {
      let v237 = i32(v143);
      let v238 = bitcast<i32>(ap[2][0]);
      let v239 = v237 + v238;
      let v240 = v239 + 1i;
      let v241 = max(v240, 0i);
      let v242 = u32(v241);
      let v243 = min(p4, v242);
      p5 = v243;
    } else {
      p5 = p4;
    }
    let v244 = !v144;
    if v244 {
      p6 = 0u;
    } else {
      p6 = p5;
    }
    let v245 = ap[6][2];
    let v246 = ap[6][3];
    let v247 = v125 * v246;
    let v248 = v245 + v247;
    let v249 = ap[7][0];
    let v250 = v122 * v249;
    let v251 = v248 + v250;
    let v252 = ap[7][1];
    let v253 = v143 * v252;
    let v254 = v251 + v253;
    l1_acc = array<f32, 129>();
    p7 = 0u;
    loop {
      let v255 = (p7 < 129u);
      if !(v255) {
        break;
      }
      l1_acc[p7] = 0.0f;
      continuing {
        let v256 = p7 + 1u;
        p7 = v256;
      }
    }
    p8 = bitcast<f32>(const_bits_ff800000);
    p9 = 0.0f;
    p10 = false;
    p11 = v223;
    loop {
      let v257 = (p11 < v226);
      if !(v257) {
        break;
      }
      p66 = v109;
      loop {
        let v258 = (p66 < 2048u);
        if !(v258) {
          break;
        }
        let v259 = p66 / 256u;
        let v260 = p66 % 256u;
        let v261 = p11 + v259;
        let v262 = (v261 < v226);
        if v262 {
          let v263 = ap[1][2];
          let v264 = (v260 < v263);
          p84 = v264;
        } else {
          p84 = v262;
        }
        if p84 {
          let v265 = ap[3][2];
          let v266 = ap[3][3];
          let v267 = v125 * v266;
          let v268 = v265 + v267;
          let v269 = ap[4][0];
          let v270 = v148 * v269;
          let v271 = v268 + v270;
          let v272 = ap[4][1];
          let v273 = v261 * v272;
          let v274 = v271 + v273;
          let v275 = v274 + v260;
          loop {
            v276 = (v131 == 1u);
            if v276 {
              p85 = v276;
            } else {
              let v277 = (v131 == 2u);
              p85 = v277;
            }
            if p85 {
              p87 = 2u;
              break;
            }
            let v278 = (v131 == 6u);
            if v278 {
              p86 = v278;
            } else {
              let v279 = (v131 == 7u);
              p86 = v279;
            }
            if p86 {
              p87 = 1u;
              break;
            }
            let v280 = (v131 == 5u);
            if v280 {
              p87 = 8u;
              break;
            }
            p87 = 4u;
            break;
          }
          loop {
            let v281 = (p87 == 4u);
            if v281 {
              let v282 = v275 * 4u;
              let v283 = v282 >> 2u;
              let v284 = AK[(v283 * 4u) >> 2u];
              p88 = v284;
              break;
            }
            let v285 = (p87 == 2u);
            if v285 {
              let v286 = v275 >> 1u;
              let v287 = v286 * 4u;
              let v288 = v287 >> 2u;
              let v289 = AK[(v288 * 4u) >> 2u];
              let v290 = v275 & 1u;
              let v291 = v290 * 16u;
              let v292 = v291 & 31u;
              let v293 = v289 >> v292;
              let v294 = v293 & 65535u;
              p88 = v294;
              break;
            }
            let v295 = v275 >> 2u;
            let v296 = v295 * 4u;
            let v297 = v296 >> 2u;
            let v298 = AK[(v297 * 4u) >> 2u];
            let v299 = v275 & 3u;
            let v300 = v299 * 8u;
            let v301 = v300 & 31u;
            let v302 = v298 >> v301;
            let v303 = v302 & 255u;
            p88 = v303;
            break;
          }
          loop {
            if v276 {
              loop {
                let v304 = p88 & 32768u;
                let v305 = v304 << 16u;
                let v306 = p88 >> 10u;
                let v307 = v306 & 31u;
                let v308 = p88 & 1023u;
                let v309 = (v307 == 31u);
                if v309 {
                  let v310 = v305 | 2139095040u;
                  let v311 = v308 << 13u;
                  let v312 = v310 | v311;
                  let v313 = bitcast<f32>(v312);
                  p89 = v313;
                  break;
                }
                let v314 = (v307 == 0u);
                if v314 {
                  let v315 = (v308 == 0u);
                  if v315 {
                    let v316 = bitcast<f32>(v305);
                    p89 = v316;
                    break;
                  }
                  let v317 = f32(v308);
                  let v318 = v317 * 5.9604645E-8f;
                  let v319 = bitcast<u32>(v318);
                  let v320 = v319 | v305;
                  let v321 = bitcast<f32>(v320);
                  p89 = v321;
                  break;
                }
                let v322 = v307 + 112u;
                let v323 = v322 << 23u;
                let v324 = v305 | v323;
                let v325 = v308 << 13u;
                let v326 = v324 | v325;
                let v327 = bitcast<f32>(v326);
                p89 = v327;
                break;
              }
              p90 = p89;
              break;
            }
            let v328 = (v131 == 2u);
            if v328 {
              let v329 = p88 << 16u;
              let v330 = bitcast<f32>(v329);
              p90 = v330;
              break;
            }
            let v331 = bitcast<f32>(p88);
            p90 = v331;
            break;
          }
          let v332 = ap[4][2];
          let v333 = ap[4][3];
          let v334 = v125 * v333;
          let v335 = v332 + v334;
          let v336 = ap[5][0];
          let v337 = v148 * v336;
          let v338 = v335 + v337;
          let v339 = ap[5][1];
          let v340 = v261 * v339;
          let v341 = v338 + v340;
          let v342 = v341 + v260;
          loop {
            if v276 {
              p91 = v276;
            } else {
              let v343 = (v131 == 2u);
              p91 = v343;
            }
            if p91 {
              p93 = 2u;
              break;
            }
            let v344 = (v131 == 6u);
            if v344 {
              p92 = v344;
            } else {
              let v345 = (v131 == 7u);
              p92 = v345;
            }
            if p92 {
              p93 = 1u;
              break;
            }
            let v346 = (v131 == 5u);
            if v346 {
              p93 = 8u;
              break;
            }
            p93 = 4u;
            break;
          }
          loop {
            let v347 = (p93 == 4u);
            if v347 {
              let v348 = v342 * 4u;
              let v349 = v348 >> 2u;
              let v350 = AV[(v349 * 4u) >> 2u];
              p94 = v350;
              break;
            }
            let v351 = (p93 == 2u);
            if v351 {
              let v352 = v342 >> 1u;
              let v353 = v352 * 4u;
              let v354 = v353 >> 2u;
              let v355 = AV[(v354 * 4u) >> 2u];
              let v356 = v342 & 1u;
              let v357 = v356 * 16u;
              let v358 = v357 & 31u;
              let v359 = v355 >> v358;
              let v360 = v359 & 65535u;
              p94 = v360;
              break;
            }
            let v361 = v342 >> 2u;
            let v362 = v361 * 4u;
            let v363 = v362 >> 2u;
            let v364 = AV[(v363 * 4u) >> 2u];
            let v365 = v342 & 3u;
            let v366 = v365 * 8u;
            let v367 = v366 & 31u;
            let v368 = v364 >> v367;
            let v369 = v368 & 255u;
            p94 = v369;
            break;
          }
          loop {
            if v276 {
              loop {
                let v370 = p94 & 32768u;
                let v371 = v370 << 16u;
                let v372 = p94 >> 10u;
                let v373 = v372 & 31u;
                let v374 = p94 & 1023u;
                let v375 = (v373 == 31u);
                if v375 {
                  let v376 = v371 | 2139095040u;
                  let v377 = v374 << 13u;
                  let v378 = v376 | v377;
                  let v379 = bitcast<f32>(v378);
                  p95 = v379;
                  break;
                }
                let v380 = (v373 == 0u);
                if v380 {
                  let v381 = (v374 == 0u);
                  if v381 {
                    let v382 = bitcast<f32>(v371);
                    p95 = v382;
                    break;
                  }
                  let v383 = f32(v374);
                  let v384 = v383 * 5.9604645E-8f;
                  let v385 = bitcast<u32>(v384);
                  let v386 = v385 | v371;
                  let v387 = bitcast<f32>(v386);
                  p95 = v387;
                  break;
                }
                let v388 = v373 + 112u;
                let v389 = v388 << 23u;
                let v390 = v371 | v389;
                let v391 = v374 << 13u;
                let v392 = v390 | v391;
                let v393 = bitcast<f32>(v392);
                p95 = v393;
                break;
              }
              p96 = p95;
              break;
            }
            let v394 = (v131 == 2u);
            if v394 {
              let v395 = p94 << 16u;
              let v396 = bitcast<f32>(v395);
              p96 = v396;
              break;
            }
            let v397 = bitcast<f32>(p94);
            p96 = v397;
            break;
          }
          p97 = p90;
          p98 = p96;
        } else {
          p97 = 0.0f;
          p98 = 0.0f;
        }
        Ks[p66] = p97;
        Vs[p66] = p98;
        continuing {
          let v398 = p66 + 64u;
          p66 = v398;
        }
      }
      workgroupBarrier();
      let v399 = (p6 > p11);
      if v399 {
        let v400 = p6 - p11;
        let v401 = min(8u, v400);
        p67 = v401;
      } else {
        p67 = 0u;
      }
      p68 = p8;
      p69 = p9;
      p70 = p10;
      p71 = 0u;
      loop {
        let v402 = (p71 < p67);
        if !(v402) {
          break;
        }
        let v403 = p71 * 256u;
        let v404 = v403 + v145;
        p72 = 0.0f;
        p73 = 0u;
        loop {
          let v405 = (p73 < 128u);
          if !(v405) {
            break;
          }
          let v406 = l0_qv[p73];
          let v407 = v404 + p73;
          let v408 = Ks[v407];
          let v409 = v406 * v408;
          let v410 = p72 + v409;
          continuing {
            let v411 = p73 + 1u;
            p72 = v410;
            p73 = v411;
          }
        }
        let v412 = a_gl_SubgroupInvocationID;
        let v413 = v412 ^ 1u;
        let v414 = subgroupShuffle(p72, v413);
        let v415 = p72 + v414;
        let v416 = bitcast<f32>(ap[1][3]);
        let v417 = v415 * v416;
        if v133 {
          let v418 = v254 + p11;
          let v419 = v418 + p71;
          let v420 = v419 * 4u;
          let v421 = v420 >> 2u;
          let v422 = AM[(v421 * 4u) >> 2u];
          let v423 = bitcast<f32>(v422);
          let v424 = v417 + v423;
          p74 = v424;
        } else {
          p74 = v417;
        }
        let v425 = bitcast<u32>(p74);
        let v426 = v425 & 2139095040u;
        let v427 = (v426 == 2139095040u);
        if v427 {
          let v428 = v425 & 8388607u;
          let v429 = (v428 != 0u);
          p75 = v429;
        } else {
          p75 = v427;
        }
        if p75 {
          p76 = p75;
        } else {
          let v430 = (v425 == 2139095040u);
          p76 = v430;
        }
        if p76 {
          p81 = p68;
          p82 = p69;
          p83 = true;
          continue;
        }
        let v431 = (v425 == 4286578688u);
        if v431 {
          p81 = p68;
          p82 = p69;
          p83 = p70;
          continue;
        }
        let v432 = (p74 > p68);
        if v432 {
          let v433 = p68 - p74;
          let v434 = exp(v433);
          p77 = 0u;
          loop {
            let v435 = (p77 < 128u);
            if !(v435) {
              break;
            }
            let v436 = l1_acc[p77];
            let v437 = v436 * v434;
            l1_acc[p77] = v437;
            continuing {
              let v438 = p77 + 1u;
              p77 = v438;
            }
          }
          let v439 = p69 * v434;
          p78 = p74;
          p79 = v439;
        } else {
          p78 = p68;
          p79 = p69;
        }
        let v440 = p74 - p78;
        let v441 = exp(v440);
        let v442 = p79 + v441;
        p80 = 0u;
        loop {
          let v443 = (p80 < 128u);
          if !(v443) {
            break;
          }
          let v444 = v404 + p80;
          let v445 = Vs[v444];
          let v446 = v441 * v445;
          let v447 = l1_acc[p80];
          let v448 = v447 + v446;
          l1_acc[p80] = v448;
          continuing {
            let v449 = p80 + 1u;
            p80 = v449;
          }
        }
        p81 = p78;
        p82 = v442;
        p83 = p70;
        continuing {
          v450 = p71 + 1u;
          p68 = p81;
          p69 = p82;
          p70 = p83;
          p71 = v450;
        }
      }
      workgroupBarrier();
      continuing {
        let v451 = p11 + 8u;
        p8 = p68;
        p9 = p69;
        p10 = p70;
        p11 = v451;
      }
    }
    if v244 {
      break;
    }
    let v452 = (v129 > 1u);
    if v452 {
      let v453 = v126 * v124;
      let v454 = v453 * v121;
      let v455 = v125 * v121;
      let v456 = v454 + v455;
      let v457 = v456 + v122;
      let v458 = v457 * v115;
      let v459 = v458 + v143;
      let v460 = ap[1][2];
      let v461 = v460 + 2u;
      let v462 = v459 * v461;
      let v463 = (v140 == 0u);
      if v463 {
        let v464 = v462 * 4u;
        let v465 = v464 >> 2u;
        if p10 {
          p64 = 2143289344u;
        } else {
          let v466 = bitcast<u32>(p8);
          p64 = v466;
        }
        AS[(v465 * 4u) >> 2u] = p64;
        let v467 = v462 + 1u;
        let v468 = v467 * 4u;
        let v469 = v468 >> 2u;
        let v470 = bitcast<u32>(p9);
        AS[(v469 * 4u) >> 2u] = v470;
      }
      p65 = 0u;
      loop {
        let v471 = (p65 < 128u);
        if !(v471) {
          break;
        }
        let v472 = v145 + p65;
        let v473 = (v472 < v460);
        if v473 {
          let v474 = v462 + 2u;
          let v475 = v474 + v145;
          let v476 = v475 + p65;
          let v477 = v476 * 4u;
          let v478 = v477 >> 2u;
          let v479 = l1_acc[p65];
          let v480 = bitcast<u32>(v479);
          AS[(v478 * 4u) >> 2u] = v480;
        }
        continuing {
          let v481 = p65 + 1u;
          p65 = v481;
        }
      }
      break;
    }
    let v482 = ap[5][2];
    let v483 = ap[5][3];
    let v484 = v125 * v483;
    let v485 = v482 + v484;
    let v486 = ap[6][0];
    let v487 = v122 * v486;
    let v488 = v485 + v487;
    let v489 = ap[6][1];
    let v490 = v143 * v489;
    let v491 = v488 + v490;
    let v492 = v491 + v145;
    p12 = 0u;
    loop {
      let v493 = (p12 < 128u);
      if !(v493) {
        break;
      }
      let v494 = v145 + p12;
      let v495 = ap[1][2];
      let v496 = (v494 < v495);
      if v496 {
        let v497 = v492 + p12;
        let v498 = (v131 == 0u);
        if v498 {
          let v499 = v497 * 4u;
          let v500 = v499 >> 2u;
          let v501 = l1_acc[p12];
          loop {
            if p10 {
              p63 = bitcast<f32>(const_bits_7fc00000);
              break;
            }
            let v502 = (p9 == 0.0f);
            if v502 {
              if v139 {
                p62 = 0.0f;
              } else {
                p62 = bitcast<f32>(const_bits_7fc00000);
              }
              p63 = p62;
              break;
            }
            let v503 = v501 / p9;
            p63 = v503;
            break;
          }
          let v504 = bitcast<u32>(p63);
          atomicStore(&AO[(v500 * 4u) >> 2u], v504);
        } else {
          let v505 = v497 & 1u;
          let v506 = (v505 == 0u);
          if v506 {
            let v507 = v494 + 1u;
            let v508 = (v507 < v495);
            if v508 {
              let v509 = p12 + 1u;
              let v510 = (v509 < 128u);
              p25 = v510;
            } else {
              p25 = v508;
            }
            if p25 {
              let v511 = v497 >> 1u;
              let v512 = v511 * 4u;
              let v513 = v512 >> 2u;
              let v514 = l1_acc[p12];
              loop {
                if p10 {
                  p39 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v515 = (p9 == 0.0f);
                if v515 {
                  if v139 {
                    p38 = 0.0f;
                  } else {
                    p38 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p39 = p38;
                  break;
                }
                let v516 = v514 / p9;
                p39 = v516;
                break;
              }
              loop {
                v517 = (v131 == 1u);
                if v517 {
                  loop {
                    let v518 = bitcast<u32>(p39);
                    let v519 = v518 >> 16u;
                    let v520 = v519 & 32768u;
                    let v521 = v518 & 2147483647u;
                    let v522 = (v521 > 2139095040u);
                    if v522 {
                      let v523 = v520 | 32256u;
                      p48 = v523;
                      break;
                    }
                    let v524 = (v521 >= 1199566848u);
                    if v524 {
                      let v525 = v520 | 31744u;
                      p48 = v525;
                      break;
                    }
                    let v526 = (v521 < 855638017u);
                    if v526 {
                      p48 = v520;
                      break;
                    }
                    let v527 = v521 >> 23u;
                    let v528 = (v527 < 113u);
                    if v528 {
                      let v529 = v521 & 8388607u;
                      let v530 = v529 | 8388608u;
                      let v531 = 126u - v527;
                      let v532 = v531 & 31u;
                      let v533 = v530 >> v532;
                      let v534 = 1u << v532;
                      let v535 = v534 - 1u;
                      let v536 = v530 & v535;
                      let v537 = v531 - 1u;
                      let v538 = v537 & 31u;
                      let v539 = 1u << v538;
                      let v540 = (v536 > v539);
                      if v540 {
                        p46 = v540;
                      } else {
                        let v541 = (v536 == v539);
                        if v541 {
                          let v542 = v533 & 1u;
                          let v543 = (v542 != 0u);
                          p45 = v543;
                        } else {
                          p45 = v541;
                        }
                        p46 = p45;
                      }
                      if p46 {
                        let v544 = v533 + 1u;
                        p47 = v544;
                      } else {
                        p47 = v533;
                      }
                      let v545 = v520 | p47;
                      p48 = v545;
                      break;
                    }
                    let v546 = v521 & 8388607u;
                    let v547 = v527 - 112u;
                    let v548 = v547 << 10u;
                    let v549 = v546 >> 13u;
                    let v550 = v548 | v549;
                    let v551 = v546 & 8191u;
                    let v552 = (v551 > 4096u);
                    if v552 {
                      p43 = v552;
                    } else {
                      let v553 = (v551 == 4096u);
                      if v553 {
                        let v554 = v550 & 1u;
                        let v555 = (v554 != 0u);
                        p42 = v555;
                      } else {
                        p42 = v553;
                      }
                      p43 = p42;
                    }
                    if p43 {
                      let v556 = v550 + 1u;
                      p44 = v556;
                    } else {
                      p44 = v550;
                    }
                    let v557 = v520 | p44;
                    p48 = v557;
                    break;
                  }
                  p49 = p48;
                  break;
                }
                let v558 = (v131 == 2u);
                if v558 {
                  loop {
                    let v559 = bitcast<u32>(p39);
                    let v560 = v559 & 2139095040u;
                    let v561 = (v560 == 2139095040u);
                    if v561 {
                      let v562 = v559 & 8388607u;
                      let v563 = (v562 != 0u);
                      p40 = v563;
                    } else {
                      p40 = v561;
                    }
                    if p40 {
                      let v564 = v559 >> 16u;
                      let v565 = v564 | 64u;
                      let v566 = v565 & 65535u;
                      p41 = v566;
                      break;
                    }
                    let v567 = v559 + 32767u;
                    let v568 = v559 >> 16u;
                    let v569 = v568 & 1u;
                    let v570 = v567 + v569;
                    let v571 = v570 >> 16u;
                    p41 = v571;
                    break;
                  }
                  p49 = p41;
                  break;
                }
                let v572 = bitcast<u32>(p39);
                p49 = v572;
                break;
              }
              let v573 = p12 + 1u;
              let v574 = l1_acc[v573];
              loop {
                if p10 {
                  p51 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v575 = (p9 == 0.0f);
                if v575 {
                  if v139 {
                    p50 = 0.0f;
                  } else {
                    p50 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p51 = p50;
                  break;
                }
                let v576 = v574 / p9;
                p51 = v576;
                break;
              }
              loop {
                if v517 {
                  loop {
                    let v577 = bitcast<u32>(p51);
                    let v578 = v577 >> 16u;
                    let v579 = v578 & 32768u;
                    let v580 = v577 & 2147483647u;
                    let v581 = (v580 > 2139095040u);
                    if v581 {
                      let v582 = v579 | 32256u;
                      p60 = v582;
                      break;
                    }
                    let v583 = (v580 >= 1199566848u);
                    if v583 {
                      let v584 = v579 | 31744u;
                      p60 = v584;
                      break;
                    }
                    let v585 = (v580 < 855638017u);
                    if v585 {
                      p60 = v579;
                      break;
                    }
                    let v586 = v580 >> 23u;
                    let v587 = (v586 < 113u);
                    if v587 {
                      let v588 = v580 & 8388607u;
                      let v589 = v588 | 8388608u;
                      let v590 = 126u - v586;
                      let v591 = v590 & 31u;
                      let v592 = v589 >> v591;
                      let v593 = 1u << v591;
                      let v594 = v593 - 1u;
                      let v595 = v589 & v594;
                      let v596 = v590 - 1u;
                      let v597 = v596 & 31u;
                      let v598 = 1u << v597;
                      let v599 = (v595 > v598);
                      if v599 {
                        p58 = v599;
                      } else {
                        let v600 = (v595 == v598);
                        if v600 {
                          let v601 = v592 & 1u;
                          let v602 = (v601 != 0u);
                          p57 = v602;
                        } else {
                          p57 = v600;
                        }
                        p58 = p57;
                      }
                      if p58 {
                        let v603 = v592 + 1u;
                        p59 = v603;
                      } else {
                        p59 = v592;
                      }
                      let v604 = v579 | p59;
                      p60 = v604;
                      break;
                    }
                    let v605 = v580 & 8388607u;
                    let v606 = v586 - 112u;
                    let v607 = v606 << 10u;
                    let v608 = v605 >> 13u;
                    let v609 = v607 | v608;
                    let v610 = v605 & 8191u;
                    let v611 = (v610 > 4096u);
                    if v611 {
                      p55 = v611;
                    } else {
                      let v612 = (v610 == 4096u);
                      if v612 {
                        let v613 = v609 & 1u;
                        let v614 = (v613 != 0u);
                        p54 = v614;
                      } else {
                        p54 = v612;
                      }
                      p55 = p54;
                    }
                    if p55 {
                      let v615 = v609 + 1u;
                      p56 = v615;
                    } else {
                      p56 = v609;
                    }
                    let v616 = v579 | p56;
                    p60 = v616;
                    break;
                  }
                  p61 = p60;
                  break;
                }
                let v617 = (v131 == 2u);
                if v617 {
                  loop {
                    let v618 = bitcast<u32>(p51);
                    let v619 = v618 & 2139095040u;
                    let v620 = (v619 == 2139095040u);
                    if v620 {
                      let v621 = v618 & 8388607u;
                      let v622 = (v621 != 0u);
                      p52 = v622;
                    } else {
                      p52 = v620;
                    }
                    if p52 {
                      let v623 = v618 >> 16u;
                      let v624 = v623 | 64u;
                      let v625 = v624 & 65535u;
                      p53 = v625;
                      break;
                    }
                    let v626 = v618 + 32767u;
                    let v627 = v618 >> 16u;
                    let v628 = v627 & 1u;
                    let v629 = v626 + v628;
                    let v630 = v629 >> 16u;
                    p53 = v630;
                    break;
                  }
                  p61 = p53;
                  break;
                }
                let v631 = bitcast<u32>(p51);
                p61 = v631;
                break;
              }
              let v632 = p61 << 16u;
              let v633 = p49 | v632;
              atomicStore(&AO[(v513 * 4u) >> 2u], v633);
            } else {
              let v634 = l1_acc[p12];
              loop {
                if p10 {
                  p27 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v635 = (p9 == 0.0f);
                if v635 {
                  if v139 {
                    p26 = 0.0f;
                  } else {
                    p26 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p27 = p26;
                  break;
                }
                let v636 = v634 / p9;
                p27 = v636;
                break;
              }
              loop {
                let v637 = (v131 == 1u);
                if v637 {
                  loop {
                    let v638 = bitcast<u32>(p27);
                    let v639 = v638 >> 16u;
                    let v640 = v639 & 32768u;
                    let v641 = v638 & 2147483647u;
                    let v642 = (v641 > 2139095040u);
                    if v642 {
                      let v643 = v640 | 32256u;
                      p36 = v643;
                      break;
                    }
                    let v644 = (v641 >= 1199566848u);
                    if v644 {
                      let v645 = v640 | 31744u;
                      p36 = v645;
                      break;
                    }
                    let v646 = (v641 < 855638017u);
                    if v646 {
                      p36 = v640;
                      break;
                    }
                    let v647 = v641 >> 23u;
                    let v648 = (v647 < 113u);
                    if v648 {
                      let v649 = v641 & 8388607u;
                      let v650 = v649 | 8388608u;
                      let v651 = 126u - v647;
                      let v652 = v651 & 31u;
                      let v653 = v650 >> v652;
                      let v654 = 1u << v652;
                      let v655 = v654 - 1u;
                      let v656 = v650 & v655;
                      let v657 = v651 - 1u;
                      let v658 = v657 & 31u;
                      let v659 = 1u << v658;
                      let v660 = (v656 > v659);
                      if v660 {
                        p34 = v660;
                      } else {
                        let v661 = (v656 == v659);
                        if v661 {
                          let v662 = v653 & 1u;
                          let v663 = (v662 != 0u);
                          p33 = v663;
                        } else {
                          p33 = v661;
                        }
                        p34 = p33;
                      }
                      if p34 {
                        let v664 = v653 + 1u;
                        p35 = v664;
                      } else {
                        p35 = v653;
                      }
                      let v665 = v640 | p35;
                      p36 = v665;
                      break;
                    }
                    let v666 = v641 & 8388607u;
                    let v667 = v647 - 112u;
                    let v668 = v667 << 10u;
                    let v669 = v666 >> 13u;
                    let v670 = v668 | v669;
                    let v671 = v666 & 8191u;
                    let v672 = (v671 > 4096u);
                    if v672 {
                      p31 = v672;
                    } else {
                      let v673 = (v671 == 4096u);
                      if v673 {
                        let v674 = v670 & 1u;
                        let v675 = (v674 != 0u);
                        p30 = v675;
                      } else {
                        p30 = v673;
                      }
                      p31 = p30;
                    }
                    if p31 {
                      let v676 = v670 + 1u;
                      p32 = v676;
                    } else {
                      p32 = v670;
                    }
                    let v677 = v640 | p32;
                    p36 = v677;
                    break;
                  }
                  p37 = p36;
                  break;
                }
                let v678 = (v131 == 2u);
                if v678 {
                  loop {
                    let v679 = bitcast<u32>(p27);
                    let v680 = v679 & 2139095040u;
                    let v681 = (v680 == 2139095040u);
                    if v681 {
                      let v682 = v679 & 8388607u;
                      let v683 = (v682 != 0u);
                      p28 = v683;
                    } else {
                      p28 = v681;
                    }
                    if p28 {
                      let v684 = v679 >> 16u;
                      let v685 = v684 | 64u;
                      let v686 = v685 & 65535u;
                      p29 = v686;
                      break;
                    }
                    let v687 = v679 + 32767u;
                    let v688 = v679 >> 16u;
                    let v689 = v688 & 1u;
                    let v690 = v687 + v689;
                    let v691 = v690 >> 16u;
                    p29 = v691;
                    break;
                  }
                  p37 = p29;
                  break;
                }
                let v692 = bitcast<u32>(p27);
                p37 = v692;
                break;
              }
              let v693 = v505 * 16u;
              let v694 = v497 >> 1u;
              let v695 = v694 * 4u;
              let v696 = v695 >> 2u;
              let v697 = v693 & 31u;
              let v698 = 65535u << v697;
              let v699 = ~v698;
              let v700 = atomicAnd(&AO[(v696 * 4u) >> 2u], v699);
              let v701 = p37 & 65535u;
              let v702 = v701 << v697;
              let v703 = atomicOr(&AO[(v696 * 4u) >> 2u], v702);
            }
          } else {
            let v704 = (p12 == 0u);
            if v704 {
              let v705 = l1_acc[p12];
              loop {
                if p10 {
                  p14 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v706 = (p9 == 0.0f);
                if v706 {
                  if v139 {
                    p13 = 0.0f;
                  } else {
                    p13 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p14 = p13;
                  break;
                }
                let v707 = v705 / p9;
                p14 = v707;
                break;
              }
              loop {
                let v708 = (v131 == 1u);
                if v708 {
                  loop {
                    let v709 = bitcast<u32>(p14);
                    let v710 = v709 >> 16u;
                    let v711 = v710 & 32768u;
                    let v712 = v709 & 2147483647u;
                    let v713 = (v712 > 2139095040u);
                    if v713 {
                      let v714 = v711 | 32256u;
                      p23 = v714;
                      break;
                    }
                    let v715 = (v712 >= 1199566848u);
                    if v715 {
                      let v716 = v711 | 31744u;
                      p23 = v716;
                      break;
                    }
                    let v717 = (v712 < 855638017u);
                    if v717 {
                      p23 = v711;
                      break;
                    }
                    let v718 = v712 >> 23u;
                    let v719 = (v718 < 113u);
                    if v719 {
                      let v720 = v712 & 8388607u;
                      let v721 = v720 | 8388608u;
                      let v722 = 126u - v718;
                      let v723 = v722 & 31u;
                      let v724 = v721 >> v723;
                      let v725 = 1u << v723;
                      let v726 = v725 - 1u;
                      let v727 = v721 & v726;
                      let v728 = v722 - 1u;
                      let v729 = v728 & 31u;
                      let v730 = 1u << v729;
                      let v731 = (v727 > v730);
                      if v731 {
                        p21 = v731;
                      } else {
                        let v732 = (v727 == v730);
                        if v732 {
                          let v733 = v724 & 1u;
                          let v734 = (v733 != 0u);
                          p20 = v734;
                        } else {
                          p20 = v732;
                        }
                        p21 = p20;
                      }
                      if p21 {
                        let v735 = v724 + 1u;
                        p22 = v735;
                      } else {
                        p22 = v724;
                      }
                      let v736 = v711 | p22;
                      p23 = v736;
                      break;
                    }
                    let v737 = v712 & 8388607u;
                    let v738 = v718 - 112u;
                    let v739 = v738 << 10u;
                    let v740 = v737 >> 13u;
                    let v741 = v739 | v740;
                    let v742 = v737 & 8191u;
                    let v743 = (v742 > 4096u);
                    if v743 {
                      p18 = v743;
                    } else {
                      let v744 = (v742 == 4096u);
                      if v744 {
                        let v745 = v741 & 1u;
                        let v746 = (v745 != 0u);
                        p17 = v746;
                      } else {
                        p17 = v744;
                      }
                      p18 = p17;
                    }
                    if p18 {
                      let v747 = v741 + 1u;
                      p19 = v747;
                    } else {
                      p19 = v741;
                    }
                    let v748 = v711 | p19;
                    p23 = v748;
                    break;
                  }
                  p24 = p23;
                  break;
                }
                let v749 = (v131 == 2u);
                if v749 {
                  loop {
                    let v750 = bitcast<u32>(p14);
                    let v751 = v750 & 2139095040u;
                    let v752 = (v751 == 2139095040u);
                    if v752 {
                      let v753 = v750 & 8388607u;
                      let v754 = (v753 != 0u);
                      p15 = v754;
                    } else {
                      p15 = v752;
                    }
                    if p15 {
                      let v755 = v750 >> 16u;
                      let v756 = v755 | 64u;
                      let v757 = v756 & 65535u;
                      p16 = v757;
                      break;
                    }
                    let v758 = v750 + 32767u;
                    let v759 = v750 >> 16u;
                    let v760 = v759 & 1u;
                    let v761 = v758 + v760;
                    let v762 = v761 >> 16u;
                    p16 = v762;
                    break;
                  }
                  p24 = p16;
                  break;
                }
                let v763 = bitcast<u32>(p14);
                p24 = v763;
                break;
              }
              let v764 = v505 * 16u;
              let v765 = v497 >> 1u;
              let v766 = v765 * 4u;
              let v767 = v766 >> 2u;
              let v768 = v764 & 31u;
              let v769 = 65535u << v768;
              let v770 = ~v769;
              let v771 = atomicAnd(&AO[(v767 * 4u) >> 2u], v770);
              let v772 = p24 & 65535u;
              let v773 = v772 << v768;
              let v774 = atomicOr(&AO[(v767 * 4u) >> 2u], v773);
            }
          }
        }
      }
      continuing {
        let v775 = p12 + 1u;
        p12 = v775;
      }
    }
    break;
  }
  return;
}
