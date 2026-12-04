@group(0) @binding(2) var<uniform> rp: array<vec4<u32>, 4>;
@group(0) @binding(0) var<storage, read_write> RX: array<u32>;
@group(0) @binding(1) var<storage, read_write> RO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn RsResize(@builtin(workgroup_id) a_RsResize_gid: vec3<u32>, @builtin(local_invocation_id) a_RsResize_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: bool;
  var p8: f32;
  var p9: f32;
  var p10: bool;
  var p11: f32;
  var p12: bool;
  var p13: f32;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: u32;
  var p18: f32;
  var p19: f32;
  var p20: bool;
  var p21: bool;
  var p22: u32;
  var p23: u32;
  var p24: f32;
  var p25: f32;
  var p26: f32;
  var p27: f32;
  var p28: bool;
  var p29: bool;
  var p30: u32;
  var p31: u32;
  var p32: f32;
  var p33: f32;
  var p34: bool;
  var p35: bool;
  var p36: u32;
  var p37: u32;
  var p38: f32;
  var p39: f32;
  var p40: f32;
  var p41: f32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: u32;
  var p46: f32;
  var p47: f32;
  var p48: bool;
  var p49: bool;
  var p50: u32;
  var p51: u32;
  var p52: f32;
  var p53: f32;
  var p54: f32;
  var p55: f32;
  var p56: f32;
  var p57: bool;
  var p58: bool;
  var p59: u32;
  var p60: u32;
  var p61: f32;
  var p62: f32;
  var p63: bool;
  var p64: bool;
  var p65: u32;
  var p66: u32;
  var p67: f32;
  var p68: f32;
  var p69: f32;
  var p70: f32;
  var p71: f32;
  var p72: bool;
  var p73: u32;
  var p74: bool;
  var p75: bool;
  var p76: u32;
  var p77: bool;
  var p78: bool;
  var p79: u32;
  var p80: u32;
  var p81: u32;
  var p82: f32;
  var p83: f32;
  var p84: f32;
  var p85: f32;
  var p86: u32;
  var p87: f32;
  var p88: f32;
  var p89: f32;
  var p90: f32;
  var p91: u32;
  var p92: bool;
  var p93: bool;
  var p94: u32;
  var p95: u32;
  var p96: u32;
  var p97: u32;
  var p98: u32;
  var p99: u32;
  var v110: bool;
  var v145: u32;
  var v146: bool;
  var v211: u32;
  var v212: bool;
  var v863: u32;
  let v99 = a_RsResize_gid;
  let v100 = a_RsResize_tid;
  loop {
    let v101 = rp[0][3];
    let v102 = v99[1];
    let v103 = v102 * v101;
    let v104 = v99[0];
    let v105 = v103 + v104;
    let v106 = v105 * 256u;
    let v107 = v100[0];
    let v108 = v106 + v107;
    let v109 = rp[0][1];
    loop {
      v110 = (v109 == 1u);
      if v110 {
        p1 = v110;
      } else {
        let v111 = (v109 == 2u);
        p1 = v111;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v112 = (v109 == 6u);
      if v112 {
        p2 = v112;
      } else {
        let v113 = (v109 == 7u);
        p2 = v113;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v114 = (v109 == 5u);
      if v114 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v115 = 4u / p3;
    let v116 = rp[3][1];
    let v117 = v116 / v115;
    let v118 = v108 + v117;
    let v119 = v118 * v115;
    let v120 = rp[0][0];
    let v121 = v116 + v120;
    let v122 = (v119 >= v121);
    if v122 {
      break;
    }
    let v123 = (v115 > 1u);
    if v123 {
      let v124 = v118 * 4u;
      let v125 = v124 >> 2u;
      let v126 = RO[(v125 * 4u) >> 2u];
      p4 = v126;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v127 = (p6 < v115);
      if !(v127) {
        break;
      }
      let v128 = v119 + p6;
      let v129 = i32(v128);
      let v130 = i32(v116);
      let v131 = v129 - v130;
      let v132 = (v131 < 0i);
      if v132 {
        p7 = v132;
      } else {
        let v133 = i32(v120);
        let v134 = (v131 >= v133);
        p7 = v134;
      }
      if p7 {
        p99 = p5;
        continue;
      }
      let v135 = u32(v131);
      loop {
        let v136 = rp[1][3];
        let v137 = v135 % v136;
        let v138 = v135 / v136;
        let v139 = rp[1][2];
        let v140 = v138 % v139;
        let v141 = v138 / v139;
        let v142 = rp[1][0];
        let v143 = bitcast<f32>(rp[2][2]);
        loop {
          let v144 = f32(v140);
          v145 = rp[2][0];
          v146 = (v145 == 0u);
          if v146 {
            let v147 = v144 + 0.5f;
            let v148 = v147 / v143;
            let v149 = v148 - 0.5f;
            p8 = v149;
            break;
          }
          let v150 = (v145 == 1u);
          if v150 {
            let v151 = (v139 <= 1u);
            if v151 {
              p8 = 0.0f;
              break;
            }
            let v152 = v144 + 0.5f;
            let v153 = v152 / v143;
            let v154 = v153 - 0.5f;
            p8 = v154;
            break;
          }
          let v155 = (v145 == 2u);
          if v155 {
            let v156 = (v139 <= 1u);
            if v156 {
              p8 = 0.0f;
              break;
            }
            let v157 = f32(v142);
            let v158 = v157 - 1.0f;
            let v159 = v144 * v158;
            let v160 = f32(v139);
            let v161 = v160 - 1.0f;
            let v162 = v159 / v161;
            p8 = v162;
            break;
          }
          let v163 = (v145 == 3u);
          if v163 {
            let v164 = v144 / v143;
            p8 = v164;
            break;
          }
          let v165 = f32(v142);
          let v166 = v143 * v165;
          let v167 = f32(v139);
          let v168 = v167 / v166;
          let v169 = v165 / 2.0f;
          let v170 = 1.0f - v168;
          let v171 = v169 * v170;
          let v172 = v144 + 0.5f;
          let v173 = v172 / v143;
          let v174 = v173 - 0.5f;
          let v175 = v171 + v174;
          p8 = v175;
          break;
        }
        let v176 = rp[1][1];
        let v177 = bitcast<f32>(rp[2][3]);
        loop {
          let v178 = f32(v137);
          if v146 {
            let v179 = v178 + 0.5f;
            let v180 = v179 / v177;
            let v181 = v180 - 0.5f;
            p9 = v181;
            break;
          }
          let v182 = (v145 == 1u);
          if v182 {
            let v183 = (v136 <= 1u);
            if v183 {
              p9 = 0.0f;
              break;
            }
            let v184 = v178 + 0.5f;
            let v185 = v184 / v177;
            let v186 = v185 - 0.5f;
            p9 = v186;
            break;
          }
          let v187 = (v145 == 2u);
          if v187 {
            let v188 = (v136 <= 1u);
            if v188 {
              p9 = 0.0f;
              break;
            }
            let v189 = f32(v176);
            let v190 = v189 - 1.0f;
            let v191 = v178 * v190;
            let v192 = f32(v136);
            let v193 = v192 - 1.0f;
            let v194 = v191 / v193;
            p9 = v194;
            break;
          }
          let v195 = (v145 == 3u);
          if v195 {
            let v196 = v178 / v177;
            p9 = v196;
            break;
          }
          let v197 = f32(v176);
          let v198 = v177 * v197;
          let v199 = f32(v136);
          let v200 = v199 / v198;
          let v201 = v197 / 2.0f;
          let v202 = 1.0f - v200;
          let v203 = v201 * v202;
          let v204 = v178 + 0.5f;
          let v205 = v204 / v177;
          let v206 = v205 - 0.5f;
          let v207 = v203 + v206;
          p9 = v207;
          break;
        }
        let v208 = rp[0][2];
        let v209 = (v208 == 0u);
        if v209 {
          loop {
            let v210 = floor(p8);
            v211 = rp[2][1];
            v212 = (v211 == 0u);
            if v212 {
              let v213 = v210 + 0.5f;
              let v214 = (p8 == v213);
              if v214 {
                p84 = v210;
              } else {
                let v215 = p8 + 0.5f;
                let v216 = floor(v215);
                p84 = v216;
              }
              p85 = p84;
            } else {
              let v217 = (v211 == 1u);
              if v217 {
                let v218 = p8 + 0.5f;
                let v219 = floor(v218);
                p83 = v219;
              } else {
                let v220 = (v211 == 2u);
                if v220 {
                  p82 = v210;
                } else {
                  let v221 = ceil(p8);
                  p82 = v221;
                }
                p83 = p82;
              }
              p85 = p83;
            }
            let v222 = (p85 >= 0.0f);
            let v223 = !v222;
            if v223 {
              p86 = 0u;
              break;
            }
            let v224 = v142 - 1u;
            let v225 = f32(v224);
            let v226 = (p85 > v225);
            if v226 {
              p86 = v224;
              break;
            }
            let v227 = u32(p85);
            p86 = v227;
            break;
          }
          loop {
            let v228 = floor(p9);
            if v212 {
              let v229 = v228 + 0.5f;
              let v230 = (p9 == v229);
              if v230 {
                p89 = v228;
              } else {
                let v231 = p9 + 0.5f;
                let v232 = floor(v231);
                p89 = v232;
              }
              p90 = p89;
            } else {
              let v233 = (v211 == 1u);
              if v233 {
                let v234 = p9 + 0.5f;
                let v235 = floor(v234);
                p88 = v235;
              } else {
                let v236 = (v211 == 2u);
                if v236 {
                  p87 = v228;
                } else {
                  let v237 = ceil(p9);
                  p87 = v237;
                }
                p88 = p87;
              }
              p90 = p88;
            }
            let v238 = (p90 >= 0.0f);
            let v239 = !v238;
            if v239 {
              p91 = 0u;
              break;
            }
            let v240 = v176 - 1u;
            let v241 = f32(v240);
            let v242 = (p90 > v241);
            if v242 {
              p91 = v240;
              break;
            }
            let v243 = u32(p90);
            p91 = v243;
            break;
          }
          loop {
            if v110 {
              p92 = v110;
            } else {
              let v244 = (v109 == 2u);
              p92 = v244;
            }
            if p92 {
              p94 = 2u;
              break;
            }
            let v245 = (v109 == 6u);
            if v245 {
              p93 = v245;
            } else {
              let v246 = (v109 == 7u);
              p93 = v246;
            }
            if p93 {
              p94 = 1u;
              break;
            }
            let v247 = (v109 == 5u);
            if v247 {
              p94 = 8u;
              break;
            }
            p94 = 4u;
            break;
          }
          let v248 = rp[3][0];
          let v249 = v141 * v142;
          let v250 = v249 + p86;
          let v251 = v250 * v176;
          let v252 = v248 + v251;
          let v253 = v252 + p91;
          loop {
            let v254 = (p94 == 4u);
            if v254 {
              let v255 = v253 * 4u;
              let v256 = v255 >> 2u;
              let v257 = RX[(v256 * 4u) >> 2u];
              p95 = v257;
              break;
            }
            let v258 = (p94 == 2u);
            if v258 {
              let v259 = v253 >> 1u;
              let v260 = v259 * 4u;
              let v261 = v260 >> 2u;
              let v262 = RX[(v261 * 4u) >> 2u];
              let v263 = v253 & 1u;
              let v264 = v263 * 16u;
              let v265 = v264 & 31u;
              let v266 = v262 >> v265;
              let v267 = v266 & 65535u;
              p95 = v267;
              break;
            }
            let v268 = v253 >> 2u;
            let v269 = v268 * 4u;
            let v270 = v269 >> 2u;
            let v271 = RX[(v270 * 4u) >> 2u];
            let v272 = v253 & 3u;
            let v273 = v272 * 8u;
            let v274 = v273 & 31u;
            let v275 = v271 >> v274;
            let v276 = v275 & 255u;
            p95 = v276;
            break;
          }
          p96 = p95;
          break;
        }
        let v277 = max(p8, 0.0f);
        let v278 = v142 - 1u;
        let v279 = f32(v278);
        let v280 = min(v277, v279);
        let v281 = bitcast<u32>(p8);
        let v282 = v281 & 2139095040u;
        let v283 = (v282 == 2139095040u);
        if v283 {
          let v284 = v281 & 8388607u;
          let v285 = (v284 != 0u);
          p10 = v285;
        } else {
          p10 = v283;
        }
        if p10 {
          p11 = 0.0f;
        } else {
          p11 = v280;
        }
        let v286 = floor(p11);
        let v287 = u32(v286);
        let v288 = v287 + 1u;
        let v289 = min(v288, v278);
        let v290 = p11 - v286;
        let v291 = max(p9, 0.0f);
        let v292 = v176 - 1u;
        let v293 = f32(v292);
        let v294 = min(v291, v293);
        let v295 = bitcast<u32>(p9);
        let v296 = v295 & 2139095040u;
        let v297 = (v296 == 2139095040u);
        if v297 {
          let v298 = v295 & 8388607u;
          let v299 = (v298 != 0u);
          p12 = v299;
        } else {
          p12 = v297;
        }
        if p12 {
          p13 = 0.0f;
        } else {
          p13 = v294;
        }
        let v300 = floor(p13);
        let v301 = u32(v300);
        let v302 = v301 + 1u;
        let v303 = min(v302, v292);
        let v304 = p13 - v300;
        let v305 = (v290 == 0.0f);
        if v305 {
          let v306 = rp[3][0];
          let v307 = v141 * v142;
          let v308 = v307 + v287;
          let v309 = v308 * v176;
          let v310 = v306 + v309;
          let v311 = v310 + v301;
          loop {
            if v110 {
              p57 = v110;
            } else {
              let v312 = (v109 == 2u);
              p57 = v312;
            }
            if p57 {
              p59 = 2u;
              break;
            }
            let v313 = (v109 == 6u);
            if v313 {
              p58 = v313;
            } else {
              let v314 = (v109 == 7u);
              p58 = v314;
            }
            if p58 {
              p59 = 1u;
              break;
            }
            let v315 = (v109 == 5u);
            if v315 {
              p59 = 8u;
              break;
            }
            p59 = 4u;
            break;
          }
          loop {
            let v316 = (p59 == 4u);
            if v316 {
              let v317 = v311 * 4u;
              let v318 = v317 >> 2u;
              let v319 = RX[(v318 * 4u) >> 2u];
              p60 = v319;
              break;
            }
            let v320 = (p59 == 2u);
            if v320 {
              let v321 = v311 >> 1u;
              let v322 = v321 * 4u;
              let v323 = v322 >> 2u;
              let v324 = RX[(v323 * 4u) >> 2u];
              let v325 = v311 & 1u;
              let v326 = v325 * 16u;
              let v327 = v326 & 31u;
              let v328 = v324 >> v327;
              let v329 = v328 & 65535u;
              p60 = v329;
              break;
            }
            let v330 = v311 >> 2u;
            let v331 = v330 * 4u;
            let v332 = v331 >> 2u;
            let v333 = RX[(v332 * 4u) >> 2u];
            let v334 = v311 & 3u;
            let v335 = v334 * 8u;
            let v336 = v335 & 31u;
            let v337 = v333 >> v336;
            let v338 = v337 & 255u;
            p60 = v338;
            break;
          }
          loop {
            if v110 {
              loop {
                let v339 = p60 & 32768u;
                let v340 = v339 << 16u;
                let v341 = p60 >> 10u;
                let v342 = v341 & 31u;
                let v343 = p60 & 1023u;
                let v344 = (v342 == 31u);
                if v344 {
                  let v345 = v340 | 2139095040u;
                  let v346 = v343 << 13u;
                  let v347 = v345 | v346;
                  let v348 = bitcast<f32>(v347);
                  p61 = v348;
                  break;
                }
                let v349 = (v342 == 0u);
                if v349 {
                  let v350 = (v343 == 0u);
                  if v350 {
                    let v351 = bitcast<f32>(v340);
                    p61 = v351;
                    break;
                  }
                  let v352 = f32(v343);
                  let v353 = v352 * 5.9604645E-8f;
                  let v354 = bitcast<u32>(v353);
                  let v355 = v354 | v340;
                  let v356 = bitcast<f32>(v355);
                  p61 = v356;
                  break;
                }
                let v357 = v342 + 112u;
                let v358 = v357 << 23u;
                let v359 = v340 | v358;
                let v360 = v343 << 13u;
                let v361 = v359 | v360;
                let v362 = bitcast<f32>(v361);
                p61 = v362;
                break;
              }
              p62 = p61;
              break;
            }
            let v363 = (v109 == 2u);
            if v363 {
              let v364 = p60 << 16u;
              let v365 = bitcast<f32>(v364);
              p62 = v365;
              break;
            }
            let v366 = bitcast<f32>(p60);
            p62 = v366;
            break;
          }
          let v367 = v310 + v303;
          loop {
            if v110 {
              p63 = v110;
            } else {
              let v368 = (v109 == 2u);
              p63 = v368;
            }
            if p63 {
              p65 = 2u;
              break;
            }
            let v369 = (v109 == 6u);
            if v369 {
              p64 = v369;
            } else {
              let v370 = (v109 == 7u);
              p64 = v370;
            }
            if p64 {
              p65 = 1u;
              break;
            }
            let v371 = (v109 == 5u);
            if v371 {
              p65 = 8u;
              break;
            }
            p65 = 4u;
            break;
          }
          loop {
            let v372 = (p65 == 4u);
            if v372 {
              let v373 = v367 * 4u;
              let v374 = v373 >> 2u;
              let v375 = RX[(v374 * 4u) >> 2u];
              p66 = v375;
              break;
            }
            let v376 = (p65 == 2u);
            if v376 {
              let v377 = v367 >> 1u;
              let v378 = v377 * 4u;
              let v379 = v378 >> 2u;
              let v380 = RX[(v379 * 4u) >> 2u];
              let v381 = v367 & 1u;
              let v382 = v381 * 16u;
              let v383 = v382 & 31u;
              let v384 = v380 >> v383;
              let v385 = v384 & 65535u;
              p66 = v385;
              break;
            }
            let v386 = v367 >> 2u;
            let v387 = v386 * 4u;
            let v388 = v387 >> 2u;
            let v389 = RX[(v388 * 4u) >> 2u];
            let v390 = v367 & 3u;
            let v391 = v390 * 8u;
            let v392 = v391 & 31u;
            let v393 = v389 >> v392;
            let v394 = v393 & 255u;
            p66 = v394;
            break;
          }
          loop {
            if v110 {
              loop {
                let v395 = p66 & 32768u;
                let v396 = v395 << 16u;
                let v397 = p66 >> 10u;
                let v398 = v397 & 31u;
                let v399 = p66 & 1023u;
                let v400 = (v398 == 31u);
                if v400 {
                  let v401 = v396 | 2139095040u;
                  let v402 = v399 << 13u;
                  let v403 = v401 | v402;
                  let v404 = bitcast<f32>(v403);
                  p67 = v404;
                  break;
                }
                let v405 = (v398 == 0u);
                if v405 {
                  let v406 = (v399 == 0u);
                  if v406 {
                    let v407 = bitcast<f32>(v396);
                    p67 = v407;
                    break;
                  }
                  let v408 = f32(v399);
                  let v409 = v408 * 5.9604645E-8f;
                  let v410 = bitcast<u32>(v409);
                  let v411 = v410 | v396;
                  let v412 = bitcast<f32>(v411);
                  p67 = v412;
                  break;
                }
                let v413 = v398 + 112u;
                let v414 = v413 << 23u;
                let v415 = v396 | v414;
                let v416 = v399 << 13u;
                let v417 = v415 | v416;
                let v418 = bitcast<f32>(v417);
                p67 = v418;
                break;
              }
              p68 = p67;
              break;
            }
            let v419 = (v109 == 2u);
            if v419 {
              let v420 = p66 << 16u;
              let v421 = bitcast<f32>(v420);
              p68 = v421;
              break;
            }
            let v422 = bitcast<f32>(p66);
            p68 = v422;
            break;
          }
          let v423 = 1.0f - v304;
          let v424 = (v423 == 0.0f);
          if v424 {
            p69 = 0.0f;
          } else {
            let v425 = p62 * v423;
            p69 = v425;
          }
          let v426 = (v304 == 0.0f);
          if v426 {
            p70 = 0.0f;
          } else {
            let v427 = p68 * v304;
            p70 = v427;
          }
          let v428 = p69 + p70;
          p71 = v428;
        } else {
          let v429 = (v290 == 1.0f);
          if v429 {
            let v430 = rp[3][0];
            let v431 = v141 * v142;
            let v432 = v431 + v289;
            let v433 = v432 * v176;
            let v434 = v430 + v433;
            let v435 = v434 + v301;
            loop {
              if v110 {
                p42 = v110;
              } else {
                let v436 = (v109 == 2u);
                p42 = v436;
              }
              if p42 {
                p44 = 2u;
                break;
              }
              let v437 = (v109 == 6u);
              if v437 {
                p43 = v437;
              } else {
                let v438 = (v109 == 7u);
                p43 = v438;
              }
              if p43 {
                p44 = 1u;
                break;
              }
              let v439 = (v109 == 5u);
              if v439 {
                p44 = 8u;
                break;
              }
              p44 = 4u;
              break;
            }
            loop {
              let v440 = (p44 == 4u);
              if v440 {
                let v441 = v435 * 4u;
                let v442 = v441 >> 2u;
                let v443 = RX[(v442 * 4u) >> 2u];
                p45 = v443;
                break;
              }
              let v444 = (p44 == 2u);
              if v444 {
                let v445 = v435 >> 1u;
                let v446 = v445 * 4u;
                let v447 = v446 >> 2u;
                let v448 = RX[(v447 * 4u) >> 2u];
                let v449 = v435 & 1u;
                let v450 = v449 * 16u;
                let v451 = v450 & 31u;
                let v452 = v448 >> v451;
                let v453 = v452 & 65535u;
                p45 = v453;
                break;
              }
              let v454 = v435 >> 2u;
              let v455 = v454 * 4u;
              let v456 = v455 >> 2u;
              let v457 = RX[(v456 * 4u) >> 2u];
              let v458 = v435 & 3u;
              let v459 = v458 * 8u;
              let v460 = v459 & 31u;
              let v461 = v457 >> v460;
              let v462 = v461 & 255u;
              p45 = v462;
              break;
            }
            loop {
              if v110 {
                loop {
                  let v463 = p45 & 32768u;
                  let v464 = v463 << 16u;
                  let v465 = p45 >> 10u;
                  let v466 = v465 & 31u;
                  let v467 = p45 & 1023u;
                  let v468 = (v466 == 31u);
                  if v468 {
                    let v469 = v464 | 2139095040u;
                    let v470 = v467 << 13u;
                    let v471 = v469 | v470;
                    let v472 = bitcast<f32>(v471);
                    p46 = v472;
                    break;
                  }
                  let v473 = (v466 == 0u);
                  if v473 {
                    let v474 = (v467 == 0u);
                    if v474 {
                      let v475 = bitcast<f32>(v464);
                      p46 = v475;
                      break;
                    }
                    let v476 = f32(v467);
                    let v477 = v476 * 5.9604645E-8f;
                    let v478 = bitcast<u32>(v477);
                    let v479 = v478 | v464;
                    let v480 = bitcast<f32>(v479);
                    p46 = v480;
                    break;
                  }
                  let v481 = v466 + 112u;
                  let v482 = v481 << 23u;
                  let v483 = v464 | v482;
                  let v484 = v467 << 13u;
                  let v485 = v483 | v484;
                  let v486 = bitcast<f32>(v485);
                  p46 = v486;
                  break;
                }
                p47 = p46;
                break;
              }
              let v487 = (v109 == 2u);
              if v487 {
                let v488 = p45 << 16u;
                let v489 = bitcast<f32>(v488);
                p47 = v489;
                break;
              }
              let v490 = bitcast<f32>(p45);
              p47 = v490;
              break;
            }
            let v491 = v434 + v303;
            loop {
              if v110 {
                p48 = v110;
              } else {
                let v492 = (v109 == 2u);
                p48 = v492;
              }
              if p48 {
                p50 = 2u;
                break;
              }
              let v493 = (v109 == 6u);
              if v493 {
                p49 = v493;
              } else {
                let v494 = (v109 == 7u);
                p49 = v494;
              }
              if p49 {
                p50 = 1u;
                break;
              }
              let v495 = (v109 == 5u);
              if v495 {
                p50 = 8u;
                break;
              }
              p50 = 4u;
              break;
            }
            loop {
              let v496 = (p50 == 4u);
              if v496 {
                let v497 = v491 * 4u;
                let v498 = v497 >> 2u;
                let v499 = RX[(v498 * 4u) >> 2u];
                p51 = v499;
                break;
              }
              let v500 = (p50 == 2u);
              if v500 {
                let v501 = v491 >> 1u;
                let v502 = v501 * 4u;
                let v503 = v502 >> 2u;
                let v504 = RX[(v503 * 4u) >> 2u];
                let v505 = v491 & 1u;
                let v506 = v505 * 16u;
                let v507 = v506 & 31u;
                let v508 = v504 >> v507;
                let v509 = v508 & 65535u;
                p51 = v509;
                break;
              }
              let v510 = v491 >> 2u;
              let v511 = v510 * 4u;
              let v512 = v511 >> 2u;
              let v513 = RX[(v512 * 4u) >> 2u];
              let v514 = v491 & 3u;
              let v515 = v514 * 8u;
              let v516 = v515 & 31u;
              let v517 = v513 >> v516;
              let v518 = v517 & 255u;
              p51 = v518;
              break;
            }
            loop {
              if v110 {
                loop {
                  let v519 = p51 & 32768u;
                  let v520 = v519 << 16u;
                  let v521 = p51 >> 10u;
                  let v522 = v521 & 31u;
                  let v523 = p51 & 1023u;
                  let v524 = (v522 == 31u);
                  if v524 {
                    let v525 = v520 | 2139095040u;
                    let v526 = v523 << 13u;
                    let v527 = v525 | v526;
                    let v528 = bitcast<f32>(v527);
                    p52 = v528;
                    break;
                  }
                  let v529 = (v522 == 0u);
                  if v529 {
                    let v530 = (v523 == 0u);
                    if v530 {
                      let v531 = bitcast<f32>(v520);
                      p52 = v531;
                      break;
                    }
                    let v532 = f32(v523);
                    let v533 = v532 * 5.9604645E-8f;
                    let v534 = bitcast<u32>(v533);
                    let v535 = v534 | v520;
                    let v536 = bitcast<f32>(v535);
                    p52 = v536;
                    break;
                  }
                  let v537 = v522 + 112u;
                  let v538 = v537 << 23u;
                  let v539 = v520 | v538;
                  let v540 = v523 << 13u;
                  let v541 = v539 | v540;
                  let v542 = bitcast<f32>(v541);
                  p52 = v542;
                  break;
                }
                p53 = p52;
                break;
              }
              let v543 = (v109 == 2u);
              if v543 {
                let v544 = p51 << 16u;
                let v545 = bitcast<f32>(v544);
                p53 = v545;
                break;
              }
              let v546 = bitcast<f32>(p51);
              p53 = v546;
              break;
            }
            let v547 = 1.0f - v304;
            let v548 = (v547 == 0.0f);
            if v548 {
              p54 = 0.0f;
            } else {
              let v549 = p47 * v547;
              p54 = v549;
            }
            let v550 = (v304 == 0.0f);
            if v550 {
              p55 = 0.0f;
            } else {
              let v551 = p53 * v304;
              p55 = v551;
            }
            let v552 = p54 + p55;
            p56 = v552;
          } else {
            let v553 = rp[3][0];
            let v554 = v141 * v142;
            let v555 = v554 + v287;
            let v556 = v555 * v176;
            let v557 = v553 + v556;
            let v558 = v557 + v301;
            loop {
              if v110 {
                p14 = v110;
              } else {
                let v559 = (v109 == 2u);
                p14 = v559;
              }
              if p14 {
                p16 = 2u;
                break;
              }
              let v560 = (v109 == 6u);
              if v560 {
                p15 = v560;
              } else {
                let v561 = (v109 == 7u);
                p15 = v561;
              }
              if p15 {
                p16 = 1u;
                break;
              }
              let v562 = (v109 == 5u);
              if v562 {
                p16 = 8u;
                break;
              }
              p16 = 4u;
              break;
            }
            loop {
              let v563 = (p16 == 4u);
              if v563 {
                let v564 = v558 * 4u;
                let v565 = v564 >> 2u;
                let v566 = RX[(v565 * 4u) >> 2u];
                p17 = v566;
                break;
              }
              let v567 = (p16 == 2u);
              if v567 {
                let v568 = v558 >> 1u;
                let v569 = v568 * 4u;
                let v570 = v569 >> 2u;
                let v571 = RX[(v570 * 4u) >> 2u];
                let v572 = v558 & 1u;
                let v573 = v572 * 16u;
                let v574 = v573 & 31u;
                let v575 = v571 >> v574;
                let v576 = v575 & 65535u;
                p17 = v576;
                break;
              }
              let v577 = v558 >> 2u;
              let v578 = v577 * 4u;
              let v579 = v578 >> 2u;
              let v580 = RX[(v579 * 4u) >> 2u];
              let v581 = v558 & 3u;
              let v582 = v581 * 8u;
              let v583 = v582 & 31u;
              let v584 = v580 >> v583;
              let v585 = v584 & 255u;
              p17 = v585;
              break;
            }
            loop {
              if v110 {
                loop {
                  let v586 = p17 & 32768u;
                  let v587 = v586 << 16u;
                  let v588 = p17 >> 10u;
                  let v589 = v588 & 31u;
                  let v590 = p17 & 1023u;
                  let v591 = (v589 == 31u);
                  if v591 {
                    let v592 = v587 | 2139095040u;
                    let v593 = v590 << 13u;
                    let v594 = v592 | v593;
                    let v595 = bitcast<f32>(v594);
                    p18 = v595;
                    break;
                  }
                  let v596 = (v589 == 0u);
                  if v596 {
                    let v597 = (v590 == 0u);
                    if v597 {
                      let v598 = bitcast<f32>(v587);
                      p18 = v598;
                      break;
                    }
                    let v599 = f32(v590);
                    let v600 = v599 * 5.9604645E-8f;
                    let v601 = bitcast<u32>(v600);
                    let v602 = v601 | v587;
                    let v603 = bitcast<f32>(v602);
                    p18 = v603;
                    break;
                  }
                  let v604 = v589 + 112u;
                  let v605 = v604 << 23u;
                  let v606 = v587 | v605;
                  let v607 = v590 << 13u;
                  let v608 = v606 | v607;
                  let v609 = bitcast<f32>(v608);
                  p18 = v609;
                  break;
                }
                p19 = p18;
                break;
              }
              let v610 = (v109 == 2u);
              if v610 {
                let v611 = p17 << 16u;
                let v612 = bitcast<f32>(v611);
                p19 = v612;
                break;
              }
              let v613 = bitcast<f32>(p17);
              p19 = v613;
              break;
            }
            let v614 = v557 + v303;
            loop {
              if v110 {
                p20 = v110;
              } else {
                let v615 = (v109 == 2u);
                p20 = v615;
              }
              if p20 {
                p22 = 2u;
                break;
              }
              let v616 = (v109 == 6u);
              if v616 {
                p21 = v616;
              } else {
                let v617 = (v109 == 7u);
                p21 = v617;
              }
              if p21 {
                p22 = 1u;
                break;
              }
              let v618 = (v109 == 5u);
              if v618 {
                p22 = 8u;
                break;
              }
              p22 = 4u;
              break;
            }
            loop {
              let v619 = (p22 == 4u);
              if v619 {
                let v620 = v614 * 4u;
                let v621 = v620 >> 2u;
                let v622 = RX[(v621 * 4u) >> 2u];
                p23 = v622;
                break;
              }
              let v623 = (p22 == 2u);
              if v623 {
                let v624 = v614 >> 1u;
                let v625 = v624 * 4u;
                let v626 = v625 >> 2u;
                let v627 = RX[(v626 * 4u) >> 2u];
                let v628 = v614 & 1u;
                let v629 = v628 * 16u;
                let v630 = v629 & 31u;
                let v631 = v627 >> v630;
                let v632 = v631 & 65535u;
                p23 = v632;
                break;
              }
              let v633 = v614 >> 2u;
              let v634 = v633 * 4u;
              let v635 = v634 >> 2u;
              let v636 = RX[(v635 * 4u) >> 2u];
              let v637 = v614 & 3u;
              let v638 = v637 * 8u;
              let v639 = v638 & 31u;
              let v640 = v636 >> v639;
              let v641 = v640 & 255u;
              p23 = v641;
              break;
            }
            loop {
              if v110 {
                loop {
                  let v642 = p23 & 32768u;
                  let v643 = v642 << 16u;
                  let v644 = p23 >> 10u;
                  let v645 = v644 & 31u;
                  let v646 = p23 & 1023u;
                  let v647 = (v645 == 31u);
                  if v647 {
                    let v648 = v643 | 2139095040u;
                    let v649 = v646 << 13u;
                    let v650 = v648 | v649;
                    let v651 = bitcast<f32>(v650);
                    p24 = v651;
                    break;
                  }
                  let v652 = (v645 == 0u);
                  if v652 {
                    let v653 = (v646 == 0u);
                    if v653 {
                      let v654 = bitcast<f32>(v643);
                      p24 = v654;
                      break;
                    }
                    let v655 = f32(v646);
                    let v656 = v655 * 5.9604645E-8f;
                    let v657 = bitcast<u32>(v656);
                    let v658 = v657 | v643;
                    let v659 = bitcast<f32>(v658);
                    p24 = v659;
                    break;
                  }
                  let v660 = v645 + 112u;
                  let v661 = v660 << 23u;
                  let v662 = v643 | v661;
                  let v663 = v646 << 13u;
                  let v664 = v662 | v663;
                  let v665 = bitcast<f32>(v664);
                  p24 = v665;
                  break;
                }
                p25 = p24;
                break;
              }
              let v666 = (v109 == 2u);
              if v666 {
                let v667 = p23 << 16u;
                let v668 = bitcast<f32>(v667);
                p25 = v668;
                break;
              }
              let v669 = bitcast<f32>(p23);
              p25 = v669;
              break;
            }
            let v670 = 1.0f - v304;
            let v671 = (v670 == 0.0f);
            if v671 {
              p26 = 0.0f;
            } else {
              let v672 = p19 * v670;
              p26 = v672;
            }
            let v673 = (v304 == 0.0f);
            if v673 {
              p27 = 0.0f;
            } else {
              let v674 = p25 * v304;
              p27 = v674;
            }
            let v675 = p26 + p27;
            let v676 = v554 + v289;
            let v677 = v676 * v176;
            let v678 = v553 + v677;
            let v679 = v678 + v301;
            loop {
              if v110 {
                p28 = v110;
              } else {
                let v680 = (v109 == 2u);
                p28 = v680;
              }
              if p28 {
                p30 = 2u;
                break;
              }
              let v681 = (v109 == 6u);
              if v681 {
                p29 = v681;
              } else {
                let v682 = (v109 == 7u);
                p29 = v682;
              }
              if p29 {
                p30 = 1u;
                break;
              }
              let v683 = (v109 == 5u);
              if v683 {
                p30 = 8u;
                break;
              }
              p30 = 4u;
              break;
            }
            loop {
              let v684 = (p30 == 4u);
              if v684 {
                let v685 = v679 * 4u;
                let v686 = v685 >> 2u;
                let v687 = RX[(v686 * 4u) >> 2u];
                p31 = v687;
                break;
              }
              let v688 = (p30 == 2u);
              if v688 {
                let v689 = v679 >> 1u;
                let v690 = v689 * 4u;
                let v691 = v690 >> 2u;
                let v692 = RX[(v691 * 4u) >> 2u];
                let v693 = v679 & 1u;
                let v694 = v693 * 16u;
                let v695 = v694 & 31u;
                let v696 = v692 >> v695;
                let v697 = v696 & 65535u;
                p31 = v697;
                break;
              }
              let v698 = v679 >> 2u;
              let v699 = v698 * 4u;
              let v700 = v699 >> 2u;
              let v701 = RX[(v700 * 4u) >> 2u];
              let v702 = v679 & 3u;
              let v703 = v702 * 8u;
              let v704 = v703 & 31u;
              let v705 = v701 >> v704;
              let v706 = v705 & 255u;
              p31 = v706;
              break;
            }
            loop {
              if v110 {
                loop {
                  let v707 = p31 & 32768u;
                  let v708 = v707 << 16u;
                  let v709 = p31 >> 10u;
                  let v710 = v709 & 31u;
                  let v711 = p31 & 1023u;
                  let v712 = (v710 == 31u);
                  if v712 {
                    let v713 = v708 | 2139095040u;
                    let v714 = v711 << 13u;
                    let v715 = v713 | v714;
                    let v716 = bitcast<f32>(v715);
                    p32 = v716;
                    break;
                  }
                  let v717 = (v710 == 0u);
                  if v717 {
                    let v718 = (v711 == 0u);
                    if v718 {
                      let v719 = bitcast<f32>(v708);
                      p32 = v719;
                      break;
                    }
                    let v720 = f32(v711);
                    let v721 = v720 * 5.9604645E-8f;
                    let v722 = bitcast<u32>(v721);
                    let v723 = v722 | v708;
                    let v724 = bitcast<f32>(v723);
                    p32 = v724;
                    break;
                  }
                  let v725 = v710 + 112u;
                  let v726 = v725 << 23u;
                  let v727 = v708 | v726;
                  let v728 = v711 << 13u;
                  let v729 = v727 | v728;
                  let v730 = bitcast<f32>(v729);
                  p32 = v730;
                  break;
                }
                p33 = p32;
                break;
              }
              let v731 = (v109 == 2u);
              if v731 {
                let v732 = p31 << 16u;
                let v733 = bitcast<f32>(v732);
                p33 = v733;
                break;
              }
              let v734 = bitcast<f32>(p31);
              p33 = v734;
              break;
            }
            let v735 = v678 + v303;
            loop {
              if v110 {
                p34 = v110;
              } else {
                let v736 = (v109 == 2u);
                p34 = v736;
              }
              if p34 {
                p36 = 2u;
                break;
              }
              let v737 = (v109 == 6u);
              if v737 {
                p35 = v737;
              } else {
                let v738 = (v109 == 7u);
                p35 = v738;
              }
              if p35 {
                p36 = 1u;
                break;
              }
              let v739 = (v109 == 5u);
              if v739 {
                p36 = 8u;
                break;
              }
              p36 = 4u;
              break;
            }
            loop {
              let v740 = (p36 == 4u);
              if v740 {
                let v741 = v735 * 4u;
                let v742 = v741 >> 2u;
                let v743 = RX[(v742 * 4u) >> 2u];
                p37 = v743;
                break;
              }
              let v744 = (p36 == 2u);
              if v744 {
                let v745 = v735 >> 1u;
                let v746 = v745 * 4u;
                let v747 = v746 >> 2u;
                let v748 = RX[(v747 * 4u) >> 2u];
                let v749 = v735 & 1u;
                let v750 = v749 * 16u;
                let v751 = v750 & 31u;
                let v752 = v748 >> v751;
                let v753 = v752 & 65535u;
                p37 = v753;
                break;
              }
              let v754 = v735 >> 2u;
              let v755 = v754 * 4u;
              let v756 = v755 >> 2u;
              let v757 = RX[(v756 * 4u) >> 2u];
              let v758 = v735 & 3u;
              let v759 = v758 * 8u;
              let v760 = v759 & 31u;
              let v761 = v757 >> v760;
              let v762 = v761 & 255u;
              p37 = v762;
              break;
            }
            loop {
              if v110 {
                loop {
                  let v763 = p37 & 32768u;
                  let v764 = v763 << 16u;
                  let v765 = p37 >> 10u;
                  let v766 = v765 & 31u;
                  let v767 = p37 & 1023u;
                  let v768 = (v766 == 31u);
                  if v768 {
                    let v769 = v764 | 2139095040u;
                    let v770 = v767 << 13u;
                    let v771 = v769 | v770;
                    let v772 = bitcast<f32>(v771);
                    p38 = v772;
                    break;
                  }
                  let v773 = (v766 == 0u);
                  if v773 {
                    let v774 = (v767 == 0u);
                    if v774 {
                      let v775 = bitcast<f32>(v764);
                      p38 = v775;
                      break;
                    }
                    let v776 = f32(v767);
                    let v777 = v776 * 5.9604645E-8f;
                    let v778 = bitcast<u32>(v777);
                    let v779 = v778 | v764;
                    let v780 = bitcast<f32>(v779);
                    p38 = v780;
                    break;
                  }
                  let v781 = v766 + 112u;
                  let v782 = v781 << 23u;
                  let v783 = v764 | v782;
                  let v784 = v767 << 13u;
                  let v785 = v783 | v784;
                  let v786 = bitcast<f32>(v785);
                  p38 = v786;
                  break;
                }
                p39 = p38;
                break;
              }
              let v787 = (v109 == 2u);
              if v787 {
                let v788 = p37 << 16u;
                let v789 = bitcast<f32>(v788);
                p39 = v789;
                break;
              }
              let v790 = bitcast<f32>(p37);
              p39 = v790;
              break;
            }
            if v671 {
              p40 = 0.0f;
            } else {
              let v791 = p33 * v670;
              p40 = v791;
            }
            if v673 {
              p41 = 0.0f;
            } else {
              let v792 = p39 * v304;
              p41 = v792;
            }
            let v793 = p40 + p41;
            let v794 = 1.0f - v290;
            let v795 = v675 * v794;
            let v796 = v793 * v290;
            let v797 = v795 + v796;
            p56 = v797;
          }
          p71 = p56;
        }
        loop {
          if v110 {
            loop {
              let v798 = bitcast<u32>(p71);
              let v799 = v798 >> 16u;
              let v800 = v799 & 32768u;
              let v801 = v798 & 2147483647u;
              let v802 = (v801 > 2139095040u);
              if v802 {
                let v803 = v800 | 32256u;
                p80 = v803;
                break;
              }
              let v804 = (v801 >= 1199566848u);
              if v804 {
                let v805 = v800 | 31744u;
                p80 = v805;
                break;
              }
              let v806 = (v801 < 855638017u);
              if v806 {
                p80 = v800;
                break;
              }
              let v807 = v801 >> 23u;
              let v808 = (v807 < 113u);
              if v808 {
                let v809 = v801 & 8388607u;
                let v810 = v809 | 8388608u;
                let v811 = 126u - v807;
                let v812 = v811 & 31u;
                let v813 = v810 >> v812;
                let v814 = 1u << v812;
                let v815 = v814 - 1u;
                let v816 = v810 & v815;
                let v817 = v811 - 1u;
                let v818 = v817 & 31u;
                let v819 = 1u << v818;
                let v820 = (v816 > v819);
                if v820 {
                  p78 = v820;
                } else {
                  let v821 = (v816 == v819);
                  if v821 {
                    let v822 = v813 & 1u;
                    let v823 = (v822 != 0u);
                    p77 = v823;
                  } else {
                    p77 = v821;
                  }
                  p78 = p77;
                }
                if p78 {
                  let v824 = v813 + 1u;
                  p79 = v824;
                } else {
                  p79 = v813;
                }
                let v825 = v800 | p79;
                p80 = v825;
                break;
              }
              let v826 = v801 & 8388607u;
              let v827 = v807 - 112u;
              let v828 = v827 << 10u;
              let v829 = v826 >> 13u;
              let v830 = v828 | v829;
              let v831 = v826 & 8191u;
              let v832 = (v831 > 4096u);
              if v832 {
                p75 = v832;
              } else {
                let v833 = (v831 == 4096u);
                if v833 {
                  let v834 = v830 & 1u;
                  let v835 = (v834 != 0u);
                  p74 = v835;
                } else {
                  p74 = v833;
                }
                p75 = p74;
              }
              if p75 {
                let v836 = v830 + 1u;
                p76 = v836;
              } else {
                p76 = v830;
              }
              let v837 = v800 | p76;
              p80 = v837;
              break;
            }
            p81 = p80;
            break;
          }
          let v838 = (v109 == 2u);
          if v838 {
            loop {
              let v839 = bitcast<u32>(p71);
              let v840 = v839 & 2139095040u;
              let v841 = (v840 == 2139095040u);
              if v841 {
                let v842 = v839 & 8388607u;
                let v843 = (v842 != 0u);
                p72 = v843;
              } else {
                p72 = v841;
              }
              if p72 {
                let v844 = v839 >> 16u;
                let v845 = v844 | 64u;
                let v846 = v845 & 65535u;
                p73 = v846;
                break;
              }
              let v847 = v839 + 32767u;
              let v848 = v839 >> 16u;
              let v849 = v848 & 1u;
              let v850 = v847 + v849;
              let v851 = v850 >> 16u;
              p73 = v851;
              break;
            }
            p81 = p73;
            break;
          }
          let v852 = bitcast<u32>(p71);
          p81 = v852;
          break;
        }
        p96 = p81;
        break;
      }
      if v123 {
        let v853 = p3 * 8u;
        let v854 = p6 * v853;
        let v855 = (p3 == 2u);
        if v855 {
          p97 = 65535u;
        } else {
          p97 = 255u;
        }
        let v856 = v854 & 31u;
        let v857 = p97 << v856;
        let v858 = ~v857;
        let v859 = p5 & v858;
        let v860 = p96 << v856;
        let v861 = v860 & v857;
        let v862 = v859 | v861;
        p98 = v862;
      } else {
        p98 = p96;
      }
      p99 = p98;
      continuing {
        v863 = p6 + 1u;
        p5 = p99;
        p6 = v863;
      }
    }
    let v864 = v118 * 4u;
    let v865 = v864 >> 2u;
    RO[(v865 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
