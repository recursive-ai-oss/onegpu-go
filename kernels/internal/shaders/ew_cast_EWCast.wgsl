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
  var v506: u32;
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
                    let v283 = v278 - 1u;
                    let v284 = (v283 >= 32u);
                    if v284 {
                      let v285 = v283 - 32u;
                      let v286 = v285 & 31u;
                      let v287 = v268 >> v286;
                      let v288 = v287 & 1u;
                      let v289 = (v288 != 0u);
                      p82 = v289;
                    } else {
                      let v290 = v283 & 31u;
                      let v291 = v265 >> v290;
                      let v292 = v291 & 1u;
                      let v293 = (v292 != 0u);
                      p82 = v293;
                    }
                    let v294 = (v283 > 32u);
                    if v294 {
                      let v295 = v283 - 32u;
                      let v296 = v295 & 31u;
                      let v297 = 1u << v296;
                      let v298 = v297 - 1u;
                      let v299 = v268 & v298;
                      p83 = v299;
                    } else {
                      p83 = 0u;
                    }
                    if v284 {
                      p84 = v265;
                    } else {
                      let v300 = v283 & 31u;
                      let v301 = 1u << v300;
                      let v302 = v301 - 1u;
                      let v303 = v265 & v302;
                      p84 = v303;
                    }
                    let v304 = p83 | p84;
                    let v305 = (v304 != 0u);
                    p85 = v282;
                    p86 = p82;
                    p87 = v305;
                  } else {
                    let v306 = v278 & 31u;
                    let v307 = v265 >> v306;
                    let v308 = (v278 == 0u);
                    if v308 {
                      p80 = 0u;
                    } else {
                      let v309 = 32u - v278;
                      let v310 = v309 & 31u;
                      let v311 = v268 << v310;
                      p80 = v311;
                    }
                    let v312 = v307 | p80;
                    let v313 = v278 - 1u;
                    let v314 = v313 & 31u;
                    let v315 = v265 >> v314;
                    let v316 = v315 & 1u;
                    let v317 = (v316 != 0u);
                    let v318 = (v313 == 0u);
                    if v318 {
                      p81 = 0u;
                    } else {
                      let v319 = 1u << v314;
                      let v320 = v319 - 1u;
                      let v321 = v265 & v320;
                      p81 = v321;
                    }
                    let v322 = (p81 != 0u);
                    p85 = v312;
                    p86 = v317;
                    p87 = v322;
                  }
                  if p86 {
                    if p87 {
                      p88 = p87;
                    } else {
                      let v323 = p85 & 1u;
                      let v324 = (v323 != 0u);
                      p88 = v324;
                    }
                    p89 = p88;
                  } else {
                    p89 = p86;
                  }
                  if p89 {
                    let v325 = p85 + 1u;
                    p90 = v325;
                  } else {
                    p90 = p85;
                  }
                  let v326 = f32(p90);
                  let v327 = f32(v278);
                  let v328 = exp2(v327);
                  let v329 = v326 * v328;
                  p91 = v329;
                  break;
                }
                let v330 = -p91;
                p92 = v330;
              } else {
                loop {
                  let v331 = (p39 == 0u);
                  if v331 {
                    let v332 = (p38 == 0u);
                    p63 = v332;
                  } else {
                    p63 = v331;
                  }
                  if p63 {
                    p76 = 0.0f;
                    break;
                  }
                  let v333 = (p39 != 0u);
                  if v333 {
                    let v334 = firstLeadingBit(p39);
                    let v335 = 31u - v334;
                    p64 = v335;
                  } else {
                    let v336 = firstLeadingBit(p38);
                    let v337 = 63u - v336;
                    p64 = v337;
                  }
                  let v338 = 63u - p64;
                  let v339 = (v338 < 24u);
                  if v339 {
                    let v340 = f32(p38);
                    p76 = v340;
                    break;
                  }
                  let v341 = v338 - 23u;
                  let v342 = (v341 >= 32u);
                  if v342 {
                    let v343 = v341 - 32u;
                    let v344 = v343 & 31u;
                    let v345 = p39 >> v344;
                    let v346 = v341 - 1u;
                    let v347 = (v346 >= 32u);
                    if v347 {
                      let v348 = v346 - 32u;
                      let v349 = v348 & 31u;
                      let v350 = p39 >> v349;
                      let v351 = v350 & 1u;
                      let v352 = (v351 != 0u);
                      p67 = v352;
                    } else {
                      let v353 = v346 & 31u;
                      let v354 = p38 >> v353;
                      let v355 = v354 & 1u;
                      let v356 = (v355 != 0u);
                      p67 = v356;
                    }
                    let v357 = (v346 > 32u);
                    if v357 {
                      let v358 = v346 - 32u;
                      let v359 = v358 & 31u;
                      let v360 = 1u << v359;
                      let v361 = v360 - 1u;
                      let v362 = p39 & v361;
                      p68 = v362;
                    } else {
                      p68 = 0u;
                    }
                    if v347 {
                      p69 = p38;
                    } else {
                      let v363 = v346 & 31u;
                      let v364 = 1u << v363;
                      let v365 = v364 - 1u;
                      let v366 = p38 & v365;
                      p69 = v366;
                    }
                    let v367 = p68 | p69;
                    let v368 = (v367 != 0u);
                    p70 = v345;
                    p71 = p67;
                    p72 = v368;
                  } else {
                    let v369 = v341 & 31u;
                    let v370 = p38 >> v369;
                    let v371 = (v341 == 0u);
                    if v371 {
                      p65 = 0u;
                    } else {
                      let v372 = 32u - v341;
                      let v373 = v372 & 31u;
                      let v374 = p39 << v373;
                      p65 = v374;
                    }
                    let v375 = v370 | p65;
                    let v376 = v341 - 1u;
                    let v377 = v376 & 31u;
                    let v378 = p38 >> v377;
                    let v379 = v378 & 1u;
                    let v380 = (v379 != 0u);
                    let v381 = (v376 == 0u);
                    if v381 {
                      p66 = 0u;
                    } else {
                      let v382 = 1u << v377;
                      let v383 = v382 - 1u;
                      let v384 = p38 & v383;
                      p66 = v384;
                    }
                    let v385 = (p66 != 0u);
                    p70 = v375;
                    p71 = v380;
                    p72 = v385;
                  }
                  if p71 {
                    if p72 {
                      p73 = p72;
                    } else {
                      let v386 = p70 & 1u;
                      let v387 = (v386 != 0u);
                      p73 = v387;
                    }
                    p74 = p73;
                  } else {
                    p74 = p71;
                  }
                  if p74 {
                    let v388 = p70 + 1u;
                    p75 = v388;
                  } else {
                    p75 = p70;
                  }
                  let v389 = f32(p75);
                  let v390 = f32(v341);
                  let v391 = exp2(v390);
                  let v392 = v389 * v391;
                  p76 = v392;
                  break;
                }
                p92 = p76;
              }
              p93 = p92;
            } else {
              let v393 = (v120 == 4u);
              if v393 {
                let v394 = f32(p38);
                p62 = v394;
              } else {
                let v395 = i32(p38);
                let v396 = f32(v395);
                p62 = v396;
              }
              p93 = p62;
            }
            p94 = p93;
          }
          loop {
            if v115 {
              loop {
                let v397 = bitcast<u32>(p94);
                let v398 = v397 >> 16u;
                let v399 = v398 & 32768u;
                let v400 = v397 & 2147483647u;
                let v401 = (v400 > 2139095040u);
                if v401 {
                  let v402 = v399 | 32256u;
                  p103 = v402;
                  break;
                }
                let v403 = (v400 >= 1199566848u);
                if v403 {
                  let v404 = v399 | 31744u;
                  p103 = v404;
                  break;
                }
                let v405 = (v400 < 855638017u);
                if v405 {
                  p103 = v399;
                  break;
                }
                let v406 = v400 >> 23u;
                let v407 = (v406 < 113u);
                if v407 {
                  let v408 = v400 & 8388607u;
                  let v409 = v408 | 8388608u;
                  let v410 = 126u - v406;
                  let v411 = v410 & 31u;
                  let v412 = v409 >> v411;
                  let v413 = 1u << v411;
                  let v414 = v413 - 1u;
                  let v415 = v409 & v414;
                  let v416 = v410 - 1u;
                  let v417 = v416 & 31u;
                  let v418 = 1u << v417;
                  let v419 = (v415 > v418);
                  if v419 {
                    p101 = v419;
                  } else {
                    let v420 = (v415 == v418);
                    if v420 {
                      let v421 = v412 & 1u;
                      let v422 = (v421 != 0u);
                      p100 = v422;
                    } else {
                      p100 = v420;
                    }
                    p101 = p100;
                  }
                  if p101 {
                    let v423 = v412 + 1u;
                    p102 = v423;
                  } else {
                    p102 = v412;
                  }
                  let v424 = v399 | p102;
                  p103 = v424;
                  break;
                }
                let v425 = v400 & 8388607u;
                let v426 = v406 - 112u;
                let v427 = v426 << 10u;
                let v428 = v425 >> 13u;
                let v429 = v427 | v428;
                let v430 = v425 & 8191u;
                let v431 = (v430 > 4096u);
                if v431 {
                  p98 = v431;
                } else {
                  let v432 = (v430 == 4096u);
                  if v432 {
                    let v433 = v429 & 1u;
                    let v434 = (v433 != 0u);
                    p97 = v434;
                  } else {
                    p97 = v432;
                  }
                  p98 = p97;
                }
                if p98 {
                  let v435 = v429 + 1u;
                  p99 = v435;
                } else {
                  p99 = v429;
                }
                let v436 = v399 | p99;
                p103 = v436;
                break;
              }
              p104 = p103;
              break;
            }
            let v437 = (v114 == 2u);
            if v437 {
              loop {
                let v438 = bitcast<u32>(p94);
                let v439 = v438 & 2139095040u;
                let v440 = (v439 == 2139095040u);
                if v440 {
                  let v441 = v438 & 8388607u;
                  let v442 = (v441 != 0u);
                  p95 = v442;
                } else {
                  p95 = v440;
                }
                if p95 {
                  let v443 = v438 >> 16u;
                  let v444 = v443 | 64u;
                  let v445 = v444 & 65535u;
                  p96 = v445;
                  break;
                }
                let v446 = v438 + 32767u;
                let v447 = v438 >> 16u;
                let v448 = v447 & 1u;
                let v449 = v446 + v448;
                let v450 = v449 >> 16u;
                p96 = v450;
                break;
              }
              p104 = p96;
              break;
            }
            let v451 = bitcast<u32>(p94);
            p104 = v451;
            break;
          }
          p105 = p104;
          p106 = 0u;
        } else {
          let v452 = (v114 == 3u);
          if v452 {
            if p16 {
              let v453 = trunc(p37);
              let v454 = bitcast<u32>(p37);
              let v455 = v454 & 2139095040u;
              let v456 = (v455 == 2139095040u);
              if v456 {
                let v457 = v454 & 8388607u;
                let v458 = (v457 != 0u);
                p54 = v458;
              } else {
                p54 = v456;
              }
              if p54 {
                p57 = 0u;
              } else {
                let v459 = (v453 >= 2147483600.0f);
                if v459 {
                  p56 = 2147483647u;
                } else {
                  let v460 = (v453 <= -2147483600.0f);
                  if v460 {
                    p55 = 2147483648u;
                  } else {
                    let v461 = i32(v453);
                    let v462 = u32(v461);
                    p55 = v462;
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
            let v463 = (v114 == 5u);
            if v463 {
              if p16 {
                loop {
                  let v464 = bitcast<u32>(p37);
                  let v465 = v464 & 2139095040u;
                  let v466 = (v465 == 2139095040u);
                  if v466 {
                    let v467 = v464 & 8388607u;
                    let v468 = (v467 != 0u);
                    p44 = v468;
                  } else {
                    p44 = v466;
                  }
                  if p44 {
                    p48 = 0u;
                    p49 = 0u;
                    break;
                  }
                  let v469 = (p37 >= 9.223372E18f);
                  if v469 {
                    p48 = 4294967295u;
                    p49 = 2147483647u;
                    break;
                  }
                  let v470 = (p37 <= -9.223372E18f);
                  if v470 {
                    p48 = 0u;
                    p49 = 2147483648u;
                    break;
                  }
                  let v471 = trunc(p37);
                  let v472 = abs(v471);
                  let v473 = v472 / 4294967300.0f;
                  let v474 = floor(v473);
                  let v475 = u32(v474);
                  let v476 = f32(v475);
                  let v477 = v476 * 4294967300.0f;
                  let v478 = v472 - v477;
                  let v479 = u32(v478);
                  let v480 = (p37 < 0.0f);
                  if v480 {
                    let v481 = ~v479;
                    let v482 = v481 + 1u;
                    let v483 = ~v475;
                    let v484 = (v482 == 0u);
                    if v484 {
                      p45 = 1u;
                    } else {
                      p45 = 0u;
                    }
                    let v485 = v483 + p45;
                    p46 = v482;
                    p47 = v485;
                  } else {
                    p46 = v479;
                    p47 = v475;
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
                let v486 = trunc(p37);
                let v487 = clamp(v486, 0.0f, 4294967000.0f);
                let v488 = i32(v487);
                let v489 = u32(v488);
                p43 = v489;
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
        let v490 = cpar[0][2];
        let v491 = v490 + v164;
        let v492 = v491 * 8u;
        let v493 = v492 >> 2u;
        CD[(v493 * 4u) >> 2u] = p108;
        let v494 = v492 + 4u;
        let v495 = v494 >> 2u;
        CD[(v495 * 4u) >> 2u] = p109;
        p12 = true;
        break;
      }
      if v147 {
        let v496 = p3 * 8u;
        let v497 = p11 * v496;
        let v498 = (p3 == 2u);
        if v498 {
          p110 = 65535u;
        } else {
          p110 = 255u;
        }
        let v499 = v497 & 31u;
        let v500 = p110 << v499;
        let v501 = ~v500;
        let v502 = p10 & v501;
        let v503 = p108 << v499;
        let v504 = v503 & v500;
        let v505 = v502 | v504;
        p111 = v505;
      } else {
        p111 = p108;
      }
      p112 = p111;
      continuing {
        v506 = p11 + 1u;
        p10 = p112;
        p11 = v506;
      }
    }
    if p12 {
      break;
    }
    let v507 = v138 * 4u;
    let v508 = v507 >> 2u;
    CD[(v508 * 4u) >> 2u] = p10;
    break;
  }
  return;
}
