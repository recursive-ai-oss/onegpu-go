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
fn AttnMain(@builtin(workgroup_id) a_AttnMain_gid: vec3<u32>, @builtin(local_invocation_id) a_AttnMain_tid: vec3<u32>) {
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
  var p15: f32;
  var p16: bool;
  var p17: u32;
  var p18: bool;
  var p19: bool;
  var p20: u32;
  var p21: bool;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var p25: u32;
  var p26: bool;
  var p27: f32;
  var p28: f32;
  var p29: f32;
  var p30: bool;
  var p31: u32;
  var p32: bool;
  var p33: bool;
  var p34: u32;
  var p35: bool;
  var p36: bool;
  var p37: u32;
  var p38: u32;
  var p39: u32;
  var p40: f32;
  var p41: f32;
  var p42: f32;
  var p43: bool;
  var p44: u32;
  var p45: bool;
  var p46: bool;
  var p47: u32;
  var p48: bool;
  var p49: bool;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: f32;
  var p54: f32;
  var p55: f32;
  var p56: bool;
  var p57: u32;
  var p58: bool;
  var p59: bool;
  var p60: u32;
  var p61: bool;
  var p62: bool;
  var p63: u32;
  var p64: u32;
  var p65: u32;
  var p66: f32;
  var p67: f32;
  var p68: f32;
  var p69: u32;
  var p70: u32;
  var p71: u32;
  var p72: u32;
  var p73: f32;
  var p74: f32;
  var p75: bool;
  var p76: u32;
  var p77: f32;
  var p78: u32;
  var p79: f32;
  var p80: bool;
  var p81: bool;
  var p82: u32;
  var p83: f32;
  var p84: f32;
  var p85: u32;
  var p86: f32;
  var p87: f32;
  var p88: bool;
  var p89: bool;
  var p90: bool;
  var p91: bool;
  var p92: u32;
  var p93: u32;
  var p94: f32;
  var p95: f32;
  var p96: bool;
  var p97: bool;
  var p98: u32;
  var p99: u32;
  var p100: f32;
  var p101: f32;
  var p102: f32;
  var p103: f32;
  var p104: bool;
  var p105: bool;
  var p106: bool;
  var p107: u32;
  var p108: u32;
  var p109: f32;
  var p110: f32;
  var p111: f32;
  var v165: bool;
  var v276: bool;
  var v445: u32;
  var v506: bool;
  let v111 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v111;
  let v112 = a_AttnMain_gid;
  let v113 = a_AttnMain_tid;
  loop {
    let v114 = v113[0];
    let v115 = v112[1];
    let v116 = ap[7][3];
    let v117 = v115 * v116;
    let v118 = v112[0];
    let v119 = v117 + v118;
    let v120 = ap[1][0];
    let v121 = v120 + 64u;
    let v122 = v121 - 1u;
    let v123 = v122 / 64u;
    let v124 = v119 % v123;
    let v125 = v119 / v123;
    let v126 = ap[0][2];
    let v127 = v125 % v126;
    let v128 = v125 / v126;
    let v129 = ap[0][1];
    let v130 = v128 % v129;
    let v131 = v128 / v129;
    let v132 = ap[0][0];
    let v133 = v132 >> 8u;
    let v134 = v133 & 255u;
    let v135 = (v131 >= v134);
    if v135 {
      break;
    }
    let v136 = v132 & 3u;
    let v137 = v132 & 4u;
    let v138 = (v137 != 0u);
    let v139 = v132 & 8u;
    let v140 = (v139 != 0u);
    let v141 = v132 & 16u;
    let v142 = (v141 != 0u);
    let v143 = v132 & 32u;
    let v144 = (v143 != 0u);
    let v145 = v124 * 64u;
    let v146 = v145 + v114;
    let v147 = (v146 < v120);
    let v148 = ap[0][3];
    let v149 = v126 / v148;
    let v150 = v127 / v149;
    l0_qv = array<f32, 128>();
    let v151 = ap[2][2];
    let v152 = ap[2][3];
    let v153 = v130 * v152;
    let v154 = v151 + v153;
    let v155 = ap[3][0];
    let v156 = v127 * v155;
    let v157 = v154 + v156;
    let v158 = ap[3][1];
    let v159 = v146 * v158;
    let v160 = v157 + v159;
    p3 = 0u;
    loop {
      let v161 = (p3 < 128u);
      if !(v161) {
        break;
      }
      if v147 {
        let v162 = ap[1][2];
        let v163 = (p3 < v162);
        p104 = v163;
      } else {
        p104 = v147;
      }
      if p104 {
        let v164 = v160 + p3;
        loop {
          v165 = (v136 == 1u);
          if v165 {
            p105 = v165;
          } else {
            let v166 = (v136 == 2u);
            p105 = v166;
          }
          if p105 {
            p107 = 2u;
            break;
          }
          let v167 = (v136 == 6u);
          if v167 {
            p106 = v167;
          } else {
            let v168 = (v136 == 7u);
            p106 = v168;
          }
          if p106 {
            p107 = 1u;
            break;
          }
          let v169 = (v136 == 5u);
          if v169 {
            p107 = 8u;
            break;
          }
          p107 = 4u;
          break;
        }
        loop {
          let v170 = (p107 == 4u);
          if v170 {
            let v171 = v164 * 4u;
            let v172 = v171 >> 2u;
            let v173 = AQ[(v172 * 4u) >> 2u];
            p108 = v173;
            break;
          }
          let v174 = (p107 == 2u);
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
            p108 = v183;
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
          p108 = v192;
          break;
        }
        loop {
          if v165 {
            loop {
              let v193 = p108 & 32768u;
              let v194 = v193 << 16u;
              let v195 = p108 >> 10u;
              let v196 = v195 & 31u;
              let v197 = p108 & 1023u;
              let v198 = (v196 == 31u);
              if v198 {
                let v199 = v194 | 2139095040u;
                let v200 = v197 << 13u;
                let v201 = v199 | v200;
                let v202 = bitcast<f32>(v201);
                p109 = v202;
                break;
              }
              let v203 = (v196 == 0u);
              if v203 {
                let v204 = (v197 == 0u);
                if v204 {
                  let v205 = bitcast<f32>(v194);
                  p109 = v205;
                  break;
                }
                let v206 = f32(v197);
                let v207 = v206 * 5.9604645E-8f;
                let v208 = bitcast<u32>(v207);
                let v209 = v208 | v194;
                let v210 = bitcast<f32>(v209);
                p109 = v210;
                break;
              }
              let v211 = v196 + 112u;
              let v212 = v211 << 23u;
              let v213 = v194 | v212;
              let v214 = v197 << 13u;
              let v215 = v213 | v214;
              let v216 = bitcast<f32>(v215);
              p109 = v216;
              break;
            }
            p110 = p109;
            break;
          }
          let v217 = (v136 == 2u);
          if v217 {
            let v218 = p108 << 16u;
            let v219 = bitcast<f32>(v218);
            p110 = v219;
            break;
          }
          let v220 = bitcast<f32>(p108);
          p110 = v220;
          break;
        }
        p111 = p110;
      } else {
        p111 = 0.0f;
      }
      l0_qv[p3] = p111;
      continuing {
        let v221 = p3 + 1u;
        p3 = v221;
      }
    }
    let v222 = ap[7][2];
    let v223 = v131 * v222;
    let v224 = ap[1][1];
    let v225 = v223 + v222;
    let v226 = min(v224, v225);
    if v140 {
      let v227 = ap[2][1];
      let v228 = v227 + v130;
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
    if v142 {
      let v237 = i32(v146);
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
    let v244 = !v147;
    if v244 {
      p6 = 0u;
    } else {
      p6 = p5;
    }
    let v245 = ap[6][2];
    let v246 = ap[6][3];
    let v247 = v130 * v246;
    let v248 = v245 + v247;
    let v249 = ap[7][0];
    let v250 = v127 * v249;
    let v251 = v248 + v250;
    let v252 = ap[7][1];
    let v253 = v146 * v252;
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
      p71 = v114;
      loop {
        let v258 = (p71 < 2048u);
        if !(v258) {
          break;
        }
        let v259 = p71 / 128u;
        let v260 = p71 % 128u;
        let v261 = p11 + v259;
        let v262 = (v261 < v226);
        if v262 {
          let v263 = ap[1][2];
          let v264 = (v260 < v263);
          p89 = v264;
        } else {
          p89 = v262;
        }
        if p89 {
          let v265 = ap[3][2];
          let v266 = ap[3][3];
          let v267 = v130 * v266;
          let v268 = v265 + v267;
          let v269 = ap[4][0];
          let v270 = v150 * v269;
          let v271 = v268 + v270;
          let v272 = ap[4][1];
          let v273 = v261 * v272;
          let v274 = v271 + v273;
          let v275 = v274 + v260;
          loop {
            v276 = (v136 == 1u);
            if v276 {
              p90 = v276;
            } else {
              let v277 = (v136 == 2u);
              p90 = v277;
            }
            if p90 {
              p92 = 2u;
              break;
            }
            let v278 = (v136 == 6u);
            if v278 {
              p91 = v278;
            } else {
              let v279 = (v136 == 7u);
              p91 = v279;
            }
            if p91 {
              p92 = 1u;
              break;
            }
            let v280 = (v136 == 5u);
            if v280 {
              p92 = 8u;
              break;
            }
            p92 = 4u;
            break;
          }
          loop {
            let v281 = (p92 == 4u);
            if v281 {
              let v282 = v275 * 4u;
              let v283 = v282 >> 2u;
              let v284 = AK[(v283 * 4u) >> 2u];
              p93 = v284;
              break;
            }
            let v285 = (p92 == 2u);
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
              p93 = v294;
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
            p93 = v303;
            break;
          }
          loop {
            if v276 {
              loop {
                let v304 = p93 & 32768u;
                let v305 = v304 << 16u;
                let v306 = p93 >> 10u;
                let v307 = v306 & 31u;
                let v308 = p93 & 1023u;
                let v309 = (v307 == 31u);
                if v309 {
                  let v310 = v305 | 2139095040u;
                  let v311 = v308 << 13u;
                  let v312 = v310 | v311;
                  let v313 = bitcast<f32>(v312);
                  p94 = v313;
                  break;
                }
                let v314 = (v307 == 0u);
                if v314 {
                  let v315 = (v308 == 0u);
                  if v315 {
                    let v316 = bitcast<f32>(v305);
                    p94 = v316;
                    break;
                  }
                  let v317 = f32(v308);
                  let v318 = v317 * 5.9604645E-8f;
                  let v319 = bitcast<u32>(v318);
                  let v320 = v319 | v305;
                  let v321 = bitcast<f32>(v320);
                  p94 = v321;
                  break;
                }
                let v322 = v307 + 112u;
                let v323 = v322 << 23u;
                let v324 = v305 | v323;
                let v325 = v308 << 13u;
                let v326 = v324 | v325;
                let v327 = bitcast<f32>(v326);
                p94 = v327;
                break;
              }
              p95 = p94;
              break;
            }
            let v328 = (v136 == 2u);
            if v328 {
              let v329 = p93 << 16u;
              let v330 = bitcast<f32>(v329);
              p95 = v330;
              break;
            }
            let v331 = bitcast<f32>(p93);
            p95 = v331;
            break;
          }
          let v332 = ap[4][2];
          let v333 = ap[4][3];
          let v334 = v130 * v333;
          let v335 = v332 + v334;
          let v336 = ap[5][0];
          let v337 = v150 * v336;
          let v338 = v335 + v337;
          let v339 = ap[5][1];
          let v340 = v261 * v339;
          let v341 = v338 + v340;
          let v342 = v341 + v260;
          loop {
            if v276 {
              p96 = v276;
            } else {
              let v343 = (v136 == 2u);
              p96 = v343;
            }
            if p96 {
              p98 = 2u;
              break;
            }
            let v344 = (v136 == 6u);
            if v344 {
              p97 = v344;
            } else {
              let v345 = (v136 == 7u);
              p97 = v345;
            }
            if p97 {
              p98 = 1u;
              break;
            }
            let v346 = (v136 == 5u);
            if v346 {
              p98 = 8u;
              break;
            }
            p98 = 4u;
            break;
          }
          loop {
            let v347 = (p98 == 4u);
            if v347 {
              let v348 = v342 * 4u;
              let v349 = v348 >> 2u;
              let v350 = AV[(v349 * 4u) >> 2u];
              p99 = v350;
              break;
            }
            let v351 = (p98 == 2u);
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
              p99 = v360;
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
            p99 = v369;
            break;
          }
          loop {
            if v276 {
              loop {
                let v370 = p99 & 32768u;
                let v371 = v370 << 16u;
                let v372 = p99 >> 10u;
                let v373 = v372 & 31u;
                let v374 = p99 & 1023u;
                let v375 = (v373 == 31u);
                if v375 {
                  let v376 = v371 | 2139095040u;
                  let v377 = v374 << 13u;
                  let v378 = v376 | v377;
                  let v379 = bitcast<f32>(v378);
                  p100 = v379;
                  break;
                }
                let v380 = (v373 == 0u);
                if v380 {
                  let v381 = (v374 == 0u);
                  if v381 {
                    let v382 = bitcast<f32>(v371);
                    p100 = v382;
                    break;
                  }
                  let v383 = f32(v374);
                  let v384 = v383 * 5.9604645E-8f;
                  let v385 = bitcast<u32>(v384);
                  let v386 = v385 | v371;
                  let v387 = bitcast<f32>(v386);
                  p100 = v387;
                  break;
                }
                let v388 = v373 + 112u;
                let v389 = v388 << 23u;
                let v390 = v371 | v389;
                let v391 = v374 << 13u;
                let v392 = v390 | v391;
                let v393 = bitcast<f32>(v392);
                p100 = v393;
                break;
              }
              p101 = p100;
              break;
            }
            let v394 = (v136 == 2u);
            if v394 {
              let v395 = p99 << 16u;
              let v396 = bitcast<f32>(v395);
              p101 = v396;
              break;
            }
            let v397 = bitcast<f32>(p99);
            p101 = v397;
            break;
          }
          p102 = p95;
          p103 = p101;
        } else {
          p102 = 0.0f;
          p103 = 0.0f;
        }
        Ks[p71] = p102;
        Vs[p71] = p103;
        continuing {
          let v398 = p71 + 64u;
          p71 = v398;
        }
      }
      workgroupBarrier();
      let v399 = (p6 > p11);
      if v399 {
        let v400 = p6 - p11;
        let v401 = min(16u, v400);
        p72 = v401;
      } else {
        p72 = 0u;
      }
      p73 = p8;
      p74 = p9;
      p75 = p10;
      p76 = 0u;
      loop {
        let v402 = (p76 < p72);
        if !(v402) {
          break;
        }
        let v403 = p76 * 128u;
        p77 = 0.0f;
        p78 = 0u;
        loop {
          let v404 = (p78 < 128u);
          if !(v404) {
            break;
          }
          let v405 = l0_qv[p78];
          let v406 = v403 + p78;
          let v407 = Ks[v406];
          let v408 = v405 * v407;
          let v409 = p77 + v408;
          continuing {
            let v410 = p78 + 1u;
            p77 = v409;
            p78 = v410;
          }
        }
        let v411 = bitcast<f32>(ap[1][3]);
        let v412 = p77 * v411;
        if v138 {
          let v413 = v254 + p11;
          let v414 = v413 + p76;
          let v415 = v414 * 4u;
          let v416 = v415 >> 2u;
          let v417 = AM[(v416 * 4u) >> 2u];
          let v418 = bitcast<f32>(v417);
          let v419 = v412 + v418;
          p79 = v419;
        } else {
          p79 = v412;
        }
        let v420 = bitcast<u32>(p79);
        let v421 = v420 & 2139095040u;
        let v422 = (v421 == 2139095040u);
        if v422 {
          let v423 = v420 & 8388607u;
          let v424 = (v423 != 0u);
          p80 = v424;
        } else {
          p80 = v422;
        }
        if p80 {
          p81 = p80;
        } else {
          let v425 = (v420 == 2139095040u);
          p81 = v425;
        }
        if p81 {
          p86 = p73;
          p87 = p74;
          p88 = true;
          continue;
        }
        let v426 = (v420 == 4286578688u);
        if v426 {
          p86 = p73;
          p87 = p74;
          p88 = p75;
          continue;
        }
        let v427 = (p79 > p73);
        if v427 {
          let v428 = p73 - p79;
          let v429 = exp(v428);
          p82 = 0u;
          loop {
            let v430 = (p82 < 128u);
            if !(v430) {
              break;
            }
            let v431 = l1_acc[p82];
            let v432 = v431 * v429;
            l1_acc[p82] = v432;
            continuing {
              let v433 = p82 + 1u;
              p82 = v433;
            }
          }
          let v434 = p74 * v429;
          p83 = p79;
          p84 = v434;
        } else {
          p83 = p73;
          p84 = p74;
        }
        let v435 = p79 - p83;
        let v436 = exp(v435);
        let v437 = p84 + v436;
        p85 = 0u;
        loop {
          let v438 = (p85 < 128u);
          if !(v438) {
            break;
          }
          let v439 = v403 + p85;
          let v440 = Vs[v439];
          let v441 = v436 * v440;
          let v442 = l1_acc[p85];
          let v443 = v442 + v441;
          l1_acc[p85] = v443;
          continuing {
            let v444 = p85 + 1u;
            p85 = v444;
          }
        }
        p86 = p83;
        p87 = v437;
        p88 = p75;
        continuing {
          v445 = p76 + 1u;
          p73 = p86;
          p74 = p87;
          p75 = p88;
          p76 = v445;
        }
      }
      workgroupBarrier();
      continuing {
        let v446 = p11 + 16u;
        p8 = p73;
        p9 = p74;
        p10 = p75;
        p11 = v446;
      }
    }
    if v244 {
      break;
    }
    let v447 = (v134 > 1u);
    if v447 {
      let v448 = v131 * v129;
      let v449 = v448 * v126;
      let v450 = v130 * v126;
      let v451 = v449 + v450;
      let v452 = v451 + v127;
      let v453 = v452 * v120;
      let v454 = v453 + v146;
      let v455 = ap[1][2];
      let v456 = v455 + 2u;
      let v457 = v454 * v456;
      let v458 = v457 * 4u;
      let v459 = v458 >> 2u;
      if p10 {
        p69 = 2143289344u;
      } else {
        let v460 = bitcast<u32>(p8);
        p69 = v460;
      }
      AS[(v459 * 4u) >> 2u] = p69;
      let v461 = v457 + 1u;
      let v462 = v461 * 4u;
      let v463 = v462 >> 2u;
      let v464 = bitcast<u32>(p9);
      AS[(v463 * 4u) >> 2u] = v464;
      p70 = 0u;
      loop {
        let v465 = (p70 < 128u);
        if !(v465) {
          break;
        }
        let v466 = (p70 < v455);
        if v466 {
          let v467 = v457 + 2u;
          let v468 = v467 + p70;
          let v469 = v468 * 4u;
          let v470 = v469 >> 2u;
          let v471 = l1_acc[p70];
          let v472 = bitcast<u32>(v471);
          AS[(v470 * 4u) >> 2u] = v472;
        }
        continuing {
          let v473 = p70 + 1u;
          p70 = v473;
        }
      }
      break;
    }
    let v474 = ap[5][2];
    let v475 = ap[5][3];
    let v476 = v130 * v475;
    let v477 = v474 + v476;
    let v478 = ap[6][0];
    let v479 = v127 * v478;
    let v480 = v477 + v479;
    let v481 = ap[6][1];
    let v482 = v146 * v481;
    let v483 = v480 + v482;
    p12 = 0u;
    loop {
      let v484 = (p12 < 128u);
      if !(v484) {
        break;
      }
      let v485 = ap[1][2];
      let v486 = (p12 < v485);
      if v486 {
        let v487 = v483 + p12;
        let v488 = (v136 == 0u);
        if v488 {
          let v489 = v487 * 4u;
          let v490 = v489 >> 2u;
          if p10 {
            p68 = bitcast<f32>(const_bits_7fc00000);
          } else {
            let v491 = (p9 == 0.0f);
            if v491 {
              if v144 {
                p66 = 0.0f;
              } else {
                p66 = bitcast<f32>(const_bits_7fc00000);
              }
              p67 = p66;
            } else {
              let v492 = l1_acc[p12];
              let v493 = v492 / p9;
              p67 = v493;
            }
            p68 = p67;
          }
          let v494 = bitcast<u32>(p68);
          atomicStore(&AO[(v490 * 4u) >> 2u], v494);
        } else {
          let v495 = v487 & 1u;
          let v496 = (v495 == 0u);
          if v496 {
            let v497 = p12 + 1u;
            let v498 = (v497 < v485);
            if v498 {
              let v499 = (v497 < 128u);
              p26 = v499;
            } else {
              p26 = v498;
            }
            if p26 {
              let v500 = v487 >> 1u;
              let v501 = v500 * 4u;
              let v502 = v501 >> 2u;
              if p10 {
                p42 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v503 = (p9 == 0.0f);
                if v503 {
                  if v144 {
                    p40 = 0.0f;
                  } else {
                    p40 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p41 = p40;
                } else {
                  let v504 = l1_acc[p12];
                  let v505 = v504 / p9;
                  p41 = v505;
                }
                p42 = p41;
              }
              loop {
                v506 = (v136 == 1u);
                if v506 {
                  loop {
                    let v507 = bitcast<u32>(p42);
                    let v508 = v507 >> 16u;
                    let v509 = v508 & 32768u;
                    let v510 = v507 & 2147483647u;
                    let v511 = (v510 > 2139095040u);
                    if v511 {
                      let v512 = v509 | 32256u;
                      p51 = v512;
                      break;
                    }
                    let v513 = (v510 >= 1199566848u);
                    if v513 {
                      let v514 = v509 | 31744u;
                      p51 = v514;
                      break;
                    }
                    let v515 = (v510 < 855638017u);
                    if v515 {
                      p51 = v509;
                      break;
                    }
                    let v516 = v510 >> 23u;
                    let v517 = (v516 < 113u);
                    if v517 {
                      let v518 = v510 & 8388607u;
                      let v519 = v518 | 8388608u;
                      let v520 = 126u - v516;
                      let v521 = v520 & 31u;
                      let v522 = v519 >> v521;
                      let v523 = 1u << v521;
                      let v524 = v523 - 1u;
                      let v525 = v519 & v524;
                      let v526 = v520 - 1u;
                      let v527 = v526 & 31u;
                      let v528 = 1u << v527;
                      let v529 = (v525 > v528);
                      if v529 {
                        p49 = v529;
                      } else {
                        let v530 = (v525 == v528);
                        if v530 {
                          let v531 = v522 & 1u;
                          let v532 = (v531 != 0u);
                          p48 = v532;
                        } else {
                          p48 = v530;
                        }
                        p49 = p48;
                      }
                      if p49 {
                        let v533 = v522 + 1u;
                        p50 = v533;
                      } else {
                        p50 = v522;
                      }
                      let v534 = v509 | p50;
                      p51 = v534;
                      break;
                    }
                    let v535 = v510 & 8388607u;
                    let v536 = v516 - 112u;
                    let v537 = v536 << 10u;
                    let v538 = v535 >> 13u;
                    let v539 = v537 | v538;
                    let v540 = v535 & 8191u;
                    let v541 = (v540 > 4096u);
                    if v541 {
                      p46 = v541;
                    } else {
                      let v542 = (v540 == 4096u);
                      if v542 {
                        let v543 = v539 & 1u;
                        let v544 = (v543 != 0u);
                        p45 = v544;
                      } else {
                        p45 = v542;
                      }
                      p46 = p45;
                    }
                    if p46 {
                      let v545 = v539 + 1u;
                      p47 = v545;
                    } else {
                      p47 = v539;
                    }
                    let v546 = v509 | p47;
                    p51 = v546;
                    break;
                  }
                  p52 = p51;
                  break;
                }
                let v547 = (v136 == 2u);
                if v547 {
                  loop {
                    let v548 = bitcast<u32>(p42);
                    let v549 = v548 & 2139095040u;
                    let v550 = (v549 == 2139095040u);
                    if v550 {
                      let v551 = v548 & 8388607u;
                      let v552 = (v551 != 0u);
                      p43 = v552;
                    } else {
                      p43 = v550;
                    }
                    if p43 {
                      let v553 = v548 >> 16u;
                      let v554 = v553 | 64u;
                      let v555 = v554 & 65535u;
                      p44 = v555;
                      break;
                    }
                    let v556 = v548 + 32767u;
                    let v557 = v548 >> 16u;
                    let v558 = v557 & 1u;
                    let v559 = v556 + v558;
                    let v560 = v559 >> 16u;
                    p44 = v560;
                    break;
                  }
                  p52 = p44;
                  break;
                }
                let v561 = bitcast<u32>(p42);
                p52 = v561;
                break;
              }
              if p10 {
                p55 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v562 = (p9 == 0.0f);
                if v562 {
                  if v144 {
                    p53 = 0.0f;
                  } else {
                    p53 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p54 = p53;
                } else {
                  let v563 = l1_acc[v497];
                  let v564 = v563 / p9;
                  p54 = v564;
                }
                p55 = p54;
              }
              loop {
                if v506 {
                  loop {
                    let v565 = bitcast<u32>(p55);
                    let v566 = v565 >> 16u;
                    let v567 = v566 & 32768u;
                    let v568 = v565 & 2147483647u;
                    let v569 = (v568 > 2139095040u);
                    if v569 {
                      let v570 = v567 | 32256u;
                      p64 = v570;
                      break;
                    }
                    let v571 = (v568 >= 1199566848u);
                    if v571 {
                      let v572 = v567 | 31744u;
                      p64 = v572;
                      break;
                    }
                    let v573 = (v568 < 855638017u);
                    if v573 {
                      p64 = v567;
                      break;
                    }
                    let v574 = v568 >> 23u;
                    let v575 = (v574 < 113u);
                    if v575 {
                      let v576 = v568 & 8388607u;
                      let v577 = v576 | 8388608u;
                      let v578 = 126u - v574;
                      let v579 = v578 & 31u;
                      let v580 = v577 >> v579;
                      let v581 = 1u << v579;
                      let v582 = v581 - 1u;
                      let v583 = v577 & v582;
                      let v584 = v578 - 1u;
                      let v585 = v584 & 31u;
                      let v586 = 1u << v585;
                      let v587 = (v583 > v586);
                      if v587 {
                        p62 = v587;
                      } else {
                        let v588 = (v583 == v586);
                        if v588 {
                          let v589 = v580 & 1u;
                          let v590 = (v589 != 0u);
                          p61 = v590;
                        } else {
                          p61 = v588;
                        }
                        p62 = p61;
                      }
                      if p62 {
                        let v591 = v580 + 1u;
                        p63 = v591;
                      } else {
                        p63 = v580;
                      }
                      let v592 = v567 | p63;
                      p64 = v592;
                      break;
                    }
                    let v593 = v568 & 8388607u;
                    let v594 = v574 - 112u;
                    let v595 = v594 << 10u;
                    let v596 = v593 >> 13u;
                    let v597 = v595 | v596;
                    let v598 = v593 & 8191u;
                    let v599 = (v598 > 4096u);
                    if v599 {
                      p59 = v599;
                    } else {
                      let v600 = (v598 == 4096u);
                      if v600 {
                        let v601 = v597 & 1u;
                        let v602 = (v601 != 0u);
                        p58 = v602;
                      } else {
                        p58 = v600;
                      }
                      p59 = p58;
                    }
                    if p59 {
                      let v603 = v597 + 1u;
                      p60 = v603;
                    } else {
                      p60 = v597;
                    }
                    let v604 = v567 | p60;
                    p64 = v604;
                    break;
                  }
                  p65 = p64;
                  break;
                }
                let v605 = (v136 == 2u);
                if v605 {
                  loop {
                    let v606 = bitcast<u32>(p55);
                    let v607 = v606 & 2139095040u;
                    let v608 = (v607 == 2139095040u);
                    if v608 {
                      let v609 = v606 & 8388607u;
                      let v610 = (v609 != 0u);
                      p56 = v610;
                    } else {
                      p56 = v608;
                    }
                    if p56 {
                      let v611 = v606 >> 16u;
                      let v612 = v611 | 64u;
                      let v613 = v612 & 65535u;
                      p57 = v613;
                      break;
                    }
                    let v614 = v606 + 32767u;
                    let v615 = v606 >> 16u;
                    let v616 = v615 & 1u;
                    let v617 = v614 + v616;
                    let v618 = v617 >> 16u;
                    p57 = v618;
                    break;
                  }
                  p65 = p57;
                  break;
                }
                let v619 = bitcast<u32>(p55);
                p65 = v619;
                break;
              }
              let v620 = p65 << 16u;
              let v621 = p52 | v620;
              atomicStore(&AO[(v502 * 4u) >> 2u], v621);
            } else {
              if p10 {
                p29 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v622 = (p9 == 0.0f);
                if v622 {
                  if v144 {
                    p27 = 0.0f;
                  } else {
                    p27 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p28 = p27;
                } else {
                  let v623 = l1_acc[p12];
                  let v624 = v623 / p9;
                  p28 = v624;
                }
                p29 = p28;
              }
              loop {
                let v625 = (v136 == 1u);
                if v625 {
                  loop {
                    let v626 = bitcast<u32>(p29);
                    let v627 = v626 >> 16u;
                    let v628 = v627 & 32768u;
                    let v629 = v626 & 2147483647u;
                    let v630 = (v629 > 2139095040u);
                    if v630 {
                      let v631 = v628 | 32256u;
                      p38 = v631;
                      break;
                    }
                    let v632 = (v629 >= 1199566848u);
                    if v632 {
                      let v633 = v628 | 31744u;
                      p38 = v633;
                      break;
                    }
                    let v634 = (v629 < 855638017u);
                    if v634 {
                      p38 = v628;
                      break;
                    }
                    let v635 = v629 >> 23u;
                    let v636 = (v635 < 113u);
                    if v636 {
                      let v637 = v629 & 8388607u;
                      let v638 = v637 | 8388608u;
                      let v639 = 126u - v635;
                      let v640 = v639 & 31u;
                      let v641 = v638 >> v640;
                      let v642 = 1u << v640;
                      let v643 = v642 - 1u;
                      let v644 = v638 & v643;
                      let v645 = v639 - 1u;
                      let v646 = v645 & 31u;
                      let v647 = 1u << v646;
                      let v648 = (v644 > v647);
                      if v648 {
                        p36 = v648;
                      } else {
                        let v649 = (v644 == v647);
                        if v649 {
                          let v650 = v641 & 1u;
                          let v651 = (v650 != 0u);
                          p35 = v651;
                        } else {
                          p35 = v649;
                        }
                        p36 = p35;
                      }
                      if p36 {
                        let v652 = v641 + 1u;
                        p37 = v652;
                      } else {
                        p37 = v641;
                      }
                      let v653 = v628 | p37;
                      p38 = v653;
                      break;
                    }
                    let v654 = v629 & 8388607u;
                    let v655 = v635 - 112u;
                    let v656 = v655 << 10u;
                    let v657 = v654 >> 13u;
                    let v658 = v656 | v657;
                    let v659 = v654 & 8191u;
                    let v660 = (v659 > 4096u);
                    if v660 {
                      p33 = v660;
                    } else {
                      let v661 = (v659 == 4096u);
                      if v661 {
                        let v662 = v658 & 1u;
                        let v663 = (v662 != 0u);
                        p32 = v663;
                      } else {
                        p32 = v661;
                      }
                      p33 = p32;
                    }
                    if p33 {
                      let v664 = v658 + 1u;
                      p34 = v664;
                    } else {
                      p34 = v658;
                    }
                    let v665 = v628 | p34;
                    p38 = v665;
                    break;
                  }
                  p39 = p38;
                  break;
                }
                let v666 = (v136 == 2u);
                if v666 {
                  loop {
                    let v667 = bitcast<u32>(p29);
                    let v668 = v667 & 2139095040u;
                    let v669 = (v668 == 2139095040u);
                    if v669 {
                      let v670 = v667 & 8388607u;
                      let v671 = (v670 != 0u);
                      p30 = v671;
                    } else {
                      p30 = v669;
                    }
                    if p30 {
                      let v672 = v667 >> 16u;
                      let v673 = v672 | 64u;
                      let v674 = v673 & 65535u;
                      p31 = v674;
                      break;
                    }
                    let v675 = v667 + 32767u;
                    let v676 = v667 >> 16u;
                    let v677 = v676 & 1u;
                    let v678 = v675 + v677;
                    let v679 = v678 >> 16u;
                    p31 = v679;
                    break;
                  }
                  p39 = p31;
                  break;
                }
                let v680 = bitcast<u32>(p29);
                p39 = v680;
                break;
              }
              let v681 = v495 * 16u;
              let v682 = v487 >> 1u;
              let v683 = v682 * 4u;
              let v684 = v683 >> 2u;
              let v685 = v681 & 31u;
              let v686 = 65535u << v685;
              let v687 = ~v686;
              let v688 = atomicAnd(&AO[(v684 * 4u) >> 2u], v687);
              let v689 = p39 & 65535u;
              let v690 = v689 << v685;
              let v691 = atomicOr(&AO[(v684 * 4u) >> 2u], v690);
            }
          } else {
            let v692 = (p12 == 0u);
            if v692 {
              if p10 {
                p15 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v693 = (p9 == 0.0f);
                if v693 {
                  if v144 {
                    p13 = 0.0f;
                  } else {
                    p13 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p14 = p13;
                } else {
                  let v694 = l1_acc[p12];
                  let v695 = v694 / p9;
                  p14 = v695;
                }
                p15 = p14;
              }
              loop {
                let v696 = (v136 == 1u);
                if v696 {
                  loop {
                    let v697 = bitcast<u32>(p15);
                    let v698 = v697 >> 16u;
                    let v699 = v698 & 32768u;
                    let v700 = v697 & 2147483647u;
                    let v701 = (v700 > 2139095040u);
                    if v701 {
                      let v702 = v699 | 32256u;
                      p24 = v702;
                      break;
                    }
                    let v703 = (v700 >= 1199566848u);
                    if v703 {
                      let v704 = v699 | 31744u;
                      p24 = v704;
                      break;
                    }
                    let v705 = (v700 < 855638017u);
                    if v705 {
                      p24 = v699;
                      break;
                    }
                    let v706 = v700 >> 23u;
                    let v707 = (v706 < 113u);
                    if v707 {
                      let v708 = v700 & 8388607u;
                      let v709 = v708 | 8388608u;
                      let v710 = 126u - v706;
                      let v711 = v710 & 31u;
                      let v712 = v709 >> v711;
                      let v713 = 1u << v711;
                      let v714 = v713 - 1u;
                      let v715 = v709 & v714;
                      let v716 = v710 - 1u;
                      let v717 = v716 & 31u;
                      let v718 = 1u << v717;
                      let v719 = (v715 > v718);
                      if v719 {
                        p22 = v719;
                      } else {
                        let v720 = (v715 == v718);
                        if v720 {
                          let v721 = v712 & 1u;
                          let v722 = (v721 != 0u);
                          p21 = v722;
                        } else {
                          p21 = v720;
                        }
                        p22 = p21;
                      }
                      if p22 {
                        let v723 = v712 + 1u;
                        p23 = v723;
                      } else {
                        p23 = v712;
                      }
                      let v724 = v699 | p23;
                      p24 = v724;
                      break;
                    }
                    let v725 = v700 & 8388607u;
                    let v726 = v706 - 112u;
                    let v727 = v726 << 10u;
                    let v728 = v725 >> 13u;
                    let v729 = v727 | v728;
                    let v730 = v725 & 8191u;
                    let v731 = (v730 > 4096u);
                    if v731 {
                      p19 = v731;
                    } else {
                      let v732 = (v730 == 4096u);
                      if v732 {
                        let v733 = v729 & 1u;
                        let v734 = (v733 != 0u);
                        p18 = v734;
                      } else {
                        p18 = v732;
                      }
                      p19 = p18;
                    }
                    if p19 {
                      let v735 = v729 + 1u;
                      p20 = v735;
                    } else {
                      p20 = v729;
                    }
                    let v736 = v699 | p20;
                    p24 = v736;
                    break;
                  }
                  p25 = p24;
                  break;
                }
                let v737 = (v136 == 2u);
                if v737 {
                  loop {
                    let v738 = bitcast<u32>(p15);
                    let v739 = v738 & 2139095040u;
                    let v740 = (v739 == 2139095040u);
                    if v740 {
                      let v741 = v738 & 8388607u;
                      let v742 = (v741 != 0u);
                      p16 = v742;
                    } else {
                      p16 = v740;
                    }
                    if p16 {
                      let v743 = v738 >> 16u;
                      let v744 = v743 | 64u;
                      let v745 = v744 & 65535u;
                      p17 = v745;
                      break;
                    }
                    let v746 = v738 + 32767u;
                    let v747 = v738 >> 16u;
                    let v748 = v747 & 1u;
                    let v749 = v746 + v748;
                    let v750 = v749 >> 16u;
                    p17 = v750;
                    break;
                  }
                  p25 = p17;
                  break;
                }
                let v751 = bitcast<u32>(p15);
                p25 = v751;
                break;
              }
              let v752 = v495 * 16u;
              let v753 = v487 >> 1u;
              let v754 = v753 * 4u;
              let v755 = v754 >> 2u;
              let v756 = v752 & 31u;
              let v757 = 65535u << v756;
              let v758 = ~v757;
              let v759 = atomicAnd(&AO[(v755 * 4u) >> 2u], v758);
              let v760 = p25 & 65535u;
              let v761 = v760 << v756;
              let v762 = atomicOr(&AO[(v755 * 4u) >> 2u], v761);
            }
          }
        }
      }
      continuing {
        let v763 = p12 + 1u;
        p12 = v763;
      }
    }
    break;
  }
  return;
}
