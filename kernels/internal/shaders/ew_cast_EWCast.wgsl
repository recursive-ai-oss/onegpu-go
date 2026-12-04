@group(0) @binding(2) var<uniform> cpar: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> CS: array<u32>;
@group(0) @binding(1) var<storage, read_write> CD: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn EWCast(@builtin(workgroup_id) a_EWCast_gid: vec3<u32>, @builtin(local_invocation_id) a_EWCast_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: bool;
  var p5: bool;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: u32;
  var p10: u32;
  var p11: u32;
  var p12: bool;
  var p13: i32;
  var p14: bool;
  var p15: bool;
  var p16: bool;
  var p17: u32;
  var p18: u32;
  var p19: u32;
  var p20: f32;
  var p21: f32;
  var p22: u32;
  var p23: u32;
  var p24: bool;
  var p25: f32;
  var p26: u32;
  var p27: u32;
  var p28: bool;
  var p29: bool;
  var p30: bool;
  var p31: u32;
  var p32: u32;
  var p33: f32;
  var p34: f32;
  var p35: bool;
  var p36: bool;
  var p37: f32;
  var p38: u32;
  var p39: u32;
  var p40: bool;
  var p41: bool;
  var p42: bool;
  var p43: u32;
  var p44: bool;
  var p45: u32;
  var p46: u32;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: u32;
  var p54: bool;
  var p55: u32;
  var p56: u32;
  var p57: u32;
  var p58: u32;
  var p59: u32;
  var p60: u32;
  var p61: bool;
  var p62: f32;
  var p63: bool;
  var p64: u32;
  var p65: u32;
  var p66: u32;
  var p67: bool;
  var p68: u32;
  var p69: u32;
  var p70: u32;
  var p71: bool;
  var p72: bool;
  var p73: bool;
  var p74: bool;
  var p75: u32;
  var p76: f32;
  var p77: u32;
  var p78: bool;
  var p79: u32;
  var p80: u32;
  var p81: u32;
  var p82: bool;
  var p83: u32;
  var p84: u32;
  var p85: u32;
  var p86: bool;
  var p87: bool;
  var p88: bool;
  var p89: bool;
  var p90: u32;
  var p91: f32;
  var p92: f32;
  var p93: f32;
  var p94: f32;
  var p95: bool;
  var p96: u32;
  var p97: bool;
  var p98: bool;
  var p99: u32;
  var p100: bool;
  var p101: bool;
  var p102: u32;
  var p103: u32;
  var p104: u32;
  var p105: u32;
  var p106: u32;
  var p107: u32;
  var p108: u32;
  var p109: u32;
  var p110: u32;
  var p111: u32;
  var p112: u32;
  var v115: bool;
  var v121: bool;
  var v248: u32;
  var v252: u32;
  var v508: u32;
  let v112 = a_EWCast_gid;
  let v113 = a_EWCast_tid;
  loop {
    let v114 = cpar[1][0];
    loop {
      v115 = (v114 == 1u);
      if v115 {
        p1 = v115;
      } else {
        let v116 = (v114 == 2u);
        p1 = v116;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v117 = (v114 == 6u);
      if v117 {
        p2 = v117;
      } else {
        let v118 = (v114 == 7u);
        p2 = v118;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v119 = (v114 == 5u);
      if v119 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v120 = cpar[0][3];
    loop {
      v121 = (v120 == 1u);
      if v121 {
        p4 = v121;
      } else {
        let v122 = (v120 == 2u);
        p4 = v122;
      }
      if p4 {
        break;
      }
      let v123 = (v120 == 6u);
      if v123 {
        p5 = v123;
      } else {
        let v124 = (v120 == 7u);
        p5 = v124;
      }
      if p5 {
        break;
      }
      let v125 = (v120 == 5u);
      if v125 {
        break;
      }
      break;
    }
    let v126 = (p3 == 8u);
    if v126 {
      p6 = 1u;
    } else {
      let v127 = 4u / p3;
      p6 = v127;
    }
    let v128 = cpar[1][1];
    let v129 = v112[1];
    let v130 = v129 * v128;
    let v131 = v112[0];
    let v132 = v130 + v131;
    let v133 = v132 * 256u;
    let v134 = v113[0];
    let v135 = v133 + v134;
    if v126 {
      p7 = 0u;
    } else {
      let v136 = cpar[0][2];
      let v137 = v136 / p6;
      p7 = v137;
    }
    let v138 = v135 + p7;
    if v126 {
      let v139 = cpar[0][0];
      let v140 = (v138 >= v139);
      if v140 {
        break;
      }
    }
    let v141 = (p3 != 8u);
    if v141 {
      let v142 = v138 * p6;
      let v143 = cpar[0][2];
      let v144 = cpar[0][0];
      let v145 = v143 + v144;
      let v146 = (v142 >= v145);
      p8 = v146;
    } else {
      p8 = v141;
    }
    if p8 {
      break;
    }
    let v147 = (p6 > 1u);
    if v147 {
      let v148 = v138 * 4u;
      let v149 = v148 >> 2u;
      let v150 = CD[(v149 * 4u) >> 2u];
      p9 = v150;
    } else {
      p9 = 0u;
    }
    p10 = p9;
    p11 = 0u;
    loop {
      let v151 = (p11 < p6);
      if !(v151) {
        p12 = false;
        break;
      }
      if v126 {
        let v152 = i32(v138);
        p13 = v152;
      } else {
        let v153 = v138 * p6;
        let v154 = v153 + p11;
        let v155 = i32(v154);
        let v156 = cpar[0][2];
        let v157 = i32(v156);
        let v158 = v155 - v157;
        p13 = v158;
      }
      let v159 = (p13 < 0i);
      if v159 {
        p14 = v159;
      } else {
        let v160 = cpar[0][0];
        let v161 = i32(v160);
        let v162 = (p13 >= v161);
        p14 = v162;
      }
      if p14 {
        p112 = p10;
        continue;
      }
      let v163 = cpar[0][1];
      let v164 = u32(p13);
      let v165 = v163 + v164;
      let v166 = (v120 == 0u);
      if v166 {
        p15 = v166;
      } else {
        p15 = v121;
      }
      if p15 {
        p16 = p15;
      } else {
        let v167 = (v120 == 2u);
        p16 = v167;
      }
      if p16 {
        loop {
          if v121 {
            p29 = v121;
          } else {
            let v168 = (v120 == 2u);
            p29 = v168;
          }
          if p29 {
            p31 = 2u;
            break;
          }
          let v169 = (v120 == 6u);
          if v169 {
            p30 = v169;
          } else {
            let v170 = (v120 == 7u);
            p30 = v170;
          }
          if p30 {
            p31 = 1u;
            break;
          }
          let v171 = (v120 == 5u);
          if v171 {
            p31 = 8u;
            break;
          }
          p31 = 4u;
          break;
        }
        loop {
          let v172 = (p31 == 4u);
          if v172 {
            let v173 = v165 * 4u;
            let v174 = v173 >> 2u;
            let v175 = CS[(v174 * 4u) >> 2u];
            p32 = v175;
            break;
          }
          let v176 = (p31 == 2u);
          if v176 {
            let v177 = v165 >> 1u;
            let v178 = v177 * 4u;
            let v179 = v178 >> 2u;
            let v180 = CS[(v179 * 4u) >> 2u];
            let v181 = v165 & 1u;
            let v182 = v181 * 16u;
            let v183 = v182 & 31u;
            let v184 = v180 >> v183;
            let v185 = v184 & 65535u;
            p32 = v185;
            break;
          }
          let v186 = v165 >> 2u;
          let v187 = v186 * 4u;
          let v188 = v187 >> 2u;
          let v189 = CS[(v188 * 4u) >> 2u];
          let v190 = v165 & 3u;
          let v191 = v190 * 8u;
          let v192 = v191 & 31u;
          let v193 = v189 >> v192;
          let v194 = v193 & 255u;
          p32 = v194;
          break;
        }
        loop {
          if v121 {
            loop {
              let v195 = p32 & 32768u;
              let v196 = v195 << 16u;
              let v197 = p32 >> 10u;
              let v198 = v197 & 31u;
              let v199 = p32 & 1023u;
              let v200 = (v198 == 31u);
              if v200 {
                let v201 = v196 | 2139095040u;
                let v202 = v199 << 13u;
                let v203 = v201 | v202;
                let v204 = bitcast<f32>(v203);
                p33 = v204;
                break;
              }
              let v205 = (v198 == 0u);
              if v205 {
                let v206 = (v199 == 0u);
                if v206 {
                  let v207 = bitcast<f32>(v196);
                  p33 = v207;
                  break;
                }
                let v208 = f32(v199);
                let v209 = v208 * 5.9604645E-8f;
                let v210 = bitcast<u32>(v209);
                let v211 = v210 | v196;
                let v212 = bitcast<f32>(v211);
                p33 = v212;
                break;
              }
              let v213 = v198 + 112u;
              let v214 = v213 << 23u;
              let v215 = v196 | v214;
              let v216 = v199 << 13u;
              let v217 = v215 | v216;
              let v218 = bitcast<f32>(v217);
              p33 = v218;
              break;
            }
            p34 = p33;
            break;
          }
          let v219 = (v120 == 2u);
          if v219 {
            let v220 = p32 << 16u;
            let v221 = bitcast<f32>(v220);
            p34 = v221;
            break;
          }
          let v222 = bitcast<f32>(p32);
          p34 = v222;
          break;
        }
        let v223 = bitcast<u32>(p34);
        let v224 = v223 & 2139095040u;
        let v225 = (v224 == 2139095040u);
        if v225 {
          let v226 = v223 & 8388607u;
          let v227 = (v226 != 0u);
          p35 = v227;
        } else {
          p35 = v225;
        }
        if p35 {
          p36 = p35;
        } else {
          let v228 = v223 & 2147483647u;
          let v229 = (v228 != 0u);
          p36 = v229;
        }
        p37 = p34;
        p38 = 0u;
        p39 = 0u;
        p40 = p36;
      } else {
        let v230 = (v120 == 5u);
        if v230 {
          let v231 = v165 * 8u;
          let v232 = v231 >> 2u;
          let v233 = CS[(v232 * 4u) >> 2u];
          let v234 = v231 + 4u;
          let v235 = v234 >> 2u;
          let v236 = CS[(v235 * 4u) >> 2u];
          let v237 = v233 | v236;
          let v238 = (v237 != 0u);
          p25 = 0.0f;
          p26 = v233;
          p27 = v236;
          p28 = v238;
        } else {
          let v239 = (v120 == 6u);
          if v239 {
            loop {
              let v240 = v165 >> 2u;
              let v241 = v240 * 4u;
              let v242 = v241 >> 2u;
              let v243 = CS[(v242 * 4u) >> 2u];
              let v244 = v165 & 3u;
              let v245 = v244 * 8u;
              let v246 = v245 & 31u;
              let v247 = v243 >> v246;
              v248 = v247 & 255u;
              break;
            }
            let v249 = (v248 != 0u);
            if v249 {
              p19 = 1u;
            } else {
              p19 = 0u;
            }
            if v249 {
              p20 = 1.0f;
            } else {
              p20 = 0.0f;
            }
            p21 = p20;
            p22 = p19;
            p23 = 0u;
            p24 = v249;
          } else {
            loop {
              let v250 = v165 * 4u;
              let v251 = v250 >> 2u;
              v252 = CS[(v251 * 4u) >> 2u];
              break;
            }
            let v253 = (v120 == 4u);
            if v253 {
              p18 = 0u;
            } else {
              let v254 = v252 & 2147483648u;
              let v255 = (v254 != 0u);
              if v255 {
                p17 = 4294967295u;
              } else {
                p17 = 0u;
              }
              p18 = p17;
            }
            let v256 = (v252 != 0u);
            p21 = 0.0f;
            p22 = v252;
            p23 = p18;
            p24 = v256;
          }
          p25 = p21;
          p26 = p22;
          p27 = p23;
          p28 = p24;
        }
        p37 = p25;
        p38 = p26;
        p39 = p27;
        p40 = p28;
      }
      let v257 = (v114 == 6u);
      if v257 {
        if p40 {
          p107 = 1u;
        } else {
          p107 = 0u;
        }
        p108 = p107;
        p109 = 0u;
      } else {
        let v258 = (v114 == 0u);
        if v258 {
          p41 = v258;
        } else {
          p41 = v115;
        }
        if p41 {
          p42 = p41;
        } else {
          let v259 = (v114 == 2u);
          p42 = v259;
        }
        if p42 {
          if p16 {
            p61 = p16;
          } else {
            let v260 = (v120 == 6u);
            p61 = v260;
          }
          if p61 {
            p94 = p37;
          } else {
            let v261 = (v120 == 5u);
            if v261 {
              let v262 = p39 & 2147483648u;
              let v263 = (v262 != 0u);
              if v263 {
                let v264 = ~p38;
                let v265 = v264 + 1u;
                let v266 = ~p39;
                let v267 = (v265 == 0u);
                if v267 {
                  p77 = 1u;
                } else {
                  p77 = 0u;
                }
                let v268 = v266 + p77;
                loop {
                  let v269 = (v268 == 0u);
                  if v269 {
                    p78 = v267;
                  } else {
                    p78 = v269;
                  }
                  if p78 {
                    p91 = 0.0f;
                    break;
                  }
                  let v270 = (v268 != 0u);
                  if v270 {
                    let v271 = firstLeadingBit(v268);
                    let v272 = 31u - v271;
                    p79 = v272;
                  } else {
                    let v273 = firstLeadingBit(v265);
                    let v274 = 63u - v273;
                    p79 = v274;
                  }
                  let v275 = 63u - p79;
                  let v276 = (v275 < 24u);
                  if v276 {
                    let v277 = f32(v265);
                    p91 = v277;
                    break;
                  }
                  let v278 = v275 - 23u;
                  let v279 = (v278 >= 32u);
                  if v279 {
                    let v280 = v278 - 32u;
                    let v281 = v280 & 31u;
                    let v282 = v268 >> v281;
                    let v283 = (v280 == 0u);
                    let v284 = v278 - 1u;
                    let v285 = (v284 >= 32u);
                    if v285 {
                      let v286 = v284 - 32u;
                      let v287 = v286 & 31u;
                      let v288 = v268 >> v287;
                      let v289 = v288 & 1u;
                      let v290 = (v289 != 0u);
                      p82 = v290;
                    } else {
                      let v291 = v284 & 31u;
                      let v292 = v265 >> v291;
                      let v293 = v292 & 1u;
                      let v294 = (v293 != 0u);
                      p82 = v294;
                    }
                    let v295 = (v284 > 32u);
                    if v295 {
                      let v296 = v284 - 32u;
                      let v297 = v296 & 31u;
                      let v298 = 1u << v297;
                      let v299 = v298 - 1u;
                      let v300 = v268 & v299;
                      p83 = v300;
                    } else {
                      p83 = 0u;
                    }
                    if v285 {
                      p84 = v265;
                    } else {
                      let v301 = v284 & 31u;
                      let v302 = 1u << v301;
                      let v303 = v302 - 1u;
                      let v304 = v265 & v303;
                      p84 = v304;
                    }
                    let v305 = p83 | p84;
                    let v306 = (v305 != 0u);
                    p85 = v282;
                    p86 = p82;
                    p87 = v306;
                  } else {
                    let v307 = v278 & 31u;
                    let v308 = v265 >> v307;
                    let v309 = (v278 == 0u);
                    if v309 {
                      p80 = 0u;
                    } else {
                      let v310 = 32u - v278;
                      let v311 = v310 & 31u;
                      let v312 = v268 << v311;
                      p80 = v312;
                    }
                    let v313 = v308 | p80;
                    let v314 = v278 - 1u;
                    let v315 = v314 & 31u;
                    let v316 = v265 >> v315;
                    let v317 = v316 & 1u;
                    let v318 = (v317 != 0u);
                    let v319 = (v314 == 0u);
                    if v319 {
                      p81 = 0u;
                    } else {
                      let v320 = 1u << v315;
                      let v321 = v320 - 1u;
                      let v322 = v265 & v321;
                      p81 = v322;
                    }
                    let v323 = (p81 != 0u);
                    p85 = v313;
                    p86 = v318;
                    p87 = v323;
                  }
                  if p86 {
                    if p87 {
                      p88 = p87;
                    } else {
                      let v324 = p85 & 1u;
                      let v325 = (v324 != 0u);
                      p88 = v325;
                    }
                    p89 = p88;
                  } else {
                    p89 = p86;
                  }
                  if p89 {
                    let v326 = p85 + 1u;
                    p90 = v326;
                  } else {
                    p90 = p85;
                  }
                  let v327 = f32(p90);
                  let v328 = f32(v278);
                  let v329 = exp2(v328);
                  let v330 = v327 * v329;
                  p91 = v330;
                  break;
                }
                let v331 = -p91;
                p92 = v331;
              } else {
                loop {
                  let v332 = (p39 == 0u);
                  if v332 {
                    let v333 = (p38 == 0u);
                    p63 = v333;
                  } else {
                    p63 = v332;
                  }
                  if p63 {
                    p76 = 0.0f;
                    break;
                  }
                  let v334 = (p39 != 0u);
                  if v334 {
                    let v335 = firstLeadingBit(p39);
                    let v336 = 31u - v335;
                    p64 = v336;
                  } else {
                    let v337 = firstLeadingBit(p38);
                    let v338 = 63u - v337;
                    p64 = v338;
                  }
                  let v339 = 63u - p64;
                  let v340 = (v339 < 24u);
                  if v340 {
                    let v341 = f32(p38);
                    p76 = v341;
                    break;
                  }
                  let v342 = v339 - 23u;
                  let v343 = (v342 >= 32u);
                  if v343 {
                    let v344 = v342 - 32u;
                    let v345 = v344 & 31u;
                    let v346 = p39 >> v345;
                    let v347 = (v344 == 0u);
                    let v348 = v342 - 1u;
                    let v349 = (v348 >= 32u);
                    if v349 {
                      let v350 = v348 - 32u;
                      let v351 = v350 & 31u;
                      let v352 = p39 >> v351;
                      let v353 = v352 & 1u;
                      let v354 = (v353 != 0u);
                      p67 = v354;
                    } else {
                      let v355 = v348 & 31u;
                      let v356 = p38 >> v355;
                      let v357 = v356 & 1u;
                      let v358 = (v357 != 0u);
                      p67 = v358;
                    }
                    let v359 = (v348 > 32u);
                    if v359 {
                      let v360 = v348 - 32u;
                      let v361 = v360 & 31u;
                      let v362 = 1u << v361;
                      let v363 = v362 - 1u;
                      let v364 = p39 & v363;
                      p68 = v364;
                    } else {
                      p68 = 0u;
                    }
                    if v349 {
                      p69 = p38;
                    } else {
                      let v365 = v348 & 31u;
                      let v366 = 1u << v365;
                      let v367 = v366 - 1u;
                      let v368 = p38 & v367;
                      p69 = v368;
                    }
                    let v369 = p68 | p69;
                    let v370 = (v369 != 0u);
                    p70 = v346;
                    p71 = p67;
                    p72 = v370;
                  } else {
                    let v371 = v342 & 31u;
                    let v372 = p38 >> v371;
                    let v373 = (v342 == 0u);
                    if v373 {
                      p65 = 0u;
                    } else {
                      let v374 = 32u - v342;
                      let v375 = v374 & 31u;
                      let v376 = p39 << v375;
                      p65 = v376;
                    }
                    let v377 = v372 | p65;
                    let v378 = v342 - 1u;
                    let v379 = v378 & 31u;
                    let v380 = p38 >> v379;
                    let v381 = v380 & 1u;
                    let v382 = (v381 != 0u);
                    let v383 = (v378 == 0u);
                    if v383 {
                      p66 = 0u;
                    } else {
                      let v384 = 1u << v379;
                      let v385 = v384 - 1u;
                      let v386 = p38 & v385;
                      p66 = v386;
                    }
                    let v387 = (p66 != 0u);
                    p70 = v377;
                    p71 = v382;
                    p72 = v387;
                  }
                  if p71 {
                    if p72 {
                      p73 = p72;
                    } else {
                      let v388 = p70 & 1u;
                      let v389 = (v388 != 0u);
                      p73 = v389;
                    }
                    p74 = p73;
                  } else {
                    p74 = p71;
                  }
                  if p74 {
                    let v390 = p70 + 1u;
                    p75 = v390;
                  } else {
                    p75 = p70;
                  }
                  let v391 = f32(p75);
                  let v392 = f32(v342);
                  let v393 = exp2(v392);
                  let v394 = v391 * v393;
                  p76 = v394;
                  break;
                }
                p92 = p76;
              }
              p93 = p92;
            } else {
              let v395 = (v120 == 4u);
              if v395 {
                let v396 = f32(p38);
                p62 = v396;
              } else {
                let v397 = i32(p38);
                let v398 = f32(v397);
                p62 = v398;
              }
              p93 = p62;
            }
            p94 = p93;
          }
          loop {
            if v115 {
              loop {
                let v399 = bitcast<u32>(p94);
                let v400 = v399 >> 16u;
                let v401 = v400 & 32768u;
                let v402 = v399 & 2147483647u;
                let v403 = (v402 > 2139095040u);
                if v403 {
                  let v404 = v401 | 32256u;
                  p103 = v404;
                  break;
                }
                let v405 = (v402 >= 1199566848u);
                if v405 {
                  let v406 = v401 | 31744u;
                  p103 = v406;
                  break;
                }
                let v407 = (v402 < 855638017u);
                if v407 {
                  p103 = v401;
                  break;
                }
                let v408 = v402 >> 23u;
                let v409 = (v408 < 113u);
                if v409 {
                  let v410 = v402 & 8388607u;
                  let v411 = v410 | 8388608u;
                  let v412 = 126u - v408;
                  let v413 = v412 & 31u;
                  let v414 = v411 >> v413;
                  let v415 = 1u << v413;
                  let v416 = v415 - 1u;
                  let v417 = v411 & v416;
                  let v418 = v412 - 1u;
                  let v419 = v418 & 31u;
                  let v420 = 1u << v419;
                  let v421 = (v417 > v420);
                  if v421 {
                    p101 = v421;
                  } else {
                    let v422 = (v417 == v420);
                    if v422 {
                      let v423 = v414 & 1u;
                      let v424 = (v423 != 0u);
                      p100 = v424;
                    } else {
                      p100 = v422;
                    }
                    p101 = p100;
                  }
                  if p101 {
                    let v425 = v414 + 1u;
                    p102 = v425;
                  } else {
                    p102 = v414;
                  }
                  let v426 = v401 | p102;
                  p103 = v426;
                  break;
                }
                let v427 = v402 & 8388607u;
                let v428 = v408 - 112u;
                let v429 = v428 << 10u;
                let v430 = v427 >> 13u;
                let v431 = v429 | v430;
                let v432 = v427 & 8191u;
                let v433 = (v432 > 4096u);
                if v433 {
                  p98 = v433;
                } else {
                  let v434 = (v432 == 4096u);
                  if v434 {
                    let v435 = v431 & 1u;
                    let v436 = (v435 != 0u);
                    p97 = v436;
                  } else {
                    p97 = v434;
                  }
                  p98 = p97;
                }
                if p98 {
                  let v437 = v431 + 1u;
                  p99 = v437;
                } else {
                  p99 = v431;
                }
                let v438 = v401 | p99;
                p103 = v438;
                break;
              }
              p104 = p103;
              break;
            }
            let v439 = (v114 == 2u);
            if v439 {
              loop {
                let v440 = bitcast<u32>(p94);
                let v441 = v440 & 2139095040u;
                let v442 = (v441 == 2139095040u);
                if v442 {
                  let v443 = v440 & 8388607u;
                  let v444 = (v443 != 0u);
                  p95 = v444;
                } else {
                  p95 = v442;
                }
                if p95 {
                  let v445 = v440 >> 16u;
                  let v446 = v445 | 64u;
                  let v447 = v446 & 65535u;
                  p96 = v447;
                  break;
                }
                let v448 = v440 + 32767u;
                let v449 = v440 >> 16u;
                let v450 = v449 & 1u;
                let v451 = v448 + v450;
                let v452 = v451 >> 16u;
                p96 = v452;
                break;
              }
              p104 = p96;
              break;
            }
            let v453 = bitcast<u32>(p94);
            p104 = v453;
            break;
          }
          p105 = p104;
          p106 = 0u;
        } else {
          let v454 = (v114 == 3u);
          if v454 {
            if p16 {
              let v455 = trunc(p37);
              let v456 = bitcast<u32>(p37);
              let v457 = v456 & 2139095040u;
              let v458 = (v457 == 2139095040u);
              if v458 {
                let v459 = v456 & 8388607u;
                let v460 = (v459 != 0u);
                p54 = v460;
              } else {
                p54 = v458;
              }
              if p54 {
                p57 = 0u;
              } else {
                let v461 = (v455 >= 2147483600.0f);
                if v461 {
                  p56 = 2147483647u;
                } else {
                  let v462 = (v455 <= -2147483600.0f);
                  if v462 {
                    p55 = 2147483648u;
                  } else {
                    let v463 = i32(v455);
                    let v464 = u32(v463);
                    p55 = v464;
                  }
                  p56 = p55;
                }
                p57 = p56;
              }
              p58 = p57;
            } else {
              p58 = p38;
            }
            p59 = p58;
            p60 = 0u;
          } else {
            let v465 = (v114 == 5u);
            if v465 {
              if p16 {
                loop {
                  let v466 = bitcast<u32>(p37);
                  let v467 = v466 & 2139095040u;
                  let v468 = (v467 == 2139095040u);
                  if v468 {
                    let v469 = v466 & 8388607u;
                    let v470 = (v469 != 0u);
                    p44 = v470;
                  } else {
                    p44 = v468;
                  }
                  if p44 {
                    p48 = 0u;
                    p49 = 0u;
                    break;
                  }
                  let v471 = (p37 >= 9.223372E18f);
                  if v471 {
                    p48 = 4294967295u;
                    p49 = 2147483647u;
                    break;
                  }
                  let v472 = (p37 <= -9.223372E18f);
                  if v472 {
                    p48 = 0u;
                    p49 = 2147483648u;
                    break;
                  }
                  let v473 = trunc(p37);
                  let v474 = abs(v473);
                  let v475 = v474 / 4294967300.0f;
                  let v476 = floor(v475);
                  let v477 = u32(v476);
                  let v478 = f32(v477);
                  let v479 = v478 * 4294967300.0f;
                  let v480 = v474 - v479;
                  let v481 = u32(v480);
                  let v482 = (p37 < 0.0f);
                  if v482 {
                    let v483 = ~v481;
                    let v484 = v483 + 1u;
                    let v485 = ~v477;
                    let v486 = (v484 == 0u);
                    if v486 {
                      p45 = 1u;
                    } else {
                      p45 = 0u;
                    }
                    let v487 = v485 + p45;
                    p46 = v484;
                    p47 = v487;
                  } else {
                    p46 = v481;
                    p47 = v477;
                  }
                  p48 = p46;
                  p49 = p47;
                  break;
                }
                p50 = p48;
                p51 = p49;
              } else {
                p50 = p38;
                p51 = p39;
              }
              p52 = p50;
              p53 = p51;
            } else {
              if p16 {
                let v488 = trunc(p37);
                let v489 = clamp(v488, 0.0f, 4294967000.0f);
                let v490 = i32(v489);
                let v491 = u32(v490);
                p43 = v491;
              } else {
                p43 = p38;
              }
              p52 = p43;
              p53 = 0u;
            }
            p59 = p52;
            p60 = p53;
          }
          p105 = p59;
          p106 = p60;
        }
        p108 = p105;
        p109 = p106;
      }
      if v126 {
        let v492 = cpar[0][2];
        let v493 = v492 + v164;
        let v494 = v493 * 8u;
        let v495 = v494 >> 2u;
        CD[(v495 * 4u) >> 2u] = p108;
        let v496 = v494 + 4u;
        let v497 = v496 >> 2u;
        CD[(v497 * 4u) >> 2u] = p109;
        p12 = true;
        break;
      }
      if v147 {
        let v498 = p3 * 8u;
        let v499 = p11 * v498;
        let v500 = (p3 == 2u);
        if v500 {
          p110 = 65535u;
        } else {
          p110 = 255u;
        }
        let v501 = v499 & 31u;
        let v502 = p110 << v501;
        let v503 = ~v502;
        let v504 = p10 & v503;
        let v505 = p108 << v501;
        let v506 = v505 & v502;
        let v507 = v504 | v506;
        p111 = v507;
      } else {
        p111 = p108;
      }
      p112 = p111;
      continuing {
        v508 = p11 + 1u;
        p10 = p112;
        p11 = v508;
      }
    }
    if p12 {
      break;
    }
    let v509 = v138 * 4u;
    let v510 = v509 >> 2u;
    CD[(v510 * 4u) >> 2u] = p10;
    break;
  }
  return;
}
